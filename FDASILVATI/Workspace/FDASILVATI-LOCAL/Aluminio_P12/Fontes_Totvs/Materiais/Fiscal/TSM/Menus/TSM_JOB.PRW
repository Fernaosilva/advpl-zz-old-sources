#INCLUDE "XMLXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"   
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "APWIZARD.CH"
#INCLUDE "TSMJOB.CH"
#DEFINE MAXJOBNOAR 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_JOB   ³ Autor ³Roberto Souza          ³ Data ³16.12.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Jobs de transmissão automática de NFe                       ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
MAIN Function TSM_JOB()  
               
Local aEntidades 	:= 	{}
Local aCnpjs     	:= 	{}
Local nX         	:= 	1
Local nY         	:= 	1
Local nW         	:= 	1
Local nZ         	:= 	1
Local ww         	:= 	1
Local nJobs      	:= 	1
Local cAtivo     	:= 	""
Local cIdEnt	 	:=	""
Local cDirlog    	:=	GetSrvProfString("TSMDIRLOG","")
Local cURL       	:=	GetSrvProfString("TSMADRESS","")
Local cJobCnpj   	:=	GetString("TSM_SERVICOS.INI","TSM_JOB:TSM_JOB():1","[TSM_TRANSMISSAO]","TMSJOBCNPJ","")
Local nSleepJob  	:= 	Val(GetSrvProfString("TSMJOBSLEEP","30"))
Local nPos1      	:= 	1  
Local cResul     	:= 	""
Local cDatahora  	:= 	dTos(date()) +"-"+ Substr(Time(),1,2) + "-" + Substr(Time(),4,2)
Local cAux			:=	""

Private lGravaLog  	:= 	Iif(AllTrim(cDirlog)=="",.F.,.T.)
Private lJobNfe    	:= 	Iif(nSleepJob>=5,.T.,.F.)
Private cHandle    	:= 	""
Private nBytes     	:= 	0
Private cDetalhe   	:= 	""
Private nArq1		:=	Nil
Private lUrlMultEmp	:= IIF(Empty (cURL) ,  .T.  ,  .F. ) // Variável para validação se será usado  múltiplos endereços URL  
Private	lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

Set Date British
If lSetExact
	Set Exact on 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia o loop do serviço de transmição                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !KillApp()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos diretórios utilizados                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDirlog	:=	GetSrvProfString("TSMDIRLOG","")
	cDirlog := 	StrTran(cDirlog,"/","\")
	cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
	If !Empty(cDirlog)
		cDirlog := 	StrTran(cDirlog,"/","\")
		cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
	EndIf
	If !ExistDir(cDirLog) .And. lGravaLog
		Makedir(cDirLog)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciando Gravação de log                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravaLog .And. nArq1==Nil
		nArq1 := FCreate(cDirLog+"TSMTRF-"+cDatahora+".log")
	EndIf
	
	cDetalhe := "JOB.TRF.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0131	//"Serviço iniciado..."
	GravaLog(cDetalhe)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o JOB estiver em execucao e o parametro for alterado, este tratamento passa a considerar o que foi informado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	nSleepJob  := Val(GetSrvProfString("TSMJOBSLEEP","30"))
	If nSleepJob<5                                    
		cDetalhe := "JOB.TRF.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0002 // "Intervalo de processamento muito curto!"
		GravaLog(cDetalhe)
	
		cDetalhe := "JOB.TRF.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0003 // "Aumente para no minimo 60 (1 minuto) e reinicie o servidor TSM!")
		GravaLog(cDetalhe)
	 
		cDetalhe := "JOB.TRF.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0010 //"Servico encerrado automaticamente!"
		GravaLog(cDetalhe)

		DelClassIntF()

		Return(nil)	
	EndIf

	cAtivo     	:= 	"ON"
	Nw         	:= 	1
	nx			:=	1
	aCnpjs		:=	{}
	aEntidades	:=	{}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para outro chave de ini, pois as duas formas podem existir no cliente "TSMJOBCNPJ" e "TMSJOBCNPJ"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cJobCnpj   	:= 	GetString("TSM_SERVICOS.INI","TSM_JOB:TSM_JOB():1","[TSM_TRANSMISSAO]","TMSJOBCNPJ")
	cAux 		:=	GetString("TSM_SERVICOS.INI","TSM_JOB:TSM_JOB():1","[TSM_TRANSMISSAO]","TSMJOBCNPJ")
	cJobCnpj 	:=	Iif(Empty(cAux),cJobCnpj,cAux)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se tiver gravado no TSM.INI, considero ele³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While  nx == 1
		If AT( "," , cJobCnpj ) == 0
			cResul	 := SUBSTR( cJobCnpj ,nPos1 )
			nx:=0
	    Else
			cResul	 := SUBSTR( cJobCnpj ,nPos1 , AT( "," , cJobCnpj ) -1 ) 
		    cJobCnpj := SUBSTR( cJobCnpj , AT( "," , cJobCnpj ) + 1 )          
		EndIf
		
		//somente CNPJs validos e nao repetidos
		If !Empty(cResul) .And. aScan(aCnpjs,{|aX|aX[1]==AllTrim(cResul)})==0
			AADD( aCnpjs,{AllTrim(cResul),"1"} )                                  
		Else
			nx:=0
	    EndIf
	End
	
	//------------------------------ BUSCA DA ENTIDADE CONFORME CNPJ INFORMADO
	                                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validando as Entidades/Empresas à partir dos CNPJs do INI          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUrlMultEmp	//Quando for outro tratamento, a funcao pega as entidades de um DBF local.
		aResEnt := BuscaContr(cURL,aCNPJs,,,.T.)
		
		//Processo as entidades para buscar o ID de cada uma.
		For nX:=1 To Len(aResEnt)
			oWS := WsSPEDAdm():New()
			oWS:cUSERTOKEN 	:= "TOTVS"
			oWS:_URL       	:= AllTrim(aResEnt[nX,7])+"/SPEDADM.apw"
			oWS:cCNPJ      	:= aResEnt[nX,1]
			oWS:cCPF       	:= aResEnt[nX,2]
			oWS:cIE        	:= aResEnt[nX,3]
			oWS:cUF        	:= aResEnt[nX,6]

			If oWs:GetAdmEmpresasId() 
				cIdEnt := oWs:cGetAdmEmpresasIdResult
			Else
				cIdEnt := ""
			EndIf
			
			//Garanto o processamento somente das entidades validas
			If !Empty(cIdEnt)
				aadd(aEntidades,{cIdEnt,aResEnt[nX,1],AllTrim(aResEnt[nX,7])})	//+ URL				
				cDetalhe	:=	STR0094	//"(Entidade Válida)"
			Else
				cDetalhe	:=	STR0095	//"(Entidade Inválida)"  
			EndIf
			cDetalhe := "JOB.TRF.XML - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+STR0096+aResEnt[nX,1]+" "+cDetalhe	//" Msg: Processando Entidade com o CNPJ:"
			GravaLog(cDetalhe)
		Next nX
		
	Else	//Obtendo as entidades via WS
		aResEnt := BuscaContr(cURL,aCNPJs,,,.T.)
		For ww :=1 to Len(aResEnt) 
			cCNPJ 		 :=	aResEnt[ww][01]
			cCPF		 :=	aResEnt[ww][02]
			cInscrE		 :=	aResEnt[ww][03]
			cInscrM		 :=	aResEnt[ww][04]
			cRazaoS		 :=	aResEnt[ww][05]
			cFantas		 :=	aResEnt[ww][06]
			cEndereco	 :=	aResEnt[ww][07]
			cNumero		 :=	aResEnt[ww][08]
			cComplemento :=	aResEnt[ww][09]
			cBairro		 :=	aResEnt[ww][10]
			cMunicipio	 :=	aResEnt[ww][11]
			cCodMun		 :=	aResEnt[ww][12]
			cUF			 :=	aResEnt[ww][13]
			cCEP		 :=	aResEnt[ww][14]
			cCEPCP		 :=	aResEnt[ww][15]
			cCP			 :=	aResEnt[ww][16]
			cDDD		 :=	aResEnt[ww][17]
			cFone		 :=	aResEnt[ww][18]
			cFax		 :=	aResEnt[ww][19]
			cEMail		 :=	aResEnt[ww][20]
			cNIRE		 :=	aResEnt[ww][21]
			dDTRE		 :=	aResEnt[ww][22]
			cNIT		 :=	aResEnt[ww][23]
			cCOD_PAIS	 :=	aResEnt[ww][24]
			cSUFRAMA	 :=	aResEnt[ww][25]
			
			lSalvou :=.T.
            
			cIdFinal := SlvCont(lSalvou,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,.T.)

			If !Empty(cIdFinal)
				aadd(aEntidades,{cIdFinal,cCNPJ,cURL})
				cDetalhe	:=	STR0094	//"(Entidade Válida)"
			Else
				cDetalhe	:=	STR0095	//"(Entidade Inválida)"
			EndIf			
			If 	AllTrim(cInscrE+cInscrM)==""
				cDetalhe	:=	STR0095+" (IE:" +cInscrE + " IM:"+cInscrM+")" //"Entidade invalida: CNPJ: "	//"(Entidade Inválida)"
			EndIf
			cDetalhe := "JOB.TRF.XML - Ent.("+cIdFinal+") Date: "+DToS(Date())+" Time: "+Time()+STR0096+cCNPJ+" "+cDetalhe	//" Msg: Processando Entidade com o CNPJ:"
			GravaLog(cDetalhe) 
		Next ww	
	EndIf
	//------------------------- FIM DO PROCESSAMENTO DA ENTIDADE
     
	If Empty(aEntidades)
		cDetalhe := "JOB.TRF.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+STR0097+"(" +AllTrim(Str(nSleepJob,2))+" Seg.)"	//" Msg: Nenhuma entidade encontrada para processamento, o serviço está sendo reiniciado. Sleeping..."
		GravaLog(cDetalhe)         
		If lGravaLog	
			fClose(nArq1)  
		EndIf
		For nZ := 0 To nSleepJob
			Sleep(1000)
			If KillApp()
				Exit
			EndIf
		Next nZ
	
		Loop
	Else
		If cAtivo == "ON"
			For nY := 1 To nJobs
				For nW := 1 To Len(aEntidades)
					cIdEnt  := 	aEntidades[nW][1]
					cCNPJEnt:= 	aEntidades[nW][2]
					cURL	:=	aEntidades[nW][3]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rotina de Envio                                                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cDetalhe := "JOB.TRF.XML(I) - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0111	//"Iniciando processamento das transmissões desta entidade..."
					GravaLog(cDetalhe)
					
					TSM_JOBTR(cIdEnt,cCNPJEnt,cURL)
					
					cDetalhe := "JOB.TRF.XML(F) - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+STR0098+"(" +AllTrim(Str(1,2))+" Seg.)"	//"Informações processadas com sucesso. Sleeping..."
					GravaLog(cDetalhe)
			
					DelClassIntF()
					Sleep(1000)
				Next nW
			Next nY
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Espera                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDetalhe := "JOB.TRF.XML(S) - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+STR0099+"(" +AllTrim(Str(nSleepJob,2))+" Seg.)"	//" Msg: Reinicio automático do serviço em alguns segundos. Sleeping..."
		GravaLog(cDetalhe)         
		For nZ := 0 To nSleepJob
			Sleep(1000)
			If KillApp()
				Exit
			EndIf
		Next nZ
	
		If KillApp()
			Exit
		EndIf	
	EndIf
	DelClassIntF()
End
          
DelClassIntF()
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                  Saída para Arquivo Texto                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Gravalog(cDetalhe,nBytes,nArq,lGerLog)
Local	lLog  		:=	Iif(Type("lGravaLog")=="U",lGerLog,lGravaLog)
Local	nHArq  		:=	Iif(Type("nArq1")=="U",nArq,nArq1)
Local	cGrvConOut	:=	GetSrvProfString("TSM_COUNOUT_SRV","1")

Default	nBytes	:=	0

cDetalhe := "[ThreadID:"+AllTrim(Str(ThreadID(),15))+"] "+cDetalhe

If cGrvConOut=="1"
	Conout(cDetalhe)
EndIf
                                                                   
cDetalhe +=	CHR(13)+CHR(10)
	
If lLog
	FWrite(nHArq,cDetalhe,Len(cDetalhe))
EndIf

Return(.T.)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_JOBTR ³ Autor ³Roberto Souza          ³ Data ³16.12.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao principal da rotina, onde eh feita a transmissao    ³±±
±±³          ³ dos documentos fiscais a SEFAZ.                            ³±±
±±³          ³ Adaptado à partir do original TSM_TRF(Gustavo Rueda).      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSM_JOBTR(cIdEnt,cCNPJEnt,cURL)
 
Local   oWs
Local	cDir		:= GetSrvProfString("TSMDIRORI",Space(250))
Local	cTpArq 		:= "1-XML"
Local	lEnd		:= .F.
Local	aConting	:=	{}
Local	lOperCont	:=	.F.
Local	cCodStat	:=	""
Local	cModalConv	:= 	""

Private aNotas		:= {}
Private aNotasC		:= {}
Private aNotasCon 	:= {}
Private lJobNfe     := .T.   
Private aXML		:= {{.F.,"","","","","",""}}
Private lEnviaOk 	:= .F.

Default	cURL		:=	GetSrvProfString("TSMADRESS","")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o ambiente de execucao do Totvs Services SPED                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS := WsSpedCfgNFe():New()
oWS:cUSERTOKEN := "TOTVS"
oWS:cID_ENT    := cIdEnt
oWS:nAmbiente  := 0	
oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
lOk := oWS:CFGAMBIENTE()
cAmbiente := oWS:cCfgAmbienteResult

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:cVersao  := "0.00"
	lOk := oWS:CFGVersao()
	cVersao        := oWS:cCfgVersaoResult
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:nModalidade  := 0	
	lOk := oWS:CFGModalidade()
	cModalidade    := oWS:cCfgModalidadeResult
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Opcoes do parametro de modalidade da aplicacao                                                                                                          ³
	//³                                                                                                                                                        ³
	//³"1-Normal", "2-Contingência Off-line", "3-Contingência SCAN", "4-Ambiente Nacional", "5-Contingência DPEC", "6-Sefaz Virtual RS", "7-Contingencia FS-DA"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case cVersao <= "1.07"
			cModalConv	:=	Substr(cModalidade,1,1)
		Case Substr(cModalidade,1,1)=="2" .And. cVersao <= "2.00"
			cModalConv	:=	'2'
		Case Substr(cModalidade,1,1)=="3" .And. cVersao <= "2.00"
			cModalConv	:=	'3'
		Case Substr(cModalidade,1,1)=="5"
			cModalConv	:=	'4'
		Case Substr(cModalidade,1,1)=="7"
			cModalConv	:=	'5'
		OtherWise                
			cModalConv	:=	'1'
	EndCase
EndIf

If lOk
	oWS:dDATEINIC	:=	Date()-30
	oWS:dDATEFIM	:=	Date()
	oWS:GetDateCont()
	aConting	:=	oWS:oWSGETDATECONTRESULT:oWSGETCONT
	        
	If Len(aConting)>0 .And. Empty(aConting[Len(aConting)]:DDATEFIM)
		aConting	:=	{aConting[Len(aConting)]:CCODCONT,;
			aConting[Len(aConting)]:CTIMEFIM,;
			aConting[Len(aConting)]:CTIMEINIC,;
			aConting[Len(aConting)]:CXMOTIVO,;
			aConting[Len(aConting)]:DDATEFIM,;
			aConting[Len(aConting)]:DDATEINIC}
	Else
		aConting	:=	{}
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o status na SEFAZ                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
	lOk := oWS:MONITORSEFAZ()
	cMonitorSEF := oWS:cMonitorSefazResult
	
	If cMonitorSEF<>Nil
		cCodStat	:=	AllTrim(SubStr(cMonitorSEF,At("STATUS:",Upper(cMonitorSEF))+8,3))
	Else
		cCodStat	:=	"999"
	EndIf
	lOperCont	:=	!cCodStat$"107,289,226"
EndIf

If lOk
   	lEnviaOk :=	LeXMLsDir(cURL,cIdEnt,cDir,cAmbiente,cModalidade,cTpArq,cCNPJEnt,cVersao,aConting,lOperCont,cModalConv)
	If lEnviaOk
		AutoNFeTrf(cURL,cIDEnt,@aNotas,cAmbiente,cModalidade,cVersao,@lEnd,cDir,@aNotasC,@aNotasCon,cCNPJEnt,@aXml)
	EndIf

Else
	cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0102+IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	GravaLog(cDetalhe)  
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LeXMLsDir  ³ Autor ³Gustavo G. Rueda      ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Le diretorio para envio dos arquivos.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function LeXMLsDir(cURL,cIdEnt,cDir,cAmbiente,cModalidade,cTpArq,cCNPJEnt,cVersao,aConting,lOperCont,cModalConv)
Local	lRet		:=	.T.
Local	aFiles		:=	{}
Local	nI			:=	0
Local	cAviso		:=	""
Local	cErro		:=	""
Local	cNFe		:=	""
Local	cSerNFe		:=	""
Local 	cStartPath 	:= 	GetSrvProfString("StartPath","")   
Local   cDirJob  	:=	GetSrvProfString("TSMDIRJOB",Space(250))
Local   cDirErro  	:=	GetSrvProfString("TSMDIRERRO","")
Local	cNewFile	:=	""
Local	cExt		:=	""
Local	nHandle		:=	0
Local	cArquivo	:=	""
Local	nTamanho	:=	0
Local	cRetSchema	:=	""
Local	cAvisErr	:=	STR0039+CRLF+CRLF	//"Observações importantes antes da transmissão"
Local	lAvisErr	:=	.F.
Local	lCancel		:=	.F.
Local	lInutil		:=	.F.
Local	cChvNFE		:=	""
Local	cFantasia	:=	""
Local	cDrive		:=	""
Local	cPath		:=	""
Local	lCopied		:=	.F.
Local	cCNPJXML	:=	""  
Local   cLogProc    :=  ""
Local	aFiles2		:=	{}
Local	aInfXML		:=	{}
Local 	lConverteu	:=	.T.
Local	cTpEmis		:=	""
Local 	cTSM_MODALID:= GetSrvProfString("TSM_MODALIDADE","0")
Local	cIdWS		:=	""
Local	cChaveAtu	:=	""
Local	cNFAtu		:=	""
Local	cDigAtu		:=	""
Local	cChaveNxt	:=	""
Local 	cVersArq	:=	""

Private oNfe

aNotas	   			:=	{}
aNotasC	   			:=	{}
aNotasCon  			:=	{}
aXML	   			:=	{}

cStartPath 	:= 	StrTran(cStartPath,"/","\")
cStartPath 	+=	Iif(Right(cStartPath,1)=="\","","\")

cDirJob 	:= 	StrTran(cDirJob,"/","\")
cDirJob 	+=	Iif(Right(cDirJob,1)=="\","","\")
If !ExistDir(cDirJob)
	Makedir(cDirJob)
EndIf

If Empty(cDirErro)
	cDirErro := "\REJEITADOS\"
EndIf
cDirErro 	:= 	StrTran(cDirErro,"/","\")
cDirErro 	+=	Iif(Right(cDirErro,1)=="\","","\")
If !ExistDir(cDirErro)
	Makedir(cDirErro)
EndIf
		
cDir :=	AllTrim(cDirJob)
                                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciono tudo que eh XML e TXT do diretorio para converter por demanda depois, a medida que a entidade vai sendo processada³
//³                                                                                                                            ³
//³Nao faco a conversao de todos, pois quando eh arquivo TXT, nao preciso usar XMLPARSE, ficando mais rapido o processamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFiles	:=	Directory(cDir+"*.TXT","D")
aFiles2	:=	Directory(cDir+"*.XML","D")
For nI := 1 To Len(aFiles2)
	aAdd(aFiles,aFiles2[nI])
Next nI
aSort(aFiles,,,{|x,y| DToC(x[3])+x[4]<DToC(y[3])+y[4]})

If !Empty(cDir) .And. !Empty(aFiles)
	For nI := 1 To Min(50,Len(aFiles))
		cArquivo	:=	""
		cRetSchema	:=	""
		cChvNFE		:=	""
		cFantasia	:=	""
		nTamanho	:=	0
		nHandle		:=	-1
		cLogProc	:=	""
		aInfXML		:=	{}
		lCopiou		:=	.F.
		cNumOut		:=	""
		cTpArq 		:= "1-XML"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetuando a conversao do arquivo texto. Algumas informacoes necessarias sao retornadas pela funcao de conversao,³
		//³  para nao ser necessario utilizar o XMLPARSE                                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SplitPath(cDir+AllTrim(aFiles[nI,1]),@cDrive,@cPath, @cNewFile,@cExt)

		cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0047+" ["+cDir+AllTrim(aFiles[nI,1])+'] ('+Str(nI,4)+'/'+Str(Len(aFiles),4)+').'	//'] (INFO) Processando arquivo ['
		GravaLog(cDetalhe) 		
		
		If "TXT"$cExt
			cTpArq := "2-TXT"

			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0040+" ["+cDir+AllTrim(aFiles[nI,1])+"] "+STR0041+"("+Str(nI,4)+'/'+Str(Len(aFiles),4)+').'	//'] (INFO) Iniciando conversao do arquivo ['###'] para XML. ('
			GravaLog(cDetalhe) 
		
			ConvTxtXml(cNewFile+cExt,cDir,cTpArq,cDrive,@cLogProc,@aInfXML,@lConverteu,cCNPJEnt,cModalidade,cVersao,aConting,cModalConv)
			cLogProc	:=	AllTrim(cLogProc)
			cLogProc	:=	Left(cLogProc,Len(cLogProc))
			
			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0042+" ["+cDir+AllTrim(aFiles[nI,1])+'] '+Iif(lConverteu,STR0043,STR0044)+'. ('+Str(nI,4)+'/'+Str(Len(aFiles),4)+').'	//'] (INFO) Conversao do arquivo ['###'finalizada'###'nao efetuada'
			GravaLog(cDetalhe) 			

			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0046+Iif(Empty(cLogProc),STR0045,cLogProc)+']'	//'                     Aviso:['###'Nenhum'
			GravaLog(cDetalhe)
			
			//Se retornou alguma mensagem de erro na conversao, a mesma nao foi efetuada.
			If !lConverteu
				Loop
			EndIf
			
			cTpArq := "1-XML"
			
			//Troco o nome, pois como pode estar vindo TXT ou XML. Deste ponto para frente, tudo deve ser XML.
			aFiles[nI,1]	:=	StrTran(aFiles[nI,1],".TXT",".XML")
			cExt			:=	".XML"
		EndIf
		
		cNewFile	:=	cNewFile+cExt
		If Empty(cDrive)
			lCopied := __CopyFile(cDir+cNewFile, cStartPath+cNewFile) 
		Else
			lCopied := CpyT2S(cDir+cNewFile,cStartPath)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento efetuado para se nao consegui copiar, espero 10 segundos e tento de novo, se nao conseguir, pulo o arquivo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lCopied
			Sleep(1000)
			If Empty(cDrive)
				lCopied := __CopyFile(cDir+cNewFile, cStartPath+cNewFile) 
			Else
				lCopied := CpyT2S(cDir+cNewFile,cStartPath)
			EndIf
		EndIf

		If !lCopied
			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0048+" ["+AllTrim(cDir+cNewFile)+"]"+STR0049+"["+AllTrim(cStartPath+cNewFile)+'].'	//'] (EM USO) Nao foi possivel copiar o arquivo para o servidor. Tentando copiar de ['###'] para ['
			GravaLog(cDetalhe)
			
		ElseIf !File(cNewFile)
			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0050+" ["+AllTrim(cStartPath+cNewFile)+"] "+STR0051	//'] Nao foi possivel encontrar o arquivo ['###'] no servidor.'
			GravaLog(cDetalhe)

		Else
			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0052+" ["+cDir+cNewFile+"] "+STR0053+" ["+cStartPath+'].'	//'] (INFO) Arquivo ['###'] copiado para o servidor na pasta ['
			GravaLog(cDetalhe)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento efetuado para se nao consegui abrir,  espero 10 segundos e tento de novo, se nao conseguir, pulo o arquivo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nHandle 	:= 	FOpen(cNewFile)
			If nHandle<0
				Sleep(1000)
				nHandle 	:= 	FOpen(cNewFile)
			EndIf
			
			If nHandle>=0
				nTamanho	:= 	Fseek(nHandle,0,FS_END)
				If nTamanho<=0
					cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0054+"["+AllTrim(cNewFile)+"] "+STR0055+str(nTamanho,8)	//'] Arquivo ['###'] com tamanho invalido: '
					GravaLog(cDetalhe)
				EndIf
			Else
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0056+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel abrir o arquivo ['
				GravaLog(cDetalhe)
			EndIf
		EndIf
		
		If !(Left(cTpArq,1)=="1" .And. nHandle>=0 .And. nTamanho>0)
			cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0112+" ["+cNewFile+"] "+STR0113+" ("+cTpArq+") "+STR0114+" ("+Str(nHandle,4)+") "+STR0115+" ("+Str(nTamanho,15)+") "+STR0116	//"Processo encerrado devido ao arquivo"###"nao atender os itens: Tipo"###nao é igual a 1-XML, FERROR:nHandle###e tamanho###nao é valido."
			GravaLog(cDetalhe)
		Else
			FSeek(nHandle,0,FS_SET)
			FRead(nHandle,@cArquivo,nTamanho)
		
			lCancel	:=	Upper(SubStr(cArquivo,1,8) )==Upper("<cancNFe")
			lInutil	:=	Upper(SubStr(cArquivo,1,8) )==Upper("<inutNFe")
			lConsult:=	Upper(SubStr(cArquivo,1,11))==Upper("<consSitNFe")
			
			If Len(aInfXML)==0
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0057+" ["+SubStr(cStartPath,2)+cNewFile+'].'	//'] (INFO) Executando Parse do arquivo ['
				GravaLog(cDetalhe)

				oNfe 	:= XmlParserFile(SubStr(cStartPath,2)+cNewFile,"_",@cAviso,@cErro)
				
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0058+"["+SubStr(cStartPath,2)+cNewFile+"] "+STR0059	//'] (INFO) Parse do arquivo ['###'] finalizado.'
				GravaLog(cDetalhe)

				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0060+Iif(Empty(cAviso),STR0061,cAviso)+']'	//'                     Aviso:['###'Nenhum'
				GravaLog(cDetalhe)

				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0062+Iif(Empty(cAviso),STR0061,cErro)+']'	//'                     Erro :['###'Nenhum'
				GravaLog(cDetalhe)				
			EndIf
			
			If Len(aInfXML)<>0 .Or. ValType(oNfe)=="O"
				cNFe		:=	""
				cSerNFe		:=	""
				cFantasia	:=	""
				cCNPJXML	:=	""
				cAmbXml		:=	""
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao de algumas informacoes da nota fiscal normal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lCancel .And. !lInutil .And. !lConsult
					cNFe   		:=	Iif(Len(aInfXML)<>0,StrZero(Val(aInfXML[1,2]),9),StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_NNF:TEXT),9))
					cSerNFe		:=	Iif(Len(aInfXML)<>0,StrZero(Val(aInfXML[1,3]),3),StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_SERIE:TEXT),3))
					cFantasia	:=	Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,4]),AllTrim(oNfe:_NFE:_INFNFE:_EMIT:_XFANT:TEXT))
					cCNPJXML	:=	Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,5]),AllTrim(oNfe:_NFE:_INFNFE:_EMIT:_CNPJ:TEXT))
					cAmbXml     :=  Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,6]),AllTrim(oNfe:_NFE:_INFNFE:_IDE:_TPAMB:TEXT))
					cTpEmis		:=  Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,7]),AllTrim(oNfe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT))
					cVersArq	:=  Iif(Len(aInfXML)<>0,cVersao,AllTrim(oNfe:_NFE:_INFNFE:_VERSAO:TEXT))
					cIdWS		:=	cSerNFe+cNFe
				
					If Upper("tsmws_")$Upper(cNewFile)	//indica que o arquivo estah vindo de WS e nesta caso tem um formato especial, com ele conseguimos pegar o ID enviado.
						cIdWS	:=	cNewFile
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
						cIdWS	:=	SubStr(cIdWS,1,At(".",cIdWS)-1)
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Somente considera os XMLs da entidade selecionada e o ambiente atual    |                                          
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cFantasia) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml) .Or. cVersao<>cVersArq
						cDetalhe :=""    
					
						If cCNPJEnt<>cCNPJXML

							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0063+"["+AllTrim(cNewFile)+"] "+STR0064+"["+cCNPJEnt+"] "+STR0065+"["+cCNPJXML+"]"+STR0066	//'] (INFO) Processo interrompido porque o arquivo ['###'] nao pertence a entidade. CNPJ Entidade ['###'] e CNPJ do XML ['###']. !! Continuando no proxmio documento !!'
							GravaLog(cDetalhe)

							If !FClose(nHandle)
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+'] (1): FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
								GravaLog(cDetalhe)
								Sleep(1000)	//Se nao conseguir, espero 1- segundos e tento novamente
								If !FClose(nHandle)
									cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+'] (2): FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
									GravaLog(cDetalhe)
								EndIf
							EndIf
							
							If lCopied
								If FErase(cNewFile)==-1
									cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+'] (1): FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
									GravaLog(cDetalhe)
									Sleep(1000)	//Se nao conseguir, espero 1- segundos e tento novamente
									If FErase(cNewFile)==-1
										cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+'] (2): FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
										GravaLog(cDetalhe)
									EndIf
								EndIf
							EndIf
						Else
							If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cFantasia) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
								cDetalhe += (STR0069+cNewFile)+CRLF		//"Arquivo formado incorretamente :"
								cDetalhe += STR0070    	+cNFe		+CRLF	//"Nota : "
								cDetalhe += STR0071   	+cSerNFe	+CRLF	//"Serie : "
								cDetalhe += ":ID="		+cIdWS		+CRLF	//"id: "
								cDetalhe += STR0072 	+cFantasia	+CRLF	//"Empresa : "
								cDetalhe += "CNPJ : "  	+cCNPJXML	+CRLF
								cDetalhe += STR0073+cAmbXml	+CRLF  			//"Ambiente : "
								GravaLog(cDetalhe)         	
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Controle para garantia de processamento do arquivo da versao correta³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cVersao<>cVersArq
								cDetalhe 	+= 	"JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+"Versao do arquivo ["+AllTrim(cNewFile)+"] está diferente da selecionada na aplicação. (Arquivo: "+StrTran(cVersArq,".","")+" # Aplicação: "+StrTran(cVersao,".","")+")."
								GravaLog(cDetalhe, Len(cDetalhe))
							EndIf							
							
							If cAmbXml <> Substr(cAmbiente,1,1)	
								cDetalhe += (STR0074+cNewFile)	//"Arquivo nao pertence ao ambiente corrente :"
								GravaLog(cDetalhe, Len(cDetalhe))
		                    EndIf
		                    
		                    //Apago o arquivo na pasta de destino para copiar novamente com status atualizado.
							If File(cDirErro+cNewFile)
								If FErase(cDirErro+cNewFile)==-1
									cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cDirErro+cNewFile)+'] (1): FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
									GravaLog(cDetalhe)
								EndIf									
							EndIf
							
							//Fecho o arquivo que estou lendo da pasta system
							FClose(nHandle)
							If !FError()==0
								Sleep(1000)	//Se nao consegui fechar o arquivo, espero 10 segundos e tento de novo, se nao conseguir, apresento a mensagem de erro.
        						FClose(nHandle)
					        EndIf
					        
		                    If FError()==0
								//Copio arquivo do system para o diretorio de arquivos com erro.
								If __CopyFile(cNewFile, cDirErro+cNewFile) 
								
									//Apago arquivo da estacao
									If FErase(AllTrim(cDir+cNewFile))==-1
										cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cDir+cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
										GravaLog(cDetalhe)
									EndIf
									
									//Apago arquivo do system
									If FErase(AllTrim(cNewFile))==-1
										cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
										GravaLog(cDetalhe)
									EndIf
								Else
									cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0076+"["+AllTrim(cNewFile)+'] para ['+AllTrim(cDirErro+cNewFile)+'].'	//'] (EM USO) Nao foi possivel copiar o arquivo ['
									GravaLog(cDetalhe)
								EndIF
							Else
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
								GravaLog(cDetalhe)
							EndIf
							
							// Cria Um Log do Erro
							nArq2 := FCreate(cDirErro+StrTran(cNewFile,".XML",".LOG"))
							cHandle2 := "nArq2"
							FWrite(&cHandle2,cDetalhe,Len(cDetalhe))
							FClose(nArq2)
						EndIf
						Loop
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³cTSM_MODALID eh uma chave de INI que permite a alteracao do arquivo recebido pela aplicacao TSM.³
					//|                                                                                                |
					//| Obs: Este tratamento eh somente para XML, pois TXT jah faco no momento da conversao, gerando o |
					//|   XML no formato correto                                                                       |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTSM_MODALID=="1" .And. cTpEmis<>cModalConv
						If !FClose(nHandle)
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
							GravaLog(cDetalhe)
							Sleep(1000)	//Se nao conseguir, espero 1- segundos e tento novamente
							If !FClose(nHandle)
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
								GravaLog(cDetalhe)
							EndIf
						EndIf
						If lCopied
							If FErase(cNewFile)==-1
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
								GravaLog(cDetalhe)
								Sleep(1000)	//Se nao conseguir, espero 1- segundos e tento novamente
								If FErase(cNewFile)==-1
									cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
									GravaLog(cDetalhe)
								EndIf
							EndIf
						EndIf

						cArquivo	:=	GENConvMod(cVersao, cArquivo, Substr(cModalidade,1,1),oNfe,cTpEmis,aConting)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Sobreponho o arquivo antigo pelo novo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cRetSchema	:=	""
						ProcSchema(cURL,cIdEnt,cIdWS,2,cArquivo,@cRetSchema)
						If  !"Schema valido"$cRetSchema
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0117+" ["+cDir+cNewFile+"] "+STR0118+" [Apl:"+AllTrim(cModalidade)+"( Sefaz:"+cModalConv+")"+"]. "+STR0119+cRetSchema	//"Nao foi possivel efetuar a conversao do arquivo###"para o ambiente de contingencia configurado"###"O seguinte erro de schema foi apresentado: "
							GravaLog(cDetalhe)
							Loop
						Else
							MemoWrit(cDir+cNewFile,cArquivo)
							cTpEmis	:=	cModalConv
						EndIf
					EndIf

					If lOperCont .And. !cTpEmis$"2#3#4#5"		//"1-Normal", "2-Contingência Off-line", "3-Contingência SCAN", "1-Ambiente Nacional", "4-Contingência DPEC", "1-Sefaz Virtual RS", "5-Contingencia FS-DA"
						cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0120+cTpEmis+STR0121	//"Autorizada operacao em contingencia, porem os arquivos não estão com a modalidade correta configurada (modalidade do arquivo="###"). A SEFAZ nao esta com o servico operando normalmente, uma modalidade de contingencia deve ser configurada. Os arquivos estão sendo desconsiderados do processamento devido à isso."
						GravaLog(cDetalhe)
						Loop
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³O TPEMIS eh o que estah configurado no arquivo de integracao (TXT ou XML) no formato original, ou;³
					//³alterado conforme configurado na aplicacao, porem para que a aplicacao altere eh necessario que a ³
					//³chave de INI TSM_MODALIDADE esteja como "1"                                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpEmis<>cModalConv
						cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0122+" ["+cTpEmis+"] "+STR0123+" ["+cDir+cNewFile+"] "+STR0124+" [ Apl:"+AllTrim(cModalidade)+"( Sefaz:"+cModalConv+")"+"], "+STR0125	//"A modalidade"###"de transmissao configurada no arquivo da NF-e"###"nao condiz com a configurada na aplicacao"###"ambas devem estar compativeis. O arquivo esta sendo desconsiderado do processamento."
						GravaLog(cDetalhe)
						Loop
					EndIf
					
				ElseIf lCancel
					cNFe		:=	Iif(Len(aInfXML)<>0,SubStr(aInfXML[1,3],26,9),SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,26,9))
					cSerNFe		:=	Iif(Len(aInfXML)<>0,SubStr(aInfXML[1,3],23,3),SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,23,3))
					cChvNFE		:=	Iif(Len(aInfXML)<>0,aInfXML[1,3],oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT)
					cCNPJXML 	:=	Iif(Len(aInfXML)<>0,SubStr(aInfXML[1,3],7,14),SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,7,14))
					cAmbXml  	:= 	Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,2]),AllTrim(oNfe:_CANCNFE:_INFCANC:_TPAMB:TEXT))
					cVersArq	:=  Iif(Len(aInfXML)<>0,cVersao,AllTrim(oNfe:_CANCNFE:_VERSAO:TEXT))
					cIdWS		:=	cSerNFe+cNFe
				
					If "tsmws_"$cNewFile	//indica que o arquivo estah vindo de WS e nesta caso tem um formato especial, com ele conseguimos pegar o ID enviado.
						cIdWS	:=	cNewFile
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
					EndIf

					If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml) .Or. cVersao<>cVersArq
						If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0077+"["+AllTrim(cNewFile)+'].'	//'] (ERRO) Formato incorreto para o arquivo de cancelamento ['
							GravaLog(cDetalhe)
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Controle para garantia de processamento do arquivo da versao correta³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cVersao<>cVersArq
							cDetalhe 	+= 	"JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+"Versao do arquivo texto ["+AllTrim(cNewFile)+"] está diferente da selecionada na aplicação. (Arquivo: "+StrTran(cVersArq,".","")+" # Aplicação: "+StrTran(cVersao,".","")+")."
							GravaLog(cDetalhe, Len(cDetalhe))
						EndIf
						
						//Fecho o arquivo de processamento do system
						If !FClose(nHandle)
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
							GravaLog(cDetalhe)
						EndIf
						
						//Apago o arquivo de processamento do system
						If lCopied
							If FErase(cNewFile)==-1
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
								GravaLog(cDetalhe)
							EndIf
						EndIf
						Loop
					EndIf
	
				ElseIf lInutil
					cNFe	 	:=	Iif(Len(aInfXML)<>0,StrZero(Val(aInfXML[1,2]),9),StrZero(Val(oNfe:_INUTNFE:_INFINUT:_NNFINI:TEXT),9))
					cSerNFe	 	:=	Iif(Len(aInfXML)<>0,StrZero(Val(aInfXML[1,3]),3),StrZero(Val(oNfe:_INUTNFE:_INFINUT:_SERIE:TEXT),3))
					cChvNFE	 	:=	Iif(Len(aInfXML)<>0,SubStr(aInfXML[1,4],3),SubStr(oNfe:_INUTNFE:_INFINUT:_ID:TEXT,3))
					cCNPJXML 	:=	Iif(Len(aInfXML)<>0,aInfXML[1,5],oNfe:_INUTNFE:_INFINUT:_CNPJ:TEXT)
					cAmbXml  	:= Iif(Len(aInfXML)<>0,AllTrim(aInfXML[1,6]),AllTrim(oNfe:_INUTNFE:_INFINUT:_TPAMB:TEXT))
					cVersArq	:=  Iif(Len(aInfXML)<>0,cVersao,AllTrim(oNfe:_INUTNFE:_VERSAO:TEXT))
					cIdWS		:=	cSerNFe+cNFe
				
					If "tsmws_"$cNewFile	//indica que o arquivo estah vindo de WS e nesta caso tem um formato especial, com ele conseguimos pegar o ID enviado.
						cIdWS	:=	cNewFile
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
						cIdWS	:=	SubStr(cIdWS,At("_",cIdWS)+1)
					EndIf

					
					If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml) .Or. cVersao<>cVersArq
						If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0078+"["+AllTrim(cNewFile)+'].'	//'] (ERRO) Formato incorreto para o arquivo de inutilizacao ['
							GravaLog(cDetalhe)
						EndIf
						
						If cCNPJEnt<>cCNPJXML
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0063+"["+AllTrim(cNewFile)+"] "+STR0064+"["+cCNPJEnt+"] "+STR0065+"["+cCNPJXML+"]"+STR0066	//'] (INFO) Processo interrompido porque o arquivo ['###'] nao pertence a entidade. CNPJ Entidade ['###'] e CNPJ do XML ['###']. !! Continuando no proxmio documento !!'
							GravaLog(cDetalhe)
							
						ElseIf cAmbXml <> Substr(cAmbiente,1,1)
							cDetalhe += (STR0074+cNewFile)	//"Arquivo nao pertence ao ambiente corrente :"
							GravaLog( cDetalhe , 100 )
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Controle para garantia de processamento do arquivo da versao correta³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cVersao<>cVersArq
							cDetalhe 	+= 	"JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+"Versao do arquivo texto ["+AllTrim(cNewFile)+"] está diferente da selecionada na aplicação. (Arquivo: "+StrTran(cVersArq,".","")+" # Aplicação: "+StrTran(cVersao,".","")+")."
							GravaLog(cDetalhe, Len(cDetalhe))
						EndIf
						
						//Fecho o arquivo de processamento do system
						If !FClose(nHandle)
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
							GravaLog(cDetalhe)
						EndIf
						
						//Apago o arquivo de processamento do system
						If lCopied
							If FErase(cNewFile)==-1
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
								GravaLog(cDetalhe)
							EndIf
						EndIf
						Loop
					EndIf

				ElseIf lConsult
					/*
					cNFe	:=	SubStr(oNfe:_consSitNFe:_chNFe:TEXT,26,9)
					cSerNFe	:=	SubStr(oNfe:_consSitNFe:_chNFe:TEXT,23,3)
					cChvNFE	:=	oNfe:_consSitNFe:_chNFe:TEXT				
					*/
				EndIf
			Else
				lAvisErr	:=	.T.
				cAvisErr	+=STR0014 +AllTrim(aFiles[nI,1])+CRLF //"Arquivo: "
				If !Empty(cAviso)
					cAvisErr	+= STR0015 +cAviso+CRLF //"AVISO:"
				EndIf
				If !Empty(cErro)
					cAvisErr	+= STR0016 +cErro+CRLF //	"ERRO:"
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacao de schema da nota fiscal normal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lCancel .And. !lInutil .And. !lConsult
				cRetSchema	:=	""
				cDetalhe 	:= "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0079+" "+AllTrim(cSerNFe+cNFe)+":ID="+cIdWS+" "+STR0080+"["+SubStr(cStartPath,2)+AllTrim(aFiles[nI,1])+'].'	//'] (INFO) Executando validacao do schema do XML da NF-e:'###' conforme arquivo ['
				GravaLog(cDetalhe)
				
				ProcSchema(cURL,cIdEnt,cIdWS,2,cArquivo,@cRetSchema)
				
				cDetalhe 	:= "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0081+" "+AllTrim(cSerNFe+cNFe)+":ID="+cIdWS+STR0082+"["+SubStr(cStartPath,2)+AllTrim(aFiles[nI,1])+"] "+STR0083
				GravaLog(cDetalhe)

				cDetalhe 	:= "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0084+"["+Iif(Empty(cRetSchema),STR0085,cRetSchema)+']'	//'                     Retorno :['###'Nenhum'
				GravaLog(cDetalhe)				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se tiver erro de POST, executo a rotina de validacao da conexao com o TSS, com isso³
				//³  faco a constatacao se o mesmo esta realmente inacessivel                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If "WSCERR044"$cRetSchema
					GENIsReady(cURL,cIdEnt,2,.T.,,"TSM_JOB")
				EndIf
				
				//Verifica Schema e notifica caso esteja inválido, movendo para o diretório de erro configurado no INI
				If  !("Schema valido"$cRetSchema .Or. "Cancelamento"$cRetSchema .Or. "Inutilização"$cRetSchema .Or. "Consulta NF"$cRetSchema) .And. !"WSCERR044"$cRetSchema
					If File(cDirErro+cNewFile)
						If FErase(cDirErro+cNewFile)==-1
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cDirErro+cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
							GravaLog(cDetalhe)
						EndIf
					EndIf
					
					//Fecho o arquivo que estou lendo da pasta system
					FClose(nHandle)
					If !FError()==0
						Sleep(1000)	//Se nao consegui fechar o arquivo, espero 10 segundos e tento de novo, se nao conseguir, apresento a mensagem de erro.
      					FClose(nHandle)
			        EndIf
					
					If FError()==0
						If __CopyFile(AllTrim(cNewFile), cDirErro+cNewFile)

							//Apos mover o arquivo do system para a pasta onde esta os arquivos rejeitados, removo da pasta origem.
							If FErase(AllTrim(cDir+cNewFile))==-1
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cDir+cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
								GravaLog(cDetalhe)
							EndIf							
	
							//Apago arquivo do system
							If FErase(AllTrim(cNewFile))==-1
								cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
								GravaLog(cDetalhe)
							EndIf
						Else
							cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0076+"["+AllTrim(cNewFile)+'] para ['+AllTrim(cDirErro+cNewFile)+'].'	//'] (EM USO) Nao foi possivel copiar o arquivo ['
							GravaLog(cDetalhe)
						EndIF
					Else
						cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
						GravaLog(cDetalhe)
					EndIf
                    
					// Cria Um Log do Erro de Schema
					nArq2 := FCREATE(cDirErro+StrTran(cNewFile,".XML",".LOG"))
					cHandle2 := "nArq2"
					FWrite(&cHandle2,cDetalhe,Len(cDetalhe))										
					fClose(nArq2)  

					cDetalhe := Replicate("#",30)
					GravaLog( cDetalhe , 100 )         	
									
					Loop
				Else					
					aAdd(aNotas,{cIdWS,cArquivo,AllTrim(aFiles[nI,1]),cCNPJXML})
				EndIf    

			ElseIf lCancel .Or. lInutil

				cRetSchema	:=	Iif(lCancel,"Cancelamento","Inutilização")
				aAdd(aNotasC,{cIdWS,cArquivo,AllTrim(aFiles[nI,1]),cChvNFE})
                             
			ElseIf lConsult

				cRetSchema	:=	"Consulta NF"
				aAdd(aNotasCon,{cIdWS,cArquivo,AllTrim(aFiles[nI,1]),cChvNFE})

			EndIf
			
			aAdd(aXML,{"Schema valido"$cRetSchema .Or. lCancel .Or. lInutil .Or. lConsult,;
				AllTrim(aFiles[nI,1]),;
				cIdWS,;
				cFantasia,;
				cAmbiente,;
				cModalidade,;
				SubStr(cRetSchema,1,1000)})					
		EndIf

		If nHandle>=0
			FClose(nHandle)
			If !FError()==0
				Sleep(1000)	//Se nao consegui fechar o arquivo, espero 10 segundos e tento de novo, se nao conseguir, apresento a mensagem de erro.
      			FClose(nHandle)
	        EndIf
	        
			If !FError()==0
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0067+"["+AllTrim(cNewFile)+']: FERROR = '+str(ferror(),4)	//'] (EM USO) Nao foi possivel fechar o arquivo ['
				GravaLog(cDetalhe)
			EndIf
			
			If lCopied
				If FErase(cNewFile)==-1
					cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0068+"["+AllTrim(cNewFile)+']: FERROR = '+str(FError(),4)	//'] (EM USO) Nao foi possivel deletar o arquivo ['
					GravaLog(cDetalhe)
				EndIf
			EndIf
		EndIf
	Next nI

	If lAvisErr
		cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+cAvisErr
		GravaLog(cDetalhe)
	EndIf

	DelClassIntF()
Else    
	If 	lJobNfe
		cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0100+cDirJob+STR0101 	//"] (INFO) Nenhum arquivo no diretório ["###"] foi encontrado para transmissão."
		GravaLog(cDetalhe)
	EndIf
	lRet := .F.
EndIf

cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0086+" ("+Str(Len(aNotas)+Len(aNotasC)+Len(aNotasCon),4)+'/'+Str(Len(aFiles),4)+')'	//'] (INFO) Processo de leitura dos arquivos XMLs encerrado. ('
GravaLog(cDetalhe)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AutoNFeTrf³ Autor ³Eduardo Riera          ³ Data ³21.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remessa da Nota fiscal eletronica para o Totvs    ³±±
±±³          ³Service SPED                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Mensagem de retorno                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela da Mbrowse                           ³±±
±±³          ³ExpC2: Serie                                                ³±±
±±³          ³ExpC3: Nota inicial                                         ³±±
±±³          ³ExpC4: Nota final                                           ³±±
±±³          ³ExpC5: Id da entidade empresarial                           ³±±
±±³          ³ExpC6: Ambiente de emissao da NFe                           ³±±
±±³          ³ExpC7: Modalidade de emissao da NFe                         ³±±
±±³          ³ExpC8: Versa da NFe                                         ³±±
±±³          ³ExpL9: Controle de encerramento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AutoNFeTrf(cURL,cIDEnt,aNotas,cAmbiente,cModalidade,cVersao, lEnd,cDir,aNotasC,aNotasCon,cCNPJEnt,aXml,cMonitorSEF)
Local aRetNotas 	:= 	{}
Local cRetorno  	:= 	""
Local cErro     	:= 	""
Local lRetorno  	:= 	.T.
Local nX        	:= 	0
Local nY        	:= 	0
Local nNFes     	:= 	0
Local nXmlSize  	:= 	0
Local dDataIni  	:= 	Date()
Local cHoraIni		:= 	Time()
Local oWs			:=	Nil
Local cDirRec		:=	AllTrim(GetSrvProfString("TSMDIRTRF",""))
Local cSubDir		:=	AllTrim(GetSrvProfString("TSMSUBDIR","2")) 
Local cDirJob		:=	AllTrim(GetSrvProfString("TSMDIRJOB",Space(250))) 
Local cDirErro  	:=	AllTrim(GetSrvProfString("TSMDIRERRO",""))
Local nPos			:=	0
Local cDrive		:=	""
Local cPath			:=	""
Local cNewFile		:=	""
Local cExt			:=	""
Local cErrOutFil	:=	""
Local nZ			:=	0
Local cRecusadas	:=	""
Local lForcaRem		:=	.F.
Local nCotrRem		:=	0
Local nTSM_QTDLOTE	:=	Val(AllTrim(GetSrvProfString("TSM_JOBQTDNFELOTE","50")))
Local nCtdSleep		:=	1
Local nTSM_QTDSLEEP	:=	Val(AllTrim(GetSrvProfString("TSM_JOBQTDSLEEP","3")))
Local nTSM_SEGSLEEP	:=	Val(AllTrim(GetSrvProfString("TSM_JOBSEGSLEEP","3")))

cDir := cDirJob

//Verifica se existe alguma nota a enviar para criar subdiretório
If !Empty(aNotasC) .Or. !Empty(aNotasCon) .Or. !Empty(aNotas)

	If !ExistDir(cDirRec)
		Makedir(cDirRec)
	EndIf
	
	If !SubStr(AllTrim(cDirRec),Len(AllTrim(cDirRec)),1)$"\"
		cDirRec	+=	"\"
	EndIf
	
	If cSubDir=="1"
		cDirRec	+=	DToS(Date())+"_"+StrTran(Time(),":","")
		
		If !SubStr(AllTrim(cDir),Len(AllTrim(cDir)),1)$"\"
			cDir	+=	"\"
		EndIf
		Makedir(cDirRec)
	EndIf

EndIf	
	
If !ExistDir(cDirJob) .And. lJobNfe
	cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0025	//"Totvs SPED Manager"###"O diretório origem dos arquivos a serem transmitidos deve ser informado." 
	GravaLog(cDetalhe)
	Return
ElseIf !SubStr(AllTrim(cDirJob),Len(AllTrim(cDirJob)),1)$"\"
	cDirJob	+=	"\"
	cDir		:=	AllTrim(cDirJob)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transmite as NFe canceladas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aExclArqs	:=	{}
cDetalhe	:=	""
If !Empty(aNotasC)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para jogar no array aRetNotas somente as que estao marcadas para transmissao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetNotas	:=	{}
	For nX:=1 To Len(aNotasC)
		nPos	:=	aScan(aXML,{|aX|aX[3]==aNotasC[nX,1]})
		If aXML[nPos,1]
			aadd(aRetNotas,aNotasC[nX])
		EndIf
	Next nX
	aSort(aRetNotas,,,{|x,y|x[3]<y[3]})
	
	If Len(aRetNotas)>0
	
		oWs:= WsNFeSBra():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()  
		
		For nX := 1 To Len(aRetNotas)
			nY++
			nNFes++
			aadd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())
			oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cID := aRetNotas[nX,1]
			oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= 'Id="'+aRetNotas[nX,4]+'"' 
                             
			aAdd(aExclArqs,{cDir,aRetNotas[nX,3]})
			
			If nY >=nTSM_QTDLOTE .Or. nX == Len(aRetNotas)
				If oWs:CancelaNotas()
					oWs:= WsNFeSBra():New()
					oWs:cUserToken := "TOTVS"
					oWs:cID_ENT    := cIdEnt
					oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
					oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
					nY := 0
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
					//³Rotina de exclusao dos arquivos da pasta origem, pois soh removo se realmente foi para o TSS, caso contrario, mantenho para uma proxima transmissao.³
					//³  Um exemplo de erro, eh que a execucao do metodo remessa retorna erro de POST e o arquivo eh movido mesmo assim.                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
					For nZ := 1 To Len(aExclArqs)
						SplitPath(aExclArqs[nZ,1]+aExclArqs[nZ,2],@cDrive,@cPath, @cNewFile,@cExt)
						cNewFile	:=	cNewFile+cExt
							
						cDetalhe += aExclArqs[nZ,2]+Iif(Len(aExclArqs)>nZ,",","")
						
						If Empty(cDrive)
							If __CopyFile(cDir+cNewFile, cDirRec+cNewFile) 
								FErase(cDir+cNewFile)
							EndIF
						Else
							If CpyT2S(cDir+aRetNotas[nX,3],cDirRec)
								FErase(cDir+aRetNotas[nX,3])
							EndIf
						EndIf

					Next nZ
					GravaLog(STR0103+cDetalhe)	//"Notas de CANCELAMENTO Transmitidas com sucesso: "
					
				Else
					cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0019 // "Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
					GravaLog(cDetalhe)
		        EndIf
			EndIf
		Next nX 
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transmite XMLs consultas NF    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNotasCon)
	aRetNotas	:=	{}
	For nX:=1 To Len(aNotasCon)
		nPos	:=	aScan(aXML,{|aX|aX[3]==aNotasCon[nX,1]})
		If aXML[nPos,1]
			aadd(aRetNotas,aNotasCon[nX])
		EndIf
		
	Next nX
	
	If Len(aRetNotas)>0
		oWs:= WsNFeSBra():New()
		oWs:cUserToken   := "TOTVS"
		oWs:cID_ENT      := cIdEnt
		oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw" 
		For nX := 1 To Len(aRetNotas)
			oWs:cNFECONSULTAPROTOCOLOID := aNotasCon[nX,4]
			If !oWs:ConsultaProtocoloNfe()
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0019 // "Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
				GravaLog(cDetalhe)
			EndIf
		Next nX
	EndIf
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transmite notas fiscais normais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aExclArqs	:=	{}
cDetalhe	:=	""
If !Empty(aNotas)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para jogar no array aRetNotas somente as que estao marcadas para transmissao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetNotas	:=	{}                                                                                                   	
	For nX:=1 To Len(aNotas)
		nPos	:=	aScan(aXML,{|aX|aX[3]==aNotas[nX,1]})
		If aXML[nPos,1]
			aadd(aRetNotas,aNotas[nX])
		EndIf
	Next nX
	aSort(aRetNotas,,,{|x,y|x[3]<y[3]})
	
	If Len(aRetNotas)>0
		oWs:= WsNFeSBra():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
		
		For nX := 1 To Len(aRetNotas)
			lForcaRem	:=	.F.
			nCotrRem++
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para nao transmitir NF-e(s) de outras entidades³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cCNPJEnt<>aRetNotas[nX,4]
				If Empty(cErrOutFil)
					cErrOutFil	:=STR0020 + CRLF //"As notas fiscais abaixo foram recusadas por pertencerem a outra entidade."
				EndIf
				cErrOutFil	+=	aRetNotas[nX,1]+" - CNPJ/CPF: "+aRetNotas[nX,4]+CRLF
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para NF-e maior que 400Kb, pois o limite do WS eh de 500.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !Empty(aRetNotas[nX,2]) .And. nXmlSize+Len(aRetNotas[nX,2])<=400000
				nNFes++
				nY++
				nXmlSize += Len(aRetNotas[nX,2])
				aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
				
				oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cID := aRetNotas[nX,1]
				oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cXML:= aRetNotas[nX,2]
				
				aAdd(aExclArqs,{cDir,aRetNotas[nX,3]})
			
			ElseIf !Empty(aRetNotas[nX,2]) .And. nXmlSize>0
				nX			:=	nX - 1
				nCotrRem	:=	nCotrRem - 1
				lForcaRem	:=	.T.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o nota for maior que o permitido (400kb), transfiro ela para a pasta de rejeitados, pois certamente ira dar erro no WS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				If Empty(cDrive)
					If __CopyFile(cDir+cNewFile,cDirErro+cNewFile) 
						FErase(cDir+cNewFile)
					EndIF
				Else     
					If CpyT2S(cDir+cNewFile,cDirErro)
						FErase(cDir+cNewFile)
					EndIf
				EndIf
				
				cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0087+cDirErro+cNewFile	//"Arquivo muito grande :"
				GravaLog(cDetalhe)
				                    
				// Cria Um Log do Erro de Schema
				nArq2 := FCREATE(cDirErro+cNewFile+".log")
				cHandle2 := "nArq2"
				FWrite(&cHandle2,cDetalhe,Len(cDetalhe))										
				fClose(nArq2)  
				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para garantir a transmissao de um lote com no maximo 400kb ou 50 notas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nY >=nTSM_QTDLOTE .Or. nX == Len(aRetNotas) .Or. nXmlSize>=400000 .Or. lForcaRem) .And. nNFes > 0
			
				cDetalhe 	:= "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+STR0144+AllTrim(Str(nY))+STR0145+AllTrim(Str(nXmlSize))+STR0146	//" Transmitindo lote com "###" NF-e(s) e tamanho total de "###" bytes."
				GravaLog(cDetalhe)
				cDetalhe	:=	""				

				If nXmlSize>0 .And. oWs:Remessa()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento para as NF-e(s) que nao foram transmitidas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len(oWs:oWsRemessaResult:oWSID:cString) <> nY
						cErro := STR0028+CRLF+CRLF	//"As notas abaixo foram recusadas, verifique a rotina 'Monitor' para saber os motivos."
					EndIf

					For nY := 1 To Len(aRetNotas)
						If Len(oWs:oWsRemessaResult:oWSID:cString) <> nY
							If aScan(oWs:oWsRemessaResult:oWSID:cString,aRetNotas[nY,1])==0
								cErro += "NFe: "+aRetNotas[nY,1]+CRLF
							EndIf
						EndIf
					Next nY
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Reinicio do metodo³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oWs:= WsNFeSBra():New()
					oWs:cUserToken 		:= 	"TOTVS"
					oWs:cID_ENT    		:= 	cIdEnt	
					oWS:_URL       		:= 	AllTrim(cURL)+"/NFeSBRA.apw"
					oWs:oWsNFe:oWSNOTAS	:=  NFeSBRA_ARRAYOFNFeS():New()
					nCotrRem			:=	0
					nY 					:= 	0
					nXmlSize 			:= 	0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
					//³Rotina de exclusao dos arquivos da pasta origem, pois soh removo se realmente foi para o TSS, caso contrario, mantenho para uma proxima transmissao.³
					//³  Um exemplo de erro, eh que a execucao do metodo remessa retorna erro de POST e o arquivo eh movido mesmo assim.                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
					For nZ := 1 To Len(aExclArqs)
						SplitPath(aExclArqs[nZ,1]+aExclArqs[nZ,2],@cDrive,@cPath, @cNewFile,@cExt)
						cNewFile	:=	cNewFile+cExt
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Garanto que somente os arquivos que foram realmente transmitidos sejam movidos para a respectiva pasta³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If At(cNewFile,cErro)==0
							
							cDetalhe += aExclArqs[nZ,2]+Iif(Len(aExclArqs)>nZ,",","")
							
							If Empty(cDrive)
								If __CopyFile(cDir+cNewFile, cDirRec+cNewFile) 
									FErase(cDir+cNewFile)
								EndIF
							Else
								If CpyT2S(cDir+aRetNotas[nX,3],cDirRec)
									FErase(cDir+aRetNotas[nX,3])
								EndIf
							EndIf
							
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³As notas que foram recusadas, devem ser transferidas para a pasta de rejeitadas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Else
							If Empty(cDrive)
								If __CopyFile(cDir+cNewFile,cDirErro+cNewFile) 
									FErase(cDir+cNewFile)
								EndIF
							Else     
								If CpyT2S(cDir+cNewFile,cDirErro)
									FErase(cDir+cNewFile)
								EndIf
							EndIf
							
							cRecusadas += aExclArqs[nZ,2]+Iif(Len(aExclArqs)>nZ,",","")
							
							nArq2 := FCREATE(cDirErro+cNewFile+".log")
							cHandle2 := "nArq2"
							FWrite(&cHandle2,STR0105,100)	//"As notas abaixo foram recusadas, verifique a rotina 'Monitor' para saber os motivos."
							fClose(nArq2)  
						EndIf
					Next nZ
					GravaLog("JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0106+cDetalhe)	//"Notas Fiscais Eletronicas Transmitidas com sucesso: "
					If !Empty(cRecusadas)                                                                                                                                                                                                                                             
						GravaLog("JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+STR0032+Iif(Empty(cRecusadas),STR0085,cRecusadas)+STR0133+" ["+cDirErro+"]")	//" As seguintes notas foram recusadas, verifique a rotina 'Monitor' da aplicacao para saber os motivos. Arquivos "###" movidos para a pasta
					EndIf
				Else
					cErro 		:= 	IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
					nX			:=	nX-nCotrRem
					nCotrRem	:=	0
					nY 			:= 	0
					nXmlSize	:= 	0
					
					cDetalhe:= 	"JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0141+" ["+AllTrim(cErro)+"]."		//"Não foi possível efetuar a transmissão do lote anterior devido à um retorno inexperado entre a conexão com o web service. Retorno"
					GravaLog(cDetalhe)
					cDetalhe:= 	"JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0142+AllTrim(Str(nTSM_SEGSLEEP))+STR0143+AllTrim(Str(nCtdSleep))+"/"+AllTrim(Str(nTSM_QTDSLEEP))+"."	//"Devido a este erro, uma nova tentativa de transmissão das NF-e(s) será executada em "###" segundos. Esta é a tentativa "
					GravaLog(cDetalhe)

					nCtdSleep++
	
					If nCtdSleep>nTSM_QTDSLEEP
						DEFAULT cErro := STR0134+AllTrim(Str(nCtdSleep))+"/"+AllTrim(Str(nTSM_QTDSLEEP))+STR0135+" ("+AllTrim(Str(nXmlSize))+")"+STR0140	//"Mesmo após diversas tentativas "###", não foi possível efetuar a transmissão. O lote a ser transmitido superou o limite de 400.000 bytes"###"ou o método 'Remessa' finalizou a conexão por time-out, isso se deve ao tempo de resposta do servidor TSS estar muito alto."
						lRetorno := .F.
						Exit
					EndIf

					Sleep(nTSM_SEGSLEEP*1000)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Reinicio do metodo³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oWs:= WsNFeSBra():New()
					oWs:cUserToken 		:= 	"TOTVS"
					oWs:cID_ENT    		:= 	cIdEnt	
					oWS:_URL       		:= 	AllTrim(cURL)+"/NFeSBRA.apw"
					oWs:oWsNFe:oWSNOTAS	:=  NFeSBRA_ARRAYOFNFeS():New()
					
		        EndIf
		   		aExclArqs	:=	{}
			EndIf
		Next nX
	EndIf

EndIf	

If lRetorno
	cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0032+AllTrim(Str(nNFes,18))+STR0033+IntToHora(SubtHoras(dDataIni,cHoraIni,Date(),Time()))	//"Foram transmitidas "###" nota(s) em "
	GravaLog(cDetalhe)
Else
	cDetalhe := "JOB.TRF.XML - Ent.("+cIDEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0034+" "+STR0016+" "+cErro	//"Houve erro durante a transmissão para o Totvs Services SPED."###"ERRO:"
	GravaLog(cDetalhe)
EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IntToHora ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro em Horas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1: String no Formato "HH:MM"                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Numero de Horas                                     ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IntToHora(nHora,nDigitos)

Local nHoras    := 0 
Local nMinutos  := 0 
Local cHora     := ""             
Local lNegativo := .F.

lNegativo := ( nHora < 0 ) 

nHora     := ABS( nHora ) 

nHoras    := Int(nHora)
nMinutos  := (nHora-nHoras)*60
											
nDigitos := If( ValType( nDigitos )=="N", nDigitos, 2 ) - If( lNegativo, 1, 0 ) 

If nHoras > 99                                                           
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, 3 )+":"+StrZero( nMinutos, 2 )
Else
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, nDigitos )+":"+StrZero( nMinutos, 2 )
Endif

Return(cHora)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SubtHoras ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Numero de Horas entre dois tempos.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Numero de Horas entre duas datas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1: Data Inicial                                        ³±±
±±³          ³ ExpH1: Hora Inicial                                        ³±±
±±³          ³ ExpD2: Data Final                                          ³±±
±±³          ³ ExpH2: Hora Final                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SubtHoras(dDataIni,cHoraIni,dDataFim,cHoraFim)

Local nDias := dDataFim - dDataIni
Local nHoras:= HoraToInt(cHoraFim)-HoraToInt(cHoraIni)

Return(nHoras+(nDias*24))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HoraToInt ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Horas em Inteiro.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Inteiro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: String no Formato "HH:MM"                           ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HoraToInt(cHora,nDigitos)

Local nHoras   
Local nMinutos                            
Local nExtDigit 

nExtDigit := If( ValType( nDigitos ) == "N", nDigitos - 2, 0 ) 
					
nHoras    := Val(SubStr(cHora,1,2 + nExtDigit ))
nMinutos  := Val(SubStr(cHora,4 + nExtDigit,2))/60

Return(nHoras+nMinutos)

 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSMEXP    ºAutor  ³Microsiga           º Data ³  08/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Job para exportacao automatica do XML autorizado do TSS em  º±±
±±º          ³ uma pasta especifica.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function JOBTSMEXP
Local	cURL		:=	GetSrvProfString("TSMADRESS","")
Local	cAtvJobExp	:=	GetSrvProfString("TSM_JOBEXP","2")
Local	nSleepJob	:=	Val(GetSrvProfString("TSM_JOBEXP_SLEEP","30"))
Local	nFlagExp	:=	Val(GetSrvProfString("TSM_JOBEXP_FLAGEXP","1"))
Local	cCNPJs		:=	GetString("TSM_SERVICOS.INI","JOBTSMEXP:JOBTSMEXP():1","[TSM_EXPORTACAO]","TSM_JOBEXP_CNPJ","")
Local	cDirRet		:=	GetSrvProfString("TSM_JOBEXP_DIRRET","RetStatus")
Local	aCNPJs		:=	{}
Local	nX			:=	0
Local	nY			:=	0
Local	cAtivo		:=	""
Local	aEntidades	:=	{}
Local	aRotina		:=	{{"TSMEXPExec",1}}
Local	aCNPJsServ	:=	{}
Local	aResEnt		:=	{}
Local 	cDatahora  	:= 	dTos(date()) +"-"+ Substr(Time(),1,2) + "-" + Substr(Time(),4,2)
Local 	cDirlog    	:=	GetSrvProfString("TSMDIRLOG","")
Local 	lGravaLog  	:= 	Iif(AllTrim(cDirlog)=="",.F.,.T.)
Local	nHandArq 	:= 	Nil
Local	cFunName	:=	""

Private	__lPyme		:=	.F.	//utilizado nas funcoes de EXISTBLOCK E EXECBLOCK
Private lUrlMultEmp	:= 	IIF(Empty (cURL) ,  .T.  ,  .F. ) // Variável para validação se será usado  múltiplos endereços URL  
Private	lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

Set Date British
If lSetExact
	Set Exact on 
EndIf

cDirRet		:=	Iif(Empty(cDirRet),"\RetStatus\",cDirRet)
cDirRet 	:= 	StrTran(cDirRet,"/","\")
cDirRet 	+=	Iif(Right(cDirRet,1)=="\","","\")
If !Empty(cDirRet) .And. !ExistDir(cDirRet)
	MakeDir(cDirRet)
EndIf

If cAtvJobExp=="1"
	
	While !KillApp()
		cHoraIni   	:= "00:00:01"
		cHoraFim   	:= "23:59:59"
		cAtivo     	:= "ON"
		cCNPJs		:=	GetString("TSM_SERVICOS.INI","JOBTSMEXP:JOBTSMEXP():1","[TSM_EXPORTACAO]","TSM_JOBEXP_CNPJ","")
		aCNPJs		:=	Iif(Empty(cCNPJs),{},&("{{'"+StrTran(cCNPJs,",","'},{'")+"'}}"))
		cDirlog    	:=	GetSrvProfString("TSMDIRLOG","")
		lGravaLog  	:= 	Iif(AllTrim(cDirlog)=="",.F.,.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos diretórios utilizados                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDirlog := 	StrTran(cDirlog,"/","\")
		cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
		If !Empty(cDirlog)
			cDirlog := 	StrTran(cDirlog,"/","\")
			cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
		EndIf
		If !ExistDir(cDirLog) .And. lGravaLog
			Makedir(cDirLog)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Iniciando Gravação de log                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGravaLog .And. nHandArq==Nil
			nHandArq := FCreate(cDirLog+"TSMEXP-"+cDatahora+".log")
		EndIf	
		
		If ValType(aCNPJs)=="A" .And.	Len(aCNPJs)>0
			If lUrlMultEmp	//Quando for outro tratamento, a funcao pega as entidades de um DBF local.
				aResEnt := BuscaContr(cURL,aCNPJs,,,.T.)
				//Processo as entidades para buscar o ID de cada uma.
				For nX:=1 To Len(aResEnt)
					oWS := WsSPEDAdm():New()
					oWS:cUSERTOKEN 	:= "TOTVS"
					oWS:_URL       	:= AllTrim(aResEnt[nX,7])+"/SPEDADM.apw"
					oWS:cCNPJ      	:= aResEnt[nX,1]
					oWS:cCPF       	:= aResEnt[nX,2]
					oWS:cIE        	:= aResEnt[nX,3]
					oWS:cUF        	:= aResEnt[nX,6]
		
					If oWs:GetAdmEmpresasId() 
						cIdEnt := oWs:cGetAdmEmpresasIdResult
					Else
						cIdEnt := ""
					EndIf
					
					//Garanto o processamento somente das entidades validas
					If !Empty(cIdEnt)
						aadd(aEntidades,{cIdEnt,AllTrim(aResEnt[nX,7]),aResEnt[nX,1]})	//+ URL
					EndIf
				Next nX

		    Else	//Busco todas as entidades pertencentes aos CNPJs informado no .INI		
				aResEnt		:=	BuscaContr(cURL,aCNPJs,,,.T.)		    
				//Processo as entidades para buscar o ID de cada uma.
				For nX:=1 To Len(aResEnt)
					oWS := WsSPEDAdm():New()
					oWS:cUSERTOKEN 	:= "TOTVS"
					oWS:_URL       	:= AllTrim(cURL)+"/SPEDADM.apw"
					oWS:cCNPJ      	:= aResEnt[nX,1]
					oWS:cCPF       	:= aResEnt[nX,2]
					oWS:cIE        	:= aResEnt[nX,3]
					oWS:cUF        	:= aResEnt[nX,13]
					If oWs:GetAdmEmpresasId() 
						cIdEnt := oWs:cGetAdmEmpresasIdResult
					Else
						cIdEnt := ""
					EndIf
					
					//Garanto o processamento somente das entidades validas
					If !Empty(cIdEnt)
						aAdd(aEntidades,{cIdEnt,cURL,aResEnt[nX,1]})
					EndIf
				Next nX
			EndIf
		       
			If Empty(aEntidades)
				cDetalhe := "JOB.EXP.XML - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0088	//"TSM - JOB Exportação automática não encontrou nenhuma entidade para processamento. Em alguns segundos o serviço será reiniciado, aguarde..."
				GravaLog(cDetalhe,,nHandArq,lGravaLog)
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a Rotina deve ser executada                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				For nX:=1 To Len(aRotina)
					If cAtivo == "ON"
						For nY:=1 To Len(aEntidades)
							cURL		:=	aEntidades[nY,2]
							cFunName	:=	aRotina[nX,1]
							
							&cFunName.(aEntidades[nY,1],aEntidades[nY,3],aRotina[nX,2],cURL,nSleepJob,nFlagExp,cDirRet,nHandArq,lGravaLog)
							
							If nX == 1
								Sleep(10000)
							Else
								Sleep(1000)
							EndIf
						Next nY
					EndIf
				Next nX
			EndIf
		Else
			cDetalhe := "JOB.EXP.XML - Ent.(NULL)  Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0089		//"TSM - JOB Exportacao automatica dos XMLs protocolados pela SEFAZ = OFF"
			GravaLog(cDetalhe,,nHandArq,lGravaLog)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Espera                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 0 To nSleepJob
			Sleep(1000)
			If KillApp()
				Exit
			EndIf
		Next nX

		If KillApp()
			Exit
		EndIf
		
		DelClassIntF()
	EndDo
	If lGravaLog	
		fClose(nHandArq)  
	EndIf
Else
	cDetalhe := "JOB.EXP.XML - Ent.(NULL)  Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0089		//"TSM - JOB Exportacao automatica dos XMLs protocolados pela SEFAZ = OFF"
	GravaLog(cDetalhe,,nHandArq,lGravaLog)
EndIf
DelClassIntF()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSMEXPExecºAutor  ³Microsiga           º Data ³  08/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Job para exportacao automatica do XML autorizado do TSS em  º±±
±±º          ³ uma pasta especifica.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function TSMEXPExec(cIdEnt,cCNPJ,nIDJob,cURL,nSleepJob,nFlagExp,cDirRet,nHandArq,lGravaLog)
Local 	cArqLck     := 	""
Local	lContinua	:=	.T.
Local 	nTotalCount	:= 	0
Local 	nTimes      := 	0
Local	nX			:=	0
Local	nMemory		:=	0
Local	oWS2		:=	Nil
Local	nHandle		:=	0
Local	nHandLck	:=	0
Local	cNewFile	:=	""
Local	aResult		:=	{}
Local	nI			:=	0
Local	nMaxFor		:=	0
Local	aJOBTSM02	:=	{}
Local	cGeraArqs	:=	GetSrvProfString("TSM_JOBEXP_GERAARQS","1")
Local	cDataIni	:=	AllTrim(GetSrvProfString("TSM_JOBEXP_DTINI_FILTRO",""))
Local	lExPE02		:=	ExistBlock("JOBTSM02")
Local	cArquivo	:=	""
Local	nDecodeUTF	:=	Val(AllTrim(GetSrvProfString("TSM_JOBEXP_DECODEUTF8","0")))

Private	__lPyme	    :=	.F.	//utilizado nas funcoes de EXISTBLOCK E EXECBLOCK

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de execucao. Nao permite que o mesmo JOB seja inicializado mais³
//³de uma vez                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeDir(GetPathSemaforo())
cArqLck     := 	GetPathSemaforo()+"TSMEXPExec_"+cIdEnt+StrZero(nIDJob,2)+".LCK"
If File(cArqLck)
   	If (nHandLck := FOpen(cArqLck,16)) < 0
		lContinua := .F.
	EndIf
Else
	If (nHandLck := FCreate(cArqLck)) < 0
		lContinua := .F.
	EndIf
EndIf

If lContinua
	While !KillApp() .And. (nTimes < MAXJOBNOAR .And. nMemory < MAXJOBNOAR) .And. nTotalCount<=500
		PtInternal(1,"JOB EXP XML - TSM - Ent: "+cIdEnt+" - Job: "+StrZero(nIdJob,2)+" - Times: "+StrZero(nTimes,2)+" - Total: "+StrZero(nTotalCount,3))

		cDetalhe := "JOB.EXP.XML(I) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()	//+" "+STR0126	//"Iniciando processamento das exportações de status das NF-e(s) pendentes"
		GravaLog(cDetalhe,,nHandArq,lGravaLog)

		nTimes++
		nMemory++
		aResult  	:= 	{}

		//Recuperando os XMLs autorizados conforme parametros.
		oWS2 := WsNFeSBra():New()
		oWS2:cUSERTOKEN 		:= 	"TOTVS"
		oWS2:_URL 				:= 	AllTrim(cURL)+"/NFeSBra.apw"
		oWS2:cID_ENT       		:= 	cIdEnt
		oWS2:cIDINICIAL    		:= 	""
		oWS2:cIDFINAL      		:= 	Replicate("Z",250)	
		oWS2:dDATADE           	:= 	SToD(cDataIni)
		oWS2:dDATAATE          	:= 	CToD("")
		oWS2:cCNPJDESTINICIAL  	:= 	""
		oWS2:cCNPJDESTFINAL    	:= 	""
		oWS2:nDIASPARAEXCLUSAO 	:= 	0
		oWS2:nFLAG         		:= 	nFlagExp
		If oWs2:FlagRetXMLAutFx()
			aResult  := oWs2:oWSFLAGRETXMLAUTFXRESULT:OWSNOTAS:OWSNFES6
		EndIf
       
        For nX:=1 To Len(aResult)

	        nTimes		:=	0
	        nTotalCount++
	        nHandle		:=	0
	        cArquivo	:=	""

	        If ValType(aResult[nX]:OWSREJ)<>"U"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Condicao 'If cGeraArqs=="1"' utilizada para possibilitar a NAO geracao dos arquivos de retorno quando³
				//³  houver integracao atraves de WS.                                                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	If cGeraArqs=="1"
					cNewFile		:=	"TSSExp_"+cCNPJ+"_"+AllTrim(aResult[nX]:CID)+"_rej.xml"
					nHandle 		:= 	FCreate(cDirRet+cNewFile,0)
				EndIf
				cArquivo		:=	AllTrim(aResult[nX]:OWSREJ:cXML)
	        	
	        	If "<cStat></cStat>"$aResult[nX]:OWSREJ:cXML .And. "<xMotivo></xMotivo>"$aResult[nX]:OWSREJ:cXML
					oWS2:cUSERTOKEN    := "TOTVS"
					oWS2:cID_ENT       := cIdEnt 
					oWS2:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
					oWS2:cIdInicial    := AllTrim(aResult[nX]:CID)
					oWS2:cIdFinal      := AllTrim(aResult[nX]:CID)
					If oWS2:MONITORFX()
						lOk 		:= 	.F.
						oRetorno 	:= 	oWS2:oWsMonitorFxResult
						For nI := 1 To Len(oRetorno:oWSMONITORNFE)
							oXml 		:= 	oRetorno:oWSMONITORNFE[nI]							
							cArquivo	:=	StrTran(cArquivo,"<cStat></cStat>","<cStat>TSS"+SubStr(AllTrim(oXml:cRECOMENDACAO),1,3)+"</cStat>")
							cArquivo	:=	StrTran(cArquivo,"<xMotivo></xMotivo>","<xMotivo>"+SubStr(AllTrim(oXml:cRECOMENDACAO),7)+"</xMotivo>")
						Next nI
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se o tratamento de DECODEUTF8 estiver ligado, devo fazer o encode neste ponto, pois como eu  |
						//|  monto o XML, devo manter o padrao como se tivesse retornado pelo TSS (sem entrar neste IF),³
						//|  assim o tratamento abaixo, funciono para ambos os casos (entrando ou nao neste IF)         |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cArquivo	:=	EncodeUTF8(cArquivo)
					EndIf
	        	EndIf
	        	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento de DECODEUTF8 para os status de rejeicao, pois o TSS devolve utilizando ENCODEUTF8³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	If nDecodeUTF==1
		        	cArquivo	:=	DecodeUTF8(cArquivo)
		        EndIf

			ElseIf ValType(aResult[nX]:OWSNFECANCELADA)=="U"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Condicao 'If cGeraArqs=="1"' utilizada para possibilitar a NAO geracao dos arquivos de retorno quando³
				//³  houver integracao atraves de WS.                                                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	If cGeraArqs=="1"
					cNewFile		:=	"TSSExp_"+cCNPJ+"_"+AllTrim(aResult[nX]:CID)+"_prot.xml"
					nHandle 		:= 	FCreate(cDirRet+cNewFile,0)
				EndIf
				cArquivo		:=	AllTrim(aResult[nX]:OWSNFE:CXMLPROT)
				
			ElseIf !Empty(AllTrim(aResult[nX]:OWSNFECANCELADA:CXMLPROT))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Condicao 'If cGeraArqs=="1"' utilizada para possibilitar a NAO geracao dos arquivos de retorno quando³
				//³  houver integracao atraves de WS.                                                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	If cGeraArqs=="1"
					cNewFile		:=	"TSSExp_"+cCNPJ+"_"+AllTrim(aResult[nX]:CID)+"_canc.xml"
					nHandle 		:= 	FCreate(cDirRet+cNewFile,0)
				EndIf
				cArquivo		:=	AllTrim(aResult[nX]:OWSNFECANCELADA:CXMLPROT)

			EndIf
		
			If nHandle > 0
				FWrite(nHandle,cArquivo)
				FClose(nHandle)
			EndIf
			
			If lExPE02 .And. nHandle>0 .And. aScan(aJOBTSM02,{|aX|aX[1]==AllTrim(aResult[nX]:CID) .And. aX[2]==cArquivo})==0
				aAdd(aJOBTSM02,{AllTrim(aResult[nX]:CID),cArquivo})
			EndIf
		Next nX
		
		If cGeraArqs=="0"
			nX	:=	1
		EndIf
		
		cDetalhe := "JOB.EXP.XML(F) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Times: "+AllTrim(Str(nTimes,10))+" Memory: "+AllTrim(Str(nMemory,10))+ " Date: "+DToS(Date())+" Time: "+Time()+" - Total Exp.:"+StrZero(nX-1,3)
		GravaLog(cDetalhe,,nHandArq,lGravaLog)

		nX	:=	0
		
		If ExistBlock("JOBTSM01")
			cDetalhe := "JOB.EXP.XML(PE.I) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0090	//"Processando ponto de entrada JOBTSM01."
			GravaLog(cDetalhe,,nHandArq,lGravaLog)

			ExecBlock("JOBTSM01",.F.,.F.,{cIdEnt,nIdJob,nTimes,nSleepJob,aResult,cCNPJ})
			
			cDetalhe := "JOB.EXP.XML(PE.I) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0091	//"Finalizando processando do ponto de entrada JOBTSM01."
			GravaLog(cDetalhe,,nHandArq,lGravaLog)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina de espera de processamento - importante para o consumo da CPU    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nIdJob==1
			nMaxFor := IIf(nTimes==0,10,IIf(nTimes==1,nSleepJob,nSleepJob*2))
			If nTimes <> 0
				PtInternal(1,"JOB EXP XML - TSM - Ent: "+cIdEnt+" - Job: "+StrZero(nIdJob,2)+" - Sleeping...("+StrZero(nMaxFor,3)+")")
				
				cDetalhe := "JOB.EXP.XML(S) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()+" "+" - Sleeping...("+AllTrim(Str(nMaxFor,3))+" Seg.)"
				GravaLog(cDetalhe,,nHandArq,lGravaLog)
			EndIf
			For nX := 1 To nMaxFor
  				Sleep(1000)
				If KillApp()
					Exit
				EndIf
			Next nX                                   
		EndIf
	
		DelClassIntf()
 	End		

	If lExPE02
		cDetalhe := "JOB.EXP.XML(PE.I) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0092	//"Processando ponto de entrada JOBTSM02."
		GravaLog(cDetalhe,,nHandArq,lGravaLog)

		ExecBlock("JOBTSM02",.F.,.F.,{lContinua,aJOBTSM02,cCNPJ})
		
		cDetalhe := "JOB.EXP.XML(PE.I) - Ent.("+cIdEnt+"), JOB: "+AllTrim(Str(nIdJob,10))+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0093	//"Finalizando processando do ponto de entrada JOBTSM02."
		GravaLog(cDetalhe,,nHandArq,lGravaLog)
	EndIf
EndIf

If nHandLck>0
	FClose(nHandLck)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³JOBTSMMAILºAutor ³Microsiga            º Data ³  20/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de ONSTART utilizada para enviar e-mail sobre a      º±±
±±º          ³ validade do certificado. Serah enviado no periodo          º±±
±±º          ³ configurado na chave TSM_CERTS_HORAENVIOEMAIL no formato   º±±
±±º          ³ HH:MM:SS ou no start do servico.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function JOBTSMMAIL
Local	cJobCnpj   	:= 	""
Local	cAux		:=	""
Local	nX			:=	1
Local	nW			:=	1
Local	nZ			:=	1
Local	cResul		:=	""
Local	aCnpjs		:=	{}
Local	aEntidades	:=	{}
Local	nPos1		:=	1
Local	aResEnt		:=	{}
Local 	cURL       	:=	GetSrvProfString("TSMADRESS","")
Local	cIdEnt 		:= 	""
Local	cDetalhe	:=	""
Local	oWS			:=	Nil
Local	nSleepJob	:=	10
Local 	nJobs      	:= 	1
Local 	cDirlog    	:=	GetSrvProfString("TSMDIRLOG","")
Local 	cDatahora  	:= 	dTos(date()) +"-"+ Substr(Time(),1,2) + "-" + Substr(Time(),4,2)
Local	nHandArq	:=	Nil
Local	lGravaLog  	:= 	Iif(AllTrim(cDirlog)=="",.F.,.T.)
//Variavel para controlar a hora de inicio do servidor.
Private	cHourUltEmail	:=	Time()

Private lUrlMultEmp	:= 	Iif(Empty(cURL),.T.,.F.)	// Variável para validação se será usado  múltiplos endereços URL  

While !KillApp()
	aCnpjs		:=	{}
	aEntidades	:=	{}
	cDirlog    	:=	GetSrvProfString("TSMDIRLOG","")
	lGravaLog  	:= 	Iif(AllTrim(cDirlog)=="",.F.,.T.)
	nX			:=	1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos diretórios utilizados                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDirlog := 	StrTran(cDirlog,"/","\")
	cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
	If !Empty(cDirlog)
		cDirlog := 	StrTran(cDirlog,"/","\")
		cDirlog +=	Iif(Right(cDirlog,1)=="\","","\")
	EndIf
	If !ExistDir(cDirLog) .And. lGravaLog
		Makedir(cDirLog)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciando Gravação de log                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravaLog .And. nHandArq==Nil
		nHandArq := FCreate(cDirLog+"TSMMAIL-"+cDatahora+".log")
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para outro chave de ini, pois as duas formas podem existir no cliente "TSMJOBCNPJ" e "TMSJOBCNPJ"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cJobCnpj   	:= 	GetString("TSM_SERVICOS.INI","TSM_JOB:TSM_JOB():1","[TSM_TRANSMISSAO]","TMSJOBCNPJ")
	cAux 		:=	GetString("TSM_SERVICOS.INI","TSM_JOB:TSM_JOB():1","[TSM_TRANSMISSAO]","TSMJOBCNPJ")
	cJobCnpj 	:=	Iif(Empty(cAux),cJobCnpj,cAux)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se tiver gravado no TSM.INI, considero ele³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While  nX==1
		If AT(",",cJobCnpj)==0
			cResul		:= 	SubStr(cJobCnpj,nPos1)
			nX			:=	0
	    Else
			cResul	 	:= 	SubStr(cJobCnpj,nPos1,At(",",cJobCnpj )-1) 
		    cJobCnpj 	:= 	SubStr(cJobCnpj,AT("," ,cJobCnpj)+1)          
		EndIf
		
		//somente CNPJs validos e nao repetidos
		If !Empty(cResul) .And. aScan(aCnpjs,{|aX|aX[1]==AllTrim(cResul)})==0
			AADD(aCnpjs,{AllTrim(cResul),"1"})
		Else
			nX			:=	0
	    EndIf
	End
	
	//------------------------------ BUSCA DA ENTIDADE CONFORME CNPJ INFORMADO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validando as Entidades/Empresas à partir dos CNPJs do INI          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aResEnt := BuscaContr(cURL,aCNPJs,,,.T.)
		
	//Processo as entidades para buscar o ID de cada uma.
	For nX:=1 To Len(aResEnt)

		//Funcao que retorna o ID da entidade em uma variavel passada por referencia		
		If lUrlMultEmp	//Quando for outro tratamento, a funcao pega as entidades de um DBF local.
			GENGetIDEnt(AllTrim(aResEnt[nX,7])+"/SPEDADM.apw",aResEnt[nX,1], aResEnt[nX,2],aResEnt[nX,3],aResEnt[nX,6],@cIdEnt,,.F.)
		Else
			GENGetIDEnt(cURL,aResEnt[nX,1],aResEnt[nX,2],aResEnt[nX,3],aResEnt[nX,13],@cIdEnt,,.F.)
		EndIf
		
		//Garanto o processamento somente das entidades validas
		If !Empty(cIdEnt)
			If lUrlMultEmp	//Quando for outro tratamento, a funcao pega as entidades de um DBF local.
				aadd(aEntidades,{cIdEnt,aResEnt[nX,1],AllTrim(aResEnt[nX,7])})
			Else
				aadd(aEntidades,{cIdEnt,aResEnt[nX,1],AllTrim(cURL)})
			EndIf
			cDetalhe	:=	STR0094	//"(Entidade Válida)"
		Else
			cDetalhe	:=	STR0095	//"(Entidade Inválida)"  
			cIdEnt		:=	"NULL"
		EndIf
		cDetalhe := "JOBTSMMAIL    - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" "+STR0096+aResEnt[nX,1]+" "+cDetalhe
		GravaLog(cDetalhe,,nHandArq,lGravaLog)
	Next nX
		
	//------------------------- FIM DO PROCESSAMENTO DA ENTIDADE
     
	If Empty(aEntidades)
		cDetalhe := "JOBTSMMAIL    - Ent.(NULL) Date: "+DToS(Date())+" Time: "+Time()+" "+STR0097+"(" +AllTrim(Str(nSleepJob,2))+" Seg.)"	//"Nenhuma entidade encontrada para processamento, o serviço está sendo reiniciado. Sleeping..."
		GravaLog(cDetalhe,,nHandArq,lGravaLog)

		For nZ := 0 To nSleepJob
			Sleep(1000)
			If KillApp()
				Exit
			EndIf
		Next nZ
	
		Loop
	Else
		For nX := 1 To nJobs
			For nW := 1 To Len(aEntidades)
				cIdEnt  := 	aEntidades[nW][1]
				cCNPJEnt:= 	aEntidades[nW][2]
				cURL	:=	aEntidades[nW][3]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rotina de Envio                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cDetalhe := "JOBTSMMAIL(I) - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nX,2)+") "+STR0127+" "+cCNPJEnt	//Inicio do processamento da entidade com CNPJ/CPF:
				GravaLog(cDetalhe,,nHandArq,lGravaLog)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que trata do envio de e-mail com informacoes do certificado, inclusive sua validade.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SendVldCert(cIdEnt,cURL,nX,nHandArq,lGravaLog)

				cDetalhe := "JOBTSMMAIL(F) - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nX,2)+")"+STR0098+"("+AllTrim(Str(nSleepJob,2))+" Seg.)"
				GravaLog(cDetalhe,,nHandArq,lGravaLog)				

				DelClassIntF()
				
				For nZ := 0 To nSleepJob
					Sleep(1000)
					If KillApp()
						Exit
					EndIf
				Next nZ
			Next nW
		Next nX
	EndIf
End
If lGravaLog	
	fClose(nHandArq)  
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SendVldCertºAutor ³Microsiga           º Data ³  20/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada para enviar e-mail sobre a validade do     º±±
±±º          ³ certificado. Serah enviado no periodo configurado na chave º±±
±±º          ³ TSM_CERTS_HORAENVIOEMAIL no formato HH:MM:SS ou no start doº±±
±±º          ³ servico.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SendVldCert(cIdEnt,cURL,nJob,nHandArq,lGravaLog)
Local	lRet			:=	.T.
Local	aCertificate	:=	{}
Local	nDiasMail		:=	Val(GetSrvProfString("TSM_CERTS_DIASEMAIL","30"))
Local	cMailFrom		:=	AllTrim(GetSrvProfString("TSM_CERTS_EMAILFROM",""))
Local	cHourEnvMail	:=	AllTrim(GetSrvProfString("TSM_CERTS_HORAENVIOEMAIL",""))
Local	dValidade		:=	CToD("  /  /  ")
Local	cAux			:=	""
Local	aTo				:=	{}
Local	cArqMailTemp	:=	"tsm_mailtemp.txt"
Local	cSubject		:=	"!!! "+STR0136+" !!!"	//Certificado ira expirar
Local	cMensagem		:=	""
Local	nHandle			:=	-1
Local	nTamanho		:=	0
Local	cArqMailCont	:=	""
Local	cError			:=	""
Local	cEmailDest		:=	""
Local	nI				:=	0

If nDiasMail<>0 .And. !Empty(cHourEnvMail)	
	If At(";",cMailFrom)>0
		While At(";",cMailFrom)>0
			cAux  		:=	SubStr(cMailFrom,1,At(";",cMailFrom)-1)
			cMailFrom	:=	SubStr(cMailFrom,At(";",cMailFrom)+1)
			aAdd(aTo,cAux)		
		End
		aAdd(aTo,cMailFrom)
	Else
		If Empty(cMailFrom)
			aTo	:=	Nil
		Else
			aTo	:=	{cMailFrom}
		EndIf
	EndIf
	cMailFrom		:=	AllTrim(GetSrvProfString("TSM_CERTS_EMAILFROM",""))

	nHandle	:=	FOpen(cArqMailTemp)
	If nHandle>=0
		nTamanho	:= 	Fseek(nHandle,0,FS_END)
		FSeek(nHandle,0,FS_SET)
		FRead(nHandle,@cArqMailCont,nTamanho)
		FClose(nHandle)	
	EndIf
	
	aCertificate	:=	GENStatCert(cIdEnt,cURL)
	For nI := 1 To Len(aCertificate)
		cError		:=	""
		cMensagem	:=	cArqMailCont
		If Empty(cMensagem)
			cMensagem		:=	STR0107+CRLF+CRLF	//"Este e-mail esta sendo enviado automaticamente pelo TSM Service SOA, portanto nao responda."
			cMensagem		+=	STR0108				//"Este e-mail tem como objetivo informar que o certificado abaixo esta perto do seu prazo de validade e ira expirar logo, portanto para evitar que a emissao de documentos fiscais fique impossibilitada devido a isso, um novo certificado deve ser providenciado imediatamente."
		EndIf
		cMensagem	+=	CRLF+CRLF
		cMensagem	+=	STR0109+aCertificates[nI]:SUBJECT+CRLF+CRLF	//"** Certificado licenciado para: "
	
		cMensagem	+=	STR0110+StrZero(Day(aCertificate[nI]:VALIDFROM),2)+"/"	//"** Periodo de validade: "
		cMensagem	+=	StrZero(Month(aCertificate[nI]:VALIDFROM),2)+"/"
		cMensagem	+=	StrZero(Year(aCertificate[nI]:VALIDFROM),4)+" a "
	
		cMensagem	+=	StrZero(Day(aCertificate[nI]:VALIDTO),2)+"/"
		cMensagem	+=	StrZero(Month(aCertificate[nI]:VALIDTO),2)+"/"
		cMensagem	+=	StrZero(Year(aCertificate[nI]:VALIDTO),4)
	
		dValidade	:=	aCertificate[nI]:VALIDTO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envio de e-mail somente quando inicia o servico ou no prazo determinado na chave de ini TSM_CERTS_HORAENVIOEMAIL em HH:MM:SS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If Date()+nDiasMail>=dValidade .And. Val(SubStr(cHourUltEmail,1,2))==Val(SubStr(Time(),1,2))
			nConnect	:=	GENSmtpConnect(cIdEnt,cURL,aTo,cSubject,cMensagem,@cError,,,@cEmailDest,@cError)
			If !Empty(cError) .Or. nConnect==0
				cDetalhe := "JOBTSMMAIL    - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nJob,2)+") "+STR0128+" ERROR: "+Iif(nConnect<>0,cError,STR0129)	//"Falha no envido do e-mail com as informacoes da validade do certificado."###"Nao foi possivel conectar ao provedor de e-mail, verifique as configuracoes."
				GravaLog(cDetalhe,,nHandArq,lGravaLog)	
			Else
				cDetalhe := "JOBTSMMAIL    - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nJob,2)+") "+STR0130+" '"+Iif(Empty(cMailFrom),cEmailDest,cMailFrom)+"'."	//"E-mail sobre a validade do certificado enviado com sucesso para o(s) destinatario(s)"
				GravaLog(cDetalhe,,nHandArq,lGravaLog)
			EndIf
				
			cHourUltEmail	:=	GENSomaTime(cHourUltEmail,cHourEnvMail)
		Else
			cDetalhe := "JOBTSMMAIL    - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nJob,2)+") "+STR0137+" "+cHourEnvMail+" "+STR0138+"." 	//Um novo envio de e-mail sera efetuado em"###"horas"
			GravaLog(cDetalhe,,nHandArq,lGravaLog)
		EndIf
	Next nI
Else
	cDetalhe := "JOBTSMMAIL    - Ent.("+cIdEnt+") Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nJob,2)+") "+STR0139	//"JOB de envio automatico de e-mail sobre informações do certificado = OFF" 
	GravaLog(cDetalhe,,nHandArq,lGravaLog)
EndIf	
Return lRet
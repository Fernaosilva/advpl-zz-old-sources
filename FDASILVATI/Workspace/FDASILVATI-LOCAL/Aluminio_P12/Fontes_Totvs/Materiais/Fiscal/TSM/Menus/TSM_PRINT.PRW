#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "TSMPRINT.CH" 
#INCLUDE "RPTDEF.CH" 

#DEFINE MAXJOBNOAR 20

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_PRINT ³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Jobs de impressão automática de NFe                         ³±±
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

MAIN Function TSM_PRINT(oPanel,lEnd, oProcess, lJob)  
Local aEntidades := {}
Local aCnpjs     := {}
Local nX         := 1
Local nY         := 1
Local nW         := 1
Local nZ         := 1
Local ww         := 1
Local nJobs      := 1
Local cIdEnt	 :=	""
Local cURL       :=	GetSrvProfString("TSMADRESS","")
Local cJobCnpj   :=	GetString("TSM_SERVICOS.INI","TSM_PRINT:TSM_PRINT():1","[TSM_IMPRESSAO]","TMSPRINTCNPJ","")
Local nSleepJob  := Val(GetSrvProfString("TSMPRINTSLEEP","60"))
Local nPos1      := 1  
Local cResul     := ""           
Local nLastKey   := 0 
Local lKill      := .F.
Local nMinTime   := 10
Local aNaoImpres :=	{}
Local cImpAtu    := AllTrim(GetSrvProfString("TSMPRINTATU","0"))
Local nTSM_VIASDPEC	:=	Val(GetSrvProfString("TSM_VIASDPEC","2"))

Private lUrlMultEmp	:= IIF(Empty (cURL) ,  .T.  ,  .F. ) // Variável para validação se será usado  múltiplos endereços URL  
Private cVerDanfe  := ""
Private cFunName   := ""
Private lJobNfe    := Iif(nSleepJob>=nMinTime,.T.,.F.)
Private cHandle    := ""
Private nBytes     := 0
Private cDetalhe   := ""
Private nArq1
Private cSemaforo  := "tsm_print.lck"
Private	lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

Default lJob    := .T.

Set Date British 
If lSetExact
	Set Exact on 
EndIf

If !ljob
	oProcess:SetRegua1(nSleepJob)
       
	oProcess:IncRegua1("Aguarde...")
	oProcess:IncRegua2("Aguarde...")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o layout de impressao do DANFE.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVerDanfe := AllTrim(GetPvProfString(GetEnvServer(),"VERSAODANFE","DEFAULT","TSM.INI"))
If UPPER(cVerDanfe) == "DEFAULT"
	cFunName := "U_PrtDanfe"
Else
	cFunName := "U_Danfe"+cVerDanfe
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia o loop do serviço de transmição                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !lKill .And. nLastKey <> 27 .And. !File(cSemaforo)
	DelClassIntF()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o Tempo de intervalo cinfigurado.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ConOut("JOBTSMMAIL - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" JOB: ("+Str(nX,2)+") "+STR0098+"("+AllTrim(Str(nSleepJob,2))+" Seg.)")
	nSleepJob 	:=	Val(GetSrvProfString("TSMPRINTSLEEP","60"))
	If nSleepJob<nMinTime
		cDetalhe	:=	"JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+STR0030+AllTrim(Str(nSleepJob,2))+" Seg.)"	//" Intervalo de processamento configurado está inferior ao permitido, deve ser alterado para no mínimo 10 Segundos. O serviço está sendo reiniciado. Sleeping...(" 
		GravaLog(cDetalhe,Len(cDetalhe))

		For nZ := 0 To nSleepJob
			Sleep(1000)
			If KillApp()
				Exit
			EndIf
		Next nZ
		
		Loop
	Else
		cDetalhe	:=	"JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+STR0029	//" Serviço de impressão iniciado corretamente."
		GravaLog(cDetalhe,Len(cDetalhe))
	EndIf
    
    cImpAtu     	:= 	AllTrim(GetSrvProfString("TSMPRINTATU","0"))
    nTSM_VIASDPEC	:=	Val(GetSrvProfString("TSM_VIASDPEC","2"))
	aCnpjs			:=	{}
	aEntidades		:=	{}
	nX				:=	1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para outro chave de ini, pois as duas formas podem existir no cliente "TSMPRINTCNPJ" e "TMSPRINTCNPJ" |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cJobCnpj   	:= 	GetString("TSM_SERVICOS.INI","TSM_PRINT:TSM_PRINT():1","[TSM_IMPRESSAO]","TMSPRINTCNPJ","")
	cAux 		:=	GetString("TSM_SERVICOS.INI","TSM_PRINT:TSM_PRINT():1","[TSM_IMPRESSAO]","TSMPRINTCNPJ","")
	cJobCnpj 	:=	Iif(Empty(cAux),cJobCnpj,cAux)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coletando os CNPJs a serem processados à partir do INI do Server   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While  nX==1
		If At(",",cJobCnpj)==0
			cResul		:=	SubStr(cJobCnpj,nPos1)
			nx:=0
	    Else
			cResul	 	:= 	SubStr(cJobCnpj,nPos1,At(",",cJobCnpj)-1) 
		    cJobCnpj 	:=	SubStr(cJobCnpj,At(",",cJobCnpj)+1)
		EndIf
		
		If !Empty(cResul) .And. aScan(aCnpjs,{|aX|aX[1]==AllTrim(cResul)})==0
			cDetalhe	:=	"JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0005+AllTrim(cResul)	//" Considerar CNPJ:"
	   		GravaLog(cDetalhe,Len(cDetalhe))
	   		
			aAdd(aCnpjs,{AllTrim(cResul),"1"})
		Else
			nX:=0
	    EndIf
	EndDo
	                                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validando as Entidades/Empresas à partir dos CNPJs do INI          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUrlMultEmp		//Quando for outro tratamento, a funcao pega as entidades de um DBF local.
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
				cDetalhe := "JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0006+Iif(Empty(aResEnt[nX,1]),aResEnt[nX,2],aResEnt[nX,1])+STR0031		//"Entidade com o CNPJ/CPF "###" validada com sucesso, habilitado serviço de impressão."
				GravaLog(cDetalhe,Len(cDetalhe))  
			EndIf
		Next nX
	Else	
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
			
			If 	AllTrim(cInscrE + cInscrM) <> ""
				cIdFinal := SlvCont(lSalvou,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,.T.)

				aadd(aEntidades,{cIdFinal,cCNPJ,cURL})

				cDetalhe := "JOBTSMPRINT - Ent.("+cIdFinal+")"+" Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0006+Iif(Empty(cCNPJ),cCPF,cCNPJ)+STR0031	//"Entidade com o CNPJ/CPF "###" validada com sucesso, habilitado serviço de impressão."
				GravaLog(cDetalhe,Len(cDetalhe))
		    Else
				cDetalhe := "JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+" - "+STR0006+Iif(Empty(cCNPJ),cCPF,cCNPJ)+", IE "+cInscrE+" e IM "+cInscrM+STR0032	//"Entidade com CNPJ/CPF "###" não foi validada na aplicação, o serviço para esta entidade não está habilitado."
				GravaLog(cDetalhe,Len(cDetalhe))         
			EndIf 
		Next ww
	EndIf
	
	
	If Empty(aEntidades) 
	
		If !ljob
			oProcess:IncRegua1(STR0008)
			oProcess:IncRegua2(STR0008+STR0009)
	    EndIf
	    
	    cDetalhe	:=	"JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+STR0028	//" Nenhuma entidade encontrada para processamento, o serviço está sendo reiniciado. Sleeping..."
 	 	GravaLog(cDetalhe,Len(cDetalhe))

		Exit
	Else
		For nY := 1 To nJobs
			For nW := 1 To Len(aEntidades)
				cIdEnt  	:= 	aEntidades[nW][1]
				cCNPJEnt	:= 	aEntidades[nW][2]
				cUrl		:=	aEntidades[nW][3]
				aNaoImpres	:=	{}

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rotina de Impressão                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !ljob				
					oProcess:IncRegua1(STR0017)	//"Processando empresas..."
					oProcess:IncRegua2(STR0018)	//"Iniciando servico..."
				EndIF
				aIdPrint:= TSM_PRINTJOB(cIdEnt,cCNPJEnt,cUrl,oPanel,oProcess,lJob,@aNaoImpres,nTSM_VIASDPEC)            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o status para Impresso                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If !ljob
					oProcess:SetRegua2(Len(aIdPrint))    
				EndIf 
							
				If cImpAtu == "0"
					TSM_ATUPRINT(cIdEnt,cCNPJEnt,cUrl,aIdPrint,oPanel,oProcess, lJob,aNaoImpres)
				EndIf			
				If !ljob
					oProcess:IncRegua2(STR0012)
				EndIf
			
				cDetalhe := "JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0011 + cIdEnt + STR0019 + dtoc(date()) + " - "+Time() //"Empresa Processada "###" em : "
				GravaLog(cDetalhe,Len(cDetalhe))         

				cDetalhe	:=	"JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0012+"(1 Seg.)" //"Sleeping..."
		 	 	GravaLog(cDetalhe,Len(cDetalhe))

				Sleep(1000)
				DelClassIntF()	
			Next nW
		Next nY
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Espera                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nZ := 0 To (nSleepJob * 10)
			Sleep(1000/10 )
			
			If !ljob
				oProcess:IncRegua1(STR0020 + Transform(nSleepJob - (nZ/10) ,"@R 9999.99") + STR0021)			//"Aguarde "###" segundos."
			EndIf

			If KillApp() .Or. nLastKey == 27 .Or. lEnd
				lKill := .T.
				Exit
			EndIf
		Next nZ	
	EndIf
EndDo                                                                 

If File(cSemaforo)                                                          
	fErase(cSemaforo)
	cDetalhe	:=	"JOBTSMPRINT - Ent.(NULL)"+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0022	//"Servico encerrado manualmente."
 	GravaLog(cDetalhe,Len(cDetalhe))
EndIf

          
Return(lEnd)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                  Saída para Arquivo Texto                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                         
Static Function Gravalog( cDetalhe, nBytes )

cDetalhe := Left(cDetalhe+Space(nBytes),nBytes)//+CHR(13)+CHR(10)

Conout("[ThreadID:"+AllTrim(Str(ThreadID(),15))+"] "+cDetalhe)
/*
If lGravaLog
	cHandle := "nArq1"
	FWrite(&cHandle,cDetalhe,Len(cDetalhe))
EndIf
*/
Return(.T.)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    TSM_PRINTJOB ³ Autor ³Roberto Souza        ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao principal da rotina, onde eh feita a impressao      ³±±
±±³          ³ do Danfe.                                                  ³±±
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
Function TSM_PRINTJOB(cIdEnt,cCNPJEnt,cURL,oPanel,oProcess, lJob,aNaoImpres,nTSM_VIASDPEC)
Local cRootPath  	:= 	GetSrvProfString("ROOTPATH","")
Local cStartPath 	:= 	GetSrvProfString("STARTPATH","")
Local nVias    		:= 	Val(GetPvProfString(GetEnvServer(),"PRINTVIAS","1","TSM.INI"))
Local cTSM_VIASARQ  := 	GetSrvProfString("TSM_NRVIASARQUIVO","0")	//0=VIAS CONFIGURADO NO TSM.INI, 1=VIAS DO ARQUIVO TXT OU XML
Local aNotas   		:= 	{}
Local aMsg     		:= 	{}
Local nX       		:= 	0
Local nY       		:= 	0
Local lOk      		:= 	.T.
Local aInfImpres 	:= 	{}
Local oWS
Local cImpAtu       := AllTrim(GetSrvProfString("TSMPRINTATU","0"))

Private oXml

Default aNaoImpres		:=	{}
Default	nTSM_VIASDPEC	:=	Val(GetSrvProfString("TSM_VIASDPEC","2"))

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,.F.,"PRINTJOB"))
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN    	:= 	"TOTVS"
	oWS:cID_ENT       	:= 	cIdEnt 
	oWS:_URL          	:= 	AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:cIdInicial    	:= 	""
	oWS:cIdFinal      	:= 	"ZZZZZZZZZZZ"
	oWS:nCondicao     	:= 	0  //Flag de Impressão para consulta - ""-Busca não Impressos / "1"-Busca Impressos
	oWS:nAtualiza     	:= 	Iif(cImpAtu =="2",2,0) //Condição de atualização do Status|| 1 = Atualiza || 0 = Não Atualiza 
	lOk 				:= 	oWS:PRINTSERVICE()
	oXml				:= 	oWS:oWsPrintServiceResult:oWSMONITORNFE

	If lOk
	    For nX := 1 To Len(oXml)
	    	
			If oXml[Nx]:nMODALIDADE==5				//Contingencia DPEC deve imprimir somente a quantidade de vias informada na legislacao.
				nViasXML	:=	nTSM_VIASDPEC
			ElseIf oXml[Nx]:nMODALIDADE==2			//Contingencia OFF-LINE nao imprime nenhuma via, pois a impressao deverah ser manual em papel moeda
				nViasXML	:=	0
			Else
				nViasXML	:=	nVias
			EndIf
	    
	        If cTSM_VIASARQ=="1" .And. Type("oXml["+AllTrim(Str(Nx))+"]:cPATHIMPRESSAO")<>"U" .And. Type("oXml["+AllTrim(Str(Nx))+"]:nNUMERO_VIAS")<>"U" .And. Type("oXml["+AllTrim(Str(Nx))+"]:cFRENTE_VERSO")<>"U"

				If !oXml[Nx]:nMODALIDADE==5	 .And.;		//Contingencia DPEC deve imprimir somente a quantidade de vias informada na legislacao.
					!oXml[Nx]:nMODALIDADE==2			//Contingencia OFF-LINE nao imprime nenhuma via, pois a impressao deverah ser manual em papel moeda
					nViasXML	:=	oXml[Nx]:nNUMERO_VIAS
				EndIf

			    aAdd(aInfImpres,{oXml[Nx]:cID,oXml[Nx]:cPATHIMPRESSAO,nViasXML,oXml[Nx]:cFRENTE_VERSO=="1"})
			Else
				aAdd(aInfImpres,{oXml[Nx]:cID,Nil,nViasXML,Nil})
			EndIf
			
			If aTail(aInfImpres)[3]>0
		    	aadd(aNotas,{ .T.,;
	    			oXml[Nx]:cID,;
	    			IIf(oXml[Nx]:nAMBIENTE==1,STR0023,STR0024),;	//"Produção"###"Homologação"
	    			IIf(oXml[Nx]:nMODALIDADE==1,STR0025,STR0026),;	//"Normal"###"Contingência"
	    			oXml[Nx]:cPROTOCOLO,;
	    			PadR("",100),;
	    			"",;
	    			0,;
	    			aMsg})
	  		Else
	  			aAdd(aNaoImpres,AllTrim(oXml[Nx]:cID))
	  		EndIf			
	    Next nX 
	    
	    If Empty(aNotas)
	    	cDetalhe	:=	"JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" "+STR0013	//"Totvs Sped Manager"###"Nao existem dados para impressao."
	   	 	GravaLog(cDetalhe,Len(cDetalhe))
	    Else
	    	aSort(aNotas,,,{|x,y| x[2]>y[2]})	   
			cFunDanfe := StrTran(cFunName,"U_","")
			If ExistBlock(cFunDanfe)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Força a atualização antes da impressão.                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
   				If cImpAtu == "1"
					TSM_ATUPRINT(cIdEnt,cCNPJEnt,cUrl,aNotas,oPanel,oProcess, lJob,aNaoImpres)
				EndIf
				&cFunName.(cIdEnt,aNotas,cURL,cCNPJEnt,oPanel,.T.,nVias,aInfImpres)
	        Else
			    cDetalhe := STR0027 +cVerDanfe  	//"Layout não disponivel -  "
				GravaLog(cDetalhe,Len(cDetalhe))				
	        	aNotas:={}
	        EndIf
	   EndIf
	Else
		cDetalhe	:=	"JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" "+IIf(Empty(GetWscError(3)) , GetWscError(1) , GetWscError(3))
   	 	GravaLog(cDetalhe,Len(cDetalhe))
	EndIf
EndIf
Return(aNotas)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |TSM_ATUPRINT³ Autor ³Roberto Souza        ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao principal da rotina, onde eh feita a impressao      ³±±
±±³          ³ do Danfe.                                                  ³±±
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
Function TSM_ATUPRINT(cIdEnt,cCNPJEnt,cUrl,aIdPrint,oPanel,oProcess, lJob,aNaoImpres)

Local nX       		:= 	0
Local lOk      		:= 	.T.
Local oWS
Local cNaoImpres 	:= 	""

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,.F.,"PRINTJOB")) .And. (!Empty(aIdPrint) .Or. !Empty(aNaoImpres))
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN    := "TOTVS"
	oWS:cID_ENT       := cIdEnt 
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:nCondicao     := 0  //Flag de Impressão para consulta - 0-Busca não Impressos / 1-Busca Impressos
	oWS:nAtualiza     := 1 //Condição de atualização do Status|| 1 = Atualiza || 0 = Não Atualiza 

	For Nx := 1 To Len(aIdPrint)
		oWS:cIdInicial    := aIdPrint[Nx][2]
		oWS:cIdFinal      := aIdPrint[Nx][2]
		lOk := oWS:PRINTSERVICE()
		If !ljob
			oProcess:IncRegua2(STR0014 + aIdPrint[Nx][2])
		EndIf
		If lOk
			cDetalhe	:=	"Status de atualização do FLAG de impressão retornado pelo TSS com sucesso para o documento " + aIdPrint[Nx][2]
	   	 	GravaLog(cDetalhe,Len(cDetalhe))
	    Else
			cDetalhe	:=	"O seguinte problema foi encontrado ao atualizar o FLAG de impressão no servidor de Web Service: "+IIf(Empty(GetWscError(3)) , GetWscError(1) , GetWscError(3))	//"Totvs Sped Manager"
	   	 	GravaLog(cDetalhe,Len(cDetalhe))
		EndIf
	Next

	Nx	:=	0
	For Nx := 1 To Len(aNaoImpres)
		oWS:cIdInicial    := aNaoImpres[Nx]
		oWS:cIdFinal      := aNaoImpres[Nx]
		lOk := oWS:PRINTSERVICE()
		If !ljob
			oProcess:IncRegua2(STR0014 + aNaoImpres[Nx])
		EndIf
		If nX>1
			cNaoImpres	+=	","+aNaoImpres[Nx]
		Else
			cNaoImpres	+=	aNaoImpres[Nx]
		EndIf
		If !lOk
			cDetalhe	:=	"JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" Erro na execução do WS PRINTSERVICE = "+IIf(Empty(GetWscError(3)) , GetWscError(1) , GetWscError(3))
	   	 	GravaLog(cDetalhe,Len(cDetalhe))
		EndIf
	Next

   	If !Empty(cNaoImpres)
	   	cDetalhe	:=	"JOBTSMPRINT - Ent.("+cIdEnt+")"+" Date: "+DToS(Date())+" Time: "+Time()+" As NF-e(s) com os seguintes IDs não foram impressos devido ao número de vias estar definido como 0 (ZERO): "+cNaoImpres
   	 	GravaLog(cDetalhe,Len(cDetalhe))
   	EndIf
EndIf
Return(aIdPrint)
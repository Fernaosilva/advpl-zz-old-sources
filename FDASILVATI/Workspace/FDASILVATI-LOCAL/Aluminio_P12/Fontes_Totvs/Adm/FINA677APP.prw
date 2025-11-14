#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#Include 'FWMVCDef.ch'
#Include 'FINA677.CH'

Function F677PreLib(lAbono)

Local aArea 			:= GetArea()
Local nSaldo			:= 0
Local lOutraMoed		:= .F.
Local lGerouTitulo 	:= .F.
Local lGerouAbono	:= .F. 
Local nOpcao			:= 1
Default lAbono		:= .F.   

nSaldo 		:= (FLF->FLF_TVLRE1 - (FLF->FLF_TADIA1 + FLF->FLF_TDESC1))
lOutraMoed 	:= (FLF->FLF_TVLRE2 - (FLF->FLF_TADIA2 + FLF->FLF_TDESC2)) > 0 .Or. (FLF->FLF_TVLRE3 - (FLF->FLF_TADIA3 + FLF->FLF_TDESC3)) > 0

If nSaldo > 0 			//Saldo positovo / Contas a pagar
	
	//Obtenho código do fornecedor
	dbSelectArea("RD0")
	RD0->(dbSetOrder(1))	//Filial + Codigo
	If RD0->(MsSeek( xFilial("RD0") + FLF->FLF_PARTIC ))		
		If !lAbono
			If FN677TCP(nOpcao, nSaldo, .F.,RD0->RD0_FORNEC,RD0->RD0_LOJA,RD0->RD0_TIPO == "2")
				lGerouTitulo := .T.
			EndIf
		Else
			If FN677TCP(nOpcao, nSaldo, .T.,RD0->RD0_FORNEC,RD0->RD0_LOJA)
				lGerouAbono := .T.	
			Endif
		EndIF
	Else
		Help(" ",1,"F677NOLIB",,STR0117,1,0)
	EndIf
	
ElseIf nSaldo < 0 		//Saldo negativo / Contas a receber
	nSaldo := nSaldo*-1
	If !lAbono
		If FN677TCR(nOpcao, nSaldo, .F.)
			lGerouTitulo := .T.
		EndIf
	Else
		If FN677TCR(nOpcao, nSaldo, .T.)
			lGerouAbono := .T.	
		EndIf
	EndIf
ElseIf nSaldo == 0 .And. lOutraMoed

	RecLock("FLF",.F.)
	FLF->FLF_STATUS := "7"
	FLF->(MsUnlock())
	
EndIf

If lGerouTitulo

	RecLock("FLF",.F.)
	FLF->FLF_STATUS := "7"
	FLF->(MsUnlock())
	
	F677MsgMail(4,,FLF->FLF_RECPAG)

ElseIf lGerouAbono

	RecLock("FLF",.F.)
	FLF->FLF_ABONO 	:= "1"
	FLF->FLF_DTBAIX := dDataBase
	If !lOutraMoed .Or. (lOutraMoed .And. FLF->FLF_STATMX == "1") //Se não tem outras moedas ou se tem e está finalizada
   		FLF->FLF_STATUS := "8"
   	Else
   		FLF->FLF_STATUS := "7"
	EndIf
	FLF->(MsUnlock())

	If FLF->FLF_STATUS == "8"
		F677MsgMail(5,,) 
	EndIf

EndIf

RestArea(aArea)

Return


#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FN677TCP
Gera titulo no contas a pagar no Financeiro, para o participante que
teve mais gastos do que lhe foi pago no adiantamento 

@author Pedro Alencar
@since 06/11/2013	
@version 11.90
/*/
//-------------------------------------------------------------------
Function FN677TCP(nOpcao,nValor,lAbono,cFornece,cLoja,lExterno)
	Local aArea	:= GetArea()
	Local _aTit		:= {}
	Local lRet		:= .F.
	Local cPrefixo	:= ""
	Local cNaturez	:= ""
	Local cTipo		:= SuperGetMV("MV_RESTPPC",.T.,"DP ")
	Local nDiasUteis := SuperGetMV("MV_RESADDU",.T.,3)
	Local nTamPrf		:= TamSx3("E2_PREFIXO")[1]
	Local nTamNum		:= TamSx3("E2_NUM")[1]
	Local nTamParc	:= TamSx3("E2_PARCELA")[1]
	Local nTamTipo	:= TamSx3("E2_TIPO")[1]
	Local nTamNat		:= TamSx3("E2_NATUREZ")[1]
	Local cNumTit		:= ""
	Local nY			:= 0
	Local aLog		:= {}
	Local dDataVenc 	:= dDataBase 
	Local dDataAux
	Local lOK			:= .T.
	Local nX				:= 0
	Local aCC			:= {}
	Local aAuxSEV	:= {}
	Local aAuxSEZ	:= {}
	Local aRatSEZ	:= {}
	Local aRatSEVEZ := {}
	Local oModel := FWModelActive()
	Local cViagem	:= oModel:GetValue('FLFMASTER','FLF_VIAGEM')
	Local cPresta	:= oModel:GetValue('FLFMASTER','FLF_PRESTA')
	Local cPartic	:= oModel:GetValue('FLFMASTER','FLF_PARTIC')
	
	Default lExterno	:= .F.
	Default nOpcao 	:= 1
	Default lAbono 	:= .F.
	Default cFornece	:= ""
	Default cLoja 	:= ""
	
	cNaturez := Iif(lAbono, SuperGetMV("RESNABP",.T.,""), SuperGetMV("MV_RESNTCP",.T.,""))
				
	lMsErroAuto := .F.
	lMsHelpAuto := .T.
	
	If nOpcao = 1 //Inserir título a pagar
			
		If lExterno
			
			SaveInter() // Salva variaveis publicas
			lOK := F667Externo()
			cPrefixo	:= MV_PAR01 
			cNumTit 	:= MV_PAR02 
			RestInter() // Restaura variaveis publicas
			
		Else
			cPrefixo := Iif(lAbono, SuperGetMV("MV_RESPABN",.T.,"   "), SuperGetMV("MV_RESPFCP",.T.,"   "))
			cNumTit := ProxTitulo("SE2",cPrefixo)
		EndIf
		
		If lOK
		
			//Retorna a data do vencimento 
	      If !lAbono
		        For nY := 1 to nDiasUteis
		              dDataAux := DataValida(dDataVenc + 1)
		              dDataVenc := dDataAux
		        Next nY					
			Endif
			
			_aTit := {}
			AADD(_aTit , {"E2_NUM"    ,PadR(cNumTit,nTamNum)         ,NIL})
			AADD(_aTit , {"E2_PREFIXO",PadR(cPrefixo,nTamPrf)       ,NIL})
			AADD(_aTit , {"E2_PARCELA",Space(nTamParc)               ,NIL})
			AADD(_aTit , {"E2_TIPO"   ,PadR(cTipo,nTamTipo)          ,NIL})
			AADD(_aTit , {"E2_NATUREZ",PadR(cNaturez,nTamNat)       ,NIL})
			AADD(_aTit , {"E2_FORNECE",cFornece                       ,NIL})
			AADD(_aTit , {"E2_LOJA"   ,cLoja                           ,NIL})
			AADD(_aTit , {"E2_EMISSAO",dDatabase                      ,NIL})			
			AADD(_aTit , {"E2_VENCTO" , dDataVenc                   ,NIL})
			AADD(_aTit , {"E2_VENCREA", dDataVenc                   ,NIL})			
			AADD(_aTit , {"E2_EMIS1"  ,dDatabase                      ,NIL})
			AADD(_aTit , {"E2_MOEDA" , 1                               ,NIL})               			
			AADD(_aTit , {"E2_VALOR" , nValor                     	     ,NIL})			
			AADD(_aTit , {"E2_ORIGEM" , "FINA677"  	                ,NIL})
			AADD(_aTit , {"E2_HIST"		, STR0123 + cPresta + STR0124 + cPartic, Nil})
			If lAbono 
				AADD(_aTit , {"E2_SALDO" , 0                            ,NIL})	
				AADD(_aTit , {"E2_BAIXA",dDatabase                     ,NIL})	
			EndIf
			
			//Calcula a proporção do centro de custo para o título.
			If !Empty(cViagem)
				aCC := F677CalcCC(cViagem, nValor)				
			ElseIf !Empty(oModel:GetValue("FLFMASTER","FLF_CC")) //Prestação de contas avulsa não esta relacionada a viagem.
				aAdd(aCC, {oModel:GetValue("FLFMASTER","FLF_CC") , nValor , "100" } )
			EndIf
			//
			If Len(aCC) > 0
				aAdd( aAuxSEV ,{"EV_NATUREZ" , PadR(cNaturez,nTamNat),NIL})
		   aAdd( aAuxSEV ,{"EV_VALOR"   , nValor , Nil })//valor do rateio na natureza
		   aAdd( aAuxSEV ,{"EV_PERC"    , "100"	 , Nil })//percentual do rateio na natureza
		   aAdd( aAuxSEV ,{"EV_RATEICC" , "1"			 , Nil })//indicando que há rateio por centro de custo
		   
		   For nX := 1 To Len(aCC)
		   
			   aAdd( aAuxSEZ ,{"EZ_CCUSTO" ,aCC[nX][1] , Nil })//centro de custo da natureza
			   aAdd( aAuxSEZ ,{"EZ_VALOR"  ,aCC[nX][2] , Nil })//valor do rateio neste centro de custo
			   aAdd( aAuxSEZ ,{"EZ_PERC"		 ,aCC[nX][3] , NIl })
			   aAdd( aRatSEZ,aClone(aAuxSEZ))
			   aSize(aAuxSEZ,0)
			   aAuxSEZ := {}
				Next nX
				
				aAdd(aAuxSEV,{"AUTRATEICC" , aRatSEZ, Nil })//recebendo dentro do array da natureza os multiplos centros de custo
				aAdd(aRatSEVEZ,aAuxSEV)//adicionando a natureza ao rateio de multiplas naturezas
			
				//
				AADD(_aTit ,{"E2_MULTNAT","1"		 	  ,NIL}) 	
				AADD(_aTit ,{"AUTRATEEV" ,aRatSEVEZ,Nil})//adicionando ao vetor aCab o vetor do rateio
			EndIf
			
			BEGIN TRANSACTION
			
			//Chamada da rotina automatica
			//3 = inclusao
			MSExecAuto({|x, y| FINA050(x, y)}, _aTit, 3)
				
			If lMsErroAuto
				MOSTRAERRO()
				lMsErroAuto := .F.
				DisarmTransaction()
				lRet := .F.
			Else
				
				lRet := .T.
				
				If lAbono
					DbSelectArea("SE2")
					RecLock("SE2",.F.)
						SE2->E2_SALDO 	:= 0
						SE2->E2_BAIXA		:= dDatabase
						SE2->E2_STATUS	:= "B"
					SE2->(MsUnLock())
				EndIf
							
				RecLock("FLF")
				FLF->FLF_PREFIX	:= cPrefixo
				FLF->FLF_TIPTIT	:= cTipo
				FLF->FLF_TITULO	:= cNumTit
				FLF->FLF_PARCEL	:= Space(nTamParc)
				FLF->FLF_CLIFOR 	:= cFornece
				FLF->FLF_FLOJA	:= cLoja
				FLF->FLF_RECPAG	:= "P"
				FLF->(MsUnLock())				
			Endif
			
			END TRANSACTION
		Else
			lRet := .F.
			Help(" ",1,"F677NOTIT",,STR0118,1,0)
		EndIf
		
	Else //Excluir 
		lRet := .T.
		//Posiciona no titulo no Financeiro
		DbSelectArea("SE2")
		SE2->(dbSetOrder(1))
		If !Empty(FLF->FLF_TITULO) .AND. SE2->(MsSeek(xFilial("SE2")+FLF->(FLF_PREFIX+FLF_TITULO+FLF_PARCEL+FLF_TIPTIT+FLF_CLIFOR+FLF_FLOJA)))	
			_aTit := {}
			
			BEGIN TRANSACTION
			
			If lAbono
				RecLock("SE2",.F.)	
					SE2->E2_SALDO 	:= SE2->E2_VALOR	
					SE2->E2_BAIXA 	:= ctod("  /  /  ")
					SE2->E2_STATUS	:= " "
				SE2->(MsUnLock())
			EndIf 
			
			AADD(_aTit , {"E2_NUM"    ,FLF->FLF_TITULO		           ,NIL})
			AADD(_aTit , {"E2_PREFIXO",FLF->FLF_PREFIX		           ,NIL})
			AADD(_aTit , {"E2_PARCELA",FLF->FLF_PARCEL                 ,NIL})
			AADD(_aTit , {"E2_TIPO"   ,FLF->FLF_TIPTIT                   ,NIL})
			AADD(_aTit , {"E2_FORNECE",FLF->FLF_CLIFOR	               ,NIL})
			AADD(_aTit , {"E2_LOJA"   ,FLF->FLF_FLOJA                   ,NIL})
		
			//Chamada da rotina automatica
			//5 = Exclusao
			MSExecAuto({|x, y, z| FINA050(x, y , z)}, _aTit, 5,5)
				
			If lMsErroAuto
				MOSTRAERRO()
				lMsErroAuto := .F.
				DisarmTransaction()
				lRet := .F.
			Else
			
				lRet := .T.
				
				RecLock("FLF")
				FLF->FLF_PREFIX	:= ""
				FLF->FLF_TIPTIT	:= ""
				FLF->FLF_TITULO	:= ""
				FLF->FLF_PARCEL	:= ""
				FLF->FLF_CLIFOR 	:= ""
				FLF->FLF_FLOJA	:= ""
				FLF->FLF_RECPAG	:= ""
				FLF->FLF_ABONO	:= ""
				FLF->(MsUnLock())		
								
			Endif
    	
    	END TRANSACTION
    	
    	Endif
	Endif

	RestArea(aArea)
	aSize(aAuxSEZ, 0)
	aSize(aAuxSEV, 0)
	aSize(aRatSEVEZ,0)
	aSize(aRatSEZ, 0)
	aSize(aCC, 0)
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FN677TCR
Gera titulo no contas a receber no Financeiro, quando o participante
gastar menos do que lhe foi adiantado na viagem 

@author Pedro Alencar
@since 06/11/2013	
@version 11.90
/*/
//-------------------------------------------------------------------
Function FN677TCR(nOpcao,nValor,lAbono)
	Local aArea		:= GetArea()
	Local _aTit		:= {}
	Local lRet		:= .F.
	Local cPrefixo	:= ""
	Local cNaturez	:= ""
	Local cTipo		:= SuperGetMV("MV_RESTPPR",.T.,"DP ")	
	Local nDiasUteis := SuperGetMV("MV_RESADDU",.T.,3)
	Local cAuxCli  	:= SuperGetMV("MV_RESCLIP",," ")
	Local nTamPrf		:= TamSx3("E1_PREFIXO")[1]
	Local nTamNum		:= TamSx3("E1_NUM")[1]
	Local nTamParc	:= TamSx3("E1_PARCELA")[1]
	Local nTamTipo	:= TamSx3("E1_TIPO")[1]
	Local nTamNat		:= TamSx3("E1_NATUREZ")[1]
	Local nTamLoja 	:= TamSx3("E1_LOJA")[1]
	Local cNumTit		:= ""
	Local nY			:= 0
	Local nX			:= 0	
	Local cCliente 	:= ""
	Local cLoja 		:= ""
	Local aLog		:= {}
	Local aAuxCli 	:= {}
	Local dDataVenc	:= dDataBase
	Local dDataAux
	Local aCC				:= {}
	Local aAuxSEV		:= {}
	Local aAuxSEZ		:= {}
	Local aRatSEZ		:= {}
	Local aRatSEVEZ:= {}
	Local oModel := FWModelActive()
	Local cViagem	:= oModel:GetValue('FLFMASTER','FLF_VIAGEM')
	Local cPresta	:= oModel:GetValue('FLFMASTER','FLF_PRESTA')
	Local cPartic	:= oModel:GetValue('FLFMASTER','FLF_PARTIC')
	
	Default nOpcao  := 1
	Default lAbono := .F.

	cPrefixo := Iif(lAbono, SuperGetMV("MV_RESPABN",.T.,"   "), SuperGetMV("MV_RESPFCR",.T.,"   "))
	cNaturez := Iif(lAbono, SuperGetMV("RESNABR",.T.,""), SuperGetMV("MV_RESNTCR",.T.,""))
	
	lMsErroAuto := .F.
	lMsHelpAuto := .T.
	
	BEGIN TRANSACTION
	
	If nOpcao = 1 //Inserir título a receber
		//Separa o cliente e loja padrão do parâmetro, em duas strings diferentes	
		aAuxCli := StrToKArr(cAuxCli,"|")
		cCliente := AllTrim(aAuxCli[1])
		If Len(aAuxCli) > 1
			cLoja := AllTrim(aAuxCli[2])
		Else
			cLoja := Space(nTamLoja)
		EndIf
		
		//Verifica se cliente está cadastrado na tabela SA1
		DbSelectArea("SA1")
		SA1->(dbSetOrder(1))	//Filial + Codigo + Loja
		If SA1->(MsSeek(xFilial("SA1") + cCliente + cLoja ))		
						
			//Retorna a data do vencimento 
	      If !lAbono
		        For nY := 1 to nDiasUteis
	          		dDataAux := DataValida(dDataVenc + 1)
	          		dDataVenc := dDataAux
		        Next nY	
			EndIf
						
			cNumTit	:= ProxTitulo("SE1",cPrefixo)
			_aTit := {}
			
			AADD(_aTit , {"E1_NUM"    ,PadR(cNumTit,nTamNum)   ,NIL})
			AADD(_aTit , {"E1_PREFIXO",PadR(cPrefixo,nTamPrf) ,NIL})
			AADD(_aTit , {"E1_PARCELA",Space(nTamParc)         ,NIL})
			AADD(_aTit , {"E1_TIPO"   ,PadR(cTipo,nTamTipo)    ,NIL})
			AADD(_aTit , {"E1_NATUREZ",PadR(cNaturez,nTamNat)  ,NIL})
			AADD(_aTit , {"E1_CLIENTE",cCliente                  ,NIL})
			AADD(_aTit , {"E1_LOJA"   ,cLoja                      ,NIL})
			AADD(_aTit , {"E1_EMISSAO",dDatabase                 ,NIL})
			AADD(_aTit , {"E1_VENCTO" , dDataVenc              ,NIL})
			AADD(_aTit , {"E1_VENCREA", dDataVenc              ,NIL})			
			AADD(_aTit , {"E1_EMIS1"  ,dDatabase                  ,NIL})
			AADD(_aTit , {"E1_MOEDA" , 1                           ,NIL})               
			AADD(_aTit , {"E1_VALOR" , nValor                     ,NIL})			
			AADD(_aTit , {"E1_ORIGEM" , "FINA677"             ,NIL})
			AADD(_aTit , {"E1_HIST"		, STR0123 + cPresta + STR0124 + cPartic, Nil})
			
			If !Empty(cViagem)
				aCC := F677CalcCC(cViagem, nValor)				
			ElseIf !Empty(oModel:GetValue("FLFMASTER","FLF_CC")) //Prestação de contas avulsa não esta relacionada a viagem.
				aAdd(aCC, {oModel:GetValue("FLFMASTER","FLF_CC") , nValor , "100" } )
			EndIf
			//
			If Len(aCC) > 0
				aAdd( aAuxSEV ,{"EV_NATUREZ" , PadR(cNaturez,nTamNat),NIL})
		   aAdd( aAuxSEV ,{"EV_VALOR"   , nValor , Nil })//valor do rateio na natureza
		   aAdd( aAuxSEV ,{"EV_PERC"    , "100"	 , Nil })//percentual do rateio na natureza
		   aAdd( aAuxSEV ,{"EV_RATEICC" , "1"			 , Nil })//indicando que há rateio por centro de custo
		   
		   For nX := 1 To Len(aCC)
		   
			   aAdd( aAuxSEZ ,{"EZ_CCUSTO" ,aCC[nX][1] , Nil })//centro de custo da natureza
			   aAdd( aAuxSEZ ,{"EZ_VALOR"  ,aCC[nX][2] , Nil })//valor do rateio neste centro de custo
			   aAdd( aAuxSEZ ,{"EZ_PERC"		 ,aCC[nX][3] , NIl })
			   aAdd( aRatSEZ,aClone(aAuxSEZ))
			   aSize(aAuxSEZ,0)
			   aAuxSEZ := {}
				Next nX
				
				aAdd(aAuxSEV,{"AUTRATEICC" , aRatSEZ, Nil })//recebendo dentro do array da natureza os multiplos centros de custo
				aAdd(aRatSEVEZ,aAuxSEV)//adicionando a natureza ao rateio de multiplas naturezas
				//
				AADD(_aTit ,{"E1_MULTNAT","1"	,NIL}) 	
			EndIf
			
			//Chamada da rotina automatica
			//3 = inclusao
			MSExecAuto({|x,y,z,a| FINA040(x,y,z,a)}, _aTit, 3,/**/,aRatSEVEZ)
				
			If lMsErroAuto
				MOSTRAERRO()
				lMsErroAuto := .F.
				DisarmTransaction()
				lRet := .F.
			Else
				If lAbono
					DbSelectArea("SE1")
					RecLock("SE1",.F.)
						SE1->E1_SALDO 	:= 0
						SE1->E1_BAIXA		:= dDatabase
						SE1->E1_STATUS	:= "B"
					SE1->(MsUnLock())
				EndIf
				
				lRet := .T.
				//Atualiza os campos da prestação de contas
				RecLock("FLF",.F.)
				FLF->FLF_PREFIX	:= cPrefixo
				FLF->FLF_TIPTIT	:= cTipo
				FLF->FLF_TITULO	:= cNumTit
				FLF->FLF_PARCEL	:= Space(nTamParc)
				FLF->FLF_CLIFOR  := cCliente
				FLF->FLF_FLOJA	:= cLoja
				FLF->FLF_RECPAG	:= "R"
				FLF->(MsUnLock())		
			Endif										
		Else
			lRet := .F.
			Help(,,"FN677TCR",,"Cliente padrão não cadastrado na tabela SA1.", 1, 0 ) 					
		Endif	
	Else //Excluir
		lRet := .T.
		//Posiciona no titulo no Financeiro
		DbSelectArea("SE1")
		SE1->(dbSetOrder(1))
		If !Empty(FLF->FLF_TITULO) .AND. SE1->(MsSeek(xFilial("SE1")+FLF->(FLF_PREFIX+FLF_TITULO+FLF_PARCEL+FLF_TIPTIT+FLF_CLIFOR+FLF_FLOJA)))	
			_aTit := {}
			If lAbono
				RecLock("SE1",.F.)
					SE1->E1_SALDO 	:= SE1->E1_VALOR	
					SE1->E1_BAIXA 	:= cToD("  /  /  ")
					SE1->E1_STATUS 	:= " "
				SE1->(MsUnLock())
			EndIf 
						
			AADD(_aTit , {"E1_NUM"    ,FLF->FLF_TITULO		           ,NIL})
			AADD(_aTit , {"E1_PREFIXO",FLF->FLF_PREFIX		           ,NIL})
			AADD(_aTit , {"E1_PARCELA",FLF->FLF_PARCEL                 ,NIL})
			AADD(_aTit , {"E1_TIPO"   ,FLF->FLF_TIPTIT                   ,NIL})
			AADD(_aTit , {"E1_CLIENTE",FLF->FLF_CLIFOR	               ,NIL})
			AADD(_aTit , {"E1_LOJA"   ,FLF->FLF_FLOJA                   ,NIL})
		
			//Chamada da rotina automatica
			//5 = Exclusao
			MSExecAuto({|x, y, z| FINA040(x, y , z)}, _aTit, 5,5)
				
			If lMsErroAuto
				MOSTRAERRO()
				lMsErroAuto := .F.
				DisarmTransaction()
				lRet := .F.
			Else
				
				lRet := .T.
				
				RecLock("FLF")
				FLF->FLF_PREFIX	:= ""
				FLF->FLF_TIPTIT	:= ""
				FLF->FLF_TITULO	:= ""
				FLF->FLF_PARCEL	:= ""
				FLF->FLF_CLIFOR 	:= ""
				FLF->FLF_FLOJA	:= ""
				FLF->FLF_RECPAG	:= ""
				FLF->FLF_ABONO	:= ""
				FLF->(MsUnLock())		
			
			Endif
    	Endif    	
	Endif
    	
	END TRANSACTION		
	
	aSize(aCC, 0)
	aSize(aAuxSEV,0)		
	aSize(aAuxSEZ,0)		
	aSize(aRatSEZ,0)		
	aSize(aRatSEVEZ,0)
	
	RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F667FilApAdt
Pergunte do Serie e Nota Fiscal do Fornecedor

@author Jose Domingos Caldana Jr

@since 05/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function F667Externo()

Local cSerie		:= Replicate (" ", Len(FLF->FLF_PREFIXO)) 
Local cNFiscal	:= Replicate (" ", Len(FLF->FLF_TITULO)) 
Local lContinua 	:= .T. 
Local aPerguntas	:= {}
Local aParam		:= {}

MV_PAR01 := cSerie
MV_PAR02 := cNFiscal

Aadd(aPerguntas,{9,STR0119	,150,7,.F.})  //"Informe a Série e o número da Nota Fiscal do Terceiro."
Aadd(aPerguntas,{1,STR0120	, cSerie  ,"@!",'.T.',,".T.",30, .F.}) //"Série"
Aadd(aPerguntas,{1,STR0121	, cNFiscal ,"@!",'.T.',,".T.",60, .F.}) //"Nota Fiscal"
 
lContinua := ParamBox( aPerguntas,STR0039,aParam,{||.T.},,,,,,FunName(),.F.,.T.) 		//"Parâmetros"

//-----------------------------------------------------------
// Garantindo que os valores do parambox estarão nas devidas variáveis MV_PARXX
//-----------------------------------------------------------
If lContinua
		MV_PAR01 := aParam[2]
		MV_PAR02 := aParam[3]
Endif

Return lContinua


/*/{Protheus.doc} F677CalcCC
Realiza calculo de proporção do centro de custo para a prestação de contas.
@author William Matos Gundim Jr.
@param cViagem = Código da viagem.
@param nTotal = Valor total.
@since 13/08/2014	
@version 12
/*/
Function F677CalcCC(cViagem, nTotal)
Local aArea		:= GetArea()
Local nValCC	:= 0
Local nTotPor	:= 0
Local nPorCC	:= 0
Local aRet			:= {}
Local nX				:= 0

dbSelectArea('FLH')
FLH->(dbSeek( xFilial("FLH") + cViagem ))
//
While !FLH->(Eof()) .AND. xFilial('FLH') + FLH->FLH_VIAGEM  == (xFilial('FLH') + cViagem)
					
	If (nPos := Ascan(aRet,{|x| x[1]== FLH->FLH_CC})) > 0
		aRet[nPos][3] := aRet[nPos][3] + FLH->FLH_PORCEN //Acumula porcentagem do CC.
	Else
		aAdd(aRet, {FLH->FLH_CC, 0, FLH->FLH_PORCEN} )	
	EndIf
	nTotPor += FLH->FLH_PORCEN
	FLH->(dbSkip())
	
EndDo			

For nX := 1 To Len(aRet)

	aRet[nX][3] := Round((aRet[nX][3] * 100) 		/ nTotPor,2) //Calcula o total que a porcentagem total representa em 100%.
	aRet[nX][2]	:= (aRet[nX][3] * nTotal)/ 100  //Calcula o total em valor que a porcentagem acima representa. 

Next nX

RestArea(aArea)
Return aRet


		
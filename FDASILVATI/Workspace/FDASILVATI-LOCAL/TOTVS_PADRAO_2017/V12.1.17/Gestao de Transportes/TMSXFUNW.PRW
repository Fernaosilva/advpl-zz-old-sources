#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

//Programa responsável por agrupar as funções resposta para as mensagens vindas do webservice

//-- Diretivas indicando as colunas para Matriz de Prioridades de Entrega
#DEFINE PE_QTDCOL 5         
#DEFINE PE_CODPRI 1
#DEFINE PE_TIPPRI 2                          
#DEFINE PE_DEPRI  3
#DEFINE PE_ATEPRI 4
#DEFINE PE_CORPRI 5 

//-- Diretivas indicando as colunas dos documentos da viagem Do TMSA141
#DEFINE VGSTATUS	 1
#DEFINE VGSTROTA	 2
#DEFINE VGMARCA	 3
#DEFINE VGSEQUEN	 4
#DEFINE VGARMAZE	 5
#DEFINE VGLOCALI	 6                                           
#DEFINE VGFILDOC	 7
#DEFINE VGDOCTO	 8
#DEFINE VGSERIE	 9
#DEFINE VGQTDVOL	15
#DEFINE VGPLIQUI	17
#DEFINE VGVIAGEM	20
#DEFINE VGDOCROT	30	//-- Codigo que identifica a q rota pertence o documento

//-- Diretivas indicando as colunas dos documentos da viagem
#DEFINE CTSTATUS	 1
#DEFINE CTSTROTA	 2
#DEFINE CTMARCA	 3
#DEFINE CTSEQUEN	 4
#DEFINE CTARMAZE	 5
#DEFINE CTLOCALI	 6
#DEFINE CTFILDOC	 7
#DEFINE CTDOCTO	 8
#DEFINE CTSERIE	 9
#DEFINE CTREGDES	10                                           
#DEFINE CTDATEMI	11
#DEFINE CTPRZENT	12
#DEFINE CTNOMREM	13
#DEFINE CTNOMDES	14
#DEFINE CTQTDVOL	15
#DEFINE CTVOLORI	16
#DEFINE CTPLIQUI	17
#DEFINE CTPESOM3	18
#DEFINE CTVALMER	19
#DEFINE CTVIAGEM	20
#DEFINE CTSEQDA7	21
#DEFINE CTSOLICI	22			//-- DUE_NOME
#DEFINE CTENDERE	23			//-- DUE_END
#DEFINE CTBAIRRO	24			//-- DUE_BAIRRO
#DEFINE CTMUNICI	25			//-- DUE_MUN
#DEFINE CTDATSOL	26			//-- DT5_DATSOL
#DEFINE CTHORSOL	27			//-- DT5_HORSOL
#DEFINE CTDATPRV	28			//-- DT5_DATPRV
#DEFINE CTHORPRV	29			//-- DT5_HORPRV
#DEFINE CTDOCROT	30			//-- Codigo que identifica a q rota pertence o documento
#DEFINE CTBLQDOC	31			//-- Tipos de bloqueio do documento
#DEFINE CTNUMAGE	32			//-- Numero do Agendamento( Carga Fechada ).
#DEFINE CTITEAGE	33			//-- Item do Agendamento( Carga Fechada ).
#DEFINE CTSERTMS	34			//-- Tipo do Servico.
#DEFINE CTDESSVT	35			//-- Descricao do Servico.
#DEFINE CTESTADO	36
#DEFINE CTDATENT	37
#DEFINE CTUNITIZ	38
#DEFINE CTCODANA	39

#DEFINE NPOSQTDVOL  02
#DEFINE NPOSVALFRE  03
#DEFINE NPOSVALOR   04
#DEFINE NPOSPESO    05
#DEFINE NPOSPESOM3  06
#DEFINE NPOSMETRO3  07
#DEFINE NPOSDOCTOS  08

//-- TMSA200A - Calculo do Lote
#DEFINE LTMARCA  1 
#DEFINE LTCORBRW 2
#DEFINE LTFILORI 3
#DEFINE LTLOTNFC 4
#DEFINE LTDATLOT 5
#DEFINE LTHORLOT 6
#DEFINE LTQTDLOT 7
#DEFINE LTTIPLOT 8
#DEFINE LTSTALOT 9
#DEFINE LTRATEIO 10
#DEFINE LTBACRAT 11
#DEFINE LTCRIRAT 12
#DEFINE LTPRORAT 13
#DEFINE LTORIRAT 14
#DEFINE LTCALRAT 15
#DEFINE LTTABRAT 16
#DEFINE LTTIPRAT 17
#DEFINE LTTPLOTE 18 
#DEFINE LTNUMNFC 19
#DEFINE LTSERNFC 20
#DEFINE LTCLIREM 21
#DEFINE LTLOJREM 22

#DEFINE NROCPOS  22

Static aDadosZona := {}                       
Static aDadosSetor:= {}
Static cNumTmp    := ''    //Numero da programacao temporaria
Static cSeqPrg    := ''    //Sequencia da programacao 
Static cSeqEnt    := ''    //Sequencia de Entrega dos Documentos de Transporte
Static __TotalOff := .T.
Static aRegDF8    := {}
Static aRegVgeInt := {}
Static lTmsa029   := FindFunction("TMSA029USE") 
Static aCliRestri := {} 	// Recebe os Clientes Restritos
Static lPesqRes   := .F.
Static dDtPrvIni  := ''
Static dDtPrvFim  := ''
Static dDtEmiIni  := ''
Static dDtEmiFim  := ''
Static lPerfPrg   := .F. //Performance Programacao 
Static RegID      := ""
Static ViagID     := ""

Static _dePara := {{"publishReleasedTrip","_NS2_publishReleasedTrip"}}
//De-para automático do atributo para o campo
Static _deParaDJZ := {{"basketSourceId" 				,"DJZ_BSSRID"},;
							{"regionSourceId" 			,"DJZ_RGSRID"},;
							{"identifier" 				,"DJZ_VIAGID"},;
							{"freightValue" 				,"DJZ_VLFRET"},;
							{"carrierId" 					,"DJZ_TRANSP"},;
							{"vehicleId" 					,"DJZ_CDVEIC"},;
							{"vehicleDescription" 		,"DJZ_NMVEIC"},;
							{"truckLicensePlate" 		,"DJZ_PLVEIC"},;
							{"truckStateLicensePlate" 	,"DJZ_UFPLVC"},;
							{"truckStatusId" 				,"DJZ_SITVEI"},;
							{"truckDescriptionStatus" 	,"DJZ_DSSTVE"},;
							{"truckAxlesQuantity" 		,"DJZ_QTEIXO"},;
							{"tripClassificationSourceId","DJZ_CLASSI"}}
//De-para automático do atributo para o campo							
Static _deParaDJY := {{"identifier"				,"DJY_UNIDID"},;
							{"RegionalSourceId"		,"DJY_RGSRID"},;
							{"Viagem"					,"DJY_VIAGID"},;
							{"orderSourceId"			,"DJY_ORSRID"},;
							{"orderTypeSourceId"		,"DJY_ORTPID"},;
							{"orderItemSourceId"		,"DJY_ORITID"},;
							{"productSourceId"		,"DJY_PRODID"},;
							{"sequenceComposition"	,"DJY_COMPSQ"},;
							{"quantity"				,"DJY_QTDE"},;
							{"price"					,"DJY_PRECO"},;
							{"deliveryDate"			,"DJY_DTENTR"},;
							{"integrationSource"		,"DJY_ORIGEM"}}
//De-para automático do atributo para o campo
Static _deParaDK0 := {{"basketSourceId" 				 ,"DK0_IDCESTA"},;
							{"regionSourceId" 			 ,"DK0_REGID"},;
							{"identifier" 				 ,"DK0_VIAGID"},;
							{"carrierId" 				 ,"DK0_TRANSP"},;
							{"vehicleId" 				 ,"DK0_TIPVEI"},;
							{"vehicleDescription" 		 ,"DK0_DESTIP"},;
							{"truckLicensePlate" 		 ,"DK0_PLACA"},;
							{"truckStateLicensePlate" 	 ,"DK0_ESTPLA"},;
							{"truckAxlesQuantity" 		 ,"DK0_QTDEIX"}}
//De-para automático do atributo para o campo
Static _deParaDK1 := {{"identifier" 				    ,"DK1_UNIDID"},;
							{"orderSourceId"            ,"DK1_PEDIDO"},;
							{"RegionalSourceId" 		,"DK1_REGID"},;
							{"orderItemSourceId" 		,"DK1_ORITID"},;
							{"Viagem" 				    ,"DK1_VIAGID"},;
							{"orderSourceId" 			,"DK1_PEDROT"},;
							{"productSourceId" 			,"DK1_PRODUTO"},;
							{"quantity" 				,"DK1_QTD"},;
							{"price" 		            ,"DK1_PRECO"},;
							{"deliveryDate" 		    ,"DK1_DATENT"},;
							{"integrationSource" 	    ,"DK1_ORIGEM"}}
/*/{Protheus.doc} TMSXFUNWADD
	Responsável por registrar a viagem publicada pelo cockpit logístico
@author siegklenes.beulke
@since 01/09/2016
@version 1.0
@param oXml, object, Xml da mensagem recebido
@param cConteudo, characters, String por referencia da mensagem recebida
@example
(examples)
@see (links_or_references)
/*/							
Function TMSXFUNWADD(oXml,cConteudo)
	Local nX
	Local nY
	Local nZ
	Local aViagens := {}
	Local aViagensObj := {}
	Local aPedidos := {}
	Local aPedidosObj := {}
	Local aDoc
	Local nMessageId
	Local aThreads
	Local cEnvServer	
	Local cComputerName
	Local aJobs := {}
	Local lGeraCarga := (SuperGetMv("MV_CPLAUT",.F.,"2") == "1")
	Local cRota1
	Local cRota2
	Local cRota3
	Local lColEnt := .F.
	Local aDJX := {}
	Local cSerTms
	Local cFilTms
	Local lEntTr := SuperGetMv("MV_CPLENT",.F.,"2") == "1"
	Local nPos
	Local aDudId
	Local cStRota := "1"
	Local lPodeInserir := .T. //Impedir que duas threads insiram o mesmo registro em paralelo
	Local cSeq := "00"
	Local lExfunW02 := ExistBlock("TMSXFUNW02") // Permite a alteração da rota.
	Local cRotaPE := ""
	Local cRota
	Local aLoads
	Local aStops
	Local oAcao
	Local aAcoes := {}
	Local cOrSrId
	Local lRet := .T.
	Local nMotivo := 0
	Local cDuds := ""
	Local cDocs := ""
	Local aQtdDjy := {}
	Local oRota
	Local aPedUnload := {}
	Local aRota
	Local cSeqDJU
	Local cAlSql
	Local cData
	Local cHora
	Local cQry := ""
	Local cAls := ""
	Local lInclui := .T.
	Local lLibViagem := (SuperGetMV("MV_CPLLVA",.F.,"2") == "1")
	Local cCPLUMIt   := SuperGetMv("MV_CPLUMIT",.F.,"1") // Indica a UM do produto a ser considerada na integração com o CPL
	Local cProduto   := ""
	Local nTamItem   := TamSX3("C6_ITEM")[1]
	Local nQtdPed    := 0
	
	Private oPedido
	Private oViagem
	Private XMLREC := oXml
	
	If (nModulo <> 39)
		dbselectarea("DT6")
		DT6->(dbSetOrder(1))
		
		dbSelectArea("DA8")
		cRota1 := PadR(AllTrim(SuperGetMv("MV_CPLROT1",.F.,"")),LEN(DA8->DA8_COD))
		cRota2 := PadR(AllTrim(SuperGetMv("MV_CPLROT2",.F.,"")),LEN(DA8->DA8_COD))
		cRota3 := PadR(AllTrim(SuperGetMv("MV_CPLROT3",.F.,"")),LEN(DA8->DA8_COD))
				
		dbSelectArea("DUD")
	EndIf

	aViagens := TMSXGetItens("publishReleasedTrip:TRIPRELEASEREQUESTS:TRIPRELEASEREQUEST","A")
	
	nMessageId := TMSXGetItens("publishReleasedTrip:messageId","N")
	
	lPodeInserir := LockByName("TMSXFUNW" + cValToChar(nMessageId) ,.T.,.T.)
	
	If !lPodeInserir
		TmsLogMsg("INFO",'[' + cValToChar(ThreadId())  + '-TMSXFUNW] Mensagem ' + cValToChar(nMessageId) + " já está sendo processada.")
		Return .F.
	EndIf
	
	If nModulo == 39
	    OMSXGRVLOG("publishReleasedTrip",@cConteudo,"DK0",cValToChar(nMessageId))
	Else
	    OMSXGRVLOG("publishReleasedTrip",@cConteudo,"DJZ",cValToChar(nMessageId))
	EndIf	
	
	For nX := 1 To Len(aViagens)
		
		oViagem := tripReleaseRequest():New()
		XMLREC := aViagens[nX]
		oViagem:regionSourceId				:= TMSXGetItens("regionSourceId")
		oViagem:basketSourceId 				:= TMSXGetItens("basketSourceId")
		oViagem:identifier 					:= TMSXGetItens("identifier")
		oViagem:freightValue 				:= TMSXGetItens("freightValue","N")
		oViagem:carrierId 					:= TMSXGetItens("carrierId")
		oViagem:vehicleId 					:= TMSXGetItens("vehicleId")
		oViagem:vehicleDescription 			:= StrTrim(TMSXGetItens("vehicleDescription"),200)
		oViagem:truckLicensePlate 			:= TMSXGetItens("truckLicensePlate")
		oViagem:truckStateLicensePlate 		:= TMSXGetItens("truckLicensePlateState")
		oViagem:truckStatusId 				:= TMSXGetItens("truckStatusId")
		oViagem:truckDescriptionStatus 		:= StrTrim(TMSXGetItens("truckStatusDescription"),200)
		oViagem:truckAxlesQuantity 			:= TMSXGetItens("truckAxlesQuantity","N")
		oViagem:tripClassificationSourceId	:= StrTrim(TMSXGetItens("tripClassificationSourceId"),200)
       
		aLoads := TMSXGetAll("loads:load")
		
		oViagem:loads := {Load():New()}
		
		For nY := 1 To Len(aLoads)
			XMLREC := aLoads[nY]
			oViagem:loads[1]:ServiceTypeId := TMSXGetItens("ServiceTypeId")
		Next nY
		
		XMLREC := aViagens[nX]
		
		aStops := TMSXGetAll("loads:load:stops:stop")
		oViagem:loads[1]:stops := {Stop():New()}
		
		For nY := 1 To Len(aStops)
			XMLREC := aStops[nY]
			oViagem:loads[1]:stops[1]:transportZoneId := TMSXGetItens("transportZoneId")
		Next nY
		
		aAdd(aViagensObj,oViagem)
		
		XMLREC := aViagens[nX]
		aPedidos := TMSXGetAll("loads:load:stops:stop:subStops:subStop:loadedShipmentUnits:shipmentUnit:deliveryUnitList:deliveryUnit")
		
		For nY := 1 To Len(aPedidos)
			
			XMLREC := aPedidos[nY]
			
			cOrSrId := TMSXGetItens("orderSourceId")
			
			cIdPedido := TMSXGetItens("identifier")

			oPedido := deliveryUnit():New()
			
			oPedido:identifier          := cIdPedido
			oPedido:Viagem              := oViagem:identifier
			oPedido:RegionalSourceId    := oViagem:regionSourceId
			oPedido:orderSourceId       := cOrSrId
			oPedido:orderTypeSourceId   := TMSXGetItens("orderTypeSourceId")
			oPedido:orderItemSourceId   := TMSXGetItens("orderItemSourceId")
			oPedido:productSourceId		:= TMSXGetItens("productSourceId")
			oPedido:sequenceComposition	:= TMSXGetItens("sequenceComposition","N")
			oPedido:quantity            := TMSXGetItens("quantity","N")
			oPedido:price               := TMSXGetItens("price","N")
			oPedido:deliveryDate        := TMSXGetItens("deliveryDate")
			oPedido:integrationSource   := TMSXGetItens("integrationSource")
			aAdd(aPedidosObj,oPedido)
			
		Next nY
	Next nX
	
	If nModulo == 39
	   dbSelectArea("DK0")
	Else
	   dbSelectArea("DJZ")
	EndIf
	
	dbSetOrder(1)
	
	MsUnLockAll()
	For nX := 1 To Len(aViagensObj)
		oViagem := aViagensObj[nX]
		If (nModulo == 39)
			If !DK0->(dbSeek(xFilial("DK0") + PadR(oViagem:regionSourceId,Len(DK0->DK0_REGID)) + PadR(oViagem:identifier,Len(DK0->DK0_VIAGID))))
				Reclock("DK0",.T.)
				lInclui := .T.
			Else
				Reclock("DK0",.F.)
				lInclui := .F.
			EndIf

			For nY := 1 to Len(_deParaDK0)
				If DK0->( FieldPos( _deParaDK0[nY][2] ) ) > 0
					DK0->( FieldPut( FieldPos( _deParaDK0[nY][2] ), &( "oViagem:"+_deParaDK0[nY][1] ) ) )
				EndIf 
			Next nY
	
			DK0->DK0_FILIAL  := xFilial("DK0")
			DK0->DK0_IDCESTA := oViagem:basketSourceId
			DK0->DK0_REGID   := oViagem:regionSourceId
			DK0->DK0_VIAGID  := oViagem:identifier
			DK0->DK0_TRANSP  := oViagem:carrierId
			DK0->DK0_TIPVEI  := oViagem:vehicleId
			DK0->DK0_PLACA   := oViagem:truckLicensePlate
			DK0->DK0_ESTPLA  := oViagem:truckStateLicensePlate
			DK0->DK0_QTDEIX  := oViagem:truckAxlesQuantity
			DK0->DK0_DATINT  := DATE()
			DK0->DK0_HORINT  := TIME()
			If lInclui
				DK0->DK0_CARGER  := "2"
				DK0->DK0_SITINT  := "0"
			End
			DK0->DK0_CPLMSG  := nMessageId
			
			MsUnLock("DK0")
		Else
			If !DJZ->(dbSeek(xFilial("DJZ") + PadR(oViagem:regionSourceId,Len(DJZ->DJZ_RGSRID)) + PadR(oViagem:identifier,Len(DJZ->DJZ_VIAGID))))
				Reclock("DJZ",.T.)
			Else
				Reclock("DJZ",.F.)
			EndIf
			DJZ->DJZ_FILIAL := xFilial("DJZ")
			DJZ->DJZ_CPLSIT := "0"
			
			For nY := 1 to Len(_deParaDJZ)
				If DJZ->( FieldPos( _deParaDJZ[nY][2] ) ) > 0
					DJZ->( FieldPut( FieldPos( _deParaDJZ[nY][2] ), &( "oViagem:"+_deParaDJZ[nY][1] ) ) )
				EndIf 
			Next nY
			
			DJZ->DJZ_SRTPID := oViagem:loads[1]:ServiceTypeId
			DJZ->DJZ_TRZNID := oViagem:loads[1]:stops[1]:transportZoneId
			DJZ->DJZ_CPLDT := DATE()
			DJZ->DJZ_CPLHR := StrTran(SubStr(Time(),1,5),":","")
			DJZ->DJZ_CPLMSG := nMessageId
			DJZ->DJZ_RGSRID := oViagem:regionSourceId
			
			MsUnLock("DJZ")
			
			oAcao := TMSXCPL2_EV():New()
			oAcao:Ini('1')
			aAdd(aAcoes,{oAcao:nRecno,xFilial("DJZ")+DJZ->DJZ_RGSRID+DJZ->DJZ_VIAGID,DJZ->(Recno()),{}})
			
			If lGeraCarga
				aAdd(aJobs,{"DJZ",DJZ->(Recno())})
			EndIf
			
			dbSelectArea("DJX")
			DJX->(dbSetOrder(1))
			If DJX->(dbSeek(xFilial("DJX") + DJZ->(DJZ_RGSRID + DJZ_VIAGID)))
				While !DJX->(Eof()) .And. xFilial("DJX") + DJZ->(DJZ_RGSRID + DJZ_VIAGID) == DJX->(DJX_FILIAL+DJX_RGSRID+DJX_VIAGID)
					RecLock("DJX",.F.)
					dbDelete()
					msUnlock("DJX")
					DJX->(dbSkip())
				EndDo
			EndIf
        EndIf 
	Next nX
	
	If (nModulo == 39)
	    dbSelectArea("DK1")
	Else
		dbSelectArea("DJY")
		dbSetOrder(3)
	EndIf
	
	For nX := 1 To Len(aPedidosObj)
		oPedido := aPedidosObj[nX]
		If(nModulo == 39)
			dbSetOrder(1)
			// Buscando o código do produto conforme gravado no Protheus para identificar a necessidade e,
			// se for o caso, efetuar o cálculo de quantidade conforme UM informada no parâmetro MV_CPLUMIT
			If Empty(xFilial("SB1"))
				cProduto := oPedido:productSourceId
			Else
				cProduto := SubStr(oPedido:productSourceId,1,Len(oPedido:productSourceId)-(Len(RTrim(xFilial("SB1")))+1))
			EndIf
			//Realiza cálculo da quantidade 
			If cCPLUMIt == "1" .Or. Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_CONV") <= 0
				nQtdPed := oPedido:quantity
			Else
				nQtdPed := ConvUm(cProduto,0,oPedido:quantity,1)
			EndIf
             
			If !DK1->(dbSeek(xFilial("DK1")+;
			          Padr(oPedido:RegionalSourceId,Len(DK1->DK1_REGID))+;
			          Padr(oPedido:Viagem,Len(DK1->DK1_VIAGID))+;
			          Padr(oPedido:identifier,Len(DK1->DK1_UNIDID))))
				Reclock("DK1",.T.)
			Else
				Reclock("DK1",.F.)
			EndIf
			
			DK1->DK1_FILIAL := xFilial("DK1")
			
			For nY := 1 to Len(_deParaDK1)
				If DK1->(FieldPos( _deParaDK1[nY][2] )) > 0
					DK1->( FieldPut( FieldPos( _deParaDK1[nY][2] ), &( "oPedido:"+_deParaDK1[nY][1] ) ) )
				EndIf 
			Next nY
			
			cData := substr(oPedido:deliveryDate,9,2)+'/'+;
			         substr(oPedido:deliveryDate,6,2)+'/'+;
			         substr(oPedido:deliveryDate,1,4)
			          
			cHora := substr(oPedido:deliveryDate,12,8)

			DK1->DK1_FILPED  := Left(oPedido:orderSourceId,Len(RTrim(xFilial("SC5"))))
			DK1->DK1_PEDIDO  := substr(oPedido:orderSourceId,Len(RTrim(xFilial("SC5")))+2)
			DK1->DK1_ITEMPE  := Right(oPedido:orderItemSourceId,nTamItem)
			DK1->DK1_UNIDID  := oPedido:identifier
			DK1->DK1_REGID   := oPedido:RegionalSourceId
			DK1->DK1_VIAGID  := oPedido:Viagem
			DK1->DK1_PEDROT  := oPedido:orderSourceId
			DK1->DK1_PRODUT  := cProduto
			DK1->DK1_QTD     := nQtdPed
			DK1->DK1_PRECO   := oPedido:price
			DK1->DK1_DATENT  := cData +' '+ cHora
			DK1->DK1_ORIGEM  := oPedido:integrationSource
			DK1->DK1_ORITID  := oPedido:orderItemSourceId	
			
			dbselectArea("DK1")
			DK1->(MsUnLock())
			
		Else
			//DJY_FILIAL+DJY_RGSRID+DJY_VIAGID+DJY_UNIDID+DJY_ORITID
			If !DJY->(dbSeek(xFilial("DJY") + ;
								Padr(oPedido:RegionalSourceId,Len(DJY->DJY_RGSRID)) +;
								Padr(oPedido:Viagem,Len(DJY->DJY_VIAGID)) +;
								Padr(oPedido:identifier,Len(DJY->DJY_UNIDID)) +;
								Padr(oPedido:orderItemSourceId,Len(DJY->DJY_ORITID)) ))
				Reclock("DJY",.T.)
			Else
				Reclock("DJY",.F.)
			EndIf
			
			DJY->DJY_FILIAL := xFilial("DJY")
			
			For nY := 1 to Len(_deParaDJY)
				If DJY->(FieldPos( _deParaDJY[nY][2] )) > 0
					DJY->( FieldPut( FieldPos( _deParaDJY[nY][2] ), &( "oPedido:"+_deParaDJY[nY][1] ) ) )
				EndIf 
			Next nY
			
			aDudId := StrToKarr(DJY->DJY_ORSRID,'-')
			DUD->(dbGoTo(Val(aDudId[1])))
			If DUD->(DELETED())
				nPos := aScan(aAcoes,{|x|x[2] == xFilial("DJZ")+DJY->DJY_RGSRID+DJY->DJY_VIAGID})
				nMotivo := 1
				aAdd(aAcoes[nPos,4],{nMotivo,AllTrim(DUD->DUD_FILDOC) + "/" + AllTrim(DUD->DUD_DOC) + "/" + AllTrim(DUD->DUD_SERIE)}) 
				lRet := .F.
				nPos := aScan(aJobs,{|x|x[2] == aAcoes[nPos,3]})
				If nPos > 0
					aDel(aJobs,nPos)
					aSize(aJobs,Len(aJobs)-1)
				EndIf
			EndIf
			
			cFilTms := If(Empty(DUD->DUD_FILATU),DUD->DUD_FILORI,DUD->DUD_FILATU)
			cSerTms := DUD->DUD_SERTMS
			
			If lEntTr == .T. .And. cSerTms == "2"
				cSerTms := "3"
			EndIf
			
			DJY->DJY_FILDOC := DUD->DUD_FILDOC
			DJY->DJY_DOC    := DUD->DUD_DOC
			DJY->DJY_SERIE  := DUD->DUD_SERIE
			
			DJY->DJY_RGSRID := DJZ->DJZ_RGSRID
	
			nPos := aScan(aDJX, {|x| x[1] == cFilTms .And. x[2] == cSerTms .And. x[3] == DJY->DJY_RGSRID .And. x[4] == DJY->DJY_VIAGID})
			
			If nPos == 0
				aAdd(aDJX,{cFilTms,cSerTms,DJY->DJY_RGSRID ,DJY->DJY_VIAGID,cSeq := Soma1(cSeq),{},DJY->DJY_ORTPID,DJY->DJY_ORIGEM})
				nPos := Len(aDJX)		
			EndIf
			
			DJY->DJY_SEQDJX := aDJX[nPos][5]
			
			If aScan(aDJX[nPos][6],{|x| x[2] == DJY->DJY_FILDOC .And. x[3] == DJY->DJY_DOC .And. x[4] == DJY->DJY_SERIE}) == 0
				aAdd(aDJX[nPos][6],{DUD->(RecNo()), DJY->DJY_FILDOC, DJY->DJY_DOC, DJY->DJY_SERIE})
			EndIf
			dbselectArea("DJY")
			MsUnLock("DJY")
			
			nPos := aScan(aQtdDjy,{|x| x[1] == DJY->DJY_RGSRID+DJY->DJY_VIAGID .And. x[2] == DJY->DJY_FILDOC .And. x[3] == DJY->DJY_DOC .And. x[4] == DJY->DJY_SERIE})
			If nPos == 0
				aAdd(aQtdDjy,{DJY->DJY_RGSRID+DJY->DJY_VIAGID,DJY->DJY_FILDOC,DJY->DJY_DOC,DJY->DJY_SERIE,cSerTms,0,})
				nPos := Len(aQtdDjy)
			EndIf
			aQtdDjy[nPos,6] += DJY->DJY_QTDE
		EndIf
	Next nX
	
	For nX := 1 To Len(aQtdDjy)
		cCodTms := aQtdDjy[nX,5]
		DT6->(msSeek(xFilial("DT6") + aQtdDjy[nX,2] + aQtdDjy[nX,3] + aQtdDjy[nX,4] ))
		cAlsql := ""
		If cCodTms == '1'
			If Empty(DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))
				cAlsql := OMSXGetDum({xFilial("DUM"),DT6->DT6_FILORI,DT6->DT6_DOC})
			Else
				cAlsql := OMSXGetDum({xFilial("DUM"),DT6->DT6_FILDCO,DT6->DT6_DOCDCO})
			EndIf
		Else
			If Empty(DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))
				cAlsql := OMSXGetDtc({DT6->DT6_FILIAL,DT6->DT6_DOC   ,DT6->DT6_SERIE ,DT6->DT6_FILDOC})
			Else
				cAlsql := OMSXGetDtc({DT6->DT6_FILIAL,DT6->DT6_DOCDCO,DT6->DT6_SERDCO,DT6->DT6_FILDCO})
			EndIf
		EndIf
		If !Empty(cAlsql)
			nY := 0
			While !(cAlsql)->(Eof())
				nY += (cAlsql)->QTDVOL 
				(cAlsql)->(dbSkip())
			EndDo
			(cAlSql)->(dbCloseArea())
			If nY != aQtdDjy[nX,6] // A quantidade do documento é diferente da quantidade recebida
				nZ := aScan(aAcoes,{|x|x[2] == xFilial("DJZ")+aQtdDjy[nX,1]})
				nMotivo := 2 
				aAdd(aAcoes[nZ,4],{nMotivo,AllTrim(aQtdDjy[nX,2]) + "/" + AllTrim(aQtdDjy[nX,3]) + "/" + AllTrim(aQtdDjy[nX,4])}) 
				lRet := .F.
				nPos := aScan(aJobs,{|x|x[2] == aAcoes[nZ,3]})
				If nPos > 0
					aDel(aJobs,nPos)
					aSize(aJobs,Len(aJobs)-1)
				EndIf
			EndIf
		EndIf
	Next nX

	If (nModulo <> 39)
		dbSelectArea("DJX")
		dbSetOrder(1)
	
		oRota := TMSXCPL4_ROTAS():New()
	
		For nX := 1 To Len(aDJX)
			cRotaPE := ""
			cRota := ""
			cSeqDJU := ""
			
			If lExfunW02 //Retorna a rota
				cRotaPE := ExecBlock("TMSXFUNW02",.F.,.F.,{aDJX[nX][1],aDJX[nX][2],aDJX[nX][6]})
			EndIf
			
			If Empty(cRotaPE)
				oRota:CPLREG := aDJX[nX][3]
				
				nZ := aScan(aViagensObj,{|x| PadR(x:regionSourceId,Len(DJZ->DJZ_RGSRID)) == aDJX[nX][3] .And. PadR(x:identifier,Len(DJZ->DJZ_VIAGID)) == aDJX[nX][4]})
				If nZ > 0
					oRota:CPLTS  := cValToChar(aViagensObj[nZ]:loads[1]:ServiceTypeId)
					oRota:CPLZT  := cValToChar(aViagensObj[nZ]:loads[1]:stops[1]:transportZoneId)
					oRota:CPLCLA := cValToChar(aViagensObj[nZ]:tripClassificationSourceId)
				EndIf
				
				oRota:CPLTP  := aDJX[nX][7]
				oRota:CPLORI := aDJX[nX][8]
				oRota:TMSTPS := aDJX[nX][2]
				oRota:TMSFO  := aDJX[nX][1]
				
				DT6->(msSeek(xFilial("DT6") + aDJX[nX][6][1][2] + aDJX[nX][6][1][3] + aDJX[nX][6][1][4] ))
				oRota:TMSFD  := DT6->DT6_FILDES
				aRota := oRota:GetRota()
				oRota:Limpar()
				If Empty(aRota[1])
					If aDJX[nX][2] == "1"
						cRota := cRota1
					ElseIf aDJX[nX][2] == "2"
						cRota := cRota2
					ElseIf aDJX[nX][2] == "3"
						cRota := cRota3
					EndIf
				Else
					cSeqDJU := aRota[1]
					cRota   := aRota[2]
				EndIf
			Else
				cRota := cRotaPE
			EndIf
			
			aArea := GetArea()
			For nY := 1 To Len(aDJX[nX][6])
				If TMSXCPL2VD(cRota,DJX->DJX_SERTMS,aDJX[nX][6][nY][2],aDJX[nX][6][nY][3],aDJX[nX][6][nY][4]) == '2'
					cStRota := '0'
					Exit
				EndIf
			Next nX
			RestArea(aArea)
			DbSelectArea("DJX")
			
			RecLock("DJX",.T.)
			DJX->DJX_FILIAL := xFilial("DJX")
			DJX->DJX_RGSRID := aDJX[nX][3]
			DJX->DJX_VIAGID := aDJX[nX][4]
			DJX->DJX_SEQ    := aDJX[nX][5]
			DJX->DJX_FILTMS := aDJX[nX][1] 
			DJX->DJX_SERTMS := aDJX[nX][2]
			DJX->DJX_SEQDJU := cSeqDJU
			DJX->DJX_ROTA   := cRota
			DJX->DJX_STROTA := cStRota
			DJX->DJX_INFROT := '1'
			DJX->DJX_ALTER  := '1'
			MsUnlock("DJX")
			
		Next nX
		nMotivo := 0
		For nX := 1 To Len(aAcoes)
			oAcao := TMSXCPL2_EV():New()
			oAcao:Load(aAcoes[nX,1])
			If Empty(aAcoes[nX,4])
				oAcao:Fim('1')
			Else
				cDuds := ""
				cDocs := ""
				For nY := 1 To Len(aAcoes[nX,4])
					If aAcoes[nX,4,nY,1] == 1
						If !Empty(cDuds)
							cDuds += "-"
						EndIf
						cDuds += aAcoes[nX,4,nY,2]
					ElseIf aAcoes[nX,4,nY,1] == 2
						If !Empty(cDocs)
							cDocs += "-"
						EndIf
						cDocs += aAcoes[nX,4,nY,2]
					EndIf
				Next nY
			
				If !Empty(cDuds)
					cDuds := "Existem doctos com movimento estornado: " + cDuds
				EndIf
			
				If !Empty(cDocs)
					cDuds += " | "
				EndIf
				
				If !Empty(cDocs)
					cDuds += "Existe doctos com divergência no volume recebido: " + cDocs
				EndIf
	
				oAcao:Fim('2', cDuds)
			
				DJZ->(dbGoTo(aAcoes[nX,3]))
				dbSelectArea("DJZ")
				RecLock("DJZ",.F.)
				DJZ->DJZ_CPLSIT := "6"
				MsUnLock()
				
			EndIf
		Next nX
	Endif
	
	UnLockByName("TMSXFUNW" + cValToChar(nMessageId) ,.T.,.T.)
	
	If Len(aJobs) > 0
		OMSXJOBCAD(aJobs,4,"TMSXDOJOB") // Geração da viagem e liberação automática
	EndIf
	
	//Quando integrado com o OMS, verifica se deve realizar a liberação da viagem e a montagem de carga
	If nModulo == 39 .And. (lLibViagem .Or. lGeraCarga)
		For nX := 1 To Len(aViagensObj)
			oViagem := aViagensObj[nX]
			RegID   := PadR(oViagem:regionSourceId,Len(DK0->DK0_REGID))
			ViagID  := PadR(oViagem:identifier,Len(DK0->DK0_VIAGID))
			
			DK0->(DbSetOrder(1))
			//Realiza a liberação da viagem 
			If lLibViagem
				If DK0->(MsSeek(xFilial("DK0") + RegID + ViagID))
					If(DK0->DK0_SITINT <> "2")
						OMSXCPL7L()
					EndIf
				EndIf 
			EndIf
			//Realiza a montagem de carga
			If lGeraCarga 
				If DK0->(MsSeek(xFilial("DK0") + RegID + ViagID))
					If DK0->DK0_CARGER <> "1" 
						OMSXCPL7G()
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf
	
	LimpaVar(aViagens)
	LimpaVar(aViagensObj)
	LimpaVar(aPedidos)
	LimpaVar(aPedidosObj)
	LimpaVar(aDoc)
	LimpaVar(aDudId)
	LimpaVar(aLoads)
	LimpaVar(aStops)
	LimpaVar(aAcoes)
	LimpaVar(oAcao )
	LimpaVar(oPedido)
	LimpaVar(oViagem)
	LimpaVar(XMLREC)
Return lRet
/*/{Protheus.doc} CarregaTrips
	Carrega os dados da mensagem de cancelamento e reprogramação
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param oObj, object, Instancia da classe, ServiceReprogram que conterá as viagens e os documentos recebidos.
@example
(examples)
@see (links_or_references)
/*/
Static Function CarregaTrips(oObj)
	Local oTrip
	Local aTrips
	Local aLoads
	Local oLoad
	Local nX
	Local nY
	
	oObj:basketSourceId := TMSXGetItens("basketSourceId")
	oObj:regionSourceId := TMSXGetItens("regionSourceId")
	aTrips := TMSXGetAll("trips:trip")
	
	For nX := 1 To Len(aTrips)
		XMLREC := aTrips[nX]
		oTrip := oObj:newtrip()
		oTrip:tripId := TMSXGetItens("tripId","N")
		aLoads := TMSXGetAll("loads:load")
		For nY := 1 To Len(aLoads)
			XMLREC := aLoads[nY]
			oLoad := oTrip:newload()
			oLoad:loadid := TMSXGetItens("loadid","N")
			oLoad:loadSourceId := TMSXGetItens("loadSourceId")
		Next nY
	Next nX
Return
/*/{Protheus.doc} TMSXFUNWCAN
	Responsável por receber a mensagem de cancelamento e reprogramação de viagem do Cockpit
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param oXml, object, Xml da mensagem
@param cConteudo, characters, String da mensagem
@param cModo, characters, 'cancel' ou 'reprogram'
@example
(examples)
@see (links_or_references)
/*/
Function TMSXFUNWCAN(oXml,cConteudo,cModo)
	Local oRepr := ServiceReprogram():New()
	Local oRetRepr := ReprogramResponse():New()
	Local oItem
	Local nX
	Local cMsgErr := ""
	Local aOrdId := {}
	Local lExistBlk := ExistBlock("TMSXFUNW01")
	Local aCancAcao := {}
	Local cQuery
	Local cAliasT := GetNextAlias()
	Local oAcao
	Local aDudCancel := {}
	Local aBkpDtr := {}
	Private xRet
	Private aIndex     := {}
	Private XMLREC := oXml
	Private aDocto    := {}
	Private aRota		:= {}
	Private lLocaliz  := .F.
	Private cGrpProd := ''
	Private lColeta   := .F.
	Private oLbxDocto
	Private lTM141COL 	:= ExistBlock('TM141COL') //-- Permite ao usuario, incluir colunas nos itens.
	Private cDbType	  := TCGetDB()
	Private cMVTMSRLC  := SuperGetMV( "MV_TMSRLC",, '0')
	Private lRestricao := AliasIndic("DIR") .And. cMVTMSRLC != '0'  //Restricao de Localizacao e Cliente 0= Nao Utiliza
	Private cTipTra := '1'
	Private aAllDocto := {}
	Private oLbxRota
	//-- Listbox de Zona
	Private aZona		:= {}
	Private aAllZona	:= {}
	Private oLbxZona
	//-- Listbox de Setor
	Private aSetor		:= {}
	Private aAllSetor	:= {}
	Private oLbxSetor
	//-- Listbox de Documento
	Private NTIPVIA := 3
	Private lTmsCFec  	:= TmsCFec()
	Private cSerAdi    := ""
	Private nCarreg := 1
	Private cCadastro := "Viagem"
	Private aRotina   := { { "",'TmsXPesqui'	,0,1},; //'Pesquisar'
					  { "",'TMSA144Mnt'	,0,2},; //'Visualizar'
					  { "",'TMSA144Mnt'	,0,3},; //'Incluir'
					  { "",'TMSA144Mnt'	,0,4},; //'Alterar'
					  { "",'TMSA144Mnt'	,0,5},; //'Excluir'
					  { "",'TMSA140Leg'	,0,6} } //'Legenda'
	
	cSerAdi := "1"
	
	If cModo == 'cancel'
		XMLREC := TMSXGetItens("publishCancelService","O")
		If nModulo <> 39
			OMSXGRVLOG("publishCancelService",@cConteudo,"DJZ")
		Endif
	Else
		XMLREC := TMSXGetItens("publishReprogrammingService","O")
		If nModulo <> 39		
			OMSXGRVLOG("publishReprogrammingService",@cConteudo,"DJZ")
		Else
			OMSXGRVLOG("publishReprogrammingService",@cConteudo,"DK0")
		Endif
	EndIf
	
	CarregaTrips(oRepr)
	
	If nModulo == 39
		dbSelectArea("DK0")
		DK0->(dbSetOrder(1)) 
	Else
		dbSelectArea("DJZ")
		DJZ->(dbSetOrder(1))
		dbSelectArea("DTA")				
		DTA->(DbSetOrder(2))
	Endif
	
	Inclui := .T.
	For nX := 1 To Len(oRepr:trips)
		lCancAcao := .F.
		oItem := oRetRepr:Result:newitem()
		oItem:tripId := oRepr:trips[nX]:tripId
		oItem:Regionsourceid := oRepr:regionSourceId
		
		If nModulo == 39
			If DK0->(dbSeek(xFilial("DK0") + PadR(oRepr:regionSourceId,Len(DK0->DK0_REGID)) + PadR(cValToChar(oRepr:trips[nX]:tripId),Len(DK0->DK0_VIAGID)) ))
			
				/*Retorno Cancelamento
				0=Viagem cancelada com sucesso; 1=Viagem já estava cancelada; 2=Viagem não encontrada; 3=Viagem já despachada; 4=Viagem não pode ser cancelada;
				
				Retorno Reprogramação
				0=Reprogramação autorizada; 1=Viagem cancelada; 2=Viagem não encontrada; 3=Viagem já despachada/Reprogramação não autorizada
				
				Situações DK0
				0=Recebida;1=Aguardando liberacao;2=Liberada;3=Falha liberacao;4=Reprogramada;5=Cancelada;6=Rejeitada. */
			
				If DK0->DK0_SITINT == "6" // Rejeitada
					cMsgErr := "Viagem rejeitada."					
					oItem:Status := IF(cModo == 'cancel',4,3)					
				EndIf
				
				If DK0->DK0_SITINT == "5" // Cancelada
					cMsgErr := "Viagem cancelada."
					oItem:Status := 1
				EndIf
				
				If DK0->DK0_SITINT == "0" // Recebida
					cMsgErr := "Viagem não gerada."
					oItem:Status := 0 
				EndIf
				
				If DK0->DK0_SITINT == "4" // Reprogramada
					cMsgErr := "Viagem já reprogramada."
					oItem:Status := 0 
				EndIf
				
				// se possuir uma carga gerada não permitir reprogramação
				if !Empty(DK0->DK0_CARGA)
					cMsgErr := "Viagem possui carga gerada"
					oItem:Status := IF(cModo == 'cancel',4,3)
				Endif
				
				If Empty(cMsgErr)
					oItem:Status := 0
				ElseIf oItem:Status == Nil
					oItem:Status := IF(cModo == 'cancel',4,3)
				EndIf
				
				If !Empty(cMsgErr)
					oItem:newErrormessage(cMsgErr)
				EndIf
				
				If (oItem:Status == 0 .And. !(DK0->DK0_SITINT $ '45'))
					RecLock('DK0',.F.)
					DK0->DK0_SITINT := IF(cModo=='cancel',"5","4")
					DK0->DK0_DATINT := DATE()
					DK0->DK0_HORINT := StrTran(SubStr(Time(),1,5),":","")
					DK0->(MsUnlock())
				EndIf
			Else
				oItem:Status := 2 //Viagem não localizada
			EndIf
		Else 
		
			If DJZ->(dbSeek(xFilial("DJZ") + PadR(oRepr:regionSourceId,Len(DJZ->DJZ_RGSRID)) + PadR(cValToChar(oRepr:trips[nX]:tripId),Len(DJZ->DJZ_VIAGID)) ))
				
				oAcao := TMSXCPL2_EV():New()
				If cModo == 'cancel'
					oAcao:Ini('5')
				Else
					oAcao:Ini('4')
				EndIf
				
				If DJZ->DJZ_CPLSIT == "6"
					cMsgErr := "Viagem rejeitada."
					oItem:Status := 1
				EndIf
				
				If DJZ->DJZ_CPLSIT == "5"
					cMsgErr := "Viagem já cancelada."
					oItem:Status := 0
				EndIf
				
				If DJZ->DJZ_CPLSIT == "4"
					cMsgErr := "Viagem já reprogramada."
					oItem:Status := 0 
				EndIf
				
				If DJZ->DJZ_CPLSIT == "0"
					cMsgErr := "Viagem não gerada."
					oItem:Status := 0 
				EndIf
				
				If Empty(cMsgErr) .And. lExistBlk
					aCancAcao := ExecBlock("TMSXFUNW01",.F.,.F.,{cModo})
					If aCancAcao[1] == .F. //O cancelamento não foi autorizado
						lCancAcao := .T.
						cMsgErr := aCancAcao[2]
					EndIf
				EndIf
				
				If Empty(cMsgErr)
					cAliasT := GetNextAlias()
			
					cQuery := " SELECT DJX.DJX_FILTMS, DJX.DJX_VIAGEM, DJX.DJX_SEQ, DJX.R_E_C_N_O_ DJXRECNO FROM " + RetSqlName("DJX") + " DJX "
					cQuery += " WHERE DJX.DJX_FILIAL = '" + xFilial("DJX") + "'"
					cQuery += " AND DJX.DJX_RGSRID = '" + DJZ->DJZ_RGSRID + "'"
					cQuery += " AND DJX.DJX_VIAGID = '" + DJZ->DJZ_VIAGID + "'"
					cQuery += " AND DJX.D_E_L_E_T_ = '' "
					cQuery += " ORDER BY DJX.DJX_SEQ "
					
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAliasT, .F., .T.)
					While !(cAliasT)->(Eof()) .And. Empty(cMsgErr)
						dbSelectarea("DTQ")
						DTQ->(dbSetOrder(1))
						If DTQ->(dbSeek(xFilial("DTQ") + (cAliasT)->DJX_VIAGEM))
							
							DTR->(dbSetOrder(2))
							If	DTR->(DbSeek( cSeek := xFilial('DTR')+ DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM ))
								While DTR->( !Eof() .And. DTR->DTR_FILIAL + DTR->DTR_FILVGE + DTR->DTR_NUMVGE == cSeek )
									If !Empty(DTR->DTR_FILVGE)
										aAdd(aBkpDtr,{DTR->(Recno()), DTR->DTR_FILVGE, DTR->DTR_NUMVGE})
										RecLock('DTR',.F.)
										DTR->DTR_FILVGE := ''
										DTR->DTR_NUMVGE := ''
										MsUnlock()
									EndIf		
									DTR->(DbSkip())
								EndDo
							EndIf
							
							cSerTms := DTQ->DTQ_SERTMS
							DTR->(dbSetOrder(1))
							dbSelectarea("DTQ")
							DTQ->(dbSetOrder(1))
							
							//Model Dummy para capturar chamada da função HELP 
							xRet := TmsA144Mnt( "DTQ", DTQ->(Recno()), 5, .F.)
							
							If ValType(xRet) != "A"
								If xRet != .T.
									xRet := .F.
									cMsgErr := ConvHelp(FWGetUltHlp()) // Recupera o último help chamado
									FwClearHlp()
									For nX := 1 To Len(aBkpDtr)
										DTR->(dbGoTo(aBkpDtr[nX,1]))
										RecLock('DTR',.F.)
										DTR->DTR_FILVGE := aBkpDtr[nX,2]
										DTR->DTR_NUMVGE := aBkpDtr[nX,3]
										MsUnlock()
									Next nX
								EndIf
							Else
								xRet := .T.
							EndIf
							
							If xRet
								RecLock("DJX",.F.)
								DJX->DJX_FILTMS := ''
								DJX->DJX_VIAGEM := ''
								MsUnlock()
							EndIf
								
							aSize(aDocto,0)
							aSize(aRota,0)
						EndIf
						
						(cAliasT)->(dbSkip())
					EndDo
					MsUnLockAll()
				EndIf
				
				If Empty(cMsgErr)
					oItem:Status := 0
				ElseIf oItem:Status == Nil
					oItem:Status := 3
				EndIf
				
				If !Empty(cMsgErr)
					oItem:newErrormessage(cMsgErr)
				EndIf
				
				If (oItem:Status == 0 .And. !(DJZ->DJZ_CPLSIT $ '45'))
					RecLock('DJZ',.F.)
				
					If cModo == 'cancel'
						DJZ->DJZ_CPLSIT := "5"
					Else
						DJZ->DJZ_CPLSIT := "4"
					EndIf	
				
					DJZ->DJZ_CPLDT := DATE()
					DJZ->DJZ_CPLHR := StrTran(SubStr(Time(),1,5),":","")
					msUnlock()
					oAcao:Fim('1')
					
					If cModo == 'cancel'
						oAcao := TMSXCPL2_EV():New()
						oAcao:Ini('9')
						
						cAlItems := StaticCall(OMSXCPL,GetDJY,{xFilial("DJY"),DJZ->DJZ_RGSRID,DJZ->DJZ_VIAGID})
									
						While !(cAlItems)->(Eof())
							aOrdId := StrToKarr((cAlItems)->DJY_ORITID,"-")
							DUD->(dbGoTo(Val(aOrdId[1])))
							If DUD->(DELETED())
								aAdd(aDudCancel,{"DUD",Val(aOrdId[1])})
							Else
								RecLock('DUD',.F.)
								DUD->DUD_SITCPL := '2' // Integrado
								DUD->DUD_DATCPL := DATE()
								DUD->DUD_HORCPL := StrTran(Substr(TIME(),1,5),':','')
								DUD->DUD_MSGCPL := ''
								MsUnlock()
							EndIf
							(cAlItems)->(dbSkip())
						EndDo
						
						(cAlItems)->(dbCloseArea())
						oAcao:Fim('1')
						
					EndIf
				Else
					If oItem:Status == 0
						oAcao:Fim('1',cMsgErr)
					Else
						oAcao:Fim('2',cMsgErr)
					EndIf
				EndIf
			Else
				oItem:Status := 2 //Viagem não localizada
			EndIf
		Endif
		
		If oItem:Status == 3 .And. cModo == 'cancel' //opção 3 é para somente a reprogramação
			oItem:Status := 4 //Não pode ser cancelada
		EndIf
		
	Next nX
	
	
	aSize(aOrdId,0)
	
	If Len(aDudCancel) > 0
		OMSXJOBCAD(aDudCancel,5,"TMSXDOCAN")
	EndIf
	
Return oRetRepr
/*/{Protheus.doc} LimpaVar
	Procura antecipar a limpeza de variaveis do tipo Objeto
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param xVar, , a variável
@example
(examples)
@see (links_or_references)
/*/
Static Function LimpaVar(xVar)
	If !Empty(xVar)
		If ValType(xVar) == "O"
			FreeObj(xVar)
		ElseIf ValType(xVar) == "A"
			aSize(xVar,0)
		EndIf
	EndIf
	xVar := Nil
Return
 
/*/{Protheus.doc} TMSXGetItens
	Facilita a leitura de um objeto xml posicionado a partida da hierarquia passada
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param cHierarquia, characters, Hierarquia do xml desejado. Sempre a partir de um objeto xml de referencia sendo o objeto Private XMLREC o padrão.
@param cTipo, characters, tipo do retorno digitado.
	Nil: Retorna o valor do objeto, :TEXT da tag ou "" se não encontrar.
	"A": Retorna um Array se encontrar o objeto, ou "" se não encontrar.
	"O": Retorna a instancia solicitada na hierarquia, ou "" se não encontrar.
	"N":Retorna o valor do objeto, Val(:TEXT) da tag ou 0 se não encontrar.
@param cObjBase, characters, Nome da variavel privada que conten a instância do xml para pesquisa. Padrão XMLREC
@example
(examples)
@see (links_or_references)
/*/
Function TMSXGetItens(cHierarquia,cTipo,cObjBase)
	Local xRet
	Local nPos
	Local aNivel := StrToKarr(cHierarquia,":")
	Local nX
	Local nY
	Local cObj := ""
	Local aName
	Default cObjBase := "XMLREC"
	
	For nX := 1 to Len(aNivel)
		nPos := aScan(_dePara,{|x|x[1] == aNivel[nX]})
		aNivel[nX] := upper(aNivel[nX])
		If nPos > 0
			aNivel[nX] := _dePara[nPos][2]
		Else
			If Type(cObjBase + If(!Empty(cObj),":" + cObj,"") + ":_" + aNivel[nX]) == "U"
				aName := classdataarr(&(cObjBase + If(!Empty(cObj),":" + cObj,"")))[1]
				For nY := 1 To Len(aName)	
					If ValType(aName[nY]) == "C" .And. At(aNivel[nX],aName[nY]) > 0
						aNivel[nX] := aName[nY]
						Exit
					EndIf
				Next nY
			Else
				aNivel[nX] := "_" + aNivel[nX]
			EndIf
		EndIf
		
		If !Empty(cObj)
			cObj += ":"
		EndIf
		
		cObj += aNivel[nX]
	Next nX
	
	cObj := cObjBase + ":" + cObj
	
	If Type(cObj) == "A"
		xRet := &(cObj)
	ElseIf Type(cObj) == "O"
		If cTipo == "A"
			xRet := {&(cObj)}
		Else
			If cTipo != "O"
				cObj += ":TEXT"
			EndIf
			xRet := &(cObj)
			If cTipo == "N"
				xRet := Val(xRet)
			EndIf
		EndIf
	Else
		If cTipo == "N"
			xRet := 0.0
		Else
			xRet := ""
		EndIf
	EndIf
		
Return xRet

//Recursiva, recupera todos os registros de uma tag informada, que estejam na mesma hierarquia de outros registros
/*/{Protheus.doc} TMSXGetAll
	Recursiva, recupera todos os registros de uma tag informada, que estejam na mesma hierarquia de outros registros, em um array, a partir de um nível
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param cHierarquia, characters, Hierarquia do xml desejado. Sempre a partir de um objeto xml de referencia sendo o objeto Private XMLREC o padrão.
@example
(examples)
@see (links_or_references)
/*/
Function TMSXGetAll(cHierarquia)
	Local xRet := {}
	Local aRet := {}
	Local cHrTemp := ""
	
	Local aNivel := StrToKarr(cHierarquia,":")
	
	Local nX
	Local nY
	Local nR
	Local nZ
	
	Local oObjBkp
	
	Local Item
	Local aItem
	Local nNivel := 1
	Local nLimite := Len(aNivel)
	
	nX := nNivel
	While nX <= Len(aNivel)
		
		Item := TMSXGetItens(aNivel[nX],"O")
		
		If nX != nLimite
			If ValType(Item) == "A"
			
				For nR := nX+1 to Len(aNivel)
					If !Empty(cHrTemp)
						cHrTemp += ":"
					EndIf
					cHrTemp += aNivel[nR]
				Next nR
				
				aSize(aNivel,nX-1)
				aItem := aClone(Item)
				oObjBkp := XMLREC
			
				For nY := 1 to Len(aItem)
										
					XMLREC := aItem[nY]
					aRet := TMSXGetAll(cHrTemp)
					
					For nZ := 1 to Len(aRet)
						aAdd(xRet,aRet[nZ])
					Next nZ
					
				Next nY
				
				XMLREC := oObjBkp
			ElseIf ValType(Item) == "O"
				XMLREC := Item
			EndIf
		Else
			If ValType(Item) == "A"
				For nY := 1 To Len(Item)
					aAdd(xRet,Item[nY])
				Next nY
			ElseIf ValType(Item) == "O"
				aAdd(xRet,Item)
			EndIf
		EndIf
		nX++
	EndDo	
	
Return xRet
/*/{Protheus.doc} TMSWSInit
	Inicializa o ambiente da thread
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@param pPreparein, , Empresa,Filial
@param cFunc, characters, Função que solicitou a abertura, apenas para constar no console.
@example
(examples)
@see (links_or_references)
/*/
Function TMSWSInit(pPreparein,cFunc)
	Local lReturn := .T.
	Local cPrepareIn
	Local aPreparein := pPreparein
	Local lOms := .F.
	
	If Type("cEmpAnt")=="U"
		If Empty(aPreparein)
			cPrepareIn := GetPvProfString(GetWebJob() , "TMSPREPAREIN" , "ERROR" , GetAdv97() )
			If cPrepareIn == "ERROR" .Or. Empty(cPrepareIn)
				cPrepareIn := GetPvProfString(GetWebJob() , "OMSPREPAREIN" , "ERROR" , GetAdv97() )
				lOms := .T.
			EndIf
			aPreparein := StrTokArr(cPreparein,",")
		
			If aPreparein[1] == "ERROR"
				lReturn := .F.
				SetFaultTMS('Erro leitura [TMSPREPAREIN]',"CHAVE [TMSPREPAREIN] NAO ENCONTRADA NA SECAO ["+GetWebJob()+"] DO ARQUIVO DE CONFIGURACAO ["+GetAdv97()+"]","server")
				TmsLogMsg("WARN",'[' + cValToChar(ThreadId()) + '-' + cFunc + '] ' + " CHAVE [TMSPREPAREIN] NAO ENCONTRADA NA SECAO ["+GetWebJob()+"] DO ARQUIVO DE CONFIGURACAO ["+GetAdv97()+"]")
			EndIf
		EndIf		
	
		if lReturn
			TmsLogMsg("INFO",'[' + cValToChar(ThreadId())  + '-' + cFunc + '] ' + " INICIALIZACAO DO AMBIENTE-EMPRESA:"+aPreparein[1])
			SetsDefault()
			OpenSM0()
			If SM0->(DbSeek(aPreparein[1]+aPreparein[2]))
				RpcsetType(3)
				RpcSetEnv(aPrepareIn[1],aPrepareIn[2])
				If lOms
					SetModulo("SIGAOMS","OMS")
				Else
					SetModulo("SIGATMS","TMS")
				EndIf
				TmsLogMsg("INFO",'[' + cValToChar(ThreadId())  + '-' + cFunc + '] ' + " INICIALIZACAO DO AMBIENTE-EMPRESA:"+aPreparein[1]+ ": Concluido")
			Else
				lReturn := .F.
				If Empty(pPreparein)
					SetFaultTMS('Falha ambiente',"TMS-FALHA INICILIZACAO AMBIENTE - OpenSM0()","server")
				EndIf
			EndIf
		EndIf
	EndIf

Return lReturn
/*/{Protheus.doc} TMSXFWSDL
	Retorana os WSDLS compilados no RPO.
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Function TMSXFWSDL()
	Local nX
	OMSXCRIFOL("\system\TMSXWSDL\")
	aRes := GetResArray("TMSXWSDL*")
	For nX := 1 To Len(aRes)
		Resource2File(aRes[nX],"\system\TMSXWSDL\" + aRes[nX])
	Next nX
Return


// Classe MVC para capturar mensagens de help
Static Function ModelDef(bPos)
	Local oModel
	Local oStru := FWFormModelStruct():New()
	Local aIndex   := {1, "1", "T01_DUMMY", "T01_DUMMY"}
	
	oStru:AddTable('T01',{"T01_DUMMY"},"T01_DUMMY")
	
	oStru:AddIndex( ;
			aIndex[1]  , ;       // [01] Ordem do indice
			aIndex[2]  , ;       // [02] ID
			aIndex[3]  , ;       // [03] Chave do indice
			aIndex[4]  , ;       // [04] Descrição do indice
			''         , ;       // [05] Expressão de lookUp dos campos de indice
			''         , ;   		// [06] Nickname do indice
			.T.)                	// [07] Indica se o indice pode ser utilizado pela interface  
	
	oStru:AddField("T01_DUMMY", "T01_DUMMY",'T01_DUMMY', 'C', 1, 0, )

	oModel := MPFormModel():New('TMSXFUNW', /*bPreValidacao*/, bPos, { || .T.} /*bCommit*/, /*bCancel*/ )
	
	oModel:AddFields('MdFieldBAS',,oStru)
	oModel:GetModel('MdFieldBAS'):SetDescription("dummy")
	
Return oModel

Static Function ChamaBpos(oModel)

	oModel:Setvalue('MdFieldBAS','T01_DUMMY','1')
		
Return oModel:VldData() .And. oModel:GetModel("TMSXFUNW"):VldData()

Static Function ViewDef()
	Local oView
	Local oStru := FWFormViewStruct():New()
	
	oStru:AddField( "T01_DUMMY"   ,'01' , "G"           , " "            , NIL , 'G', '', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	
	oView := FWFormView():New()
	oView:SetModel(ModelDef())
	
	oView:AddField("MdFieldBAS", oStru)
	
	oView:CreateHorizontalBox( "MASTER", 100, /*cIDOwner*/, /*lFixPixel*/)
	oView:SetOwnerView("MdFieldBAS", "MASTER")
	
Return oview

//Recebe o array de help da FwGetUltHlp
//
Static Function ConvHelp(aHelp)
	Local cMsg := ""
	Local nX
	Local cCodHelp  := ""
	Local cProbHelp := ""
	Local cSoluHelp := ""
	
	If Len(aHelp) == 3
	
		cCodHelp := AllTrim(aHelp[1])
		
		For nX := 1 To Len(aHelp[2])
			If !Empty(cProbHelp)
				cProbHelp += " "
			EndIf
			cProbHelp += AllTrim(aHelp[2,nX])
		Next nX
		
		For nX := 1 To Len(aHelp[3])
			If !Empty(cSoluHelp)
				cSoluHelp += " "
			EndIf
			cSoluHelp += AllTrim(aHelp[3,nX])
		Next nX
		
	EndIf
	
	cMsg :=  cCodHelp + ": " + cProbHelp + " - " + cSoluHelp
	
Return cMsg
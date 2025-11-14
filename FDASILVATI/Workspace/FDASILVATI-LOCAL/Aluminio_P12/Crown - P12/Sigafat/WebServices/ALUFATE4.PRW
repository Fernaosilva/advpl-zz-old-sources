#INCLUDE "TOTVSWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : ALUFATE4
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 14/05/18 | Helio Ferreira    | Web Service de integração entre o sistema Protheus e O2P | 
//          | Joao Cozer        | Primeiro método: O2P_ORDEMDEPRODUCAO                     | 
//          |                   |                  Criação de Ordens de Produção no        |      
//          |                   |                  Protheus a partir do O2P                | 
//			|					| Segundo  método: O2P_ANALISECREDITO					   |
//			|					|				   Retorno de analise de credito para o O2P|
//			|					| Terceiro método: O2P_PEDIDODEVENDA 					   |
//			|					|				   Criação de Pedido de Venda no Protheus  |
//			|					|				   a partir do O2P						   |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
                 
WSSERVICE WS_O2P DESCRIPTION "WS de integração com O2P" NAMESPACE "HTTP://WWW.PROTHEUS.COM/INTEGRACAO_02P"

	WSDATA cUserID   AS string
	WSDATA sJsonO2P  AS string
	WSDATA cDadosSai AS string
	WSDATA cFilEmp   AS String
	WSDATA cEmpresa  AS String

	WSMETHOD O2P_ORDEMDEPRODUCAO DESCRIPTION "Método de integração O2P -> Protheus - Ordens de Produção" 
	WSMETHOD O2P_ANALISECREDITO DESCRIPTION "Método de integração O2P -> Protheus - Analise de Credito"
	WSMETHOD O2P_PEDIDODEVENDA DESCRIPTION "Método de integração O2P -> Protheus - Pedido de Venda"

ENDWSSERVICE

WSMETHOD O2P_ORDEMDEPRODUCAO WSRECEIVE cEmpresa, cFilEmp, cUserID, sJsonO2P  WSSEND cDadosSai WSSERVICE WS_O2P

	Local oObj
	Local nOpcOP 
	Local cNumOp  := ""
	Local cItOp	  := ""
	Local cSqOp	  := ""
	Local cQtdD1t := 0
    Local cRetJob	 
    Local cTime	  := Time()
    Local cRetJob := ""
	
	Local aMata650
	Local cTurno  := "A"
	
	Local aAreaSC2     
	Local cLineOP

	Local nLinhas := 0
	Local cBuffer := ""
	Local cCampo  := ""
	Local nErrLin := 1   
	Local cErro
    
	Private lMSErroAuto := .F.
	Private lMsHelpAuto	:= .F.              
	
	If Empty(cEmpresa) .Or. Empty(cFilEmp)
		cRetJob := '{"Empresa e Filial nao informadas."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf

	RpcSetType(3)
	RpcSetEnv(cEmpresa,cFilEmp)
			   
	If !GetMv("CE_O2PERP",,.T.)
		cRetJob := '{"Integração O2P -> Protheus DESATIVADA"}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf	

	If !(cUserID == GetMv("CE_USRWSO2"))
		cRetJob := '{"Mensagem": "Usuario não autenticado."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf
    
	BEGIN SEQUENCE

		If FWJsonDeserialize(sJsonO2P,@oObj)
            
			If Empty(oObj:MAINORDER)
				cRetJob := '{"Mensagem": "Número da ordem de produção em branco."}'
				::cDadosSai := cRetJob
				Return .T.
			EndIf

			Memowrite("\O2P\OP_"+ alltrim(oObj:MAINORDER) + oObj:ACTION +".json" , sJsonO2P )
			
			If oObj:ACTION = "I"
				  
				SC2->(DbSetOrder(RetOrder("SC2","C2_FILIAL+C2_XNOPO2P")))
				
				If SC2->(DbSeek( AllTrim(oObj:PLANT) + Alltrim(oObj:MAINORDER)))
				    
					cRetJob := '{"OrdemProducao": "'+ SC2->C2_NUM +'","Mensagem": "Ordem de Produção Já Existe"}'
					
					SC2->(DbCloseArea())
					SB1->(DbCloseArea())
					
					::cDadosSai := cRetJob
					Return .T.
					
				EndIF    
				
				If Empty(oObj:ProductionLine)
				   cRetJob := '{"Mensagem": "Linha de produção (ProductionLine) em branco."}'
				   ::cDadosSai := cRetJob
				   Return .T.
				EndIf
			                   
				nOpcOP := 3
				cNumOp := GetSX8Num("SC2","C2_NUM")
				cItOp  := "01"
				cSqOp  := "001" 
				
				SC2->( dbSetOrder(1) )
				While SC2->( dbSeek( AllTrim(oObj:PLANT) + cNumOp + cItOp + cSqOp ) )
				   cNumOp := Soma1(cNumOp)
				End
				
			ElseIf oObj:ACTION = "D"
                         
				SC2->(DbSetOrder(RetOrder("SC2","C2_FILIAL+C2_XNOPO2P")))

				If SC2->(DbSeek( AllTrim(oObj:PLANT) + Alltrim(oObj:MAINORDER)))
					cNumOp 	:= SC2->C2_NUM
					cItOp	:= SC2->C2_ITEM
					cSqOp	:= SC2->C2_SEQUEN
					
					//cRetJob := '{"Integração O2P -> TESTE 002 ENCONTROU A OP"}'
			  		//::cDadosSai := cRetJob
			   		//Return .T.
			    
				Else
					cRetJob := '{"OrdemProducao": "'+ SC2->C2_NUM +'","Mensagem": "Ordem de Produção Não Existe"}'
					
					SC2->(DbCloseArea())
					SB1->(DbCloseArea())
					
					::cDadosSai := cRetJob
					Return .T.	
					
				Endif
				nOpcOP := 5
				
			Endif

			cLineOP := Alltrim(oObj:PRODUCTIONLINE)
            
			cQtdD1t := Round(Val(oObj:QUANTITY),4)
			
			aMata650 := {	{"C2_FILIAL"   ,StrZero(Val(oObj:PLANT),2) 		,NIL},;
							{"C2_NUM"      ,cNumOp          				,NIL},;
							{"C2_ITEM"     ,cItOp          					,NIL},;
							{"C2_SEQUEN"   ,cSqOp           				,NIL},;
							{"C2_CLINHA"   ,cLineOP         				,NIL},;
							{"C2_CTURNO"   ,cTurno           				,NIL},;
							{"C2_PRODUTO"  ,Right(Alltrim(oObj:SKUCODE),9) 	,NIL},;
							{"C2_LOCAL"    ,"01"             				,NIL},;
							{"C2_QUANT"    ,cQtdD1t         				,NIL},;
							{"C2_UM"       ,oObj:UOM         				,NIL},;
							{"C2_DATPRI"   ,dDataBase        				,NIL},;
							{"C2_DATPRF"   ,dDataBase        				,NIL},;
							{"C2_OBS"      ,"OP Gerada pelo O2P"+Time()   	,NIL},;
							{"C2_EMISSAO"  ,dDataBase        				,NIL},;
							{"C2_TPOP"     ,"F"              				,NIL},;
							{"C2_CRWTM"    ,"001"            				,NIL},;
							{"C2_XNOPO2P"  ,Alltrim(oObj:MAINORDER)   		,NIL},;
							{"C2_A_QTFIL"  ,val(oObj:CHILDORDERQUANTITY)    ,NIL},;
							{"AUTEXPLODE"  ,"N"              				,NIL}}
                            
			BeginTran()
            
            nModulo := 4  
            cFilAnt := StrZero(Val(oObj:PLANT),2)

			MsExecAuto({|x,Y| Mata650(x,Y)} , aMata650 , nOpcOP )

			If lMSErroAuto
                  
			    cErro   := MostraErro()
				nLinhas := MLCount(cErro)
				cBuffer := RTrim(MemoLine(cErro,,nErrLin))
			                                               
				While (nErrLin <= nLinhas)
					nErrLin++
					cBuffer:=RTrim(MemoLine(cErro,,nErrLin))
					If "< -- INVALIDO" $ Upper(cBuffer)
						cCampo	:=	cBuffer // AllTrim(SubStr(cBuffer,1,AT("-",cBuffer)-1))
						//cCampo	+= " - Inválido"
						Exit
					EndIf
				EndDo
				
				If Empty(cCampo)
					cCampo := cErro
				EndIf
							
				cRetJob := '{"OrdemProducao": "","Mensagem": "' + cCampo + '"}'
				::cDadosSai := cRetJob
				
				DisarmTransaction()
				
			Else

				if oObj:ACTION = "I"
				
					StartJob("U_O2P002",GetEnvServer(),.F.,cEmpresa,cFilEmp,cNumOp,cItOp,cSqOp)
					                                                                          
					cRetJob := '{"OrdemProducao": "' + cNumOp + '","Mensagem": ""}'
					::cDadosSai := cRetJob
					
				elseif oObj:ACTION = "D"
				
					cRetJob := '{"OrdemProducao": "' + cNumOp + '","Mensagem": ""}'
					::cDadosSai := cRetJob
				endif
			
				EndTran()
				ConOut(oObj:ACTION + "-" + Alltrim(oObj:MAINORDER) + "-" + ElapTime(cTime,Time()))
			Endif
			
		Else

			cRetJob := '{"Mensagem": "Nao foi possivel deserializar o Json"}'
			::cDadosSai := cRetJob

		Endif
		
	SC2->(DbCloseArea())
	SB1->(DbCloseArea())	

	END SEQUENCE
   
	ConOut(::cEmpresa + ::cFilEmp + ::cUserID + ::sJsonO2P)
	ConOut(::cDadosSai)                                
   
Return ( .T. )

WSMETHOD O2P_ANALISECREDITO WSRECEIVE cEmpresa, cFilEmp, cUserID, sJsonO2P  WSSEND cDadosSai WSSERVICE WS_O2P

	Local cRetJob 
	Local oObj   
	Local lVigente 	:= .F.
	Local nX		:= 0        
	Local nTotItem 	:= 0     
	Local nMoeda	:= 1    
	Local cBlqCred	:= ""

	If Empty(cEmpresa) .Or. Empty(cFilEmp)
		cRetJob := '{"Empresa e Filial nao informadas."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf
	
	RpcSetType(3)
	RpcSetEnv(cEmpresa,cFilEmp)	
	
	If !GetMv("CE_O2PERP",,.T.)
		cRetJob := '{"Integração O2P -> Protheus DESATIVADA"}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf	

	If !(cUserID == GetMv("CE_USRWSO2"))
		cRetJob := '{"Mensagem": "Usuario não autenticado."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf
    
	BEGIN SEQUENCE

	If FWJsonDeserialize(sJsonO2P,@oObj)
                                       
		Memowrite("\O2P\Analise_Credito_"+ alltrim(oObj:Customer) +".json" , sJsonO2P )        
	
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		If SA1->(!DbSeek(xFilial("SA1")+Right(AllTrim(oObj:Customer),6)))	
		
			cRetJob := '{"Analise":false,"Mensagem": "Cliente não encontrado"}'			
			SA1->(DbCloseArea())			
			::cDadosSai := cRetJob
			Return .T.		
		
		Else
		
			If Empty(SA1->A1_TABELA)
			
				cRetJob := '{"Analise":false,"Mensagem": "Tabela de Preço do Cliente não existe."}'			
				SA1->(DbCloseArea())			
				::cDadosSai := cRetJob
				Return .T.	
			
			EndIf  
			
			DbSelectArea("DA0")
			DA0->(DbSetOrder(1))
			If DA0->(DbSeek(xFilial("DA0")+SA1->A1_TABELA))
				While DA0->(!Eof()) .And. DA0->DA0_CODTAB == SA1->A1_TABELA .And. DA0->DA0_FILIAL == xFilial("DA0")
				    If dDataBase >= DA0->DA0_DATDE .And. dDataBase <= DA0->DA0_DATATE .And. Time() >= DA0->DA0_HORADE .And. Time() <= DA0->DA0_HORATE            
				    	lVigente := .T.
				    	Exit
				    Else
				    	DA0->(DbSkip())
				    EndIf 
				EndDo
				If !lVigente
					cRetJob := '{"Analise":false,"Mensagem": "Tabela de Preço não existe ou fora de vigência."}'			
					SA1->(DbCloseArea())
					DA0->(DbCloseArea())			
					::cDadosSai := cRetJob
					Return .T.	
				Else 
					For nX := 1 to Len(oObj:itens)
						DbSelectArea("SB1")
						SB1->(DbSetOrder(1))
						If !SB1->(dbseek(xFilial("SB1")+Right(AllTrim(oObj:itens[nx]:skuCode),9)))
							cRetJob := '{"Analise":false,"Mensagem": "Código de Produto inválido."}'			
							SA1->(DbCloseArea())
							DA0->(DbCloseArea())			
							SB1->(DbCloseArea())
							::cDadosSai := cRetJob
							Return .T.
						Else
							nTotItem += Val(oObj:itens[nX]:quantity)*POSICIONE("DA1",1,xFilial("DA1")+SA1->A1_TABELA+Right(AllTrim(oObj:itens[nX]:skuCode),9 ),"DA1_PRCVEN")
						EndIf
					Next nX				
				EndIf
			EndIf       
				
			lCredOk := MaAvalCred( SA1->A1_COD, SA1->A1_LOJA, nTotItem, nMoeda, .T., @cBlqCred )
			
			If lCredOk .AND. lVigente
				cRetJob := '{"Analise":true,"Mensagem": "Analise de Credito Aprovada."}' 
				::cDadosSai := cRetJob			
			Else
			   	cRetJob := '{"Analise":false,"Mensagem": "Analise de Credito Reprovada."}'			
				SA1->(DbCloseArea())
				DA0->(DbCloseArea())			
				SB1->(DbCloseArea())
				::cDadosSai := cRetJob
				Return .T.
			EndIf	
		EndIf
    	
  	Else
		cRetJob := '{"Analise":false,"Mensagem": "Dados (JSON)inválidos."}'			
		::cDadosSai := cRetJob
		Return .T.
	EndIf 
	
	END SEQUENCE
   
	ConOut(::cEmpresa + ::cFilEmp + ::cUserID + ::sJsonO2P)
	ConOut(::cDadosSai)                                
	
Return(.T.)                                           

WSMETHOD O2P_PEDIDODEVENDA WSRECEIVE cEmpresa, cFilEmp, cUserID, sJsonO2P  WSSEND cDadosSai WSSERVICE WS_O2P
    
	Local cJson 	:= sJsonO2P
	Local oObj
	Local aCab   := {}
	Local aItens := {}
	Local nItem  := 0
	Local _cPtaxD1 := ""
	Local _nPerPtx := 0
	Local _nNewPrc := 0
	Local ctpPV    := "V"
	Local _cCondPg := ""
	Local _cCodTab := ""
	Local _cEmpresa := cEmpresa
	Local _cFilial  := cFilEmp
	Local cTransp   := ""
	local cCliente  := ""
	Local cLoja     := ""
	Local _cMenNF   := ""
	Local _nQtdSC6  :=0
	Local _lOpTri   := .F.
	Local _nPrcUGrp := 0
	Local _nPrcRGrp := 0
	Local _cTes     := ""
	Local _nPtxTab  := 0
	Local nOpcP     := 3
	Local _oDadSai
	Local nTotItem := 0
	Local nMoeda   := 1
	Local cLoja    := "01"
	Local cBlqCred := ""
	Local lVigente := .F.
	Local dEntrega := Ctod("  /  /  ")
	Local dCarrega := CtoD("  /  /  ")
	Local cHrEntrega:= ""
	Local cCarrier := ""
	Local cTabNew  := ""
	Local lLibPed  := .F.    
	LOCAL cDataSM2 := ""  
	Local nFretPBS := 0
	Local cTpFre   := Space(1)
	
	Private _lExporta  := .F.
	private _nUltPtx   := 0
	Private lMSErroAuto := .F.
	Private cPedido  := ""
	Private PedidoMS := ""
	Private _cPedOri := ""
	Private _cFilOri := ""
	
	If Empty(cEmpresa) .Or. Empty(cFilEmp)
		cRetJob := '{"Empresa e Filial nao informadas."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf
	ConOut("1" + Time())	
	RpcSetType(3)
	RpcSetEnv(cEmpresa,cFilEmp)	
	ConOut("2" + Time())
	If !GetMv("CE_O2PERP",,.T.)
		cRetJob := '{"Integração O2P -> Protheus DESATIVADA"}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf	

	If !(cUserID == GetMv("CE_USRWSO2"))
		cRetJob := '{"Mensagem": "Usuario não autenticado."}'
		::cDadosSai := cRetJob
		Return .T.
	EndIf

	If !(FWJsonDeserialize(cJson,@oObj))
		cRetJob := '{"Mensagem": "Erro no Json!"}'
		::cDadosSai := cRetJob
		Return .T. 
	EndIf

	Memowrite("\O2P\Pedido_Venda_"+ alltrim(oObj:Docid) + alltrim(oObj:action) +".json" , cJson )
	ConOut("3" + Time())
	If oObj:action $ "I/R"
		nOpcP := 3
		cPedido := RetNumPVE()
		DbSelectArea("SC5")
		DbSetOrder(RetOrder("SC5"),"C5_FILIAL+C5_NRPV02")
		If DbSeek( xFilial("SC5") + alltrim( oObj:Docid ) )
			cRetJob := '{"Mensagem": "Pedido O2P:'+alltrim( oObj:Docid )+' Já foi integrado ao Protheus com Nro:'+Alltrim(SC5->C5_NUM)+'"}'
			::cDadosSai := cRetJob
			Return .T.
		endif
		
		For nX := 1 to Len(oObj:itens)
			dbselectArea("SB1")
			dbSetOrder(1)
			ConOut("Produto"+cFilAnt+" "+cEmpAnt+ " - " + xFilial("SB1"))
			If !SB1->(dbseek(xFilial("SB1") + Right( alltrim(oObj:itens[nx]:skuCode),9) ) )
				cRetJob := '{"Mensagem": "Código de Produto inválido. Produto: '+Right( alltrim(oObj:itens[nx]:skuCode),9)+'"}'
				::cDadosSai := cRetJob
				Return .T. 
			ElseIf SB1->B1_MSBLQL=="1"    
				cRetJob := '{"Mensagem": "Produto Bloqueado. Verifique o Cadastro de Produto "}'
				::cDadosSai := cRetJob
				Return .T. 
			EndIf
		Next nX

		dbSelectArea("SA1")
		dbSetOrder(1)
		If !SA1->(dbSeek(xFilial("SA1") + Right( alltrim(oObj:Customer),6 ) ) )
			cRetJob := '{"Mensagem": "Cliente não encontrado."}'
			::cDadosSai := cRetJob
			Return .T. 
		ElseIf 	SA1->A1_MSBLQL=="1"
			cRetJob := '{"Mensagem": "Cliente bloqueado."}'
			::cDadosSai := cRetJob
			Return .T. 
		Else			
			cTabNew := fUltTab(Right( alltrim(oObj:Customer),6 ), "01", Right( alltrim(oObj:itens[1]:skuCode),9))
			cTabPrc := ""
	        if Alltrim(cTabNew)=""
				cRetJob := '{"Mensagem": "Tabela de preço inválida ou fora da vigência."}'
				::cDadosSai := cRetJob
				Return .T. 
	        endif
	
			dbSelectArea("DA0")
			dbSetOrder(1)
			If DA0->(dbSeek(xFilial("DA0")+cTabNew))
				cTabPrc := SA1->A1_TABELA
				IF cTabPrc <> cTabNew
					if Reclock("SA1",.F.)
						SA1->A1_TABELA := cTabNew
						MsUnlock()
						cTabPrc := cTabNew
					else
					   	cRetJob := '{"Mensagem": "Cliente sendo atualizado no momento. Tente mais tarde."}'
						::cDadosSai := cRetJob
						Return .T. 
					endif
				endif
			EndIf
	
			_cFilial := Right(alltrim(oObj:plant),2)
			While !DA0->(EOF()) .AND. DA0->DA0_CODTAB == cTabPrc .AND. DA0->DA0_FILIAL=_cFilial
				If Date() >= DA0->DA0_DATDE .AND. Date() <= DA0->DA0_DATATE .AND. Time() >= DA0->DA0_HORADE .AND. Time() <= DA0->DA0_HORATE
					lVigente := .T.
				EndIf
				DA0->(dbSkip())
			End
			If !lVigente
				cRetJob := '{"Mensagem": "Tabela de Preço não existe ou fora de vigência."}'
				::cDadosSai := cRetJob
				Return .T. 
			EndIf
			For nX := 1 to Len(oObj:itens)
				dbSelectArea("DA1")
				dbSetOrder(1)
				If dbSeek(xFilial("DA1")+SA1->A1_TABELA+Right( alltrim(oObj:itens[nx]:skuCode),9 ))
					nTotItem += Val(oObj:itens[nx]:quantity)* DA1->DA1_PRCVEN
				EndIf
			Next nX
		EndIf
		
	elseIF oObj:action = "C"
		nOpcP := 4
		DbSelectArea("SC5")
		DbSetOrder(RetOrder("SC5"),"C5_FILIAL+C5_NRPV02")
		if !DbSeek( xFilial("SC5") + alltrim( oObj:Docid ) )
			cRetJob := '{"Mensagem": "Pedido O2P:'+alltrim( oObj:Docid )+' não foi integrado ao Protheus e não pode ser alterado!"}'
			::cDadosSai := cRetJob
			Return .T. 
		EndIf
		For nX := 1 to Len(oObj:itens)
			dbselectArea("SB1")
			dbSetOrder(1)
			If !SB1->(dbseek(xFilial("SB1") + Right( alltrim(oObj:itens[nx]:skuCode),9) ) )
				cRetJob := '{"Mensagem": "Código de Produto inválido. Produto: '+Right( alltrim(oObj:itens[nx]:skuCode),9)+'"}'
				::cDadosSai := cRetJob
				Return .T. 
			ElseIf SB1->B1_MSBLQL=="1"
				cRetJob := '{"Mensagem": "Produto Bloqueado. Verifique o Cadastro de Produto "}'
				::cDadosSai := cRetJob
				Return .T. 
			EndIf
		Next nX

		dbSelectArea("SA1")
		dbSetOrder(1)
		If !SA1->(dbSeek(xFilial("SA1") + Right( alltrim(oObj:Customer),6 ) ) )
			cRetJob := '{"Mensagem": "Cliente não encontrado."}'
			::cDadosSai := cRetJob
			Return .T. 
		ElseIf 	SA1->A1_MSBLQL=="1"
			cRetJob := '{"Mensagem": "Cliente bloqueado."}'
			::cDadosSai := cRetJob
			Return .T. 
		ElseIf Empty(SA1->A1_TABELA)
			cRetJob := '{"Mensagem": "Cliente sem tabela de preço."}'
			::cDadosSai := cRetJob
			Return .T. 
		Else
			For nX := 1 to Len(oObj:itens)
				dbSelectArea("DA1")
				dbSetOrder(1)
				If dbSeek(xFilial("DA1")+SA1->A1_TABELA+Right( alltrim(oObj:itens[nx]:skuCode),9 ))
					nTotItem += Val(oObj:itens[nx]:quantity)* DA1->DA1_PRCVEN
				EndIf
			Next nX
		EndIf
		cPedido := SC5->C5_NUM 
	elseIF oObj:action = "D"
		nOpcP := 5
		
		cFilAnt := oObj:OldPlant                         
		
		DbSelectArea("SC5")
		DbSetOrder(RetOrder("SC5","C5_FILIAL+C5_NUM"))
		ConOut(alltrim( oObj:Docid )) 
		ConOut(xFilial("SC5") + alltrim( oObj:OldProtheusNumber ))
		if !DbSeek( xFilial("SC5") + alltrim( oObj:OldProtheusNumber ) )
			cRetJob := '{"Mensagem": "Pedido O2P:'+alltrim( oObj:OldProtheusNumber )+' não foi integrado ao Protheus e não pode ser excluído!"}'
			::cDadosSai := cRetJob
			Return .T.
		else
			cPedido := SC5->C5_NUM
			
		endif
	EndIf
    
	ConOut("4" + Time())
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek( xFilial("SA1") + Right( oObj:customer,6) )
	cCliente := SA1->A1_COD
	cLoja    := SA1->A1_LOJA
	_cPTaxD1 := SA1->A1_A_PTXD1
	_nPerPtx := SA1->A1_A_PEPTX
	_nUltPtx  := U_GETPTAX2(Date())   
	
	ConOut("5" + Time())
	If SA1->A1_EST == "EX"
		_lExporta := .T.
		If SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
			aadd(aCab,{"C5_A_LOEMB"   ,"13226"               ,nil})
		ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"
			aadd(aCab,{"C5_A_LOEMB"   ,"41173"               ,nil})
		ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0104"
			aadd(aCab,{"C5_A_LOEMB"   ,"42285"               ,nil})
		ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0105"
			aadd(aCab,{"C5_A_LOEMB"   ,"32441"               ,nil})
		ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0106"
			aadd(aCab,{"C5_A_LOEMB"   ,"23205"               ,nil})
		EndIf
	Else
		_lExporta := .F.
	EndIf                    
	
	ConOut("6" + Time())
	AtuTabPrc( SA1->A1_COD , SA1->A1_LOJA , "1" , "" )
	ConOut("7" + Time())
	If VldPedOE(cPedido,"")
		cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Existe Ordem de Embarque para esse Pedido"}'
		::cDadosSai := cRetJob
		Return .T. 
	EndIf
	ConOut("8" + Time())
	_cCondPg := TRBTab->ZR_CONDPAG
	_cCodTab := TRBTab->ZR_CODTAB

	If Empty(_cCondPg) .OR. Empty(_cCodTab)
		cRetJob := '{"Mensagem": "Cliente sem Condição de pagamento ou Tipo de movimentação"}'
		::cDadosSai := cRetJob
		Return .T. 
	EndIf        
	
	If !empty(oObj:customerTriangulation)
		ctpPV := "T"
		_lOpTri := .T.
		aadd(aCab,{"C5_CLIR"  ,Right( oObj:customerTriangulation,6) ,nil})
		aadd(aCab,{"C5_LOJAR" ,"01" ,nil})
	endif
	ConOut("9" + Time())	
	aadd(aCab,{"C5_NUM"       ,cPedido           ,nil})
	aadd(aCab,{"C5_TIPO"      ,'N'               ,nil})
	aadd(aCab,{"C5_CLIENTE"   ,cCliente          ,nil})
	aadd(aCab,{"C5_LOJACLI"   ,cLoja             ,nil})
	aadd(aCab,{"C5_CRWTIPO"   ,ctpPV             ,nil})
	aadd(aCab,{"C5_PEDCLIE"   ,"0"               ,nil})
	aadd(aCab,{"C5_TRANSP"    ,cTransp           ,nil})
	If _lExporta
		aadd(aCab,{"C5_TIPOCLI"   ,"X"           ,nil})
	Else
		aadd(aCab,{"C5_TIPOCLI"   ,"R"           ,nil})
	EndIf
	aadd(aCab,{"C5_CONDPAG"   ,_cCondPg          ,nil})
	aadd(aCab,{"C5_TPFRETE"   ,iif(oObj:shipmentType="CIF","C","F") ,nil})                 
	aadd(aCab,{"C5_MENNOTA"   ,_cMenNF           ,nil})
	aadd(aCab,{"C5_NRPVO2"    ,oObj:Docid        ,nil})
	ConOut("10" + Time())	                                                      
	for o:= 1 to len(oObj:itens)
		For nI := 1 to Len(oObj:itens[o]:Deliveries)
			If Empty(oObj:itens[o]:Deliveries[nI]:Date)
				cRetJob := '{"Mensagem": "Data de entrega não informada, revise o pedido"}'
				::cDadosSai := cRetJob
				Return .T. 
			Else
				dEntrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:Date,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,1,4))
				cHrEntrega := Subs(oObj:itens[o]:Deliveries[nI]:Date,12,5)                                                                                                     
				dCarrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,1,4))
				cCarrier   := Right(oObj:itens[o]:Deliveries[nI]:Carrier,6)
				dbSelectArea("SA4")
				dbSetOrder(1)
				If !SA4->(dbSeek(xFilial("SA4")+cCarrier))
					cRetJob := '{"Mensagem": "A Transportadora informada no item do Pedido, não existe no Protheus!"}'
					::cDadosSai := cRetJob
					Return .T. 
				EndIf
			EndIf
			SB1->(dbSeek(xFilial("SB1") + Right( oObj:itens[o]:skucode,9) ))
			DA1->(dbSeek(xFilial("DA1") + _cCodTab + Right( oObj:itens[o]:skucode,9) ))
			
			_nQtdSC6 := val(oObj:itens[o]:Deliveries[nI]:quantity)
			
			AtuTabPrc( cCliente , cLoja , "2" , SB1->B1_COD  )
			dbSelectArea("TRBTab")
			
			_nPrcUGrp := TRBTab->PBS_A_PVUS 
			_nPrcRGrp := TRBTab->PBS_A_PVRL 
			_nPtxTab  := TRBTab->ZR_PTAX
			
			lContinuaTes := .T.
			
			If _lOpTri
				dbSelectArea("ZZG")
				dbSetOrder( 1 )
				If dbSeek( xFilial("ZZG") + cCliente + cLoja )
					If ZZG->ZZG_A_TRIA == "S" .AND. Empty( ZZG->ZZG_A_TES4 ) 
						cRetJob := '{"Mensagem": "TES Operacao Triangular não preenchido no Cadastro de Clientes Adicionais!"}'
						::cDadosSai := cRetJob
						Return .T. 
					Else
						If ZZG->ZZG_A_TRIA != "S"  
							cRetJob := '{"Mensagem": "Tipo de Pedido definido como Operacao Triangular. Ajustar Cadastro de Clientes Adicionais"}'
							::cDadosSai := cRetJob
							Return .T.
						Else
							dbSelectArea("SF4")
							dbSetOrder( 1 )
							If dbSeek( xFilial("SF4") + ZZG->ZZG_A_TES4 )
								If SF4->F4_ESTOQUE = "S" .AND. SB1->B1_TIPO == "PA"
									cRetJob := '{"Mensagem": "TES informada na Tabela de Preço '+_cCodTab+' atualiza estoque. Ajustar TES para que não atualize estoque"}'
									::cDadosSai := cRetJob
									Return .T.
								Endif
	
								_cTes := ZZG->ZZG_A_TES4 
							
								lContinuaTes := .F. 
	
							Endif
						Endif
					Endif
			    EndIf
			EndIf
			
			If lContinuaTes
				If Empty(TRBTab->ZS_TESPRIO)
				
					_cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")
			
					If _cPauta == "S"
						If Empty(TRBTab->ZR_A_TES1)
							cRetJob := '{"Mensagem": "Campo TES Pauta nao esta preenchido na tabela de preco do cliente. Entrar em contato com depto comercial"}'
							::cDadosSai := cRetJob
							Return .T.
						Else
							_cTes := TRBTab->ZR_A_TES1 
						Endif
					
					ElseIf _cPauta == 'I'
						If Empty(TRBTab->ZR_A_TES2) 
							cRetJob := '{"Mensagem": "Campo TES Isento nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}'
							::cDadosSai := cRetJob
							Return .T.
						Else
							_cTes := TRBTab->ZR_A_TES2
						Endif
					
					Else
						If Empty(TRBTab->ZR_A_TES)
							cRetJob := '{"Mensagem": "Campo TES Aliquota nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}'
							::cDadosSai := cRetJob
							Return .T.
					    Else
							_cTes := TRBTab->ZR_A_TES
					    Endif
					Endif
				Else
					_cTes := TRBTab->ZS_TESPRIO
				EndIf
			EndIf
			                                    
			If _cPTaxD1 == "S" 
				_nNewPrc := U_ALUFATA4( SB1->B1_COD , SB1->B1_GRUPO , _nPrcUGrp , _nPrcRGrp , _nUltPtx , _cTes , _nPtxTab )
				aadd(aItens,{	{"C6_ITEM"  , strzero(++nItem,2),NIL},;
								{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
								{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
								{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
								{"C6_PRCVEN" ,_nNewPrc		 	                ,NIL},;
								{"C6_VALOR"  ,ROUND(_nQtdSC6 *_nNewPrc,2)       ,NIL},;
								{"C6_PRUNIT" ,_nNewPrc			                ,NIL},;
								{"C6_TES"    ,_cTes                             ,NIL},;
								{"C6_ENTREG" ,dEntrega                          ,NIL},;
								{"C6_A_DTCAR",dCarrega                          ,NIL},;
								{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
								{"C6_XTRANS" ,cCarrier                          ,NIL},;
								{"C6_LOCAL"  ,"01"                              ,NIL},;
								{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL},;
								{"C6_PEDCLI" ,oObj:itens[o]:CustomerPo          ,NIL}})
			ElseIf _cPTaxD1 == "M" 
				_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) 
				aadd(aItens,{	{"C6_ITEM"  ,strzero(++nItem,2) ,NIL},;
								{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
								{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
								{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
								{"C6_PRCVEN" ,_nNewPrc		 	                ,NIL},;
								{"C6_VALOR"  ,ROUND(_nQtdSC6 *_nNewPrc,2)       ,NIL},;
								{"C6_PRUNIT" ,_nNewPrc			                ,NIL},;
								{"C6_TES"    ,_cTes                             ,NIL},;
								{"C6_ENTREG" ,dEntrega                          ,NIL},;
								{"C6_A_DTCAR",dCarrega                          ,NIL},;
								{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
								{"C6_XTRANS" ,cCarrier                          ,NIL},;
								{"C6_LOCAL"  ,"01"                              ,NIL},;
								{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL},;
								{"C6_PEDCLI" ,oObj:itens[o]:CustomerPo          ,NIL}})
			Else 
				aadd(aItens,{	{"C6_ITEM"   ,strzero(++nItem,2),NIL},;
								{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
								{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
								{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
								{"C6_PRCVEN" ,DA1->DA1_PRCVEN                   ,NIL},;
								{"C6_VALOR"  ,ROUND(_nQtdSC6 *DA1->DA1_PRCVEN,2),NIL},;
								{"C6_PRUNIT" ,DA1->DA1_PRCVEN                   ,NIL},;
								{"C6_ENTREG" ,dEntrega                          ,NIL},;
								{"C6_A_DTCAR",dCarrega                          ,NIL},;
								{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
								{"C6_XTRANS" ,cCarrier                          ,NIL},;
								{"C6_TES"    ,_cTes                             ,NIL},;
								{"C6_LOCAL"  ,"01"                              ,NIL},;
								{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL},;
								{"C6_PEDCLI" ,oObj:itens[o]:CustomerPo          ,NIL}})
			EndIf
		Next nI
	next o
	ConOut("11" + Time())
	dbselectarea("SX1")
	dbsetorder(1)
	if dbseek("MTA410    "+"01")
	   Reclock("SX1",.F.)
	   SX1->X1_PRESEL=2
	   MsUnlock()
	endif   
	
	lAutoErrNoFile := .T.
	lMSHelpAuto := .T.
	MSExecAuto({|x,y,z|Mata410(x,y,z)} , aCab , aItens , nOpcP )
	ConOut("12" + Time())
	dbselectarea("SX1")
	dbsetorder(1)
	IF dbseek("MTA410    "+"01")
	   Reclock("SX1",.F.)
	   SX1->X1_PRESEL=1
	   MsUnlock()
	Endif
	
	lMSHelpAuto := .F.
	ConOut("13" + Time())	
	If lMSErroAuto
		cMsgExec := "Erro(s) na geração do pedido de venda: "+ cPedido+"  - " + XCONVERRLOG(GetAutoGrLog())
		cRetJob := '{"Mensagem": "'+cMsgExec+'"}'
		::cDadosSai := cRetJob
		Return .T. 
	else
	    FElimSC9(SC5->C5_NUM)
	EndIf
	ConOut("14" + Time())	
	If oObj:action = "I"                   
		cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Pedido incluído com sucesso!"}'
		::cDadosSai := cRetJob
		Return .T. 
	elseIF oObj:action = "C"
		cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Pedido alterado com sucesso!"}'
		::cDadosSai := cRetJob
		Return .T. 
	elseIF oObj:action = "D" 
		cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Pedido deletado com sucesso!"}'
		::cDadosSai := cRetJob
		Return .T. 
	ElseIf oObj:action = "R"
		ConOut("R1" + Time())
		_cPedidoIncluido := cPedido
		_cFilialOrigemPd := SC5->C5_FILIAL
		_cPedOri         := oObj:OldProtheusNumber
		_cFilOri         := oObj:OldPlant
		
		If Empty(_cPedOri) .or. Empty(_cFilOri)
			cRetJob := '{"Mensagem": "Pedido ou Planta original não preenchidos, verifique!"}'
			::cDadosSai := cRetJob
			Return .T.
		EndIf				
			 
		aCab := {}
		aItens := {} 
		    
		nOpcP := 5
		cPedido := _cPedOri
	    
	    ConOut("R2" + Time()) 
		If !empty(oObj:customerTriangulation)
			ctpPV := "T"
			_lOpTri := .T.
			aadd(aCab,{"C5_CLIR"  ,Right( oObj:customerTriangulation,6) ,nil})
			aadd(aCab,{"C5_LOJAR" ,"01" ,nil})
		endif
			
		aadd(aCab,{"C5_NUM"       ,cPedido           ,nil})
		aadd(aCab,{"C5_TIPO"      ,'N'               ,nil})
		aadd(aCab,{"C5_CLIENTE"   ,cCliente          ,nil})
		aadd(aCab,{"C5_LOJACLI"   ,cLoja             ,nil})
		aadd(aCab,{"C5_CRWTIPO"   ,ctpPV             ,nil})
		aadd(aCab,{"C5_TRANSP"    ,cTransp           ,nil})
		aadd(aCab,{"C5_PEDCLIE"   ,"0"               ,nil})
		If _lExporta
			aadd(aCab,{"C5_TIPOCLI"   ,"X"           ,nil})
		Else
			aadd(aCab,{"C5_TIPOCLI"   ,"R"           ,nil})
		EndIf
		aadd(aCab,{"C5_CONDPAG"   ,_cCondPg          ,nil})
		aadd(aCab,{"C5_TPFRETE"   ,iif(oObj:shipmentType="CIF","C","F") ,nil})
		aadd(aCab,{"C5_MENNOTA"   ,_cMenNF           ,nil})
		aadd(aCab,{"C5_NRPVO2"   ,oObj:Docid        ,nil})
		          
		ConOut("R3" + Time())
		for o:= 1 to len(oObj:itens)
			For nI := 1 to Len(oObj:itens[o]:Deliveries)
				If Empty(oObj:itens[o]:Deliveries[nI]:Date)
					cRetJob := '{"Mensagem": "Data de entrega não informada, revise o pedido"}'
					::cDadosSai := cRetJob
					Return .T. 
				Else
					dEntrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:Date,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,1,4))
					cHrEntrega := Subs(oObj:itens[o]:Deliveries[nI]:Date,12,5)
					dCarrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,1,4))
					cCarrier   := Right(oObj:itens[o]:Deliveries[nI]:Carrier,6)
					dbSelectArea("SA4")
					dbSetOrder(1)
					If !SA4->(dbSeek(xFilial("SA4")+cCarrier))
						cRetJob := '{"Mensagem": "A Transportadora informada no item do Pedido, não existe no Protheus!"}'
						::cDadosSai := cRetJob
						Return .T. 
					EndIf
				EndIf
				SB1->(dbSeek(xFilial("SB1") + Right( oObj:itens[o]:skucode,9) ))
				DA1->(dbSeek(xFilial("DA1") + _cCodTab + Right( oObj:itens[o]:skucode,9) ))
				
				_nQtdSC6 := val(oObj:itens[o]:Deliveries[nI]:quantity)
				
				AtuTabPrc( cCliente , cLoja , "2" , SB1->B1_COD  )
				dbSelectArea("TRBTab")
				
				_nPrcUGrp := TRBTab->PBS_A_PVUS 
				_nPrcRGrp := TRBTab->PBS_A_PVRL 
				_nPtxTab  := TRBTab->ZR_PTAX
				
				lContinuaTes := .T.
			
				If _lOpTri
					dbSelectArea("ZZG")
					dbSetOrder( 1 )
					If dbSeek( xFilial("ZZG") + cCliente + cLoja )
						If ZZG->ZZG_A_TRIA == "S" .AND. Empty( ZZG->ZZG_A_TES4 )
							cRetJob := '{"Mensagem": "TES Operacao Triangular não preenchido no Cadastro de Clientes Adicionais!"}'
							::cDadosSai := cRetJob
							Return .T. 
						Else
							If ZZG->ZZG_A_TRIA != "S"
								cRetJob := '{"Mensagem": "Tipo de Pedido definido como Operacao Triangular. Ajustar Cadastro de Clientes Adicionais"}'
								::cDadosSai := cRetJob
								Return .T. 
							Else
								dbSelectArea("SF4")
								dbSetOrder( 1 )
								If dbSeek( xFilial("SF4") + ZZG->ZZG_A_TES4 )
									If SF4->F4_ESTOQUE = "S" .AND. SB1->B1_TIPO == "PA"
										cRetJob := '{"Mensagem": "TES informada na Tabela de Preço '+_cCodTab+' atualiza estoque. Ajustar TES para que não atualize estoque"}'
										::cDadosSai := cRetJob
										Return .T.
									Endif
		
									_cTes := ZZG->ZZG_A_TES4 
							
									lContinuaTes := .F. 
										
								Endif
							Endif
						Endif
				    EndIf
				EndIf
				
				If lContinuaTes
				
					If Empty(TRBTab->ZS_TESPRIO)
				
						_cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")
				
						If _cPauta == "S"
							If Empty(TRBTab->ZR_A_TES1)
								cRetJob := '{"Mensagem": "Campo TES Pauta nao esta preenchido na tabela de preco do cliente. Entrar em contato com depto comercial"}'
								::cDadosSai := cRetJob
								Return .T.
							Else
								_cTes := TRBTab->ZR_A_TES1 
							Endif
						
						ElseIf _cPauta == 'I'
							If Empty(TRBTab->ZR_A_TES2)
								cRetJob := '{"Mensagem": "Campo TES Isento nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}'
								::cDadosSai := cRetJob
								Return .T.
							Else
								_cTes := TRBTab->ZR_A_TES2
							Endif
						
						Else
							If Empty(TRBTab->ZR_A_TES)
								cRetJob := '{"Mensagem": "Campo TES Aliquota nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}'
								::cDadosSai := cRetJob
								Return .T.
						    Else
								_cTes := TRBTab->ZR_A_TES
						    Endif
						Endif
					Else
						_cTes := TRBTab->ZS_TESPRIO
					EndIf
				EndIf
				
				If _cPTaxD1 == "S" 
					_nNewPrc := U_ALUFATA4( SB1->B1_COD , SB1->B1_GRUPO , _nPrcUGrp , _nPrcRGrp , _nUltPtx , _cTes , _nPtxTab ) 
					aadd(aItens,{	{"C6_ITEM"  , strzero(++nItem,2),NIL},;
									{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
									{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
									{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
									{"C6_PRCVEN" ,_nNewPrc		 	                ,NIL},;
									{"C6_VALOR"  ,ROUND(_nQtdSC6 *_nNewPrc,2)       ,NIL},;
									{"C6_PRUNIT" ,_nNewPrc			                ,NIL},;
									{"C6_TES"    ,_cTes                             ,NIL},;
									{"C6_ENTREG" ,dEntrega                          ,NIL},;
									{"C6_A_DTCAR",dCarrega                          ,NIL},;
									{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
									{"C6_XTRANS" ,cCarrier                          ,NIL},;
									{"C6_LOCAL"  ,"01"                              ,NIL},;
									{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL}})
				ElseIf _cPTaxD1 == "M" 
					_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) 
					aadd(aItens,{	{"C6_ITEM"  ,strzero(++nItem,2) ,NIL},;
									{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
									{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
									{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
									{"C6_PRCVEN" ,_nNewPrc		 	                ,NIL},;
									{"C6_VALOR"  ,ROUND(_nQtdSC6 *_nNewPrc,2)       ,NIL},;
									{"C6_PRUNIT" ,_nNewPrc			                ,NIL},;
									{"C6_TES"    ,_cTes                             ,NIL},;
									{"C6_ENTREG" ,dEntrega                          ,NIL},;
									{"C6_A_DTCAR",dCarrega                          ,NIL},;
									{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
									{"C6_XTRANS" ,cCarrier                          ,NIL},;
									{"C6_LOCAL"  ,"01"                              ,NIL},;
									{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL}})
				Else 
					aadd(aItens,{	{"C6_ITEM"   ,strzero(++nItem,2),NIL},;
									{"C6_PRODUTO",SB1->B1_COD                       ,NIL},;
									{"C6_UM"     ,SB1->B1_UM                        ,NIL},;
									{"C6_QTDVEN" ,_nQtdSC6                          ,NIL},;
									{"C6_PRCVEN" ,DA1->DA1_PRCVEN                   ,NIL},;
									{"C6_VALOR"  ,ROUND(_nQtdSC6 *DA1->DA1_PRCVEN,2),NIL},;
									{"C6_PRUNIT" ,DA1->DA1_PRCVEN                   ,NIL},;
									{"C6_ENTREG" ,dEntrega                          ,NIL},;
									{"C6_A_DTCAR",dCarrega                          ,NIL},;
									{"C6_XHRENT" ,cHrEntrega                        ,NIL},;
									{"C6_XTRANS" ,cCarrier                          ,NIL},;
									{"C6_TES"    ,_cTes                             ,NIL},;
									{"C6_LOCAL"  ,"01"                              ,NIL},;
									{"C6_DESCRI" ,SB1->B1_DESC                      ,NIL}})
				EndIf
			Next nI
		next o
	               
		ConOut("R4" + Time())
		dbselectarea("SX1")
	    dbsetorder(1)
	    if dbseek("MTA410    "+"01")
	       Reclock("SX1",.F.)
	       SX1->X1_PRESEL=2
	       MsUnlock()
	    Endif
		   
		lAutoErrNoFile := .T.
		lMSHelpAuto := .T.
		MSExecAuto({|x,y,z|Mata410(x,y,z)} , aCab , aItens , 3 )
		ConOut("R5" + Time())		
	    dbselectarea("SX1")
	    dbsetorder(1)
	    if dbseek("MTA410    "+"01")
	       Reclock("SX1",.F.)
	       SX1->X1_PRESEL=1
	       MsUnlock()
	    Endif
	
		lMSHelpAuto := .F.
		          
		ConOut("R6" + Time())
		If lMSErroAuto 

		    aCab := {}
			aadd(aCab,{"C5_NUM"       ,_cPedidoIncluido  ,nil})
			aadd(aCab,{"C5_TIPO"      ,'N'               ,nil})
		                           
		    aItens := {}
		    
	        dbselectarea("SX1")
	        dbsetorder(1)
	        IF dbseek("MTA410    "+"01")
	           Reclock("SX1",.F.)
	           SX1->X1_PRESEL=2
	           MsUnlock()
	        Endif
	        
			lMSErroAuto := .F.
			lAutoErrNoFile := .T.
			lMSHelpAuto := .T.
			MSExecAuto({|x,y,z|Mata410(x,y,z)} , aCab , aItens , 3 ) 
			ConOut("R7" + Time())
	        dbselectarea("SX1")
	        dbsetorder(1)
	        IF dbseek("MTA410    "+"01")
	           Reclock("SX1",.F.)
	           SX1->X1_PRESEL=1
	           MsUnlock()
	        Endif
	        
			ConOut(_cPedidoIncluido)
			ConOut(cPedido)
			If lMSErroAuto
				cRetJob := '{"Pedido": "'+ _cPedidoIncluido +'","Mensagem": "Transferência entre filiais inconsistente!"}'
				::cDadosSai := cRetJob
			Else
				cRetJob := '{"Pedido": "'+ _cPedidoIncluido +'","Mensagem": "Pedido transferido com sucesso!"}'
				::cDadosSai := cRetJob
			EndIf	
		Else	
			cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Pedido transferido com sucesso!"}'
			::cDadosSai := cRetJob
		EndIf       
		
	EndIf         
	ConOut("R8" + Time())
	
Return .T. 

Static Function RetNumPVE()

	Local aArea := GetArea()
	Local cNumPV := GetSx8Num("SC5")
	
	While SC5->(dbSeek(xFilial("SC5")+cNumPV))
		cNumPV := soma1(alltrim(cNumPV))
	End
	
	RestArea(aArea)
	
Return cNumPV

Static Function AtuTabPrc( A1COD , A1LOJA , cOpc , cCodPro )

	Local cQuery   := ""
	Local cCliente := A1COD
	Local cLoja    := A1LOJA
	
	If SELECT("TRBTab") > 0
		dbSelectArea("TRBTab")
		dbCloseArea()
	Endif
	
	cQuery  := " SELECT "
	cQuery	+= "     SZR.ZR_CODTAB, SZR.ZR_DATADE, SZR.ZR_DATAATE, SZR.ZR_CONDPAG, SZR.ZR_CLIENTE, SZR.ZR_LOJACLI, "
	cQuery	+= "     SZR.ZR_STATUS, SZR.ZR_A_TPFRE, SZR.ZR_A_TES, SZR.ZR_A_TES1, SZR.ZR_A_TES2, ZR_TESPIA, SZR.ZR_A_MENNF, SZR.ZR_A_FRETE, "
	cQuery	+= "     SZR.ZR_PTAX, SZR.ZR_A_TES2, SZS.ZS_ITEM, SZS.ZS_CODPRO, SZS.ZS_PRCVEN, DA1.DA1_PRCVEN, SZS.ZS_A_PEDCL, SZS.ZS_A_ITPCL, SZS.ZS_TESPRIO, "
	cQuery	+= "	 SA1.A1_COD, SA1.A1_LOJA, SA1.A1_EST, SA1.A1_A_PTXD1, SA1.A1_A_PEPTX, "
	cQuery	+= "	 B1.B1_COD, B1.B1_DESC, B1.B1_GRUPO, "
	cQuery	+= "	 SBM.BM_GRUPO, SBM.BM_A_PCPTA, "
	cQuery	+= "	 PBS.PBS_A_CODT, PBS.PBS_A_CODG, PBS.PBS_A_PVUS, PBS.PBS_A_PVRL, PBS.PBS_A_PRUS, PBS.PBS_A_PRRL, PBS.PBS_A_TIPG, PBS.PBS_A_TPFR, PBS.PBS_A_VLPR, PBS.PBS_A_VLFR "
	cQuery	+= " FROM " + RetSQLName("SZR") + " SZR, " + RetSqlName("SZS") + " SZS, " + RetSqlName("DA0") + " DA0, " + RetSqlName("SA1") + " SA1, " + RetSqlName("SB1") + " B1, " + RetSqlName("SBM") + " SBM, " + RetSqlName("PBS") + " PBS, " + RetSqlName("DA1") + " DA1 "
	cQuery	+= " WHERE "
	cQuery	+= "     SZR.ZR_FILIAL  = '" + xFilial("SZR") + "'"
	cQuery	+= " AND SZS.ZS_FILIAL  = SZR.ZR_FILIAL"
	cQuery	+= " AND DA0.DA0_FILIAL = SZR.ZR_FILIAL"
	cQuery	+= " AND PBS.PBS_FILIAL = SZR.ZR_FILIAL"
	cQuery	+= " AND DA1.DA1_FILIAL = DA0.DA0_FILIAL"
	cQuery	+= " AND SA1.A1_FILIAL  = '" + xFilial("SA1") + "'"
	cQuery	+= " AND B1.B1_FILIAL   = SZR.ZR_FILIAL"
	cQuery	+= " AND SBM.BM_FILIAL  = B1.B1_FILIAL"
	cQuery	+= " AND SZS.ZS_CODTAB  = SZR.ZR_CODTAB"
	cQuery	+= " AND DA0.DA0_CODTAB = SZR.ZR_CODTAB"
	cQuery	+= " AND DA1.DA1_CODTAB = DA0.DA0_CODTAB"
	cQuery	+= " AND SA1.A1_COD     = SZR.ZR_CLIENTE"
	cQuery	+= " AND SA1.A1_LOJA    = SZR.ZR_LOJACLI"
	cQuery	+= " AND B1.B1_COD      = SZS.ZS_CODPRO"
	cQuery	+= " AND SBM.BM_GRUPO   = B1.B1_GRUPO"
	cQuery	+= " AND DA1.DA1_CODPRO = SZS.ZS_CODPRO"
	cQuery	+= " AND PBS.PBS_A_CODT = SZR.ZR_CODTAB"
	cQuery	+= " AND PBS.PBS_A_CODG = B1.B1_GRUPO"
	cQuery	+= " AND SZR.ZR_DATADE  <= '" + DTOS( dDatabase )+ "'"
	cQuery	+= " AND SZR.ZR_DATAATE >= '" + DTOS( dDatabase )+ "'"
	cQuery	+= " AND SZR.ZR_CLIENTE = '" + cCliente + "'"
	cQuery	+= " AND SZR.ZR_LOJACLI = '" + cLoja + "'"
	IF cOpc = "2"
		cQuery	+= " AND SZS.ZS_CODPRO = '"+ cCodPro +"' "
	ENDIF
	cQuery	+= " AND SZR.ZR_STATUS  = 'A'"
	cQuery	+= " AND SZR.D_E_L_E_T_ = ' '"
	cQuery	+= " AND SZS.D_E_L_E_T_ = ' '"
	cQuery	+= " AND DA0.D_E_L_E_T_ = ' '"
	cQuery	+= " AND SA1.D_E_L_E_T_ = ' '"
	cQuery	+= " AND B1.D_E_L_E_T_  = ' '"
	cQuery	+= " AND SBM.D_E_L_E_T_ = ' '"
	cQuery	+= " AND PBS.D_E_L_E_T_ = ' '"
	cQuery	+= " AND DA1.D_E_L_E_T_ = ' '"
	cQuery	+= " GROUP BY "
	cQuery	+= "     SZR.ZR_CODTAB, SZR.ZR_DATADE, SZR.ZR_DATAATE, SZR.ZR_CONDPAG, SZR.ZR_CLIENTE, SZR.ZR_LOJACLI, "
	cQuery	+= "     SZR.ZR_STATUS, SZR.ZR_A_TPFRE, SZR.ZR_A_TES, SZR.ZR_A_TES1, SZR.ZR_A_TES2, ZR_TESPIA, SZR.ZR_A_MENNF, SZR.ZR_A_FRETE, "
	cQuery	+= "     SZR.ZR_PTAX, SZR.ZR_A_TES2, SZS.ZS_ITEM, SZS.ZS_CODPRO, SZS.ZS_PRCVEN, DA1.DA1_PRCVEN, SZS.ZS_A_PEDCL, SZS.ZS_A_ITPCL, SZS.ZS_TESPRIO, "
	cQuery	+= "	 SA1.A1_COD, SA1.A1_LOJA, SA1.A1_EST, SA1.A1_A_PTXD1, SA1.A1_A_PEPTX, "
	cQuery	+= "	 B1.B1_COD, B1.B1_DESC, B1.B1_GRUPO, "
	cQuery	+= "	 SBM.BM_GRUPO, SBM.BM_A_PCPTA, "
	cQuery	+= "	 PBS.PBS_A_CODT, PBS.PBS_A_CODG, PBS.PBS_A_PVUS, PBS.PBS_A_PVRL, PBS.PBS_A_PRUS, PBS.PBS_A_PRRL, PBS.PBS_A_TIPG, PBS.PBS_A_TPFR, PBS.PBS_A_VLPR, PBS.PBS_A_VLFR "
	cQuery	+= " ORDER BY "
	cQuery	+= "     SZS.ZS_CODPRO"
	
	Memowrite("\system\ALUFATD0.sql" , cQuery )
	
	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBTab", .F., .F. )
	
	dbSelectArea("TRBTab")
		
Return( .T. )

Static Function VldPedOE(_cPed,_cItPed)

	Local _cRet := .F.
	Local _cQuery := ""
	Local _cArea := GetArea()
	Local _aOE := {}
	Local _cEOL := Chr(13)+Chr(10)
	
	If Select("TRBEXCP") > 0
		TRBEXCP->(dbCloseArea())
	EndIf

	_cQuery := " SELECT DISTINCT ZZJ_A_OE FROM " +RetSqlName("ZZJ")
	_cQuery += "  WHERE ZZJ_FILIAL ='"+ xFilial("ZZJ") + "' "
	_cQuery += "  AND ZZJ_A_PED = '" + _cPed + "' "
	if alltrim(_cItPed)<>""
		_cQuery += "  AND ZZJ_A_ITPE = '" + _cItPed + "' "
	endif
	_cQuery += "  AND D_E_L_E_T_ <> '*' "
	
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBEXCP",.T.,.T.)
	
	TRBEXCP->(dbGoTop())
	While TRBEXCP->(!Eof())
		
		aadd(_aOE,strzero(ZZJ_A_OE,6,0))
		
		TRBEXCP->(dbskip())
	end
	
	if Len(_aOE)>0
		
		_cMSG:= ""
		for I:= 1 to Len(_aOE)
			_cMsg +=" " + _aOE[I] + _cEOL
			Conout("Ordens de Embarque: "+_aOE[I])
		Next
		cRetJob := '{"Pedido": "'+ cPedido +'","Mensagem": "Este Pedido possui ordens de embarque, nao sera excluido ' +_cEol +'Orden(s) de Embarque: ' + _cMsg+CHR(34)+'}'
		::cDadosSai := cRetJob
		_cRet := .T.
	endif
	
	Restarea(_cArea)
	
Return(_cRet)

STATIC FUNCTION XCONVERRLOG(aAutoErro)

	LOCAL cRet := ""
	LOCAL nX := 1
	
	FOR nX := 1 to Len(aAutoErro)
		cRet += aAutoErro[nX]+CHR(13)+CHR(10)
	NEXT nX
	
RETURN cRet

STATIC FUNCTION fUltTab(cCliente, cLoja, cProduto)
	
	Local _cQueryN := ""
	Local _cTabPre := ""

	If Select("TRBNUM") > 0
		TRBNUM->(dbCloseArea())
	EndIf
	
	_cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB FROM " + RetSqlName("SZR") + " ZR, " + RetSqlName("SZS") + " ZS"
	_cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
	_cQueryN  += " AND   ZR.D_E_L_E_T_ <> '*' "
	_cQueryN  += " AND   ZR_CLIENTE = '" + cCliente + "'"
	_cQueryN  += " AND   ZR_LOJACLI = '" + cLoja + "'"
	_cQueryN  += " AND   ZR_DATADE  <= '" + Dtos(dDatabase)+ "'"
	_cQueryN  += " AND   ZR_DATAATE >= '" + Dtos(dDatabase)+ "'"
	_cQueryN  += " AND   ZR_CODTAB = ZS_CODTAB "
	_cQueryN  += " AND   ZS_CODPRO = '" + cProduto + "'"
	_cQueryN  += " AND   ZS.D_E_L_E_T_ <> '*' "
	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
	_cTabPre  := Alltrim(TRBNUM->ZR_CODTAB)
	
	memowrite("TAMBEV.SQL",_cQueryN)
	
Return(_cTabPre)

STATIC Function fElimSC9(_cPed)

	SC9->(dbsetorder(1))
	SC9->(DbSeek(xFilial("SC9")+_cPed))
	While SC9->(!Eof() .and. SC9->C9_FILIAL+SC9->C9_PEDIDO=xFilial("SC9")+_cPed)
		If Empty(Alltrim(SC9->C9_NFISCAL))
			SC9->(a460Estorna())      //estorna o que estava liberado no sdc e sc9
		EndIf
		SC9->(DbSkip())
	Enddo

Return
    
User Function O2P002(cEmpresa,cFilEmp,cNumOp,cItOp,cSqOp)
                        
	Local lEnd := .F.  
	Local nOps := 1
	Local cCodUsr := ""
    
	Private lConsNPT
	Private lConsTerc 
	Private lMata712 := .F.   
	Private lPcpa107 := .F.
	Private l650Auto := .T. 
	Private aRotProd := {}   
	Private lZrHeader := .F. 
	Private aOpc1	:= {}   
	Private aOpc7	:= {}   
	Private aDataOPC1:={}
	Private aDataOPC7:={}   
	Private aLotesTot  := {}  
	Private aLotesUsado := {}
	
	ConOut(dtoc(Date())+" "+Time())

	RpcSetType(3)
	RPCSetEnv(cEmpresa,cFilEmp)

	Pergunte("MTA650",.F.)

	lConsNPT  := (MV_PAR14 == 1)
	lConsTerc := !(MV_PAR15 == 1)

	dbSelectArea("SC2")

	MA650Process(@lEnd,nOps ,Nil, cCodUsr)  
	
	U_GeraEmpOP( .F. , cNumOp + cItOp + cSqOp )

	ConOut(dtoc(Date())+" "+Time())

Return
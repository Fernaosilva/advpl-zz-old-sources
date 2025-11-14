#INCLUDE "TOTVSWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : ALUFATD0
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Webservice Server de Integracao para o Sistema O2P - PV  | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// 20/04/18 | Helio Ferreira    | Pedido de Vendas, alteração de NameSpace e inclusão de   | Não possui
//          | João Cozer        | campo "C6_PEDCLI" e "C6_A_DTCAR" no ExecAuto             | Projeto O2P
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

//WSSERVICE WS_ALUFATD0 DESCRIPTION "WS Pedido de Venda" NameSpace "protheusweb.crowncork.com.br:8092"
WSSERVICE WS_ALUFATD0 DESCRIPTION "WS Pedido de Venda" NameSpace "HTTP://WWW.PROTHEUS.COM/INTEGRACAO_02P"

	WSDATA cUserID   AS string
	WSDATA sJsonO2P  AS string
	WSDATA cDadosSai AS string
	WSMETHOD PEDIDOVENDA DESCRIPTION "<b>Método que retorna o Numero do Pedido Gerado a partir de dados Recebidos"
ENDWSSERVICE

// #########################################
// METODO PARA RETORNAR OS PV INTEGRADO   ||
// #########################################


WSMETHOD PEDIDOVENDA WSRECEIVE cUserID, sJsonO2P  WSSEND cDadosSai WSSERVICE WS_ALUFATD0

//Variaveis Locais
Local cJson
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
Local _cEmpresa := ""
Local _cFilial  := ""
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

RPCSETType(3) //Nao utiliza licenca
PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" //Abro o ambiente Manaus

//#MM20171218.bn - Tratativa para ativar a integracao com o O2P
If !GetMv("CE_O2PERP",,.T.)
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Integração O2P -> Protheus DESATIVADA"}')
	::cDadosSai := _oDadSai
	Return( .T. )
EndIf	
//#MM20171218.en

//Begin transaction

cJson := sJsonO2P

If !(cUserID == GetMv("CE_USRWSO2"))
	_oDadSai := '{"Mensagem": "Usuario não autenticado."}'
	::cDadosSai := _oDadSai
	Return( .T. )
EndIf

If !(FWJsonDeserialize(cJson,@oObj))
	_oDadSai := '{"Mensagem": "Erro no Json!"}'
	::cDadosSai := _oDadSai
	Return( .T. )
EndIf
// Empresa e Filial Recebido
_cEmpresa := "01"
_cFilial  := alltrim(oObj:plant)

//Reinicia o ambiente agora com a filial correta
RESET ENVIRONMENT
RPCSETType(3) //Nao utiliza licenca
PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial

Memowrite("\O2P\Pedido_Venda_"+ alltrim(oObj:Docid) + alltrim(oObj:action) +".json" , cJson )

// recebe numero de pedido
//cPedido := RetNumPVE()

If oObj:action $ "I/R"
	nOpcP := 3
	cPedido := RetNumPVE()
	//  ---------------------------------------------------
	//  | Verifica a existÃªncia do pedido O2P no Protheus |
	//  ---------------------------------------------------
	DbSelectArea("SC5")
	DbSetOrder(6)
	If DbSeek( xFilial("SC5") + alltrim( oObj:Docid ) )
		_oDadSai := WSClassNew("cDadosSai")
		Conout("Pedido O2P: " + alltrim( oObj:Docid )+" Já foi integrado ao Protheus com Nro:"+SC5->C5_NUM)
		_oDadSai := OemToAnsi('{"Mensagem": "Pedido O2P:'+alltrim( oObj:Docid )+' Já foi integrado ao Protheus com Nro:'+Alltrim(SC5->C5_NUM)+'"}')
		::cDadosSai := _oDadSai
		//DisarmTransaction()
		Return( .T. )
	endif
	
	//  ---------------------------------------------------
	//  | ValidaÃ§Ã£o dos produtos do Pedido                |
	//  ---------------------------------------------------
	For nX := 1 to Len(oObj:itens)
		dbselectArea("SB1")
		dbSetOrder(1)
		If !SB1->(dbseek(xFilial("SB1") + Right( alltrim(oObj:itens[nx]:skuCode),9) ) )
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Código de Produto inválido. Produto: '+Right( alltrim(oObj:itens[nx]:skuCode),9)+'"}')
			::cDadosSai := _oDadSai
			Return(.T.)
		ElseIf SB1->B1_MSBLQL=="1"
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Produto Bloqueado. Verifique o Cadastro de Produto "}')
			::cDadosSai := _oDadSai
			Return(.T.)
		EndIf
	Next nX
	
	//  ---------------------------------------------------
	//  | ValidaÃ§Ã£o do Cliente                          |
	//  ---------------------------------------------------
	// Verifica se o Cliente Existe
	dbSelectArea("SA1")
	dbSetOrder(1)
	If !SA1->(dbSeek(xFilial("SA1") + Right( alltrim(oObj:Customer),6 ) ) )
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Cliente não encontrado."}')
		::cDadosSai := _oDadSai
		Return(.T.)
	ElseIf 	SA1->A1_MSBLQL=="1"
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Cliente bloqueado."}')
		::cDadosSai := _oDadSai
		Return(.T.)
	Else
		
		cTabNew := fUltTab(Right( alltrim(oObj:Customer),6 ), "01", Right( alltrim(oObj:itens[1]:skuCode),9))
        Conout('=> Filial: '+ cFilial+' ---> '+ _cFilial)
		cTabPrc := ""
                                                           

        if Alltrim(cTabNew)=""

			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Tabela de preço inválida ou fora da vigência."}')
			::cDadosSai := _oDadSai
			Return(.T.)

        endif

		dbSelectArea("DA0")
		dbSetOrder(1)
		If DA0->(dbSeek(xFilial("DA0")+cTabNew))
			cTabPrc := SA1->A1_TABELA
			// Grava a ultima tabela de preco encontrada para o cliente na filial
			IF cTabPrc <> cTabNew
				if Reclock("SA1",.F.)
					SA1->A1_TABELA := cTabNew
					MsUnlock()
					cTabPrc := cTabNew
				else
					_oDadSai := WSClassNew("cDadosSai")
					_oDadSai := OemToAnsi('{"Mensagem": "Cliente sendo atualizado no momento. Tente mais tarde."}')
					::cDadosSai := _oDadSai
					Return(.T.)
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
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Tabela de Preço não existe ou fora de vigência."}')
			::cDadosSai := _oDadSai
			Return(.T.)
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
	
	//  ---------------------------------------------------
	//  | Verifica se existe o DocId da O2P no campo      |
	//  ---------------------------------------------------
	
	DbSelectArea("SC5")
	DbSetOrder(6)
	if !DbSeek( xFilial("SC5") + alltrim( oObj:Docid ) )
		_oDadSai := WSClassNew("cDadosSai")
		Conout("Pedido O2P: " + alltrim( oObj:Docid )+" não foi integrado ao Protheus e não pode ser alterado")
		_oDadSai := OemToAnsi('{"Mensagem": "Pedido O2P:'+alltrim( oObj:Docid )+' não foi integrado ao Protheus e não pode ser alterado!"}')
		::cDadosSai := _oDadSai
		//DisarmTransaction()
		Return( .T. )
	EndIf
	
	//  ---------------------------------------------------
	//  | ValidaÃ§Ã£o dos produtos do Pedido              |
	//  ---------------------------------------------------
	
	For nX := 1 to Len(oObj:itens)
		dbselectArea("SB1")
		dbSetOrder(1)
		If !SB1->(dbseek(xFilial("SB1") + Right( alltrim(oObj:itens[nx]:skuCode),9) ) )
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Código de Produto inválido. Produto: '+Right( alltrim(oObj:itens[nx]:skuCode),9)+'"}')
			::cDadosSai := _oDadSai
			Return(.T.)
		ElseIf SB1->B1_MSBLQL=="1"
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Produto Bloqueado. Verifique o Cadastro de Produto "}')
			::cDadosSai := _oDadSai
			Return(.T.)
		EndIf
	Next nX
	
	//  ---------------------------------------------------
	//  | ValidaÃ§Ã£o do Cliente                            |
	//  ---------------------------------------------------
	// Verifica se o Cliente Existe
	dbSelectArea("SA1")
	dbSetOrder(1)
	If !SA1->(dbSeek(xFilial("SA1") + Right( alltrim(oObj:Customer),6 ) ) )
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Cliente não encontrado."}')
		::cDadosSai := _oDadSai
		Return(.T.)
	ElseIf 	SA1->A1_MSBLQL=="1"
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Cliente bloqueado."}')
		::cDadosSai := _oDadSai
		Return(.T.)
	ElseIf Empty(SA1->A1_TABELA)
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Cliente sem tabela de preço."}')
		::cDadosSai := _oDadSai
		Return(.T.)
	Else
		For nX := 1 to Len(oObj:itens)
			dbSelectArea("DA1")
			dbSetOrder(1)
			If dbSeek(xFilial("DA1")+SA1->A1_TABELA+Right( alltrim(oObj:itens[nx]:skuCode),9 ))
				nTotItem += Val(oObj:itens[nx]:quantity)* DA1->DA1_PRCVEN
			EndIf
		Next nX
	EndIf
	cPedido := SC5->C5_NUM     // Nï¿½o esta fazendo nada
elseIF oObj:action = "D"
	nOpcP := 5
	//  ---------------------------------------------------
	//  | Verifica se existe o DocId da O2P no campo      |
	//  ---------------------------------------------------
	DbSelectArea("SC5")
	DbSetOrder(6)
	if !DbSeek( xFilial("SC5") + alltrim( oObj:Docid ) )
		_oDadSai := WSClassNew("cDadosSai")
		Conout("Pedido O2P: " + alltrim( oObj:Docid )+" não foi integrado ao Protheus e não pode ser excluído")
		_oDadSai := OemToAnsi('{"Mensagem": "Pedido O2P:'+alltrim( oObj:Docid )+' não foi integrado ao Protheus e não pode ser excluído!"}')
		::cDadosSai := _oDadSai
		//DisarmTransaction()
		Return( .T. )
	else
		cPedido := SC5->C5_NUM
	endif
EndIf

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek( xFilial("SA1") + Right( oObj:customer,6) )
cCliente := SA1->A1_COD
cLoja    := SA1->A1_LOJA
_cPTaxD1 := SA1->A1_A_PTXD1
_nPerPtx := SA1->A1_A_PEPTX
_nUltPtx  := U_GETPTAX2(Date())   

/*dbSelectArea("SM2")
dbSetOrder( 1 )
If dbSeek( cDataSM2 )
	If SM2->M2_MOEDA2 > 0
		nVlrDolar := SM2->M2_MOEDA2
	Endif
Else
	//VTAlert("Valor do Dolar não definido para o dia de faturamento" + CRLF+CRLF + "Contate Depto Financeiro", "Aviso", .T., 2500 )    
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Mensagem": "Valor do Dolar não definido para o dia de faturamento"}')
	::cDadosSai := _oDadSai
	Return(.T.)	
Endif*/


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


AtuTabPrc( SA1->A1_COD , SA1->A1_LOJA , "1" , "" )

//Valida se o numero de pedido ja possui ordem de embarque
If VldPedOE(cPedido,"")
 	Conout("Existe Ordem de Embarque para esse Pedido")
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Pedido": "'+ cPedido +'","Mensagem": "Existe Ordem de Embarque para esse Pedido"}')
	::cDadosSai := _oDadSai
	Return(.T.)
EndIf

_cCondPg := TRBTab->ZR_CONDPAG
_cCodTab := TRBTab->ZR_CODTAB

If Empty(_cCondPg) .OR. Empty(_cCodTab)
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Mensagem": "Cliente sem Condição de pagamento ou Tipo de movimentação"}')
	::cDadosSai := _oDadSai
	Return(.T.)

EndIf        
	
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
aadd(aCab,{"C5_PEDCLIE"   ,"0"               ,nil})
aadd(aCab,{"C5_TRANSP"    ,cTransp           ,nil})
If _lExporta
	aadd(aCab,{"C5_TIPOCLI"   ,"X"           ,nil})
Else
	aadd(aCab,{"C5_TIPOCLI"   ,"R"           ,nil})
EndIf
//aadd(aCab,{"C5_TABELA"  ,_cCodTab          ,nil})
aadd(aCab,{"C5_CONDPAG"   ,_cCondPg          ,nil})
aadd(aCab,{"C5_TPFRETE"   ,iif(oObj:shipmentType="CIF","C","F") ,nil})                 
aadd(aCab,{"C5_MENNOTA"   ,_cMenNF           ,nil})
aadd(aCab,{"C5_NRPVO2"    ,oObj:Docid        ,nil})
                                                      
for o:= 1 to len(oObj:itens)
	For nI := 1 to Len(oObj:itens[o]:Deliveries)
		// Verifica se os dados das entregas nï¿½o estï¿½o vazios
		If Empty(oObj:itens[o]:Deliveries[nI]:Date)
			_oDadSai := WSClassNew("cDadosSai")
			_oDadSai := OemToAnsi('{"Mensagem": "Data de entrega não informada, revise o pedido"}')
			::cDadosSai := _oDadSai
			Return(.T.)
		Else
			dEntrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:Date,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,1,4))
			cHrEntrega := Subs(oObj:itens[o]:Deliveries[nI]:Date,12,5)                                                                                                     
			dCarrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,1,4))
			cCarrier   := Right(oObj:itens[o]:Deliveries[nI]:Carrier,6)
			dbSelectArea("SA4")
			dbSetOrder(1)
			If !SA4->(dbSeek(xFilial("SA4")+cCarrier))
				_oDadSai := WSClassNew("cDadosSai")
				_oDadSai := OemToAnsi('{"Mensagem": "A Transportadora informada no item do Pedido, não existe no Protheus!"}')
				::cDadosSai := _oDadSai
				Return(.T.)
			EndIf
		EndIf
		SB1->(dbSeek(xFilial("SB1") + Right( oObj:itens[o]:skucode,9) ))
		DA1->(dbSeek(xFilial("DA1") + _cCodTab + Right( oObj:itens[o]:skucode,9) ))
		
		//_nQtdSC6 := val(oObj:itens[o]:quantity)
		_nQtdSC6 := val(oObj:itens[o]:Deliveries[nI]:quantity)
		
		AtuTabPrc( cCliente , cLoja , "2" , SB1->B1_COD  )
		dbSelectArea("TRBTab")
		
		_nPrcUGrp := TRBTab->PBS_A_PVUS //Preco em dolar sem impostos
		_nPrcRGrp := TRBTab->PBS_A_PVRL //Preco em reais sem impostos
		_nPtxTab  := TRBTab->ZR_PTAX
		
		lContinuaTes := .T.
		
		//Verifica se o pedido é operaçao triangular
		If _lOpTri
			dbSelectArea("ZZG")
			dbSetOrder( 1 )
			//Busca no clientes adicionais
			If dbSeek( xFilial("ZZG") + cCliente + cLoja )
				If ZZG->ZZG_A_TRIA == "S" .AND. Empty( ZZG->ZZG_A_TES4 )
					_oDadSai := WSClassNew("cDadosSai")
					_oDadSai := OemToAnsi('{"Mensagem": "TES Operacao Triangular não preenchido no Cadastro de Clientes Adicionais!"}')
					::cDadosSai := _oDadSai
					Return(.T.)
				Else
					If ZZG->ZZG_A_TRIA != "S"
						_oDadSai := WSClassNew("cDadosSai")
						_oDadSai := OemToAnsi('{"Mensagem": "Tipo de Pedido definido como Operacao Triangular. Ajustar Cadastro de Clientes Adicionais"}')
						::cDadosSai := _oDadSai
						Return(.T.)
					Else
						dbSelectArea("SF4")
						dbSetOrder( 1 )
						If dbSeek( xFilial("SF4") + ZZG->ZZG_A_TES4 )
							If SF4->F4_ESTOQUE = "S" .AND. SB1->B1_TIPO == "PA"
								_oDadSai := WSClassNew("cDadosSai")
								_oDadSai := OemToAnsi('{"Mensagem": "TES informada na Tabela de Preço '+_cCodTab+' atualiza estoque. Ajustar TES para que não atualize estoque"}')
								::cDadosSai := _oDadSai
								Return(.T.)
							Endif

							_cTes := ZZG->ZZG_A_TES4 //Define a TES do produto acabado
						
							lContinuaTes := .F. //Flag que define se irá continuar a buscar TES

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
						_oDadSai := WSClassNew("cDadosSai")
						_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Pauta nao esta preenchido na tabela de preco do cliente. Entrar em contato com depto comercial"}')
						::cDadosSai := _oDadSai
						Return(.T.)
					Else
						_cTes := TRBTab->ZR_A_TES1 
					Endif
				
				ElseIf _cPauta == 'I'
					If Empty(TRBTab->ZR_A_TES2)
						_oDadSai := WSClassNew("cDadosSai")
						_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Isento nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}')
						::cDadosSai := _oDadSai
						Return(.T.)
					Else
						_cTes := TRBTab->ZR_A_TES2
					Endif
				
				Else
					If Empty(TRBTab->ZR_A_TES)
						_oDadSai := WSClassNew("cDadosSai")
						_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Aliquota nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}')
						::cDadosSai := _oDadSai
						Return(.T.)
				    Else
						_cTes := TRBTab->ZR_A_TES
				    Endif
				Endif
			Else
				_cTes := TRBTab->ZS_TESPRIO
			EndIf
		EndIf
		                                    
		ConOut("PEDIDO DO CLIENTE:")
		If _cPTaxD1 == "S" //Usa PTAX D-1
			_nNewPrc := U_ALUFATA4( SB1->B1_COD , SB1->B1_GRUPO , _nPrcUGrp , _nPrcRGrp , _nUltPtx , _cTes , _nPtxTab ) //Calcula o preco em reais com base na PTAX do dia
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
			ConOut(oObj:itens[o]:CustomerPo)
		ElseIf _cPTaxD1 == "M" //Usa PTAX D-1 Medio
			_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) //Calcula o preco em reais com base na PTAX do dia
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
			ConOut(oObj:itens[o]:CustomerPo)
		Else // "N" ou Vazio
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
			ConOut(oObj:itens[o]:CustomerPo)
		EndIf
	Next nI
next o

// FORÇA Gerar sugere quantidade liberada não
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

// FORÇA Gerar sugere quantidade liberada sim após execauto
dbselectarea("SX1")
dbsetorder(1)
IF dbseek("MTA410    "+"01")
   Reclock("SX1",.F.)
   SX1->X1_PRESEL=1
   MsUnlock()
Endif

lMSHelpAuto := .F.

If lMSErroAuto
	cMsgExec := "Erro(s) na geração do pedido de venda: "+ cPedido+"  - " + XCONVERRLOG(GetAutoGrLog())
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Mensagem": "'+cMsgExec+'"}')
	conout(cMsgExec)
	for no := 1 to Len(GetAutoGrLog())
		Conout(Str(no)+" - "+GetAutoGrLog()[no])
	Next no
	Conout('----------[MostraErro()]-----------------------')
	Conout(mostraErro())
	Conout('----------[MostraErro()]-----------------------')
	::cDadosSai := _oDadSai
	Return( .T. )
	//DisarmTransaction()
else
    FElimSC9(SC5->C5_NUM)
EndIf

If oObj:action = "I"                   
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := OemToAnsi('{"Pedido": "'+ cPedido +'","Mensagem": "Pedido incluído com sucesso!"}')
	::cDadosSai := _oDadSai
/*	Reclock("SC5",.F.)
	SC5->C5_NRPVO2 := oObj:Docid
	MsUnlock()*/
	Return( .T. )
elseIF oObj:action = "C"
	_oDadSai := OemToAnsi('{"Pedido": "'+ cPedido +'","Mensagem": "Pedido alterado com sucesso!"}')
	Return( .T. )
elseIF oObj:action = "D"
	_oDadSai := OemToAnsi('{"Pedido": "'+ cPedido +'","Mensagem": "Pedido deletado com sucesso!"}')
	Return( .T. )
ElseIf oObj:action = "R"
	_cPedidoIncluido := cPedido
	_cFilialOrigemPd := SC5->C5_FILIAL
	_cPedOri         := oObj:OldProtheusNumber
	_cFilOri         := oObj:OldPlant
		
	// Valida se a informaÃ§Ã£o necessÃ¡ria Ã© vaalida e nÃ£o nula
	If Empty(_cPedOri) .or. Empty(_cFilOri)
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "Pedido ou Planta original não preenchidos, verifique!"}')
		::cDadosSai := _oDadSai
		Return(.T.)
	EndIf				

	//Reinicia o ambiente agora com a filial correta
	RESET ENVIRONMENT
	RPCSETType(3) //Nao utiliza licenca
	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilOri
	 
	aCab := {}
	aItens := {} 
	    
	nOpcP := 5
	cPedido := _cPedOri
     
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
	//aadd(aCab,{"C5_TABELA"    ,_cCodTab          ,nil})
	aadd(aCab,{"C5_CONDPAG"   ,_cCondPg          ,nil})
	aadd(aCab,{"C5_TPFRETE"   ,iif(oObj:shipmentType="CIF","C","F") ,nil})
	aadd(aCab,{"C5_MENNOTA"   ,_cMenNF           ,nil})
	aadd(aCab,{"C5_NRPVO2"   ,oObj:Docid        ,nil})
	
	for o:= 1 to len(oObj:itens)
		For nI := 1 to Len(oObj:itens[o]:Deliveries)
			// Verifica se os dados das entregas nï¿½o estï¿½o vazios
			If Empty(oObj:itens[o]:Deliveries[nI]:Date)
				_oDadSai := WSClassNew("cDadosSai")
				_oDadSai := OemToAnsi('{"Mensagem": "Data de entrega não informada, revise o pedido"}')
				::cDadosSai := _oDadSai
				Return(.T.)
			Else
				dEntrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:Date,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:Date,1,4))
				cHrEntrega := Subs(oObj:itens[o]:Deliveries[nI]:Date,12,5)
				dCarrega   := Ctod(Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,9,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,6,2)+"/"+Subs(oObj:itens[o]:Deliveries[nI]:ShipmentDate,1,4))
				cCarrier   := Right(oObj:itens[o]:Deliveries[nI]:Carrier,6)
				dbSelectArea("SA4")
				dbSetOrder(1)
				If !SA4->(dbSeek(xFilial("SA4")+cCarrier))
					_oDadSai := WSClassNew("cDadosSai")
					_oDadSai := OemToAnsi('{"Mensagem": "A Transportadora informada no item do Pedido, não existe no Protheus!"}')
					::cDadosSai := _oDadSai
					Return(.T.)
				EndIf
			EndIf
			SB1->(dbSeek(xFilial("SB1") + Right( oObj:itens[o]:skucode,9) ))
			DA1->(dbSeek(xFilial("DA1") + _cCodTab + Right( oObj:itens[o]:skucode,9) ))
			
			//_nQtdSC6 := val(oObj:itens[o]:quantity)
			_nQtdSC6 := val(oObj:itens[o]:Deliveries[nI]:quantity)
			
			AtuTabPrc( cCliente , cLoja , "2" , SB1->B1_COD  )
			dbSelectArea("TRBTab")
			
			_nPrcUGrp := TRBTab->PBS_A_PVUS //Preco em dolar sem impostos
			_nPrcRGrp := TRBTab->PBS_A_PVRL //Preco em reais sem impostos
			_nPtxTab  := TRBTab->ZR_PTAX
			
			lContinuaTes := .T.
		
			//Verifica se o pedido é operaçao triangular
			If _lOpTri
				dbSelectArea("ZZG")
				dbSetOrder( 1 )
				//Busca no clientes adicionais
				If dbSeek( xFilial("ZZG") + cCliente + cLoja )
					If ZZG->ZZG_A_TRIA == "S" .AND. Empty( ZZG->ZZG_A_TES4 )
						_oDadSai := WSClassNew("cDadosSai")
						_oDadSai := OemToAnsi('{"Mensagem": "TES Operacao Triangular não preenchido no Cadastro de Clientes Adicionais!"}')
						::cDadosSai := _oDadSai
						Return(.T.)
					Else
						If ZZG->ZZG_A_TRIA != "S"
							_oDadSai := WSClassNew("cDadosSai")
							_oDadSai := OemToAnsi('{"Mensagem": "Tipo de Pedido definido como Operacao Triangular. Ajustar Cadastro de Clientes Adicionais"}')
							::cDadosSai := _oDadSai
							Return(.T.)
						Else
							dbSelectArea("SF4")
							dbSetOrder( 1 )
							If dbSeek( xFilial("SF4") + ZZG->ZZG_A_TES4 )
								If SF4->F4_ESTOQUE = "S" .AND. SB1->B1_TIPO == "PA"
									_oDadSai := WSClassNew("cDadosSai")
									_oDadSai := OemToAnsi('{"Mensagem": "TES informada na Tabela de Preço '+_cCodTab+' atualiza estoque. Ajustar TES para que não atualize estoque"}')
									::cDadosSai := _oDadSai
									Return(.T.)
								Endif
	
								_cTes := ZZG->ZZG_A_TES4 //Define a TES do produto acabado
						
								lContinuaTes := .F. //Flag que define se irá continuar a buscar TES
									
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
							_oDadSai := WSClassNew("cDadosSai")
							_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Pauta nao esta preenchido na tabela de preco do cliente. Entrar em contato com depto comercial"}')
							::cDadosSai := _oDadSai
							Return(.T.)
						Else
							_cTes := TRBTab->ZR_A_TES1 
						Endif
					
					ElseIf _cPauta == 'I'
						If Empty(TRBTab->ZR_A_TES2)
							_oDadSai := WSClassNew("cDadosSai")
							_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Isento nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}')
							::cDadosSai := _oDadSai
							Return(.T.)
						Else
							_cTes := TRBTab->ZR_A_TES2
						Endif
					
					Else
						If Empty(TRBTab->ZR_A_TES)
							_oDadSai := WSClassNew("cDadosSai")
							_oDadSai := OemToAnsi('{"Mensagem": "Campo TES Aliquota nao esta preenchido na tabela de preco do cliente.  Entrar em contato com depto comercial"}')
							::cDadosSai := _oDadSai
							Return(.T.)
					    Else
							_cTes := TRBTab->ZR_A_TES
					    Endif
					Endif
				Else
					_cTes := TRBTab->ZS_TESPRIO
				EndIf
			EndIf
			
			If _cPTaxD1 == "S" //Usa PTAX D-1
				_nNewPrc := U_ALUFATA4( SB1->B1_COD , SB1->B1_GRUPO , _nPrcUGrp , _nPrcRGrp , _nUltPtx , _cTes , _nPtxTab ) //Calcula o preco em reais com base na PTAX do dia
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
			ElseIf _cPTaxD1 == "M" //Usa PTAX D-1 Medio
				_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) //Calcula o preco em reais com base na PTAX do dia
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
			Else // "N" ou Vazio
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

// FORÇA Gerar sugere quantidade liberada não
    dbselectarea("SX1")
    dbsetorder(1)
    if dbseek("MTA410    "+"01")
       Reclock("SX1",.F.)
       SX1->X1_PRESEL=2
       MsUnlock()
    Endif
	   
	lAutoErrNoFile := .T.
	lMSHelpAuto := .T.
	MSExecAuto({|x,y,z|Mata410(x,y,z)} , aCab , aItens , 5 )
	
// FORÇA Gerar sugere quantidade liberada não
    dbselectarea("SX1")
    dbsetorder(1)
    if dbseek("MTA410    "+"01")
       Reclock("SX1",.F.)
       SX1->X1_PRESEL=1
       MsUnlock()
    Endif

	lMSHelpAuto := .F.
	
	If lMSErroAuto 
		/*/cMsgExec := "Não posso excluir o pedido original: "+ cPedido+"  - " + XCONVERRLOG(GetAutoGrLog())
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Mensagem": "'+cMsgExec+'"}')
		conout(cMsgExec)
		for no := 1 to Len(GetAutoGrLog())
			Conout(Str(no)+" - "+GetAutoGrLog()[no])
		Next no
		Conout('----------[MostraErro()]-----------------------')
		Conout(mostraErro())
		Conout('----------[MostraErro()]-----------------------')
		::cDadosSai := _oDadSai
		//Return( .T. )/*/

		//Reinicia o ambiente agora com a filial correta
		RESET ENVIRONMENT
		RPCSETType(3) //Nao utiliza licenca
		PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilialOrigemPd
	    Conout('Verifica a filial na deleção '+cFilAnt)
		//_cPedidoIncluido
		//_cFilialOrigemPd
	                    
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

		lAutoErrNoFile := .T.
		lMSHelpAuto := .T.
		MSExecAuto({|x,y,z|Mata410(x,y,z)} , aCab , aItens , 5 ) 
		        

        dbselectarea("SX1")
        dbsetorder(1)
        IF dbseek("MTA410    "+"01")
           Reclock("SX1",.F.)
           SX1->X1_PRESEL=1
           MsUnlock()
        Endif

		If lMSErroAuto
			_oDadSai := OemToAnsi('{"Pedido": "'+ _cPedidoIncluido +'","Mensagem": "Transferência entre filiais inconsistente!"}')
		EndIf	
	Else	
		_oDadSai := WSClassNew("cDadosSai")
		_oDadSai := OemToAnsi('{"Pedido": "'+ cPedido +'","Mensagem": "Pedido transferido com sucesso!"}')
		::cDadosSai := _oDadSai
/*		Reclock("SC5",.F.)
		SC5->C5_NRPVO2 := oObj:Docid
		MsUnlock()*/
	EndIf       
	
EndIf


Conout("...:ALUFATD0 - THE END:...")

Return( .T. )


// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : RetNumPVE
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Retorna o Numero do Pedido de Venda                      |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
Static Function RetNumPVE()

Local aArea := GetArea()
Local cNumPV := GetSx8Num("SC5")

//Verifica se o numero do pedido existe
While SC5->(dbSeek(xFilial("SC5")+cNumPV))
	cNumPV := soma1(alltrim(cNumPV))
End

RestArea(aArea)

Return cNumPV

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : AtuTabPrc
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Retorna Dados da tabela de preco                         |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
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

cQuery	:= ChangeQuery( cQuery )

//conout(cQuery)

dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBTab", .F., .F. )

dbSelectArea("TRBTab")


Return( .T. )


// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : AtuTabPrc
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 08/11/17 | Eduardo Souza     | Verifica se existem OEs para pedidos.                    |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

Static Function VldPedOE(_cPed,_cItPed)

Local _cRet := .F.
Local _cQuery := ""
Local _cArea := GetArea()
Local _aOE := {}
Local _cEOL := Chr(13)+Chr(10)

//Valida se ja existe o alias
If Select("TRBEXCP") > 0
	TRBEXCP->(dbCloseArea())
EndIf

//If Alltrim( FunName() ) = "MATA410"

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
	_oDadSai := WSClassNew("cDadosSai")
	_oDadSai := '{"Pedido": "'+ cPedido +'","Mensagem": "Este Pedido possui ordens de embarque, nao sera excluido ' +_cEol +'Orden(s) de Embarque: ' + _cMsg+CHR(34)+'}'
	::cDadosSai := _oDadSai
	
	//aviso("Ordem de Embarque","Este Pedido possui ordens de embarque, nao sera excluido " +_cEol +"Orden(s) de Embarque: " + _cMsg,{"OK"})
	_cRet := .T.
	
endif
//endif

Restarea(_cArea)

Return(_cRet)

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : XCONVERRLOG
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 08/11/17 | Eduardo Souza     | Converte errorlog para composiï¿½ï¿½o do Json para O2P.      |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

STATIC FUNCTION XCONVERRLOG(aAutoErro)

LOCAL cRet := ""
LOCAL nX := 1

FOR nX := 1 to Len(aAutoErro)
	cRet += aAutoErro[nX]+CHR(13)+CHR(10)
NEXT nX

RETURN cRet

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : FUltTab
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 06/12/17 | Eduardo Souza     | Retorna a ï¿½ltima tabela do Cliente                       |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

STATIC FUNCTION fUltTab(cCliente, cLoja, cProduto)
Local _cQueryN := ""
Local _cTabPre := ""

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


//_cQueryN  += " AND   SubStr(ZR_DATADE,1,6)  <= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"
//_cQueryN  += " AND   SubStr(ZR_DATAATE,1,6) >= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"


DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
_cTabPre  := Alltrim(TRBNUM->ZR_CODTAB)


memowrite("TAMBEV.SQL",_cQueryN)

Return(_cTabPre)

*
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


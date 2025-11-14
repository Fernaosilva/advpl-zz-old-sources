#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSSTOCK.CH"

WsStruct StStock
	WsData 	ID_BRANCH				As String 	Optional
	WsData ID_PRODUCT				As String
	WsData LOCAL					As String	Optional
EndWsStruct

WsStruct StRtStock
	WsData ID_OPERATION		  		As Integer
	WsData MESSAGE					As String
	WsData ID_PRODUCT				As String
	WsData STOCK					As Array Of StStcPrd Optional
EndWsStruct

WsStruct StStcPrd
	WsData ID_BRANCH				As String
	WsData BRANCH_NAME				As String
	WsData BRANCH_ADRESS			As String
	WsData LOCAL					As String
	WsData LOCAL_NAME				As String   
	WsData QUANT_STOCK				As Integer
EndWsStruct

WsStruct StReserve
	WsData ID_BRANCH				As String
	WsData ID_CUSTOMER				As String
	WsData RETAIL_STORE_CUSTOMER	As String
	WsData ID_PRODUCT				As String
	WsData LOCAL					As String
	WsData QUANT_RESERVE			As Float
EndWsStruct

WsStruct StRtReserv
	WsData ID_OPERATION				As Integer
	WsData MESSAGE					As String
	WsData ID_RESERVE				As String
	WsData ID_PRODUCT				As String
	WsData DT_VALID					As Date
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSSTOCK
WebService de Consulta e Reserva de Estoque

@author  Leandro.Moura
@since 11/03/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSSTOCK Description STR0001	//"Integracao Protheus x Pos - Estoque"

	WsData CONSULT					As StStock
	WsData RESERVE					As StReserve
	WsData RET_CONSULT				As StRtStock
	WsData RET_RESERVE				As StRtReserv 

	WsMethod ConsultStock 		Description STR0002			//"Consultar o estoque de um produto"
	WsMethod Reserve 			Description STR0003			//"Inclusão de Reserva de produto(s)"

EndWsService


//--------------------------------------------------------
/*{Protheus.doc} ConsultStock
Consultar o estoque de um produto

@param   Consult	Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Leandro.Moura
@since   11/03/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod ConsultStock WsReceive CONSULT WsSend RET_CONSULT WsService WSSTOCK

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aStock		:= {}				// Array com os dados do estoque
Local aArmz			:= {}				// Array com os armazens do produto
Local aSaldos		:= {}				// Array com o saldo do produto
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cFilSB2		:= FwXFilial("SB2")	// Filail da tabela SB2
Local cArz			:= ""				// Informa o armazem atual para processamento
Local cWSName 		:= ""				// Nome do WS
Local cEnder		:= ""				// Endereco da filial
Local cMetodo  		:= ""				// Nome do metodo executado
Local lInfFil		:= .T.				// Informa se foi enviada a filial da consulta
Local nQtdSt		:= 0				// Quantidade do produto em estoque
Local nFor			:= 0				// Contator do For

cWSName	:= Pad("WSSTOCK", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("CONSULTSTOCK", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSSTOCK] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aADD(aStock, CONSULT:ID_BRANCH) 								// Filial da consulta
aADD(aStock,Pad(CONSULT:ID_PRODUCT, TamSX3( "B1_COD")[1] ) ) 	// Codigo do produto
aADD(aStock, CONSULT:LOCAL) 									// Armazem

ConOut("[WSSTOCK] - " + STR0005)		//"Realizando validacao..."

lOk := LjVldStock(aStock, @cMsgErro)

If lOK

	ConOut("[WSSTOCK] - " + STR0006)		//"Verificando saldo do produto..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamentos na Filial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lInfFil := !Empty(aStock[1])

	If lInfFil .AND. (aStock[1] <> cFilSB2 )
   		cFilSB2 := 	aStock[1]
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca armazens do produto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aStock[3])
		cArz := Posicione("NNR",1,FWXFilial("NNR")+aStock[3],"NNR_DESCRI")
		Aadd(aArmz,{ cFilSB2,aStock[3],cArz })
	Else
		aArmz := LjLocal(aStock[2],lInfFil,cFilSB2)
	EndIf
	
	If Empty(aArmz)
		lOK := .F.
		cMsgErro := STR0007 + AllTrim(aStock[2])					//"Nao foram localizados armazens para o produto"
		ConOut("[WSSTOCK] - " + STR0007 + AllTrim(aStock[2]) )		//"Nao foram localizados armazens para o produto"
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca saldo do produto considerando reservas para cada armazem ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aArmz)
		
		dbSelectArea('SB2')
		SB2->( dbSetOrder(1) )
	
		If 	SB2->( dbSeek( aArmz[nFor][1] + aStock[2] + aArmz[nFor][2] ) )
			nQtdSt 	:= SaldoSB2()  			
			If nQtdSt < 0 //Tratamento para não enviar saldo em estoque quando negativo conforme solicitado.
				nQtdSt := 0
			EndIf
			aADD(aSaldos,{aArmz[nFor][1],aArmz[nFor][2],aArmz[nFor][3],nQtdSt})
		Else
			aADD(aSaldos,{aArmz[nFor][1],aArmz[nFor][2],aArmz[nFor][3],0})
		EndIf
	
	Next nFor
	
EndIf

If !lOK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)
	ConOut("[WSSTOCK] - " + cMsgErro )
EndIf

If Empty(aSaldos)
	aADD(aSaldos,{"","","",0})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_CONSULT:ID_OPERATION 		:= Iif(lOk, 1, 2)
RET_CONSULT:MESSAGE 			:= cMsgErro
RET_CONSULT:ID_PRODUCT 			:= CONSULT:ID_PRODUCT

For nFor := 1 to Len(aSaldos)
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta endereco da filial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOK
		cEnder := AllTrim(Posicione("SM0",1,cEmpAnt + aSaldos[nFor][1],"M0_ENDCOB"))
		cEnder += " - " + AllTrim(Posicione("SM0",1,cEmpAnt + aSaldos[nFor][1],"M0_CIDCOB"))
		cEnder += " - " + AllTrim(Posicione("SM0",1,cEmpAnt + aSaldos[nFor][1],"M0_ESTCOB"))
	EndIf
	
	aADD(RET_CONSULT:STOCK,WSClassNew("StStcPrd"))

	RET_CONSULT:STOCK[nFor]:ID_BRANCH		:= aSaldos[nFor][1]
	RET_CONSULT:STOCK[nFor]:BRANCH_NAME		:= Iif(lOK,FWFilialName(,aSaldos[nFor][1]),"")
	RET_CONSULT:STOCK[nFor]:BRANCH_ADRESS	:= cEnder
	RET_CONSULT:STOCK[nFor]:LOCAL	   		:= aSaldos[nFor][2]
	RET_CONSULT:STOCK[nFor]:LOCAL_NAME 		:= aSaldos[nFor][3]
	RET_CONSULT:STOCK[nFor]:QUANT_STOCK		:= aSaldos[nFor][4]

Next nFor 

ConOut("[WSSTOCK] - " + STR0008 + AllTrim(cMetodo))		//"Fim da execucao do metodo"
		
RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*{Protheus.doc} LjVldStock
Rotina para realizar a pre-validacao da consulta

@param aStock		Array com as informacoes da consulta

@return  lRet		Informa se foi validado

@author  Leandro.Moura
@since   11/03/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldStock(aStock, cMsgErro)

Local aArea		:= GetArea()	// Armazena ultima area utilizada
Local lRet		:= .T.			// Variavel de retorno

Default aStock	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	If Len(aStock) > 0

		//Valida o produto
		If !ExistCpo("SB1",aStock[2])
		 	cMsgErro := STR0009			//"Produto nao cadastrado!"
			Break	
		EndIf
		
		//Valida o armazem
		If !Empty(aStock[3]) .AND. !ExistCpo("NNR", aStock[3])
		 	cMsgErro := STR0010		//"Armazem nao cadastrado!"
			Break	
		EndIf

	EndIf


Recover

	lRet := .F.	

End Sequence

RestArea(aArea)

Return lRet

//--------------------------------------------------------
/*{Protheus.doc} LjVldStock
Rotina para buscar os armazens do produto

@param cProd		Produto para buscar os armazens

@return  aLocais	Array com os armazens

@author  Leandro.Moura
@since   21/03/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjLocal(cProd,lInfFil,cFilSB2)

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local aLocais	:= {}				// Array de retorno
Local cQuery	:= ""				// Query para buscar os armazens
Local cAlias	:= GetNextAlias()	// Alias da query

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para buscar armazens ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT "
cQuery += " 	SB2.B2_FILIAL, SB2.B2_LOCAL, NNR.NNR_DESCRI	"
cQuery += " FROM " + RetSQLName("SB2") + " SB2 "

cQuery += " INNER JOIN " + RetSQLName("NNR") + " NNR ON "
cQuery += "	(	 NNR.NNR_CODIGO = SB2.B2_LOCAL	) "

cQuery += " WHERE "

cQuery += " 	SB2.B2_COD ='" + cProd + "' "
cQuery += " AND SB2.D_E_L_E_T_ = '' "
cQuery += " AND NNR.D_E_L_E_T_ = '' "

If lInfFil 
	cQuery += "	AND	SB2.B2_FILIAL ='" + cFilSB2 + "' "

EndIf

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )

While (cAlias)->( !EOF() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona armazem no array de retorno ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aADD(aLocais,{	(cAlias)->B2_FILIAL				,;
					(cAlias)->B2_LOCAL				,;
					AllTrim( (cAlias)->NNR_DESCRI)	})
	
	(cAlias)->( dbSkip() )
	
End

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return aLocais

//--------------------------------------------------------
/*{Protheus.doc} Reserve
Inclusao de reserva de produto(s)

@param   Reserve  	Estrutura com os dados de entrada

@return  .T.		Informa que executou corretamente o metodo

@author  Leandro.Moura
@since   11/03/2014
@version P11.8
*/
//--------------------------------------------------------
WsMethod Reserve WsReceive RESERVE WsSend RET_RESERVE WsService WSSTOCK

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aReserva		:= {}				// Array com os dados da reserva
Local aRet			:= {}				// Array com os dados de retorno
Local aHeaderAux 	:= {}				// Simulacao do aHeader para a rotina a430Reserv
Local aColsAux 		:= {}				// Simulacao do aCols para a rotina a430Reserv
Local aOperacao		:= {}				// Array com os dados de envio para a rotina a430Reserv
Local aLote			:= {"","","",""}	// Array com os dados do lote para a rotina a430Reserv
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cObs			:= ""				// Observacao na reserva
Local cWSName	   	:= ""				// Nome do WS
Local cMetodo 		:= ""				// Nome do metodo executado
Local cFilRes		:= ""
Local cFilBkp		:= ""
Local nUso			:= 0				// Contador auxiliar para montagem do aHeader
Local nSaveSx8		:= 0				// Informa a quantidade de numeros sequenciais
Local nMVDtlimit	:= 0				// Numero de dias para calculo da data limite da reserva

cWSName	   	:= Pad("WSSTOCK", TamSX3( "MDY_ECWS")[1] )
cMetodo 	:= Pad("RESERVE", TamSX3( "MDY_ECMETO")[1] )
nMVDtlimit	:= SuperGetMV("MV_DTLIMIT",,0)
cObs 		:= STR0011			//"Reserva realizada pelo WSStock."

ConOut("[WSSTOCK] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza pre validacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReserva :=  {	RESERVE:ID_BRANCH			  						,;
				RESERVE:ID_CUSTOMER			   						,;
				RESERVE:RETAIL_STORE_CUSTOMER  						,;
				PadR(RESERVE:ID_PRODUCT, TamSX3("B1_COD")[1] )		,;			
				RESERVE:LOCAL										,;
				RESERVE:QUANT_RESERVE		   						}


ConOut("[WSSTOCK] - " + STR0005)		//"Realizando validacao..."

lOk := LjVldRsv(aReserva, @cMsgErro)

If lOK
      
     cFilBkp := cFilAnt             
     cFilRes := AllTrim(aReserva[1])
     cFilAnt := cFilRes
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta array com aHeader e aCols somente 		  ³
	//³ com os dados necessarios para a rotina de reserva ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAux := {}
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("C0_VALIDA ")
			nUso++
			AADD(aHeaderAux,{ TRIM(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT }	)
	Endif
	
	aColsAux := Array(nUso+1)
	aColsAux[1] := dDataBase+nMVDtlimit
	aColsAux[nUso+1] := .F.
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza reserva na SC0³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSSTOCK] - " + STR0012 + AllTrim(aReserva[4]) + STR0013 +  AllTrim(aReserva[2]) + ".")		//"Incluindo reserva do produto "#" para o cliente "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera Num. de Reserva Sequencial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaveSx8 := GetSx8Len()
	cNumRes := GetSx8Num("SC0","C0_NUM")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )
	SA1->( dbSeek( FWXFilial("SA1") + Pad(aReserva[2],TamSX3("A1_COD")[1]) + aReserva[3]  ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche array de operacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aOperacao := {	1			,;		// Operacao : 1 Inclui,2 Altera,3 Exclui
					"LJ"		,;		// Tipo da Reserva
					SA1->A1_COD	,;		// Cliente
					cUserName	,;		// Solicitante
					cFilAnt		,;		// Filial
					cObs		} 		// Observacao

    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama rotina do MATA430 para reservar o produto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lReserv := a430Reserv(	aOperacao	  	,;
					 		cNumRes			,;		// Numero da reserva 
							aReserva[4]		,; 		// Produto da Reserva
			   				aReserva[5]		,; 		// Local
							aReserva[6]		,; 		// Quantidade a ser reservada
			   				aLote			,;
							aHeaderAux		,;
			   				aColsAux		,;
							NIL				,;
				   			.T.)	

	//Libera a tabela SC0 para confirmar reserva
	SC0->( MsUnLock() )

	If !lReserv
		cNumRes		:= ""
		cMsgErro	:= STR0014					//"Nao foi possivel realizar a reserva."
		ConOut("[WSSTOCK] - " + STR0014)		//"Nao foi possivel realizar a reserva."
	Else
		ConOut("[WSSTOCK] - " + STR0015 + cNumRes + STR0016) 		//"Reserva "#" realizada com sucesso."
		cMsgErro := ""
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona informacoes no array de retorno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRet := { 	lReserv,;
				cNumRes,;
				aReserva[4],;
				cMsgErro,;
				(dDataBase+nMVDtlimit) }
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Confirma num. sequencial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lReserv
		While (GetSX8Len() > nSaveSx8)
			ConfirmSx8()
		End
	EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera as variaveis ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lReserv := .F.
	cMsgErro := "" 

    cFilAnt := cFilBkp             

EndIf

If !lOK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)
	ConOut("[WSSTOCK] - " + cMsgErro )
	aRet := {lOK,"",aReserva[4],cMsgErro,CtoD("")}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche estrutura de retorno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_RESERVE:ID_OPERATION 	:= Iif(aRet[1], 1, 2)
RET_RESERVE:ID_RESERVE 		:= aRet[2]
RET_RESERVE:ID_PRODUCT 		:= aRet[3]
RET_RESERVE:MESSAGE 		:= aRet[4]
RET_RESERVE:DT_VALID 		:= aRet[5]

ConOut("[WSSTOCK] - " + STR0008 + AllTrim(cMetodo))		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.


//--------------------------------------------------------
/*{Protheus.doc} LjVldRsv
Rotina para realizar a pre-validacao da reserva

@param aProducts	Array com as informacoes a ser consultado
@param cMsgErro		Mensagem de erro

@return  lRet		Informa se foi validado

@author  Leandro.Moura
@since   11/03/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldRsv(aRsv, cMsgErro)

Local aArea		   	:= GetArea()				// Armazena ultima area utilizada
Local aAreaSB2	   	:= SB2->(GetArea())		// Armazena ultima area utilizada
Local cCliente		:= ""						// Cliente d reserva
Local cLojCli		:= ""						// Loja da reserva
Local cProd			:= ""						// Produto da reserva
Local cLocal		:= ""						// Armazem de reserva
Local lRet			:= .T.						// Variavel de retorno
      
Default aRsv	:= {"","","","",""}

Begin Sequence
	
	cFilSB2		:= LJ755Fil(aRsv[1],"SB2")
	cCliente 	:= Pad(aRsv[2],TamSX3("A1_COD")[1])
	cLojCli 	:= aRsv[3]
	cProd 		:= aRsv[4]
	cLocal		:= aRsv[5]
		
	//Valida o cliente
	If !ExistCpo("SA1", cCliente + cLojCli)
	 	cMsgErro := STR0017 + cCliente +  STR0018 + cLojCli + STR0019			//"Cliente: "#" loja: "#" nao cadastrado!"	
		Break	
	EndIf
	
	//Valida o produto
	If !ExistCpo("SB1", cProd)
	 	cMsgErro := STR0020 + cProd + STR0019									//"Produto "#" nao cadastrado!"	
		Break	
	EndIf
	
	//Valida o armazem
	If !ExistCpo("NNR", cLocal)
	 	cMsgErro := STR0021 + cLocal + STR0019									//"Armazem "
		Break	
	EndIf

	//Valida Saldo do produto na SB2
	dbSelectArea('SB2')
	SB2->( dbSetOrder(1) )	//B2_FILIAL+B2_COD+B2_LOCAL

	If 	!SB2->( dbSeek( cFilSB2 + cProd + cLocal ) )
	 	cMsgErro := STR0022		// "Estoque do produto nao disponivel no armazem informado"
		Break	
	EndIf


Recover

	lRet := .F.
	
End Sequence

RestArea(aAreaSB2)
RestArea(aArea)

Return lRet
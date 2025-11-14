#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STDDOWNDATA.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDownData
Recebe os dados do First
@author  Varejo
@version P11.8
@since   05/05/2015
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDownData()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} RetFilFirst
Retorna o tamanho do campo filial
@author  Varejo
@version P11.8
@since   05/05/2015
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function RetFilFirst()

Return SuperGetMv("MV_LJFRFIL", .F., 4)

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnGtEnt
Retorna o código da Entidade (First/PDV)
@param cTypeEnt	Tipo da Entidade (First/PDV)
@param cPDV		Codigo do PDV
@param oWS			Objeto WS
@param cValue 		Codigo da Entidade
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cRet 			Codigo da Entidade
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwnGtEnt(cTypeEnt, cPDV, oWS, cValue)
	Local cRet := "" //Retorno da Rotina
	Local cParam := IIf(cTypeEnt == "PDV", "MV_LJFRSEP", "MV_LJFRSEF") //Parâmetro do codigo da entidade

	default cTypeEnt := "PDV"
	Default cPDV := "001"
	Default cValue := ""


	cRet := SuperGetMV(cParam, .F., "")
	If Empty(cRet)
			If Empty(cValue)
				If cTypeEnt == "PDV"
					cValue := STDDwnEnGt(SM0->M0_CGC, STFGetStat("CODIGO"), cTypeEnt, cPDV, oWS)
				EndIf
			EndIf
			STDDwnStEnt(cTypeEnt,  cValue)
			cRet := cValue

	EndIf
	 
Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnEnGt
Obtém o código da Entidade por WS 
@param cCNPJ			Tipo da Entidade (First/PDV)
@param cStation		Codigo da Estação
@param cTypeEnt		Tipo de Entidade (PDV/First)
@param cPDV 			Codigo do PDV
@param oWS 			Objeto WS
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cEntidade 			Codigo da Entidade
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STDDwnEnGt(cCNPJ, cStation, cTypeEnt, cPDV, oWS)
	Local lFreeWS := .F. //Libera objeto WS
	Local cEntidade := "" //Codigo da Entidade
	Local lRet := .F.		//Retorno da Função

	If oWS == Nil
		lFreeWS := .T.
		oWS := WSINTEGRACAOPDV():New()
	EndIf
	
	
	lRet := oWS:ObterEntidade(Alltrim(cCNPJ), IIF(cTypeEnt == "PDV", "1", "2") , AllTrim(cStation) )

	If ValType(lRet) == "L" .AND. lRet
		cEntidade := oWS:cObterEntidadeResult
	EndIf


	If lFreeWS
		oWs := FreeObj(oWS)
	EndIf

Return cEntidade

//-------------------------------------------------------------------
/*/{Protheus.doc} STDwnGtTok
Obtém o token do PDV
@param oWS 		Objeto WS
@param cPDV 		Codigo do PDV
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cRet 		Codigo do Token
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDwnGtTok(oWS, cPDV)
	Local cRet := "" //Codigo do Token
	Local cEntity := "" //Entidade Token

	cRet := AllTrim(SuperGetMV("MV_LJFRSET",.F.,""))

	Default oWS := NIL

	If Empty(cRet)
		cEntity := STDDwnGtEnt("PDV",cPDV, oWS) //Captura codigo da entidade
	//Geração do Token Definitivo
		cRet := STDDwnGrTk(cEntity, oWS) //to do
		PutMV("MV_LJFRSET", cRet)

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnGrTk
Realiza a consulta do WS para capturar o token
@param cEntity 	Codigo da Entidade
@param oWS 		Objeto WS
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cToken 		Codigo do Token
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwnGrTk(cEntity, oWS)
	Local lRelease 	:= .F.  //Libera objeto WS
	Local cCGC 		:= Alltrim(SM0->M0_CGC) //CNPJ do PDV
	Local cNome 		:= AllTrim(SM0->M0_NOME) //Nome do PDV
	Local cDataHora 	:= DtoS(Date())+StrTran(Time(), ":") //DataHora
	Local cTokenTmp 	:= ""	//Token temporário
	Local cToken 		:= ""	//Token
	Local lRet 		:= .F.	//Retorno da rotina

	If oWS == NIL
		lRelease := .T.
		oWS := WSINTEGRACAOPDV():New()
		oWS:_URL := "http://" + STFGetStat("WSSRV")+ "/INTEGRACAOPDV.apw"
		
	EndIf

	cTokenTmp := STDTknTmp(cCGC, cNome, cDataHora,cEntity) //Gera Token temporario

	lRet :=  oWS:ObterToken(cEntity, cCGC, cNome, cDataHora, cTokenTmp)

	If  ValType(lRet) == "L" .AND. lRet
		cToken := oWS:cOBTERTOKENRESULT
	EndIf


	If lRelease
		oWS := FreeObj(oWS)
	EndIf

Return cToken


//-------------------------------------------------------------------
/*/{Protheus.doc} STDTknTmp
Realiza a geração do Token temporario
@param cCGC 			CNPJ
@param cNome 			Nome da Empresa
@param cDataHora		Data/Hora
@param cEntidade 		Entidade
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cToken 		Codigo do Token Temporário
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STDTknTmp(cCGC, cNome, cDataHora, cEntidade)
	Local cPrivateKey := "1234567890ABCDEFGHijklmeno"
	Local cCryp       := ""


	cCryp := RC4Crypt(cDataHora + cEntidade + cCGC + cNome, cPrivateKey, .T.)

	cCryp := EVPDigest(cCryp, 7) //SHA-512

	cCryp := STDStr2Hx(cCryp)

Return cCryp

//-------------------------------------------------------------------
/*/{Protheus.doc} STDStr2Hx
String to Hexa
@param cStr 	String
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cRes 		String convertida
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STDStr2Hx(cStr)

	Local cRes := ""
	Local nI

	For nI := 1 To Len(cStr)
		cRes += STDDwDgHx(SubStr(cStr, nI, 1))
	Next
	
	
Return cRes

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwDgHx
Dg to Hexa
@param cStr 	String
@author  Varejo
@version P11.8
@since   05/05/2015
@return  cRes 		String convertida
@obs     
@sample
/*/
//-------------------------------------------------------------------

Static Function 	STDDwDgHx(cChar)
	Local cHexa := "0123456789ABCDEF"
	Local cRet

	cRet := SubStr(cHexa, INT(ASC(cChar)/16) + 1, 1)
	cRet += SubStr(cHexa, INT(ASC(cChar) % 16) + 1, 1)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSA1
Realiza a descida do cadastro de Clientes
@param oDados		Dados do Cliente
@param cKey		Chave do Cliente
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param lDelete 	Exlcluir registro?
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Cliente Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDwnSA1(oDados, cKey, cMsg,  cLogPath, lDelete)
	Local aArea 		:= GetArea()		//WorkArea
	Local aCli 		:= {} 				//Array do ExecAuto de Clientes
	Local cTabela 	:= "SA1" 			//Alias da Tabela
	Local cLoja 		:= PadL("1" , SA1->(TamSx3("A1_LOJA")[1]),"0") //Codigo da Loja
	Local nOperCli 	:= 0				//Operação do ExecAuto
	Local cFilCC2 	:= xFilial("CC2")	//Filial do IBGE
	Local cCdMunIBGE 	:= AllTrim(oDados:_CLIENTE:_CODIGOMUNICIPIO:TEXT) //Codigo do IBGE
	Local cMunicipio 	:=  AllTrim(NoAcento(Upper(oDados:_CLIENTE:_MUNICIPIO:TEXT))) //Municipio
	Local cUF 			:= Upper(oDados:_CLIENTE:_UF:TEXT) //Estado
	Local cFilSA1 	:= xFilial("SA1") 	//Filial SA1
	Local nTamChSA1 	:= SA1->(TamSX3("A1_COD")[1]) //Chave do SA1
	Local lRet 		:= .T. 			//Retorno da Rotina
	Local aAreaCC2 	:= CC2->(GetArea()) //WorkArea CC2

	Private lMsErroAuto := .F.
	
	Private lAutoErrNoFile := .T.


	If !lDelete .AND. oDados:_CLIENTE:_ATIVO:TEXT == "2"
		lDelete := .t.
	EndIf

	If !lDelete .AND. !Empty(cCdMunIBGE)
		//Verifica se Existe o codigo do IBGE cadastrado
		CC2->(DbSetOrder(1)) //CC2_FILIAL + CC2_EST +  CC2_CODMUN
		If ! CC2->(DbSeek(cFilCC2+cUF+cCdMunIBGE)) 
			If !Empty(cMunicipio) .AND. !Empty(cUF)
				//Inclui o municipio
				aCli := {}
				aAdd(aCli, {"CC2_EST"    	, cUF , Nil})
				aAdd(aCli, {"CC2_CODMUN"   	,cCdMunIBGE, Nil})
				aAdd(aCli, {"CC2_MUN"   		, cMunicipio, Nil})
				Begin Transaction
			
					MsExecAuto({|x,y| FISA010(x,y)}, aCli, 3)
				
					IF lMsErroAuto
						DisarmTransaction()
						RollBackSX8()
						cMsg := GeraErro(GetAutoGRLog())
						lRet := .F.
					Else
						lRet := .T.
					EndIF
			
				End Transaction
	
			Else
				cMsg := STR0005 //"Municipio não cadastrado"
				lRet := .F.
			EndIf

		EndIf
		RestArea(aAreaCC2)
	EndIf


	If lRet
		aCli := {}
		DbSelectArea(cTabela)
		DbSetOrder(1) //A1_FILIAL + A1_COD + A1_LOJA
		DBSeek(cFilSA1 + PadR(cKey, nTamChSA1) + cLoja)
	
	
		IF Found()
			aAdd(aCli, {"A1_COD"    , FIELD->A1_COD , Nil})
			aAdd(aCli, {"A1_LOJA"   , FIELD->A1_LOJA, Nil})
			If !lDelete
				nOperCli := 4
			Else
				nOperCli := 5
			EndIf
			
		Else
			If !lDelete
				aAdd(aCli, {"A1_COD"    , cKey , Nil})
				aAdd(aCli, {"A1_LOJA"   , cLoja, Nil})
				nOperCli := 3
			EndIf
		EndIF
	
		If !lDelete
			aAdd(aCli, {"A1_NOME"   , Upper(Alltrim(oDados:_CLIENTE:_NOME:TEXT)), Nil})
			aAdd(aCli, {"A1_CODPAIS", "01058", ".T."})
			aAdd(aCli, {"A1_NREDUZ" , Upper(oDados:_CLIENTE:_NOME:TEXT), Nil})
			aAdd(aCli, {"A1_BAIRRO" , oDados:_CLIENTE:_BAIRRO:TEXT, Nil})
			aAdd(aCli, {"A1_END"    , oDados:_CLIENTE:_ENDERECO:TEXT + ", " + oDados:_CLIENTE:_NUMERO:TEXT, Nil})
			aAdd(aCli, {"A1_COMPLEM", oDados:_CLIENTE:_COMPLEMENTO:TEXT, Nil})
		
		
		
			aAdd(aCli, {"A1_EST", cUF, Nil})
			If !Empty(cCdMunIBGE)
				aAdd(aCli, {"A1_COD_MUN", cCdMunIBGE, Nil})
			Else
		
				aAdd(aCli, {"A1_MUN",cMunicipio, Nil})
			EndIf
		
		//******************************************************************
		
			aAdd(aCli, {"A1_CEP"    , Upper(oDados:_CLIENTE:_CEP:TEXT), Nil})
			aAdd(aCli, {"A1_TIPO"   , "F" , Nil})
		
			aAdd(aCli, {"A1_PESSOA" , Upper(oDados:_CLIENTE:_TIPOPESSOA:TEXT), Nil})
		
			aAdd(aCli, {"A1_CGC"     , StrTran(StrTran(StrTran(oDados:_CLIENTE:_CNPJCPF:TEXT,"."),"-"),"/"), Nil})
		
			IF Upper(oDados:_CLIENTE:_TIPOPESSOA:TEXT) == 'F'
				aAdd(aCli, {"A1_INSCR"  , "ISENTO", ".T."})
			Else
				aAdd(aCli, {"A1_INSCR"  ,  oDados:_CLIENTE:_INSCRICAOESTADUAL:TEXT, ".T."})
			EndIF
		
			aAdd(aCli, {"A1_MSBLQL"  , iif(oDados:_CLIENTE:_ATIVO:TEXT == "1", "2", "1"), Nil})
		EndIf
	
		DbSetOrder(1)
	
		If nOperCli > 0
			Begin Transaction
				lMsErroAuto := .F.
				
				lAutoErrNoFile := .T.
	
		
				MsExecAuto({|x,y| Mata030(x,y)}, aCli, nOperCli)
			
				IF lMsErroAuto
					DisarmTransaction()
					RollBackSX8()
					cMsg := GeraErro(GetAutoGRLog())
				Else
					ConfirmSX8()
					lRet := .T.
				EndIF
		
			End Transaction
		
			//Atualiza o cliente padrão
			If lRet .AND. oDados:_CLIENTE:_PADRAO:TEXT == "1"
				PutMV("MV_CLIPAD", cKey)
				PutMV("MV_LOJAPAD", cLoja)
			EndIf
		Else
			lRet := .T.
		EndIf
	EndIf

	cMsg := STDDWKey(cTabela, {PadR(cKey, nTamChSA1) , cLoja}, @cMsg)
	RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSA3
Realiza a descida do cadastro de Vendedores
@param oDados		Dados do Vendedor
@param cKey		Chave do Vendedor
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param lDelete 	Exlcluir registro?
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Vendedor Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDwnSA3(oDados, cKey, cMsg, cLogPath, lDelete)
	Local lRet 		:= .F. //Retorno da Rotina
	Local aSA3 		:= {}	//Array do ExecAuto
	Local cTabela 	:= "SA3" //Alias
	Local aArea 		:= GetArea() //WorkArea
	Local nOper 		:= 0		//Operação do ExecAuto
	Local cFilSA3 	:= xFilial("SA3") //Filial SA3
	Local nTamChSA3	:= SA3->(TamSX3("A3_COD")[1]) //Chave do Cliente
 
	If !lDelete .AND. oDados:_VENDEDOR:_ATIVO:TEXT == "2"
		lDelete := .t.
	EndIf

	DbSelectArea(cTabela)
	DbSetOrder(1)
	DBSeek(cFilSA3 + PadR(cKey, nTamChSA3))

	IF Found()
		aAdd(aSA3, {"A3_COD"    , SA3->A3_COD , Nil})
		If !lDelete
			nOper := 4
		Else
			nOper := 5
		EndIf
		
	Else
		aAdd(aSA3, {"A3_COD"    , cKey , Nil})
		If !lDelete
			nOper := 3
		EndIf
	EndIF

	aAdd(aSA3, {"A3_NOME", Upper(oDados:_VENDEDOR:_NOME:TEXT), Nil})

	If nOper > 0
		Begin Transaction
			Private lMsErroAuto := .F.
			
			Private lAutoErrNoFile := .T.
				
			MsExecAuto({|x,y| Mata040(x,y)}, aSA3, nOper)
		
			IF lMsErroAuto
				DisarmTransaction()
				cMsg := GeraErro(GetAutoGRLog())				
				RollBackSX8()
	
			Else
				ConfirmSX8()
				lRet := .T.
			EndIF
	
		End Transaction
		
		//Atualização do vendedor padrão
		If lRet .and. oDados:_VENDEDOR:_PADRAO:Text == "1"
			PutMV("MV_VENDPAD",cKey)
		EndIf
	Else
		lRet := .T.
	EndIf

	cMsg := STDDWKey(cTabela, {PadR(cKey, nTamChSA3)}, @cMsg)
	RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSB1
Realiza a descida do cadastro de  Produtos
@param oDados		Dados do Produto
@param cKey		Chave do Produto
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param lDelete 	Exlcluir registro?
@param lNoSE4 		Não cadastrado SE4 (TES)
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Vendedor Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDwnSB1(oDados, cKey, cMsg, cLogPath, lDelete, lNoSE4)
	Local lRet 		:= .F. //Retorno da Rotina
	Local aSB1 		:= {} //Array de Dados do Produto
	Local aSB0 		:= {}	//Array de Dados do Produto
	Local cTabela 	:= "SB1" //Alias Principal
	Local aArea 		:= GetArea() //WorkAreaAtiva
	Local nOper 		:= 0	//Operação de ExecAuto
	Local cTipo 		:= ""	//Tipo de Produto
	Local aTipo 		:= { "MC", "MP", "PA", "PI", "OI"} //Tipos de Produtos
	Local cFilSB1 	:= xFilial("SB1") //Filial SB1
	Local cFilSB0 	:= xFilial("SB0") //Filial SB0
	Local nTamChSB1 	:= SB1->(TamSX3("B1_COD")[1]) //Tamanho chave SB1
	Local nTamChSB0 	:= SB0->(TamSX3("B0_COD")[1]) //Tamanho Chave SB0
	Local aTmp 		:= {}	//Array Temporário
	Local cFilNNR 	:= xFilial("NNR") //Filial de Estoque
	Local nTamEst 	:= NNR->(TamSx3("NNR_CODIGO")[1]) //Tamanho de Estoque
	Local cLocEst 	:= ""	//Local de Estoque
	Local cFilEst 	:= xFilial("SB2") //Filial de Estoque
	Local lValido 	:= .t. //Registro Valido //Registro Válido
	Local cFilSF4 	:= xFilial("SF4") //Filial SF4
	Local cTes 		:= ""	//TES
	Local nTamTES 	:= SF4->(TamSx3("F4_CODIGO")[1]) //Tamanho da TES

	DbSelectArea(cTabela)
	DbSetOrder(1)
	DBSeek(cFilSB1 + PadR(cKey, nTamChSB1))
	
	Private lMsErroAuto := .F.
			
	Private lAutoErrNoFile := .T.	
	
	Default lNoSE4 := .F.
	
	lNoSE4 := .F.

	IF Found()
		aAdd(aSB1, {"B1_COD"    , SB1->B1_COD , Nil})
		If !lDelete
			nOper := 4
		Else
			nOper := 5
		EndIf
	Else
		aAdd(aSB1, {"B1_COD"    , cKey , Nil})
		nOper := 3
		If !lDelete
			nOper := 3
		EndIf
	EndIF
	cTipo := oDados:_PRODUTO:_CABECALHO_PRODUTO:_TIPO:TEXT
	If cTipo <=  "5"
		cTipo := aTipo[Val(cTipo)]
	Else
		cTipo := aTipo[5]
	EndIf

	If !lDelete

		cLocEst := PadR( oDados:_PRODUTO:_CABECALHO_PRODUTO:_LOCALESTOQUE:TEXT, nTamEst)
	
		If !NNR->(DbSeek(cFilNNR + cLocEst))
	

			Begin Transaction
				MsExecAuto({|x,y,z| AGRA045 (x,y,z)}, { {"NNR_CODIGO", cLocEst, nil},;
					{"NNR_DESCRI", "Local Padrao", ".T."},;
					{"NNR_TIPO", "1",".T."},;
					{"NNR_INTP", "1",".T."}  }, 3, NIL, NIL)

				If lMsErroAuto
					DisarmTransaction()
					cMsg := GeraErro(GetAutoGRLog())
					RollBackSX8()
					lValido := .F.
				Else
					ConfirmSX8()
					lValido := .T.
				EndIF
	
			End Transaction
	
		EndIf
	
		//TES
		cTes := PadR( oDados:_PRODUTO:_CABECALHO_PRODUTO:_TESSAIDA:TEXT, nTamTES)
	
		SF4->(DbSetOrder(1)) //E4-FILIAL + E4_CODIGO

		If lValido .AND.  ! SF4->(DbSeek( cFilSF4 + cTes))
			cMsg := STR0001 //"TES não cadastrada"
			lValido := .F.
			lNoSE4 := .T.
		ElseIf !lValido
			cMsg := STR0002 //"Local de Estoque não cadastrado"
		EndIf
	EndIf

	If lValido
	
		If !lDelete
			aAdd(aSB1, {"B1_DESC", Upper(oDados:_PRODUTO:_CABECALHO_PRODUTO:_DESCRICAO:TEXT), ".T."})
			aAdd(aSB1, {"B1_TIPO", cTipo , ".T."}) //TEM NO FIRST
			aAdd(aSB1, {"B1_UM", oDados:_PRODUTO:_CABECALHO_PRODUTO:_UNIDADEMEDIDA:TEXT , ".T."})
			aAdd(aSB1, {"B1_LOCPAD", cLocEst , ".T."}) 
			aAdd(aSB1, {"B1_TS", cTES ,".T."}) 
			aAdd(aSB1, {"B1_PICM", Val(oDados:_PRODUTO:_CABECALHO_PRODUTO:_PORCENTAGEMICM:TEXT) , ".T."}) //ENVIAO
			aAdd(aSB1, {"B1_PIPI", Val(oDados:_PRODUTO:_CABECALHO_PRODUTO:_PORCENTAGEMIPI:TEXT) , ".T."})
			aAdd(aSB1, {"B1_POSIPI",oDados:_PRODUTO:_CABECALHO_PRODUTO:_CODIGONCM:TEXT , ".T."})
			aAdd(aSB1, {"B1_GARANT" , "2" , ".T."})
			
			aAdd(aSB1, {"B1_ATIVO" ,IIF( oDados:_PRODUTO:_CABECALHO_PRODUTO:_ATIVO:TEXT == "1", "S", "N"), ".T."})
			aAdd(aSB1, {"B1_ORIGEM", oDados:_PRODUTO:_CABECALHO_PRODUTO:_ORIGEM:TEXT , ".T."}) //ENVIAO
		
			If !Empty(oDados:_PRODUTO:_ITEM_PRODUTO:_CODBARRAS_FORNECEDOR:TEXT)
				aAdd(aSB1, {"B1_CODBAR", oDados:_PRODUTO:_ITEM_PRODUTO:_CODBARRAS_FORNECEDOR:TEXT , ".T."})
			Endif
		
			aTmp := {}
			If !SuperGetMv("MV_LJCNVDA",.T., .F.)
				aAdd(aTmp, {"B0_COD"    , cKey , ".T."})
				aAdd(aTmp, {"B0_PRV"+SuperGetMv("MV_TABPAD",.T.,"1"), Val(oDados:_PRODUTO:_ITEM_PRODUTO:_PRECOUNITARIO:TEXT) ,".T."})
				aAdd(aTmp, {"B0_DATA"+SuperGetMv("MV_TABPAD",.T.,"1"),CtoD("") ,".T."})
			EndIf
		
			aAdd(aSB0, aClone(aTmp))
		EndIf
		
		If nOper > 0
			Begin Transaction
				lMsErroAuto := .F.
				
				lAutoErrNoFile := .T.		
				MsExecAuto({|x,y,z| LOJA110 (x,y,z)}, aSB1, aSB0, nOper)
			
				If lMsErroAuto
					DisarmTransaction()
					cMsg := GeraErro(GetAutoGRLog())
					
					RollBackSX8()
				Else
					ConfirmSX8()
					lRet := .T.
				EndIF
		
			End Transaction
			//Forca a gravacao da SB0 quando for um produto novo.
			STDGrvB0(aSB0, nOper)			
		Else
			lRet := .T.
		EndIf
	EndIf
	cMsg := STDDWKey(cTabela, {PadR(cKey, nTamChSB1)}, @cMsg)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSE4
Realiza a descida do cadastro de Condições de Pagamento
@param oDados		Dados da Condição
@param cKey		Chave da Condição
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param lDelete 	Exlcluir registro?
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Vendedor Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDwnSE4(oDados, cKey, cMsg, cLogPath, lDelete)

	Local cFilSE4  	:= xFilial("SE4") //Filial da Condição
	Local nTamItem 	:= SEC->(TamSX3("EC_ITEM")[1]) //Tamanho do Item
	Local cCond 		:= "" //Codigo da Condição
	Local aSE4 		:= {} //Dados da Condição
	Local aSEC 		:= {}	//Detalhe da Condição
	Local cTabela 	:= "SE4" //Alias
	Local nTamChSE4	:= SE4->(TamSX3("E4_CODIGO")[1]) //Tamanho da Chave SE4
	Local lRet 		:= .F. //Retorno da rotina
	Local nOper 		:= 0 //Operação do ExecAuto
	Local nY 			:= 0 //Variável contadora

	DbSelectArea(cTabela)
	DbSetOrder(1)
	DBSeek(cFilSE4 + PadR(cKey, nTamChSE4))

	If !lDelete .AND. oDados:_CONDICAOVENDA:_CABECALHO_CONDPAGTO:_ATIVO:Text == "2"
		lDelete := .t.
	EndIf
	IF Found()
		aAdd(aSE4, {"E4_CODIGO"    , SE4->E4_CODIGO , Nil})
		If !lDelete
			nOper := 4
		Else
			nOper := 5
		EndIf
	Else
		aAdd(aSE4, {"E4_CODIGO"    , cKey , Nil})
		If !lDelete
			nOper := 3
		EndIf
	EndIF
	
	
	If !lDelete

		aAdd(aSE4, {"E4_TIPO"    , "1" , Nil})
	
	
		aCondIt := {}
	
		If ValType( oDados:_CONDICAOVENDA:_ITENS_CONDPAGTO:_ITEM_CONDPAGTO) <> "A"
			aCondIt := { oDados:_CONDICAOVENDA:_ITENS_CONDPAGTO:_ITEM_CONDPAGTO }
		Else
			aCondIt := aClone(oDados:_CONDICAOVENDA:_ITENS_CONDPAGTO:_ITEM_CONDPAGTO)
		Endif
	
	
		For nY  := 1 to Len(aCondIt)
			aTmp := {}
			cCond += ( IIF(!Empty(cCond),",", "") + AllTrim( aCondIt[nY]:_DIAS:TEXT))
		Next
	
		aAdd(aSE4, {"E4_COND"    , lEFT(cCond, SE4->(TamSx3("E4_COND")[1])) , Nil})
		aAdd(aSE4, {"E4_DESCRI"    , Left(oDados:_CONDICAOVENDA:_CABECALHO_CONDPAGTO:_DESCRICAO:TEXT, SE4->(TamSx3("E4_DESCRI")[1])) , Nil})
	EndIf
	
	If nOper > 0

			Begin Transaction
			Private lMsErroAuto := .F.
			
			Private lAutoErrNoFile := .T.					
			MsExecAuto({|x,y,z| MATA360 (x,y,z)}, aSE4, aSEC, nOper)
		
			IF lMsErroAuto
				DisarmTransaction()
				cMsg := GeraErro(GetAutoGRLog())
				RollBackSX8()
			Else
				ConfirmSX8()
				lRet := .T.
			EndIF

		End Transaction
	Else
		lRet := .t.
	EndIf
	
	cMsg := STDDWKey(cTabela, {PadR(cKey, nTamChSE4)}, @cMsg)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSA6
Realiza a descida do cadastro de Bancos
@param oDados		Dados do Banco
@param cKey		Chave do Banco
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param lDelete 	Exlcluir registro?
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Vendedor Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDDwnSA6(oDados, cKey, cMsg, cLogPath, lDelete)
	Local lRet 		:= .F. //Retorno da Rotina
	Local aSA6 		:= {}	//Dados SA6
	Local cTabela 	:= "SA6" //Alias
	Local aArea 		:= GetArea() //WorkArea
	Local nOper 		:= 0	//Operação ExecAuto
	Local cFilSA6 	:= xFilial("SA6") //Filial SA6
	Local nTamChBco 	:= SA6->(TamSX3("A6_COD")[1]) //Tamanho da chave do banco
	Local nTamChAg 	:= SA6->(TamSX3("A6_AGENCIA")[1]) //Tamanho da chave da agencia
	Local nTamChCta 	:= SA6->(TamSX3("A6_NUMCON")[1]) //Tamanho da chave da conta
	Local lCashName 	:= FindFunction("STDCashName") //Existe a rotina de retorno do nome do caixa?
	Local cNomeCaixa := Upper(cUsername) //Nome do caixa
	Local cKeyBco 	:= "" //Chave do Banco
	Local cKeyAg 		:= "" //Chave da Agencia
	Local cKeyCta 	:= "" //Chave da Conta
	Local lCaixaPDV 	:= .F. //Banco é PDV?
	
	lCaixaPDV := AllTrim(oDados:_BANCO:_PDVGER:TEXT) == "2" .AND. ;
				( Empty(oDados:_BANCO:_PDVCOD:TEXT) .or. AllTrim(oDados:_BANCO:_PDVCOD:TEXT) == Alltrim(STFGetStat("CODIGO")))

	If !lDelete .AND. oDados:_BANCO:_ATIVO:TEXT == "2"
		lDelete := .t.
	EndIf
	
	cKeyBco := PadR(oDados:_BANCO:_IDBANCO:TEXT, nTamChBco)
	cKeyAg :=  PadR(oDados:_BANCO:_AGENCIA:TEXT, nTamChAg)
	cKeyCta :=  PadR(oDados:_BANCO:_CONTA:TEXT, nTamChCta)

	DbSelectArea(cTabela)
	DbSetOrder(1) //A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON 
	DBSeek(cFilSA6 +  cKeyBco + cKeyAg + cKeyCta)

	IF Found()
		aAdd(aSA6, {"A6_COD"    , SA6->A6_COD , Nil})
		aAdd(aSA6, {"A6_AGENCIA"    , SA6->A6_AGENCIA , Nil})
		aAdd(aSA6, {"A6_NUMCON"    , SA6->A6_NUMCON , Nil})

		If !lDelete
			nOper := 4
		Else
			nOper := 5
		EndIf
		
	Else
		aAdd(aSA6, {"A6_COD"    , cKeyBco , Nil})
		aAdd(aSA6, {"A6_AGENCIA"    , cKeyAg , Nil})
		aAdd(aSA6, {"A6_NUMCON"    , cKeyCta , Nil})
		If !lDelete
			nOper := 3
		EndIf
	EndIF

	If lCaixaPDV 
		If lCashName
			cNomeCaixa := STDCashName() 
		Else
			cNomeCaixa := IIF(Empty(cUsername), oDados:_BANCO:_NOME:TEXT, cUsername) 
		EndIf
		
		If nOper = 3 //Inclusão de Caixa/Perfil
			lRet := LjCriaCaixa( cNomeCaixa  ,/*cModImp*/  ,/*cModGav*/  ,/*cModCmc7*/  ,;
                      /*cUsaTef*/, cKeyBco   ,/*cOldUser*/, cKeyAg,;
                      cKeyCta )
           If !lRet
           	cMsg := STR0004 //"Caixa não criado pelo LjCriaCaixa"
           EndIf
       EndIf
	Else

		aAdd(aSA6, {"A6_NOME", oDados:_BANCO:_NOME:TEXT , Nil})
	EndIf

	If nOper > 0 
		lMsErroAuto := .F.
		
		If !lCaixaPDV .OR. nOper = 5
		
			Begin Transaction
				Private lMsErroAuto := .F.
				
				Private lAutoErrNoFile := .T.

		
				MsExecAuto({|x,y| Mata070(x,y)}, aSA6, nOper)
			
				IF lMsErroAuto
					DisarmTransaction()
					cMsg := GeraErro(GetAutoGRLog())
					RollBackSX8()
		
				Else
					ConfirmSX8()
					lRet := .T.
				EndIF
		
			End Transaction
		Else
			lRet := .T.
		EndIf
		
	Else
	
		lRet := .T.
	EndIf
	
	//Atualização do caixa Geral
	If lRet .and. oDados:_BANCO:_PDVGER:TEXT == "1"
		PutMV("MV_CXLOJA",IIF(lDelete,"", cKeyBco))	
	EndIf
	
	cMsg := STDDWKey(cTabela, {cKeyBco , cKeyAg , cKeyCta}, @cMsg)

	RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnSF4
Realiza a descida do cadastro de TES
@param oDados		Dados da TES
@param cKey		Chave da TES
@param cMsg		Mensagem do ExecAuto
@param cLogPath 	Log de Mensagens
@param aEstrSF4	Estrutura da Tabela SF4
@param aTagsSF4 	Tags do XML do SF4
@param lDelete 	Exlcluir registro?
@author  Varejo
@version P11.8
@since   05/05/2015
@return  lRet 			Vendedor Incluído com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwnSF4(oDados, cKey, cMsg, cLogPath, aEstrSF4, aTagsSF4, lDelete)
	Local aArea 		:= GetArea() //WorkArea
	Local cFilSF4  	:= xFilial("SF4") //Filial SF4
	Local aSF4 		:= {} //Dados ExecAuto
	Local cTabela 	:= "SF4" //Alias SF4
	Local nTamChSF4	:= SE4->(TamSX3("F4_CODIGO")[1]) //Tamanho da Chave SF4
	Local lRet 		:= .F. //Retorno da Rotina
	Local nOper 		:= 0 //Operação de ExecAuto
	Local nC 			:= "" //Contador
	Local uValor 		:= "" //Valor da Tag
	Local oObj 		:= NIL //Objeto No
	Local aDePara 	:= { {"F4_CODIGO", "F4_COD"}, {"F4_DESPICM", "F4_FRETICM"}, {"F4_CTIPI","F4_CSTIPI"},{"F4_DESTACA", "F4_IPI"}} //Campos De-Para
	Local cTag 		:= "" //Tag
	Local nPos 		:= 0			//campo protheus, conjunto first, asssociado Protheus
	Local aValuDef 	:= { {"F4_TEXTO", "F4_DESCRI"}} //Valor Default
	Local aVlDepara 	:= { { "F4_TIPO", {"1","2"} , {"E","S"}},; //valor De-para
							{ "F4_DUPLIC", {"1","2"} , {"S","N"}},;
							{ "F4_ESTOQUE", {"1","2"} , {"S","N"}},;
							{ "F4_ICM", {"1","2"} , {"S","N"}},;
							{ "F4_ICM", {"1","2"} , {"S","N"}},;
							{ "F4_IPI", {"1","2","3"} , {"S","N","R"}},;
							{ "F4_ICM", {"1","2"} , {"S","N"}},;
							{ "F4_INCIDE", {"1","2"} , {"S","N"}},;
							{ "F4_COMPL", {"1","2"} , {"S","N"}},;
							{ "F4_IPIFRET", {"1","2"} , {"S","N"}},;
							{ "F4_ISS", {"1","2"} , {"S","N"}},;
							{ "F4_INCSOL", {"1","2"} , {"S","N","A","D"}},;
							{ "F4_DESPIPI", {"1","2"} , {"S","N"}},;
							{ "F4_CREDICM", {"1","2"} , {"S","N"}},;
							{ "F4_CREDIPI", {"1","2"} , {"S","N"}},;
							{ "F4_PISCRED", {"1","2"} , {"3","4"}},;
							{ "F4_LFICM", {"1","2","3","4"} , {"T","I", "O","N"}},;
							{ "F4_LFIPI", {"1","2","3","4"} , {"T","I", "O","N"}},;
							{ "F4_RETISS", {"1","2"} , {"S","N"}},;
							{ "F4_LFISS", {"1","2","3","4"} , {"T","I", "O","N"}},;
							{ "F4_UPRC", {"1","2"} , {"S","N"}},;
							{ "F4_DESTACA", {"1","2","3"} , {"S","N","S"}},;
							{ "F4_CONSUMO", {"1","2","3"} , {"S","N","O"}};
							}


	If !lDelete .AND. oDados:_TES:_ATIVO:Text == "2"
		lDelete := .t.
	EndIf

	
	DbSelectArea(cTabela)
	DbSetOrder(1)
	DBSeek(cFilSF4 + PadR(cKey, nTamChSF4))

	IF Found()
		If !lDelete
			nOper := 4
		Else
			nOper := 5
			aAdd(aSF4, {"F4_CODIGO",cKey , NIL})
		EndIf		
	Else
		If !lDelete
			nOper := 3
		EndIf
	EndIF
	
	//Prepara os array para o ExecAuto
	//aEstrSF4
	//1 campo
	//2 tipo
	//3 tamanho
	//4 decimais
	
	//Varre os campos válidos no SF4
	
	If !lDelete
		For  nC := 1 to Len(aEstrSF4)
			cTag := ""
			//Procura no array de-para
			If ( nPos := aScan(aDePara, { |l| l[1] == aEstrSF4[nC][1]})) > 0
					cTag := aDePara[nPos, 02] 
				
			Else
				//Verifica se o campo existe no protheus	
				If aScan( aTagsSF4, { |t| t == aEstrSF4[nC][1] }) > 0
					cTag := aEstrSF4[nC][1]
				EndIf
			EndIf
			If !Empty(cTag)
				oObj := XmlChildEx ( oDados:_TES, "_"+cTag )
				//Objeto existe
				If Valtype(oObj) == "O"
					uValor := STDownRetValue(aEstrSF4[nC], oObj:Text, aVlDepara)
					If !Empty(uValor)
						aAdd(aSF4, {aEstrSF4[nC][1], uValor, ".T."})
					Else
						//Procura o valor na Exceção - valor Default
						If ( nPos := aScan(aValuDef, { |l| l[1] == aEstrSF4[nC][1]})) > 0
							If !Empty(cTag := aValuDef[nPos, 02])
									If !Empty(cTag)
										oObj := XmlChildEx ( oDados:_TES, "_"+cTag )
										//Objeto existe
										If Valtype(oObj) == "O"
											uValor := STDownRetValue(aEstrSF4[nC], oObj:Text, aVlDepara)
												If !Empty(uValor)
													aAdd(aSF4, {aEstrSF4[nC][1], uValor, ".T."})
												EndIf
										EndIf
									EndIf
					
							EndIf 
							
						EndIf 
					EndIf
				EndIf 
			EndIf
		Next nC

	EndIf
	
	If Len(aSF4) > 0 
		If nOper > 0
			lMsErroAuto := .F.
			Begin Transaction
				Private lMsErroAuto := .F.
				
				Private lAutoErrNoFile := .T.						
				MsExecAuto({|x,y,z| MATA080(x,y)}, aSF4, nOper)
			
				IF lMsErroAuto
					DisarmTransaction()
					cMsg := GeraErro(GetAutoGRLog())
					RollBackSX8()
				Else
					ConfirmSX8()
					lRet := .T.
				EndIF
		
			End Transaction
		Else
			lRet := .T.
		EndIf
	Else
		cMsg := STR0003 //"Array vazio SF4"
	EndIf
	
	If valtype(oObj) == "O"

	 oObj := FreeObj(oObj)
	EndIf
	
	cMsg := STDDWKey(cTabela, {PadR(cKey, nTamChSF4)}, @cMsg)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDownRetValue
Reliza o retorno do valor da Tag SF4
@param aCampoDef		Array de Campos Default
@param uValue		Valor
@param aVlDePara		Array de Valor de-para
@author  Varejo
@version P11.8
@since   05/05/2015
@return  uValue 	Valor de Retorno
@obs     
@sample
/*/
//-------------------------------------------------------------------

Static Function STDownRetValue(aCampoDef, uValue, aVlDePara)
Local nPos := 0
Local nPos2 := 0

If !Empty(uValue)
	//Procura o campo
	If ( nPos := aScan(aVlDePara, { |v| v[1] == aCampoDef[1]})) > 0
		//Achou, procura o valor na lista first
		If (nPos2 := aScan(aVlDePara[nPos][2], { |v| AllTrim(v) == Alltrim(uValue)})) > 0
			//Retorna o valor na lista proteus
			uValue := aVlDePara[nPos][3][nPos2]
		EndIf
	EndIf
	Do Case 
		Case aCampoDef[2] == "C"
			uValue := PadR(uValue, aCampoDef[3])
		Case aCampoDef[2] == "N"
			uValue := Val(uValue)
		Case aCampoDef[2] == "D"
			uValue := CtoD(uValue)
	EndCase	
EndIf
Return uValue


//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnEstTab
Captura a Estrutura da Tabela
@param cAlias		Tabela
@author  Varejo
@version P11.8
@since   05/05/2015
@return  aEstru 	Estrutura da Tabela
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwnEstTab(cAlias)
Local aArea := GetArea()
Local aAreaSx3 := SX3->(GetArea())
Local aEstru := {}


cAlias := Padr(cAlias, Len(SX3->X3_ARQUIVO))

SX3->(DbSetOrder(1)) //arquivo + ordem 

If SX3->(Dbseek(cAlias))

	cAlias := AllTrim(cAlias)
	
	Do While SX3->(!Eof() .AND. Alltrim(X3_ARQUIVO) == cAlias )
		If SX3->(X3USO(X3_USADO) .AND. X3_CONTEXT <> "V")
			aAdd(aEstru, {AllTrim(SX3->X3_CAMPO), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
			
		EndIf
		SX3->(DbSkip(1))
	EndDo
EndIf

RestArea(aAreaSx3)
RestArea(aArea)

Return aEstru

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwnStEnt
Atualiza o código da Entidade
@param cTypeEnt	Tipo de Entidade PDV/First
@param cValue		Tabela

@author  Varejo
@version P11.8
@since   05/05/2015
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwnStEnt(cTypeEnt, cValue)
	Default cTypeEnt := "PDV"
	Default cValue := ""

	If cTypeEnt == "PDV"
	
		PutMV("MV_LJFRSEP", cValue)
	 
	Else
		PutMV("MV_LJFRSEF", cValue)

	EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraErro
Converte o Erro de String
@param aErro	Array de Erro
@param cValue		Tabela

@author  Varejo
@version P11.8
@since   05/05/2015
@return  cErro 	Mensagem de Erro
@obs     
@sample
/*/
//-------------------------------------------------------------------

Static Function GeraErro(aErro)

Local cErro := ""
Local nX := 1

For nX := 1 to Len(aErro)

	cErro += aErro[nX] + CRLF
Next nx
	
Return cErro

//-------------------------------------------------------------------
/*/{Protheus.doc} STDDwExc
Verifica se deve realizar a carga automaticamente

@param cMessage		Codigo da estacao

@author  Varejo
@version P11.8
@since   16/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDwExc()
Local lRet 		:= .t. //Retorno da rotina
Local cCaixa		:= "" //Caixa
Local cBancoGer 	:= SuperGetMV("MV_CXLOJA", .f., "") //Caixa Loja
Local aArea 		:= GetArea() //workArea Atual
Local cVendPad 	:= SuperGetMV("MV_VENDPAD",.f., "") //Vendedor Padrão
Local cCliPad 	:= PadR(SuperGetMV("MV_CLIPAD",.f., ""), SA1->(TamSx3("A1_COD")[1])) //cliente Padrão
Local cLojaPad 	:= SuperGetMV("MV_LOJAPAD",.f., "01") //Loja Padrão
Local cMSg        := "" //Mensagem erro
Local lContinua := .T. //Continua Processamento
Local nTamSA6		:= 0 //Tamanho do Campo Caixa


//Verificação dos dados
//
//dados básicoS
//banco pdv
//banco retaguarda
//1 cliente
//1 produto
//1 vendedor
//1 condição
If !Empty(cBancoGer)
	nTamSA6 :=  At("/", cBancoGer) -1 
	If nTamSA6 <= 0
		nTamSA6 := SA6->(TamSx3("A6_COD"))[1]
	EndIf
	
	cBancoGer := Left(cBancoGer,nTamSA6 )
EndIf

cCaixa := xNumCaixa()
lRet := lRet .AND. !Empty(cCaixa)
If !lRet
	FWAlertInfo(STR0007  + CRLF + CRLF + STR0006) //"Informações do Caixa Não Encontradas."#" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf


SA6->( DbSetorder(1))
lRet := lRet .AND. (!Empty(cBancoGer) .AND. SA6->(DbSeek(xFilial("SA6")+ cBancoGer)))
If !lRet
	FWAlertInfo(STR0008  + CRLF + CRLF +  STR0006) //"Informações do Banco Não Encontradas."#" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf


SA1->( DbSetorder(1))
lRet := lRet .AND. (!Empty(cCliPad) .AND. !Empty(cLojaPad) .AND. SA1->( DbSeek(xFilial("SA1")+ cCliPad + cLojaPad )))
If !lRet
	FWAlertInfo(STR0009 + CRLF + CRLF +  STR0006) //"Informações do Cliente Padrão Não Encontradas." #" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf


SB1->( DbSetorder(1))
SB1->(DbSeek(xFilial("SB1")))
lRet := lRet .AND. ( SB1->(found()) .AND. !Empty(SB1->B1_COD))
If !lRet
	FWAlertInfo(STR0010  + CRLF + CRLF +  STR0006) //"Informações do Produto Não Encontradas."#" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf


SA3->( DbSetorder(1))
lRet := lRet .AND. (!Empty(cVendPad) .AND. SA3->(DbSeek(xFilial("SA3")+ cVendPad)))
If !lRet
	FWAlertInfo(STR0011  + CRLF + CRLF +  STR0006) //"Informações do Vendedor Padrão Não Encontradas."#" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf


SE4->( DbSetorder(1))
SE4->(DbSeek(xFilial("SE4"))) 
lRet := lRet .AND. (SE4->(Found()) .AND. !Empty(SE4->E4_CODIGO))
If !lRet
	FWAlertInfo(STR0012 + CRLF + CRLF +  STR0006) //"Informações de Cond. Pagamentos Não Encontrado." #" Revise as configurações e cadastros no servidor."
	Return .F.
EndIf

RestArea(aArea)

Return !lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STDDWKey
Retorna a chave da tabela

@param cTabela		Alias
@param aCampos		Array de Campos
@param cMsg		Mensagem

@author  Varejo
@version P11.8
@since   16/01/2013
@return  cMsg		Mensagem
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDDWKey(cTabela, aCampos, cMsg)
Local aFldCampos := "" //Campos da Chave
Local nC 			:= "" //contador
Local nT 			:= 0 //contador
Local cMsgTmp 	:= "" //mensagem

Default cTabela := Alias() 
Default aCampos := ""
Default cMsg := ""


If Len(aCampos) > 0
	Do Case 
	Case cTabela == "SA1"
		aFLdCampos := {"A1_COD", "A1_LOJA"}			
	Case cTabela == "SB1"
		aFLdCampos := {"B1_COD"}	
	Case cTabela == "SA3"
		aFLdCampos := {"A3_COD"}	
	Case cTabela == "SE4"
		aFLdCampos := {"E4_CODIGO"}
	Case cTabela == "SA6"
		aFLdCampos := {"A6_COD", "A6_AGENCIA", "A6_NUMCON"}
	Case cTabela = "SF4"
		aFLdCampos := {"F4_CODIGO"}
	EndCase
	
	If Len(aCampos) == (nT := Len(aFldCampos))
		For nC := 1 to nT
			cMsgTmp += space(1) + RetTitle(aFLdCampos[nC]) + ": '" + aCampos[nC] + "'"
		Next
		cMsg := "Chave " + cMsgTmp + space(5)+ cMsg
	EndIf
	
EndIf

Return cMsg


//-------------------------------------------------------------------
/*/{Protheus.doc} STDGrvB0
Forca o cadastro da SB0

@param cMessage		Codigo da estacao

@author  Varejo
@version P11.8
@since   16/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STDGrvB0(aSB0, nOper)

Local aArea := GetArea()	//WorkArea
Local nI := 0 //Variavel de loop
Local nTamChSB1 := SB1->(TamSX3("B1_COD")[1]) //Tamanho chave SB1

Default aSB0 := {}
Default nOper := 0

If Len(aSB0) > 0 .AND. nOper = 3
	SB0->(dbSetOrder(1)) //B0_FILIAL+B0_COD
	If !(SB0->(dbSeek(xFilial("SB0") + PadR(aSB0[1][1][2], nTamChSB1))))
		RecLock("SB0",.T.)
		SB0->B0_FILIAL := xFilial("SB0")
		For nI := 1 To Len(aSB0[1])
			SB0->(FieldPut(SB0->(FieldPos(aSB0[1][nI][1])),aSB0[1][nI][2])) 
		Next nI		
		MsUnlock()		
	EndIf
EndIf

RestArea(aArea)

Return .T.

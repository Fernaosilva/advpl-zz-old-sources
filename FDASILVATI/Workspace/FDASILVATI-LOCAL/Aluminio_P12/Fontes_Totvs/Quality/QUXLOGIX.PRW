#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "QUXLOGIX.CH"

//---------------------------------------------------------------------------
// Programa..: Integracao Protheus Quality x Logix
// Data......: 16/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: WebService Client - Integracao Quality x Logix
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------

Function u_QMTXLOGIX(cEmp,cFil)
Local cProced   := ""				  
Local cIntegr	:= "QUALITY-PROTHEUS" 
Local cStaQ		:= "1"        
Local aArea 
Local nx
Local cHoraLo := Alltrim(Str(Val(SubStr(Time(),1,2))-1))
Local aQNB		:= {}
Private cUrlServ  
Private lEnvAdm := .F.
Private aIncons := {} 
Private aIncUs  := {}    
Private objWs        
Private lIntLox	  
Private nTCliet 
Private nTFornet
Private nTDepto 
Private nTUsuo
Private nTCarg
Private	lApgQNB := .t.
Private nTmUnd
Private nTmQNA
Private cqDpLog := ""
Default cEmp := "99" 
Default cFil := "01"

//Monta o ambiente sem o consumo de licencas - Integracao QUALITY x LOGIX - conforme definicao inicial do projeto...
RpcSetType(3)
RpcSetEnv(cEmp,cFil)

If Alltrim(GetMV("MV_QGINT")) == "S"
	MsgStop(STR0026) //"Nao e possivel utilizar a integracao Quality - Logix com o parametro MV_QGINT ligado. Desative a integracao Quality - RH"
	Return .F.
Endif

ConOut(STR0003) //"Set de ambiente!"            

//Parametro que define a integracao com o Logix...
lIntLox	 := IF( GetMv("MV_QALOGIX",.F.,"2")=="1" ,.T.,.F. )
cqDpLog  := Alltrim(GetMv("MV_QDEPLOG",.T.,"1"))
//Responsavel pelo WebService - Server
cUrlServ  := GetMv("MV_QURLOSI",.f.,"http://portal.logocenter.com.br/webservices/WebServiceTotvsTec.jws?wsdl")

//Monta o WebService - Client
objWs := WSWebServiceTotvsTecService():New()
objWs:_URL := cUrlServ  

dbSelectArea("SX3")
nTCliet := TamSX3("A1_COD")[1]
nTFornet := TamSX3("A2_COD")[1]
nTDepto := TamSX3("QAD_CUSTO")[1]
nTUsuo := TamSX3("QAA_MAT")[1] 
nTCarg := TamSX3("QAC_FUNCAO")[1]
nTmUnd   := TamSX3("AH_UNIMED")[1]+1 //Tamanho da unidade de medida do Logix
nTmQNA   := TamSX3("QNA_TIPOPE")[1] 

//Elimina as inclusoes atraves do Quality. Algumas tabelas permanecem com o direito de alteracao no Protheus,
//pois, existem campos e tabelas que nao sao compativeis em estrutura e informacao.

If lIntLox
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("QA1   3")   //QA1
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif 
	
	If dbSeek("QAC   3")  //QAC
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif 
	
	If dbSeek("QE3   3")  //QE3
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif         
	
	If dbSeek("QP3   3")  //QP3
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif        
	
	If dbSeek("QPW   3")  //QPW
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif          
	
	If dbSeek("QU1   3")  //QU1
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif         
	
	If dbSeek("QU5   3")  //QU5
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif         
	
	If dbSeek("QUH   3")  //QUH
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
	Endif         
Endif

//Executa enquanto nao finalizar o servico... Loop
While !KillApp()
	If ChkFile("QNB")
		If SubStr(Time(),1,2) == cHoraLo //Executa em intervalo de 4 em 4 horas...
			cHoraLo := SubStr((Time()+4),1,2)
			aArea := GetArea()
			lApgQNB := .t.
			//Verifica a existencia de Logs...
			#IFDEF TOP
			cQuery := "SELECT QNB_PROCED FROM "+RetSqlName("QNB")
			cQuery += " WHERE QNB_FILIAL = '"+xFilial("QNB")+"' AND " 
			cQuery += " QNB_STATUS = '"+cStaQ+"' AND "	
			cQuery += " D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QNBLIX")
			While QNBLIX->(!EOF())
				If objWS:setReabreProcedimento(QNBLIX->QNB_PROCED)
					QUXLTabe(QNBLIX->QNB_PROCED)
					If lApgQNB
						Aadd(aQNB,QNBLIX->QNB_PROCED)				
					Endif
				Endif
				QNBLIX->(dbSkip())
			Enddo
			QNBLIX->(DbCloseArea())
		    #ENDIF
			
			RestArea(aArea)	
			//Recupera o codigo do procedimento    
			
			For nx := 1 to Len(aQNB)
				dbSelectArea("QNB")
				dbSetOrder(1)
				If dbSeek(xFilial("QNB")+"1"+aQNB[nx])
					RecLock("QNB",.F.)
					Replace QNB->QNB_STATUS With "2"
					MsUnlock()	
				Endif
			Next nx
		Endif
    Endif
	While !Empty(objWS:getProcedimento(cIntegr)) 
		If objWS:getProcedimento(cIntegr) 
			cProced := objWS:cgetProcedimentoReturn
			If Val(cProced)  > 0
				QUXLTabe(cProced)
			Else
				If Val(cProced) <> 0 //Grava o log somente se nao for final de arquivo...
					cMensagem := STR0002 //"Procedimento invalido. "
					GrvLgLogix(cProced,"0",cMensagem)
				Endif	
				Exit
			EndIf    
		Else
			cMensagem := STR0002 //"Procedimento invalido. "
			GrvLgLogix(cProced,"0",cMensagem)
		Endif	
	Enddo

	If !KillApp()
		Sleep(3000)
	EndIf
Enddo
Conout(STR0004) //"Processo Finalizado!!!"
		
Return .T.

//---------------------------------------------------------------------------
// Programa..: QLGXProd()
// Data......: 28/02/2007
// Autor.....: 
// DescriÁ„o.: Gravacao do Produto...
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXProd()
//DeclaraÁ„o de vari·veis

Local cProced   := ""	//Vari·vel para controle do procedimento   
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local cMensagem := ""	//Vari·vel para mensagem na hora de gravar o log
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos
Local nPsIt 	:= 0
Local nPsLc 	:= 0
Local nPsUn 	:= 0
Local nPsAlx    := 0

Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS

	//Montagem do array de parse
	//Tabela de Produtos
aCampos := {} //Limpa o array de campos
aAdd(aCampos, {"PKCOD_EMPRESA", "B1_FILIAL", "C", .F., .F., {}}) 
aAdd(aCampos, {"PKCOD_ITEM", "B1_COD", "C", .T., .F., {}})			//B1_COD Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"DEN_ITEM", "B1_DESC", "C", .T., .F., {}})			//B1_DESC Campo obrigatÛrio no PROTHEUS

aValores := {}
aAdd(aValores, {"C", "MP"})
aAdd(aValores, {"T", "GG"})
aAdd(aValores, {"B", "BN"})
aAdd(aValores, {"P", "PI"})
aAdd(aValores, {"F", "PA"})
aAdd(aCampos, {"IES_TIP_ITEM", "B1_TIPO", "C", .T., .T., aValores})		//B1_TIPO Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"COD_UNID_MED", "B1_UM", "C", .T., .F., {}})			//B1_UM Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"COD_LOCAL_ESTOQ", "B1_LOCPAD", "C", .T., .F., {}})	//B1_LOCPAD Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"FAT_CONVER", "B1_CONV", "N", .F., .F., {}})
aAdd(aTabela, {"ITEM", "SB1", "QLGrvSB1", aCampos})

//TROCA DE ENDERE«O DA CHAMADA DE WEBSERVICES
//WsChgUrl(@objWs, "WebServiceTotvsTec.jws")

//Para exibir no console o pacote SOAP que È enviado e o recebido
//WSDLDbgLevel(2)
//Recupera o cÛdigo do procedimento
//WSMETHOD getProcedimento WSSEND NULLPARAM WSRECEIVE cgetProcedimentoReturn

If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn                                    
	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0005) //"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Produtos."									
			lApgQNB := .f.
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				//Adiciono no array de dados os dados separados em campo e valor ainda em string
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	 
				Endif	
			Next

			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				If Alltrim(cCampo) <> "EMAIL"
					aDados[Len(aDados),2] := cCampo
				Endif	
			Endif

			nPsIt := aScan(aDados, {|x| Upper(x[1]) = "PKCOD_ITEM"}) 
			nPsLc := aScan(aDados, {|x| Upper(x[1]) = "COD_LOCAL_ESTOQ"}) 
			nPsUn := aScan(aDados, {|x| Upper(x[1]) = "COD_UNID_MED"})				 
			nPsFt := aScan(aDados, {|x| Upper(x[1]) = "FAT_CONVER"})							

			If nPsLc > 0 //Campo Almoxarifado...
				aDados[nPsLc][2] := "01" //Forco o conteudo padrao do almoxarifado devido o tamanho de campo no Logix.
				GrvLgLogix(cProced,"0",STR0011+Alltrim(aDados[nPsIt][2]))	//"Revise o almoxarifado no cadastro de Produto. Codigo do Produto: "						
			Endif
            
			If nPsFt > 0
				If Type(aDados[nPsFt][2]) == "N" //Tratamento do fator de Conversao qdo nao informado... reconstroi o valor...
					aDados[nPsFt][2] := Alltrim(Str(Val(aDados[nPsFt][2])))									
				ElseIf Alltrim(aDados[nPsFt][2]) == "null"
					aDados[nPsFt][2] := "1"
				Endif
			Endif

			//Tratamento de unidade de medida...
			If nPsUn > 0 
				aArea := GetArea()
				If Len(Alltrim(aDados[nPsUn][2])) == 3
					If ChkFile("QNA")
						dbSelectArea("QNA")
						dbSetOrder(1)     
						If dbSeek(xFilial("QNA")+Padr("1",nTmQNA)+Padr(aDados[nPsUn][2],nTmUnd))
							aDados[nPsUn][2] := QNA->QNA_UNIMED //Assume a Unidade de Medida do Protheus
						Else
							RecLock("QNA",.T.)
							Replace QNA->QNA_FILIAL With xFilial("QNA")
							Replace QNA->QNA_TIPOPE With "1"													
							Replace QNA->QNA_UNIMED With "ZZ" //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos... 																			
							Replace QNA->QNA_UNLGIX With aDados[nPsUn][2]
							MsUnLock()
						
							dbSelectarea("SAH")
							dbSetOrder(1)	  
							If !dbSeek(xFilial("SAH")+"ZZ") //Seta uma unidade de medida para inclusao via Rotina Automatica
								RecLock("SAH",.T.)
								Replace SAH->AH_FILIAL With xFilial("SAH")
								Replace SAH->AH_UNIMED With "ZZ" //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos...
								MsUnLock()					    
							Endif
							aDados[6,2] := "ZZ"	
							GrvLgLogix(cProced,"0",STR0013 +Alltrim(aDados[nPsIt][2]))//"Revise o cadastro da Unidade de Medida e o cadastro de Produto. Codigo do Produto: "							
						Endif
					Endif	
				Else
					//Alterado em 0/09/2009 para gravar o evento na tabela de excecoes das unidades de medidas
					If ChkFile("QNA")
						dbSelectArea("QNA")
						dbSetOrder(1)     
						If dbSeek(xFilial("QNA")+"1"+aDados[nPsUn][2])
							aDados[nPsUn][2] := QNA->QNA_UNIMED //Assume a Unidade de Medida do Protheus
						Else
							RecLock("QNA",.T.)
							Replace QNA->QNA_FILIAL With xFilial("QNA")
							Replace QNA->QNA_TIPOPE With "1"													
							Replace QNA->QNA_UNIMED With Padr(aDados[nPsUn][2],2) //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos... 																			
							Replace QNA->QNA_UNLGIX With aDados[nPsUn][2]
							MsUnLock()
							dbSelectarea("SAH")
							dbSetOrder(1)	  
							If !dbSeek(xFilial("SAH")+Padr(aDados[nPsUn][2],2)) //Caso nao exista a unidade de medida
								RecLock("SAH",.T.)
								Replace SAH->AH_FILIAL With xFilial("SAH")
								Replace SAH->AH_UNIMED With Padr(aDados[nPsUn][2],2) //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos...
								Replace SAH->AH_UMRES With "LOGIX" //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos...
								Replace SAH->AH_DESCPO With "UNIDADE LOGIX - QUALITY" //Deve-se revisar o cadastro de unidade de medida - Logix e no Cadastro de Produtos...
								MsUnLock()					
								GrvLgLogix(cProced,"0",STR0018+Alltrim(aDados[nPsUn][2])) //"Revise as descricoes do cadastro da Unidade de Medida. Codigo da Unidade de Medida: "							
							Endif
						EndIf	
					EndIf	
				Endif
				RestArea(aArea)
			Endif		
			If nPsIt > 0 .and. nPsLc > 0 .and. nPsUn > 0
				AADD(aIncons,{aDados[nPsIt,2],aDados[nPsLc,2],aDados[nPsUn,2]})
			Endif
								
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//Faco a verificacao de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//Faco a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					
					If !lRet
						cMensagem := STR0027 + STR0006 + " [" + cProced + "]." + STR0007 // Campos nao encontrados para a tabela SB1,campos obrigatorios nao informados na integracao vinda o ERP Logix."
						GrvLgLogix(cProced,"1",cMensagem+"Codigo - Almoxarifado - Fator de Conversao e/ou Unidade de Medida")
						lApgQNB := .F.													
					EndIf

					//Solicita o encerramento do procedimento

					If !objWS:setEncerraProcedimento(cProced)
						GrvLgLogix(cProced,"1",STR0019)//"Problemas com o encerramento do procedimento - Tabela de Produtos."													
						lApgQNB := .f.						
					EndIf


				Else
					GrvLgLogix(cProced,"1",STR0020) //"Problemas entre campos De / Para - Tabela de Produtos!"													
					lApgQNB := .F.													
				EndIf
			Else
				cMensagem := STR0021+cProced //"A tabela Item/Produto nao foi recebida pelo WebService de Integracao. Procedimento: "
				GrvLgLogix(cProced,"1",cMensagem)													
				lApgQNB := .F.																	
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0022)//"Nao foram informados todos os campos obrigatorios - produtos - para a integracao Logix - Quality."													
			lApgQNB := .F.														
		EndIf
	Else
		cMensagem := STR0023+Alltrim(cProced) //"Faltaram campos obrigatorios - produtos - para a integracao Quality x Logix. "
		GrvLgLogix(cProced,"1",cMensagem)													
		lApgQNB := .F.															
	EndIf
Else  	
	cMensagem := STR0024//"Numero do procedimento nao recebido na integracao - produtos"
	GrvLgLogix(cProced,"0",cMensagem)
EndIf
Return .T.


//---------------------------------------------------------------------------
// Programa..: GrvSB1
// Data......: 28/02/2007
// Autor.....: Marcelo Marques Couto
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela SB1
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLGrvSB1(cProced, cTipoPro, aTabela, aDados)

//Declaracao de variaveis
Local lRet             := .T.
Local nContador        := 0 //Contador
Local nPos             := 0 //Vari·vel de controle de busca no array
Local nPos2            := 0 //Vari·vel de controle de busca no array
Local aRotAuto         := {}
Local aErro            := {}
Local cErro            := ""
Local nOpc             := 3 //3 - Inclui registros no Bancos de Dados
							//4 - Altera o registro corrente
							//5 - Remove o registro corrente do Banco de Dados
Local Valor            := Nil

Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.
	
//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Caso seja alteracao / exclusao ou delecao deve-se trocar a filial para a que realizou o importe no protheus...
If nOpc == 4 .or. nOpc == 5
	aDados[1,2] := xFilial("SB1")
Endif	

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) = Upper(aTabela[4, nContador, 1])})

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		
		//Verifico o tipo de dado recebido e tento fazer a convers„o
		Do Case
			Case aTabela[4, nContador, 3] == "C"
				Valor := aDados[nPos, 2]
			Case aTabela[4, nContador, 3] == "N"
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
			Case aTabela[4, nContador, 3] == "D"
				Valor := CtoD(aDados[nPos, 2])
			Case aTabela[4, nContador, 3] == "L"
				Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
			OtherWise
				Valor := cValtoChar(aDados[nPos, 2])
		EndCase

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio
		If aTabela[4, nContador, 4] 
			If nOpc == 3 .or. nOpc == 7
				//O campo È obrigatÛrio retorno erro
				conout(STR0008+ "[" + aTabela[4, nContador, 1] + "]" + STR0009 + "[" + cProced + "]" + STR0010)
				lRet := .F.
			Endif	
		EndIf
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transaÁ„o
	Begin Transaction
		//Executa a rotina autom·tica
		MSExecAuto({|x,y| MATA010(x,y)}, aRotAuto, nOpc) 
		//Verifica se ocorreu erro na execuÁ„o da MsExecAuto
		If lMsErroAuto
            //Recupera os erros que ocorreram
			aErro := GetAutoGRLog()

		    //Trato o array com os erros numa vari·vel texto
		    For nContador := 1 To Len(aErro)
		    	//Concateno as vari·veis
		    	cErro += aErro[nContador] + Chr(13) + Chr(10)
		    Next nZ

			If Len(cErro) > 0 
				conout(cErro)			
			Endif			

			//Faz o RollBack
			DisarmTransaction()

			//Atribui que ocorreu erro
			lRet := .F.
			//Sai do bloco
			Break
		Else
			//GravaÁ„o ocorreu sem problemas, retorno "OK"
			lRet := .T.
		EndIf
	//Encerra a transaÁ„o
	End Transaction 

	If !lRet
		GrvLgLogix(cProced,"1",STR0025+cErro) //"Problemas na gravacao de produtos."												    
		lApgQNB := .f.		
	Endif	

    lEnvAdm := .T.
EndIf
Return lRet

//---------------------------------------------------------------------------
// Programa..: QLGXUsua
// Data......: 06/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que recebe
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXUsua()
Local cProced   := ""	//Vari·vel para controle do procedimento
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos

Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS

	
//Tabela de Usuarios
aCampos := {} //Limpa o array de campos
aAdd(aCampos, {"COD_EMPRESA", "QAA_FILIAL", "C", .F., .F., {}}) 	//QAA_FILIAL Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Str(NUM_MATRICULA)", "QAA_MAT", "C", .F., .F., {}})	//QAA_MAT Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Substr(NOM_COMPLETO,1,30)", "QAA_NOME", "C", .T., .F., {}})	//QAA_NOME Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Substr(NOM_FUNCIONARIO,1,15)", "QAA_APELID", "C", .F., .F., {}})	//QAA_APELID Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Str(COD_CARGO)", "QAA_CODFUN", "C", .F., .F., {}})	//QAA_CODFUN Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"DAT_ADMIS", "QAA_INICIO", "D", .T., .F., {}})		//QAA_INICIO Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"DAT_DEMIS", "QAA_FIM", "D", .F., .F., {}})
aAdd(aCampos, {"COD_USUARIO", "QAA_LOGIN", "C", .F., .F., {}})
// ALTERADO EM 07/09/2009 - CONSISTIR SE A ORIGEM DOS DADOS DO LOGIX SERA DO CADASTRO DE DEPARTAMENTOS OU DO CADASTRO DE CENTRO DE CUSTO
If cqDpLog == "1" //ALTERADO EM 07/09/2009 - Parametro que define a origem dos departamentos no LOGIX, sendo 1=DEPARTAMENTOS e 2=CENTRO DE CUSTO
	aAdd(aCampos, {"COD_UNI_FUNCIO", "QAA_CC", "C", .T., .F.,{}})		//QAA_CC Campo obrigatÛrio no PROTHEUS
Else
	aAdd(aCampos, {"COD_CENT_CUST", "QAA_CC", "C", .T., .F.,{}})		//QAA_CC Campo obrigatÛrio no PROTHEUS
EndIf	

//QAA_EMAIL È menor que E_MAIL
aAdd(aCampos, {"E_MAIL", "QAA_EMAIL", "C", .F., .F., {}})

aAdd(aCampos, {"NUM_TELEFONE", "QAA_FONE", "C", .F., .F., {}})

//QAA_FAX È menor de NUM_FAX
aAdd(aCampos, {"NUM_FAX", "QAA_FAX", "C", .F., .F., {}}) 
//Verificar como fazer pra em uma unica funÁ„o ler as duas tabelas
aAdd(aTabela, {"USUARIO/FUNCIONARIO", "QAA", "QLGrvQAA", aCampos}) 


//WSMETHOD getProcedimento WSSEND NULLPARAM WSRECEIVE cgetProcedimentoReturn
If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn
	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0028) //"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Usuarios."									 
			lApgQNB := .f.			
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				//Adiciono no array de dados os dados separados em campo e valor ainda em string
                   //	aAdd(aDados, {AllTrim(SubStr(cCampo, 1, 30)), AllTrim(SubStr(cCampo, 34, 255))})
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	
				Endif	
			Next
			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				aDados[Len(aDados),2] := cCampo
			Endif
			
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//Faco a verificacao de qual tabela foi recebida e encaminho para a funcao especifica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					If !lRet
						GrvLgLogix(cProced,"1",STR0029) //"Nao foi possivel a gravacao dos dados do usuario!"
						lApgQNB := .f.						
					EndIf

					//Solicita o encerramento do procedimento
					//WSMETHOD setEncerraProcedimento WSSEND cproced WSRECEIVE csetEncerraProcedimentoReturn
					If !objWS:setEncerraProcedimento(cProced)                                     
						GrvLgLogix(cProced,"1",STR0030) //"Problemas com o encerramento do procedimento - Tabela de Usuarios"
						lApgQNB := .f.						
					EndIf
				Else
					GrvLgLogix(cProced,"1",STR0031) //"Problemas com a tabela DE - PARA - Usuarios. Faltam informacoes de campos."
					lApgQNB := .f.					
				EndIf
			Else
				GrvLgLogix(cProced,"1",STR0031) //"Problemas com a tabela DE - PARA - Usuarios. Faltam informacoes de campos."
				lApgQNB := .f.					
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0032) //"Nao foram informados todos os campos obrigatorios - Tabela de Usuarios."													
			lApgQNB := .f.			
		EndIf
	Else
		GrvLgLogix(cProced,"1",STR0032) //"Nao foram informados todos os campos obrigatorios - Tabela de Usuarios."													 
		lApgQNB := .f.		
	EndIf
	
Else
	GrvLgLogix(cProced,"0",STR0033) //"Problemas com o numero do procedimento"
EndIf

Return .T.

//---------------------------------------------------------------------------
// Programa..: QLGrvQAA
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela QAA
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLGrvQAA(cProced, cTipoPro, aTabela, aDados)
	//DeclaraÁ„o de vari·veis
Local lRet			:= .T.
Local nContador		:= 0 //Contador
Local nPos          := 0 //Vari·vel de controle de busca no array
Local nPos2         := 0 //Vari·vel de controle de busca no array
Local aRotAuto    	:= {}
Local aErro			:= {}
Local cErro			:= ""
Local nOpc			:= 3 //3 - Inclui registros no Bancos de Dados, 4 - Altera o registro corrente, 5 - Remove o registro corrente do Banco de Dados
Local Valor			:= Nil                
Local cModoQAA		:= ""           
Local lGrvQAA      	:= .F.	
Local nPosNo		:= 0
Local lGrvLog		:= .T.
Local cMensa		:= ""
Local nPosCC        := 0 //ALTERADO EM 09/09/2009                                                                               
Local nPosCFun		:= 0
Local nPosObg		:= 0

Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.       

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("QAA")
	cModoQAA := SX2->X2_MODO
Endif

//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) $ Upper(aTabela[4, nContador, 1])})

	If nPos = 0
		nPos := aScan(aDados, {|x| Upper(SubStr(x[1],3,Len(aTabela[4,nContador,1]))) $ Upper(aTabela[4, nContador, 1])})
	Endif

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		
		//ALTERADO EM 09/09/2009 - Recupera a posicao do campo CENTRO DE CUSTO se o departamento vier da tabela CENTRO DE CUSTO no LOGIX          
		nPosCC := aScan(aTabela[4], {|x| Upper(x[1]) $ "COD_CENT_CUST"})
		
		If nPosCC <> nContador
			//ALTERADO EM 09/09/2009 - Se a variavel for menor ou igual a zero, significa que o departamento nao esta vindo do cadastro de CENTRO DE CUSTO no LOGIX
		
			//Verifico o tipo de dado recebido e tento fazer a convers„o
			Do Case
				Case aTabela[4, nContador, 3] == "C"
					Valor := aDados[nPos, 2]
				Case aTabela[4, nContador, 3] == "N"
					Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
				Case aTabela[4, nContador, 3] == "D"
					Valor := CtoD(aDados[nPos, 2])
				Case aTabela[4, nContador, 3] == "L"
					Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
				OtherWise
					Valor := cValtoChar(aDados[nPos, 2])
			EndCase
		Else
			//ALTERADO EM 09/09/2009 - Se a variavel for maior que zero, significa que o departamento esta vindo do cadastro de CENTRO DE CUSTO no LOGIX
			//Por este motivo convertemos o valor do logix de numerico para caracter	
			If ValType(aDados[nPos, 2]) == "N" 
				Valor := ALLTRIM(STR(aDados[nPos, 2]))		
			Else
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))			
			Endif	
		EndIf	

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio para inclusao/alteracao
		If aTabela[4, nContador, 4] 
			If nOpc ==3 .or. nOpc == 4
				If cqDpLog == "1"
					If !("NOM_COMPLETO" $ Alltrim(aTabela[4,nContador,1])) .or. ("COD_UNI_FUNCIO" $ Alltrim(aTabela[4,nContador,1])) .or. ("DAT_ADMIS"  $ Alltrim(aTabela[4,nContador,1])) //Caso venha do LOG2700
						//O campo e obrigatÛrio retorno erro
						GrvLgLogix(cProced,"1",STR0034)//"Nao foram informados todos os campos obrigatorios - Tabela de Usuarios - para integracao com Logix - Quality."
						lApgQNB := .f.
						lRet := .F.                              
					Endif                                                                                                                    
				Else
					nPosCFun := aScan(aDados, {|x| Upper(x[1]) = "COD_UNI_FUNCIO"}) 
					
					If nPosCFun > 0
						aDados[nPosCFun,1] := "COD_CENT_CUST"						
						
						nPosObg := aScan(aDados, {|x| Upper(x[1]) = Upper(aTabela[4,nContador,1])}) 						
						
						If nPosObg > 0 
						   If Empty(aDados[nPosObg,2])
							//O campo e obrigatÛrio retorno erro
							GrvLgLogix(cProced,"1",STR0034)//"Nao foram informados todos os campos obrigatorios - Tabela de Usuarios - para integracao com Logix - Quality."
							lApgQNB := .f.
							lRet := .F.                              
						   Endif
						Endif
					Endif
				Endif	
			Endif	
		EndIf
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transaÁ„o
	Begin Transaction
		//Verifica quantos itens existe
			
			DbSelectArea("QAA")
			QAA->(DbSetOrder(1))
			//Executa a verificaÁ„o de que tipo que È (insert, update ou delete)
			If nOpc == 4
				If Alltrim(cModoQAA) == "E"	
					If QAA->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif
				Else
					If QAA->(DbSeek(xFilial("QAA") + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif
				Endif	
				If lGrvQAA
					lGrvLog := .F.
					RecLock( "QAA", .F. ) 
					QAA->QAA_MAT		:= aDados[2,2]                
					QAA->QAA_NOME		:= aDados[4,2]                       
					QAA->QAA_APELID		:= Substr(aDados[3,2],1,15)
					QAA->QAA_CC		    := aDados[5,2]                       
					QAA->QAA_CODFUN	    := aDados[6,2]                       
					QAA->QAA_INICIO		:= CTOD(aDados[7,2])
					QAA->QAA_FIM		:= CTOD(aDados[8,2])                       
					If !Empty(aDados[8,2]) .AND. (Upper(aDados[8,2]) <> "NULL") //Caso esteja preenchido gravar o status como inativo...
						QAA->QAA_STATUS	:= "2"						
					Endif
					QAA->QAA_EMAIL		:= aDados[9,2]                      
					QAA->QAA_FONE		:= aDados[10,2]                      
					QAA->QAA_FAX		:= aDados[11,2]                 
					MsUnlock()
				Else
					cMensa := STR0012 //"Registro nao encontrado na tabela de Usuarios - QAA."
					GrvLgLogix(cProced,"0",STR0012+" Matricula: "+Alltrim(aDados[2,2]))									
				Endif
			Elseif  nOpc == 5
				If Alltrim(cModoQAA) == "E"	
					If QAA->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif	
				Else
					If QAA->(DbSeek(xFilial("QAA") + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif	
				Endif	
				lGrvLog := .F.
				If lGrvQAA
					RecLock( "QAA", .F. ) 
					dbDelete()
					MsUnlock()
				Endif	
			Else
				lGrvLog := .F.
				If Alltrim(cModoQAA) == "E"	
					If !QAA->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif					
				Else
					If !QAA->(DbSeek(xFilial("QAA") + Padr(aDados[2,2],nTUsuo)))
						lGrvQAA := .T.
					Endif
				Endif	
				
				If lGrvQAA
					RecLock( "QAA", .T. )
					If Alltrim(cModoQAA) == "E"
						QAA->QAA_FILIAL		:= aDados[1,2]                
					Else
						QAA->QAA_FILIAL		:= xFilial("QAA")
					Endif
	
					QAA->QAA_TPUSR		:= "1"                
					QAA->QAA_MAT		:= aDados[2,2]                
					QAA->QAA_NOME		:= aDados[4,2]                       
					QAA->QAA_APELID		:= aDados[3,2]
					QAA->QAA_CC			:= aDados[5,2]                       
					QAA->QAA_CODFUN		:= aDados[6,2]                       
					QAA->QAA_INICIO		:= CTOD(aDados[7,2])
					QAA->QAA_FIM		:= CTOD(aDados[8,2])                        

					If !Empty(aDados[8,2]) .AND. (Upper(aDados[8,2]) <> "NULL") //Caso esteja preenchido gravar o status como inativo...
						QAA->QAA_STATUS	:= "2"						
					Endif

					QAA->QAA_EMAIL		:= aDados[9,2]                      
	
					If !Empty(aDados[9,2]) .and. (Upper(aDados[9,2]) <> "NULL") // E-mail
						QAA->QAA_RECMAI := "1"                      						
						QAA->QAA_TPMAIL	 := "1"                      
					Else
						QAA->QAA_RECMAI := "2"                      											
					Endif	
					QAA->QAA_TPWORD   := "3"
					QAA->QAA_FONE	  := aDados[10,2]                      
					QAA->QAA_FAX	  := aDados[11,2]                      
					MsUnlock()      
				Endif
			Endif
	//Encerra a transaÁ„o
	End Transaction 
Else
	GrvLgLogix(cProced,"1",STR0034) //"Problemas com os dados vindos do Logix. Falta de campos obrigatorios e/ou nao preenchimento de campos - tabela de usuarios."									
	lApgQNB := .f.
EndIf

Return lRet

//---------------------------------------------------------------------------
// Programa..: QLGXCarg
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: Gravacao dos Cargos no Protheus Logix...
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXCarg()

Local cProced   := ""	//Vari·vel para controle do procedimento
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos
Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS

//Tabela de Produtos
aCampos := {} //Limpa o array de campos
aAdd(aCampos, {"COD_EMPRESA", "QAC_FILIAL", "C", .F., .F., {}}) 	//QAC_FILIAL Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Str(COD_CARGO)", "QAC_FUNCAO", "C", .F., .F., {}})	//QAC_FUNCAO Campo obrigatÛrio no PROTHEUS 	
aAdd(aCampos, {"DEN_CARGO", "QAC_DESC", "C", .F., .F., {}})			//QAC_DESC Campo obrigatÛrio no PROTHEUS
aAdd(aTabela, {"CARGO", "QAC", "QLGrvQAC", aCampos})

//Recupera o cÛdigo do procedimento
If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn
	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0035)//"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Cargos"									
			lApgQNB := .f.			
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				//Adiciono no array de dados os dados separados em campo e valor ainda em string
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	
				Endif	
			Next
			
			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				aDados[Len(aDados),2] := cCampo
			Endif
			
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//Faco a verificacao de qual tabela foi recebida e encaminho para a funÁ„o especifica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					
					If !lRet
						cMensagem := STR0036 + Alltrim(cProced) //"Campos nao encontrados para a manipulacao da Tabela de Cargos "
						GrvLgLogix(cProced,"1",cMensagem)
						lApgQNB := .f.						
					EndIf

					If !objWS:setEncerraProcedimento(cProced)
						GrvLgLogix(cProced,"1",STR0037) //"Problemas com o encerramento do procedimento - Tabela de Cargos."													
						lApgQNB := .f.						
					EndIf
				Else
					GrvLgLogix(cProced,"1",STR0038) //"Problemas entre campos De / Para - Tabela de Cargos!"													
					lApgQNB := .f.					
				EndIf
			Else
				cMensagem := STR0039 + cProced //"A tabela Cargos nao foi recebida pelo WebService de Integracao. Procedimento: "
				GrvLgLogix(cProced,"1",cMensagem)													
				lApgQNB := .f.				
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0040) //"Nao foram informados todos os campos no Logix - Tabela de Cargos - necessarios para a integracao."													
			lApgQNB := .f.			
		EndIf
	Else
		cMensagem := STR0041+Alltrim(cProced) //"Faltaram campos obrigatorios - Cargos - para a integracao Quality x Logix. "
		GrvLgLogix(cProced,"1",cMensagem)													
		lApgQNB := .f.		
	EndIf
Else
	cMensagem := STR0042 //"Numero do procedimento nao recebido na integracao - Cargos."
	GrvLgLogix(cProced,"0",cMensagem)
EndIf

return .T.


//---------------------------------------------------------------------------
// Programa..: QLGrvQAC
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela QAC
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLGrvQAC(cProced, cTipoPro, aTabela, aDados)
//DeclaraÁ„o de vari·veis
Local lRet             := .T.
Local nContador        := 0 //Contador
Local nPos             := 0 //Vari·vel de controle de busca no array
Local nPos2            := 0 //Vari·vel de controle de busca no array
Local aRotAuto         := {}
Local aErro            := {}
Local cErro            := ""
Local nOpc             := 3 //3 - Inclui registros no Bancos de Dados
							//4 - Altera o registro corrente
							//5 - Remove o registro corrente do Banco de Dados
Local Valor            := Nil
//Private lMsHelpAuto    := .T. // se .t. direciona as mensagens de help para o arq. de log
Local cModoQAC 		   := "" 
Local lGraQAC          := .F.
Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.


dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("QAC")
	cModoQAC := SX2->X2_MODO
Endif
	
//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) = Upper(aTabela[4, nContador, 1])})

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		
		//Verifico o tipo de dado recebido e tento fazer a convers„o
		Do Case
			Case aTabela[4, nContador, 3] == "C"
				Valor := aDados[nPos, 2]
			Case aTabela[4, nContador, 3] == "N"
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
			Case aTabela[4, nContador, 3] == "D"
				Valor := CtoD(aDados[nPos, 2])
			Case aTabela[4, nContador, 3] == "L"
				Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
			OtherWise
				Valor := cValtoChar(aDados[nPos, 2])
		EndCase

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio
		If aTabela[4, nContador, 4]
			If  nOpc ==  3 .or. nOpc == 4
				//O campo È obrigatÛrio retorno erro
				conout(STR0008 + " [" + aTabela[4, nContador, 1] + "]" + STR0009 + " [" + cProced + "]" + STR0010 )
				lRet := .F.
			Endif
		EndIf                                                                                                                                                                  
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transaÁ„o
	Begin Transaction
	//Verifica quantos itens existe
	DbSelectArea("QAC")
	QAC->(DbSetOrder(1))
	//Executa a verificaÁ„o de que tipo que È (insert, update ou delete)
	If nOpc == 4
		If Alltrim(cModoQAC) == "E"	
			If QAC->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTCarg)))//QAC_FUNCAO))               
				lGraQAC := .T.
			Endif
		Else
			If QAC->(DbSeek(xFilial("QAC") + Padr(aDados[2,2],nTCarg)))//QAC_FUNCAO))
				lGraQAC := .T.
			Endif
		Endif	

		If lGraQAC
			RecLock( "QAC", .F. )                
			QAC->QAC_FUNCAO		:= aDados[2,2]                       
			QAC->QAC_DESC		:= aDados[3,2]                
			MsUnlock()
		Else              
			RecLock( "QAC", .T. )                
			QAC->QAC_FUNCAO		:= aDados[2,2]                       
			QAC->QAC_DESC		:= aDados[3,2]                
			MsUnlock()
		Endif	                    
		
	Elseif  nOpc == 5
		If Alltrim(cModoQAC) == "E"	
			QAC->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTCarg)))
		Else
			QAC->(DbSeek(xFilial("QAC") + Padr(aDados[2,2],nTCarg)))
		Endif	
		RecLock( "QAC", .F. ) 
		dbDelete()
		MsUnlock()
	Else
		If QAC->(!DbSeek(xFilial("QAC") + Padr(aDados[2,2],nTCarg)))
			RecLock( "QAC", .T. )
			If Alltrim(cModoQAC) == "E"
				QAC->QAC_FILIAL		:= aDados[1,2]                
			Else
				QAC->QAC_FILIAL		:= xFilial("QAC")
			Endif	
			QAC->QAC_FUNCAO		:= aDados[2,2]                       
			QAC->QAC_DESC		:= aDados[3,2]                
			MsUnlock()
		Else
			GrvLgLogix(cProced,"0",STR0043+" Codigo: "+aDados[2,2]) //"Cargo ja existente no Protheus."		
			lApgQNB := .t.			
		Endif
	Endif
//Encerra a transaÁ„o
	End Transaction 
EndIf
Return lRet

//---------------------------------------------------------------------------
// Programa..: QLGXClie
// Data......: 06/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: Gravacao de clientes...
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXClie()
Local cProced   := ""	//Vari·vel para controle do procedimento
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos
Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS


//Montagem do array de parse
//Tabela de Produtos

aCampos := {} //Limpa o array de campos
aAdd(aCampos, {"Substr(PKCOD_CLIENTE,1,nTCliet)", "A1_COD", "C", .F., .F., {}}) //A1_COD Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"NOM_CLIENTE", "A1_NOME", "C", .T., .F., {}})			//A1_NOME Campo obrigatÛrio no PROTHEUS
//Verificar o campo A1_pessoa
aAdd(aCampos, {"Substr(NOM_CLIENTE,1,20)", "A1_NREDUZ", "C", .F., .F.,{}})//A1_NREDUZ Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"END_CLIENTE", "A1_END", "C", .F., .F., {}}) 
aAdd(aCampos, {"DEN_CIDADE", "A1_MUN", "C", .T., .F., {}})		//A1_MUN Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"COD_UNI_FEDER", "A1_EST", "C", .T., .F., {}})	//A1_EST Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"DEN_BAIRRO", "A1_BAIRRO", "C", .F., .F., {}})
aAdd(aCampos, {"COD_CEP", "A1_CEP", "C", .F., .F., {}})
aAdd(aCampos, {"NUM_TELEFONE", "A1_TEL", "C", .F., .F., {}}) 
aAdd(aCampos, {"Substr(NUM_TELEX,1,10)", "A1_TELEX", "C", .F., .F., {}}) 
aAdd(aCampos, {"NUM_FAX", "A1_FAX", "C", .F., .F., {}}) 
aAdd(aCampos, {"Substr(NOM_CONTATO,1,15)", "A1_CONTATO", "C", .F., .F., {}}) 
aAdd(aCampos, {"Substr(NUM_CGC_CPF,1,14)", "A1_CGC", "C", .F., .F., {}}) 
aAdd(aCampos, {"INS_ESTADUAL", "A1_INSCR", "C", .F., .F., {}}) 
aAdd(aCampos, {"INS_MUNICIPAL", "A1_INSCRM", "C", .F., .F., {}}) 
aAdd(aCampos, {"ENDERECO_WEB", "A1_HPAGE", "C", .F., .F., {}}) 
aAdd(aTabela, {"CLIENTES", "SA1", "QLGrvSA1", aCampos})

//Recupera o cÛdigo do procedimento
//WSMETHOD getProcedimento WSSEND NULLPARAM WSRECEIVE cgetProcedimentoReturn
If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn
	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0044) //"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Clientes."									
			lApgQNB := .f.			
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				//Adiciono no array de dados os dados separados em campo e valor ainda em string
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	
				Endif	
			Next
			
			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				aDados[Len(aDados),2] := cCampo
			Endif
			
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					
					If !lRet
						GrvLgLogix(cProced,"1",STR0045) //"Nao foi possivel a manipulacao (gravacao / alteracao ou exclusao) dos dados do cliente!"
						lApgQNB := .f.						
					EndIf
				Else
					GrvLgLogix(cProced,"1",STR0046) //"Problemas entre campos De / Para - Tabela de Clientes!"													
					lApgQNB := .f.					
				EndIf

				If !objWS:setEncerraProcedimento(cProced)
					GrvLgLogix(cProced,"1",STR0047) //"Nao foi possivel a gravacao dos dados do cliente!"				
					lApgQNB := .f.					
				Endif
			Else
				GrvLgLogix(cProced,"1",STR0048) //"Problemas entre campos De / Para - Tabela de Clientes!"
				lApgQNB := .f.				
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0049) //"Nao foram informados todos os campos obrigatorios - Clientes - para a integracao Logix - Quality."													
			lApgQNB := .f.			
		EndIf
	Else
		cMensagem := STR0050 + Alltrim(cProced) //"Faltaram campos obrigatorios - Clientes - para a integracao Quality x Logix. "
		GrvLgLogix(cProced,"1",cMensagem)													
		lApgQNB := .f.		
	EndIf
Else
	cMensagem := STR0051 //"Numero do procedimento nao recebido na integracao - Tabela de Clientes."
	GrvLgLogix(cProced,"0",cMensagem)
EndIf
Return .T.


//---------------------------------------------------------------------------
// Programa..: GrvSA1
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela QAA
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLGrvSA1(cProced, cTipoPro, aTabela, aDados)
//DeclaraÁ„o de vari·veis
Local lRet             := .T.
Local nContador        := 0 //Contador
Local nPos             := 0 //Vari·vel de controle de busca no array
Local nPos2            := 0 //Vari·vel de controle de busca no array
Local aRotAuto         := {}
Local aErro            := {}
Local cErro            := ""
Local nOpc             := 3 //3 - Inclui registros no Bancos de Dados, 4 - Altera o registro corrente, 5 - Remove o registro corrente do Banco de Dados
Local Valor            := Nil
Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.

//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) $ Upper(aTabela[4, nContador, 1])})

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		//Verifico o tipo de dado recebido e tento fazer a convers„o
		Do Case
			Case aTabela[4, nContador, 3] == "C"
				Valor := aDados[nPos, 2]
			Case aTabela[4, nContador, 3] == "N"
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
			Case aTabela[4, nContador, 3] == "D"
				Valor := CtoD(aDados[nPos, 2])
			Case aTabela[4, nContador, 3] == "L"
				Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
			OtherWise
				Valor := cValtoChar(aDados[nPos, 2])
		EndCase

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio
		If aTabela[4, nContador, 4] 
			If nOpc == 3 .or. nOpc == 4
				//O campo È obrigatÛrio retorno erro
				conout(STR0008 + " [" + aTabela[4, nContador, 1] + "] "+ STR0009 + "[" + cProced + "]" + STR0010  )
				lRet := .F.
			Endif
		EndIf
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transaÁ„o
	Begin Transaction
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		//Executa a verificacao de que tipo que e (insert, update ou delete).
		
		//ATENCAO:
		//Sempre a loja do cliente sera 00 devido a falta desta informacao no ERP Logix
		
		If nOpc == 4
			If SA1->(DbSeek(xFilial("SA1") + Padr(aDados[1,2],nTCliet)))
				RecLock( "SA1", .F. )                
				SA1->A1_LOJA		:= "00"
				SA1->A1_NOME		:= aDados[2,2]                       
				SA1->A1_PESSOA		:= "F"
				SA1->A1_NREDUZ		:= SubStr(aDados[2,2],1,20)
				SA1->A1_END			:= aDados[3,2]                       
				SA1->A1_TIPO		:= "F"
				SA1->A1_MUN			:= aDados[4,2]                       
				SA1->A1_EST			:= aDados[5,2]                      
				SA1->A1_BAIRRO		:= aDados[6,2]                      
				SA1->A1_CEP			:= aDados[7,2]                  
				SA1->A1_TEL			:= aDados[8,2]                  
				SA1->A1_TELEX		:= aDados[9,2]                  
				SA1->A1_FAX			:= aDados[10,2]                  
				SA1->A1_CONTATO		:= aDados[11,2]                  
				SA1->A1_CGC			:= aDados[12,2]                  
				SA1->A1_INSCR		:= aDados[13,2]                        
				SA1->A1_INSCRM		:= aDados[14,2]                        
				SA1->A1_HPAGE		:= aDados[15,2]                  
				MsUnlock()
			Else
				GrvLgLogix(cProced,"0",STR0052) //"Nao foi encontrado o codigo de cliente para alteracao."
			Endif
		Elseif  nOpc == 5
			If SA1->(DbSeek(xFilial("SA1") + Padr(aDados[1,2],nTCliet)))
				RecLock( "SA1", .F. ) 
				dbDelete()
				MsUnlock()
			Else
				cMensagem := STR0014 //CLIENTE NAO ENCONTRADO
				GrvLgLogix(cProced,"0",STR0052) //"Nao foi encontrado o codigo de cliente para alteracao."
			Endif						
		Else
			If !SA1->(DbSeek(xFilial("SA1") + Padr(aDados[1,2],nTCliet)))
				RecLock( "SA1", .T. )
				SA1->A1_FILIAL		:= xFilial("SA1")                
				SA1->A1_COD			:= aDados[1,2]                
				SA1->A1_LOJA		:= "00"
				SA1->A1_NOME		:= aDados[2,2]                       
				SA1->A1_PESSOA		:= "F"
				SA1->A1_NREDUZ		:= SubStr(aDados[2,2],1,20)
				SA1->A1_END			:= aDados[3,2]                       
				SA1->A1_TIPO		:= "F"
				SA1->A1_MUN			:= aDados[4,2]                       
				SA1->A1_EST			:= aDados[5,2]                      
				SA1->A1_BAIRRO		:= aDados[6,2]                      
				SA1->A1_CEP			:= aDados[7,2]                  
				SA1->A1_TEL			:= aDados[8,2]                  
				SA1->A1_TELEX		:= aDados[9,2]                  
				SA1->A1_FAX			:= aDados[10,2]                  
				SA1->A1_CONTATO		:= aDados[11,2]                  
				SA1->A1_CGC			:= aDados[12,2]                  
				SA1->A1_INSCR		:= aDados[13,2]                        
				SA1->A1_INSCRM		:= aDados[14,2]                        
				SA1->A1_HPAGE		:= aDados[15,2]                        
				MsUnlock()
			Endif	
		Endif
	//Encerra a transaÁ„o
	End Transaction 
EndIf
Return lRet

//---------------------------------------------------------------------------
// Programa..: QLGXForn()
// Data......: 06/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: Grava Fornecedor...
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXForn()
Local cProced   := ""	//Vari·vel para controle do procedimento
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos
Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS

//Tabela de Fornecedores
aCampos := {} //Limpa o array de campos
aAdd(aCampos, {"SubStr(PKCOD_FORNECEDOR,1,nTFornet)", "A2_COD", "C", .F., .F., {}}) 	//A2_COD Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"RAZ_SOCIAL", "A2_NOME", "C", .F., .F., {}})					//A2_NOME Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"RAZ_SOCIAL_REDUZ", "A2_NREDUZ", "C", .T., .F., {}})			//A2_NREDUZ Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"END_FORNEC", "A2_END", "C", .F., .F.,{}})	 				//A2_END Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"DEN_BAIRRO", "A2_BAIRRO", "C", .F., .F., {}})
aAdd(aCampos, {"DEN_CIDADE", "A2_MUN", "C", .T., .F., {}})					//A2_MUN Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"COD_CEP", "A2_CEP", "C", .F., .F., {}})					
aAdd(aCampos, {"IES_FIS_JURIDICA", "A2_TIPO", "C", .F., .F., {}})			//A2_TIPO Campo obrigatÛrio no PROTHEUS
aAdd(aCampos, {"Substr(NUM_CGC_CPF,1,14)", "A2_CGC", "C", .F., .F., {}})
aAdd(aCampos, {"NUM_TELEFONE", "A2_TEL", "C", .F., .F., {}})
aAdd(aCampos, {"NUM_FAX", "A2_FAX", "C", .F., .F., {}})
aAdd(aCampos, {"SubStr(NOM_CONTATO,1,15)", "A2_CONTATO", "C", .F., .F., {}})
aAdd(aCampos, {"SubStr(E_MAIL,1,30)", "A2_EMAIL", "C", .F., .F., {}})
aAdd(aCampos, {"ENDERECO_WEB", "A2_HPAGE", "C", .F., .F., {}}) 
aAdd(aCampos, {"COD_UNI_FEDER", "A2_EST", "C", .F., .F., {}})
aAdd(aTabela, {"FORNECEDOR", "SA2", "QLXGrvSA2", aCampos})

//Recupera o cÛdigo do procedimento
//WSMETHOD getProcedimento WSSEND NULLPARAM WSRECEIVE cgetProcedimentoReturn
If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn

	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0053) //"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Fornecedores"									
			lApgQNB := .f.
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	
				Endif	
			Next
			
			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				aDados[Len(aDados),2] := cCampo
			Endif
			
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					
					If !lRet
						cMensagem := STR0006 + "[" + cProced + "]." + STR0015 //Campos nao encontrados para a tabela Fornecedores/SA2, campos obrigatorios nao passados e/ou problemas de Rollback." 
						GrvLgLogix(cProced,"1",cMensagem)
						lApgQNB := .f.
					EndIf

					If !objWS:setEncerraProcedimento(cProced)
						GrvLgLogix(cProced,"1",STR0054) //"Problemas com a finalizacao do procedimento - Tabela de Fornecedores."
						lApgQNB := .f.
					EndIf
				Else
					cMensagem := STR0055 + cProced //"A tabela fornecedor nao foi recebida pelo WebService de Integracao. Procedimento: "
					GrvLgLogix(cProced,"1",cMensagem)													
					lApgQNB := .f.
				EndIf
			Else
				cMensagem := STR0055+cProced //"A tabela fornecedor nao foi recebida pelo WebService de Integracao. Procedimento: "
				GrvLgLogix(cProced,"1",cMensagem)													
				lApgQNB := .f.
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0056) //"Nao foram informados todos os campos obrigatorios  - Fornecedores - para a integracao Logix - Quality."													
			lApgQNB := .f.
		EndIf
	Else
		cMensagem := STR0057+Alltrim(cProced) //"Faltaram campos obrigatorios - Fornecedores - para a integracao Quality x Logix. "
		GrvLgLogix(cProced,"1",cMensagem)													
		lApgQNB := .f.		
	EndIf
Else
	cMensagem := STR0058//"Numero do procedimento nao recebido na integracao - Tabela de Fornecedores"
	GrvLgLogix(cProced,"0",cMensagem)
EndIf

Return .T.

//---------------------------------------------------------------------------
// Programa..: GrvSA2
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela QAA
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLXGrvSA2(cProced, cTipoPro, aTabela, aDados)
//DeclaraÁ„o de vari·veis
Local lRet             := .T.
Local nContador        := 0 //Contador
Local nPos             := 0 //Vari·vel de controle de busca no array
Local nPos2            := 0 //Vari·vel de controle de busca no array
Local aRotAuto         := {}
Local aErro            := {}
Local cErro            := ""
Local nOpc             := 3 //3 - Inclui registros no Bancos de Dados, 4 - Altera o registro corrente, 5 - Remove o registro corrente do Banco de Dados
Local Valor            := Nil

Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.

//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) = Upper(aTabela[4, nContador, 1])})

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		
		//Verifico o tipo de dado recebido e tento fazer a convers„o
		Do Case
			Case aTabela[4, nContador, 3] == "C"
				Valor := aDados[nPos, 2]
			Case aTabela[4, nContador, 3] == "N"
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
			Case aTabela[4, nContador, 3] == "D"
				Valor := CtoD(aDados[nPos, 2])
			Case aTabela[4, nContador, 3] == "L"
				Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
			OtherWise
				Valor := cValtoChar(aDados[nPos, 2])
		EndCase

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio
		If aTabela[4, nContador, 4] 
			If nOpc == 3 .or. nOpc == 4 
				//O campo È obrigatÛrio retorno erro
				conout(STR0008 + " [" + aTabela[4, nContador, 1] + "]" + STR0009 + " [" + cProced + "]" + STR0010 )
				lRet := .F.
			Endif	
		EndIf
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transaÁ„o
	Begin Transaction
		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))
		//Executa a verificaÁ„o de que tipo que È (insert, update ou delete)      
		//A loja do fornecedor devera sempre ser igual a 00, pois, nao existe no ERP Logix
		If nOpc == 4
			If SA2->(DbSeek(xFilial("SA2") + Padr(aDados[1,2],nTFornet))) 
				RecLock( "SA2", .F. )                
				SA2->A2_LOJA		:= "00"
				SA2->A2_NOME		:= aDados[2,2]                       
				SA2->A2_NREDUZ		:= aDados[3,2]                       
				SA2->A2_END			:= aDados[4,2]                       
				SA2->A2_BAIRRO		:= aDados[5,2]                      
				SA2->A2_MUN			:= aDados[6,2]                      
				SA2->A2_EST			:= aDados[15,2] 
				SA2->A2_CEP			:= aDados[7,2]                  
				SA2->A2_TIPO		:= aDados[8,2]                  
				SA2->A2_CGC			:= aDados[9,2]                  
				SA2->A2_TEL			:= aDados[10,2]                  
				SA2->A2_FAX			:= aDados[11,2]                 
				SA2->A2_CONTATO		:= aDados[12,2]                  
				SA2->A2_EMAIL		:= aDados[13,2]                 
//				SA2->A2_BANCO		:= aDados[13,2]          
//				SA2->A2_AGENCIA	:= aDados[14,2]                 
//				SA2->A2_NUMCON	:= aDados[15,2]                  
//				SA2->A2_TRANSP   := aDados[16,2]                  
//				SA2->A2_TIPORUR  := aDados[17,2] 
//				SA2->A2_PAIS		   := aDados[18,2]
//				SA2->A2_CONTCOM	:= aDados[12,2]                   
//				SA2->A2_INSCR		:= aDados[12,2]                  
//				SA2->A2_INSCRM		:= aDados[13,2]                        */
				MsUnlock()
			Else
				cMensagem := STR0016
				GrvLgLogix(cProced,"0",STR0059+cMensagem) //"Alteracao: "
			Endif
		Elseif  nOpc == 5
			If SA2->(DbSeek(xFilial("SA2") + Padr(aDados[1,2],nTFornet)))
				RecLock( "SA2", .F. ) 
				dbDelete()
				MsUnlock()
			Else
				cMensagem := STR0016
				GrvLgLogix(cProced,"0",STR0060+cMensagem) //"Delecao: "
			Endif	
		Else
			If !SA2->(DbSeek(xFilial("SA2") + Padr(aDados[1,2],nTFornet)))
				RecLock( "SA2", .T. )
				SA2->A2_FILIAL	    := xFilial("SA2")
				SA2->A2_COD			:= aDados[1,2]
				SA2->A2_LOJA		:= "00"
				SA2->A2_NOME		:= aDados[2,2]                       
				SA2->A2_NREDUZ	    := aDados[3,2]                       
				SA2->A2_END			:= aDados[4,2]                       
				SA2->A2_BAIRRO		:= aDados[5,2]                      
				SA2->A2_MUN			:= aDados[6,2]                      
				SA2->A2_EST			:= aDados[15,2] //"SC"
				SA2->A2_CEP			:= aDados[7,2]                  
				SA2->A2_TIPO		:= aDados[8,2]                  
				SA2->A2_CGC			:= aDados[9,2]                  
				SA2->A2_TEL			:= aDados[10,2]                  
				SA2->A2_FAX			:= aDados[11,2]                 
				SA2->A2_CONTATO	    := aDados[12,2]                  
				SA2->A2_EMAIL		:= aDados[13,2]                 
				MsUnlock()
			Endif
		Endif
	//Encerra a transaÁ„o
	End Transaction 
EndIf
Return lRet

//---------------------------------------------------------------------------
// Programa..: QLGXDeto
// Data......: 06/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: Realiza gravacao de Departamento
// Entrada...: -
// SaÌda.....: .T. -> Executou a rotina sem problemas
//             .F. -> Ocorreu algum erro na execuÁ„o
//---------------------------------------------------------------------------
Function QLGXDeto()
Local cProced   := ""	//Vari·vel para controle do procedimento
Local cIntegr	:= "QUALITY-PROTHEUS" //Vari·vel para controle do tipo de intregraÁ„o
Local nQtdProc  := 0	//Vari·vel para controle da quantidade de itens do procedimento
Local nContIte  := 0	//Contador
Local cTipProc  := ""	//Vari·vel para controle do tipo de procedimento
Local cCampo    := ""	//Vari·vel para controle do campo/valor recebido
Local cTabSel   := ""	//Vari·vel para controle da tabela recebida no procedimento
Local cNomeFun  := ""	//Vari·vel para montagem din‚mica da funÁ„o de processamento
Local lRet      := .F.	//Vari·vel de controle de execuÁ„o da funÁ„o din‚mica
Local nIndArDa  := 0	//Vari·vel de controle de busca no array de dados
Local nIndArTa  := 0	//Vari·vel de controle de busca no array de tabelas
Local aCampos   := {}	//Array auxiliar para inclus„o de campos para o "de" / "para"
Local aValores  := {}	//Array auxiliar para os valores "De" / "Para" de campos especÌficos
Private aDados  := {}	//Array para guardar os campos e valores
Private aTabela := {}	//Array para guardar o "de" / "para" das tabelas, campos e funÁıes
						//aTabelas[X,1] -> Nome da tabela no LOGIX
						//aTabelas[X,2] -> Nome da tabela no PROTHEUS
						//aTabelas[X,3] -> Nome da funÁ„o que receber· o array com os dados a serem gravados
						//aTabelas[X,4] -> Array com o "De"/"Para" dos campos
						//aTabelas[X,4,1] -> Nome do campo no LOGIX
						//aTabelas[X,4,2] -> Nome do campo no PROTHEUS
						//aTabelas[X,4,3] -> TIPO do campo no PROTHEUS
						//aTabelas[X,4,4] -> Se o campo È obrigatÛtio no PROTHEUS
						//aTabelas[X,4,5] -> Se existe grupos de valores "De"/"Para"
						//aTabelas[X,4,6] -> Array com o "De"/"Para" dos valores
						//aTabelas[X,4,6,1] -> Valor no LOGIX
						//aTabelas[X,4,6,2] -> Valor correspondente no PROTHEUS


//Montagem do array de parse
//Tabela de Produtos
aCampos := {} //Limpa o array de campos
If cqDpLog == "1" // ALTERADO EM 07/09/2009 - A ORIGEM DOS DADOS NO LOGIX SERA DO CADASTRO DE DEPARTAMENTOS
  
	aAdd(aCampos, {"COD_EMPRESA", "QAD_FILIAL", "C", .F., .F., {}}) 	//QAD_FILIAL Campo obrigatÛrio no PROTHEUS
	aAdd(aCampos, {"COD_UNI_FUNCIO", "QAD_CUSTO", "C", .F., .F., {}})	//QAD_CUSTO Campo obrigatÛrio no PROTHEUS
	aAdd(aCampos, {"DEN_UNI_FUNCIO", "QAD_DESC", "C", .F., .F., {}})	//QAD_DESC Campo obrigatÛrio no PROTHEUS
	aAdd(aTabela, {"UNIDADE_FUNCIONAL", "QAD", "QLXGrvQAD", aCampos})

Else // ALTERADO EM 07/09/2009 - A ORIGEM DOS DADOS NO LOGIX SERA DO CADASTRO DE CENTRO DE CUSTO
	
	aAdd(aCampos, {"COD_EMPRESA"  , "QAD_FILIAL", "C", .F., .F., {}}) 	//QAD_FILIAL Campo obrigatÛrio no PROTHEUS
	aAdd(aCampos, {"COD_CENT_CUST", "QAD_CUSTO", "C", .F., .F., {}})	//QAD_CUSTO Campo obrigatÛrio no PROTHEUS
	aAdd(aCampos, {"NOM_CENT_CUST", "QAD_DESC", "C", .F., .F., {}})	//QAD_DESC Campo obrigatÛrio no PROTHEUS
	aAdd(aCampos, {"SIT_UNI_FUNCIO", "QAD_STATUS", "C", .F., .F., {}})	//QAD_STATUS Campo obrigatÛrio no PROTHEUS
	aAdd(aTabela, {"UNIDADE_FUNCIONAL", "QAD", "QLXGrvQAD", aCampos})
EndIf	

//Recupera o cÛdigo do procedimento
//WSMETHOD getProcedimento WSSEND NULLPARAM WSRECEIVE cgetProcedimentoReturn
If objWS:getProcedimento(cIntegr)
	cProced := objWS:cgetProcedimentoReturn
	//Recupera a quantidade de procedimentos
	//WSMETHOD getQtdProcedimento WSSEND cproced WSRECEIVE cgetQtdProcedimentoReturn
	If objWS:getQtdProcedimento(cProced)
		nQtdProc := Val(objWS:cgetQtdProcedimentoReturn)
		//Recupera o tipo do procedimento
		//WSMETHOD getTipoProcedimento WSSEND cproced WSRECEIVE cgetTipoProcedimentoReturn
		If objWS:getTipoProcedimento(cProced)
			cTipProc := AllTrim(objWS:cgetTipoProcedimentoReturn)
		Else
			GrvLgLogix(cProced,"1",STR0061) //"Nao informado o tipo de Procedimento. Inclusao / Alteracao / Exclusao - Tabela de Departamentos."									
			lApgQNB := .f.			
		EndIf

		//Recupera todos os campos do procedimento
		//WSMETHOD getTodosCampos WSSEND cproced WSRECEIVE cgetTodosCamposReturn
		If objWS:getTodosCampos(cProced)
			//Quebra o string recebido seguindo o layout definido para campo+valor
			cCampo := ""
			cCampo := objWS:cgetTodosCamposReturn
			For nContIte := 1 to nQtdProc
				//Adiciono no array de dados os dados separados em campo e valor ainda em string
				If At("===",cCampo) > 0
					aAdd(aDados, {AllTrim(SubStr(cCampo, 1, (At("===",cCampo)-1)))})
					cCampo := SubStr(cCampo,At("===",cCampo)+3,Len(cCampo))
					aAdd(aDados[nContIte],AllTrim(SubStr(cCampo, 1, (At(":::",cCampo)-1))))  
					If At(":::",cCampo) > 0
						cCampo := SubStr(cCampo,At(":::",cCampo)+3,Len(cCampo))
					Endif	
				Endif	
			Next
			
			If Len(aDados) >= 5 
				If aDados[5,2] $ "1|A|a| " .or. Len(aDados[5,2]) == 0 
					aDados[5,2] := "1"
				Else
					aDados[5,2] := "2"			
				Endif 
			Endif
							
			//Incrementa ultima informacao de dados recebida.
			If Len(cCampo) > 0 .and. Len(aDados) > 0
				aDados[Len(aDados),2] := cCampo
			Endif
			
			//Faz a busca do campo tabela nos campos recebidos
			nIndArDa := aScan(aDados, {|x| Upper(x[1]) = "TABELA"})
			
			//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
			If nIndArDa <> 0
				cTabSel := aDados[nIndArDa, 2]
				
				//Faz a busca do campo tabela "de" / "para"
				nIndArTa := aScan(aTabela, {|x| Upper(x[1]) = Upper(cTabSel)})
				
				//FaÁo a verificaÁ„o de qual tabela foi recebida e encaminho para a funÁ„o especÌfica
				If nIndArTa <> 0
					aDel(aDados, nIndArDa)
					aSize(aDados, Len(aDados) - 1)
					cNomeFun := aTabela[nIndArTa, 3] + "('" + cProced + "', '" + cTipProc + "', aTabela[" + AllTrim(Str(nIndArTa)) + "], aDados)"
					lRet := &(cNomeFun)
					
					If !lRet
						cMensagem := STR0006 + " [" + cProced + "]." + STR0017 // Campos nao encontrados para a tabela Departamentos/QAD,campos obrigatorios nao passados e/ou problemas de Rollback."
						GrvLgLogix(cProced,"1",cMensagem)
						lApgQNB := .f.						
					EndIf

					//WSMETHOD setEncerraProcedimento WSSEND cproced WSRECEIVE csetEncerraProcedimentoReturn
					If !objWS:setEncerraProcedimento(cProced)
						GrvLgLogix(cProced,"1",STR0062) //"Problemas no encerramento do procedimento - Tabela de Departamento."
						lApgQNB := .f.						
					EndIf
				Else
					cMensagem := STR0063 + cProced //"A tabela departamento nao foi recebida pelo WebService de Integracao. Procedimento: "
					GrvLgLogix(cProced,"1",cMensagem)													
					lApgQNB := .f.					
				EndIf
			Else
				cMensagem := STR0064 + cProced //"A tabela departamento nao foi recebida pelo WebService de Integracao. Procedimento: "
				GrvLgLogix(cProced,"1",cMensagem)													
				lApgQNB := .f.
			EndIf
		Else
			GrvLgLogix(cProced,"1",STR0065) //"Nao foram informados todos os campos obrigatorios - departamentos - para a integracao Logix - Quality."													
			lApgQNB := .f.
		EndIf
	Else
		cMensagem := STR0066 + Alltrim(cProced) //"Faltaram campos obrigatorios - Departamentos - para a integracao Quality x Logix. "
		GrvLgLogix(cProced,"1",cMensagem)													
		lApgQNB := .f.
	EndIf
Else
	cMensagem := STR0067 //"Numero do procedimento nao recebido na integracao - Tabela de Departamentos."
	GrvLgLogix(cProced,"0",cMensagem)
EndIf
return .T.

//---------------------------------------------------------------------------
// Programa..: GrvQAD
// Data......: 07/03/2007
// Autor.....: Fernando Cruz
// DescriÁ„o.: FunÁ„o que Grava os dados da tabela QAD
// Entrada...: cProced  -> CÛdigo do Procedimento
//             cTipoPro -> Tipo do Procedimento "INSERT" / "UPDATE" / "DELETE"
//             aTabela  -> Array com o "De" / "Para" da Tabela e Campo
//             aDados   -> Array com os dados recebidos pelo WebServices
// SaÌda.....: .T. -> Caso grave os dados na tabela
//             .F. -> Caso ocorra algum problema na gravaÁ„o da tabela
//---------------------------------------------------------------------------
Function QLXGrvQAD(cProced, cTipoPro, aTabela, aDados)
//DeclaraÁ„o de vari·veis
Local lRet             := .T.
Local nContador        := 0 //Contador
Local nPos             := 0 //Vari·vel de controle de busca no array
Local nPos2            := 0 //Vari·vel de controle de busca no array
Local aRotAuto         := {}
Local aErro            := {}
Local cErro            := ""
Local nOpc             := 3 //3 - Inclui registros no Bancos de Dados, 4 - Altera o registro corrente, 5 - Remove o registro corrente do Banco de Dados
Local Valor            := Nil
Local cModoQAD 		   := ""
Local lGrvQAD      	   := .F.
Private lMsErroAuto    := .F. //necessario a criacao, pois sera //atualizado quando houver 
Private lAutoErrNoFile := .T.

//Verifica qual o modo da tabela (compartilhado ou exclusivo)
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("QAD")
	cModoQAD := SX2->X2_MODO
Endif

//Verifico o tipo de transaÁ„o
Do Case
	Case Upper(cTipoPro) == "INSERT"
		nOpc := 3
	Case Upper(cTipoPro) == "UPDATE"
		nOpc := 4
	Case Upper(cTipoPro) == "DELETE"
		nOpc := 5
	OtherWise
		nOpc := 3
EndCase

//Percorro a tabela "De"/"Para"
For nContador := 1 to Len(aTabela[4])
	//Procuro o campo da tabela "De"/"Para" no array de dados recebidos no WS
	nPos := aScan(aDados, {|x| Upper(x[1]) = Upper(aTabela[4, nContador, 1])})

	//Verifico se encontrou o campo no array de dados
	If nPos <> 0
		//Inicializo a vari·vel
		Valor := Nil
		//ALTERADO EM 09/09/2009 - Recupera a posicao do campo CENTRO DE CUSTO se o departamento vier da tabela CENTRO DE CUSTO no LOGIX          
		nPosCC := aScan(aTabela[4], {|x| Upper(x[1]) $ "COD_CENT_CUST"})
		
		If nPosCC <= 0
			//ALTERADO EM 09/09/2009 - Se a variavel for menor ou igual a zero, significa que o departamento nao esta vindo do cadastro de CENTRO DE CUSTO no LOGIX
		
			//Verifico o tipo de dado recebido e tento fazer a convers„o
			Do Case
				Case aTabela[4, nContador, 3] == "C"
					Valor := aDados[nPos, 2]
				Case aTabela[4, nContador, 3] == "N"
					Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))
				Case aTabela[4, nContador, 3] == "D"
					Valor := CtoD(aDados[nPos, 2])
				Case aTabela[4, nContador, 3] == "L"
					Valor := iif(Upper(aDados[nPos, 2]) == "TRUE", .T., .F.)
				OtherWise
					Valor := cValtoChar(aDados[nPos, 2])
			EndCase
		Else
			//ALTERADO EM 09/09/2009 - Se a variavel for maior que zero, significa que o departamento esta vindo do cadastro de CENTRO DE CUSTO no LOGIX
			//Por este motivo convertemos o valor do logix de numerico para caracter	
			If ValType(aDados[nPos, 2]) == "N" 
				Valor := ALLTRIM(STR(aDados[nPos, 2]))		
			Else
				Valor := Val(StrTran(StrTran(aDados[nPos, 2], ".", ""), ",", "."))			
			Endif	
		EndIf	

		//Verifica se existe "De" / "Para" de valores para este campo
		If aTabela[4, nContador, 5]
			//Localiza no array de "De" / "Para" de valores
			nPos2 := aScan(aTabela[4, nContador, 6], {|x| Upper(x[1]) == Upper(Valor)})
			If nPos2 <> 0
				Valor := aTabela[4, nContador, 6, nPos2, 2]
			Else
				//Atribui que ocorreu erro
				lRet := .F.
			EndIf
		EndIf
		
		//Chamo a rotina autom·tica
		aAdd(aRotAuto, {aTabela[4, nContador, 2], Valor, Nil})
	Else
		//Verifica se o campo È obrigatÛrio
		If aTabela[4, nContador, 4]
			If nOpc == 3 .or. nOpc == 4
				//O campo È obrigatÛrio retorno erro
				conout(STR0008 + " [" + aTabela[4, nContador, 1] + "] " + STR0009 + "[" + cProced + "]" + STR0010 )
				lRet := .F.
			Endif
		EndIf
	EndIf
	
	If !(lRet)
		//Sai do Looping
		Exit
	EndIf
Next

//Verifica se ocorreu algum problema na validaÁ„o
If lRet
	//Inicia a transacao
	Begin Transaction
		//Verifica quantos itens existe
			DbSelectArea("QAD")
			QAD->(DbSetOrder(1))
			//Executa a verificaÁ„o de que tipo que È (insert, update ou delete)
			If nOpc == 4
				If Alltrim(cModoQAD) == "E"	
					If QAD->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.
					Endif
				Else
					If QAD->(DbSeek(xFilial("QAD") + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.
					Endif
				Endif
				If lGrvQAD
					recLock( "QAD", .F. )                
					QAD->QAD_CUSTO		:= aDados[2,2]                       
					QAD->QAD_DESC		:= aDados[3,2]                
					If GetMv("MV_QDEPLOG",.T.,"1") <> "1"
						QAD->QAD_STATUS		:= aDados[4,2]
					Endif	
					msUnlock()
				Else
					RecLock( "QAD", .T. )                
					QAD->QAD_CUSTO		:= aDados[2,2]                       
					QAD->QAD_DESC		:= aDados[3,2]                
					If GetMv("MV_QDEPLOG",.T.,"1") <> "1"
						QAD->QAD_STATUS		:= aDados[4,2]               
					Endif	
					MsUnlock()
				Endif	
			Elseif  nOpc == 5
				If Alltrim(cModoQAD) == "E"	
					If QAD->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.
					Endif
				Else
					If QAD->(DbSeek(xFilial("QAD") + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.
					Endif
				Endif
				IF lGrvQAD 
					RecLock( "QAD", .F. ) 
					dbDelete()
					MsUnlock() 
				Endif
			Else
				If Alltrim(cModoQAD) == "E"
					If !QAD->(DbSeek(aDados[1,2] + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.					
					Endif
                Else
					If !QAD->(DbSeek(xFilial("QAD") + Padr(aDados[2,2],nTDepto)))
						lGrvQAD := .T.
					Endif
                Endif

				If lGrvQAD
					RecLock( "QAD", .T. )
					If Alltrim(cModoQAD) == "E"
						QAD->QAD_FILIAL		:= aDados[1,2]                
					Else
						QAD->QAD_FILIAL		:= xFilial("QAD")
					Endif	
					QAD->QAD_CUSTO		:= aDados[2,2]                       
					QAD->QAD_DESC		:= aDados[3,2]                
					If GetMv("MV_QDEPLOG",.T.,"1") <> "1"
						QAD->QAD_STATUS		:= aDados[4,2]                
					Endif	
					MsUnlock()
				Else
					
				Endif
			Endif
	//Encerra a transaÁ„o
	End Transaction 
EndIf
Return lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GrvLgLogix∫Autor  ≥Denis Martins       ∫ Data ≥  07/10/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Realiza a gravacao do Log - Logix							  ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ QUXLOGIX                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function GrvLgLogix(Proceed,TpProc,cMessag)       
If ChkFile("QNB")
	dbSelectArea("QNB") 
	dbSetOrder(1)
	If !dbSeek(xFilial("QNB")+TpProc+Proceed)
		RecLock("QNB",.T.)
		Replace QNB->QNB_FILIAL With xFilial("QNB")
		Replace QNB->QNB_STATUS With TpProc		 
		Replace QNB->QNB_PROCED With Proceed				 
		Replace QNB->QNB_DESCRI With cMessag	//			 
		Replace QNB->QNB_DATA   With dDataBase				
		MsUnlock()
	Endif
Else
	Conout(cMessag)
Endif
Return .t. 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥QUXLTabe  ∫Autor  ≥Denis Martins		 ∫ Data ≥  07/14/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function QUXLTabe(cProced)
Local cTabela	:= "x"	 
			  
If objWS:getTabelaProcedimento(cProced)
	cTabela := AllTrim(objWS:cgetTabelaProcedimentoReturn)
	//Verifica qual a tabela pra chamar a funÁ„o especifica
	If cTabela == "item"
		QLGXProd()                                 
	Elseif cTabela == "usuario/funcionario"
		QLGXUsua()                                 
	Elseif cTabela == "cargo"
		QLGXCarg()
	Elseif cTabela == "clientes"
		QLGXClie()
	Elseif cTabela == "fornecedor"
		QLGXForn()                                
	Elseif cTabela == "unidade_funcional"
		QLGXDeto()
	Else
		cMensagem := STR0001+Alltrim(objWS:cgetTabelaProcedimentoReturn)+STR0068 //"Nome da tabela nao e valida. " //" Processo Encerrado."
		GrvLgLogix(cProced,"0",cMensagem)

		objWS:setEncerraProcedimento(cProced)

	Endif                
Else
	cMensagem := STR0001+Alltrim(objWS:cgetTabelaProcedimentoReturn) //"Nome da tabela nao e valida. "
	GrvLgLogix(cProced,"0",cMensagem)       
	objWS:setEncerraProcedimento(cProced)
EndIf

Return Nil

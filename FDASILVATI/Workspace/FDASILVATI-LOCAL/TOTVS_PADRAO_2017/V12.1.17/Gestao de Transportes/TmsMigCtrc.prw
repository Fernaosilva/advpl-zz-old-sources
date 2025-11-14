#INCLUDE "TMSMIGCTRC.CH"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsMigCtrc
Migrador de Contratos de Clientes TMS
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 05/04/2017
@param [lPerg], Lógico, Indica se deve questionar o usuário para continuação do processo
@return lRet True ou False
/*/
//-------------------------------------------------------------------------------------------------
Function TmsMigCtrc(lPerg)

Static aCampos :=  {}

Local aArea    := GetArea()
Local lRet     := .F.
Local cLogFile := "\temp\TmsMigCtrc-" + DtoS(Date()) + StrTran(Time(), ":", "") + ".log"
Local oTmsLog

Default lPerg := .F.
	
If !ExistDir("\temp\")
	MontaDir("\temp\")
EndIf
//-- Verifica se deve ou não continuar o processo de migração dos contratos
If lPerg
	If ApMsgYesNo(STR0002,; //STR0002 "Deseja realmente executar o Migrador de Contratos de Clientes TMS?"
	              STR0001)  //STR0001 "Migrador de Contratos de Clientes TMS"
		lRet := .T.
	EndIf
Else
	lRet := .T.
EndIf

	//-- Processo abortado
	If ! lRet
		If lPerg
			MsgInfo(STR0015,; //STR0015 "Execução do processo abortada pelo usuário."
			        STR0001)  //STR0001 "Migrador de Contratos de Clientes TMS"
		EndIf
		Return lRet
	EndIf

	//-- Indica se deve ou não executar o processo
	If !TmsVldDDB()
		If lPerg
			MsgInfo(STR0016,; //STR0016 "Execução do processo abortada. Tabelas DDA, DDB ou DDC inexistentes ou já existe registro para a tabela DDB (Negociações)."
			        STR0001)  //STR0001 "Migrador de Contratos de Clientes TMS"
		EndIf
		Return lRet
	EndIf
	
	//-- Criação diretório e arquivo de log do Migrador de Contratos de Clientes TMS
	oTmsLog := TmsLogFile():New()
	oTmsLog:CreateDir("\temp")
	oTmsLog:CreateFile(cLogFile)
	oTmsLog:AddMsg(STR0001, , .T.) //STR0001 "Migrador de Contratos de Clientes TMS"
	oTmsLog:AddMsg(STR0003 + ": " + DtoC(Date()) + " - " + Time(), 1, .T.) //STR0003 "Início da execução do processo"

	oTmsLog:AddMsg("-> " + STR0005, 1, .T.) //STR0005 "Migrar informações do contrato no formato antigo (DUX) para o formato novo (DDA e DDC)"
	
	//-- Indica se deve ou não executar o processo
	If lRet := TmsVldTab()
		If TmsMigDUX(oTmsLog)
			oTmsLog:AddMsg("-> " + STR0006, 1, .T.) //STR0006 "Incluir a informação de negociação em todos os registros de todas as tabelas que tiverem este campo"
			
			If TmsMigSel(oTmsLog)
			EndIf
		EndIf
	Else
		oTmsLog:AddMsg("-> " + STR0025, 1, .T.) 
		If lPerg
			MsgInfo(STR0025,; //-- "Execução do processo abortada. Verifique o compartilhamento entre as tabelas AAM, DDA, DDB, DDC, DT9 , DDH e DDP."                                                                                                                                                                                                                                                                                                                                                                                                 
			        STR0001)  //-- "Migrador de Contratos de Clientes TMS"
		EndIf		
	EndIf

	oTmsLog:AddMsg(" ", , .T.)
	oTmsLog:AddMsg(STR0024 + ": " + DtoC(Date()) + " - " + Time(), 1, .T.) //STR0024 "Fim da execução do processo"
	oTmsLog:WriteFile() //-- Grava as mensagens que ainda não foram gravadas
	oTmsLog:CloseFile() //-- Finaliza o arquivo
	FreeObj(oTmsLog) //-- Elimina instância do objeto

	If lPerg
		MsgInfo(STR0023 + " " + cLogFile,; //STR0023 "Execução do processo finalizada. Consulte o log gerado em "
				STR0001)  //STR0001 "Migrador de Contratos de Clientes TMS"
	EndIf

    RestArea(aArea)    

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsVldDDB
Retorna a indicação se deve ou não executar o processo do Migrador de Contratos de Clientes TMS,
verificando se existe os alias das tabelas novas de contratos e nenhuma negociação criada
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 05/04/2017
@return lRet True ou False
/*/
//-------------------------------------------------------------------------------------------------
Static Function TmsVldDDB()

Local lRet   := .T.
    
If ! AliasInDic("DDA") .Or. ! AliasInDic("DDB") .Or. ! AliasInDic("DDC")
	lRet := .F.
Else
	    
	dbSelectArea("DDB")
	DDB->(DbGoTop())
	If DDB->(!Eof())
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} TmsVldTab
//Valida compartilamento das tabelas
@author caio.y
@since 08/08/2017
@version undefined

@type function
/*/
Static Function TmsVldTab()
Local cModeAAM		:= FWModeAccess ("AAM",1) + FWModeAccess ("AAM",2) + FWModeAccess ("AAM",3)    	
Local aTabelas		:= {"DDC", "DDB", "DDA", "DT9", "DDH", "DDP"}
Local nCount		:= 1

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nCount := 1 To Len(aTabelas)
	If cModeAAM <> FWModeAccess (aTabelas[nCount],1) + FWModeAccess (aTabelas[nCount],2) + FWModeAccess (aTabelas[nCount],3)
		If SX2->( MsSeek( aTabelas[nCount] ) )
			RecLock( "SX2", .F. )
			Replace SX2->X2_MODO with FWModeAccess ("AAM",1)
			Replace SX2->X2_MODOUN with FWModeAccess ("AAM",2)
			Replace SX2->X2_MODOEMP with FWModeAccess ("AAM",3)	
			MsUnlock()		
		EndIf	
	EndIf
Next nCount 

Return .T.

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsMigDDB
Tem por objetivo criar o registro genérico de negociação (DDB)
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 26/04/2017
@param [oTmsLog], Objeto, Objeto instanciado relacionado a classe de log: TmsLogFile
@param [cFilCtrc], Caracter, String contendo a empresa, unidade de negócio e filial com o tratamento de compartilhamento
@return lRet True ou False
/*/
//-------------------------------------------------------------------------------------------------
Static Function TmsMigDDB(oTmsLog, cFilCtrc)

Local aArea := DDB->(GetArea())
Local lRet  := .T.

Default oTmsLog := Nil
Default cFilCtrc := FWxFilial("DDB")

DDB->(dbSetOrder(1)) //DDB_FILIAL+DDB_CODNEG
If ! DDB->(MsSeek(cFilCtrc + "01"))

	RecLock("DDB", .T.)
	DDB->DDB_FILIAL := cFilCtrc
	DDB->DDB_CODNEG := "01"
	DDB->DDB_DESCRI := STR0007 //STR0007 "Genérico"
	DDB->(MsUnlock())

	If oTmsLog != Nil
		oTmsLog:AddMsg(" ", , .T.)
		oTmsLog:AddMsg("    " + STR0004, , .T.) //STR0004 "Criar registro genérico de negociação (DDB)"
		oTmsLog:AddMsg("        -> " + STR0008 + ": '"; //STR0008 "Registro de negociação (DDB) criado com sucesso"
                      + DDB->DDB_FILIAL + "' - '";
		               + DDB->DDB_CODNEG + "' - ";
                      + DDB->DDB_DESCRI, 1, .T.)
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsMigDUX
Tem por objetivo migrar as informações do contrato no formato antigo (DUX) para o formato novo (DDA e DDC)
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 26/04/2017
@param [oTmsLog], Objeto, Objeto instanciado relacionado a classe de log: TmsLogFile
@return lRet True ou False
/*/
//-------------------------------------------------------------------------------------------------
Static Function TmsMigDUX(oTmsLog)

Local aAreaAAM := {}
Local aAreaDUX := {}
Local lRet     := .T.
Local cSeekDUX := ""

Default oTmsLog := Nil
	  
   	//-- Percorre todos os Contrato Prestação de Serviços
dbSelectArea("AAM")
AAM->(dbGoTop())
While AAM->(!Eof())
	aAreaAAM := AAM->(GetArea())

	If oTmsLog != Nil
		oTmsLog:AddMsg("   " + STR0017 + ": " + AAM->AAM_FILIAL + " - " + AAM->AAM_CONTRT, , .T.) //STR0017 "Migração do contrato"
	EndIf

		//-- Percorre todos os Itens Prestação Serviço TMS
	dbSelectArea("DUX")
	DUX->(dbSetOrder(1)) //DUX_FILIAL+DUX_NCONTR+DUX_ITEM
	cSeekDUX := AAM->AAM_FILIAL + AAM->AAM_CONTRT
	If DUX->(MsSeek(cSeekDUX))
		aAreaDUX := DUX->(GetArea())

			//-- Necessário criar a Negociação genérica para a mesma FILIAL do contrato
		TmsMigDDB(oTmsLog, AAM->AAM_FILIAL)

			//-- Para cada contrato, cria um registro na tabela DDC (se não existir)
		dbSelectArea("DDC")
		DDC->(dbSetOrder(1)) //DDC_FILIAL+DDC_NCONTR+DDC_ITEM
		If ! DDC->(MsSeek(AAM->AAM_FILIAL + AAM->AAM_CONTRT + "01"))

			RecLock("DDC", .T.)
			DDC->DDC_FILIAL := GetValCpo("DDC_FILIAL", AAM->AAM_FILIAL) //-- Filial
			DDC->DDC_NCONTR := GetValCpo("DDC_NCONTR", AAM->AAM_CONTRT) //-- Contrato
			DDC->DDC_ITEM   := GetValCpo("DDC_ITEM"  , "01")            //-- Item
			DDC->DDC_CODNEG := GetValCpo("DDC_CODNEG", "01")            //-- Cod Negociac
			DDC->DDC_TPCONT := GetValCpo("DDC_TPCONT", AAM->AAM_TPCONT) //-- Tipo Neg Ctr "1=Vitalicia;2=Tempo Determinado"
			DDC->DDC_INIVIG := GetValCpo("DDC_INIVIG", AAM->AAM_INIVIG) //-- Ini Vigência
			DDC->DDC_FIMVIG := GetValCpo("DDC_FIMVIG", AAM->AAM_FIMVIG) //-- Fim Vigência
			DDC->DDC_STATUS := GetValCpo("DDC_STATUS", AAM->AAM_STATUS) //-- Status "1=Ativa;2=Suspensa;3=Encerrada;4=Cancelada"
			DDC->DDC_AGEVIR := GetValCpo("DDC_AGEVIR", "")              //-- Age Virtual "1=Sim;2=Não"
			DDC->DDC_TIPOKM := GetValCpo("DDC_TIPOKM", "")              //-- Tipo KM "1=KM da Transportadora;2=Km do Cliente"
			DDC->DDC_PERCUS := GetValCpo("DDC_PERCUS", 0)               //-- % Cust x Rec
			DDC->DDC_BACRAT := GetValCpo("DDC_BACRAT", "")              //-- Base Calc.Ra "1=Não Utiliza;2=Ponto a Ponto;3=Consolidado"
			DDC->DDC_CRIRAT := GetValCpo("DDC_CRIRAT", "")              //-- Crit.Calc.Ra
			DDC->DDC_PRORAT := GetValCpo("DDC_PRORAT", "")              //-- Criterio Rat
			DDC->DDC_CRDVFA := GetValCpo("DDC_CRDVFA", "")              //-- Crit.Dev.Fal "0=Não Utiliza;1=Divisão Aritmetica;2=Divisão Proporcional"
			DDC->DDC_CRDVDC := GetValCpo("DDC_CRDVDC", "")              //-- Sub.Cri.%Fix "0=Não Utiliza;1=Peso Real;2=Peso Cubado;3=Vlr Mercadoria;4=Volumes;5=M3;6=Qtd Doctos"
			DDC->DDC_ADIDOC := GetValCpo("DDC_ADIDOC", 0)               //-- Taxa Adi.Doc
			DDC->DDC_CRDVHV := GetValCpo("DDC_CRDVHV", "")              //-- Crit.Her.Vlr "0=Nao Utiliza;1=Peso Real;2=Peso Cubado;3=Vlr Mercadoria;4=Volumes;5=M3;6=Qtd Doctos"
			DDC->DDC_VALCOL := GetValCpo("DDC_VALCOL", "")              //-- Val.Col.N.Re "0=Não Utiliza;1=Sim;2=Não"
			DDC->DDC_TIPOPE := GetValCpo("DDC_TIPOPE", "")              //-- Tip.Operação "0=Não Utiliza;1=Somente Coleta;2=Coleta com Entrega"
			DDC->DDC_SRVCOL := GetValCpo("DDC_SRVCOL", "")              //-- Srv.Coleta
			DDC->DDC_ALTVEI := GetValCpo("DDC_ALTVEI", "")              //-- Altera Veic. "1=Sim;2=Nao"
			DDC->DDC_CMPOBR := GetValCpo("DDC_CMPOBR", "")              //-- Comp.Obrigat "1=Sim;2=Não"
			DDC->(MsUnlock())

			If oTmsLog != Nil
				oTmsLog:AddMsg("    -> " + STR0019, , .T.) //STR0019 "Criado registro na tabela DDC (Item: '01', Negociação: '01')."
			EndIf
		Else
			If oTmsLog != Nil
				oTmsLog:AddMsg("    -> " + STR0020, , .T.) //STR0020 "Já existe registro na tabela DDC para o contrato e Item: '01'."
			EndIf
		EndIf

		RestArea(aAreaDUX)

		While DUX->(!Eof()) .And. (DUX->DUX_FILIAL + DUX->DUX_NCONTR) == cSeekDUX
				//-- Para cada item do contrato, cria um registro na tabela DDA (se não existir)
			dbSelectArea("DDA")
			DDA->(dbSetOrder(1)) //DDA_FILIAL+DDA_NCONTR+DDA_CODNEG+DDA_ITEM
			If ! DDA->(MsSeek(DUX->DUX_FILIAL + DUX->DUX_NCONTR + "01" + DUX->DUX_ITEM))
					
				RecLock("DDA", .T.)
				DDA->DDA_FILIAL := GetValCpo("DDA_FILIAL", DUX->DUX_FILIAL) //-- Filial
				DDA->DDA_NCONTR := GetValCpo("DDA_NCONTR", DUX->DUX_NCONTR) //-- Contrato
				DDA->DDA_CODNEG := GetValCpo("DDA_CODNEG", "01")            //-- Cod Negociac
				DDA->DDA_ITEM   := GetValCpo("DDA_ITEM"  , DUX->DUX_ITEM)   //-- Item
				DDA->DDA_SERVIC := GetValCpo("DDA_SERVIC", DUX->DUX_SERVIC) //-- Serviço
				DDA->DDA_FATCUB := GetValCpo("DDA_FATCUB", DUX->DUX_FATCUB) //-- Fat Cubagem
				DDA->DDA_TABFRE := GetValCpo("DDA_TABFRE", DUX->DUX_TABFRE) //-- Tab Frete
				DDA->DDA_TIPTAB := GetValCpo("DDA_TIPTAB", DUX->DUX_TIPTAB) //-- Tp.Tab.Frete
				DDA->DDA_TABALT := GetValCpo("DDA_TABALT", DUX->DUX_TABALT) //-- Tab Alternat
				DDA->DDA_TIPALT := GetValCpo("DDA_TIPALT", DUX->DUX_TIPALT) //-- Tp.Tab.Alt.
				DDA->DDA_PESO   := GetValCpo("DDA_PESO"  , DUX->DUX_PESO)   //-- Peso
				DDA->DDA_PESOM3 := GetValCpo("DDA_PESOM3", DUX->DUX_PESOM3) //-- Peso Cubado
				DDA->DDA_QTDVOL := GetValCpo("DDA_QTDVOL", DUX->DUX_QTDVOL) //-- Qtd.Volumes
				DDA->DDA_VALMER := GetValCpo("DDA_VALMER", DUX->DUX_VALMER) //-- Vlr.Mercad.
				DDA->DDA_VALFIX := GetValCpo("DDA_VALFIX", DUX->DUX_VALFIX) //-- Val.Fix.Cont
				DDA->DDA_FIXVAR := GetValCpo("DDA_FIXVAR", DUX->DUX_FIXVAR) //-- Fixo/Variav. "1=Fixo;2=Variavel"
				DDA->DDA_PORTMS := GetValCpo("DDA_PORTMS", DUX->DUX_PORTMS) //-- Portal TMS? "1=Sim;2=Nao"
				DDA->DDA_EDITMS := GetValCpo("DDA_EDITMS", DUX->DUX_EDITMS) //-- EDI TMS? "1=Sim;2=Nao"
				DDA->DDA_BACRAT := GetValCpo("DDA_BACRAT", DUX->DUX_BACRAT) //-- Base Calc.Ra "1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado"
				DDA->DDA_CRIRAT := GetValCpo("DDA_CRIRAT", DUX->DUX_CRIRAT) //-- Crit.Calc.Ra
				DDA->DDA_PRORAT := GetValCpo("DDA_PRORAT", DUX->DUX_PRORAT) //-- Criterio Rat
				DDA->DDA_ADIDOC := GetValCpo("DDA_ADIDOC", DUX->DUX_ADIDOC) //-- Taxa Adi.Doc

					//-- O tratamento realizado para verificação de alguns campos da DUX se realmente existem
					//-- foi efetuado para garantir que não ocorram erros caso os campos não sejam criados
					//-- corretamente na tabela DUX (UPDDISTR 12.1.17)
				DDA->DDA_DIACOL := GetValCpo("DDA_DIACOL", "")              //-- Dias Coletas
				DDA->DDA_SRVCOL := GetValCpo("DDA_SRVCOL", IIf(DUX->(FieldPos("DUX_SRVCOL")) > 0, DUX->DUX_SRVCOL, "")) //-- Srv Aut Col
				DDA->DDA_TIPOKM := GetValCpo("DDA_TIPOKM", "")              //-- Tipo KM "1=Km Transportadora;2=Km Cliente"
				DDA->DDA_AGEVIR := GetValCpo("DDA_AGEVIR", IIf(DUX->(FieldPos("DUX_AGEVIR")) > 0, DUX->DUX_AGEVIR, "")) //-- Age Virtual "0=Não Utiliza;1=Sim;2=Não"
				DDA->DDA_PERCUS := GetValCpo("DDA_PERCUS", 0)               //-- % Cust x Rec
				DDA->DDA_CRDVFA := GetValCpo("DDA_CRDVFA", IIf(DUX->(FieldPos("DUX_CRDVFA")) > 0, DUX->DUX_CRDVFA, "")) //-- Crit.Dev.Fal "0=Não Utiliza;1=Divisão Aritmetica;2=Divisão Proporcional"
				DDA->DDA_CRDVDC := GetValCpo("DDA_CRDVDC", IIf(DUX->(FieldPos("DUX_CRDVDC")) > 0, DUX->DUX_CRDVDC, "")) //-- Sub.Cri.%Fix "0=Não Utiliza;1=Peso Real;2=Peso Cubado;3=Vlr Mercadoria;4=Volumes;5=M3;6=Qtd Doctos"
				DDA->DDA_CRDVHV := GetValCpo("DDA_CRDVHV", IIf(DUX->(FieldPos("DUX_CRDVHV")) > 0, DUX->DUX_CRDVHV, "")) //-- Crit.Her.Vlr "0=Nao Utiliza;1=Peso Real;2=Peso Cubado;3=Vlr Mercadoria;4=Volumes;5=M3;6=Qtd Doctos"
				DDA->DDA_VALCOL := GetValCpo("DDA_VALCOL", IIf(DUX->(FieldPos("DUX_VALCOL")) > 0, DUX->DUX_VALCOL, "")) //-- Val.Col.N.Re "0=Não Utiliza;1=Sim;2=Não"
				DDA->DDA_TIPOPE := GetValCpo("DDA_TIPOPE", IIf(DUX->(FieldPos("DUX_TIPOPE")) > 0, DUX->DUX_TIPOPE, "")) //-- Tip.Operacao "0=Não Utiliza;1=Somente Coleta;2=Coleta com Entrega"
				DDA->DDA_ALTVEI := GetValCpo("DDA_ALTVEI", "")              //-- Altera Veic. "0=Nao Utiliza;1=Sim;2=Nao"
				DDA->DDA_CMPOBR := GetValCpo("DDA_CMPOBR", "")              //-- Comp.Obrigat "1=Sim;2=Não"
				DDA->(MsUnlock())

				If oTmsLog != Nil
					oTmsLog:AddMsg("    -> " + STR0021 + ": '" + DUX->DUX_ITEM + "').", , .T.) //STR0021 "Criado registro na tabela DDA (Negociação: '01', Item"
				EndIf
			Else
				If oTmsLog != Nil
					oTmsLog:AddMsg("    -> " + STR0022 + ": '" + DUX->DUX_ITEM + "'.", , .T.) //STR0022 "Já existe registro na tabela DDA para o contrato e Item"
				EndIf
			EndIf

			DUX->(DbSkip())
		EndDo
	Else
		If oTmsLog != Nil
			oTmsLog:AddMsg("    -> " + STR0018, , .T.) //STR0018 "Não há registro na tabela DUX para ser migrado."
		EndIf
	EndIf

	If oTmsLog != Nil
		oTmsLog:AddMsg(" ", , .T.)
	EndIf

	RestArea(aAreaAAM)
	AAM->(DbSkip())
EndDo

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsMigSel
Tem por objetivo incluir a informação de negociação em todos os registros de todas as tabelas que tiverem este campo
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 26/04/2017
@param [oTmsLog], Objeto, Objeto instanciado relacionado a classe de log: TmsLogFile
@return lRet True ou False
/*/
//-------------------------------------------------------------------------------------------------
Static Function TmsMigSel(oTmsLog)

Local lRet     := .T.
Local aCposSrv := {}
Local aCposNeg := {}
Local nCont    := 0
Local nContAux := 0
Local nPosArq  := 0
Local nStaUpd  := 0
Local cUpdate  := ""
Local cAliUpd  := ""
Local cCpoUpd  := ""
Local cWheUpd  := ""
Local cCpoMsg  := ""
Local cQuery   := ""
Local nMax		 := 0
Local nMin 	 := 0
Local nRange   := 4096
Local nUpds    := 0

Default oTmsLog := Nil

dbSelectArea("SX3")
SX3->(dbSetOrder(3)) //X3_GRPSXG+X3_ARQUIVO

	//-- Identificar os campos relacionados ao Grupo de Campos: Serviço, criados pelo usuário
	//-- que devem ser alertados para criação do campo respectivo de Negociação
If SX3->(MsSeek("012"))
	While SX3->(!Eof()) .And. SX3->X3_GRPSXG == "012" .And. SX3->X3_PROPRI == "U"
			//-- Identifica se já foi criado um registro para o mesmo arquivo
		nPosArq := AScan(aCposSrv, {|x| Upper(x[1]) == Upper(SX3->X3_ARQUIVO)})
		If nPosArq > 0
			AAdd(aCposSrv[nPosArq, 2], SX3->X3_CAMPO)
		Else
			AAdd(aCposSrv, {SX3->X3_ARQUIVO, {SX3->X3_CAMPO}})
		EndIf
		SX3->(DbSkip())
	EndDo
EndIf

	//-- Identificar os campos relacionados ao Grupo de Campos: Negociação. Os registros existentes
	//-- das tabelas referentes a estes campos devem ser alterados para conterem a informação da
	//-- negociação genérica criada
If SX3->(MsSeek("119"))
	While SX3->(!Eof()) .And. SX3->X3_GRPSXG == "119"
			//-- Identifica se já foi criado um registro para o mesmo arquivo
		nPosArq := AScan(aCposNeg, {|x| Upper(x[1]) == Upper(SX3->X3_ARQUIVO)})
		If nPosArq > 0
			AAdd(aCposNeg[nPosArq, 2], SX3->X3_CAMPO)
		Else
			AAdd(aCposNeg, {SX3->X3_ARQUIVO, {SX3->X3_CAMPO}})
		EndIf
		SX3->(DbSkip())
	EndDo
EndIf

	//-- Alerta dos campos de usuário relacionados ao Grupo de Campos: Serviço
If oTmsLog != Nil .And. Len(aCposSrv) > 0
	For nCont := 1 To Len(aCposSrv)
		If nCont == 1
			oTmsLog:AddMsg("   " + STR0009, , .T.) //STR0009 "ATENÇÃO: Existem campos de usuário vinculados ao Grupo de Campos 012 (Serviço)."
			oTmsLog:AddMsg("   " + STR0010, , .T.) //STR0010 "É necessário criar para cada um dos campos abaixo um respectivo campo de negociação vinculado ao Grupo de Campos 119 (Negociação)."
			oTmsLog:AddMsg("   " + STR0011, , .T.) //STR0011 "Mais detalhes consulte a documentação sobre as alterações do Contrato de Clientes TMS."
			oTmsLog:AddMsg("   " + STR0012, , .T.) //STR0012 "[ALIAS] - [CAMPO(S)]"
		EndIf

		cCpoMsg := ""
		For nContAux := 1 To Len(aCposSrv[nCont, 2])
			If ! Empty(cCpoMsg)
				cCpoMsg += ", "
			EndIf
			cCpoMsg += aCposSrv[nCont, 2, nContAux]
		Next nContAux

		oTmsLog:AddMsg("   [" + aCposSrv[nCont, 1] + "] - [" + cCpoMsg + "]", , .T.)
	Next nCont
	oTmsLog:AddMsg("", , .T.)
EndIf

	//-- Gera a lógica de alteração dos registros dinamicamente conforme campos relacionados ao Grupo de Campos: Negociação
If Len(aCposNeg) > 0
		
	If oTmsLog != Nil
		oTmsLog:AddMsg("   " + STR0013, , .T.) //STR0013 "Todos os registros das seguintes tabelas foram alterados para conterem a informação da negociação "01" (Genérico) no(s) respectivo(s) campo(s) de negociação."
		oTmsLog:AddMsg("   " + STR0012, , .T.) //STR0012 "[ALIAS] - [CAMPO(S)]"
	EndIf
		
	For nCont := 1 To Len(aCposNeg)

		cAliUpd := RetSqlName(aCposNeg[nCont, 1])
		cCpoUpd := ""
		cWheUpd := ""
		cUpdate := ""
		cCpoMsg := ""

		For nContAux := 1 To Len(aCposNeg[nCont, 2])
			If ! Empty(cCpoUpd)
				cCpoUpd += ", "
			EndIf
			cCpoUpd += aCposNeg[nCont, 2, nContAux] + "  = '01' "

			If ! Empty(cWheUpd)
				cWheUpd += " AND "
			EndIf
			cWheUpd += aCposNeg[nCont, 2, nContAux] + " = '  ' "

			If ! Empty(cCpoMsg)
				cCpoMsg += ", "
			EndIf
			cCpoMsg += aCposNeg[nCont, 2, nContAux]
		Next nContAux
			
		
		cAliasMax := GetNextAlias()
		If Select(cAliasMax) > 0
			(cAliasMax)->(dbCloseArea())
		EndIf
			
		cQuery := "SELECT MAX(R_E_C_N_O_) MAXRECNO "
		cQuery +=  " FROM " + cAliUpd
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasMax)
			
		nMax := Int((cAliasMax)->MAXRECNO / nRange) + 1
		nMin := 1
		(cAliasMax)->(dbCloseArea())
			
		For nUpds := 1 to nMax
			cUpdate := "UPDATE " + cAliUpd + " SET " + cCpoUpd
			cUpdate += " WHERE " + cWheUpd + " AND D_E_L_E_T_ = ' ' "
			cUpdate += " AND R_E_C_N_O_ BETWEEN " + AllTrim(Str(nMin)) + " AND " + AllTrim(Str((nMin + nRange)))
			nStaUpd := TCSqlExec(cUpdate)
			nMin := (nRange * nUpds)
		Next nUpds
			
		If oTmsLog != Nil
			oTmsLog:AddMsg("   [" + aCposNeg[nCont, 1] + "] - [" + cCpoMsg + "]", , .T.)
			If (nStaUpd < 0)
				oTmsLog:AddMsg("   " + STR0014 + ": " + TCSqlError(), , .T.)
			EndIf
		EndIf
	Next nCont
EndIf
	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetValCpo
Obtém o valor para ser adicionado ao campo:
 -> Caso seja passado um valor diferente de branco ou nulo, então assume este valor;
 -> Caso seja passado um valor branco ou nulo, assume o Inic. Padrão do campo;
@type function
@author Guilherme Eduardo Bittencourt (guilherme.eduardo)
@version 12
@since 18/05/2017
@param [cCampo], Caracter, Nome do campo SX3
@param [uVal], Indefinido, Valor do campo
@return uRet Retorna o valor para ser adicionado ao campo
/*/
//-------------------------------------------------------------------------------------------------
Static Function GetValCpo(cCampo, uVal)

	Local aAreaSX3
	Local cX3Relacao := ""
	Local cX3Tipo    := ""
	Local uRet       := Nil
	Local nSeek      := 0

	Default cCampo := ""
	Default uVal   := Nil

	uRet := uVal
	
	//-- Caso o valor informado esteja em branco ou nulo
	If Empty(uVal)
		nSeek := aScan( aCampos,{|x|x[1]==cCampo})
		If nSeek > 0			
			Return aCampos[nSeek, 2]
		Else
			aAreaSX3   := SX3->(GetArea())
			cX3Relacao := ""
			cX3Tipo    := ""
	
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2)) //X3_CAMPO
			If SX3->(MsSeek(cCampo))
				
				cX3Relacao := SX3->X3_RELACAO
				cX3Tipo    := SX3->X3_TIPO
	
				If ! Empty(cX3Relacao)
					uRet := InitPad(cX3Relacao)
				EndIf
	
				Do Case
				Case Upper(cX3Tipo) == "C"
					If ValType(uRet) != "C"
						uRet := ""
					EndIf
				Case Upper(cX3Tipo) == "N"
					If ValType(uRet) != "N"
						uRet := 0
					EndIf
				Case Upper(cX3Tipo) == "D"
					If ValType(uRet) != "D"
						uRet := Nil
					EndIf
				Case Upper(cX3Tipo) == "L"
					If ValType(uRet) != "L"
						uRet := .F.
					EndIf
				EndCase
				AAdd(aCampos, { cCampo, uRet })
			EndIf
			RestArea(aAreaSX3)
		EndIf
	EndIf	
Return uRet
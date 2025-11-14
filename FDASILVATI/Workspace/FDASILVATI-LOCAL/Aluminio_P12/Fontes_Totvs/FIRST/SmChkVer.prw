#INCLUDE "smchkver.ch"
#Include "Protheus.ch"
#Include "SDIC.ch"
#include "sm_relat.ch"   //nao retirar
#include "rwmake.ch"
#include "ISAMQry.ch"

Static __lError := .F.
Static __cTrace := ""
Static __lInX31 := .T.


/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMChkVer ³ Autor ³ Edson Maricate        ³ Data ³ 30.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de verificacao do dicionario de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SMChkVer(cSmEmpresa, cSmFilial, lJob, aDados, aRet, lAcelerador)
Local lRet       := .T.
Local lCreated   := .F.
Local oErr
Local cheaderret
Local cJsonCallBack
Local aHeader    := {}
Local cPost
Local oRpcSrv
Local aAddress
Local nSeconds
Local uOutput
Local oLic


Default lJob := .T.
Default aDados	:= {}
Default lAcelerador := .F.

If !Empty(cSmEmpresa)
	ConOut("Empresa: " + cSmEmpresa)
	ConOut("Filial : " + cSmFilial)
	ConOut("Acelerador : " + IIF(lAcelerador, "sim", "não"))

	If lJob
		ConOut("[smchkver] [" + GetEnvServer() + "]  Processo assíncrono para " + GetEnvServer())
		StartJob("SMChkVer", GetEnvServer(), .F., cSmEmpresa, cSmFilial, .F., aDados, aRet, lAcelerador)
	ElseIf !Empty(aDados)
		cJsonCallBack := '{'
		TRY
			FErase("\SYSTEM\XX1.CDX")
			FErase("\SYSTEM\XX2.CDX")
			FErase("\SYSTEM\CADFIL.CDX")
			ConOut("[smchkver] [" + GetEnvServer() + "]  Preparando ambiente")
			ConOut("Empresa: " + cSMEmpresa)
			ConOut("Filial : " + cSMFilial)
			SmEnvIni(cSMEmpresa, cSMFilial, "")

			If ValType(aRet) == "A" .And. Len(aDados) > 14
				cJsonCallBack += '"Msg":' + SmObj2Json(aRet[1]) + ','
				cJsonCallBack += '"lExist":' + SmObj2Json(.F.) + ','
				cJsonCallBack += '"lCreated":' + SmObj2Json(.T.) + ','
				cJsonCallBack += '"Cnpj":' + SmObj2Json(aRet[4]) + ','
				cJsonCallBack += '"UrlAcesso":' + SmObj2Json(aRet[5]) + ','
				cJsonCallBack += '"Servidor":' + SmObj2Json(aRet[6]) + ','
				cJsonCallBack += '"Porta":' + SmObj2Json(aRet[7]) + ','
				cJsonCallBack += '"Ambiente":' + SmObj2Json(aRet[8]) + ','
				cJsonCallBack += '"Programa":' + SmObj2Json(aRet[9]) + ','
				cJsonCallBack += '"Usuario":' + SmObj2Json(aRet[10]) + ','
				cJsonCallBack += '"Senha":' + SmObj2Json(aRet[11]) + ','
				cJsonCallBack += '"Conkey":' + SmObj2Json(aRet[12]) + ','
				cJsonCallBack += '"Consec":' + SmObj2Json(aRet[13]) + ','
				cJsonCallBack += '"serialKey":' + SmObj2Json(aDados[15]) + ','
				cJsonCallBack += '"plataforma":' + SmObj2Json(aDados[26])
			Else
				ConOut("[smchkver] [" + GetEnvServer() + "]  Informações par acallback não recebidas!!!")
			EndIf

			//Para converter automaticamente arquivos locais para banco
			//durante a criação de ambiente
			FirstImportDB()
			MPSInfoAdd("RAMOATIV", IIF(Empty(aDados[25]), "001", aDados[25]))
			If SmRamoativ() == "003"
				PutMV("MV_OBRICGC", "2")
				PutMV("MV_DEFSPEC", "RPS")
			EndIf
			PutMV("MV_FORMAPG", "2")
			//SMChkVer2()
			oLic := SmGetLicense()
			//Para garantir que o processamento será feito sem processar ups
			oLic:nProdId := 18
			If Len(aDados) > 22
				dbSelectArea("SX6")
				If !Empty(aDados[7])
					PutMv("MV_ESTADO", aDados[7])
				EndIf
				
				dbSelectArea("XX1")
				dbSetOrder(1)
				XX1->(dbSeek("01"))
				If Eof()
					ConOut("[" + GetEnvServer() + "][" + dtos(date()) + time() + "] registro não encontrado na XX1!")
					If Reccount() > 0
						dbGoTo(1)
						RecLock("XX1", .F.)
					Else
						RecLock("XX1", .T.)
					EndIf
					XX1->XX1_GRUPO	:= "01"
				Else
					RecLock("XX1", .F.)
				EndIf
				XX1->XX1_DESC	:= aDados[2]
				XX1->XX1_PAIS 	:= IIF(Empty(aDados[17]), "BRASIL", aDados[17])
				XX1->XX1_ENDERE := aDados[3]
				XX1->XX1_CNPJ 	:= TransForm(aDados[1],"@r 99.999.999/9999-99")
				XX1->XX1_TEL 	:= aDados[10]
				
				XX1->(MsUnlock())
				
				dbSelectArea("XX2")
				dbSetOrder(1)
				XX2->(dbSeek("0101"))
				If Eof()
					ConOut("[" + GetEnvServer() + "][" + dtos(date()) + time() + "] registro não encontrado na XX2!")
					If Reccount() > 0
						dbGoTo(1)
						RecLock("XX2", .F.)
					Else
						RecLock("XX2", .T.)
					EndIf
					XX2->XX2_GRUPO	:= "01"
					XX2->XX2_CODFIL	:= "01"
				Else
					RecLock("XX2", .F.)
				EndIf
				XX2->XX2_DSCFIL	:= aDados[2]
				XX2->XX2_CNPJ 	:= TransForm(aDados[1],"@r 99.999.999/9999-99")
				XX2->XX2_PAIS 	:= NVL(aDados[17], "BRASIL")
				XX2->XX2_ENDERE := NVL(aDados[3], "")
				XX2->XX2_TEL 	:= NVL(aDados[10], "")
				XX2->XX2_CIDADE := NVL(aDados[5], "")
				XX2->XX2_EST 	:= NVL(aDados[7], "")
				XX2->XX2_BAIRRO := NVL(aDados[4], "")
				XX2->XX2_CEP 	:= NVL(aDados[6], "")
				XX2->XX2_INSCR 	:= NVL(aDados[8], "")
				XX2->XX2_FAX 	:= NVL(aDados[18], "")
				XX2->XX2_MAIL 	:= NVL(aDados[11], "")
				XX2->XX2_FANTAS := NVL(aDados[2], "")
				XX2->XX2_INSMUN := NVL(aDados[19], "")
				XX2->XX2_CODMUN := NVL(aDados[20], "")
				IF !Empty(aDados[21])
					XX2->XX2_NIRE 	:= aDados[21]
				EndIf
				IF !Empty(aDados[22])
					XX2->XX2_DTNIRE := CToD(aDados[22])
				EndIf
				XX2->XX2_CNAE 	:= NVL(aDados[23], "")
				
				XX2->(MsUnlock())
				
				dbSelectArea("SX1")
				SX1->(dbSetOrder(1))
		
				If aDados[16] //É Fly01
					//Garantir que as perguntas existem
					PergPedVen()
					SMPergunte("M4M03G",, .F.)
					SMPergunte("IMP_NF",, .F.)
					SmUpdPerg("M4M010", "02", "3") //Exibir ambos - Pedidos e orçamentos
	
					dbSelectArea("SED")
					dbSetOrder(1)
					If dbSeek(xFilial("SED") + PadR("0101", Len(SED->ED_CODCAT)))
						SmUpdPerg("M4M010", "05", "0101") //Categoria padrão
						SmUpdPerg("IMP_NF", "10", "0101") //TES Padrão
					Endif
					
					dbSelectArea("SE6")
					dbSetOrder(1)
					If dbSeek(xFilial("SE6") + "FLY")
						SmUpdPerg("M4M010", "06", "FLY") //Condição de pagamento padrão
					EndIf
				EndIf
			EndIf

			Conout("[smchkver] [" + GetEnvServer() + "]  Criando tabelas SYSTEM_APPUSER e SYSTEM_APPINFO...")
			FWAppControl(.T.) //Para criar tabelas SYSTEM_APPUSER e SYSTEM_APPINFO
			Conout("[smchkver] [" + GetEnvServer() + "]  tabelas SYSTEM_APPUSER e SYSTEM_APPINFO criadas!")

			If Len(cJsonCallBack) > 1
				cJsonCallBack += ','
			EndIf

			aAddress := GetPvProfString("General","MASTERADDRESS","",GetADV97())

			If !Empty(aAddress)
				aAddress := StrToKArr(aAddress, ":")
				If Len(aAddress) < 2
					aSize(aAddress, 0)
				EndIf
			EndIf

			aAdd(aRet, .T.)
			lCreated := .T.
			_callMaster(aAddress, aDados, aRet)

			cJsonCallBack += '"Prepared":' + SmObj2Json(.t.)
			cJsonCallBack += ',"PrepareError":' + SmObj2Json("")

			Conout("[smchkver] [" + GetEnvServer() + "]  Tratamento do ambiente concluido")
		CATCH TO oErr
			Conout("[smchkver] [" + GetEnvServer() + "]  Erro na preparação de ambiente")
			ConOut(oErr:ErrorStack)
			If Len(cJsonCallBack) > 1
				cJsonCallBack += ','
			EndIf
			cJsonCallBack += '"Prepared":' + SmObj2Json(.F.)
			cJsonCallBack += ',"PrepareError":' + SmObj2Json(oErr:Description)
			If !lCreated
				ConOut("[smchkver] [" + GetEnvServer() + "]  avisando master sobre falha na criação")
				_callMaster(aAddress, aDados)
			EndIf
		ENDTRY
		cJsonCallBack += '}'

		If Len(aDados) < 24
			ConOut("[smchkver] [" + GetEnvServer() + "]  url de callback não informada!")
		Else
			ConOut("[smchkver] [" + GetEnvServer() + "]  Enviando callback para " + aDados[24])
			Conout(cJsonCallBack)
			cheaderret := ""
			aadd(aHeader,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
			aadd(aHeader,'Content-Type: application/json')
			cPost := HttpPost(aDados[24], "", cJsonCallBack,  120, aHeader, @cHeaderRet)
			Conout("Callback finalizado")
			Conout(cHeaderRet)
			Conout("BODY")
			ConOut(cPost)
		EndIf
		Acelerador()
		//Executar atualizações depois que tiver mandado o callback, pra agilizar o aviso de criação
		FWChkVer()

		If Empty(oErr)
			TRY
				CheckInteg()
			CATCH TO oErr
				Conout("[smchkver] [" + GetEnvServer() + "]  Erro ao executar primeira integração")
				ConOut(oErr:ErrorStack)
			ENDTRY
		EndIf
	Else
		ConOut("[smchkver] [" + GetEnvServer() + "] Preparando ambiente")
		SmEnvIni(cSMEmpresa, cSMFilial, "")
		ConOut(IIF(lAcelerador, "acelerador", "estrutura"))
		If lAcelerador
			ConOut("[smchkver] [" + GetEnvServer() + "] Executando aceleradores")
			nSeconds := Seconds()
			//Acelerador()
			ConOut("[smchkver] [" + GetEnvServer() + "] Aceleradores finalizado (" + cValToChar(Seconds() - nSeconds) + " segundos)")
		Else
			ConOut("[smchkver] [" + GetEnvServer() + "] Atualizando estrutura")
			lRet := SmChkver2()
			ConOut("[smchkver] [" + GetEnvServer() + "] atualização de estrutura Finalizado")
		EndIf
	EndIf
	dbCloseAll()
	Disconnect()
	ReleaseProgs()
Else
	lRet := SmChkver2()
	//Limpeza periodica, necessária apenas em ambientes CTREE, na tabela SZJ
	SmSemaforo("SMCHKVER_UPT" ;
			,	"Aguarde... outra instância do Sistema está executando atualizações importantes!" ;
			,	{|| CleanSZJ() }, @uOutput)
EndIf

Return lRet

Static Function _callMaster(aAddress, aDados, aRet)
Local oRpcSrv

If !Empty(aAddress)
	oRpcSrv := TRpc():New( "Environment" )
	If oRpcSrv:Connect(aAddress[1], Val(aAddress[2]))
		oRpcSrv:Callproc("SmEndCrt", aDados, aRet)
		oRpcSrv:Disconnect()
	Else
		SMTHROW TYPE "CREATEENV" ERROR "Não foi possível conectar no MASTER " + aRet[Len(aRet)-2] + ":" + aRet[Len(aRet)-1]
	EndIf
Else
	StartJob("SmEndCrt", "Environment", .T., aDados, aRet)
EndIf

Return

Static Function OpenTable(ctable)
dbSelectArea(cTable)
dbCloseArea()
Return

Static Function CheckInteg()
//Para baixar os dados de licenciamento 
Local oLic    := SmGetLicense(.T., .T.)

Return SmImpPool(.F.)

Function SMChkVer2()
Local aPerg      := {}
Local cVersaoDic := SubStr( BraGetDicVer(), 3, 8 )  // Obtem apenas o codigo referente a data
Local lIsRm      := (FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO")
Local cNewArq    := ""
Local cDataAtu   := ""
Local aTables    := {}
Local aFiles     := {}
Local lProcFil   := .F.
Local lProcDoc   := .F.
Local nI         := 0
Local aCadFil
Private cArray := {}

dbSelectArea("SX6") //Para garantir que os putmv vão funcionar
aCadFil := FWFilManut(cFilAnt)

//Bruno Akyo Kubagawa - Criação da pasta CFG_CNAB e XML_BOLETO 
CriaPasta({"\XML_BOLETO\","\CFG_CNAB\"})
CriaArmCQ()

// Metodo antigo de verificacao

/* atualizando todas as tabelas do sistema - incluindo o campo FILIAL */	
If cVersaoDic >= "20080213"
	If !SmExistVer( "20080213" )
		//Converter arquivos de up antigos
		If _infoadd()
			ConvUps()
		Else
	 		Processa({|| SmAuxChkVer({"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"},"20080213" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdFilial1302() //depois de incluir o campo, atualizaremos o conteudo, incluindo "  " ou a filial corrente - caso seja exclusivo
		EndIf
	EndIf   
EndIf


If up0511()
	Processa({|| AuxChkVer({"SE1","SE2","SA6"})},"Processando atualizações 1/2") //"Processando atualizacoes ..."
	Processa({|| RecStatus()},"Processando atualizações 2/2") //"Processando atualizacoes ..."
EndIf

// Novo metodo de verificacao

If !( "." $ cVersaoDic ) // Verifica se era o metodo de controle antigo
	
	If cVersaoDic >= "20050222"
		If !SmExistVer( "20050222" )
			Processa({|| SmAuxChkVer({"SF4"},"20050222" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050301"
		If !SmExistVer( "20050301" )
			Processa({|| SmAuxChkVer({"SC6"},"20050301" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050330"
		If !SmExistVer( "20050330" )
			Processa({|| SmAuxChkVer({"SA6","SE1","SB1","SC7","SF1","SF4","SD3","SC5","SF2"},"20050330" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050418"
		If !SmExistVer( "20050418" )
			Processa({|| SmAuxChkVer({"SA1","SA9"},"20050418" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050517"
		If !SmExistVer( "20050517" )
			Processa({|| SmAuxChkVer({"SF4"},"20050517" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050728"
		If !SmExistVer( "20050728" )
			Processa({|| SmAuxChkVer({"SE1","SE2","SE5"},"20050728" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060703"
		If !SmExistVer( "20060703" )
			Processa({|| SmAuxChkVer({"SA1"},"20060703" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060704"
		If !SmExistVer( "20060704" )
			Processa({|| SmAuxChkVer({"SD1"},"20060704" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060712"
		If !SmExistVer( "20060712" )
			Processa({|| SmAuxChkVer({"SC7","SF1"},"20060712" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061108"
		If !SmExistVer( "20061108" )
			Processa({|| SmAuxChkVer({"SEP"},"20061108" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061109"
		If !SmExistVer( "20061109" )
			Processa({|| SmAuxChkVer({"SEP"},"20061109" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSEP()
		EndIf
	EndIf
	
	If cVersaoDic >= "20061122"
		If !SmExistVer( "20061122" )
			Processa({|| SmAuxChkVer({"SD2"},"20061122" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061129"
		If !SmExistVer( "20061129" )
			Processa({|| SmAuxChkVer({"SA1"},"20061129" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061213"
		If !SmExistVer( "20061213" )
			Processa({|| SmAuxChkVer({"SC8"},"20061213" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070104"
		If !SmExistVer( "20070104" )
			Processa({|| SmAuxChkVer({"SA1"},"20070104" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070112"
		If !SmExistVer( "20070112" )
			Processa({|| SmAuxChkVer({"SAF"},"20070112" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070123"
		If !SmExistVer( "20070123" )
			Processa({|| SmAuxChkVer({"SF4","SA1"},"20070123" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070302"
		If !SmExistVer( "20070302" )
			Processa({|| SmAuxChkVer({"SA1"},"20070302" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070314"
		If !SmExistVer( "20070314" )
			Processa({|| SmAuxChkVer({"SE1","SA1"},"20070314" )},"Processando atualizações") //"Processando atualizacoes ..."
			If !lIsRm
				UpdSEA()			
			EndIf
		EndIf
	EndIf
	
	If cVersaoDic >= "20070319"
		If !SmExistVer( "20070319" )
			Processa({|| SmAuxChkVer({"SE5"},"20070319" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070320"
		If !SmExistVer( "20070320" )
			Processa({|| SmAuxChkVer({"SD2","SC6"},"20070320" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070322"
		If !SmExistVer( "20070322" )
			Processa({|| SmAuxChkVer({"SB1"},"20070322" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070327"
		If !SmExistVer( "20070327" )
			Processa({|| SmAuxChkVer({"SA1"},"20070327" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070403"
		If !SmExistVer( "20070403" )
			Processa({|| SmAuxChkVer({"SA1","SA2"},"20070403" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070404"
		If !SmExistVer( "20070404" )
			Processa({|| SmAuxChkVer({"SD3"},"20070404" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070411"
		If !SmExistVer( "20070411" )
			Processa({|| SmAuxChkVer({"SB1","SC1","SC8","SB2","SB9","SD1","SD3","SC2","SC6","SD4","SD2"},"20070411" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSAG()
		EndIf
	EndIf
	
	If cVersaoDic >= "20070615"
		If !SmExistVer( "20070615" )
			Processa({|| SmAuxChkVer({"SA1","SF1"},"20070615" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070626"
		If !SmExistVer( "20070626" )
			Processa({|| SmAuxChkVer({"SD2"},"20070626" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070702"
		If !SmExistVer( "20070702" )
			Processa({|| SmAuxChkVer({"SF2"},"20070702" )},"Processando atualizações") //"Processando atualizacoes ..."
			UPDSF2()
		EndIf
	EndIf
	
   If !lIsRm
		If cVersaoDic >= "20070711"
			If !SmExistVer( "20070711" )
				Processa({|| SmAuxChkVer({"SA1","SE1","SE3","SFE","SEP","SE5","SC7","SFH","SF1","SC5","SFB","SEK","SEL","SF2"},"20070711" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1()
			EndIf
		EndIf  	
	EndIf
			
	If cVersaoDic >= "20070717"
		If !SmExistVer( "20070717" )
			Processa({|| SmAuxChkVer({"SC6","SD2"},"20070717" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
   
	If !lIsRm
	  	If cVersaoDic >= "20070718"
			If !SmExistVer( "20070718" )
				Processa({|| SmAuxChkVer({"SX5","SE4","SA6","SE1","SE2","SEP","SE5","SE8","SEK","SEL","SEI","SEJ","SEN"},"20070718" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	EndIf
			
	If cVersaoDic >= "20070720"
		If !SmExistVer( "20070720" )
			If lIsRm
				dbselectarea("SA1")
				SA1->(dbsetorder(1))
				SA1->(dbGotop())
				Processa({|| SmAuxChkVer({"SA1","SE1","SE3","SFE","SEP","SE5","SC7","SFH","SF1","SC5","SFB","SEK","SEL","SF2","SC6","SC8","SD1"},"20070720" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1()
			Else
				SA1->(dbsetorder(1))
				SA1->(dbGotop())
				While SA1->(!Eof())
					aAdd (cArray,{SA1->A1_PESSOA, SA1->A1_CLIENTE, SA1->A1_FORNEC, SA1->A1_VEND})
					SA1->(dbSkip())
				EndDo
				Processa({|| SmAuxChkVer({"SA1","SC6","SC8","SD1"},"20070720" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1R()			
			EndIf
		EndIf
	EndIf 

   If !lIsRm
	  	If cVersaoDic >= "20070726"
			If !SmExistVer( "20070726" )
				Processa({|| SmAuxChkVer({"SE4","SA6"},"20070726" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	
	  	If cVersaoDic >= "20070731"
			If !SmExistVer( "20070731" )
				Processa({|| SmAuxChkVer({"SEQ","SER"},"20070731" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	EndIf
			
	If cVersaoDic >= "20070806"
		If !SmExistVer( "20070806" )
			Processa({|| SmAuxChkVer({"SD2","SD1","SE1","SC6","SE5","SE2"},"20070806" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	If cVersaoDic >= "20070815"
		If !SmExistVer( "20070815" )
			Processa({|| SmAuxChkVer({"SA1"},"20070815" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	If cVersaoDic >= "20070817"
		If !SmExistVer( "20070817" )
			Processa({|| SmAuxChkVer({"SF3"},"20070817" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	If cVersaoDic >= "20070818"
		If !SmExistVer( "20070818" )
			Processa({|| SmAuxChkVer({"SER","SE2"},"20070818" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
   
   If !lIsRm
		If cVersaoDic >= "20070822"
			If !SmExistVer( "20070822" )
				SX5->( dbSetOrder(1) )
				If SX5->( MsSeek(xFilial("SX5")+"61"+"20") )
					RecLock("SX5",.F.)
					dbDelete()
					MsUnlock()
				EndIf
				Processa({|| SmAuxChkVer({"SE1"},"20070822" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf   
		EndIf
	EndIf
		
	If cVersaoDic >= "20070823"
		If !SmExistVer( "20070823" )
			Processa({|| SmAuxChkVer({"SA1"},"20070823" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSA12308()//Alterado para migração do SuperGestão. Rafael Almeida
		EndIf   
	EndIf
	
	If cVersaoDic >= "20070829"
		If !SmExistVer( "20070829" )
			Processa({|| SmAuxChkVer({"SE2","SER","SF3"},"20070829" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	
	If cVersaoDic >= "20070905" //ATUALIZACAO EXECUTADA NO PERIODO QUE A CFOP FOI ALTERADA - FORAM TIRADAS VARIOS REGISTROS QUE POSSUIAM 3 DIGITOS - OS REGISTROS RELACIONADOS COM ELES FICARÃO COM "0000 - SEM CFOP"
		If !SmExistVer( "20070905" )
			Processa({|| SmAuxChkVer({"SFF","SD1","SD2","SFF","SF4"},"20070905" )},"Processando atualizações") //"Processando atualizacoes ..."
			DltTB050907() //apaga todos os dados da tabela de cfop e a cria novamente
			UpdTB050907() //atualiza todos os codigos da tabela de cfop da tabela relacionada
			
		EndIf   
	EndIf
	

	If !lIsRm
		If cVersaoDic >= "20070926"
			If !SmExistVer( "20070926" )
				Processa({|| SmAuxChkVer({"SE2"},"20070926" )},"Processando atualizações") //"Processando atualizacoes ..."
				SE2->(dbGoTop())
				While !SE2->(Eof())
					RecLock("SE2",.F.)
					SE2->E2_CNAB := IIf(Empty(SE2->E2_CNAB),"2",SE2->E2_CNAB)
					MsUnlock()
					SE2->(dbSkip())
				EndDo
			EndIf   
		EndIf	
	
		// Modificacao - Rodrigo Aquino 09/10/2007- não foi modificada nenhuma versão do dicionario
		If !SmExistVer( "20071009" )
			Processa({|| SmAuxChkVer({""},"20071009" )},"Processando atualizações") //"Processando atualizacoes ..."
			SX5->(dbGoTop())   
			SX5->(dbsetorder(1))
			If SX5->(dbseek(xfilial("SX5")+"5811"))
				SX5->(RecLock("SX5",.F.))
				SX5->(dbdelete())
				SX5->(MsUnlock())
			EndIf
	   EndIf
	   
	   If cVersaoDic >= "20071015"
			If !SmExistVer( "20071015" )
				Processa({|| SmAuxChkVer({"SE2"},"20071015" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf   
		EndIf	
	EndIf
	
	/* atualizando campo Incide PIS e COFINS nos parametros da TES */	
	If cVersaoDic >= "20080226"
		If !SmExistVer( "20080226" )
			Processa({|| SmAuxChkVer({"SF4"},"20080226" )},"Processando atualizações") //"Processando atualizacoes ..."			
			UpdTES2602() //depois de incluir o campo, atualizaremos o conteudo
		EndIf   
	EndIf

	/* atualizando campos  da SA1 relacionados a limite de credito*/	
	If cVersaoDic >= "20080227"
		If !SmExistVer( "20080227" )
			Processa({|| SmAuxChkVer({"SA1"},"20080227" )},"Processando atualizações") //"Processando atualizacoes ..."			
			UpdSA1Cred() //depois de incluir o campo, atualizaremos o conteudo
		EndIf   
	EndIf       
	
	/* atualizando os campos das tabelas - "CTT","CTJ","SDE","SE1","SE2" */	
	If cVersaoDic >= "20080305"
		If !SmExistVer( "20080305" )
			Processa({|| SmAuxChkVer({"CTT","CTJ","SDE","SE1","SE2"},"20080305" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf    

	/* atualizando os campos da tabela - "SC5" */		
	If cVersaoDic >= "20080313"
		If !SmExistVer( "20080313" )
			Processa({|| SmAuxChkVer({"SC5"},"20080313" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf   
	
	/* atualizando os campos das tabelas que possuem algo relacionado com data - Dtos */		
	If cVersaoDic >= "20080326"
		If !SmExistVer( "20080326" )
			Processa({|| SmAuxChkVer({"SE1", "SE2", "SE3", "SEP", "SM2", "SE5", "SE8", "SC0", "SC7", "SF1", "SD1", "SD3", "SD2", "SB9", "SC5", "SEK", "SEL", "SFE", "SF2", "SC2", "SD4", "SDE", "SB7"},"20080326" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf   
	
	/* atualizando os indices das tabelas de Contas a Pagar e Receber */		
	If cVersaoDic >= "20080404"
		If !SmExistVer( "20080404" )
			Processa({|| SmAuxChkVer({"SE1", "SE2"},"20080404" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf   	
	         
	/* atualizando todos indices das tabelas - atualizacoes encontradas no treinamento de Maio 08 */		
	If cVersaoDic >= "20080513"
		If !SmExistVer( "20080513" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080513" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando todos indices das tabelas - Versao com Filial - 02/06/2008 */		
	If cVersaoDic >= "20080602"
		If !SmExistVer( "20080602" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080602" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSEFilO({"SE1", "SE2", "SE5", "SE3", "SEN", "SER"})
		EndIf   
	EndIf

	/* atualizando da tabela SB1* - Criacao do campo descrição auxiliar no cadastro de produto */
	If cVersaoDic >= "20080606"
		If !SmExistVer( "20080606" )
			Processa({|| SmAuxChkVer({"SB1"},"20080606" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	/* atualizando tabela SD9/SF1/SF2 para Controle de Numeração de Documentos - 10/06/2008 */	
	If cVersaoDic >= "20080610"
		If !SmExistVer( "20080610" )
			Processa({|| SmAuxChkVer({"SD9","SF1","SF2"},"20080610" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando tabela SF1/SD1/SF2/SD2/SD9 para Disponibilizar campos referentes a impostos (valor e base) nos Documentos de Entrada e Saida - 11/06/2008 */	
	If cVersaoDic >= "20080611"
		If !SmExistVer( "20080611" )
			Processa({|| SmAuxChkVer({"SF1","SD1","SF2","SD2","SD9"},"20080611" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf	

	/* atualizando tabela SC9/SC6 - 18/06/2008 */			
	If cVersaoDic >= "20080618"
		If !SmExistVer( "20080618" )
			Processa({|| SmAuxChkVer({"SC9","SC6"},"20080618" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf	
	
	/* atualizando tabela CTT/SED/SA6/SA1/SB1/SC2/CTJ - 30/06/2008 */			
	If cVersaoDic >= "20080630"
		If !SmExistVer( "20080630" )
			Processa({|| SmAuxChkVer({"CTT","SED","SA6","SA1","SB1","SC2","CTJ","SF4","SC7","SC6","SB7","SE1","SE2","SE3","SE5","SEA","SEN","SER"},"20080630" )},"Processando atualizações") //"Processando atualizacoes ..."
			//Deleta pergunta para criar novamente
			FDelSX1("M1A200")
			//Atualiza campo ATIVO no cadastro de Pessoa e Produto
			FAtuAti()
			//Atualiza Estado EX no SA8
			FAtuSA8()
			//Atualiza campo de Frete ICM no SF4
			FAtuFre()
		EndIf   
	EndIf		

	/* atualizando todos indices das tabelas - atualizacoes release 1.1 */		
	If cVersaoDic >= "20080825"
		If !SmExistVer( "20080825" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080825" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando tabelas SE1/SE2/SE5/SF1 */		
	If cVersaoDic >= "20080910"
		If !SmExistVer( "20080910" )
			Processa({|| SmAuxChkVer({"SE1","SE2","SE5","SF1"},"20080910" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando tabelas SF2 - campo F2_EST */		
	If cVersaoDic >= "20080916"
		If !SmExistVer( "20080916" )
			Processa({|| SmAuxChkVer({"SF2"},"20080916" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
		/* atualizando tabela  - 24/09/2008 - Atualização 17  */
	If cVersaoDic >= "20080924"
		If !SmExistVer( "20080924" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080924" )},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualiza campo C5_ORIGEM para Pedido de Venda
			FAtuOriSC5()
			//Apenda campos de FATURA no layout de impressão
			FAtuLayFat()
			FDelSX1("EXPNFS")
			FRetSF4()
			FAtuSAG()
		EndIf   
	EndIf
		
	//NFP e Fiscal
	If cVersaoDic >= "20081001"
		If !SmExistVer( "20081001" )
			Processa({|| SmAuxChkVer({"SFZ"},"20081001" )},"Processando atualizações")  //"Processando atualizacoes ..."
			FClose(FCreate("flagsf3.txt"))
			FAltSF3SFZ()			
			FErase("flagsf3.txt")
			FVerCompar()
			Processa({|| SmAuxChkVer({"SF2","SF1","SF3","SFT","SF4","SX5","SA1","SC5"},"20081001" )},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuLvrTes()
			Select("SFT")
			Select("SF3")
			Select("SX5")
		EndIf   
	EndIf

	//B2_QAtu
	If cVersaoDic >= "20081114"
		If !SmExistVer( "20081114" )
			Processa({|| SmAuxChkVer({"SC6"},"20081114" )},"Processando atualizações")  //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	//Verifica inconsistências na base quanto a existir rateio no SDE e nao existir o título
	If cVersaoDic >= "20081201"
		If !SmExistVer( "20081201" )
			//Somente para criar o UP
			Processa({|| SmAuxChkVer({"SE1"},"20081201" )},"Processando atualizações")  //"Processando atualizacoes ..."
			Processa({|| FAtuRateio()},"Processando atualizações")  //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/* atualizando tabela  - R2  */
	If cVersaoDic >= "20081209"
		If !SmExistVer( "20081209" )
			Processa({|| SmAuxChkVer(FAllTables(),"20081209" )},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuSAG()//CORREÇÃO DO Controle de qualidade, Path-Anterior
			FAtuSF4()			
			FDelSX1("M4M010")
			FDelSX1("IMP_NF")
			FDelSX1("M1C170")
			FDelSX1("M200FI")
			FDelSX1("M210FI")
			SMPergunte("IMP_NF",, .F.)
		EndIf   
	EndIf  

	/*Correcoes de impostos da NFe.*/
	If cVersaoDic >= "20090129"
		If !SmExistVer( "20090129" )
			Processa({|| SmAuxChkVer({"SB1","SF4","SX5"},"20090129" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
    
	//Mashup ST
	If !lIsRm
		If cVersaoDic >= "20090208"
			If !SmExistVer( "20090208" )
				Processa({|| SmAuxChkVer({"SA1"},"20090208" )},"Processando atualizações") //"Processando atualizacoes ..."
				//Atualiza campo A1_TPCGC
				FSA1020809()
			EndIf
		EndIf
	EndIf
		
	/*Patch 28.*/
	If cVersaoDic >= "20090209"
		If !SmExistVer( "20090209" )
			Processa({|| SmAuxChkVer({"SF4"},"20090209" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf

	/*Controle de lote*/
	If cVersaoDic >= "20090203"
		If !SmExistVer( "20090203" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090203" )},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("M3M100")
			FAtuLote()		
		EndIf
	EndIf
	
	/*Patch 34 Formulas e diversos */
	If cVersaoDic >= "20090325"
		If !SmExistVer( "20090325" )
			Processa({|| SmAuxChkVer({"SM4","SD4","SC5","SC6","SF2","SD2"},"20090325")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 35 Veículo no PDV e NFS */
	If cVersaoDic >= "20090406"
		If !SmExistVer( "20090406" )
			Processa({|| SmAuxChkVer({"SC5","SF2"},"20090406")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 37*/
	If cVersaoDic >= "20090413"
		If !SmExistVer( "20090413" )
			Processa({|| SmAuxChkVer({"SD1","SD2","SE1","SC4","SC5","SC6","SC8"},"20090413")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 40 - CONTAS A PAGAR e CONTAS A RECEBER - CONSISTENCIA DAS PK*/
	If cVersaoDic >= "20090428"
		If !SmExistVer( "20090428" )
			Processa({|| SmAuxChkVer({"SE1","SE2"},"20090428")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 43 - Aumento de casas decimais de Custo e Saldo*/
	If cVersaoDic >= "20090505"
		If !SmExistVer( "20090505" )
			Processa({|| SmAuxChkVer({"SB2","SD1","SC8","SD2","SC6","SC1","SD3","SC4","SG1","SC2","SD4","SB7","SC9","SB6","SA5","SB1","SBY","SB9","SBX","SDE","SB4"},"20090505")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	/*Unificação First e Santander.*/
	If cVersaoDic >= "20090601"     
		If !SmExistVer( "20090601" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090601")},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualiza informações do Mashup
			FAtuMashup()
			//RefreshRate no INI
			GIniRefRat()
		EndIf
	EndIf	 
		
	/*Patch 53 - Atualização*/
	If cVersaoDic >= "20090619"
		If !SmExistVer( "20090619" )
			Processa({|| SmAuxChkVer({"SEA","SD3","SA1","SE1","SB1","SX5","SC6","SXV","SDE"},"20090619")},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualização do SEA
			FSEAcomSC5()
			//Atualização do SDE
			FSDEcomSF2()
		EndIf
	EndIf
	
	//Patch 56
	If cVersaoDic >= "20090626"
		If !SmExistVer( "20090626" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090626")},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuTabPrc()
		EndIf
	EndIf		
			
	// Tratamento nas ocorrências do CNAB. Rafael Almeida
	If cVersaoDic >= "20090707"     
		If !SmExistVer( "20090707" )
			Processa({|| SmAuxChkVer({"SEN","SE1","SE2","SEM","SEI","SEQ","SE4","SEG","SEJ","SEO","SEX"},"20090707")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf

	/*Patch 58 - Comissão de Vendedor*/
	If cVersaoDic >= "20090720"
		If !SmExistVer( "20090720" )
			Processa({|| SmAuxChkVer({"SE1","SE2","SF2","SC5","SE3","SE5"},"20090720")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf

	/* Release 3 */
	If cVersaoDic >= "20090819"
		If !SmExistVer( "20090819" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090819")},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuSAG() //CORREÇÃO DO Controle de qualidade, Path-Anterior  
			FZapSX5()                 
			CreateSx5()
		EndIf
	EndIf

	/* NFS-e */
	If cVersaoDic >= "20090904"
		If !SmExistVer( "20090904" )
			Processa({|| SmAuxChkVer({"SF2","SF1"},"20090904")},"Processando atualizações") //"Processando atualizacoes ..."
			FLibSX598()
		EndIf
	EndIf
	// Criação do campo A1_SUFRAMA.	 Rafael Almeida	                    
	If cVersaoDic >= "20090910"
		If !SmExistVer( "20090910" )
			Processa({|| SmAuxChkVer({"SA1"},"20090910")},"Processando atualizações") //"Processando atualizacoes ..."
		
		EndIf
	EndIf
	
	// Data de validade no controle de lote e alteração do lote para a estrutura de um determinado produto. Rafael Almeida Patch 61
	If cVersaoDic >= "20090930"
		If !SmExistVer( "20090930" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090930")},"Processando atualizações") //"Processando atualizacoes ..."        
			FAtuDtFb()//Atualiza a data de fabricação do lote. Rafael Almeida
			FDelSX1("M3C340")//Deleta pergunta do relatório "Poder de/Em Terc." para criar novamente. Fluvio
			FDelSX1("M3C050")//Deleta as perguntas do relatorios de saldos em estoque. Rafael Almeida
		EndIf
	EndIf
	
	If cVersaoDic >= "20091015"
		If !SmExistVer( "20091015" )
			Processa({|| SmAuxChkVer({"SX5","SB1","SF3","SFT"},"20091015")},"Processando atualizações") //"Processando atualizacoes ..."        
			FAtuB1Ori()
		EndIf
	EndIf
	
	If cVersaoDic >= "20091027"
		If !SmExistVer( "20091027" )
			Processa({|| SmAuxChkVer({"SA1"},"20091027")},"Processando atualizações") //"Processando atualizacoes ..."        
			FAtuB1Ori()
		EndIf
	EndIf	

	//NFS-e Rafael Almeida 29/10/2009
	If cVersaoDic >= "20091030"
		If !SmExistVer( "20091030" )
			Processa({|| SmAuxChkVer({"SF4","SB1","SF2","SC5"},"20091030")},"Processando atualizações") //"Processando atualizacoes ..."        
			FAtuNfse()
		EndIf
	EndIf

	//waldir de oliveira, percentual de desconto
	If cVersaoDic >= "20091103"
		If !SmExistVer( "20091103" )
			Processa({|| SmAuxChkVer(FAllTables(),"20091103")},"Processando atualizações") //"Processando atualizacoes ..."        
			FAtuB1Ori()
		EndIf
	EndIf		
	
	If cVersaoDic >= "20091104"
		If !SmExistVer( "20091104" )
			Processa({|| SmAuxChkVer({"SB6,SE1","SE2"},"20091104")},"Processando atualizações") //"Processando atualizacoes ..."        
			//Deleta pergunta para criar novamente
			FDelSX1("M1M130")
			FDelSX1("M3C340")
		EndIf
	EndIf

	If cVersaoDic >= "20091126"
		If !SmExistVer( "20091126" )
			Processa({|| SmAuxChkVer({"SC6",'SD1','SD2',"SB1"},"20091126")},"Processando atualizações") //"Processando atualizacoes ..."        
			FDelSX1("M4C030")//Deleta pergunta do relatório de notas de saída
		EndIf
	EndIf		

	If cVersaoDic >= "20091217"
		If !SmExistVer( "20091217" )
			Processa({|| SmAuxChkVer({"SC6",'SD1','SD2',"SB1","SE5"},"20091217")},"Processando atualizações") //"Processando atualizacoes ..."        
			FMashupRAIS()
		EndIf
	EndIf		
	//Apontamento da ordem de serviço. Rafael Almeida 20/12/09
	If cVersaoDic >= "20091229"
		If !SmExistVer( "20091229" )
			Processa({|| SmAuxChkVer({"AB6","AB8","AB9","AA5","SX5","SF2","SC8"},"20091229")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf

	If cVersaoDic >= "20100106" //ajuste no campo C5_EMISSAO/F2_EMISSAO para permitir alteracao apos a inclusao Wellington
		If !SmExistVer( "20100106" )
			Processa({|| SmAuxChkVer({"SC5","SF2","SC8"},"20100106")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf		
		
	If cVersaoDic >= "20100107" //Wilson
		If !SmExistVer( "20100107" )
			Processa({|| SmAuxChkVer({"SF2"},"20100107")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf		          
	
	If cVersaoDic >= "20100115" //Rafael Almeida - Criado indice novo para ordenar o inventário por produto.
		If !SmExistVer( "20100115" )
			Processa({|| SmAuxChkVer({"SB7"},"20100115")},"Processando atualizações") //"Processando atualizacoes ..."        
			FDelSX1("MTR900")
			FDelSX1("MTR910")
		EndIf
	EndIf		
	
	If cVersaoDic >= "20100111" //Comissão por produto e cliente. Rafael Almeida. 11/01/2010
		If !SmExistVer( "20100111" )
			Processa({|| SmAuxChkVer({"SA1","SB1","SC5","SC6","SF2","SD2","SE3"},"20100111")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf
	
	If cVersaoDic >= "20100120" //Ajustes de Lote na tabela de Saldo de Poder3 (SB6)
		If !SmExistVer( "20100120" )
			//SmAuxChkVer - somente para gerar a UP. 
			Processa({|| SmAuxChkVer({"SB6"},"20100120")},"Processando atualizações") //"Processando atualizacoes ..."        		
			FLoteSB6()
			FLoteSB2()
			FLoteSC6()
			FLoteSD2()
			FLoteSD3()
			FLoteSB62()
			FLoteSB9()
			FDelSX1("M3C340")
		EndIf
	EndIf			  
	
	If cVersaoDic >= "20100121" //Criacao do campo email nfe wellington
		If !SmExistVer( "20100121" )
			Processa({|| SmAuxChkVer({"SA1"},"20100121")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf		      		

	If cVersaoDic >= "20100127" //Criacao dos campos C8_BASEDUP e C8_VALBRUT
		If !SmExistVer( "20100127" )
			Processa({|| SmAuxChkVer({"SC8"},"20100127")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf
	
	If cVersaoDic >= "20100211" // Data e hora de saida. WILSON JORGE TEDOKON 11/02/2010
		If !SmExistVer( "20100211" )
			Processa({|| SmAuxChkVer({"SC5","SF2"},"20100211")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf

	If cVersaoDic >= "20100222" //criacao de indices para relacionamento de pedidos x notas fiscais ( entrada e saída ) Wellington 22/02/2010
		If !SmExistVer( "20100222" )
			Processa({|| SmAuxChkVer({"SC9","SD1"},"20100222")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf


	If cVersaoDic >= "20100224" //recricao do grupo de perguntas do relatorio de pedidos Wellington 24/02/2010
		If !SmExistVer( "20100224" )
			Processa({|| SmAuxChkVer({"SC5"},"20100224")},"Processando atualizações") //"Processando atualizacoes ..."        
			FDelSX1("IMPPED")			
		EndIf
	EndIf
	
	If cVersaoDic >= "20100226" //Segunda Unidade de Medida - Rafael Almeida.
		If !SmExistVer( "20100226" )                    
			Processa({|| SmAuxChkVer({"SB1","SB4","SC1","SC4","SC8","SC6","SD1","SD2","SC2","SD3"},"20100226")},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("IMPPED")
			FDelSX1("M2C050")        
		EndIf
		
	EndIf   

	If cVersaoDic >= "20100303"
		If !SmExistVer( "20100303" )
			Processa({|| SmAuxChkVer({"SD1","SD2"},"20100303")},"Processando atualizações") //"Processando atualizacoes ..." 
			FDelSX1("m1c220")
			FDelSX1("PonPed")
		EndIf
	EndIf

	If cVersaoDic >= "20100308" //Criação do campo F4_DESPICM para definir se a despesa incide na base do ICM / F4_BSICMST para informar a redução da base de icms substituição tributaria.
		If !SmExistVer( "20100308" )
			Processa({|| SmAuxChkVer({"SF4"},"20100308")},"Processando atualizações") //"Processando atualizacoes ..."        
			F4_DESPICM() // Atualiza o campo F4_DESPICM
			Processa({|| RepVBrtIt()} ,"Processando atualizações") //"Processando atualizacoes ..."		
		EndIf
	EndIf

	If cVersaoDic >= "20100317" //Itens do tipo de serviço. Rafael Almeida.
		If !SmExistVer( "20100317" )
			Processa({|| SmAuxChkVer({"AA6"},"20100317")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf

	If cVersaoDic >= "20100319" //Wellington - so apagando sx1 do relatorio de pedidos
		If !SmExistVer( "20100319" )
			//WILSON - Atualiza SD4 alteração na quantidade de casas decimais do campo D4_QSUSP
			Processa({|| SmAuxChkVer({"SD1","SD2","SD4"},"20100319")},"Processando atualizações") //"Processando atualizacoes ..." 
			FDelSX1("M4C120")
		EndIf
	EndIf
	If cVersaoDic >= "20100419" //Wellington - Apagando F2_BASEDUP de notas fiscais de devolucao
		If !SmExistVer( "20100419" )
			Processa({|| SmAuxChkVer({"SF2","SC5"},"20100419")},"Processando atualizações") //"Processando atualizacoes ..." 
			ZerDupDev()	
		EndIf
	EndIf

	If cVersaoDic >= "20100420" //Wellington - apagando a tabela de tipos de cnab
		If !SmExistVer( "20100420" )
			Processa({|| SmAuxChkVer({"SX5"},"20100420")},"Processando atualizações") //"Processando atualizacoes ..." 
			SX5->( dbSetOrder(1) )
			If SX5->( MsSeek(xFilial("SX5")+"58"+"03") )
				RecLock("SX5",.F.)
				dbDelete()
				MsUnlock()
			EndIf
			//as duas tabelas estao repetidas, por prevencao apago as duas para serem recriadas ambas corretamente
			If SX5->( MsSeek(xFilial("SX5")+"58"+"03") )
				RecLock("SX5",.F.)
				dbDelete()
				MsUnlock()
			EndIf
			FDelSX1("M4C030") //exclui o pergunte
		EndIf
	EndIf

	If cVersaoDic >= "20100430" //Frasson - Criado novo campo B4_ORIGEM e alterado lista de opções campo B4_RASTRO e tamanho da mascara do campo B1_CONV e mascara na B4_CONV
		If !SmExistVer( "20100430" )
			Processa({|| SmAuxChkVer({"SB1","SB4"},"20100430")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf		          

	If cVersaoDic >= "20100520" //Wellington - Criando campo F4_ISSST - A1_CODSIAF - B1_CNAE
		If !SmExistVer( "20100520" )
			Processa({|| SmAuxChkVer({"SF4","SA1","SB1"},"20100520")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    
	
	If cVersaoDic >= "20100610"
		//Frasson - Atualizando grupo de perguntas - 10/06/2010
		If !SmExistVer( "20100610" )
			FDelSX1("CFG049")
		EndIf   
	EndIf		

	If cVersaoDic >= "20100616" //Frasson - Campo A2_END de 40 para 60 posicoes
		If !SmExistVer( "20100616" )
			Processa({|| SmAuxChkVer({"SA2","SC6"},"20100616")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20100628" //Frasson - Novo campo A1_TRANSP
		If !SmExistVer( "20100628" )
			Processa({|| SmAuxChkVer({"SA1"},"20100628")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf 
	EndIf     
	
 	If cVersaoDic >= "20100630" //Frasson - Ajusta o flag do campo E1_RATEIO E E2_RATEIO
  		If !SmExistVer( "20100630" )
    		Processa({|| SmAuxChkVer({""},"20100630" )},"Processando atualizações") //"Processando atualizacoes ..."
      		Processa({|| UpdRateio()} ,"Processando atualizações") //"Processando atualizacoes ..."             
        EndIf
	Endif

	If cVersaoDic >= "20100802" //Alteracao no Indice para a Tabela SAZ - Contas de Favorecidos no Cadastro de Pessoas
		If !SmExistVer( "20100802" )

			#IFDEF TOP
				TcInternal(60,"SAZ|SAZ1")
			#ELSE
				If File(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ.DTC")
					__CopyFile(	(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ.DTC"),;
							 	(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ_OLD.DTC"))
					Ferase(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ.DTC")			

					If File(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ.CDX")
						Ferase(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SAZ.CDX")			
					EndIf
					cNewArq := "\DATA\SAZ_OLD.DTC"
	
					dbUseArea(.F.,'CTREE',cNewArq,"SAZOLD",.F.,.F.)		
					dbSelectArea("SAZOLD")
	
					DbSelectArea("SAZ")
					Append From SAZOLD 
				EndIf
			#ENDIF

			Processa({|| SmAuxChkVer({""},"20100802")},"Processando atualizações") //"Processando atualizacoes ..."        
		EndIf
	EndIf

	If cVersaoDic >= "20100811" .And. FWGetProduct() $ "ST"
		If !SmExistVer( "20100811" )
			Processa({|| SmAuxChkVer({""},"20100811")},"Processando atualizações") //"Processando atualizacoes ..." 
			MascEnt()
		EndIf 
	EndIf     	

	If cVersaoDic >= "20100816"
		If !SmExistVer( "20100816" )
			Processa({|| SmAuxChkVer({""},"20100816")},"Processando atualizações") //"Processando atualizacoes ..." 
			FDelSX1("M4C040")
		EndIf
	EndIf
	
	If cVersaoDic >= "20100817"
		If !SmExistVer( "20100817" )
			Processa({|| SmAuxChkVer({""},"20100817")},"Processando atualizações") //"Processando atualizacoes ..." 
			FDelSX1("M1M130")
		EndIf
	EndIf

	If cVersaoDic >= "20100820" //Frasson - Campo F1_OK para selecionar Doc. Entrada para Conhecimento de Frete
		If !SmExistVer( "20100820" )
			Processa({|| SmAuxChkVer({"SF1","SD1","SF8"},"20100820")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    
	         
	If cVersaoDic >= "20100908"
		If !SmExistVer( "20100908" )
			Processa({|| SmAuxChkVer({"SF2","SF3"},"20100908")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    
	
	If cVersaoDic >= "20100909"  // Wilson - Criação do campo F4_DESCOND - Para tratamento do desconto condicional
		If !SmExistVer( "20100909" )
			Processa({|| SmAuxChkVer({"SF4"},"20100909")},"Processando atualizações") //"Processando atualizacoes ..." 
			F4_DESCOND()
		EndIf
	EndIf    
	
	If cVersaoDic >= "20100914"  // Frasson - Criação dos campos C5_MUNPRES, C5_DESCMUN, F2_MUNPRES, F2_DESCMUN - Utilizado em Nota Fiscal Prestacao Serviços Campinas
		If !SmExistVer( "20100914" )
			Processa({|| SmAuxChkVer({"SC5","SF2"},"20100914")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20100920"  // Frasson - CAMPOS AB7_DESPRO e AB8_DESPRO - Permitir digitar nova descricao no modulo de orçamentos e ajuste no tamanho para 100 carac
		If !SmExistVer( "20100920" )
			Processa({|| SmAuxChkVer({"AB7","AB8"},"20100920")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20100930"  // Frasson - NOVO INDICE (12) PARA A TABELA SE1 - CAMPO E1_SEUNUM
		If !SmExistVer( "20100930" )
			Processa({|| SmAuxChkVer({"SE1","SEG"},"20100930")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20101001"  // Frasson - CAMPO E1_VALURRF - Tornar Visual
		If !SmExistVer( "20101001" )
			Processa({|| SmAuxChkVer({"SE1"},"20101001")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20101006"  // WILSON - CAMPO C8_OBS aumentou para 80 posições
		If !SmExistVer( "20101006" )
			Processa({|| SmAuxChkVer({"SC8"},"20101006")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	If cVersaoDic >= "20101203"  // Frasson - NOVO INDICE (2) PARA A TABELA SX5 - CAMPO X5_FILIAL + X5_CHAVE
		If !SmExistVer( "20101203" )
			// Remove todos os registros da tabela SX5
			dbSelectArea("SX5")
			dbSetOrder(1) 
		    dbSeek(xFilial("SX5") + "00")

			Do While !Eof()
				If SX5->X5_TABELA == "00"
					RecLock("SX5",.F.)
					dbDelete()
					MsUnlock()
				Endif
				
				dbSkip()
			Enddo
			
			// Inclui novos registros na tabela SX5
			CreateSX5()
			
			// Inclui novo indice na tabela SX5
			Processa({|| SmAuxChkVer({"SX5"},"20101203")},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    

	cDataAtu := "20110110"

	If cVersaoDic >= cDataAtu  // Exclusao do parametro do recalculo de saldos
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
			FDelSX1("M3M100")
		EndIf
	EndIf    

	cDataAtu := "20110114"

	If cVersaoDic >=  cDataAtu // Criacao do campo F4_CSOSN
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4","SF2","SD2","SC5","SC6","SF1","SD1","SC7","SC8","SWN"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf    
	
                                
	cDataAtu := "20110302"

	If cVersaoDic >=  cDataAtu // Ajuste na tabela SA1 e SFZ 
		If !SmExistVer( cDataAtu )
			#IFDEF TOP
				TcInternal(60,"SFZ|SFZ1")
			#ELSE
				If File(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ.DTC")
					__CopyFile(	(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ.DTC"),;
							 	(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ_OLD.DTC"))

					Ferase(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ.DTC")			

					If File(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ.CDX")
						Ferase(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")+"\DATA\SFZ.CDX")			
					EndIf
					cNewArq := "\DATA\SFZ_OLD.DTC"
	
					dbUseArea(.F.,'CTREE',cNewArq,"SFZOLD",.F.,.F.)		
					dbSelectArea("SFZOLD")
	
					DbSelectArea("SFZ")
					Append From SFZOLD 
				EndIf

			#ENDIF
			Processa({|| SmAuxChkVer({"SFZ","SA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
			Ac_Simples()
		EndIf
	EndIf

	cDataAtu := "20110310"

	If cVersaoDic >=  cDataAtu // Ajuste na tabela SDE
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SDE","SG1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
			Ac_Rateio()
		EndIf
	EndIf
	
	// WILSON JORGE TEDOKON		
	cDataAtu := "20110311"

	If cVersaoDic >= cDataAtu  // Atualização para a versão 11
		If !SmExistVer( cDataAtu )
			//-------------------------------------------------------------------------------------------------------------------
			//Alterado em 05/07/2012 - Leno
			//------------------------------------------------------------------------------------------------------------------
			// Verificação do campo de filial na tabela SX6 para evitar erros ao criar campos novos na estrutura da tabela SF2.
			// Não é necessário verificar o tamanho do numero do documento, uma vez que a atualização da estrutura no campo de 
			// filial também arruma o n° do documento, tornando a verificação redundante.
			//-------------------------------------------------------------------------------------------------------------------  
			DbSelectArea("SX6")
			lProcFil := Len(X6_FIL) == 2 // Verifica se é necessário executar a atualização da filial
			lProcDoc := lProcFil			 // Verifica se é necessário executar a atualização dos campos documentos
			
			aTables := FAllTables()
			
			Processa({|| SmAuxChkVer(aTables,cDataAtu )},"Processando atualizações da estrutura de dados, essa operação pode demorar um pouco...") //"Processando atualizacoes ...
			//Criar função para excluir indices
			Processa({|| DelIndex(aTables)},"Excluindo indices..") //"Processando atualizacoes ...
			
			If lProcFil
		 		Processa({|| FTUPDFilias(FAllTables())},"Atualizando campo FILIAL , essa operação pode demorar um pouco...") //"Processando atualizacoes ...
		 	EndIf
			If lProcDoc
				Processa({|| FTUPDDoc()},"Atualizando os campos Documento, essa operação pode demorar um pouco...") //"Processando atualizacoes ...
			EndIf

			Processa({|| FTUPDSX6()},"Atualizando a tabela de parâmetros(SX6)...") //"Processando atualizacoes ...
			
			FDelSX1("M2C040")
			FDelSX1("M2C116")
			FDelSX1("IMPRNF")
			FDelSX1("IMPBOL")
			FDelSX1("EXPNFS")
			FDelSX1("M1C040")
			FDelSX1("M1C050")
			FDelSX1("M1C060")
			FDelSX1("M1C180")
			FDelSX1("IMPRPS")
			FDelSX1("M1C150")
			FDelSX1("M1C160")
			FDelSX1("IMP_NF")
			FDelSX1("M4C030")
			FDelSX1("M4M110")
			FDelSX1("M1M240")
			FDelSX1("M1M260")			
			
			// Renomeia os arquivos que salva parâmetros informados no parambox.
			aFiles := Directory("profile\*.prb", "D")
			For nI := 1 to Len(aFiles)
				If FRename("profile\"+aFiles[nI][1], "profile\v10_" + aFiles[nI][1]) <> 0
					ConOut("Não foi possível renomear o arquivo \\profile\" + aFiles[nI][1])
				EndIf
			Next nI
		EndIf
	EndIf

	cDataAtu := "20110329"
	If cVersaoDic >=  cDataAtu // Ajuste na tabela de cabecalho de pedidos e nota fiscal para criar campo uf e local de embarque
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"DA0"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
			DbSelectArea("DA0")
			DA0->(dbSetOrder(1))
			If DA0->(!dbSeek(xFilial("DA0")+"001"))
				FAtuTabPrc()
			EndIf
		EndIf
	EndIf
	
	cDataAtu := "20110330"

	If cVersaoDic >=  cDataAtu // Ajuste na tabela de cabecalho de pedidos e nota fiscal para criar campo uf e local de embarque
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5","SF2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
	EndIf 

	cDataAtu := "20110419"

	If cVersaoDic >=  cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
			PedVenOri()
		EndIf		
	EndIf
	cDataAtu := "20110420"

	If cVersaoDic >=  cDataAtu // Criacao de chave unica para a tabela de transacoes programadas
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEP"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..." 
		EndIf
		Ac_SeqSEP()
	EndIf
	cDataAtu := "20110428"

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") 
		FDelSX1("M1M130")
		EndIf	
	EndIf

	cDataAtu := "20110609"

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE3","SE5"},cDataAtu)},"Processando atualizações") 
		EndIf	
	EndIf
	
	cDataAtu := "20110718"
	
	If cVersaoDic >= cDataAtu //David - novo campo C5_NUMVOL F2_NUMVOL - Numeração dos volumes transportados
		If !SmExistVer( "20110718" )
			Processa({|| SmAuxChkVer({"SF2","SC5"},"20110718")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
    
		
	cDataAtu := "20110727"

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SER","SE6","SE1"},cDataAtu)},"Processando atualizações")
			CheqPag() 
		EndIf	
	EndIf

	cDataAtu := "20110822"
	
	If cVersaoDic >= cDataAtu //Wilson - Criação dos campos A1_REGESIM e A1_PERCATM para tratamento do regime simplificado do calculo do ICMS-ST do Mato Grosso.
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
		
	//Verifica se o logotipo esta com o código da empresa 
	cDataAtu := "20110908"

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") 		
			CheqLgTipo()
		EndIf	
	EndIf
	
	cDataAtu := "20110919" //David - Atualiza a tabela Renegociacao de Lancamentos, para criacao do novo campo (EZ_DESCREN - Desconto de Renegociacao)

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEZ"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20110927" //David - Atualizar o tamanho do campo de 06 para 09.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("BolAbe") //Mostra os lançamentos financeiros em aberto   
			FDelSX1("BolPag") //Mostra os lançamentos financeiros baixados 
			FDelSX1("PedCom") //Mostra os pedidos de compra    
			FDelSX1("PedVen") //Mostra os pedidos de venda
			FDelSX1("DocEnt") //Mostra as Notas Fiscais de Entrada  
			FDelSX1("DocSai") //Mostra as Notas Fiscais de Saida	
		EndIf		
	EndIf
	
		cDataAtu := "20111006" //Felipe - Atualizar o campo EA_VENCREA para que a impressão do PV. exiba o vencimento da duplicata.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			VencRea()
		EndIf		
	EndIf
	
	cDataAtu := "20111011" //Guilherme - Atualizar campo C4_CONTATO, C7_CONTATO, C5_CONTATO, A6_CONTATO e A2_CONTATO

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4","SC7","SC5","SA6","SA2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
			
	cDataAtu := "20111014" //Guilherme - Atualizar campo AG_ATIVO

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SAG"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			AtuSAGAtiv()
		EndIf		
	EndIf		
			
	cDataAtu := "20111019" //Felipe - Atualizar o campo XX2_DSCFIL para aumentar o tamanho do campo para 80.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"XX2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf  
	
	cDataAtu := "20111025" //Guilherme - Criar os campos AB6_CONTATO, AB6_OBS, AB6_HISTO

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB6"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf	
	
	cDataAtu := "20111121" //Criacao de novos para para DI

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SWN"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf		
	
	cDataAtu := "20111123" //Guilherme - Criar o campo SB1->B1_CONTA

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf			    
	
	cDataAtu := "20111130" //Sandro - Criacao de novo campo F7_UFBUSCA para tratamento de excecao fiscal com fornecedor do exterior.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF7"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20111207" //David - Criar tabela SZ1 - cadastro de comissão.
	                       //Atualiza a tabela SA1 para criação dos novos campos A1_ALBAIXA e A1_ALEMISS.
	                       //Atualiza a tabela SC6 e SD2 para criação dos novos campos C6_RGCOMIS e D2_RGCOMIS.
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ1","SA1","SC6","SD2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	cDataAtu := "20111215" //Felipe - Atualiza a tabela Saldos em estoque, para criacao do novo campo (B2_QCONT - Saldo Custo Medio)

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf

	cDataAtu := "20111221" 

	If cVersaoDic >= cDataAtu //Guilherme - Criar tabela SZ2 - Rota de Entrega.
                              //Incluido novo campo C5_ROTENTR
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ2","SC5"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf

	cDataAtu := "20111222" //David - Criar campo F2_CHVNFE / F1_CHVNFE e atualiza o tamanho dos campos F2_CODNFE/F1_CODNFE 

	If cVersaoDic >= cDataAtu 

		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF1","SF2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	cDataAtu := "20111226"//David - Alteração no pergunte Ordena por ? Cat. Financeira.

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") 
			FDelSX1("M1C060")
		EndIf	
	EndIf
	
	cDataAtu := "20120102"//David - Alteração do tamanho dos campos E1_COMIS1/E1_COMIS2/E1_COMIS3 de 05 para 06.

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE1"},cDataAtu)},"Processando atualizações") 
		EndIf	
	EndIf
	
	cDataAtu := "20120110"//Guilherme - Cria index na tabela SB1

	If cVersaoDic >=  cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações") 
		EndIf	
	EndIf  
	
	cDataAtu := "2012011" //Sandro - CC-e
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF2","SF1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf

	cDataAtu := "20120130" //Guilherme AB6 - OS
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB6","SB1","SA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20120202" //Guilherme SE6 - Condição de Pagamento
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE6"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
    
	cDataAtu := "20120223" //Felipe SEQ , SEX - Atualiza campo Numero do tamanho 6 para 9 //
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEQ", "SEX"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FTUPDDocHC()
		EndIf		
	EndIf     
	
	cDataAtu := "20120224" //Felipe SEQ , SEX - Atualiza campo Numero do tamanho 6 para 9 //
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FTUPDDocHC()
		EndIf		
	EndIf
	
	cDataAtu := "20120307" //Raphael - Alteração do tamanho do campo WN_NDI de 10 para 12    

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SWN"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FTUPDDocHC()
		EndIf		
	EndIf
	
	cDataAtu := "20120315" //Felipe - Atualiza a tabela Saldos em estoque, para retirada do campo (B2_QCONT)

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf

	cDataAtu := "20120326" //Felipe - Criação de um novo indice para as tabelas AB7 e AB8

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB7","AB8"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20120327" //Felipe - Alteração da tabela tabela SBZ Ref - Chamado TEODYC

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| DelIndex({"SBZ"})},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SBZ"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			AtuSBZTAB()
			AtuSBZPRC()
		EndIf		
	EndIf

	cDataAtu := "20120330" //Felipe - Alteração da tabela tabela SBZ Ref - Chamado TEODYC

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf   
	
	cDataAtu := "20120403" //Raphael - Tabela SZ1 Comissão de venda, alterar campos de descrição para virtuais - Chamado TETHHN   

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf   
	
	cDataAtu := "20120412" //Sandro - CCe - NF de entrada
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf

	cDataAtu := "20120413"//Guilherme - Atualizando as tabelas SA2,AB6,SC5,SF2 e SC7

	If cVersaoDic >=  cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA2","SC5","SF2","SC7","AB6"},cDataAtu)},"Processando atualizações")
			Processa({|| DelIndex({"SA2","AB6","SC5","SF2"})},"Excluindo indices..") //"Processando atualizacoes ...
			AtuEndAlt()
			FDelSX1("M1C060")
		EndIf	
	EndIf
	
	cDataAtu := "20120510" //Felipe - C7_MENNOTA
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC7"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			AtuSC7PC()
		EndIf		
	EndIf
	
	cDataAtu := "20120514" //Raphael - Formação do preço de venda - pergunta da alteração do status
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("M3M110")
		EndIf		
	EndIf  
	
	cDataAtu :="20120427"

	If cVersaoDic >= cDataAtu  //SANDRO - Criação do campo F4_ICMSTMT
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf
	
	cDataAtu := "20120516" //Felipe - Inclusão de indice na tabela SB7.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB7"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf

	cDataAtu := "20120517" //Felipe - Alteração do tamanho do campo C5_NUMNF de 6 para 9 - Ref - Chamado TF2043

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| DelIndex({"SC5"})},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SC5"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes..."
		EndIf		
	EndIf
	
	cDataAtu := "20120523" //Felipe - TEZOA0 - Alteração das consultas padrões.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			//Deleta pergunta para criar novamente
			FDelSX1("m4c130")
			FDelSX1("M4C070")
			FDelSX1("M4C030")
			FDelSX1("M1C230")
			FDelSX1("M1C220")
			FDelSX1("m1c200")
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes..."
		EndIf		
	EndIf	
	
	cDataAtu := "20120529" //Raphael - Criação da tabela CD2 - Livro digital de Impostos

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			//Deleta pergunta para criar novamente
			Processa({|| SmAuxChkVer({"CD2"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf	
	
	cDataAtu := "20120605" //Leno - TFCNNW - Inclusão de indice na tabela DA0.

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"DA0"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf
	
	cDataAtu := "20120608" //Wilson - TEMOAG - Criação dos campo C6_PEDCLI, C6_ITPEDCL, D2_PEDCLI, D2_ITPEDCL
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6","SD2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf	
	
	cDataAtu :="20120614" //Leno - TFE081 - Acerto nos parâmetros MV_PRXRER e MV_PRXPGR
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({""},cDataAtu)},"Processando atualizações") 
		    //-----------------------------------------------------------------------------------------
			//Antes dessa atualização, os parâmetros MV_PRXRER e MV_PRXPGR estavam trocados.
			//com o acerto da busca de Parâmetro, faz-se necessário trocar o conteúdo dos parâmetros
			//para normalizar a numeração
			//------------------------------------------------------------------------------------------
			TrocaParRe() 
		EndIf		
	EndIf
	
	cDataAtu :="20120627" //Leno - TFGPMM - Novos campos para controle de Desc. Suframa.
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1","SA1"},cDataAtu)},"Processando atualizações") 		 
		EndIf		
	EndIf
	
	cDataAtu :="20120702" //Leno - TFGBO5 - Acerto no SX1 do Compras>Relação de Notas Fiscais.
      If cVersaoDic >= cDataAtu  
            If !SmExistVer( cDataAtu )
                  Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
                //Exclui linhas do grupo de perguntas
                  SX1->(DBSetOrder(1))
                  If SX1->(DBSeek("M2C060"+"06"))   //De Fornecedor.
                        RecLock("SX1",.F.)
                        SX1->(DBDelete())
                        MsUnlock()
                  EndIf  
                  If SX1->(DBSeek("M2C060"+"07"))  //Até Fornecedor.
                        RecLock("SX1",.F.)
                        SX1->(DBDelete())
                        MsUnlock()
                  EndIf       
			EndIf       
	EndIf
	
	cDataAtu :="20120711" //David - Incluído dois novos campos C6_PDESCAL /C6_DESCALC para o desconto calculado
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6"},cDataAtu)},"Processando atualizações") 		 
		EndIf		
	EndIf     
	
	cDataAtu :="20120716" //Guilherme - Aumentando tamanho do campo G1_OBSERV
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SG1"},cDataAtu)},"Processando atualizações") 		 
		EndIf		
	EndIf

	cDataAtu := "20120717" //David - Criar tabela AA1 - Cadastro de Tecnico.
							  //AB7 - Incluído dois novos campos AB7_CODTEC/AB7_ENTREGA
							  //Verifica o campo filial da SZ1 e SZ2 e atualiza para compartilhado.	                       

	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB7","AA1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."

			aTables := {"SZ1","SZ2"}
			// Verifica se é necessário executar a atualização da filial
			Processa({|| AtuFilial(aTables,cDataAtu)},"Atualizando campo FILIAL , essa operação pode demorar um pouco...") //"Processando atualizacoes ...

		EndIf
	EndIf
	
	cDataAtu :="20120816" //Leno - TFGTRA - ajuste ConPad rel. de vendas
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
			DelX1Perg({"M4C070"+"03" ,"M4C070"+"04"}) 	//De vendedor - Até Vendedor	 
		EndIf		
	EndIf
	
	cDataAtu :="20120820" //Leno - TFMHBR - Acerto bordero para compartilhado.
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({||AtuBordero(cDataAtu)},"Atualizando Tabela de Bordero")
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
	 	EndIf		
	EndIf
	
	cDataAtu :="20120825" //Raphael Augustos - Chamado: TFILB6 - Campo: F4_IPIPC - Base do CSLL sem valor do IPI
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
	 	EndIf		
	EndIf
	
	cDataAtu :="20120827" //Leno - TFJAWG - Campo valor de Pauta no cadastro de Prod.
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
	 	EndIf		
	EndIf
	
	cDataAtu :="20120831" //Leno - TFOAMZ - Ajusta data de digitação nas tabelas SE1,SE2 e SE5.
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| AtuDtDigit()},"Atualizando a Data de Digitação dos Títulos") //Ajusta a data de digitação inserindo a data de emissão.
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
	 	EndIf		
	EndIf    
	
	cDataAtu :="20120901" //Raphael Augusto -Alteração do campo B2_DESCRI de real para virtual.
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB2"},cDataAtu)},"Processando atualizações")
	 	EndIf		
	EndIf	
	
	cDataAtu :="20120904" //Raphael Augusto - Diferimento do ICMS

	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6","SD1","SD2","SF4"},cDataAtu)},"Processando atualizações")
	 	EndIf
	EndIf
	
	cDataAtu :="20120905" //David Moraes - Efetuado ajuste na Tabela SA5

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA5"},cDataAtu)},"Processando atualizações") 		 
		EndIf		
	EndIf
	
	cDataAtu :="20120925" //Leno - TFUWYI - Inclusão campo Red. Base ISS

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações") 		 
		EndIf		
	EndIf
	
	cDataAtu := "20120926" //Sandro - Calculo do custo de reposição
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| DelIndex({"SD1"})},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("MTA320")
		EndIf		
	EndIf  
	
	cDataAtu := "20120927" //Leno - TFUEAX - Ajuste armazem controle de qualidade
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			CriaArmCQ()
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20121003" //Raphael - TFUSLV - Crédito de ativo permanente - nota de ajuste - campo SF4->F4_AJUSTE 

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf	
	
	cDataAtu := "20121009" //Guilherme - Deletar os perguntes do grupo M4C160

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("M4C160")
		EndIf		
	EndIf
	
	cDataAtu := "20121015" //Raphael - Criação do campo SF4->F4_ART274 - Informa ICMS ST da operação anterior na NFE baseado no lote. Situação tributária 60 ou 500

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	
	cDataAtu := "20121017" //Guilherme - Criar tabela SZ3
	
	If cVersaoDic >= cDataAtu //Guilherme - Criar tabela SZ3 - Atualizações.
        
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ3"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	cDataAtu :="20121018" //David Moraes - TFVBLF Efetuado ajuste na Tabela SE1

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )

			Processa({|| SmAuxChkVer({"SE1"},cDataAtu)},"Processando atualizações")

			// Verifica se é necessário executar a atualização da filial
			Processa({|| AtuVend ("SE1",cDataAtu)},"Atualizando campo Vendedor , essa operação pode demorar um pouco...") //"Processando atualizacoes ...
		EndIf
	EndIf
	
	cDataAtu :="20121022" //David Moraes - TFXH54 Efetuado ajuste na Tabela SA1 e Incluído nova tabela CC2

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )

			Processa({|| SmAuxChkVer({"SA1","CC2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20121029" //David Moraes - TFXH54 Efetuado ajuste na Tabela SA1 e Incluído nova tabela CC2

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )

			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20121113" //Raphael Augustos - Criação do campo Volumes transportados no Documento de entrada.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	
	
	cDataAtu :="20121120" //Raphael Augustos - Adequação da NT 006/2011.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF1","SF2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20121124" //Raphael Augustos - Implementado o Grupo de informações específicas para combustíveis líquidos e lubrificantes conforme  Nota técnica 2012.003.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	  
	
	cDataAtu :="20121203" //Sandro - Chamado TGAFCF

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SG1","SFZ"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	
	
	cDataAtu := "20121214" //Leno - Integração Contabil

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"CT2","SA6","SED"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf		
	
	cDataAtu := "20121220" //Raphael Augustos - Laudo de Análise

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SBM"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf
	
	cDataAtu := "20121227" //Leno - TFMCKS - Criando campos da tabela de bancos

	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA6"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf

	cDataAtu :="20121228"
	If cVersaoDic >= cDataAtu  //WILSON - Criação dos campos G1_CUSTOAD e G1_PERCAD para calcular custo adicionais na estrutura do produto
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SG1"},cDataAtu)},"Processando atualizações") 
		EndIf		
	EndIf
	
	cDataAtu :="20130102" //Guilherme Spadaccia - Criação da tabela SZ4

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ4","SZ5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20130103" //Leno - Campos para Apontamento OP

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD3"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20130109" //Raphael Augustos - SG1->G1_PERDA - Indice de perda. 

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SG1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu :="20130110" //Raphael Augustos -Atualiza o valor do parâmetro MV_NUMBORP

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			If IsAceCentr(1)
				AltMaxBord()
			EndIf
			Processa({|| SmAuxChkVer({""},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	

	cDataAtu :="20130116" //Raphael Augustos - Correção nos campos F2_NFBAPCC E f2_NFRETIR

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			If IsAceCentr(1)
				AltMaxBord()
			EndIf
			UpNfPccIr()
			Processa({|| SmAuxChkVer({""},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20130121" //Leno - Campos para configuração CNAB

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ6","SA6","SZ7"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20130122" //Raphael Augustos - Implementado PIS/COFINS de Pauta.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1","SF7"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf		

	cDataAtu :="20130206" //Thiago - Modificada as perguntas do relatório de Fluxo de Caixa por Cat. Fin
	                      //Incluída consulta padrão nas opções de categoria e centro de custo
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			
			Processa({|| SmAuxChkVer({""},cDataAtu)},"Processando atualizações")
			DelX1Perg({"M1C290"+"03" ,"M1C290"+"04", "M1C290"+"05", "M1C290"+"06"})

		EndIf
	EndIf

	cDataAtu :="20130222" //Raphael Augusto - Implementado ajuste na exclusão de uma cotação

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf		
	
	cDataAtu :="20130307" //Raphael Augusto - Correção no parâmetro MV_NFESERV

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
			If !aCadFil[3][1][16] $ "3550308-3106200" .And.  !ExistSX1("IMPRPS")
				GetMv("MV_NFESERV")
				RecLock("SX6", .F.)
					X6_CONTEUD := "4"
				MsUnlock()
			EndIf
		EndIf
	EndIf
	
	cDataAtu :="20130318" //Raphael Augusto - Mensagem cliente.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SF2","SC5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	
	
	cDataAtu :="20130321" //Guilherme - Inclusão de campo

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf		

	cDataAtu :="20130326" //Raphael Augustos - Metro cubico e quadrado.

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu :="20130401" //Guilherme Spadaccia - Incluido campo com o codigo da explosao no cabeçalho da SC

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			FDelSX1("M1C300")
			Processa({|| SmAuxChkVer({"SC0"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130408" //Thiago Santos - Incluído campo F4_SOMAIPI, que determina se o valor do ipi é considerado na base de cálculo do ICMST

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20130410" //Thiago Santos - Incluído campo C5_UFDEST, que é usado para calcular nf de ambulantes emitida para outros estados

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130426" //Thiago Santos - Incluído campos referente à implementação de FCI

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SAH", "SB1", "SD2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130506" //Thiago Santos - Incluído campos referente Preço bruto unitário

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130507" //Thiago Santos - Incluída tabela de NCM\NBS

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1", "SD2", "SF4", "SYD"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130508" //Wilson Jorge Tedokon - Processamento da tabela SD2 para informar os campos D2_CODCAT, D2_TIPO, D2_EMISSAO e D2_DTDIGIT
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({""},cDataAtu)},"Processando atualizações")
			// Verifica se é necessário executar do SD2
			Processa({|| ProcSD2()},"Atualizando Itens do documento de saída(SD2), essa operação pode demorar um pouco...") //"Processando atualizacoes ...			
			Processa({|| FixNumSeq()},"Atualizando NUMSEQ dos Itens do documento de saída(SD2), essa operação pode demorar um pouco...")
		EndIf
	EndIf
	
	cDataAtu := "20130516" //Guilherme Spadaccia - Atualizações Rateio

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SDE"},cDataAtu)},"Processando atualizações")
			DelX1Perg({"M1C170"})
			CriaBkp("SDE","SDEBKPA")
			Processa({||AtuFilSDE()})
			AtRat()
			CriaBkp("SDE","SDEBKPB")
		EndIf
	EndIf	
	
	cDataAtu := "20130617" //Rafael Machado - Preenchimento do campo E2_FILORIG
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
			AtuFilSE2()
	 	EndIf		
	EndIf

	cDataAtu := "20130701" //Thiago Oliveira Santos - Criação na TES de campos para desconto de PIS COFINS na ZFM
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4", "SC6", "SC8"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130717" //Thiago Oliveira Santos - Criação do campo para percentual de FCI nos itens de doc. entrada
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130719" //Thiago Oliveira Santos - Criação de tabelas para Processamento de preço
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ8", "SZ9", "SZA", "SZB"},cDataAtu)},"Processando atualizações")
			dbSelectArea("SBX")
			If Reccount() == 0
				PutMv("MV_FRMPRC","2")
			EndIf
		EndIf
	EndIf

	cDataAtu := "20130725" //Bruno Akyo Kubagawa - Alteração do tamanho do campo AB8_VUNIT
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB8"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130726" //Rodrigo Simoes - Criação de campo para Tipo de IPI
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130730" //Bruno Akyo Kubagawa - TES Inteligente
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SFM","SC6","SC8","SD1","SD2"},cDataAtu)},"Processando atualizações")
			CreateSx5()
		EndIf
	EndIf

	cDataAtu := "20130802" //Thiago Oliveira Santos - F4_TEXTO, F4_MOTICMS
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf


	cDataAtu := "20130805" //Bruno Akyo Kubagawa - TES Inteligente
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			DelX1Perg({"M2A28007","M2A28008"})
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20130806" //Guilherme Spadaccia Lote na SZ4
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZ4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20130808" //Thiago Oliveira Santos - Criação na TES de campos para desconto de PIS COFINS na ZFM

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130813" //Guilherme Spadaccia - Tipo de Recalculo SB1
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130820" //Bruno Akyo Kubagawa - Ordem de Serviço
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB8"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130823" //Bruno Akyo Kubagawa - Campo Referencia do Produto na importação do XML
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1","SD1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20130826" //Guilherme Spadaccia - Criação de Campos na SE3
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE3"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130901" //Thiago Oliveira Santos - Alteradas perguntas
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			FDelSX1("M4C200")
			FDelSX1("M4C160")
			FDelSX1("M1C200")
			FDelSX1("M1C130")
		EndIf
	EndIf

	cDataAtu := "20130902" //Thiago Oliveira Santos - F4_ATUORIG
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD1", "SD2", "SF4"},cDataAtu)},"Processando atualizações")
			//Apaga parâmetros obsoletos
			DELETE FROM SX6 WHERE X6_VAR == 'MV_FCIMPOR' ORDER 1
			DELETE FROM SX6 WHERE X6_VAR == 'MV_FCIDIMP' ORDER 1
			DELETE FROM SX6 WHERE X6_VAR == 'MV_FCIDANF' ORDER 1
			DELETE FROM SX6 WHERE X6_VAR == 'MV_FCIDEST' ORDER 1
			DELETE FROM SX6 WHERE X6_VAR == 'MV_FCIDNFV' ORDER 1
			DbSelectArea('SX6')
		EndIf
	EndIf
	
	cDataAtu := "20130909" //Guilherme Spadaccia - Alteração dos perguntes M3M140
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
			FDelSX1("M3M140")
		EndIf
	EndIf

	cDataAtu := "20130911" //Bruno Akyo Kubagawa - Ordem de Serviço, inclusão do campo da descrição do cliente
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"AB6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20130913" //Thiago Oliveira Santos - Manifesto
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"C00"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131009" //Thiago Oliveira Santos - Redução INSS
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20131010" //Rafael Machado - Alteração dos perguntes M1C060
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
			FDelSX1("M1C060")
		EndIf
	EndIf

	cDataAtu := "20131015" //Bruno Akyo Kubagawa - Alteração do campo da descrição da estrutura de campos
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SG1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20131017" //Bruno Akyo Kubagawa - Criação do campo para vincular a OP no item do pedido de venda
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20131018" //Guilherme Spadaccia - Inclusão do campo C2_APROVA
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131105" //Janaina - Inclusão de Tabelas Variaveis no Pedido de Venda
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131031" //Thiago Santos - Reprocessamento de cancelamento
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			AtuCanc()
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131125" //Thiago Santos - Atualização tabela Situação Tributária
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SFZ", "SF2", "SF1"},cDataAtu)},"Processando atualizações")
			CriaBkp("SFZ","SFZBKPA")
			UPDATE SFZ SET (FZ_EST, FZ_ESTDEST) ;
					VALUES ("  ", {|| FZ_EST }) ;
				WHERE FZ_TIPO == "S" ;
					.And. FZ_EST != "  "
			CriaBkp("SFZ","SFZBKPB")
			DelX1Perg({"M2A17B"+"09" ,"M2A17B"+"10","M2A17B"+"11"})
			DelX1Perg({"M2A17C"+"09" ,"M2A17C"+"10","M2A17C"+"11","M2A17C"+"12"})
		EndIf
	EndIf

	cDataAtu := "20131206" //Thiago Santos - TES: PS/CF Importação
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			AtuCanc()
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131213" //Bruno Akyo Kubagawa - Atualizar cotação campos PIS COFINS
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131216" //Thiago Santos - TES: Bs.ICMS ST
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20131219" // Bruno Akyo Kubagawa - Estorno da comissão

	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE3"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140107" //Alteração no tamanho do campo DE_CUSTO1
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SDE"},cDataAtu)},"Processando atualizações") 
		EndIf	
	EndIf
	
	cDataAtu := "20140130" //Reprocessamento da tabela SEF
	
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			CriaBkp("SEF","SEFKPBA")
			Processa({||ProcSomCat()})
			CriaBkp("SEF","SEFKPBB")
			Processa({|| SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
		EndIf	
	EndIf

	cDataAtu := "20140204" // Bruno Akyo Kubagawa - Gestão de Venda
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SZC"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20140217" // Thiago Oliveira Santos - Ajuste do pergunte do relatório de títulos baixados
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			DelX1Perg({"M1C06010"})
		EndIf
	EndIf

	cDataAtu := "20140218" //Rafael Machado - Atualiza tabela de convenio banco empresa. / Criação do Estado EX e Municipio 99999
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE4"},cDataAtu)},"Processando atualizações") 
			CriaEX()
			CriaMunPad()			
		EndIf	
	EndIf
	
	cDataAtu := "20140219" // Bruno Akyo - Faturamento unificado / Validações 
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF2","SA6"},cDataAtu)},"Processando atualizações") 
		EndIf	
	EndIf	
	
	cDataAtu := "20140312" // Guilherme Spadaccia - Apagando parâmetro MV_INDBONA 
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			 DbSelectArea("SX6")
			 If DbSeek(xFilial("SX6")+"MV_INDBONA")
			 	RecLock("SX6",.F.)
			 	DbDelete()
			 	MsUnlock()
			 EndIf
		EndIf	
	EndIf	
	
	cDataAtu := "20140313" // Rafael Machado - Criação dos campos de duplicata de crédito. 
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			 Processa({|| SmAuxChkVer({"SF1","SA1"},cDataAtu)},"Processando atualizações")
		EndIf	
	EndIf

	cDataAtu := "20140314" // Thiago Oliveira Santos - Apagando Pergunte de filiais de notas fiscais emitidas 
	If cVersaoDic >= cDataAtu 
		If !SmExistVer( cDataAtu )
			DelX1Perg({"M1C23014", "M1C23015", "M1C22013", "M1C22014" })
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf	
	EndIf

	cDataAtu := "20140318" // Janaina de Jesus - Pedido de Venda em outras moedas
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC9"},cDataAtu)},"Processando atualizações") 
		EndIf
	EndIf

	cDataAtu := "20140329" // Thiago Oliveira Santos - Criando campo grupo de TES
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4", "SFZ"},cDataAtu)},"Processando atualizações")
			FErase("/data/SFZ.CDX")
		EndIf
	EndIf
	
	cDataAtu := "20140415" // Rafael Santos Machado - Criação do campo Data Crédito
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE5"},cDataAtu )},"Processando atualizações") 
			SE5->(dbGoTop())
			While !SE5->(Eof()) 
				If Empty(SE5->E5_DTCRED)
					RecLock("SE5",.F.)
					SE5->E5_DTCRED := SE5->E5_DATA
					MsUnlock()
				EndIf
				SE5->(dbSkip())
			EndDo
		EndIf   
	EndIf	
	
	cDataAtu := "20140417" // Bruno Akyo Kubagawa - Nota Fiscal de Serviço de Florianopolis - SC
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu )},"Processando atualizações") 
		EndIf   
	EndIf	
	
	cDataAtu := "20140423" // Rafael Santos Machado - Criação dos campos de Código de Obra e ART.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5","SF2"},cDataAtu )},"Processando atualizações") 
		EndIf   
	EndIf	
	
	cDataAtu := "20140428" // Paulo Barbosa - Ajuste da consulta padrão dos campos Filiais do filtro dos relatorios 
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			DelX1Perg({"M1C04011","M1C04012","M1C04017","M1C04018", "M1C05011", "M1C05012", "M1C05017", "M1C05018", "M1C06021", "M1C06022", "M1C06024", "M1C06025", "M1C15004", "M1C15005", "M1C16004", "M1C16005", "M1C18011", "M1C18012", "M1C18020", "M1C18021", "M4C03021", "M4C03022", "M4C07014", "M4C07015", "M4C12014", "M4C12015" })
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	
	
	cDataAtu := "20140506" // Paulo Barbosa - Criação do campo de data inicial e dia do vencimento em transações programadas
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEP"},cDataAtu )},"Processando atualizações")
			SEP->(dbGoTop())
			While !SEP->(Eof())
				RecLock("SEP",.F.)
				If SEP->EP_DIA == 0
					SEP->EP_DIA := Day(SEP->EP_PROXDATA)
				EndIf	
				If Empty(SEP->EP_DATAINI)
					RecLock("SEP",.F.)
					SEP->EP_DATAINI := SEP->EP_PROXDATA
				EndIf
				MsUnlock()
				SEP->(dbSkip())
			EndDo
		EndIf
	EndIf	

	cDataAtu := "20140515" // Rafael Santos Machado - Último preço de compra (produto x fornecedor)
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4","SC8","SA5"},cDataAtu )},"Processando atualizações") 
		EndIf   
	EndIf
	
	cDataAtu := "20140520" // Bruno Akyo Kubagawa - Endereçamento do produto
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu )},"Processando atualizações") 
		EndIf   
	EndIf
	
	cDataAtu := "20140529" // Rafael Machado - Preenchimento dos campos de Data Crédito que estiverem em branco.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE5"},cDataAtu )}, "Processando atualizações") 
			SE5->(dbGoTop())
			While !SE5->(Eof()) 
				If Empty(SE5->E5_DTCRED)
					RecLock("SE5",.F.)
					SE5->E5_DTCRED := SE5->E5_DATA
					MsUnlock()
				EndIf
				SE5->(dbSkip())
			EndDo
		EndIf   
	EndIf

	cDataAtu := "20140604" // Rafael Machado - Ajuste nos índices da SE5
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			FErase("/data/SE5.CDX")
			Processa({|| SmAuxChkVer({"SE5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20140606" // 
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5","SF2"}, cDataAtu ;
					, {|| Ant140606() }, {|| Dep140606() }, {|cAbort, cMsg| Abr160606(cAbort, cMsg) } )} ;
					, "Processando atualizações")
		EndIf   
	EndIf	
	
	cDataAtu := "20140618" // Janaina de Jesus - Criação do campo de Valor Minimo na condição de pagamento.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE6"},cDataAtu)},"Processando atualizações") 
		EndIf
	EndIf

	cDataAtu := "20140705" // Wilson Jorge Tedokon - Criação do campo observação do pedido de venda.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5", "SF1"},cDataAtu)},"Processando atualizações") 
		EndIf
	EndIf
	
	cDataAtu := "20140708" // Janaina de Jesus - Criação de campos de Imposto em tabelas no financeiro.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE1", "SEZ"},cDataAtu)},"Processando atualizações") 
		EndIf
	EndIf	
	
	cDataAtu := "20140717" // Antonio C Ferreira - Alterações para a integração com o uMov-me. 
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1", "SB1", "SZD", "SZE", "SZF", "SZG", "SZH", "SZI", "SZJ", "SZK", "SE6", "SC5", "SZL"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	

	cDataAtu := "20140720" // Helena Ayumi - Inclusão de agrupamento por Emissão e por banco
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			DelX1Perg({"M1C230"+"12", "M1C180"+"01", "M1C040"+"19", "M1C040"+"19"})
			FErase("/data/SE1.CDX")
			FErase("/data/SE2.CDX")
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140724" // Rafael Machado - Inclusão do campo E6_NUMBCO 
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	
	
	cDataAtu := "20140805" // Rafael Machado - Inclusão do campo E6_NUMCNAB
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140815" // Rafael Machado - Ajuste nos índices da SE5
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			FErase("/data/SE1.CDX")
			FErase("/data/SEN.CDX")
			Processa({|| SmAuxChkVer({"SE1", "SEN"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20140820" // Grande Toninho - Importação na balança
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SZM"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140902" // Paulo Barbosa - Importação na balança, Criação dos campos C5_IDTXT e C7_IDTXT
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5", "SC7"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20140915" // Rafael Machado - Criação do campo F4_FORMULA
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140916" // Rafael Machado - Ajuste nos índices da SE5
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			#IFDEF TOP
				TcInternal(60,"SF3|SF34")
			#ELSE
				FErase("/data/SF3.CDX")
			#ENDIF
			Processa({|| SmAuxChkVer({"SF3"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140918" // Helena Ayumi - Criação do campo A1_DTINCL
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20140925" // Rafael Machado - Criação dos campos necessários para a NFE 3.10
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SC5","SC7","SF1","SF2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20141104" // Wenderson Monteiro - Criação das opções do tipo de frete.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SC5","SC7","SF1","SF2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20141108" // Helena Ayumi Amano - Criação dos campos F4_DESPCOF e F4_DESPPIS
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20141111" // Wenderson Monteiro- Criação dos Campos FILORIG
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF1","SD1","SF2","SD2","SC5","SC6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20141120" // Thiago Santos - Criação dos campos de convenio nas tabelas SE1 e SE2
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE1","SE2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20141127" // Helena Ayumi Amano - Criação da etiqueta com código de barras
	
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
			DelX1Perg({"IMPENF"+"07"}) 	//Opção Cód. Barras no pergunte Considera	 
		EndIf		
	EndIf

	cDataAtu := "20141202" //Reprocessamento da tabela SEF
	
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({||ProcOsCli()})
			Processa({|| SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20141204" // Wenderson Monteiro - Criação do campo F4_ICMDSZF
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20141209" // Paulo Barbosa - Aumentado o tamanho do campo CD2_PREDBC
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"CD2"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf
	
	cDataAtu := "20141211" // Helena Ayumi - Preenchimento dos campos de Data de Comissão e Parcelas que estiverem em branco.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SE3"},cDataAtu )}, "Processando atualizações") 	
			SE3->(dbGoTop())
			While !SE3->(Eof())
				If Empty(SE3->E3_DTCOMIS)				
					RecLock("SE3",.F.)
					SE3->E3_DTCOMIS := Posicione("SE5",12,SE3->E3_CTRCOM,"E5_DATA")					
					MsUnlock()							
				EndIf
				
				If Empty(SE3->E3_PARCELA) .And. !Empty(SE3->E3_CTRCOM)
					RecLock("SE3",.F.)
					SE3->E3_PARCELA := Posicione("SE5",12,SE3->E3_CTRCOM,"E5_PARCELA")					
					MsUnlock()	
				EndIf
				SE3->(dbSkip())
			EndDo
		EndIf   
	EndIf

	cDataAtu := "20141216" // Toninho - Integração PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SEA","SB1","SE6","SF2","DA0", "SE1", "SZN", "SZO", "SZP", "SZR", "SZS", "SZT", "SZU", "SZV"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150109" // Mateus Boiani - Alteração do tamanho do campo EP_DIASANT
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEP"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf	
	
	cDataAtu := "20150112" // Mateus - Criação de novo índice na tabela SD1
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| DelIndex({"SD1"})},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SD1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			AtuSBZTAB()
			AtuSBZPRC()
		EndIf
	EndIf
	
	cDataAtu := "20150116" // Wenderson - Inclusão do Campo Sit.Trib.ISS
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			FZapSX5()                 
			CreateSx5()
			Processa({|| SmAuxChkVer({"SF4","SX5"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf	

	cDataAtu := "20150120" // Wenderson - Inclusão dos Campos C5_RECISS e F2_RECISS
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5","SF2"},cDataAtu)},"Processando atualizações")
			UPDATE SC5 SET (C5_RECISS)  ;
         			 		 VALUES ("1") ;
        	WHERE C5_RECISS == " "
			UPDATE SF2 SET (F2_RECISS)  ;
         					 VALUES ("1") ;
        	WHERE F2_RECISS == " "
		EndIf
	EndIf
	
	cDataAtu := "20150127" // Mateus - Criação de novo índice na tabela SE1
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| DelIndex({"SE1"})},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SE1"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
			AtuSBZTAB()
			AtuSBZPRC()
		EndIf
	EndIf
	
	cDataAtu := "20150202" // Wenderson Monteiro - Alteração do tamanho do campo C4_DESCRI
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf	
	
	cDataAtu := "20150211" // Janaina - Alterações PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			//Deleta pergunta para criar novamente
			FDelSX1("IMP_NF")
			//Cria novos indices
			Processa({|| DelIndex({"SF2", "SZU"})},"Excluindo indices.") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SF2", "SZU", "SE1", "SB2", "SD2", "SF2"},cDataAtu)},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf		
	EndIf	
	
	cDataAtu := "20150209" // Janaina - Executar templates do PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
			SmExecTemplate() //Atualiza templates
		EndIf
	EndIf	
	
	cDataAtu := "20150318" // Mateus - Inclusão do Campo cedente
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({"SA6"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150319" // Helena Ayumi Amano - Inclusão das tabelas intermediárias CIASHOP
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1", "SB1", "SB2", "SC5", "SZX", "SZY", "SEA"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150320" // Paulo Barbosa - Conciliação Bancária por Extrato Eletrônico Rede
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			#IFDEF TOP
				TcInternal(60,"SE1|SE1H")
			#ELSE
				FErase("/data/SE1.CDX")
			#ENDIF
			Processa({|| SmAuxChkVer({"SE1","SEA","SZW","SZZ","Z01","Z02"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150328" //Integração first X PDV
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1", "SA6","SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150401" // Wenderson Monteiro - Criação dos campos _DRAWEX para nfe 3.10 de exportação
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC6", "SD2"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150402" // Wenderson Monteiro - Campo ACDRAW removido do cabeçalho para os item do documento de entrada
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD1","SF1"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150407" // Helena Ayumi Amano - Inclusão das tabelas intermediárias CIASHOP
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEA"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150413" // Wenderson Monteiro - Preenchimento de valor padrão para parâmetro MV_UTF
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			PutMV("MV_UTC", SmFusoUTC(aCadFil[3][1][8]))
			Processa({|| SmAuxChkVer({"SF1,SF2"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150416" // Gilson Gledes - Inclusão de Campos de selos de Vinho
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150417" // Wenderson Monteiro - Criação do campo F4_NFCRED
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"}, cDataAtu)}, "Processando atualizações")
		EndIf
	EndIf

	/*cDataAtu := "20150420" // Thiago Oliveira Santos - Atualiza perguntas pedido de venda
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SX1"}, cDataAtu, {|| PergPedVen(.T.) })},"Processando atualizações")
			PergPedVen(.t.)
		EndIf
	EndIf*/

	cDataAtu := "20150424" // Wenderson - Inclusão do Campo AB9_ATEND
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({"AB9"},cDataAtu)},"Processando atualizações")
			CriaBkp("AB9","AB9BKP")
				UPDATE AB9 SET (AB9_ATEND) ;
					VALUES ({|| AB9_CODTEC }) ;
				WHERE AB9_ATEND == "                         "
		EndIf
	EndIf
	
	cDataAtu := "20150522" // Gilson Gledes - Alteração UMOV.ME C5_OBS
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({"SZG"},cDataAtu)},"Processando atualizações")
			CriaBkp("SZG","SZGBKP")
							
				UPDATE SZG SET (ZG_UTAG) ;
					VALUES ({|| '(uValDesc := SmXF(SmXF(oXml:_activityHistory:_sections:_section, {"alternativeidentifier=SC5COND"}):_items:_item:_fields:_field, {"alternativeidentifier=C5_OBS"}), IIF(uValDesc == nil, "", uValDesc:_fieldHistory:_value:TEXT))' }) ;
				WHERE ZG_FCAMPO == "C5_OBS    "
				
				UPDATE SZG SET (ZG_TPCAMPO) ;
					VALUES ({|| "2" }) ;
				WHERE ZG_FCAMPO == "C5_OBS    "						
			
				UPDATE SZG SET (ZG_UTAG) ;
					VALUES ({|| '(uValDesc := SmXF(SmXF(oXml:_activityHistory:_sections:_section, {"alternativeidentifier=SC5"}):_items:_item:_fields:_field, {"alternativeidentifier=C5_VALDESC"}), IIF(uValDesc == nil, "0", uValDesc:_fieldHistory:_value:TEXT))' }) ;
				WHERE ZG_FCAMPO == "C5_VALDESC"
				
				UPDATE SZG SET (ZG_TPCAMPO) ;
					VALUES ({|| "2" }) ;
				WHERE ZG_FCAMPO == "C5_VALDESC"		
		EndIf
	EndIf
	
	cDataAtu := "20150602" // Paulo Barbosa - Controle de envio de cotações por WF
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({"SC4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150609" // Thiago Oliveira Santos - Criação de campos para controle de selo
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )			
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150610" // Thiago Oliveira Santos - Criação de campos para controle de selo
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			UPDATE SB1 SET (B1_CLASSE, B1_SELOEN) ;
					VALUES ({|| B1_SELOEN}, {|| "L" }) ;
				WHERE Empty(B1_CLASSE) .AND. .NOT. Empty(B1_SELOEN)
			Processa({|| SmAuxChkVer({},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150615" // Paulo Vinicius Barbosa - Criação de campos para 'lei da transparência'
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SYD", "SD2", "SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150616" // Thiago Oliveira Santos - Criação de campo C2_RESIDUO
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150618" // Janaina - Inclusao de campos de chave para PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"DA0","SA1","SE6"}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150701" // Mateus Boiani - Melhoria tabela de preços
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SD1", "SC6", "DA1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150803" // Janaina - Ativa integração de Grupo de Produtos
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SBM"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150810" // Thiago Santos - Alterações estrutura FLy01
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1", "SA2", "SB1", "SAH", "SAG", "SE6", "SB2", "SF4", "SC5", "SC6", "SEA", "ST3", "DA0", "DA1", "SYD", "SFM", "SEN", "SDE", "SM4", "Z04", "Z05", "Z06", "Z07", "Z08"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150811" // Thiago Santos - Inclusão de campo de departamento no produto
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150813" // Mateus Boiani - Alteração do tamanho do campo X2_MAIL
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"XX2"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150831" // Mateus Boiani - Alteração do tamanho do campo X2_MAIL
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20150914" // Paulo Barbosa - Categoria Financeira para despesas bancárias EG_CATDESP
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SEG"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20150923" // Mateus Boiani - Melhoria tabela de preços
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"DA0"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf

	cDataAtu :="20151008" // Paulo Barbosa - Acerto no SX1 do Lanc. C. Custo
	If cVersaoDic >= cDataAtu  
		If !SmExistVer( cDataAtu )
			FDelSX1("M1C170")
		EndIf
	EndIf
	
	cDataAtu := "20151014" // Janaina de Jesus - Inclusao do campo Outras Despesas
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC5", "SC6", "SF2", "SD2"},cDataAtu)},"Processando atualizações")
		EndIf		
	EndIf
	

	cDataAtu := "20151028" // Janaina - Executar templates do PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
			SmExecTemplate() //Atualiza templates
		EndIf
	EndIf	
	
	cDataAtu := "20151029" // Paulo Barbosa - Inclusao do campo Outras Despesas em doc. de entrada
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SC7", "SC8", "SF1", "SD1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20151113" // Mateus - Normas Técnicas 2015/002
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"Z09","SF4","SB1"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20151118" // Mateus - Normas Técnicas 2015/003 - CEST
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SYD","SB1"},cDataAtu)},"Processando atualizações")
			M2A270CEST()
		EndIf
	EndIf
	
	cDataAtu := "20151123" // Paulo - Imposto de importação no ICMS e IPI
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20151125" // Paulo - PIS/COFINS na base de ICMS ST
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20151202" //Norma Técnina 002 - Exportação Indireta
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF2","SD2","SF1","SD1","SC6","SC5","SC8","SC7"},cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20151208" // Janaina - Executar templates do PDV
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
			SmExecTemplate({"SZO"}) //Atualiza templates
		EndIf
	EndIf	
	
	cDataAtu := "20151211" // Paulo - Adequação a NT 2015/003
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1","SD2","SC6"}, cDataAtu)},"Processando atualizações")
			PutMV("MV_HRVERAO", 1)
		EndIf
	EndIf

	cDataAtu := "20160112" //Inclusao do campo A1_OUTRMUN
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SA1"}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20160303" // Paulo - Criar Inclusao do campo F4_IITOT
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SF4"}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20160306" // Paulo - Atualizar parâmetro MV_SPEDURL
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmSPEDAtu(), SmAuxChkVer({}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20160307" // Paulo - Campo de FCP no produto
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| SmAuxChkVer({"SB1"}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20160425" // Paulo - Correção de rateios lançados incorretamentes durante processamento do UP160513
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| AtuRat(), SmAuxChkVer({""}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	cDataAtu := "20160517" // Mateus - remoção de mashups desnecessários
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| RemoveRais(), SmAuxChkVer({""}, cDataAtu)},"Processando atualizações")

		EndIf
	EndIf

	cDataAtu := "20160518" // Thiago - Reprocessamento para preencher o E6_TOTPARC.
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| E6TOTPARC(), SmAuxChkVer({""}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf

	If FindFunction("FirstImportDB")
		cDataAtu := "20160629" // Thiago - Forçando conversão para banco
		If cVersaoDic >= cDataAtu
			If !SmExistVer( cDataAtu )
				Processa({|| FirstImportDB(), SmAuxChkVer({""}, cDataAtu)},"Processando atualizações")
			EndIf
		EndIf
	EndIf

	cDataAtu := "20160630" // Thiago - Transformando CC2 em tabela de domínio
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			Processa({|| CC2DOMAIN(), SmAuxChkVer({""}, cDataAtu)},"Processando atualizações")
		EndIf
	EndIf
	
	cDataAtu := "20161011" // Mateus - mudança no tamanho do campo Lote
	If cVersaoDic >= cDataAtu
		If !SmExistVer( cDataAtu )
			FDelSX1("M1C230")
			FDelSX1("M1C220")
			FDelSX1("M3C050")
			FDelSX1("MTR900")
			FDelSX1("MTR910")
			FDelSX1("MTR930")
			FDelSX1("M3C340")
			FDelSX1("M3M100")
			SmAuxChkVer({""}, cDataAtu)
		EndIf
	EndIf
	
EndIf

FWChkVer()
//Final das ups

Return .T.

/*/{Protheus.doc} SmRamoAtiv
Retorna o ramo de atividade do ambiente

@author thiago.santos
@since 14/05/2016
/*/
Function SmRamoAtiv()
Local cRet := Alltrim(MPSGetInfo("RAMOATIV"))

If Empty(cRet)
	cRet := "001"
EndIf

Return cRet

/*/{Protheus.doc} SmUpdPerg
Atualiza o valor selecionado para uma pergunta
@author Thiago Oliveira Santos
@since 27/05/2015

@param cCodigo, character, o código da pergunta
@param cOrdem, character, a ordem da pergunta
@param cValor, character, o valor a preencher

/*/
Static Function SmUpdPerg(cCodigo, cOrdem, cValor)

If SX1->(dbSeek(Padr(cCodigo, 6) + Padl(cOrdem, 2, "0"))) //TES padrão
	RecLock("SX1", .F.)
	SX1->X1_CNT01 := cValor
	SX1->(MsUnlock())
EndIf

Return

Static Function Ant140606()
	Local cError := ""
	Local bError
	Local lRet
	If lRet := (!File("/SYSTEM/ERRO_20160606.TXT"))
		CriaBkp("SC5","SC5BKA")
		CriaBkp("SF2","SF2BKA")
		bError := ErrorBlock({|oError| lRet := .F., cError := oError:Description })
		BEGIN SEQUENCE
			#IFDEF TOP
				If !(lRet := (TCSQlExec("DELETE FROM SC5") >= 0))
					cError := "SC5 - Exclusive use required"
				EndIf
			#ELSE
				dbSelectArea("SC5")
				If lRet := FLock()
					ZAP
				Else
					cError := "SC5 - Exclusive use required"
				EndIf
			#ENDIF
		END SEQUENCE
		If lRet
			BEGIN SEQUENCE
				#IFDEF TOP
					If !(lRet := (TCSQlExec("DELETE FROM SF2") >= 0))
						cError := "SF2 - Exclusive use required"
					EndIf
				#ELSE
					dbSelectArea("SF2")
					If lRet := FLock()
						ZAP
					Else
						cError := "SF2 - Exclusive use required"
					EndIf
				#ENDIF
			END SEQUENCE
			dbCloseArea()
			If !lRet //Se der erro na segunda tabela, voltar o backup da primeira
				dbCloseArea()
				dbSelectArea("SC5")
				FLock()
				APPEND FROM SC5BKA
			EndIf
		EndIf
		dbSelectArea("SC5")
		dbCloseArea()
		ErrorBlock(bError)
	EndIf
Return cError

Static Function Dep140606()
	dbSelectArea("SC5")
	FLock()
	APPEND FROM SC5BKA
	dbCloseArea()
	dbSelectArea("SF2")
	FLock()
	APPEND FROM SF2BKA
	dbCloseArea()
	CriaBkp("SC5","SC5BKB")
	CriaBkp("SF2","SF2BKB")
Return ""

Static Function Abr160606(cMomento, cParams)
	Local cMsg
	If cMomento == "AFTER" //Corrompeu as tabelas
		Str2File("Voltar backup de SC5 (SYSTEM/SC5BKA) e SF2 (SYSTEM/SF2BKA)", "/SYSTEM/ERRO_20160606.TXT")
	Else
		cMsg := "Atualização mal-sucedida: "+cParams
		Str2File(cParams, "/SYSTEM/FAIL_20160606.TXT")
	EndIf
Return cMsg

//-------------------------------------------------------------------
/*/{Protheus.doc} DelX1Perg
 Apaga um ou mais registro do arquivo de Perguntas (SX1)
@param aPergs Tipo:	ARRAY Array com Grupo+Ordem de todas as perguntas 
					   	a serem excluídas.
@author Felipe Leno
@since 16/08/2012
/*/
//-------------------------------------------------------------------
Static Function DelX1Perg(aPergs)
Local nI		:= 0
Local aArea	:= GetArea()
Local aAreaX1	:= SX1->(GetArea())

For nI:= 1 To Len(aPergs)
	//Verifica se existe o item informado no parâmetro
	If(SX1->(DBSeek(aPergs[nI])))
		RecLock("SX1",.F.)
		SX1->(DBDelete())
		MsUnlock()		
	EndIf
Next

RestArea(aAreaX1)
RestArea(aArea)
Return

Function RecStatus()
ProcRegua(SE1->(LastRec())+SE2->(LastRec()))

dbSelectArea("SE1")
dbGotop()
While !Eof()
	RecLock("SE1",.F.)
	SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End

dbSelectArea("SE2")
dbGotop()
While !Eof()
	RecLock("SE2",.F.)
	SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End


Return


Function AuxChkVer(aAlias)
Local nx


Private cMessage := ""
Private aErase := {}

ProcRegua(Len(aAlias))

For nx := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next

If _infoadd()
	MPSInfoAdd("UPD0511.DAT", "***")
Else 
	cFile			:= "ATUALIZACAO FIRST 8 05-11-2004 NAO APAGAR"
	nHandFile	:= MSfCreate("UPD0511.DAT")
	fWrite(nHandFile,cFile,Len(cFile))
	fClose(nHandFile)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmAuxChkVer³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa as atualizacoes do dicionario e grava o           ³±±
±±³          ³ arquivo de controle                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmAuxChkVer( ExpC1 )                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmAuxChkVer( aAlias, cVersaoDic, bUpdBef, bUpdAft, bUpdAbt )
Local uOutput

If GetRemoteType() == -1
	ConOut("Processando atualizacao " + cVersaoDic + "...")
EndIf

Return SmSemaforo("SMCHKVER_UPT" ;
			,	"Aguarde... outra instância do Sistema está executando atualizações importantes!" ;
			,	{|| DoAuxChkVer( aAlias, cVersaoDic, bUpdBef, bUpdAft, bUpdAbt ) }, @uOutput) .And. uOutput

Static Function DoAuxChkVer( aAlias, cVersaoDic, bUpdBef, bUpdAft, bUpdAbt )
Local lRet      := .T.
Local cFile     := ""
Local cMsg
Local nX        := 0
Local nHandFile := 0
Local aUsers
Private cMessage := ""
Private aErase := {}

If !SmExistVer( cVersaoDic )
	aUsers    := GetUserInfoArray()
//Matar WF
If File("/SYSTEM/SCHEDULE.WF")
FKillWF(1,aUsers,Nil)
EndIf

ProcRegua(Len(aAlias))

	//Executa processos adicionais
	If ValType(bUpdBef) == "B"
		cMsg := Eval(bUpdBef)
	EndIf
	
	If lRet := Empty(cMsg)
// Processa as atualizacoes do dicionario

For nX := 1 to Len(aAlias)
	IncProc()
			If !(lRet := X31UpdTable(aAlias[nx]))
				cMsg := aAlias[nx]
				Exit
			EndIf
Next nX

		If lRet
			//Executa processos adicionais
			If ValType(bUpdAft) == "B"
				cMsg := Eval(bUpdAft)
			EndIf
			If lRet := Empty(cMsg)
				FinishUpd(cVersaoDic)
			Else
				cMsg := Eval(bUpdAbt, "AFTER", cMsg)
				Return ChkFinalize(cMsg)
			EndIf
		Else
			Conout("[SMCHKVER] A seguinte tabela está em uso: "+cMsg)
			cMsg := Eval(bUpdAbt, "STRUCTURE", "A seguinte tabela está em uso: "+cMsg)
			Return ChkFinalize(cMsg)
		EndIf
	ElseIf ValType(bUpdAbt) == "B"
		cMsg := Eval(bUpdAbt, "BEFORE", cMsg)
        Return ChkFinalize(cMsg)
	EndIf

	//Habilitar WF
	If File("/SYSTEM/SCHEDULE.WF")
	FKillWF(2,aUsers,Nil)
EndIf
EndIf

Return lRet

Static Function ChkFinalize(cMsg)

If Empty(cMsg)
	cMsg := "Sistema indisponível no momento! Tente novamente mais tarde."
EndIf
Conout( 'Failed to update' )
RpcClearEnv()
SmFinal(cMsg)

Return .F.


Static Function FinishUpd(cVersaoDic)
Local nHandFile
Local cFile

If _infoadd()
	MPSInfoAdd(SmVerFName( cVersaoDic ), "***")
Else
	// Grava o arquivo de controle
	cFile			:= "ATUALIZACAO FIRST 8 " + Substr( cVersaoDic,7,2) + "-" + Substr( cVersaoDic,5,2) + "-" + Substr( cVersaoDic,3,2) + " NAO APAGAR"
	nHandFile	:= MSfCreate( SmVerFName( cVersaoDic ) )
	fWrite(nHandFile,cFile,Len(cFile))
	fClose(nHandFile)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmExistVer ³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia do arquivo de controle conforme a    ³±±
±±³          ³ versao                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 := SmExistVer( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpL1 = Retorno logico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmExistVer( cVersaoDic )
Local oLic := SmGetLicense()
Local lRet := .T.

If oLic:nProdId != 18
	If _infoadd()
		lRet := !Empty(MPSGetInfo(SmVerFName( cVersaoDic )))
	Else
		lRet := File( SmVerFName( cVersaoDic ) )
	EndIf
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmVerFName³ Autor ³ Sergio Silveira       ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o nome do arquivo de controle de atualizacao do    ³±±
±±³          ³ dicionario                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmVerFName( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmVerFName( cVersaoDic )

Local cFileName := "UP" + SubStr(cVersaoDic,7,2) + SubStr(cVersaoDic,5,2) + SubStr(cVersaoDic,3,2) + ".DAT"

Return( cFileName )





Function ChkSAC()

Local aSAC	:= {}
Local nX

dbSelectArea("SAC")
DbSetOrder(1)

Aadd(aSAC,{"00",STR0019})  //"Tributada Integralmente"
Aadd(aSAC,{"10",STR0020})  //"Tributada,c/cobr. ICMS por substituicao trib."
Aadd(aSAC,{"20",STR0021})  //"Com reducao de Base de Calculo"
Aadd(aSAC,{"30",STR0022})  //"Isenta ou nao Tributada,c/cobr.por subs.trib."
Aadd(aSAC,{"40",STR0023})  //"Isenta"
Aadd(aSAC,{"41",STR0024}) //"Nao tributada"
Aadd(aSAC,{"50",STR0025})   //"Com suspensao"
Aadd(aSAC,{"51",STR0026})   //"Diferimento"
Aadd(aSAC,{"60",STR0027})   //"ICMS cobrado anteriormente por subst.trib."
Aadd(aSAC,{"70",STR0028})   //"Com red.da base de calc.e cobrado ICMS por subst.trib."
Aadd(aSAC,{"90",STR0029})   //"Outras"


For nX := 1 to len(aSAC)
	If !dbSeek(xFilial("SAC")+aSAC[nX][1])
		RecLock("SAC",.T.)
		SAC->AC_FILIAL  := Iif(Empty(SAC->AC_FILIAL),xFilial("SAC"),SAC->AC_FILIAL)
		SAC->AC_COD	    := Iif(Empty(SAC->AC_COD),aSAC[nX][1],SAC->AC_COD)
		SAC->AC_DESCRI	 := Iif(Empty(SAC->AC_DESCRI),aSAC[nX][2],SAC->AC_DESCRI)
		MsUnlock()
	EndIf
Next

Return


Function X31UpdTable(cChave,lEraseIdx)
//Não é mais necessária
Return .T.

Static Function ConvMemo(ctable, aSX3Stru, aArqStru)
Local cSelect := ""
Local cUpdate := ""
Local nLen    := Len(aArqStru)
Local nPos
Local nI

For nI := 1 To nLen
	If (nPos := aScan(aSX3Stru, {|aField| aField[1] == aArqStru[nI, 1] })) > 0
		If aSX3Stru[nPos, 2] == "M" .Or. aArqStru[nI, 2] == "M"
			If !Empty(cSelect)
				cSelect += ","
				cUpdate += ","
			EndIf
			cSelect += aArqStru[nI, 1]
			cUpdate := aArqStru[nI, 1] + " = tmpUpd." + aArqStru[nI, 1]
		EndIf
	EndIf
Next

If !Empty(cSelect)
	TCDelFile("tmpUpd")
	cSelect := "SELECT " + cSelect + ", R_E_C_N_O_ INTO tmpUpd FROM "+cTable
	TCSQLExec(cSelect)
	cUpdate := "UPDATE " + cTable + " SET " + cUpdate + " FROM tmpUpd WHERE tmpUpd.R_E_C_N_O_ = " + cTable + ".R_E_C_N_O_"
EndIf

Return cUpdate


Static Function X31Message(cMsg,lShow,lClean,lCRLF,lTrace)

DEFAULT lShow := .F.
DEFAULT lClean := .F.
DEFAULT cMsg := ""
DEFAULT lCRLF := .T.
DEFAULT lTrace := .T.

If __lInX31
	lClean := If(lClean,lClean,Len(cMessage) > 1024)
	
	If lShow
		MsgInfo(cMsg)
	EndIf
	If lClean
		cMessage := ""
	EndIf
	cMsg += If(lCRLF,CRLF,"")
	cMessage += cMsg
EndIf
If lTrace
	__cTrace += cMsg
EndIf
Return

Static Function X31OpenDbf(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)
Local lRet

SmMsgRun(, {|| lRet := OpenDbfx31(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)}, "Abrindo tabela " + cArq + "...")

Return lRet 

Static Function OpenDbfx31(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)
Local lRet
Local nCount := 5*60
DEFAULT lHelp := .T.

While !(lRet := MsOpenDbf(.T.,cDriver,cArq,cAlias,lShared,lReadOnly,.F.,.F.)) .And. nCount > 0
	nCount--
	If nCount > 0
		Sleep(1000)
	EndIf
End

If !lRet .and. lHelp
	__lError := .T.
	SmFinal(STR0011 + Upper(cArq) + If(lShared," .",STR0012))  //"Não foi possível abrir "###" exclusivo."
EndIf

Return lRet


Function X31CompStru(aTarget,aSource,lTruncate,lTop)
Local nI		:= 0
Local nJ		:= 0
Local nPos		:= 0
Local lUnlike	:= .F.
Local nIntS, nIntT

lTruncate	:= .F.

For nI := 1 To Len( aTarget )
	
	nPos := Ascan( aSource, { |x| AllTrim( x[1] ) == AllTrim( aTarget [nI][1]) } )
	
	If ( nPos == 0 )
		lUnlike	:= .T.
	Else
		nIntS := aSource[nPos,3]-aSource[nPos,4]
		nIntT := aTarget[ni,3]-aTarget[ni,4]
		If aSource[npos,2] != "N"
			nIntS := aSource[nPos,3]
		EndIf
		If aTarget[ni,2] != "N"
			nIntT := aTarget[ni,3]
		EndIf
		If ( aSource [nPos][2] == aTarget[nI][2] )
			If nIntT == nIntS
				If ( aSource [nPos][4] <> aTarget[nI][4] )
					lUnlike	:= .T.
				EndIf
			Else
				If ( nIntS > nIntT )
					If !lTop .or. aTarget[ni][2] != "N"
						lTruncate := .T.
					EndIf
				EndIf
				lUnlike	:= .T.
			EndIf
		Else
			lUnlike	:= .T.
			lTruncate := .T.
		EndIf
	EndIf
	
	If ( lUnlike )
		Exit
	EndIf
Next

If ( ! lUnlike )
	For nI := 1 To Len( aSource )
		nPos := Ascan( aTarget, { |x| AllTrim( x[1] ) == AllTrim( aSource [nI][1]) } )
		If ( nPos == 0 )
			lUnLike := .T.
		EndIf
	Next
EndIf
Return( lUnlike )


Function X31IndErase(cAlias,cArq,cDriver)
Local lClose := .T.

If cDriver <> "TOPCONN"
	If cDriver == "BTVCDX"
		BTVDropIdxs()
	Else
		If (cDriver == "DBFCDX" .and. "CTREE" $ RealRdd()) .or. cDriver == "CTREECDX"
			CTreeDelIdx()
		Else
			lClose := .F.
			DbCloseArea()
			Ferase(cArq+RetIndExt())
		EndIf
	EndIf
EndIf

If lClose
	DbCloseArea()
EndIf
Return


Function X31Erase(cFile,cDriver)
Local lOk := .F.

DEFAULT cDriver		:= 'NONE'

If cDriver <> 'NONE'
	cFile := X31Ext(cFile,cDriver)
EndIf

If cDriver == 'NONE'
	lOk := (FErase(cFile) == 0)
Else
	lOk := MsErase(cFile,,cDriver)
EndIf
Return lOk


Static Function X31CopyFile (cSource,cTarget,cDriver)
Local lOk	:= .F.

If cDriver == NIL
	lOk	:= __CopyFile(cSource,cTarget)
Else
	cSource := UpdExt(cSource,cDriver)
	cTarget := UpdExt(cTarget,cDriver)
	lOk := MsCopyFile(cSource,cTarget)
EndIf
Return lOk


Static Function X31Append(cArquivo,cArqBackup,cDriver,lTruncate,aArqStru,aSX3Stru,cChave)
Local uResult
Local nJ
Local nNewPos
Local nMax
Local cResult

If lTruncate
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31OpenDbf(cDriver,cArqBackup,"OLD",.F.,.F.)
		
		//copiado do atualizador de versao
		DbSelectArea('OLD')
		DbGoTop()
		While ( !Eof() )
			DbSelectArea('NEW')
			DbAppend(.F.)
			
			For nJ := 1  To Len(aArqStru)    //Do OLD
				nNewPos := AScan(aSX3Stru,{|x| Alltrim(x[1]) == Alltrim(aArqStru[nJ,1])})
				
				If ( nNewPos > 0 )
					uResult := OLD->(&(aArqStru[nJ,1]))
					
					If !(( aArqStru[nJ,2] == aSX3Stru[nNewPos,2] ) .And. ( aArqStru[nJ,3] == aSX3Stru[nNewPos,3] ) .And. ( aArqStru[nJ,4] == aSX3Stru[nNewPos,4] ))
						If ( ValType(uResult) == 'D' )
							cResult := Dtos(uresult)
						ElseIf ( ValType(uResult) == 'L' )
							cResult := Iif(uResult, '1', '0')
						ElseIf ( ValType(uResult) == 'N' )
							cResult := AllTrim( Str(uResult, aArqStru[nJ][3],aArqStru[nJ][4]) )
						Else
							cResult := uResult
						EndIf
						
						If ( aSx3Stru[nNewPos,2] == 'D' )
							uResult := Stod( cResult )
						ElseIf ( aSx3Stru[nNewPos,2] == 'L' )
							uResult := ( Val(cResult) <> 0 )
						ElseIf ( aSx3Stru[nNewPos,2] == 'N' )
							nMax := aSX3Stru[nNewPos,3]
							
							If ( aSX3Stru[nNewPos,4] > 0 )
								nMax -= (aSX3Stru[nNewPos,4]+1)
							EndIf
							
							nMax := (10 ** nMax)
							uResult := Val(cResult)
							
							If ( uResult > nMax )
								uresult := 0
							EndIf
						Else
							If ( aSX3Stru[nNewPos,3] < aArqStru[nJ,3] )
								uResult := Subs(cresult, 1, aSX3Stru[nNewPos,3])
							Else
								uresult := cResult
							EndIf
						EndIf
					EndIf
					NEW->(FieldPut(FieldPos(aArqStru[nJ,1]), uResult))
				EndIf
			Next
			MsRUnlock()
			DbSelectArea("OLD")
			DbSkip()
		End
	EndIf
Else
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31CanOpen(cDriver,cArqBackup)
		
		DbSelectArea('NEW')
		If !MsAppend(cArquivo,cArqBackup)
			X31Message(STR0013+cChave,.T.)  //"Não foi possível criar a nova tabela "
			__lError := .T.
		EndIf
	EndIf
EndIf

If Select('OLD') > 0
	OLD->(DbCloseArea())
EndIf

If Select('NEW') > 0
	NEW->(DbCloseArea())
EndIf
Return



Static Function X31CanOpen(cDriver,cFile)
Local lOk := .F.
Local cAlias := Alias()

If MsFile(cFile,,cDriver)
	lOk := X31OpenDbf(cDriver,cFile,'_TMPXWY',.F.,.F.)
	If lOk
		DbCloseArea()
	EndIf
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
EndIf
Return lOk


Static Function X31Ext(cArq,cDriver)
DEFAULT cDriver := 'DBFCDX'

If cDriver == 'TOPCONN'
	If '\' $ cArq
		cArq := Subs(cArq,Rat('\',cArq) + 1)
	EndIf
	cArq := StrTran(cArq,'.#DB','BKP')
	If '.' $ cArq
		cArq := Subs(cArq,1,At('.',cArq) - 1)
	EndIf
ElseIf cDriver == 'BTVCDX'
	cArq := StrTran(cArq,'.#DB','.#DT')
	cArq := StrTran(cArq,'.DBF','.DAT')
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DAT'
	EndIf
Else
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DBF'
	EndIf
EndIf
Return Upper(cArq)

Function UpdExt ( cArq, cDriver )
DEFAULT cDriver := 'DBFCDX'

If ( cDriver == 'TOPCONN' )
	
	If ( '\' $ cArq )
		cArq := Subs( cArq, Rat( '\', cArq ) + 1 )
	EndIf
	
	cArq := StrTran( cArq, '.#DB', 'BKP' )
	
	If ( '.' $ cArq )
		cArq := Subs( cArq, 1, At( '.', cArq ) - 1 )
	EndIf
	
ElseIf ( cDriver == 'BTVCDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DAT' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DAT'
	EndIf
	
ElseIf ( cDriver == 'CTREECDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DTC' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DTC'
	EndIf
	
Else
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + GetDbExtension()
	EndIf
	
EndIf

Return( Upper( cArq ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSEP     ³ Autor ³ Marcelo Custodio     ³ Data ³09/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SEP pelo dicionario de  ³±±
±±³          ³ 09/11                                         c            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEP()

dbSelectArea("SEP")

//Verifica se os campos existem
If SEP->( FieldPos("EP_FLAGPAR") ) > 0 .And. SEP->( FieldPos("EP_PARCELA") ) > 0
	
	dbSetOrder(1)
	
	While !SEP->(Eof())
		
		RecLock("SEP",.F.)
		SEP->EP_FLAGPAR := Iif(Empty(SEP->EP_FLAGPAR),"2",SEP->EP_FLAGPAR)//Nao
		SEP->EP_PARCELA := IIf(Empty(SEP->EP_PARCELA),"01",SEP->EP_PARCELA)//Padrao, 01
		MsUnlock()
		SEP->( dbSkip() )
		
	EndDo
	
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSEA     ³ Autor ³ Fabio Alves          ³ Data ³14/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SEA pelo dicionario de  ³±±
±±³          ³ 05/03/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEA()

dbSelectArea ("SEA")

dbSetOrder (1)
If SC5->C5_NUMNF == SE1->E1_NUM
	Reclock ("SEA",.F.)
	SEA->EA_DESCRI := IIf(Empty(SEA->EA_DESCRI),SE1->E1_DESCRI,SEA->EA_DESCRI)
	MsUnlock()
	dbSelectArea ("SEA")
	dbSkip()
EndIf
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSAG     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SAG pelo dicionario de  ³±±
±±³          ³ 11/04/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSAG()

dbSelectArea("SAG")
dbSetOrder(1)

//Verifica se os campos existem
If SAG->( FieldPos("AG_LOCAL") ) > 0 .And. SAG->( FieldPos("AG_DESCRI") ) > 0
	
	dbSelectArea ("SB1")
	dbSetOrder (1)
	
	SAG->( dbSetOrder(1) )
	
	While !SB1->(Eof())
		SAG->( dbGoTop() )
		If !SAG->(dbSeek(xFilial("SAG")+SB1->B1_LOCAL)) 
			Reclock ("SAG",.T.)
			SAG->AG_FILIAL := Iif(Empty(SAG->AG_FILIAL),xFilial("SAG"),SAG->AG_FILIAL)
			SAG->AG_LOCAL  := Iif(Empty(SAG->AG_LOCAL),SB1->B1_LOCAL,SAG->AG_LOCAL)
			SAG->AG_DESCRI := Iif(Empty(SAG->AG_DESCRI),STR0030+SB1->B1_LOCAL,SAG->AG_DESCRI)
			MsUnlock()
		Endif
		SB1->(dbSkip())
	End
	
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSF2     ³ Autor ³ Fabio Alves Silva    ³ Data ³02/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SF2 pelo dicionario de  ³±±
±±³          ³ 02/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSF2()

dbselectarea("SF2")
SF2->(dbsetorder(1))
SF2->(dbGotop())
While SF2->(!Eof())
	If !Empty(SF2->F2_DOC)
		Reclock("SF2",.F.)
		SF2->F2_STATUS:= IIf(Empty(SF2->F2_STATUS),"1",SF2->F2_STATUS)
		Msunlock()
	Endif
	SF2->(dbSkip())
End
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA1     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SA1 pelo dicionario de  ³±±
±±³          ³ 11/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1()
dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),Iif(SA1->A1_IDENT=="1","S","N"),SA1->A1_CLIENTE)
	SA1->A1_FORNEC  := IIf(Empty(SA1->A1_FORNEC),Iif(SA1->A1_IDENT =="2","S","N"),SA1->A1_FORNEC)
	SA1->A1_VEND    := IIf(Empty(SA1->A1_VEND),Iif(SA1->A1_IDENT=="3","S","N"),SA1->A1_VEND)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA1R     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SA1 pelo dicionario de  ³±±
±±³          ³ 19/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1R()
Local nx 

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

For nx:= 1 to len (cArray)

    Reclock ("SA1",.F.)	
	If cArray [nx][2] == "S"     
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"S",SA1->A1_CLIENTE)
	Else
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"N",SA1->A1_CLIENTE)
	EndIf	
	
	If cArray [nx][3] == "S"
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"S",SA1->A1_FORNEC)
	Else
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"N",SA1->A1_FORNEC)
	EndIf 	
	
	If cArray [nx][4] == "S" 	 
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"S",SA1->A1_VEND)
	Else
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"N",SA1->A1_VEND)
	EndIf
	MsUnlock() 
	SA1->(dbSkip())
			
Next nx  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA12308 ³ Autor ³ Marcelo Custodio     ³ Data ³23/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo A1_TIPO para excluir opcoes de importacao e ³±±
±±³          ³ exportacao no cadastro de pessoas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA12308()

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While !SA1->(Eof())

	If SA1->A1_TIPO $ "56"
	    Reclock ("SA1",.F.)	
		SA1->A1_TIPO = "7"
		MsUnlock() 
	EndIf
	SA1->(dbSkip())
EndDo

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    UpdTB050907 ³ Autor ³ Rodrigo Aquino       ³ Data ³05/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ verifica todos as tabelas que possuem um codigo de CFOP 
±±³          ³ se estes codigo tiverem 3 digitos... eles serão substituidos
			   por um codigo 0000 - indicando ausencia de CFOP, pois de 
			   acordo com a ultima lei, não há mais códigos com 3 digitos.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdTB050907()

dbselectarea("SD1")
SD1->(dbGotop())
While SD1->(!Eof())
	If LEN(ALLTRIM(SD1->D1_CFOP)) == 3
		Reclock("SD1",.F.)
		SD1->D1_CFOP:="0000"
		Msunlock()
	Endif
	SD1->(dbSkip())
End


dbselectarea("SD2")
SD2->(dbGotop())
While SD2->(!Eof())
	If LEN(ALLTRIM(SD2->D2_CFOP)) == 3
		Reclock("SD2",.F.)
		SD2->D2_CFOP:="0000"
		Msunlock()
	Endif
	SD2->(dbSkip())
End


dbselectarea("SC6")
SC6->(dbGotop())
While SC6->(!Eof())
	If LEN(ALLTRIM(SC6->C6_CFOP)) == 3
		Reclock("SC6",.F.)
		SC6->C6_CFOP:="0000"
		Msunlock()
	Endif
	SC6->(dbSkip())
End
 

dbselectarea("SF4")
SF4->(dbGotop())
While SF4->(!Eof())
	If LEN(ALLTRIM(SF4->F4_CF)) == 3
		Reclock("SF4",.F.)
		SF4->F4_CF:="0000"
		Msunlock()
	Endif
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    DltTB050907 ³ Autor ³ Rodrigo Aquino       ³ Data ³05/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ apaga todos os registros que possuem 3 digitos da tabela CFOP
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DltTB050907()
      
dbSelectArea("SFF")
SFF->(dbGotop())
//modificando o registro 000 que indica a ausencia de CFOP de "000" para "0000"
While SFF->(!Eof())
	If ALLTRIM(SFF->FF_COD) == "000"
		Reclock("SFF",.F.)
		SFF->FF_COD := "0000"
		MsUnlock() 
		exit
	Endif
	SFF->(dbSkip())
End

SFF->(dbGotop())
While SFF->(!Eof())
	If LEN(ALLTRIM(SFF->FF_COD)) == 3
		RecLock("SFF",.F.)
		dbDelete()
		MsUnlock()
	Endif
	SFF->(dbSkip())
End

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o  UpdFilial1302 ³ Autor ³ Rodrigo Aquino       ³ Data ³13/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizao do conteudo do campo filial, incluindo "  " ou a filial 
               corrente - caso seja exclusivo
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFilial1302()
Local nCont := 0
Local nTotal := 0   

//Local aTabs := {"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"}
Local aTabs := smallBra(); //buscando todas as tabelas que estao geradas no smallbra - dessa forma, teremos certeza de que nao faltara nenhuma no momento da transicao da filial

Local cPrefCpo := ""

nTotal := Len( aTabs )

For nCont := 1 to nTotal
	
	If AliasInDic(aTabs[nCont,1]) 
	
		dbselectarea(aTabs[nCont,1]) 
		Set Index To
		(aTabs[nCont,1])->(dbGotop())
		
		If aTabs[nCont,1] == "SC7"
			While SC7->(!Eof())
				Reclock("SC7",.F.)
				SC7->C7_FILENT := IIf(Empty(SC7->C7_FILENT),xFilial("SC7"),SC7->C7_FILENT)
				SC7->C7_FILCOB := IIf(Empty(SC7->C7_FILCOB),xFilial("SC7"),SC7->C7_FILCOB)
				Msunlock()
				SC7->(dbSkip())
			End
		EndIf
		
		//formando o nome do campo
		cPrefCpo := substr(aTabs[nCont,1], 2, 2)+"_FILIAL"
		
		While (aTabs[nCont,1])->(!Eof())
			Reclock(aTabs[nCont,1],.F.)
			&(cPrefCpo) := xFilial(aTabs[nCont,1])
			Msunlock()
			(aTabs[nCont,1])->(dbSkip())
		EnddO
		
		dbselectarea(aTabs[nCont,1]) 
		dbCloseArea()
		ChkFile(aTabs[nCont,1])
		
	EndIf
	
next

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdTES2602ºAutor  ³Fluvio              º Data ³  02/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao do campo INPISCO da tabela SF4                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function UpdTES2602()
	
dbselectarea("SF4") 
SF4->(dbGotop())
		
While SF4->(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_INPISCO := IIf(Empty(SF4->F4_INPISCO),"2",SF4->F4_INPISCO)
	Msunlock()
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSA1CredºAutor  ³Fluvio              º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos criados no arquivo SA1 para implementacao   º±±
±±º          ³do Limite de credito.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1Cred()
dbselectarea("SA1")
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_LIMCRED := IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED)
	SA1->A1_CREDITO := IIf(Empty(SA1->A1_CREDITO),"N",SA1->A1_CREDITO)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSEFilO ºAutor  ³Jorge               º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos criados nos arquvos do financeiro           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEFilO(aArqus)

Local nxI
Local cCpoFil

For nxI := 1 To Len(aArqus)
	dbSelectArea(aArqus[nxI])
	dbGoTop()
	cCpoFil := Substr(aArqus[nxI],2,2)+"_FILORIG"
	While !Eof()
		RecLock(aArqus[nxI],.F.)
		&(cCpoFil) := cFilAnt
		MsUnLock()
		dbSkip()
	EndDo
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FDelSX1   ºAutor  ³Daniel Matos        º Data ³  01/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta pergunta                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FDelSX1(cGrupo)

Local aAreSX1 := {}

dbSelectArea("SX1")
aAreSX1:=GetArea()
dbSeek(cGrupo)
While(!Eof() .And. SX1->X1_GRUPO == cGrupo)
	Reclock("SX1",.F.)
	dbDelete()	
	MsUnlock()
	SX1->(dbSkip())
EndDo
RestArea(aAreSX1)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuAti   ºAutor  ³Daniel Matos        º Data ³  03/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos (A1_ATIVO/B1_ATIVO)                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuAti()

Local aAreSA1 := {}
Local aAreSB1 := {}

dbSelectArea("SA1")
aAreSA1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SA1",.F.)
	SA1->A1_ATIVO:="1"	
	MsUnlock()
	SA1->(dbSkip())
EndDo

dbSelectArea("SB1")
aAreSB1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SB1",.F.)
	SB1->B1_ATIVO:="1"	
	MsUnlock()
	SB1->(dbSkip())
EndDo
RestArea(aAreSA1)
RestArea(aAreSB1)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSA8   ºAutor  ³Daniel Matos        º Data ³  04/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere Estado EX no SA8                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuSA8()

Local aAreSA8:={}

dbSelectArea("SA8")
aAreSA8:=GetArea()
dbSetOrder(1)
If !dbSeek(xFilial("SA8")+"EX")
	RecLock("SA8",.T.)
	Replace	A8_FILIAL With xFilial("SA8")
	Replace	A8_SIGLA  With "EX"
	Replace	A8_DESCRI With "EXTERIOR"
	MsUnlock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAllTablesºAutor  ³Jorge               º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna todas as tabelas do produto em um array             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FAllTables()
Local aTables

aTables := BRAallTabs()

Return aTables

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuFre   ºAutor  ³Daniel Matos        º Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (FR4_FRETICM)                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuFre()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_FRETICM:="1"	
	MsUnlock()
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuOriSC5ºAutor  ³Daniel Matos        º Data ³  23/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (C5_ORIGEM)                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuOriSC5()

Local aAreSC5 := {}

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SC5",.F.)
	SC5->C5_ORIGEM:="P"
	MsUnlock()
	SC5->(dbSkip())
EndDo

RestArea(aAreSC5)

Return Nil




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuLayFatºAutor  ³Daniel Matos        º Data ³  17/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apenda campos no Layout de Impressao referentes a FATURA    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuLayFat()

Local aLayout := {}
Local cCod := ""
Local cLay := 0
Local nCol := 0
Local nColF := 0
Local nLin := 0
Local nLinF := 0
Local nPos := 0
Local nPosN := 0

dbSelectArea("SAD")
dbGoTop()
While (!Eof())

	aLayout := Car_Layout(SAD->AD_COD)
	nPos:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURAS"})
	nPosN:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_NUMERO"})
	
	If nPos > 0 .And. nPosN == 0
	
		cCod := SAD->AD_COD
		cLay := SAD->AD_TLAYOUT
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]
		nLinF := aLayout[nPos][LAYOUT_LINHA_FINAL]
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
		
		dbSelectArea("SAF")
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1"
		SAF->AF_CAMPO   := "FATURA_NUMERO"	
		SAF->AF_DESCCPO := "FATURA NUMERO"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_DATA"	
		SAF->AF_DESCCPO := "FATURA DATA"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_VALOR"	
		SAF->AF_DESCCPO := "FATURA VALOR"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := "V225"
		SAF->AF_ORDEM   := "990"
		MsUnlock()
		
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_NUMERO"	
		SAE->AE_DESCCPO := "FATURA NUMERO"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+10
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()	
	
		nCol+=15	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_DATA"	
		SAE->AE_DESCCPO := "FATURA DATA"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+9
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()
		
		nCol+=30	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_VALOR"	
		SAE->AE_DESCCPO := "FATURA VALOR"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+15
		SAE->AE_ALIAS   := "SC5"
		SAE->AE_ORDEM   := "990"	
		MsUnlock()			
		
	EndIf

	dbSelectArea("SAD")
	dbSkip()
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSAG  ºAutor  ³Adalton Martins Gomesº Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere registro de controle de qualidade "CQ" em SAG        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
RestArea(_aarea)
Return Nil
*/


Static Function FRetSF4()

dbSelectArea("SF4")
dbGoTop()
While (!Eof())

	Reclock("SF4",.F.)
	SF4->F4_RETPIS := "2"
	SF4->F4_RETCOF := "2"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAltSF3SFZºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alteração de SF3 para SF8                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAltSF3SFZ
Local cQuery := ""
Local cNewArq := ""
Local cRootPath := GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Local cStartPath := GetPvProfString(GetEnvServer(),"StartPath","","totvsappserver.ini")
Local aStruSF3 := {}

If AliasInDic("SF3")
//	dbSelectArea("SF3")                                                                         
	aStruSF3 := SF3->(dbStruct())
	//Estrutura do SF3 qdo era a table de substituição tributária
	If Len(aStruSF3) == 7
	
		Select("SFZ")
		
		#IFDEF TOP
		
			Begin Transaction 
				cQuery  := "SELECT F3_FILIAL, "
				cQuery  += "	   F3_CODPROD, "
				cQuery  += "	   F3_DESCRI, "
				cQuery  += "	   F3_EST, "
				cQuery  += "	   F3_TIPO, "
				cQuery  += "	   F3_VALOR, "
				cQuery  += "	   F3_ALIQUF, "
				cQuery  += "	   D_E_L_E_T_, "
				cQuery  += "	   R_E_C_N_O_ "
				cQuery  += "INTO #SF3TMP "
				cQuery  += "FROM SF3 "
				cQuery  += " "
				cQuery  += "INSERT INTO SFZ "
				cQuery  += "SELECT * FROM #SF3TMP "
				cQuery  += " "
				cQuery  += "DELETE SF3 "
																
				TCSqlExec(cQuery)
			End Transaction
								
		#ELSE
			If X31CopyFile(cRootPath+"DATA\"+"SF3.DTC",cRootPath+cStartPath+"SF3PARASFZ.DTC")
				
				cNewArq := 'SF3PARASFZ'
				dbUseArea(.T.,'CTREE',cNewArq,, .F., .F.)		
				dbSelectArea(cNewArq)
				
				Copy To &cNewArq Delimited
				
				dbSelectArea("SFZ")
				Append From &cNewArq Delimited
				
				If !TcDelfile("SF3")
					Ferase(cRootPath+"DATA\SF3"+GetDBExtension())
					Ferase(cRootPath+"DATA\SF3"+OrdBagExt())			
				EndIf		
				
			EndIf
		#ENDIF
			
	EndIf
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FVerComparºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se compras está especifico e faturamento comp. e   º±±
±±º          ³vice versa.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FVerCompar

Local cAcsCom:=""
Local cAcsFat:=""

/*
"001","Financeiro"
"002","Compras"
"003","Estoque"
"004","Faturamento"
*/

If ( Select("FILINFO") > 0 )
	  	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("002")
	If !Eof()
		cAcsCom:=FILINFO->ACCESS
	EndIf
	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("004")
	If !Eof()
		cAcsFat:=FILINFO->ACCESS
	EndIf
	
	Do Case
		Case cAcsCom=="N" .And. cAcsFat=="S"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("004")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"			
			MsUnlock()			
			Aviso("ATENCAO","O módulo de FATURAMENTO não terá o tipo de acesso centralizado!",{'Ok'})
		Case cAcsCom=="S" .And. cAcsFat=="N"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("002")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"
			MsUnlock()
			Aviso("ATENCAO","O módulo de COMPRAS não terá o tipo de acesso centralizado!",{'Ok'})
	EndCase
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuLvrTesºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos na TES do Livro Fiscal                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuLvrTes

dbSelectArea("SF4")
dbGoTop()

While ( !Eof() ) 

	Reclock("SF4",.F.)
	Replace F4_LFICM With "1"
	Replace F4_LFIPI With "1"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSF4  ºAutor  ³Rafael Almeida				³  20/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os campos F4_PODER3, F4_CSTPIS, F4_CSTCOF          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function FAtuSF4()

Local aAreaOld := GetArea()

dbSelectArea("SF4")
dbSetOrder(1)

While SF4->(!Eof())   

	RecLock("SF4",.F.)
	If Empty(SF4->F4_PODER3)
		SF4->F4_PODER3 := "N"
	EndIf           
	
	If Empty(SF4->F4_CSTPIS) .And. SF4->F4_PISCOF $ "1/3" 
		SF4->F4_CSTPIS := "01"
	EndIf     

	If Empty(SF4->F4_CSTCOF) .And. SF4->F4_PISCOF $ "2/3" 
		SF4->F4_CSTCOF := "01"
	EndIf     

	SF4->(MsUnlock())
	SF4->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSAG  ºAutor  ³Adalton Martins Gomesº Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere registro de controle de qualidade "CQ" em SAG        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
DBselectArea("SB1")
dbsetorder(1)
dbgotop()
while !eof()
  if ALLTRIM(SB1->B1_CQ)==""
	RecLock("SB1", .F.)
	SB1->B1_CQ:="2" //NÃO CONTROLA
	MsUnLock()			  
  endif
  dbskip()
enddo
RestArea(_aarea)
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuRateioºAutor  ³Daniel Matos        º Data ³  01/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Deleta resgitros de rateio no SDE se nao existir o título. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuRateio()

dbSelectArea("SDE")
dbGoTop()
While ( SDE->(!EoF()) )
    
	//Contas a Pagar
	If AllTrim(SDE->DE_Origem) == "SM1M020"
		dbSelectArea("SE2")
		dbSetOrder(1) //E2_FILIAL, E2_NUM, E2_PARCELA, E2_TIPO, E2_PESSOA, E2_SERIE, R_E_C_N_O_, D_E_L_E_T_
		If !dbSeek(xFilial("SE2")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	//Contas a Receber
	If AllTrim(SDE->DE_Origem) == "SM1M010"
		dbSelectArea("SE1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SE1")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	SDE->(dbSkip())
EndDo

Return ( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSF4  ºAutor  ³Rafael Almeida				³  20/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os campos B1_RASTRO                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function FAtuLote()

Local aAreaOld := GetArea()

dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
While SB1->(!Eof())   
	If Empty(SB1->B1_RASTRO)
		RecLock("SB1",.F.)
		SB1->B1_RASTRO := "N"
		SB1->(MsUnlock())
	EndIf           

	SB1->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil



Static Function FSA1020809()

SA1->(dbGoTop())
While SA1->( ! EoF() )

	Reclock("SA1",.F.)
	SA1->A1_TPCGC := IIf(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==11,"F",Iif(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==14,"J",""))
	MsUnlock()
		
	SA1->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuMashupºAutor  ³Daniel A.M. Moreira           02/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza informações do Mashup TOTVS                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FAtuMashup

Local cPesqA1 := xFilial("SXV")+"Correios.PesquisaCEP                    SA1"
Local cPesqA2 := xFilial("SXV")+"Correios.PesquisaCEP                    SA2"
Local cPesqA6 := xFilial("SXV")+"Correios.PesquisaCEP                    SA6"
Local cPesqRF := xFilial("SXV")+"ReceitaFederal.CPF_CNPJ                 SA1"
Local cMemoA1 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A1_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>';
					+'                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A1_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A1_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A1_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A1_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A1_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA2 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A2_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>';
					+'                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A2_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A2_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A2_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A2_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A2_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA6 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A6_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>';
					+'                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A6_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A6_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A6_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A6_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A6_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'

SXV->(dbSetOrder(1))
If SXV->(dbSeek(cPesqA1))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA1
	MsUnlock()
EndIf

If SXV->(dbSeek(cPesqA2))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA2
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqA6))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA6
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqRF))
	RecLock("SXV",.F.)
	SXV->XV_Type   := "SOAMashupStudioService"
	MsUnLock()
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GIniRefRatºAutor  ³Daniel A.M. Moreira           02/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³RefreshRate no INI do server (sobe serviço do WF)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function GIniRefRat

If "WFONSTART" $ GetPvProfString("ONSTART","JOBS","",GetSrvIni())
                DeleteKeyIni( "ONSTART", "REFRESHRATE",GetSrvIni())
                WritePProString ("ONSTART", "REFRESHRATE", "180",GetSrvIni())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FSEAcomSC5ºAutor  ³Daniel A.M. Moreira           06/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao excluir um PDV deve ser excluído também a tabela SEA.   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FSEAcomSC5

SEA->(dbGotop())
While (! SEA->(EoF()))
	SC5->(dbSetOrder(1))
	If !SC5->(dbSeek(xFilial("SC5")+SEA->EA_Num))
		Reclock("SEA",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SEA->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FSDEcomSF2ºAutor  ³Fluvio                        06/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao excluir um NF de Saida deve ser excluído também a       º±±
±±º          ³ tabela SDE.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FSDEcomSF2

SDE->(dbGotop())
While (! SDE->(EoF()))
	SF2->(dbSetOrder(1))
	If !SF2->(dbSeek(xFilial("SF2")+SDE->DE_DOC))
		Reclock("SDE",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SDE->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuTabPrcºAutor  ³Daniel A.M. Moreira           10/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos e tabelas referentes a tabela de preços.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function FAtuTabPrc

SA1->(dbGotop())
While (! SA1->(EoF()))

	If !Empty(SA1->A1_Tabela) .And. Len(AllTrim(SA1->A1_Tabela)) <> 3
		Reclock("SA1",.F.)
		SA1->A1_Tabela := "00"+AllTrim(SA1->A1_Tabela)
		MsUnlock()
	EndIf

	SA1->(dbSkip())
EndDo

SC5->(dbGotop())
While (! SC5->(EoF()))

	If !Empty(SC5->C5_Tabela)  .And. Len(AllTrim(SC5->C5_Tabela)) <> 3
		Reclock("SC5",.F.)
		SC5->C5_Tabela := "00"+AllTrim(SC5->C5_Tabela)
		MsUnlock()
	EndIf

	SC5->(dbSkip())
EndDo

SF2->(dbGotop())
While (! SF2->(EoF()))

	If !Empty(SF2->F2_Tabela) .And. Len(AllTrim(SF2->F2_Tabela)) <> 3
		Reclock("SF2",.F.)
		SF2->F2_Tabela := "00"+AllTrim(SF2->F2_Tabela)
		MsUnlock()
	EndIf

	SF2->(dbSkip())
EndDo

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"001"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "001"
	DA0->DA0_DESCRI := "PADRÃO"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"
	MsUnlock()
	ConfirmSx8()
EndIf

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"002"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "002"
	DA0->DA0_DESCRI := "PROMOCIONAL"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"
	MsUnlock()
	ConfirmSx8()
EndIf

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"003"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "003"
	DA0->DA0_DESCRI := "PREFERENCIAL"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"	
	MsUnlock()
	ConfirmSx8()
EndIf
Return Nil



Static Function FZapSx5

SX5->(dbGoTop())
While SX5->(!EoF())
	RecLock("SX5",.F.)
	dbDelete()
	MsUnlock()
	SX5->(dbSkip())
EndDo
			
Return Nil



Static Function FLibSX598

SX5->(dbSeek(xFilial("SX5")+"98"))
While SX5->(!EoF()) .And. SX5->X5_Tabela == "98"
	RecLock("SX5",.F.)
	SX5->X5_LIBINC := "S"
	MsUnlock()
	SX5->(dbSkip())
EndDo

Return Nil
Static Function FAtuDtFb() 

Local aAreaOld := GetArea()
Local oTLogger := SmGetTblogger("database")
Local aSnapShot

dbSelectArea("SB1")
dbSetOrder(1)              
dbGoTop()
While SB1->(!Eof()) 
	If SB1->B1_RASTRO == "N"
		SB1->(dbSkip())     
		Loop
	EndIf   
	
	dbSelectArea("SB2")
	dbSetOrder(1)            
	dbSeek(xFilial("SB2")+SB1->B1_CODPROD)
	While SB2->(!Eof()).And. SB1->B1_CODPROD == SB2->B2_CODPROD
		If Empty(SB2->B2_LOTE)	
			SB2->(dbSkip())
			Loop
		EndIf                             
		If Empty(SB2->B2_DTFABRI) .And. !Empty(SB2->B2_LOTE)
			RecLock("SB2",.F.)
			SB2->B2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SB2->(dbSkip())
	EndDo

	dbSelectArea("SD1")
	dbSetOrder(2) 
	dbSeek(xFilial("SD1")+SB1->B1_CODPROD)
	While SD1->(!Eof()).And. SB1->B1_CODPROD == SD1->D1_CODPROD
		If Empty(SD1->D1_DTFABRI) .And. !Empty(SD1->D1_LOTE)
			RecLock("SD1",.F.)
			SD1->D1_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD1->(dbSkip())
	EndDo
	
	dbSelectArea("SD3")
	dbSetOrder(1)
	dbSeek(xFilial("SD3")+SB1->B1_CODPROD)
	While SD3->(!Eof()).And. SB1->B1_CODPROD == SD3->D3_CODPROD
		If Empty(SD3->D3_DTFABRI) .And. !Empty(SD3->D3_LOTE)
			RecLock("SD3",.F.)
			SD3->D3_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD3->(dbSkip())
	EndDo
	
	dbSelectArea("SB9")
	dbSetOrder(1)      
	dbSeek(xFilial("SB9")+SB1->B1_CODPROD)
	While SB9->(!Eof()).And. SB1->B1_CODPROD == SB9->B9_CODPROD
		If Empty(SB9->B9_DTFABRI) .And. !Empty(SB9->B9_LOTE)
			RecLock("SB9",.F.)
			SB9->B9_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SB9->(dbSkip())
	EndDo
	
	dbSelectArea("SD2")
	dbSetOrder(2)           
	dbSeek(xFilial("SD2")+SB1->B1_CODPROD)
	While SD2->(!Eof()).And. SB1->B1_CODPROD == SD2->D2_CODPROD
		If Empty(SD2->D2_DTFABRI) .And. !Empty(SD2->D2_LOTE)
			RecLock("SD2",.F.)
			SD2->D2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD2->(dbSkip())
	EndDo
	
	dbSelectArea("SC6")
	dbSetOrder(2)  
	dbSeek(xFilial("SC6")+SB1->B1_CODPROD)
	While SC6->(!Eof()).And. SB1->B1_CODPROD == SC6->C6_CODPROD
		If Empty(SC6->C6_DTFABRI) .And. !Empty(SC6->C6_LOTE)
			RecLock("SC6",.F.)
			SC6->C6_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SC6->(dbSkip())
	EndDo
	
	dbSelectArea("SC2")
	dbSetOrder(2)           
	dbSeek(xFilial("SC2")+SB1->B1_CODPROD)
	While SC2->(!Eof()).And. SB1->B1_CODPROD == SC2->C2_CODPROD
		If Empty(SC2->C2_DTFABRI) .And. !Empty(SC2->C2_LOTE)
			aSnapShot := SmTabSnapShot("SC2")
			RecLock("SC2",.F.)
			SC2->C2_DTFABRI := StoD("20081201")	
			MsUnlock()
			oTLogger:Update("SC2", aSnapShot)
		EndIf
		SC2->(dbSkip())
	EndDo
	
	dbSelectArea("SD4")
	dbSetOrder(1)    
	dbSeek(xFilial("SD4")+SB1->B1_CODPROD)
	While SD4->(!Eof()).And. SB1->B1_CODPROD == SD4->D4_CODPROD
		If Empty(SD4->D4_DTFABRI) .And. !Empty(SD4->D4_LOTE)
			aSnapShot := SmTabSnapShot("SD4")
			RecLock("SD4",.F.)
			SD4->D4_DTFABRI := StoD("20081201")	
			MsUnlock()
			oTLogger:Update("SD4", aSnapShot)
		EndIf
		SD4->(dbSkip())
	EndDo
	
	dbSelectArea("SB7")
	dbSetOrder(3)                                
	dbSeek(xFilial("SB7")+SB1->B1_CODPROD)
	While SB7->(!Eof()).And. SB1->B1_CODPROD == SB7->B7_COD
		If Empty(SB7->B7_DTFABRI) .And. !Empty(SB7->B7_LOTE)
			RecLock("SB7",.F.)
			SB7->B7_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf      
		SB7->(dbSkip())
	EndDo
	
	dbSelectArea("SB6")
	dbSetOrder(1)	   
	dbSeek(xFilial("SB6")+SB1->B1_CODPROD)
	While SB6->(!Eof()).And. SB1->B1_CODPROD == SB6->B6_PRODUTO
		If Empty(SB6->B6_DTFABRI) .And. !Empty(SB6->B6_LOTE)
			RecLock("SB6",.F.)
			SB6->B6_DTFABRI := StoD("20081201")	
			MsUnlock()		
		EndIf         
		SB6->(dbSkip())
	EndDo
		
	SB1->(dbSkip())
EndDo
          
RestArea(aAreaOld)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuB1Ori ºAutor  ³Daniel A.M. Moreira           15/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza B1_ORIGEM                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FAtuB1Ori

SB1->(dbGoTop())
While SB1->(!Eof())
	
	If Empty(SB1->B1_Origem)
		RecLock("SB1",.F.)	
		SB1->B1_Origem := "0"
		MsUnlock()
	EndIf

	SB1->(dbSkip())
EndDo

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuNfse  ºAutor  ³Rafael Almeida                30/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos para NFSe                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FAtuNfse()

dbSelectArea("SF2")
dbSetOrder(1)
dbGoTop()
While SF2->(!Eof())
	If Empty(SF2->F2_ESPECIE)
		RecLock("SF2",.F.)
		SF2->F2_ESPECIE := "NF"
		SF2->(MsUnlock())
	EndIf
	SF2->(dbSkip())
EndDo

dbSelectArea("SC5")
dbSetOrder(1)
dbGoTop()          
While SC5->(!Eof())        
	If Empty(SC5->C5_ESPECIE)
		RecLock("SC5",.F.)
		SC5->C5_ESPECIE := "NF"
		SC5->(MsUnlock())
	EndIf
	SC5->(dbSkip())
EndDo

Return Nil                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FMashupRAISºAutor  ³Daniel A.M. Moreira           21/12/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza informações do Mashup TOTVS                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Static Function FMashupRAIS

/*
	Local cPesq := xFilial("SXV")+"MTE.MunicipiosRAIS" + SPACE(40-LEN("MTE.MunicipiosRAIS") )
	Local cMemo := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A1_EST</CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>ESTADO</PARAMETRO><TIPO>List</TIPO><OBRIGAT>1</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A1_COD_MUN</CAMPO><PARAMETRO>CODIGO</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
	
	SXV->(dbSetOrder(1))
	If !SXV->(dbSeek(cPesq))
		RecLock("SXV",.T.)
		SXV->XV_Mashup  := "MTE.MunicipiosRAIS"
		SXV->XV_Type    := "SOAMashupStudioService"
		SXV->XV_Title   := "Rais - Pesquisa Cidade"
		SXV->XV_Descri  := "Atraves desse recurso e possivel consultar o código do municipio"
		SXV->XV_Alias   := "SA1"
		SXV->XV_ChgInfo := "1"
		SXV->XV_Version := 1              
		SXV->XV_Memo    := cMemo
		MsUnlock()
	EndIf
*/

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSB6   ºAutor  ³Daniel A.M. Moreira           25/01/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acerta SB6 que nao possui lote e a nota origem possui       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FLoteSB6

SB6->(dbGoTop())
While SB6->( !EoF() )

	If Empty(SB6->B6_LOTE)
		SD2->(dbSetOrder(8))	
		If SD2->(dbSeek(xFilial("SD2")+DTOS(SB6->B6_EMISSAO)+SB6->B6_IDENT))
			Reclock("SB6",.F.)
			SB6->B6_LOTE	:= SD2->D2_LOTE
			SB6->B6_DTVALID := SD2->D2_DTVALID
			SB6->B6_DTFABRI := SD2->D2_DTFABRI
			MsUnlock()
		Else
			SD1->(dbSetOrder(8))	
			If SD1->(dbSeek(xFilial("SD1")+DTOS(SB6->B6_EMISSAO)+SB6->B6_IDENT))
				Reclock("SB6",.F.)
				SB6->B6_LOTE	:= SD1->D1_LOTE
				SB6->B6_DTVALID := SD1->D1_DTVALID
				SB6->B6_DTFABRI := SD1->D1_DTFABRI
				MsUnlock()
			EndIf
		EndIf		
	EndIf

	SB6->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSB2  ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SB2 campo B2_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSB2()
Local aArea    := GetArea()
DbSelectArea("SB2")
DbGoTop()

While SB2->( !Eof() )
	If !Empty(SB2->B2_LOTE) .and. Empty(SB2->B2_DTFABRI)
		DbSelectArea("SD1")
		DbSetOrder(10)
		If DbSeek(xFilial("SD1")+SB2->(B2_CODPROD+B2_LOCAL+B2_LOTE))
			RecLock("SB2",.F.)
			If Empty(SB2->B2_DTFABRI)
				SB2->B2_DTFABRI := SD1->D1_DTFABRI
			EndIf
			If Empty(SB2->B2_DTVALID)
				SB2->B2_DTVALID := SD1->D1_DTVALID
			EndIf
			MsUnlock()
		Else
			RecLock("SB2",.F.)
			SB2->B2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
	EndIf
	SB2->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSC6  ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SC6 campo C6_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSC6()
Local aArea    := GetArea()
DbSelectArea("SC6")
DbGoTop()

While SC6->( !Eof() )
	If !Empty(SC6->C6_LOTE) .and. (Empty(SC6->C6_DTFABRI) .or. Empty(SC6->C6_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SC6->(C6_CODPROD+C6_LOCAL+C6_LOTE))
			RecLock("SC6",.F.)
			If Empty(SC6->C6_DTFABRI)
				SC6->C6_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SC6->C6_DTVALID)
				SC6->C6_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SC6->( DbSkip() )
EndDo

RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSD2  ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SD2 campo D2_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSD2()
Local aArea    := GetArea()
DbSelectArea("SD2")
DbGoTop()

While SD2->( !Eof() )
	If !Empty(SD2->D2_LOTE) .and. (Empty(SD2->D2_DTFABRI) .or. Empty(SD2->D2_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SD2->(D2_CODPROD+D2_LOCAL+D2_LOTE))
			RecLock("SD2",.F.)
			If Empty(SD2->D2_DTFABRI)
				SD2->D2_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SD2->D2_DTVALID)
				SD2->D2_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SD2->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSD3  ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SD3 campo D3_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSD3()
Local aArea    := GetArea()
DbSelectArea("SD3")
DbGoTop()

While SD3->( !Eof() )
	If !Empty(SD3->D3_LOTE) .and. (Empty(SD3->D3_DTFABRI) .or. Empty(SD3->D3_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SD3->(D3_CODPROD+D3_LOCAL+D3_LOTE))
			RecLock("SD3",.F.)
			If Empty(SD3->D3_DTFABRI)
				SD3->D3_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SD3->D3_DTVALID)
				SD3->D3_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SD3->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSB62 ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SB6 campo B6_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSB62()
Local aArea    := GetArea()
DbSelectArea("SB6")
DbGoTop()

While SB6->( !Eof() )
	If !Empty(SB6->B6_LOTE) .and. (Empty(SB6->B6_DTFABRI) .or. Empty(SB6->B6_DTVALID))
		DbSelectArea("SD2")
		DbSetOrder(10)
		If DbSeek(xFilial("SD2")+SB6->(B6_PRODUTO+B6_LOCAL+B6_LOTE+DTOS(B6_EMISSAO)))
			RecLock("SB6",.F.)
			If Empty(SB6->B6_IDENTB6)
				SB6->B6_IDENTB6 := SD2->D2_IDENTB6
			EndIf
			If Empty(SB6->B6_DTFABRI)
				SB6->B6_DTFABRI := SD2->D2_DTFABRI
			EndIf
			If Empty(SB6->B6_DTVALID)
				SB6->B6_DTVALID := SD2->D2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SB6->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FLoteSB9  ºAutor  ³WILSON JORGE TEDOKONº Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige SB9 campo B9_DTFABRI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FLoteSB9()
Local aArea    := GetArea()
DbSelectArea("SB9")
DbGoTop()

While SB9->( !Eof() )
	If !Empty(SB9->B9_LOTE) .and. (Empty(SB9->B9_DTFABRI) .or. Empty(SB9->B9_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SB9->(B9_CODPROD+B9_LOCAL+B9_LOTE))
			RecLock("SB9",.F.)
			If Empty(SB9->B9_DTFABRI)
				SB9->B9_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SB9->B9_DTVALID)
				SB9->B9_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SB9->( DbSkip() )
EndDo

RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RepVBrtIt³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para compor o campo VALBRUT das tabelas SD2/SD1     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function RepVBrtIt()

Rebuild("SD2")
Rebuild("SD1")

Return

Static function Rebuild(cAliasFil)
Local	ny        := 1
Local cFilter   := ""
Local cNota     := ""
Local nItem     := 0
Local cAliasCab := Iif(cAliasFil == "SD2","SF2","SF1")
Local cAliasCam := Substr(cAliasFil,2,2)
Local lNota     := .F.
Private aRelImp 	:= {}
Private aNfvRetIr	:= {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 11/02/2010
Private aNFBasRet	:= {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 11/02/2010

dbSelectArea(cAliasFil)
dbSetOrder(1)
	
dbSelectArea(cAliasCab)
dbSetOrder(1)

cFilter := 	cAliasCam + "_VALBRUT <= 0 .And. !Empty(" + cAliasCam + "_DOC) " 

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
cNota := ""
Begin transaction

While (cAliasfil)->(!Eof() ) 
	If cAliasFil == "SD2"
		IncProc("Reprocessando os registros de saída...")
	ElseIf cAliasFil == "SD1"
		IncProc("Reprocessando os registros de entrada...")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a execução das funções fiscais.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasFil == "SD2"
		lNota := cNota <> xFilial(cAliasCab) + (cAliasfil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
	ElseIf cAliasFil == "SD1"
		lNota := cNota <> xFilial(cAliasCab) + (cAliasfil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
	EndIf
	If lNota
		aRelImp := MaFisRelImp("MT100",{cAliasCab,cAliasFil})
		MaFisSave()
		MaFisEnd()

		If cAliasFil == "SD2"
			cNota := xFilial(cAliasCab) + (cAliasFil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
			If SF2->( MsSeek( cNota ) )
				If !MaFisFound("NF")
					MaFisIni(SF2->F2_PESSOA,"C","N",Nil,aRelImp,,!.F.)
				EndIf
			EndIf

		ElseIf cAliasFil == "SD1"
			cNota := xFilial(cAliasCab) + (cAliasFil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
			If SF1->( MsSeek( cNota ) )
				If !MaFisFound("NF")
					MaFisIni(SF1->F1_PESSOA,"C","N",Nil,aRelImp,,!.F.)
				EndIf
			EndIf
		EndIf
		nItem := 0
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a execução das funções fiscais relcionada aos itens.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	nItem++
  	MaFisIniLoad(nItem)
	For ny := 1 To Len(aRelImp)
		If aRelImp[ny][1]==cAliasFil
			MaFisLoad(aRelImp[ny][3],(cAliasFil)->(FieldGet(FieldPos(aRelImp[ny][2]))),nItem)
		EndIf
	Next ny

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³USEI O MSGSTOP SO PARA MOSTRAR O RETORNO DO VALBRUT VC DEVE GRAVAR NO D2 .                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//MsgStop(MaFisRet(nItem,"IT_TOTAL"))
	MaFisEndLoad(nItem)			          
	Reclock(cAliasFil,.F.)
	If cAliasFil == "SD2"
		(cAliasFil)->D2_VALBRUT := MaFisRet(nItem,"IT_TOTAL")
	ElseIf cAliasFil == "SD1"
		(cAliasFil)->D1_VALBRUT := MaFisRet(nItem,"IT_TOTAL")
	EndIf
	(cAliasFil)->( MsUnlock() )
	(cAliasFil)->(dbSkip())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encerrra a execução das funções fiscais.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasFil == "SD2" 
		If cNota <> xFilial(cAliasCab) + (cAliasFil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
			MaFisEnd()
		EndIf
	ElseIf cAliasFil == "SD1"
		If cNota <> xFilial(cAliasCab) + (cAliasFil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
			MaFisEnd()
		EndIf
	EndIf
EndDo
End Transaction
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F4_DESPICMºAutor  ³WILSON JORGE TEDOKONº Data ³  10/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (F4_DESPICM)                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F4_DESPICM()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	If Empty(SF4->F4_DESPICM)
		Reclock("SF4",.F.)
		SF4->F4_DESPICM:="1"	
		MsUnlock()
	EndIf
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ZerDupDev³ Autor ³ Wellington A Santos   ³ Data ³19/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para zerar o campo de valor de duplicata de notas   ³±±
±±³          ³ de devolucao                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/             
Static Function ZerDupDev()
Local cFilter   := ""
Local cAliasFil := "SF2"
Local aAreaSF2  := SF2->( GetArea() )
Local aAreaSC5  := SC5->( GetArea() )
cFilter := 	" F2_TIPO == '2' .And. F2_BASEDUP > 0 "

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Reprocessando os registros de saída...")
	RecLock("SF2",.F.)
	SF2->F2_BASEDUP := 0
	SF2->( MsUnlock() )
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction
(cAliasFil)->(DbClearFilter() )

cFilter := 	" C5_TIPO == '2' .And. C5_BASEDUP > 0 "

cAliasFil := "SC5"

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Reprocessando os registros de pedidos...")
	RecLock("SC5",.F.)
	SC5->C5_BASEDUP := 0
	SC5->( MsUnlock() )
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction
(cAliasFil)->(DbClearFilter() )

RestArea(aAreaSF2)
RestArea(aAreaSC5)


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdRateio ³ Autor ³ Jose C. Frasson       ³ Data ³ 30.06.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Pesquisar por registros no Contas a Pagar/Receber que nao   ³±±
±±³          ³possuam o campo Rateio preenchido com "S" e corrgir gravando³±±
±±³          ³essa informação.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rateios por NF Entrada/Saida e Pedido de Venda             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß    
/*/
Function UpdRateio()
Local aArea     := GetArea()
Local cAlias 	:= ""
Local cPrefixo	:= ""
Local cFiltro	:= ""

dbSelectArea("SE1")
dbSetOrder(2)

dbSelectArea("SE2")
dbSetOrder(2)

cFiltro := "Alltrim(DE_ORIGEM) $ 'SM2M040|SM4M030'"

dbSelectArea("SDE")
dbSetOrder(1)
Set Filter To &cFiltro    
SDE->(dbGotop())

Do While SDE->(!Eof())
	IncProc("Reprocessando os registros de rateio...")
	
	cAlias 		:= IIF(SDE->DE_ORIGEM = "SM2M040", "SE2","SE1")
	cPrefixo 	:= IIF(SDE->DE_ORIGEM = "SM2M040", "E2_","E1_")

	If Alltrim(SDE->DE_ORIGEM) = "SM2M040" // Doc. Entrada
		SE2->( dbSetOrder(2) )
		If SE2->( dbSeek( xFilial("SE2") + SDE->(DE_PESSOA + DE_DOC) ))
			While 	SE2->( !Eof() ) .And. ;
					SE2->( E2_FILIAL + E2_PESSOA + E2_NUM ) == SDE->( DE_FILIAL + DE_PESSOA + DE_DOC )
				If SE2->E2_SERIE == SDE->DE_SERIE .and. Empty(SE2->E2_RATEIO)
					Reclock("SE2",.F.)
					SE2->E2_RATEIO := "S"
					SE2->(MsUnlock()) 
				Endif
				
				SE2->( dbskip()) 
			Enddo
		Endif
    Else
		SE1->( dbSetOrder(2) )
		If SE1->( dbSeek( xFilial("SE1") + SDE->(DE_PESSOA + DE_DOC) ))
			While 	SE1->( !Eof() ) .And. ;
					SE1->( E1_FILIAL + E1_PESSOA + E1_NUM ) == SDE->( DE_FILIAL + DE_PESSOA + DE_DOC )
				If SE1->E1_SERIE == SDE->DE_SERIE .and. Empty(SE1->E1_RATEIO)
					Reclock("SE1",.F.)
					SE1->E1_RATEIO := "S"
					SE1->(MsUnlock()) 
				Endif
				
				SE1->( dbskip()) 
			Enddo
		Endif
	Endif
	
	SDE->( dbskip() )
Enddo

dbSelectArea("SDE")
Set Filter To 

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MascEnt  ³ Autor ³ Wellington A Santos   ³ Data ³11/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para adequacao da mascara gravada na base de dados  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MascEnt()
Local aAreaSA1  := SA1->( GetArea() )
Local cAliasFil := "SA1"

(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Processando os registros...")
	If (cAliasFil)->A1_TPCGC == "J" .And. Len( AllTrim( (cAliasFil)->A1_CGC) ) < 18 .And. !Empty((cAliasFil)->A1_CGC)
		RecLock(cAliasFil,.F.)
		(cAliasFil)->A1_CGC := SA1->( Substr( A1_CGC, 1,2 ) + "." + Substr( A1_CGC, 3,3 ) + "." + Substr( A1_CGC, 6,3 ) + "/" + Substr( A1_CGC, 9,4 ) + "-" + Substr(A1_CGC, 13, 2 ) )
		(cAliasFil)->( MsUnlock() )
	ElseIf (cAliasFil)->A1_TPCGC == "F" .And. Len( AllTrim( (cAliasFil)->A1_CGC) ) < 14 .And. !Empty((cAliasFil)->A1_CGC)
		RecLock(cAliasFil,.F.)
		(cAliasFil)->A1_CGC := SA1->( Substr( A1_CGC, 1,3 ) + "." + Substr( A1_CGC, 4,3 ) + "." + Substr( A1_CGC, 7,3 ) + "-" + Substr( A1_CGC, 10,2 ) )
		(cAliasFil)->( MsUnlock() )
	EndIf
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction

RestArea(aAreaSA1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F4_DESCONDºAutor  ³WILSON JORGE TEDOKONº Data ³  09/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (F4_DESCOND)                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F4_DESCOND()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	If Empty(SF4->F4_DESCOND)
		Reclock("SF4",.F.)
		SF4->F4_DESCOND:="2"	
		MsUnlock()
	EndIf
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdFilEmp ³ Autor ³ WILSON JORGE TEDOKON ³ Data ³13/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizao do conteudo do campo filial, incluindo "  " ou a filial 
               corrente - caso seja exclusivo
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFilEmp(cEmp)
Local nCont      := 0
Local nTotal     := 0
Local nI         := 0
Local nJ         := 0
Local aTabMod    := {}

//Local aTabs := {"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"}
Local aTabs      := {}
Local aMod       := BRAAliasDic()
Local cPrefCpo   := ""
Local cFilter    := ""

For nI := 1 to Len(aMod)
	aTabMod := StrToKArr(aMod[nI][4], "/")
	For nJ := 1 to Len(aTabMod)
		aAdd(aTabs, aTabMod[nJ])
	Next nJ
Next nI

nTotal := Len( aTabs )

For nCont := 1 to nTotal
	
	If AliasInDic(aTabs[nCont])
	
		//formando o nome do campo
		If Left(aTabs[nCont],1) == "S"
			cPrefCpo := substr(aTabs[nCont], 2, 2)+"_FILIAL"
		Else
			cPrefCpo := substr(aTabs[nCont], 1, 3)+"_FILIAL"
		EndIf
		
		dbselectarea(aTabs[nCont]) 
		Set Index To
		(aTabs[nCont])->(dbGotop())
		
		cFilter := 	"Left(" + cPrefCpo +",2) == '" + cEmp +"' "

		(aTabs[nCont])->( dbSetFilter({|| &cFilter },cFilter)  ) 

		If aTabs[nCont] == "SC7"
			While SC7->(!Eof())
				If Left(SC7->C7_FILIAL,2) == cEmp
					Reclock("SC7",.F.)
					SC7->C7_FILENT := IIf(Empty(SC7->C7_FILENT),xFilial("SC7"),SC7->C7_FILENT)
					SC7->C7_FILCOB := IIf(Empty(SC7->C7_FILCOB),xFilial("SC7"),SC7->C7_FILCOB)   
					&(cPrefCpo) := xFilial(aTabs[nCont])
					Msunlock()
				EndIf
				SC7->(dbSkip())
			End
		EndIf
		
		While (aTabs[nCont])->(!Eof())
			If Left(&(cPrefCpo),2) == cEmp
				Reclock(aTabs[nCont],.F.)
				&(cPrefCpo) := xFilial(aTabs[nCont])
				Msunlock()
			EndIf
			(aTabs[nCont])->(dbSkip())
		EnddO
		
		dbselectarea(aTabs[nCont]) 
		dbCloseArea()
		ChkFile(aTabs[nCont])
		
	EndIf
	
next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ac_Simples³ Autor ³ Wellington A Santos   ³ Data ³02/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerto da tabela de clientes e Substituicao tributaria     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac_Simples()
Local aAreaSA1  := SA1->( GetArea() )
Local aAreaSFZ  := SFZ->( GetArea() )

Local cFilter   := ""

SFZ->( DbSetOrder(1) ) 

cFilter := " Empty(FZ_OPTANTE) "
SFZ->( dbSetFilter({|| &cFilter },cFilter)  ) 
SFZ->( DbGoTop() )

ProcRegua(SFZ->( RecCount() ) )
Begin Transaction
Do While SFZ->(!Eof() )
	IncProc("Processando os registros da tabela de substituicao tributaria...")

	Reclock("SFZ",.F.)
	SFZ->FZ_OPTANTE := "2"
	SFZ->( MsUnLock() )

	SFZ->( DbSkip() )
EndDo

SFZ->( DbClearFilter() )

SA1->( DbSetOrder(1) ) 
cFilter := " Empty(A1_SIMPLES) "
SA1->( dbSetFilter({|| &cFilter },cFilter)  ) 
SA1->( DbGoTop() )

ProcRegua(SA1->( RecCount() ) )

Do While SA1->(!Eof() )
	IncProc("Processando os registros da tabela de substituicao tributaria...")
    
	Reclock("SA1",.F.)
	SA1->A1_SIMPLES := "2"
	SA1->( MsUnLock() )

	SA1->( DbSkip() )
EndDo
End Transaction

SA1->( DbClearFilter() )

RestArea(aAreaSA1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ac_Rateio³ Autor ³ Wellington A Santos   ³ Data ³24/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerto da tabela de rateio para corrigir a origem          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac_Rateio()
Local aAreaSDE  := SDE->( GetArea() )

Local cFilter   := ""

SDE->( DbSetOrder(1) ) 
cFilter := " !Empty(DE_SERIE) "

SDE->( dbSetFilter({|| &cFilter },cFilter)  ) 
SDE->( DbGoTop() )

ProcRegua(SDE->( RecCount() ) )
Begin Transaction
Do While SDE->(!Eof() )
	IncProc("Processando os registros NF Saida...")

	If AllTrim( SDE->DE_ORIGEM ) == "SM2M030"
		Reclock("SDE",.F.)
		SDE->DE_ORIGEM := "SM2M040"
		SDE->( MsUnLock() )
	ElseIf AllTrim( SDE->DE_ORIGEM ) == "SM4M010"
		Reclock("SDE",.F.)
		SDE->DE_ORIGEM := "SM4M030"
		SDE->( MsUnLock() )
	EndIf	
	SDE->( DbSkip() )
EndDo
End Transaction
SDE->( DbClearFilter() )

RestArea(aAreaSDE)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ DelIndex  ³ Autor ³ WILSON JORGE TEDOKON ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui os indices                                           ±±   
                                                                           ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelIndex(aTables)
Local nI         := 0
Local nJ         := 0 
Local nPos       := 0
Local cIndex     := ""
Local aDicBra    := {}

#IFDEF TOP
	aDicBra    := SmallDic()
	For nI:= 1 to Len(aTables)
		nPos := aScan(aDicBra,{|x| x[1] == aTables[nI]})
		cIndex     := "0"
		DbSelectArea(aTables[nI])

		For nJ := 1 to Len(aDicBra[nPos][3])
			cIndex := Soma1(cIndex)
			// Exclui os indices do top connect
			TcInternal(60,aTables[nI]+"|"+aTables[nI]+cIndex)
		Next nJ
		
	Next nI
#ELSE
	For nI:= 1 to Len(aTables)
	
		DbSelectArea(aTables[nI])
		CtreeDelIdxs()
	Next nI
#ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTUPDDoc  ³ Autor ³ WILSON JORGE TEDOKON ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os campos de documento.                            ±±   
±±           ³                                                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTUPDDoc()

DbSelectArea("SF1")
DbGoTop()
While !Eof()
	If Len(AllTrim(F1_DOC)) < 9
		RecLock("SF1",.F.)
		F1_DOC := StrZero(0, 9 -  Len(AllTrim(F1_DOC)) ) + AllTrim(F1_DOC)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SD1")
DbGoTop()
While !Eof()
	If Len(AllTrim(D1_DOC)) < 9
		RecLock("SD1",.F.)
		D1_DOC := StrZero(0, 9 -  Len(AllTrim(D1_DOC)) ) + AllTrim(D1_DOC)
		MsUnLock()
	EndIf
	If Len(AllTrim(D1_NFORI)) < 9
		RecLock("SD1",.F.)
		D1_NFORI := StrZero(0, 9 -  Len(AllTrim(D1_NFORI)) ) + AllTrim(D1_NFORI)
		MsUnLock()
	EndIf	
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SF2")
DbGoTop()
While !Eof()
	If Len(AllTrim(F2_DOC)) < 9
		RecLock("SF2",.F.)
		F2_DOC := StrZero(0, 9 -  Len(AllTrim(F2_DOC)) ) + AllTrim(F2_DOC)
		MsUnLock()
	EndIf
	If !Empty(F2_NFRETIR) .And. Len(AllTrim(F2_NFRETIR)) < 12
		RecLock("SF2",.F.)
		If Empty(SubStr(F2_NFRETIR,7,3))	
			F2_NFRETIR := StrZero(0, 9 -  Len(AllTrim(F2_NFRETIR)) ) + AllTrim(F2_NFRETIR)
		Else
			F2_NFRETIR := Strzero(0,9 - Len(AllTrim(substr(F2_NFRETIR,1,6)))) + AllTrim(substr(F2_NFRETIR,1,6)) + SubStr(F2_NFRETIR,7,3)
		EndIf
		MsUnLock()
	EndIf
	If !Empty(F2_NFBAPCC) .And. Len(AllTrim(F2_NFBAPCC)) < 12
		RecLock("SF2",.F.)
		If Empty(SubStr(F2_NFBAPCC,7,3))	
			F2_NFBAPCC := StrZero(0, 9 -  Len(AllTrim(F2_NFBAPCC)) ) + AllTrim(F2_NFBAPCC)
		Else
			F2_NFBAPCC := Strzero(0,9 - Len(AllTrim(substr(F2_NFBAPCC,1,6)))) + AllTrim(substr(F2_NFBAPCC,1,6)) + SubStr(F2_NFBAPCC,7,3)
		EndIf
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SD2")
DbGoTop()
While !Eof()
	If Len(AllTrim(D2_DOC)) < 9
		RecLock("SD2",.F.)
		D2_DOC := StrZero(0, 9 -  Len(AllTrim(D2_DOC)) ) + AllTrim(D2_DOC)
		MsUnLock()
	EndIf
	If Len(AllTrim(D2_NFORI)) < 9
		RecLock("SD2",.F.)
		D2_NFORI := StrZero(0, 9 -  Len(AllTrim(D2_NFORI)) ) + AllTrim(D2_NFORI)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SC9")
DbGoTop()
While !Eof()
	If Len(AllTrim(C9_DOC)) < 9
		RecLock("SC9",.F.)
		C9_DOC := StrZero(0, 9 -  Len(AllTrim(C9_DOC)) ) + AllTrim(C9_DOC)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SF8")
DbGoTop()
While !Eof()
	If Len(AllTrim(F8_NFDIFRE)) < 9
		RecLock("SF8",.F.)
		F8_NFDIFRE := StrZero(0, 9 -  Len(AllTrim(F8_NFDIFRE)) ) + AllTrim(F8_NFDIFRE)
		MsUnLock()
	EndIf
	If Len(AllTrim(F8_NFORIG)) < 9
		RecLock("SF8",.F.)
		F8_NFORIG := StrZero(0, 9 -  Len(AllTrim(F8_NFORIG)) ) + AllTrim(F8_NFORIG)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SDE")
DbGoTop()
While !Eof()
	If Len(AllTrim(DE_DOC)) < 9 .and. !(AllTrim(DE_ORIGEM) $ "SM2M030|SM4M010")
		RecLock("SDE",.F.)
		DE_DOC := StrZero(0, 9 -  Len(AllTrim(DE_DOC)) ) + AllTrim(DE_DOC)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SWN")
DbGoTop()
While !Eof()
	If Len(AllTrim(WN_DOC)) < 9
		RecLock("SWN",.F.)
		WN_DOC := StrZero(0, 9 -  Len(AllTrim(WN_DOC)) ) + AllTrim(WN_DOC)
		WN_NDI := StrZero(0, 10 -  Len(AllTrim(WN_NDI)) ) + AllTrim(WN_NDI)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SF3")
DbGoTop()
While !Eof()
	If Len(AllTrim(F3_NFISCAL)) < 9
		RecLock("SF3",.F.)
		F3_NFISCAL := StrZero(0, 9 -  Len(AllTrim(F3_NFISCAL)) ) + AllTrim(F3_NFISCAL)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SFT")
DbGoTop()
While !Eof()
	If Len(AllTrim(FT_NFISCAL)) < 9
		RecLock("SFT",.F.)
		FT_NFISCAL := StrZero(0, 9 -  Len(AllTrim(FT_NFISCAL)) ) + AllTrim(FT_NFISCAL)
		MsUnLock()
	EndIf
	If Len(AllTrim(FT_NFORI)) < 9
		RecLock("SFT",.F.)
		FT_NFORI := StrZero(0, 9 -  Len(AllTrim(FT_NFORI)) ) + AllTrim(FT_NFORI)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SFT")
DbGoTop()
While !Eof()
	If Len(AllTrim(FT_NFISCAL)) < 9
		RecLock("SFT",.F.)
		FT_NFISCAL := StrZero(0, 9 -  Len(AllTrim(FT_NFISCAL)) ) + AllTrim(FT_NFISCAL) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SE1")
DbGoTop()
While !Eof()
	If Len(AllTrim(E1_NUM)) < 9
		RecLock("SE1",.F.)
		E1_NUM := StrZero(0, 9 -  Len(AllTrim(E1_NUM)) ) + AllTrim(E1_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SE2")
DbGoTop()
While !Eof()
	If Len(AllTrim(E2_NUM)) < 9
		RecLock("SE2",.F.)
		E2_NUM := StrZero(0, 9 -  Len(AllTrim(E2_NUM)) ) + AllTrim(E2_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SE3")
DbGoTop()
While !Eof()
	If Len(AllTrim(E3_NUM)) < 9
		RecLock("SE3",.F.)
		E3_NUM := StrZero(0, 9 -  Len(AllTrim(E3_NUM)) ) + AllTrim(E3_NUM) 
		MsUnLock()
	EndIF
	If Len(AllTrim(E3_NUMCOM)) < 9
		RecLock("SE3",.F.)
		E3_NUMCOM := StrZero(0, 9 -  Len(AllTrim(E3_NUMCOM)) ) + AllTrim(E3_NUMCOM) 
		MsUnLock()
	EndIf	
	DbSkip()
EndDo
DbCloseArea()  

DbSelectArea("SEN")
DbGoTop()
While !Eof()
	If Len(AllTrim(EN_NUM)) < 9
		RecLock("SEN",.F.)
		EN_NUM := StrZero(0, 9 -  Len(AllTrim(EN_NUM)) ) + AllTrim(EN_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SE5")
DbGoTop()
While !Eof()
	If Len(AllTrim(E5_NUM)) < 9
		RecLock("SE5",.F.)
		E5_NUM := StrZero(0, 9 -  Len(AllTrim(E5_NUM)) ) + AllTrim(E5_NUM) 
		MsUnLock()
	EndIf
	
	If !Empty(E5_DOCUMEN)
		//*** WILSON -- VERIFICAR O CAMPO E5_DOCUMEN
		RecLock("SE5",.F.)
		E5_DOCUMEN := StrZero(0, 9 -  Len(AllTrim(SubStr(E5_DOCUMEN,1,6))) ) + AllTrim(E5_DOCUMEN) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SEN")
DbGoTop()
While !Eof()
	If Len(AllTrim(EN_NUM)) < 9
		RecLock("SEN",.F.)
		EN_NUM := StrZero(0, 9 -  Len(AllTrim(EN_NUM)) ) + AllTrim(EN_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SEZ")
DbGoTop()
While !Eof()
	If Len(AllTrim(EZ_CHDEST)) < 21
		RecLock("SEZ",.F.)
		EZ_CHDEST := 	xFilial("SEZ")+StrZero(0, 9 -  Len(AllTrim(SubStr(EZ_CHDEST,3,6))) ) +;
						AllTrim(SubStr(EZ_CHDEST,3,6)) +SubStr(EZ_CHDEST,9,13) 
		EZ_CHORIG := 	xFilial("SEZ")+StrZero(0, 9 -  Len(AllTrim(SubStr(EZ_CHORIG,3,6))) ) +;
						AllTrim(SubStr(EZ_CHORIG,3,6)) +SubStr(EZ_CHORIG,9,13) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SB6")
DbGoTop()
While !Eof()
	If Len(AllTrim(B6_DOC)) < 9
		RecLock("SB6",.F.)
		B6_DOC := StrZero(0, 9 -  Len(AllTrim(B6_DOC)) ) + AllTrim(B6_DOC) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SC6")
DbGoTop()
While !Eof()
	If Len(AllTrim(C6_NFORI)) < 9
		RecLock("SC6",.F.)
		C6_NFORI := StrZero(0, 9 -  Len(AllTrim(C6_NFORI)) ) + AllTrim(C6_NFORI) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SEP")
DbGoTop()
While !Eof()
	If Len(AllTrim(EP_TITULO)) < 9
		RecLock("SEP",.F.)
		EP_TITULO := StrZero(0, 9 -  Len(AllTrim(EP_TITULO)) ) + AllTrim(EP_TITULO) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

FTUPDDocHC()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTUPDDocHC ³ Autor ³ FELIPE SANTIAGO     ³ Data ³23/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os campos Numero da rotina Histórioco CNAB.        ±±   
±±           ³                                                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTUPDDocHC()

DbSelectArea("SEQ")
DbGoTop()
While !Eof()
	If Len(AllTrim(EQ_NUM)) < 9
		RecLock("SEQ",.F.)
		EQ_NUM := StrZero(0, 9 -  Len(AllTrim(EQ_NUM)) ) + AllTrim(EQ_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

DbSelectArea("SEX")
DbGoTop()
While !Eof()
	If Len(AllTrim(EX_NUM)) < 9
		RecLock("SEX",.F.)
		EX_NUM := StrZero(0, 9 -  Len(AllTrim(EX_NUM)) ) + AllTrim(EX_NUM) 
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTUPDSX6  ³ Autor ³ WILSON JORGE TEDOKON ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a filial da tabela de parâmetros.                  ±±   
±±           ³                                                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTUPDSX6()
Local aFil       := FWFilManut()
Local nI         := 0
Local nJ         := 0
Local nX         := 0
Local cFil01     := ""
Local cFiltro    := ""
Local cNumNF     := ""
Local aSX6       := {}

DbSelectArea("SX6")
DbGoBottom()

For nI := 1 to Len(aFil[1])
	If Len(AllTrim(aFil[1][nI])) <> 4
		Loop
	EndIf
	nX++
	If Empty(cFil01) 
		cFil01  := aFil[1][nI]
		While !Bof()
			If X6_FIL <> "    "
				RecLock("SX6", .F.)
				X6_FIL := "XXXX"
				MsUnlock()
			Else
				RecLock("SX6", .F.)
				X6_FIL := aFil[1][nI]
				If Alltrim(X6_VAR) == "MV_PRXPGR"
					X6_CONTEUD := StrZero(0, 9 -  Len(AllTrim(X6_CONTEUD)) ) + AllTrim(X6_CONTEUD)
					X6_CONTSPA := StrZero(0, 9 -  Len(AllTrim(X6_CONTSPA)) ) + AllTrim(X6_CONTSPA)
					X6_CONTENG := StrZero(0, 9 -  Len(AllTrim(X6_CONTENG)) ) + AllTrim(X6_CONTENG)
				EndIf
	
				If Alltrim(X6_VAR) == "MV_PRXRER"
					X6_CONTEUD := StrZero(0, 9 -  Len(AllTrim(X6_CONTEUD)) ) + AllTrim(X6_CONTEUD)
					X6_CONTSPA := StrZero(0, 9 -  Len(AllTrim(X6_CONTSPA)) ) + AllTrim(X6_CONTSPA)
					X6_CONTENG := StrZero(0, 9 -  Len(AllTrim(X6_CONTENG)) ) + AllTrim(X6_CONTENG)
				EndIf

				If Alltrim(X6_VAR) == "MV_NUMNF"
					cNumNF     := UPSX6NumNF(X6_CONTEUD)
					X6_CONTEUD := cNumNF
					X6_CONTSPA := cNumNF
					X6_CONTENG := cNumNF
				EndIf
				MsUnlock()
			EndIf
			DbSkip(-1)
		EndDo
	Else
		cFiltro :=  "X6_FIL == '" + cFil01 + "'"
		
		DbSetFilter({|| &cFiltro },cFiltro)
		DbGoTop()
		While !Eof()
			aAdd(aSX6, {X6_FIL, X6_TIPO, X6_DESCRIC, X6_DSCSPA, X6_DSCENG, X6_VAR, X6_CONTEUD, ;
						X6_CONTSPA, X6_CONTENG, X6_PROPRI})
			DbSkip()
		EndDo
		DbClearFilter()
	EndIf

	If nX >= 2
		For nJ := 1 to Len(aSX6)
			RecLock("SX6", .T.)
			X6_FIL     := aFil[1][nI]
			X6_TIPO    := aSX6[nJ][2]
			X6_DESCRIC := aSX6[nJ][3]
			X6_DSCSPA  := aSX6[nJ][4]
			X6_DSCENG  := aSX6[nJ][5]
			X6_VAR     := aSX6[nJ][6]
			X6_CONTEUD := aSX6[nJ][7]
			X6_CONTSPA := aSX6[nJ][8]
			X6_CONTENG := aSX6[nJ][9]
			X6_PROPRI  := aSX6[nJ][10]
			MsUnlock()
		Next nJ
	EndIf
Next nI

DbSelectArea("SX6")
DbGoTop()
While !Eof()
	If X6_FIL == "XXXX"
		RecLock("SX6", .F.)
		DbDelete()
		MsUnlock()
	EndIf
	DbSkip()
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPSX6NumNF³ Autor ³ WILSON JORGE TEDOKON ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a filial da tabela de parâmetros.                  ±±   
±±           ³                                                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPSX6NumNF(cNumNF)
Local nI
Local lSerie  	:= .T.
Local cSeries 	:= cNumNF+" "
Local aSeries 	:= {}
Local cAuxSer 	:= ""
Local cAuxNum 	:= ""
Local cConteudo	:= ""
Local cRet      := ""
Local nTamNota  := FieldDic("F1_DOC",SD_FSIZE,"SF1")

For nI := 1 to Len(cSeries)
	cAtu := Substr(cSeries,nI,1)
	If cAtu == ";" .Or. nI == Len(cSeries)
		If !Empty(cAuxNum)
			cAuxNum  := StrZero(Val(cAuxNum),nTamNota)
			aAdd(aSeries,{cAuxSer+SPACE(Len(SF1->F1_SERIE)-LEN(cAuxSer)),cAuxNum+Space(Len(SF1->F1_DOC)-Len(cAuxNum))})
			cAuxSer	:= ""
			cAuxNum	:= ""
		EndIf
		lSerie := .T.
	Else
		If cAtu =="="
			lSerie := .F.
		Else
			If lSerie
				cAuxSer += cAtu
			Else
				cAuxNum += cAtu
			EndIf
		EndIf
	EndIf
Next nI

For nI := 1 to Len(aSeries)
	cConteudo += AllTrim(If(Empty(aSeries[nI][1])," ",aSeries[nI][1]))+"="+AllTrim(aSeries[nI][2])+";"
Next nI

cRet	:= Substr(cConteudo,1,Len(cConteudo)-1)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PedVenOri ºAutor  ³David Moraes        º Data ³  04/19/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a tabela pedido de venda que tem como origem a    º±±
±±º          ³ ordem de servico.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PedVenOri()
Local aArea		:= ( GetArea() )
Local aCadFil	:= FWFilManut( cFilAnt )
Local cFilter   := ""
Local nCont     := 0

	
SC5->( DbSetOrder(1) )
cFilter := "C5_ORIGEM=='S'"

SC5->( DbSetFilter({|| &cFilter },cFilter)  )
SC5->( DbGoTop() )

For nCont:= 1 To Len(aCadFil[1])
	While SC5->(!Eof())
		If SC6->(DbSeek(aCadFil[1][nCont]+SC5->C5_NUM))
			While SC6->(!Eof().And. aCadFil[1][nCont] == SC6->C6_FILIAL .And. SC5->C5_NUM == SC6->C6_NUM)
				RecLock("SC6",.F.)
				SC6->C6_ENTREG := SC5->C5_EMISSAO
				MsUnlock()
				DbSkip()
			EndDo
		EndIf
		SC5->(DbSkip())
	EndDo
Next nCont
RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ac_SeqSEP³ Autor ³ Wellington A Santos   ³ Data ³24/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerto da tabela de transacoes programadas para dar um     ³±±
±±³          ³ campo com chave unica                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac_SeqSEP()
Local aAreaSEP  := SEP->( GetArea() )

Local cFilter   := ""

SEP->( DbSetOrder(1) ) 
cFilter := " Empty(EP_SEQUEN) "

SEP->( dbSetFilter({|| &cFilter },cFilter)  ) 
SEP->( DbGoTop() )

ProcRegua(SEP->( RecCount() ) )
Begin Transaction
Do While SEP->(!Eof() )
	IncProc("Processando os registros NF Saida...")

	Reclock("SEP",.F.)
	SEP->EP_SEQUEN := GetSx8Num("SEP","EP_SEQUEN")
	SEP->( MsUnLock() )
	SEP->( ConfirmSx8() )
	SEP->( DbSkip() )
EndDo
End Transaction
SEP->( DbClearFilter() )

RestArea(aAreaSEP)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheqPag   ºAutor  ³Guilherme Spadaccia º Data ³  13/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Completa o campo ER_TIPO com "P" para os clientes que migra-º±±
±±º          ³em da versão 10 para 11                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CheqPag()

Local cFilter := "Empty(ER_TIPO)"

SER->( DbSetOrder(1) )
SER->( DbSetFilter({|| &cFilter },cFilter) )
SER->( DbGoTop() )
While SER->( !EOF())
	RecLock("SER",.F.)
	SER->ER_TIPO := "P"
	SER->( MsUnlock() )
	SER->( DBSkip() )
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheqLgTipoºAutor  ³David Araujo        º Data ³  09/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o logotipo esta com o código da empresa         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function CheqLgTipo()

Local lArqLogo	:= File("lgrl"+cEmpAnt+".bmp")
Local cArqNew	:= "lgrl"+cEmpAnt+".bmp"
Local cArqOld	:= "lgrl.bmp"

If !lArqLogo
	FRename(cArqOld,cArqNew)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VencRea   ºAutor  ³Felipe Santiago     º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acerta o campo EA_VENCREA para que o mesmo seja impresso   -º±±
±±º          ³no pedido de venda e doc de saída                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VencRea()
Local cFilter := "Empty(EA_VENCREA)"

SEA->( DbSetOrder(1) )
SEA->( DbSetFilter({|| &cFilter },cFilter) )
SEA->( DbGoTop() )
While SEA->( !EOF())
	RecLock("SEA",.F.)
	SEA->EA_VENCREA := SEA->EA_VENCTO
	SEA->( MsUnlock() )
	SEA->( DBSkip() )
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSAGAtivºAutor  ³Guilherme Spadaccia º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  AtuSAGAtiv

Local cFilter := "Empty(AG_ATIVO)"

SAG->( DbSetOrder(1) )
SAG->( DbSetFilter({|| &cFilter },cFilter) )
SAG->( DbGoTop() )
While SAG->( !EOF())
	RecLock("SAG",.F.)
	AG_ATIVO := "1"
	SAG->( MsUnlock() )
	SAG->( DBSkip() )
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AtuSBZTAB ³  Autor ³ FELIPE SANTIAGO     ³ Data ³28/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza os campos BZ_TABELA para rotina de formação de	   ±±   
±±           ³ preco de venda                                              ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSBZTAB()

DbSelectArea("SBZ")
DbGoTop()
While !Eof()
	If Len(AllTrim(BZ_TABELA)) == 1
		RecLock("SBZ",.F.)
		BZ_TABELA := StrZero(0, 3 -  Len(AllTrim(BZ_TABELA)) ) + AllTrim(BZ_TABELA)
		MsUnLock()
	EndIf
	DbSkip()
EndDo
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AtuSBZPRC ³  Autor ³ FELIPE SANTIAGO     ³ Data ³28/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza o campo BZ_PRECO para rotina de formação de        ±±   
±±           ³ preco de venda                                              ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSBZPRC()

DbSelectArea("SBZ")
SBZ->( DbSetOrder(1) ) // BZ_FILIAL+BZ_CODPROD+BZ_TPFORM+BZ_TABELA
SBZ->(dbSeek(xFilial("SBZ")))

DbSelectArea("SBX")
SBX->( DbSetOrder(1) ) // BX_FILIAL+BX_CODPROD

While SBZ->( !EOF())
	SBX->( dbSeek(xFilial("SBX")+SBZ->BZ_CODPROD))
	RecLock("SBZ",.F.)
	If BZ_TPFORM == "5" .And. BZ_PRECO  == 0
		Do Case
		Case BZ_TABELA == "001"
			SBZ->BZ_PRECO := SBX->BX_PRV1
		Case BZ_TABELA == "002"
			SBZ->BZ_PRECO := SBX->BX_PRV2
		Case BZ_TABELA == "003"
			SBZ->BZ_PRECO := SBX->BX_PRV3
		End Do
	EndIf
	SBZ->( MsUnlock() )
	DBSkip()
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuEndAlt ºAutor  ³Guilherme Spadaccia º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que atualiza os enderecos alternativos que nao      º±±
±±º          ³ possuam o campo Sequencia                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuEndAlt()

SA2->(DbGoTop())

While !SA2->(EOF())
	If Empty(SA2->A2_SEQUEN)
		RecLock("SA2",.F.)
		SA2->A2_SEQUEN := "001"
		MsUnlock()
	EndIf
	SA2->(DbSkip())
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AtuSC7PC ³  Autor ³ FELIPE SANTIAGO     ³ Data ³10/05/2012³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza o campo C7_MENNOTA para o relatorio de             ±±   
±±           ³ pedido de compra                                            ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSC7PC()

DbSelectArea("SC7")
SC7->( DbSetOrder(1) ) // BZ_FILIAL+BZ_CODPROD+BZ_TPFORM+BZ_TABELA

While SC7->( !EOF())
	RecLock("SC7",.F.)
	If Empty(C7_MENNOTA)
		C7_MENNOTA := "So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
	EndIf
	SC7->( MsUnlock() )
	DBSkip()
EndDo

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} TrocaParRe
 Efetua a troca de valores dos parâmetros de Renegociação
 Colocando o conteúdo do MV_PRXRER no MV_PRXPGR e vice-versa
@author Felipe Leno
@since 12/06/2012
/*/
//-------------------------------------------------------------------
Static Function TrocaParRe()     
Local aArea		:= GetArea()
Local aAreaX6		:= SX6->(GetArea())   

Local cMV_PRXRER 	:= ""
Local cMV_PRXPGR	:= ""

cMV_PRXRER:=GetMv("MV_PRXRER")
cMV_PRXPGR:=GetMv("MV_PRXPGR")  

PutMv("MV_PRXRER",cMV_PRXPGR)
PutMv("MV_PRXPGR",cMV_PRXRER)

RestArea(aAreaX6)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFilial
Atualiza o campo filial das tabelas SZ1 e SZ2 para compartilhado
@author David Moraes
@since 10/08/2012
/*/
//-------------------------------------------------------------------
Static Function AtuFilial(aTables,cDtUp)
Local nX
Local cTable   
Local aStruct                        
Local nPosFil
Local cArqName := ""
Local cEmpBack := cEmpAnt

//--------------------------------
//Ajusta as tabelas de Dados
//--------------------------------
For nX := 1 to Len(aTables)
	
	cTable := aTables[nX]
	
	cArqName := cTable+"_"+Right(cDtUp,6)

	//Efetua backup da tabela
	BackupTab(cTable,cArqName)

	DbSelectArea(cTable)
	DbSetOrder(0)
	aStruct := (cTable)->(DbStruct())
	nPosFil := aScan (aStruct, {|x|"FILIAL" $ x[1] })
	If nPosFil > 0
		(cTable)->(DbGotop()) 
		While (cTable)->(!Eof())
			cEmpAnt := Left((cTable)->(FieldGet(nPosFil)),2)
			
			cAliasEsp := GetAliasEsp()
			
			xValue := xFilial(cTable)
			// Compara se a empresa/filial é diferente do que esta gravado no campo.
			If xValue <> (cTable)->(FieldGet(nPosFil))
				// Compara se a empresa é diferente e considera apenas a posição da filial
				If Left(xValue, 2) <> Left((cTable)->(FieldGet(nPosFil)),2)
					xValue := Left((cTable)->(FieldGet(nPosFil)),2) + Right(xValue, 2) 
				EndIf
								
				(cTable)->(RecLock(cTable,.F.))
				(cTable)->(FieldPut(nPosFil,xValue))				
				(cTable)->(MsUnlock())					
			EndIf
			
			(cTable)->(DBSkip())
		EndDo
	EndIf
	DbCloseArea()
Next nX

cEmpAnt := cEmpBack

cAliasEsp := GetAliasEsp()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BackupTab
Função para efetuar backup da tabela.
@author Rafael Augusto
@since 10/08/2012
/*/
//-------------------------------------------------------------------
//cOri := Alias de Origem
//cDest:= Nome do Backup
Static Function BackupTab(cOri,cDest)
Local cFile 	  := ""
Local cFileDest := ""
Local lRet      := .F.
Local cBD		:= 'TOP'
#IFDEF TOP
	cFile:=cOri
	cFileDest:=cDest   
	DBUSEAREA(.F.,'TOPCONN',cFileDest,cFileDest)
#Else
	cFile:= '\DATA\'+cOri+GetDBExtension()
	cFileDest:= '\DATA\'+cDest+GetDBExtension()
	cBD := 'CTREE'
#EndIf

DbSelectArea(cOri)
If Select(cOri) > 0 .and. Iif (cBD == 'CTREE', !File(cFileDest), !(select(cFileDest) > 0)) 
	lRet := MsCopyFile(cFile,cFileDest)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuBordero
Atualiza o campo de filial da tabela de Bordero(SEN)
Localiza qual é o título correspondente à tabela do bordero procurando
pela filial de origem.
@author Felipe Leno
@since 20/08/2012
/*/
//-------------------------------------------------------------------
Static Function AtuBordero(cDtUp)

Local aArea 	:= GetArea()
Local aAreaSE1:= SE1->(GetArea())
Local aAreaSE2:= SE2->(GetArea())
Local cChave	:= ""					//Irá guardar chave do bordero para DBSeek()
Local cAtuFil	:= ""					//Guarda filial para gravar no bordero
Local aAltera	:= {}					//Array com alterações {recno,valor}
Local nLastRec:= 0					//último Recno
Local nI		:= 0

//Efetua backup da tabela.
BackupTab("SEN","SEN"+"_"+Right(cDtUp,6))
DbSelectArea("SEN")
DBSetOrder(1)
DBGoTop()


//E1_FILORIG+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE
SE1->(DBSetOrder(12))
//E2_FILORIG+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE
SE2->(DBSetOrder(11))

ProcRegua(RecCount())
While SEN->(!EOF())
	
	cChave:= EN_FILORIG+EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE

	//EN_CART=="1"->Contas a Receber
	//EN_CART=="2"->Contas a Pagar.
	If(EN_CART=="1")
		If(SE1->(DBSeek(cChave)) .And. EN_FILIAL<>SE1->E1_FILIAL )
			cAtuFil:= SE1->E1_FILIAL
		EndIf
	ElseIf	(EN_CART=="2")
		If(SE2->(DBSeek(cChave)) .And. EN_FILIAL<>SE2->E2_FILIAL)
			cAtuFil:= SE2->E2_FILIAL
		EndIf
	EndIf
	//Registra Alteração do bordero
	If(!Empty(cAtuFil) .And. EN_FILIAL<>cAtuFil)
		AAdd(aAltera,{Recno(),cAtuFil})
	EndIf

	SEN->(DBSkip())
	IncProc()
	cAtuFil:= ""
EndDo

//Aplica as alterações
For nI:= 1 To Len(aAltera)
	SEN->(DBGoTo(aAltera[nI][1]))
	RecLock("SEN",.F.)
	SEN->EN_FILIAL :=aAltera[nI][2]
	MsUnlock()	
Next



RestArea(aAreaSE1)
RestArea(aAreaSE2)
RestArea(aArea)

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} AtuDtDigit
 Atualiza as datas de digitação que estão vazias nas tabelas SE1,
 SE2 e SE5

@author Felipe Leno
@since 31/08/2012
/*/
//-------------------------------------------------------------------
Static Function AtuDtDigit()
Local aArea	:= GetArea()
Local aAreaE1	:= SE1->(GetArea())
Local aAreaE2	:= SE2->(GetArea())
Local aAreaE5	:= SE5->(GetArea())

ProcRegua(SE1->(RecCount())+SE2->(RecCount())+SE5->(RecCount()))

DBSelectArea("SE1")
DBSetOrder(1)
DBGoTop()

//Atualiza SE1 em todos os títulos que estão com a data de digitação vazia
While !EOF()
	If(Empty(SE1->E1_DTDIGIT))
		RecLock("SE1",.F.)
		E1_DTDIGIT := E1_EMISSAO
		MsUnlock()
	EndIf
	IncProc()
	SE1->(DBSkip())
EndDo

DBSelectArea("SE2")
DBSetOrder(1)
DBGoTop()
//Atualiza SE2 em todos os títulos que estão com a data de digitação vazia
While !EOF()
	If(Empty(SE2->E2_DTDIGIT))
		RecLock("SE2",.F.)
		E2_DTDIGIT := E2_EMISSAO
		MsUnlock()
	EndIf
	IncProc()
	SE2->(DBSkip())
EndDo

DBSelectArea("SE5")
DBSetOrder(1)
DBGoTop()

//Atualiza SE5 em todos os títulos que estão com a data de digitação vazia
While !EOF()
	If(Empty(SE5->E5_DTDIGIT))
		RecLock("SE5",.F.)
		E5_DTDIGIT := E5_DATA
		MsUnlock()
	EndIf
	IncProc()
	SE5->(DBSkip())
EndDo


RestArea(aAreaE5)
RestArea(aAreaE2)
RestArea(aAreaE1)
RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArmCQ
 Cria o armazem CQ para todas as empresas em que ele não existe.

@author Felipe Leno
@since 27/09/2012
/*/
//-------------------------------------------------------------------
Static Function CriaArmCQ()
Local aAreaX1 := XX1->(GetArea())
Local aAreaSAG:= SAG->(GetArea())
Local aArea	:= GetArea()

XX1->(DbGoTop())
SAG->(DBSetOrder(1)) //Filial+Local
SAG->(DBGoTop())
    


//Para todas as empresas cadastradas, verifica se existe um armazem CQ
While !XX1->(EOF())
	If(!SAG->(DBSeek(XX1->XX1_GRUPO+"  "+"CQ")))
		RecLock("SAG",.T.)
		SAG->AG_FILIAL := XX1->XX1_GRUPO
		SAG->AG_LOCAL  := "CQ"
		SAG->AG_DESCRI := "CONTROLE DE QUALIDADE"
		SAG->AG_ATIVO	 := "1" //Ativo
		MsUnlock()
	EndIf
	XX1->(DBSkip())
EndDo

RestArea(aAreaX1)
RestArea(aAreaSAG)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuVend
Atualiza o campo vendedor na tabela SE1
@author David Moraes
@since 10/08/2012
/*/
//-------------------------------------------------------------------
Static Function AtuVend(cTable,cDtUp)
Local cTable   := ""   
Local cArqName := ""

//Efetua backup da tabela
cArqName := cTable+"_"+Right(cDtUp,6)

BackupTab(cTable,cArqName)

ProcRegua(SE1->(RecCount()))

DBSelectArea("SE1")
DBSetOrder(1)
DBGoTop()

//--------------------------------
//Ajusta as tabelas de Dados SE1 - Títulos a Receber
//--------------------------------	
While !EOF()
	If SE1->E1_ORIGEM == "SM4M030"

		SF2->(Dbsetorder(1))
		If SF2->(DbSeek(xFilial("SF2")+SE1->(E1_NUM+E1_SERIE+E1_PESSOA)))					 
			RecLock("SE1",.F.)
			E1_VEND1 := SF2->F2_VEND1
			E1_VEND2 := SF2->F2_VEND2
			E1_VEND3 := SF2->F2_VEND3
			MsUnlock()
		EndIf

	EndIf
	IncProc()
	SE1->(DBSkip())	
EndDo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AltMaxBORD
Atualiza os parâmetro MV_NUMBORP de todas as filiais da empresa corrente levando em conta todas as filias da matriz
@author Raphael Augustos
@since 10/01/2013
/*/
//-------------------------------------------------------------------

Function AltMaxBORD()
Local cParam     := "MV_NUMBORP"
Local aValParam  := {}
Local cMaxVal    := ""
Local aAreaSx6   := SX6->( GetArea() )   
Local nMax       := 0
Local nX

//Get, Sor e Max
aValParam  := GetSX6Matr(cEmpAnt,cParam)
If !Empty(aValParam)
	aValParam:= ASort (aValParam,,, {|x,y| x < y} )
	cMaxVal    := aTail(avalParam)	
	If !Empty(cEmpAnt) .And. !Empty(cMaxVal)
		GrvSX6Emp(cEmpAnt,cParam,cMaxVal)      
	EndIf
EndIf
RestArea(aAreaSx6)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSX6Matr
Retorna o conteúdo do parâmetro de todas as filiais de determinada empresa (Matriz).
@param1 cEmpresa   - Código da empresa
@param2 cParam    - Nome do parâmetro
@return Vetor com os valores dos parâmetros
@author Raphael Augustos
@since 10/01/2013
/*/
//-------------------------------------------------------------------

Function GetSX6Matr(cEmpresa,cParam)
Local nX
Local aFiliais     := FWFilManut()
Local aRet       := {}
Local aAreaSX6   := SX6->( GetArea() )
DEFAULT cEmpresa    := ""
DEFAULT cParam     := ""

If !Empty(cEmpresa) .And. !Empty(cParam)

	For nX:= 1 to Len(aFiliais[1])
		If SubStr(aFiliais[1][nX],0,2) == SubStr(cEmpresa,0,2)
			 If SX6->( DbSeek(aFiliais[1][nX]+cParam)) 			
				aaDD(aRet,SX6->X6_CONTEUD)
			 EndIf	  	 
		EndIf			
	Next nX
	
EndIf

If ValType(aAreaSX6) == "A"
	RestArea(aAreaSX6)
EndIf

Return aRet
 
//-------------------------------------------------------------------
/*/{Protheus.doc} IsAceCentr
Retorna .T. se o módulo é centralizado
@param1 nModulo   1 -Financeiro | 2 - Estoque | 3 - Compras | 4 - Faturamento
@return Lógico
@author Raphael Augustos
@since 11/01/2013
/*/
//-------------------------------------------------------------------

Function IsAceCentr(nModulo)
Local lRet       := .F.
DEFAULT nModulo    := 0

If !Empty(nModulo)
	If nModulo == 1 // Financeiro
		lRet       := Substr(xx1->xx1_modulo,1,1) == "S"
	ElseIf  nModulo == 2 // Estoque
		lRet       := Substr(xx1->xx1_modulo,2,1) == "S"
	ElseIf  nModulo == 3 // Compras
		lRet       :=	Substr(xx1->xx1_modulo,3,1) == "S"
	ElseIf  nModulo == 4 // Faturamento
		lRet       := Substr(xx1->xx1_modulo,4,1) == "S"
	EndIf
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} UpNfPccIr
Correção nos campos F2_NFBAPCC e F2_NFRETIR. Por causa da função FTUPDDoc usada na migração da 10 para 11
@author Raphael Augustos
@since 16/01/2013
/*/
//-------------------------------------------------------------------
Static Function UpNfPccIr()
Local aArea      := {}
Local aNotas     := {}
Local cFilter    :=  "!Empty(F2_NFBAPCC) .Or. !Empty(F2_NFRETIR)"
Local nX         := 1

DbSelectArea("SF2")
DbSetOrder(1)

aArea := SF2->( GetArea() )

dbSetFilter({|| &cFilter },cFilter) 
DbGoTop()
DbEval({|| aAdd(aNotas, {SF2->( Recno()),SF2->F2_NFBAPCC,F2_NFRETIR} ) })
dbClearFilter()


For nX := 1 to Len(aNotas)
DbGoto(aNotas[nX][1])
	Do Case 
		Case DbSeek(xFilial("SF2")+aNotas[nX][2])
		
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][2],2,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][2],2,12),1)
			
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][2],3,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][2],3,12),1)
			
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][2],4,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][2],4,12),1)
	EndCase
		
	Do Case 
		Case DbSeek(xFilial("SF2")+aNotas[nX][3])
		
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][3],2,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][3],2,12),2)
			
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][3],3,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][3],3,12),2)
			
		Case DbSeek(xFilial("SF2")+SubStr(aNotas[nX][3],4,12))
			GrvPccIr(aNotas[nX][1],SubStr(aNotas[nX][3],4,12),2)
	EndCase	
Next nX

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} UpNfPccIr
Grava nos campos F2_NFBAPCC e F2_NFRETIR
@author Raphael Augustos
@since 16/01/2013
/*/
//-------------------------------------------------------------------
Function GrvPccIr(nRecno,cValue,nOpc)
Local lRet       := .F.

If !Empty(nRecno)
	DbGoto(nRecno)
	If nOpc == 1
		RecLock("SF2",.F.)
		SF2->F2_NFBAPCC := cValue
		MsUnlock()
		lRet       := .T.
	ElseIf nOpc == 2
		RecLock("SF2",.F.)
		SF2->F2_NFRETIR := cValue
		MsUnlock()
		lRet       := .T.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExistX1
Verifica se determinado grupo de pergunto existe na tabela SX1
@author Raphael Augustos
@return Retorna verdadeiro se o grupo existir na tabela SX1
@since 07/03/2013
/*/
//-------------------------------------------------------------------
Function ExistSX1(cPerg)
Local lRet       := .F.
Local aAreaSX1   := {}
DEFAULT cPerg      := ""

aAreaSX1   := SX1->(GetArea())

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

If !Empty(cPerg)
	lRet := SX1->(DbSeek(cPerg))
EndIf

RestArea(aAreaSX1)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcSD2
Processa a atualização dos campos D2_TIPO, D2_EMISSAO, D2_DTDIGIT, 
D2_CODCAT que estão vazios.
@author Wilson Jorge Tedokon
@since 03/06/2013
/*/
//-------------------------------------------------------------------
Static Function ProcSD2()
Local aArea      := GetArea()
Local cFilter    := ""
Local cCodCat    := ""
Local nI         := 0
Local aRecnos    := {}

DbSelectArea('SF2')
DbSetOrder(1) //F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO

DbSelectArea('SD2')
DbSetOrder(8) //D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ

DbGoTop()
 
cFilter := 	"Empty(D2_EMISSAO)"

DbSetFilter({|| &cFilter },cFilter)  

DbGoTop()

Do While SD2->( !Eof() )
	aAdd(aRecnos,SD2->( Recno() ))
	SD2->( DbSkip() )
EndDo

DbClearFilter()

ProcRegua(Len(aRecnos))

Begin Transaction

For nI := 1 to Len(aRecnos)
	IncProc("Reprocessando os registros de Itens do documento de saída (SD2)...")
	cCodCat    := ""
	
	SD2->( DbGoto(aRecnos[nI]) )
	
	If SF2->( DbSeek(SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA)) ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO
	
		RecLock("SD2",.F.)
		If Empty(SD2->D2_TIPO)
			SD2->D2_TIPO    := SF2->F2_TIPO
		EndIf
		
		If Empty(SD2->D2_EMISSAO)
			SD2->D2_EMISSAO := SF2->F2_EMISSAO
		EndIf

		If Empty(SD2->D2_DTDIGIT)
			SD2->D2_DTDIGIT := SF2->F2_DTDIGIT
		EndIf		

		If Empty(SD2->D2_CODCAT)
			cCodCat := GetCodCat(SD2->D2_DOC, SD2->D2_SERIE, SD2->D2_PESSOA)
			
			If !Empty(cCodCat)
				SD2->D2_CODCAT := cCodCat
			EndIf
		EndIf
	
		SD2->( MsUnlock() )
	EndIf
Next nI

End Transaction

RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodCat
Retorna o código da categoria financeira.
@param cDoc    Número do documento de saída
@param cSerie  Série do documento de saída
@param cPessoa Código da Pessoa

@return cRet   Código da categoria financeira

@author Wilson Jorge Tedokon
@since 05/06/2013
/*/
//-------------------------------------------------------------------
Static Function GetCodCat(cDoc, cSerie, cPessoa)
Local cRet        := ""
Local cFilAntBkp  := cFilAnt
Local cEmpAntBkp  := cEmpAnt
Local aArea       := GetArea()

DbSelectArea('SE1')
DbSetOrder(12) // E1_FILORIG+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE

DbSelectArea("XX2")
XX2->( DbSetOrder(1) )
XX2->( DbGoTop() )

While !XX2->(EOF()) .And. Empty(cRet)
	cFilAnt   := XX2->XX2_GRUPO+XX2->XX2_CODFIL
	cEmpAnt   := XX2->XX2_GRUPO
	cAliasEsp := GetAliasEsp()
	
	//Procura o Documento 
	If SE1->(DbSeek(cFilAnt+cDoc, .T.))
		While 	SE1->( !Eof()) .And. ;
				SE1->E1_FILORIG == cFilAnt .And. SE1->E1_NUM == cDoc .And. ;
				Empty(cRet)
		
			If SE1->E1_NUM == cDoc .And. SE1->E1_SERIE == cSerie .And. SE1->E1_PESSOA == cPessoa
				cRet := SE1->E1_CODCAT
			EndIf
			
			SE1->( DbSkip() )
		EndDo
	EndIf
		
	XX2->(DbSkip())
EndDo

cFilAnt    := cFilAntBkp
cEmpAnt    := cEmpAntBkp

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBranc
Retorna um vetor com os SD2 com D2_NUMSEQ vazio.
@return aRet   Retorna um vetor com os SD2 com D2_NUMSEQ vazio.

@author Thiago Santos
@since 05/06/2013
/*/
//-------------------------------------------------------------------
Static Function GetBranc()
Local nAnt
LOcal nQtdProc
Local aRet := XSELECT #(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM),;
					#(D2_EMISSAO), ;
					#(D2_FILIAL) ;
				FROM (TAB SD2 WHERE Empty(D2_NUMSEQ));
				COUNT TO nQtdProc

If nQtdProc > 0
	aSort(aRet,1,, {|aL1, aL2| aL1[3] > aL2[3] })
Else
	aRet := {}
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBase
Retorna o primeiro NUMSEQ anterior ao vazio.
@param dEmissao   Data emissão
@param cFil       Filial do item do documento de saída
@return cRet   Retorna o primeiro NUMSEQ anterior ao vazio.

@author Thiago Santos
@since 05/06/2013
/*/
//-------------------------------------------------------------------
Static Function GetBase(dEmissao, cFil0)
Local cNumSeq1   := ""
Local cNumSeq2   := ""
Local cNumSeq3   := ""
Local cRet       := ""

Private cFil := cFil0
Private cChave := cFil+DTOS(dEmissao)

cNumSeq1 := XSELECT #(D1_NUMSEQ) ;
				FROM (TAB SD1 ;
						WHERE D1_FILIAL+DTOS(D1_DTDIGIT) < ?cChave? .And. ;
								D1_FILIAL == ?cFil? .And. ;
								!Empty(D1_NUMSEQ) ;
						ORDER -8) ;
					TOP 1

cNumSeq2 := XSELECT #(D2_NUMSEQ) ;
				FROM (TAB SD2 ;
				WHERE D2_FILIAL+DTOS(D2_EMISSAO) < ?cChave? .And.  ;
						D2_FILIAL == ?cFil? .And. ;
						!Empty(D2_NUMSEQ);
				ORDER -8) ;
				TOP 1

cNumSeq3 := XSELECT #(D3_NUMSEQ) ;
				FROM (TAB SD3 ;
				WHERE D3_FILIAL+DTOS(D3_EMISSAO) < ?cChave? .And. ;
						D3_FILIAL == ?cFil? .And. ;
						!Empty(D3_NUMSEQ) ;
				ORDER -5) ;
				TOP 1

Default cNumSeq1 := '000001'
Default cNumSeq2 := '000001'
Default cNumSeq3 := '000001'

If cNumSeq1 < cNumSeq2
	cNumSeq1 := cNumSeq2
EndIf

If cNumSeq1 < cNumSeq3
	cNumSeq1 := cNumSeq3
EndIf

Return cNumSeq1

//-------------------------------------------------------------------
/*/{Protheus.doc} GetNext
Retorna o proximo NUMSEQ.
@param dEmissao   Data emissão
@param cFil       Filial do item do documento de saída
@return cRet   Retorna o primeiro NUMSEQ anterior ao vazio.

@author Thiago Santos
@since 05/06/2013
/*/
//-------------------------------------------------------------------
Static Function GetNext(cNumSeq, cFil)
Local cNext := Soma1(cNumSeq)
Local oPesq1 := PREPARE SELECT #(D1_NUMSEQ) FROM (TAB SD1 WHERE D1_FILIAL+D1_NUMSEQ == ?cChave?) TOP 1
Local oPesq2 := PREPARE SELECT #(D2_NUMSEQ) FROM (TAB SD2 WHERE D2_FILIAL+D2_NUMSEQ == ?cChave?) TOP 1
Local oPesq3 := PREPARE SELECT #(D3_NUMSEQ) FROM (TAB SD3 WHERE D3_FILIAL+D3_NUMSEQ == ?cChave?) TOP 1

Private cChave := cFil+cNext

While !Empty(oPesq3:Execute()) .Or. ;
		!Empty(oPesq2:Execute()) .Or. ;
		!Empty(oPesq1:Execute())

	cNext := Soma1(cNext)
	cChave := cFil+cNext
End

Return cNext

//-------------------------------------------------------------------
/*/{Protheus.doc} FixNumSeq
Ajusta o D2_NUMSEQ

@author Thiago Santos
@since 05/06/2013
/*/
//-------------------------------------------------------------------
Static Function FixNumSeq()
Local aBrancs := GetBranc()
Local cNumSeq := ""
Local nI      := 0

ProcRegua(Len(aBrancs))

For nI := 1 To Len(aBrancs)
	IncProc("Reprocessando os registros de Itens do documento de saída (SD2)...")
	If aBrancs[nI][1] != nil
		cNumSeq := GetBase(aBrancs[nI][2], aBrancs[nI][3])
		cNumSeq := GetNext(cNumSeq, aBrancs[nI][3])
		dbSelectArea("SD2")
		dbSetOrder(1)
		If dbSeek(aBrancs[nI][1])
			RecLock("SD2",.F.)
			D2_NUMSEQ := cNumSeq
			MsUnLock()
		EndIf
	EndIf
Next
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFilSDE
Atualiza o campo DE_FILORIG 

@author Guilherme Spadaccia
@since 17/05/2013
/*/
//-------------------------------------------------------------------
Static Function AtuFilSDE()
Local cOrigem    := ""
Local cTabela    := ""
Local cFilSDE    := ""
Local cFilXX     := ""
Local cChave     := ""
Local cFantBKP   := cFilAnt
Local cEantBKP   := cEmpAnt
Local aFiliais   := {}
Local lCentr     := .T.
Local lAltera    := .F.
Local cLog       := ""
Local aFilial    := XSELECT #(XX2_GRUPO), #(XX2_CODFIL) FROM (TAB XX2) GROUP BY XX2_GRUPO+XX2_CODFIL
Local aContFil   := XSELECT #(pTab1[1]), #COUNT(.T.) FROM (ARR aFilial) GROUP BY pTab1[1]
Local nCount
Local nI

DbSelectArea("SE2")
DbSetOrder(2)

DbSelectArea("SE1")
DbSetOrder(2)

DbSelectArea("SDE")
nCount := XSELECT #COUNT(.T.) FROM (TAB SDE WHERE Empty(DE_FILORIG))
ProcRegua(nCount)

DbGoTop()

cOrigem := Alltrim(SDE->DE_ORIGEM)
cFilSDE := SDE->DE_FILIAL

While !SDE->(EOF())
	IncProc("Processando "+SDE->(DE_ORIGEM+DE_FILIAL+DE_DOC+DE_SERIE))
	If !Empty(SDE->DE_FILORIG)
		SDE->(dbSkip())
		Loop
	EndIf
	cOrigem := Alltrim(SDE->DE_ORIGEM)
	Do Case
		Case cOrigem == "SM2M040"
			cTabela := "SF1"
			
			DbSelectArea("SF1")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				//Procura o Documento 
				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SF1->(DbSeek(xFilial("SF1")+SDE->(DE_DOC+DE_SERIE+DE_PESSOA)))
					//
					//Procura o título gerado por esse documento
					If aContFil[aScan(aContFil, {|aLine| aLine[1] == cEmpAnt })][2] == 1 .Or. ;
						cFilAnt == SF1->F1_FILIAL
						//
						lAltera := .T.
					Else
						SE2->(DbSetOrder(11))
						If SE2->(DbSeek(cFilAnt+SF1->F1_DOC))
							cChave := cFilAnt+SF1->(F1_PESSOA+F1_DOC+F1_SERIE)
							While !SE2->(EOF()) .And.  cFilAnt+SF1->F1_DOC == SE2->(E2_FILORIG+E2_NUM)
								If cChave == SE2->(E2_FILORIG+E2_PESSOA+E2_NUM+E2_SERIE)
									lAltera := .T.
									Exit
								EndIf
								SE2->(DbSkip())
							EndDo
						EndIf
					EndIf
					If lAltera
						aAdd(aFilOrig, { cFilAnt, SF1->F1_FILIAL })
						lAltera := .F.
					EndIf
				EndIf
				
			Next

			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SD1", SDE->DE_DOC, SDE->DE_SERIE, SDE->DE_PESSOA, pTab1[2], SDE->DE_TIPO)) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			ElseIf Len(aFilOrig) == 0
				cLog += "*"
			Endif

			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			ElseIf Len(aFilOrig) > 1
				//Tratar duplicado
				cLog += "SF1: "+SDE->(DE_PESSOA+DE_DOC+DE_SERIE)+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			Else
				//Tratar não associado
				cLog += "SF1: "+SDE->(DE_PESSOA+DE_DOC+DE_SERIE)+". () "+CRLF
			EndIf
		Case cOrigem == "SM2M030"
			cTabela := "SC8"
			
			DbSelectArea("SC8")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SC8->(DbSeek(xFilial("SC8")+SDE->(Alltrim(DE_DOC)+DE_PARCITE)))
					aAdd(aFilOrig, cFilAnt)
				EndIf
				
			Next
			
			If 	Len(aFilOrig) == 0
				cLog += "*"
			EndIf
			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1]
				MsUnlock()
			Else
				//Tratar duplicado
				cLog += "SC8: "+SDE->DE_DOC+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI]+" "
				Next
				cLog += ")"+CRLF
			EndIf
		Case cOrigem == "SM4M010"
			cTabela := "SC6"
			
			DbSelectArea("SC6")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()

				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SC6->(DbSeek(xFilial("SC6")+SDE->(Alltrim(DE_DOC)+DE_PARCITE))) ;
					//
					aAdd(aFilOrig, { cFilAnt, SC6->C6_FILIAL })	
				EndIf
				
			Next
			
			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SC6", SC6->C6_NUM, "", SDE->DE_PESSOA, pTab1[2])) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			Endif
			
			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			ElseIf Len(aFilOrig) > 1
				//Tratar duplicado
				cLog += "SC6: "+SDE->DE_DOC+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			Else
				//Tratar não associado
				cLog += "SC6: "+SDE->(DE_PESSOA+DE_DOC+DE_SERIE)+". () "+CRLF
			EndIf
		Case cOrigem == "SM4M030"
			cTabela := "SF2"
			
			DbSelectArea("SF2")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SF2->(DbSeek(xFilial("SF2")+SDE->(DE_DOC+DE_SERIE+DE_PESSOA))) //;
					//
					SE1->(DbSetOrder(12))
					If aContFil[aScan(aContFil, {|aLine| aLine[1] == cEmpAnt })][2] == 1 .Or. ;
						cFilAnt == SF2->F2_FILIAL
						//
						lAltera := .T.
					Else
						SE1->(DbSetOrder(12))
						If SE1->(DbSeek(cFilAnt+SF2->F2_DOC))
							cChave := cFilAnt+SF2->(F2_PESSOA+F2_DOC+F2_SERIE)
							While !SE1->(EOF()) .And.  cFilAnt+SF2->F2_DOC == SE1->(E1_FILORIG+E1_NUM)
								If cChave == SE1->(E1_FILORIG+E1_PESSOA+E1_NUM+E1_SERIE)
									lAltera := .T.
									Exit
								EndIf
								SE1->(DbSkip())
							EndDo
						EndIf
					EndIf
					If lAltera
						aAdd(aFilOrig, { cFilAnt, SF2->F2_FILIAL })
						lAltera := .F.
					EndIf
				EndIf
				
			Next
			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SD2", SDE->DE_DOC, SDE->DE_SERIE, SDE->DE_PESSOA, pTab1[2])) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			ElseIf Len(aFilOrig) == 0
				cLog += "*"
			Endif

			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			Else
				//Tratar duplicado
				cLog += "SF2: "+SDE->(DE_PESSOA+DE_DOC+DE_SERIE)+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			EndIf
		Case cOrigem == "SM1M010"
			cTabela := "SE1"
			
			DbSelectArea("SE1")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SE1->(DbSeek(xFilial("SE1")+SDE->(DE_DOC+DE_PARCITE+DE_TIPO+DE_PESSOA+DE_SERIE)))
					If cFilAnt == SE1->E1_FILORIG
						aAdd(aFilOrig, { cFilAnt, SE1->E1_FILIAL })
					EndIf
				EndIf
				
			Next

			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SE1", SDE->DE_DOC, SDE->DE_SERIE, SDE->DE_PESSOA, pTab1[2], SDE->DE_TIPO)) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			Endif

			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			ElseIf Len(aFilOrig) > 1
				//Tratar duplicado
				cLog += "SE1: "+SDE->(DE_DOC+DE_PARCITE+DE_TIPO+DE_PESSOA+DE_SERIE)+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			Else
				//Tratar não associado
				cLog += "SE1: "+SDE->(DE_DOC+DE_PARCITE+DE_TIPO+DE_PESSOA+DE_SERIE)+". () "+CRLF
			EndIf
		Case cOrigem == "SM1M020"
			cTabela := "SE2"
			
			DbSelectArea("SE2")
			DbSetOrder(1)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. SE2->(DbSeek(xFilial("SE2")+SDE->(DE_DOC+DE_PARCITE+DE_TIPO+DE_PESSOA+DE_SERIE)))
					If cFilAnt == SE2->E2_FILORIG
						aAdd(aFilOrig, { cFilAnt, SE2->E2_FILIAL })
					EndIf
				EndIf
				
			Next

			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SE2", SDE->DE_DOC, SDE->DE_SERIE, SDE->DE_PESSOA, pTab1[2], SDE->DE_TIPO)) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			Endif

			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			Else
				//Tratar duplicado
				cLog += "SE2: "+SDE->(DE_DOC+DE_PARCITE+DE_TIPO+DE_PESSOA+DE_SERIE)+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			EndIf
		Case cOrigem == "SM1M030"
			cTabela := "SE5"
			
			DbSelectArea("SE5")
			DbSetOrder(12)
			
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()
				
				If Left(SDE->DE_FILIAL, 2)== cEmpAnt .And. SE5->(DbSeek(xFilial("SE5")+SDE->DE_DOC))
					aAdd(aFilOrig, { cFilAnt, SE5->E5_FILIAL })					
				EndIf
				
			Next

			If Len(aFilOrig) > 1
				aFilOrig := XSELECT #(pTab1) ;
								FROM (ARR aFilOrig ;
									FOR CompVal("SE5", SDE->DE_DOC, SDE->DE_SERIE, SDE->DE_PESSOA, pTab1[2], SDE->DE_TIPO)) ;
								COUNT TO nCount
				If nCount == 0
					aFilOrig := {}
				Endif
			ElseIf Len(aFilOrig) == 0
				cLog += "*"
			Endif

			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			Else
				//Tratar duplicado
				cLog += "SE5: "+SDE->(DE_PESSOA+DE_DOC+DE_SERIE)+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			EndIf
		Case cOrigem == "SM1M040"
			cTabela := "SEP"
			
			DbSelectArea("SEP")
			DbSetOrder(4)
			aFilOrig := {}
			For nI := 1 To Len(aFilial)
				cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
				cEmpAnt   := aFilial[nI][1]
				cAliasEsp := GetAliasEsp()

				If Left(SDE->DE_FILIAL, 2) == cEmpAnt .And. DbSeek(xFilial("SEP")+SDE->DE_DOC)
					aAdd(aFilOrig, { cFilAnt, .T. })
				EndIf
					
			Next
			If Len(aFilOrig) == 1
				RecLock("SDE",.F.)
				SDE->DE_FILORIG := aFilOrig[1][1]
				MsUnlock()
			Else
				//Tratar duplicado
				cLog += "SEP: "+SDE->DE_DOC+". ("
				For nI := 1 To Len(aFilOrig)
					cLog += aFilOrig[nI][1]+" "
				Next
				cLog += ")"+CRLF
			EndIf
			
	EndCase
	SDE->(DbSkip())
EndDo

MemoWrite("/system/LogSDE",cLog)

//restaura BKP da filial logada
cFilAnt   := cFantBKP
cEmpAnt   := cEantBKP
cAliasEsp := GetAliasEsp()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuRateio
Atualiza os rateios das rotinas de Documento de Saída e Documento de Entrada que 
geraram títulos no financeiro 

@author Guilherme Spadaccia
@since 21/05/2013
/*/
//-------------------------------------------------------------------
Static Function AtRat()
Local cFilter    := "SDE->DE_ORIGEM == 'SM2M040   ' .Or. SDE->DE_ORIGEM == 'SM4M030   '"
Local cFilCom    := ""
Local nFirstRec  := 0
Local cFantBKP   := cFilAnt
Local cEantBKP   := cEmpAnt
Local lTemRat    := .F.
Local lProcessa  := .T.
Local aColsSDE   := {}
Local nRecnoSF1  := 0
Local nRecnoSF2  := 0
Local aFilial    := XSELECT #(XX2_GRUPO), #(XX2_CODFIL) FROM (TAB XX2) GROUP BY XX2_GRUPO+XX2_CODFIL
Local nI
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aDupl      := {}
Private N          := 0
Private cFilSmchk  := ""

DbSelectArea("XX2")
DbSetOrder(1)

DBSelectArea("SF1")
DBSetOrder(1)

DBSelectArea("SF2")
DBSetOrder(1)

DBSelectArea("SD1")
DBSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM

DBSelectArea("SD2")
DBSetOrder(1)

DBSelectArea("SE1")
DBSetOrder(2)

DBSelectArea("SE2")
DBSetOrder(2)

DBSelectArea("SDE")

SDE->(DbSetFilter({||&cFilter},cFilter))
SDE->(DbGoTop())

If SDE->(EOF())
	lProcessa := .F.
EndIf

SDE->(DbClearFilter())
SDE->(DbGoTop())

SF1->(DbGoTop())

If lProcessa
While !SF1->(EOF())
	For nI := 1 To Len(aFilial)
		cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
		cEmpAnt   := aFilial[nI][1]
		cAliasEsp := GetAliasEsp()
		
		If Left(SF1->F1_FILIAL,2) != Left(cFilAnt,2)
			Loop
		EndIf
		
		//Posicione no primeiro item da nota analisada
		If SD1->(DbSeek(xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)))
			//Verifico todos os itens da nota a procura de rateio
			While !SD1->(EOF()) .And. xFilial("SF1")+SF1->(F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO) == xFilial("SD1")+SD1->(D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO)
				//Verifica se algum item possui rateio
				SDE->(DBSetOrder(4))
				If SDE->(DbSeek(xFilial("SDE")+SD1->(D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+DTOS(D1_EMISSAO)+"SM2M040   "+cFilAnt)))
					cFilSmchk := SDE->DE_FILORIG //registro a filial correta que deverá ser salva nos rateios do titulo
					lTemRat := .T.
					Exit
				EndIf
				SD1->(DbSkip())
			EndDo
		EndIf
		//Verifica se localizaou rateio nesta NF
		If lTemRat
			lTemRat := .F.
			nRecnoSF1 := SF1->(Recno())
			SE2->(DbGoTop())
			//Localiza os titulos do financeiro e monta o array aDupl
			If SE2->(DbSeek(xFilial("SE2")+SF1->F1_PESSOA+SF1->F1_DOC))
				SDE->(DBSetOrder(4))
				If !SDE->(DbSeek(xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+"SM1M020   "+cFilAnt)))
					While !SE2->(EOF()) .And. xFilial("SE2") == SE2->E2_FILIAL .And.;
							SF1->F1_PESSOA == SE2->E2_PESSOA .And. SF1->F1_DOC == SE2->E2_NUM ;
							.And. SE2->E2_FILORIG == cFilAnt
						
						Aadd(aDupl,{SF1->(F1_DOC+"/"+F1_SERIE+"/"+F1_PESSOA+"/"+DToC(F1_EMISSAO)),,,SE2->E2_EMISSAO,SE2->E2_VALOR})
						
						SE2->(DbSkip())	
					EndDo
				EndIf
			EndIf
			
			If Len(aDupl) > 0
				If Left(cFilAnt, Len(AllTrim(SF1->F1_FILIAL))) == AllTrim(SF1->F1_FILIAL)
					NfeRatCC(aHeadSDE,aColsSDE,.F.,,.T.,2,"SM1M020",aDupl[1][1],.F.,.F.)
					ReplcRatD1(SF1->(F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO),SF1->F1_FILIAL)
				EndIf
				aDupl := {}
				SF1->(DbGoTo(nRecnoSF1))
				Exit
			EndIf
		EndIf
		
	Next
	
	SF1->(DBSkip())
EndDo


SF2->(DbGoTop())

While !SF2->(EOF())
	For nI := 1 To Len(aFilial)
		cFilAnt   := aFilial[nI][1]+aFilial[nI][2]
		cEmpAnt   := aFilial[nI][1]
		cAliasEsp := GetAliasEsp()
		
		If Left(SF2->F2_FILIAL,2) != Left(cFilAnt,2)
			Loop
		EndIf

		//Posicione no primeiro item da nota analisada
		If SD2->(DbSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO)))
			//Verifico todos os itens da nota a procura de rateio
			While !SD2->(EOF()) .And. xFilial("SF2")+SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO) == xFilial("SD2")+SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO)
				//Verifica se algum item possui rateio
				SDE->(DBSetOrder(4))
				If SDE->(DbSeek(xFilial("SDE")+SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+DTOS(D2_EMISSAO)+"SM4M030   "+cFilAnt)))
					cFilSmchk := SDE->DE_FILORIG //registro a filial correta que deverá ser salva nos rateios do titulo
					lTemRat   := .T.
					Exit
				EndIf
				SD2->(DbSkip())
			EndDo
		EndIf
		//Verifica se localizaou rateio nesta NF
		If lTemRat
			lTemRat := .F.
			nRecnoSF2 := SF2->(Recno())
			SE1->(DbGoTop())
			//Localiza os titulos do financeiro e monta o array aDupl
			If SE1->(DbSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC))
				SDE->(DBSetOrder(4))
				If !SDE->(DbSeek(xFilial("SDE")+SE1->(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DToS(E1_EMISSAO)+"SM1M010   "+cFilAnt)))
					While !SE1->(EOF()) .And. xFilial("SE1") == SE1->E1_FILIAL .And.;
							SF2->F2_PESSOA == SE1->E1_PESSOA .And. SF2->F2_DOC == SE1->E1_NUM ;
							.And. SE1->E1_FILORIG == cFilAnt
						//
						Aadd(aDupl,{SF2->(F2_DOC+"/"+F2_SERIE+"/"+F2_PESSOA+"/"+DToC(F2_EMISSAO)),,,SE1->E1_EMISSAO,SE1->E1_VALOR})
						
						SE1->(DbSkip())	
					EndDo
				EndIf
			EndIf

			If Len(aDupl) > 0
				If Left(cFilAnt, Len(AllTrim(SF2->F2_FILIAL))) == AllTrim(SF2->F2_FILIAL)
					NfeRatCC(aHeadSDE,aColsSDE,.F.,,.T.,2,"SM1M010",aDupl[1][1],.F.,.F.)
					ReplcRatD2(SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO), SF2->F2_FILIAL)
				EndIf
				aDupl := {}
				SF2->(DbGoTo(nRecnoSF2))
				Exit
			EndIf
		EndIf
	Next
	SF2->(DBSkip())
EndDo
EndIf

cFilAnt := cFantBKP 
cEmpAnt := cEantBKP 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaBkp(cAlias,cNovoAlias)
Cria backup do alias indicado
cAlias     := Nome do Alias que deseja fazer o backup
cNovoAlias := Nome do novo arquivo
@author Guilherme Spadaccia
@since 21/05/2013
/*/
//-------------------------------------------------------------------
Static Function CriaBkp(cAlias,cNovoAlias)
Local aArea      := GetArea()  

DbSelectArea(cAlias)
Copy TO &cNovoAlias VIA 'CTREECDX'

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CompVal
Procura comparar valores diversos de registros que geram rateio para miminizar colisões entre filiais

@param cTab Tabela apurada
@param cDoc0 Número do documento/pedido
@param cSerie0 Série do documento, se houver
@param cPessoa0 Pessoa envolvida
@param cTipo para registros da SE1/SE2, tipo do documento

@return Verdadeiro se o registro é válido para o rateio, falso senão
@author thiago.santos
@since 24/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CompVal(cTab, cDoc0, cSerie0, cPessoa0, cFilial0)
Local aArea      := GetAreas({"SDE"})
Local lRet       := .T.
Local aTitulos   := {}
Local nTitulos
Local nNota
Private cDoc := cDoc0
Private cSerie := cSerie0
Private cPessoa := cPessoa0
Private cFil := cFilial0
Private cTipo := SDE->DE_TIPO
Private cLastItem := ""
Private nRecSDE := SDE->(Recno())
Private cCatFin := SDE->DE_CODCAT
Private cItem   := SDE->DE_PARCITE
Private cData   := DTOS(SDE->DE_EMISSAO)
Private cChaveSDE := SDE->(DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE)

cFilAnt := pTab1[1]
cEmpAnt := Left(pTab1[2], 2)

SDE->(dbSetOrder(0))
If cTab == "SD2"
	XSELECT #(DE_CUSTO1), #(DE_ITEM), #(SDE->(RECNO())) ;
		FROM (TAB SDE ;
			WHERE DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE = ?cChaveSDE?;
					.And. DE_ORIGEM == "SM4M030   " ;
					.And. DE_CODCAT == ?cCatFin? ;
		) ;
		PROC (AnalySDE(aLine, aTitulos))

	nTitulos := aScan(aTitulos, {|aLine| aLine[2] })
	If (lRet := (nTitulos > 0))
		nTitulos := aTitulos[nTitulos][1]

		nNota := XSELECT #(SD2->D2_BASEDUP) ;
			FROM (TAB SD2 ;
				WHERE D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM = ?cFil+cDoc+cSerie+cPessoa+cTipo+cItem?;
					.And. D2_CODCAT == ?cCatFin? ;
				ORDER 1 ;
				)
		lRet := (nNota <> Nil .And. nNota > 0 .And. Round(nTitulos, 2) == Round(nNota, 2))
	EndIf
ElseIf cTab == "SC6"
	//O que podemos fazer para miminizar colisões de pedidos é checar se a pessoa
	//do cabeçalho é a mesma discriminada na SDE
	lRet := (Posicione("SC5",1,cDoc,"C5_PESSOA") == cPessoa .And. SC5->C5_BASEDUP > 0)
ElseIf cTab == "SD1"
	XSELECT #(DE_CUSTO1), #(DE_ITEM), #(SDE->(RECNO())) ;
		FROM (TAB SDE ;
			WHERE DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE = ?cChaveSDE?;
					.And. DE_ORIGEM == "SM2M040   " ;
					.And. DE_CODCAT == ?cCatFin? ;
		) ;
		PROC (AnalySDE(aLine, aTitulos))
	
	nTitulos := aScan(aTitulos, {|aLine| aLine[2] })
	If (lRet := (nTitulos > 0))
		nTitulos := aTitulos[nTitulos][1]

		nNota := XSELECT #(SD1->D1_BASEDUP) ;
			FROM (TAB SD1 ;
				WHERE D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM = ?cFil+cDoc+cSerie+cPessoa+cTipo+cItem?;
					.And. D1_CODCAT == ?cCatFin? ;
				ORDER 1 ;
				)
		lRet := (nNota <> Nil .And. nNota > 0 .And. Round(nTitulos, 2) == Round(nNota, 2))
	EndIf
ElseIf cTab == "SE1"
	XSELECT #(DE_CUSTO1), #(DE_ITEM), #(SDE->(RECNO())) ;
		FROM (TAB SDE ;
			WHERE DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE = ?cChaveSDE?;
					.And. DE_ORIGEM == "SM1M010   " ;
					.And. DE_CODCAT == ?cCatFin? ;
		) ;
		PROC (AnalySDE(aLine, aTitulos))

	nTitulos := aScan(aTitulos, {|aLine| aLine[2] })
	If (lRet := (nTitulos > 0))
		nTitulos := aTitulos[nTitulos][1]

		nNota := XSELECT #SUM(SE1->E1_VALOR) ;
					FROM (TAB SE1 ;
						WHERE E1_FILORIG+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE == ;
									?cFilAnt+cDoc+cItem+cTipo+cPessoa+cSerie? ;
								.And. E1_CODCAT == ?cCatFin? ;
						ORDER 12 ;
				)
		lRet := (nNota <> Nil .And. nNota > 0 .And. Round(nTitulos, 2) == Round(nNota, 2))
	EndIf
ElseIf cTab == "SE2"
	XSELECT #(DE_CUSTO1), #(DE_ITEM), #(SDE->(RECNO())) ;
		FROM (TAB SDE ;
			WHERE DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE = ?cChaveSDE?;
					.And. DE_ORIGEM == "SM1M020   " ;
					.And. DE_CODCAT == ?cCatFin? ;
		) ;
		PROC (AnalySDE(aLine, aTitulos))

	nTitulos := aScan(aTitulos, {|aLine| aLine[2] })
	If (lRet := (nTitulos > 0))
		nTitulos := aTitulos[nTitulos][1]

		nNota := XSELECT #SUM(SE2->E2_VALOR) ;
					FROM (TAB SE2 ;
						WHERE E2_FILORIG+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE == ;
									?cFilAnt+cDoc+cItem+cTipo+cPessoa+cSerie? ;
								.And. E2_CODCAT == ?cCatFin? ;
						ORDER 11 ;
				)
		lRet := (nNota <> Nil .And. nNota > 0 .And. Round(nTitulos, 2) == Round(nNota, 2))
	EndIf
ElseIf cTab == "SE5"
	XSELECT #(DE_CUSTO1), #(DE_ITEM), #(SDE->(RECNO())) ;
		FROM (TAB SDE ;
			WHERE DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE = ?cChaveSDE?;
					.And. DE_ORIGEM == "SM1M030   " ;
					.And. DE_CODCAT == ?cCatFin? ;
		) ;
		PROC (AnalySDE(aLine, aTitulos))

	nTitulos := aScan(aTitulos, {|aLine| aLine[2] })
	If (lRet := (nTitulos > 0))
		nTitulos := aTitulos[nTitulos][1]

		nNota := XSELECT #SUM(SE5->E5_VALPAG) ;
					FROM (TAB SE5 ;
						WHERE E5_FILIAL+E5_CTRCOM == ?cFil+cDoc? ;
								.And. E5_FILORIG == ?cFilAnt? ;
								.And. E5_CODCAT == ?cCatFin? ;
						ORDER 12 ;
				)
		lRet := (nNota <> Nil .And. nNota > 0 .And. Round(nTitulos, 2) == Round(nNota, 2))
	EndIf
EndIf

RestAreas(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AnalySDE(aLine, aTitulos)
Analisa registros da SDE agrupando os rateios

@author Thiago Santos
@since 21/05/2013
/*/
//-------------------------------------------------------------------
Static Function AnalySDE(aLine, aTitulos)

If Len(aTitulos) == 0 .Or. aLine[2] == "001"
	aAdd(aTitulos, { aLine[1], nRecSDE == aLine[3] })
Else
	aTitulos[Len(aTitulos)][1] += aLine[1]
	aTitulos[Len(aTitulos)][2] := aTitulos[Len(aTitulos)][2] .Or. nRecSDE == aLine[3]
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFilSE2
Atualiza o campo SE2->E2_FILORIG (e o SE5->E5_FILORIG - baixas) dos títulos gerados a partir de manut. comissões.
@author Rafael Santos Machado
@since 17/06/2013
/*/
//-------------------------------------------------------------------
Static Function AtuFilSE2()
Local aArea      := GetArea()
Local cFilBKP    := cFilAnt
Local cEmpBKP    := cEmpAnt

dbSelectArea("SE2")
dbSetOrder(1)//E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE

dbSelectArea("SE5")
dbSetOrder(3)//E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE

XX2->( DbGoTop() )

While XX2->( !Eof() )
	cFilAnt    := XX2->XX2_GRUPO+XX2->XX2_CODFIL
	cEmpAnt    := XX2->XX2_GRUPO
	cAliasEsp  := GetAliasEsp()
	
	If SE2->( dbSeek(xFilial("SE2")) )
		While SE2->( !Eof() ) .And. SE2->E2_FILIAL == xFilial("SE2") 	
			If Alltrim(SE2->E2_ORIGEM) == "SM1M130" .And. Empty(SE2->E2_FILORIG)								
				RecLock("SE2",.F.)
				SE2->E2_FILORIG := cFilAnt
				MsUnlock()      
				
				// Atualiza a filial origem na tabela de baixas		
				If 	SE2->E2_VALOR != SE2->E2_SALDO .And. ;
					SE5->( dbSeek(xFilial("SE5")+SE2->(E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA)) ) 
				
					While 	SE5->( !Eof() ) .And. SE5->E5_FILIAL == xFilial("SE5") .And. ;
							SE5->E5_NUM == SE2->E2_NUM .And.;
							SE5->E5_PARCELA == SE2->E2_PARCELA .And. ;
							SE5->E5_PESSOA == SE2->E2_PESSOA
							
						If SE5->E5_SERIE == SE2->E2_SERIE
							RecLock("SE5",.F.)
							SE5->E5_FILORIG := cFilAnt
							MsUnlock() 
						EndIf
						SE5->(dbSkip())
					EndDo
				EndIf
			EndIf
			SE2->(dbSkip())	
		EndDo
	EndIf	
	XX2->(dbSkip())	
EndDo
Return

/*/{Protheus.doc} AtuCanc
Reprocessa cancelamentos com títulos em aberto
@author Thiago Oliveira Santos
@since 31/10/2013
/*/
Static Function AtuCanc()
Local aNotas     := {}
Local oLogger    := Logger():New()
Local cFilBkp    := cFilAnt
Local cEmpBkp    := cEmpAnt
Local nXX2Recno  := XX2->(Recno())
Local cFilNow
Local oHasTitulo
Local oNotas

Private nLenSE1
Private nLenSF2
//Carrega variaveis com a definicao default dos tipos de titulos financeiro
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

dbSelectArea("SF2")
dbGoTop()
nLenSF2 := Len(Alltrim(SF2->F2_FILIAL))
dbSelectArea("SE1")
dbGoTop()
nLenSE1 := Len(Alltrim(SE1->E1_FILIAL))

oHasTitulo := PREPARE SELECT #(.T.) ;
					FROM (TAB SE1 ;
						WHERE E1_FILORIG == ?cFilAnt? .And. E1_NUM == ?SF2->F2_DOC? ;
							.And. E1_TIPO == '2' .And. E1_PESSOA == ?SF2->F2_PESSOA? ;
							.And. E1_SERIE == ?SF2->F2_SERIE? ;
						ORDER 12 ;
				) TOP 1

oNotas     := PREPARE SELECT #(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO), #(Recno()) ;
					FROM (TAB SF2 ;
						WHERE F2_FILIAL == ?Padr(Left(cFilAnt, nLenSF2), 4)? ;
							.And. DTOS(F2_EMISSAO) >= '20130913' ;
							.And. F2_STATUS == '2' .And. F2_FIMP == "C" ;
						FOR ValType(oHasTitulo:Execute()) == "L" ;
						ORDER 5 ;
				)

DbSelectArea("XX2")
XX2->( DbSetOrder(1) )
XX2->( DbGoTop() )

While !XX2->(EOF())
	cFilAnt   := XX2->XX2_GRUPO+XX2->XX2_CODFIL
	cEmpAnt   := XX2->XX2_GRUPO
	cAliasEsp := GetAliasEsp()
	
	oNotas:Execute({|aLine| aSafeAdd(aNotas;
							, { aLine, cFilAnt, cEmpAnt } ;
							, {|aItem, aNew| aItem[1,2] == aNew[1,2] }) })

	XX2->(dbSkip())
End

ProcRegua(Len(aNotas))

XSELECT #(pTab1[1,2]), #COUNT(.T.), #(pTab1[1,1]), #(pTab1[2]), #(pTab1[3]) ;
		FROM (ARR aNotas) ;
			GROUP BY pTab1[3]+pTab1[1,1] ;
	PROC (ProcNota(aLine, oLogger))

oNotas     := PREPARE SELECT #(Recno()) ;
					FROM (TAB SC7 ;
						WHERE C7_FILIAL == ?xFilial("SC7")? ;
							.And. DTOS(C7_EMISSAO) >= '20130913' ;
						ORDER 2 ;
				)

DbSelectArea("XX2")
XX2->( DbSetOrder(1) )
XX2->( DbGoTop() )

While !XX2->(EOF())
	cFilAnt   := XX2->XX2_GRUPO+XX2->XX2_CODFIL
	cEmpAnt   := XX2->XX2_GRUPO
	cAliasEsp := GetAliasEsp()
	
	oNotas:Execute({|aLine| ProcSC7(aLine, oLogger) })
	XX2->(dbSkip())
End

cFilAnt := cFilBkp
cEmpAnt := cEmpBkp
XX2->(dbGoto(nXX2Recno))

oLogger:Save("\system\proccanc.log")
oLogger:Finalize()

Return

Static Function ProcNota(aLine, oLogger)
Local aArea      := GetAreas({"SF2"})
Local oModel
Local cChvNfe
Local cStatus
Local cFIMP
Local aErr

If aLine[2] > 1
	oLogger:Put("Erros (SF2)", "Nota "+aLine[3]+" em múltiplas filiais! Indeterminável")
Else
	cFilAnt := aLine[4]
	cEmpAnt := aLine[5]
	If GetMV("MV_MOEDA5", .T.)
		cAliasEsp := GetAliasEsp()
	
		SF2->(dbGoto(aLine[1]))
		cChvNfe := SF2->F2_CHVNFE
		cStatus := SF2->F2_STATUS
		cFIMP   := SF2->F2_FIMP
		
		RecLock("SF2", .F.)
		SF2->F2_CHVNFE := ""
		SF2->F2_STATUS := '1'
		SF2->F2_FIMP := ""
		MSUnlock()
		dbSelectArea("SF2")
		oModel := FwLoadModel("SM4M030")
		Private lCancel := .T.
		oModel:SetOperation(5)
		oModel:Activate()
		If oModel:VldData()
			oModel:CommitData()
			CancSF2()
			oLogger:Put("Notas atualizadas (SF2)", "Nota "+aLine[3])
		Else
			cStatus := "X"
			aErr := oModel:GetErrorMessage()
			oLogger:Put("Erros", "Nota "+aLine[3]+CRLF+"Problema: "+aErr[5]+CRLF+"Solução: "+aErr[6])
		EndIf
		RecLock("SF2", .F.)
		SF2->F2_CHVNFE := cChvNfe
		SF2->F2_STATUS := cStatus
		SF2->F2_FIMP   := cFIMP
		MSUnlock()
	EndIf
EndIf

RestAreas(aArea)
Return

Static Function ProcSC7(aLine, oLogger)
Local aArea      := GetAreas({"SC7"})
Local aPedidos

SC7->(dbGoto(aLine[1]))
aPedidos := { { SC7->C7_FILIAL, SC7->C7_NUMPED } }

StatusPC(aPedidos)
oLogger:Put("Notas atualizadas (SC7)", "Pedido "+SC7->C7_FILIAL + SC7->C7_NUMPED)

RestAreas(aArea)
Return

Static Function aSafeAdd(aArray, uItem, bCompare)
Local lRet

Default bCompare := {|uElement, uNew| uElement, uNew }

If lRet := (aScan(aArray, { |uElement| Eval(bCompare, uElement, uItem) }) == 0)
	aAdd(aArray, uItem)
EndIf

Return lRet

/*/{Protheus.doc} CriaPasta
Criação de pasta 
@param aPastas, Array, Vetor contendo os caminhos

@author Bruno Akyo Kubagawa
@since 21/11/2013
/*/
Static Function CriaPasta(aPastas)
Local i
Default aPastas    := {} 

For i := 1 To Len(aPastas)
	xMakeDir(aPastas[i])
Next

Return 

Function SmExecTemplate(aAlias)
Local cUrl
Local cInfo      := ""
Local oLogger    := Logger():New()
#IFDEF TOP
Local cPathArqu  := "\Samples\Templates\TOPCONNECT\"
#ELSE
Local cPathArqu  := "\Samples\Templates\CTree\"
#ENDIF
Local nI
Default aAlias   := {"SZN", "SZO", "SZS", "SZT"}

If Select("SX6") == 0
      dbSelectArea("SX6")
EndIf
cUrl       := GetMV("MV_URLSAAS")

If Right(cUrl, 1) != "/"
	cUrl += "/"
EndIf

For nI:= 1 To Len(aAlias)
	cInfo := SmHttpGet(cUrl + "serie1/templates/" + aAlias[nI] + "_tpt.dtc")
	If !Empty(cInfo)
		cFile := cPathArqu + aAlias[nI] + "_tpt.dtc"
		MemoWrite(cFile, cInfo)
		SmExTemplate(aAlias[nI], .T., oLogger)
	EndIf
Next

Return

/*/{Protheus.doc} LimpaSZJ
Limpa dados irrelevantes da tabela SZJ (Registros com status OK importados a mais de 30 dias).

@param aPastas, Array, Vetor contendo os caminhos

@author Paulo Barbosa
@since 21/11/2013
/*/
Function CleanSZJ()
Local cDate      := ""
Local oLicense   := SmGetLicense()
Local aArea      := GetArea()

If oLicense:GetMaxMobi() > 0 .And. File("\system\libControl\tokenkey.dat")
	
	cDate := ALLTRIM(STR(YEAR(Date()))) + ALLTRIM(STR(MONTH(Date())))
	
	DbSelectArea("Z03")
	DbSetOrder(1)
	If !DbSeek(xFilial("Z03") + "SZJCLEAN")
		RecLock("Z03", .T.)
		Z03->Z03_FILIAL := xFilial("Z03")
		Z03->Z03_ID     := "SZJCLEAN"
		Z03->(MsUnlock())
	EndIf
	If Z03->(ALLTRIM(Z03_JSON)) != cDate
		#IFDEF TOP
		
			DbSelectArea("SZJ")
			DbGoTop()
			While !EOF()
				If SZJ->ZJ_STATUS $ '27' .And. dtos(SZJ->ZJ_DATA) <= dtos(date()-30)
					RecLock("SZJ", .F.)
					SZJ->( dbDelete() )
					SZJ->(MsUnlock())
				EndIf
				DbSkip()
			EndDo
			DbCloseArea()
			If ChkFile("SZJ", .T.)
				PACK
			EndIf
			ChkFile("SZJ", .F.)
			
		#ELSE
			
			Processa({|| SmCopyTbl("SZJ", "SZJTEMP", "!(SZJ->ZJ_STATUS $ '27' .And. dtos(SZJ->ZJ_DATA) <= dtos(date()-30))")},"Processando atualizações")
			
			DbSelectArea("SZJ")
			DbCloseArea()
			FERASE("\DATA\SZJ.DTC")
			DbSelectArea("SZJTEMP")
			DbCloseArea()
			FRENAME("SZJTEMP.DTC", "\DATA\SZJ.DTC")
			
			DbSelectArea("SZJ")
			
		#ENDIF
		RecLock("Z03", .F.)
		Z03->Z03_JSON   := cDate
		Z03->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)
Return .T.

/*/{Protheus.doc} SmSPEDAtu
Atualiza parâmetro MV_SPEDURL com nova URL para clientes utilizando URL antiga.

@author Paulo Barbosa
@since 21/11/2013
/*/
Function SmSPEDAtu()
Local cNewURL   := "http://tss5-cloud.totvs.com.br/nfe/"
Local aArea     := GetArea()
Local cFilter   := "AllTrim(SX6->X6_VAR) == 'MV_SPEDURL'"

DbSelectArea("SX6")
ApplyFilter(cFilter)

While !( EOF() )
	If "187.94.60.124" $ SX6->X6_CONTEUD .Or. "10.12.1.32:80" $ SX6->X6_CONTEUD
		RecLock("SX6", .F.)
		X6_CONTEUD := cNewURL
		X6_CONTSPA := cNewURL
		X6_CONTENG := cNewURL
		MsUnlock()
	EndIf
	DbSkip()
EndDo
DbClearFilter()

RestArea(aArea)
Return .T.

/*/{Protheus.doc} ConvUps
Converte o controle de up em arquivo para banco

@author Thiago Santos
@since 07/04/2016
/*/
Static Function ConvUps()
Local aUps := Directory("UP*.DAT")
Local nLen := Len(aUps)
Local nI

For nI := 1 To nLen
	If Len(aUps[nI, 1]) <= 12 //para não pegar arquivo lixo
		MPSInfoAdd(aUps[nI, 1], "***")
	EndIf
Next

return

Static Function up0511()
Local lRet       := .T.

If FindFunction("MPSINFOADD")
	lRet := Empty(MPSGetInfo("UPD0511.DAT"))
Else
	lRet := !File("UPD0511.DAT")
EndIf

Return lRet

Static _infoAdd
Static Function _infoadd()
Default _infoAdd := FindFunction("MPSINFOADD")

Return _infoAdd

/*/{Protheus.doc} AtuRat
Atualiza rateios lançados incorretamentes durante processamento do UP160513

@author Paulo Barbosa
@since 25/04/2016
/*/
Static Function AtuRat()
Local aArea      := GetArea()
Local aAreaSDE   := SDE->( GetArea() )
Local aSDENoCat  := {}
Local nQtdProc   := 0
Local nX         := 0
Local cCodCat    := ""

aSDENoCat := XSELECT #(DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+"1"+DTOS(DE_EMISSAO)+"01"), ;
					#(DE_ORIGEM), ;
					#(DE_FILORIG), ;
					#(RecNo()) ;
				FROM (TAB SDE WHERE Empty(DE_CODCAT) .And. (AllTrim(DE_ORIGEM) == "SM1M010" .Or. AllTrim(DE_ORIGEM) == "SM1M020"));
				COUNT TO nQtdProc

SDE->(DbSetOrder(3))
For nX := 1 to nQtdProc
	If AllTrim(aSDENoCat[nX,2]) == "SM1M010"
		SDE->(DbSeek(aSDENoCat[nX,1]+"SM4M030   "+aSDENoCat[nX,3]))
		cCodCat := SDE->DE_CODCAT
		SDE->(DbGoTo(aSDENoCat[nX,4]))
		RecLock("SDE",.F.)
		SDE->DE_CODCAT := cCodCat
		SDE->(MsUnlock())
	ElseIf AllTrim(aSDENoCat[nX,2]) == "SM1M020"
		SDE->(DbSeek(aSDENoCat[nX,1]+"SM2M040   "+aSDENoCat[nX,3]))
		cCodCat := SDE->DE_CODCAT
		SDE->(DbGoTo(aSDENoCat[nX,4]))
		RecLock("SDE",.F.)
		SDE->DE_CODCAT := cCodCat
		SDE->(MsUnlock())
	EndIf
Next nX

Return

/*/{Protheus.doc} AtuRat
Atualiza rateios lançados incorretamentes durante processamento do UP160513

@author Paulo Barbosa
@since 25/04/2016
/*/
Static Function E6TOTPARC()

#IFDEF TOP
ChkFile("SE6", .T.)
dbSelectArea("SE6")
PACK
dbCloseArea()
#ENDIF

dbSelectArea("SE6")
dbGoTop()
ProcRegua(SE6->(RecCount()))
Begin Transaction
While !Eof()
	RecLock("SE6", .F.)
	SE6->E6_QTDPARC := SmQtdParc(E6_CODCND)
	MSUnlock()
	dbSkip()
	IncProc()
End
End Transaction

Return


/*/{Protheus.doc} RemoveRais
Remove o mashup Rais

@author Mateus Boiani
@since 30/05/2016
/*/
Function RemoveRais()
Local aArea := GetArea()
DbSelectArea("SXV")
DBSetOrder(1)
ApplyFilter("XV_MASHUP == 'MTE.MunicipiosRAIS                      '")
While !EOF()
	RecLock("SXV", .F.)
	dbDelete()
	MsUnLock()
	dbskip()
End

RestArea(aArea)
Return

Static Function CC2DOMAIN()
Local cServer := GetPvProfString("DOMAINDB","Server","", GetADV97())
Local lRet    := .T.
//Só reprocessa a tabela se não houver configuração de tabela de domínio
//para evitar processamentos redundantes, será suposto que a tabela de domínio não possui problemas
If Empty(cServer)
	#IFDEF TOP
		lRet := SmSQLRun("DELETE FROM CC2")
		TCRefresh("CC2")
	#ELSE
		If Select("CC2") > 0
			CC2->(dbCloseArea())
		Endif
		FErase("/data/CC2.DTC")
		FErase("/data/CC2.CDX")
		lRet := File("/data/CC2.DTC")
	#ENDIF
	If lRet
		lRet := SmCC2Template()
	Endif
EndIf

Return lRet
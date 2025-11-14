#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEWF010.CH"

#DEFINE cCodUser "MSALPHA"

Function WFProgFerias(nOpcao,oProcess, cFilFun, cMatFun, cCodProg)

DEFAULT nOpcao := 0
               
	Conout("******* Workflow Programacao de Ferias")
	Conout("Opcao: " + str(nOpcao))
	Do case         
		//Inclusão da Programacao de Ferias ou
		//Aprovação ou Reprovação da Programação de Férias via Portal
		Case nOpcao == 0 .or. nOpcao == 1 .or. nOpcao == 3
			WFPFInicio(cFilFun, cMatFun, cCodProg) 
			      
		//Aprovação ou Reprovação da Programação de Férias via e-mail
		Case nOpcao == 4
			Conout("Aprovacao via e-mail")
			WFPFRetorno(oProcess, nOpcao)                       	
			
		//Timeout
		Case nOpcao == 5
			Conout("Timeout")
			WFPFRetorno(oProcess, nOpcao)
	EndCase
		
Return

Function WFPFInicio(cFilFun, cMatFun, cCodProg)
Local cCodProcesso     := "PROGFER" 
Local cAssunto         := OemToAnsi(STR0001)	// Assunto da mensagem
Local cHtmlModelo      := ""					// Arquivo html template utilizado para montagem da aprovação
Local cMailID          := ""
Local cNomeFun         := ""
Local cFilApr 		   := ""
Local cMatApr 		   := ""
Local cNomeAPr		   := ""
local cURL			   := "http://"
local cWFID 		   := NIL
Local aProgFer		   := {}
Local aFunc			   := {}
Local nPos			   := 0
Local nDias 		   := GetMV("MV_DIASAPR",,3)
Local oFunc          
Local oFeriasProg

	oFeriasProg := WSRHVACATION():New()
	WsChgURL(@oFeriasProg,"RHVACATION.APW",,.F.)
	
	//Buscar as programacoes de ferias do funcionario
	If oFeriasProg:GetVacationProg(cFilFun, cMatFun, .F.)
		If !Empty(oFeriasProg:oWSGETVACATIONPROGRESULT)
			aProgFer := oFeriasProg:oWSGETVACATIONPROGRESULT
		EndIf
	EndIf	
            
	nPos := aScan(aProgFer:oWSListOfPeriod:oWsPeriodVacationProg, {|x| x:cCodVacationProg == cCodProg})
	                                                            
	If aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cIDStatusProg == "3"
		Return
	EndIf
	
	If !Empty( aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cWFID )
 		cWFID := aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cWFID
	EndIf

	oProcess := TWFProcess():New(cCodProcesso, cAssunto, cWFID )
		
	//Html Modelo de Programação de férias
	cHtmlModelo := "\workflow\wfprogferias.html"

	// Crie uma tarefa.
	oProcess:NewTask(cAssunto, cHtmlModelo)  

	conout("(INICIO|PROGFERIAS) " + OemToAnsi(STR0012) + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )

	// Assinale novos valores às macros existentes no html:
	oProcess:oHtml:ValByName("cFilFun"    , cFilFun  )
	oProcess:oHtml:ValByName("cMatFun"    , cMatFun  )
	oProcess:oHtml:ValByName("cCodProg"   , cCodProg )
	oProcess:oHtml:ValByName("cTitulo"    , OemToAnsi(STR0001) )
	oProcess:oHtml:ValByName("cTitNome"   , OemToAnsi(STR0002) )
	oProcess:oHtml:ValByName("cTitDtAdm"  , OemToAnsi(STR0003) )
	oProcess:oHtml:ValByName("cTitDep"    , OemToAnsi(STR0004) )
	oProcess:oHtml:ValByName("cTitDtIni"  , OemToAnsi(STR0005) )
	oProcess:oHtml:ValByName("cTitDtFim"  , OemToAnsi(STR0006) )
	oProcess:oHtml:ValByName("cTitDias"   , OemToAnsi(STR0007) )
	oProcess:oHtml:ValByName("cTitAprov"  , OemToAnsi(STR0008) )
	oProcess:oHtml:ValByName("cTitSim"    , OemToAnsi(STR0009) )
	oProcess:oHtml:ValByName("cTitNao"    , OemToAnsi(STR0010) )
	oProcess:oHtml:ValByName("cTitEnviar" , OemToAnsi(STR0011) )
	oProcess:oHtml:ValByName("cAprovValid", OemToAnsi(STR0020) ) 
	oProcess:oHtml:ValByName("cDtIniValid", OemToAnsi(STR0021) ) 
	                                            
	//Buscar dados do Funcionário                                                   
	oFunc := WSORGSTRUCTURE():New()
	WsChgURL(@oFunc,"ORGSTRUCTURE.APW",,.F.)
	
	If oFunc:GetEmployee(cFilFun, cMatFun,"")
		If !Empty(oFunc:oWSGetEmployeeRESULT)
			aFunc := oFunc:oWSGetEmployeeRESULT
			oProcess:oHtml:ValByName("cNome"        , aFunc:oWSDataEmployee[1]:cName)
			cNomeFun := aFunc:oWSDataEmployee[1]:cName
			oProcess:oHtml:ValByName("cDataAdm"     , aFunc:oWSDataEmployee[1]:cAdmissionDate)
			oProcess:oHtml:ValByName("cDepartamento", aFunc:oWSDataEmployee[1]:cDepartment )
		EndIf
	EndIf    
	If Valtype(aFunc) == "U"
		oProcess:oHtml:ValByName("cNome"        , "")
		oProcess:oHtml:ValByName("cDataAdm"     , "")
		oProcess:oHtml:ValByName("cDepartamento", "")
	EndIf

	oProcess:oHtml:ValByName("cDtIni"  , aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cInitialDate  )
	oProcess:oHtml:ValByName("cDias"   , aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:nDays  )
	oProcess:oHtml:ValByName("cDtFim"  , aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cFinalDate  )
	cFilApr := aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovFil
	cMatApr := aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovMat
	oProcess:oHtml:ValByName("cFilAprov", cFilApr)
	oProcess:oHtml:ValByName("cMatAprov", cMatApr)
 
	// Repasse o texto do assunto criado para a propriedade especifica do processo.
	oProcess:cSubject := cAssunto

	// Função de retorno a ser executada quando a mensagem de respostas retornarem ao Workflow
	oProcess:bReturn := "WFProgFerias(4)"

	// Função do tipo timeout que será executada se houver um timeout ocorrido para esse processo. 
	oProcess:bTimeOut := {{"WFProgFerias(5)", nDias, 0, 0}}

	oProcess:cTo := "progfer"
	
	//Verifica se utiliza Arquitetura Organizacional
	cURL += alltrim( GetMV( "MV_WFBRWSR" ) )
	if WFGetMV( "MV_WFWEBEX", .F. )
		cURL += "/w_wfhttpret.apw?ProcID="
		cURL += oProcess:cTo + "/"
	else
		cURL += "/messenger/emp" + cEmpAnt + "/"
		cURL += oProcess:cTo + "/"
	end
	
	//Grava ID do workflow
	oFeriasProg:oWSWFData:oWSListOfWorkFlow := RHVacation_ArrayOfFieldsWorkFlow():New()
	aAdd(oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow, RHVacation_FieldsWorkFlow():New() )
	oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow[1]:cFieldWF    := "RGJ_WFID"
	oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow[1]:cValueField := oProcess:fProcessID + oProcess:fTaskID
	
	cMailID := oProcess:Start()

	aAdd(oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow, RHVacation_FieldsWorkFlow():New() )
	oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow[2]:cFieldWF    := "RGJ_IDENT"
	oFeriasProg:oWSWFData:oWSListOfWorkFlow:oWSFieldsWorkFlow[2]:cValueField := cMailID
	
	oFeriasProg:PutIDWFVacProg(cFilFun, cMatFun, cCodProg)

 	cURL += cMailID + ".htm"

	cHtmlModelo := "\workflow\wflink.htm"

	oProcess:NewTask(cAssunto, cHtmlModelo)  
	conout("(INICIO|WFLINK)" + OemToAnsi(STR0012) + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )

	// Repasse o texto do assunto criado para a propriedade especifica do processo.
	oProcess:cSubject := cAssunto

	// Informe o endereço eletrônico do destinatário - Aprovador
	aFunc := NIL
	oFunc := WSORGSTRUCTURE():New()
	WsChgURL(@oFunc,"ORGSTRUCTURE.APW",,.F.)
	
	If oFunc:GetEmployee(cFilApr, cMatApr,"")
		If !Empty(oFunc:oWSGetEmployeeRESULT)
			aFunc := oFunc:oWSGetEmployeeRESULT
			cNomeAPr := aFunc:oWSDataEmployee[1]:cName
			cEmail   := aFunc:oWSDataEmployee[1]:cemail
		EndIf
	EndIf    
	If Valtype(aFunc) == "U"
		cNomeAPr := ""
		cEmail   := ""
	EndIf
	oProcess:cTo := cEmail

	oProcess:ohtml:ValByName("usuario"  , OemToAnsi(STR0017) + cNomeAPr)  
	
	If (cFilFun + cMatFun) == (cFilApr + cMatApr)
		oProcess:ohtml:ValByName("cTexto"   , OemToAnsi(STR0019) + OemToAnsi(STR0014))
	Else
		oProcess:ohtml:ValByName("cTexto"   , OemToAnsi(STR0013) + cNomeFun + ". " + OemToAnsi(STR0014))
	EndIf
	
	oProcess:ohtml:ValByName("proc_link", cURL )
	oProcess:ohtml:ValByName("cTitProc" , OemToAnsi(STR0015))
	oProcess:ohtml:ValByName("cTexto2"  , OemToAnsi(STR0016))
    
	// Apos ter repassado todas as informacoes necessarias para o workflow, solicite a
	// a ser executado o método Start() para se gerado todo processo e enviar a mensagem
	// ao destinatário.
	oProcess:Start()

	cCodProcesso   := NIL
	cAssunto       := NIL
	cHtmlModelo    := NIL
	cMailID        := NIL
	cNomeFun       := NIL
	cFilApr 	   := NIL
	cMatApr 	   := NIL
	cNomeAPr	   := NIL
	cURL		   := NIL
	cWFID 		   := NIL
	aProgFer	   := NIL
	aFunc		   := NIL
	nPos		   := NIL
	nDias 		   := NIL
	oFunc          := NIL
	oFeriasProg    := NIL

Return

Function WFPFRetorno(oProcess, nOpcao)
Local aDados      := {}
Local cFilFun     := ""
Local cMatFun     := ""
Local cCodProg    := ""
Local cOpcApr     := ""
Local cDtIni      := ""
Local cDias       := ""
Local cVisao      := "" 
Local cFilApr	  := ""
Local cMatApr     := ""
Local nNivelAprov := 99
Local aInfRotina  := {}
Local oMenuGPE
Local lReprSemSug := .T.

	// Obter as informações do html
	If nOpcao == 4 //Aprovação ou Reprovação da Programação de Férias via e-mail
		conout("(" + OemToAnsi(STR0018) + ") " + OemToAnsi(STR0012) + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
		cFilFun  := oProcess:oHtml:RetByName("cFilFun")
		cMatFun  := oProcess:oHtml:RetByName("cMatFun")
		cCodProg := oProcess:oHtml:RetByName("cCodProg")
		cOpcApr  := oProcess:oHtml:RetByName("aprov")
		cDtIni   := oProcess:oHtml:RetByName("cSugDtIni")
		cDias    := oProcess:oHtml:RetByName("cSugDias")
		cFilApr	 := oProcess:oHtml:RetByName("cFilAprov")
		cMatApr  := oProcess:oHtml:RetByName("cMatAprov")
		
		lReprSemSug := (Empty(cDtIni) .and. Empty(cDias))
	Else //Timeout
		conout("(" + OemToAnsi(STR0023) + ") " + OemToAnsi(STR0012) + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
		cFilFun  := oProcess:oHtml:ValByName("cFilFun")
		cMatFun  := oProcess:oHtml:ValByName("cMatFun")
		cCodProg := oProcess:oHtml:ValByName("cCodProg")
		cFilApr	 := oProcess:oHtml:ValByName("cFilAprov")
		cMatApr  := oProcess:oHtml:ValByName("cMatAprov")
		cOpcApr  := "S"
	EndIf

	oMenuGPE := WSMENU():New()
	WsChgURL(@oMenuGPE,"MENU.APW",,.F.)

	//Buscar os periodos abertos do funcionario
	If oMenuGPE:GetDadosMenu('000006','000120')
		If !Empty(oMenuGPE:oWSGETDadosMenuRESULT)
			aInfRotina := oMenuGPE:oWSGETDadosMenuRESULT
			cVisao      := aInfRotina:cVisao
			nNivelAprov := aInfRotina:nNivelAprov
		EndIf                                                        
	EndIF
	
	oFeriasProg := WSRHVACATION():New()
	WsChgURL(@oFeriasProg,"RHVACATION.APW",,.F.)
	
	//Buscar as programacoes de ferias do funcionario
	If oFeriasProg:GetVacationProg(cFilFun, cMatFun, .F.)
		If !Empty(oFeriasProg:oWSGETVACATIONPROGRESULT)
			aProgFer := oFeriasProg:oWSGETVACATIONPROGRESULT
		EndIf
	EndIf	
            
	nPos := aScan(aProgFer:oWSListOfPeriod:oWsPeriodVacationProg, {|x| x:cCodVacationProg == cCodProg})
	
	aAdd(aDados, If(cOpcApr == "S", "1", if(lReprSemSug,"5","3"))) 	//Acao
	aAdd(aDados, NIL)						   	//Programacoes de Ferias do funcionario
	aAdd(aDados, nNivelAprov)	   				//Quantidade de niveis de aprovacao, cadastrado no menu do portal
	aAdd(aDados, cFilFun)	   					//Filial do Funcionario
	aAdd(aDados, cMatFun)	   					//Matricula do Funcionario
	aAdd(aDados, cCodProg)	   					//Codigo da Programacao
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:nInitialLevel)			//Nivel Solicitante
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cFilInitial)				//Filial Solicitante
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cMatInitial)				//Matricula Solicitante
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:nAprovLevel)				//Nivel Aprovador
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovFil)				//Filial Aprovador
	aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovMat)				//Matricula Aprovador

	// Informe o endereço eletrônico do destinatário - Aprovador
	aFunc := NIL
	oFunc := WSORGSTRUCTURE():New()
	WsChgURL(@oFunc,"ORGSTRUCTURE.APW",,.F.)
	
	If oFunc:GetEmployee(aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovFil,;
						 aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cAprovMat,cVisao)
		If !Empty(oFunc:oWSGetEmployeeRESULT)
			aFunc := oFunc:oWSGetEmployeeRESULT
			aAdd(aDados, aFunc:oWSDataEmployee[1]:cSupFilial)			//Filial Superior
			aAdd(aDados, aFunc:oWSDataEmployee[1]:cSupRegistration)		//Matricula Superior
			aAdd(aDados, aFunc:oWSDataEmployee[1]:nLevelSup)			//Nivel Superior
		EndIf
	EndIf    
	If Valtype(aFunc) == "U"
		aAdd(aDados, "")						//Filial Superior
		aAdd(aDados, "")						//Matricula Superior
		aAdd(aDados, 99)						//Nivel Superior
	EndIf

	If cOpcApr == "S" .or. (cOpcApr == "N" .and. lReprSemSug)
		aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cInitialDate)		//Data Inicial
		aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:nDays)				//Dias
		aAdd(aDados, aProgFer:oWSListOfPeriod:oWsPeriodVacationProg[nPos]:cFinalDate) 		//Data Final
	ElseIf cOpcApr == "N"
		aAdd(aDados, cDtIni)					//Data Inicial
		aAdd(aDados, Val(cDias))				//Dias
		aAdd(aDados, "")						//Data Final   
	EndIf                
	aAdd(aDados, cFilApr) //Filial do aprovador atual
	aAdd(aDados, cMatApr) //Matricula do aprovador atual

	fPutVacation(aDados,.F.)

	aDados      := NIL
	cFilFun     := NIL
	cMatFun     := NIL
	cCodProg    := NIL
	cOpcApr     := NIL
	cDtIni      := NIL
	cDias       := NIL
	cVisao      := NIL
	nNivelAprov := NIL
	aInfRotina  := NIL
	oMenuGPE    := NIL
	
Return
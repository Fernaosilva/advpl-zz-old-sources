// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwWeb - Definição da classe de gerenciamento da aplicação WEB
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"
#include "bifwweb.ch"
     
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWApWeb
Definição da classe de gerenciamento da aplicação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWAppWeb from BIFWAppManager
    
	method BIFWAppWeb() constructor
	method _endBIFWAppWeb()
	method _new() constructor

  data HelpServer  as property //character    // Endereço do servidor de helps
  data LogHttpReq  as property //logical
  data LogAction   as property //logical

  data fnState   
  data faActionList 
  data faRouteList 
  data faHelps
  data FWebHost
  data FSecRoute

  data fcBuildSite
  data flUsrOnLine
  data faBuffer

  method setTheme()                                      // Ajusta o tema visual da aplicação

  method getErrorBlock()                                 // Propriedade ErrorBlock (code block)
  method mountError(alAviso)                             // Monta a mensagem de erro
	method log(acMsg, acP1, acP2, acP3, acP4, acP5, acP6)  // Log de mensagens no console
	method logFile(acaMsg, acTitle, acLogFile)             // Log de mensagens no console e em arquivo expecifico
	method loadCfg()                                       // Carga da configuração
	method saveCfg()                                       // Salva da configuração
	method finalize()                                      // Encerra a aplicação
	method blocked(anValue)                                // Indica se aplicação esta bloqueada
	method blockedMessage(acValue)                         // Mensagem a ser apresentada em caso de bloqueio
	method logOn()                                         // Indica se "log" esta ligado ou não
	method logUsrAction()                                  // Log a ação do usuário 
	method getBuild()                                      // 'Build' da aplicação instalada
  method getAppFullName()                                // Identificação completa da aplicação 
	method buildSite()                                     // 'Build' do site da aplicação instalada
	method updateBuild()                                   // Atualiza a build instalada
	method getRoute()                                      // Recupera a rota
	method getRouteByName()                                // Recupera as informações de rota com base no nome
	method regRoutes()                                     // Registra as rotas
	method regHelp()                                       // Inicia registre de 'auxilios'
	method regActions()                                    // Registra as ações
	method validAction(acAction)                           // Valida uma ação 
	method getAction(anActionPos)                          // Recupera uma ação
	method getActDesc(acAction)                            // Recupera a descrição da ação
	method execAction(acAction, anMoment, aBuffer)         // Executa a ação
	method showHeader(acAction)                            // Envia cabeçalho HTML padrão
	method ShowFooter(acAction)                            // Envia rodapé HTML padrão
	method buildHeader(aBuffer)                            // Constroi cabeçalho HTML padrão
	method buildBeginBody(aBuffer)                         // Constroi cabeçalho <body>
	method buildEndBody(aBuffer)                           // Constroi rodape </body> 
	method buildFooter(aBuffer)                            // Constroi HTML padrão
  method cancel()                                        // Indica status de aplicação cancelada
	method running()                                       // Indica status de aplicação em execução
	method isRunning()                                     // Testa se aplicação em execução
	method isStoped()                                      // Testa se aplicação parada
	method isCancel()                                      // Testa se aplicação foi cancelada
	method getTitle()                                      // Titulo da aplicação
  method getLibJS()                                      // Lista de bibliotecas JS
  method getCSS()                                        // Lista de CSS padrão
  method buildInterJs() 								// Lista de strings internacionalizadas
  method clearAll()                                      // Limpa parametros da sessão 
	method getConfigInfo()                                 // Lista de configuração da aplicação
  method getAuthor()                                     // Autor do 'site'
	
  method urlImage(acImageFile, alFullPath)               // Monta URL para imagens
  method urlFile(acFileName, alFullPath)                 // Monta URL para arquivos em geral
  method webHost()                                       // Obtem o endereço web Host
  method send(axValue)                                   // envia os dados para o cliente

  method isSecRoute()                                    // Indica se usa ou não rota segura
  method getJobName()                                    // Retorna o nome do JOB

	method getTop()
	method getHeight()
	method getWidth()
	method getLeft()
	method listFiles2Arr()
	method reload()
  method getTheme()
  
  method getRoutes()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWAppWeb
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWAppWeb() class BIFWAppWeb

  ::BIFWAppManager()
  aAdd(::FClassesName, "BIFWAPPWEB")

	::FHelpServer := ""//getPvProfString(?????? retorna nil getEnvServer(), "HELPSERVER", "ERROR")

  ::faBuffer := {}
	::fnState  := APP_STATE_INIT

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWAppWeb
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endBIFWAppWeb() class BIFWAppWeb

  ::faBuffer := nil
  ::_endBIFWAppManager()

return

/*
--------------------------------------------------------------------------------------
Efetua a carga de configurações especificas
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
method loadCfg() class BIFWAppWeb
  
  _Super:loadCfg()
  
  ::FSecRoute   := GetPvProfString(::getJobName(), "SecurityRoute" , "0", GetADV97() ) == "1"
	::FLogAction  := GetPvProfString(::getJobName(), "LogAction"     , "0", GetADV97() ) == "1"
  ::FLogHttpReq := GetPvProfString(::getJobName(), "LogHttpReq"    , "0", GetADV97() ) == "1"

return

/*
--------------------------------------------------------------------------------------
Efetua a salva de configurações especificas
Arg:
Ret: 
--------------------------------------------------------------------------------------
*/
method saveCfg() class BIFWAppWeb

  _Super:saveCfg()
  
return 












/*
--------------------------------------------------------------------------------------
Propriedade HelpServer
--------------------------------------------------------------------------------------
*/
method setHelpServer(acValue) class BIFWAppWeb
        
  paramType 0 var acValue as character

	::FHelpServer := acValue

return 

method getHelpServer() class BIFWAppWeb
        
return ::FHelpServer

/*
--------------------------------------------------------------------------------------
Grava um log de atividades no console
Arg: acMsg -> string, mensagem a ser logada
     acP1..6 -> string, parametros complementares a mensagems
Ret:
--------------------------------------------------------------------------------------
*/
method log(acMsg, acP1, acP2, acP3, acP4, acP5, acP6, acP7, acP8, acP9, acP10) class BIFWAppWeb
	local cAlias                            
	local aAux := iif(valType(acMsg) == "A", acMsg, { acMsg, acP1, acP2, acP3, acP4, acP5, acP6, acP7, acP8, acP9, acP10 })
	local cRemoteAdd := "["+isNull(HttpHeadIn->Remote_Addr, "")+"] "

	aEval(aAux, { |x,i| iif(empty(x), aAux[i] := nil, nil) })
		
	acMsg := bifwConcatWSep(CRLF+" .", { dtoc(date()) + " " + time() + "($"+dwInt2Hex(ThreadID(),4)+") "+cRemoteAdd +padr(procname(1),15) + " " + strZero(procline(1), 5), ;
							acMsg, acP1, acP2, acP3, acP4, acP6, acP7, acP8, acP9, acP10 } ) + CRLF

	conout(acMsg)
	
return

/*
--------------------------------------------------------------------------------------
Grava um arquivo de log de atividade
Arg: acaMsg -> string|array, mensagem a ser logada
     acTitle -> string, titulo para o log
     acLogfile -> string, nome do arquivo de log
Ret: string, nome do arquivo de log
--------------------------------------------------------------------------------------
*/
method logFile(acaMsg, acTitle, acLogfile) class BIFWAppWeb
	local oFile, cFileError, cMsg
	local lCreate := .f.
	
	default acTitle := ::getAppFullName()

	if valType(acaMsg) != "A"
		acaMsg := { acaMsg }
	endif

	if valType(acLogFile) == "C"
		cFileError := acLogfile
	else	
   	lCreate := .t.
		cFileError := dwMakeName('WI') + ".log"
	endif
	
	oFile := BIFWFileIO():BIFWFileIO(cFileError)
	if !lCreate .and. oFile:Exists()
		oFile:Append()
	else
		oFile:Create()
    ::Log(acTitle + "<@>" + cFileError)
		oFile:WriteLN(acTitle)
	endif
	aEval(acaMsg, { |x| oFile:WriteLN(dwStr(x)) })
	oFile:Close()
	
return cFileError

/*
--------------------------------------------------------------------------------------
Método responsável por finalizar o objeto aplicação
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
method finalize() class BIFWAppWeb

return

/*
--------------------------------------------------------------------------------------
Propriedade logHttpReq
--------------------------------------------------------------------------------------
*/
method setlogHttpReq(alValue) class BIFWAppWeb

  ::FLogHttpReq := alValue
  
return

method getlogHttpReq() class BIFWAppWeb
  
return ::FLogHttpReq

/*
--------------------------------------------------------------------------------------
Propriedade logAction
--------------------------------------------------------------------------------------
*/
method setLogAction(alValue) class BIFWAppWeb
                  
	::FLogAction := alValue

return

method getLogAction(alValue) class BIFWAppWeb
                
return ::FLogAction

/*
--------------------------------------------------------------------------------------
Atualiza a build da aplicação instalada
--------------------------------------------------------------------------------------
*/
method updateBuild() class BIFWAppWeb

  // implementar onde gravar a build (no DW é gravada em uma tabela) 
return 

/*
--------------------------------------------------------------------------------------
Propriedade build
--------------------------------------------------------------------------------------
*/
method getBuild() class BIFWAppWeb

return WI_BUILD

/*
--------------------------------------------------------------------------------------
Propriedade appFullName
--------------------------------------------------------------------------------------
*/
method getAppFullName() class BIFWAppWeb

return WI_FULL_NAME

/*
--------------------------------------------------------------------------------------
Propriedade buildSite
--------------------------------------------------------------------------------------
*/
method buildSite() class BIFWAppWeb

	if valType(::fcBuildSite) == "U"
    // TODO: implementar onde ler a build (no DW é gravada em arquivo (build.dw) no site ) 
		::fcBuildSite := ::getBuild()
  endif

return ::fcBuildSite

/*
--------------------------------------------------------------------------------------
Registra o help
--------------------------------------------------------------------------------------
*/
method regHelp() class BIFWAppWeb
  //TODO: implementar o registro e tratamento de help
return

/*
--------------------------------------------------------------------------------------
Recupera informações sobre rota
--------------------------------------------------------------------------------------
*/
method getRoute(acRoute, alComplete) class BIFWAppWeb
  local xRet
  
  paramtype 0 var acRoute as character
  paramtype 1 var alComplete as logical optional default .f.
  
  if alComplete
    xRet := ::faRouteList[ascan(::faRouteList, {|x| acRoute == x[2] })]
  else  
    xRet := ::faRouteList[ascan(::faRouteList, {|x| acRoute == x[2] }), 2]
  endif
  
return xRet

/*
--------------------------------------------------------------------------------------
Recupera informações sobre rota com base no nome
--------------------------------------------------------------------------------------
*/
method getRouteByName(acRoute) class BIFWAppWeb

  paramtype 0 var acRoute as character

return ::faRouteList[ascan(::faRouteList, {|x| acRoute == x[1] }), 2]

/*
--------------------------------------------------------------------------------------
Registra a lista de rotas
--------------------------------------------------------------------------------------
*/
method regRoutes() class BIFWAppWeb
  local lSecRoute := ::isSecRoute()
  local cRand1 := int2Hex(randomize(0, 255), 2)
  local cRand2 := int2Hex(randomize(0, 255), 2)

	::faRouteList := {}

                     /*   id interno     id seguro   controller     command       authenticate*/ 
	aAdd(::faRouteList, { "login"        , nil       , "seclogin"   , "login"      , .F. })
	aAdd(::faRouteList, { "postForm"     , nil       , ""           , "postForm"   , .F. })
	aAdd(::faRouteList, { "main"         , nil       , "dshMain"    , "dshMain"    , .T. })
	aAdd(::faRouteList, { "sec_caduser"  , nil       , "secuser"    , "grid"       , .T. })
	aAdd(::faRouteList, { "sec_smtp"     , nil       , "secsmtp"    , "form"       , .T. })	
	aAdd(::faRouteList, { "teste"        , nil       , "teste"      , "show"       , .F. })
  
 	aEval(::faRouteList, { |x,i| ::faRouteList[i, 2] := iif(lSecRoute, md5(cRand1+x[1]+cRand2), x[1])})

return
  
function dshRoutes()
  local aAux := {}
  

return aAux
  
/*
--------------------------------------------------------------------------------------
Registra a lista de rotas
--------------------------------------------------------------------------------------
*/
method getRoutes() class BIFWAppWeb

return ::faRouteList
                   
/*
--------------------------------------------------------------------------------------
Registra a lista de ações 
--------------------------------------------------------------------------------------
*/
method regActions() class BIFWAppWeb

	::faActionList := {}

	aAdd(::faActionList, { AC_START_WI           , "" , "h_wiStart()"         , "", STR0015 })	//"Inicializa web"
	aAdd(::faActionList, { AC_ROUTE_WI           , "" , "h_wiProcRoute()"     , "", STR0016 })	//"Processa uma rota" 
	aAdd(::faActionList, { AC_LOGOUT             , "" , "h_wiLogout()"        , "", STR0017 })	//"Finaliza sessão" 
	aAdd(::faActionList, { AC_TIMEOUT            , "" , "h_wiTimeout()"       , "", STR0018 })	//"Aviso de fim de sessão" 

/*
	aAdd(::faActionList, { AC_HELP               , "" , "h_wiHelp()"          , "", "Ajuda sobre Web Interface" })
	aAdd(::faActionList, { AC_EXEC_UPLOAD        , "" , "h_wiUpload()"        , "", "Efetua o 'upload' de arquivos" })
	aAdd(::faActionList, { AC_EXEC_FUNC_ADV      , "" , "h_wiExecAdv()"       , "", "Executa funções Adv/PL" })

 	// as ações abaixo possuem tratamento especifico em SigaWIConnect()
	aAdd(::faActionList, { AC_EXEC_DOWNLOAD      , "", "", "", "" })		
	aAdd(::faActionList, { AC_EXEC_DOWNLOAD_INLINE, "", "", "", "" })		
*/
return
	
/*
--------------------------------------------------------------------------------------
Valida uma ação
--------------------------------------------------------------------------------------
*/
method validAction(acAction) class BIFWAppWeb
	local nPos := ascan(::faActionList, { |x| x[1] == acAction})

	if nPos <> 0 .and. ::getLogAction()
		::logUsrAction(nPos)
	endif
	
return nPos <> 0

/*
--------------------------------------------------------------------------------------
Log um ação por usuário
--------------------------------------------------------------------------------------
*/
method logUsrAction(anActionPos) class BIFWAppWeb
  
// layout de aaAction
// { 1actionCode, 2beforeAction, 3executeAction, 4afterAction, 5descricao })		
	if !empty(::faActionList[anActionPos, 5])  
	  ::log(::faActionList[anActionPos, 5])
	endif

return

/*
--------------------------------------------------------------------------------------
Recupera a definição de uma ação com base no seu ID
--------------------------------------------------------------------------------------
*/
method getAction(anActionPos) class BIFWAppWeb

return ::faActionList[anActionPos]
               
/*
--------------------------------------------------------------------------------------
Recupera a descrição de uma ação
--------------------------------------------------------------------------------------
*/
method getActDesc(acAction) class BIFWAppWeb

return ::getAction(ascan(::faActionList, { |x| x[1]==acAction}))[5]

/*
--------------------------------------------------------------------------------------
Executa uma ação
--------------------------------------------------------------------------------------
*/
method execAction(acAction, anMoment, aBuffer) class BIFWAppWeb
	local nActionID := ascan(::faActionList, { |x| x[1]==acAction})
	local cAction, xResult := nil
	
	if !empty(::faActionList[nActionID, anMoment])
		cAction := ::faActionList[nActionID, anMoment]

		if anMoment == EXEC_ACTION
			::buildBeginBody(aBuffer)
		endif
		
		xResult := &(cAction)
		if valType(xResult) == "C" .and. len(xResult)>2
			aAdd(aBuffer, xResult)
		endif
		
		if anMoment == EXEC_ACTION
			::buildEndBody(aBuffer)
		endif
	endif
	
return

method buildInterJs() class BIFWAppWeb
	local aInter := {}

	aadd(aInter,'<script>')
	aadd(aInter,'var STR0001 = "' + STR0001 + '";')	//"Aleatório"
	aadd(aInter,'var STR0002 = "' + STR0002 + '";')	//"Desvanecer"
	aadd(aInter,'var STR0003 = "' + STR0003 + '";')	//"Persiana Vertical"
	aadd(aInter,'var STR0004 = "' + STR0004 + '";')	//"Persiana Horizontal"
	aadd(aInter,'var STR0005 = "' + STR0005 + '";')	//"Corte Vertical"
	aadd(aInter,'var STR0006 = "' + STR0006 + '";')	//"Corte Horizontal"
	aadd(aInter,'var STR0007 = "' + STR0007 + '";')	//"Dobrar"
	aadd(aInter,'var STR0008 = "' + STR0008 + '";')	//"Vaporizar"
	aadd(aInter,'var STR0009 = "' + STR0009 + '";') //"segundos"
	aadd(aInter,'var STR0010 = "' + STR0010 + '";') //"minuto"
	aadd(aInter,'var STR0011 = "' + STR0011 + '";') //"minutos"
	aadd(aInter,'var STR0012 = "' + STR0012 + '";') //"hora"
	aadd(aInter,'var STR0013 = "' + STR0013 + '";') //"horas"
	aadd(aInter,'var STR0014 = "' + STR0014 + '";') //"O servidor enviou uma página em branco"
	aadd(aInter,'var STR0019 = "' + STR0019 + '";') //"Iniciar Apresentação"
	aadd(aInter,'var STR0020 = "' + STR0020 + '";') //"Fechar"
	aadd(aInter,'var STR0021 = "' + STR0021 + '";') //"Transição"
	aadd(aInter,'</script>')

return aInter



/*
--------------------------------------------------------------------------------------
Prepara cabeçalho da página
Arg: aaBuffer -> array, buffer de armazenamento
Ret: 
--------------------------------------------------------------------------------------
*/
method buildHeader(aBuffer) class BIFWAppWeb
	local nInd


	aAdd(aBuffer, "<!DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//"+IDIOMA+"'>")
	aAdd(aBuffer, "<meta http-equiv='X-UA-Compatible' content='IE=8' />")

	aAdd(aBuffer, "<html>")
	aAdd(aBuffer, "<head>")

	aAdd(aBuffer, "<link rel='icon' href="+::urlImage('favico.ico')+"/>")
	aAdd(aBuffer, "<link rel='shortcut icon' href="+::urlImage('favico.ico')+"/>")
	
	aAdd(aBuffer, "<meta http-equiv='content-type' content='text/html; charset=ISO-8859-1'>")
	aAdd(aBuffer, "<meta name='author' content='"+::getAuthor()+"'>")
	aAdd(aBuffer, "<meta name='Generator' content='"+::getAppFullName()+"'>")
	aAdd(aBuffer, "<meta name='Content-Script-Type' content='application/x-javascript'>")
	aAdd(aBuffer, "<meta http-equiv='Cache-control' content='no-cache'>")
	aAdd(aBuffer, "<meta http-equiv='Expires' content='-1'>")
	aAdd(aBuffer, "<meta name='Robots' content='none,noarchive'>") //noindex,nofollow = none

	aAdd(aBuffer, "<title>" + ::getTitle() + "</title>")

	// Disable IE6 image toolbar
	//if isInternetExplorer()
	//	aAdd(aBuffer, "<meta http-equiv='imagetoolbar' content='no'>")
	//endif

	aAdd(aBuffer, "<!-- aph/apl: " + ::faActionList[ascan(::faActionList, { |x| x[1]==HttpGet->action}), EXEC_ACTION] +"-->" )
	aEval(::getCSS(), { |x| aAdd(aBuffer, wiTagCssExt(x[1], x[2])) })
	aEval(::buildInterJs(), { |x| aAdd(aBuffer, x) })

	aEval(::getLibJS(), { |x| aAdd(aBuffer, wiTagJSLib(x[1], x[2])) })
	
	if !isNull(HttpSession->JSLib)
		for nInd := 1 to len(HttpSession->JSLib)
			aAdd(aBuffer, tagJSLib(HttpSession->JSLib[nInd]))
		next
	endif

	aAdd(aBuffer, "<script>")
  #IFDEF SPANISH
	  aAdd(aBuffer, "$.datepicker.setDefaults($.datepicker.regional['es']);" )
  #ELSE
	  #IFDEF ENGLISH
      // default language, não precisa de i18n
		#ELSE
      aAdd(aBuffer, "$.datepicker.setDefaults($.datepicker.regional['pt-BR']);" )
		#ENDIF
	#ENDIF
	aAdd(aBuffer, "</script>")
	aAdd(aBuffer, "</head>")

	aAdd(aBuffer, "<body class='"+ ::getTheme() + "'>")
	aAdd(aBuffer, "<!-- buildBody begin -->")

return

//####TODO - documentar headers de métodos
method showHeader(acAction) class BIFWAppWeb
	local aActions := { AC_START_WI }

return ascan(aActions, { |x| x == acAction}) <> 0

method showFooter(acAction) class BIFWAppWeb
	local aActions := {  AC_START_WI }

return ascan(aActions, { |x| x == acAction}) <> 0
                           
method buildBeginBody(aBuffer) class BIFWAppWeb

return

method buildEndBody(aBuffer) class BIFWAppWeb

return

method buildFooter(aBuffer) class BIFWAppWeb

	aAdd(aBuffer, "<!-- buildBody end -->")
	aAdd(aBuffer, '<!-- buildFooter begin -->')
/*
		aAdd(aBuffer, '<div id="page_footer" class="page_footer">')
		aAdd(aBuffer, '<table summary="" width="100%" border="0" cellpadding="0" cellspacing="0">')
		aAdd(aBuffer, '<col width="33%">')
		aAdd(aBuffer, '<col width="33%">')
		aAdd(aBuffer, '<col width="34%">')
		aAdd(aBuffer, '<tbody>')
		aAdd(aBuffer, '<tr>')
		aAdd(aBuffer, '<td id=footer_esq width="26%" height="24">&nbsp;</td>')
		aAdd(aBuffer, '<td id=footer_meio width="48%" align="center">')
		aAdd(aBuffer, link2Totvs()) //colocar como método
		aAdd(aBuffer, '</td>')
		aAdd(aBuffer, '<td  id=footer_dir width="26%" align="right">')
		aAdd(aBuffer, ::getTitle())
		aAdd(aBuffer, "&nbsp;&nbsp;")
		aAdd(aBuffer, "</td>")
		aAdd(aBuffer, "</tr>")
		aAdd(aBuffer, "</tbody>")
		aAdd(aBuffer, "</table>")
		aAdd(aBuffer, "</div>")
*/
		aAdd(aBuffer, '<!-- buildFooter end -->')

	aAdd(aBuffer, "</body>")
	aAdd(aBuffer, "</html>")

return

/*
--------------------------------------------------------------------------------------
Seta o estado do JOB para cancel.
--------------------------------------------------------------------------------------
*/
method cancel() class BIFWAppWeb
 
  ::fnState := APP_STATE_STOPING
  
return

/*
--------------------------------------------------------------------------------------
Seta o estado do JOB para running.
--------------------------------------------------------------------------------------
*/
method running() class BIFWAppWeb
 
  ::fnState := APP_STATE_RUNNING
  
return

/*
--------------------------------------------------------------------------------------
Testa o estado do job
--------------------------------------------------------------------------------------
*/
method isStoped() class BIFWAppWeb
 
return !(::fnState == APP_STATE_RUNNING)

method isRunning() class BIFWAppWeb
 
return ::fnState == APP_STATE_RUNNING

method isCancel() class BIFWAppWeb
 
return ::fnState == APP_STATE_CANCEL

/*
--------------------------------------------------------------------------------------
Retorna o autor
--------------------------------------------------------------------------------------
*/
method getAuthor() class BIFWAppWeb

return "TOTVS S.A. - IP - Business Intelligence/Frame Work"

/*
--------------------------------------------------------------------------------------
Retorna uma lista com informações sobre a configuração do produto
--------------------------------------------------------------------------------------
*/
method getConfigInfo() class BIFWAppWeb
  local aInfo := {}

	// informaçoes gerais
	aAdd(aInfo, { "Informações gerais", } )
	aAdd(aInfo, { "Produto", ::getTitle() } )
	
	// verifica se esta em modo debug
//	aAdd(aInfo, { " "+STR0088+" [Debug]", iif(DWIsDebug(), "", STR0090 + " ") + STR0091}) //###"Modo informativo"###"Não###"Habilitado"
	
	aAdd(aInfo, { " "+"Log de requisições HTTP"+" [LogHttpReq]"   , iif(::getLogHttpReq(), "", "Não" + " ") + "Habilitado"} )
	aAdd(aInfo, { " "+"Log de açoes"           +" [LogActions]"   , iif(::getLogAction() , "", "Não" + " ") + "Habilitado"} )
	aAdd(aInfo, { " "+"Geração de rota segura" +" [SecurityRoute]", iif(::isSecRoute()   , "", "Não" + " ") + "Habilitado"} )
	
	// Apresenta headers
//	aAdd(aInfo, { " "+STR0093+" [ShowHeaders]", iif(DWShowHeaders(), "", STR0090 + " ") + STR0141} ) //###"Cabeçalhos HTTP"###"Apresentar"

	// build
	aAdd(aInfo, { "Versão", "" } ) 
	aAdd(aInfo, { "  " + getClassName(self), ::getBuild() })
	aAdd(aInfo, { "  Site"  , ::buildSite() })
	aAdd(aInfo, { "  Protheus", getBuild() })
	
	aEval(aInfo, { |x,i| aInfo[i] := { dwStr(x[1]), dwStr(x[2]) }})
	aEval(aInfo, { |x,i| aInfo[i] := iif(empty(x[2]), x[1], dwConcat(padr(x[1], 40, "."), " : ", x[2])) })
  
return aInfo

/*
--------------------------------------------------------------------------------------
Propriedade Title
--------------------------------------------------------------------------------------
*/
method getTitle() class BIFWAppWeb

return "Microsiga Web PROTHEUS"

/*
--------------------------------------------------------------------------------------
Gera a url de uma imagem, verificando a estrutura de temas
Args: acImageFile - nome do arquivo de imagem
--------------------------------------------------------------------------------------
*/                    
method urlImage(acImageFile, alFullPath) class BIFWAppWeb

return ::urlFile(acImageFile, alFullPath)

/*
--------------------------------------------------------------------------------------
Gera a url de arquivos em geral, verificando a estrutura de temas
Args: acFilename - nome do arquivo 
      acTheme - nome do tema
      acSubTheme - nome do sub-tema                                            
      alFullPath - retorna a url completa
--------------------------------------------------------------------------------------
*/                    
method urlFile(acFileName, alFullPath) class BIFWAppWeb
	local cRet := acFileName
	local cRootPath := GetPvProfString(getEnvServer(), "RootPath", "", GetADV97())
	local cPatchWeb := GetPvProfString(::webHost(), "Path", "", GetADV97())
  
	default alFullPath := .f.
	
	if !(right(cRootPath, 1) $ "/\")
		cRootPath += "/"
	endif
			
	cPatchWeb := substr(cPatchWeb, len(cRootPath))
  if file(cPatchWeb + "/js/"+cRet)
	  cRet := "js/" + cRet
	elseif file(cPatchWeb + "/custom/" + cRet)
	  cRet := "custom/" + cRet
	elseif file(cPatchWeb + "/themes/" + cRet)
	  cRet := "themes/" + cRet
	elseif file(cPatchWeb + "/css/" + cRet)
	  cRet := "css/" + cRet
	elseif !file(cPatchWeb + "/" + cRet)
	  cRet := ""	
	endif

	if !empty(cRet) .and. alFullPath
		cRet := "http://"+ ::webHost() + "/" + cRet
	endif   
	
return cRet			

/*
--------------------------------------------------------------------------------------
Obtem o nome do webHost utilizado
--------------------------------------------------------------------------------------
*/
method webHost() class BIFWAppWeb
	local cAux, aAux, nPos
	local cRet := ::FWebHost
                    
  if isNull(::FWebHost)
  	if valType(HttpHeadin->AHeaders) == "A" .and. len(HttpHeadin->AHeaders) > 0
	  	cAux := substr(HttpHeadin->AHeaders[1], at("/", HttpHeadin->AHeaders[1]))
    	aAux := dwToken(cAux, "/", .f.)
	  	nPos := 0
	
  		for nPos := 1 to len(aAux)
	  		if ".apw" $ aAux[nPos] .or. "HTTP" == allTrim(aAux[nPos])
      		exit
      	endif  
    	next
    	aSize(aAux, nPos-1)
      cRet := HttpHeadin->Host + bifwConcatWSep("/", aAux)
      ::FWebHost := cRet
  	endif
	endif

return cRet                                     

/*
--------------------------------------------------------------------------------------
Propriedade Theme
--------------------------------------------------------------------------------------
*/
method setTheme(acValue) class BIFWAppWeb

  _Super:setTheme(acValue)
  HttpSession->WI_THEME := acValue
    
return 

/*
--------------------------------------------------------------------------------------
Lista de biblioteca JS default
--------------------------------------------------------------------------------------
*/              
static _aLibJS
method getLibJS() class BIFWAppWeb
  local cJSFile, aFiles, nInd, nLen
    
  if isNull(_aLibJS) 
    _aLibJS := {}      
               
    aAdd(_aLibJS, { "./js/jquery/jquery.js"				, "" })
    aAdd(_aLibJS, { "./js/jquery/jquery.layout.js"		, "" })
    aAdd(_aLibJS, { "./js/jquery/jquery.treeview.js"	, "" })
    
    aAdd(_aLibJS, { "./js/jquery/ui/ui.core.js"			, "" })
    
    aAdd(_aLibJS, { "./js/jquery/ui/ui.datepicker.js"					, "" })
    
    #IFDEF SPANISH
    	aAdd(_aLibJS, { "./js/jquery/ui/jquery.ui.datepicker-es.js"	, "" })
	 #ELSE
		#IFDEF ENGLISH
			// default language, não precisa de i18n
		#ELSE
			aAdd(_aLibJS, { "./js/jquery/ui/jquery.ui.datepicker-pt-BR.js", "" })
		#ENDIF
	#ENDIF
    
    aAdd(_aLibJS, { "./js/jquery/ui/ui.draggable.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/ui.droppable.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/ui.resizable.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/ui.dialog.js"		, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/ui.sortable.js"	, "" })
    
    aAdd(_aLibJS, { "./js/jquery/ui/effects.core.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.drop.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.fold.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.slide.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.scale.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.blind.js"	, "" })
    aAdd(_aLibJS, { "./js/jquery/ui/effects.clip.js"	, "" })
    
    aAdd(_aLibJS, { "./js/EJSChart/EJSChart.js"			, "" })
    aAdd(_aLibJS, { "./js/EJSChart/EJSChart_Gauges.js"	, "" })
    aAdd(_aLibJS, { "./js/EJSChart/EJSChart_Stock.js"	, "" })
    
    aAdd(_aLibJS, { "./js/Flexigrid/flexigrid.js"		, "" })
    
    aAdd(_aLibJS, { "./js/totvsCom.js"					, "" })
    aAdd(_aLibJS, { "./js/dashboardLib.js"				, "" })
	
    aFiles := { }
    nLen := len(aFiles)
    
    for nInd := 1 to nLen
      cJSFile := aFiles[nInd]
      cJSFile := ::urlFile(cJSFile)
      if empty(cJSFile)
	      conout("**** WARNING: Requested file not found")
        conout("     Filename: " + cRet + " searched in [ /js, /custom, /themes, /css, / ]")
      else
        aAdd(_aLibJS, { "./" + cJSFile, "" })
      endif
    next
        
  endif
  
return _aLibJS

/*
--------------------------------------------------------------------------------------
Propriedade Theme
--------------------------------------------------------------------------------------
*/
method getTheme() class BIFWAppWeb

return iif(isNull(HttpSession->WI_THEME), ::FTheme, HttpSession->WI_THEME)

/*
--------------------------------------------------------------------------------------
Lista de CSS
--------------------------------------------------------------------------------------
*/              
static _aCSS       

method getCSS() class BIFWAppWeb
  local aFiles, nLenFiles, nInd, lOk, cTheme 

  if isNull(_aCSS) 
    _aCSS := {}
    
    cTheme := ::getTheme()

    aAdd(_aCSS, { "./css/reset.css"					, .f. })
    aAdd(_aCSS, { "./css/main.css"					, .f. })
    aAdd(_aCSS, { "./css/layout.css"				, .f. })
    aAdd(_aCSS, { "./css/decor.css"					, .f. })
    aAdd(_aCSS, { "./css/ids.css"					, .f. })
    aAdd(_aCSS, { "./css/decor_jquery_ui.css"		, .f. })
    
    
    aAdd(_aCSS, { "./css/EJSChart/EJSChart.css"		, .f. })
    aAdd(_aCSS, { "./css/Flexigrid/flexigrid.css"	, .f. })
    
    aFiles := {}
    nLenFiles := len(aFiles)
    
    for nInd := 1 to nLenFiles
      lOk := .f.
      cCSSFile := aFiles[nInd]
      cCSSFile := ::urlFile(cCSSFile)
      if !empty(cCSSFile)
        aAdd(_aCSS, { "./" + cCSSFile, .f. })
        lOk := .t.
      endif
      
      cCSSFile := aFiles[nInd]
      cCSSFile := ::urlFile(cTheme + "/" + cCSSFile)
      if !empty(cCSSFile)
        aAdd(_aCSS, { "./" + cCSSFile, .f. })
        lOk := .t.
      endif
      
      if !lOk
	      conout("**** WARNING: Requested file not found")
        conout("     Filename: " + aFiles[nInd] + " searched in [ /custom, /themes/" + cTheme + ", /themes, /css, / ]")
      endif
    next
  endif
  
return _aCSS

/*
--------------------------------------------------------------------------------------
Envia dados para o cliente
Arg: axValue -> expressão, dado a ser enviado ao cliente. 
Ret: 

  A expressão <axValue> será convertida para string e será enviada para o cliente.
  Caso não seja possivel o seu envio o mesmo será armazenado para posterior envio.
--------------------------------------------------------------------------------------
*/                                 
method send(axValue) class BIFWAppWeb
  local cAux := wiStr(axValue)

  cAux := httpSend(cAux)

  if !empty(cAux)
    aAdd(::faBuffer, cAux)
  endif
  
return

/*
--------------------------------------------------------------------------------------
Monta a mensagem de erro conforme os código passados
Arg: acErro -> string, bloco com o formato "TEESS Complemento". 
					Onde: T - prefixo
					      EE - código em hexa do erro
					    	SS - código em hexa da solução
							Complemento - Texto de complementação
     alHtml -> lógico, indica se o bloco deve ser HTML
Ret: cRet -> string, mensagem montada
--------------------------------------------------------------------------------------
*/                                 
method mountError(alAviso) class BIFWAppWeb
	local cRet := "", aErro := {}, aSol  := {}, nErro, nSol, cComp
	local lFatal := .f., oError := ::getError()
	local cError := allTrim(substr(oError:Description, 2, 4))
	default alHtml := .f. 
  	
	initListError(aErro, aSol)
	if !empty(cError)
		nErro := dwHex2Int(left(cError, 2))  
		nSol := dwHex2Int(right(cError, 2))

		if left(aErro[nErro],1) == "#"
			lFatal := .t.
			aErro[nErro] := substr(aErro[nErro],2)
		endif
		if nErro != 0
			alAviso := left(aErro[nErro],6) == "AVISO:"
			cRet += "Erro (" + left(cError, 2) + "-" + right(cError, 2) + ") "
			cRet += aErro[nErro] + CRLF
			if substr(cError, 6) != ""
				cRet += " " + substr(cError, 6) + CRLF
			endif
			if nSol != 0
				cRet += "Solução: " + aSol[nSol] + CRLF
			endif
			cComp := alltrim(substr(oError:Description, 6))
			if !empty(cComp)
			  cRet += "Complemento: " + cComp
			endif
		endif		                       
	endif		                       

return iif (lFatal, "#", "") + cRet 

/*
--------------------------------------------------------------------------------------
Propriedade ErrorBlock
--------------------------------------------------------------------------------------
*/                                 
method getErrorBlock() class BIFWAppWeb

return { |oE| _webError(oE) }

/*
--------------------------------------------------------------------------------------
Metodo isSecRoute
--------------------------------------------------------------------------------------
*/                                 
method isSecRoute() class BIFWAppWeb

return ::FSecRoute
      
/*
--------------------------------------------------------------------------------------
Metodo getJobName
--------------------------------------------------------------------------------------
*/                                 
method getJobName() class BIFWAppWeb
	local cJobName := getWebJob()

	while right(cJobName,1) == "_"
		cJobName := substr(cJobName, 1, rat("_", cJobName)-1)
	enddo
	
return cJobName



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTop
Retorna propriedade Top default

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getTop() class BIFWAppWeb     
return 0


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getHeight
Retorna propriedade Height default

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getHeight() class BIFWAppWeb

return iif(isNull(HttpSession->_WHeight), 600, HttpSession->_WHeight)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWidth
Retorna propriedade Width default

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getWidth() class BIFWAppWeb

return iif(isNull(HttpSession->_WWidth), 800, HttpSession->_WWidth)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getLeft
Retorna propriedade Left da janela principal

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getLeft() class BIFWAppWeb
return 0

/*
--------------------------------------------------------------------------------------
Inicializa a lista de erros e soluções
Arg: paErro, array -> lista de erros
     paSol, array -> lista de soluções
Ret: 
--------------------------------------------------------------------------------------
*/                    
static function initListError(paErro, paSol)
  //# indica erro fatal
	aAdd(paErro, "#Sessão expirada")  //WI_ERR_001
	aAdd(paErro, "#Ação desconhecida")  //WI_ERR_002
	aAdd(paErro, "#Serviço webJob não inicializado")  //WI_ERR_003
	
	aAdd(paSol , "Efetue login novamente para reestabelecer conexão") //WI_SOL_001
	aAdd(paSol , "Entre em contato com o administrador do site e comunique esta ocorrência")   //WI_SOL_002

return

/*
--------------------------------------------------------------------------------------
Rotina de tratamento de erros
Arg: oE -> objeto, descrição do erro gerado 
Ret: 
--------------------------------------------------------------------------------------
*/
static __lastError

static function _webError(oE)
	local lAviso := .f., cTipoErro := "Error ", cMsg := ""
	local nPilha := 2
	local oWebApp := biGetApp()
	local lAviso2 := .f.

  __lastError	:= oE
  
  if valType(oWebApp) == "O"
	  oWebApp:clearError()
  	oWebApp:setError(oE)
	endif
		
	if oE:gencode > 0
		if oE:gencode == 34 // Data width error
			lAviso := .t.
			cTipoErro := "Warning "
			cMsg := str(oE:gencode,4,0) + " - " + oE:Description
		elseif oE:gencode == 60 // Erro levantado pelo aplicativo
			lAviso := .t.
			lAviso2:= .t.
		  if valType(oWebApp) == "O"
				cMsg := oWebApp:mountError(@lAviso2, .f.)
			else
				cMsg := str(oE:gencode,4,0) + " - " + oE:Description
			endif
			if left(cMsg, 1) == "#" //erro fatal
				cMsg := substr(cMsg, 2)
				oE:subCode := 0
			else
				oE:subCode := 100
			endif
			oE:Description := cMsg
		else
			cMsg := str(oE:gencode,4,0) + " - " + oE:Description
		endif
		
		if !lAviso
			CloseDB(.t.)
		endif
		
		if !lAviso2 .or. DWIsDebug()
			conout(">> " + cTipoErro + " " + replicate("*",50), cMsg, "Called from ")
			while ProcName( nPilha ) <> ""
				conout("    " + ProcName(nPilha) + " line " + strZero(procLine(nPilha), 5))
				nPilha++
			end
			conout(replicate("*",61))
		endif
	  if (oE:genCode <> 33 .and. oE:gencode <> 60) .or. ;
	     valType(oWebApp) == "U" .or. ;
	     !(oWebApp:instanceOf("BIFWAppWeb"))
			break
		endif
	else
		oE:Description := cMsg
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} reload
Recarrega o formulario

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method reload() class BIFWAppWeb
  wiHttpSend('document.location.reload(true);')
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class BIFWAppWeb

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _bifwWeb()

  if .f.
    _bifwWeb()
  endif  

return

method listFiles2Arr(acPath, acFilesExts, aaFiles) class BIFWAppWeb
	
	Local cCurDir := CurDir()
	Local aFiles, aDirs, nInd
	
	Local cRootPath	:= GetPvProfString(getEnvServer(), "RootPath", "", GetADV97())
	Local cWebPath 	:= GetPvProfString(::webHost()	 , "Path"	 , "", GetADV97())
		
	default acPath := "/"
	
	cWebPath := substr(cWebPath, len(cRootPath)+1) + "/" + acPath
	
	CurDir(cWebPath)
		
	aFiles := DIRECTORY(cWebPath + "*."+acFilesExts, "F")
	For nInd := 1 to len(aFiles)
		aAdd(aaFiles, acPath+aFiles[nInd, 1])
	Next
	
	aDirs := DIRECTORY(cWebPath+"*.*", "D")
	For nInd := 1 to len(aDirs)
		If ! ( aDirs[nInd, 1] == "." .OR. aDirs[nInd, 1] == ".." ) .AND. aDirs[nInd, 5] == "D"
			::listFiles2Arr(acPath+aDirs[nInd, 1]+"/", acFilesExts, aaFiles)
		EndIf
	Next
	
	CurDir(cCurDir)
	
return
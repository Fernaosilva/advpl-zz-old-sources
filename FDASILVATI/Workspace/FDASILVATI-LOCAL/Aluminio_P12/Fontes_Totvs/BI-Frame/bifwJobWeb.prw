// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte	: bifwJobWeb - Gerencia as requisições web, além de iniciar e finalizar jobs web
// ---------+-------------------+--------------------------------------------------------
// Data		 | Autor						 | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// ---------+-------------------+--------------------------------------------------------
#include "bifwIncs.ch"
#include "bifwJobWeb.ch"

#define WI_FIRST_START      "BIFWFirstJob"    // chave de identifação de 1o job sendo iniciado
                    
// --------------------------------------------------------------------------------------
// Function   : biStart()
// Autor     : 0548-Alan Cândido
// Argumentos: 
// Retorno   :
//
// Efetua a inicialização do job, preparando ambientes, inicia a aplicação web, verificação
// da necessidade de atualizações e execução destas se necessário e outros procedimentos
// de inicialização de job web
// --------------------------------------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// ---------+-------------------+--------------------------------------------------------

function biStart()
  local oWebApp := biGetApp()
  local lFirstStart := .f. 
  local oLockCtrl
  local lNeedUpd

  hookError(oWebApp:getErrorBlock())

  set exclusive off
  set talk off
  set scoreboard off
  set date brit
  set epoch to 1960
  set century on
  set cursor off
  set deleted on
    
  oLockCtrl := BIFWFileIO():BIFWFileIO("WI" + int2Hex(val(dtos(date())), 6) + ".lck")
  if !oLockCtrl:exists()
    oLockCtrl:Create(FO_EXCLUSIVE + FO_WRITE)
  else
    while !oLockCtrl:Open(FO_EXCLUSIVE + FO_WRITE)
      sleep(500)
    enddo
  endif

  while !GlbLock() 
    sleep(500)
  enddo

  begin sequence
    lFirstStart := !(GetGlbValue(WI_FIRST_START) == "T")
    if lFirstStart
      conout(replicate("=", 70))
      conout(padc(oWebApp:getAppFullName(), 70))
      conout(padc(oWebApp:getBuild(), 70))
      conout(replicate("-", 70))
      conout(padc(STR0001, 70)) //"PRIMEIRA  CARGA"
      conout(replicate("-", 70))
      conout(padc(STR0002, 70)) //"Verificando as configurações"
      conout(replicate("-", 70))

      oWebApp:Log(oWebApp:getConfigInfo())

      lNeedUpd := .f. //TODO: Fazer o controle de BUILD empty(oWebApp:build()) .or. (oWebApp:getBuild() < oWebApp:appBuild())
      if lNeedUpd
        conout(replicate("-", 70))
        wiBeforeUpdVersion()
        conout(replicate("-", 70))
        conout(padc(STR0003, 70)) //"Processo de preparação da atualização de versão completado com sucesso"
      
        conout(replicate("-", 70))
        conout(padc(STR0004, 70)) //"Verificando versão/release da aplicação"
      
        conout(replicate("-", 70))
        wiUpdVersion(oWebApp)
        conout(replicate("-", 70))
        conout(padc(STR0005, 70)) //"Processo de atualização de versão completado com sucesso"
        oWebApp:updateBuild()
      endif

      conout(replicate("-", 70))
      conout(padc(STR0006, 70)) //"Limpando area de trabalho"
      conout(replicate("-", 70))
      conout(STR0007 + biClearDBMem()) //"Espaço liberado : "
    
      PutGlbValue(WI_FIRST_START, "T")
      PutGlbValue(WI_FIRST_START, "T")
      conout(replicate("=", 70), "")
    endif

    oWebApp:log(STR0008) //"Registrando..."
    oWebApp:log(STR0009) //" . Ações"
    oWebApp:regActions()
    oWebApp:log(STR0010) //" . Rotas"
    oWebApp:regRoutes()
    oWebApp:log(STR0011) //" . Auxílio"
    oWebApp:regHelp()
    oWebApp:running()
    oWebApp:log(STR0012) //"Inicialização concluída com sucesso"
  recover
    oWebApp:cancel()
  end sequence

  if oWebApp:isStoped()
    oWebApp:log(STR0013) //"Falha na inicialização da aplicação web"
    oWebApp:log("* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *")
  endif

  hookError(nil)
  GlbUnlock()

  if valType(oLockCtrl) == "O"
    oLockCtrl:close()
  endif

return !oWebApp:isStoped()

// --------------------------------------------------------------------------------------
// Function   : biExit()
// Autor     : 0548-Alan Cândido
// Argumentos: 
// Retorno   :
//
// Efetua os procedimentos de encerramento de jobs
// --------------------------------------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// ---------+-------------------+--------------------------------------------------------
function biExit()
  local oWebApp := biGetApp()

  oWebApp:log(STR0014) //"Web Job sendo finalizado"
  oWebApp:finalize()
  
return

// --------------------------------------------------------------------------------------
// Function   : biConnect()
// Autor     : 0548-Alan Cândido
// Argumentos: 
// Retorno   :
//
// Efetua o atendimento de requisições
// --------------------------------------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// ---------+-------------------+--------------------------------------------------------
function biConnect()
  local cHtml := "", aBuffer := {}, nInd, aAux, nInitParam
  local aPostParms, cPostNameParm, cPostValueParm, cParmsValues := "", nPos
  local oWebApp, oError, nLen

    if isNull(HttpSession->_OBJ_LIST)
      biReset()
    else
      loadSession()
      biSetApp(HttpSession->WIApp)
    endif
    
    wiClrBuffer()
    oWebApp := biGetApp()
    hookError(oWebApp:getErrorBlock())
    
    if !oWebApp:isRunning()
      appRaise(WI_ERR_003, WI_SOL_002)
    endif
    
    if !isNull(HttpSession->WI_THEME)
      oWebApp:setTheme(HttpSession->WI_THEME)
    endif
    
    if !isNull(HttpGet->_w)
      HttpSession->_WHeight := val(HttpGet->_h)
      HttpSession->_WWidth := val(HttpGet->_w)
    endif

    nLen := len(HttpPost->APost)
    for nInd := 1 to nLen
      &("HttpPost->"+HttpPost->APost[nInd]) := wiURLDecode(&("HttpPost->"+HttpPost->APost[nInd]))
    next

    if oWebApp:getLogHttpReq()
      oWebApp:log(">> " + HttpHeadIn->Command + " " + HttpHeadIn->CmdParms)
      printParms({{ "HttpHeadIn", HttpHeadIn->AHeaders }})
      if HttpHeadIn->Command == "POST"
        printParms({{ "HttpPost", HttpPost->APost }})
      endif
    endif
    
    // Controle da apresentação ou não de cabeçalhos e rodapés de página
    // Obs: como a maioria das páginas não devem ter cabeçalhos e rodapés
    //      o default é não apresentar, caso queira força a apresentação
    //      deve-se incluir o parâmetro showHeader=1 (CHKBOX_ON) na URL
    //      de chamada da página.
    // A ação AC_START_WI, foge a regra, sendo sempre apresentado os cabeçalhos
    if !isNull(HttpGet->Theme)
      oWebApp:setTheme(HttpGet->Theme)
    endif
    
    begin sequence
    if !isNull(HttpPost->action)
      HttpGet->action := HttpPost->action
    endif
    if isNull(HttpGet->action) // ação default
      HttpGet->Action := AC_START_WI
    endif
    HttpSession->_LogoutRequest := (HttpGet->action == AC_LOGOUT)
    
    if isNull(httpGet->operation, "") == "loadData" //TODO: tratar usando parametro especifico
      httpCTType("application/json.json; charset=ISO-8859-1")
    else
      httpCTType("text/html; charset=ISO-8859-1")
    endif
    
    if HttpGet->action == AC_START_WI
      HttpSession->SessionStarted := .t.
      
    elseif HttpGet->action == AC_ROUTE_WI
      if isNull(HttpHeadIn->X_REQUESTED_WITH)  // certifica que é chamada AJAX
        APPRAISE FATAL "INVALID_AJAX_REQUEST" MESSAGE STR0015 //"A ação requer uma solicitação AJAX, porém não foi possivel identifica-la como tal."
      endif

    elseif HttpGet->action == AC_LOGOUT
      
    elseif !isNull(HttpHeadIn->X_REQUESTED_WITH)
      APPRAISE FATAL "INVALID_AJAX_REQUEST" MESSAGE STR0016 //"A requisção é efetuada é uma solicitação AJAX, porém a ação não a suporta."
      
      //    elseif HttpGet->action == AC_EXEC_DOWNLOAD // download de arquivos
      //      wiDownload(HttpGet->relPath, HttpGet->file, .f.)
      //      return ""
      
      //    elseif HttpGet->action == AC_EXEC_DOWNLOAD_INLINE // upload de arquivo
      //      wiDownload(HttpGet->relPath, HttpGet->file, .t.)
      //      return ""
      
      //  elseif HttpGet->action == AC_VERIFY_PROCESS     // verificação de processo
      //    wiVerifyProcess(.f., HttpGet->ipc, HttpSession->afterProcess)
      //    return ""
      
      //  elseif HttpGet->action == AC_VERIFY_PROCESS_LIST //// verificação de listas de processos
      //    wiVerifyProcess(.t., HttpGet->ipcList)
      //    return ""
    endif
    
    if valType(HttpSession->SessionStarted) == "U"
      if valType(HttpHeadIn->Referer) == "C"
        HttpGet->Action := AC_TIMEOUT
        HttpSession->_LogoutRequest := .T.
      else
        HttpGet->Action := ""
      endif
    endif
    
    if oWebApp:validAction(HttpGet->action)
      HttpSession->JSLib := {}
      HttpSession->CSSLib := {}
      
      oWebApp:execAction(HttpGet->action, BEFORE_ACTION, aBuffer)
      
      if oWebApp:showHeader(HttpGet->action)
        oWebApp:buildHeader(aBuffer)
        aEval(aBuffer, { |x| httpSend(x+CRLF) })
        aBuffer := {}
      endif
      
      oWebApp:execAction(HttpGet->action, EXEC_ACTION, aBuffer)
      aEval(aBuffer, { |x| HttpSend(x+CRLF) })
      aBuffer := {}
      
      if oWebApp:ShowFooter(HttpGet->action)
        oWebApp:buildFooter(aBuffer)
        aEval(aBuffer, { |x| HttpSend(x+CRLF) })
        aBuffer := {}
      endif
      
      oWebApp:execAction(HttpGet->action, AFTER_ACTION, aBuffer)
      aEval(aBuffer, { |x| HttpSend(x+CRLF) })
      aBuffer := {}
    else
      appRaise(WI_ERR_002, WI_ERR_002, dwStr(HttpGet->action))
    endif
    
    oWebApp:clearError()
    end sequence
    
    hookError(nil)
    oError := oWebApp:getError()
    
    if valType(oError) == "O"
      if oError:gencode == 60 .and. oError:subCode == 100
        // recupera os parâmetros do post
        aPostParms  := HttpPost->APost
        // recupera o link atual contendo os seus respectivos parâmetors
        if valtype(HttpHeadIn->Referer) == "C"
          aOldParms := DwToken(HttpHeadIn->Referer, "&")
          nInitParam := 1
        else
          aOldParms := {}
          nInitParam := 0
        endif
        // adiciona os códigos de erro para serem utilizados como flag da ocorrência deste erro
        aAdd(aOldParms, "gencode=" + DwStr(oError:gencode))
        aAdd(aOldParms, "subCode=" + DwStr(oError:subCode))
        nInitParam =+ 2
        
        // itera pelo atual link verificando possíveis alterações de parâmetros
        for nInd := nInitParam to len(aOldParms)
          // realiza o scan para verificar se no atual POST contêm mudanças de parâmetros
          cPostNameParm  := ""
          cPostValueParm   := ""
          nPos := aScan(aPostParms, { |cParamName| DwToken(aOldParms[nInd], "=")[1] == cParamName } )
          if nPos > 0
            cPostNameParm   := aPostParms[nPos]
            cPostValueParm  := &("HttpPost->" + cPostNameParm)
            aPostParms[nPos]:= NIL
          else
            aAux := DwToken(aOldParms[nInd], "=")
            cPostNameParm  := aAux[1]
            if len(aAux) == 2
              cPostValueParm   := aAux[2]
            endif
          endif
          // adiciona o parâmetro no link refeito
          cParmsValues += iif(!empty(cParmsValues), "&", "") + cPostNameParm + "=" + iif(!empty(cPostValueParm), URLEncode(DwStr(cPostValueParm)), "")
        next
        
        // verifica por outros parâmetros do POST que não estavam no link atual
        for nInd := 1 to len(aPostParms)
          cPostNameParm  := aPostParms[nInd]
          // verifica se no passo anterior o parâmetro já foi utilizado (e portanto apagado)
          if !empty(cPostNameParm)
            cPostValueParm := dwStr(&("HttpPost->" + cPostNameParm))
            cParmsValues += iif (!empty(cParmsValues), "&", "") + cPostNameParm + "=" + iif (!empty(cPostValueParm), URLEncode(cPostValueParm), "")
          endif
        next
        
        cParmsValues := aOldParms[1] + iif(!empty(cParmsValues), iif(at("?", aOldParms[1]) > 0, "&", "?") + cParmsValues, "")
        if valType(HttpHeadIn->Referer) == "C"
          aAdd(aBuffer, '<meta http-equiv="Refresh" content="0;URL=' + cParmsValues + '">')
        endif
      else
        aBuffer := {}
        aAdd(aBuffer, STR0017) //"Dados Técnicos do Erro"
        aAdd(aBuffer, STR0018 +" <b>" + str(oError:Severity,4,0) + "</b>") //"Severity
        aAdd(aBuffer, "Gencode: <b>" + str(oError:gencode,4,0) + "</b>")
        aAdd(aBuffer, "Subcode: <b>" + str(oError:subcode,4,0) + "</b>")
        aAdd(aBuffer, STR0019 + "<b>&nbsp;&nbsp;"+ oError:Description + "</b>") //"Error message:"
        aAdd(aBuffer, "Operation: <b>" + oError:Operation +"</b>")
        aAdd(aBuffer, "SubSystem: <b>" + oError:SubSystem +"</b>")
        aAdd(aBuffer, "Args: <b>" + iif(isNull(oError:Args), "&nbsp;", oError:Args)+"</b>")
        aAdd(aBuffer, "Stack:")
        aAdd(aBuffer, strTran(oError:ErrorStack, chr(10), "<br>"))
        aAdd(aBuffer, "HttpHeadIn:")
        for nInd := 1 to len(HttpHeadIn->AHeaders)
          aAdd(aBuffer, DWEncode(HttpHeadIn->AHeaders[nInd]))
        next
        aAdd(aBuffer, "HttpGet:")
        for nInd := 1 to len(HttpGet->AGets)
          aAdd(aBuffer, HttpGet->AGets[nInd]+": " + dwEncode(dwStr(&("HttpGet->"+HttpGet->AGets[nInd]))))
        next
        aAdd(aBuffer, "HttpPost:")
        for nInd := 1 to len(HttpPost->APost)
          aAdd(aBuffer, HttpPost->APost[nInd]+": " + dwEncode(dwStr(&("HttpPost->"+HttpPost->APost[nInd]))))
        next
        aAdd(aBuffer, "Environment:")
        aAdd(aBuffer, strTran(oError:ErrorEnv, chr(10), "<br>"))
        
        oWebApp:logFile(aBuffer, "Web Interface Error: " + str(oError:gencode,4,0) + ":" + str(oError:subCode,4,0) + " - " + oError:Description)
      endif
      
      cHtml := ""
      if !isNull(httpHeadIn->X_REQUESTED_WITH)
        aEval(aBuffer, { |x| cHtml += x+"<br>"})
        
        cAux := STR0020 +; //"Um erro aconteceu no processamento de sua requisição."
        "<br>" + STR0021 //"Caso ocorra novamente, contate o administrador do sistema."
        
        wiAlert(cAux, STR0022 + dtoc(date()) + STR0023 + time(), cHtml) //"Notificação de erro, ocorrido em "
      else
        aEval(aBuffer, { |x| httpSend(x + CRLF) })
      endif
    endif
    
    if oWebApp:getLogHttpReq()
      oWebApp:log("<< " + HttpHeadIn->Command + " " + HttpHeadIn->CmdParms)
    endif
                                    
    HttpSession->WIApp := biGetApp()
    HttpSession->WIApp:doFree()
    saveSession()
    delClassIntF()    

return wiWebSend()

/*
--------------------------------------------------------------------------------------
Apresenta os parametros da requisição
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
static function printParms(aaParms)
  local nInd, nInd2, cAux, cValue
  local aIgnoreList := {  }
  
  default aaParms := __DWParmList
  for nInd := 1 to len(aaParms)           
    conout(">> " + aaParms[nInd, 1])
    
    if valType(aaParms[nInd]) == "A" .and. valType(aaParms[nInd, 2]) == "A"
      for nInd2 := 1 to len(aaParms[nInd, 2])
        if "HttpHeadIn" $ aaParms[nInd, 1]
          cAux := strZero(nInd2, 3)
          cValue := aaParms[nInd, 2, nInd2]
        elseif ascan(aIgnoreList, {|x| x == aaParms[nInd, 2, nInd2]} ) == 0
          cAux := "->" + aaParms[nInd, 2, nInd2]
          cValue := &(aaParms[nInd, 1] + "->" + aaParms[nInd, 2, nInd2])
        endif
        conout("   " + cAux + "=" + cValue)
      next
    else
      cAux := aaParms[nInd, 1]
      conout("   " + cAux)
    endif
  next

  conout("")

return

/*
--------------------------------------------------------------------------------------
Serializa os objetos que estão em httpSession.
ATENÇÃO: As variaveis de sessão abaixo são reservadas. Não utilizar.
  _OBJ_LIST
  _OBJ_DEF
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
static function saveSession()
  local nInd, nLen, aAux, aObjList := {}
  local oWebApp

  if HttpSession->_LogoutRequest
    oWebApp := biGetApp()
    oWebApp:reset()
  else
    if !isNull(HttpSession->ASession)
      httpSession->_INTENAL_ID := getInternalId()
      httpSession->_IDOBJLIST := {}
      aEval(biGetGlobalObj(), { |x|  aAdd(httpSession->_IDOBJLIST, x[1]) })
      
      nLen := len(HttpSession->ASession)
      httpSession->_OBJ_LIST := {}
      for nInd := 1 to nLen
        oAux := &("httpSession->" + HttpSession->ASession[nInd])
        if !(getClassName(oAux) == "ERRORCLASS")
          aObjList := {}
          oAux:serialize(aObjList) //[1] { Nome da classe, InternalID }, [2] _OBJ_LIST [3] _OBJ_DEF
          aAdd(httpSession->_OBJ_LIST, { HttpSession->ASession[nInd], aObjList,  oAux:FInternalID})
          &("httpSession->" + HttpSession->ASession[nInd] + ":=nil")
        endif
      next
    endif
  endif

return

/*
--------------------------------------------------------------------------------------
Deserializa os objetos que estão em httpSession.
ATENÇÃO: As variaveis de sessão abaixo são reservadas. Não utilizar.
  _OBJ_LIST
  _OBJ_DEF
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
static function prepObj(aaObjList, aaProps)
  local nInd, nLen, oObj

  nLen := len(aaProps)
  for nInd := 1 to nLen       
    oObj := &(aaProps[nInd, 1]+"():_new()")
    oObj:FInternalID := aaProps[nInd, 2]
    aAdd(aaObjList, { oObj:FInternalID, oObj })
  next

return

static function seekObj(aaObjList, acTarget, alAbort)
  local oRet , nPos
  default alAbort := .t.

  nPos := ascan(aaObjList, { |x| x[1] == acTarget })
  if nPos == 0 .and. alAbort
    conout("**** " + STR0013)
    varInfo("target", acTarget)
    varInfo("object list", aaObjList)
    objeto_nao_serializado()
  endif

return aaObjList[nPos, 2]

static function seekObj2(aaTarget, aaObjList, acTarget)
  local oRet , nPos

  nPos := ascan(aaObjList, { |x| x[1] == acTarget })
  if !(nPos == 0)
    aAdd(aaTarget, { acTarget, aaObjList[nPos, 2] })
  endif

return 

static xTarget := ""
static function setObj(aaObjList, aaProps)
  local nInd, nLen, oObj, nPos, aProps
    
  oObj := seekObj(aaObjList, aaProps[2])
  nLen := len(aaProps[3])
/*
  if xTarget == aaProps[2]
  conout("", "<<<<< " + oObj:getUID() + " [" + getClassName(oObj) + "]")
  endif
*/  
  for nInd := 1 to nLen  
    if left(alltrim(aaProps[3, nInd]),2) == "//"
//      conout(aaProps[3, nInd])
    else
      bCmd := &("{|o,l| " + aaProps[3, nInd] + "}")
//    conout(aaProps[3, nInd])
      eval(bCmd, oObj, aaObjList)
    endif  
  next

return oObj

static function loadSession()
  local nInd, nLen, aObjList := {}, aAux, bCmd
  local nLen2, nInd2

  if !isNull(httpSession->_OBJ_LIST)

    if !isNull(httpSession->_INTENAL_ID)
      setInternalId(httpSession->_INTENAL_ID)
    endif  

    nLen := len(httpSession->_OBJ_LIST)
    for nInd := 1 to nLen
      aAux := httpSession->_OBJ_LIST[nInd]
      prepObj(aObjList, aAux[2])
    next

    for nInd := 1 to nLen
      aAux := httpSession->_OBJ_LIST[nInd]

      nLen2 := len(aAux[2])
      for nInd2 := 1 to nLen2
        setObj(aObjList, aAux[2, nInd2])
      next

      bCmd := &("{ |id,l| httpSession->" + aAux[1] + ":= seekObj(l, id)}")
      eval(bCmd, aAux[3], aObjList)
    next
    aEval(aObjList, { |x| x[2]:unserialize() } )
    httpSession->_OBJ_LIST := nil
  endif  
                               
  if !isNull(httpSession->_IDOBJLIST)
    aAux := biGetGlobalObj()
    aSize(aAux,0)
    aEval(httpSession->_IDOBJLIST, {|x| seekObj2(aAux, aObjList, x)})
    httpSession->_IDOBJLIST := nil
  endif
return
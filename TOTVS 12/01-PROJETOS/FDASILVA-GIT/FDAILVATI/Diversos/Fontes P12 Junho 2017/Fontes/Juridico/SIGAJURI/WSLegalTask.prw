#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} WSLegalTask
Métodos WS do Jurídico para integração com o LegalTask.   

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSRESTFUL JURFWREST DESCRIPTION "Audiencias" 

	WSDATA sigla AS STRING
	WSDATA datafu AS STRING
	WSDATA tipo AS STRING
	WSDATA page AS INTEGER
	WSDATA pageSize AS INTEGER
	WSDATA idFu AS STRING
	WSDATA start AS INTEGER
	WSDATA limit AS INTEGER

	WSMETHOD GET  DESCRIPTION        "get"  PATH "sigla/{sigla}/data/{datafu}/tipo/{tipo}"  PRODUCES APPLICATION_JSON 
	WSMETHOD POST DESCRIPTION        "post" PRODUCES APPLICATION_JSON 
	WSMETHOD PUT  DESCRIPTION        "put"  PATH "{idFu}" PRODUCES APPLICATION_JSON
	WSMETHOD PUT  UPFOTO DESCRIPTION "put"  PATH "foto/{idFu}" PRODUCES APPLICATION_JSON  

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} GET sigla, datafu, tipo
Descrição

@author SIGAJURI
@since 11/03/17
@version 1.0

@example GET -> http://127.0.0.1:9090/rest/JURFWREST/sigla/<<INSERIR SIGLA DO FOLLOW-UP>>/data/<<TIPO DE RECUPERAÇÃO DE DATA>>/tipo/<< TIPO >>
/*/
//-------------------------------------------------------------------

WSMETHOD GET PATHPARAM sigla, datafu, tipo QUERYPARAM start, limit, page, pageSize WSREST JURFWREST
Local cAlias      := GetNextAlias()
Local cQuery      := "" 
Local cQuerySelect, cQueryFrom, cQueryWhere, cQueryOrder
Local oResponse   := JsonObject():New()
Local nQtdReg     := 0
Local nLenResp    := 0
Local nLenObj     := 0
Local nIndexJSon  := 0
Local aParts      := {}
Local aPedido     := {}
Local nQtdRegIni  := 0
Local nQtdRegFim  := 0 
Local lHasNext    := .F.

DEFAULT ::start    := 0
DEFAULT ::limit    := 0
DEFAULT ::page     := 1
DEFAULT ::pageSize := 10

	// Clausula Select
	cQuerySelect := " SELECT NTA.NTA_COD," 
	cQuerySelect +=        "RD0.RD0_SIGLA,"
	cQuerySelect +=        "NTA.NTA_DTFLWP,"
	cQuerySelect +=        "NQC.NQC_DESC,"
	cQuerySelect +=        "NUQ.NUQ_NUMPRO,"
	cQuerySelect +=        "NQU.NQU_DESC ACAO,"
	cQuerySelect +=        "NQS.NQS_DESC TIPOFU,"
	cQuerySelect +=        "NQC.NQC_DESC FORO,"
	cQuerySelect +=        "NQE.NQE_DESC VARA,"
	cQuerySelect +=        "CAST(NSZ.NSZ_DETALH AS VARCHAR(4000)) DETAIL,"
	cQuerySelect +=        "NSZ.NSZ_VLPROV VPROV,"
	cQuerySelect +=        "NTA.NTA_CAJURI,"
	cQuerySelect +=        "NTA.NTA_CRESUL,"
	cQuerySelect +=        "NTA.NTA_HORA,"
	cQuerySelect +=        "NTA.NTA_DURACA,"
	cQuerySelect +=        "CAST(NTA.NTA_DESC AS VARCHAR(4000)) NTA_DESC,
	cQuerySelect +=        "NT9A.NT9_NOME AUTOR,"
	cQuerySelect +=        "NT9R.NT9_NOME REU,  "
	cQuerySelect +=        "NT9P.NT9_NOME PARTCONT "
	
	// Clausula From
	cQueryFrom   := "FROM " + RetSqlName('NTA') +" NTA "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NUQ') + " NUQ ON (NUQ.NUQ_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NUQ.NUQ_INSATU  = '1' "	
	cQueryFrom   +=              "AND NUQ.NUQ_FILIAL  = NTA_FILIAL "
	cQueryFrom   +=              "AND NUQ.D_E_L_E_T_ = ' ' ) "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NSZ') + " NSZ ON ( "
	cQueryFrom   +=                  "NSZ.NSZ_FILIAL = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NSZ.NSZ_COD  = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NSZ.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQU') + " NQU ON ( "
	cQueryFrom   +=                  "NQU.NQU_COD  = NUQ.NUQ_CTIPAC "
	cQueryFrom   +=              "AND NQU.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NTE') + " NTE ON (NTE.NTE_FILIAL = NTA_FILIAL "
	cQueryFrom   +=              "AND NTE.NTE_CFLWP  = NTA_COD "
	cQueryFrom   +=              "AND NTE.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('RD0') + " RD0 ON (RD0.RD0_FILIAL = '"+xFilial('RD0') + "' "
	cQueryFrom   +=              "AND RD0.RD0_CODIGO = NTE.NTE_CPART "
	cQueryFrom   +=              "AND RD0.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQS') + " NQS ON (NQS.NQS_COD = NTA.NTA_CTIPO "
	cQueryFrom   +=              "AND NQS.D_E_L_E_T_ = ' ') "                      
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQC') + " NQC ON (NQC.NQC_COD    = NUQ.NUQ_CLOC2N "
	cQueryFrom   +=              "AND NQC.NQC_CCOMAR = NUQ.NUQ_CCOMAR "                  
	cQueryFrom   +=              "AND NQC.D_E_L_E_T_ = ' ') "                 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQE') + " NQE ON (NQE.NQE_COD    = NUQ.NUQ_CLOC3N "
	cQueryFrom   +=              "AND NQE.NQE_CLOC2N = NUQ.NUQ_CLOC2N "                  
	cQueryFrom   +=              "AND NQE.D_E_L_E_T_ = ' ') "                 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9A ON (NT9A.NT9_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NT9A.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9A.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9A.NT9_TIPOEN = '1' "
	cQueryFrom   +=              "AND NT9A.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9R ON (NT9R.NT9_CAJURI = NTA_CAJURI "
	cQueryFrom   +=              "AND NT9R.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9R.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9R.NT9_TIPOEN = '2' "
	cQueryFrom   +=              "AND NT9R.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9P ON (NT9P.NT9_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NT9P.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9P.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9P.NT9_TIPOCL = '2' "
	cQueryFrom   +=              "AND (NT9P.NT9_TIPOEN = '1' "
	cQueryFrom   +=              "OR   NT9P.NT9_TIPOEN = '2') "
	cQueryFrom   +=              "AND NT9P.D_E_L_E_T_ = ' ')  "            
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName("NQN") + " NQN  ON (NQN.NQN_COD    = NTA.NTA_CRESUL) "
	cQueryFrom   +=              "AND (NQN.NQN_FILIAL = '"+xFilial('NQN')+"') "
	
	// Clausula Where
	cQueryWhere  :=  "WHERE RD0.RD0_SIGLA = '" + ::sigla +"' "
	cQueryWhere  += 		     "AND NQN.NQN_TIPO IN ('1','4','5') "
	
	Do Case      
      Case AllTrim(::dataFu) == '1'    
        cQueryWhere +=          "AND NTA.NTA_DTFLWP =  '" + dtos(date()) + "' " 
      Case ::dataFu == '2'
        cQueryWhere +=          "AND NTA.NTA_DTFLWP =  '" + dtos(DaySum(date(),1)) + "' "
      Case ::dataFu == '3'
        conout("Data Formatada:" +dTos(DataFormat('1')))
        cQueryWhere +=          "AND NTA.NTA_DTFLWP >= '" + dtos(DataFormat('1')) + "' "
        cQueryWhere +=          "AND NTA.NTA_DTFLWP <= '" + dtos(DataFormat('2')) + "' "    
      Case ::dataFu == '4'
      	 cQueryWhere +=         "AND NTA.NTA_DTFLWP < '" + dtos(date()) + "' "
    End Case
    
	Do Case   
		Case Val(::tipo) > 0 .AND. Val(::tipo) < 6
			cQueryWhere +=      "AND NQS.NQS_TIPO = '"+ ::tipo +"' "
	End Case
	
	cQueryOrder  :=  "ORDER BY NTA.NTA_DTFLWP, NTA.NTA_HORA "
	
	cQuery := "" + cQuerySelect + cQueryFrom + cQueryWhere + cQueryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
	oResponse['data'] := {}
	
	/*
	oResponse['cQSelect'] := cQuerySelect
	oResponse['cQFrom']   := cQueryFrom
	oResponse['cQWhere']  := cQueryWhere
	oResponse['cQOrder']  := cQueryOrder
	*/
	// Define o range para inclusão no JSON
	nQtdRegIni := ((::page-1) * ::pageSize)
	nQtdRegFim := (::page * ::pageSize)
	
	oResponse['messages'] := {}
	While (cAlias)->(!Eof()) 
		nQtdReg++
		
		// Verifica se o registro está no range da pagina
		if (nQtdReg > nQtdRegIni .AND. nQtdReg <= nQtdRegFim) 
			// Count do index para inclusão no JSON
			nIndexJSon++
			Aadd(oResponse['data'], JsonObject():New())
			
			oResponse['data'][nIndexJSon]['idFu']     := (cAlias)->NTA_COD
			oResponse['data'][nIndexJSon]['sigla']    := (cAlias)->RD0_SIGLA
			oResponse['data'][nIndexJSon]['datafu']   := SubStr((cAlias)->NTA_DTFLWP, 1,4) + "-" + SubStr((cAlias)->NTA_DTFLWP,5,2) + "-" + SubStr((cAlias)->NTA_DTFLWP,7,2)//(cAlias)->NTA_DTFLWP //STOD((cAlias)->NTA_DTFLWP)
			oResponse['data'][nIndexJSon]['tipofu']   := EncodeUTF8(AllTrim((cAlias)->TIPOFU))
			oResponse['data'][nIndexJSon]['numpro']   := AllTrim((cAlias)->NUQ_NUMPRO)
			oResponse['data'][nIndexJSon]['foro']     := Alltrim((cAlias)->FORO)
			oResponse['data'][nIndexJSon]['hora']     := SubStr(AllTrim((cAlias)->NTA_HORA), 1, 2) +":"+ SubStr(AllTrim((cAlias)->NTA_HORA), 3, 2)
			oResponse['data'][nIndexJSon]['duracao']  := AllTrim((cAlias)->NTA_DURACA)
			oResponse['data'][nIndexJSon]['desc']     := EncodeUTF8(Alltrim((cAlias)->NTA_DESC))
			oResponse['data'][nIndexJSon]['autor']    := EncodeUTF8(AllTrim((cAlias)->AUTOR))
			oResponse['data'][nIndexJSon]['reu']      := EncodeUTF8(AllTrim((cAlias)->REU))
			oResponse['data'][nIndexJSon]['vara']     := EncodeUTF8(Alltrim((cAlias)->VARA))
			oResponse['data'][nIndexJSon]['result']   := Alltrim((cAlias)->NTA_CRESUL)
			oResponse['data'][nIndexJSon]['detail']   := alltrim((cAlias)->DETAIL)
			oResponse['data'][nIndexJSon]['acao']     := AllTrim((cAlias)->ACAO)
			oResponse['data'][nIndexJSon]['prov']     := (cAlias)->VPROV
			oResponse['data'][nIndexJSon]['partcont'] := AllTrim((cAlias)->PARTCONT)
			oResponse['data'][nIndexJSon]['resp']     := {}
			oResponse['data'][nIndexJSon]['pedidos']  := {} 
			
			aPedido := getPed((cAlias)->NTA_CAJURI) //busca os pedidos/objetos que vinculados ao assunto juridico
			
			aParts  := getPar((cAlias)->NTA_COD )//busca os participantes que estão vinculados ao FUP
			
			// Loop para inclusão dos Responsáveis
			While nLenResp < len(aParts)
				nLenResp++
				Aadd(oResponse['data'][nIndexJSon]['resp'], JsonObject():New())
				aTail(oResponse['data'][nIndexJSon]['resp'])['sigla'] := alltrim(aParts[nLenResp][1]) 
				aTail(oResponse['data'][nIndexJSon]['resp'])['nome'] := alltrim(aParts[nLenResp][2])
			End
			nLenResp := 0
			
			// Loop para inclusão dos pedidos/objetos
			While nLenObj < len(aPedido) 
				nLenObj++
				Aadd(oResponse['data'][nIndexJSon]['pedidos'], JsonObject():New())
				aTail(oResponse['data'][nIndexJSon]['pedidos'])['tipo'] := alltrim(aPedido[nLenObj][1]) 
				aTail(oResponse['data'][nIndexJSon]['pedidos'])['prog'] := alltrim(aPedido[nLenObj][2])
				aTail(oResponse['data'][nIndexJSon]['pedidos'])['valor'] := aPedido[nLenObj][3]
			End
			nLenObj := 0
			
		Elseif (nQtdReg == nQtdRegFim+1)
			lHasNext := .T.
		Endif
		
		(cAlias)->(DbSkip())
	End

	oResponse['length'] := nQtdReg
	
	// Verifica se há uma proxima pagina 
	if (lHasNext)
		oResponse['hasNext'] := "true"
	else
		oResponse['hasNext'] := "false"
	endif
	
	(cAlias)->(DbCloseArea())

	::SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} PUT idFu
Altera Campos do Followup identificado pelo código

@example PUT -> http://127.0.0.1:9090/rest/JURFWREST/<<CODIGO FOLLOW-UP>>
@example Body -> {   "result": "004", "text": "",  "location": "" }
}

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD PUT PATHPARAM idFu WSREST JURFWREST
	Local oResponse := JsonObject():New()
	Local oMessage  := JsonObject():New()
	Local oRequest  := JsonObject():New()
	Local cResult   := ''
	Local cText     := ''
	Local aRet      := {}
	Local cGPS      := ""
	

	If oRequest:fromJson(::GetContent())
		varinfo('getProperties', oRequest:getProperties())
		varinfo('hasProperty(name)', oRequest:hasProperty('name'))
		
		
		cResult := oRequest['result']
		cText   := DecodeUtf8(oRequest['text'])
		cGPS := oRequest['location']
		
		aRet := JurAtuFWp(::idFu, cResult, cText, cGPS)	
		
		if cResult == '002' .And. aRet[1]
			aRet := JurGerAnd(::idFu, cText)
		Endif	
	EndIf
	
	if aRet[1]
		oMessage['code']   := 'OK'
		oMessage['type']   := 'success'
		oMessage['detail'] := aRet[2]
	Else
    	oMessage['code']   := 'TESTE'
    	oMessage['type']   := 'error'
    	oMessage['detail'] := aRet[2]
    Endif
    	
	oResponse['messages'] := {oMessage}

::SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} POST 
Descrição

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD POST WSREST JURFWREST
Local oResponse := JsonObject():New()
Local oMessage  := JsonObject():New()
Local oRequest  := JsonObject():New()

If oRequest:fromJson(::GetContent())
	varinfo('getProperties', oRequest:getProperties())
	varinfo('hasProperty', oRequest:hasProperty('name'))
EndIf

oResponse['length'] := 0
oResponse['data']   := NIL

oMessage['code']      := 'TESTE'
oMessage['type']      := 'error'
oMessage['detail']    := 'mensagem de erro'
oResponse['messages'] := {oMessage}

::SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JurAtuFWp 

Atualiza Follow-up com dados vindos do POST-REST

@param cIdFwp 
@param cResult 
@param cGPS

@return aRet

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------


Static Function JurAtuFWp(cIdFwp, cResult, cText, cGPS)
Local cMsg     := ''
Local aRet     := {.T.,''}
Local oModel   := Nil 
Local oMMaster := Nil

	DbSelectArea('NTA')
	NTA->( DbSetOrder(1) ) //NTA_FILIAL+NTA_COD

    If  Empty( cIdFwp ) .Or. Empty( cResult )  
        Conout("JurRestSyncFollowUp: Parâmetros obrigatórios faltando, favor verificar!") 
        cMsg := "JurRestSyncFollowUp: Parâmetros obrigatórios faltando, favor verificar!"
        aRet := {.F.,cMsg}
        Break
    EndIf
    
    If  !( NTA->( DbSeek(xFilial('NTA')+cIdFwp) ) ) 
        Conout("JurRestSyncFollowUp: Código não encontrado no cadastro de Follow-up! Código: "+ cIdFwp)
        cMsg := "JurRestSyncFollowUp: Código não encontrado no cadastro de Follow-up! Código: "+ cIdFwp 
        aRet := {.F.,cMsg}
        Break
    Else
    	oModel := FWLoadModel( 'JURA106' )
	    oModel:SetOperation( 4 )
	    oModel:Activate()
	        
	    oMMaster := oModel:GetModel( 'NTAMASTER' )
	    oMMaster:SetValue('NTA_CRESUL', cResult)  //Grava a mudança de Resultado
	    
	    If(!Empty(cText))
	    	oMMaster:SetValue('NTA_DESC', cText)  //Grava nova Descrição		
	    EndIf
	    
	    /*	    
	    If(!Empty(cGPS))
	    	oMMaster:SetValue('NTA_CLOG', cGPS)  //Grava a mudança de Status ( localização )		
	    EndIf
	    */
	    
    	If  !( oModel:VldData() )
	        Conout("JurRestSyncFollowUp: Problema na validação do follow-up! Codigo: " + cIdFwp) 
	        cMsg := "JurRestSyncFollowUp: Problema na validação do follow-up! Codigo: " + cIdFwp
	        aRet := {.F.,cMsg}
	        Break
	    EndIf
	
	    If  !( oModel:CommitData() )
	        Conout("JurRestSyncFollowUp:  Problema no commit do follow-up! Codigo: " + cIdFwp)
	        cMsg := "JurRestSyncFollowUp: Problema na commit do follow-up! Codigo: " + cIdFwp 
	        aRet := {.F.,cMsg}
	        Break
	    EndIf
	
	    oModel:DeActivate()
	    oModel:Destroy()

	Endif

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PUT UPFOTO 
Descrição

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD PUT UPFOTO PATHPARAM idFu WSREST JURFWREST
Local oResponse := JsonObject():New()
Local oMessage  := JsonObject():New()
Local oRequest  := JsonObject():New()
Local cArq      := ''  
Local aRet      := {.T.,''}
Local cEmpresa  := Trim(FWCodEmp())

	If oRequest:fromJson(::GetContent())
		varinfo('getProperties', oRequest:getProperties())
		varinfo('hasProperty(name)', oRequest:hasProperty('name'))
		
		cArq := oRequest['data'][1]['file']
		conout("Imagem enviada cArq: "+cArq)
		MEMOWRITE("\foto\" + cArq,Decode64(oRequest['data'][1]['content']))
		 
		_copyfile( "\foto\" + cArq, "/dirdoc/co" + cEmpresa + "/shared/" + cArq )
		
		conout("Imagem enviada!")	
	EndIf

	if JurBaseCon("",'NTA', ::idFu, cArq, "")
		oMessage['code']   := 'OK'
		oMessage['type']   := 'success'
		oMessage['detail'] := aRet[2]
    Else
    	oMessage['code']   := 'TESTE'
    	oMessage['type']   := 'error'
    	oMessage['detail'] := aRet[2]
    Endif
    	
	oResponse['messages'] := {oMessage}

::SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGerAnd
Função para gerar andamento


@param idFu - Identificação do Follow-up
@param cText - Descrição para o Andamento

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JurGerAnd(idFu, cText)
Local oMMaster := Nil
Local oModel   := Nil
Local cCajuri  := JurGetDados('NTA',1,xFilial('NTA') + idFu,  'NTA_CAJURI')
Local cTipo    := JurGetDados('NTA',1,xFilial('NTA') + idFu,  'NTA_CTIPO')
Local cAto     := JurGetDados('NQS',1,xFilial('NQS') + cTipo, 'NQS_CSUGES')
Local cMsg     := ''
Local aRet     := {.T.,''}

	oMMaster := FWLoadModel("JURA100")
	oMMaster:SetOperation( 3 )
	oMMaster:Activate()

	oModel := oMMaster:GetModel( 'NT4MASTER' )
	oModel:SetValue('NT4_CAJURI', cCajuri )  //Seta o data do andamento
	oModel:SetValue('NT4_DTANDA', Date() )   //Seta o data do andamento
	oModel:SetValue('NT4_CATO', cAto )       //Seta o ato processual
	oModel:SetValue('NT4_DESC', cText )      //Seta texto do andamento
	oModel:SetValue('NT4_DTINCL', Date() )   //Seta o data de inclusao
	oModel:SetValue('NT4_USUINC', 'Admin' )  //Seta o usuário de inclusão
	oModel:SetValue('NT4_DTALTE', Date() )   //Seta a data de alteracao
	oModel:SetValue('NT4_USUALT', 'Admin' )  //Seta o usuário de alteração	
		
    If  !( oMMaster:VldData() )
    	Conout("JurRestSyncFollowUp: Problema na validação do andamento! Erro: " + oMMaster:GetErrorMessage()[6])
	    cMsg := "JurRestSyncFollowUp: Problema na validação do andamento! Erro: " + oMMaster:GetErrorMessage()[6]
	    aRet := {.F.,cMsg}
	    Break
	EndIf
	
	If  !( oMMaster:CommitData() )
		Conout("JurRestSyncFollowUp:  Problema no commit do andamento! Codigo: " + idFu)
	    cMsg := "JurRestSyncFollowUp: Problema na commit do andamento! Codigo: " + idFu 
	    aRet := {.F.,cMsg}
	    Break
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()	
	
Return aRet	
//-------------------------------------------------------------------
/*/{Protheus.doc} DataFormat
Formata data 

@param cOption

@return dtSem

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static function DataFormat(cOption)
Local nS    := DOW(date())
Local dtSem := ''

    if cOption == '1'
        dtSem := dtIni(nS)
    Else
        dtSem := dtFim(nS)
    Endif

Return dtSem

//-------------------------------------------------------------------
/*/{Protheus.doc} dtIni
Data Inicial 

@param dSemana

@return dIni

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function dtIni(dSemana)
Local dIni := DaySub(date(), dSemana - 1)

Return dIni

//-------------------------------------------------------------------
/*/{Protheus.doc} dtFim
Data Final 

@param dSemana

@return dFim

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function dtfim(dSemana)
Local dFim := DaySum(date(), 7 - dSemana)

Return dFim

//-------------------------------------------------------------------
/*/{Protheus.doc} JurBaseCon
Cria estrutura de arquivo na base de conhecimento Protheus

@param cCodObj
@param cEntidade
@param cCodEnt
@param cDirArq
@param cDirVir

@return lRetorno 

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------


Static Function JurBaseCon(cCodObj, cEntidade, cCodEnt, cDirArq, cDirVir)
Local aArea     := GetArea()
Local aAreaNUM  := NUM->( GetArea() )    
Local aAreaACB  := ACB->( GetArea() )
Local aAreaAC9  := AC9->( GetArea() )
Local cArquivo  := ""
Local lRetorno  := .F.

    //Cria codigo de base de conhecimento        
    cCodObj  := CriaVar("ACB_CODOBJ", .T.)
        
    //Bancos de Conhecimentos
    lRetorno := Reclock("ACB", .T.)
    	ACB->ACB_FILIAL := xFilial("ACB")
        ACB->ACB_CODOBJ := cCodObj
        ACB->ACB_OBJETO := cDirArq
        ACB->ACB_DESCRI := RetArquivo(cDirArq, .F.)
    ACB->( MsUnLock() )
        
    //Relacao de Objetos x Entidades
    If lRetorno
    	lRetorno := Reclock("AC9", .T.)
    		AC9->AC9_FILIAL := xFilial("AC9")
            AC9->AC9_FILENT := xFilial(cEntidade)
            AC9->AC9_ENTIDA := cEntidade
            AC9->AC9_CODENT := xFilial(cEntidade) + cCodEnt
            AC9->AC9_CODOBJ := cCodObj
         AC9->( MsUnLock() )
    EndIf

    //Documentos Juridicos
    If lRetorno
    	lRetorno := Reclock("NUM", .T.)
    		NUM->NUM_FILIAL := xFilial("NUM")
            NUM->NUM_COD    := CriaVar("NUM_COD", .T.)
            NUM->NUM_FILENT := xFilial(cEntidade)
            NUM->NUM_ENTIDA := cEntidade
            NUM->NUM_CENTID := cCodEnt
            NUM->NUM_DOC    := cArquivo
            NUM->NUM_NUMERO := cCodObj
            NUM->NUM_DESC   := cDirVir
            NUM->NUM_EXTEN  := SubStr(cDirArq, Rat(".", cDirArq), 4)  
        NUM->( MsUnLock() )
    EndIf
        
    While __lSX8
    	If lRetorno
    		ConfirmSX8()
        Else    
            RollBackSX8()
        EndIf
    EndDo
            
    RestArea(aAreaAC9)
    RestArea(aAreaACB)
    RestArea(aAreaNUM)
    RestArea(aArea)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} RetArquivo
Cria estrutura de arquivo na base de conhecimento Protheus

@param cPatchArq
@param lExtensao

@return cArquivo

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function RetArquivo(cPatchArq, lExtensao)
Local nPos      := 0
Local cArquivo  := ""
      
Default lExtensao := .F.  //Define se sera retornada a extensao do arquivo
 
	nPos     := Rat("\", cPatchArq)
    cArquivo := SubStr(cPatchArq, nPos + 1)
      
    If !lExtensao
    	nPos     := At(".", cArquivo)
        cArquivo := SubStr(cArquivo, 1, nPos - 1)
    EndIf
       
    cArquivo := Lower(cArquivo)
       
Return cArquivo       


//-------------------------------------------------------------------
/*/{Protheus.doc} _JURFWREST


@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Function _JURFWREST

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} getPar(cFollowup)
Retorna um array com os participantes responsáveis pelo Fup

@param cFollowup

@Return	aSigla  array de participantes responsáveis pelo FUP.

@author Beatriz Gomes
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function getPar(cFollowup) 
Local aSigla := {}
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()

cSQL  := "SELECT RD0.RD0_SIGLA, RD0.RD0_NOME FROM "+ RetSqlname('NTE') +" NTE JOIN " + RetSqlname('RD0') + " RD0 ON (NTE.NTE_CPART = RD0.RD0_CODIGO) "
cSQL  += " WHERE NTE.D_E_L_E_T_ = ' ' " 
cSQL  += " AND NTE.NTE_FILIAL = '" + xFilial('NTA') + "' "
cSQL  += " AND NTE.NTE_CFLWP  = '" + cFollowup + "' " 
cSQL  += " AND RD0.D_E_L_E_T_ = ' ' " 
cSQL  += " AND RD0.RD0_FILIAL = '" + xFilial('RD0') + "' "

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)

While !(cAlias)->( EOF() )
      aAdd( aSigla, { (cAlias)->RD0_SIGLA,(cAlias)->RD0_NOME} )
      (cAlias)->( dbSkip() )
End

(cAlias)->( dbcloseArea() )

RestArea(aArea)
Return aSigla
//-------------------------------------------------------------------
/*/{Protheus.doc} getPed(cCajuri)
Retorna um array com os pedidos/objetos relacionados ao processo 


@Return	aPedido array com as informações necessárias para visualização do pedido/objeto

@author Beatriz Gomes
@since 24/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function getPed(cCajuri) 
local aPedido := {}
Local cSQL    := ''
Local aArea   := GetArea()
Local cAlias  := GetNextAlias()

cSQL  := "SELECT NSP.NSP_DESC TIPO, NQ7.NQ7_DESC PROG, ROUND(NSY.NSY_PEVLRA,2) VALOR "
cSQL  += "FROM "+ RetSqlName('NSY') + " NSY "
cSQL  += "LEFT JOIN " + RetSqlName('NSP') + " NSP ON (NSP.NSP_COD  = NSY.NSY_CPEVLR "
cSQL  +=        "AND NSP.D_E_L_E_T_ = ' ') "
cSQL  += "LEFT JOIN " + RetSqlName('NQ7') + " NQ7 ON (NQ7.NQ7_COD  = NSY.NSY_CPROG "
cSQL  +=        "AND NSP.D_E_L_E_T_ = ' ') "
cSQL  += "WHERE NSY.NSY_CAJURI = '" + cCajuri + "'  AND NSY.D_E_L_E_T_ = ' '"

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)

While !(cAlias)->( EOF() )
	aAdd( aPedido, { (cAlias)->TIPO, (cAlias)->PROG, (cAlias)->VALOR} )
	(cAlias)->( dbSkip() )
End

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return aPedido

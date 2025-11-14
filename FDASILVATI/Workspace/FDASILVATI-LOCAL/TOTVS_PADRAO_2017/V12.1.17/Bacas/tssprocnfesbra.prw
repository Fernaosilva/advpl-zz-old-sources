#INCLUDE "totvs.ch"     
#INCLUDE "WSTSS.ch" 
#INCLUDE "TSSTableStruct_Define.ch"
#include "TSSMSGLOG.ch" 
//----------------------------------------------------------------------------
/*/{Protheus.doc}  TSProc0044cancelaevento

Processa requisição do Método cancelaevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0044cancelaevento(oJSON, cError, cReq_ID)

local CANCELAEVENTORESULT		:= nil

Local aRetorno				:= {}

Default cError					:= ""
Default cReq_ID					:= ""
Default oJSON:Doc_Id			:= ""
Default oJSON:Motivo			:= ""
Default oJSON:Sincrono			:= .T.

//-- Executa a remessa do evento
aRetorno := TSSCancelaEvento( oJSON:Id_Ent, oJSON:Doc_Id, oJSON:Motivo, oJSON:Sincrono )

//-- Processamento OK
If aRetorno[1]
	CANCELAEVENTORESULT := aRetorno[3]
Else
	cError :=	WS_PROC+CRLF+;
				aRetorno[2]
Endif

return CANCELAEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0044cancelaevento

Valida Requisições do Processo TSProc0044cancelaevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0044cancelaevento(oJSON , cError)

	local CANCELAEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0044", @cError)
	endif

	If lValid .And. Empty( oJSON:DOC_ID )
		cError :=	"003 - ID do documento em branco"

		lValid := .F.
	Endif
	If lValid .And. Len( oJSON:MOTIVO ) < 15
		cError :=	"004 - Motivo de cancelamento inválido - Tamanho deve estar entre (15-250) posições"

		lValid := .F.
	Endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0045cancelafaixa

Processa requisição do Método cancelafaixa do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0045cancelafaixa(oJSON, cError, cReq_ID)

local NFEOK		:= {}
Local cAlias	:= GetNextAlias()
Local cVersao	:= ""
Local cMsgUser	:= ""

Local lUserOk	:= .T.

local cWhere	:= ""
local nCodLog  := 0
Default cError			:= ""
Default cReq_ID			:= ""
Default oJSON:Tipo_Canc := 0

if isLocalBroker()
	cWhere += " NFE.MODALIDADE = 2 "
else
	cWhere += " 1 = 1 "
endif

cWhere := "%" + cWhere + "%" 				

BeginSql Alias cAlias
	SELECT R_E_C_N_O_				
	FROM SPED050 NFE 
	WHERE 
	NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
	Rtrim(NFE.NFE_ID) >= %Exp:oJSON:IdInicial% AND
	RTRim(NFE.NFE_ID) <= %Exp:oJSON:IdFinal% AND
	%Exp:cWhere% AND
	NFE.%NOTDEL%
EndSql			

DbSelectArea(cAlias)
DbGoTop()

fwJsonDeserialize( '{"id": []}', @NFEOK )

setProcQueue("")

if ( isLocalBroker() .and. (cAlias)->( eof() ) )
    NFEOK := nil
     
else

	While !(cAlias)->(Eof()) 				
	
		dbSelectArea("SPED050")
	
		MsGoto((cAlias)->R_E_C_N_O_)		
		
		nProcRecno := SPED050->(recno())
	    
	    Begin Transaction
		
			if empty(getProcQueue())
				setProcQueue(SPED050->MODELO)
			endif
			
			If Alltrim(SPED050->TOTVSCOLAB) == "TC"
				lUserOk := tcHttpUser(oJSON:ID_ENT, SPED050->MODELO, .T. , ,@cMsgUser)			
			EndIf
			
			If !(Alltrim(SPED050->MODELO) $ "55-56-57-65") .Or. !lUserOk
				RecLock("SPED050",.F.)   
				SPED050->STATUS		:= 7
				SPED050->STATUSCANC	:= 3
				SPED050->TIPO_CANC	:= oJSON:Tipo_Canc
			 	SPED050->(MsUnLock())
			 	if lUserOk
			 		aadd(NFEOK:ID,Rtrim(SPED050->NFE_ID)+"    TOTVS SPED Services, 004 - Modelo do documento informado não corresponde a um Documento Eletrônico")
					nCodLog := LOG0025
			 	else
					aadd(NFEOK:ID,Rtrim(SPED050->NFE_ID)+"    TOTVS SPED Services, 005 - "+cMsgUser)	
			 	endif	
			Else
			 	If SPED050->(SimpleLock()) .And. (SPED050->STATUSCANC == 0 .Or. SPED050->STATUSCANC == 3) .And. SPED050->AMBIENTE == Val(SpedGetMv("MV_AMBIENT",SPED001->ID_ENT))
	
					If isNFeCancEvento( oJSON:Id_Ent, SPED050->MODELO, "X" )
						lRetorno := TSSNfeNovoCancela(  oJSON:Id_Ent, "", SPED050->NFE_ID, oJSON:Tipo_Canc ) [1]							
					Endif
	
					If lRetorno
						RecLock("SPED050")					
						SPED050->STATUSCANC := 1
						SPED050->STATUSMAIL := 3
						SPED050->STATUS     := 7	
						SPED050->IDNEOGRID := ""
						SPED050->STATUSNEO := 0
						SPED050->DESCNEO	  := ""
						SPED050->DATAENVIO:= ctod("")
						SPED050->HORAENVIO:= ""							
						SPED050->DATACONSUL:= ctod("")
						SPED050->HORACONSUL:= ""			
						SPED050->XML_SIGCAN := ""
						SPED050->TIPO_CANC := oJSON:Tipo_Canc					    
						cVersao := SpedNfeId(SPED050->XML_ERP,"versao")
					 	If !Empty(SPED050->EMAIL) .And. !Empty(cVersao) .And. cVersao>="2.00"
							SPED050->STATUSMAIL:= 1
						EndIf										    
					 	aadd(NFEOK:ID,SPED050->NFE_ID)
	
					 	SPED050->(MsUnLock())
					endif
				else
					nCodLog := LOG0011
				endIf
			endIf 								                   
		end Transaction      
	
		//Processametno 30
		if(nProcRecno > 0)
			TSSSetProcCall(SPED050->ID_ENT, "001", "103", , nProcRecno, nCodLog  )
		endif
		
		SPED050->(MsUnLock())
		dbSelectArea(cAlias)
		dbSkip()
		
	endDo			

	if Empty(NFEOK:ID) 
	
		NFEOK:ID := {}
	
	endIf
endif

dbSelectArea(cAlias)
dbCloseArea()
DbSelectArea("SPED050")
	


return NFEOK

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0045cancelafaixa

Valida Requisições do Processo TSProc0045cancelafaixa

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0045cancelafaixa(oJSON , cError)

	local NFEOK := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0045", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0046cancelanotas

Processa requisição do Método cancelanotas do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0046cancelanotas(oJSON, cError, cReq_ID)

local NFEOK		:= {}
Local nX		:= 0
local aRemessa  := {}

Default oJSON:Tipo_Canc := 0
Default cError			:= ""
Default cReq_ID			:= ""

fwJsonDeserialize( '{"id": []}', @NFEOK )

For nX := 1 To Len(oJSON:Nfe:NOTAS)

	aRemessa := tssNFeCancela( oJSON:ID_ENT, oJSON:Nfe:NOTAS[nX]:XML, oJSON:Nfe:NOTAS[nX]:ID, oJSON:Tipo_Canc )   					

	if ( !aRemessa[1] .and. !empty(aRemessa[2]) )
		cError := WS_PROC+CRLF+;
                  aRemessa[2]

	else

		aAdd(NFEOK:ID,oJSON:Nfe:NOTAS[nX]:ID)

	endIf			

Next nX 

if empty(NFEOK:ID)
	NFEOK:ID := {}
endIf

asize(aRemessa, 0)
aRemessa := nil
return NFEOK

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0046cancelanotas

Valida Requisições do Processo TSProc0046cancelanotas

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0046cancelanotas(oJSON , cError)

	local NFEOK := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0046", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0047cancelarregistrosaida

Processa requisição do Método cancelarregistrosaida do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0047cancelarregistrosaida(oJSON, cError, cReq_ID)

local RETCANCREGSAIDA	:= NIL

local cErro				:= ""
local cAviso			:= ""
local cXmlEnv			:= ""
local nProcRecno		:= 0
local lTravou			:= .F. 

Private oXml

Default cError			:= ""
Default cReq_ID			:= ""

RETCANCELARSAIDA := WsClassNew("NFECONSULTACONTRIBUINTE")

oXml := TSSXmlParser(oJSON:XmlCancRegSaida:XML,"_",@cAviso,@cErro)

If Empty(cAviso) .And. Empty(cErro)

	If Type("oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_CHAVEACESSO:TEXT") <> "U" .And. !Empty(oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_CHAVEACESSO:TEXT) .And. ;
		Type("oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_MOTIVO:TEXT") <> "U" .And. !Empty(oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_MOTIVO:TEXT)

		Begin Transaction
			dbSelectArea("SPED150")
			dbSetOrder(2)
			If dbSeek(oJSON:ID_ENT+"ID110999"+Alltrim(oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_CHAVEACESSO:TEXT)+"01")
				nProcRecno := SPED150->(recno())

				//-- Evento registrado e vinculado a NF-e / Cancelamento nao autorizado
				If SPED150->(SimpleLock()) 
					if(SPED150->STATUS == 6 .And. SPED150->STATUSCANC <> 2 )
						RecLock("SPED150",.F.)
						lTravou := .T.

					else
						nCodLog := LOG0011
					endif
				Else
					lTravou := .F.
					nCodLog := LOG0010
				EndIf
			Else
				lTravou := .F.
			EndIf

			If lTravou 

				cVersao := alltrim(SpedGetMv("MV_VERMDFE",SPED150->ID_ENT,"3.00"))

				cXmlEnv += '<cancRegSaida xmlns="http://www.portalfiscal.inf.br/nfe" versao="'+cVersao+'">'
				cXmlEnv += '<infCanc Id="'+oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_chaveAcesso:Text+'">'
				cXmlEnv += '<tpAmb>'+ cValToChar(SPED150->AMBIENTE) + '</tpAmb>'
				cXmlEnv += '<chNFe>'+oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_chaveAcesso:Text+'</chNFe>'
				cXmlEnv += '<nProt>'+cValToChar(SPED150->PROTOCOLO)+'</nProt>'
				cXmlEnv += '<xJust>'+RTrim(oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_MOTIVO:TEXT)+'</xJust>'
				cXmlEnv += '</infCanc>'						
				cXmlEnv += '</cancRegSaida>'
				cXmlEnv := SpedSignXML(encodeUTF8(cXmlEnv),"infCanc","Id",SPED150->ID_ENT)						

				SPED150->STATUSCANC	:= 1
				SPED150->XML_CANC		:= EncodeUTF8(cXmlEnv)

				RETCANCELARSAIDA:NFE_CHV := oXml:_CANCELARSAIDA:_CANCELASAIDA:_SAIDASNFE:_CHAVEACESSO:TEXT

			Else

				RETCANCELARSAIDA:NFE_CHV := " "

			Endif

			//Processamento 3.0
			if(nProcRecno > 0 )
				TSSSetProcCall(SPED150->ID_ENT, "001", "107", , nProcRecno, nCodLog )
			endif

		End Transaction
		SPED150->(MsUnlock())

	Else
		cError := "003 - Chave e/ou Motivo não informado"
	Endif
Else
	cError :=	WS_PROC+CRLF+;
				cAviso + cErro"
EndIf

return RETCANCREGSAIDA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0047cancelarregistrosaida

Valida Requisições do Processo TSProc0047cancelarregistrosaida

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0047cancelarregistrosaida(oJSON , cError)

	local RETCANCREGSAIDA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0047", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0048consultachavenfe

Processa requisição do Método consultachavenfe do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0048consultachavenfe(oJSON, cError, cReq_ID)

local NFEPROTOCOLO	:= NIL

Local aConsulta		:= {}

Local lRetorno		:= .T.

Default cError		:= ""
Default cReq_ID		:= ""

aConsulta := TSSChaveConsulta( oJSON:ID_ENT, oJSON:chvNFE )

lRetorno := aConsulta[1]

if ( lRetorno )

	NFEPROTOCOLO			:= WsClassNew("NFEPROTOCOLOCONSULTA")
	NFEPROTOCOLO:ID			:= aConsulta[3][1]
	NFEPROTOCOLO:AMBIENTE	:= aConsulta[3][2]
	NFEPROTOCOLO:VERSAO		:= aConsulta[3][3]
	NFEPROTOCOLO:CODRETNFE	:= aConsulta[3][4]
	NFEPROTOCOLO:MSGRETNFE	:= aConsulta[3][5]
	NFEPROTOCOLO:RECBTO		:= aConsulta[3][6]
	NFEPROTOCOLO:PROTOCOLO	:= aConsulta[3][7]
	NFEPROTOCOLO:DIGVAL		:= aConsulta[3][8]

else
	cError := aConsulta[2]
endif

return NFEPROTOCOLO

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0048consultachavenfe

Valida Requisições do Processo TSProc0048consultachavenfe

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0048consultachavenfe(oJSON , cError)

	local NFEPROTOCOLO := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0048", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0049consultacontribuinte

Processa requisição do Método consultacontribuinte do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0049consultacontribuinte(oJSON, cError, cReq_ID)

local CONTRIBUINTE	:= NIL

local cXml			:= ""
local cAviso		:= ""
local cErro			:= ""

local nX			:= 0
local nAmbiente		:= Val(SpedGetMv("MV_AMBIENT",oJSON:ID_ENT))

Default cError		:= ""
Default cReq_ID		:= ""

If !NfeConsCad(nAmbiente,oJSON:UF,oJSON:IE,IIF(Empty(oJSON:CNPJ),oJSON:CPF,oJSON:CNPJ),@cXml)
	cError := "005 - Consulta não disponivel na SEFAZ solicitada"
ElseIf empty(cXml)
	cError := "005 - Consulta não disponivel na SEFAZ solicitada"				  
Else
	oXmlResult := TSSXmlParser(cXML,"_",@cErro,@cAviso)
	If Empty(cErro) .And. Empty(cAviso) .And. 	oXmlResult:_RETCONSCAD:_INFCONS:_CSTAT:TEXT$"111,112"
		If ValType(oXmlResult:_RETCONSCAD:_INFCONS:_INFCAD)=="A"
			aRet := oXmlResult:_RETCONSCAD:_INFCONS:_INFCAD
		Else
			aRet := {oXmlResult:_RETCONSCAD:_INFCONS:_INFCAD}
		EndIf

		CONTRIBUINTE	:= {}                   

		For nX := 1 To Len(aRet)
 
			aadd(CONTRIBUINTE,WsClassNew("NFECONSULTACONTRIBUINTE"))
			aResult := aRet[nX]
			
			If ( Type("aResult:_IE")<>"U" )
				Atail(CONTRIBUINTE):IE				:= aResult:_IE:TEXT
			Else
				Atail(CONTRIBUINTE):IE				:= ""
			EndIf   
			
			If ( Type("aResult:_CNPJ")<>"U" )
				Atail(CONTRIBUINTE):CNPJ			:= aResult:_CNPJ:TEXT
			Else
				Atail(CONTRIBUINTE):CNPJ			:= ""							
			EndIf 
			
			If ( Type("aResult:_CPF")<>"U" )
				Atail(CONTRIBUINTE):CPF				:= aResult:_CPF:TEXT  
			Else
				Atail(CONTRIBUINTE):CPF				:= ""								
			EndIf	
			
			If ( Type("aResult:_UF")<>"U" )
				Atail(CONTRIBUINTE):UF				:= aResult:_UF:TEXT
			Else
				Atail(CONTRIBUINTE):UF				:= ""								
			EndIf	
			
			If ( Type("aResult:_XNOME")<>"U" )
				Atail(CONTRIBUINTE):RAZAOSOCIAL		:= aResult:_XNOME:TEXT  
			Else
				Atail(CONTRIBUINTE):RAZAOSOCIAL		:= ""							
			EndIf																								
			
			If ( Type("aResult:_CSIT")<>"U" )
				Atail(CONTRIBUINTE):SITUACAO		:= aResult:_CSIT:TEXT
			Else
				Atail(CONTRIBUINTE):SITUACAO		:= ""								
			EndIf																				
			
			If Type("aResult:_XFANT")<>"U"
				Atail(CONTRIBUINTE):FANTASIA		:= aResult:_XFANT:TEXT
			EndIF 
				
			If Type("aResult:_XREGAPUR")<>"U"
				Atail(CONTRIBUINTE):REGIMEAPURACAO	:= aResult:_XREGAPUR:TEXT
			EndIF 
			
			If Type("aResult:_CNAE:")<>"U"
				Atail(CONTRIBUINTE):CNAE			:= aResult:_CNAE:TEXT
			EndIf  
			
			If Type("aResult:_DINIATIV")<>"U"		  				
				Atail(CONTRIBUINTE):INICIOATIVIDADE	:= If(ValType(aResult:_DINIATIV:TEXT) == "D",aResult:_DINIATIV:TEXT,StoD(SubStr(Strtran(aResult:_DINIATIV:TEXT,"-",""),1,8)))
			EndIf   
			
			If Type("aResult:_DULTSIT")<>"U"
				Atail(CONTRIBUINTE):ULTIMASITUACAO	:= If(ValType(aResult:_DULTSIT:TEXT) == "D",aResult:_DULTSIT:TEXT,StoD(SubStr(Strtran(aResult:_DULTSIT:TEXT,"-",""),1,8))) 
			EndIF
			
			If Type("aResult:_DBAIXA")<>"U"
				Atail(CONTRIBUINTE):BAIXA			:= If(ValType(aResult:_DBAIXA:TEXT) == "D",aResult:_DBAIXA:TEXT,StoD(SubStr(Strtran(aResult:_DBAIXA:TEXT,"-",""),1,8)))
			EndIf	
			
			If Type("aResult:_IEUNICA")<>"U" 						
				Atail(CONTRIBUINTE):IEUNICA			:= aResult:_IEUNICA:TEXT
			EndIf 
			
			If Type("aResult:_IEATUAL")<>"U"						
				Atail(CONTRIBUINTE):IEATUAL			:= aResult:_IEATUAL:TEXT
			EndIF
			
			If Type("aResult:_ENDER")<>"U"	
			
				Atail(CONTRIBUINTE):Endereco := WsClassNew("NFECONSULTACONTRIBUINTEENDERECO")
								
				If Type("aResult:_ENDER:_XLGR")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:LOGRADOURO			:= aResult:_ENDER:_XLGR:TEXT
				EndIf
				If Type("aResult:_ENDER:_NRO")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:NUMERO				:= aResult:_ENDER:_NRO:TEXT
				EndIf
				If Type("aResult:ENDER:_XCPL")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:COMPLEMENTO		:= aResult:_ENDER:_XCPL:TEXT
				EndIf
				If Type("aResult:_ENDER:_XBAIRRO")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:BAIRRO				:= aResult:_ENDER:_XBAIRRO:TEXT
				EndIf
				If Type("aResult:_ENDER:_CMUN")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:CODIGOMUNICIPIO	:= aResult:_ENDER:_CMUN:TEXT
				EndIf
				If Type("aResult:_ENDER:_XMUN")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:MUNICIPIO			:= aResult:_ENDER:_XMUN:TEXT
				EndIf
				If Type("aResult:_ENDER:_CEP")<>"U"						
					Atail(CONTRIBUINTE):ENDERECO:CEP				:= aResult:_ENDER:_CEP:TEXT
				EndIf
			EndIf
		Next nX
	Else
		cError := "006 - Erro na consulta - "+AllTrim(cErro)+AllTrim(cAviso)+AllTrim(oXmlResult:_RETCONSCAD:_INFCONS:_XMOTIVO:TEXT)
	EndIf
EndIf

return CONTRIBUINTE

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0049consultacontribuinte

Valida Requisições do Processo TSProc0049consultacontribuinte

@param	oJSON	Objeto JSON da Requisição:	
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0049consultacontribuinte(oJSON, cError)

	local CONTRIBUINTE := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0049", @cError)

	endif

	If lValid
		If Empty(oJSON:CNPJ) .And. Empty(oJSON:CPF) .And. Empty(oJSON:IE)
			cError := "003 - CNPJ,CPF ou IE em branco"
			lValid := .F.
	    EndIf
	EndIf
	If lValid
		If Empty(oJSON:UF)
			cError := "004 - UF não informada"
			lValid := .F.
	    EndIf
	EndIf

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0050consultadocsefaz

Processa requisição do Método consultadocsefaz do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0050consultadocsefaz(oJSON, cError, cReq_ID)

local CONSULTADOCSEFAZRESULT	:= NIL

Local aRetorno					:= {}

Default cError			:= ""
Default cReq_ID			:= ""
Default oJSON:Modelo	:= "65"	
Default oJSON:Atualiza	:= 2	//1-Atualiza a Base do TSS ou 2-Nao atualiza

aRetorno := ConsultaDocSefaz( oJSON:Id_Ent, oJSON:ChvNfe, oJSON:Modelo, oJSON:Atualiza )

//-- Processamento OK
If aRetorno[1]
	CONSULTADOCSEFAZRESULT := WsClassNew("CONSULTADOCSEFAZ")

	CONSULTADOCSEFAZRESULT:XML		:= aRetorno[3]
	CONSULTADOCSEFAZRESULT:XMLSIG	:= aRetorno[4]
Else
	cError := aRetorno[2]
Endif

return CONSULTADOCSEFAZRESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0050consultadocsefaz

Valida Requisições do Processo TSProc0050consultadocsefaz

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0050consultadocsefaz(oJSON , cError)

	local CONSULTADOCSEFAZRESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0050", @cError)

	endif

	If lValid .And. Empty( oJSON:CHVNFE )
		cError := "003 - Chave do documento em branco"
		lValid := .F.	
	Endif
	If lValid .And. Empty( oJSON:MODELO )
		cError := "004 - Modelo em branco"
		lValid := .F.	
	Endif
	If lValid .And. !( Alltrim( oJSON:MODELO ) $ "65" )
		cError := "005 - Modelo invalido" 
		lValid := .F.	
	Endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0051consultadtchavenfe

Processa requisição do Método consultadtchavenfe do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0051consultadtchavenfe(oJSON, cError, cReq_ID)

local NFEDTPROTOCOLO	:= ""

Local lRetorno			:= .T.
Local nAmbiente			:= 0
Local nModalidade		:= 0
Local cChvNFe			:= ""
Local cXml				:= ""
Local cAviso			:= ""
Local cErro				:= ""
Local cModelo			:= ""
Local cUF				:= ""
Local cRegDPEC			:= "" 
Local cUsaColab			:= "N"
Local cDocsCol			:= "0"
Local cErroUser			:= ""

Private oXml			:= Nil
Private aRetNfeEven		:= {}

Default cError			:= ""
Default cReq_ID			:= ""

cUsaColab 	:= SubStr(SpedGetMv("MV_TOTVSCO",oJSON:ID_ENT,"N"),1,1)
cDocsCol    := SpedGetMv("MV_DOCSCOL",oJSON:ID_ENT,"0")

nAmbiente   := Val(SubStr(SpedGetMv("MV_AMBIENT",oJSON:ID_ENT),1,1))
nModalidade := Val(SubStr(SpedGetMv("MV_MODALID",oJSON:ID_ENT),1,1))

NFEDTPROTOCOLO := WsClassNew("NFEDTPROTOCOLOCONSULTA")

cChvNFe := oJSON:chvNFE
			
/*Codigo da UF trazdio pela Chave de acesso*/
cUF     := GetUFCode(SUBSTR(cChvNFe,1,2))

cModelo := SubStr(Alltrim(cChvNFe),21,2)

//TOTVS Colaboracao
If ( cModelo == "55" .And. "1" $ cDocSCol ) ;
	.Or. ( cModelo == "57" .And. "2" $ cDocSCol ) .Or. cDocSCol == "0"

	cUsaColab := SubStr(SpedGetMv("MV_TOTVSCO",oJSON:ID_ENT,"N"),1,1)
Else
	cUsaColab := "N"
EndIf

If lRetorno
	Do Case
		Case cModelo $ "55|65"
			If cUsaColab == "N"				
				NfeConsNfe(nAmbiente,4,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
			Else
				NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
			EndIf
			oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
			If oXml <> Nil		
				cVersao := oXml:_RETCONSSITNFE:_VERSAO:TEXT
				IF oXml:_RETCONSSITNFE:_VERSAO:TEXT >= "2.00"
					NFEDTPROTOCOLO:ID			:= oJSON:chvNFE
					If Type("oXml:_RETCONSSITNFE:_TPAMB")=="O"
						NFEDTPROTOCOLO:AMBIENTE	:= Val(oXml:_RETCONSSITNFE:_TPAMB:TEXT)
					EndIf
					If Type("oXml:_RETCONSSITNFE:_VERSAO")=="O"
						NFEDTPROTOCOLO:VERSAO	:= oXml:_RETCONSSITNFE:_VERSAO:TEXT
					EndIf
					NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_CSTAT:TEXT
					NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITNFE:_XMOTIVO:TEXT			
					Do Case 
						Case oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303"
							If Type("oXml:_RETCONSSITNFE:_RETCANCNFE")<>"U"
								NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
								NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT)+1)
								NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_NPROT:TEXT							
							Else
								If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,150,151"
									If  Type ("oXml:_RETCONSSITNFE:_PROTNFE") <> "U"
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT)+1)
								     	NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_NPROT:TEXT
									Else
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT)+1)
									    NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_INFPROT:_NPROT:TEXT
									Endif
									
									//-- Tratamento do Cancelamento por Evento
									If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
										aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
										If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
											Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
											
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
										    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
										Endif
									Endif
								EndIf
							EndIf
						Case oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "215,217,243,226,223,410,266,410"
						   	/*Caso a consulta a sefaz do Ambiente Nacional falhe, realiza a consulta na Sefaz de Origem*/
							If cUsaColab == "N"
								NfeConsNfe(nAmbiente,1,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
							Else
								NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
							EndIf
							oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
							IF oXml <> Nil .And. ( Type("oXml:_RETCONSSITNFE:_CSTAT")<>"U" .And. oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303" )  
								NFEDTPROTOCOLO:CODRETNFE			:= oXml:_RETCONSSITNFE:_CSTAT:TEXT
								NFEDTPROTOCOLO:MSGRETNFE			:= oXml:_RETCONSSITNFE:_XMOTIVO:TEXT
								If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,150"
									NFEDTPROTOCOLO:RECBTO			:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
									NFEDTPROTOCOLO:RECBTOTM			:= Substr(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT)+1)
									NFEDTPROTOCOLO:PROTOCOLO		:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_NPROT:TEXT									
								ElseIf oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,102,151"
									If Type("oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC") <> "U"
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT)+1)
										NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_NPROT:TEXT
									
									//-- Tratamento do Cancelamento por Evento
									ElseIf oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
										aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
										If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
											Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
											
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
										    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
										Endif
									Endif
								EndIF
							ElseIf oXml <> Nil .And. (( Type("oXml:_RETCONSSITNFE:_INFPROT:_CSTAT")<>"U" .And. oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303" ) )
								NFEDTPROTOCOLO:CODRETNFE		:= oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT
								NFEDTPROTOCOLO:MSGRETNFE		:= oXml:_RETCONSSITNFE:_INFPROT:_XMOTIVO:TEXT
								If Type ("oXml:_RETCONSSITNFE:_RETCANCNFE")<>"U"
									NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
									NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT)+1)
									NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_NPROT:TEXT							
								Else 
									If Type("oXml:_RETCONSSITNFE:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_CSTAT:TEXT$ "100,101,102,150,151"                         
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT)+1)
										NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_NPROT:TEXT
									ElseIf Type ("oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT$ "100,101,102,150,151"                         
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT)+1)
										NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_INFPROT:_NPROT:TEXT
									EndIf

									//-- Tratamento do Cancelamento por Evento
									If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
										aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
										If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
											Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
											
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
										    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
										Endif
									Endif
								EndIf
							Else
							/*Caso a consulta a sefaz de Origem falhe, realiza a consulta na Sefaz Virtual*/
								If Type("oXml:_RETCONSSITNFE:_INFPROT:_CSTAT")<>"U"
									NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT
									NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_INFPROT:_XMOTIVO:TEXT
								ElseIf Type("oXml:_RETCONSSITNFE:_CSTAT")<>"U"	
									NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_CSTAT:TEXT
									NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITNFE:_XMOTIVO:TEXT
								EndIf									
								If cUsaColab == "N"
									NfeConsNfe(nAmbiente,6,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
								Else
									NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
								EndIf	
								oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
								If oXml <> Nil .And. oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303"
									NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_CSTAT:TEXT
									NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITNFE:_XMOTIVO:TEXT
									If Type ("oXml:_RETCONSSITNFE:_RETCANCNFE")<>"U"
										NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT)+1)											
										NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_RETCANCNFE:_INFCANC:_NPROT:TEXT							
									Else       
										If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,150,151"
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT)+1)																					
											NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_NPROT:TEXT
											
											//-- Tratamento do Cancelamento por Evento
											If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
												aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
												If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
													Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
													
	   												NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM		:= Substr(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
												    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
												Endif
											Endif
										EndIf
									EndIf								
								ElseIF oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "215,217,243,226,223,266,410" 
								/// Caso a consulta na Sefaz Virtual falhe e a Serie utilizada inicia-se por 9, realiza a consulta no ambiente SCAN	
									If SubStr(cChvNFe,23,1) == "9"
										If cUsaColab == "N"
											NfeConsNfe(nAmbiente,3,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
										Else
											NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
										EndIf
										oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
										If oXml <> Nil .And. (Type("oXml:_RETCONSSITNFE:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303")
											NFEDTPROTOCOLO:CODRETNFE		:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_CSTAT:TEXT
											NFEDTPROTOCOLO:MSGRETNFE		:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_XMOTIVO:TEXT
											If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "100,101,102,150,151"
												NFEDTPROTOCOLO:RECBTO   	:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
												NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_PROTNFE:_INFPROT:_NPROT:TEXT
												
												//-- Tratamento do Cancelamento por Evento
												If oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
													aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
													If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
														Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
														
		   												NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
													    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
													Endif
												Endif
											EndIf
										ElseIf oXml <> Nil .And. (Type("oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303")
											NFEDTPROTOCOLO:CODRETNFE		:= oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT
											NFEDTPROTOCOLO:MSGRETNFE		:= oXml:_RETCONSSITNFE:_INFPROT:_XMOTIVO:TEXT
											If oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT $ "100,101,102,150,151"
												NFEDTPROTOCOLO:RECBTO   	:= Stod(SubStr(StrTran(oXml:_RETCONSSITNFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
												NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITNFE:_INFPROT:_NPROT:TEXT									
												
												//-- Tratamento do Cancelamento por Evento
												If oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT $ "101,151" .And. Type("oXml:_RETCONSSITNFE:_PROCEVENTONFE") <> "U"
													aRetNfeEven	:= TSSRetEventos( oXml, "110111" )
													If Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And. ;
														Type( "aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT" ) <> "U"
														
		   												NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
													    NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTO:_INFEVENTO:_NPROT:TEXT
													Endif
												Endif
											EndIf
										ElseIf Type("oXml:_RETCONSSITNFE:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_CSTAT:TEXT $ "215,217,243,226,223,266,410"
											NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_CSTAT:TEXT
											NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITNFE:_XMOTIVO:TEXT  
										ElseIf Type("oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT")<>"U" .And. oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT $ "215,217,243,226,223,266,410"
											NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT
											NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITNFE:_INFPROT:_XMOTIVO:TEXT
										EndIf                                                                
									EndIf				
								Else	
									cError :=	WS_PROC+CRLF+;
												"004 - Nota fiscal eletrônica não encontrada"
								EndIf				
						    EndIf
						OtherWise
							NFEDTPROTOCOLO:RECBTO   	:= CTOD(" / / ")
							NFEDTPROTOCOLO:RECBTOTM	:= ""
							NFEDTPROTOCOLO:PROTOCOLO	:= ""
					EndCase
				EndIF		
			Else
				cError :=	WS_PROC+CRLF+;
							"003 - Falha no retorno da SEFAZ. Erro informado: "+AllTrim(cAviso)+AllTrim(cErro)
			EndIf		
		Case cModelo == "57"
			If cUsaColab == "N"					
				NfeConsNfe(nAmbiente,1,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
			Else
				NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
			EndIF
			oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
			If oXml <> Nil								
				NFEDTPROTOCOLO:ID       := oJSON:chvNFE
				If Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
					NFEDTPROTOCOLO:AMBIENTE	:= Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
				EndIf
				If Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
					NFEDTPROTOCOLO:VERSAO	:= oXml:_RETCONSSITCTE:_VERSAO:TEXT
				EndIf
				NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
				NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT			
				Do Case 
					Case oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303,304,305,306"																
						If Type ("oXml:_RETCONSSITCTE:_RETCANCCTE")<>"U"
							NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
							NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT)+1)
							NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_NPROT:TEXT						
						Else 
							If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,150,151"                        
								If Type ("oXml:_RETCONSSITCTE:_PROTCTE")<>"U"
									NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
									NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT)+1)
									NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT		
								ElseIf  Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE")<>"U						
									NFEDTPROTOCOLO:RECBTO    := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
									NFEDTPROTOCOLO:RECBTOTM  := Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
									NFEDTPROTOCOLO:PROTOCOLO := oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT	
								EndIF
							EndIf	
						EndIf	
						
					Case oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "217"	
						//Se tipo de Emissão = 4 EPEC consulta na SVC-RS ou SVC-SP
						If SubStr(cChvNFe,35,1) == "4"
							NfeConsNfe(nAmbiente,5,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC,,"110113")
							oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)								
							If oXml <> Nil
								If Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
									NFEDTPROTOCOLO:AMBIENTE := Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
								EndIf
								If Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
									NFEDTPROTOCOLO:VERSAO	:= oXml:_RETCONSSITCTE:_VERSAO:TEXT
								EndIf
								NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
								NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT										
								
								If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "135,136"
									If Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO")<>"U"
										NFEDTPROTOCOLO:RECBTO   	:= Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
										NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
										NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT							
									EndIf									 
								ElseIf 	oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "217"
									If Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO") <> "U"
										NFEDTPROTOCOLO:CODRETNFE 		:= oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_CSTAT:TEXT
										NFEDTPROTOCOLO:MSGRETNFE 		:= Alltrim(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_XMOTIVO:TEXT)
										If oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_CSTAT:TEXT $ "135-136"
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
											NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT
										EndIf	
									EndIf
								EndIf
							Endif
							
							
						Elseif SubStr(cChvNFe,35,1) $ "7|8"
							// Consulta SEFAZ Virtual SP
							if cUsaColab == "N"
								NfeConsNfe(nAmbiente,8,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
							else
								NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
							endif
							//funcao para montar um xml de rejeicao em caso de erro de post
							If "WSCERR" $ Upper(GetWscError(1))				
								NfeConsPost(nAmbiente,cChvNFe,cUF,nModalidade,cModelo,@cXML)			
							Endif	
							oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
								
							if oXml <> Nil
									if Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
										NFEDTPROTOCOLO:AMBIENTE := Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
									endIf
									if Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
										NFEDTPROTOCOLO:VERSAO  := oXml:_RETCONSSITCTE:_VERSAO:TEXT
									endif
									NFEDTPROTOCOLO:CODRETNFE:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
									NFEDTPROTOCOLO:MSGRETNFE:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT										
	
									if oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303,304,305,306"  
									
										if Type ("oXml:_RETCONSSITCTE:_RETCANCCTE")<>"U"
											NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT)+1)
											NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_NPROT:TEXT							
										else
											If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,150,151"
												If Type ("oXml:_RETCONSSITCTE:_PROTCTE")<>"U"
													NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT)+1)
													NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT		
												ElseIf  Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE")<>"U						
													NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
													NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT	
												EndIF
											EndIF
										endif
										
									elseif oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "217,513"
										// Consulta SEFAZ Virtual RS
										if cUsaColab == "N"
											NfeConsNfe(nAmbiente,9,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
										else
											NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
										endif
										//funcao para montar um xml de rejeicao em caso de erro de post
										If "WSCERR" $ Upper(GetWscError(1))				
											NfeConsPost(nAmbiente,cChvNFe,cUF,nModalidade,cModelo,@cXML)			
										Endif									
										oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
										
										if oXml <> Nil
											if Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
												NFEDTPROTOCOLO:AMBIENTE := Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
											endIf
											if Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
												NFEDTPROTOCOLO:VERSAO  := oXml:_RETCONSSITCTE:_VERSAO:TEXT
											endif
											NFEDTPROTOCOLO:CODRETNFE:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
											NFEDTPROTOCOLO:MSGRETNFE:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT
																					
											if oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303,304,305,306"  
											
												if Type ("oXml:_RETCONSSITCTE:_RETCANCCTE")<>"U"
													NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT)+1)
													NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_NPROT:TEXT							
												else
													If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,150,151"
														If Type ("oXml:_RETCONSSITCTE:_PROTCTE")<>"U"
															NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
															NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT)+1)
															NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT		
														ElseIf  Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE")<>"U						
															NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
															NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
															NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT	
														EndIF
													EndIF
												endif
											endif
										endif								
									endif
									
							endif	
						Else
							NFEDTPROTOCOLO:RECBTO   	:= CTOD(" / / ")
							NFEDTPROTOCOLO:RECBTOTM	:= ""
							NFEDTPROTOCOLO:PROTOCOLO	:= ""
						EndIf 

					Case oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "216,410"
					
						if cUsaColab == "N"
							NfeConsNfe(nAmbiente,9,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
						else
							NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
						endif
						oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)								
						if oXml <> Nil
							if Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
								NFEDTPROTOCOLO:AMBIENTE := Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
							endIf
							if Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
								NFEDTPROTOCOLO:VERSAO   := oXml:_RETCONSSITCTE:_VERSAO:TEXT
							endif
			
							NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
							NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT	

							if oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303,304,305,306"
								if Type ("oXml:_RETCONSSITCTE:_RETCANCCTE")<>"U"
									NFEDTPROTOCOLO:RECBTO			:= Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
									NFEDTPROTOCOLO:RECBTOTM			:= Substr(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT)+1)
									NFEDTPROTOCOLO:PROTOCOLO		:= oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_NPROT:TEXT								
								else
									If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,150,151"                        
										If Type ("oXml:_RETCONSSITCTE:_PROTCTE")<>"U"
											NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT)+1)
											NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT		
										ElseIf  Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE")<>"U						
											NFEDTPROTOCOLO:RECBTO    := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM  := Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
											NFEDTPROTOCOLO:PROTOCOLO := oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT	
										EndIF
									EndIf
								endif									 
							elseif oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "216,410"
								If cUsaColab == "N"					
									NfeConsNfe(nAmbiente,8,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
								Else
									NfeConsNeo(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
								EndIF
								oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
								if oXml <> Nil
									if Type("oXml:_RETCONSSITCTE:_TPAMB")=="O"
										NFEDTPROTOCOLO:AMBIENTE := Val(oXml:_RETCONSSITCTE:_TPAMB:TEXT)
									endIf
									if Type("oXml:_RETCONSSITCTE:_VERSAO")=="O"
										NFEDTPROTOCOLO:VERSAO   := oXml:_RETCONSSITCTE:_VERSAO:TEXT
									endif
									NFEDTPROTOCOLO:CODRETNFE	:= oXml:_RETCONSSITCTE:_CSTAT:TEXT
									NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_RETCONSSITCTE:_XMOTIVO:TEXT										
									if oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,110,150,151,205,301,302,303,304,305,306"
										if Type ("oXml:_RETCONSSITCTE:_RETCANCCTE")<>"U"
											NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,"-",""),1,8))
											NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_DHRECBTO:TEXT)+1)
											NFEDTPROTOCOLO:PROTOCOLO	:= oXml:_RETCONSSITCTE:_RETCANCCTE:_INFCANC:_NPROT:TEXT							
										else
											If oXml:_RETCONSSITCTE:_CSTAT:TEXT $ "100,101,102,150,151"                        
												If Type ("oXml:_RETCONSSITCTE:_PROTCTE")<>"U"
													NFEDTPROTOCOLO:RECBTO   := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM	:= Substr(oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_DHRECBTO:TEXT)+1)
													NFEDTPROTOCOLO:PROTOCOLO:= oXml:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT		
												ElseIf  Type ("oXml:_RETCONSSITCTE:_PROCEVENTOCTE")<>"U						
													NFEDTPROTOCOLO:RECBTO    := Stod(SubStr(StrTran(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
													NFEDTPROTOCOLO:RECBTOTM  := Substr(oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
													NFEDTPROTOCOLO:PROTOCOLO := oXml:_RETCONSSITCTE:_PROCEVENTOCTE:_RETEVENTOCTE:_INFEVENTO:_NPROT:TEXT	
												EndIF
											endIf
										endif
									endif
								endif										
							endif	
						endif							
					
					OtherWise
						NFEDTPROTOCOLO:RECBTO		:= CTOD(" / / ")
						NFEDTPROTOCOLO:RECBTOTM		:= ""
						NFEDTPROTOCOLO:PROTOCOLO	:= ""
				EndCase
			Else
				cError :=	WS_PROC+CRLF+;
							"003 - Falha no retorno da SEFAZ. Erro informado: "+AllTrim(cAviso)+AllTrim(cErro)
			EndIf	
		Case cModelo == "58"

			nAmbiente   := Val(SubStr(SpedGetMv("MV_AMBMDFE",oJSON:ID_ENT),1,1))
			nModalidade := Val(SubStr(SpedGetMv("MV_MODMDFE",oJSON:ID_ENT),1,1))
		
			NfeConsNfe(nAmbiente,nModalidade,cChvNFe,"","","",@cXML,cModelo,cUF,cRegDPEC)
			
			oXml := TSSXmlParser(cXML,"_",@cAviso,@cErro)
			If oXml <> Nil
				NFEDTPROTOCOLO:ID       := oJSON:chvNFE
				If Type("oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_TPAMB")=="O"
					NFEDTPROTOCOLO:AMBIENTE	:= Val(oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_TPAMB:TEXT)
				EndIf
				If Type("oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_VERSAO")=="O"
					NFEDTPROTOCOLO:VERSAO	:= oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_VERSAO:TEXT
				EndIf
				NFEDTPROTOCOLO:CODRETNFE	:= oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_CSTAT:TEXT
				NFEDTPROTOCOLO:MSGRETNFE	:= oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_XMOTIVO:TEXT
				
				Do Case 
					Case oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_CSTAT:TEXT $ "100"
						If Type ("oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE")<>"U"
							NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE:_INFPROT:_DHRECBTO:TEXT,"-",""),1,8))
							NFEDTPROTOCOLO:RECBTOTM		:= Substr(oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE:_INFPROT:_DHRECBTO:TEXT,At("T",oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE:_INFPROT:_DHRECBTO:TEXT)+1)
							NFEDTPROTOCOLO:PROTOCOLO	:= Iif(Type("oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE:_INFPROT:_NPROT:TEXT")<>"U",oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROTMDFE:_INFPROT:_NPROT:TEXT,"")
						EndIF
					Case oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_CSTAT:TEXT $ "101,132"
						If Type ("oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_PROCEVENTOMDFE")<>"U"
							aRetNfeEven	:= TSSRetEventos( oXml, IIf(oXml:_MDFECONSULTAMDFRESULT:_RETCONSSITMDFE:_CSTAT:TEXT $"101","110111","110112" ))
							 
							If Type( "aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_DHREGEVENTO" ) <> "U" .And.; 
									Type( "aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_NPROT" ) <> "U"			
								NFEDTPROTOCOLO:RECBTO		:= Stod(SubStr(StrTran(aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_DHREGEVENTO:TEXT,"-",""),1,8))
								NFEDTPROTOCOLO:RECBTOTM		:= Substr(aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_DHREGEVENTO:TEXT,At("T",aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_DHREGEVENTO:TEXT)+1)
								NFEDTPROTOCOLO:PROTOCOLO	:= aRetNfeEven[1]:_RETEVENTOMDFE:_INFEVENTO:_NPROT:TEXT
							EndIf
						EndIf
					OtherWise
						NFEDTPROTOCOLO:RECBTO		:= CTOD(" / / ")
						NFEDTPROTOCOLO:RECBTOTM		:= ""
						NFEDTPROTOCOLO:PROTOCOLO	:= ""
				EndCase	
				
			Else
				cError :=	WS_PROC+CRLF+;
							"003 - Falha no retorno da SEFAZ. Erro informado: "+AllTrim(cAviso)+AllTrim(cErro)
			EndIf	
	EndCase		
EndIf

return NFEDTPROTOCOLO

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0051consultadtchavenfe

Valida Requisições do Processo TSProc0051consultadtchavenfe

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0051consultadtchavenfe(oJSON , cError)

	local cModelo		:= ""
	Local cUsaColab		:= "N"
	Local cDocsCol		:= "0"
	Local cErroUser		:= ""
	local lValid		:= .T.
	local lLocalizado	:= .F. 

	lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0051", @cError)

	if( lValid )

		If oJSON:chvNFE == Nil
			cError :=	WS_PROC+CRLF+;
						"Informar a chave ou o protocolo da Nf-e"

			lValid := .F.		
		EndIf    
		
		If lValid .And. !Len(Alltrim(oJSON:chvNFE))=44    
			cError :=	WS_PROC+CRLF+;
						"A chave informada deve conter 44 dígitos"

			lValid := .F.	
		EndIf 
		//Descubro o Modelo (55 - NFE e 57 - CTE)
		If lValid

			cUsaColab 	:= SubStr(SpedGetMv("MV_TOTVSCO",oJSON:ID_ENT,"N"),1,1)
			cDocsCol    := SpedGetMv("MV_DOCSCOL",oJSON:ID_ENT,"0")
			cModelo		:= SubStr(Alltrim(oJSON:chvNFE),21,2)

			//TOTVS Colaboracao
			If ( cModelo == "55" .And. "1" $ cDocSCol ) ;
				.Or. ( cModelo == "57" .And. "2" $ cDocSCol ) .Or. cDocSCol == "0"
			
				cUsaColab := SubStr(SpedGetMv("MV_TOTVSCO",oJSON:ID_ENT,"N"),1,1)
			Else
				cUsaColab := "N"
			EndIf

		EndIf

		If lValid .And. cModelo <> "55" .And. cModelo <> "57" .And. cModelo <> "58" .And. cModelo <> "65"
			cError :=	WS_PROC+CRLF+;
						"A chave informada e invalida, favor informar uma chave valida da NFE, CTE ou MDFE"

			lValid := .F.				 		
		EndIf
		
		If lValid .And. cUsaColab == "S" .And. !( tcHttpUser(oJSON:ID_ENT, "", .T., , @cErroUser) )
			cError :=	WS_PROC+CRLF+;
						"004 - "+cErroUser

			lValid := .F.
		EndIf

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0052consultamdfeenc

Processa requisição do Método consultamdfeenc do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0052consultamdfeenc(oJSON, cError, cReq_ID)

local CONSULTAMDFEENCRESULT	:= NIL

local aRetConsulta			:= {}
local nX					:= 0

Default cError				:= ""
Default cReq_ID				:= ""

aRetConsulta:= ConsMDFEnc(oJSON:Id_Ent)

If ( !aRetConsulta[1] .and. !empty(aRetConsulta[2]) )

	cError :=	aRetConsulta[2]

ElseIf ( aRetConsulta[1] )

	CONSULTAMDFEENCRESULT := WsClassNew("CONSULTAMDFEENC")

	CONSULTAMDFEENCRESULT:AMBIENTE	:= Val(aRetConsulta[3])
	CONSULTAMDFEENCRESULT:CUF		:= Val(aRetConsulta[4])
	CONSULTAMDFEENCRESULT:VERSAO	:= aRetConsulta[5]
	CONSULTAMDFEENCRESULT:CSTAT		:= Val(aRetConsulta[6])
	CONSULTAMDFEENCRESULT:XMOTIVO	:= aRetConsulta[7]

	If Len (aRetConsulta[8]) > 0
		CONSULTAMDFEENCRESULT:INFMDFE := {}
		For nX:=1 to Len(aRetConsulta[8])
			aadd(CONSULTAMDFEENCRESULT:INFMDFE,WsClassNew("INFMDFES"))
			CONSULTAMDFEENCRESULT:INFMDFE[nX]:CHVMDFE	:= aRetConsulta[8][nX]:_CHMDFE:TEXT
			CONSULTAMDFEENCRESULT:INFMDFE[nX]:PROTOCOLO	:= Val(aRetConsulta[8][nX]:_NPROT:TEXT)
		Next
	EndIf
EndIf

return CONSULTAMDFEENCRESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0052consultamdfeenc

Valida Requisições do Processo TSProc0052consultamdfeenc

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0052consultamdfeenc(oJSON , cError)

	local CONSULTAMDFEENCRESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0052", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0053consultaprotocolonfe

Processa requisição do Método consultaprotocolonfe do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0053consultaprotocolonfe(oJSON, cError, cReq_ID)

local NFEPROTOCOLO	:= NIL

local aRetorno		:= {}

default cError		:= ""
default cReq_ID		:= ""

aRetorno := TSSConsultaProtocoloNFe( oJSON:Id_Ent, oJSON:NFeConsultaProtocoloID )

If aRetorno[1]	//-- SoapFault 
	cError :=	WS_PROC+CRLF+;
				aRetorno[2]
Else
	NFEPROTOCOLO			:= WsClassNew("NFEPROTOCOLOCONSULTA")
	NFEPROTOCOLO:ID			:= aRetorno[3][1]
	NFEPROTOCOLO:AMBIENTE	:= aRetorno[3][2]
	NFEPROTOCOLO:VERSAO		:= aRetorno[3][3]
	NFEPROTOCOLO:RECBTO		:= aRetorno[3][4]
	NFEPROTOCOLO:PROTOCOLO	:= aRetorno[3][5]
	NFEPROTOCOLO:CODRETNFE	:= aRetorno[3][6]
	NFEPROTOCOLO:MSGRETNFE	:= aRetorno[3][7]
	NFEPROTOCOLO:DIGVAL		:= aRetorno[3][8]

Endif

return NFEPROTOCOLO

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0053consultaprotocolonfe

Valida Requisições do Processo TSProc0053consultaprotocolonfe

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0053consultaprotocolonfe(oJSON , cError)

	local NFEPROTOCOLO := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0053", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0054estatisticas

Processa requisição do Método estatisticas do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0054estatisticas(oJSON, cError, cReq_ID)

local INFORMACOES	:= {}

local cAlias		:= GetNextAlias()
local cCodigo		:= ""
local cDescricao	:= ""
local cServico		:= ""

local nAmbiente		:= 0
local nX			:= 0
local nQtde			:= 0

default cError		:= ""
default cReq_ID		:= ""

BeginSql Alias cAlias
	SELECT NFE.AMBIENTE,case when NFE.STATUSCANC = 0 then "NF-e" else "Cancelamentos" end AS Servico,
			NFE.STATUS,
			NFE.STATUSCANC,
			LOTEXNFE.CSTAT_SEFR,
			LOTEXNFE.XMOT_SEFR,
			COUNT(*) AS Qtde

			FROM SPED050 NFE LEFT JOIN SPED054 LOTEXNFE 
				ON (NFE.ID_ENT = LOTEXNFE.ID_ENT AND 
					 NFE.NFE_ID = LOTEXNFE.NFE_ID AND 
					 NFE.D_E_L_E_T_= ' ' AND 
			 LOTEXNFE.D_E_L_E_T_= ' ')
	WHERE
		NFE.DATE_NFE >= %Exp:Dtos(oJSON:DataInicial)% AND
		NFE.DATE_NFE <= %Exp:Dtos(oJSON:DataFinal)% AND 
		NFE.ID_ENT = %Exp:oJSON:ID_ENT%
	GROUP BY 
		NFE.AMBIENTE,
		NFE.STATUS,
		NFE.STATUSCANC,
		LOTEXNFE.CSTAT_SEFR,
		LOTEXNFE.XMOT_SEFR
	ORDER BY NFE.AMBIENTE,
		NFE.STATUS,
		NFE.STATUSCANC,
		LOTEXNFE.CSTAT_SEFR,
		LOTEXNFE.XMOT_SEFR
EndSql

While !Eof()
	nAmbiente  := (cAlias)->AMBIENTE
	cServico   := (cAlias)->SERVICO

	aadd(INFORMACOES,WsClassNew("ESTATISTICANFE"))
	Atail(INFORMACOES):Ambiente := (cAlias)->AMBIENTE
	Atail(INFORMACOES):Servico  := (cAlias)->SERVICO
	Atail(INFORMACOES):DETALHE  := {}

	While !Eof() .And.;
		nAmbiente  == (cAlias)->AMBIENTE .And.;
		cServico   == (cAlias)->SERVICO

		cCodigo    := ""	
		cDescricao := ""
		nQtde      := 0

		Do Case
			Case !Empty((cAlias)->CSTAT_SEFR)
				cCodigo    := (cAlias)->CSTAT_SEFR
				cDescricao := AllTrim((cAlias)->XMOT_SEFR)
				nQtde      := (cAlias)->Qtde
			Case (cAlias)->STATUS <> 7
				If (cAlias)->STATUS <> 3 .And. (cAlias)->STATUS <> 5
					cCodigo    :=  "001"
					cDescricao :=  "Processando"
					nQtde      := (cAlias)->Qtde
				Else
					cCodigo    := "002"
					cDescricao := "Recusadas"
					nQtde      := (cAlias)->Qtde
				EndIf
			Case (cAlias)->STATUS == 7 .And. (cAlias)->STATUSCANC == 1
				cCodigo    := "003"
				cDescricao := "Processando"
				nQtde      := (cAlias)->Qtde
			Case (cAlias)->STATUS == 7 .And. (cAlias)->STATUSCANC == 2
				cCodigo    := (cAlias)->CSTAT_SEFR
				cDescricao := AllTrim((cAlias)->XMOT_SEFR)
				nQtde      := (cAlias)->Qtde
			Case (cAlias)->STATUS == 7 .And. (cAlias)->STATUSCANC == 3
				cCodigo    := "004"
				cDescricao := "Recusadas"
				nQtde      := (cAlias)->Qtde
		EndCase

		nX 	:= aScan(Atail(INFORMACOES):DETALHE,{|x| x:CodMsgSef == cCodigo})
		If nX == 0
			aadd(Atail(INFORMACOES):DETALHE,WsClassNew("DETALHEESTATISTICANFESEF"))
			nX := Len(Atail(INFORMACOES):DETALHE)
		EndIf
		Atail(INFORMACOES):DETALHE[nX]:CodMsgSef			:= cCodigo
		Atail(INFORMACOES):DETALHE[nX]:Mensagem				:= cDescricao
		DEFAULT Atail(INFORMACOES):DETALHE[nX]:Quantidade	:= 0
		Atail(INFORMACOES):DETALHE[nX]:Quantidade			+= nQtde

		dbSelectArea(cAlias)
		dbSkip()
	EndDo
EndDo
dbSelectArea(cAlias)
dbCloseArea()
dbSelectArea("SPED050")

BeginSql Alias cAlias
	SELECT ID_ENT,AMBIENTE,CSTAT_SEF,XMOT_SEF,count(*) Qtde
		FROM SPED052
	WHERE 	DATE_LOTE >= %Exp:Dtos(oJSON:DataInicial)% AND
			DATE_LOTE  <= %Exp:Dtos(oJSON:DataFinal)% AND 
			ID_ENT = %Exp:oJSON:ID_ENT%
	GROUP BY ID_ENT,AMBIENTE,CSTAT_SEF,XMOT_SEF
	ORDER BY ID_ENT,AMBIENTE,CSTAT_SEF,XMOT_SEF
EndSql

While !Eof()
	nAmbiente  := (cAlias)->AMBIENTE
	cServico   := "Envio de Lote"

	aadd(INFORMACOES,WsClassNew("ESTATISTICANFE"))
	Atail(INFORMACOES):Ambiente := (cAlias)->AMBIENTE
	Atail(INFORMACOES):Servico  := cServico
	Atail(INFORMACOES):DETALHE  := {}

	While !Eof() .And. 	nAmbiente  == (cAlias)->AMBIENTE

		cCodigo    := ""	
		cDescricao := ""
		nQtde      := 0
		Do Case
			Case !Empty((cAlias)->CSTAT_SEF)
				cCodigo    := (cAlias)->CSTAT_SEF
				cDescricao := AllTrim((cAlias)->XMOT_SEF)
				nQtde      := (cAlias)->Qtde
			OtherWise
				cCodigo     := "001"
				cDescricao  := "Processando"
				nQtde       := (cAlias)->Qtde
		EndCase

		nX 	:= aScan(Atail(INFORMACOES):DETALHE,{|x| x:CodMsgSef == cCodigo})
		If nX == 0
			aadd(Atail(INFORMACOES):DETALHE,WsClassNew("DETALHEESTATISTICANFESEF"))
			nX := Len(Atail(INFORMACOES):DETALHE)
		EndIf
		Atail(INFORMACOES):DETALHE[nX]:CodMsgSef			:= cCodigo
		Atail(INFORMACOES):DETALHE[nX]:Mensagem				:= cDescricao
		DEFAULT Atail(INFORMACOES):DETALHE[nX]:Quantidade	:= 0
		Atail(INFORMACOES):DETALHE[nX]:Quantidade			+= nQtde

		dbSelectArea(cAlias)
		dbSkip()
	EndDo
EndDo
dbSelectArea(cAlias)
dbCloseArea()
dbSelectArea("SPED050")

BeginSql Alias cAlias
	SELECT ID_ENT,AMBIENTE,CSTAT_SEFR,XMOT_SEFR,count(*) Qtde
		FROM SPED052
	WHERE 	DATE_LOTE >= %Exp:Dtos(oJSON:DataInicial)% AND
			DATE_LOTE  <= %Exp:Dtos(oJSON:DataFinal)% AND
			CSTAT_SEFR <> ' '				
	GROUP BY ID_ENT,AMBIENTE,CSTAT_SEFR,XMOT_SEFR
	ORDER BY ID_ENT,AMBIENTE,CSTAT_SEFR,XMOT_SEFR
EndSql

While !Eof()
	nAmbiente  := (cAlias)->AMBIENTE
	cServico   := "Retorno de Lote"

	aadd(INFORMACOES,WsClassNew("ESTATISTICANFE"))
	Atail(INFORMACOES):Ambiente := (cAlias)->AMBIENTE
	Atail(INFORMACOES):Servico  := cServico
	Atail(INFORMACOES):DETALHE  := {}

	While !Eof() .And. 	nAmbiente  == (cAlias)->AMBIENTE

		cCodigo    := (cAlias)->CSTAT_SEFR
		cDescricao := AllTrim((cAlias)->XMOT_SEFR)
		nQtde      := (cAlias)->Qtde

		nX 	:= aScan(Atail(INFORMACOES):DETALHE,{|x| x:CodMsgSef == cCodigo})
		If nX == 0
			aadd(Atail(INFORMACOES):DETALHE,WsClassNew("DETALHEESTATISTICANFESEF"))
			nX := Len(Atail(INFORMACOES):DETALHE)
		EndIf
		Atail(INFORMACOES):DETALHE[nX]:CodMsgSef			:= cCodigo
		Atail(INFORMACOES):DETALHE[nX]:Mensagem				:= cDescricao
		DEFAULT Atail(INFORMACOES):DETALHE[nX]:Quantidade	:= 0
		Atail(INFORMACOES):DETALHE[nX]:Quantidade			+= nQtde

		dbSelectArea(cAlias)
		dbSkip()
	EndDo
EndDo
dbSelectArea(cAlias)
dbCloseArea()
dbSelectArea("SPED050")

return INFORMACOES

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0054estatisticas

Valida Requisições do Processo TSProc0054estatisticas

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0054estatisticas(oJSON , cError)

	local INFORMACOES := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0054", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0055flagretxmlautfx

Processa requisição do Método flagretxmlautfx do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0055flagretxmlautfx(oJSON, cError, cReq_ID)

local STATUSNFES	:= NIL

Local cAlias		:= 	GetNextAlias()
Local aNota			:= 	{}
Local nBytes		:= 	0
Local lRej			:=	.F.
Local lExit			:=	.F.
Local nI			:=	0 
Local cCodigo		:= ""
Local cDescr		:= ""
Local cChave		:= ""		

Default cError		:= ""
Default cReq_ID		:= ""
Default oJSON:Flag	:= 0

//³Tratamento dos Parametros novos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(oJSON:DataDe)
	oJSON:DataDe			:= 	Stod(Space(8))
EndIf 
If Empty(oJSON:DataAte)
	oJSON:DataAte			:= 	Stod("20491231")
EndIf
If Empty(oJSON:CNPJDESTInicial)
	oJSON:CNPJDESTInicial	:= ""
EndIf
If Empty(oJSON:CNPJDESTFinal)
	oJSON:CNPJDESTFinal		:= "99999999999999"
EndIf

STATUSNFES := WsClassNew("NFE6")

STATUSNFES:Notas := {}

BeginSql Alias cAlias
	SELECT A.R_E_C_N_O_ RECNO_050, MAX(B.R_E_C_N_O_) RECNO_054
	FROM SPED050 A LEFT JOIN SPED054 B ON(A.ID_ENT = B.ID_ENT AND A.NFE_ID = B.NFE_ID AND B.%NOTDEL%)
	WHERE 
	A.ID_ENT = %Exp:oJSON:ID_ENT% AND
	A.NFE_ID >= %Exp:oJSON:IdInicial% AND
	A.NFE_ID <= %Exp:oJSON:IdFinal% AND
	A.DATE_NFE >= %Exp:Dtos(oJSON:DataDe)% AND
	A.DATE_NFE <= %Exp:Dtos(oJSON:DataAte)% AND
	A.CNPJDEST >= %Exp:oJSON:CNPJDESTInicial% AND
	A.CNPJDEST <= %Exp:oJSON:CNPJDESTFinal% AND
	A.STATUS <> 1 AND
	A.%NOTDEL%
	GROUP BY A.R_E_C_N_O_
EndSql

dbSelectArea(cAlias)
dbGotop()
While !Eof() .And. !lExit

	dbSelectArea("SPED050")
	dbSetOrder(1)
	DbGoto((cAlias)->RECNO_050 )
	If (oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0) .And. (cAlias)->RECNO_054>0

		    SPED054->(DbGoto((cAlias)->RECNO_054))					    
			If (oJSON:Flag<=1 .And. !Empty(SPED054->TSMJOBEXP)) .Or.;
				(oJSON:Flag==2 .And. !SPED054->TSMJOBEXP=='S')

				dbSelectArea(cAlias)
				(cAlias)->(dbSkip())
				Loop
			EndIf
			Begin Transaction									
				lNfeAutor		:=	.F.					    
				lRej			:=	.T.
				aNota		 	:= 	WsClassNew("NFES6")
				aNota:ID        := 	SPED050->NFE_ID
				aNota:NFE       := 	WsClassNew("NFEPROTOCOLO")
				If SPED050->MODALIDADE <> 5 .OR. Empty(SPED050->XML_DPEC)
			   		aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))
				Else
			   		aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_DPEC,SPED050->XML_SIG))
				EndIf						
				
				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150")
					
					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)
					
					nBytes 		+= 	Len(aNota:NFE:XMLPROT)
					lRej		:=	.F.
					lNfeAutor	:=	.T.
					
				EndIf

				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			

				If !Empty(SPED050->XML_SIGCAN)
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)
					
					nBytes += Len(aNota:NFECANCELADA:XML)
					
					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
						
						nBytes 	+= 	Len(aNota:NFECANCELADA:XMLPROT)
						lRej	:=	.F.
					EndIf

					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
						
						nBytes 	+= 	Len(aNota:NFECANCELADA:XMLPROT)
						lRej	:=	.F.
					EndIf

					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""

				EndIf
			
				If !Empty(SPED050->XML_DPEC)
					aNota:DPEC		        := WsClassNew("NFEPROTOCOLO")
					aNota:DPEC:XML		    := AllTrim(SPED050->XML_DPEC)
					
					nBytes += Len(aNota:DPEC:XML)
					
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID).AND. SPED050->STATUSDPEC == 6
						aNota:DPEC:PROTOCOLO       := SPED050->REG_DPEC
						lRej	:=	.F.								
					EndIf
					
					dbSelectArea("SPED054")
					dbSetOrder(3)
					
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124")
						aNota:DPEC:XMLPROT         := AllTrim(SPED054->XML_PROT)								
						nBytes 	+= 	Len(aNota:DPEC:XMLPROT)
					EndIf                        

					DEFAULT aNota:DPEC:PROTOCOLO   := ""
					DEFAULT aNota:DPEC:XMLPROT     := ""

				EndIf
			
				If lRej
					SPED054->(DbGoto((cAlias)->RECNO_054))
					
					cXmlRej	:=	"<protNFe>"
					cXmlRej	+=	"<infProt>"
					cXmlRej	+=	"<chNFe>"+AllTrim(SPED054->NFE_CHV)+"</chNFe>"
					cXmlRej	+=	"<cStat>"+AllTrim(SPED054->CSTAT_SEFR)+"</cStat>"
					cXmlRej	+=	"<xMotivo>"+TssNoAcento(AllTrim(SPED054->XMOT_SEFR))+"</xMotivo>"
					cXmlRej	+=	"</infProt>"
					cXmlRej	+=	"</protNFe>"
					
					aNota:REJ		:= WsClassNew("NFEPROTOCOLO")
					aNota:REJ:XML	:=	EncodeUTF8(AllTrim(cXmlRej))					
					
					nBytes += Len(EncodeUTF8(AllTrim(cXmlRej)))
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento de LOCK implementado devido a concorrencia entre o WF³
				//³   e as atualizacoes efetuadas por este servico.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If oJSON:Flag==1 .Or. oJSON:Flag==2
					//Atualizo o campo somente quando a sefaz der um posicionamento definitivo
					If (lRej .And. !Empty(AllTrim(SPED054->CSTAT_SEFR))) .Or.;	//Rejeicao da SEFAZ
						(!lRej .And. !Empty(SPED050->XML_DPEC)) .Or.;				//DPEC autorizado
						(!lRej .And. !Empty(SPED050->XML_SIGCAN)) .Or.;			//Cancelamento/Inutilizacao autorizada
						(!lRej .And. lNfeAutor)										//NF-e autorizada
						
						For nI := 1 To 3
							SPED054->(DbGoto((cAlias)->RECNO_054))
							If SPED054->(SimpleLock())
								RecLock("SPED054")
								If oJSON:Flag==1
									SPED054->TSMJOBEXP	:=	"S"

								ElseIf oJSON:Flag==2
									SPED054->TSMJOBEXP	:=	" "
								EndIf
								SPED054->(MsUnlock())
								Exit
							Else
								Sleep(1000*nI)
							EndIf
						Next nI
					EndIf
				EndIf

				If nBytes > 450000 .And. Len(STATUSNFES:Notas)>1
					Disarmtransaction()
					lExit := .T.
				EndIf
			

			End Transaction						
			MsUnlockAll()						

	// ElseIf para retorna as notas que nao estejam na SPED054
	ElseIf (cAlias)->RECNO_054==0										
		lNfeAutor		:=	.F.					    
		cCodigo         := ""
		cDescr			:= ""
		cChave			:= ""
		aNota		 	:= 	WsClassNew("NFES6")
		aNota:ID        := 	SPED050->NFE_ID
		aNota:NFE       := 	WsClassNew("NFEPROTOCOLO")								
	
		If SPED050->MODALIDADE <> 5 .OR. Empty(SPED050->XML_DPEC)
			aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))
		Else
			aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_DPEC,SPED050->XML_SIG))
		EndIf												
		nBytes += Len(aNota:NFE:XML)
		
		DEFAULT aNota:NFE:PROTOCOLO       := ""
		DEFAULT aNota:NFE:XMLPROT         := ""	
	
		If !Empty(SPED050->XML_SIGCAN)
			aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
			aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)
			DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
			DEFAULT aNota:NFECANCELADA:XMLPROT     := ""						
		EndIF	
		
		If !Empty(SPED050->XML_ERP)
			cChave := SubStr(SpedNfeId(SPED050->XML_ERP,"Id"),4)										
		ElseIf !Empty(SPED050->XML_CANC)				
			cChave := SubStr(SpedNfeId(SPED050->XML_SIGCANC,"Id"),4)
		EndIf					
		
		// Define as mensagens, seguindo sempre o mesmo padrao dos codigos e Mensagens da Funcao NFERecomendacao 					
		Do Case
			Case (SPED050->STATUSDPEC <> 0 .And.  SPED050->STATUSDPEC <= 3) .Or. SPED050->STATUS <= 3
				If SPED050->STATUSDPEC ==1 .OR. SPED050->STATUS ==1
					cCodigo := "TSS003"
					cDescr	:= "A Nfe ainda nao foi assinada  - aguarde a assinatura."
				ElseIf SPED050->STATUSDPEC ==2 .Or. SPED050->STATUS ==2
					cCodigo := "TSS004"
					cDescr	:= "Lote ainda nao transmitido, verifique o status da SEFAZ"
				ElseIf SPED050->STATUSDPEC ==3 .Or. SPED050->STATUS ==3 
					cCodigo := "TSS002"
					cDescr	:= "Nao foi possivel assinar a Nfe - entre em contato com o responsavel. "								
				EndIf                                                   
			Case SPED050->STATUS == 7 .And. SPED050->STATUSCANC == 1
				cCodigo := "TSS025"
				cDescr	:= "Cancelamento nao transmitido"											 	 						
		EndCase                              
								 	
		cXmlRej	:=	"<protNFe>"
		cXmlRej	+=	"<infProt>"
		cXmlRej	+=	"<chNFe>"+cChave+"</chNFe>"
		cXmlRej	+=	"<cStat>"+cCodigo+"</cStat>"
		cXmlRej	+=	"<xMotivo>"+cDescr+"</xMotivo>"
		cXmlRej	+=	"</infProt>"
		cXmlRej	+=	"</protNFe>"
		
		aNota:REJ		:= WsClassNew("NFEPROTOCOLO")
		aNota:REJ:XML	:=	EncodeUTF8(AllTrim(cXmlRej))				
		
		nBytes += Len(EncodeUTF8(AllTrim(cXmlRej)))
		
		aadd(STATUSNFES:Notas,aNota)
    EndIf

	If (!lExit)
		aadd(STATUSNFES:Notas,aNota)
	EndIf                
	dbSelectArea(cAlias)
	dbSkip()
EndDo

dbSelectArea(cAlias)
dbCloseArea()
dbSelectArea("SPED050")

MsUnlockAll()
DbCommitAll()

return STATUSNFES

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0055flagretxmlautfx

Valida Requisições do Processo TSProc0055flagretxmlautfx

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0055flagretxmlautfx(oJSON , cError)

	local STATUSNFES := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	If oJSON:Flag==1 .And. SPED054->(FieldPos("TSMJOBEXP"))==0
		cError :=	WS_PROC+CRLF+;
				"003 - Tratamento do flag de exportacao atraves do campo 'SPED054->TSMJOBEXP' nao contemplado. Atualizar SPED_FW02 em seu ambiente."

		lValid := .F.	
	EndIf

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0055", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0056getcodifauth

Processa requisição do Método getcodifauth do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0056getcodifauth(oJSON, cError, cReq_ID)

local RESPCODIFAUTH	:= NIL

local cErro			:= ""
local cAviso		:= ""

local lRetorno		:= .T.

local aRet			:= {}

private	oXMLCodif	:= {}

default cError		:= ""
default cReq_ID		:= ""

//Faz o Parser do XML passado
//Se houver necessidade futuramente de aumentar 
//o XML realizar a criação de um SCHEMA e validar na função
//ValidXmlCodif.

oXMLCodif := TSSXmlParser( oJSON:XmlCodif,"_",@cErro,@cAviso )

if !empty( cErro + cAviso )
	cError := "002 - XML do CODIF incorreto:"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Msg "+cErro+Chr(13)+Chr(10)+cAviso

	lRetorno := .F.
endif

if lRetorno .And. !ValidXmlCodif( oXMLCodif, @cErro )
	cError := cErro

	lRetorno := .F.							
endif	

If lRetorno

	RESPCODIFAUTH := WsClassNew("GETCODIFAUTHRET")

	cAmbiente	:= SubStr(SpedGetMv("MV_AMBIENTE",oJSON:ID_ENT,"2"),1,1)

	//Converte para o XML do CODIF, inicialmente funcionando para UF de MS	
	if !( SendCodif( SPED001->ID_ENT, SPED001->UF, oXMLCodif, @aRet ,@cErro, cAmbiente) )
		cError :=	WS_PROC+CRLF+;
					cErro

		lRetorno := .F.		
	endif

	If lRetorno
		RESPCODIFAUTH:codigo		:= aRet[01]	
		RESPCODIFAUTH:msg			:= aRet[02]
		RESPCODIFAUTH:codigoauth	:= aRet[03]
		RESPCODIFAUTH:ambiente		:= aRet[04]
	EndIf

EndIf

return RESPCODIFAUTH

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0056getcodifauth

Valida Requisições do Processo TSProc0056getcodifauth

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0056getcodifauth(oJSON , cError)

	local RESPCODIFAUTH := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0056", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0057getdadosnfeid

Processa requisição do Método getdadosnfeid do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0057getdadosnfeid(oJSON, cError, cReq_ID)

local NFEIDSAIDA	:= NIL

local nX			:= 0
local aTemp			:= {}
local aCampos		:= {}
local cAlias		:= GetNextAlias()
local cTabela		:= ""
local cDadoID		:= ""

local lRetorno		:= .T.

default cError		:= ""
default cReq_ID		:= ""

// Checa qual o tipo de dado requisitado e parametriza o alias e ID a ser utilizado
Do Case
	// NFE ou CTE
	Case oJSON:NFEIDEntrada:MODELO == "NFE" .Or. oJSON:NFEIDEntrada:MODELO == "CTE"
		//cAlias  := "SQLSPED050"
		cTabela := "SPED050"
		cDadoID := "rtrim(NFE_ID)"
		aCampos := {"AMBIENTE", "MODALIDADE", "STATUS", "STATUSCANC", "STATUSMAIL", "MODELO", "STATUSDPEC"}
	// NFSE
	Case oJSON:NFEIDEntrada:MODELO == "NFSE"
		//cAlias  := "SQLSPED051"
		cTabela := "SPED051"
		cDadoID := "rtrim(NFSE_ID)"
		aCampos := {"AMBIENTE", "MODALIDADE", "STATUS", "STATUSCANC", "STATUSMAIL", "MODELO"}
	// Tipo de dado invalido
	Otherwise
		cError :=	"004 - Tipo de dado requisitado invalido"

		lRetorno := .F.
EndCase

If lRetorno
	// Checa qual tipo de separacao entre IDs foi utilizada
	Do Case
		// Range
		Case oJSON:NFEIDEntrada:TYPESEP == 1 .And. !Empty(oJSON:NFEIDEntrada:SEPARATOR) .And. At(oJSON:NFEIDEntrada:SEPARATOR, oJSON:NFEIDEntrada:ID) > 0
			aTemp := StrToKarr(oJSON:NFEIDEntrada:ID, oJSON:NFEIDEntrada:SEPARATOR)
			// Checa se foram passadas duas entidades ao range
			If Empty(aTemp[1]) .Or. Empty(aTemp[2])
				cError := "003 - Parametros da separacao entre ID dos dados invalidos"

				lRetorno := .F.
			EndIf
			cWhere := " (ID_ENT = '" + oJSON:ID_ENT + "' And " + cDadoID + " >= '" + aTemp[1] + "' And " + cDadoID + " <= '" + aTemp[2] + "') "
		// Parser
		Case oJSON:NFEIDEntrada:TYPESEP == 2 .And. !Empty(oJSON:NFEIDEntrada:SEPARATOR) .And. At(oJSON:NFEIDEntrada:SEPARATOR, oJSON:NFEIDEntrada:ID) > 0
			aTemp := StrToKarr(oJSON:NFEIDEntrada:ID, oJSON:NFEIDEntrada:SEPARATOR)
			cWhere := " (ID_ENT = '" + oJSON:ID_ENT + "' And ("
			For nX := 1 To Len(aTemp)
				If nX <> 1
					cWhere := cWhere + " Or " + cDadoID + " = '" + aTemp[nX] + "' "
				Else
					cWhere := cWhere + " " + cDadoID + " = '" + aTemp[nX] + "' "
				EndIf
			Next nX
			cWhere := cWhere + ")) "
		// Single
		Case oJSON:NFEIDEntrada:TYPESEP == 3
			cWhere := " ID_ENT = '" + oJSON:ID_ENT + "' And " + cDadoID + " = '" + oJSON:NFEIDEntrada:ID + "' "
		// Tipo de separacao invalida
		Otherwise
			cError := "003 - Parametros da separacao entre ID dos dados invalidos"

			lRetorno := .F.
	EndCase

	If lRetorno
		// Evita aspas automaticas na expressao SQL
		aTemp := {}
		aADD(aTemp, "%" + cTabela + "%")
		aADD(aTemp, "%" + cWhere + "%")
		aADD(aTemp, "%" + cDadoID + "%")

		BeginSql Alias cAlias
			Select *
			From %Exp:aTemp[1]%
			Where %Exp:aTemp[2]%
			Order By ID_ENT, %Exp:aTemp[3]% Asc
		EndSql
		dbSelectArea(cAlias)
		DbGotop()

		// Checa se existem registros
		If ((cAlias)->(Eof()))
			cError := "001 - Não foi encontrado nenhum dado parametrizado"

			lRetorno := .F.
		EndIf

		If lRetorno
			NFEIDSAIDA := {}

			While !((cAlias)->(Eof()))

				aADD(NFEIDSAIDA, WsClassNew("NFEIDSAI"))
				aTail(NFEIDSAIDA):ID        := AllTrim(((cAlias)->(&cDadoID)))
				aTail(NFEIDSAIDA):CMPSTRUCT := {}

				For nX := 1 To Len(aCampos)

					aADD(aTail(NFEIDSAIDA):CMPSTRUCT, WsClassNew("CAMPO"))

					aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPNAME  := AllTrim(aCampos[nX])

					aTemp := TSSRetFieldStruct(cTabela, aCampos[nX], .T.)
					aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPDESCR := AllTrim(aTemp[1][TSSFIELDTITLE])

					Do Case
						Case ValType(((cAlias)->(&(aCampos[nX])))) == "D"
							aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPVALUE := AllTrim(DToS(((cAlias)->(&(aCampos[nX])))))
						Case ValType(((cAlias)->(&(aCampos[nX])))) == "N"
							aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPVALUE := AllTrim(Str(((cAlias)->(&(aCampos[nX])))))
						Case ValType(((cAlias)->(&(aCampos[nX])))) == "C"
							aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPVALUE := AllTrim(((cAlias)->(&(aCampos[nX]))))
						Otherwise
							aTail(aTail(NFEIDSAIDA):CMPSTRUCT):CMPVALUE := ""
					EndCase

				Next nX

				dbSkip()
			EndDo
		EndIf

		(cAlias)->(dbCloseArea())

	EndIf
EndIf

return NFEIDSAIDA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0057getdadosnfeid

Valida Requisições do Processo TSProc0057getdadosnfeid

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0057getdadosnfeid(oJSON , cError)

	local NFEIDSAIDA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0057", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0058monitordocumentos

Processa requisição do Método monitordocumentos do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0058monitordocumentos(oJSON, cError, cReq_ID, oRetCloud)

local MONITOR			:= {}

default cError			:= ""
default cReq_ID			:= ""
default	oJSON:Modelo	:= ""

//aadd(MONITOR,WsClassNew("MONITORNFE"))

MonitorNfe(oJSON:Id_Ent, oJSON:Modelo, , , oJSON:loteDocs:docsId, @MONITOR, oRetCloud )

return MONITOR

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0058monitordocumentos

Valida Requisições do Processo TSProc0058monitordocumentos

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0058monitordocumentos(oJSON , cError)

	local MONITOR := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0058", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0059monitorfaixa

Processa requisição do Método monitorfaixa do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0059monitorfaixa(oJSON, cError, cReq_ID, oRetCloud)

local MONITOR	:= {}

default cError	:= ""
default cReq_ID	:= ""

aadd(MONITOR,WsClassNew("MONITORNFE"))

MonitorNfe(oJSON:Id_Ent, oJSON:Modelo, oJSON:IdInicial, oJSON:IdFinal, , @MONITOR, oRetCloud )

return MONITOR

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0059monitorfaixa

Valida Requisições do Processo TSProc0059monitorfaixa

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0059monitorfaixa(oJSON , cError)

	local MONITOR := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0059", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0060monitorfx

Processa requisição do Método monitorfx do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0060monitorfx(oJSON, cError, cReq_ID, oRetCloud)

	Local cAlias    := GetNextAlias()
	Local cCompQuery:= ""
	Local cFuncMSG  := ""
	Local cWhere	:= ""
	Local aQuebra   := {}
	Local lSkip     := .F.
	Local lRetorno  := .T.
	Local lCpoColab	:= .F.
	Local nEspera   := 0
	Local nX        := 0
	Local nY        := 0
	Local lMySql	:= .F.
	
	Default	oJSON:Modelo	:= ""
	default cError	:= ""
	default cReq_ID	:= ""
	
	lMySql := "MYSQL" $ TcGetDB()
	nEspera := Val(SpedGetMV("MV_CFGTIME",oJSON:ID_ENT))/60/60

	cCompQuery := "%"
	If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
		cCompQuery	+=	",NFE.PATHIMPRE,NFE.NRVIAS,NFE.FRENTVERS"
	EndIf
	
	If SPED050->(FieldPos("TOTVSCOLAB"))>0
		cCompQuery += ",NFE.TOTVSCOLAB"
		lCpoColab := .T.				
	EndIF
	
	If !lMySql
		cCompQuery += ",CAST(LOTE.LOTE AS DECIMAL(20)) AS LOTENUM"
	Else
		cCompQuery += ",LOTE.LOTE AS LOTENUM"
	EndIf
	
	
	cCompQuery += "%"
	
	// Verificar o modelo desejado
	if !empty( oJSON:Modelo )
		cWhere	:= " NFE.MODELO = '" + allTrim( oJSON:Modelo ) + "' "
	else
		cWhere	:= " 1 = 1 " // Expressão para sempre retornar verdadeiro para não falhar na concatenção de expressões do where
	endif
	
	if isLocalBroker()
		cWhere += " AND NFE.MODALIDADE = 2 "
	else 
		cWhere += " AND 1 = 1 "
	endif

	cWhere	:= "%" + cWhere + "%"
	BeginSql Alias cAlias
		SELECT NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.STATUSDPEC,NFE.MODELO,NFE.R_E_C_N_O_,
			LOTE.LOTE,LOTE.RECIBO_SEF,LOTE.DATE_LOTE,LOTE.TIME_LOTE,LOTE.CSTAT_SEF,LOTE.XMOT_SEF,
			LOTE.DTREC_SEF,LOTE.HRREC_SEF,LOTE.CSTAT_SEFR,LOTE.XMOT_SEFR,LOTE.STATUS AS STATUSLOTE,LOTE.TEMPO_SEF,LOTE.RECIBO_NSE,
			LOTEXNFE.CSTAT_SEFR AS CSTAT_NFE,LOTEXNFE.XMOT_SEFR AS XMOT_NFE,LOTEXNFE.DTREC_SEFR,LOTEXNFE.HRREC_SEFR
			%Exp:cCompQuery%
			
		FROM SPED050 NFE 
			LEFT JOIN SPED054 LOTEXNFE 
					ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
						LOTEXNFE.NFE_ID = NFE.NFE_ID AND
						(LOTEXNFE.CSTAT_SEFR <> ' ' OR 
						LOTEXNFE.XMOT_SEFR <> ' ')AND
						LOTEXNFE.%NOTDEL%
			LEFT JOIN SPED052 LOTE
					ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
						LOTE.LOTE   = LOTEXNFE.LOTE AND
						LOTE.%NOTDEL%
		WHERE 
		NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE.NFE_ID >= %Exp:oJSON:IdInicial% AND
		NFE.NFE_ID <= %Exp:oJSON:IdFinal% AND
		%Exp:cWhere% AND
		NFE.%NOTDEL%
		ORDER BY NFE.ID_ENT,NFE.NFE_ID DESC, LOTENUM
	EndSql
	TcSetField(cAlias,"DATE_NFE"  ,"D",008,0)
	TcSetField(cAlias,"DATE_LOTE" ,"D",008,0)
	TcSetField(cAlias,"DTREC_SEF" ,"D",008,0)
	TcSetField(cAlias,"DTREC_SEFR","D",008,0)
	TcSetField(cAlias,"RECIBO_SEF","N",018,0)
	TcSetField(cAlias,"TEMPO_SEF" ,"N",018,0)
	TcSetField(cAlias,"NRVIAS" ,"N",018,0)
	
	if oRetCloud <> nil
		oJSON:Monitor := oRetCloud
	else
		oJSON:Monitor := {}
	endif		
	
	DbSelectArea(cAlias)
	DbGoTop()
	While !(cAlias)->(Eof())
		//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
		if( aScan( oJSON:Monitor, {|x| alltrim(x:id) == alltrim((cAlias)->NFE_ID) } ) <> 0 )
			dbSelectArea(cAlias)
			dbSkip()
			loop
		endif

   		If lCpoColab .And. "TC" $ (cAlias)->TOTVSCOLAB .And. FindFunction("NfeNeoReco")
			cFuncMSG := "NfeNeoReco"
		Else
			cFuncMSG := "NfeRecomendacao"					
		EndIf 
		bBloco := "{|| " + cFuncMSG + "(cAlias) }"
		aQuebra := {(cAlias)->ID_ENT,(cAlias)->NFE_ID,""}
		lSkip   := .F.
		
		aadd(oJSON:Monitor,WsClassNew("MONITORNFE"))
		nX++
		nY++
		oJSON:Monitor[nX]:ID           := RTrim((cAlias)->NFE_ID)
		oJSON:Monitor[nX]:PROTOCOLO    := (cAlias)->NFE_PROT
		oJSON:Monitor[nX]:AMBIENTE     := (cAlias)->AMBIENTE
		oJSON:Monitor[nX]:MODALIDADE   := (cAlias)->MODALIDADE
		oJSON:Monitor[nX]:ERRO         := {}
		
		If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
			oJSON:Monitor[nX]:PATHIMPRESSAO:= (cAlias)->PATHIMPRE
			oJSON:Monitor[nX]:NUMERO_VIAS  := (cAlias)->NRVIAS
			oJSON:Monitor[nX]:FRENTE_VERSO := (cAlias)->FRENTVERS
		Else
			oJSON:Monitor[nX]:PATHIMPRESSAO:= ""
			oJSON:Monitor[nX]:NUMERO_VIAS  := 1
			oJSON:Monitor[nX]:FRENTE_VERSO := "1"
		EndIf
					
		While !(cAlias)->(Eof()) .And.;
			aQuebra[1] == (cAlias)->ID_ENT .And.;
			aQuebra[2] == (cAlias)->NFE_ID
			
			aQuebra := {aQuebra[1],aQuebra[2],(cAlias)->LOTE}
						
			While !(cAlias)->(Eof()) .And.;
				aQuebra[1] == (cAlias)->ID_ENT .And.;
				aQuebra[2] == (cAlias)->NFE_ID .And.;
				aQuebra[3] == (cAlias)->LOTE
													
				Do Case
					Case !Empty((cAlias)->DTREC_SEFR)
						oJSON:Monitor[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEFR,(cAlias)->HRREC_SEFR),0),3)
					Case !Empty((cAlias)->DTREC_SEF)
						oJSON:Monitor[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEF,(cAlias)->HRREC_SEF),0),3)
					Case !Empty((cAlias)->DATE_LOTE)
						oJSON:Monitor[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DATE_LOTE,(cAlias)->TIME_LOTE),0),3)
					OtherWise
						oJSON:Monitor[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,Date(),Time()),0),3)
				EndCase	
				oJSON:Monitor[nX]:TEMPOMEDIOSEF:= (cAlias)->TEMPO_SEF
				oJSON:Monitor[nX]:RECOMENDACAO := Eval(&bBloco)
				oJSON:Monitor[nX]:MODELO		:= ( cAlias )->MODELO
				
				aadd(oJSON:Monitor[nX]:ERRO,WsClassNew("LOTENFE"))
				nY++
				Atail(oJSON:Monitor[nX]:ERRO):LOTE         := Val((cAlias)->LOTE)
				Atail(oJSON:Monitor[nX]:ERRO):DATALOTE     := (cAlias)->DATE_LOTE
				Atail(oJSON:Monitor[nX]:ERRO):HORALOTE     := (cAlias)->TIME_LOTE
				Atail(oJSON:Monitor[nX]:ERRO):RECIBOSEFAZ  := (cAlias)->RECIBO_SEF
				Atail(oJSON:Monitor[nX]:ERRO):CODENVLOTE   := (cAlias)->CSTAT_SEF
				Atail(oJSON:Monitor[nX]:ERRO):MSGENVLOTE   := AllTrim((cAlias)->XMOT_SEF)
				Atail(oJSON:Monitor[nX]:ERRO):CODRETRECIBO := (cAlias)->CSTAT_SEFR
				Atail(oJSON:Monitor[nX]:ERRO):MSGRETRECIBO := AllTrim((cAlias)->XMOT_SEFR)
				Atail(oJSON:Monitor[nX]:ERRO):CODRETNFE    := (cAlias)->CSTAT_NFE
				Atail(oJSON:Monitor[nX]:ERRO):MSGRETNFE    := AllTrim((cAlias)->XMOT_NFE)
					
				DbSelectArea(cAlias)
				DbSkip()
				lSkip := .T.			
			EndDo
			If !lSkip				
				oJSON:Monitor[nX]:RECOMENDACAO := Eval(&bBloco)
				lSkip := .T.
				DbSelectArea(cAlias)
				DbSkip()
			EndIf
		EndDo
		If !lSkip				
			oJSON:Monitor[nX]:RECOMENDACAO := Eval(&bBloco)					
			DbSelectArea(cAlias)
			DbSkip()
		EndIf
		If nY >= 400
			Exit
		EndIf
	EndDo
	DbSelectArea(cAlias)
	dbCloseArea()
	DbSelectArea("SPED050")		

	FinishNfeSped()

return oJSON:MONITOR

function TSVal0060monitorfx(oJSON , cError)

	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0060", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0061monitorfxnse

Processa requisição do Método monitorfxnse do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0061monitorfxnse(oJSON, cError, cReq_ID, oRetCloud)

local MONITORSERV	:= {}

Local cAlias		:= GetNextAlias()
Local aQuebra		:= {}
Local lSkip			:= .F.
Local nEspera		:= 0
Local nX			:= 0
Local nY			:= 0

local cWhere		:= ""

default cError		:= ""
default cReq_ID		:= ""

	if isLocalBroker()
		cWhere += " NFE.MODALIDADE = 2 "
	else 
		cWhere += " 1 = 1 "
	endif
	cWhere := "%" + cWhere + "%"

BeginSql Alias cAlias
	SELECT NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.R_E_C_N_O_,
		LOTE.LOTE,LOTE.RECIBO_SEF,LOTE.DATE_LOTE,LOTE.TIME_LOTE,LOTE.CSTAT_SEF,LOTE.XMOT_SEF,NFE.STATUSDPEC,
		LOTE.DTREC_SEF,LOTE.HRREC_SEF,LOTE.CSTAT_SEFR,LOTE.XMOT_SEFR,LOTE.STATUS AS STATUSLOTE,LOTE.TEMPO_SEF,
		LOTEXNFE.CSTAT_SEFR AS CSTAT_NFE,LOTEXNFE.XMOT_SEFR AS XMOT_NFE,LOTEXNFE.DTREC_SEFR,LOTEXNFE.HRREC_SEFR,
		NFE.MODELO,NFE.NUM_NSE,LOTE.RECIBO_NSE,LOTE.XML_ERROS,LOTE.R_E_C_N_O_ AS LOTERECNO

	FROM SPED050 NFE 
		LEFT JOIN SPED054 LOTEXNFE 
				ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
					LOTEXNFE.NFE_ID = NFE.NFE_ID AND
					LOTEXNFE.%NOTDEL%
		LEFT JOIN SPED052 LOTE
				ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
					LOTE.LOTE   = LOTEXNFE.LOTE AND
					LOTE.%NOTDEL%
	WHERE 
	NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
	NFE.NFE_ID >= %Exp:oJSON:IdInicial% AND
	NFE.NFE_ID <= %Exp:oJSON:IdFinal% AND
	%Exp:cWhere% AND	
	NFE.%NOTDEL%
	ORDER BY NFE.ID_ENT,NFE.NFE_ID,LOTERECNO
EndSql
TcSetField(cAlias,"DATE_NFE"  ,"D",008,0)
TcSetField(cAlias,"DATE_LOTE" ,"D",008,0)
TcSetField(cAlias,"DTREC_SEF" ,"D",008,0)
TcSetField(cAlias,"DTREC_SEFR","D",008,0)
TcSetField(cAlias,"RECIBO_SEF","N",018,0)
TcSetField(cAlias,"TEMPO_SEF" ,"N",018,0)

if(oRetCloud <> nil)
	MONITORSERV := oRetCloud

else
	MONITORSERV := {}

endif		

DbSelectArea(cAlias)
DbGoTop()
While !(cAlias)->(Eof())


	//QUANDO PROCESSADO PELA DLL, CONSIDERA RETORNO DO CLOUD
	if( aScan( MONITORSERV, {|x| alltrim(x:id) == alltrim((cAlias)->NFE_ID) } ) <> 0 )
		(cAlias)->(dbSkip())
		loop
	endif


	aQuebra := {(cAlias)->ID_ENT,(cAlias)->NFE_ID,""}
	lSkip   := .F.

	aadd(MONITORSERV,WsClassNew("MONITORNSE"))
	nX++
	nY++
	MONITORSERV[nX]:ID           := RTrim((cAlias)->NFE_ID)
	MONITORSERV[nX]:PROTOCOLO    := (cAlias)->NFE_PROT
	MONITORSERV[nX]:NUMNSE       := (cAlias)->NUM_NSE
	MONITORSERV[nX]:AMBIENTE     := (cAlias)->AMBIENTE
	MONITORSERV[nX]:MODALIDADE   := (cAlias)->MODALIDADE
	MONITORSERV[nX]:ERRO         := {}

	While !(cAlias)->(Eof()) .And.;
		aQuebra[1] == (cAlias)->ID_ENT .And.;
		aQuebra[2] == (cAlias)->NFE_ID

		aQuebra := {aQuebra[1],aQuebra[2],(cAlias)->LOTE}

		While !(cAlias)->(Eof()) .And.;
			aQuebra[1] == (cAlias)->ID_ENT .And.;
			aQuebra[2] == (cAlias)->NFE_ID .And.;
			aQuebra[3] == (cAlias)->LOTE

			Do Case
				Case !Empty((cAlias)->DTREC_SEFR)
					MONITORSERV[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEFR,(cAlias)->HRREC_SEFR),0),3)
				Case !Empty((cAlias)->DTREC_SEF)
					MONITORSERV[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEF,(cAlias)->HRREC_SEF),0),3)
				Case !Empty((cAlias)->DATE_LOTE)
					MONITORSERV[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DATE_LOTE,(cAlias)->TIME_LOTE),0),3)
				OtherWise
					MONITORSERV[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,Date(),Time()),0),3)
			EndCase	
			MONITORSERV[nX]:TEMPOMEDIOSEF:= (cAlias)->TEMPO_SEF
			MONITORSERV[nX]:RECOMENDACAO := NfeRecomendacao(cAlias)

			aadd(MONITORSERV[nX]:ERRO,WsClassNew("LOTENSE"))
			nY++
			Atail(MONITORSERV[nX]:ERRO):LOTE         := Val((cAlias)->LOTE)
			Atail(MONITORSERV[nX]:ERRO):DATALOTE     := (cAlias)->DATE_LOTE
			Atail(MONITORSERV[nX]:ERRO):HORALOTE     := (cAlias)->TIME_LOTE
			Atail(MONITORSERV[nX]:ERRO):RECIBOSEFAZ  := (cAlias)->RECIBO_NSE
			Atail(MONITORSERV[nX]:ERRO):CODENVLOTE   := (cAlias)->CSTAT_SEF
			Atail(MONITORSERV[nX]:ERRO):MSGENVLOTE   := AllTrim((cAlias)->XMOT_SEF)
			Atail(MONITORSERV[nX]:ERRO):CODRETRECIBO := (cAlias)->CSTAT_SEFR
			Atail(MONITORSERV[nX]:ERRO):MSGRETRECIBO := AllTrim((cAlias)->XMOT_SEFR)
			Atail(MONITORSERV[nX]:ERRO):CODRETNFE    := (cAlias)->CSTAT_NFE

			If  (cAlias)->MODELO == "56" 
				dbSelectArea("SPED052")
				SPED052->(dbSetOrder(1))
				SPED052->(DbGoto((cAlias)->LOTERECNO ))
				Atail(MONITORSERV[nX]:ERRO):MSGRETNFE    := IIf(!Empty(AllTrim(SPED052->XML_ERROS)),AllTrim(SPED052->XML_ERROS),AllTrim((cAlias)->XMOT_NFE))
			Else
				Atail(MONITORSERV[nX]:ERRO):MSGRETNFE    := AllTrim((cAlias)->XMOT_NFE)
			EndIf

			DbSelectArea(cAlias)
			DbSkip()
			lSkip := .T.			
		EndDo
		If !lSkip				
			MONITORSERV[nX]:RECOMENDACAO := NfeRecomendacao(cAlias)
			lSkip := .T.
			DbSelectArea(cAlias)
			DbSkip()
		EndIf
	EndDo
	If !lSkip				
		MONITORSERV[nX]:RECOMENDACAO := NfeRecomendacao(cAlias)					
		DbSelectArea(cAlias)
		DbSkip()
	EndIf
	If nY >= 400
		Exit
	EndIf
EndDo
DbSelectArea(cAlias)
dbCloseArea()
DbSelectArea("SPED050")

return MONITORSERV

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval006monitorfxnse

Valida Requisições do Processo TSProc0061monitorfxnse

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0061monitorfxnse(oJSON , cError)

	local MONITORSERV := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0061", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0062monitorsefaz

Processa requisição do Método monitorsefaz do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0062monitorsefaz(oJSON, cError, cReq_ID)

local STATUSSEFAZ	:= ""

Local aNfe       	:= {}
	
Local cErro      	:= ""
Local cAviso     	:= "" 
Local cTempoMedio	:= "0"
Local cMensagem  	:= ""
Local cURL       	:= ""

Local nEspera    	:= 0
Local nModalidade	:= 0 

Local lExecConsult	:= .F.	
Local lReclock		:= .F.  
Local lOk			:= .F.
local lCont         := .F.
local nStatusRet	:= 0
	
Local oWsNfe        

Private oXmlResult

Default cError		:= ""
Default cReq_ID		:= ""

nEspera     := Val(SpedGetMV("MV_CFGTIME",oJSON:ID_ENT))
nModalidade := Val(SubStr(SpedGetMv("MV_MODALID",oJSON:ID_ENT),1,1))

If nModalidade = 5 
	nModalidade := 2
EndIF

SPED070->(dbSetOrder(1))

lExecConsult	:= .F. 

If ( SPED070->(dbSeek(oJSON:ID_ENT+"  "+PadR(SpedGetMv("MV_VERSAO",oJSON:ID_ENT),6)+"55"+SubStr(SpedGetMv("MV_AMBIENTE",oJSON:ID_ENT),1,1)) ) )
	If ( (Seconds() - Val(SPED070->TIMESTATUS)) >= 180 .or. (Seconds() - Val(SPED070->TIMESTATUS)) < -180 )
		lExecConsult	:= .T.
		lReclock		:= .F.
	EndIf                     
Else
	lExecConsult	:= .T.
	lReclock		:= .T.
EndIf		

//Executa o servico de status
If ( lExecConsult )
	aNfe   := NfeStatusSEF(oJSON:ID_ENT,,,IIF(nModalidade=5 .Or. nModalidade=7,"2","" ))		
	oWsNfe := WSNfeStatusServico():New()
	oWsNfe:_URL := cURL := aNFe[3]
	oWsNfe:cnfeCabecMsg := aNFe[1]
	oWsNfe:cnfeDadosMsg := aNFe[2]  

	lOk		:= tssExecWSRet( oWsNfe , "nfeStatusServicoNF" , oJSON:ID_ENT )

	If ( oWsNfe:cnfeStatusServicoNFResult <> NIL )
		cXml	:= EncodeUTF8(oWsNfe:cnfeStatusServicoNFResult)
	EndIf
Else
	lOk 	:= .T.
	cXml	:= SPED070->XML_STATUS
EndIf  

If lOk
	oXmlResult := TSSXmlParser(cXml,"_",@cAviso,@cErro)
	If Empty(cAviso) .And. Empty(cErro)
		STATUSSEFAZ := "Versão da mensagem: "+oXmlResult:_RETCONSSTATSERV:_versao:TEXT+CRLF
		STATUSSEFAZ += "Código do status: "+oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT+" - "+GetMsgSef(oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT)+CRLF
		If oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT$'107,289,226'
			If Type("oXmlResult:_RETCONSSTATSERV:_CUF")=="O"
				If GetUFCode(oXmlResult:_RETCONSSTATSERV:_CUF:TEXT,.T.)<>SPED001->UF
					STATUSSEFAZ += "UF: "+GetUFCode(oXmlResult:_RETCONSSTATSERV:_CUF:TEXT,.T.)+"("+SPED001->UF+")"+CRLF
				Else
					STATUSSEFAZ += "UF: "+GetUFCode(oXmlResult:_RETCONSSTATSERV:_CUF:TEXT,.T.)+CRLF
				EndIf
			EndIf
			If Type("oXmlResult:_RETCONSSTATSERV:_TMED")=="O"
				STATUSSEFAZ += "Tempo médio(seg): "+oXmlResult:_RETCONSSTATSERV:_TMED:TEXT+CRLF
				cTempoMedio := oXmlResult:_RETCONSSTATSERV:_TMED:TEXT
			EndIf
		EndIf
		STATUSSEFAZ += "Motivo: "+oXmlResult:_RETCONSSTATSERV:_XMOTIVO:TEXT+CRLF
		If Type("oXmlResult:_RETCONSSTATSERV:_XOBS:TEXT")<>"U" .And. !Empty(oXmlResult:_RETCONSSTATSERV:_XOBS:TEXT)
			STATUSSEFAZ += "Observacao: "+oXmlResult:_RETCONSSTATSERV:_XOBS:TEXT+CRLF
		EndIf
		Do Case
			Case oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT$'107,289,226' .And. Val(cTempoMedio)>=nEspera
				If nModalidade == 1 .And. nModalidade == 4 .Or. nModalidade == 6
					STATUSSEFAZ += "Sugestão Totvs: "+"Entrar em contigência"+" - "+"tempo de espera acima do limite"
				Else
					STATUSSEFAZ += "Sugestão Totvs: "+"Permanecer em contigência"+" - "+"tempo de espera acima do limite"
				EndIf
			    
			    lCont := .T.
			    
			Case AllTrim(oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT) $ "238,239,215"
				STATUSSEFAZ += "Sugestão Totvs: "+"Verifique a versão do layout da NFe"
			Case !AllTrim(oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT) $ "107,289,226"
				If nModalidade == 1 .Or. nModalidade == 6
					STATUSSEFAZ += "Sugestão Totvs: "+"Autorizada operação em contigência"
				Else
					STATUSSEFAZ += "Sugestão Totvs: "+"Permanecer em contigência"
				EndIf
				
				lCont := .T.
				
			Case oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT $ "107,289,226"
				If nModalidade == 2 .Or. nModalidade == 7
					STATUSSEFAZ += "Sugestão Totvs: "+"Sair da contigência"
				EndIf
		EndCase
	Else
		STATUSSEFAZ := ""
		STATUSSEFAZ += "Codigo do Status: 999 -  Erro na SEFAZ: "+AllTrim(cAviso)+" "+AllTrim(cErro)+CRLF
		STATUSSEFAZ += "UF: "+IIF(nModalidade == 6,"RS",SPED001->UF+CRLF)
		STATUSSEFAZ += "Sugestão Totvs: Contacte a Totvs e comunique o codigo do status"+CRLF				
	EndIf

	SetDocLog( oJSON:ID_ENT, cXml, lReclock, .F. , PadR(SpedGetMv("MV_VERSAO",oJSON:ID_ENT),6), "55", SubStr(SpedGetMv("MV_AMBIENTE",oJSON:ID_ENT),1,1) )			

Else			
	cMensagem	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	nStatusRet	:= HttpGetStatus(nStatusRet)

	Do Case
		Case "WSCERR044" $ cMensagem .Or. nStatusRet == 0
			STATUSSEFAZ += "Codigo do Status: 999 -  "+"Falha de comunicação (Acesso a internet)"+" "+"URL:"+cURL+CRLF
		Case nStatusRet == 403 .Or. nStatusRet == 14
			STATUSSEFAZ += "Codigo do Status: 999 -  "+"Falha na comunicação (Certificado Digital recusado)"+CRLF
		Case ("WSCERR047" $ cMensagem .Or. "WSCERR064" $ cMensagem .Or. "WSCERR065" $ cMensagem) .And. nStatusRet ==200
			STATUSSEFAZ += "Codigo do Status: 999 -  "+"Bloqueio de transmissão (Proxy ou Firewall)"+" "+"URL:"+cURL+CRLF
		Case nStatusRet >= 500 .And. nStatusRet < 600
			STATUSSEFAZ += "Codigo do Status: 999 -  "+"Falha no servidor da SEFAZ"+" "+"URL:"+cURL+CRLF
		OtherWise
			STATUSSEFAZ += "Codigo do Status: 999 -  Falha não mapeada"+" "+"URL:"+cURL+CRLF
	EndCase			
	STATUSSEFAZ += "UF: "+ IIF(nModalidade == 6,"RS",SPED001->UF+CRLF)
	If nModalidade == 1 .Or. nModalidade == 6
		STATUSSEFAZ += "Sugestão Totvs: Autorizada operação contigência"
	Else
		STATUSSEFAZ += "Sugestão Totvs: "+"Permanecer em contigência"
	EndIf
EndIf


//CONTINGENCIA AUTOMATICA
if(lCont)
    
    if( tssAutoCont(oJSON:ID_ENT, "55") )    

        //REFAZ A REMESSA DOS DOCUMENTOS PENDENTES DE TRANSMISSÃO NA BASE DE DADOS 
        TSSConvProc(oJSON:ID_ENT, "55")		

    endif

elseif(lOk)
    checkAutoCont(.F.)

endif

return STATUSSEFAZ

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0062monitorsefaz

Valida Requisições do Processo TSProc0062monitorsefaz

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0062monitorsefaz(oJSON , cError)

	local STATUSSEFAZ := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0062", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0063monitorsefazmodelo

Processa requisição do Método monitorsefazmodelo do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0063monitorsefazmodelo(oJSON, cError, cReq_ID)

local STATUSSEFAZMODELO := {}
Local aModelos			:= {"55","57","58","65"}

Local nX				:= 0

Default cError			:= ""
Default cReq_ID			:= ""

SPED070->(dbSetOrder(1))

aStatusSef := TSSStatusSefaz(oJSON:ID_ENT, aModelos)

for nX := 1 to Len(aStatusSef)

	aadd(STATUSSEFAZMODELO,WsClassNew("MONITORStatusSefazModelo"))

	Atail(STATUSSEFAZMODELO):Modelo			:= aStatusSef[nX][01]
	Atail(STATUSSEFAZMODELO):VERSAOMENSAGEM	:= aStatusSef[nX][02]
	Atail(STATUSSEFAZMODELO):STATUSCODIGO	:= aStatusSef[nX][03]
	Atail(STATUSSEFAZMODELO):STATUSMENSAGEM	:= aStatusSef[nX][04]
	Atail(STATUSSEFAZMODELO):UFORIGEM		:= aStatusSef[nX][05]
	Atail(STATUSSEFAZMODELO):UFRESPOSTA		:= aStatusSef[nX][06]
	Atail(STATUSSEFAZMODELO):TEMPOMEDIOSEF	:= aStatusSef[nX][07]
	Atail(STATUSSEFAZMODELO):MOTIVO			:= aStatusSef[nX][08]
	Atail(STATUSSEFAZMODELO):OBSERVACAO		:= aStatusSef[nX][09]
	Atail(STATUSSEFAZMODELO):SUGESTAO		:= aStatusSef[nX][10]
	Atail(STATUSSEFAZMODELO):LOGAUDITORIA	:= aStatusSef[nX][11]				
    
    
    //CONTINGENCIA AUTOMATICA
    if( aStatusSef[nX][1] == "55" )


       //VOLTAR PARA <> 999 . APENAS TESTE
        if( aStatusSef[nX][03] <> "999")
            
            //ENTRA EM CONTINGENCIA AUTOMATICA
            if( (!aStatusSef[nX][03]  $ "107|289|226") .or. ( aStatusSef[nX][07] >= val(SpedGetMV("MV_CFGTIME", oJSON:ID_ENT)) ) )    
                
                if ( tssAutoCont(oJSON:ID_ENT, "55") )
                    //REFAZ A REMESSA DOS DOCUMENTOS PENDENTES DE TRANSMISSÃO NA BASE DE DADOS 
                    TSSConvProc(oJSON:ID_ENT, "55")
                
                endif    	    

             else             
                //RETORNA A MODALIDADE NORMAL                                        
                checkAutoCont(.F.)
             
             endif    

         endif
    
    endif

Next nX

return STATUSSEFAZMODELO

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0063monitorsefazmodelo

Valida Requisições do Processo TSProc0063monitorsefazmodelo

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0063monitorsefazmodelo(oJSON , cError)

	local STATUSSEFAZMODELO := ""
	local cMsgUser		:= ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.
	local lTotvsColab	:= .F.

	lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0063", @cError)

	if( lValid )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o servico de status                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( SpedGetMV("MV_TOTVSCO",oJSON:ID_ENT,"N") == "S" )
			cDocsCol:=SpedGetMV("MV_DOCSCOL",oJSON:ID_ENT,"0")
			lTotvsColab := .T.            
			cTCField	:= "TC"
		Else
			cTCField	:= "  "			
		EndIf

		if lTotvsColab .And. !( tcHttpUser( oJSON:ID_ENT, "", .T.,,@cMsgUser) )
			cError :=	WS_PROC+CRLF+;
					"003 - "+cMsgUser

			lRetorno := .F.
		EndIf
	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0064monitortempo

Processa requisição do Método monitortempo do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0064monitortempo(oJSON, cError, cReq_ID, oRetCloud)

local MONITOR	:= {}
local aQuebra   := {}

local nX        := 0
local nY        := 0

local dDataIni  := Date()

local cHoraIni  := Time()
local cAlias    := GetNextAlias()
local cCampos	:= "%%"
local cFuncMSG  := ""

local lSkip     := .F.
local lMySql	:= .F.

local cWhere	:= ""

Default cError	:= ""
Default cReq_ID	:= ""

lMySql := "MYSQL" $ TcGetDB()

SomaDiaHor(@dDataIni,@cHoraIni,-1*(oJSON:Intervalo)/60)

cCompQuery := "%"
If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
	cCompQuery	+=	",NFE.PATHIMPRE,NFE.NRVIAS,NFE.FRENTVERS"
EndIf

If SPED050->(FieldPos("TOTVSCOLAB"))>0
	cCompQuery += ",NFE.TOTVSCOLAB"
	lCpoColab := .T.				
EndIF

If !lMySql
	cCompQuery += ",CAST( LOTE.LOTE AS DECIMAL(20) ) AS LOTENUM"				
Else
	cCompQuery += ",LOTE.LOTE AS LOTENUM"
EndIf

cCompQuery += "%"

	if isLocalBroker()
		cWhere += " NFE.MODALIDADE = 2 "
	else 
		cWhere += " 1 = 1 "
	endif
	cWhere := "%" + cWhere + "%"
	
BeginSql Alias cAlias
	SELECT NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,STATUSDPEC,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.R_E_C_N_O_,
		LOTE.LOTE,LOTE.RECIBO_SEF,LOTE.DATE_LOTE,LOTE.TIME_LOTE,LOTE.CSTAT_SEF,LOTE.XMOT_SEF,
		LOTE.DTREC_SEF,LOTE.MODELO,LOTE.HRREC_SEF,LOTE.CSTAT_SEFR,LOTE.XMOT_SEFR,LOTE.STATUS AS STATUSLOTE,LOTE.TEMPO_SEF,
		LOTEXNFE.CSTAT_SEFR AS CSTAT_NFE,LOTEXNFE.XMOT_SEFR AS XMOT_NFE,LOTEXNFE.DTREC_SEFR,LOTEXNFE.HRREC_SEFR %Exp:cCompQuery%

	FROM SPED050 NFE 
		LEFT JOIN SPED054 LOTEXNFE 
				ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
					LOTEXNFE.NFE_ID = NFE.NFE_ID AND
					(LOTEXNFE.CSTAT_SEFR <> ' ' OR 
					LOTEXNFE.XMOT_SEFR <> ' ')AND
					LOTEXNFE.%NOTDEL%
		LEFT JOIN SPED052 LOTE
				ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
					LOTE.LOTE   = LOTEXNFE.LOTE AND
					LOTE.%NOTDEL%
	WHERE 
	NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
	((NFE.DATE_NFE > %Exp:Dtos(dDataIni)%) OR
	(NFE.DATE_NFE=%Exp:Dtos(dDataIni)% AND NFE.TIME_NFE >= %Exp:cHoraIni%)) AND
	%Exp:cWhere% AND
	NFE.%NOTDEL%
	ORDER BY NFE.ID_ENT,NFE.NFE_ID,LOTENUM				
EndSql
TcSetField(cAlias,"DATE_NFE"  ,"D",008,0)
TcSetField(cAlias,"DATE_LOTE" ,"D",008,0)
TcSetField(cAlias,"DTREC_SEF" ,"D",008,0)
TcSetField(cAlias,"DTREC_SEFR","D",008,0)

//#######################################RETIRAR TRATAMENTO APOS REUNIAO COM A TEC###################################
TcSetField(cAlias,"RECIBO_SEF","N",018,0)
TcSetField(cAlias,"NRVIAS"	  ,"N",018,0)
TcSetField(cAlias,"TEMPO_SEF" ,"N",018,0)

if(oRetCloud <> nil)
	MONITOR := oRetCloud

else
	MONITOR := {}

endif

DbSelectArea(cAlias)
DbGoTop()
While !(cAlias)->(Eof())

	//QUANDO PROCESSADO PELA DLL, CONSIDERA RETORNO DO CLOUD
	if( aScan( MONITOR, {|x| alltrim(x:id) == alltrim((cAlias)->NFE_ID) } ) <> 0 )
		(cAlias)->(dbSkip())
		loop
	endif


	If lCpoColab .And. "TC" $ (cAlias)->TOTVSCOLAB .And. FindFunction("NfeNeoReco")
		cFuncMSG := "NfeNeoReco"
	Else
		cFuncMSG := "NfeRecomendacao"					
	EndIf 
	bBloco := "{|| " + cFuncMSG + "(cAlias) }"			
	aQuebra := {(cAlias)->ID_ENT,(cAlias)->NFE_ID,""}
	lSkip   := .F.

	aadd(MONITOR,WsClassNew("MONITORNFE"))
	nX++
	nY++
	MONITOR[nX]:ID           := RTrim((cAlias)->NFE_ID)
	MONITOR[nX]:PROTOCOLO    := (cAlias)->NFE_PROT
	MONITOR[nX]:AMBIENTE     := (cAlias)->AMBIENTE
	MONITOR[nX]:MODALIDADE   := (cAlias)->MODALIDADE
	MONITOR[nX]:ERRO         := {} 

	If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
		MONITOR[nX]:PATHIMPRESSAO:= (cAlias)->PATHIMPRE
		MONITOR[nX]:NUMERO_VIAS  := (cAlias)->NRVIAS
		MONITOR[nX]:FRENTE_VERSO := (cAlias)->FRENTVERS
	Else
		MONITOR[nX]:PATHIMPRESSAO:= ""
		MONITOR[nX]:NUMERO_VIAS  := 1
		MONITOR[nX]:FRENTE_VERSO := "1"
	EndIf

	While !(cAlias)->(Eof()) .And.;
		aQuebra[1] == (cAlias)->ID_ENT .And.;
		aQuebra[2] == (cAlias)->NFE_ID

		aQuebra := {aQuebra[1],aQuebra[2],(cAlias)->LOTE}

		While !(cAlias)->(Eof()) .And.;
			aQuebra[1] == (cAlias)->ID_ENT .And.;
			aQuebra[2] == (cAlias)->NFE_ID .And.;
			aQuebra[3] == (cAlias)->LOTE

			Do Case
				Case !Empty((cAlias)->DTREC_SEFR)
					MONITOR[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEFR,(cAlias)->HRREC_SEFR),0),3)
				Case !Empty((cAlias)->DTREC_SEF)
					MONITOR[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DTREC_SEF,(cAlias)->HRREC_SEF),0),3)
				Case !Empty((cAlias)->DATE_LOTE)
					MONITOR[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,(cAlias)->DATE_LOTE,(cAlias)->TIME_LOTE),0),3)
				OtherWise
					MONITOR[nX]:TEMPODEESPERA  := IntToHora(Max(SubtHoras((cAlias)->DATE_NFE,(cAlias)->TIME_NFE,Date(),Time()),0),3)
			EndCase	
			MONITOR[nX]:TEMPOMEDIOSEF	:= (cAlias)->TEMPO_SEF
			MONITOR[nX]:RECOMENDACAO	:= Eval(&bBloco)
			MONITOR[nX]:MODELO			:= ( cAlias )->MODELO

			aadd(MONITOR[nX]:ERRO,WsClassNew("LOTENFE"))
			nY++
			Atail(MONITOR[nX]:ERRO):LOTE         := Val((cAlias)->LOTE)
			Atail(MONITOR[nX]:ERRO):DATALOTE     := (cAlias)->DATE_LOTE
			Atail(MONITOR[nX]:ERRO):HORALOTE     := (cAlias)->TIME_LOTE
			Atail(MONITOR[nX]:ERRO):RECIBOSEFAZ  := (cAlias)->RECIBO_SEF
			Atail(MONITOR[nX]:ERRO):CODENVLOTE   := (cAlias)->CSTAT_SEF
			Atail(MONITOR[nX]:ERRO):MSGENVLOTE   := AllTrim((cAlias)->XMOT_SEF)
			Atail(MONITOR[nX]:ERRO):CODRETRECIBO := (cAlias)->CSTAT_SEFR
			Atail(MONITOR[nX]:ERRO):MSGRETRECIBO := AllTrim((cAlias)->XMOT_SEFR)
			Atail(MONITOR[nX]:ERRO):CODRETNFE    := (cAlias)->CSTAT_NFE
			Atail(MONITOR[nX]:ERRO):MSGRETNFE    := AllTrim((cAlias)->XMOT_NFE)

			DbSelectArea(cAlias)
			DbSkip()
			lSkip := .T.			
		EndDo
		If !lSkip				
			MONITOR[nX]:RECOMENDACAO := Eval(&bBloco)
			lSkip := .T.
			DbSelectArea(cAlias)
			DbSkip()
		EndIf  
	EndDo
	If !lSkip				
		MONITOR[nX]:RECOMENDACAO := Eval(&bBloco)					
		DbSelectArea(cAlias)
		DbSkip()
	EndIf
	If nY >= 400
		Exit
	EndIf				
EndDo
DbSelectArea(cAlias)
dbCloseArea()
DbSelectArea("SPED050")

return MONITOR

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0064monitortempo

Valida Requisições do Processo TSProc0064monitortempo

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0064monitortempo(oJSON , cError)

	local MONITOR := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0064", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0065nfeexportaevento

Processa requisição do Método nfeexportaevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0065nfeexportaevento(oJSON, cError, cReq_ID)

local NFEEXPORTAEVENTORESULT	:= NIL

Local cXml						:= ""
Local cAliasSPED150				:= GetNextAlias()
local cXmlSig					:= ""
local cXmlRet					:= "" 
local cInfEven					:= ""
local cSingnature				:= ""
local cInfEvenRet				:= ""
local cLote						:= ""
local cTpAmb					:= ""
local cVerApl					:= ""
local cOrgao					:= ""
local cStat						:= ""
local cMotiv					:= ""
local cErro						:= ""
local cAviso					:= ""
local cXmlEncode				:= ""
local nIdEvento					:= 0
		
Private oXmlSig					:= Nil 
Private oXmlRet					:= Nil

Default cError					:= ""
Default cReq_ID					:= ""
Default oJSON:Id_Evento			:= "110110"
Default oJSON:ChvInicial		:= ""
Default oJSON:Chvfinal			:= ""

nIdEvento := val( oJSON:Id_Evento )

BeginSql Alias cAliasSPED150
	SELECT R_E_C_N_O_
	FROM SPED150
	WHERE 
		R_E_C_N_O_ IN 
		(SELECT MAX(R_E_C_N_O_)
		FROM SPED150
		WHERE 
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		TPEVENTO=%Exp:nIdEvento% AND
		SUBSTRING(NFE_CHV,23,12) BETWEEN SUBSTRING(%Exp:oJSON:ChvInicial%,23,12) AND SUBSTRING(%Exp:oJSON:Chvfinal%,23,12) AND 
		(CSTATEVEN =135 OR CSTATEVEN =155) AND 
		%NOTDEL%
		GROUP BY NFE_CHV) 
	ORDER BY NFE_CHV				
EndSql

If !(cAliasSPED150)->(Eof())
	NFEEXPORTAEVENTORESULT	:= {}
	While !(cAliasSPED150)->(Eof())

		SPED150->(dbGoto((cAliasSPED150)->R_E_C_N_O_))

		If SPED150->(FieldPos("TOTVSCOLAB")) > 0 .And. Alltrim(SPED150->TOTVSCOLAB) == "TC"

			cXml := SPED150->XML_RET

		Else
		    cXmlSig := SPED150->XML_SIG
		    oXmlSig := TSSXmlParser(cXmlSig,"_",@cErro,@cAviso)

		    cXmlRet := SPED150->XML_RET
		    oXmlRet := TSSXmlParser(cXmlRet,"_",@cErro,@cAviso)     

			cXml := '<?xml version="1.0" encoding="UTF-8"?>'
			cXml += '<procEventoNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.00">'
			If Type("oXmlSig:_ENVEVENTO:_EVENTO:_INFEVENTO")<>"U"
				cInfEven 	:= XMLSaveStr(WSAdvValue( oXmlSig,"_ENVEVENTO:_EVENTO:_INFEVENTO","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.) 
				cSingnature := XMLSaveStr(WSAdvValue( oXmlSig,"_ENVEVENTO:_EVENTO:_SIGNATURE","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.)  
			Else
		    	cInfEven := SPED150->XML_SIG
			EndIf
			cXml += '<evento versao="1.00">'+cInfEven+cSingnature+'</evento>'

			If Type("oXmlRet:_RETENVEVENTO:_RETEVENTO:_INFEVENTO")<>"U"								
				cInfEvenRet += XMLSaveStr(WSAdvValue( oXmlRet,"_RETENVEVENTO:_RETEVENTO:_INFEVENTO","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.)											
			Else			   
		    	cInfEvenRet := SPED150->XML_RET
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_IDLOTE")<>"U"
				cLote	:= '<idLote>'+oXmlRet:_RETENVEVENTO:_IDLOTE:TEXT+'</idLote>'
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_TPAMB")<>"U"
				cTpAmb	:= '<tpAmb>'+oXmlRet:_RETENVEVENTO:_TPAMB:TEXT+'</tpAmb>'
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_VERAPLIC")<>"U"
				cVerApl	:= '<verAplic>'+oXmlRet:_RETENVEVENTO:_VERAPLIC:TEXT+'</verAplic>'
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_CORGAO")<>"U"
				cOrgao	:= '<cOrgao>'+oXmlRet:_RETENVEVENTO:_CORGAO:TEXT+'</cOrgao>'
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_CSTAT")<>"U"
				cStat	:= '<cStat>'+oXmlRet:_RETENVEVENTO:_CSTAT:TEXT+'</cStat>'
			EndIf
			If Type("oXmlRet:_RETENVEVENTO:_XMOTIVO")<>"U"
				cMotiv	:= '<xMotivo>'+oXmlRet:_RETENVEVENTO:_XMOTIVO:TEXT+'</xMotivo>'
			EndIf

			if ( oJSON:Id_Evento ) $ "110110-110111"
				cXml += '<retEvento versao="1.00">'+cInfEvenRet+'</retEvento>'
			else
				cXml += '<retEvento versao="1.00">'+cLote+cTpAmb+cVerApl+cOrgao+cStat+cMotiv+cInfEvenRet+'</retEvento>'
			endif
			cXml += '</procEventoNFe>'

		Endif
		cXmlEncode := cXml								  			
		AADD(NFEEXPORTAEVENTORESULT,cXmlEncode)
		(cAliasSPED150)->(dbSkip())

   		cInfEven :=""
   		cSingnature :=""
		cInfEvenRet :=""
	Enddo 
Else
	cError := "003 - Nenhum Evento vinculado a Nf-e para os parametros informados"
Endif

return NFEEXPORTAEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0065nfeexportaevento

Valida Requisições do Processo TSProc0065nfeexportaevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0065nfeexportaevento(oJSON , cError)

	local NFEEXPORTAEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0065", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0066nfeidclean

Processa requisição do Método nfeidclean do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0066nfeidclean(oJSON, cError, cReq_ID)

local STATUSNFEID	:= {}

Local cCondition	:= ""  
Local cStatus		:= ""
Local cId			:= ""

Local aId			:= {}   

Local nX			:= 0                 

Local lDelRegMov	:= .T.

Default cError		:= ""
Default cReq_ID		:= ""

lDelRegMov := oJSON:DelRegMov == 1

If ( oJSON:NFE_ID:TYPE == 1 )  

	aId := StrTokArr(oJSON:NFE_ID:ID,oJSON:NFE_ID:SEPARATOR)

	SPED050->(dbSetOrder(1))  
	        
	/*Caso nao ache o primeiro do range posiciona no proximo a ser validado e entra no while*/
	If !( SPED050->(dbSeek(oJSON:Id_Ent+aId[1])) )
		aadd(STATUSNFEID,WsClassNew("NFE_ID"))
		
		Atail(STATUSNFEID):ID		:= aId[1]
		Atail(STATUSNFEID):STATUS	:= "TRUE"
		
		SPED050->(dbSeek(oJSON:Id_Ent+aId[1],.T.))
	EndIf
	
	While SPED050->(!EoF()) .And. SPED050->ID_ENT == oJSON:ID_ENT .And. AllTrim(SPED050->NFE_ID) >= AllTrim(aId[1])
		
		If ( AllTrim(SPED050->NFE_ID) > aId[2] )
			exit
		End				
		
		aadd(STATUSNFEID,WsClassNew("NFE_ID"))
		
		If ( SPED050->(dbSeek(oJSON:Id_Ent+SPED050->NFE_ID)) )  
			SPED054->(dbSetOrder(3))
			If ( SPED054->(dbSeek(oJSON:Id_Ent+SPED050->NFE_ID)) )
				cId := AllTrim(SPED050->NFE_ID)
				If lDelRegMov .And. TSSDelReg(oJSON:Id_Ent,SPED050->NFE_ID)
					cCondition := "ID_ENT = '"+ oJSON:ID_ENT +"' AND NFE_ID = '"+ SPED050->NFE_ID +"'"
					
					/*Executa função para deletar o registro*/
					SPEDDeleteDate( "SPED050", cCondition, .T. )
					
					cStatus	:= "TRUE"
				Else
					cStatus	:= "FALSE"
				Endif
			Else
				cCondition := "ID_ENT = '"+ oJSON:ID_ENT +"' AND NFE_ID = '"+ SPED050->NFE_ID +"'"
			
				/*Executa função para deletar o registro*/
				SPEDDeleteDate( "SPED050", cCondition, .T. )
				
				cId		:= SPED050->NFE_ID
				cStatus	:= "TRUE"
			EndIf
		Else
			cId		:= SPED050->NFE_ID
			cStatus	:= "TRUE"
		EndIf  
		
		Atail(STATUSNFEID):ID		:= cId
		Atail(STATUSNFEID):STATUS	:= cStatus
		
		SPED050->(dbSkip())
	End	
Else   

	/*Faz na forma de Parser*/
	If ( oJSON:NFE_ID:TYPE == 2 )
		aId := StrTokArr(oJSON:NFE_ID:ID,oJSON:NFE_ID:SEPARATOR)
	EndIf	
	
	/*Faz na forma de Single*/
	If ( oJSON:NFE_ID:TYPE == 3 )
		aId := {oJSON:NFE_ID:ID}
	EndIf 
		
	For nX := 1 to len(aId) 					
		SPED050->(dbSetOrder(1))   
		
		aadd(STATUSNFEID,WsClassNew("NFE_ID"))
		
		If ( SPED050->(dbSeek(oJSON:Id_Ent+aId[nX])) )
			SPED054->(dbSetOrder(3))
			If ( SPED054->(dbSeek(oJSON:Id_Ent+aId[nX])) )
				cId		:= aId[nX]
				If lDelRegMov .And. TSSDelReg(oJSON:Id_Ent,SPED050->NFE_ID)
					cCondition := "ID_ENT = '"+ oJSON:ID_ENT +"' AND NFE_ID = '"+ aId[nX] +"'"
					
					/*Executa função para deletar o registro*/
					SPEDDeleteDate( "SPED050", cCondition, .T. )
					
					cStatus	:= "TRUE"
				Else
					cStatus	:= "FALSE"
				Endif
				
			Else     
				cCondition := "ID_ENT = '"+ oJSON:ID_ENT +"' AND NFE_ID = '"+ aId[nX] +"'"
			
				/*Executa função para deletar o registro*/
				SPEDDeleteDate( "SPED050", cCondition, .T. )
				
				cId		:= aId[nX]
				cStatus	:= "TRUE"
			EndIf
		Else
			cId		:= aId[nX]
			cStatus	:= "TRUE"
		EndIf	
		
		Atail(STATUSNFEID):ID		:= cId
		Atail(STATUSNFEID):STATUS	:= cStatus				
						
	Next nX  
EndIf

return STATUSNFEID

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0066nfeidclean

Valida Requisições do Processo TSProc0066nfeidclean

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0066nfeidclean(oJSON , cError)

	local STATUSNFEID := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0066", @cError)

	if( lValid )
		If ( oJSON:DelRegMov < 1 .Or. oJSON:DelRegMov > 2 )      
			cError := WS_PROC+CRLF+;
					  "Deve ser passado apenas 1 ou 2 em DelRegMov, sendo 1 - Sim, Exclui registros com movimentações se encontrados e 2-Não Exclui registros com movimentações"

			lValid	:= .F.
		EndIf
	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0067nfemonitorloteevento

Processa requisição do Método nfemonitorloteevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0067nfemonitorloteevento(oJSON, cError, cReq_ID, oRetCloud)

Local NFEMNTLOTEEVENTORESULT	:= {}

Local cAlias					:= GetNextAlias()
Local nX						:= 0
Local cWhere					:= ""
Local cOrder					:= "%ID_ENT%"
Local cFault					:= "Nenhum registro a ser processado.Verifique os parâmetros"
Local cChvIni					:= ""
Local cChvFim					:= ""

Default cError					:= ""
Default cReq_ID					:= ""
Default oJSON:Evento			:= "110110"
Default oJSON:ChvInicial		:= ""
Default oJSON:ChvFinal			:= ""
Default oJSON:Chaves			:= ""

if(oRetCloud <> nil)
	NFEMNTLOTEEVENTORESULT := oRetCloud

endif

// Tratamento para o filtro da query
If oJSON:ChvInicial <= oJSON:ChvFinal
	cChvIni := oJSON:ChvInicial
	cChvFim := oJSON:ChvFinal
Else
	cChvIni := oJSON:ChvFinal
	cChvFim := oJSON:ChvInicial
Endif


//Evento da carta de correcao
cEvento	:= Alltrim(oJSON:Evento) 
cWhere	:= "%"

do case
	case cEvento == "210299"
		cWhere	+= " ( TPEVENTO = 210200 OR TPEVENTO = 210210 OR TPEVENTO = 210220 OR TPEVENTO = 210240 ) "
	otherwise
		cWhere	+= " TPEVENTO = " + cEvento
endcase		

If !Empty( oJSON:Chaves )
	cWhere+=" AND RTRIM(NFE_CHV) IN ("+oJSON:Chaves+") "
	cOrder:="%ID_ENT,NFE_CHV,SEQEVENTO%"
	cFault:="Faixa de Chave Invalida"
ElseIf !Empty(oJSON:Lote_Inicial) .And. !Empty(oJSON:Lote_Final)
	cWhere+=" AND RTRIM(LOTE) >="+oJSON:Lote_Inicial+" AND RTRIM(LOTE) <="+oJSON:Lote_Final + " "
	cOrder:="%ID_ENT,LOTE,ID_EVENTO%"
	cFault:="Faixa de lotes invalida"
ElseIf !Empty(cChvIni) .And. !Empty(cChvFim)
	cWhere+=" AND RTRIM(NFE_CHV) >='"+cChvIni+"' AND RTRIM(NFE_CHV) <='"+cChvFim+ "' "
	cOrder:="%ID_ENT,NFE_CHV,SEQEVENTO%"
	cFault:="Faixa de Chave Invalida"
EndIf

cWhere	+= "%"

If !Empty(cWhere)

	BeginSql Alias cAlias
		SELECT ID_ENT, LOTE, ID_EVENTO, AMBIENTE, PROTOCOLO, DHREGEVEN, CORGAO, CSTATENV, CMOTENV, CSTATEVEN, CMOTEVEN, STATUS, STATUSCANC, TPEVENTO
		FROM SPED150 
		WHERE 
			ID_ENT = %Exp:oJSON:ID_ENT% AND
			%Exp:cWhere% AND						
			%NOTDEL%
		ORDER BY %Exp:cOrder%
	EndSql


	While !Eof()

		//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
		if( aScan( NFEMNTLOTEEVENTORESULT, {|x| alltrim(x:Id_Evento) == alltrim((cAlias)->ID_EVENTO) } ) <> 0 )
			dbSkip()
			loop
		endif

		aadd(NFEMNTLOTEEVENTORESULT,WsClassNew("NFEMONITOREVENTO"))

		nX := Len(NFEMNTLOTEEVENTORESULT)

		If oJSON:Evento $ "110999-210200-210210-210220-210240"		

			Do Case
				Case (cAlias)->STATUS == 1
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= "Evento Recebido"					
				Case (cAlias)->STATUS == 2						
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= "Evento Assinado" 
				Case (cAlias)->STATUS == 3
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= "Evento com Erro de Schema" 
				Case (cAlias)->STATUS == 5
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= "Evento Rejeitado" 
				Case (cAlias)->STATUS == 6 .And. (cAlias)->STATUSCANC == 0
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= " Evento Autorizado" 
				Case (cAlias)->STATUS == 6 .And. (cAlias)->STATUSCANC == 1
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= " Evento Autorizado" 					
					NFEMNTLOTEEVENTORESULT[nX]:MensagemCanc	:= "Cancelamento Recebido" 					
					NFEMNTLOTEEVENTORESULT[nX]:StatusCanc	:= (cAlias)->STATUSCANC
				Case (cAlias)->STATUS == 6 .And. (cAlias)->STATUSCANC == 3
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= " Evento Autorizado" 					
					NFEMNTLOTEEVENTORESULT[nX]:MensagemCanc	:= "Cancelamento Rejeitado" 					
					NFEMNTLOTEEVENTORESULT[nX]:StatusCanc	:= (cAlias)->STATUSCANC
				Case (cAlias)->STATUS == 7 
					NFEMNTLOTEEVENTORESULT[nX]:Mensagem		:= " Evento Cancelado"
					NFEMNTLOTEEVENTORESULT[nX]:MensagemCanc	:= "Cancelamento Autorizado"								
					NFEMNTLOTEEVENTORESULT[nX]:StatusCanc	:= (cAlias)->STATUSCANC	
			EndCase 

        EndIf

		NFEMNTLOTEEVENTORESULT[nX]:Lote			:= Val((cAlias)->LOTE)
		NFEMNTLOTEEVENTORESULT[nX]:Id_Evento	:= (cAlias)->ID_EVENTO
		NFEMNTLOTEEVENTORESULT[nX]:Ambiente		:= (cAlias)->AMBIENTE
		NFEMNTLOTEEVENTORESULT[nX]:Protocolo	:= (cAlias)->PROTOCOLO
		NFEMNTLOTEEVENTORESULT[nX]:dhRegEven	:= (cAlias)->DHREGEVEN
		NFEMNTLOTEEVENTORESULT[nX]:Status		:= (cAlias)->STATUS
		NFEMNTLOTEEVENTORESULT[nX]:cOrgao		:= (cAlias)->CORGAO
		NFEMNTLOTEEVENTORESULT[nX]:cStatEnv		:= (cAlias)->CSTATENV
		NFEMNTLOTEEVENTORESULT[nX]:cMotEnv		:= (cAlias)->CMOTENV
		NFEMNTLOTEEVENTORESULT[nX]:cStatEven	:= (cAlias)->CSTATEVEN
		NFEMNTLOTEEVENTORESULT[nX]:cMotEven		:= (cAlias)->CMOTEVEN
		NFEMNTLOTEEVENTORESULT[nX]:TIPOEVENTO	:= (cAlias)->TPEVENTO

		dbSelectArea(cAlias)
		dbSkip()

	Enddo

	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED150")
	dbSetOrder(2)

EndIf

If Empty(NFEMNTLOTEEVENTORESULT)
	cError := "003 - "+cFault
Endif

MsUnlockAll()

return NFEMNTLOTEEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0067nfemonitorloteevento

Valida Requisições do Processo TSProc0067nfemonitorloteevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0067nfemonitorloteevento(oJSON , cError)

	local NFEMNTLOTEEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0067", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0068nferemessaevento

Processa requisição do Método nferemessaevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0068nferemessaevento(oJSON, cError, cReq_ID)

local NFEREMEVENTORESULT	:= {}

Local aRecEvento			:= {}
Local cDirSchema			:= TSSDirSchema()
Local cIdEvento				:= ""
Local cErro					:= ""
Local cAviso				:= ""
Local cXml					:= ""   
Local cLote					:= ""
Local cMsgUser				:= ""
Local nVersao				:= 1.00		// Versao do Layout
Local nVerEven				:= 1.00		// Versao do Evento
Local nVerTpEven			:= 1.00		// Versao do Tipo do Evento
Local nTpEvento				:= 0
Local nSeqEvento			:= 0
Local cChNfe				:= ""		
Local cPrefixo				:= "infEvento"
Local cXmlSig				:= ""
Local cIdEnt				:= oJSON:ID_ENT
Local nCodLog				:= 0
Local lTravou				:= .T.
Local lConsome				:= .F.
Local nX					:= 0
Local nAmbiente				:= 2
Local aInfEvento			:= {}
Local nCOrgao				:= 0
Local nProcRecno			:= 0

//-- Totvs Colaboracao	
Local lUsaColab 	:= .F.
Local cDocsCol  	:= ""

Default cError		:= ""
Default cReq_ID		:= ""

//Status dos Novos Eventos
//	     [1] Evento Recebido
//       [2] Evento Assinado
//       [3] Evento com falha no schema XML
//       [4] Evento transmitido
//       [5] Evento com problemas
//       [6] Evento registrado e vinculado a NF-e

//-- Totvs Colaboracao	
lUsaColab 	:= ( SubStr(LTrim(SpedGetMv("MV_TOTVSCO",oJSON:Id_Ent,"N")),1,1) == "S"  .And. SPED150->(FieldPos("TOTVSCOLAB")) > 0 )
cDocsCol  	:= SpedGetMv("MV_DOCSCOL",oJSON:ID_ENT,"0")

//-- Valida o parametro da versao do schema dos novos eventos da nf-e
If Empty(SpedGetMV("MV_VEREVEN",oJSON:Id_Ent,""))
	SpedPutMV("MV_VEREVEN",oJSON:Id_Ent,"1.00")
Endif

If !Empty(oJSON:Xml_Lote)
	cErro		:= ""
	cAviso		:= ""
	oNfeNE := TSSXmlParser(encodeUTF8(oJSON:Xml_Lote),"_",@cAviso,@cErro)
	If Empty(cAviso) .And. Empty(cErro)

		If ValType(oNfeNE:_EnvEvento:_Evento:_InfEvento) <> "U" 

			If ValType(oNfeNE:_EnvEvento:_Evento:_InfEvento) == "A"
				aInfEvento := oNfeNE:_EnvEvento:_Evento:_InfEvento
			Else
				aInfEvento := {oNfeNE:_EnvEvento:_Evento:_InfEvento}
			Endif

			/* Verificando o limite de eventos por lote */
			If Len(aInfEvento) <= 20
				For nX := 1 To Len(aInfEvento)
					cPrefixo	:= "infEvento"
					cXmlSig		:= ""
					cXml		:= "<infEvento>"+StrTran(XmlSaveStr(aInfEvento[nX]),">>",">")+"</infEvento>"
					cLote		:= Alltrim(oNfeNE:_EnvEvento:_IdLote:Text)
					nVersao		:= Val(oNfeNE:_EnvEvento:_Versao:Text)	//Versao do Layout
					If Type("oNfeNE:_EnvEvento:_Salva:Text") <> "U" .And. Val(oNfeNE:_EnvEvento:_Salva:Text) == 1
						nStatus := 0
					Else
						nStatus	:= 1
					EndIf
					nVerEven	:= Val(oNfeNE:_EnvEvento:_Evento:_Versao:Text)	//Versao do Evento
					nTpEvento	:= Val(aInfEvento[nX]:_TPEVENTO:TEXT)
					cIdEvento	:= aInfEvento[nX]:_ID:TEXT
					nSeqEvento	:= Val(aInfEvento[nX]:_NSEQEVENTO:TEXT)
					nVerTpEven	:= Val(aInfEvento[nX]:_DETEVENTO:_VERSAO:TEXT)	//Versao do Tipo de Evento (Carta de Correcao)
					cChNfe		:= aInfEvento[nX]:_CHNFE:TEXT
					nAmbiente   := Val(aInfEvento[nX]:_TPAMB:TEXT)
					nCOrgao		:= Val(aInfEvento[nX]:_CORGAO:TEXT)

					//-- Verifica se a Nf-e foi emitida como Totvs Colaboracao
					lUsaColab := TSSIsTotvsColab( cIdEnt, Alltrim(cChNfe) )

					/* Atualizando tabela de Eventos */
					Begin Transaction							
						dbSelectArea("SPED150")
						dbSetOrder(2)
						If dbSeek(cIdEnt+cIdEvento)
							If SPED150->(SimpleLock())
								If SPED150->STATUS <> 6		//Evento registrado e vinculado a NF-e
									RecLock("SPED150",.F.)
									SPED150->VERSAO		:= 0
									SPED150->CORGAO		:= 0
									SPED150->VERAPLIC	:= ""
									SPED150->VEREVENTO	:= 0
									SPED150->VERTPEVEN	:= 0
									SPED150->DATE_EVEN	:= Date()
									SPED150->TIME_EVEN	:= Time()
									SPED150->AMBIENTE	:= nAmbiente
									SPED150->CSTATENV	:= 0
									SPED150->DHREGEVEN	:= ""
									SPED150->CMOTENV	:= ""
									SPED150->CSTATEVEN	:= 0
									SPED150->CMOTEVEN	:= ""
									SPED150->XML_ERP	:= ""
									SPED150->XML_SIG	:= ""
									SPED150->XML_RET	:= ""
									SPED150->STATUS		:= nStatus

									If SPED150->(FieldPos("STATUSMAIL")) > 0
										SPED150->STATUSMAIL	:= 0
									EndIF

									//-- Totvs Colaboracao
									If lUsaColab
									 	If "0" $ cDocSCol .Or. "5" $ cDocSCol
											SPED150->TOTVSCOLAB	:= "TC"
										Else
											SPED150->TOTVSCOLAB := ""
										Endif
										If SPED150->(FieldPos("NUMDOCNEOG")) > 0
											SPED150->NUMDOCNEOG	:= ""
										Endif
										If SPED150->(FieldPos("IDENTCOLAB")) > 0
											SPED150->IDENTCOLAB	:= ""
										Endif
										If SPED150->(FieldPos("STATDOCNEOG")) > 0
											SPED150->STATDOCNEOG:= 0
										Endif
									Else
										If SPED150->(FieldPos("TOTVSCOLAB")) > 0
											SPED150->TOTVSCOLAB := ""
										Endif
										If SPED150->(FieldPos("NUMDOCNEOG")) > 0
											SPED150->NUMDOCNEOG	:= ""
										Endif
										If SPED150->(FieldPos("IDENTCOLAB")) > 0
											SPED150->IDENTCOLAB	:= ""
										Endif
										If SPED150->(FieldPos("STATDOCNEOG")) > 0
											SPED150->STATDOCNEOG:= 0
										Endif
									Endif

									//Quando gravado nas tabelas do TSSOFFLINE
									If isLocalBroker()
										SPED150->REQ_ID		:= cReq_ID
										SPED150->DT_VALID	:= Date()
									Endif

									lTravou := .T.	
									lConsome := SPED150->STATUS <> 1 .and. SPED150->STATUS <> 3						
								Else
									lTravou := .F.
								EndIf
							Else
								lTravou := .F.
							EndIf
						Else
							RecLock("SPED150",.T.)
							lTravou := .T.
							lConsome := .T.
						EndIf

						nProcRecno := SPED150->(recno())

						if lTravou
							lTravou := tssLicense(1, .F.)
							if !lTravou
								cError := tssGetLSMessage()
							endif
						endif

						If lTravou
							SPED150->ID_ENT		:= cIdEnt
							SPED150->ID_EVENTO	:= cIdEvento
							SPED150->LOTE		:= cLote
							SPED150->VERSAO		:= nVersao
							SPED150->CORGAO		:= nCOrgao
							SPED150->VEREVENTO	:= nVerEven
							SPED150->VERTPEVEN	:= nVerTpEVen
							SPED150->TPEVENTO	:= nTpEvento
							SPED150->SEQEVENTO	:= nSeqEvento
							SPED150->NFE_CHV	:= cChNfe
							SPED150->DATE_EVEN	:= Date()
							SPED150->TIME_EVEN	:= Time() 
							SPED150->AMBIENTE	:= nAmbiente
							SPED150->STATUS		:= nStatus	// Evento Recebido
							SPED150->XML_ERP	:= cXml
							SPED150->REC_REF	:= getRecRef(SPED150->ID_ENT, SPED150->NFE_CHV)
							If SPED150->(FieldPos("STATUSMAIL")) > 0
								SPED150->STATUSMAIL	:= 1
							EndIF																	

							//-- Totvs Colaboracao
							If lUsaColab
							 	If "0" $ cDocSCol .Or. "5" $ cDocSCol
									SPED150->TOTVSCOLAB := "TC"
								Else
									SPED150->TOTVSCOLAB := ""
								Endif
							Endif

							//Quando gravado nas tabelas do TSSOFFLINE
							If isLocalBroker()
								SPED150->REQ_ID		:= cReq_ID
								SPED150->DT_VALID	:= Date()
							Endif

				  			If !Empty(cXml)

								/* Tratamento do XML para Assinatura do Evento */
								cXmlErp := StrTran(cXml,"<infEvento>","")
								cXmlErp := StrTran(cXmlErp,"<Id>","")
								cXmlErp := StrTran(cXmlErp,"</Id>",'">')
								cXmlErp := '<infEvento Id="'+cXmlErp
								cXmlErp := StrTran(cXmlErp,"<detEvento>",'<detEvento versao="'+LTrim(Str(nVerTpEven,4,2))+'">')
								cXmlErp := StrTran(cXmlErp,"<versao>"+LTrim(Str(nVerTpEven,4,2))+"</versao>","")

								cXml := '<envEvento xmlns="http://www.portalfiscal.inf.br/nfe" versao="'+LTrim(Str(nVersao,4,2))+'">'
								cXml += "<idLote>"+cLote+"</idLote>"
								cXml += '<evento versao="'+LTrim(Str(nVerEven,4,2))+'">'
								cXml += cXmlErp
								cXml += "</evento>"
								cXml += "</envEvento>"    

								/* Assinatura do Evento */
								cXmlSig := SpedSignXML(encodeUTF8(cXml),cPrefixo,"Id",cIdEnt)

								/* Gravando XML asssinado por evento */
								If !Empty(cXmlSig)
									cErro  := ""
									cAviso := ""

									/* Validacao do Schema */
							   		If File(TSSChkSchemaFile(cDirSchema+"envCCe_v"+SpedGetMv("MV_VEREVEN",cIdEnt,"1.00")+".xsd"))
										AADD(NFEREMEVENTORESULT,cIdEvento)
										aadd(aRecEvento, SPED150->(recno()))
									Else
										SPED150->STATUS  := 3
										nCodLog := LOG0015
									EndIf
								Else
									SPED150->STATUS  := 3
									nCodLog := LOG0017
								Endif
							Else
								SPED150->STATUS  := 3
								nCodLog := LOG0014
							Endif
							//Licenciamento  TSS					
							if lConsome
								tssLicense( 1, lConsome, SPED150->ID_ENT, SPED150->AMBIENTE, SPED150->TPEVENTO, SPED150->ID_EVENTO  )											
							endif
						EndIf

						//Processamento 30
						if(nProcRecno > 0)
							TSSSetProcCall(SPED150->ID_ENT, "001", "102", , nProcRecno, nCodLog )
						endif

						SPED150->(MsUnlock())

					End Transaction
				Next nX
			Else
				cError := "003 - Excedeu o limite de eventos por lote"
			Endif
		Endif
	Else
		If !Empty(cAviso)
			ConOut("[Erro parse] : cAviso - "+cAviso)
		Endif
		If !Empty(cErro)
			ConOut("[Erro parse] : cErro - "+cErro)
		Endif
	Endif
EndIf
MsUnlockAll()

return NFEREMEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0068nferemessaevento

Valida Requisições do Processo TSProc0068nferemessaevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0068nferemessaevento(oJSON , cError)

	local NFEREMEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0068", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0069nferetornaevento

Processa requisição do Método nferetornaevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0069nferetornaevento(oJSON, cError, cReq_ID, oRetCloud)

local NFERETEVENTORESULT	:= {}
local cAlias			:= GetNextAlias()

Default cError	:= ""
Default cReq_ID	:= ""

/*** LISTA DE STATUS ***	
1-"Evento Recebido"
2-"Evento Assinado"
3-"Evento com falha no schema XML"
4-"Evento transmitido"
5-"Evento com problemas"
6-"Evento registrado e vinculado a NF-e"
*/

if(oRetCloud <> nil)
	NFERETEVENTORESULT := oRetCloud
endif

dbSelectArea("SPED150")
If !empty(oJSON:Id_Evento)

	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED150
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		ID_EVENTO = %Exp:oJSON:Id_Evento% AND
		%NOTDEL%
		ORDER BY ID_ENT,ID_EVENTO
	EndSql

	dbSelectArea(cAlias)
	dbGotop()

	if(!eof())
		dbSelectArea("SPED150")
		dbGoto((cAlias)->R_E_C_N_O_ )

		//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
		if( aScan( NFERETEVENTORESULT, {|x| alltrim(x:Id_Evento) == alltrim(SPED150->ID_EVENTO) } ) == 0 )
			aadd(NFERETEVENTORESULT,WsClassNew("NFERETORNAEVENTO"))
	
			NFERETEVENTORESULT[1]:Id_Ent	:= SPED150->ID_ENT
			NFERETEVENTORESULT[1]:Lote		:= Val(SPED150->LOTE)
			NFERETEVENTORESULT[1]:Id_Evento	:= SPED150->ID_EVENTO
			NFERETEVENTORESULT[1]:Versao	:= LTrim(Str(SPED150->VERSAO,4,2))
			NFERETEVENTORESULT[1]:Status	:= SPED150->STATUS
			NFERETEVENTORESULT[1]:Ambiente	:= SPED150->AMBIENTE
			NFERETEVENTORESULT[1]:cOrgao	:= SPED150->CORGAO
			NFERETEVENTORESULT[1]:cStat		:= SPED150->CSTATENV
			NFERETEVENTORESULT[1]:cStatEven	:= SPED150->CSTATEVEN
			NFERETEVENTORESULT[1]:XML_SIG	:= DecodeUtf8(SPED150->XML_SIG)
			NFERETEVENTORESULT[1]:Prot		:= SPED150->PROTOCOLO
	
			If SPED150->CSTATENV > 0
				NFERETEVENTORESULT[1]:xMotivo	:= SPED150->CMOTENV
				NFERETEVENTORESULT[1]:XML_RET	:= SPED150->XML_RET
			Else
				NFERETEVENTORESULT[1]:xMotivo	:= " "
				NFERETEVENTORESULT[1]:XML_RET	:= " "
			Endif
	
			If SPED150->CSTATEVEN > 0
				NFERETEVENTORESULT[1]:xMotivoEven	:= SPED150->CMOTEVEN
	
				//-- Tipo Evento: 110999 - Registro de Saida - SEF/MG
				If SPED150->TPEVENTO == 110999 .And. !Empty(SPED150->XML_RET)
					aTail(NFERETEVENTORESULT):XML_RET	:= SPED150->XML_RET
				Endif
			Else
				NFERETEVENTORESULT[1]:xMotivoEven	:= " "
			Endif				
		Endif
	Else
		cError := "003 - ID do evento incorreto"
	EndIf
Else
	// Retorna todos os eventos de determinada NFE

	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED150
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE_CHV = %Exp:oJSON:EvenChvNFE% AND
		%NOTDEL%
		ORDER BY ID_ENT,NFE_CHV
	EndSql

	dbSelectArea(cAlias)
	dbGoTop()
				
	while(!eof())
		dbSelectArea("SPED150")
		dbGoto((cAlias)->R_E_C_N_O_ )

		//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
		if( aScan( NFERETEVENTORESULT, {|x| alltrim(x:Id_Evento) == alltrim(SPED150->ID_EVENTO) } ) <> 0 )
			dbSelectArea(cAlias)
			dbSkip()
			loop
		endif

		aAdd(NFERETEVENTORESULT, WsClassNew("NFERETORNAEVENTO"))

		aTail(NFERETEVENTORESULT):Id_Ent	:= SPED150->ID_ENT
		aTail(NFERETEVENTORESULT):Lote		:= Val(SPED150->LOTE)
		aTail(NFERETEVENTORESULT):Id_Evento	:= SPED150->ID_EVENTO
		aTail(NFERETEVENTORESULT):Versao	:= LTrim(Str(SPED150->VERSAO,4,2))
		aTail(NFERETEVENTORESULT):Status	:= SPED150->STATUS
		aTail(NFERETEVENTORESULT):Ambiente	:= SPED150->AMBIENTE
		aTail(NFERETEVENTORESULT):cOrgao	:= SPED150->CORGAO
		aTail(NFERETEVENTORESULT):cStat		:= SPED150->CSTATENV
		aTail(NFERETEVENTORESULT):cStatEven	:= SPED150->CSTATEVEN
		aTail(NFERETEVENTORESULT):XML_SIG	:= SPED150->XML_SIG
		aTail(NFERETEVENTORESULT):Prot		:= SPED150->PROTOCOLO

		If SPED150->CSTATENV > 0
			aTail(NFERETEVENTORESULT):xMotivo	:= SPED150->CMOTENV
			aTail(NFERETEVENTORESULT):XML_RET	:= SPED150->XML_RET
		Else
			aTail(NFERETEVENTORESULT):xMotivo	:= " "
			aTail(NFERETEVENTORESULT):XML_RET	:= " "
		Endif

		If SPED150->CSTATEVEN > 0
			aTail(NFERETEVENTORESULT):xMotivoEven	:= SPED150->CMOTEVEN

			//-- Tipo Evento: 110999 - Registro de Saida - SEF/MG
			If SPED150->TPEVENTO == 110999 .And. !Empty(SPED150->XML_RET)
				aTail(NFERETEVENTORESULT):XML_RET	:= SPED150->XML_RET
			Endif
		Else
			aTail(NFERETEVENTORESULT):xMotivoEven	:= " "
		Endif

		dbSelectArea(cAlias)
		dbSkip()
		
	EndDo
EndIf

If Empty(NFERETEVENTORESULT)
	NFERETEVENTORESULT := NIL
EndIf

return NFERETEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0069nferetornaevento

Valida Requisições do Processo TSProc0069nferetornaevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0069nferetornaevento(oJSON , cError)

	local NFERETEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0069", @cError)

	endif

	// Valida se foi passado ou o ID do evento ou a chave da NFE, se ambos não foram passados retorna SoapFault
	If lValid .And. empty(oJSON:Id_Evento) .And. empty(oJSON:EvenChvNFE)
		cError := "004 - ID do evento e chave da NFE não informados."

		lValid := .F.
	EndIf

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0070nferetornaseqevento

Processa requisição do Método nferetornaseqevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0070nferetornaseqevento(oJSON, cError, cReq_ID)

local NFERETSEQEVENRESULT := 0
local lRetorno            := .T.
Local cAlias              := GetNextAlias()
Local cWhere              := ""

Default cError            := ""
Default cReq_ID           := ""

If !Empty(oJSON:TpEvento)
   cWhere	:= "%TPEVENTO = "+Alltrim(oJSON:TpEvento)+"%" 
Else 			
   cWhere	:= "%TPEVENTO <> 0 %"
EndIf

BeginSql Alias cAlias
	SELECT PROTOCOLO, SEQEVENTO
	FROM SPED150 
	WHERE 
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE_CHV = %Exp:oJSON:ChvNfe% AND
		%Exp:cWhere% AND
		%NOTDEL%
	ORDER BY SEQEVENTO DESC
EndSql

If !Eof()
	If Empty( (cAlias)->PROTOCOLO )
		NFERETSEQEVENRESULT := (cAlias)->SEQEVENTO
	Else
		NFERETSEQEVENRESULT := ( (cAlias)->SEQEVENTO + 1 )
	Endif
Else
	NFERETSEQEVENRESULT := 1
Endif

dbSelectArea(cAlias)
dbCloseArea()
dbSelectArea("SPED150")
dbSetOrder(2)

return NFERETSEQEVENRESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0070nferetornaseqevento

Valida Requisições do Processo TSProc0070nferetornaseqevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0070nferetornaseqevento(oJSON , cError)

	local NFERETSEQEVENRESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0070", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0071printservice

Processa requisição do Método printservice do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0071printservice(oJSON, cError, cReq_ID)

Local MONITOR := {}

Local cAlias    := GetNextAlias()
Local cAliasAtu := GetNextAlias()
Local nX        := 0
Local nY        := 0
Local cCampos	:=	"%%"

Default cError	:= ""
Default cReq_ID	:= ""

If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
	cCampos	:=	"%,NFE.PATHIMPRE,NFE.NRVIAS,NFE.FRENTVERS%"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupera as notas que estao na faixa informada                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oJSON:Atualiza == 0
	BeginSql Alias cAlias
		SELECT NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.MODELO
			%Exp:cCampos%
		FROM SPED050 NFE 
		WHERE 
		NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE.NFE_ID >= %Exp:oJSON:IdInicial% AND
		NFE.NFE_ID <= %Exp:oJSON:IdFinal% AND
		NFE.PRINT_DOC = %Exp:oJSON:Condicao% AND
		NFE.STATUS = 6 AND 
		NFE.%NOTDEL%
		ORDER BY NFE.ID_ENT,NFE.NFE_ID
	EndSql

	TcSetField(cAlias,"NRVIAS"	  ,"N",018,0)

	DbSelectArea(cAlias)
	DbGoTop()
	While !(cAlias)->(Eof())
		aadd(MONITOR,WsClassNew("MONITORNFE"))
		nX++
		nY++
		MONITOR[nX]:ID           	:= 	RTrim((cAlias)->NFE_ID)
		MONITOR[nX]:PROTOCOLO    	:= 	(cAlias)->NFE_PROT
		MONITOR[nX]:AMBIENTE     	:= 	(cAlias)->AMBIENTE
		MONITOR[nX]:MODALIDADE   	:= 	(cAlias)->MODALIDADE 
   		MONITOR[nX]:MODELO   	  	:=  (cAlias)->MODELO				
		MONITOR[nX]:ERRO         	:= 	{}
		MONITOR[nX]:RECOMENDACAO 	:= 	""							
		MONITOR[nX]:TEMPODEESPERA	:= 	""
		MONITOR[nX]:TEMPOMEDIOSEF	:= 	0

		If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
			MONITOR[nX]:PATHIMPRESSAO:= (cAlias)->PATHIMPRE
			MONITOR[nX]:NUMERO_VIAS  := (cAlias)->NRVIAS
			MONITOR[nX]:FRENTE_VERSO := (cAlias)->FRENTVERS
		Else                                                                        
			MONITOR[nX]:PATHIMPRESSAO:= ""
			MONITOR[nX]:NUMERO_VIAS  := 1
			MONITOR[nX]:FRENTE_VERSO := "1"
		EndIf

		DbSkip()
		If nY >= 400
			Exit
		EndIf

	EndDo
	DbSelectArea(cAlias)
	dbCloseArea()
	DbSelectArea("SPED050")		
EndIf

If oJSON:Atualiza == 1
	aadd(MONITOR,WsClassNew("MONITORNFE"))
	BeginSql Alias cAliasAtu
		SELECT R_E_C_N_O_,NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.MODELO
			%Exp:cCampos%
		FROM SPED050 NFE 
		WHERE 
		NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE.NFE_ID >= %Exp:oJSON:IdInicial% AND
		NFE.NFE_ID <= %Exp:oJSON:IdFinal% AND
		NFE.PRINT_DOC = %Exp:oJSON:Condicao% AND
		NFE.STATUS = 6 AND 
		NFE.%NOTDEL%
		ORDER BY NFE.ID_ENT,NFE.NFE_ID
	EndSql
	Begin Transaction
	
	TcSetField(cAliasAtu,"NRVIAS"	  ,"N",018,0)
		
	DbSelectArea(cAliasAtu)
	DbGoTop()

	MONITOR[1]:ID           	:= 	RTrim((cAliasAtu)->NFE_ID)
	MONITOR[1]:PROTOCOLO    	:= 	(cAliasAtu)->NFE_PROT
	MONITOR[1]:AMBIENTE     	:= 	(cAliasAtu)->AMBIENTE
	MONITOR[1]:MODALIDADE   	:= 	(cAliasAtu)->MODALIDADE
	MONITOR[1]:MODELO   	  	:=  (cAliasAtu)->MODELO				
	MONITOR[1]:ERRO         	:= 	{}
	MONITOR[1]:RECOMENDACAO 	:= 	""							
	MONITOR[1]:TEMPODEESPERA	:= 	""
	MONITOR[1]:TEMPOMEDIOSEF	:= 	0

	If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
		MONITOR[1]:PATHIMPRESSAO:= (cAliasAtu)->PATHIMPRE
		MONITOR[1]:NUMERO_VIAS  := (cAliasAtu)->NRVIAS
		MONITOR[1]:FRENTE_VERSO := (cAliasAtu)->FRENTVERS
	Else
		MONITOR[1]:PATHIMPRESSAO:= ""
		MONITOR[1]:NUMERO_VIAS  := 1
		MONITOR[1]:FRENTE_VERSO := "1"
	EndIf

	While !(cAliasAtu)->(Eof()) 
		dbSelectArea("SPED050")
		MsGoto((cAliasAtu)->R_E_C_N_O_)		

	 	If SPED050->(SimpleLock()) .And. SPED050->STATUSCANC == 0
			RecLock("SPED050")					
			SPED050->PRINT_DOC   := 1
		EndIf				
		DbSelectArea(cAliasAtu)
		DbSkip()
	EndDo
	End Transaction
	DbSelectArea(cAliasAtu)
	dbCloseArea()
	DbSelectArea("SPED050")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupera as notas que estao na faixa informada                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oJSON:Atualiza == 2
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_,NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.MODELO
			%Exp:cCampos%
		FROM SPED050 NFE 
		WHERE 
		NFE.ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE.NFE_ID >= %Exp:oJSON:IdInicial% AND
		NFE.NFE_ID <= %Exp:oJSON:IdFinal% AND
		NFE.PRINT_DOC = %Exp:oJSON:Condicao% AND
		NFE.STATUS = 6 AND 
		NFE.%NOTDEL%
		ORDER BY NFE.ID_ENT,NFE.NFE_ID
	EndSql

    oJSON:Monitor := {}

	DbSelectArea(cAlias)
	DbGoTop()
	
	TcSetField(cAlias,"NRVIAS"	  ,"N",018,0)
	Begin Transaction
	While !(cAlias)->(Eof())
		dbSelectArea("SPED050")
		MsGoto((cAlias)->R_E_C_N_O_)
	 	If SPED050->(SimpleLock()) .And. SPED050->STATUSCANC == 0
			RecLock("SPED050")					
			SPED050->PRINT_DOC   := 1

			aadd(MONITOR,WsClassNew("MONITORNFE"))
			nX++
			nY++
			MONITOR[nX]:ID           	:= 	RTrim((cAlias)->NFE_ID)
			MONITOR[nX]:PROTOCOLO    	:= 	(cAlias)->NFE_PROT
			MONITOR[nX]:AMBIENTE     	:= 	(cAlias)->AMBIENTE
			MONITOR[nX]:MODALIDADE   	:= 	(cAlias)->MODALIDADE
	   		MONITOR[nX]:MODELO   	  	:=  (cAlias)->MODELO										
			MONITOR[nX]:ERRO         	:= 	{}
			MONITOR[nX]:RECOMENDACAO 	:= 	""							
			MONITOR[nX]:TEMPODEESPERA	:= 	""
			MONITOR[nX]:TEMPOMEDIOSEF	:= 	0

			If SPED050->(FieldPos("PATHIMPRE")>0 .And. FieldPos("NRVIAS")>0 .And. FieldPos("FRENTVERS")>0)
				MONITOR[nX]:PATHIMPRESSAO:= (cAlias)->PATHIMPRE
				MONITOR[nX]:NUMERO_VIAS  := (cAlias)->NRVIAS
				MONITOR[nX]:FRENTE_VERSO := (cAlias)->FRENTVERS
			Else                                                                        
				MONITOR[nX]:PATHIMPRESSAO:= ""
				MONITOR[nX]:NUMERO_VIAS  := 1
				MONITOR[nX]:FRENTE_VERSO := "1"
			EndIf
		Else
			ConOut("[PrintService] Falha ao tentar reservar registro NFE_ID "+RTrim((cAlias)->NFE_ID))	
		EndIf								

		DbSelectArea(cAlias)
		DbSkip()
		If nY >= 400
			Exit
		EndIf

	EndDo
	End Transaction
	DbSelectArea(cAlias)
	dbCloseArea()
	DbSelectArea("SPED050")		
EndIf

return MONITOR

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0071printservice

Valida Requisições do Processo TSProc0071printservice

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0071printservice(oJSON , cError)

	local MONITOR := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0071", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0072remessa

Processa requisição do Método remessa do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0072remessa(oJSON, cError, cReq_ID)

Local aRemessa		:= {}
local NFEOK := wsclassnew("NFESID")
Local nX			:= 0

NFEOK:ID := {}
Default cError		:= ""
Default cReq_ID		:= ""

	
//Status do SPED050
//	     [1] NFe Recebidastop
//       [2] NFe Assinada
//       [3] NFe com falha no schema XML
//       [4] NFe transmitida
//       [5] NFe com problemas
//       [6] NFe autorizada
//       [7] Cancelamento

//SETA DATA E HORA INICIAL DA REQUISICAO
TSSSetDtIniLog() 

for nX := 1 to len(oJSON:Nfe:NOTAS)
	
	default oJSON:Nfe:NOTAS[nX]:MAIL	:= "" 
	default oJSON:Nfe:NOTAS[nX]:valid	:= .F.
	aRemessa := tssNFeRemessa( oJSON:ID_ENT, @oJSON:Nfe:NOTAS[nX]:XML, oJSON:Nfe:NOTAS[nX]:ID, oJSON:Nfe:NOTAS[nX]:MAIL, oJSON:Nfe:NOTAS[nX]:valid, cReq_ID)

	if ( !aRemessa[1] .and. !empty(aRemessa[2]) )
		lRetorno	:= aRemessa[1]

		cError :=	WS_PROC+CRLF+;
					aRemessa[2]
						
	elseif ( aRemessa[1] )
		
		aAdd(NfeOk:ID,oJSON:Nfe:NOTAS[nX]:ID)
		oJSON:Nfe:NOTAS[nX]:valid := .T.
	endif			
	
next nX  


If Empty(NfeOk:ID)
	NfeOk:ID := {}

endIf 

MsUnlockAll()
	
if( !empty(cError) )	
	NFEOK := nil

endif

if NFEOK == nil .or. empty(NfeOk:ID)
	setSendReq(.F.)	
endif

asize(aRemessa, 0)

return NFEOK

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0072remessa

Valida Requisições do Processo TSProc0072remessa

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0072remessa(oJSON , cError)

	local NFEOK := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0072", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0073remessa3

Processa requisição do Método remessa3 do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0073remessa3(oJSON, cError, cReq_ID)

	local REMESSA3RETNOTAS	:= Nil
	local aTemp				:= {}
	local nX				:= 0
	local lValid			:= .F.

	default cError	:= ""
	default cReq_ID := ""

	REMESSA3RETNOTAS := wsClassNew( "REMESSA3RETNOTAS" )
	REMESSA3RETNOTAS:NOTAS := {}

	// Realiza as remessas
	for nX := 1 to len( oJSON:Remessa3EnvNotas:NOTAS )
	
		default oJSON:Remessa3EnvNotas:NOTAS[nX]:VALID := .F.
		default oJSON:Remessa3EnvNotas:NOTAS[nX]:CONTINGENCIA := .F.
		
		if FWisInCallStack("TSSProcRequest")
			oJSON:Remessa3EnvNotas:NOTAS[nX]:XML := decode64(oJSON:Remessa3EnvNotas:NOTAS[nX]:XML)
		endif
		
		aTemp	:= tssRem3( oJSON:ID_Ent, { { oJSON:Remessa3EnvNotas:NOTAS[nX]:ID, oJSON:Remessa3EnvNotas:NOTAS[nX]:MODELO, oJSON:Remessa3EnvNotas:NOTAS[nX]:XML,  oJSON:Remessa3EnvNotas:NOTAS[nX]:VALID, oJSON:Remessa3EnvNotas:NOTAS[nX]:CONTINGENCIA, cReq_ID} } )
		
		aAdd( REMESSA3RETNOTAS:NOTAS, wsClassNew( "REMESSA3RETNOTA" ) )
	
		aTail( REMESSA3RETNOTAS:NOTAS ):SUCESSO	:= .T.
		aTail( REMESSA3RETNOTAS:NOTAS ):ID	 		:= oJSON:Remessa3EnvNotas:NOTAS[nX]:ID
	
		if aTemp[1][nX][1] <> Nil .And. !empty( aTemp[1][nX][1] )
			aTail( REMESSA3RETNOTAS:NOTAS ):SUCESSO				:= aTemp[1][nX][1][1]
			aTail( REMESSA3RETNOTAS:NOTAS ):XMLPROT				:= aTemp[1][nX][1][2]
			aTail( REMESSA3RETNOTAS:NOTAS ):XMLSIG				:= aTemp[1][nX][1][3]
			lValid := .T.
		else
			aTail( REMESSA3RETNOTAS:NOTAS ):REJEICAO			:= wsClassNew( "REMESSA3RETREJEICAO" )
			aTail( REMESSA3RETNOTAS:NOTAS ):REJEICAO:CODIGO		:= aTemp[1][nX][2]
			aTail( REMESSA3RETNOTAS:NOTAS ):REJEICAO:DESCRICAO	:= aTemp[1][nX][3]
		endif

		if FWisInCallStack("TSSLocalBroker")
			SPED050->( dbSetOrder( 1 ) )
			if SPED050->( dbSeek( oJSON:ID_Ent + oJSON:Remessa3EnvNotas:NOTAS[nX]:ID ) )
				oJSON:Remessa3EnvNotas:NOTAS[nX]:XML := encode64(SPED050->XML_ERP)
			endif
			oJSON:Remessa3EnvNotas:NOTAS[nX]:CONTINGENCIA := subStr( spedGetMV( "MV_MODNFCE", oJSON:ID_Ent, "1" ), 1, 1 ) == "2"
			oJSON:Remessa3EnvNotas:NOTAS[nX]:VALID := lValid
		endif
		
		setSendReq(lValid)
				
	next nX

return REMESSA3RETNOTAS

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0073remessa3

Valida Requisições do Processo TSProc0073remessa3

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0073remessa3(oJSON , cError)
	local nX			:= 0
	local REMESSA3RETNOTAS := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	private aNotas		:= {}
	
	lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0073", @cError)

	// Bloqueio de envio em produção TOTVS
	If lValid .And. SpedGetMv("MV_TOTVS",oJSON:Id_Ent,"1") == "1" .And. Left(LTrim(SPED001->CNPJ),8) == "53113791" .And. Val(SpedGetMv("MV_AMBNFCE",oJSON:Id_Ent,"2")) == 1
		cError :=	WS_PROC+CRLF+;
				"005 - Entidade [" + oJSON:Id_Ent + "] não está habilitada para transmissão em produção"

		lValid := .F.
	Endif

	if lValid
		aNotas := oJSON:Remessa3EnvNotas:NOTAS
		
		// Valida integridade das notas recebidas
		for nX := 1 to len( aNotas )
			
			if type( "aNotas[" + allTrim( str( nX ) ) + "]:ID" ) == "U" .or. empty( allTrim( aNotas[nX]:ID ) ) .or.;
				type( "aNotas[" + allTrim( str( nX ) ) + "]:XML" ) == "U" .or. empty( allTrim( aNotas[nX]:XML ) )
				
				cError :=	WS_PROC+CRLF+;
							"002 - As informações obrigatórias de uma ou mais notas não foram recebidas."
	
				lValid := .F.
				Exit
	
			endif
			
			if type( "aNotas[" + allTrim( str( nX ) ) + "]:MODELO" ) <> "U" .and. !empty( aNotas[nX]:MODELO ) .and.;
				aNotas[nX]:MODELO <> "55" .and. aNotas[nX]:MODELO <> "65"
				
				cError :=	WS_PROC+CRLF+;
							"003 - O modelo especificado para uma ou mais notas é inválido."
	
				lValid := .F.
				Exit
				
			endif
			
			if type( "aNotas[" + allTrim( str( nX ) ) + "]:MODELO" ) <> "U" .and. aNotas[nX]:MODELO == "65" .and. len( aNotas ) > 1
	
				cError :=	WS_PROC+CRLF+;
							"004 - NFC-e devem ser enviadas apenas em lotes de no máximo uma ocorrência."
	
				lValid := .F.
				Exit
	
			endif
			
		next nX
	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0074remessaevento

Processa requisição do Método remessaevento do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0074remessaevento(oJSON, cError, cReq_ID)

local NFEREMEVENTORESULT	:= {}

local aRetorno				:= {}
local nX					:= 0

Default cError				:= ""
Default cReq_ID				:= ""

//-- Executa a remessa do evento
aRetorno := TSSRemessaEvento( oJSON:Id_Ent, oJSON:Xml_Lote )

//-- Processamento OK
if aRetorno[1]

	NFEREMEVENTORESULT := aClone(aRetorno[3])

else

	cError :=	WS_PROC+CRLF+;
				aRetorno[2]

endif

if empty(NFEREMEVENTORESULT)

	NFEREMEVENTORESULT := {}

endIf

MsUnlockAll()

return NFEREMEVENTORESULT

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0074remessaevento

Valida Requisições do Processo TSProc0074remessaevento

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0074remessaevento(oJSON , cError)

	local NFEREMEVENTORESULT := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0074", @cError)

	endif

return lValid

#DEFINE TANDANFE 716800
//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0075retornadanfe

Processa requisição do Método retornadanfe do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0075retornadanfe(oJSON, cError, cReq_ID)

local DANFENFE		:= NIL

Local nModalidade	:= 0
Local nHandle		:= 0
Local cFile			:= ""
Local cOutput		:= ""
Local cDanfe		:= ""
Local nSize			:= 0
Local oDANFE		:= nil

default cError		:= ""
default cReq_ID		:= ""

nModalidade := Val(SubStr(SpedGetMv("MV_MODALID",oJSON:ID_ENT),1,1))

dbSelectArea("SPED050")
dbSetOrder(1)
If DbSeek(oJSON:ID_ENT+oJSON:DanfeID:ID)
	Begin Transaction
		oDANFE := WsClassNew("NfeDANFE")
		oDANFE:ID := SPED050->NFE_ID
		cFile := SPED050->Id_Ent+SPED050->NFE_ID
		aTemp	:= TSSGetInfImp(1,"SPED050")
		cOutput := "/system/"+cFile+IIF(oJSON:DanfeID:TYPE == 2, ".pdf", ".rel")
		If File(cOutput) .Or. TSSRelDanfe(aTemp, cFile, oJSON:DanfeID:TYPE == 2)
			nHandle := FOpen(cOutput)
			If nHandle > 0
				nSize := FSeek(nHandle, 0, 2) //Retorna tamanho do arquivo
				FSeek(nHandle, 0)
				If oJSON:DanfeID:Part > 1
					//Potencialmente a DANFE gerada pode ultrapassar o limite
					//de 1 mb. É pouquíssimo provável que aconteça,
					//mas por via das dúvidas foi criada a propriedade Part,
					//onde o cliente diz qual parte da DANFE ele quer receber
					//a princípio cada parte terá 700 KB, mas isso pode ser diminuído
					//caso surja a necessidade de aplicar este recurso com mais
					//frequência
					FSeek(nHandle, (oJSON:DanfeID:Part - 1)*TANDANFE)
				EndIf
				//Limitar a leitura em 700 KB, pois o processamento para base64
				//irá aumentar em 1/3 o tamanho da informação
				FRead(nHandle, cDanfe, TANDANFE)
				oDANFE:DANFE := cDanfe
				//LastPart será verdadeiro se a quantidade de bytes lidos nas
				//consecutivas solicitações for maior ou igual ao tamanho do arquivo
				oDANFE:LASTPART := IIF(Max(oJSON:DanfeID:Part, 1)*TANDANFE >= nSize, 1, 0)
				FClose(nHandle)
				//Caso a última parte tenha sido enviada o arquivo é apagado
				//do contrário, ele é mantido para tornar o próximo envio
				//mais rápido
				If oDANFE:LASTPART == 1
					FErase(cOutput)
				EndIf

				DANFENFE := oDANFE
			Else
				cError :=	WS_PROC+CRLF+;
							"037 - Falha de criação da DANFE"
			EndIf
		EndIf
	End Transaction
Else
	cError :=	WS_PROC+CRLF+;
				"004 - Nota fiscal eletrônica não encontrada"
EndIf

return DANFENFE

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0075retornadanfe

Valida Requisições do Processo TSProc0075retornadanfe

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0075retornadanfe(oJSON , cError)

	local DANFENFE := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0075", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0076retornafaixa

Processa requisição do Método retornafaixa do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0076retornafaixa(oJSON, cError, cReq_ID, oRetCloud)

Local NFEAUTORIZADA	:= {}
Local aNota			:= {}

Local cAlias		:= GetNextAlias()

Local nBytes		:= 0

local cWhere		:= ""

Default	cError		:= ""
Default cReq_ID		:= ""

if(oRetCloud <> nil)
	NFEAUTORIZADA := oRetCloud

else
	NFEAUTORIZADA := wsClassNew( "NFE3" )
	NFEAUTORIZADA:Notas := {}

endif

if isLocalBroker()
	cWhere += " MODALIDADE = 2 "
else 
	cWhere += " 1 = 1 "
endif
cWhere := "%" + cWhere + "%" 

Begin Transaction			
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_ 
		FROM SPED050
		WHERE 
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		RTrim(NFE_ID) >= %Exp:rtrim(oJSON:IdInicial)% AND
		RTrim(NFE_ID) <= %Exp:rtrim(oJSON:IdFinal)% AND
		%Exp:cWhere% AND
		%NOTDEL%
		ORDER BY ID_ENT,NFE_ID
	EndSql
	dbSelectArea(cAlias)
	dbGotop()
	While !Eof()
		dbSelectArea("SPED050")
		dbSetOrder(1)
		DbGoto((cAlias)->R_E_C_N_O_ )
		If (oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock()))

			//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
			if( aScan( NFEAUTORIZADA:Notas, {|x| alltrim(x:id) == alltrim(SPED050->NFE_ID) } ) <> 0 )
				dbSelectArea(cAlias)
				dbSkip()
				loop
			endif

			aNota := WsClassNew("NFES3")
			aNota:ID        := SPED050->NFE_ID
			aNota:NFE       := WsClassNew("NFEPROTOCOLO")
			aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))

			nBytes += Len(aNota:NFE:XML)

			dbSelectArea("SPED054")
			dbSetOrder(3)
			If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
				DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") //EPEC NFe
				aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
				aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)

				nBytes += Len(aNota:NFE:XMLPROT)
			EndIf
			DEFAULT aNota:NFE:PROTOCOLO       := ""
			DEFAULT aNota:NFE:XMLPROT         := ""			
			If !Empty(SPED050->XML_SIGCAN)
				aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
				aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)

				nBytes += Len(aNota:NFECANCELADA:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
					aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
					aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
					
					nBytes += Len(aNota:NFECANCELADA:XMLPROT)
				EndIf
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
					aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
					aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
					
					nBytes += Len(aNota:NFECANCELADA:XMLPROT)
				EndIf
				DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
				DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
			EndIf
			If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
			    RecLock("SPED050")
			    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
			EndIf
			If SPED050->(FieldPos("DATE_ENFE"))>0 .And. SPED050->(FieldPos("TIME_ENFE"))>0
			    If Empty(SPED050->DATE_ENFE) .And. Empty(SPED050->TIME_ENFE)
				    RecLock("SPED050")
					SPED050->DATE_ENFE	:=	Date()
					SPED050->TIME_ENFE	:=	Time()
				EndIf			
			EndIf
			If nBytes > 450000 .And. Len(NFEAUTORIZADA:Notas)>1
				Exit
			EndIf

			aadd(NFEAUTORIZADA:Notas,aNota)

		EndIf

		dbSelectArea(cAlias)
		dbSkip()
	EndDo
	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED050")
End Transaction

return NFEAUTORIZADA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0076retornafaixa

Valida Requisições do Processo TSProc0076retornafaixa

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0076retornafaixa(oJSON , cError)

	local NFEAUTORIZADA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0076", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0077retornanfestatus

Processa requisição do Método retornanfestatus do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0077retornanfestatus(oJSON, cError, cReq_ID, oRetCloud)

Local STATUSNFES	:=	NIL

Local cAlias		:= 	GetNextAlias()
Local aNota			:= 	{}
Local nBytes		:= 	0
Local lRej			:=	.F.

Local cWhere		:= ""

Default cError		:= ""
Default cReq_ID		:= ""


if(oRetCloud <> nil)
	STATUSNFES := oRetCloud

else
	STATUSNFES := WsClassNew("NFE6")
	STATUSNFES:Notas := {}

endif

if isLocalBroker()
	cWhere += " A.MODALIDADE = 2 "
else 
	cWhere += " 1 = 1 "
endif
cWhere := "%" + cWhere + "%" 

BeginSql Alias cAlias
	SELECT A.R_E_C_N_O_ RECNO_050, MAX(B.R_E_C_N_O_) RECNO_054
	FROM SPED050 A LEFT JOIN SPED054 B ON(A.ID_ENT = B.ID_ENT AND A.NFE_ID = B.NFE_ID AND B.%NOTDEL%)
	WHERE 
	rtrim(A.ID_ENT) = %Exp:rtrim(oJSON:ID_ENT)% AND
	rtrim(A.NFE_ID) >= %Exp:rtrim(oJSON:IdInicial)% AND
	A.NFE_ID <= %Exp:oJSON:IdFinal% AND
	%Exp:cWhere% AND
	A.%NOTDEL%
	GROUP BY A.R_E_C_N_O_
EndSql

dbSelectArea(cAlias)
dbGotop()

if (cAlias)->(!Eof())
	TcSetField(cAlias,"RECNO_050","N",10,0)
	TcSetField(cAlias,"RECNO_054","N",10,0)

elseif( isLocalBroker() .and. oRetCloud == nil)
    STATUSNFES := nil

endif

While !Eof()

	dbSelectArea("SPED050")
	dbSetOrder(1)
	DbGoto((cAlias)->RECNO_050 )
	If (cAlias)->RECNO_054>0

		//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
		if( aScan( STATUSNFES:Notas, {|x| alltrim(x:id) == alltrim(SPED050->NFE_ID) } ) <> 0 )
			dbSelectArea(cAlias)
			dbSkip()
			loop
		endif

		SPED054->(DbGoto((cAlias)->RECNO_054))					    
		lRej	:=	.F.
		aNota := WsClassNew("NFES6")
		aNota:ID        := SPED050->NFE_ID
		aNota:NFE       := WsClassNew("NFEPROTOCOLO")
		If SPED050->MODALIDADE <> 5 .OR. Empty(SPED050->XML_DPEC)
			aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))
		Else
			aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,IIF ("envDPEC"$SPED050->XML_SIG,SPED050->XML_ERP,SPED050->XML_SIG)))
		EndIf						
		nBytes += Len(aNota:NFE:XML)

		dbSelectArea("SPED054")
		dbSetOrder(3)
		If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
			DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
			DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .Or. ;
			DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .Or. ;
			DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .Or. ;
			( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
			( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
			( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") .And. SPED050->MODALIDADE <> 5 ) //EPEC NFe
			
			aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
			aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)
			nBytes 	+= 	Len(aNota:NFE:XMLPROT)
			lRej	:=	.T.
		
		EndIf

		DEFAULT aNota:NFE:PROTOCOLO       := ""
		DEFAULT aNota:NFE:XMLPROT         := ""			
		If !Empty(SPED050->XML_SIGCAN)
			aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
			aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)

			nBytes += Len(aNota:NFECANCELADA:XML)
	
			dbSelectArea("SPED054")
			dbSetOrder(3)
			If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
				aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
				aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
				
				nBytes 	+= 	Len(aNota:NFECANCELADA:XMLPROT)
				lRej	:=	.T.
			EndIf

			If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
				aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
				aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
					
				nBytes 	+= 	Len(aNota:NFECANCELADA:XMLPROT)
				lRej	:=	.T.
			EndIf

			DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
			DEFAULT aNota:NFECANCELADA:XMLPROT     := ""

		EndIf
			
		If !Empty(SPED050->XML_DPEC)
			aNota:DPEC		        := WsClassNew("NFEPROTOCOLO")
			aNota:DPEC:XML		    := AllTrim(SPED050->XML_DPEC)
			
			nBytes += Len(aNota:DPEC:XML)
			
			If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID).AND. SPED050->STATUSDPEC == 6
				aNota:DPEC:PROTOCOLO       := SPED050->REG_DPEC
				lRej	:=	.T.								
			EndIf
			
			dbSelectArea("SPED054")
			dbSetOrder(3)
			
			If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136")//EPEC NFe
				aNota:DPEC:XMLPROT         := AllTrim(SPED054->XML_PROT)								
				nBytes 	+= 	Len(aNota:DPEC:XMLPROT)
			EndIf                        

			DEFAULT aNota:DPEC:PROTOCOLO   := ""
			DEFAULT aNota:DPEC:XMLPROT     := ""

		EndIf
			
		If !lRej 
			SPED054->(DbGoto((cAlias)->RECNO_054))
			if (DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302")  .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303")) .and. !Empty(SPED054->XML_PROT)
			
				cXmlRej 		:= AllTrim(SPED054->XML_PROT)
				aNota:REJ		:= WsClassNew("NFEPROTOCOLO")
				aNota:REJ:XML	:= EncodeUTF8(AllTrim(cXmlRej))
			else
			
				cXmlRej	:=	"<protNFe>"
				cXmlRej	+=	"<infProt>"
				cXmlRej	+=	"<chNFe>"+AllTrim(SPED054->NFE_CHV)+"</chNFe>"
				cXmlRej	+=	"<cStat>"+AllTrim(SPED054->CSTAT_SEFR)+"</cStat>"
				cXmlRej	+=	"<xMotivo>"+TssNoAcento(AllTrim(SPED054->XMOT_SEFR))+"</xMotivo>"
				cXmlRej	+=	"</infProt>"
				cXmlRej	+=	"</protNFe>"
				
				aNota:REJ		:= WsClassNew("NFEPROTOCOLO")
				aNota:REJ:XML	:=	EncodeUTF8(AllTrim(cXmlRej))
			endif	
	
			
			nBytes += Len(EncodeUTF8(AllTrim(cXmlRej)))
		EndIf
				
		If nBytes > 450000 .And. Len(STATUSNFES:Notas)>1
			Exit
		EndIf
	
		aadd(STATUSNFES:Notas,aNota)
	EndIf

	dbSelectArea(cAlias)
	dbSkip()
EndDo

dbSelectArea(cAlias)
dbCloseArea()

return STATUSNFES

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0077retornanfestatus

Valida Requisições do Processo TSProc0077retornanfestatus

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0077retornanfestatus(oJSON , cError)

	local STATUSNFES := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0077", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0078retornanfservicos

Processa requisição do Método retornanfservicos do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0078retornanfservicos(oJSON, cError, cReq_ID, oRetCloud)

local NSEGERADA		:= NIL

Local nX		:= 0
Local nBytes		:= 0
Local aNota		:= {}
Local nModalidade	:= 0
Local cIn		:= ""
Local cAlias		:= GetNextAlias()
local cWhere		:= ""

Default cError		:= ""
Default cReq_ID		:= ""

nModalidade := Val(SubStr(SpedGetMv("MV_MODALID",oJSON:ID_ENT),1,1))

if(oRetCloud <> nil)
	NSEGERADA := oRetCloud

else
	NSEGERADA := WsClassNew("NFE8")
	NSEGERADA:Notas := {}

endif

For nX := 1 To Len(oJSON:NfeID:Notas)
	//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
	if( aScan( NSEGERADA:Notas, {|x| alltrim(x:id) == alltrim(oJSON:NfeID:Notas[nX]:ID) } ) <> 0 )
		loop
	endif

    cIn += "'" + allTrim(oJSON:NfeID:Notas[nX]:ID) + "'"
	
	if(nX < Len(oJSON:NfeID:Notas))
        cIn += ","
        
	endIf
    
next nX

cIn := "%"+cIn+"%"

cWhere := ""
if isLocalBroker()
	cWhere += " MODALIDADE = 2 "
else 
	cWhere += " 1 = 1 "
endif
cWhere := "%" + cWhere + "%" 

Begin Transaction
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED050
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE_ID IN(%Exp:cIn%) AND
		%Exp:cWhere% AND
		%NOTDEL%
		ORDER BY ID_ENT,NFE_ID
	EndSql
			
	dbSelectArea(cAlias)
	dbGotop()

	While !Eof()
		dbSelectArea("SPED050")
		dbSetOrder(1)
		dbGoto((cAlias)->R_E_C_N_O_ )

		If oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock())
			Begin Transaction					
				aNota := WsClassNew("NFES8")
				aNota:ID        := SPED050->NFE_ID
				aNota:NUMNSE    := SPED050->NUM_NSE
				aNota:NFE       := WsClassNew("NFEPROTOCOLO")
				aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))

				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ; 
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136")

					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)

					nBytes += Len(aNota:NFE:XMLPROT)
				Elseif DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302")  .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303")  
					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT								
				EndIf
				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			

				If !Empty(SPED050->XML_SIGCAN)
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)

					nBytes += Len(aNota:NFECANCELADA:XML)

					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") 
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf

					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
				EndIf
				If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
				    RecLock("SPED050")
				    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
				EndIf

			End Transaction
			If nBytes > 450000 .And. Len(NSEGERADA:Notas)>1
				nX := Len(oJSON:NfeID:Notas)+1
				Exit
			EndIf
			aadd(NSEGERADA:Notas,aNota)
		EndIf

		dbSelectArea(cAlias)
		dbSkip()
	EndDo

	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED050")
End Transaction

return NSEGERADA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0078retornanfservicos

Valida Requisições do Processo TSProc0078retornanfservicos

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0078retornanfservicos(oJSON , cError)

	local NSEGERADA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0078", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0079retornanotas

Processa requisição do Método retornanotas do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0079retornanotas(oJSON, cError, cReq_ID, oRetCloud)

local NFEAUTORIZADA := NIL

Local nX         	:= 0
Local nBytes     	:= 0
Local aNota      	:= {}
Local nModalidade	:= 0
Local cIn		:= ""
Local cAlias		:= GetNextAlias()
local cWhere		:= ""
Default cError		:= ""
Default cReq_ID		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida as notas fiscais antes da gravaçao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
nModalidade := Val(SubStr(SpedGetMv("MV_MODALID",oJSON:ID_ENT),1,1))

if(oRetCloud <> nil)
	NFEAUTORIZADA := oRetCloud

else
	NFEAUTORIZADA := WsClassNew("NFE3")
	NFEAUTORIZADA:Notas := {}

endif

For nX := 1 To Len(oJSON:NfeID:Notas)
	//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
	if( aScan( NFEAUTORIZADA:Notas, {|x| alltrim(x:id) == alltrim(oJSON:NfeID:Notas[nX]:ID) } ) <> 0 )
		loop
	endif

	cIn += "'" + allTrim(oJSON:NfeID:Notas[nX]:ID) + "'"
	
	if(nX < Len(oJSON:NfeID:Notas))
	    cIn += ","
	
	endif

next nX

cIn := "%" + cIn + "%"

cWhere := ""
if isLocalBroker()
	cWhere += " MODALIDADE = 2  "
else 
	cWhere += " 1 = 1 "
endif
cWhere := "%" + cWhere + "%" 

Begin Transaction
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED050
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		rtrim(NFE_ID) IN(%Exp:cIn%) AND
		%Exp:cWhere% AND
		%NOTDEL%
		ORDER BY ID_ENT,NFE_ID
	EndSql
				
	dbSelectArea(cAlias)
	dbGotop()

	While !Eof()
		dbSelectArea("SPED050")
		dbSetOrder(1)
		dbGoto((cAlias)->R_E_C_N_O_ )

		If oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock())
			Begin Transaction					
				aNota := WsClassNew("NFES3")
				aNota:ID        := SPED050->NFE_ID
				aNota:NFE       := WsClassNew("NFEPROTOCOLO")
				If SPED050->MODALIDADE <> 5 .OR. Empty(SPED050->XML_DPEC)
			   		aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))
				Else
			   		aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_DPEC,SPED050->XML_SIG))
				EndIf
				If DecodeUtf8( aNota:NFE:XML ) <> Nil
					aNota:NFE:XML := DecodeUtf8( aNota:NFE:XML ) 
				EndIf
				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136")

					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)

					nBytes += Len(aNota:NFE:XMLPROT)
				EndIf
				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			
				If SPED050->STATUS == 7 .And. SPED050->STATUSCANC == 2 .And. ;
					!Empty(SPED050->XML_SIGCAN) .And. ( "SIGNATURE" $ Upper( SPED050->XML_SIGCAN ) .Or. SPED050->TOTVSCOLAB='TC')
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)

					nBytes += Len(aNota:NFECANCELADA:XML)

					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := SPED054->XML_PROT

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
				EndIf
				If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
				    RecLock("SPED050")
				    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
					SPED050->(MsUnlock())
				EndIf
				If SPED050->(FieldPos("DATE_ENFE"))>0 .And. SPED050->(FieldPos("TIME_ENFE"))>0
				    If Empty(SPED050->DATE_ENFE) .And. Empty(SPED050->TIME_ENFE)
					    RecLock("SPED050")
						SPED050->DATE_ENFE	:=	Date()
						SPED050->TIME_ENFE	:=	Time()
						SPED050->(MsUnlock())
					EndIf			
				EndIf	
			End Transaction
			If nBytes > 450000 .And. Len(NFEAUTORIZADA:Notas)>1
				nX := Len(oJSON:NfeID:Notas)+1
				Exit
			EndIf
			aadd(NFEAUTORIZADA:Notas,aNota)
		EndIf

		dbSelectArea(cAlias)
		dbSkip()

	Enddo

	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED050")

End Transaction

return NFEAUTORIZADA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0079retornanotas

Valida Requisições do Processo TSProc0079retornanotas

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0079retornanotas(oJSON , cError)

	local NFEAUTORIZADA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0079", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0080retornanotasdepecnx

Processa requisição do Método retornanotasdepecnx do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0080retornanotasdepecnx(oJSON, cError, cReq_ID, oRetCloud)

local NFEAUTORIZADEPECNX	:= NIL

Local nX					:= 0
Local nBytes				:= 0
Local aNota					:= {}
Local cIn		:= ""
Local cAlias	:= GetNextAlias()

local cWhere	:= ""

Default cError				:= ""
Default cReq_ID				:= ""

if(oRetCloud <> nil)
	NFEAUTORIZADEPECNX := oRetCloud

else
	NFEAUTORIZADEPECNX := WsClassNew("NFE9")
	NFEAUTORIZADEPECNX:Notas := {}

endif

For nX := 1 To Len(oJSON:NfeID:Notas)
	//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
	if( aScan( NFEAUTORIZADEPECNX:Notas, {|x| alltrim(x:id) == alltrim(oJSON:NfeID:Notas[nX]:ID) } ) <> 0 )
		loop
	endif

	cIn += "'" + allTrim(oJSON:NfeID:Notas[nX]:ID) + "'"
	
	if(nX < Len(oJSON:NfeID:Notas))
	    cIn += ","
	    
	endif

next nX

cIn := "%" + cIn + "%"
cWhere := ""
if isLocalBroker()
	cWhere += " MODALIDADE = 2 "
else 
	cWhere += " 1 = 1 "
endif
cWhere := "%" + cWhere + "%" 

Begin Transaction
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED050
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT% AND
		NFE_ID IN(%Exp:cIn%) AND
		%Exp:cWhere% AND
		%NOTDEL%
		ORDER BY ID_ENT,NFE_ID
	EndSql
				
	dbSelectArea(cAlias)
	dbGotop()

	While !Eof()
		dbSelectArea("SPED050")
		dbSetOrder(1)
		dbGoto((cAlias)->R_E_C_N_O_ )

		If oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock())
			Begin Transaction					
				aNota := WsClassNew("NFES9")
				aNota:ID        := SPED050->NFE_ID
				aNota:NFE       := WsClassNew("NFEPROTOCOLO")
				aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,IIF ("envDPEC"$SPED050->XML_SIG,SPED050->XML_ERP,SPED050->XML_SIG)))
				If DecodeUtf8( aNota:NFE:XML ) <> Nil
					aNota:NFE:XML := DecodeUtf8( aNota:NFE:XML ) 
				EndIf

				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .Or. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .Or. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") .And. SPED050->MODALIDADE <> 5 )

					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)
					nBytes += Len(aNota:NFE:XMLPROT)
				EndIf
				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			
				If SPED050->STATUS == 7 .And. SPED050->STATUSCANC == 2 .And. ;
					!Empty(SPED050->XML_SIGCAN) .And. ( "SIGNATURE" $ Upper( SPED050->XML_SIGCAN ) .Or. SPED050->TOTVSCOLAB='TC' )
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)
					
					nBytes += Len(aNota:NFECANCELADA:XML)

					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := SPED054->XML_PROT

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
				EndIf
				If !Empty(SPED050->XML_DPEC)
					aNota:DPEC		        := WsClassNew("NFEPROTOCOLODEPEC")
					aNota:DPEC:XML		    := AllTrim(SPED050->XML_DPEC)
					SPED054->(dbSetOrder(3))
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ;
						DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
						DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") //EPEC
						aNota:DPEC:DATADEPEC := SPED054->DTREC_SEFR
						aNota:DPEC:HORADEPEC := SPED054->HRREC_SEFR	
						aNota:DPEC:XMLPROT   :=	SPED054->XML_PROT
						nBytes += Len(aNota:DPEC:XML)
					EndIf

					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID).AND. SPED050->STATUSDPEC == 6
						aNota:DPEC:PROTOCOLO       := SPED050->REG_DPEC
					EndIf
					DEFAULT aNota:DPEC:PROTOCOLO   := ""
					DEFAULT aNota:DPEC:XMLPROT     := ""
				EndIf
				If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
				    RecLock("SPED050")
				    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
				    SPED050->(MsUnLock())
				EndIf

				If SPED050->(FieldPos("DATE_ENFE"))>0 .And. SPED050->(FieldPos("TIME_ENFE"))>0
				    If Empty(SPED050->DATE_ENFE) .And. Empty(SPED050->TIME_ENFE)
					    RecLock("SPED050")
						SPED050->DATE_ENFE	:=	Date()
						SPED050->TIME_ENFE	:=	Time()
						SPED050->(MsUnLock())
					EndIf			
				EndIf

			End Transaction
			If nBytes > 450000 .And. Len(NFEAUTORIZADEPECNX:Notas)>1
				nX := Len(oJSON:NfeID:Notas)+1
				Exit
			EndIf
			aadd(NFEAUTORIZADEPECNX:Notas,aNota)
		EndIf

		dbSelectArea(cAlias)
		dbSkip()
	EndDo

	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED050")
End Transaction

return NFEAUTORIZADEPECNX

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0080retornanotasdepecnx

Valida Requisições do Processo TSProc0080retornanotasdepecnx

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0080retornanotasdepecnx(oJSON , cError)

	local NFEAUTORIZADEPECNX := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0080", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0081retornanotasnx

Processa requisição do Método retornanotasnx do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0081retornanotasnx(oJSON, cError, cReq_ID, oRetCloud)

Local NFEAUTORIZADANX	:= NIL

Local nX		:= 0
Local nBytes		:= 0
Local aNota		:= {}
Local cIn		:= ""
Local cAlias		:= GetNextAlias()
local cWhere 	:= ""

Default cError			:= ""
Default cReq_ID			:= ""

if(oRetCloud <> nil)
	NFEAUTORIZADANX := oRetCloud

else
	NFEAUTORIZADANX := WsClassNew("NFE5")
	NFEAUTORIZADANX:Notas := {}

endif

For nX := 1 To Len(oJSON:NfeID:Notas)
	//QUANDO PROCESSADO PELO TSSOFFLINE, CONSIDERA RETORNO DO CLOUD
	if( aScan( NFEAUTORIZADANX:Notas, {|x| alltrim(x:id) == alltrim(oJSON:NfeID:Notas[nX]:ID) } ) <> 0 )
		loop
	endif

    cIn += "'" + allTrim(oJSON:NfeID:Notas[nX]:ID) + "'"
	
	if(nX < Len(oJSON:NfeID:Notas))
        cIn += ","
    
    endif

next nX

cWhere := " rtrim(NFE_ID) IN ( " + cIn + ")"
if isLocalBroker()
	cWhere += " AND MODALIDADE = 2 "
else 
	cWhere += " AND 1 = 1 "
endif
cWhere := "%" + cWhere + "%"

Begin Transaction
	BeginSql Alias cAlias
		SELECT R_E_C_N_O_
		FROM SPED050
		WHERE
		ID_ENT = %Exp:oJSON:ID_ENT%  
		AND %exp:cWhere%	
		AND	%NOTDEL%
		ORDER BY ID_ENT,NFE_ID
	EndSql
				
	dbSelectArea(cAlias)
	dbGotop()
	

	While !Eof()
		dbSelectArea("SPED050")
		dbSetOrder(1)
		dbGoto((cAlias)->R_E_C_N_O_ )

		If oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock())
			Begin Transaction					
				aNota := WsClassNew("NFES5")
				aNota:ID        := SPED050->NFE_ID
				aNota:NFE       := WsClassNew("NFEPROTOCOLO")
				aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,IIF ("envDPEC"$SPED050->XML_SIG,SPED050->XML_ERP,SPED050->XML_SIG)))
				aNota:MODALIDADETRANS:= SPED050->MODALIDADE

				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .OR. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .OR. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .OR. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .OR. ;
					DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .OR. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .And. SPED050->MODALIDADE <> 5 ) .Or. ;
					( DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") .And. SPED050->MODALIDADE <> 5 ) //EPEC NFe
					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)

					nBytes += Len(aNota:NFE:XMLPROT)
				EndIf
				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			
				If SPED050->STATUS == 7 .And. SPED050->STATUSCANC == 2 .And. ;
					!Empty(SPED050->XML_SIGCAN) .And. ( "SIGNATURE" $ Upper( SPED050->XML_SIGCAN ) .Or. SPED050->TOTVSCOLAB='TC')
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)

					nBytes += Len(aNota:NFECANCELADA:XML)

					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")  
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := SPED054->XML_PROT

						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
				EndIf
				If !Empty(SPED050->XML_DPEC)
					aNota:DPEC		        := WsClassNew("NFEPROTOCOLODEPEC")
					aNota:DPEC:XML		    := AllTrim(SPED050->XML_DPEC)
					SPED054->(dbSetOrder(3))
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ;
						DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
						DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") //EPEC NFe
						aNota:DPEC:DATADEPEC := SPED054->DTREC_SEFR
						aNota:DPEC:HORADEPEC := SPED054->HRREC_SEFR	
						aNota:DPEC:XMLPROT   :=	SPED054->XML_PROT
						nBytes += Len(aNota:DPEC:XML)
					EndIf

					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID).AND. SPED050->STATUSDPEC == 6
						aNota:DPEC:PROTOCOLO       := SPED050->REG_DPEC
					EndIf
					DEFAULT aNota:DPEC:PROTOCOLO   := ""
					DEFAULT aNota:DPEC:XMLPROT     := ""
				EndIf
				If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
				    RecLock("SPED050")
				    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
				    SPED050->(MsUnLock())
				EndIf

				If SPED050->(FieldPos("DATE_ENFE"))>0 .And. SPED050->(FieldPos("TIME_ENFE"))>0
				    If Empty(SPED050->DATE_ENFE) .And. Empty(SPED050->TIME_ENFE)
					    RecLock("SPED050")
						SPED050->DATE_ENFE	:=	Date()
						SPED050->TIME_ENFE	:=	Time()
						SPED050->(MsUnLock())
					EndIf			
				EndIf

			End Transaction
			If nBytes > 450000 .And. Len(NFEAUTORIZADANX:Notas)>1
				nX := Len(oJSON:NfeID:Notas)+1
				Exit
			EndIf
			aadd(NFEAUTORIZADANX:Notas,aNota)
		EndIf

		dbSelectArea(cAlias)
		dbSkip()
	Enddo

	dbSelectArea(cAlias)
	dbCloseArea()
	dbSelectArea("SPED050")

End Transaction

return NFEAUTORIZADANX

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0081retornanotasnx

Valida Requisições do Processo TSProc0081retornanotasnx

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0081retornanotasnx(oJSON , cError)

	local NFEAUTORIZADANX := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0081", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0082schema

Processa requisição do Método schema do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0082schema(oJSON, cError, cReq_ID)

local NFESCHEMA	:= {}

Local aValida	:= {}

Local cModelo	:= ""

Local cPadrUTF8 := '<?xml version="1.0" encoding="UTF-8"?>'

Local nX		:= 0
Local nY		:= 0
Local nModelo	:= 1

Default cError	:= ""
Default cReq_ID	:= ""

Begin Transaction 

For nX := 1 To Len(oJSON:Nfe:NOTAS)

	aValida := tssNFeValidaSchema( oJSON:ID_ENT, oJSON:Nfe:NOTAS[nX]:XML , oJSON:Nfe:NOTAS[nX]:ID, isLocalBroker() ) 

	aadd(NFESCHEMA,WsClassNew("NFES4"))
	NFESCHEMA[nX]:ID       := aValida[1]
	NFESCHEMA[nX]:Mensagem := aValida[2]
	NFESCHEMA[nX]:XML      := aValida[3]

	NFESCHEMA[nX]:SchemaMsg := {}   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ cModelo recebera o conteudo do XML, para caso for MDFe, na   ³
	//³ funcao TSSMsgSchema passara por parametro o valor 4 para     ³
	//³ retornar a validacao do schema de MDFe.                      ³
	//³ 																	  ³
	//³ Para manter o Legado, nModelo ja iniciara com o valor de 1.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPadrUTF8 $ oJSON:Nfe:NOTAS[nX]:XML 
		cModelo := Alltrim(Substr(oJSON:Nfe:NOTAS[nX]:XML,40,4))
	Else
		cModelo := Alltrim(Substr(oJSON:Nfe:NOTAS[nX]:XML,2,4))
	Endif
	If cModelo == "MDFe"
		nModelo := 4
	EndIf
	aMessages := TSSVldMsgSchema( aValida[4], TSSMsgSchema( nModelo ) )

	For nY := 1 to len(aMessages)

		aadd(NFESCHEMA[nX]:SchemaMsg,WsClassNew("SCHEMAERROR"))

		NFESCHEMA[nX]:SchemaMsg[nY]:TAG		:= aMessages[nY][4]  
		NFESCHEMA[nX]:SchemaMsg[nY]:LOG		:= aMessages[nY][2]
		NFESCHEMA[nX]:SchemaMsg[nY]:ERRO	:= aMessages[nY][3]
		NFESCHEMA[nX]:SchemaMsg[nY]:DESC	:= aMessages[nY][1][2]
		NFESCHEMA[nX]:SchemaMsg[nY]:PARENT	:= aMessages[nY][1][3]											

	Next nY

Next nX 

End Transaction

If Empty(NFESCHEMA)
	NFESCHEMA := {}
EndIf

return NFESCHEMA

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0082schema

Valida Requisições do Processo TSProc0082schema

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0082schema(oJSON , cError)

	local NFESCHEMA := ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0082", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSProc0083schemanse

Processa requisição do Método schemanse do serviço NfesBra

@param	oJSON		Objeto JSON da Requisição:

@return	cJSONRet	Mensagem JSON de retorno do processo:{"result": "false/true","send":"estrutura de retorno do metodo WS","error":"mensagem de erro do processo"}

@author	Renato Nagib
@since		05/10/2015
@version	3.0

/*/
//-----------------------------------------------------------------------------
function TSProc0083schemanse(oJSON, cError, cReq_ID)

Local NFESCHEMANSE	:= {}

Local cErro			:= ""
Local cSoapErro		:= ""	
Local cAviso		:= ""	
Local cDirSchema	:= IIf(IsSrvUnix(),"/schemas/", "\schemas\")
Local cModelo		:= ""
Local cVersao		:= ""
Local cPrefixo		:= ""	
Local nX			:= 0
Local nAmbiente		:= 0
Local cMensagem		:= ""

Default cError		:= ""
Default cReq_ID		:= ""

Begin Transaction
For nX := 1 To Len(oJSON:Nfe:NOTAS)  
	cSoapErro := ""
	cErro     := ""
	cAviso    := ""	

	oJSON:Nfe:NOTAS[nX]:XML := StrTran(oJSON:Nfe:NOTAS[nX]:XML,"&amp;","_")
	If !Empty(oJSON:Nfe:NOTAS[nX]:XML) .And. !Empty(oJSON:Nfe:NOTAS[nX]:ID) .And. SpedNfeConv(@oJSON:Nfe:NOTAS[nX]:XML,oJSON:ID_ENT,"",NIL,@cSoapErro,@cModelo,NIL,NIL,NIL,NIL,NIL,isLocalBroker(),@cError)

		cPrefixo := "NFSe_v"
		cVersao  := "MV_VERNSE"
		nAmbiente   := Val(SubStr(SpedGetMv("MV_AMBINSE",oJSON:ID_ENT),1,1))

   		If !'<?xml version="1.0" encoding="UTF-8"?>'$oJSON:Nfe:NOTAS[nX]:XML
			oJSON:Nfe:NOTAS[nX]:XML := '<?xml version="1.0" encoding="UTF-8"?>'+EncodeUtf8(oJSON:Nfe:NOTAS[nX]:XML)
		Else
			oJSON:Nfe:NOTAS[nX]:XML := SPED050->XML_ERP
		EndIf
		If "SIGNATURE"$UPPER(oJSON:Nfe:NOTAS[nX]:XML)
			//nao faz nada
		ElseIf (File(TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+".xsd")) .Or. File(TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+"_ABRASF.xsd")))
			If !("issnetonline"$GetURLNSe(GetMunCod(SPED001->ID_ENT),StrZero(nAmbiente,1),isLocalBroker(),@cError))
				If File(TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+"_ABRASF.xsd"))
					TSSValidSchema(oJSON:Nfe:NOTAS[nX]:XML,TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+"_ABRASF.xsd"),@cErro,@cAviso)
				Else
					cMensagem:="SCHEMA não encontrado, verificar - "+ TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+"_ABRASF.xsd") 
				EndIf

			Else
			 	If File(TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+".xsd"))
			  		TSSValidSchema(oJSON:Nfe:NOTAS[nX]:XML,TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+".xsd"),@cErro,@cAviso)						
			  	Else
			  		cMensagem:="SCHEMA não encontrado, verificar - "+ TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+".xsd")
			  	Endif

			EndIf	
		Else              
			cMensagem:="SCHEMA não encontrado, verificar - "+ TSSChkSchemaFile(cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+"_ABRASF.xsd  ou "+cDirSchema+cPrefixo+SpedGetMv(cVersao,SPED001->ID_ENT)+".xsd")
		EndIf
		aadd(NFESCHEMANSE,WsClassNew("NFES7"))
		NFESCHEMANSE[nX]:ID       := oJSON:Nfe:NOTAS[nX]:ID
		NFESCHEMANSE[nX]:Mensagem := cErro+cAviso+cMensagem+cError
		NFESCHEMANSE[nX]:XML      := oJSON:Nfe:NOTAS[nX]:XML
	Else
		aadd(NFESCHEMANSE,WsClassNew("NFES7"))
		NFESCHEMANSE[nX]:ID       := oJSON:Nfe:NOTAS[nX]:ID
		NFESCHEMANSE[nX]:Mensagem := cSoapErro+cError
		NFESCHEMANSE[nX]:XML      := oJSON:Nfe:NOTAS[nX]:XML
	EndIf
Next nX
End Transaction

If Empty(NFESCHEMANSE)
	NFESCHEMANSE := Nil
EndIf

return NFESCHEMANSE

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0083schemanse

Valida Requisições do Processo TSProc0083schemanse

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		23/12/2015
@version	12.1.11

/*/
//-----------------------------------------------------------------------------
function TSval0083schemanse(oJSON , cError)

	local NFESCHEMANSE	:= ""
	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0083", @cError)

	endif

return lValid

//----------------------------------------------------------------------------
/*/{Protheus.doc} TSval0128RetornaFx

Valida Requisições do Processo TSProc0128RetornaFx

@param	oJSON	Objeto JSON da Requisição:
@param	cError	Variavel para referencia das mensagens de erro
@return	lvalid	Status da validação

@author	Renato Nagib
@since		04/11/2016
@version	12.1.015

/*/
//-----------------------------------------------------------------------------

function TSval0186RetornaFx(oJSON , cError)

	local lValid		:= .T. 
	local lLocalizado	:= .F.

	if( lValid )
		lValid := TSSValRequest(oJSON:userToken, oJSON:Id_Ent,lLocalizado, "0128", @cError)

	endif

return lValid


function TSProc0186RetornaFx(oJSON, cError, cReq_ID, oRetCloud)

	Local lRetorno   := .T.
	Local cAlias     := GetNextAlias()
	Local aNota      := {}
	Local nBytes     := 0
	local lRetCloud := .F.
	local NFEAUTORIZADA := nil
	local cWhere	:= ""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos Parametros novos                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(oJSON:DataDe)
		oJSON:DataDe:= Stod(Space(8))
	EndIf 
	If Empty(oJSON:DataAte)
		oJSON:DataAte:= Stod("20491231")
	EndIf
    If Empty(oJSON:CNPJDESTInicial)
		oJSON:CNPJDESTInicial := " "
	EndIf
    If Empty(oJSON:CNPJDESTFinal)
		oJSON:CNPJDESTFinal := "99999999999999"
	EndIf
	
		
	if(oRetCloud <> nil)
		NFEAUTORIZADA := oRetCloud
	
	else
		NFEAUTORIZADA := WsClassNew("NFE3")
		NFEAUTORIZADA:Notas := {}
	
	endif

	if isLocalBroker()
		cWhere += " MODALIDADE = 2 "
	else 
		cWhere += " 1 = 1 "
	endif
	cWhere := "%" + cWhere + "%" 

	Begin Transaction			
		BeginSql Alias cAlias
			SELECT R_E_C_N_O_ 
			FROM SPED050
			WHERE 
			ID_ENT = %Exp:oJSON:ID_ENT% AND
			NFE_ID >= %Exp:oJSON:IdInicial% AND
			NFE_ID <= %Exp:oJSON:IdFinal% AND
			DATE_NFE >= %Exp:Dtos(oJSON:DataDe)% AND
			DATE_NFE <= %Exp:Dtos(oJSON:DataAte)% AND
			CNPJDEST >= %Exp:oJSON:CNPJDESTInicial% AND
			CNPJDEST <= %Exp:oJSON:CNPJDESTFinal% AND
			%exp:cWhere% AND 
			%NOTDEL%
			ORDER BY ID_ENT,NFE_ID
		EndSql
		dbSelectArea(cAlias)
		dbGotop()
		While !Eof()
			dbSelectArea("SPED050")
			dbSetOrder(1)
			DbGoto((cAlias)->R_E_C_N_O_ )
			lRetCloud := oRetCloud <> nil .and. aScan( oRetCloud:Notas, {|x| alltrim(x:id) == alltrim( SPED050->NFE_ID) } ) > 0
			If ((oJSON:DiasparaExclusao == Nil .Or. oJSON:DiasparaExclusao == 0 .Or. SPED050->(SimpleLock())) .and. !lRetCloud)
			    
				
				aNota := WsClassNew("NFES3")
				aNota:ID        := SPED050->NFE_ID
				aNota:NFE       := WsClassNew("NFEPROTOCOLO")
				aNota:NFE:XML   := AllTrim(IIF(Empty(SPED050->XML_SIG),SPED050->XML_ERP,SPED050->XML_SIG))
				
				nBytes += Len(aNota:NFE:XML)

				dbSelectArea("SPED054")
				dbSetOrder(3)
				If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"100") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"150") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"124") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"301") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"302") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"303") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"125") .Or. ;
				   DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"136") //EPEC NFe
					
					aNota:NFE:PROTOCOLO := SPED054->NFE_PROT
					aNota:NFE:XMLPROT   := AllTrim(SPED054->XML_PROT)
					
					nBytes += Len(aNota:NFE:XMLPROT)
				EndIf
				DEFAULT aNota:NFE:PROTOCOLO       := ""
				DEFAULT aNota:NFE:XMLPROT         := ""			
				If !Empty(SPED050->XML_SIGCAN)
					aNota:NFECANCELADA      := WsClassNew("NFEPROTOCOLO")
					aNota:NFECANCELADA:XML  := AllTrim(SPED050->XML_SIGCAN)
					
					nBytes += Len(aNota:NFECANCELADA:XML)
					
					dbSelectArea("SPED054")
					dbSetOrder(3)
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"101") .Or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"151") .or. DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"155")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
						
						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					If DbSeek(SPED050->ID_ENT+SPED050->NFE_ID+"102")
						aNota:NFECANCELADA:PROTOCOLO       := SPED054->NFE_PROT
						aNota:NFECANCELADA:XMLPROT         := AllTrim(SPED054->XML_PROT)
						
						nBytes += Len(aNota:NFECANCELADA:XMLPROT)
					EndIf
					DEFAULT aNota:NFECANCELADA:PROTOCOLO   := ""
					DEFAULT aNota:NFECANCELADA:XMLPROT     := ""
				EndIf
				If oJSON:DiasparaExclusao <> Nil .And. oJSON:DiasparaExclusao <> 0
				    RecLock("SPED050")
				    SPED050->DELETEDATE := 	IIF(!Empty(SPED050->DELETEDATE),SPED050->DELETEDATE+oJSON:DiasparaExclusao,Date()+oJSON:DiasparaExclusao)
				EndIf
				If SPED050->(FieldPos("DATE_ENFE"))>0 .And. SPED050->(FieldPos("TIME_ENFE"))>0
				    If Empty(SPED050->DATE_ENFE) .And. Empty(SPED050->TIME_ENFE)
					    RecLock("SPED050")
						SPED050->DATE_ENFE	:=	Date()
						SPED050->TIME_ENFE	:=	Time()
					EndIf			
				EndIf
				If nBytes > 450000 .And. Len(NFEAUTORIZADA:Notas)>1
					Exit
				EndIf
			
				aadd(NFEAUTORIZADA:Notas,aNota)
				
			EndIf
			
			dbSelectArea(cAlias)
			dbSkip()
		EndDo
		dbSelectArea(cAlias)
		dbCloseArea()
		dbSelectArea("SPED050")
	End Transaction

Return NFEAUTORIZADA

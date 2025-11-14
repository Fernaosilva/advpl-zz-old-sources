#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

WSRESTFUL Data DESCRIPTION "Serviço de dados referentes ao colaborador.

WSDATA WsNull	As String Optional

WSMETHOD GET DESCRIPTION "GET"  WSSYNTAX "data/profile/image/{employeeId} || data/profile/{employeeId} || data/profile/summary/{employeeId}" 

END WSRESTFUL

WSMETHOD GET WSRECEIVE WsNull WSSERVICE Data

Local cJson 	 := ''
Local nLenParms	 := Len(::aURLParms)
Local cJsonObj   := "JsonObject():New()"
Local oItem		 := &cJsonObj
Local aMessages  := {}
Local cRD0Login	 := ''
Local cBranchVld := ""


// ---------------------------------
// - Habilita o Allow Credentials
// ---------------------------------
::SetHeader('Access-Control-Allow-Credentials' , "true")

cRD0Login  := GetLoginHR(::GetHeader('Cookie'))
cBranchVld := GetBranch(::GetHeader('Cookie'))
// -------------------------------------------------------------------
// - Self:aURLParms - Array contendo a estrutura da URLBASE
// - Ex: profile/image/{employeeId}
// - A posição Self:aURLParms[3] contém o employeeID responsável pelo
// - LOGIN do usuário 
// -------------------------------------------------------------------

If nLenParms == 3 .And. !Empty(::aURLParms[3]) .And. ::aURLParms[2] == "image"
	
	// - Obtem o LOGIN - CPF ou CODIGO.
	
	cRD0Login :=  Iif(Alltrim(::aURLParms[3]) == "{current}" .Or. Alltrim(::aURLParms[3]) == "%7Bcurrent%7D",cRD0Login, ::aURLParms[3])
	
	If ExistePessoa( "SRA" , xFilial("SRA" , cBranchVld) + cRD0Login , cEmpAnt , cBranchVld , .T. ) 
		cRD0Login	:= Iif(Vazio(RD0->RD0_LOGIN),RD0->RD0_CODIGO,Alltrim(RD0->RD0_LOGIN))
	EndIf
	
	DataImage(oItem, aMessages, cRD0Login)
	
ElseIf nLenParms == 3 .And. !Empty(::aURLParms[3]) .And. ::aURLParms[2] == "summary"

	DataProfile(oItem, aMessages, cRD0Login, .T.,cBranchVld)
	
ElseIf nLenParms == 2 .And. !Empty(::aURLParms[2]) .And. ::aURLParms[1] == "profile"
	
	// - Obtem o LOGIN - CPF ou CODIGO.

	DataProfile(oItem, aMessages, cRD0Login,,cBranchVld)
	
Else
	
	Aadd(aMessages,EncodeUTF8("O parâmetro employeeId é necessário para o serviço de dados do colaborador"))
	oItem["data"] 		:= {}
	oItem["length"] 	:= ( Len(oItem["data"]) )
	oItem["messages"] 	:= aMessages

EndIf

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cjson)

Return(.T.)

/*/{Protheus.doc} DataProfile

@author:	Matheus Bizutti
@since:		07/03/2017
@param:		oItem - Object class JsonObject. aMessages - Messages default. cRD0Login - CPF or RD0_LOGIN.
/*/
Function DataProfile(oItem, aMessages, cRD0Login,lSummary,cBranchVld)

Local cJsonObj   	:= "JsonObject():New()"
Local oSummary 		:= &cJsonObj
Local oCoordinator	:= &cJsonObj
Local oItemData	 	:= &cJsonObj
Local oTeams		:= &cJsonObj
Local oAddresses	:= &cJsonObj
Local oAddreType	:= &cJsonObj
Local oNumberPhone	:= &cJsonObj
Local oNumberCel	:= &cJsonObj
Local oEmailWork	:= &cJsonObj
Local oEmailPersonal:= &cJsonObj
Local oState		:= &cJsonObj
Local oCountry		:= &cJsonObj
Local oPersonalData	:= &cJsonObj
Local oBornCity		:= &cJsonObj
Local oContacts		:= &cJsonObj
Local aDateGMT		:= {}
Local aDocs			:= {}
Local aEmails		:= {}
Local aPhones		:= {}
Local aAddressBody	:= {}
Local aTeams		:= {}
Local aData			:= {}
Local aCoordinator  := {}
Local cAlias		:= "RD0"
Local cRD0Cod		:= ""
Local nInd			:= 1
Local nRd0Recno		:= 0
Local lIsValid		:= .F.
Local aStructREST	:= {}

/*
// - Variáveis de WebReferences e Propriedades de campos editáveis
// - Não serão implementados na primeira versão do projeto.
Local oWebReferences:= &cJsonObj
Local oFlProperties := &cJsonObj
Local aFlProperties	:= {}
Local aWebReferences:= {}
*/

Default oItem		:= &cJsonObj
Default aMessages	:= {}
Default cRD0Login	:= ''
Default lSummary    := .F.
Default cBranchVld  := FwCodFil()

DbSelectArea( (cAlias) )
(cAlias)->( DbSetOrder(nInd) )

// ----------------------------------------------------------------------------------
// - Verifica se o colaborador esta incluso como um participante RD0 - Participantes
// - Tenta com RD0_LOGIN e RD0_CODIGO
// ----------------------------------------------------------------------------------
If (cAlias)->( DbSeek( xFilial("RD0") + Alltrim(cRD0Login)) ) 
	
	cRD0Cod := (cAlias)->RD0_CODIGO
	nRd0Recno := (cAlias)->( Recno() )
	
	lIsValid := .T.
	
Else

	(cAlias)->( DbSetOrder(10) )
	
	If (cAlias)->( DbSeek( xFilial("RD0") + Alltrim(cRD0Login)) )
	
		cRD0Cod := (cAlias)->RD0_CODIGO
		nRd0Recno := (cAlias)->( Recno() )
	
		lIsValid := .T.
		
	EndIf
	
EndIf

// - Verifica se existe o arquivo de relacionamento
// - Efetua o posicionamento no funcionário (SRA)
If BldArrRdZRel() .And. lIsValid 

	If RdzExisteRel( "SRA" , cRD0Cod , cEmpAnt , cBranchVld , .T. )
		
		If !lSummary
			// --------------------------------------
			// - aStructREST - Estrutura Hierarquica
			// - Do Funcionário Logado.
			// --------------------------------------
			aStructREST := APIGetStructure(cRD0Cod, "", "", cBranchVld, SRA->RA_MAT, , , , , cBranchVld, SRA->RA_MAT, ,)
			
			aCoordinator := CoordInfos(aClone(aStructREST),SRA->RA_MAT,cBranchVld)
			
			// - Summary
			oSummary["id"] 						:= cRD0Login 
			oSummary["name"]					:= Alltrim( EncodeUTF8(SRA->RA_NOME) ) 
			oSummary["roleDescription"] 		:= Alltrim( EncodeUTF8( FDesc("SRJ", SRA->RA_CODFUNC, "RJ_DESC",,cBranchVld ) ) ) 
			
			oItemData["summary"] 				:= oSummary
			oItemData["positionLevel"]			:= Alltrim( EncodeUTF8(fDesc("SQ3",SRA->RA_CARGO,"SQ3->Q3_DESCSUM")) )
			oItemData["registry"]				:= SRA->RA_MAT
			oItemData["department"]				:= Alltrim( EncodeUTF8( fDesc("SQB",SRA->RA_DEPTO,"QB_DESCRIC",, xFilial("SQB" , cBranchVld) ) ) )
			
			aDateGMT							:= Iif(!Empty(SRA->RA_ADMISSA),LocalToUTC( DTOS(SRA->RA_ADMISSA), "00:00:00" ),{})
			oItemData["admissionDate"]			:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")		
			
			oTeams["name"]						:= Alltrim( EncodeUTF8( fDesc("SQB", GetDepSup(SRA->RA_DEPTO,cBranchVld),"QB_DESCRIC") ) )//Alltrim( EncodeUTF8( fDesc("SQB", SRA->RA_DEPTO,"QB_DESCRIC") ) ) // - Protheus não possui o conceito de times, portanto segue o valor do department, para adequar a API.
			oTeams["default"]					:= .T.
			
			Aadd(aTeams, oTeams)
			
			oItemData["teams"] 					:= aTeams
			
			// - Coordinator
			oCoordinator["id"] 					:= ""
			oCoordinator["name"]				:= EncodeUTF8(aCoordinator[1])
			oCoordinator["roleDescription"]		:= Iif(Len(aCoordinator) >= 2, EncodeUTF8(aCoordinator[2]), "")
			
			oItemData["coordinator"] 			:= oCoordinator
			oItemData["gender"]					:= Iif( SRA->RA_SEXO == "M", "Masculino", "Feminino") 
			oItemData["nickname"]				:= Alltrim( EncodeUTF8(SRA->RA_APELIDO) )
			
			// - Data de Nascimento no format UTC
			aDateGMT							:= {}
			aDateGMT 							:= Iif(!Empty(SRA->RA_NASC),LocalToUTC( DTOS(SRA->RA_NASC), "00:00:00" ),{})
			oItemData["bornDate"]				:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")		
			
			oItemData["bornCity"]				:= Alltrim( EncodeUTF8(SRA->RA_MUNNASC) )
			oItemData["nacionality"]			:= Alltrim( EncodeUTF8( Posicione("SX5",1,XFILIAL("SX5") + '34' + PADR( SRA->RA_NACIONA,TamSx3("X5_CHAVE")[1]," " ), "X5_DESCRI" ) ) )
			
			oPersonalData["nickname"]			:= Alltrim( EncodeUTF8(SRA->RA_APELIDO) )
			oPersonalData["gender"]				:= Iif( SRA->RA_SEXO == "M", "Masculino", "Feminino")
			
			// - Data de Nascimento no format UTC
			aDateGMT							:= {}
			aDateGMT 							:= Iif(!Empty(SRA->RA_NASC),LocalToUTC( DTOS(SRA->RA_NASC), "00:00:00" ),{}) 
			oPersonalData["bornDate"]			:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")		
					
			oBornCity["id"]						:= "0"
			oBornCity["name"]					:= Alltrim( EncodeUTF8(SRA->RA_MUNNASC) )
			oBornCity["abbr"]					:= Nil
			oBornCity["country"]				:= Nil
			
			oCountry["id"]						:= ""
			oCountry["name"]					:= Alltrim( EncodeUTF8( fDesc("CCH",SRA->RA_CPAISOR,"CCH_PAIS",,SRA->RA_FILIAL) ) )
			
			oState["id"]						:=""
			oState["abbr"]						:= Alltrim( EncodeUTF8(SRA->RA_ESTADO) )
			oState["name"]						:= Alltrim( EncodeUTF8(SRA->RA_MUNICIP) )
			oState["country"]					:= oCountry
			oBornCity["state"]					:= oState
			
			oPersonalData["bornCity"]			:= oBornCity	
			
			oItemData["personalData"]			:= oPersonalData 
			
			// - Adresses
			oAddresses["id"]					:= ""
			oAddresses["abbr"]					:= Alltrim( EncodeUTF8( fDescRCC_("S054", SRA->RA_LOGRTP, 1, 4, 5, 20) ) )
			oAddresses["name"]					:= Alltrim( EncodeUTF8( SRA->RA_LOGRTP ) )
					
			oAddreType["addressType"]			:= oAddresses
			oAddreType["name"]					:= Alltrim( EncodeUTF8(SRA->RA_ENDEREC) )
			oAddreType["default"]				:= .T.
			oAddreType["type"]					:= "home"
			oAddreType["id"]					:= "pessoal"
			oAddreType["zipcode"]				:= Alltrim( EncodeUTF8(SRA->RA_CEP) ) 
			oAddreType["number"]				:= Alltrim( EncodeUTF8(SRA->RA_NUMENDE) )
			oAddreType["complement"]			:= Alltrim( EncodeUTF8(SRA->RA_COMPLEM) )
			oAddreType["neighborhood"]			:= Alltrim( EncodeUTF8(SRA->RA_BAIRRO) )
			
			oAddresses							:= Nil
			oAddresses							:= &cJsonObj
			
			oAddresses["id"]					:= ""
			oAddresses["name"]					:= Alltrim( EncodeUTF8(SRA->RA_MUNICIP) )
			oAddresses["abbr"]					:= Alltrim( EncodeUTF8(SRA->RA_ESTADO) )
			oAddresses["country"]				:= Nil
			
			oCountry 							:= Nil
			oCountry							:= &cJsonObj
			
			oCountry["id"]						:= ""
			oCountry["abbr"]					:= ""
			oCountry["name"]					:= Alltrim( EncodeUTF8( fDesc("CCH",SRA->RA_CPAISOR,"CCH_PAIS",,SRA->RA_FILIAL) ) )
			
			oState 								:= Nil
			oState								:= &cJsonObj
			
			oState["id"]						:= ""
			oState["abbr"]						:= Alltrim( EncodeUTF8(SRA->RA_ESTADO) )
			oState["name"]						:= Alltrim( EncodeUTF8(SRA->RA_MUNICIP) )
			oState["country"]					:= oCountry
			oAddresses["state"]					:= oState
			
			oAddreType["city"]					:= oAddresses
					
			Aadd(aAddressBody, oAddreType)
			
			oItemData["addresses"] 				:= aAddressBody		
			
			// - Phone
			oNumberPhone["id"]					:= Iif( !Empty(SRA->RA_DDDFONE) .And. !Empty(SRA->RA_TELEFON), "casa", "" )
			oNumberPhone["region"]				:= Nil
			oNumberPhone["ddd"]					:= Val(Alltrim( SRA->RA_DDDFONE ))
			oNumberPhone["number"]				:= Alltrim( SRA->RA_TELEFON )
			oNumberPhone["default"]				:= .T.
			oNumberPhone["type"]				:= "home"
					
			Aadd(aPhones, oNumberPhone )
			
			// - Phone
			oNumberCel["id"]					:= Iif( !Empty(SRA->RA_DDDCELU) .And. !Empty(SRA->RA_NUMCELU), "celular", "" )
			oNumberCel["region"]				:= Nil
			oNumberCel["ddd"]					:= Val(Alltrim( SRA->RA_DDDCELU ))
			oNumberCel["number"]				:= Alltrim( SRA->RA_NUMCELU )
			oNumberCel["default"]				:= .F.
			oNumberCel["type"]					:= "mobile"
			
			Aadd(aPhones, oNumberCel )
					
			// - E-mails	
			oEmailWork["id"] 					:= Iif( !Empty(SRA->RA_EMAIL), "profissional", "" )
			oEmailWork["email"]					:= Alltrim( EncodeUTF8( SRA->RA_EMAIL ) ) 
			oEmailWork["default"]				:= .T.
			oEmailWork["type"]					:= EncodeUTF8("work")
			
			Aadd(aEmails, oEmailWork)
			
			// - E-mails	
			oEmailPersonal["id"]				:= Iif( !Empty(SRA->RA_EMAIL2), "pessoal", "" )
			oEmailPersonal["email"]				:= Alltrim( EncodeUTF8( SRA->RA_EMAIL2 ) ) 
			oEmailPersonal["default"]			:= .F.
			oEmailPersonal["type"]				:= EncodeUTF8("home")
			
			Aadd(aEmails, oEmailPersonal)
				
			oContacts["phones"]					:= aPhones
			oContacts["emails"]					:= aEmails
			oItemData["contacts"]				:= oContacts
			
			/*
			 * - No protheus não há webReferences
			 * - Portanto será enviado para a API 
			 * - Uma lista vazia.
			oWebReferences["url"] 				:= EncodeUTF8( "http://fluig.totvs.com/andre.pontes" ) 
			oWebReferences["default"]			:= .T.
			oWebReferences["type"]				:= "fluig" 
			
			Aadd(aWebReferences, oWebReferences)
			*/
			
			oItemData["webReferences"]			:= {}
			
			// - Obtém os Documentos necessários		
			GetDocuments(@aDocs)
			
			oItemData["documents"]				:= aDocs
			
			/*
			 * - Na primeira versão não utilizaremos o conceito de
			 * - campos editáveis, por não possuir isso no portal atual PP
			 * - e iremos manter o legado para o primeiro MVP. 
			oFlProperties["field"] 				:= "nickname"
			oFlProperties["visible"]			:= .T.
			oFlProperties["editable"]			:= .T.
			oFlProperties["required"]			:= .F.
			
			Aadd(aFlProperties, oFlProperties)
			*/
			
			oItemData["props"]		:= {} // aFlProperties
						
		Else
			
			// - Summary
			oItemData["id"] 					:= SRA->RA_FILIAL+"|"+SRA->RA_MAT
			oItemData["name"]					:= Alltrim( EncodeUTF8(SRA->RA_NOME) ) 
			oItemData["roleDescription"] 		:= Alltrim( EncodeUTF8( FDesc("SRJ", SRA->RA_CODFUNC, "RJ_DESC",,cBranchVld ) ) )
			
		EndIf
			
		Aadd(aData, oItemData)	
		oItem["data"] 		:= oItemData
		oItem["length"] 	:= Len(aData)
		oItem["messages"] 	:= Iif( Empty(aData), EncodeUTF8("Não foi possível carregar os dados para colaborador: ") + cRD0Login , aMessages )
		
	EndIf

EndIf

(cAlias)->( DbCloseArea() )

Return( oItem )

/*/{Protheus.doc} DataImage(oItem, aMessages)
// - Efetua busca da RD0->RD0_BITMAP do usuário logado.
@author: 	Matheus Bizutti
@since: 	06/03/2017
@param:		oItem - object of JsonObject class. aMessages - Array of messages. cRD0Login - Login do colaborador

/*/
Function DataImage(oItem, aMessages, cRD0Login)

Local cFoto 	 := ''
Local cQryRD0	 := GetNextAlias()
Local aMsg		 := {}
Local cJsonObj	 := "JsonObject():New()"
Local oItemRet	 := &cJsonObj
Local cMat		 := ""

Default oItem    := &cJsonObj
Default aMessages:= {}
Default cRd0Login:= {}

BEGINSQL ALIAS cQryRD0

	SELECT RD0.RD0_NOME, RD0.RD0_CODIGO, RD0.RD0_CIC, RD0.RD0_LOGIN, RD0.RD0_BITMAP
	FROM %table:RD0% RD0
	WHERE RD0_FILIAL = %xFilial:RD0% 	 AND
		RD0.RD0_LOGIN = %exp:cRD0Login% OR
		RD0.RD0_CIC   = %exp:cRD0Login% AND
		RD0.%notDel%
		
ENDSQL

oItemRet["content"] := RetFoto_( (cQryRD0)->RD0_BITMAP )
oItemRet["type"] 	:= "jpg" 

oItem["data"] 		:= oItemRet
oItem["length"] 	:= 1

oItemRet			:= Nil
oItemRet			:= &cJsonObj
	
Aadd(aMsg, oItemRet)

oItem["messages"] 	:= {}

(cQryRD0)->( DbCloseArea() )
	
Return( oItem )

/*/{Protheus.doc}RetFoto_(cFoto)
// - Retorna a foto cadastrada no repositório de imagens do Protheus.
@author: 	Matheus Bizutti
@since:		06/03/2017
@param:		cFoto - Contém o conteúdo do campo RD0->RD0_BITMAP.
/*/

Function RetFoto_(cFoto)

Local cBmpPict
Local nHandle
Local nBytesRead
Local cErro			:= ""
Local cLine			:= ""
Local cRet			:= ""
Local cPathPict		:= GetSrvProfString("Startpath","")
Local cExtensao		:= ".JPG"

If !Empty( cBmpPict := Upper( AllTrim( cFoto ) ) )

	If RepExtract(cBmpPict,cPathPict+cBmpPict)
	
		If !File(cPathPict+cBmpPict+cExtensao)
			cExtensao := ".BMP"
		EndIf
		
		If File(cPathPict+cBmpPict+cExtensao)
			nHandle := fOpen(cPathPict+cBmpPict+cExtensao,0)
			// Se houver erro de abertura abandona processamento
			If nHandle = -1
				cErro := "Não foi possível abrir o arquivo do recibo de pagamento"                                                                                                                                                                                                                                                                                                                                                                                                                                                           
				Return ""
			EndIf
			
			nBytesRead := fSeek(nHandle,0,2)
			fSeek(nHandle,0,0)	//Posiciona no inicio do arquivo
			cLine := Space(nBytesRead)
			fRead(nHandle,@cLine,nBytesRead) // Leitura da primeira linha do arquivo texto
			
			// Fecha o Arquivo
			fClose(nHandle)
			fErase(cPathPict+cBmpPict+cExtensao)
		EndIf
		
	Else
		cErro := "Falha ao extrair foto"
	EndIf	
	
EndIf

If !Empty(cLine)
	cRet := Encode64(cLine)
EndIf

Return cRet


/*/{Protheus.doc}GetDocuments(aDocs)
- Responsável por retornar o nódulo documents[{}] do json.
@author:	Matheus Bizutti
@since:		16/03/2017
@param:		aDocs - array da estrutura dos docs.

/*/
Function GetDocuments(aDocs)

Local cJsonObj		:= "JsonObject():New()"
Local oFieldsDoc	:= &cJsonObj
Local oDocuments	:= &cJsonObj
Local aFieldsDoc	:= {}
Local aDateGMT		:= {}

Default aDocs		:= {}

// -----------------------------------------------------------------------------------
// - Documents
oDocuments["type"] 					:= "brid"
oDocuments["label"]					:= Nil

// - BRID - RG
oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_RG )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= "99999999-99"

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

// - ESTADO EMISSOR 
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderState"
oFieldsDoc["value"]					:= SRA->RA_RGUF
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= Nil

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

// - ESTADO EMISSOR
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "sender"
oFieldsDoc["value"]					:= SRA->RA_RGORG
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= Nil

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

// - DATA DE EMISSÃO
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderDate"

aDateGMT							:= Iif(!Empty(SRA->RA_DTRGEXP),LocalToUTC( DTOS(SRA->RA_DTRGEXP), "00:00:00" ),{}) 
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")			
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= "99/99/9999"

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - CPF
// - Nódulo responsável para o WIDGET DE CPF no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

// - CPF
oDocuments["type"] 					:= "cpf"
oDocuments["label"]					:= Nil

// CPF
oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_CIC )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= "999.999.999-99"

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - CARTEIRA DE TRABALHO - WORKCARD
// - Nódulo responsável para o WIDGET DE CARTEIRA DE TRABALHO no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

// - CARTEIRA DE TRABALHO
oDocuments["type"] 					:= "workCard"
oDocuments["label"]					:= Nil

// NÚMERO
oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_NUMCP )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

// SÉRIE
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "series"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_SERCP )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

// ESTADO EMISSOR
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderState"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_UFCP )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

// DATA DE EMISSÃO
oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderDate"

aDateGMT							:= Iif(!Empty(SRA->RA_DTCPEXP),LocalToUTC( DTOS(SRA->RA_DTCPEXP), "00:00:00" ),{})
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")				 

oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]					:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - PIS - WORKCARD
// - Nódulo responsável para o WIDGET DE PIS no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

oDocuments["type"] 					:= "pis"
oDocuments["label"]					:= Nil

oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_PIS)
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= "999.99999.99-9"

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]					:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - TITULO DE ELEITOR 
// - Nódulo responsável para o WIDGET DE TITULO DE ELEITOR no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

oDocuments["type"] 					:= "elector"
oDocuments["label"]					:= Nil

oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_TITULOE)
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= "9999999999-99"

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "zone"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_ZONASEC)
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "section"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_SECAO)
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]					:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - RESERVISTA 
// - Nódulo responsável para o WIDGET DE RESERVISTA no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

oDocuments["type"] 					:= "war"
oDocuments["label"]					:= Nil

oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_RESERVI )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]					:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - CNH 
// - Nódulo responsável para o WIDGET DE CNH no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
aDateGMT   := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

oDocuments["type"] 					:= "driverLicense"
oDocuments["label"]					:= Nil

oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_HABILIT )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "type"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_CATCNH )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "sender"
oFieldsDoc["value"]					:= Alltrim( EncodeUTF8(SRA->RA_CNHORG))
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderDate"

aDateGMT							:= Iif(!Empty(SRA->RA_DTEMCNH),LocalToUTC( DTOS(SRA->RA_DTEMCNH), "00:00:00" ),{}) 
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")				 

oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "dueDate"

aDateGMT   := {}
aDateGMT							:= Iif(!Empty(SRA->RA_DTVCCNH),LocalToUTC( DTOS(SRA->RA_DTVCCNH), "00:00:00" ),{})  
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")			

oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

Aadd(aDocs, oDocuments)

// -------------------------------------------------------------------------------------------------------------------------------------------------
// - DOCUMENTS - PASSAPORTE 
// - Nódulo responsável ppara o WIDGET DE PASSAPORTE no UX.

oFieldsDoc := Nil
oDocuments := Nil
aFieldsDoc := {}
aDateGMT   := {}
oFieldsDoc := &cJsonObj
oDocuments := &cJsonObj

oDocuments["type"] 					:= "passport"
oDocuments["label"]					:= Nil

oFieldsDoc["type"] 					:= "number"
oFieldsDoc["value"]					:= Alltrim( SRA->RA_NUMEPAS )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "originCountry"
oFieldsDoc["value"]					:= Alltrim( EncodeUTF8(FDESC("CCH",SRA->RA_CODPAIS,"CCH_PAIS",,SRA->RA_FILIAL) ) )
oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "senderDate"

aDateGMT							:= Iif(!Empty(SRA->RA_DEMIPAS),LocalToUTC( DTOS(SRA->RA_DEMIPAS), "00:00:00" ),{}) 
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")			

oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oFieldsDoc 							:= &cJsonObj
oFieldsDoc["type"] 					:= "dueDate"

aDateGMT   := {}
aDateGMT							:= Iif(!Empty(SRA->RA_DVALPAS),LocalToUTC( DTOS(SRA->RA_DVALPAS), "00:00:00" ),{}) 
oFieldsDoc["value"]					:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "00:00:00")		

oFieldsDoc["label"]					:= Nil
oFieldsDoc["mask"]					:= ""

Aadd(aFieldsDoc, oFieldsDoc)

oDocuments["fields"]				:= aFieldsDoc

Aadd(aDocs, oDocuments)

Return(Nil)

// - Até o ajuste da fDescRCC padrão
// - utilizaremos está function ponteirando corretamente,
// - Pois o fonte original busca o campo RCC_CONTEUDO presente no dicionário fase4 apenas.
Function fDescRCC_(cCodigo,cConteudo,nPos1,nPos2,nPos3,nPos4,lValidFil)
Local cRet := ""

DEFAULT lValidFil := .F.

_aArea := GetArea()

If nPos1 = Nil
	nPos1 := 0
EndIf
If nPos2 = Nil
	nPos2 := 0
EndIf

If cCodigo <> Nil .AND. cConteudo <> Nil
	dbSelectArea( "RCC" )
	dbSetOrder(1)
	dbSeek(xFilial("RCC")+ cCodigo)
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+cCodigo
		If RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+cCodigo .AND. Alltrim(Substr(RCC->RCC_CONTEU,nPos1,nPos2)) == Alltrim(cConteudo)
			If !lValidFil .or. RCC->RCC_FIL == xFilial("RCC") .or. RCC->RCC_FIL == SRA->RA_FILIAL 
				cRet := Substr(RCC->RCC_CONTEU,nPos3,nPos4)
				Exit
			EndIf
		EndIf
		dBSkip()	
	EndDo
	//Não encontrou registro com a filial, busca sem filial
	If lValidFil .and. Empty(cRet)
		dbSeek(xFilial("RCC")+ cCodigo)
		While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+cCodigo
			If RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+cCodigo .AND. Alltrim(Substr(RCC->RCC_CONTEU,nPos1,nPos2)) == Alltrim(cConteudo)
				If Empty(RCC->RCC_FIL) 
					cRet := Substr(RCC->RCC_CONTEU,nPos3,nPos4)
					Exit
				EndIf
			EndIf
			dBSkip()
		EndDo
	EndIf
EndIf

RestArea(_aArea)

Return(cRet)

/*/{Protheus.doc}CoordInfos()

@author:	Matheus Bizutti
@since:		16/03/2017
/*/
Function CoordInfos(aStructREST,cMat,cBranchVld)

Local aRet			:= {}
Local nX			:= 0
Local nI			:= 0
Local aGetAreaSRA	:= SRA->(GetArea())
Local aGetArea		:= GetArea()

Default aStructREST := {}
Default cMat		:= ""
Default cBranchVld  := FwCodFil()

For nX := 1 To Len(aStructREST)

	For nI := 1 To Len(aStructRest[nX]:ListOfEmployee)
	
		If aStructRest[nX]:ListOfEmployee[nI]:Registration == cMat
		
			Aadd(aRet,Alltrim(aStructRest[nX]:ListOfEmployee[nI]:NameSup))
			
			If SRA->(DbSeek(xFilial("SRA")+aStructRest[nX]:ListOfEmployee[nI]:SupRegistration))
				Aadd(aRet,Alltrim( FDesc("SRJ", SRA->RA_CODFUNC, "RJ_DESC",,xFilial("SRJ", cBranchVld) ) ))
			EndIf 
			
		EndIf
		
	Next nI

Next nX

RestArea(aGetAreaSRA)
RestArea(aGetArea)

Return( aRet )

/*/{Protheus.doc}GetDepSup
- Efetua a busca do Depto Superior
@author: 	Matheus Bizutti
@since: 	13/07/2017
@param:		cDepto - SRA->RA_DEPTO | cBranchVld - Variável da Filial da RDZ

/*/
Static Function GetDepSup(cDepto,cBranchVld)

Local cDepSup := ""
Local aArea   := GetArea()
Local aQBArea := SQB->(GetArea())

Default cDepto := ""

DbSelectArea("SQB")
If SQB->(DbSeek(xFilial("SQB", cBranchVld)+ cDepto))
	cDepSup := SQB->QB_DEPSUP
EndIf

RestArea(aArea)
RestArea(aQBArea)

Return(cDepSup)
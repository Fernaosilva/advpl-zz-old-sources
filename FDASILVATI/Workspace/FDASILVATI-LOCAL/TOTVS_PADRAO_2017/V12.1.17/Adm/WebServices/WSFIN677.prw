#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'WSFIN677.CH'
#INCLUDE "RESTFUL.CH"

//-------------------------------------------------------------------
/*/ {REST Web Service} WSFin677
    App Minha Prestacao de Contas integrado com Protheus
    @version 12.1.17
    @since 23/08/2017
    @author Igor Sousa do Nascimento
/*/
//-------------------------------------------------------------------
WSRESTFUL WSFin677	DESCRIPTION "Servico de prestacao de contas"

    WSDATA order          As BOOLEAN Optional
    WSDATA page           As INTEGER Optional
    WSDATA pageSize       As INTEGER Optional
    WSDATA fields         As STRING  Optional
    WSDATA expenseID      As STRING  Optional
    WSDATA itemID         As STRING  Optional
    WSDATA isTravel       As STRING  Optional
    // Campos de filtro
    WSDATA international  As BOOLEAN Optional
    WSDATA departure_date As STRING  Optional
    WSDATA arrival_date   As STRING  Optional  
    WSDATA travelNumber   As STRING  Optional
    WSDATA travel         As BOOLEAN Optional
    WSDATA status         As STRING  Optional
    WSDATA open           As BOOLEAN Optional
    WSDATA searchKey      As STRING  Optional

    WSMETHOD GET Main ;
    DESCRIPTION "Carrega as prestacoes de contas na tela principal" ;
    WSSYNTAX "/expenses" ;
    PATH "/expenses"

    WSMETHOD GET Acc ;
    DESCRIPTION "Carrega uma prestacao de contas em especifico" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}" ;
    PATH "/expenses/{expenseID}/{isTravel}"

    WSMETHOD GET Items ;
    DESCRIPTION "Carrega os itens da prestacao de contas" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}/items" ;
    PATH "/expenses/{expenseID}/{isTravel}/items"

    WSMETHOD GET Clients ; 
    DESCRIPTION "Metodo para retornar a lista de clientes disponiveis" ;
    WSSYNTAX "/clients" ;
    PATH "/clients"

    WSMETHOD GET Currencies ; 
    DESCRIPTION "Metodo para retornar a lista de moedas disponiveis" ;
    WSSYNTAX "/currencies" ;
    PATH "/currencies"

    WSMETHOD GET Destinations ; 
    DESCRIPTION "Metodo para retornar a lista de destinos de viagens" ; 
    WSSYNTAX "/destinations" ;
    PATH "/destinations"

    WSMETHOD GET XpenseType ; 
    DESCRIPTION "Metodo para retornar a lista dos tipos de despesas" ; 
    WSSYNTAX "/items/types" ;
    PATH "/items/types"

    WSMETHOD POST Acc ; 
    DESCRIPTION "Inclusao da prestacao de contas e item" ;
    WSSYNTAX "/expenses" ;
    PATH "/expenses"

    WSMETHOD POST Xpenses ; 
    DESCRIPTION "Inclusao de item na prestacao de contas" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}/items" ;
    PATH "/expenses/{expenseID}/{isTravel}/items"

    WSMETHOD PUT ToCheck ;
    DESCRIPTION "Envia prestacao de contas para conferencia" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}" ;
    PATH "/expenses/{expenseID}/{isTravel}"

    WSMETHOD PUT Update ; 
    DESCRIPTION "Atualiza item da prestacao de contas" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}/items/{itemID}" ;
    PATH "/expenses/{expenseID}/{isTravel}/items/{itemID}"

    WSMETHOD PUT Attach ; 
    DESCRIPTION "Atualiza item da prestacao de contas" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}/items/{itemID}/attachment" ;
    PATH "/expenses/{expenseID}/{isTravel}/items/{itemID}/attachment"

    WSMETHOD DELETE Acc ; 
    DESCRIPTION "Exclui prestacao de contas e item" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}" ;
    PATH "/expenses/{expenseID}/{isTravel}"

    WSMETHOD DELETE Item ; 
    DESCRIPTION "Exclui item da prestacao de contas" ;
    WSSYNTAX "/expenses/{expenseID}/{isTravel}/items/{itemID}" ;
    PATH "/expenses/{expenseID}/{isTravel}/items/{itemID}"

END WSRESTFUL

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Main WSRECEIVE order,page,pageSize,fields,international,departure_date,arrival_date,travelNumber,travel,status,open,searchKey WSSERVICE WSFin677

    Local aFilter   As Array
    Local cJson     As Character
    Local cSign     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    Default Self:order          := .F.
    Default Self:page           := 1
    Default Self:pageSize       := 10
    Default Self:departure_date := ""
    Default Self:arrival_date   := ""
    Default Self:travelNumber   := ""
    Default Self:status         := ""
    Default Self:searchKey      := ""

    oExpenses     := &("JsonObject():New()")

    // Converte parametro fields em array 
    If ValType(Self:fields) == "C"
        Self:fields   := StrToKarr(Self:fields,",")
    EndIf

    /* Estrutura do array para filtro:
       pos1 - Campo da tabela 
       pos2 - Valor a ser filtrado na query
       pos3 - Operador logico
       pos4 - Usada pelo searchKey, campos considerados na busca
       obs1: Todos os valores em String
    */
    aFilter       := {}
    If ValType(Self:international) == "L"
        cSign := If(Self:international," <> "," = ")
        Aadd(aFilter,{"FLF_NACION","'1'",cSign})
    EndIf
    If !Empty(Self:departure_date)
        Aadd(aFilter,{"FLF_DTINI", "'" + Self:departure_date + "'", " >= "})
    EndIf
    If !Empty(Self:arrival_date)
        Aadd(aFilter,{"FLF_DTFIM", "'" + Self:arrival_date + "'", " <= "})
    EndIf
    If !Empty(Self:travelNumber)
        Aadd(aFilter,{"FL5_VIAGEM", "'" + Self:travelNumber + "'", " = "})
    EndIf
    If ValType(Self:travel) == "L"
        cSign := If(Self:travel," <> "," = ")
        Aadd(aFilter,{"FLF_TIPO","'2'",cSign})
    EndIf
    If !Empty(Self:status)
        Aadd(aFilter,{"FLF_STATUS", "'" + Self:status + "'", " = "})
    EndIf
    If ValType(Self:open) == "L"
        If Self:open
            Aadd(aFilter,{"FLF_STATUS","('1','5')"," IN"})
        Else
            Aadd(aFilter,{"FLF_STATUS","('1','5')"," NOT IN"})
        EndIf
    EndIf
    If !Empty(Self:searchKey)
        Aadd(aFilter,{"SEARCHKEY", "'%" + Self:searchKey + "%' ", " LIKE ",{"FLF_PRESTA","FL5_DESDES","A1_NOME","FL5_VIAGEM"}})
    EndIf

    lRet := LoadXpense(Self:order,Self:page,Self:pageSize,Self:fields,aFilter,@oExpenses)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Acc PATHPARAM expenseID,isTravel WSRECEIVE fields WSSERVICE WSFin677

    Local aFilter   As Array
    Local cJson     As Character
    Local cSign     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    Default Self:expenseID := ""
    Default Self:isTravel := ""

    oExpenses     := &("JsonObject():New()")
    aFilter       := {}

    // Converte parametro fields em array 
    If ValType(Self:fields) == "C"
        Self:fields   := StrToKarr(Self:fields,",")
    EndIf

    If "travel" $ Self:isTravel
        cSign := " <> "
    ElseIf "detached" $ Self:isTravel
        cSign := " = "
    EndIf

    Aadd(aFilter,{"FLF_PRESTA", "'" + Self:expenseID + "'", " = "})
    Aadd(aFilter,{"FLF_TIPO","'2'",cSign})

    lRet := LoadXpense(,Self:page,Self:pageSize,Self:fields,aFilter,@oExpenses)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Items PATHPARAM expenseID,isTravel WSRECEIVE page,pageSize,fields WSSERVICE WSFin677

    Local cJson     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    Default Self:page           := 1
    Default Self:pageSize       := 10

    oExpenses     := &("JsonObject():New()")

    // Converte parametro fields em array 
    If ValType(Self:fields) == "C"
        Self:fields   := StrToKarr(Self:fields,",")
    EndIf
    If "travel" $ Self:isTravel
        Self:isTravel := "1"
    ElseIf "detached" $ Self:isTravel
        Self:isTravel := "2"
    EndIf

    lRet := LoadItems(Self:page,Self:pageSize,Self:fields,@oExpenses,Self:expenseID,Self:isTravel)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Clients WSRECEIVE page,pageSize,searchKey WSSERVICE WSFin677
    
    Local lRet      As Logical
    Local oClients  As Object

    // - Parametros enviados pela URL - QueryString
    Default Self:page     := 1
    Default Self:pageSize := 10
    Default Self:searchKey := ""

    oClients    := &("JsonObject():New()")
    
    // Monta objeto do response
    lRet := LoadClients(Self:page,Self:pageSize,Self:searchKey,@oClients)
    
    cJson := FWJsonSerialize(oClients, .F., .F., .T.)
    ::SetResponse(cJson)
    
Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Currencies WSRECEIVE page,pageSize WSSERVICE WSFin677
    
    Local lRet      As Logical
    Local oCurrence As Object

    // - Parametros enviados pela URL - QueryString
    Default Self:page     := 1
    Default Self:pageSize := 10

    oCurrence := &("JsonObject():New()")
    
    // Monta objeto do response
    lRet := Currencies(@oCurrence,Self:page,Self:pageSize)
    
    cJson := FWJsonSerialize(oCurrence, .F., .F., .T.)
    ::SetResponse(cJson)
    
Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET Destinations WSRECEIVE page,pageSize,international,searchKey WSSERVICE WSFin677
    
    Local lRet           As Logical
    Local oDestinations  As Object

    // - Parametros enviados pela URL - QueryString
    Default Self:page          := 1
    Default Self:pageSize      := 10
    Default Self:international := .F.
    Default Self:searchKey     := ""

    oDestinations    := &("JsonObject():New()")

    // Monta objeto do response
    lRet := Locations(Self:page,Self:pageSize,Self:international,Self:searchKey,@oDestinations)
    
    cJson := FWJsonSerialize(oDestinations, .F., .F., .T.)
    ::SetResponse(cJson)    
Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD GET XpenseType WSRECEIVE page,pageSize,searchKey WSSERVICE WSFin677
    
    Local lRet         As Logical
    Local oItemsTypes  As Object
    
    Default Self:page       := 1
    Default Self:pageSize   := 10
    Default Self:searchKey := ""    
    
    oItemsTypes     := &("JsonObject():New()")

    // Monta objeto do response
    lRet := XpenseType(Self:page,Self:pageSize,Self:searchKey,@oItemsTypes)
    
    cJson := FWJsonSerialize(oItemsTypes, .F., .F., .T.)
    ::SetResponse(cJson)    
Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD POST Acc WSSERVICE WSFin677

    Local cBody     As Character
    Local cJsonObj  As Character
    Local cTipo     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    cBody 	   := ::GetContent()
    oExpenses  := &("JsonObject():New()")

    lRet := NewXpense(@oExpenses,cBody)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD POST Xpenses PATHPARAM expenseID,isTravel WSSERVICE WSFin677

    Local cBody     As Character
    Local cJsonObj  As Character
    Local cTipo     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    cBody 	   := ::GetContent()
    oExpenses  := &("JsonObject():New()")

    cTipo := ""
    If ("travel" $ Self:isTravel)
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf
    lRet := NewItem(@oExpenses,cBody,Self:expenseID,cTipo)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD PUT ToCheck PATHPARAM expenseID,isTravel  WSSERVICE WSFin677

    Local aUser     As Array
    Local cTipo     As Character
    Local cIDFLF    As Character
    Local cLog      As Character
    Local lRet      As Logical
    Local oExpenses As Object
    Local oMessages As Object

    oExpenses  := &("JsonObject():New()")
    oMessages  := &("JsonObject():New()")

    cIDFLF := Self:expenseID
    cTipo  := ""
    lRet   := .T.

    If "travel" $ Self:isTravel
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf

    If FINXUser(__cUserID,@aUser,.F.)
        oJsonTmp := &("JsonObject():New()")
        
        dbSelectArea("FLE")
        FLE->(dbSetOrder(1))

        dbSelectArea("FLF")
        FLF->(dbSetOrder(1))

        If FLF->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1]))
            // Envia para conferencia
            F677ENVCON(@cLog)
            If !Empty(cLog)
                oMessages["code"] 	:= "417"
                oMessages["message"]	:= "Expectation Failed"
                oMessages["detailMessage"] := cLog
                lRet := .F.
            EndIf
        Else
            oMessages["code"] 	:= "404"
            oMessages["message"]	:= "Not Found"
            oMessages["detailMessage"] := ""
            lRet := .F.
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oExpenses["messages"] := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD PUT Update PATHPARAM expenseID,isTravel,itemID  WSSERVICE WSFin677

    Local cBody     As Character
    Local cTipo     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    cBody 	   := ::GetContent()
    oExpenses  := &("JsonObject():New()")

    cTipo := ""
    If ("travel" $ Self:isTravel)
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf
    lRet := UpdXpense(@oExpenses,cBody,Self:expenseID,cTipo,itemID)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/            Sera utilizado apenas no release seguinte do app              /*/
/*/--------------------------------------------------------------------------/*/
WSMETHOD PUT Attach PATHPARAM expenseID,isTravel,itemID,attachment  WSSERVICE WSFin677

    Local cBody     As Character
    Local cTipo     As Character
    Local lRet      As Logical
    Local oExpenses As Object

    cBody 	   := ::GetContent()
    oExpenses  := &("JsonObject():New()")

    cTipo := ""
    If ("travel" $ Self:isTravel)
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf
    lRet := UpdXpense(@oExpenses,cBody,Self:expenseID,cTipo,itemID,Self:attachment)

    cJson := FWJsonSerialize(oExpenses, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD DELETE Acc PATHPARAM expenseID,isTravel WSSERVICE WSFin677

    Local cTipo     As Character
    Local cItem     As Character
    Local lRet      As Logical
    Local oResponse As Object

    oResponse  := &("JsonObject():New()")

    cTipo := ""
    If "travel" $ Self:isTravel
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf
    lRet := DelXpense(@oResponse,Self:expenseID,cTipo)    

    cJson := FWJsonSerialize(oResponse, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet

/*/--------------------------------------------------------------------------/*/
WSMETHOD DELETE Item PATHPARAM expenseID,isTravel,itemID WSSERVICE WSFin677

    Local cTipo     As Character
    Local lRet      As Logical
    Local oResponse As Object

    oResponse  := &("JsonObject():New()")

    cTipo := ""
    If "travel" $ Self:isTravel
        cTipo := "1"
    ElseIf "detached" $ Self:isTravel
        cTipo := "2"
    EndIf
    lRet := DelItem(@oResponse,Self:expenseID,cTipo,Self:itemID)

    cJson := FWJsonSerialize(oResponse, .F., .F., .T.)
    ::SetResponse(cJson)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadXpense
    Carrega prestacao de contas na tela principal
    @author Igor Sousa do Nascimento
    @since 23/08/2017
/*/
//-------------------------------------------------------------------
Static Function LoadXpense(lAsc,nPage,nPageSize,aFields,aFilter,oExpenses)

    Local aAdvances    As Array
    Local aFields      As Array
    Local aUser        As Array
    Local aDePara      As Array
    Local cTmp         As Character
    Local cBranchFLF   As Character
    Local cBranchSA1   As Character
    Local cItemAdto    As Character
    Local cOrderBy     As Character
    Local cFilter      As Character
    Local cFilterSub   As Character
    Local lRet         As Logical
    Local nInitPage    As Numeric
    Local nI           As Numeric
    Local nAt  	       As Numeric
    Local nT           As Numeric
    Local oJsonTmp     As Object
    Local oAdvances    As Object
    Local oMessages    As Object

    Default lAsc      := .F.
    Default nPage     := 1
    Default nPageSize := 10
    Default aFields   := { "id","client","reason","destination",;
                           "travel","travelNumber","departure_date","arrival_date",;
                           "status","balances","balances.advance_money","reason_for_refusal" }
    Default aFilter   := {}
    Default oExpenses := &("JsonObject():New()")

    lRet       := .T.
    // Trata response negativo
    oMessages  := &("JsonObject():New()")
    aDePara    := {}

    If FINXUser(__cUserID,@aUser,.F.)

        cTmp       := CriaTrab(,.F.)
        cBranchFLF := xFilial("FLF",cFilAnt)
        cBranchSA1 := xFilial("SA1",cBranchFLF)
        cFilter    := "FLF.FLF_PARTIC = '" + aUser[1] + "'"
        cFilterSub := "SUBFLF.FLF_PARTIC = '" + aUser[1] + "'"
        If !Empty(aFilter)
            For nI := 1 to Len(aFilter)
                cFilter += " AND "
                cFilterSub += " AND "
                Do Case
                    Case aFilter[nI,1] == "SEARCHKEY"  // Filtro coringa em campos especificos
                        cFilter += "("
                        cFilterSub += "("
                        For nT := 1 to Len(aFilter[nI,4])   // Campos do searchKey
                            nAt := At("_",aFilter[nI,4,nT])
                            If nAt < 4
                                cFilter += "S"+SubStr(aFilter[nI,4,nT],1,nAt-1) +"."+ aFilter[nI,4,nT] + aFilter[nI,3] + AllTrim(aFilter[nI,2])
                                cFilterSub += "SUBS"+SubStr(aFilter[nI,4,nT],1,nAt-1) +"."+ aFilter[nI,4,nT] + aFilter[nI,3] + AllTrim(aFilter[nI,2])
                            Else
                                cFilter += SubStr(aFilter[nI,4,nT],1,nAt-1) +"."+ aFilter[nI,4,nT] + aFilter[nI,3] + AllTrim(aFilter[nI,2])
                                cFilterSub += "SUB"+SubStr(aFilter[nI,4,nT],1,nAt-1) +"."+ aFilter[nI,4,nT] + aFilter[nI,3] + AllTrim(aFilter[nI,2])
                            EndIf
                            cFilter += If(nT < Len(aFilter[nI,4]), " OR ", "")
                            cFilterSub += If(nT < Len(aFilter[nI,4]), " OR ", "")
                        Next nT
                        cFilter += ")"
                        cFilterSub += ")"
                    Otherwise
                        nAt := At("_",aFilter[nI,1])
                        cFilter += SubStr(aFilter[nI,1],1,nAt-1) +"."+ aFilter[nI,1] + aFilter[nI,3] + aFilter[nI,2]
                        cFilterSub += "SUB"+SubStr(aFilter[nI,1],1,nAt-1) +"."+ aFilter[nI,1] + aFilter[nI,3] + aFilter[nI,2]
                EndCase
            Next nI
        EndIf
        cFilter := "%" + cFilter + "%"
        cFilterSub := "%" + cFilterSub + "%"
        cOrderBy   := "%" + If(lAsc,"FLF_DTINI ASC","FLF_DTINI DESC") + "%"
        // Trata selecao de paginas
        nInitPage  := (nPage - 1) * (nPageSize)  

        BEGINSQL ALIAS cTmp
            /*--------------------------------------------------------------------------
            Query responsavel por trazer toda a amarra‡?o das presta‡?es x viagens 
            --------------------------------------------------------------------------*/
            SELECT
                // Accountability Header
                FLF.FLF_FILIAL, FLF.FLF_PRESTA, FLF.FLF_DTINI, FLF.FLF_DTFIM, FLF.FLF_NACION, 
                FLF.FLF_CLIENT, FLF.FLF_LOJA, FLF.FLF_VIAGEM, FLF.FLF_TIPO, FLF.FLF_PARTIC, 
                FLF.FLF_STATUS, FLF.FLF_DTINI, FLF.FLF_DTFIM, FLF.FLF_NACION,
                FLF.FLF_TDESP1, FLF.FLF_TDESP2, FLF.FLF_TDESP3, 
                FLF.FLF_TVLRE1, FLF.FLF_TVLRE2, FLF.FLF_TVLRE3, 
                FLF.FLF_TDESC1, FLF.FLF_TDESC2, FLF.FLF_TDESC3,
                FLF.FLF_TADIA1, FLF.FLF_TADIA2, FLF.FLF_TADIA3, 
                CAST(FLF.FLF_MOTIVO AS VARCHAR) REASON, FLF.FLF_MOTVFL, FLF.R_E_C_N_O_,
                // Travels
                COALESCE(FL5.FL5_FILIAL, ' ') AS FL5_FILIAL, COALESCE(FL5.FL5_VIAGEM, ' ') AS FL5_VIAGEM, 
                COALESCE(FL5.FL5_NACION, ' ') AS FL5_NACION, COALESCE(FL5.FL5_STATUS, ' ') AS FL5_STATUS, 
                COALESCE(FL5.FL5_CODORI, ' ') AS FL5_CODORI, COALESCE(FL5.FL5_DESORI, ' ') AS FL5_DESORI, 
                COALESCE(FL5.FL5_CODDES, ' ') AS FL5_CODDES, COALESCE(FL5.FL5_DESDES, ' ') AS FL5_DESDES, 
                COALESCE(FL5.FL5_DTINI , ' ') AS FL5_DTINI, COALESCE(FL5.FL5_DTFIM , ' ') AS FL5_DTFIM,
                FL5.D_E_L_E_T_,
                // Client
                COALESCE(SA1.A1_NOME, ' ') AS A1_NOME

            FROM %Table:FLF% FLF
                
                LEFT JOIN %Table:FL5% FL5
                ON FL5.FL5_FILIAL  = FLF.FLF_FILIAL
                AND FL5.FL5_VIAGEM = FLF.FLF_VIAGEM

                LEFT JOIN %Table:SA1% SA1
                ON SA1.A1_COD   = FLF.FLF_CLIENT
                AND SA1.A1_LOJA = FLF.FLF_LOJA

            WHERE
                // Select Pages
                FLF.R_E_C_N_O_ NOT IN
                (
                    SELECT 
                        TOP %exp:nInitPage% SUBFLF.R_E_C_N_O_ 

                    FROM %Table:FLF% SUBFLF
                        
                        LEFT JOIN %Table:FL5% SUBFL5
                        ON SUBFL5.FL5_FILIAL  = SUBFLF.FLF_FILIAL
                        AND SUBFL5.FL5_VIAGEM = SUBFLF.FLF_VIAGEM

                        LEFT JOIN %Table:SA1% SUBSA1
                        ON SUBSA1.A1_COD   = SUBFLF.FLF_CLIENT
                        AND SUBSA1.A1_LOJA = SUBFLF.FLF_LOJA

                    WHERE 
                        SUBFLF.FLF_FILIAL = %exp:cBranchFLF%
                        AND %exp:cFilterSub% AND SUBFLF.%NotDel% 
                        AND (SUBFL5.%NotDel% OR SUBFL5.D_E_L_E_T_ IS NULL) 

                    ORDER BY
                        SUBFLF.%exp:cOrderBy%, SUBFLF.R_E_C_N_O_
                )
                AND FLF.FLF_FILIAL = %exp:cBranchFLF%
                AND %exp:cFilter% AND FLF.%NotDel%
                AND (FL5.%NotDel% OR FL5.D_E_L_E_T_ IS NULL)

            ORDER BY
                FLF.%exp:cOrderBy%, FLF.R_E_C_N_O_
        ENDSQL
        
        dbSelectArea(cTmp)

        If !(cTmp)->(EoF())
            oExpenses["userName"]:= aUser[2]  // Nome do usu rio logado
            oExpenses["hasNext"]:= .F.  // Propriedade para controle de paginas
            oExpenses["expenses"]:= {}  // Array para composi‡ao das presta‡oes de contas
            /*  aDePara = Array com campos do mobile e do protheus (De/Para)
                aDePara[n][1] = campo ou objeto do request
                aDePara[n][2] = se array 
                aDePara[n][3] = conteudo a ser atribuido
                aDePara[n][4] = se objeto JSON (.T. ou .F.)
                aDePara[n][5] = se propriedade de objeto JSON (.T. ou .F.)
                aDePara[n][6] = propriedades do array (olha para posicao 3)
            */
            Aadd(aDePara,{"id",,"FLF_PRESTA",.F.,.F.})
            Aadd(aDePara,{"client",,,.T.,.F.})
            Aadd(aDePara,{"client.name",,"A1_NOME",.F.,.T.})
            Aadd(aDePara,{"client.id",,"FLF_CLIENT",.F.,.T.})
            Aadd(aDePara,{"client.unit",,"FLF_LOJA",.F.,.T.})
            Aadd(aDePara,{"reason",,"FwNoAccent(REASON)",.F.,.F.})
            Aadd(aDePara,{"destination",,,.T.,.F.})
            Aadd(aDePara,{"destination.international",,"FLF_NACION == '2'",.F.,.T.})
            Aadd(aDePara,{"destination.name",,"FWNoAccent(FL5_DESDES)",.F.,.T.})
            Aadd(aDePara,{"destination.id",,"FL5_CODDES",.F.,.T.})
            Aadd(aDePara,{"travel",,"AllTrim(FL5_VIAGEM) <> ''",.F.,.F.})
            Aadd(aDePara,{"travelNumber",,"If(AllTrim(FL5_VIAGEM) <> '',FL5_VIAGEM,Nil)",.F.,.F.})
            Aadd(aDePara,{"departure_date",,"FLF_DTINI",.F.,.F.})
            Aadd(aDePara,{"arrival_date",,"FLF_DTFIM",.F.,.F.})
            Aadd(aDePara,{"status",,"FLF_STATUS",.F.,.F.})
            Aadd(aDePara,{"balances",,,.T.,.F.})
            Aadd(aDePara,{"balances.advance_money",.T.,"Loadvance(FL5_FILIAL,FL5_VIAGEM)",.F.,.F.,{"current","dolar","euro","date"}})
            Aadd(aDePara,{"balances.refundable_expenses",,,.T.,.F.})
            Aadd(aDePara,{"balances.refundable_expenses.current",,"FLF_TVLRE1",.F.,.T.})
            Aadd(aDePara,{"balances.refundable_expenses.dolar",,"FLF_TVLRE2",.F.,.T.})
            Aadd(aDePara,{"balances.refundable_expenses.euro",,"FLF_TVLRE3",.F.,.T.})
            Aadd(aDePara,{"balances.non_refundable_expenses",,,.T.,.F.})
            Aadd(aDePara,{"balances.non_refundable_expenses.current",,"FLF_TDESP1 - FLF_TVLRE1",.F.,.T.})
            Aadd(aDePara,{"balances.non_refundable_expenses.dolar",,"FLF_TDESP1 - FLF_TVLRE1",.F.,.T.})
            Aadd(aDePara,{"balances.non_refundable_expenses.euro",,"FLF_TDESP1 - FLF_TVLRE1",.F.,.T.})
            Aadd(aDePara,{"balances.refund",,,.T.,.F.})
            Aadd(aDePara,{"balances.refund.current",,"FLF_TVLRE1 - FLF_TDESC1 - nTotalAdv1",.F.,.T.})
            Aadd(aDePara,{"balances.refund.dolar",,"FLF_TVLRE2 - FLF_TDESC2 - nTotalAdv2",.F.,.T.})
            Aadd(aDePara,{"balances.refund.euro",,"FLF_TVLRE3 - FLF_TDESC3 - nTotalAdv3",.F.,.T.})
            Aadd(aDePara,{"reason_for_refusal",,"FwNoAccent(FLF_MOTVFL)",.F.,.F.})

            For nI := 1 to nPageSize
                If (cTmp)->(EoF())
                    If nI == 1
                        oMessages["code"] 	:= "404"
                        oMessages["message"]	:= "Not Found"
                        oMessages["detailMessage"] := ""
                        lRet := .F.
                    EndIf
                    Exit
                Else
                    // Carrega objeto com os valores da query
                    oJsonTmp := JSONFromTo(aFields,aDePara)
                    Aadd(oExpenses["expenses"],oJsonTmp)
                    (cTmp)->(dbSkip())
                EndIf
            Next nI
            If !(cTmp)->(EoF())
                oExpenses["hasNext"] := .T.
            EndIf
        Else
            oMessages["code"] 	:= "404"
            oMessages["message"]	:= "Not Found"
            oMessages["detailMessage"] := ""
            lRet := .F.
        EndIf
        (cTmp)->(dbCloseArea())
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oExpenses := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadItems
    Carrega itens da prestacao de contas
    @author Igor Sousa do Nascimento
    @since 25/08/2017
/*/
//-------------------------------------------------------------------
Static Function LoadItems(nPage,nPageSize,aFields,oItems,cIDFLE, cTipo)

    Local aFields    As Array
    Local aUser      As Array
    Local aDePara    As Array
    Local cTmp       As Character
    Local cBranchFLE As Character
    Local cBranchFLG As Character
    Local cItemAdto  As Character
    Local lRet       As Logical
    Local nInitPage  As Numeric
    Local nI         As Numeric
    Local nY         As Numeric
    Local oJsonTmp   As Object
    Local oMessages  As Object

    Default nPage     := 1
    Default nPageSize := 10
    Default aFields   := {  "id","date","local","type","currency","quantity",;
                            "converstion_rate","total_value","attachment"   }
    Default oItems    := &("JsonObject():New()")
    Default cIDFLE    := ""
    Default cTipo     := ""

    lRet       := .T.
    // Trata response negativo
    oMessages  := &("JsonObject():New()")
    aDePara    := {}

    If FINXUser(__cUserID,@aUser,.F.)

        cTmp       := CriaTrab(,.F.)
        cBranchFLE := xFilial("FLE",cFilAnt)
        cBranchFLG := xFilial("FLG",cBranchFLE)
        // Trata selecao de paginas
        nInitPage  := (nPage - 1) * (nPageSize)  

        BEGINSQL ALIAS cTmp
            /*--------------------------------------------------------------------------
            Query responsavel por trazer toda a amarra‡?o das presta‡?es x viagens 
            --------------------------------------------------------------------------*/
            SELECT
                // Accountability Grid
                FLE.FLE_PRESTA, FLE.FLE_ITEM, FLE.FLE_LOCAL, FLE.FLE_DESPES, FLE.FLE_QUANT, 
                FLE.FLE_TOTAL, FLE.FLE_TXCONV, FLE.FLE_VALREE, FLE.FLE_VALNRE, FLE.FLE_DESCON, 
                FLE.FLE_MOEDA, FLE.FLE_DETDES, FLE.FLE_VALUNI, FLE.FLE_DATA, FLE.FLE_PARTIC,
                FLE.R_E_C_N_O_,
                // Expense Types
                FLG.FLG_DESCRI,
                // Location
                SX5.X5_DESCRI
    
            FROM %Table:FLE% FLE

                INNER JOIN %Table:FLG% FLG
                ON FLG.FLG_FILIAL  = %exp:cBranchFLG%
                AND FLG.FLG_CODIGO = FLE.FLE_DESPES

                INNER JOIN %Table:SX5% SX5
                ON SX5.X5_TABELA IN ('12','BH') 
                AND SX5.X5_CHAVE = FLE.FLE_LOCAL

            WHERE
                // Select Pages
                FLE.R_E_C_N_O_ NOT IN
                (
                    SELECT 
                        TOP %exp:nInitPage% SUBFLE.R_E_C_N_O_ 

                    FROM %Table:FLE% SUBFLE

                        INNER JOIN %Table:FLG% SUBFLG
                        ON SUBFLG.FLG_FILIAL  = %exp:cBranchFLG%
                        AND SUBFLG.FLG_CODIGO = SUBFLE.FLE_DESPES

                        INNER JOIN %Table:SX5% SUBSX5
                        ON SUBSX5.X5_TABELA IN ('12','BH') 
                        AND SUBSX5.X5_CHAVE = SUBFLE.FLE_LOCAL

                    WHERE 
                        SUBFLE.FLE_FILIAL = %exp:cBranchFLE% 
                        AND SUBFLE.FLE_PRESTA = %exp:cIDFLE%
                        AND SUBFLE.FLE_TIPO   = %exp:cTipo%
                        AND SUBFLE.FLE_PARTIC = %exp:aUser[1]%
                        AND SUBFLE.%NotDel% AND SUBFLG.%NotDel%
                        AND SUBSX5.%NotDel%
                    
                    ORDER BY
                        SUBFLE.FLE_DATA ASC, SUBFLE.R_E_C_N_O_
                )
                AND FLE.FLE_FILIAL = %exp:cBranchFLE% 
                AND FLE.FLE_PRESTA = %exp:cIDFLE%
                AND FLE.FLE_TIPO   = %exp:cTipo%
                AND FLE.FLE_PARTIC = %exp:aUser[1]%
                AND FLE.%NotDel% AND FLG.%NotDel%
                AND SX5.%NotDel%

            ORDER BY
                FLE.FLE_DATA ASC, FLE.R_E_C_N_O_
        ENDSQL
        
        dbSelectArea(cTmp)

        oItems["hasNext"]:= .F.  // Propriedade para controle de paginas
        oItems["items"]:= {}  // Array para composi‡ao das presta‡oes de contas

        If !(cTmp)->(EoF())
            /*  aDePara = Array com campos do mobile e do protheus (De/Para)
                aDePara[n][1] = campo ou objeto do request
                aDePara[n][2] = se array ou propriedade de array (criar propriedades na funcao JSONFromTo)
                aDePara[n][3] = array com campos (ou conteudo) Protheus
                aDePara[n][4] = se objeto JSON (.T. ou .F.)
                aDePara[n][5] = se propriedade de objeto JSON (.T. ou .F.)
            */
            Aadd(aDePara,{"id",,"FLE_ITEM",.F.,.F.})
            Aadd(aDePara,{"date",,"FLE_DATA",.F.,.F.})
            Aadd(aDePara,{"local",,,.T.,.F.})
            Aadd(aDePara,{"local.id",,"FLE_LOCAL",.F.,.T.})
            Aadd(aDePara,{"local.name",,"FWNoAccent(X5_DESCRI)",.F.,.T.})
            Aadd(aDePara,{"type",,,.T.,.F.})
            Aadd(aDePara,{"type.id",,"FLE_DESPES",.F.,.T.})
            Aadd(aDePara,{"type.description",,"FLG_DESCRI",.F.,.T.})
            Aadd(aDePara,{"currency",,,.T.,.F.})
            Aadd(aDePara,{"currency.id",,"FLE_MOEDA",.F.,.T.})
            Aadd(aDePara,{"currency.description",,"",.F.,.T.})
            Aadd(aDePara,{"currency.symbol",,"",.F.,.T.})
            Aadd(aDePara,{"quantity",,"FLE_QUANT",.F.,.F.})
            Aadd(aDePara,{"converstion_rate",,"FLE_TXCONV",.F.,.F.})
            Aadd(aDePara,{"total_value",,"FLE_TOTAL",.F.,.F.})
            //voce macro executa umas paradas doidsas hein
            // nao pode ir acento pro app pq a encode eh diferente ai caga tudo m
            //o que tem no X5_descri? - a descricao do destino, pais, estado
            For nI := 1 to nPageSize
                If (cTmp)->(EoF())
                    Exit
                Else
                    oJsonTmp := &("JsonObject():New()")
                    // Texto descritivo da moeda e Simbolo
                    Do Case
                        Case (cTmp)->FLE_MOEDA == "1"   
                            nY := AScan(aDePara,{|x| x[1] == "currency.description" })
                            aDePara[nY][3]:= "'Real'"
                            nY := AScan(aDePara,{|x| x[1] == "currency.symbol" })
                            aDePara[nY][3]:= "'R$'"
                        Case (cTmp)->FLE_MOEDA == "2"   
                            nY := AScan(aDePara,{|x| x[1] == "currency.description" })
                            aDePara[nY][3]:= "'Dolar'"
                            nY := AScan(aDePara,{|x| x[1] == "currency.symbol" })
                            aDePara[nY][3]:= "'U$'"
                        Case (cTmp)->FLE_MOEDA == "3"   
                            nY := AScan(aDePara,{|x| x[1] == "currency.description" })
                            aDePara[nY][3]:= "'Euro'"
                            nY := AScan(aDePara,{|x| x[1] == "currency.symbol" })
                            aDePara[nY][3]:= "'?'"
                        Case (cTmp)->FLE_MOEDA == "9"   
                            nY := AScan(aDePara,{|x| x[1] == "currency.description" })
                            aDePara[nY][3]:= "'Outras'"
                            nY := AScan(aDePara,{|x| x[1] == "currency.symbol" })
                            aDePara[nY][3]:= "''"
                    EndCase
                    // Carrega objeto com campos do usuario
                    oJsonTmp := JSONFromTo(aFields,aDePara)
                    Aadd(oItems["items"],oJsonTmp)
                    (cTmp)->(dbSkip())
                EndIf
            Next nI
            
            If !(cTmp)->(EoF())
                oItems["hasNext"] := .T.
            EndIf
        EndIf
        (cTmp)->(dbCloseArea())
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oItems["messages"] := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Loadvance
    Carrega informacoes dos adiantamentos da viagem
    @author Igor Sousa do Nascimento
    @since 23/08/2017
/*/
//-------------------------------------------------------------------
Function Loadvance(cBranchFL5,cIDFL5)

    Local aArea     As Array
    Local aAdvances As Array
    Local aUser     As Array
    Local cTmp      As Character

    Default cBranchFL5 := xFilial("FL5",cFilAnt)
    Default cIDFL5     := ""

    aAdvances  := {}
    aArea      := GetArea()
    cTmp       := CriaTrab(,.F.)
    cBranchFL5 := xFilial("FL5",cFilAnt)

    If FINXUser(__cUserID,@aUser,.F.)

        BEGINSQL ALIAS cTmp
            SELECT
                FLD.FLD_VIAGEM, FLD.FLD_ADIANT, 
                FLD.FLD_DTPREV, FLD_MOEDA, FLD_VALOR
        //      FLD.FLD_TAXA

            FROM %Table:FLD% FLD

            WHERE
                FLD.FLD_FILIAL = %exp:cBranchFL5%
                AND FLD.FLD_VIAGEM = %exp:cIDFL5%
                AND FLD.FLD_PARTIC = %exp:aUser[1]%
                AND FLD.%NotDel%
        ENDSQL 

        dbSelectArea(cTmp)

        While !(cTmp)->(EoF())
            Aadd(aAdvances,{ If((cTmp)->FLD_MOEDA=="1",(cTmp)->FLD_VALOR,0), If((cTmp)->FLD_MOEDA=="2",(cTmp)->FLD_VALOR,0), If((cTmp)->FLD_MOEDA=="3", (cTmp)->FLD_VALOR,0), (cTmp)->FLD_DTPREV })
            (cTmp)->(dbSkip())
        EndDo

        (cTmp)->(dbCloseArea())

        RestArea(aArea)

    EndIf

Return aAdvances

//-------------------------------------------------------------------
/*/{Protheus.doc} NewXpense
    Insere nova prestacao de contas Avulsa
    @author Igor Sousa do Nascimento
    @since 25/08/2017
/*/
//-------------------------------------------------------------------
Static Function NewXpense(oExpenses,cBody)
    
    Local aUser     As Array
    Local cIDFLF    As Character
    Local dDataIni  As Date
    Local dDataFim  As Date
    Local dEmissao  As Date
    Local dXpense   As Date
    Local lRet      As Logical
    Local nI        As Numeric
    Local oJsonTmp  As Object
    Local oMessages As Object
    Local oModel677 As Object
    Local oModelFLE As Object
    Local oModelFLF As Object
    Local oModelTot As Object

    Default oExpenses := &("JsonObject():New()")
    Default cBody     := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")

    If FINXUser(__cUserID,@aUser,.F.)
        oJsonTmp := &("JsonObject():New()")

        If oJsonTmp:FromJSON(cBody)
            dbSelectArea("FLF")
            FLF->(dbSetOrder(1))  // FLF_FILIAL, FLF_TIPO, FLF_PRESTA, FLF_PARTIC
        
            oModel677:= FWLoadModel("FINA677")
            oModel677:SetOperation(3)  // Insert
            F677LoadMod(oModel677,3)
            oModelFLE:= oModel677:GetModel("FLEDETAIL")
            oModelFLF:= oModel677:GetModel("FLFMASTER")
            oModelTot:= oModel677:GetModel("TOTAL")
            cIDFLF   := oModelFLF:GetValue("FLF_PRESTA")

            dDataIni := StoD(oJsonTmp["departure_date"])
            dDataFim := StoD(oJsonTmp["arrival_date"])
            dEmissao := StoD(oJsonTmp["emission"])
            oModelFLF:SetValue("FLF_FILIAL", xFilial("FLF"))
            oModelFLF:SetValue("FLF_TIPO"  , "2")
            oModelFLF:SetValue("FLF_FATEMP"  , 100)
            oModelFLF:SetValue("FLF_STATUS", "1")   // Em Aberto
            oModelFLF:SetValue("FLF_EMISSA", dEmissao)
            oModelFLF:SetValue("FLF_DTINI" , dDataIni)
            oModelFLF:SetValue("FLF_DTFIM" , dDataFim)
            oModelFLF:SetValue("FLF_NACION", If(oJsonTmp["international"],"2","1"))        // 1 - Nacional | 2 - Internacional
            oModelFLF:SetValue("FLF_MOTIVO", oJsonTmp["reason"])
            oModelFLF:SetValue("FLF_CLIENT", oJsonTmp["client"])
            oModelFLF:SetValue("FLF_LOJA"  , oJsonTmp["unit"])
            For nI := 1 to Len(oJsonTmp["items"])
                dXpense  := StoD(oJsonTmp["items"][nI]["date"])
                oModelFLE:SetValue("FLE_FILIAL", xFilial("FLE"))
                oModelFLE:SetValue("FLE_ITEM"  , StrZero(nI,TamSX3("FLE_ITEM")[1]))
                oModelFLE:SetValue("FLE_TIPO"  , "2")
                oModelFLE:SetValue("FLE_PRESTA", cIDFLF)
                oModelFLE:SetValue("FLE_PARTIC", aUser[1])
                oModelFLE:SetValue("FLE_DATA"  , dXpense)
                oModelFLE:SetValue("FLE_LOCAL" , oJsonTmp["items"][nI]["local"])
                oModelFLE:SetValue("FLE_DESPES", oJsonTmp["items"][nI]["type"])
                oModelFLE:SetValue("FLE_MOEDA" , oJsonTmp["items"][nI]["currency"])
                oModelFLE:SetValue("FLE_QUANT" , oJsonTmp["items"][nI]["quantity"])
                If oJsonTmp["items"][nI]["currency"] <> '1' .and. Type('oJsonTmp["items"][nI]["conversion_rate"]') <> 'U'
                    oModelFLE:SetValue("FLE_TXCONV", oJsonTmp["items"][nI]["conversion_rate"])
                EndIf
                oModelFLE:SetValue("FLE_TOTAL" , oJsonTmp["items"][nI]["total_value"])
                If nI < Len(oJsonTmp["items"])
                    oModelFLE:AddLine()
                EndIf
            Next nI

            If !oModel677:VldData()
                oMessages["code"] 	:= "417"
                oMessages["message"]	:= "Expectation Failed"
                oMessages["detailMessage"] := cValToChar(oModel677:GetErrorMessage()[6])
                lRet := .F.
            Else
                oModel677:CommitData()
                oExpenses["id"] := cIDFLF
            EndIf
            oModel677:DeActivate()
            oModel677:Destroy()
            oModel677 := NIL
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oExpenses := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NewItem
    Insere nova despesa na prestacao de contas
    @author Igor Sousa do Nascimento
    @since 31/08/2017
/*/
//-------------------------------------------------------------------
Static Function NewItem(oExpenses,cBody,cIDFLF,cTipo)

    Local aUser     As Array
    Local cIDFLF    As Character
    Local cItem     As Character
    Local dData     As Date
    Local lRet      As Logical
    Local oJsonTmp  As Object
    Local oMessages As Object
    Local oModel677 As Object
    Local oModelFLE As Object
    Local oModelFLF As Object
    Local oModelTot As Object

    Default oExpenses := &("JsonObject():New()")
    Default cBody     := ""
    Default cIDFLF    := ""
    Default cTipo     := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")

    If FINXUser(__cUserID,@aUser,.F.)
        oJsonTmp := &("JsonObject():New()")

        If oJsonTmp:FromJSON(cBody)
            dbSelectArea("FLF")
            FLF->(dbSetOrder(1))  // FLF_FILIAL, FLF_TIPO, FLF_PRESTA, FLF_PARTIC

            If  dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1])
                If FLF->FLF_STATUS == "1" .or. FLF->FLF_STATUS == "5"   // Aberta ou Reprovada
                    oModel677:= FWLoadModel("FINA677")
                    oModel677:SetOperation(4)  // Update
                    F677LoadMod(oModel677,4)
                    oModel677:Activate()
                    oModelFLF:= oModel677:GetModel("FLFMASTER")
                    oModelFLE:= oModel677:GetModel("FLEDETAIL")
                    oModelTot:= oModel677:GetModel("TOTAL")

                    dData  := StoD(oJsonTmp["date"])
                    cItem  := StrZero(oModelFLE:Length(),TamSX3("FLE_ITEM")[1])
                    If oModelFLE:Length() > 1
                        oModelFLE:AddLine()
                    Else
                        If oModelFLE:Length() > 0
                            oModelFLE:GoLine(oModelFLE:Length())
                            If oModelFLE:GetValue("FLE_TOTAL") > 0 
                                oModelFLE:AddLine()
                            EndIf
                        EndIf
                    EndIf
                    oModelFLE:SetValue("FLE_FILIAL", xFilial("FLE"))
                    oModelFLE:SetValue("FLE_ITEM"  , Soma1(cItem))
                    oModelFLE:SetValue("FLE_DATA"  , dData)
                    oModelFLE:SetValue("FLE_LOCAL" , oJsonTmp["local"])
                    oModelFLE:SetValue("FLE_DESPES", oJsonTmp["type"])
                    oModelFLE:SetValue("FLE_MOEDA" , oJsonTmp["currency"])
                    oModelFLE:SetValue("FLE_QUANT" , oJsonTmp["quantity"])
                    If oJsonTmp["currency"] <> '1' .and. ValType(oJsonTmp["conversion_rate"]) <> 'U'
                        oModelFLE:SetValue("FLE_TXCONV", oJsonTmp["conversion_rate"])
                    EndIf
                    oModelFLE:SetValue("FLE_TOTAL" , oJsonTmp["total_value"])

                    If !oModel677:VldData()
                        oMessages["code"] 	:= "417"
                        oMessages["message"]	:= "Expectation Failed"
                        oMessages["detailMessage"] := cValToChar(oModel677:GetErrorMessage()[6])
                        lRet := .F.
                    Else
                        oModel677:CommitData()
                        oExpenses["id"]     := oModelFLE:GetValue("FLE_ITEM")
                    EndIf
                    oModel677:DeActivate()
                    oModel677:Destroy()
                    oModel677 := NIL
                Else
                    oMessages["code"] 	:= "403"
                    oMessages["message"]	:= "Forbidden"
                    oMessages["detailMessage"] :=  STR0006  // "Status do registro n?o permite altera‡?o / exclus?o."
                    lRet := .F.
                EndIf
            Else
                oMessages["code"] 	:= "404"
                oMessages["message"]	:= "Not Found"
                oMessages["detailMessage"] := ""
                lRet := .F.
            EndIf
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oExpenses := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdXpense
    Alteracao da prestacao de contas e item
    @author Igor Sousa do Nascimento
    @since 31/08/2017
/*/
//-------------------------------------------------------------------
Static Function UpdXpense(oExpenses,cBody,cIDFLF,cTipo,cItem,cAnexo)

    Local aUser     As Array
    Local aFields   As Array
    Local cIDFLF    As Character
    Local cItem     As Character
    Local cLog      As Character
    Local lRet      As Logical
    Local oJsonTmp  As Object
    Local oMessages As Object
    Local oModel677 As Object
    Local oModelFLE As Object
    Local oModelFLF As Object

    Default oExpenses := &("JsonObject():New()")
    Default cBody     := ""
    Default cIDFLF    := ""
    Default cTipo     := ""
    Default cItem     := ""
    Default cAnexo    := .F.

    lRet      := .T.
    oMessages := &("JsonObject():New()")

    If FINXUser(__cUserID,@aUser,.F.)
        oJsonTmp := &("JsonObject():New()")
        
        dbSelectArea("FLE")
        FLE->(dbSetOrder(1))

        dbSelectArea("FLF")
        FLF->(dbSetOrder(1))

        If oJsonTmp:FromJSON(cBody)

            If FLF->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1]))
                aFields := oJsonTmp:GetProperties()

                If FLF->FLF_STATUS == "1" .or. FLF->FLF_STATUS == "5"   // Aberta ou Reprovada
                    If FLE->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1] + cItem))
                        Begin Transaction
                            oModel677:= FWLoadModel("FINA677")
                            oModel677:SetOperation(4)   // Update
                            F677LoadMod(oModel677,4)
                            oModel677:Activate()
                            oModelFLF:= oModel677:GetModel("FLFMASTER")
                            oModelFLE:= oModel677:GetModel("FLEDETAIL")

                            If ( AScan(aFields,{|x| x ='date'}) ) > 0
                                dXpense  := StoD(oJsonTmp["date"])
                                oModelFLE:SetValue("FLE_DATA"  , dXpense)
                            EndIf
                            If ( AScan(aFields,{|x| x ='type'}) ) > 0
                                oModelFLE:SetValue("FLE_DESPES", oJsonTmp["type"])
                            EndIf
                            If ( AScan(aFields,{|x| x ='currency'}) ) > 0
                                oModelFLE:SetValue("FLE_MOEDA" , oJsonTmp["currency"])
                            EndIf
                            If ( AScan(aFields,{|x| x ='quantity'}) ) > 0
                                oModelFLE:SetValue("FLE_QUANT" , oJsonTmp["quantity"])
                            EndIf
                            If ( AScan(aFields,{|x| x ='conversion_rate'}) ) > 0
                                oModelFLE:SetValue("FLE_TXCONV", oJsonTmp["conversion_rate"])
                            EndIf
                            If ( AScan(aFields,{|x| x ='local'}) ) > 0
                                oModelFLE:SetValue("FLE_LOCAL" , oJsonTmp["local"])
                            EndIf
                            If ( AScan(aFields,{|x| x ='total_value'}) ) > 0
                                oModelFLE:SetValue("FLE_TOTAL" , oJsonTmp["total_value"])
                            EndIf

                            oModelFLF:SetValue("FLF_STATUS", "1")  // Retorna status para "em aberto"

                            If !oModel677:VldData()
                                oMessages["code"] 	:= "417"
                                oMessages["message"]	:= "Expectation Failed"
                                oMessages["detailMessage"] := cValToChar(oModel677:GetErrorMessage()[6])
                                lRet := .F.
                            Else
                                oModel677:CommitData()
                            EndIf
                            oModel677:DeActivate()
                            oModel677:Destroy()
                            oModel677 := NIL
                        End Transaction
                    EndIf
                Else
                    oMessages["code"] 	:= "403"
                    oMessages["message"]	:= "Forbidden"
                    oMessages["detailMessage"] := STR0006  // "Status do registro n?o permite altera‡?o / exclus?o."
                    lRet := .F.
                EndIf
            Else
                oMessages["code"] 	:= "404"
                oMessages["message"]	:= "Not Found"
                oMessages["detailMessage"] := ""
                lRet := .F.
            EndIf
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oExpenses := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DelXpense
    Deleta registro da FLF/FLE
    @author Igor Sousa do Nascimento
    @since 30/08/2017
/*/
//-------------------------------------------------------------------
Static Function DelXpense(oResponse,cIDFLF,cTipo)

    Local aUser     As Array
    Local lRet      As Logical
    Local oMessages As Object
    Local oModel677 As Object
    Local oModelFLE As Object
    Local oModelFLF As Object

    Default oResponse := &("JsonObject():New()")
    Default cIDFLF    := ""
    Default cTipo     := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")

    If FINXUser(__cUserID,@aUser,.F.)
        // Deleta prestacao e item
        dbSelectArea("FLE")
        FLE->(dbSetOrder(1))

        dbSelectArea("FLF")
        FLF->(dbSetOrder(1))

        If FLF->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1]))
            Begin Transaction  
                oModel677:= FWLoadModel("FINA677")
                oModel677:SetOperation(5)   // Delete
                oModel677:Activate()
                oModelFLE:= oModel677:GetModel("FLEDETAIL")
                oModelFLF:= oModel677:GetModel("FLFMASTER")

                If !oModel677:VldData()
                    oMessages["code"] 	:= "417"
                    oMessages["message"]	:= "Expectation Failed"
                    oMessages["detailMessage"] := cValToChar(oModel677:GetErrorMessage()[6])
                    lRet := .F.
                Else
                    oModel677:CommitData()
                EndIf
                oModel677:DeActivate()
                oModel677:Destroy()
                oModel677 := NIL
            End Transaction
        Else
            oMessages["code"] 	:= "404"
            oMessages["message"]	:= "Not Found"
            oMessages["detailMessage"] := ""
            lRet := .F.
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oResponse := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DelItem
    Deleta registro da FLF/FLE
    @author Igor Sousa do Nascimento
    @since 30/08/2017
/*/
//-------------------------------------------------------------------
Static Function DelItem(oResponse,cIDFLF,cTipo,cItem)

    Local aUser     As Array
    Local aKeyFLE   As Array
    Local cMoeda    As Character
    Local lRet      As Logical
    Local oMessages As Object
    Local oModel677 As Object
    Local oModelFLE As Object
    Local oModelFLF As Object

    Default oResponse := &("JsonObject():New()")
    Default cIDFLF    := ""
    Default cTipo     := ""
    Default cItem     := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")

    If FINXUser(__cUserID,@aUser,.F.)
        // Deleta somente item
        dbSelectArea("FLE")
        FLE->(dbSetOrder(1))

        dbSelectArea("FLF")
        FLF->(dbSetOrder(1))

        If FLF->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1]))
            If FLE->(dbSeek(xFilial("FLF") + cTipo + cIDFLF + aUser[1] + cItem))  

                oModel677:= FWLoadModel("FINA677")
                oModel677:SetOperation(4)  // Update
                F677LoadMod(oModel677,4)
                oModel677:Activate()
                oModelFLE:= oModel677:GetModel("FLEDETAIL")
                oModelFLF:= oModel677:GetModel("FLFMASTER")
                aKeyFLE := { {"FLE_FILIAL",xFilial("FLE")},{"FLE_TIPO",cTipo},{"FLE_PRESTA",cIDFLF},;
                                {"FLE_PARTIC",aUser[1]}, {"FLE_ITEM",cItem} }

                If oModelFLE:SeekLine(aKeyFLE)
                    If oModelFLE:DeleteLine()
                        If !oModel677:VldData()
                            oMessages["code"]   := "417"
                            oMessages["message"]    := "Expectation Failed"
                            oMessages["detailMessage"] := cValToChar(oModel677:GetErrorMessage()[6])
                            lRet := .F.
                        Else
                            oModel677:CommitData()
                        EndIf
                    Else
                        oMessages["code"]   := "417"
                        oMessages["message"]    := "Expectation Failed"
                        oMessages["detailMessage"] := STR0004
                        lRet := .F.
                    EndIf
                EndIf
                oModel677:DeActivate()
                oModel677:Destroy()
                oModel677 := NIL
            Else
                oMessages["code"]   := "404"
                oMessages["message"]    := "Not Found"
                oMessages["detailMessage"] := ""
                lRet := .F.
            EndIf
        Else
            oMessages["code"]   := "404"
            oMessages["message"]    := "Not Found"
            oMessages["detailMessage"] := ""
            lRet := .F.
        EndIf
    Else
        oMessages["code"] 	:= "401"
        oMessages["message"]	:= "Unauthorized"
        oMessages["detailMessage"] := STR0003   // "Usu rio inativo no sistema ou n?o autorizado para esta opera‡?o."
        lRet := .F.
    EndIf

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oResponse := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadClients
    Carrega os clientes disponiveis no objeto do response
    @author Leonardo Castro
    @since 28/08/2017
    @version 12.1.17
/*/
//-------------------------------------------------------------------
Function LoadClients(nPage,nPageSize,cSearchKey,oClients)

    Local cTmp       As Character
    Local cBranchSA1 As Character
    Local cCond      As Character
    Local lRet       As Logical
    Local nInitPage  As Numeric
    Local nI         As Numeric
    Local oJsonTmp   As Object
    Local oMessages  As Object
    Local aFilter       As Array

    Default oClients := &("JsonObject():New()")
    Default nPage     := 1
    Default nPageSize := 10
    Default cSearchKey := ""

    aFilter  := {}
    cCond    := ""
    lRet     := .T.
    oMessages:= &("JsonObject():New()")

    nInitPage := (nPage - 1) * nPageSize // Define o comeco da pagina escolhida

    // Alias arquivo temporario
    cTmp := CriaTrab(,.F.)

    // Monta expressoes para query
    cBranchSA1  := xFilial("SA1",cFilAnt)

    cCond       := " SA1.R_E_C_N_O_ NOT IN ( SELECT TOP " + CValToChar(nInitPage)
    cCond       += " SA1SUB.R_E_C_N_O_ FROM "+ RetSqlName("SA1") +" SA1SUB WHERE SA1SUB.A1_FILIAL = '" + cBranchSA1 + "' AND "
    //Filtro de busca via searchKey
    If !Empty(cSearchKey)
        cCond   += "(SA1SUB.A1_COD LIKE '%"+cSearchKey+"%' "
        cCond   +=      " OR SA1SUB.A1_NOME LIKE '%"+cSearchKey+"%') AND "
    EndIf
    cCond       += " SA1SUB.D_E_L_E_T_ = ' ' ORDER BY SA1SUB.A1_NOME ) AND "
    If !Empty(cSearchKey)
        cCond   += "(SA1.A1_COD LIKE '%"+cSearchKey+"%' "
        cCond   +=      " OR SA1.A1_NOME LIKE '%"+cSearchKey+"%') AND "
    EndIf
    cCond       := "%" + cCond + "%"

    BEGINSQL ALIAS cTmp
        /*--------------------------------------------------------------------------------------------------
          Query responsavel por trazer todos os Clientes possiveis que podem ser selecionados
        --------------------------------------------------------------------------------------------------*/
        SELECT
            // Client
            SA1.A1_COD, SA1.A1_LOJA ,SA1.A1_NOME, SA1.R_E_C_N_O_

        FROM %Table:SA1% SA1

        WHERE
            %exp:cCond%
            SA1.A1_FILIAL = %exp:cBranchSA1% AND 
            SA1.%NotDel%

        ORDER BY
            SA1.A1_NOME
    ENDSQL
    
    dbSelectArea(cTmp)

    oClients["hasNext"] := .F. // Propriedade para controle de paginas
    oClients["clients"] := {}  // Array para composicao dos clientes
        
    If !(cTmp)->(EoF())
        For nI := 1 to nPageSize
            If (cTmp)->(EoF())
                If nI == 1
                    oMessages["code"] 	:= "404"
                    oMessages["message"]	:= "Not Found"
                    oMessages["detailMessage"] := ""
                    lRet := .F.
                EndIf
                Exit
            Else
                oJsonTmp := &("JsonObject():New()")
                oJsonTmp["id"]:= (cTmp)->A1_COD  // ID do Cliente
                oJsonTmp["unit"]:= (cTmp)->A1_LOJA  // Nome do cliente
                oJsonTmp["name"]:= (cTmp)->A1_NOME  // Nome do cliente

                Aadd(oClients["clients"],oJsonTmp)
                (cTmp)->(dbSkip())
            EndIf
        Next nI
        If !(cTmp)->(EoF())
            oClients["hasNext"] := .T.
        Endif
    Else
        oMessages["code"] 	:= "404"
        oMessages["message"]	:= "Not Found"
        oMessages["detailMessage"] := ""
        lRet := .F.
    EndIf

    (cTmp)->(dbCloseArea())

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oClients := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Currences
    Carrega as moedas disponiveis no objeto do response
    @author Leonardo Castro
    @since 28/08/2017
    @version 12.1.17
/*/
//-------------------------------------------------------------------
Function Currencies(oCurrence,nPage,nPageSize)

    Local aCurrence  As Array
    Local cBranchCTO As Character
    Local nInitPage  As Numeric
    Local nI         As Numeric
    Local oJsonTmp   As Object

    Default nPage     := 1
    Default nPageSize := 10
    Default oCurrence := &("JsonObject():New()")

    aCurrence := { {"1","Real","R$"},;
                   {"2","Dolar","U$"},;
                   {"3","Euro","?"},;
                   {"9","Outras",""} }
    // Monta expressoes para query
    cBranchCTO  := xFilial("CTO",cFilAnt)

    oCurrence["hasNext"] := .F. // Propriedade para controle de paginas
    oCurrence["types"] := {}  // Array para composicao das Moedas
        
    For nI := 1 to Len(aCurrence)
        oJsonTmp := &("JsonObject():New()")
        oJsonTmp["id"]:= aCurrence[nI,1]
        oJsonTmp["description"]:= aCurrence[nI,2]
        oJsonTmp["symbol"]:= aCurrence[nI,3]
        Aadd(oCurrence["types"],oJsonTmp)
    Next nI

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Locations
    Carrega os clientes disponiveis no objeto do response
    @author Totvs SA
    @since 28/08/2017
    @version 12.1.17
/*/
//-------------------------------------------------------------------
Function Locations(nPage,nPageSize,lInter,cSearchKey,oDestinations)
    Local cTmp       As Character
	Local cBranchSX5 As Character
    Local lRet       As Logical
	Local nInitPage  As Numeric
	Local nI         As Numeric
	Local oJsonTmp   As Object
    Local oMessages  As Object
	Local cCond      As Character
	Local cCondPag   As Character
	
	Default oDestinations := &("JsonObject():New()")
	Default nPage      := 1
	Default nPageSize  := 10
    Default lInter    := .T.
    Default cSearchKey := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")
    
    cCond     := ""
    cCondPag  := ""
	nInitPage := ( (nPage - 1) * nPageSize ) // Define o comeco da pagina escolhida

	// Alias arquivo temporario
	cTmp := CriaTrab(,.F.)
	
	// Monta expressoes para query
	cBranchSX5  := xFilial("SX5",cFilAnt)

    cCondPag := " SX5.R_E_C_N_O_ NOT IN (SELECT TOP " + cValToChar(nInitPage) + " R_E_C_N_O_ FROM " + RetSqlName("SX5") + " SX51 "
    cCondPag += "WHERE SX51.X5_FILIAL = '" + xFilial("SX5") + "' AND "
    If lInter
        cCond := "SX5.X5_TABELA IN ('BH')  AND"
        cCondPag += "SX51.X5_TABELA    IN('BH') AND "
    Else
        cCond := "SX5.X5_TABELA IN ('12')  AND"
        cCondPag += "SX51.X5_TABELA    IN('12') AND "
    EndIf
    If !Empty(cSearchKey)
        cCond += "(SX5.X5_CHAVE LIKE '%"+cSearchKey+"%' "
        cCond += " OR SX5.X5_DESCRI LIKE '%"+cSearchKey+"%') AND "
        cCondPag += "(SX51.X5_CHAVE LIKE '%"+cSearchKey+"%' "
        cCondPag += " OR SX51.X5_DESCRI LIKE '%"+cSearchKey+"%') AND "
    EndIf
    cCondPag += "SX51.D_E_L_E_T_= ' ' ORDER BY SX51.X5_TABELA, SX51.X5_CHAVE, SX51.X5_DESCRI ) AND"

    cCond := "%" + cCond  + "%"
    cCondPag := "%" + cCondPag + "%"
	
	BEGINSQL ALIAS cTmp
		SELECT
			SX5.X5_TABELA, SX5.X5_CHAVE, SX5.X5_DESCRI
		FROM %Table:SX5% SX5
		WHERE
            %exp:cCond%
            SX5.X5_FILIAL = %exp:cBranchSX5% AND 
            %exp:cCondPag%
			SX5.%NotDel%
		ORDER BY
			SX5.X5_TABELA, SX5.X5_CHAVE, SX5.X5_DESCRI
	ENDSQL
	
	oDestinations["hasNext"] := .F. 	 // Propriedade para controle de paginas
	oDestinations["destinations"] := {}  // Array para composicao dos clientes
	
	dbSelectArea(cTmp)

	If !(cTmp)->(EoF())
		For nI := 1 to nPageSize  
			If (cTmp)->(EoF())
                If nI == 1
                    oMessages["code"] 	:= "404"
                    oMessages["message"]	:= "Not Found"
                    oMessages["detailMessage"] := ""
                    lRet := .F.
                EndIf
				Exit
			Else
				oJsonTmp := &("JsonObject():New()")
				oJsonTmp["id"]:= (cTmp)->X5_CHAVE  
				oJsonTmp["name"]:= FWNoAccent((cTmp)->X5_DESCRI)
				oJsonTmp["international"]:= AllTrim((cTmp)->X5_TABELA) == "BH" // indica se é internacional
				
				Aadd(oDestinations["destinations"],oJsonTmp)
				(cTmp)->(dbSkip())
			EndIf		  
        Next nI
        If !(cTmp)->(EoF())
            oDestinations["hasNext"] := .T.
        Endif	
    Else
        oMessages["code"] 	:= "404"
        oMessages["message"]	:= "Not Found"
        oMessages["detailMessage"] := ""
        lRet := .F.
    EndIf

    (cTmp)->(dbCloseArea())

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oDestinations := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} XpenseType
    Carrega os tipos de despesas
    @author Totvs SA
    @since 28/08/2017
    @version 12.1.17
/*/
//-------------------------------------------------------------------
Function XpenseType(nPage,nPageSize,cSearchKey,oItemsTypes)
    Local cTmp       As Character
	Local cBranchFLG As Character
	Local cIniTPage  As Character
    Local cFilter    As Character
    Local lRet       As Logical
	Local nInitPage  As Numeric
	Local nI         As Numeric
	Local oJsonTmp   As Object
    Local oMessages  As Object
	
	Default oItemsTypes := &("JsonObject():New()")
	Default nPage      := 1
	Default nPageSize  := 10
	Default cSearchKey := ""

    lRet      := .T.
    oMessages := &("JsonObject():New()")

	nInitPage := ( (nPage - 1) * nPageSize ) // Define o comeco da pagina escolhida
	aFilter   := {}
	cInitPage := ""
	
	// Alias arquivo temporario
	cTmp := CriaTrab(,.F.)	
	
	// Monta expressoes para query
	cBranchFLG  := xFilial("FLG") 
	
    cFilter := "% FLG.FLG_FILIAL = '" + xFilial("FLG") + "' "
    cIniTPage := "%FLG.R_E_C_N_O_ NOT IN (SELECT TOP " + cValToChar(nInitPage) + " FLG1.R_E_C_N_O_ FROM " + RetSqlName("FLG") + " FLG1 "
    cIniTPage += "WHERE FLG1.FLG_FILIAL = '" + cBranchFLG + "' "
    If !Empty(cSearchKey)
        cFilter   += "AND (FLG.FLG_CODIGO LIKE '%"+cSearchKey+"%' "
        cFilter   +=      " OR FLG.FLG_DESCRI LIKE '%"+cSearchKey+"%') "
        cIniTPage += "AND (FLG1.FLG_CODIGO LIKE '%"+cSearchKey+"%' "
        cIniTPage +=      " OR FLG1.FLG_DESCRI LIKE '%"+cSearchKey+"%') "
    EndIf
    cIniTPage += "AND FLG1.D_E_L_E_T_ = ' '" 
    cIniTPage += "ORDER BY FLG1.FLG_FILIAL, FLG1.FLG_CODIGO, FLG1.FLG_DESCRI) %"  
    cFilter   += " AND %"
	
	BEGINSQL ALIAS cTmp
		SELECT
			FLG.FLG_FILIAL, FLG.FLG_CODIGO, FLG.FLG_DESCRI, FLG.FLG_LIMITE, FLG.FLG_GRUPO
		FROM %Table:FLG% FLG
		WHERE
			%exp:cIniTPage% AND
            %exp:cFilter%
			FLG.%NotDel%
		ORDER BY
			FLG.FLG_FILIAL, FLG.FLG_DESCRI
	ENDSQL
	
	oItemsTypes["hasNext"] := .F. 		// Propriedade para controle de paginas
	oItemsTypes["types"] := {}  // Array para composicao dos clientes
	
	dbSelectArea(cTmp)

	If !(cTmp)->(EoF())
		For nI := 1 to nPageSize
			If (cTmp)->(EoF())
                If nI == 1
                    oMessages["code"] 	:= "404"
                    oMessages["message"]	:= "Not Found"
                    oMessages["detailMessage"] := ""
                    lRet := .F.
                EndIf
				Exit
			Else
				oJsonTmp := &("JsonObject():New()")
				oJsonTmp["id"]:= (cTmp)->FLG_CODIGO
				oJsonTmp["name"]:= (cTmp)->FLG_DESCRI
				
				Aadd(oItemsTypes["types"], oJsonTmp)
				(cTmp)->(dbSkip())
			EndIf			  
        Next nI
        If !(cTmp)->(EoF())
            oItemsTypes["hasNext"] := .T.
        Endif
    Else
        oMessages["code"] 	:= "404"
        oMessages["message"]	:= "Not Found"
        oMessages["detailMessage"] := ""
        lRet := .F.
    EndIf

    (cTmp)->(dbCloseArea())

    If !lRet
        oMessages["detailMessage"] := FWNoAccent(oMessages["detailMessage"])
        oItemsTypes := oMessages
        SetRestFault(Val(oMessages["code"]),oMessages["detailMessage"])
    EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JSONFromTo
    Carrega objeto com campos solicitados pelo usuario
    @author Igor Sousa do Nascimento
    @since 02/10/2017
    @param aFields = campos do request
    @param aDePara = Array com campos do mobile e do protheus (De/Para)
            aDePara[n][1] = campo ou objeto do request
            aDePara[n][2] = se array 
            aDePara[n][3] = conteudo a ser atribuido
            aDePara[n][4] = se objeto JSON (.T. ou .F.)
            aDePara[n][5] = se propriedade de objeto JSON (.T. ou .F.)
            aDePara[n][6] = propriedades do array (olha para posicao 3)
            obs1: Caso [n][3] for um campo, a tabela deve estar aberta
            obs2: Conteudo fora dessa estrutura devera ser tratado na funcao
/*/
//-------------------------------------------------------------------
Static Function JSONFromTo(aFields,aDePara)
    Local aJsonProp  As Array
    Local aArrayProp As Array
    Local cCampoApp  As Character
    Local cJsonProp  As Character
    Local nT         As Numeric
    Local nX         As Numeric
    Local nY         As Numeric
    Local nZ         As Numeric
    Local nTotalAdv1 As Numeric
    Local nTotalAdv2 As Numeric
    Local nTotalAdv3 As Numeric
    Local oJsonObj   As Object

    Default aFields := {}
    Default aDePara := {}

    oJsonObj := &("JsonObject():New()")

    If !Empty(aFields) .and. !Empty(aDePara)
        For nT := 1 to Len(aFields)
            If (nY := AScan(aDePara,{|x| x[1] == aFields[nT] }) ) > 0
                cCampoApp := aDePara[nY][1]
                Do Case
                    Case aDePara[nY][4]   // Se for campo de objeto
                        While aDePara[nY][1] = cCampoApp 
                            If aDePara[nY][3] <> Nil    
                                cJsonProp := '["' + StrTran(aDePara[nY][1],'.','"]["') + '"]'
                                If aDePara[nY][2]   // Trata array
                                    oJsonObj&(cJsonProp) := {}
                                    aAux := &(aDePara[nY][3])
                                    oAux := &("JsonObject():New()")  // Objeto auxiliar onde serao criadas as propriedades
                                    // Variaveis utilizadas no calculo do saldo totalizador
                                    nTotalAdv1 := 0
                                    nTotalAdv2 := 0
                                    nTotalAdv3 := 0
                                    // Monta array de adiantamentos
                                    For nX := 1 to Len(aAux)
                                        For nZ := 1 to Len(aDePara[nY][6])
                                            cArrayProp := '["' + aDePara[nY][6][nZ] + '"]'
                                            oAux&(cArrayProp):= aAux[nX,nZ]
                                            If "current" $ cArrayProp
                                                nTotalAdv1 += aAux[nX,nZ]
                                            ElseIf "dolar" $ cArrayProp
                                                nTotalAdv2 += aAux[nX,nZ]
                                            ElseIf "euro" $ cArrayProp
                                                nTotalAdv3 += aAux[nX,nZ]
                                            EndIf
                                        Next nZ
                                        Aadd(oJsonObj&(cJsonProp),oAux)
                                    Next nX
                                Else
                                    oJsonObj&(cJsonProp) := &(aDePara[nY][3])
                                EndIf
                            Else
                                cJsonProp := ""
                                aJsonProp := StrToKarr(aDePara[nY][1],".")
                                For nZ := 1 to Len(aJsonProp)
                                    cJsonProp += '["' + aJsonProp[nZ] + '"]'
                                    If ValType(oJsonObj&(cJsonProp)) == "U"  // Cria objeto dentro do objeto
                                        oJsonObj&(cJsonProp) := &("JsonObject():New()")   // Cria objeto
                                    EndIf
                                Next nZ
                                ASize(aJsonProp,0)
                            EndIf
                            nY++    // Percorre para proxima propriedade
                        EndDo
                    Case aDePara[nY][5]   // Se for propriedade de objeto
                        cJsonProp := ""
                        aJsonProp := StrToKarr(aDePara[nY][1],".")
                        For nZ := 1 to Len(aJsonProp)
                            cJsonProp += '["' + aJsonProp[nZ] + '"]'
                            If nZ < Len(aJsonProp)     // Ultima propriedade nao e objeto
                                If ValType(oJsonObj&(cJsonProp)) == "U"  // Cria objeto dentro do objeto
                                    oJsonObj&(cJsonProp) := &("JsonObject():New()")   // Cria objeto
                                EndIf
                            EndIf
                        Next nZ
                        oJsonObj&(cJsonProp) := &(aDePara[nY][3])   // Grava propriedade
                        cJsonProp := ""
                        ASize(aJsonProp,0)
                    Case aDePara[nY][2]     // Se array
                        cJsonProp := ""
                        cArrayProp:= ""
                        aJsonProp := StrToKarr(aDePara[nY][1],".")
                        For nZ := 1 to Len(aJsonProp)
                            cJsonProp += '["' + aJsonProp[nZ] + '"]'
                            If ValType(oJsonObj&(cJsonProp)) == "U" .and. nZ < Len(aJsonProp)  // Cria objeto dentro do objeto
                                oJsonObj&(cJsonProp) := &("JsonObject():New()")   // Cria objeto
                            EndIf
                        Next nZ
                        oJsonObj&(cJsonProp) := {}
                        aAux := &(aDePara[nY][3])
                        oAux := &("JsonObject():New()")  // Objeto auxiliar onde serao criadas as propriedades
                        // Variaveis utilizadas no calculo do saldo totalizador
                        nTotalAdv1 := 0
                        nTotalAdv2 := 0
                        nTotalAdv3 := 0
                        // Monta array de adiantamentos
                        For nX := 1 to Len(aAux)
                            For nZ := 1 to Len(aDePara[nY][6])
                                cArrayProp := '["' + aDePara[nY][6][nZ] + '"]'
                                oAux&(cArrayProp):= aAux[nX,nZ]
                                If "current" $ cArrayProp
                                    nTotalAdv1 += aAux[nX,nZ]
                                ElseIf "dolar" $ cArrayProp
                                    nTotalAdv2 += aAux[nX,nZ]
                                ElseIf "euro" $ cArrayProp
                                    nTotalAdv3 += aAux[nX,nZ]
                                EndIf
                            Next nZ
                            Aadd(oJsonObj&(cJsonProp),oAux)
                        Next nX
                    Otherwise
                        oJsonObj[cCampoApp] := &(aDePara[nY][3])
                EndCase
            EndIf
        Next nT
    EndIf

Return oJsonObj


#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#include 'MATA020.ch'

#DEFINE SOURCEFATHER "MATA020"

/*/{Protheus.doc} MATA020BRA
Cadastro de fornecedor localizado para BRASIL.

O fonte contém browse, menu, model e view propria, todos herdados do MATA020. 
Qualquer regra que se aplique somente para a BRASIL deve ser definida aqui.

As validações e integrações realizadas após/durante a gravação estão definidas nos eventos do modelo, 
na classe MATA020EVBRA.

@type function
 
@author Juliane Venteu
@since 02/02/2017
@version P12.1.17
 
/*/
Function MATA020MBRA()
Local oBrowse := BrowseDef()
	
	oBrowse:Activate()
	
	//Limpa a tecla de atalho do F12
	A020F12End()
	
Return

Static Function BrowseDef()
Local oBrowse := FwLoadBrw("MATA020")
Return oBrowse

Static Function ModelDef()
Local oModel := FWLoadModel("MATA020")
Local oEvent := MATA020EVBRA():New()
Local oEventGFE
	
	oModel:InstallEvent("BRASIL",,oEvent)
	
	If SuperGetMV("MV_INTGFE",.F.,.F.) .And. SuperGetMV("MV_INTGFE2",.F.,"2") $ "1"
		oEventGFE := MATA020EVGFE():New()
		oModel:InstallEvent("GFE",,oEventGFE)
	EndIf
	
Return oModel

Static Function ViewDef()
Local oView		:= FWLoadView("MATA020")
	
	If TableInDic("FKJ")
		oView:addUserButton(STR0077, 'CONTAINER', {|| FINA993(2) } ) //"CPFs IR Progr."
	EndIf
	
	// BUSCA SICAF NO INCLUIR FORNECEDOR
	If nModulo == 87
		oView:AddUserButton(OemToAnsi(STR0072),OemToAnsi(STR0003), {|| lSicaf := A020BSCSCF( M->A2_CGC )},/*cToolTip*/,/*nShortCut*/,{MODEL_OPERATION_INSERT} ) // "Integração SICAF"		
	EndIf
	
Return oView

Static Function MenuDef()
Local aRotina := FWLoadMenuDef("MATA020")
	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} A020BSCSCF()
Rotina que realiza consulta às habilitações do fornecedor no site do SICAF
@author Rogerio Melonio
@since 09/06/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
//RETIRAR STATIC
Static Function A020BSCSCF(cCGC)
Local cUrl1		:= "http://compras.dados.gov.br/fornecedores/v1/fornecedores.xml"
Local cUrl2		:= ""
Local cGetPar		:= ""
Local nTimeOut	:= 120 //Segundos
Local aHeaderStr	:= {}
Local cHeaderRet	:= ""
Local cResponse	:= ""
Local cAviso   	:= ""
Local cErro     	:= ""
Local lRet 		:= .T. 
Local lSicaf 		:= .F. 
Local lBasica    	:= .F.
Local lDetalhada 	:= .F.
Local cMun
Local nPos
Local nX
Local cCPFCNPJ	:= ""
Local cLoja   	:= ""
Local cRazao 	 	:= ""
Local cNome 	 	:= ""
Local cFantasia  	:= ""
Local cLogradouro	:= ""
Local cBairro	 	:= ""
Local cMunicipio 	:= ""
Local cUF  		:= ""
Local cCep       	:= ""

Local nTamA2Nome		:= TamSX3("A2_NOME")[1]
Local nTamA2Reduz		:= TamSX3("A2_NREDUZ")[1]
Local nTamA2Ender		:= TamSX3("A2_END")[1]
Local nTamA2Bairro	:= TamSX3("A2_BAIRRO")[1]
Local nTamA2Mun		:= TamSX3("A2_MUN")[1]

Default cCGC := &(ReadVar())
cCPFCNPJ := AllTrim(cCGC)

If Len(cCPFCNPJ) = 14
	cGetPar	:= "cnpj=" + cCPFCNPJ
	cUrl2 	:= "http://compras.dados.gov.br/fornecedores/doc/fornecedor_pj/" + cCPFCNPJ + ".xml"
Else
	Alert("Consulta disponível apenas para Pessoa Jurídica")
	lRet := .F. 
Endif           

If lRet
	aAdd(aHeaderStr,"Content-Type: application/x-www-form-urlencoded")

	//--> realiza consulta basica
	cResponse := HTTPGet( cUrl1, cGetPar, nTimeOut, aHeaderStr, @cHeaderRet )
	nErro1 := HTTPGetStatus(cErro)
	
	// se ocorreu erro no get do site do SICAF exibe erro
	If nErro1 <> 200
		cMsg := "Problemas consultando dados básicos do fornecedor" + CRLF + CRLF + cErro 
		Alert(cMsg)
	Else
		oResponse1 := XmlParser(cResponse,"_",@cAviso,@cErro)
		//--> oEmbedded existe somente para a URL http://compras.dados.gov.br/fornecedores/v1/fornecedores.xml 
		oEmbedded := XmlGetchild( oResponse1:_RESOURCE , XmlChildCount( oResponse1:_RESOURCE ))

		//--> se estrutura do oEmbedded está correta, extrai campos 
		If Valtype(oEmbedded) == "O"
			oResource :=  XmlChildEx ( oEmbedded, "_RESOURCE" )

			//--> se estrutura do oResource está correta, extrai campos 
			If Valtype(oResource) == "O"
				oNome := XmlChildEx ( oResource, "_NOME" )
				//Tipo=Object -> Tamanho=3
				cNome := Upper(oNome:TEXT)
		
				oAtivo := XmlChildEx ( oResource, "_ATIVO" )
				//Tipo=Object -> Tamanho=3
				cAtivo := Alltrim(Upper(oAtivo:TEXT)) // "true"
				lAtivo := cAtivo == "TRUE"
				
				oEstado := XmlChildEx ( oResource, "_UF" )
				//Tipo=Object -> Tamanho=3
				cUF := AllTrim(Upper(oEstado:TEXT)) // "SP"
		
				oRecadastro := XmlChildEx ( oResource, "_RECADASTRADO" ) 
				// Tipo=Object -> Tamanho=3
				cRecadastro := AllTrim(Upper(oRecadastro:TEXT)) // "false"
				lRecadastro := cRecadastro == "TRUE"
				
				M->A2_NOME 	:= Padr(cNome,nTamA2Nome)
				M->A2_NREDUZ	:= Padr(cNome,nTamA2Reduz)
				M->A2_EST		:= cUF
				M->A2_TIPO		:= Iif(Len(cCPFCNPJ)=11,"F",Iif(Len(cCPFCNPJ)=14,"J","X")) 

				lBasica := .T.
			Else
				Alert("Fornecedor não encontrado na consulta básica")
			Endif
		Endif 
	Endif

	//--> realiza consulta detalhada
	cErro     := ""
	cResponse := HTTPGet( cUrl2 , "" , nTimeOut, aHeaderStr, @cHeaderRet )
	nErro2 := HTTPGetStatus(cErro)

	If nErro2 <> 200
		cMsg := "Problemas consultando dados detalhados do fornecedor" + CRLF + CRLF + cErro 
		Alert(cMsg)
	Else
		oResponse2 := XmlParser(cResponse,"_",@cAviso,@cErro)
	
		If Valtype(oResponse2) == "O"
			oResource :=  XmlChildEx ( oResponse2, "_RESOURCE" ) 
			//Tipo=Object -> Tamanho=15
	
			oRazao := XmlChildEx ( oResource, "_RAZAO_SOCIAL" )
			If ValType(oRazao) == "O"
				cRazao := AllTrim(Upper(oRazao:TEXT)) 
			Endif

			oNome := XmlChildEx ( oResource, "_NOME" )
			If ValType(oNome) == "O" 
				cNome := AllTrim(Upper(oNome:TEXT)) 
			Endif
		
			oFantasia := XmlChildEx ( oResource, "_NOME_FANTASIA" )
			If ValType(oFantasia) == "O"
				cFantasia := Upper(oFantasia:TEXT)
			Endif
			
			oLogradouro := XmlChildEx ( oResource, "_LOGRADOURO" )
			If ValType(oLogradouro) == "O"
				cLogradouro := Upper(oLogradouro:TEXT)
			Endif
		
			oBairro := XmlChildEx ( oResource, "_BAIRRO" )
			If ValType(oBairro) == "O"
				cBairro := Upper(oBairro:TEXT)
			Endif
		
			oCEP := XmlChildEx ( oResource, "_CEP" )
			If ValType(oCEP) == "O"
				cCEP := StrTran(oCEP:TEXT,"-","")
			Endif
			
			oAtivo := XmlChildEx ( oResource, "_ATIVO" )
			cAtivo := Alltrim(Upper(oAtivo:TEXT)) // "true"
			lAtivo := cAtivo == "TRUE"
					
			oRecadastro := XmlChildEx ( oResource, "_RECADASTRADO" ) 
			cRecadastro := AllTrim(Upper(oRecadastro:TEXT)) // "false"
			lRecadastro := cRecadastro == "TRUE" 
									
			If Empty(cMunicipio)
				oLinks :=  XmlChildEx ( oResource, "__LINKS" )
				oLink := XmlGetChild( oLinks , XmlChildCount( oLinks ) )
				
				If ValType(oLink) ==  "A"
					For nX := 1 To Len(oLink)
						If "MUNICIPIO" $ Upper(oLink[nX]:_TITLE:TEXT)
							cMun := Upper(oLink[nX]:_TITLE:TEXT)
							nPos := At( ":" , cMun )
							cMunicipio := AllTrim(Substr(cMun,nPos+1))
							cMunicipio := Padr(cMunicipio,nTamA2Mun)
							Exit
						Endif
					Next
				Endif
			Endif 
			
					
			// Quando é pessoa fisica, é retornado o nome e não a razão social
			cRazao := Iif(Empty(cNome),cRazao, cNome )
		
			// caso o nome fantasia venha vazio, assume a razao social
			cFantasia := Iif( Empty(cFantasia), Left(cRazao,nTamA2Reduz), cFantasia )
			
			//cUF := Iif( Empty(cUF), aCNPJs[nW][03], cUF )
		
			M->A2_NOME 		:= Padr(cRazao		,nTamA2Nome	)
			M->A2_NREDUZ		:= Padr(cFantasia		,nTamA2Reduz	)
			M->A2_END			:= Padr(cLogradouro	,nTamA2Ender	)
			M->A2_BAIRRO		:= Padr(cBairro		,nTamA2Bairro	)
			M->A2_CEP			:= cCep
			M->A2_MUN			:= cMunicipio
			M->A2_TIPO			:= Iif(Len(cCPFCNPJ)=11,"F",Iif(Len(cCPFCNPJ)=14,"J","X")) 
	
			lDetalhada := .T.
		Else
			Alert("Fornecedor não encontrado na consulta detalhada")
		Endif
	Endif
Endif 

lSicaf := ( lBasica .Or. lDetalhada ) 

Return lSicaf
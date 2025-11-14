#Include 'Protheus.ch'
#INCLUDE "STPOS.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STIINCCUSTOMER.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} STIIncCustomer
Chama a tela de cadastro de clientes

@param
@author  Varejo
@version P11.8
@since   17/07/2013
@return  lRet			Retorno se executou corretamente a funcao
@obs
@sample
/*/
//-------------------------------------------------------------------

Function STIIncCustomer()

STFCleanInterfaceMessage()
STIExchangePanel({|| STIPanIncCustomer() })

Return

//-------------------------------------------------------------------
/*{Protheus.doc} STIPanIncCustomer
Cria o painel de cadastro de clientes

@param
@author  Varejo
@version P11.8
@since   23/07/2012
@return  lRet			Retorno se executou corretamente a funcao
@obs
@sample
/*/
//-------------------------------------------------------------------

Static Function STIPanIncCustomer()
Local oPanelMVC		:= STIGetDlg()		//Painel principal do dialog
Local oMainPanel 	:= TPanel():New(00,00,"",oPanelMVC,,,,,,oPanelMVC:nWidth/2,(oPanelMVC:nHeight)/2) //Painel Cadastro de Cliente

Local nLargGets		:= 90

Local oCab			:= Nil

Local oLblCodCLiente:= Nil
Local oCodCliente	:= Nil
Local cCodCliente 	:= CriaVar("A1_COD", .F.)				//Alteracao do conteudo do get

Local oLblLojCLiente:= Nil
Local oLojCliente	:= Nil
Local cLojCliente	:= CriaVar("A1_LOJA")

Local oLblNome		:= Nil
Local oNome			:= Nil
Local cNome 		:= CriaVar("A1_NOME")				//Alteracao do conteudo do get

Local oLblNFantasia	:= Nil
Local oNFantasia	:= Nil
Local cNFantasia 	:= CriaVar("A1_NREDUZ")				//Alteracao do conteudo do get

Local oLblEndereco	:= Nil
Local oEndereco		:= Nil
Local cEndereco 	:= CriaVar("A1_END")				//Alteracao do conteudo do get

Local oLblTpCli		:= Nil
Local oTpCliente	:= Nil
Local cTpCLiente 	:= CriaVar("A1_TIPO")				//Alteracao do conteudo do get
Local aItCliente    := StrTokArr( AllTrim( GetSx3Cache("A1_TIPO","X3_CBOX") ),';') // Itens do Combo Tipo Cliente

Local oLblEstado	:= Nil
Local oEstado		:= Nil
Local cEstado 		:= CriaVar("A1_EST")				//Alteracao do conteudo do get
Local aItEstado     := STDUF()							// Itens do Combo Estado

Local oLblMunicipio	:= Nil
Local oMunicipio	:= Nil
Local cMunicipio 	:= CriaVar("A1_MUN")				//Alteracao do conteudo do get

Local oLblTpPessoa	:= Nil
Local oTpPessoa		:= Nil
Local cTpPessoa 	:= CriaVar("A1_PESSOA")				//Alteracao do conteudo do get
Local aItPessoa     := StrTokArr( AllTrim( GetSx3Cache("A1_PESSOA","X3_CBOX") ),';')   // Itens do Combo Pessoa 

Local oLblCGC		:= Nil
Local oCGC			:= Nil
Local cCGC			:= CriaVar("A1_CGC")				//Alteracao do conteudo do get

Local oDDD			:= Nil
Local cDDD			:= CriaVar("A1_DDD")				//Alteracao do conteudo do get
Local oLblTel		:= Nil
Local oTelefone		:= Nil
Local cTelefone		:= CriaVar("A1_TEL")				//Alteracao do conteudo do get

Local oLblEmail		:= Nil
Local oEmail		:= Nil
Local cEmail		:= CriaVar("A1_EMAIL")				//Alteracao do conteudo do get

Local oBtnConfirm	:= Nil
Local oBtnCancel	:= Nil

Local nVertCab		:= oPanelMVC:nHeight/81.3		// Posicao vertical do cabecalho
Local nVertLbl1		:= oPanelMVC:nHeight/23.228		// Posicao vertical dos label da linha 1
Local nVertLbl2		:= oPanelMVC:nHeight/9.0333		// Posicao vertical dos label da linha 2
Local nVertLbl3		:= oPanelMVC:nHeight/5.6068		// Posicao vertical dos label da linha 3
Local nVertLbl4		:= oPanelMVC:nHeight/4.065		// Posicao vertical dos label da linha 4
Local nVertLbl5		:= oPanelMVC:nHeight/3.18823	// Posicao vertical dos label da linha 5
Local nVertLbl6		:= oPanelMVC:nHeight/2.68120	// Posicao vertical dos label da linha 6

Local nVertGet1		:= oPanelMVC:nHeight/14.781		// Posicao vertical dos get da linha 1
Local nVertGet2		:= oPanelMVC:nHeight/7.3909		// Posicao vertical dos get da linha 2
Local nVertGet3		:= oPanelMVC:nHeight/4.92727	// Posicao vertical dos get da linha 3
Local nVertGet4		:= oPanelMVC:nHeight/3.69545	// Posicao vertical dos get da linha 4
Local nVertGet5		:= oPanelMVC:nHeight/2.95636	// Posicao vertical dos get da linha 5
Local nVertGet6		:= oPanelMVC:nHeight/2.55		// Posicao vertical dos get da linha 6

Local oFontCod		:= TFont():New('Arial',,-16,.T.)

Local lAutoGenCod	:= .T. // Geracao automatica de codigo // TO DO: Colocar parametro pra atribuir valor a esta variavel

oCab	:= TSay():New(nVertCab,POSHOR_1,{||STR0001},oMainPanel,,,,,,.T.,,,,) //"Cadastro de Clientes"
oCab:SetCSS( POSCSS (GetClassName(oCab), CSS_BREADCUMB )) 

oLblCodCLiente:= TSay():New(nVertLbl1,POSHOR_1,{||STR0002},oMainPanel,,,,,,.T.,,,,)  //"Código do Cliente"
oLblCodCLiente:SetCSS( POSCSS (GetClassName(oLblCodCLiente), CSS_LABEL_FOCAL )) 

@ nVertGet1,POSHOR_1 MSGET oCodCliente VAR cCodCliente SIZE nLargGets,ALTURAGET VALID IIF(Empty(cLojCliente),.T.,STDExistChav("SA1",cCodCliente+cLojCliente,,STR0003)) PICTURE "@!" When {||!lAutoGenCod} FONT oFontCod OF oMainPanel PIXEL  //"Já existe cliente cadastrado com o mesmo código e loja, favor alterar."
oCodCliente:SetCSS( POSCSS(CSS_GET_FOCAL) )

oLblLojCLiente:= TSay():New(nVertLbl1,POSHOR_2,{||STR0004},oMainPanel,,,,,,.T.,,,,)  //"Loja do Cliente"
oLblLojCLiente:SetCSS( POSCSS (GetClassName(oLblLojCLiente), CSS_LABEL_FOCAL )) 

@ nVertGet1,POSHOR_2 MSGET oLojCliente VAR cLojCliente SIZE nLargGets,ALTURAGET VALID IIF(GetNewPar("MV_RMCLASS",.F.),.T.,STDExistChav("SA1",cCodCliente+cLojCliente,,STR0003)) PICTURE "@!" OF oMainPanel PIXEL  //"Já existe cliente cadastrado com o mesmo código e loja, favor alterar."
oLojCliente:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oLblNome:= TSay():New(nVertLbl2,POSHOR_1,{||STR0005},oMainPanel,,,,,,.T.,,,,)  // "Nome"
oLblNome:SetCSS( POSCSS (GetClassName(oLblNome), CSS_LABEL_FOCAL )) 

@ nVertGet2,POSHOR_1 MSGET oNome  VAR cNome  SIZE nLargGets,ALTURAGET PICTURE "@!" OF oMainPanel PIXEL
oNome:SetCSS( POSCSS(CSS_GET_FOCAL) )

oLblNFantasia:= TSay():New(nVertLbl2,POSHOR_2,{||STR0006},oMainPanel,,,,,,.T.,,,,) //"Nome Fantasia"
oLblNFantasia:SetCSS( POSCSS (GetClassName(oLblNFantasia), CSS_LABEL_FOCAL )) 

@ nVertGet2,POSHOR_2 MSGET oNFantasia  VAR cNFantasia  SIZE nLargGets,ALTURAGET PICTURE "@!" OF oMainPanel PIXEL
oNFantasia:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oLblTpPessoa:= TSay():New(nVertLbl3,POSHOR_1,{||STR0007},oMainPanel,,,,,,.T.,,,,)   //"Tipo Pessoa"
oLblTpPessoa:SetCSS( POSCSS (GetClassName(oLblTpPessoa), CSS_LABEL_FOCAL )) 

oTpPessoa := TComboBox():Create(oMainPanel, {|u| if( Pcount( )>0, cTpPessoa := u, cTpPessoa) }, nVertGet3, POSHOR_1, aItPessoa, nLargGets, ALTURAGET,,,,,,.T.,,,,,,,,,cTpPessoa) 
oTpPessoa:SetCSS( POSCSS (GetClassName(oTpPessoa), CSS_COMBOBOX )) 

oLblTpCli:= TSay():New(nVertLbl3,POSHOR_2,{||STR0008},oMainPanel,,,,,,.T.,,,,)  //"Tipo do Cliente"
oLblTpCli:SetCSS( POSCSS (GetClassName(oLblTpCli), CSS_LABEL_FOCAL )) 

oTpCliente := TComboBox():Create(oMainPanel, {|u| if( Pcount( )>0, cTpCliente := u, cTpCliente) }, nVertGet3, POSHOR_2, aItCliente, nLargGets, ALTURAGET,,,,,,.T.,,,,,,,,,cTpCliente) 
oTpCliente:SetCSS( POSCSS (GetClassName(oTpCliente), CSS_COMBOBOX )) 

oLblCGC:= TSay():New(nVertLbl4,POSHOR_1,{||STR0009},oMainPanel,,,,,,.T.,,,,)  //"CPF/CNPJ"
oLblCGC:SetCSS( POSCSS (GetClassName(oLblCGC), CSS_LABEL_FOCAL )) 

@ nVertGet4,POSHOR_1 MSGET oCGC VAR cCGC SIZE nLargGets,ALTURAGET VALID Empty(cCGC) .Or.;
 	IIF( SubStr(cTpCliente,1,1) == "X", .T., STICGCVld(cCGC,SubStr(cTpPessoa,1,1),@cCodCliente,oLojCliente,lAutoGenCod,@cLojCliente));
 	PICTURE "@R 99999999999999" OF oMainPanel PIXEL
oCGC:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oLblEndereco:= TSay():New(nVertLbl4,POSHOR_2,{||STR0010},oMainPanel,,,,,,.T.,,,,)  //"Endereço"
oLblEndereco:SetCSS( POSCSS (GetClassName(oLblEndereco), CSS_LABEL_FOCAL )) 

@ nVertGet4,POSHOR_2 MSGET oEndereco VAR cEndereco SIZE nLargGets,ALTURAGET PICTURE "@!" OF oMainPanel PIXEL
oEndereco:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oLblEstado:= TSay():New(nVertLbl5,POSHOR_1,{||STR0011},oMainPanel,,,,,,.T.,,,,)  //"Estado"
oLblEstado:SetCSS( POSCSS (GetClassName(oLblEstado), CSS_LABEL_FOCAL ))

oEstado := TComboBox():Create(oMainPanel, {|u| if( Pcount( )>0, cEstado := u, cEstado) }, nVertGet5, POSHOR_1, aItEstado, nLargGets, ALTURAGET,,,,,,.T.,,,,,,,,,cEstado) 
oEstado:SetCSS( POSCSS (GetClassName(oEstado), CSS_COMBOBOX ))

oLblMunicipio:= TSay():New(nVertLbl5,POSHOR_2,{||STR0012},oMainPanel,,,,,,.T.,,,,)  //"Município"
oLblMunicipio:SetCSS( POSCSS (GetClassName(oLblMunicipio), CSS_LABEL_FOCAL )) 

@ nVertGet5,POSHOR_2 MSGET oMunicipio  VAR cMunicipio  SIZE nLargGets,ALTURAGET PICTURE "@!" OF oMainPanel PIXEL
oMunicipio:SetCSS( POSCSS(CSS_GET_FOCAL) )

oLblTel := TSay():New(nVertLbl6,POSHOR_1,{||STR0033},oMainPanel,,,,,,.T.,,,,)  //"(DDD) + Telefone"
oLblTel:SetCSS( POSCSS (GetClassName(oLblTel), CSS_LABEL_FOCAL ))

@ nVertGet6,POSHOR_1 MSGET oTelefone  VAR cTelefone  SIZE nLargGets,ALTURAGET PICTURE "(999) 9999999999" OF oMainPanel PIXEL
oTelefone:SetCSS( POSCSS(CSS_GET_FOCAL) )

oLblEmail:= TSay():New(nVertLbl6,POSHOR_2,{||STR0034},oMainPanel,,,,,,.T.,,,,)  //"E-mail"
oLblEmail:SetCSS( POSCSS (GetClassName(oLblEmail), CSS_LABEL_FOCAL )) 

@ nVertGet6,POSHOR_2 MSGET oEmail VAR cEmail SIZE nLargGets,ALTURAGET OF oMainPanel PIXEL
oEmail:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oBtnConfirm	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL,STR0013,oMainPanel,; //"Cadastrar Cliente"
							{ || STIConfCustomer(	cCodCliente,cLojCliente,cNome,cNFantasia,;
													SubStr(cTpPessoa,1,1),cCGC,SubStr(cTpCliente,1,1),cEndereco,SubStr(cEstado,1,2),;
													cMunicipio,lAutoGenCod,,,,,;
													{"A1_FILIAL","A1_COD","A1_LOJA","A1_NOME","A1_NREDUZ","A1_END","A1_TIPO","A1_EST","A1_MUN","A1_PESSOA","A1_CGC","A1_DDD","A1_TEL","A1_EMAIL"},;
													{{xFilial("SA1"),cCodCliente,cLojCliente,cNome,cNFantasia,cEndereco,SubStr(cTpCliente,1,1),SubStr(cEstado,1,2),cMunicipio,;
														SubStr(cTpPessoa,1,1),cCGC,SubStr(cTelefone,At("(",cTelefone)+1,3),SubStr(cTelefone,At(")",cTelefone)+1),cEmail}})},; 
							LARGBTN,ALTURABTN,,,,.T.)

oBtnCancel := TButton():New(POSVERT_BTNFOCAL,POSHOR_1,STR0014,oMainPanel,{ || STIRegItemInterface() }, ; //"Cancelar"
							LARGBTN,ALTURABTN,,,,.T.)

oBtnConfirm:SetCSS(POSCSS( CSS_BTN_FOCAL ))							
oBtnCancel:SetCSS(POSCSS( CSS_BTN_ATIVO ))

If lAutoGenCod
	oLojCliente:SetFocus()
Else
	oCodCliente:SetFocus()
EndIf

Return oMainPanel

//-------------------------------------------------------------------
/*{Protheus.doc} STICGCVld
Realiza a confirmacao da inclusao do cliente

@param
@author  Varejo
@version P11.8
@since   18/07/2013
@return  
/*/
//-------------------------------------------------------------------
Static Function STICGCVld( cCGC,cTpPessoa,cCodCliente,oLojCliente,lAutoGenCod,cLojCliente )
Local lRet := .F.

IF STBCGCDigVerificador(cCGC)

	lRet := .T.
	
	If lAutoGenCod
		STICodeGenerator(cCGC,cTpPessoa,@cCodCliente,oLojCliente,@cLojCliente)
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} STIConfCustomer
Realiza a confirmacao da inclusao do cliente

@param	 lOpenRegItem para exibir ou não a tela de registro de item após a ação
@param	 lValidFields valida campos
@param	 cSitua - Situa para gravacao do cliente
@author  Varejo
@version P11.8
@since   18/07/2013
@return  
/*/
//-------------------------------------------------------------------
Function STIConfCustomer(	cCodCliente		,cLojCliente	,cNome			,cNFantasia		,;
							cTpPessoa	  	,cCGC			,cTpCliente		,cEndereco		,;
							cEstado    		,cMunicipio		,lAutoGenCod	,lOpenRegItem	,;
							cBairro    		,cDDD			,cTel			,aCampos		,;
							aDados			, lValidFields , cSitua )
Local aParam 	:= {}
Local uResult	:= Nil
Local lRet		:= .T.
Local aSA1		:= {}
Local lSendCli	:= .F.                                 
Local nSendOn	:= SuperGetMV("MV_LJSENDO",,0) //Retorno como sera a integracao do cliente - 0 - via job - 1 online - 2 startjob
Local nI		:= 1
Local IncErro	:= .F.
Local lTabAI0		:= .F.							//Busca campos da tabela AI0
Local aCamposAI0	:= {}	
Local nX 			:= 0  //contador de campos
Local lA1_FILIAL	:= .F. //Existe campo Filial?
Local lEstadEstr := cEstado == "EX"     // Estado estrangeiro
Local lTpCliEstr := cTpCliente == "X"   // Tipo Cliente Estrangeiro
Local lCGC       := Empty(cCGC)         // CPF/CNPJ nao informado

Default lOpenRegItem	:= .T. //define se após executar a rotina irá mudar para o registro de item
Default cBairro			:= ""
Default cDDD			:= ""	
Default cTel			:= ""
Default aCampos			:= {}
Default aDados			:= {}
Default lValidFields		:= .T. //Valida campos
Default cSitua			:= "00"

lRet := STDExistChav("SA1",cCodCliente+cLojCliente,,STR0003)  //"Já existe cliente cadastrado com o mesmo código e loja, favor alterar."

For nX := 1 to Len(aCampos)
	If !lA1_FILIAL
		lA1_FILIAL := aCampos[nX] == "A1_FILIAL"
	EndIf
	If nX <= Len(aCampos) .AND. "AI0_" $ aCampos[nX]
		aAdd(aCamposAI0, { aCampos[nX], aDados[1][nX] } )
		aDel(aCampos, nX)
		aSize(aCampos, len(aCampos) - 1)
		aDel(aDados[1], nX)
		aSize(aDados[1], len(aDados[1]) - 1)
	EndIf
Next

lTabAI0 :=  Len(aCamposAI0) > 0


If lRet .AND. lValidFields 	
	lRet := STIChkFields(cCodCliente,cLojCliente,cNome		,cNFantasia	,;
						 cTpPessoa	,cCGC		,cTpCliente	,cEndereco	,;
						 cEstado	,cMunicipio	,lAutoGenCod)
EndIf

If lRet .AND. lValidFields .AND. ( !lEstadEstr .OR. !lTpCliEstr )						
	lRet := STBVldCGC(cCodCliente,cLojCliente,cTpPessoa, cCGC)
	If !lRet
		Conout(STR0031) //"CPF do cliente a ser cadastrado é inválido. "
	EndIf 	
EndIf			

If lRet
	If Len(aCampos) > 0 .AND. Len(aDados) > 0 
		If !lA1_FILIAL
			aAdd(aSA1, {"A1_FILIAL"	,xFilial("SA1"), Nil	})
		EndIf
		For nI := 1 To Len(aCampos)
			aAdd(aSA1, {aCampos[nI]	,aDados[1][nI], Nil	})
		Next nI	
		
	Else
		Aadd(aSA1,{"A1_FILIAL"	, xFilial("SA1"), Nil })
		Aadd(aSA1,{"A1_COD"		, cCodCliente	, Nil })
		Aadd(aSA1,{"A1_LOJA"	, cLojCliente	, Nil })
		Aadd(aSA1,{"A1_NOME"	, cNome			, Nil })
		Aadd(aSA1,{"A1_NREDUZ" 	, cNFantasia	, Nil })
		Aadd(aSA1,{"A1_CGC" 	, cCGC			, Nil })
		Aadd(aSA1,{"A1_END"  	, cEndereco		, Nil })
		Aadd(aSA1,{"A1_EST"  	, cEstado		, Nil })
		Aadd(aSA1,{"A1_MUN"  	, cMunicipio	, Nil })
		Aadd(aSA1,{"A1_TIPO"  	, cTpCliente	, Nil })   
		Aadd(aSA1,{"A1_PESSOA"	, cTpPessoa		, Nil })
		Aadd(aSA1,{"A1_BAIRRO"	, cBairro		, Nil })
		Aadd(aSA1,{"A1_DDD"  	, cDDD			, Nil })
		Aadd(aSA1,{"A1_TEL"  	, cTel			, Nil })
	EndIf   

	Aadd(aSA1,{"A1_SITUA", cSitua , Nil }) // Grava o A1_SITUA local 
	
	//Foi removido tratamento de execAuto, pois não ha a necessidade de se chamar a rotina
	//pois são gravados campos basicos para o cliente ser utilizado no PDV.
	//Alem disso, para a versão 12 foram incluidas funções que utilizam comandos SQL, que nao são executados no PDV (em DBF). 
	Conout("Gravando cliente...")
	If SA1->(RecLock("SA1",.T.))
		For nI := 1 To Len(aSA1)
			SA1->&(aSA1[nI,1]) := aSA1[nI,2]
		Next
		SA1->(MSUnlock())
	Else
		IncErro := .T.
	EndIf 
	
	
	If lTabAI0 
		AI0->(DbSetOrder(1)) //AI0_FILIAL + AI0_CODCLI + AI0_LOJA
		If !AI0->(DbSeek(xFilial("AI0")+ SA1->A1_COD+SA1->A1_LOJA))
			SA1->(RecLock("AI0",.T.))
			AI0->AI0_FILIAL := xFilial("AI0")
			AI0->AI0_CODCLI := cCodCliente
			AI0->AI0_LOJA 	:= cLojCliente
			For nI := 1 To Len(aCamposAI0)
				AI0->&(aCamposAI0[nI,1]) := aCamposAI0[nI,2]
			Next			
			AI0->(MSUnlock())
		EndIf
	EndIf
	Conout("Fim da gravacao do cliente")

	If IncErro
		STFMessage(ProcName(),"STOP",STR0016)  //"Houve erro na gravação do cliente."
		STFShowMessage(ProcName())
		Conout(STR0016) //"Houve erro na gravação do cliente."
		lRet := .F.
	Else
		STFMessage(ProcName(),"STOP",STR0017)  //"O cliente foi incluido com sucesso."
		STFShowMessage(ProcName())
		Conout(STR0017 + " Recno:" +  AllTrim(Str(SA1->(RecNo())))) //"O cliente foi incluido com sucesso."
	EndIf
Else
    Conout(STR0035 + " Recno:" +  AllTrim(Str(SA1->(RecNo())))) //"O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
    LjGrvLog(STR0001 + " STIConfCustomer",cCodCliente+cLojCliente,STR0035) // STR0001 -> "Cadastro de Clientes" || STR0035 -> "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."	
EndIf

//Transmite o cliente para retaguarda  - gorgulho
If lRet .AND. nSendOn == 1            
	MsgRun(STR0032,'Aguarde...',{||STDSendCli(aSA1,@lSendCli)}) //"Transmitindo cliente"
ElseIf lRet .AND. nSendOn == 2
	StartJob("STDSendCli", GetEnvServer(), .F., aSA1,@lSendCli,.T.,cEmpAnt,cFilAnt)
EndIf
 
If lRet .AND. !lSendCli .AND. cSitua == "00"
	
	DbSelectArea("SA1")
	SA1->(DbSetOrder())
	If DbSeek(xFilial("SA1")+cCodCliente+cLojCliente)
	
		STFSLICreate(     Nil   , "UP"            , "UP"      , "NOVO"         , ;
                            Nil   , Nil             , Nil       , Nil             , ;
                           "SA1"  , SA1->(RecNo()), Nil       )
		
	
	Else
	
		Conout(STR0030 + cCodCliente+cLojCliente )         //"Não achou"
	
	EndIf
EndIf

If lRet .AND. lOpenRegItem
	STIRegItemInterface()
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} STIChkFields
Verifica se os campos obrigatorios foram preenchidos e informa o usuario caso nao tenha sido.

@param
@author  Varejo
@version P11.8
@since   18/07/2013
@return  lRet - Retorna True se todos os campos obrigatorios foram preenchidos
/*/
//-------------------------------------------------------------------
Static Function STIChkFields(	cCodCliente,cLojCliente,cNome,cNFantasia,;
									cTpPessoa,cCGC,cTpCliente,cEndereco,cEstado,cMunicipio, lAutoGenCod)
Local lRet      := .T.  
Local cEnter    := CHR(13)+CHR(10)
Local cAlert    := ''

Do Case
    Case ( cTpCliente == "X" .AND. cEstado <> "EX")
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0036 + cEnter + STR0035)  //"Campo 'Tipo de cliente' informado como 'X' (Estrangeiro) e campo 'Estado' difente de 'EX'." || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())    
        cAlert := STR0036
    Case ( cTpCliente <> "X" .AND. cEstado == "EX")
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0037 + cEnter + STR0035  )  // "Campo 'Estado' informado como 'EX' (Estrangeiro) e campo 'Tipo de Cliente' diferente de 'X'." || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0037
    Case lAutoGenCod .AND. Empty(cCGC) .AND. ( cTpCliente <> "X" .AND. cEstado <> "EX")
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0018 + cEnter + STR0035 )  //"Preencha o CPF para gerar o código do cliente!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0018
    Case Empty(cCodCliente)
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0019 + cEnter + STR0035 )  //"O campo Código do Cliente deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0019
    Case Empty(cLojCliente) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0020 + cEnter + STR0035 )  //"O campo Loja do Cliente deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0020
    Case Empty(cNome) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0021 + cEnter + STR0035 )  //"O campo Nome deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0021
    Case Empty(cNFantasia) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0022 + cEnter + STR0035)  //"O campo Nome Fantasia deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0022
    Case Empty(cTpPessoa) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0023 + cEnter + STR0035)  //"O campo Tipo Pessoa deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0023
    Case Empty(cTpCliente) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0024 + cEnter + STR0035)  //"O campo Tipo do Cliente deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0024
    Case Empty(cEndereco) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0025 + cEnter + STR0035)  //"O campo Endereço deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0025
    Case Empty(cEstado) 
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0026 + cEnter + STR0035)  //"O campo Estado deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0026
    Case Empty(cMunicipio)
        lRet := .F.
        STFMessage(ProcName(),"STOPPOPUP",STR0027 + cEnter + STR0035)  //"O campo Município deve ser preenchido!" || "O Cliente não será cadastrado no PDV, regularize o cadastro na Retaguarda."
        STFShowMessage(ProcName())
        cAlert := STR0027
EndCase                             

If !lRet
    LjGrvLog(STR0001 + " STIChkFields",cCodCliente+cLojCliente,cAlert) // STR0001 -> "Cadastro de Clientes"
EndIf						
									
Return lRet									



//-------------------------------------------------------------------
/*{Protheus.doc} STICodeGenerator
Gera o codigo do cliente a partir do CPF/CNPJ.

@param
@author  Varejo
@version P11.8
@since   18/07/2013
@return  lRet - Retorna True se todos os campos obrigatorios foram preenchidos
/*/
//-------------------------------------------------------------------
Static Function STICodeGenerator(cCGC,cTpPessoa,cCodCliente,oLojCliente,cLojCliente)

Local aArea	   		:= GetArea()           	//Area atual
Local aAreaSA1 		:= SA1->(GetArea())    //Area do SA1
Local nTamCod		:= TamSx3("A1_COD")[1]	//Tamanho do campo
Local cRetorno 		:= Space(nTamCod)		//Retorno da funcao
Local nDiv			:= 0                    //Numero utilizado para geracao do A1_COD
Local nResto		:= 0                    //Guarda o resto da divisao
Local cNumero		:= Space(nTamCod)		//Numero gerado
Local nX			:= 0 					//controle do looping
Local cDocNum		:= ""					//Apoio para converter somente numeros o documento de estrangeiro(A1_PFISICA)
Local lContinua		:= .T.					//Tratamento duplicidade de Doc.Estrangeiro
Local nAleatorio	:= -1  					//Apoio quando duplicidade no codigo gerado
Local lSTGenCli 	:= ExistBlock("STGenCli")
Local aRetPe		:= {}					//Retorno do ponto de entrada
                      
If !Empty(cCGC)   

	If lSTGenCli
		aRetPe := ExecBlock("STGenCli",.F.,.F.,{cCGC,cTpPessoa})
		If ValType(aRetPe) <> "A"
			aRetPe := {}
			MsgStop(STR0028,STR0029)   //"Retorno do STGenCli tem tipo inválido.","Atenção!"
		Else
			cCodCliente := aRetPe[1] 
			cLojCliente := aRetPe[2]
		EndIf
	Else
	
		If Len(AllTrim(cCGC)) > 11
			//Pessoa Juridica
			nDiv := Val(cCGC)
		Else
			//Pessoa Fisica
			nDiv := Val(SubStr(cCGC,1,9))
		EndIf
	
		//Calcula codigo
		While nDiv >= 35 .AND. Len(AllTrim(cNumero)) < 6
			//Pega o inteiro do resto da divisao
			nResto := int(nDiv % 35)
			//Pega o valor inteiro da divisao
			nDiv := int(nDiv / 35)
			cNumero:= AllTrim(IIf(nResto < 10, Str(nResto), Chr(nResto + 55))) + AllTrim(cNumero)
		End
	
	 	//Quando codigo gerado for diferente do tamanho do campo A1_COD, realizado ajuste
		If Len(AllTrim(cNumero)) <> nTamCod
			cNumero := AllTrim(IIf(nResto < 10, Str(nResto), Chr(nResto + 55))) + AllTrim(cNumero)
		EndIf
	
		cCodCliente := Replicate("0", nTamCod - Len(AllTrim(cNumero))) + AllTrim(cNumero)
	EndIf
	
	If !STDExistChav("SA1",cCodCliente+cLojCliente,,STR0003)  //"Já existe cliente cadastrado com o mesmo código e loja, favor alterar."
		oLojCliente:SetFocus()
	EndIf
	
EndiF

//Restaura a area atual e do arquivo SA1
RestArea(aAreaSA1)
RestArea(aArea)
	
Return

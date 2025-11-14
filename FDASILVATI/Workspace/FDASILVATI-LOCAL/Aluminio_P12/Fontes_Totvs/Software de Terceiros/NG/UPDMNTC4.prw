#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#Define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC4()

Programa(s) : UPDMNTC4 – Criação dos campos TS8_PREFIX, TS8_TIPO e TS8_NATURE
Tabela(s)	: TS8 - Honorérios Despachante
Definição	: Criar o campos campos de fornecedor e loja

@author Bruno Lobo de Souza
@since 13/05/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTC4()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar := {|| UPDMNTC4INI()}
	
	NGCRIAUPD( cModulo , bPrepar , nVersao )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC4INI
Função que carrega as variáveis para alteração do dicionario.

@author Bruno Lobo de Souza
@since 13/05/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC4INI()

	aHelp	:= {}
	aSX2	:= {{"TS8"}}
	aSX3	:= {}
	
	aAdd(aSX3,{"TS8",Nil,"TS8_PREFIX","C",TAMSX3("E2_PREFIXO")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0604,STR0604,STR0604,; //"Prefixo"
				STR0605,STR0605,STR0605,;//"Prefixo do Título"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TS8",Nil,"TS8_TIPO","C",TAMSX3("E2_TIPO")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0606,STR0606,STR0606,; //"Tipo"
				STR0607,STR0607,STR0607,;//"Tipo do Título"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TS8",Nil,"TS8_NATURE","C",TAMSX3("E2_NATUREZ")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0608,STR0608,STR0608,; //"Natureza"
				STR0609,STR0609,STR0609,;//"Código da Natureza"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TS8_PREFIX",STR0610,Nil,Nil}) //"Campo que permite ao usuário identificar um conjunto de títulos que pertençam a um mesmo grupo. Uma vez informado o prefixo este faz parte integrante da chave de acesso ao título."
	aAdd(aHelp,{"TS8_TIPO",STR0611,Nil,Nil}) //"Tipo do título. Relacionado a tabela de parametrização. Faz parte da chave de acesso."
	aAdd(aHelp,{"TS8_NATURE",STR0612,Nil,Nil}) //"Código da natureza. Utilizado para identificar a procedência dos títulos."
	
Return
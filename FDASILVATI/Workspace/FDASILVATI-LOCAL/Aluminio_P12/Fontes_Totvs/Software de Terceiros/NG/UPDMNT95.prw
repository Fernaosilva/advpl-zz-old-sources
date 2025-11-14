#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 1
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT95

Programa(s)	: UPDMNT95 – Criação dos campos TG_FORNECE e TG_LOJA.
Tabela(s)	: STG - Tabela De Detalhes de Manutencao.
Definição	: Criar o campos campos de fornecedor e loja

@author Tainã Alberto Cardoso
@since	17/06/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT95()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar 	:= {|| UPDMNT95INI()}
	Local bFinish	:= {|| () }
	Local bVerEmp := {|| }
	
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )	

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT95INI
Função que carrega as variáveis para alteração do dicionario.

@author Tainã Alberto Cardoso
@since  17/06/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/
Static Function UPDMNT95INI()

	aHelp := {}
	aSX2  := {}
	aSX3  := {}
	
	
	//------------------------
	// PREPARANDO SX2 - Tabela
	//------------------------
	aAdd( aSX2, { "STG" } )
	
	//------------------------
	// PREPARANDO SX3 - CAMPOS
	//------------------------
	
	//Cadastro de Manutenção
	aAdd(aSX3,{"STG",Nil,"TG_FORNEC","C",TAMSX3("TL_FORNEC")[1],TAMSX3("TL_FORNEC")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0454,STR0454,STR0454,; //"Fornecedor"
				STR0455,STR0455,STR0455,;//"Código do Fornecedor"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"STG",Nil,"TG_LOJA","C",TAMSX3("TL_LOJA")[1],TAMSX3("TL_LOJA")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0087,STR0087,STR0087,; //"Loja"
				STR0456,STR0456,STR0456,;//"Código da Loja"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//Manutenção padrão
	aAdd(aSX3,{"TPG",Nil,"TPG_FORNEC","C",TAMSX3("TL_FORNEC")[1],TAMSX3("TL_FORNEC")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0454,STR0454,STR0454,; //"Fornecedor"
				STR0455,STR0455,STR0455,;//"Código do Fornecedor"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TPG",Nil,"TPG_LOJA","C",TAMSX3("TL_LOJA")[1],TAMSX3("TL_LOJA")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0087,STR0087,STR0087,; //"Loja"
				STR0456,STR0456,STR0456,;//"Código da Loja"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TG_FORNEC",STR0457,Nil,Nil}) //"Código do fornecedor da empresa. É complementado pelo código da loja."
	aAdd(aHelp,{"TG_LOJA",STR0458,Nil,Nil}) //"Código da loja do fornecedor. Permite o controle individual de cada estabelecimento a nivel de transações."
	
	aAdd(aHelp,{"TPG_FORNEC",STR0457,Nil,Nil}) //"Código do fornecedor da empresa. É complementado pelo código da loja."
	aAdd(aHelp,{"TPG_LOJA",STR0458,Nil,Nil}) //"Código da loja do fornecedor. Permite o controle individual de cada estabelecimento a nivel de transações."
		

Return 
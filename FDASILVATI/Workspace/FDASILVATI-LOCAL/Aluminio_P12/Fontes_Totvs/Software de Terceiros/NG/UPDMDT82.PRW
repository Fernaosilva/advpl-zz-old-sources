#Include "Protheus.ch"
#Include "UPDMDTCH1.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT82
Update para a tabela TIG

@author Bruno L. Souza
@since 10/05/2013
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT82()

//Modulo responsável pela atualizacao -- Obrigatório
Local cModulo := "MDT"

//Bloco de Codigo executado no inicio do update (por empresas). 
//Utilizado para carregar arrays de atualizacao -- Obrigatório
Local bPrepar := {|| UDMDT82INI() } 

//Versao do update -- Pode ser nulo
Local nVersao := 1

NGCriaUpd(cModulo,bPrepar,nVersao)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UDMDT68INI
Funcao que carrega variáveis para alteração do dicionário.

@author Bruno L. Souza
@since 26/12/2012
/*/
//---------------------------------------------------------------------
Static Function UDMDT82INI()

//-------------------------------------------
//Variáveis PRIVATE utilizadas pelo NGCRIUPD
//-------------------------------------------
aHelp := {} //-> Array contendo Helps para Inclusao/Alteracao
aSX2  := {} //-> Array contendo Indices
aSIX  := {} //-> Array contendo Indices
aSX3  := {} //-> Array contendo Campo
aSX7  := {} //-> Array contendo Gatilhos para inclusao
aSX9  := {} //-> Array contendo relacionamento entre tabelas

//--------------------------
//Cria ou altera tabela SX2
//--------------------------
aAdd(aSX2,{"TIG" , Nil , STR0784 , STR0784 , STR0784 , "E", "TIG_FILIAL+TIG_LAUDO+TIG_CODFAM"})//Laudo X Família Equipamentos

//--------------------------
//Cria ou altera tabela SIX
//--------------------------
aAdd(aSix,{"TIG","1","TIG_FILIAL+TIG_LAUDO+TIG_CODFAM"  , STR0785 , STR0785 , STR0785 , "S" , "S" })//"LAUDO+FAMÍLIA"

//--------------------------------------------------------
//Inclui Campos SX3 
//--------------------------------------------------------

//#########################################################
//## Tabela TIG - Laudo X Família de Equipamentos        ##
//#########################################################
aAdd(aSX3,{	'TIG',Nil,'TIG_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'' ,'','',;//Box Port.,Box Esp.,Box Ing.
		'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TIG',Nil,'TIG_LAUDO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0333 , STR0333 , STR0333 ,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0333 , STR0333 , STR0333 ,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		                                                          
aAdd(aSX3,{	'TIG',Nil,'TIG_CODFAM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0777,STR0777,STR0777,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0778,STR0778,STR0778,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TIG_CODFAM),ExistCpo('ST6',M->TIG_CODFAM),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'ST6',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TIG',Nil,'TIG_NOMFAM','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0779,STR0779,STR0779,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0780,STR0780,STR0780,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'Posicione("ST6",1,xFilial("ST6")+TIG->TIG_CODFAM,"T6_NOME")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

// SX7
aAdd(aSX7,{'TIG_CODFAM','001','ST6->T6_NOME','TIG_NOMFAM','P','S','ST6', 1,'xFilial("ST6")+M->TIG_CODFAM','','S'})

// SX9
aAdd(aSX9, {"TO0","   ","TIG","TO0_LAUDO","TIG_LAUDO","S","1","N"," ","S","S"})
aAdd(aSX9, {"ST6","   ","TIG","T6_CODFAMI","TIG_CODFAM","S","1","N"," ","S","S"})

//Help - TIG
aAdd(aHelp,{'TIG_FILIAL',STR0026,,," "})//"Filial do Sistema"
aAdd(aHelp,{'TIG_LAUDO' ,STR0781,,," "})//"Informar o código do Laudo ao qual será relacionado A família do equipamento."
aAdd(aHelp,{'TIG_CODFAM',STR0782,,," "})//"Informar o código da Família do Equipamento."
aAdd(aHelp,{'TIG_NOMFAM',STR0783,,," "})//"Informar o nome  da Família do Equipamento."
Return
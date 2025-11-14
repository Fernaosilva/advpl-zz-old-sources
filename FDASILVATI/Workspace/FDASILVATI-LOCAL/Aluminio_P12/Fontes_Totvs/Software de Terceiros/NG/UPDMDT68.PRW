#Include "Protheus.ch"
#Include "UPDMDTCH1.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT68
Update para a tabela TNE

@author Bruno L. Souza
@since 10/05/2013
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT68()

//Modulo responsável pela atualizacao -- Obrigatório
Local cModulo := "MDT"

//Bloco de Codigo executado no inicio do update (por empresas). 
//Utilizado para carregar arrays de atualizacao -- Obrigatório
Local bPrepar := {|| UDMDT68INI() } 

//Versao do update -- Pode ser nulo
Local nVersao := 2

NGCriaUpd(cModulo,bPrepar,nVersao)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UDMDT68INI
Funcao que carrega variáveis para alteração do dicionário.

@author Bruno L. Souza
@since 26/12/2012
/*/
//---------------------------------------------------------------------
Static Function UDMDT68INI()

//-------------------------------------------
//Variáveis PRIVATE utilizadas pelo NGCRIUPD
//-------------------------------------------
aHelp := {} //-> Array contendo Helps para Inclusao/Alteracao

aSX2  := {} //-> Array contendo Indices
aSIX  := {} //-> Array contendo Indices
aSX3  := {} //-> Array contendo Campo
aSX6  := {} //-> Array contendo Parametros para inclusao
aSX7  := {} //-> Array contendo Gatilhos para inclusao
aSX9  := {} //-> Array contendo relacionamento entre tabelas
aSXA  := {} //-> Array contendo Identificacao do Folder SXA
aSXB  := {} //-> Array contendo Consultas para inclusao

aSx3Alter := {} //-> Array contendo Campos para Alteracao
aSx7Alter := {} //-> Array contendo Campos para Alteracao

//--------------------------
//Cria ou altera tabela SX2
//--------------------------
aAdd(aSX2,{"TNE"})//"Ambiente Fisico de Risco"
aAdd(aSX2,{"TI7" , Nil , STR0356 , STR0356 , STR0356 ,"E", "TI7_FILIAL+TI7_CODAMB+TI7_PONMED"})//"Radiação de Fuga"
aAdd(aSX2,{"TI9" , Nil , STR0357 , STR0357 , STR0357 ,"E", "TI9_FILIAL+TI9_LAUDO+TI9_CODEQP"})//"Laudo X Equipamentos Radioativos"
aAdd(aSX2,{"TIA" , Nil , STR0358 , STR0358 , STR0358 ,"E", "TIA_FILIAL+TIA_LAUDO+TIA_CODPRO"})//"Laudo X Prog. Saúde"

//--------------------------
//Cria ou altera tabela SIX
//--------------------------

aAdd(aSix,{"TI7","1","TI7_FILIAL+TI7_CODAMB+TI7_PONMED" , STR0360 , STR0360 , STR0360 , "S" , "S" })//"Cód. Ambiente + Pto. Medição"
aAdd(aSix,{"TI9","1","TI9_FILIAL+TI9_LAUDO+TI9_CODEQP"  , STR0361 , STR0361 , STR0361 , "S" , "S" })//"Laudo + Cód. Equipamento"
aAdd(aSix,{"TI9","2","TI9_FILIAL+TI9_CODEQP"            , STR0535 , STR0535 , STR0535 , "S" , "S" })//"Codigo do Equipamento"
aAdd(aSix,{"TIA","1","TIA_FILIAL+TIA_LAUDO+TIA_CODPRO"  , STR0362 , STR0362 , STR0362 , "S" , "S" })//"Laudo + Prog. Saúde"

//--------------------------------------------------------
//Inclui Campos SX3 
//--------------------------------------------------------

//#########################################################
//## Tabela TNE - Ambiente Físico                        ##
//#########################################################
aAdd(aSX3,{	'TNE',Nil,'TNE_NATPAR','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0364 , STR0364 , STR0364 ,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0365 , STR0365 , STR0365 ,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TNE',Nil,'TNE_ESPPAR','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0368,STR0368,STR0368,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIPAR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0369,STR0369,STR0369,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0370,STR0370,STR0370,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIPAR),ExistCpo('SAH',M->TNE_UNIPAR),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCPAR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0371,STR0371,STR0371,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0372,STR0372,STR0372,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TNE',Nil,'TNE_NATPIS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0373,STR0373,STR0373,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0374,STR0374,STR0374,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',; //VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
						                                          
aAdd(aSX3,{	'TNE',Nil,'TNE_ESPPIS','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0375,STR0375,STR0375,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0376,STR0376,STR0376,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
    							
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIPIS','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0377,STR0377,STR0377,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0378,STR0378,STR0378,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIPIS),ExistCpo('SAH',M->TNE_UNIPIS),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCPIS','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0379,STR0379,STR0379,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0380,STR0380,STR0380,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
		
aAdd(aSX3,{	'TNE',Nil,'TNE_NATTET','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0381,STR0381,STR0381,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0382,STR0382,STR0382,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TNE',Nil,'TNE_ESPTET','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0383,STR0383,STR0383,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0384,STR0384,STR0384,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_UNITET','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0385,STR0385,STR0385,; //Tit. Port.,Tit.Esp.,Tit.Ing.  
		STR0386,STR0386,STR0386,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNITET),ExistCpo('SX5','62'+M->TNE_UNITET),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'62',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TNE',Nil,'TNE_NATPOR','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0387,STR0387,STR0387,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0388,STR0388,STR0388,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_ESPPOR','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0389,STR0389,STR0389,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
                                                                                        
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIPOR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0391,STR0391,STR0391,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0392,STR0392,STR0392,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIPOR),ExistCpo('SAH',M->TNE_UNIPOR),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
                                                                                        
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCPOR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0393,STR0393,STR0393,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0394,STR0394,STR0394,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
		
aAdd(aSX3,{	'TNE',Nil,'TNE_NATRE1','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0395,STR0395,STR0395,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0396,STR0396,STR0396,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_ESPRE1','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0398,STR0398,STR0398,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIRE1','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0399,STR0399,STR0399,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0400,STR0400,STR0400,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIRE1),ExistCpo('SAH',M->TNE_UNIRE1),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCRE1','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0401,STR0401,STR0401,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0402,STR0402,STR0402,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
			
aAdd(aSX3,{	'TNE',Nil,'TNE_NATRE2','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0403,STR0403,STR0403,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0404,STR0404,STR0404,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0366 , STR0366 , STR0366,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_ESPRE2','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0405,STR0405,STR0405,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0406,STR0406,STR0406,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIRE2','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0407,STR0407,STR0407,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0408,STR0408,STR0408,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIRE2),ExistCpo('SAH',M->TNE_UNIRE2),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCRE2','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0409,STR0409,STR0409,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0410,STR0410,STR0410,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
			
aAdd(aSX3,{	'TNE',Nil,'TNE_NATVIS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0412,STR0412,STR0412,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0413,STR0413,STR0413,;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TNE',Nil,'TNE_ESPVIS','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0414,STR0414,STR0414,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0415,STR0415,STR0415,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 99.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	
aAdd(aSX3,{	'TNE',Nil,'TNE_UNIVIS','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0416,STR0416,STR0416,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0417,STR0417,STR0417,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TNE_UNIVIS),ExistCpo('SAH',M->TNE_UNIVIS),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SAH',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
			
aAdd(aSX3,{	'TNE',Nil,'TNE_LOCVIS','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0418,STR0418,STR0418,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0419,STR0419,STR0419,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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


//#########################################################
//## Tabela TI7 - Radiação de Fuga                       ##
//#########################################################
aAdd(aSX3,{	'TI7',Nil,'TI7_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0025,STR0025,STR0025,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TI7',Nil,'TI7_CODAMB','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0420,STR0420,STR0420,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0421,STR0421,STR0421,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'TNE->TNE_CODAMB',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TI7',Nil,'TI7_PONMED','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0422,STR0422,STR0422,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0423,STR0423,STR0423,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'NaoVazio() .And. EXISTCHAV("TI7",M->TI7_CODAMB+M->TI7_PONMED)',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TI7',Nil,'TI7_TAXOBS','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0424,STR0424,STR0424,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0425,STR0425,STR0425,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 999.99',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TI7',Nil,'TI7_DESPAD','N',8,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0426,STR0426,STR0426,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0427,STR0427,STR0427,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@E 9999.999',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
//#########################################################
//## Tabela TI9 - Equipamentos Radioativos               ##
//#########################################################
aAdd(aSX3,{	'TI9',Nil,'TI9_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0025,STR0025,STR0025,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd(aSX3,{	'TI9',Nil,'TI9_LAUDO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0428,STR0428,STR0428,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0429,STR0429,STR0429,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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

aAdd(aSX3,{	'TI9',Nil,'TI9_CODEQP','C',16,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0430,STR0430,STR0430,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0431,STR0431,STR0431,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TI9_CODEQP),ExistCpo('ST9',M->TI9_CODEQP),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'ST9',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TI9',Nil,'TI9_DESEQP','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0432,STR0432,STR0432,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0433,STR0433,STR0433,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		"Posicione('ST9',1,xFilial('ST9')+TI9->TI9_CODEQP,'T9_NOME')",;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','.F.','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
aAdd( aSX3 , { "TI9", Nil, "TI9_DESCRI", "M", 10, 0,;// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
        STR0048, STR0048, STR0048,;// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Descrição"
        STR0895, STR0895, STR0895,;// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição Equip. Rad."
        "", ;// Picture
        "", ;// Valid
        X3_EMUSO_USADO,;// Usado
        "",;// Relacao
        "", 1, X3_USADO_RESERV, "", "",;// F3, Nivel, Reserv, Check, Trigger
		"S", "N", "A", "R", "",;// Propri, Browse, Visual, Context, Obrigat
		"",;// VldUser
		"", "", "",;// Box Port., Box Esp., Box Ing.
		"", "", "", "", "",;// PictVar, When,Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""})// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

//#########################################################
//## Tabela TIA - Laudo X Programa de Saúde              ##
//#########################################################
aAdd(aSX3,{	'TIA',Nil,'TIA_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0025,STR0025,STR0025,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		                                                          
aAdd(aSX3,{	'TIA',Nil,'TIA_LAUDO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0428,STR0428,STR0428,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0429,STR0429,STR0429,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
		
aAdd(aSX3,{	'TIA',Nil,'TIA_CODPRO','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0434,STR0434,STR0434,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0435,STR0435,STR0435,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		"If(!Empty(M->TIA_CODPRO),ExistCpo('TMO',M->TIA_CODPRO),.F.)",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'TMO',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TIA',Nil,'TIA_NOMPRO','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0436,STR0436,STR0436,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0437,STR0437,STR0437,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		"Posicione('TMO',1,xFilial('TMO')+TIA->TIA_CODPRO,'TMO_NOMPRO')",;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','.F.','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TIA',Nil,'TIA_DESPRO','C',200,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0438,STR0438,STR0438,; //Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0439,STR0439,STR0439,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		"Posicione('TMO',1,xFilial('TMO')+TIA->TIA_CODPRO,'TMO_DESPRO')",;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','F','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
//---------------------------
// Preparando SX7 - Gatilhos
//---------------------------

//TI9 - Laudos x Equipamentos Radioativas

aAdd( aSx7, { "TI9_CODEQP", "001", "ST9->T9_NOME"   , "TI9_DESEQP", "P", "S", "ST9", 1, "xFilial('ST9')+M->TI9_CODEQP", "", "S" } )

//TIA - Laudos x Programa de Saúde

aAdd( aSx7, { "TIA_CODPRO", "001", "TMO->TMO_NOMPRO", "TIA_NOMPRO", "P", "S", "TMO", 1, "xFilial('TMO')+M->TIA_CODPRO", "", "S" } )
aAdd( aSx7, { "TIA_CODPRO", "002", "TMO->TMO_DESPRO", "TIA_DESPRO", "P", "S", "TMO", 1, "xFilial('TMO')+M->TIA_CODPRO", "", "S" } )
		                                                                         
//--------------------------------------------------------
// Inclui SX9
//--------------------------------------------------------

//#############
//## TNE     ## 
//#############
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIPAR","S","1","N"," ","S","S"})
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIPOR","S","1","N"," ","S","S"})
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNITET","S","1","N"," ","S","S"})
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIPIS","S","1","N"," ","S","S"})
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIRE1","S","1","N"," ","S","S"})
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIRE2","S","1","N"," ","S","S"})		                                                                         
aAdd(aSX9, {"SAH","   ","TNE","AH_UNIMED","TNE_UNIVIS","S","1","N"," ","S","S"})

//#############
//## TIA     ## 
//#############
aAdd(aSX9, {"TO0","   ","TIA","TO0_LAUDO","TIA_LAUDO","S","1","N"," ","S","S"})
aAdd(aSX9, {"TMO","   ","TIA","TMO_CODPRO","TIA_CODPRO","S","1","N"," ","S","S"})
               
//#############
//## TI9     ## 
//#############                                                                               
aAdd(aSX9, {"TO0","   ","TI9","TO0_LAUDO","TI9_LAUDO","S","1","N"," ","S","S"})
aAdd(aSX9, {"ST9","   ","ST9","T9_CODBEM","TI9_CODEQP","S","1","N"," ","S","S"})

//#############
//## TI7     ## 
//#############                                                                               
aAdd(aSX9, {"TNE","   ","TI7","TNE_CODAMB","TI7_CODAMB","S","1","N"," ","S","S"})

		
//------------------------------------
// Preparando SXB - Consultas Padroes
//------------------------------------
	
aArea := GetArea()
cAliasSxb := PadR( "TO0PPR" , Len(SXB->XB_ALIAS) )
dbSelectArea( "SXB" )	
dbSetOrder( 1 )
dbSeek( "TO0" )
While SXB->( !Eof() ) .And. AllTrim( SXB->XB_ALIAS ) == "TO0"
	aAdd( aSxb, { cAliasSxb , SXB->XB_TIPO , SXB->XB_SEQ , SXB->XB_COLUNA , SXB->XB_DESCRI , SXB->XB_DESCSPA , SXB->XB_DESCENG , SXB->XB_CONTEM } )
	SXB->( dbSkip() )
End
aAdd( aSxb, { cAliasSxb , "6" , "01" , " " , " " , " " , " " , "TO0->TO0_TIPREL = '8'" } )
RestArea( aArea )


//--------------------------------------------------------
// Inclui Helps
//--------------------------------------------------------

//#############
//## TNE     ## 
//#############
aAdd(aHelp,{'TNE_FILIAL',STR0026,,," "})//"Filial do Sistema"
aAdd(aHelp,{'TNE_ESPPAR',STR0444,,," "})//"Informar a espessura da parede."
aAdd(aHelp,{'TNE_UNIPAR',STR0445,,," "})//"Informar a unidade de medida da espessura da parede."
aAdd(aHelp,{'TNE_LOCPAR',STR0446,,," "})//"Informar a localização da parede, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_ESPPIS',STR0447,,," "})//"Informar a espessura do piso."
aAdd(aHelp,{'TNE_UNIPIS',STR0448,,," "})//"Informar a unidade de medida da espessura do piso."
aAdd(aHelp,{'TNE_LOCPIS',STR0449,,," "})//"Informar a localização do piso, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_ESPTET',STR0450,,," "})//"Informar a espessura do teto."
aAdd(aHelp,{'TNE_UNITET',STR0451,,," "})//"Informar a unidade de medida da espessura do teto."	
aAdd(aHelp,{'TNE_ESPPOR',STR0452,,," "})//"Informar a espessura da porta."	
aAdd(aHelp,{'TNE_UNIPOR',STR0453,,," "})//"Informar a unidade de medida da espessura da porta."	
aAdd(aHelp,{'TNE_LOCPOR',STR0454,,," "})//"Informar a localização da porta, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_REAMB1',STR0455,,," "})//"Informar o tipo de revestimento 1 do ambiente."
aAdd(aHelp,{'TNE_ESPRE1',STR0456,,," "})//"Informar a espessura do revestimento 1."
aAdd(aHelp,{'TNE_UNIRE1',STR0457,,," "})//"Informar a unidade de medida da espessura do revestimento 1 do ambiente."
aAdd(aHelp,{'TNE_LOCRE1',STR0458,,," "})//"Informar a localização do revestimento 1 do ambiente, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_REAMB2',STR0459,,," "})//"Informar o tipo de revestimento 2 do ambiente."
aAdd(aHelp,{'TNE_ESPRE2',STR0460,,," "})//"Informar a espessura do revestimento 2 do ambiente."
aAdd(aHelp,{'TNE_UNIRE2',STR0461,,," "})//"Informar a unidade de medida da espessura do revestimento 2 do ambiente."
aAdd(aHelp,{'TNE_LOCRE2',STR0462,,," "})//"Informar a localização do revestimento 2 do ambiente, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_TIPVIS',STR0463,,," "})//"Informar o tipo de visor do biombo."
aAdd(aHelp,{'TNE_ESPVIS',STR0464,,," "})//"Informar a espessura do visor do biombo."
aAdd(aHelp,{'TNE_UNIVIS',STR0465,,," "})//"Informar a unidade de medida da espessura do visor do biombo"
aAdd(aHelp,{'TNE_LOCVIS',STR0466,,," "})//"Informar a localização do visor do biombo, conforme coordenadas do desenho."
aAdd(aHelp,{'TNE_NATPAR',STR0481,,," "})//"Informar a natureza da parede."
aAdd(aHelp,{'TNE_NATPIS',STR0482,,," "})//"Informar a natureza do piso."
aAdd(aHelp,{'TNE_NATTET',STR0483,,," "})//"Informar a natureza do teto."
aAdd(aHelp,{'TNE_NATPOR',STR0484,,," "})//"Informar a natureza da porta."
aAdd(aHelp,{'TNE_NATRE1',STR0485,,," "})//"Informar a natureza do revestimento do ambiente 1."
aAdd(aHelp,{'TNE_NATRE2',STR0486,,," "})//"Informar a natureza do revestimento do ambiente 2."
aAdd(aHelp,{'TNE_NATVIS',STR0487,,," "})//"Informar a natureza do visor do biombo"

//#############
//## TI7     ##
//#############
aAdd(aHelp,{'TI7_FILIAL',STR0026,,," "})//"Filial do Sistema"
aAdd(aHelp,{'TI7_CODAMB',STR0467,,," "})//"Informar o código do ambiente fisico."
aAdd(aHelp,{'TI7_PONMED',STR0468,,," "})//"Informar o código do ponto medido."
aAdd(aHelp,{'TI7_TAXOBS',STR0469,,," "})//"Informar a medida observada."
aAdd(aHelp,{'TI7_DESPAD',STR0470,,," "})//"Informar o desvio padrão."

//#############
//## TI9     ##
//#############
aAdd(aHelp,{'TI9_FILIAL',STR0026,,," "})//"Filial do Sistema"
aAdd(aHelp,{'TI9_LAUDO' ,STR0471,,," "})//"Informar o código do Laudo ao qual sera relacionado o equipamento."
aAdd(aHelp,{'TI9_CODEQP',STR0472,,," "})//"Informar o código equipamento radioativo."
aAdd(aHelp,{'TI9_DESEQP',STR0473,,," "})//"Informar a descrição do equipamento radioativo."

//#############
//## TIA     ##
//#############
aAdd(aHelp,{'TIA_FILIAL',STR0026,,," "})//"Filial do Sistema"
aAdd(aHelp,{'TIA_LAUDO' ,STR0474,,," "})//"Informar o código do Laudo ao qual sera relacionado o programa de saúde."
aAdd(aHelp,{'TIA_CODPRO',STR0475,,," "})//"Informar o código do programa de saúde."
aAdd(aHelp,{'TIA_NOMPRO',STR0476,,," "})//"Informar o nome do programa de saúde."
aAdd(aHelp,{'TIa_DESPRO',STR0477,,," "})//"Informar a descrição do programa de saúde."

Return
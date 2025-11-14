#Include 'Protheus.ch'
#Include 'UPDMNTCH.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDLOGIX
Update para utilização da integração do Protheus x Logix 

@author Vitor Emanuel Batista
@since 18/05/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTB4()
	Local cModulo := "MNT" 
	Local bPrepar := {|| UPDMNTB4INI() }
	Local nVersao := 1
	Local bFinish := {|| CarregaBase()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB4INI
Função que carrega variáveis para alteração do dicionário.

@author Vitor Emanuel Batista
@since 18/05/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTB4INI()
	
	
	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aSIX := {}
	aSX6 := {}
	aSX7 := {}
	aSX9 := {}
	aHelp:= {}
	aSx3Alter := {}
	
	aAdd(aSX2,{	'SB2' })
	
	aAdd(aSX2,{	'TT6',Nil,STR0392	,; //'Integração Logix x Protheus'
								STR0392,;  //'Integração Logix x Protheus'
								STR0392,;  //'Integração Logix x Protheus'
								'C',;
								'TT6_FILIAL+TT6_LOGIX+TT6_PROTHE+TT6_DE+TT6_PARA',;
								'C',;
								'C'})

	aAdd(aSix,{	'TT6','1',	'TT6_FILIAL+TT6_LOGIX+TT6_PROTHE+TT6_DE+TT6_PARA',;
								STR0393,;  //'Tabela Protheus + Logix'
								STR0393,;  //'Tabela Protheus + Logix'
								STR0393,"S","S"}) //'Tabela Protheus + Logix'

	aAdd(aSix,{	'TT6','2',	'TT6_FILIAL+TT6_PROTHE+TT6_DE',;
								STR0394,;  //'De + Para'
								STR0394,;  //'De + Para'
								STR0394,"S","S"}) //'De + Para'

	/*aAdd(aSix,{	'TT6','3',	'TT6_FILIAL+TT6_PARA+TT6_DE',;
								'Para + De',;
								'Para + De',;
								'Para + De',"S","S"})*/



	aAdd(aSX3, {	'TT6',Nil,'TT6_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0005,STR0005,STR0005,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //'Filial' ## 'Sucursal'  ## 'Branch'
					STR0022,STR0022,STR0022,;//Desc. Port.,Desc.Esp.,Desc.Ing. // 'Filial do Sistema' ## 'Sucursal'  ## 'Branch of the System'
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TT6',Nil,'TT6_PROTHE','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0431,STR0431,STR0431,; //Tit. Port.,Tit.Esp.,Tit.Ing.  ## "Tabela Protheus" ## "Tabela Protheus" ## "Tabela Protheus"
					STR0395,STR0395,STR0395,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## "Tabela Protheus" ## "Tabela Protheus" ## "Tabela Protheus"
					'@!',;//Picture
					'ExistCpo("SX2",M->TT6_PROTHE)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'NGSX2',0,X3_OBRIGAT_RESERV,'','N',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
aAdd(aSX3,{	'TT6',Nil,'TT6_LOGIX','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0396,STR0396,STR0396,; //Tit. Port.,Tit.Esp.,Tit.Ing.  ## "Tabela Logix"  ## "Tabela Logix"  ## "Tabela Logix"
					STR0396,STR0396,STR0396,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## "Tabela Logix"  ## "Tabela Logix"  ## "Tabela Logix"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','N',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TT6',Nil,'TT6_DE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing. ## "De Logix" ## "De Logix" ## "De Logix"
					STR0397,STR0397,STR0397,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','N',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TT6',Nil,'TT6_PARA','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0432,STR0432,STR0432,; //Tit. Port.,Tit.Esp.,Tit.Ing.  ## "Para Protheus"  ## "Para Protheus" ## "Para Protheus"
					STR0398,STR0398,STR0398,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## "Para Protheus"  ## "Para Protheus" ## "Para Protheus"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','N',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TT6',Nil,'TT6_ORIGEM','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0433,STR0433,STR0433,; //Tit. Port.,Tit.Esp.,Tit.Ing.   ## "Origem da inf."  ## "Origem da inf." ## "Origem da inf."
					STR0400,STR0400,STR0400,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## "Origem da informação" ## "Origem da informação" ## "Origem da informação"
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','N',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Integração;2=Valor Default;3=Função ADVPL','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {	'SB2',Nil,'B2_XDTINI','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0401,STR0401,STR0401,; //Tit. Port.,Tit.Esp.,Tit.Ing. ## 'Dt. Inicial' ## 'Dt. Inicial' ## 'Dt. Inicial'
					STR0402,STR0402,STR0402,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ## 'Data Inicial' ## 'Data Inicial' ## 'Data Inicial'
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {	'SB2',Nil,'B2_XDTFIN','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0403,STR0403,STR0403,; //Tit. Port.,Tit.Esp.,Tit.Ing.   ## 'Dt. Final' ## 'Dt. Final' ## 'Dt. Final'
					STR0404,STR0404,STR0404,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## 'Data Final' ## 'Data Final' ## 'Data Final'
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aHelp,{'TT6_FILIAL',STR0022})  //'Filial do Sistema.'
	aAdd(aHelp,{'TT6_PROTHE',STR0405})  //'Indica a tabela do Protheus.'
	aAdd(aHelp,{'TT6_LOGIX',STR0406})  //'Indica a tabela do Logix.'
	aAdd(aHelp,{'TT6_DE',STR0407})  //'Campo ou tabela do Logix que será relacionado ao Protheus.'
	aAdd(aHelp,{'TT6_PARA',STR0408})  //'Campo ou tabela do Protheus que será relacionada ao Logix.'
	aAdd(aHelp,{'TT6_ORIGEM',STR0409 + CRLF +;  //'Indica a origem da informação que virá para o Protheus'
								STR0410  + CRLF + ;  //'1=Integração - O valor virá direto do Logix'
								STR0411 + CRLF + ; //'2=Valor Default - Será forçado um valor default para o Protheus'
								STR0412}) //'3=Função ADVPL - Uma função ADVPL será responsável por retornar um valor ao Protheus'
								
	aAdd(aHelp,{'B2_XDTINI',STR0413})  //'Data inicial considerada para o recalculo do custo medio'
	aAdd(aHelp,{'B2_XDTFIN',STR0414})  //'Data final considerada para o recalculo do custo medio'
                        
    aAdd( aSx6, { "MV_NGINTLO", "C",	STR0415 , ; // 'Indica qual sera o banco de dados, Alias,  ' 
										STR0415 , ;     // 'Indica qual sera o banco de dados, Alias,  ' 
										STR0415 , ;     // 'Indica qual sera o banco de dados, Alias,  ' 
										STR0416 , ;     //'numero da porta e  servidorque'
										STR0416 , ;     //'numero da porta e  servidorque'
										STR0416 , ;     //'numero da porta e  servidorque'
										STR0417 , ;     //"sera utilizado para integracao Logix"
										STR0417 , ;     //"sera utilizado para integracao Logix"
										STR0417 , ;     //"sera utilizado para integracao Logix"
										"", "", "", "S"} )
	                                  
	
	/*
	//Inclusão do parâmetro que indica que está integrado
	aAdd(aDadoSX6, {'MV_NGINTER','C','Indica o tipo de integração','Indica o tipo de integração','Indica o tipo de integração',;
	                                 'L=Logix ou R=RM','L=Logix ou R=RM','L=Logix ou R=RM',;
	                                 "     ","     ","     ",'L','L','L','S'}) 

	NGCRIASX6(aDadoSX6)
	
	If NGIFDICIONA("SX6",xFilial("SX6")+"MV_NGINTER",1) .And. Upper(Alltrim(SX6->X6_CONTEUD)) <> "L"                                 
	   RecLock("SX6",.f.)
	   SX6->X6_CONTEUD := 'L'
	   SX6->X6_CONTSPA := 'L'
	   SX6->X6_CONTENG := 'L'
	   MsUnlock("SX6")
	EndIf
	*/
	

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} CarregaBase
Carrega tabela TT6 com a integração padrão.

@author Vitor Emanuel Batista
@since 15/06/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function CarregaBase()
	Local aTT6 := {}
	Local nTT6

	// TABELA PROTHEUS , TABELA LOGIX, CAMPO LOGIX, CAMPO PROTHEUS, 1
	// TABELA PROTHEUS , TABELA LOGIX, VALOR DEFAULT, CAMPO PROTHEUS, 2
	// TABELA PROTHEUS , TABELA LOGIX, VARIAVEL OU FUNÇÃO, CAMPO PROTHEUS, 3
	
	//Integração Funcionário Manutenção
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","PKCOD_EMPRESA","T1_FILIAL","1"})
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","PKNUM_MATRICULA","T1_CODFUNC","1"})
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","NOM_FUNCIONARIO","T1_NOME","1"})
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","001","T1_CCUSTO","2"})
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","001","T1_TURNO","2"})
	aAdd(aTT6,{"ST1","FUNCIONARIO_MIN","VAL_CUS_HORA_FUNC","T1_SALARIO","1"})

	//Integração Funcionário do RH
	aAdd(aTT6,{"SRA","FUNCIONARIO","PKCOD_EMPRESA","RA_FILIAL","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","PKNUM_MATRICULA","RA_MAT","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","NOM_FUNCIONARIO","RA_NOME","1"})
	
	aAdd(aTT6,{"SRA","FUNCIONARIO","COD_CATEGORIA","RA_TIPOPGT","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","DAT_ADMIS","RA_ADMISSA","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","DAT_DEMIS","RA_DEMISSA","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","COD_CIDADE_NASC","RA_NATURAL","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","COD_NACION","RA_NACIONA","1"})
	
	aAdd(aTT6,{"SRA","FUNCIONARIO","IES_EST_CIVIL","RA_ESTCIVI","1"})	
	aAdd(aTT6,{"SRA","FUNCIONARIO","IES_SEXO","RA_SEXO","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","DAT_NASCIMENTO","RA_NASC","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","COD_CENTRO_CUSTO","RA_CC","1"})
	
	aAdd(aTT6,{"SRA","FUNCIONARIO","NUM_CPF","RA_CIC","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","NUM_CART_IDENT","RA_RG","1"})
	
	aAdd(aTT6,{"SRA","FUNCIONARIO","SALARIO","RA_SALARIO","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","QTD_HOR_MES","RA_HRSMES","1"})
	
	
	
	
	//aAdd(aTT6,{"SRA","FUNCIONARIO","","RA_ESTADO","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","DEN_CONTATO","RA_EMAIL","1"})
	//aAdd(aTT6,{"SRA","FUNCIONARIO","","RA_CEP","1"})
	aAdd(aTT6,{"SRA","FUNCIONARIO","NUM_TELEF_RES","RA_TELEFON","1"})
	//aAdd(aTT6,{"SRA","FUNCIONARIO","","RA_ENDEREC","1"})
	//aAdd(aTT6,{"SRA","FUNCIONARIO","","RA_BAIRRO","1"})
	//aAdd(aTT6,{"SRA","FUNCIONARIO","","RA_MUNICIP","1"})
	
	
	//aAdd(aTT6,{"SRA","FUNCIONARIO","VAL_CUS_HORA_FUNC","T1_SALARIO","1"})
	
	//Integração Centro de Custo
	aAdd(aTT6,{"CTT","CAD_CC","PKCOD_EMPRESA","CTT_FILIAL","1"})
	aAdd(aTT6,{"CTT","CAD_CC","PKCOD_CENT_CUST","CTT_CUSTO","1"})
	aAdd(aTT6,{"CTT","CAD_CC","NOM_CENT_CUST","CTT_DESC01","1"})
	aAdd(aTT6,{"CTT","CAD_CC","'01'","CTT_LOCAL","2"})
	aAdd(aTT6,{"CTT","CAD_CC","'2'","CTT_CLASSE","2"})
	aAdd(aTT6,{"CTT","CAD_CC","'2'","CTT_BLOQ","2"})
	
	
	//Integração Unidade de Medida
	//aAdd(aTT6,{"SAH","UNID_MED","01","AH_FILIAL","2"})
	aAdd(aTT6,{"SAH","UNID_MED","PKCOD_UNID_MED","AH_UNIMED","1"})
	aAdd(aTT6,{"SAH","UNID_MED","DEN_UNID_MED_30","AH_UMRES","1"})

	//Integração com Produto
	aAdd(aTT6,{"SB1","ITEM","PKCOD_EMPRESA","B1_FILIAL","1"})
	aAdd(aTT6,{"SB1","ITEM","PKCOD_ITEM","B1_COD","1"})
	aAdd(aTT6,{"SB1","ITEM","DEN_ITEM","B1_DESC","1"})
	aAdd(aTT6,{"SB1","ITEM","IES_TIP_ITEM","B1_TIPO","1"})
	aAdd(aTT6,{"SB1","ITEM","COD_UNID_MED","B1_UM","1"})
	aAdd(aTT6,{"SB1","ITEM","PES_UNIT","B1_PESBRU","1"})
	aAdd(aTT6,{"SB1","ITEM","COD_LOCAL_ESTOQ","B1_LOCPAD","1"}) //Tamanho 10 no Logix e 2 no protheus
	aAdd(aTT6,{"SB1","ITEM","GRU_CTR_ESTOQ","B1_GRUPO","1"})
	aAdd(aTT6,{"SB1","ITEM","IES_CTR_LOTE","B1_RASTRO","1"})
	//aAdd(aTT6,{"SB1","ITEM","01","B1_LOCPAD","2"})
	aAdd(aTT6,{"SB1","ITEM","'M'","B1_TIPCONV","2"})
	aAdd(aTT6,{"SB1","ITEM","'1'","B1_MCUSTD","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_TIPODEC","2"})
	aAdd(aTT6,{"SB1","ITEM","DDATABASE","B1_UREV","3"})
	aAdd(aTT6,{"SB1","ITEM","DDATABASE","B1_DATREF","3"})
	aAdd(aTT6,{"SB1","ITEM","'S'","B1_MRP","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_IMPORT","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_ANUENTE","2"})
	aAdd(aTT6,{"SB1","ITEM","'M'","B1_TIPOCQ","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_SOLICIT","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_DESPIMP","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_AGREGCU","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_INSS","2"})
	aAdd(aTT6,{"SB1","ITEM","'1'","B1_FLAGSUG","2"})
	aAdd(aTT6,{"SB1","ITEM","'1'","B1_CLASSVE","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_MIDIA","2"})
	aAdd(aTT6,{"SB1","ITEM","'0'","B1_ENVOBR","2"})
	aAdd(aTT6,{"SB1","ITEM","1","B1_QTDSER","2"})
	aAdd(aTT6,{"SB1","ITEM","'S'","B1_ATIVO","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_CPOTENC","2"})
	aAdd(aTT6,{"SB1","ITEM","'1'","B1_USAFEFO","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_MSBLQL","2"})
	//aAdd(aTT6,{"SB1","ITEM","'0'","B1_CMICRS","2"})
	aAdd(aTT6,{"SB1","ITEM","'3'","B1_ESCRIPI","2"})
	aAdd(aTT6,{"SB1","ITEM","'P'","B1_PRODSBP","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_PIS","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_CSLL","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_COFINS","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_FETHAB","2"})
	aAdd(aTT6,{"SB1","ITEM","'2'","B1_GARANT","2"})
	aAdd(aTT6,{"SB1","ITEM","'N'","B1_LOCALIZ","2"})	
	aAdd(aTT6,{"SB1","ITEM","COD_CLA_FISC","B1_POSIPI","1"}) //Campo utilizado pelo Fiscal


	//Integração Custo Médio
	aAdd(aTT6,{"SB2","ITEM_CUSTO","PKCOD_EMPRESA","B2_FILIAL","1"})
	aAdd(aTT6,{"SB2","ITEM_CUSTO","PKCOD_ITEM","B2_COD","1"})
	aAdd(aTT6,{"SB2","ITEM_CUSTO","CUS_UNIT_MEDIO","B2_CM1","1"})
	aAdd(aTT6,{"SB2","ITEM_CUSTO","DATA_INICIAL","B2_XDTINI","1"})
	aAdd(aTT6,{"SB2","ITEM_CUSTO","DATA_FINAL","B2_XDTFIN","1"})
	aAdd(aTT6,{"SB2","ITEM_CUSTO","01","B2_LOCAL","1"})
		
	//Integração com Fornecedor
	//aAdd(aTT6,{"SA2","FORNECEDOR","","A2_FILIAL","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","PKCOD_FORNECEDOR","A2_COD","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","'01'","A2_LOJA","2"})
	aAdd(aTT6,{"SA2","FORNECEDOR","RAZ_SOCIAL","A2_NOME","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","RAZ_SOCIAL_REDUZ","A2_NREDUZ","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","END_FORNEC","A2_END","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","COD_CIDADE","A2_MUN","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","COD_UNI_FEDER","A2_EST","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","DEN_BAIRRO","A2_BAIRRO","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","IES_FIS_JURIDICA","A2_TIPO","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","NUM_CGC_CPF","A2_CGC","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","NUM_TELEFONE","A2_TEL","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","NUM_FAX","A2_FAX","1"})
	aAdd(aTT6,{"SA2","FORNECEDOR","COD_CEP","A2_CEP","1"})
	
	//Integração Recurso
	aAdd(aTT6,{"SH1","RECURSO","PKCOD_EMPRESA","H1_FILIAL","1"})
	aAdd(aTT6,{"SH1","RECURSO","PKCOD_RECUR","H1_CODIGO","1"})
	aAdd(aTT6,{"SH1","RECURSO","DEN_RECUR","H1_DESCRI","1"})
	//aAdd(aTT6,{"SH1","RECURSO","","H1_CCUSTO","1"})
	//aAdd(aTT6,{"SH1","RECURSO","","H1_CALEND","1"})

	//Integração Grupo de Produto
	aAdd(aTT6,{"SBM","GRUPO_CTR_ESTOQ","PKCOD_EMPRESA","BM_FILIAL","1"})
	aAdd(aTT6,{"SBM","GRUPO_CTR_ESTOQ","PKGRU_CTR_ESTOQ","BM_GRUPO","1"})
	aAdd(aTT6,{"SBM","GRUPO_CTR_ESTOQ","DEN_GRU_CTR_ESTOQ","BM_DESC","1"})
	//aAdd(aTT6,{"SBM","GRUPO_CTR_ESTOQ","'1'","BM_PROOR","2"})

	
	/*
	aAdd(aTT6,{"","","","",""})
	aAdd(aTT6,{"","","","",""})
	aAdd(aTT6,{"","","","",""})
	aAdd(aTT6,{"","","","",""})
	aAdd(aTT6,{"","","","",""})
	*/
	//TT6_FILIAL+TT6_LOGIX+TT6_PROTHE+TT6_DE+TT6_PARA
	For nTT6 := 1 To Len(aTT6)
		dbSelectArea("TT6")
		dbSetOrder(1)
		If !dbSeek(xFilial("TT6")+UPPER(PADR(aTT6[nTT6][2],LEN(TT6->TT6_LOGIX)))+;
									UPPER(aTT6[nTT6][1])+UPPER(PADR(aTT6[nTT6][3],LEN(TT6->TT6_DE)))+;
									UPPER(PADR(aTT6[nTT6][4],LEN(TT6->TT6_PARA))))
			RecLock("TT6",.T.)
			TT6->TT6_FILIAL := xFilial("TT6")
			TT6->TT6_PROTHE := UPPER(aTT6[nTT6][1])
			TT6->TT6_LOGIX  := UPPER(aTT6[nTT6][2])
			TT6->TT6_DE     := UPPER(aTT6[nTT6][3])
			TT6->TT6_PARA   := UPPER(aTT6[nTT6][4])
			TT6->TT6_ORIGEM := UPPER(aTT6[nTT6][5])
			MsUnLock()
		EndIf
	
	Next nTT6
Return .T.
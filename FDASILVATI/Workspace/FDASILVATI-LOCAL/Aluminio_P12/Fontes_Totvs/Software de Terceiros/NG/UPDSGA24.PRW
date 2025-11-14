#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 2
//-------------------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA24() 
Inclusao de campos do relatorio ibama de Emissoes Gasosas

@Author: Elynton Fellipe Bazzo 
@since: 03/05/2013
@version 110
@return .T.
/*/
//--------------------------------------------------------------------------------
User Function UPDSGA24()
   
	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA24INI() }
	Local nVersao := UPDVERSAO

	NGCriaUpd( cModulo,bPrepar,nVersao )

Return
//-------------------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA24INI() 
Funcao que carrega variaveis para alteracao do dicionario.

@Author: Elynton Fellipe Bazzo 
@since: 03/05/2013
@version 110
@return .T.
/*/
//--------------------------------------------------------------------------------
Static Function UPDSGA24INI()

	//----------------
	//ºPREPARANDO SX2
	//----------------
	aSX2 := {}	
	aAdd(aSX2,{"TED",Nil,STR0655,STR0655,STR0655,"E","TED_FILIAL+TED_ANO+TED_TIPO"							  }) // "Fontes Energéticas"
	aAdd(aSX2,{"TEE",Nil,STR0656,STR0656,STR0656,"C","TEE_FILIAL+TEE_CODIGO"								  }) //"Fontes Poluídoras"
	aAdd(aSX2,{"TEF",Nil,STR0657,STR0657,STR0657,"C","TEF_FILIAL+TEF_CODIGO"								  }) //"Equipamentos de Controle"
	aAdd(aSX2,{"TEG",Nil,STR0658,STR0658,STR0658,"C","TEG_FILIAL+TEG_CODIGO"								  }) //"Poluentes"
	aAdd(aSX2,{"TEH",Nil,STR0659,STR0659,STR0659,"E","TEH_FILIAL+TEH_ANO+TEH_CODIGO"						  }) //"Unidades Poluídoras"
	aAdd(aSX2,{"TEI",Nil,STR0660,STR0660,STR0660,"E","TEI_FILIAL+TEI_ANO+TEI_CODUNI+TEI_CODPOL+DTOS(TEI_DATA)"}) //"Ocorrências de Poluentes" 

	//------------------
	//ºPREPARANDO SIX 
	//------------------
	aSIX := {}
	aAdd(aSix,{"TED","1","TED_FILIAL+TED_ANO+TED_TIPO",STR0661,STR0661,STR0661,"S","S"}) //"Ano + Tipo"

	aAdd(aSix,{"TEE","1","TEE_FILIAL+TEE_CODIGO",STR0016,STR0016,STR0016,"S","S"}) //"Código"
	aAdd(aSix,{"TEE","2","TEE_FILIAL+TEE_DESCRI",STR0050,STR0050,STR0050,"S","S"}) //"Descrição"

	aAdd(aSix,{"TEF","1","TEF_FILIAL+TEF_CODIGO",STR0016,STR0016,STR0016,"S","S"}) //"Código"
	aAdd(aSix,{"TEF","2","TEF_FILIAL+TEF_DESCRI",STR0050,STR0050,STR0050,"S","S"}) //"Descrição"

	aAdd(aSix,{"TEG","1","TEG_FILIAL+TEG_CODIGO",STR0016,STR0016,STR0016,"S","S"}) //"Código"
	aAdd(aSix,{"TEG","2","TEG_FILIAL+TEG_DESCRI",STR0050,STR0050,STR0050,"S","S"}) //"Descrição"

	aAdd(aSix,{"TEH","1","TEH_FILIAL+TEH_ANO+TEH_CODIGO",STR0662,STR0662,STR0662,"S","S"})  //"Ano + Código"
	aAdd(aSix,{"TEH","2","TEH_FILIAL+TEH_DESCRI",STR0050,STR0050,STR0050,"S","S"		}) 			//"Descrição"
	aAdd(aSix,{"TEH","3","TEH_FILIAL+TEH_ANO+TEH_FONPOL",STR0663,STR0663,STR0663,"S","S"})  //"Ano + Fonte Polui."

	aAdd(aSix,{"TEI","1","TEI_FILIAL+TEI_ANO+TEI_CODUNI+TEI_CODPOL+DTOS(TEI_DATA)",STR0664,STR0664,STR0664,"S","S"})  //"Ano + Unidade Pol. + Poluente + Data"
	
	//----------------
	//ºPREPARANDO SX3
	//---------------- 
	aSX3 := {}		
	aAdd(aSX3,{	'TED',Nil,'TED_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'NaoVazio()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'Str(Year(dDataBase),4)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_TIPO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0062,STR0062,STR0062,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0062,STR0062,STR0062,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'#SGAA690BOX()','#SGAA690BOX()','#SGAA690BOX()',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_BRWTIP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0062,STR0062,STR0062,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0062,STR0062,STR0062,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SGAA690BOX(TED->TED_TIPO)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_AUTGER','N',24,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0665,STR0665,STR0665,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0665,STR0665,STR0665,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999,999,999,999,999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_AUTGER")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_REDPUB','N',24,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0666,STR0666,STR0666,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0666,STR0666,STR0666,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999,999,999,999,999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_REDPUB")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TED',Nil,'TED_TEENXO','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0667,STR0667,STR0667,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0667,STR0667,STR0667,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_TEENXO")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_TENITR','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0668,STR0668,STR0668,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0668,STR0668,STR0668,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_TENITR")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_TECINZ','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0669,STR0669,STR0669,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0669,STR0669,STR0669,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_TECINZ")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TED',Nil,'TED_QTCONS','N',19,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0670,STR0670,STR0670,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0670,STR0670,STR0670,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9,999,999,999,999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA690WHEN("TED_QTCONS")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//-----------------
	//ºTEE - FONTE POL
	//-----------------	
	aAdd(aSX3,{	'TEE',Nil,'TEE_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEE',Nil,'TEE_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0016,STR0016,STR0016,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistChav("TEE",M->TEE_CODIGO) .and. FreeForUse("TEE")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TEE","TEE_CODIGO"),TEE->TEE_CODIGO)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEE',Nil,'TEE_DESCRI','C',50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//------------------
	//ºTEF - EPQTO CON
	//------------------	
	aAdd(aSX3,{	'TEF',Nil,'TEF_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEF',Nil,'TEF_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0016,STR0016,STR0016,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistChav("TEF",M->TEF_CODIGO) .and. FreeForUse("TEF")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TEF","TEF_CODIGO"),TEF->TEF_CODIGO)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEF',Nil,'TEF_DESCRI','C',50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//----------------
	//ºTEG - POLUENTES
	//----------------
	aAdd(aSX3,{	'TEG',Nil,'TEG_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEG',Nil,'TEG_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0016,STR0016,STR0016,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistChav("TEG",M->TEG_CODIGO) .and. FreeForUse("TEG")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TEG","TEG_CODIGO"),TEG->TEG_CODIGO)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEG',Nil,'TEG_DESCRI','C',50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----------------
	//ºTEH - UNID POL 
	//-----------------
	//
	//FOLDER 1
	//
	aAdd(aSX3,{	'TEH',Nil,'TEH_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'Str(Year(dDataBase),4)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_CODIGO','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0016,STR0016,STR0016,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistChav("TEH",M->TEH_ANO+M->TEH_CODIGO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEH',Nil,'TEH_DESCRI','C',50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_FONPOL','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0671,STR0671,STR0671,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0671,STR0671,STR0671,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEE",M->TEH_FONPOL)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TEE',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_DESFON','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0672,STR0672,STR0672,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0672,STR0672,STR0672,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TEE->(VDISP(M->TEH_FONPOL,"TEE->TEE_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TEE->(VDISP(TEH->TEH_FONPOL,"TEE->TEE_DESCRI"))','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEH',Nil,'TEH_CAPNOM','N',11,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0673,STR0673,STR0673,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0673,STR0673,STR0673,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9,999,999.999',;//Picture
					'NaoVazio() .and. Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEH',Nil,'TEH_FUNDIA','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0674,STR0674,STR0674,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0674,STR0674,STR0674,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'NaoVazio() .and. Positivo() .and. M->TEH_FUNDIA < 25',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEH',Nil,'TEH_EQTCON','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0675,STR0675,STR0675,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0675,STR0675,STR0675,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEF",M->TEH_EQTCON)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TEF',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_DESEQT','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0676,STR0676,STR0676,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0676,STR0676,STR0676,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TEF->(VDISP(M->TEH_EQTCON,"TEF->TEF_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TEF->(VDISP(TEH->TEH_EQTCON,"TEF->TEF_DESCRI"))','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_POSCHA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0677,STR0677,STR0677,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0677,STR0677,STR0677,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"2",TEH->TEH_POSCHA)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0679,;//Box Port.
					STR0679,;//Box Esp.
					STR0679,;//Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_TIPEMI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0678,STR0678,STR0678,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0678,STR0678,STR0678,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0680,;//Box Port.
					STR0680,;//Box Esp.
					STR0680,;//Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//----------
	//FOLDER 2
	//----------
	aAdd(aSX3,{	'TEH',Nil,'TEH_ALTITU','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0681,STR0681,STR0681,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0681,STR0681,STR0681,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_ALTITU")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_ALTURA','N',7,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0682,STR0682,STR0682,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0682,STR0682,STR0682,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_ALTURA")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_TMPGAS','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0683,STR0683,STR0683,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0683,STR0683,STR0683,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_TMPGAS")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_DIAINT','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0684,STR0684,STR0684,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0684,STR0684,STR0684,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_DIAINT")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_VAZGAS','N',7,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0685,STR0685,STR0685,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0685,STR0685,STR0685,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_VAZGAS")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----------
	//FOLDER 3
	//-----------
	aAdd(aSX3,{	'TEH',Nil,'TEH_LATGRA','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0686,STR0686,STR0686,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0686,STR0686,STR0686,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LATGRA")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LATMIN','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0687,STR0687,STR0687,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0687,STR0687,STR0687,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LATMIN")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LATSEG','N',4,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0688,STR0688,STR0688,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0688,STR0688,STR0688,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99.9',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LATSEG")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LATTIP','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0689,STR0689,STR0689,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0689,STR0689,STR0689,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0690,STR0690,STR0690,;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LATTIP")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LONGRA','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0691,STR0691,STR0691,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0691,STR0691,STR0691,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LONGRA")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LONMIN','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0692,STR0692,STR0692,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0692,STR0692,STR0692,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LONMIN")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEH',Nil,'TEH_LONSEG','N',4,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0693,STR0693,STR0693,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0693,STR0693,STR0693,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99.9',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA730WHEN("TEH_LONSEG")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----------------
	//ºTEI - UNID POL 
	//-----------------
	aAdd(aSX3,{	'TEI',Nil,'TEI_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_CODUNI','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0582,STR0582,STR0582,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0582,STR0582,STR0582,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEH",M->TEI_CODUNI)',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_CODPOL','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0602,STR0602,STR0602,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0602,STR0602,STR0602,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEG",M->TEI_CODPOL)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TEG',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_DESPOL','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TEG->(VDISP(TEI->TEI_CODPOL,"TEG->TEG_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TEG->(VDISP(TEI->TEI_CODPOL,"TEG->TEG_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0074,STR0074,STR0074,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'SGAA730VLD()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_QUANTI','N',8,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0603,STR0603,STR0603,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0603,STR0603,STR0603,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_UNIDAD','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0604,STR0604,STR0604,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0604,STR0604,STR0604,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SAH',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'ExistCpo("SAH",M->TEI_UNIDAD)',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_METODO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0605,STR0605,STR0605,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0605,STR0605,STR0605,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0606,;//Box Port.
					STR0606,;//Box Esp.
					STR0606,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_IDMETO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0607,STR0607,STR0607,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0607,STR0607,STR0607,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TA0",M->TEI_IDMETO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_CONSIG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0608,STR0608,STR0608,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0608,STR0608,STR0608,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0679,;//Box Port.
					STR0679,;//Box Esp.
					STR0679,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEI',Nil,'TEI_JUSSIG','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0609,STR0609,STR0609,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0609,STR0609,STR0609,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----------------
	//ºPREPARANDO SX7
	//-----------------
	aSX7 := {}
	aAdd(aSX7,{'TEH_FONPOL','001','TEE->TEE_DESCRI','TEH_DESFON','P','S','TEE', 1,'xFilial("TEE")+M->TEH_FONPOL','','S'})
	aAdd(aSX7,{'TEH_EQTCON','001','TEF->TEF_DESCRI','TEH_DESEQT','P','S','TEF', 1,'xFilial("TEF")+M->TEH_EQTCON','','S'})
	
	aAdd(aSX7,{'TEI_CODPOL','001','TEG->TEG_DESCRI','TEI_DESPOL','P','S','TEG', 1,'xFilial("TEG")+M->TEI_CODPOL','','S'})

	//---------------
	//ºPREPARANDO SX9
	//----------------
	aSX9 := {}
	aADD(aSX9, {"TEE","001","TEH","TEE_CODIGO","TEH_FONPOL","U","1","N"," ","S","S"					})
	aADD(aSX9, {"TEF","001","TEH","TEF_CODIGO","TEH_EQTCON","U","1","N"," ","S","S"					})
	aADD(aSX9, {"TEG","001","TEI","TEG_CODIGO","TEI_CODPOL","U","1","N"," ","S","S"					})
	aADD(aSX9, {"TEH","001","TEI","TEH_ANO+TEH_CODIGO","TEI_ANO+TEI_CODUNI","U","1","N"," ","S","S"	})
	aADD(aSX9, {"TA0","   ","TEI","TA0_CODLEG","TEI_IDMETO","U","1","N"," ","S","S"					})
	aADD(aSX9, {"SAH","   ","TEI","AH_UNIMED" ,"TEI_UNIDAD","U","1","N"," ","S","S"					})
			
	//-----------------
	//ºPREPARANDO SXA
	//-----------------
	aSXA := {}
	aAdd(aSXA,{"TEH","1",STR0610,STR0610,STR0610,"U"}) //"Dados Gerais"
	aAdd(aSXA,{"TEH","2",STR0694,STR0694,STR0694,"U"}) //"Dados da Chaminé"
	aAdd(aSXA,{"TEH","3",STR0695,STR0695,STR0695,"U"}) //"Coordenadas Chaminé"

	//------------------
	//ºPREPARANDO SXB
	//-------------------
	aSXB := {}
	aADD(aSXB,{"TEE","1","01","DB",STR0696 ,STR0696 ,STR0696 ,"TEE"				}) //"Fontes Poluidoras"
	aADD(aSXB,{"TEE","2","01","01",STR0016 ,STR0016 ,STR0016 ,"   "				}) //"Código"
	aADD(aSXB,{"TEE","2","02","02",STR0050 ,STR0050 ,STR0050 ,"   "				}) //"Descrição"
	aADD(aSXB,{"TEE","3","01","01",STR0614 ,STR0614 ,STR0614 ,"01"				}) //"Cadastra Novo"
	aADD(aSXB,{"TEE","4","01","01",STR0016 ,STR0016	,STR0016 ,"TEE_CODIGO"		}) //"Código"
	aADD(aSXB,{"TEE","4","01","02",STR0050 ,STR0050 ,STR0050 ,"TEE_DESCRI"		}) //"Descrição"
	aADD(aSXB,{"TEE","4","02","01",STR0050 ,STR0050	,STR0050 ,"TEE_DESCRI"		}) //"Descrição"
	aADD(aSXB,{"TEE","4","02","02",STR0016 ,STR0016	,STR0016 ,"TEE_CODIGO"		}) //"Código"
	aADD(aSXB,{"TEE","5","01","  "," "	   ," "		," "	 ,"TEE->TEE_CODIGO"	})

	aADD(aSXB,{"TEF","1","01","DB",STR0657 ,STR0657 ,STR0657 ,"TEF"		   		}) //"Equipamentos de Controle"
	aADD(aSXB,{"TEF","2","01","01",STR0016 ,STR0016	,STR0016 ,"   "		   		}) //"Código"
	aADD(aSXB,{"TEF","2","02","02",STR0050 ,STR0050 ,STR0050 ,"   "		   		}) //"Descrição"
	aADD(aSXB,{"TEF","3","01","01",STR0614 ,STR0614	,STR0614 ,"01"		   		}) //"Cadastra Novo"
	aADD(aSXB,{"TEF","4","01","01",STR0016 ,STR0016	,STR0016 ,"TEF_CODIGO" 		}) //"Código"
	aADD(aSXB,{"TEF","4","01","02",STR0050 ,STR0050	,STR0050 ,"TEF_DESCRI" 		}) //"Descrição"
	aADD(aSXB,{"TEF","4","02","01",STR0050 ,STR0050	,STR0050 ,"TEF_DESCRI" 		}) //"Descrição"
	aADD(aSXB,{"TEF","4","02","02",STR0016 ,STR0016	,STR0016 ,"TEF_CODIGO"		}) //"Código"
	aADD(aSXB,{"TEF","5","01","  "," "	   ," "		," "	 ,"TEF->TEF_CODIGO"	})
	
	aADD(aSXB,{"TEG","1","01","DB",STR0658 ,STR0658 ,STR0658 ,"TEG"				}) //"Poluentes"
	aADD(aSXB,{"TEG","2","01","01",STR0016 ,STR0016	,STR0016 ,"   "				}) //"Código"
	aADD(aSXB,{"TEG","2","02","02",STR0050 ,STR0050	,STR0050 ,"   "				}) //"Descrição"
	aADD(aSXB,{"TEG","3","01","01",STR0614 ,STR0614	,STR0614 ,"01"				}) //"Cadastra Novo"
	aADD(aSXB,{"TEG","4","01","01",STR0016 ,STR0016	,STR0016 ,"TEG_CODIGO"		}) //"Código"
	aADD(aSXB,{"TEG","4","01","02",STR0050 ,STR0050	,STR0050 ,"TEG_DESCRI"		}) //"Descrição"
	aADD(aSXB,{"TEG","4","02","01",STR0050 ,STR0050	,STR0050 ,"TEG_DESCRI"		}) //"Descrição"
	aADD(aSXB,{"TEG","4","02","02",STR0016 ,STR0016	,STR0016 ,"TEG_CODIGO"		}) //"Código"
	aADD(aSXB,{"TEG","5","01","  "," "     ," "		," "	 ,"TEG->TEG_CODIGO"	})
	
	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aHelp := {}
	aAdd(aHelp,{"TED_FILIAL",STR0747}) //"Filial de cadastro."	
	aAdd(aHelp,{"TED_ANO"	,STR0842}) //"Ano de cadastro da Fonte Energética."
	aAdd(aHelp,{"TED_TIPO"	,STR0843}) //"Tipo da Fonte Energética."
	aAdd(aHelp,{"TED_BRWTIP",STR0843}) //"Tipo da Fonte Energética."  
	aAdd(aHelp,{"TED_AUTGER",STR0844}) //"Auto-Ger. % da Fonte Energética."
	aAdd(aHelp,{"TED_REDPUB",STR0845}) //"Rede Pública % da Fonte Energética."
	aAdd(aHelp,{"TED_TEENXO",STR0846}) //"Teor Enxofre % da Fonte Energética."
	aAdd(aHelp,{"TED_TENITR",STR0847}) //"Teor Nitrogênio % da Fonte Energética."
	aAdd(aHelp,{"TED_TECINZ",STR0848}) //"Teor Cinzas % da Fonte Energética."
	aAdd(aHelp,{"TED_QTCONS",STR0849}) //"Quantidade Consumo da Fonte Energética."
	
	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aAdd(aHelp,{"TEE_FILIAL",STR0747}) //"Filial de cadastro."	
	aAdd(aHelp,{"TEE_CODIGO",STR0839}) //"Código da Fonte Poluidora."
	aAdd(aHelp,{"TEE_DESCRI",STR0810}) //"Descrição da Fonte Poluidora."
	
	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aAdd(aHelp,{"TEF_FILIAL",STR0747}) //"Filial de cadastro."	
	aAdd(aHelp,{"TEF_CODIGO",STR0840}) //"Código do Equipamento de Controle."
	aAdd(aHelp,{"TEF_DESCRI",STR0841}) //"Descrição do Equipamento de Controle."
 	
	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aAdd(aHelp,{"TEG_FILIAL",STR0747}) //"Filial de cadastro."	
	aAdd(aHelp,{"TEG_CODIGO",STR0644}) //"Código do Poluente." 
	aAdd(aHelp,{"TEG_DESCRI",STR0645}) //"Descrição do Poluente." 	

	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aAdd(aHelp,{"TEH_FILIAL",STR0747}) //"Filial de cadastro."	
	aAdd(aHelp,{"TEH_ANO"	,STR0806}) //"Ano da Unidade Poluidora."
	aAdd(aHelp,{"TEH_CODIGO",STR0807}) //"Código da Unidade Poluidora."
	aAdd(aHelp,{"TEH_DESCRI",STR0808}) //"Descrição da Unidade Poluidora."
	aAdd(aHelp,{"TEH_FONPOL",STR0809}) //"Fonte Poluidora."
	aAdd(aHelp,{"TEH_DESFON",STR0810}) //"Descrição da Fonte Poluidora."
	aAdd(aHelp,{"TEH_CAPNOM",STR0811}) //"Capacidade Nominal da Unidade Poluidora."
	aAdd(aHelp,{"TEH_FUNDIA",STR0812}) //"Funcionamento Diário da Unidade Poluidora."
	aAdd(aHelp,{"TEH_EQTCON",STR0813}) //"Equipamento de Controle da Unidade Poluidora."
	aAdd(aHelp,{"TEH_DESEQT",STR0814}) //"Descrição do equipamento da Unidade Poluidora."
	aAdd(aHelp,{"TEH_POSCHA",STR0815+CRLF+STR0984+CRLF+STR0985}) //"Tem chaminé ?."
	aAdd(aHelp,{"TEH_TIPEMI",STR0816+CRLF+STR0986+CRLF+STR0987+CRLF+STR0988}) //"Tipo de Emissão da Unidade Poluidora."
	aAdd(aHelp,{"TEH_ALTITU",STR0817}) //"Altitude(m) da Unidade Poluidora."
	aAdd(aHelp,{"TEH_ALTURA",STR0818}) //"Altura(m) da Unidade Poluidora."
	aAdd(aHelp,{"TEH_TMPGAS",STR0819}) //"Temperatura Gases da Unidade Poluidora."
	aAdd(aHelp,{"TEH_DIAINT",STR0820}) //"Diâmetro Interno da Unidade Poluidora."
	aAdd(aHelp,{"TEH_VAZGAS",STR0821}) //"Vazão de Gases da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LATGRA",STR0822}) //"Latitude Graus da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LATMIN",STR0823}) //"Latitude Minutos da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LATSEG",STR0824}) //"Latitude Segundos da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LATTIP",STR0825+CRLF+STR0992+CRLF+STR0993}) //"Tipo Latitude da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LONGRA",STR0826}) //"Longitude Graus da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LONMIN",STR0827}) //"Longitude Minutos da Unidade Poluidora."
	aAdd(aHelp,{"TEH_LONSEG",STR0828}) //"Longitude Segundos da Unidade Poluidora."
	
	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aAdd(aHelp,{"TEI_FILIAL",STR0747}) //"Filial de cadastro."
	aAdd(aHelp,{"TEI_ANO"	,STR0829}) //"Ano da Ocorrência Poluidora."
	aAdd(aHelp,{"TEI_CODUNI",STR0830}) //"Código da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_CODPOL",STR0831}) //"Código Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_DESPOL",STR0832}) //"Descrição Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_DATA"	,STR0833}) //"Data Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_QUANTI",STR0834}) //"Quantidade Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_UNIDAD",STR0835}) //"Unidade Medida Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_METODO",STR0836+CRLF+STR0989+CRLF+STR0990+CRLF+STR0991}) //"Método Aferição Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_IDMETO",STR0837}) //"Identificação do Método Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_CONSIG",STR0838+CRLF+STR0984+CRLF+STR0985}) //"Sigilo Poluente da Ocorrência de Poluentes."
	aAdd(aHelp,{"TEI_JUSSIG",STR0839}) //"Justificativa Sigilo Poluente da Ocorrência de Poluentes."

Return
#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDSGA02 ³ Autor ³ Roger Rodrigues	    ³ Data ³10/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de novas tabelas do GEE - Gases do Efeito Estufa    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDSGA02()

	Local cModulo := "SGA"
	Local bPrepar := {|| fSGA02INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fSGA02INI ³ Autor ³ Roger Rodrigues       ³ Data ³10/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDSGA02													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fSGA02INI()
//Define tamanho de campos
Local nTamSAH	:= If((TAMSX3("AH_UNIMED")[1]) > 0,TAMSX3("AH_UNIMED")[1], 2)
Local nTamSB1	:= If((TAMSX3("B1_COD")[1]) > 0,TAMSX3("B1_COD")[1], 15)
Local nTamEst	:= If((TAMSX3("TAF_CODEST")[1]) > 0,TAMSX3("TAF_CODEST")[1], 3)
Local nTamNiv	:= If((TAMSX3("TAF_CODNIV")[1]) > 0,TAMSX3("TAF_CODNIV")[1], 3)
Local nTamD3OP  := If((TAMSX3("D3_OP")[1]) > 0,TAMSX3("D3_OP")[1], 13)
Local nTamSTJ   := If((TAMSX3("TJ_ORDEM")[1]) > 0,TAMSX3("TJ_ORDEM")[1], 6)

***************************************************
// -- Alteracao do SX2
***************************************************
aSX2 := {}
aAdd(aSX2,{"TD0",Nil,STR0635,STR0635,STR0635,"E","TD0_FILIAL+TD0_CODIGO","E","E"})//"GASES DO EFEITO ESTUFA"##"GASES DO EFEITO ESTUFA"##"GASES DO EFEITO ESTUFA"

aAdd(aSX2,{"TD1",Nil,STR0641,STR0641,STR0641,"E","TD1_FILIAL+TD1_CODIGO","E","E"})//"FONTES DE EMISSÃO"##"FONTES DE EMISSÃO"##"FONTES DE EMISSÃO"

aAdd(aSX2,{"TD2",Nil,STR0648,STR0648,;//"PRODUTOS GERADORES DE GASES"##"PRODUTOS GERADORES DE GASES"
					 STR0648,"E","TD2_FILIAL+TD2_CODPRO","E","E"})//"PRODUTOS GERADORES DE GASES"

aAdd(aSX2,{"TD3",Nil,STR0649,STR0649,STR0649,;//"LOCAIS DE CONSUMO"##"LOCAIS DE CONSUMO"##"LOCAIS DE CONSUMO"
											"E","TD3_FILIAL+TD3_CODPRO+TD3_ESTRUT+TD3_CODNIV","E","E"})

aAdd(aSX2,{"TD4",Nil,STR0650,STR0650,;//"GASES GERADOS PELO PRODUTO"##"GASES GERADOS PELO PRODUTO"
					 STR0650,"E","TD4_FILIAL+TD4_CODPRO+TD4_CODGAS","E","E"})//"GASES GERADOS PELO PRODUTO"

aAdd(aSX2,{"TD5",Nil,STR0651,STR0651,;//"FONTES GERADORAS DE GASES"##"FONTES GERADORAS DE GASES"
					 STR0651,"E","TD5_FILIAL+TD5_CODPRO+TD5_ESTRUT+TD5_CODNIV+TD5_CODFON","E","E"})//"FONTES GERADORAS DE GASES"

aAdd(aSX2,{"TD6",Nil,STR0673,STR0673,STR0673,;//"HISTÓRICO LOCAIS DE CONSUMO"##"HISTÓRICO LOCAIS DE CONSUMO"##"HISTÓRICO LOCAIS DE CONSUMO"
											"E","TD6_FILIAL+TD6_CODPRO+TD6_ESTRUT+TD6_CODNIV+DTOS(TD6_DATA)+TD6_HORA","E","E"})

aAdd(aSX2,{"TD7",Nil,STR0674,STR0674,;//"HIST. GASES GER. PELO PROD."##"HIST. GASES GER. PELO PROD."##
					 STR0674,"E","TD7_FILIAL+TD7_CODPRO+TD7_CODGAS+DTOS(TD7_DATA)+TD7_HORA","E","E"})//"HIST. GASES GER. PELO PROD."

aAdd(aSX2,{"TD8",Nil,STR0675,STR0675,;//"HIST. FONTES GER. DE GASES"##"HIST. FONTES GER. DE GASES"
					 STR0675,"E","TD8_FILIAL+TD8_CODPRO+TD8_ESTRUT+TD8_CODNIV+TD8_CODFON+DTOS(TD8_DATA)+TD8_HORA","E","E"})//"HIST. FONTES GER. DE GASES"

aAdd(aSX2,{"TD9",Nil,STR0686,STR0686,STR0686,;//"OCORRÊNCIA DO GEE"##"OCORRÊNCIA DO GEE"##"OCORRÊNCIA DO GEE"
					"E","TD9_FILIAL+TD9_CODIGO","E","E"})
					 
aAdd(aSX2,{"TDA",Nil,STR0687,STR0687,;//"GASES GERADOS PELA OCORRÊNCIA"##"GASES GERADOS PELA OCORRÊNCIA"
					 STR0687,"E","TDA_FILIAL+TDA_CODOCO+TDA_CODGAS","E","E"})//"GASES GERADOS PELA OCORRÊNCIA"
					 
					 					 
***************************************************
// -- Alteracao do SIX
***************************************************
aSix := {}

aAdd(aSix,{"TD0","1","TD0_FILIAL+TD0_CODIGO",STR0636,STR0636,STR0636,"S","S"})//"Código Gás"##"Código Gás"##"Código Gás"
aAdd(aSix,{"TD0","2","TD0_FILIAL+TD0_DESCRI",STR0111,STR0111,STR0111,"S","S"})//"Descrição"##"Descrição##"Descrição"

aAdd(aSix,{"TD1","1","TD1_FILIAL+TD1_CODIGO",STR0642,STR0642,STR0642,"S","S"})//"Código Fonte"##"Código Fonte"##"Código Fonte"
aAdd(aSix,{"TD1","2","TD1_FILIAL+TD1_DESCRI",STR0111,STR0111,STR0111,"S","S"})//"Descrição"##"Descrição##"Descrição"

aAdd(aSix,{"TD2","1","TD2_FILIAL+TD2_CODPRO",STR0652,STR0652,STR0652,"S","S"})//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"

aAdd(aSix,{"TD3","1","TD3_FILIAL+TD3_CODPRO+TD3_ESTRUT+TD3_CODNIV",STR0653,;//"Cód. Produto + Estrutura + Nível"
									STR0653,STR0653,"S","S"})//"Cód. Produto + Estrutura + Nível"##"Cód. Produto + Estrutura + Nível"

aAdd(aSix,{"TD4","1","TD4_FILIAL+TD4_CODPRO+TD4_CODGAS",STR0654,STR0654,;//"Cód. Produto + Código Gás"##"Cód. Produto + Código Gás"
																				STR0654,"S","S"})//"Cód. Produto + Código Gás"

aAdd(aSix,{"TD5","1","TD5_FILIAL+TD5_CODPRO+TD5_ESTRUT+TD5_CODNIV+TD5_CODFON",;
					STR0706,STR0706,;//"Cód. Produto + Estrutura + Nível + Código Fonte"##"Cód. Produto + Estrutura + Nível + Código Fonte"
					STR0706,"S","S"})//"Cód. Produto + Estrutura + Nível + Código Fonte"

aAdd(aSix,{"TD6","1","TD6_FILIAL+TD6_CODPRO+TD6_ESTRUT+TD6_CODNIV+DTOS(TD6_DATA)+TD6_HORA",;
					STR0676,;//"Cód. Produto + Data Alter. + Hora Alter. + Estrutura + Nível"
					STR0676,;//"Cód. Produto + Data Alter. + Hora Alter. + Estrutura + Nível"
					STR0676,"S","S"})//"Cód. Produto + Data Alter. + Hora Alter. + Estrutura + Nível"

aAdd(aSix,{"TD6","2","TD6_FILIAL+TD6_CODPRO+DTOS(TD6_DATA)+TD6_HORA",;
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,"S","S"})//"Cód. Produto + Data Alter. + Hora Alter."
					
aAdd(aSix,{"TD7","1","TD7_FILIAL+TD7_CODPRO+TD7_CODGAS+DTOS(TD7_DATA)+TD7_HORA",;
					STR0677,;//"Cód. Produto + Código Gás + Data Alter. + Hora Alter."
					STR0677,;//"Cód. Produto + Código Gás + Data Alter. + Hora Alter."
					STR0677,"S","S"})//"Cód. Produto + Código Gás + Data Alter. + Hora Alter."

aAdd(aSix,{"TD7","2","TD7_FILIAL+TD7_CODPRO+DTOS(TD7_DATA)+TD7_HORA",;
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,"S","S"})//"Cód. Produto + Data Alter. + Hora Alter."

aAdd(aSix,{"TD8","1","TD8_FILIAL+TD8_CODPRO+TD8_ESTRUT+TD8_CODNIV+TD8_CODFON+DTOS(TD8_DATA)+TD8_HORA",;
					STR0708,;//"Cód. Produto + Estrutura + Nível + Código Fonte + Data Alter. + Hora Alter."
					STR0708,;//"Cód. Produto + Estrutura + Nível + Código Fonte + Data Alter. + Hora Alter."
					STR0708,"S","S"})//"Cód. Produto + Estrutura + Nível + Código Fonte + Data Alter. + Hora Alter."

aAdd(aSix,{"TD8","2","TD8_FILIAL+TD8_CODPRO+DTOS(TD8_DATA)+TD8_HORA",;
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,;//"Cód. Produto + Data Alter. + Hora Alter."
					STR0707,"S","S"})//"Cód. Produto + Data Alter. + Hora Alter."
					
aAdd(aSix,{"TD9","1","TD9_FILIAL+TD9_CODIGO",STR0688,STR0688,STR0688,"S","S"})//"Ocorrência"##"Ocorrência"##"Ocorrência"

aAdd(aSix,{"TD9","2","TD9_FILIAL+TD9_CODPRO+DTOS(TD9_DATA)+TD9_HORA",STR0689,;//"Produto + Data Ocor. + Hora Ocor."
						STR0689,STR0689,"S","S"})//"Produto + Data Ocor. + Hora Ocor."##"Produto + Data Ocor. + Hora Ocor."

aAdd(aSix,{"TD9","3","TD9_FILIAL+DTOS(TD9_DATA)+TD9_HORA",STR0690,;//"Data Ocor. + Hora Ocor."
						STR0690,STR0690,"S","S"})//"Data Ocor. + Hora Ocor."##"Data Ocor. + Hora Ocor."

aAdd(aSix,{"TD9","4","TD9_FILIAL+TD9_OP",STR0709,STR0709,STR0709,"S","S"})//"Ord Produção"##"Ord Produção"##"Ord Produção"

aAdd(aSix,{"TD9","5","TD9_FILIAL+TD9_ORDEM",STR0710,STR0710,STR0710,"S","S"})//"Ordem Serv."##"Ordem Serv."##"Ordem Serv."
						
aAdd(aSix,{"TDA","1","TDA_FILIAL+TDA_CODOCO+TDA_CODGAS",STR0691,STR0691,;//"Ocorrência + Código Gás"##"Ocorrência + Código Gás"
														STR0691,"S","S"})

aAdd(aSix,{"TDA","2","TDA_FILIAL+TDA_CODGAS+TDA_CODOCO",STR0692,STR0692,;//"Código Gás + Ocorrência"##"Código Gás + Ocorrência"
														STR0692,"S","S"})//"Código Gás + Ocorrência"

***************************************************
// -- Alteracao do SX3
***************************************************
aSX3 := {}

//-----------------------------------//
//TD0 - GASES DO EFEITO ESTUFA       //
//-----------------------------------//
aAdd(aSX3,{	'TD0',Nil,'TD0_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD0',Nil,'TD0_CODIGO','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0636,STR0636,STR0636,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código Gás"##"Código Gás"##"Código Gás"
				STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Gás"##"Código Gás"##"Código Gás"
				'@!',;//Picture
				'ExistChav("TD0",M->TD0_CODIGO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD0',Nil,'TD0_DESCRI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD0',Nil,'TD0_UNIMED','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'ExistCpo("SAH",M->TD0_UNIMED)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SAH',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TD0',Nil,'TD0_OBSERV','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TD0',Nil,'TD0_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TD0->TD0_OBSERV,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

//-----------------------------------//
//TD1 - FONTES DE EMISSAO            //
//-----------------------------------//
aAdd(aSX3,{	'TD1',Nil,'TD1_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD1',Nil,'TD1_CODIGO','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0642,STR0642,STR0642,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				'@!',;//Picture
				'ExistChav("TD1",M->TD1_CODIGO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD1',Nil,'TD1_DESCRI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD1',Nil,'TD1_ESCOPO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0643,STR0643,STR0643,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Escopo"##"Escopo"##"Escopo"
				STR0643,STR0643,STR0643,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Escopo"##"Escopo"##"Escopo"
				'@!',;//Picture
				'Pertence("1234")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(Inclui,"1",TD1->TD1_ESCOPO)',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'1=1;2=2;3=3;4=Adicional','1=1;2=2;3=3;4=Adicional','1=1;2=2;3=3;4=Adicional',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TD1',Nil,'TD1_TIPFON','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0718,STR0718,STR0718,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tipo Fonte"##"Tipo Fonte"##"Tipo Fonte"
				STR0718,STR0718,STR0718,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Tipo Fonte"##"Tipo Fonte"##"Tipo Fonte"
				'@!',;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'1=Móvel;2=Fixa','1=Móvel;2=Fixa','1=Móvel;2=Fixa',;//Box Port.,Box Esp.,Box Ing.
				'','SG460WHEN("TD1_TIPFON")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	'TD1',Nil,'TD1_OBSERV','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TD1',Nil,'TD1_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TD1->TD1_OBSERV,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	

//-----------------------------------//
//TD2 - PRODUTOS GERADORES DE GASES  //
//-----------------------------------//
aAdd(aSX3,{	'TD2',Nil,'TD2_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD2',Nil,'TD2_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD2_CODPRO) .and. ExistChav("TD2",M->TD2_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD2',Nil,'TD2_DESPRO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SB1->(VDISP(M->TD2_CODPRO,"SB1->B1_DESC"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','SB1->(VDISP(TD2->TD2_CODPRO,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD2',Nil,'TD2_UNIPRO','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SB1->(VDISP(M->TD2_CODPRO,"SB1->B1_UM"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','SB1->(VDISP(TD2->TD2_CODPRO,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD2',Nil,'TD2_OBSERV','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TD2',Nil,'TD2_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TD2->TD2_OBSERV,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

//-----------------------------------//
//TD3 - LOCAIS DE CONSUMO            //
//-----------------------------------//
aAdd(aSX3,{	'TD3',Nil,'TD3_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD3',Nil,'TD3_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD2_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD3',Nil,'TD3_ESTRUT','C',nTamEst,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0656,STR0656,STR0656,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Estrutura"##"Estrutura"##"Estrutura"
				STR0656,STR0656,STR0656,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Estrutura"##"Estrutura"##"Estrutura"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD3',Nil,'TD3_CODNIV','C',nTamNiv,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nível"##"Nível"##"Nível"
				STR0657,STR0657,STR0657,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nível"##"Nível"##"Nível"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD3',Nil,'TD3_NOMNIV','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0712,STR0712,STR0712,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Nível"##"Nome Nível"##"Nome Nível"
				STR0712,STR0712,STR0712,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nome Nível"##"Nome Nível"##"Nome Nível"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD3',Nil,'TD3_PORCEN','N',5,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0711,STR0711,STR0711,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				STR0711,STR0711,STR0711,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				'@E 999.9',;//Picture
				'SG470PORC("TD3", M->TD3_PORCEN, .T.)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
//-----------------------------------//
//TD4 - GASES GERADOS PELO PRODUTO   //
//-----------------------------------//
aAdd(aSX3,{	'TD4',Nil,'TD4_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD4',Nil,'TD4_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD4_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD4',Nil,'TD4_CODGAS','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0636,STR0636,STR0636,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código Gás"##"Código Gás"##"Código Gás"
				STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Gás"##"Código Gás"##"Código Gás"
				'@!',;//Picture
				'ExistCpo("TD0",M->TD4_CODGAS)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TD0',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','SG470WHEN("TD4_CODGAS")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD4',Nil,'TD4_DESGAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TD4->TD4_CODGAS,"TD0->TD0_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TD4->TD4_CODGAS,"TD0->TD0_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD4',Nil,'TD4_UNIGAS','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TD4->TD4_CODGAS,"TD0->TD0_UNIMED"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TD4->TD4_CODGAS,"TD0->TD0_UNIMED"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD4',Nil,'TD4_FATOR','N',11,4,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0658,STR0658,STR0658,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fator Emis."##"Fator Emis."##"Fator Emis."
				STR0658,STR0658,STR0658,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Fator Emis."##"Fator Emis."##"Fator Emis."
				'@E 999,999.9999',;//Picture
				'Positivo() .and. NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TD5 - FONTES GERADORAS DE GASES    //
//-----------------------------------//
aAdd(aSX3,{	'TD5',Nil,'TD5_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD5',Nil,'TD5_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD5_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD5',Nil,'TD5_ESTRUT','C',nTamEst,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0656,STR0656,STR0656,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Estrutura"##"Estrutura"##"Estrutura"
				STR0656,STR0656,STR0656,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Estrutura"##"Estrutura"##"Estrutura"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD5',Nil,'TD5_CODNIV','C',nTamNiv,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nível"##"Nível"##"Nível"
				STR0657,STR0657,STR0657,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nível"##"Nível"##"Nível"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD5',Nil,'TD5_CODFON','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0642,STR0642,STR0642,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				'@!',;//Picture
				'ExistCpo("TD1",M->TD5_CODFON)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TD1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','SG470WHEN("TD5_CODFON")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD5',Nil,'TD5_DESFON','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD1->(VDISP(TD5->TD5_CODFON,"TD1->TD1_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD1->(VDISP(TD5->TD5_CODFON,"TD1->TD1_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD5',Nil,'TD5_PORCEN','N',5,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0711,STR0711,STR0711,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				STR0711,STR0711,STR0711,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				'@E 999.9',;//Picture
				'SG470PORC("TD5", M->TD5_PORCEN, .T.)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TD6 - HIST. LOCAIS DE CONSUMO      //
//-----------------------------------//
aAdd(aSX3,{	'TD6',Nil,'TD6_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD6',Nil,'TD6_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD6_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD6',Nil,'TD6_ESTRUT','C',nTamEst,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0656,STR0656,STR0656,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Estrutura"##"Estrutura"##"Estrutura"
				STR0656,STR0656,STR0656,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Estrutura"##"Estrutura"##"Estrutura"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD6',Nil,'TD6_CODNIV','C',nTamNiv,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nível"##"Nível"##"Nível"
				STR0657,STR0657,STR0657,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nível"##"Nível"##"Nível"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD6',Nil,'TD6_NOMNIV','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0712,STR0712,STR0712,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Nível"##"Nome Nível"##"Nome Nível"
				STR0712,STR0712,STR0712,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nome Nível"##"Nome Nível"##"Nome Nível"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD6',Nil,'TD6_PORCEN','N',5,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0711,STR0711,STR0711,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				STR0711,STR0711,STR0711,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				'@E 999.9',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD6',Nil,'TD6_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0679,STR0679,STR0679,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alter."##"Data Alter."##"Data Alter."
				STR0679,STR0679,STR0679,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data Alter."##"Data Alter."##"Data Alter."
				'99/99/9999',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD6',Nil,'TD6_HORA','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0680,STR0680,STR0680,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alter."##"Hora Alter."##"Hora Alter."
				STR0680,STR0680,STR0680,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Hora Alter."##"Hora Alter."##"Hora Alter."
				'99:99:99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD6',Nil,'TD6_OPERAC','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0681,STR0681,STR0681,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Operação"##"Operação"##"Operação"
				STR0681,STR0681,STR0681,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Operação"##"Operação"##"Operação"
				'@!',;//Picture
				'Pertence("123")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0685,;//Box Port.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Esp.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Ing.//"1=Inclusão;2=Alteração;3=Exclusão"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
//-----------------------------------//
//TD7 - HIST. GASES GER. PELO PROD.  //
//-----------------------------------//
aAdd(aSX3,{	'TD7',Nil,'TD7_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD7',Nil,'TD7_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD7_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD7',Nil,'TD7_CODGAS','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0636,STR0636,STR0636,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código Gás"##"Código Gás"##"Código Gás"
				STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Gás"##"Código Gás"##"Código Gás"
				'@!',;//Picture
				'ExistCpo("TD0",M->TD7_CODGAS)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TD0',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD7',Nil,'TD7_DESGAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TD7->TD7_CODGAS,"TD0->TD0_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TD7->TD7_CODGAS,"TD0->TD0_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD7',Nil,'TD7_UNIGAS','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TD7->TD7_CODGAS,"TD0->TD0_UNIMED"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TD7->TD7_CODGAS,"TD0->TD0_UNIMED"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD7',Nil,'TD7_FATOR','N',11,4,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0658,STR0658,STR0658,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fator Emis."##"Fator Emis."##"Fator Emis."
				STR0658,STR0658,STR0658,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Fator Emis."##"Fator Emis."##"Fator Emis."
				'@E 999,999.9999',;//Picture
				'Positivo() .and. NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD7',Nil,'TD7_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0679,STR0679,STR0679,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alter."##"Data Alter."##"Data Alter."
				STR0679,STR0679,STR0679,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data Alter."##"Data Alter."##"Data Alter."
				'99/99/9999',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD7',Nil,'TD7_HORA','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0680,STR0680,STR0680,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alter."##"Hora Alter."##"Hora Alter."
				STR0680,STR0680,STR0680,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Hora Alter."##"Hora Alter."##"Hora Alter."
				'99:99:99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD7',Nil,'TD7_OPERAC','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0681,STR0681,STR0681,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Operação"##"Operação"##"Operação"
				STR0681,STR0681,STR0681,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Operação"##"Operação"##"Operação"
				'@!',;//Picture
				'Pertence("123")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0685,;//Box Port.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Esp.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Ing.//"1=Inclusão;2=Alteração;3=Exclusão"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
//-----------------------------------//
//TD8 - HIST. FONTES GER. DE GASES   //
//-----------------------------------//
aAdd(aSX3,{	'TD8',Nil,'TD8_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD8',Nil,'TD8_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0652,STR0652,STR0652,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
				'@!',;//Picture
				'ExistCpo("SB1",M->TD8_CODPRO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'SB1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD8',Nil,'TD8_ESTRUT','C',nTamEst,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0656,STR0656,STR0656,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Estrutura"##"Estrutura"##"Estrutura"
				STR0656,STR0656,STR0656,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Estrutura"##"Estrutura"##"Estrutura"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD8',Nil,'TD8_CODNIV','C',nTamNiv,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nível"##"Nível"##"Nível"
				STR0657,STR0657,STR0657,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nível"##"Nível"##"Nível"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD8',Nil,'TD8_CODFON','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0642,STR0642,STR0642,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				'@!',;//Picture
				'ExistCpo("TD1",M->TD8_CODFON)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TD1',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD8',Nil,'TD8_DESFON','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD1->(VDISP(TD8->TD8_CODFON,"TD1->TD1_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD1->(VDISP(TD8->TD8_CODFON,"TD1->TD1_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD8',Nil,'TD8_PORCEN','N',5,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0711,STR0711,STR0711,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				STR0711,STR0711,STR0711,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"% PCP/MNT"##"% PCP/MNT"##"% PCP/MNT"
				'@E 999.9',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TD8',Nil,'TD8_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0679,STR0679,STR0679,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alter."##"Data Alter."##"Data Alter."
				STR0679,STR0679,STR0679,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data Alter."##"Data Alter."##"Data Alter."
				'99/99/9999',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD8',Nil,'TD8_HORA','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0680,STR0680,STR0680,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alter."##"Hora Alter."##"Hora Alter."
				STR0680,STR0680,STR0680,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Hora Alter."##"Hora Alter."##"Hora Alter."
				'99:99:99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD8',Nil,'TD8_OPERAC','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0681,STR0681,STR0681,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Operação"##"Operação"##"Operação"
				STR0681,STR0681,STR0681,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Operação"##"Operação"##"Operação"
				'@!',;//Picture
				'Pertence("123")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0685,;//Box Port.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Esp.//"1=Inclusão;2=Alteração;3=Exclusão"
				STR0685,;//Box Ing.//"1=Inclusão;2=Alteração;3=Exclusão"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TD9 - OCORRENCIA DO GEE            //
//-----------------------------------//
aAdd(aSX3,{	'TD9',Nil,'TD9_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0688,STR0688,STR0688,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ocorrência"##"Ocorrência"##"Ocorrência"
				STR0688,STR0688,STR0688,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Ocorrência"##"Ocorrência"##"Ocorrência"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(Inclui,GetSXENum("TD9","TD9_CODIGO"),TD9->TD9_CODIGO)',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD9',Nil,'TD9_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0693,STR0693,STR0693,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Ocor."##"Data Ocor."##"Data Ocor."
				STR0693,STR0693,STR0693,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data Ocor."##"Data Ocor."##"Data Ocor."
				'99/99/9999',;//Picture
				'NaoVazio()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(Inclui,dDataBase, TD9->TD9_DATA)',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD9',Nil,'TD9_HORA','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0694,STR0694,STR0694,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Ocor."##"Hora Ocor."##"Hora Ocor."
				STR0694,STR0694,STR0694,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Hora Ocor."##"Hora Ocor."##"Hora Ocor."
				'99:99',;//Picture
				'NaoVazio() .and. NGVALHORA(M->TD9_HORA,.T.)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(Inclui, Substr(Time(),1,5), TD9->TD9_HORA)',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD9',Nil,'TD9_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0695,STR0695,STR0695,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Produto"##"Produto"##"Produto"
				STR0695,STR0695,STR0695,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto"##"Produto"##"Produto"
				'@!',;//Picture
				'ExistCpo("TD2",M->TD9_CODPRO) .and. SG480VLPRO(.T.)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TD2',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_DESPRO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SB1->(VDISP(M->TD9_CODPRO,"SB1->B1_DESC"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','SB1->(VDISP(TD9->TD9_CODPRO,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
						
aAdd(aSX3,{	'TD9',Nil,'TD9_QUANTI','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0696,STR0696,STR0696,;//Tit. Port.,Tit.Esp.,Tit.Ing.   //"Qtde. Prod."##"Qtde. Prod."##"Qtde. Prod."
				STR0696,STR0696,STR0696,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Qtde. Prod."##"Qtde. Prod."##"Qtde. Prod."
				'@E 999,999.99',;//Picture
				'NaoVazio() .and. Positivo() .and. SG480VLPRO()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_UNIPRO','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SB1->(VDISP(M->TD9_CODPRO,"SB1->B1_UM"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','SB1->(VDISP(TD9->TD9_CODPRO,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_ESTRUT','C',nTamEst,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0656,STR0656,STR0656,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Estrutura"##"Estrutura"##"Estrutura"
				STR0656,STR0656,STR0656,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Estrutura"##"Estrutura"##"Estrutura"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD9',Nil,'TD9_CODNIV','C',nTamNiv,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nível"##"Nível"##"Nível"
				STR0657,STR0657,STR0657,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nível"##"Nível"##"Nível"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TD9',Nil,'TD9_CODFON','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0642,STR0642,STR0642,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Fonte"##"Código Fonte"##"Código Fonte"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_DESFON','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'TD1->(VDISP(M->TD9_CODFON,"TD1->TD1_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD1->(VDISP(TD9->TD9_CODFON,"TD1->TD1_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
aAdd(aSX3,{	'TD9',Nil,'TD9_ORIGEM','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0697,STR0697,STR0697,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Origem"##"Origem"##"Origem"
				STR0697,STR0697,STR0697,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Origem"##"Origem"##"Origem"
				'@!',;//Picture
				'Pertence("123")',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'If(Inclui,"1",TD9->TD9_ORIGEM)',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'1=SGA;2=MNT;3=PCP','1=SGA;2=MNT;3=PCP','1=SGA;2=MNT;3=PCP',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_OP','C',nTamD3OP,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0709,STR0709,STR0709,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ord Produção"##"Ord Produção"##"Ord Produção"
				STR0709,STR0709,STR0709,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Ord Produção"##"Ord Produção"##"Ord Produção"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TD9',Nil,'TD9_ORDEM','C',nTamSTJ,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0710,STR0710,STR0710,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ordem Serv."##"Ordem Serv."##"Ordem Serv."
				STR0710,STR0710,STR0710,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Ordem Serv."##"Ordem Serv."##"Ordem Serv."
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TDA - GASES GERADOS NA OCORRENCIA  //
//-----------------------------------//
aAdd(aSX3,{	'TDA',Nil,'TDA_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TDA',Nil,'TDA_CODOCO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0688,STR0688,STR0688,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ocorrência"##"Ocorrência"##"Ocorrência"
				STR0688,STR0688,STR0688,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Ocorrência"##"Ocorrência"##"Ocorrência"
				'@!',;//Picture
				'ExistCpo("TD9",M->TDA_CODOCO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TDA',Nil,'TDA_CODGAS','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0636,STR0636,STR0636,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código Gás"##"Código Gás"##"Código Gás"
				STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Código Gás"##"Código Gás"##"Código Gás"
				'@!',;//Picture
				'ExistCpo("TD4",M->TD9_CODPRO+M->TDA_CODGAS)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TDA',Nil,'TDA_DESGAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TDA->TDA_CODGAS,"TD0->TD0_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TDA->TDA_CODGAS,"TD0->TD0_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TDA',Nil,'TDA_GERADO','N',11,4,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0698,STR0698,STR0698,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Qtde. Ger."##"Qtde. Ger."##"Qtde. Ger."
				STR0698,STR0698,STR0698,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Qtde. Ger."##"Qtde. Ger."##"Qtde. Ger."
				'@E 999,999.9999',;//Picture
				'Positivo() .and. NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TDA',Nil,'TDA_UNIGAS','C',nTamSAH,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"##"Unidade de Medida"##"Unidade de Medida"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TD0->(VDISP(TDA->TDA_CODGAS,"TD0->TD0_UNIMED"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','TD0->(VDISP(TDA->TDA_CODGAS,"TD0->TD0_UNIMED"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

***************************************************
// -- Alteracao do SX7
***************************************************
aSX7 := {}

aAdd(aSX7,{'TD2_CODPRO','001','SB1->B1_DESC','TD2_DESPRO','P','S','SB1', 1,'xFilial("SB1")+M->TD2_CODPRO','','S'})
aAdd(aSX7,{'TD2_CODPRO','002','SB1->B1_UM'	,'TD2_UNIPRO','P','S','SB1', 1,'xFilial("SB1")+M->TD2_CODPRO','','S'})

aAdd(aSX7,{'TD4_CODGAS','001','TD0->TD0_DESCRI','TD4_DESGAS','P','S','TD0', 1,'xFilial("TD0")+M->TD4_CODGAS','','S'})
aAdd(aSX7,{'TD4_CODGAS','002','TD0->TD0_UNIMED','TD4_UNIGAS','P','S','TD0', 1,'xFilial("TD0")+M->TD4_CODGAS','','S'})

aAdd(aSX7,{'TD5_CODFON','001','TD1->TD1_DESCRI','TD5_DESFON','P','S','TD1', 1,'xFilial("TD1")+M->TD5_CODFON','','S'})

aAdd(aSX7,{'TD9_CODPRO','001','SB1->B1_DESC','TD9_DESPRO','P','S','SB1', 1,'xFilial("SB1")+M->TD9_CODPRO','','S'})
aAdd(aSX7,{'TD9_CODPRO','002','SB1->B1_UM'	,'TD9_UNIPRO','P','S','SB1', 1,'xFilial("SB1")+M->TD9_CODPRO','','S'})
aAdd(aSX7,{'TD9_CODFON','001','TD1->TD1_DESCRI','TD9_DESFON','P','S','TD1', 1,'xFilial("TD1")+M->TD9_CODFON','','S'})

***************************************************
// -- Alteracao do SX9
***************************************************
aSX9 := {}
aADD(aSX9, {"SAH","","TD0","AH_UNIMED"	,"TD0_UNIMED" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SB1","","TD2","B1_COD"		,"TD2_CODPRO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD2","","TD3","TD2_CODPRO"	,"TD3_CODPRO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD2","","TD4","TD2_CODPRO"	,"TD4_CODPRO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD3","","TD5","TD3_CODPRO+TD3_ESTRUT+TD3_CODNIV"	,"TD5_CODPRO+TD5_ESTRUT+TD5_CODNIV" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD0","","TD4","TD0_CODIGO"	,"TD4_CODGAS" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD1","","TD5","TD1_CODIGO"	,"TD5_CODFON" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TAF","","TD3","TAF_CODEST+TAF_CODNIV"	,"TD3_ESTRUT+TD3_CODNIV" ,"S","1","N"," ","S","S"})

aADD(aSX9, {"TD2","","TD9","TD2_CODPRO"	,"TD9_CODPRO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD3","","TD9","TD3_CODPRO+TD3_ESTRUT+TD3_CODNIV"	,"TD9_CODPRO+TD9_ESTRUT+TD9_CODNIV" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD5","","TD9","TD5_CODPRO+TD5_ESTRUT+TD5_CODNIV+TD5_CODFON"	,"TD9_CODPRO+TD9_ESTRUT+TD9_CODNIV+TD9_CODFON" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD9","","TDA","TD9_CODIGO"	,"TDA_CODOCO" ,"S","1","N"," ","S","S"})

aADD(aSX9, {"TAF","","TD6","TAF_CODEST+TAF_CODNIV"	,"TD6_ESTRUT+TD6_CODNIV" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD0","","TD7","TD0_CODIGO"	,"TD7_CODGAS" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TD1","","TD8","TD1_CODIGO"	,"TD8_CODFON" ,"S","1","N"," ","S","S"})
		   
***************************************************
// -- Alteracao do SXB
***************************************************
//Consulta TD0
aADD(aSXB,{"TD0","1","01","DB",STR0659	,STR0659	,STR0659	,"TD0"			})//"Gases Efeito Estufa"#"Gases Efeito Estufa"#"Gases Efeito Estufa"
aADD(aSXB,{"TD0","2","01","01",STR0636	,STR0636	,STR0636	,"   "			})//"Código Gás"#"Código Gás"#"Código Gás"
aADD(aSXB,{"TD0","2","02","02",STR0111	,STR0111	,STR0111	,"   " 			})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD0","3","01","01",STR0337	,STR0337	,STR0337	,"01#SG450F3('TD0',0,3)#SG450F3('TD0',TD0->(Recno()),2)"})//"Cadastra Novo"#"Cadastra Novo"#"Cadastra Novo"
aADD(aSXB,{"TD0","4","01","01",STR0636	,STR0636	,STR0636	,"TD0_CODIGO"	})//"Código Gás"#"Código Gás"#"Código Gás"
aADD(aSXB,{"TD0","4","01","02",STR0111	,STR0111	,STR0111	,"TD0_DESCRI"	})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD0","4","01","03",STR0154	,STR0154	,STR0154	,"TD0_UNIMED"	})//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
aADD(aSXB,{"TD0","4","02","01",STR0111	,STR0111	,STR0111	,"TD0_DESCRI"	})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD0","4","02","02",STR0636	,STR0636	,STR0636	,"TD0_CODIGO"	})//"Código Gás"#"Código Gás"#"Código Gás"
aADD(aSXB,{"TD0","4","02","03",STR0154	,STR0154	,STR0154	,"TD0_UNIMED"	})//"Unid. Medida"##"Unid. Medida"##"Unid. Medida"
aADD(aSXB,{"TD0","5","01","  "," "		," "		," "		,"TD0->TD0_CODIGO"})

//Consulta TD1
aADD(aSXB,{"TD1","1","01","DB",STR0660	,STR0660	,STR0660	,"TD1"			})//"Fontes de Emissão"##"Fontes de Emissão"##"Fontes de Emissão"
aADD(aSXB,{"TD1","2","01","01",STR0642	,STR0642	,STR0642	,"   "			})//"Código Fonte"##"Código Fonte"##"Código Fonte"
aADD(aSXB,{"TD1","2","02","02",STR0111	,STR0111	,STR0111	,"   " 			})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD1","3","01","01",STR0337	,STR0337	,STR0337	,"01#SG460F3('TD1',0,3)#SG460F3('TD1',TD1->(Recno()),2)"})//"Cadastra Novo"#"Cadastra Novo"#"Cadastra Novo"
aADD(aSXB,{"TD1","4","01","01",STR0642	,STR0642	,STR0642	,"TD1_CODIGO"	})//"Código Fonte"##"Código Fonte"##"Código Fonte"
aADD(aSXB,{"TD1","4","01","02",STR0111	,STR0111	,STR0111	,"TD1_DESCRI"	})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD1","4","02","01",STR0111	,STR0111	,STR0111	,"TD1_DESCRI"	})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD1","4","02","02",STR0642	,STR0642	,STR0642	,"TD1_CODIGO"	})//"Código Fonte"##"Código Fonte"##"Código Fonte"
aADD(aSXB,{"TD1","5","01","  "," "		," "		," "		,"TD1->TD1_CODIGO"})

//Consulta TD2
aADD(aSXB,{"TD2","1","01","DB",STR0699	,STR0699	,STR0699	,"SB1"			})//"Geradores de Gases"##"Geradores de Gases"##"Geradores de Gases"
aADD(aSXB,{"TD2","2","01","01",STR0652	,STR0652	,STR0652	,"   "			})//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
aADD(aSXB,{"TD2","2","02","02",STR0111	,STR0111	,STR0111	,"   " 			})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD2","3","01","01",STR0337	,STR0337	,STR0337	,"01#SG470F3('TD2',0,3)#SG470F3('TD2',0,2,SB1->B1_COD)"			})//"Cadastra Novo"#"Cadastra Novo"#"Cadastra Novo"
aADD(aSXB,{"TD2","4","01","01",STR0652	,STR0652	,STR0652	,"B1_COD"		})//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
aADD(aSXB,{"TD2","4","01","02",STR0111	,STR0111	,STR0111	,"B1_DESC"		})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD2","4","02","01",STR0111	,STR0111	,STR0111	,"B1_DESC"		})//"Descrição"#"Descrição"#"Descrição"
aADD(aSXB,{"TD2","4","02","02",STR0652	,STR0652	,STR0652	,"B1_COD"		})//"Cód. Produto"##"Cód. Produto"##"Cód. Produto"
aADD(aSXB,{"TD2","5","01","  "," "		," "		," "		,"SB1->B1_COD"	})
aADD(aSXB,{"TD2","6","01","  "," "		," "		," "		,"(TD2->(dbSetOrder(1)), TD2->(dbSeek(xFilial('TD2')+SB1->B1_COD)))"	})

***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TD0_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD0_CODIGO",STR0637	})//"Código do Gás de Efeito Estufa."
aAdd(aHelp,{"TD0_DESCRI",STR0638	})//"Descrição do Gás de Efeito Estufa."
aAdd(aHelp,{"TD0_UNIMED",STR0639	})//"Unidade de Medida do Gás de Efeito Estufa."
aAdd(aHelp,{"TD0_OBSERV",STR0640	})//"Observações relacionadas ao Gás de Efeito Estufa."
aAdd(aHelp,{"TD0_MEMO1"	,STR0640	})//"Observações relacionadas ao Gás de Efeito Estufa."

aAdd(aHelp,{"TD1_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD1_CODIGO",STR0644	})//"Código da Fonte Emissora de Gases."
aAdd(aHelp,{"TD1_DESCRI",STR0645	})//"Descrição da Fonte Emissora de Gases."
aAdd(aHelp,{"TD1_ESCOPO",STR0646	})//"Escopo em que a Fonte Emissora de Gases se encontra.  1=1;2=2;3=3;4=Adicional"
aAdd(aHelp,{"TD1_TIPFON",STR0719	})//"Indica o tipo da Fonte Emissora de Gases. Só se aplica quando o escopo for '1'.  1=Móvel;2=Fixa"
aAdd(aHelp,{"TD1_OBSERV",STR0647	})//"Observações relacionadas à Fonte Emissora de Gases."
aAdd(aHelp,{"TD1_MEMO1"	,STR0647	})//"Observações relacionadas à Fonte Emissora de Gases."

aAdd(aHelp,{"TD2_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD2_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD2_DESPRO",STR0662	})//"Descrição do Produto gerador de Gases."
aAdd(aHelp,{"TD2_UNIPRO",STR0663	})//"Unidade do Produto gerador de Gases."
aAdd(aHelp,{"TD2_OBSERV",STR0664	})//"Observações relacionadas ao Produto gerador de Gases."
aAdd(aHelp,{"TD2_MEMO1"	,STR0664	})//"Observações relacionadas ao Produto gerador de Gases."

aAdd(aHelp,{"TD3_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD3_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD3_ESTRUT",STR0665	})//"Código da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD3_CODNIV",STR0666	})//"Código do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD3_NOMNIV",STR0713	})//"Nome do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD3_PORCEN",STR0714	})//"Percentual de geração dos Gases de Efeito Estufa para cada Localização."

aAdd(aHelp,{"TD4_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD4_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD4_CODGAS",STR0667	})//"Código do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD4_DESGAS",STR0668	})//"Descrição do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD4_UNIGAS",STR0669	})//"Unidade Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD4_FATOR"	,STR0670	})//"Fator de Emissão do Produto em relação ao Gás."

aAdd(aHelp,{"TD5_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD5_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD5_ESTRUT",STR0665	})//"Código da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD5_CODNIV",STR0666	})//"Código do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD5_CODFON",STR0671	})//"Código da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD5_DESFON",STR0672	})//"Descrição da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD5_PORCEN",STR0715	})//"Percentual de geração dos Gases de Efeito Estufa para cada Fonte."

aAdd(aHelp,{"TD6_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD6_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD6_ESTRUT",STR0665	})//"Código da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD6_CODNIV",STR0666	})//"Código do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD6_NOMNIV",STR0713	})//"Nome do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD6_PORCEN",STR0714	})//"Percentual de geração dos Gases de Efeito Estufa para cada Localização."
aAdd(aHelp,{"TD6_DATA"	,STR0682	})//"Data de Alteração do registro."
aAdd(aHelp,{"TD6_HORA"	,STR0683	})//"Hora de Alteração do registro."
aAdd(aHelp,{"TD6_OPERAC",STR0684	})//"Operação efetuada no registro. 1=Inclusão;2=Alteração;3=Exclusão"

aAdd(aHelp,{"TD7_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD7_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD7_CODGAS",STR0667	})//"Código do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD7_DESGAS",STR0668	})//"Descrição do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD7_UNIGAS",STR0669	})//"Unidade Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TD7_FATOR"	,STR0670	})//"Fator de Emissão do Produto em relação ao Gás."
aAdd(aHelp,{"TD7_DATA"	,STR0682	})//"Data de Alteração do registro."
aAdd(aHelp,{"TD7_HORA"	,STR0683	})//"Hora de Alteração do registro."
aAdd(aHelp,{"TD7_OPERAC",STR0684	})//"Operação efetuada no registro. 1=Inclusão;2=Alteração;3=Exclusão"

aAdd(aHelp,{"TD8_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD8_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD8_ESTRUT",STR0665	})//"Código da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD8_CODNIV",STR0666	})//"Código do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD8_CODFON",STR0671	})//"Código da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD8_DESFON",STR0672	})//"Descrição da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD8_PORCEN",STR0715	})//"Percentual de geração dos Gases de Efeito Estufa para cada Fonte."
aAdd(aHelp,{"TD8_DATA"	,STR0682	})//"Data de Alteração do registro."
aAdd(aHelp,{"TD8_HORA"	,STR0683	})//"Hora de Alteração do registro."
aAdd(aHelp,{"TD8_OPERAC",STR0684	})//"Operação efetuada no registro. 1=Inclusão;2=Alteração;3=Exclusão"

aAdd(aHelp,{"TD9_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TD9_CODIGO",STR0700	})//"Código da Ocorrência geradora de Gases de Efeito Estufa."
aAdd(aHelp,{"TD9_DATA"	,STR0701	})//"Data da Ocorrência geradora de Gases de Efeito Estufa."
aAdd(aHelp,{"TD9_HORA"	,STR0702	})//"Hora da Ocorrência geradora de Gases de Efeito Estufa."
aAdd(aHelp,{"TD9_CODPRO",STR0661	})//"Código do Produto gerador de Gases."
aAdd(aHelp,{"TD9_DESPRO",STR0662	})//"Descrição do Produto gerador de Gases."
aAdd(aHelp,{"TD9_QUANTI",STR0703	})//"Quantidade utilizada do Produto gerador de Gases de Efeito Estufa"
aAdd(aHelp,{"TD9_UNIPRO",STR0663	})//"Unidade do Produto gerador de Gases."
aAdd(aHelp,{"TD9_ESTRUT",STR0665	})//"Código da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD9_CODNIV",STR0666	})//"Código do nível da Estrutura Organizacional onde o Gás é gerado."
aAdd(aHelp,{"TD9_CODFON",STR0671	})//"Código da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD9_DESFON",STR0672	})//"Descrição da Fonte Emissora dos Gases gerados pelo Produto."
aAdd(aHelp,{"TD9_ORIGEM",STR0704	})//"Módulo de origem da Ocorrência de Geração de Gases de Efeito Estufa. 1=SGA;2=MNT;3=PCP"
aAdd(aHelp,{"TD9_OP"	,STR0716	})//"Ordem de Produção que consumiu o produto, gerando os Gases de Efeito Estufa."
aAdd(aHelp,{"TD9_ORDEM"	,STR0717	})//"Ordem de Serviço que consumiu o produto, gerando os Gases de Efeito Estufa."

aAdd(aHelp,{"TDA_FILIAL",STR0107	})//"Filial do Sistema."
aAdd(aHelp,{"TDA_CODOCO",STR0700	})//"Código da Ocorrência geradora de Gases de Efeito Estufa."
aAdd(aHelp,{"TDA_CODGAS",STR0667	})//"Código do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TDA_DESGAS",STR0668	})//"Descrição do Gás de Efeito Estufa gerado pelo Produto."
aAdd(aHelp,{"TDA_GERADO",STR0705	})//"Quantidade de Gás gerada pela utilização do produto."
aAdd(aHelp,{"TDA_UNIGAS",STR0669	})//"Unidade Gás de Efeito Estufa gerado pelo Produto."

Return .T.
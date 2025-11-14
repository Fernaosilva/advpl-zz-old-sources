#INCLUDE "UPDMNTCH.ch"
#INCLUDE "Protheus.ch"

#DEFINE _nVersao 4 //Versao do update

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT33
Update que atualiza o dicionário/tabelas para a utilização da
Integração de Abastecimentos da ExcelBr e para a
Transferência de Combustível.

TABELAS:
TQF - Postos
TQI - Tanques
TQJ - Bombas
TR0 - Integração ExcelBr

@author Wagner Sobral de Lacerda
@since 30/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
User Function UPDMNT33()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT33Ini() }
	Local nVersao := _nVersao
	Local bFinish := {|| fMNT33Fim() }
	Local bVerEmp := {|| fMNT33Ver() }

	Private nSizeEmp := 02
	Private nSizeFil := 02

	// Tamanho dos campos da tabela SB1
	Private nSB1COD := 1

	// Tamanho dos campos da tabela SD1
	Private nSD1DOC := 1

	// Tamanho dos campos da tabela SD3
	Private nSD3NUMSEQ := 1

	// Tamanho dos campos da tabela ST9
	Private nST9CODBEM := 1

	// Tamanho dos campos da tabela SYP
	Private nSYPCHAVE := 1

	// Tamanho dos campos da tabela TQF
	Private nTQFCODIGO := 1
	Private nTQFLOJA   := 1

	// Tamanho dos campos das tabelas TQI e TQJ
	Private nTQITANQUE := 1
	Private nTQJBOMBA  := 1

	// Tamanho dos campos da tabela TQM
	Private nTQMCODCOM := 1
	Private nTQMCODCON := 1

	// Tamanho dos campos da tabela TR0
	Private nTR0TERMIN := 1

	// Tamanho dos campos da tabela TTX
	Private nTTXMOTIVO := 1
	Private nTTXDESCRI := 1

	// Tamanho dos campos da tabela TUI
	Private nTUICODIGO := 1

	Private cTUIQTDpic := ""
	Private nTUIQTDtam := 1
	Private nTUIQTDdec := 1

	Private cTUIUNIpic := ""
	Private nTUIUNItam := 1
	Private nTUIUNIdec := 1

	Private cTUITOTpic := ""
	Private nTUITOTtam := 1
	Private nTUITOTdec := 1

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT33Ini
Prepara o dicionário de dados.

@author Wagner Sobral de Lacerda
@since 30/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMNT33Ini()

	Local cAuxArqui := ""
	Local cAuxCampo := ""
	Local cAuxValid := ""
	//Local cAuxTitul := ""
	Local cAuxDescr := ""
	Local nX := 0

	nSizeEmp := 02
	nSizeFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3('B1_FILIAL')[1])

	//--------------------
	// Tamanho dos Campos
	//--------------------
	fSizeCpos()

	//--------------------
	// Zera Arrays
	//--------------------
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSX9 := {}
	aSXB := {}
	aHelp:= {}
	aSX3Alter := {}

	//------------------------------
	// SX2
	//------------------------------

	aAdd(aSX2,{"TQF", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TQG", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TQH", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TQN", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TR0", Nil, STR0084, STR0084, STR0084, "E", "TR0_FILIAL+TR0_TERMIN+TR0_BOMPOS"}) // "INTEGRAÇÃO EXCELBR" ### "INTEGRAÇÃO EXCELBR" ### "INTEGRAÇÃO EXCELBR"
	aAdd(aSX2,{"TQQ", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TR6", Nil, Nil, Nil, Nil, Nil, Nil})
	aAdd(aSX2,{"TUI", Nil, STR0132, STR0132, STR0132, "E", "TUI_FILIAL+TUI_CODIGO"}) // "Transferências de Combustível" ### "Transferências de Combustível" ### "Transferências de Combustível"

	//------------------------------
	// SIX
	//------------------------------

	//-----
	// TQF
	//-----
	aAdd(aSIX,{"TQF", "5", "TQF_FILIAL+TQF_COMBOI+TQF_FROTA",;
				STR0133,; // "Comboio + Frota"
				STR0133,; // "Comboio + Frota"
				STR0133,; // "Comboio + Frota"
				"S", "S"})

	//-----
	// TR0
	//-----
	aAdd(aSIX,{"TR0", "1", "TR0_FILIAL+TR0_TERMIN+TR0_BOMPOS",;
				STR0134,; // "Terminal + Bomba"
				STR0134,; // "Terminal + Bomba"
				STR0134,; // "Terminal + Bomba"
				"S", "S"})

	aAdd(aSIX,{"TR0", "2", "TR0_FILIAL+TR0_BOMPOS+TR0_TERMIN",;
				STR0135,; // "Bomba + Terminal"
				STR0135,; // "Bomba + Terminal"
				STR0135,; // "Bomba + Terminal"
				"S", "S"})

	aAdd(aSIX,{"TR0", "3", "TR0_FILIAL+TR0_CODPOS+TR0_LOJPOS+TR0_TANPOS+TR0_BOMPOS",;
				STR0136,; // "Posto + Loja + Tanque + Bomba"
				STR0136,; // "Posto + Loja + Tanque + Bomba"
				STR0136,; // "Posto + Loja + Tanque + Bomba"
				"S", "S"})

	//-----
	// TQG
	//-----
	aAdd(aSIX,{"TQG", "3", "TQG_FILIAL+TQG_CODTRA",;
				STR0137,; // "Cód. Transf."
				STR0137,; // "Cód. Transf."
				STR0137,; // "Cód. Transf."
				"S", "S"})

	//-----
	// TQH
	//-----
	aAdd(aSIX,{"TQH", "5", "TQH_FILIAL+TQH_CODTRA",;
				STR0137,; // "Cód. Transf."
				STR0137,; // "Cód. Transf."
				STR0137,; // "Cód. Transf."
				"S", "S"})

	//-----
	// TUI
	//-----
	aAdd(aSIX,{"TUI", "1", "TUI_FILIAL+TUI_CODIGO",;
				STR0012,; // "Código"
				STR0012,; // "Código"
				STR0012,; // "Código"
				"S", "S"})

	aAdd(aSIX,{"TUI", "2", "TUI_FILIAL+DTOS(TUI_DATA)+TUI_HORA+TUI_POSORI+TUI_LOJORI",;
				STR0138,; // "Data + Hora + Posto Origem + Loja Origem"
				STR0138,; // "Data + Hora + Posto Origem + Loja Origem"
				STR0138,; // "Data + Hora + Posto Origem + Loja Origem"
				"S", "S"})

	aAdd(aSIX,{"TUI", "3", "TUI_FILIAL+DTOS(TUI_DATA)+TUI_HORA+TUI_POSDES+TUI_LOJDES",;
				STR0139,; // "Data + Hora + Posto Destino + Loja Destino"
				STR0139,; // "Data + Hora + Posto Destino + Loja Destino"
				STR0139,; // "Data + Hora + Posto Destino + Loja Destino"
				"S", "S"})

	aAdd(aSIX,{"TUI", "4", "TUI_FILIAL+TUI_POSORI+TUI_LOJORI+DTOS(TUI_DATA)+TUI_HORA",;
				STR0140,; // "Posto Origem + Loja Origem + Data + Hora"
				STR0140,; // "Posto Origem + Loja Origem + Data + Hora"
				STR0140,; // "Posto Origem + Loja Origem + Data + Hora"
				"S", "S"})

	aAdd(aSIX,{"TUI", "5", "TUI_FILIAL+TUI_POSDES+TUI_LOJDES+DTOS(TUI_DATA)+TUI_HORA",;
				STR0141,; // "Posto Destino + Loja Destino + Data + Hora"
				STR0141,; // "Posto Destino + Loja Destino + Data + Hora"
				STR0141,; // "Posto Destino + Loja Destino + Data + Hora"
				"S", "S"})

	aAdd(aSIX,{"TUI", "6", "TUI_FILIAL+TUI_DOC",;
				STR0142,; // "Documento"
				STR0142,; // "Documento"
				STR0142,; // "Documento"
				"S", "S"})

	//------------------------------
	// SX3
	//------------------------------

	//-----
	// TQF
	//-----
	aAdd(aSX3,{	"TQF",Nil,"TQF_COMBOI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0143,STR0143,STR0143,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Comboio?" ### "Comboio?" ### "Comboio?"
				STR0143,STR0143,STR0143,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Comboio?" ### "Comboio?" ### "Comboio?"
				"@!",;//Picture
				'Pertence("12") .And. MNTA610CMB()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, "2", TQF->TQF_COMBOI)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR0017,STR0017,STR0017,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não" ### "1=Sim;2=Não" ### "1=Sim;2=Não"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TQF",Nil,"TQF_FROTA","C",nST9CODBEM,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0144,STR0144,STR0144,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Frota" ### "Frota" ### "Frota"
				STR0145,STR0145,STR0145,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Frota do Comboio" ### "Frota do Comboio" ### "Frota do Comboio"
				"@!",;//Picture
				'MNTA610FRT()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				"NGY",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'M->TQF_COMBOI == "1"',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	aAdd(aSX3Alter,{"TQF","TQF_CNPJ","X3_RESERV" ,X3_NAOUSADO_RESERV})
	aAdd(aSX3Alter,{"TQF","TQF_CNPJ","X3_OBRIGAT",''})

	aAdd(aSX3Alter,{"TQF","TQF_NREDUZ","X3_WHEN",'M->TQF_COMBOI == "1"'})
	aAdd(aSX3Alter,{"TQF","TQF_TIPPOS","X3_WHEN",'M->TQF_COMBOI == "2"'})

	//-----
	// TQG
	//-----
	aAdd(aSX3,{	"TQG",Nil,"TQG_CODTRA","C",nTUICODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0137,STR0137,STR0137,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Cód. Transf." ### "Cód. Transf." ### "Cód. Transf."
				STR0146,STR0146,STR0146,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código da Transferência" ### "Código da Transferência" ### "Código da Transferência"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----
	// TQH
	//-----
	aAdd(aSX3,{	"TQH",Nil,"TQH_CODTRA","C",nTUICODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0137,STR0137,STR0137,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Cód. Transf." ### "Cód. Transf." ### "Cód. Transf."
				STR0146,STR0146,STR0146,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código da Transferência" ### "Código da Transferência" ### "Código da Transferência"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-----
	// TQN
	//-----
	aAdd(aSX3Alter,{"TQN","TQN_CNPJ","X3_VALID"  ,'MNA655BCNPJ()'})
	aAdd(aSX3Alter,{"TQN","TQN_CNPJ","X3_RESERV" ,X3_NAOUSADO_RESERV})
	aAdd(aSX3Alter,{"TQN","TQN_CNPJ","X3_OBRIGAT",''})

	//-----
	// TR0
	//-----
	aAdd(aSX3,{	"TR0",Nil,"TR0_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0005,STR0005,STR0005,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" ### "Filial" ### "Filial"
				STR0006,STR0006,STR0006,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema" ### "Filial do Sistema" ### "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_CODPOS","C",nTQFCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Posto" ### "Posto" ### "Posto"
				STR0086,STR0086,STR0086,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Posto" ### "Código do Posto" ### "Código do Posto"
				"@!",;//Picture
				'MNTA616POS("TR0_CODPOS")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQF",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_LOJPOS","C",nTQFLOJA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Loja" ### "Loja" ### "Loja"
				STR0088,STR0088,STR0088,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Loja do Posto" ### "Loja do Posto" ### "Loja do Posto"
				"@!",;//Picture
				'MNTA616POS("TR0_LOJPOS")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_TANPOS","C",nTQITANQUE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tanque" ### "Tanque" ### "Tanque"
				STR0090,STR0090,STR0090,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tanque do Posto" ### "Tanque do Posto" ### "Tanque do Posto"
				"@!",;//Picture
				'MNTA616TAN(1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQI",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_BOMPOS","C",nTQJBOMBA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0091,STR0091,STR0091,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Bomba" ### "Bomba" ### "Bomba"
				STR0092,STR0092,STR0092,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Bomba do Posto" ### "Bomba do Posto" ### "Bomba do Posto"
				"@!",;//Picture
				'MNTA616BOM(1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQJ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_TERMIN","C",nTR0TERMIN,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0093,STR0093,STR0093,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Terminal" ### "Terminal" ### "Terminal"
				STR0093 + " GTFrota",STR0093 + " GTFrota",STR0093 + " GTFrota",;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Terminal" ### "Terminal" ### "Terminal"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TR0",Nil,"TR0_EXTRA","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0148,STR0148,STR0148,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Extra" ### "Extra" ### "Extra"
				STR0149,STR0149,STR0149,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Informação Extra" ### "Informação Extra" ### "Informação Extra"
				"@!",;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR0150,STR0150,STR0150,;//Box Port.,Box Esp.,Box Ing. // "1=Extra 01;2=Extra 02;3=Extra 03;4=Extra 04;5=Extra 05" ### "1=Extra 01;2=Extra 02;3=Extra 03;4=Extra 04;5=Extra 05" ### "1=Extra 01;2=Extra 02;3=Extra 03;4=Extra 04;5=Extra 05"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//----------
	// TR6 e TQQ
	//----------
	For nX := 1 To 2

		cAuxArqui := If(nX == 1, "TR6", "TQQ")

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_EMPORI","C",nSizeEmp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0151,STR0151,STR0151,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Emp. Orig." ### "Emp. Orig." ### "Emp. Orig."
					STR0152,STR0152,STR0152,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Empresa Origem" ### "Empresa Origem" ### "Empresa Origem"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_FILORI","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0153,STR0153,STR0153,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial Orig." ### "Filial Orig." ### "Filial Orig."
					STR0154,STR0154,STR0154,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial Origem" ### "Filial Origem" ### "Filial Origem"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_EMPDES","C",nSizeEmp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0155,STR0155,STR0155,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Emp. Dest." ### "Emp. Dest." ### "Emp. Dest."
					STR0156,STR0156,STR0156,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Empresa Destino" ### "Empresa Destino" ### "Empresa Destino"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_FILDES","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0157,STR0157,STR0157,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial Dest." ### "Filial Dest." ### "Filial Dest."
					STR0158,STR0158,STR0158,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial Destino" ### "Filial Destino" ### "Filial Destino"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_POSTO","C",nTQFCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Posto" ### "Posto" ### "Posto"
					STR0085,STR0085,STR0085,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Posto" ### "Posto" ### "Posto"
					"@!",;//Picture
					'MNT700VL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"NGK",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_LOJA","C",nTQFLOJA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Loja" ### "Loja" ### "Loja"
					STR0087,STR0087,STR0087,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Loja" ### "Loja" ### "Loja"
					"@!",;//Picture
					'MNT700VL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_POSDES","C",nTQFCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0159,STR0159,STR0159,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Posto Dest." ### "Posto Dest." ### "Posto Dest."
					STR0160,STR0160,STR0160,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Posto Destino" ### "Posto Destino" ### "Posto Destino"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"NGK",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_LOJDES","C",nTQFLOJA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0161,STR0161,STR0161,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Loja Dest." ### "Loja Dest." ### "Loja Dest."
					STR0162,STR0162,STR0162,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Loja Destino" ### "Loja Destino" ### "Loja Destino"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_TANDES","C",nTQITANQUE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0163,STR0163,STR0163,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tanque Dest." ### "Tanque Dest." ### "Tanque Dest."
					STR0164,STR0164,STR0164,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tanque Destino" ### "Tanque Destino" ### "Tanque Destino"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"NGI",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_MOTTRA","C",nTTXMOTIVO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0165,STR0165,STR0165,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Mot. Transf." ### "Mot. Transf." ### "Mot. Transf."
					STR0166,STR0166,STR0166,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Motivo da Transferência" ### "Motivo da Transferência" ### "Motivo da Transferência"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"TTX",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_OBSERV","M",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0172,STR0172,STR0172,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Observações" ### "Observações" ### "Observações"
					STR0172,STR0172,STR0172,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Observações" ### "Observações" ### "Observações"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI, "", MsMM('+cAuxArqui+'->'+cAuxArqui+'_CODOBS, , , , 3))',;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_CODOBS","C",nSYPCHAVE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0173,STR0173,STR0173,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Código Obs." ### "Código Obs." ### "Código Obs."
					STR0174,STR0174,STR0174,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código da Observação SYP" ### "Código da Observação SYP" ### "Código da Observação SYP"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	cAuxArqui,Nil,cAuxArqui+"_CONVEN","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Convenio","Convenio","Convenio",; //Tit. Port.,Tit.Esp.,Tit.Ing. //
					"Tipo de Convenio" ,"Tipo de Convenio","Tipo de Convenio",;//Desc. Port.,Desc.Esp.,Desc.Ing. //
					"@!",;//Picture
					"Pertence('1234567')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1=Repom;2=CTF;3=EssoCard;4=Posto Comum;5=GoodCard;6=Ticket;7=ExcelBr","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra



		If nX == 2 // TQQ
			aAdd(aSX3Alter,{"TQQ","TQQ_CNPJ","X3_RESERV" ,X3_NAOUSADO_RESERV})
			aAdd(aSX3Alter,{"TQQ","TQQ_CNPJ","X3_OBRIGAT",''})
			aAdd(aSX3Alter,{"TQQ","TQQ_CNPJ","X3_TRIGGER",'S'})
		EndIf
	Next nX

	//-----
	// TUI
	//-----
	aAdd(aSX3,{	"TUI",Nil,"TUI_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0005,STR0005,STR0005,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" ### "Filial" ### "Filial"
				STR0006,STR0006,STR0006,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema" ### "Filial do Sistema" ### "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_CODIGO","C",nTUICODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0012,STR0012,STR0012,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Código" ### "Código" ### "Código"
				STR0146,STR0146,STR0146,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código da Transferência" ### "Código da Transferência" ### "Código da Transferência"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, GETSXENUM("TUI", "TUI_CODIGO"), TUI->TUI_CODIGO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_DATA","D",08,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0053,STR0053,STR0053,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Data" ### "Data" ### "Data"
				STR0167,STR0167,STR0167,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data da Transferência" ### "Data da Transferência" ### "Data da Transferência"
				"99/99/9999",;//Picture
				'MNTA651DAT()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, dDataBase, TUI->TUI_DATA)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_HORA","C",05,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0055,STR0055,STR0055,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hora" ### "Hora" ### "Hora"
				STR0168,STR0168,STR0168,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora da Transferência" ### "Hora da Transferência" ### "Hora da Transferência"
				"99:99",;//Picture
				'MNTA651HOR()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, SubStr(Time(),1,5), TUI->TUI_HORA)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_MOTIVO","C",nTTXMOTIVO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0169,STR0169,STR0169,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Motivo" ### "Motivo" ### "Motivo"
				STR0166,STR0166,STR0166,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Motivo da Transferência" ### "Motivo da Transferência" ### "Motivo da Transferência"
				"@!",;//Picture
				'MNTA651MOT()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_DESMOT","C",nTTXDESCRI,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0170,STR0170,STR0170,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Desc. Motivo" ### "Desc. Motivo" ### "Desc. Motivo"
				STR0171,STR0171,STR0171,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição do Motivo" ### "Descrição do Motivo" ### "Descrição do Motivo"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'Posicione("TTX", 1, xFilial("TTX")+M->TUI_MOTIVO, "TTX_DESCRI")',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'Posicione("TTX", 1, xFilial("TTX")+TUI->TUI_MOTIVO, "TTX_DESCRI")',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_OBSERV","M",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Observações" ### "Observações" ### "Observações"
				STR0172,STR0172,STR0172,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Observações" ### "Observações" ### "Observações"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "", MsMM(TUI->TUI_CODOBS, , , , 3))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_CODOBS","C",nSYPCHAVE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0173,STR0173,STR0173,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Código Obs." ### "Código Obs." ### "Código Obs."
				STR0174,STR0174,STR0174,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código da Observação SYP" ### "Código da Observação SYP" ### "Código da Observação SYP"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_RESPON","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0175,STR0175,STR0175,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Responsável" ### "Responsável" ### "Responsável"
				STR0176,STR0176,STR0176,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Responsável pela Transf." ### "Responsável pela Transf." ### "Responsável pela Transf."
				"@!",;//Picture
				'MNTA651RES()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, RetCodUsr(), TUI->TUI_RESPON)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_NOMRES","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0013,STR0013,STR0013,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome" ### "Nome" ### "Nome"
				STR0177,STR0177,STR0177,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Responsável" ### "Nome do Responsável" ### "Nome do Responsável"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, UsrFullName(RetCodUsr()), UsrFullName(TUI->TUI_RESPON))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'UsrFullName(TUI->TUI_RESPON)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_DOC","C",nSD1DOC,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0142,STR0142,STR0142,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Documento" ### "Documento" ### "Documento"
				STR0178,STR0178,STR0178,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Documetno Vinculado" ### "Documetno Vinculado" ### "Documetno Vinculado"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","018","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUI",Nil,"TUI_STATUS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0179,STR0179,STR0179,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Status" ### "Status" ### "Status"
				STR0180,STR0180,STR0180,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Status da Transferência" ### "Status da Transferência" ### "Status da Transferência"
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "3", TUI->TUI_STATUS)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR0181,STR0181,STR0181,;//Box Port.,Box Esp.,Box Ing. // "1=Normal;2=Estornada;3=Sem Estoque" ### "1=Normal;2=Estornada;3=Sem Estoque" ### "1=Normal;2=Estornada;3=Sem Estoque"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	For nX := 1 To 2

		cAuxCampo := If(nX == 1, "ORI", "DES") // Origem ; Destino
		cAuxValid := If(nX == 1, "1"  , "2")
		//cAuxTitul := If(nX == 1, Space(1) + STR0182 , Space(1) + STR0183) // "Orig." ### "Dest."
		cAuxDescr := If(nX == 1, Space(1) + STR0184, Space(1) + STR0185) // "Origem" ### "Destino"

		aAdd(aSX3,{	"TUI",Nil,"TUI_EMP" + cAuxCampo,"C",nSizeEmp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0186/* + cAuxTitul */,STR0186/* + cAuxTitul */,STR0186/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Emp." ### "Emp." ### "Emp."
					STR0187 + cAuxDescr,STR0187 + cAuxDescr,STR0187 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Empresa" ### "Empresa" ### "Empresa"
					"@!",;//Picture
					'MNTA651EMP(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"cEmpant",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_FIL" + cAuxCampo,"C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0147/* + cAuxTitul */,STR0147/* + cAuxTitul */,STR0147/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Fil." ### "Fil." ### "Fil."
					STR0005 + cAuxDescr,STR0005 + cAuxDescr,STR0005 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial" ### "Filial" ### "Filial"
					"@!",;//Picture
					'MNTA651FIL(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_POS" + cAuxCampo,"C",nTQFCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085/* + cAuxTitul */,STR0085/* + cAuxTitul */,STR0085/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Posto" ### "Posto" ### "Posto"
					STR0085 + cAuxDescr,STR0085 + cAuxDescr,STR0085 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Posto" ### "Posto" ### "Posto"
					"@!",;//Picture
					'MNTA651POS(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_LOJ" + cAuxCampo,"C",nTQFLOJA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087/* + cAuxTitul */,STR0087/* + cAuxTitul */,STR0087/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Loja" ### "Loja" ### "Loja"
					STR0087 + cAuxDescr,STR0087 + cAuxDescr,STR0087 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Loja" ### "Loja" ### "Loja"
					"@!",;//Picture
					'MNTA651LOJ(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_TAN" + cAuxCampo,"C",nTQITANQUE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089/* + cAuxTitul */,STR0089/* + cAuxTitul */,STR0089/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tanque" ### "Tanque" ### "Tanque"
					STR0089 + cAuxDescr,STR0089 + cAuxDescr,STR0089 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tanque" ### "Tanque" ### "Tanque"
					"@!",;//Picture
					'MNTA651TAN(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_COM" + cAuxCampo,"C",nTQMCODCOM,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0188/* + cAuxTitul */,STR0188/* + cAuxTitul */,STR0188/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Comb." ### "Comb." ### "Comb."
					STR0189 + cAuxDescr,STR0189 + cAuxDescr,STR0189 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Combustível" ### "Combustível" ### "Combustível"
					"@!",;//Picture
					'MNTA651COM(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_PRO" + cAuxCampo,"C",nSB1COD,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0190/* + cAuxTitul */,STR0190/* + cAuxTitul */,STR0190/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Prod." ### "Prod." ### "Prod."
					STR0191 + cAuxDescr,STR0191 + cAuxDescr,STR0191 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Produto" ### "Produto" ### "Produto"
					"@!",;//Picture
					'MNTA651PRO(' + cAuxValid + ')',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","030","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{	"TUI",Nil,"TUI_NSE" + cAuxCampo,"C",nSD3NUMSEQ,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0192/* + cAuxTitul */,STR0192/* + cAuxTitul */,STR0192/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Seq." ### "Seq." ### "Seq."
					STR0193 + cAuxDescr,STR0193 + cAuxDescr,STR0193 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Num. Seq." ### "Num. Seq." ### "Num. Seq."
					"@!",;//Picture
					"",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		// Somente para o Origem
		If nX == 1
			aAdd(aSX3,{	"TUI",Nil,"TUI_SAI" + cAuxCampo,"C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0194/* + cAuxTitul */,STR0194/* + cAuxTitul */,STR0194/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Saída" ### "Saída" ### "Saída"
						STR0195 + cAuxDescr,STR0195 + cAuxDescr,STR0195 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo de Saída" ### "Tipo de Saída" ### "Tipo de Saída"
						"@!",;//Picture
						'Pertence("12")',;//Valid
						X3_EMUSO_USADO,;//Usado
						'If(INCLUI, "1", TUI->TUI_SAI' + cAuxCampo + ')',;//Relacao
						"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
						"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						STR0196,STR0196,STR0196,;//Box Port.,Box Esp.,Box Ing. // "1=Bomba;2=Outra forma" ### "1=Bomba;2=Outra forma" ### "1=Bomba;2=Outra forma"
						"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

			aAdd(aSX3,{	"TUI",Nil,"TUI_BOM" + cAuxCampo,"C",nTQJBOMBA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0091/* + cAuxTitul */,STR0091/* + cAuxTitul */,STR0091/* + cAuxTitul */,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Bomba" ### "Bomba" ### "Bomba"
						STR0091 + cAuxDescr,STR0091 + cAuxDescr,STR0091 + cAuxDescr,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Bomba" ### "Bomba" ### "Bomba"
						"@!",;//Picture
						'MNTA651BOM()',;//Valid
						X3_EMUSO_USADO,;//Usado
						"",;//Relacao
						"MNTGEN",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
						"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						"","","",;//Box Port.,Box Esp.,Box Ing.
						"",'MNTA651WHN()',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

			aAdd(aSX3,{	"TUI",Nil,"TUI_QUANTI","N",nTUIQTDtam,nTUIQTDdec,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0197,STR0197,STR0197,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Quant. Comb." ### "Quant. Comb." ### "Quant. Comb."
						STR0198,STR0198,STR0198,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Quantidade de Combustível" ### "Quantidade de Combustível" ### "Quantidade de Combustível"
						cTUIQTDpic,;//Picture
						'Positivo()',;//Valid
						X3_NAOALTERA_USADO,;//Usado
						"",;//Relacao
						"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
						"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						"","","",;//Box Port.,Box Esp.,Box Ing.
						"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		EndIf

	Next nX

	//------------------------------
	// SX6
	//------------------------------

	aAdd(aSX6, {"MV_NGMOTTR","C",;
					STR0224,; // Desc 1 // "Código do Motivo de Transferências de Combustível"
		 			STR0224,; // Desc 1 // "Código do Motivo de Transferências de Combustível"
					STR0224,; // Desc 1 // "Código do Motivo de Transferências de Combustível"
		 			STR0225,; // Desc 2 // "(tabela TTX - Motivos de Saída de Combustível)"
		 			STR0225,; // Desc 2 // "(tabela TTX - Motivos de Saída de Combustível)"
				 	STR0225,; // Desc 2 // "(tabela TTX - Motivos de Saída de Combustível)"
				 	"",; // Desc 3 //
				 	"",; // Desc 3 //
				 	"",; // Desc 3 //
				 	"TRANSF","TRANSF","TRANSF",; //Conteudo
				 	"S"}) //Propri

	//------------------------------
	// SX7
	//------------------------------

	// TUI: Motivo -> Descrição do Motivo
	aAdd(aSX7,{"TUI_MOTIVO", "001", "TTX->TTX_DESCRI", "TUI_DESMOT", "P", "S", "TTX", 1, 'xFilial("TTX")+M->TUI_MOTIVO', "", "S"})

	// TUI: Posto Origem -> Loja Origem
	aAdd(aSX7,{"TUI_POSORI", "001", "TQF->TQF_LOJA", "TUI_LOJORI", "P", "S", "TQF", 1, 'MNT651SX7C(4)', ".T.", "S"})

	// TUI: Posto Destino -> Loja Destino
	aAdd(aSX7,{"TUI_POSDES", "001", "TQF->TQF_LOJA", "TUI_LOJDES", "P", "S", "TQF", 1, 'MNT651SX7C(3)', ".T.", "S"})

	// TUI: Combustível Origem-> Descrição do Produto Origem
	aAdd(aSX7,{"TUI_COMORI", "001", "TQI->TQI_PRODUT", "TUI_PROORI", "P", "S", "TQI", 1, 'MNT651SX7C(2)', "MNTA651PRO(1)", "S"})

	// TUI: Combustível Destino-> Descrição do Produto Destino
	aAdd(aSX7,{"TUI_COMDES", "001", "TQI->TQI_PRODUT", "TUI_PRODES", "P", "S", "TQI", 1, 'MNT651SX7C(1)', "MNTA651PRO(2)", "S"})

	// TQQ: Posto+Loja -> CNPJ
	aAdd(aSX7,{"TQQ_POSTO", "001", "TQF->TQF_CNPJ", "TQQ_CNPJ", "P", "S", "TQF", 1, 'xFilial("TQF")+M->TQQ_POSTO+M->TQQ_LOJA', "", "S"})
	aAdd(aSX7,{"TQQ_LOJA", "001", "TQF->TQF_CNPJ", "TQQ_CNPJ", "P", "S", "TQF", 1, 'xFilial("TQF")+M->TQQ_POSTO+M->TQQ_LOJA', "", "S"})

	//------------------------------
	// SX9
	//------------------------------
	aAdd(aSX9,{"ST9",Nil,"TQF","T9_CODBEM","TQF_FROTA","S","1","N"," ","S","S"})

	//------------------------------
	// HELPS
	//------------------------------

	//-----
	// TQF
	//-----
	aAdd(aHelp,{"TQF_COMBOI",STR0199,Nil,Nil}) // "Informe se o posto é um Comboio, com um veículo realizando os abastecimentos."
	aAdd(aHelp,{"TQF_FROTA" ,STR0200,Nil,Nil}) // "Código da Frota relacionado ao Comboio."

	//-----
	// TQG
	//-----
	aAdd(aHelp,{"TQG_CODTRA",STR0201,Nil,Nil}) // "Código da Transferência de Combustível que gerou esta Negociação."

	//-----
	// TQH
	//-----
	aAdd(aHelp,{"TQH_CODTRA",STR0202,Nil,Nil}) // "Código da Transferência de Combustível que gerou este Preço Negociado."

	//-----
	// TQN
	//-----
	aAdd(aHelp,{"TQN_CODTRA",STR0203,Nil,Nil}) // "Código da Transferência de Combustível vinculada ao Abastecimento."

	//-----
	// TR0
	//-----
	aAdd(aHelp,{"TR0_FILIAL",STR0006 + ".",Nil,Nil}) // "Filial do Sistema"
	aAdd(aHelp,{"TR0_CODPOS",STR0086 + ".",Nil,Nil}) // "Código do Posto"
	aAdd(aHelp,{"TR0_LOJPOS",STR0088 + ".",Nil,Nil}) // "Loja do Posto"
	aAdd(aHelp,{"TR0_TANPOS",STR0090 + ".",Nil,Nil}) // "Tanque do Posto"
	aAdd(aHelp,{"TR0_BOMPOS",STR0092 + ".",Nil,Nil}) // "Bomba do Posto"
	aAdd(aHelp,{"TR0_TERMIN",STR0094 + " GTFrota (ExcelBr).",Nil,Nil}) // "Número de identificação do Terminal"
	aAdd(aHelp,{"TR0_EXTRA" ,STR0149 + ".",Nil,Nil}) // "Informação Extra"

	//----------
	// TR6 e TQQ
	//----------
	For nX := 1 To 2
		cAuxArqui := If(nX == 1, "TR6", "TQQ")
		cAuxDescr := If(nX == 1, STR0184, STR0185) // "Origem" ### "Destino"

		aAdd(aHelp,{cAuxArqui+"_EMPORI",STR0187 + " " + STR0184 + ".",Nil,Nil}) // "Empresa" ### "Origem"
		aAdd(aHelp,{cAuxArqui+"_FILORI",STR0005 + " " + STR0184 + ".",Nil,Nil}) // "Filial" ### "Origem"
		aAdd(aHelp,{cAuxArqui+"_EMPDES",STR0187 + " " + STR0185 + ".",Nil,Nil}) // "Empresa" ### "Destino"
		aAdd(aHelp,{cAuxArqui+"_FILDES",STR0005 + " " + STR0185 + ".",Nil,Nil}) // "Filial" ### "Destino"
		aAdd(aHelp,{cAuxArqui+"_POSTO" ,STR0086 + ".",Nil,Nil}) // "Código do Posto"
		aAdd(aHelp,{cAuxArqui+"_LOJA"  ,STR0088 + ".",Nil,Nil}) // "Loja do Posto"
		aAdd(aHelp,{cAuxArqui+"_POSDES",STR0086 + " " + STR0185 + ".",Nil,Nil}) // "Código do Posto" ### "Destino"
		aAdd(aHelp,{cAuxArqui+"_LOJDES",STR0088 + " " + STR0185 + ".",Nil,Nil}) // "Loja do Posto" ### "Destino"
		aAdd(aHelp,{cAuxArqui+"_TANDES",STR0090 + " " + STR0185 + ".",Nil,Nil}) // "Tanque do Posto" ### "Destino"
		aAdd(aHelp,{cAuxArqui+"_MOTTRA",STR0166 + ".",Nil,Nil}) // "Motivo da Transferência"
		aAdd(aHelp,{cAuxArqui+"_CONVEN",STR0386 + ".",Nil,Nil}) // "Código do convênio"
	Next nX

	//-----
	// TUI
	//-----
	aAdd(aHelp,{"TUI_FILIAL",STR0006 + ".",Nil,Nil}) // "Filial do Sistema"
	aAdd(aHelp,{"TUI_CODIGO",STR0204,Nil,Nil}) // "Código identificador da Transferência"
	aAdd(aHelp,{"TUI_DATA"  ,STR0167 + ".",Nil,Nil}) // "Data da Transferência"
	aAdd(aHelp,{"TUI_HORA"  ,STR0168 + ".",Nil,Nil}) // "Hora da Transferência"
	aAdd(aHelp,{"TUI_MOTIVO",STR0205 + ".",Nil,Nil}) // "Código do Motivo da Transferência. Na importação da transferência será considerado o motivo informado no parâmetro MV_NGMOTTR."
	aAdd(aHelp,{"TUI_DESMOT",STR0171 + ".",Nil,Nil}) // "Descrição do Motivo"
	aAdd(aHelp,{"TUI_OBSERV",STR0206 + ".",Nil,Nil}) // "Observações da Transferência"
	aAdd(aHelp,{"TUI_RESPON",STR0207 + ".",Nil,Nil}) // "Código do Responsável por cadastrar a Transferência"
	aAdd(aHelp,{"TUI_NOMRES",STR0177 + ".",Nil,Nil}) // "Nome do Responsável"
	aAdd(aHelp,{"TUI_DOC"   ,STR0208 + "." + CRLF + ; // "Documento vinculado à Transferência de Combustível"
								STR0209 + ".",Nil,Nil}) // "Este documento pode ser, por exemplo, uma Nota Fiscal, ou um Documento de Controle Interno para rastrear a Transferência"
	aAdd(aHelp,{"TUI_STATUS",STR0181 + "." + CRLF + ; // "Status da Transferência"
								"- " + STR0210 + CRLF + ; // "Normal: a Transferência irá atualizar o Estoque"
								"- " + STR0211 + CRLF + ; // "Estornada: a Transferência foi estornada no Estoque"
								"- " + STR0212,Nil,Nil}) // "Sem Estoque: a Transferência não atualizará, nem estornará nada no Estoque"
	For nX := 1 To 2
		cAuxCampo := If(nX == 1, "ORI", "DES") // Origem ; Destino
		cAuxDescr := If(nX == 1, STR0184, STR0185) // "Origem" ### "Destino"

		aAdd(aHelp,{"TUI_EMP" + cAuxCampo,STR0187 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Empresa" ### "da Transferência"
		aAdd(aHelp,{"TUI_FIL" + cAuxCampo,STR0005 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Filial" ### "da Transferência"
		aAdd(aHelp,{"TUI_POS" + cAuxCampo,STR0086 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Código do Posto" ### "da Transferência"
		aAdd(aHelp,{"TUI_LOJ" + cAuxCampo,STR0088 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Loja do Posto" ### "da Transferência"
		aAdd(aHelp,{"TUI_TAN" + cAuxCampo,STR0090 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Tanque do Posto" ### "da Transferência"
		aAdd(aHelp,{"TUI_COM" + cAuxCampo,STR0189 + " '" + cAuxDescr + "' " + STR0213 + ".",Nil,Nil}) // "Combustível" ### "da Transferência"
		aAdd(aHelp,{"TUI_PRO" + cAuxCampo,STR0191 + " '" + cAuxDescr + "' " + STR0214 + ".",Nil,Nil}) // "Produto" ### "do Combustível da Transferência"
		aAdd(aHelp,{"TUI_NSE" + cAuxCampo,STR0052 + " '" + cAuxDescr + "' " + STR0215 + ".",Nil,Nil}) // "Número Sequencial" ### "da Movimentação Interna do Estoque gerada pela Transferência"
		// Somente para o Origem
		If nX == 1
			aAdd(aHelp,{"TUI_SAI" + cAuxCampo,STR0216 + " '" + cAuxDescr + "'." + CRLF + ; // "Tipo de Saída do combustível do posto"
										STR0217 + ".",Nil,Nil}) // "Lembrando que, se a saída do combustível for pela Bomba, o Contador da bomba será incrementado"
			aAdd(aHelp,{"TUI_BOM" + cAuxCampo,STR0092 + " '" + cAuxDescr + "' " + STR0213,Nil,Nil}) // "Bomba do Posto" ### "da Transferência"
			aAdd(aHelp,{"TUI_QUANTI",STR0218 + ".",Nil,Nil}) // "Quantidade de Combustível da Transferência"
		EndIf
	Next nX

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT33Fim
Realiza os ajustes finais na base de dados.

@author Wagner Sobral de Lacerda
@since 21/02/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMNT33Fim()

	Local cAlterados := ""
	Local nAlterados := 0

	// Adiciona ao Log a quantidade de registros alterados da base de dados
	NGUpdObserv(Replicate("-",80), .T.)
	NGUpdObserv(Space(3) + STR0219 + CRLF, .T.) // "Alterações na Base de Dados"

	//-----
	// TQF
	//-----
	// Coloca o cambo TQF_COMBOI antes do campo TQF_CODIGO
	NGSX3ORDER("TQF_COMBOI", "TQF", "TQF_CODIGO", , .F.)

	// Seta o conteúdo padrão do campo Comboio para Não
	dbSelectArea("TQF")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()

		If Empty(TQF->TQF_COMBOI)
			RecLock("TQF", .F.)
			TQF->TQF_COMBOI := "2"
			MsUnlock("TQF")

			nAlterados++
		EndIf

		dbSelectArea("TQF")
		dbSkip()
	End

	cAlterados := Transform(nAlterados, "@E 999,999,999,999")
	NGUpdObserv("TQF - " + STR0220 + " " + cAlterados, .T.) // "Quantidade de registros alterados:"

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fSizeCpos
Recebe o tamanho dos campos de acordo com a Empresa aberta.

@author Wagner Sobral de Lacerda
@since 30/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fSizeCpos()

	dbSelectArea("SX3")
	dbSetOrder(2)

	// Tamanho dos campos da tabela SB1
	If dbSeek("B1_COD")
		nSB1COD := SX3->X3_TAMANHO
	Else
		nSB1COD := TAMSX3("B1_COD")[1]
	EndIf

	// Tamanho dos campos da tabela SD1
	If dbSeek("D1_DOC")
		nSD1DOC := SX3->X3_TAMANHO
	Else
		nSD1DOC := TAMSX3("D1_DOC")[1]
	EndIf

	// Tamanho dos campos da tabela SD3
	If dbSeek("D3_NUMSEQ")
		nSD3NUMSEQ := SX3->X3_TAMANHO
	Else
		nSD3NUMSEQ := TAMSX3("D3_NUMSEQ")[1]
	EndIf

	// Tamanho dos campos da tabela ST9
	If dbSeek("T9_CODBEM")
		nST9CODBEM := SX3->X3_TAMANHO
	Else
		nST9CODBEM := TAMSX3("T9_CODBEM")[1]
	EndIf

	// Tamanho dos campos da tabela SYP
	If dbSeek("YP_CHAVE")
		nSYPCHAVE := SX3->X3_TAMANHO
	Else
		nSYPCHAVE := TAMSX3("YP_CHAVE")[1]
	EndIf

	// Tamanho dos campos da tabela TQF
	If dbSeek("TQF_CODIGO")
		nTQFCODIGO := SX3->X3_TAMANHO
	Else
		nTQFCODIGO := TAMSX3("TQF_CODIGO")[1]
	EndIf
	If dbSeek("TQF_LOJA")
		nTQFLOJA := SX3->X3_TAMANHO
	Else
		nTQFLOJA := TAMSX3("TQF_LOJA")[1]
	EndIf

	// Tamanho dos campos das tabelas TQI e TQJ
	If dbSeek("TQI_TANQUE")
		nTQITANQUE := SX3->X3_TAMANHO
	Else
		nTQITANQUE := TAMSX3("TQI_TANQUE")[1]
	EndIf
	If dbSeek("TQJ_BOMBA")
		nTQJBOMBA := SX3->X3_TAMANHO
	Else
		nTQJBOMBA := TAMSX3("TQJ_BOMBA")[1]
	EndIf

	// Tamanho dos campos da tabela TQM
	If dbSeek("TQM_CODCOM")
		nTQMCODCOM := SX3->X3_TAMANHO
	Else
		nTQMCODCOM := TAMSX3("TQM_CODCOM")[1]
	EndIf
	If dbSeek("TQM_CODCON")
		nTQMCODCON := SX3->X3_TAMANHO
	Else
		nTQMCODCON := TAMSX3("TQM_CODCON")[1]
	EndIf

	// Tamanho dos campos da tabela TR0
	nTR0TERMIN := 4

	// Tamanho dos campos da tabela TTX
	If dbSeek("TTX_MOTIVO")
		nTTXMOTIVO := SX3->X3_TAMANHO
	Else
		nTTXMOTIVO := TAMSX3("TTX_MOTIVO")[1]
	EndIf
	If dbSeek("TTX_DESCRI")
		nTTXDESCRI := SX3->X3_TAMANHO
	Else
		nTTXDESCRI := TAMSX3("TTX_DESCRI")[1]
	EndIf

	// Tamanho dos campos da tabela TUI
	nTUICODIGO := 6

	cTUIQTDpic := "@E 999,999.999"
	nTUIQTDtam := 10
	nTUIQTDdec := 3

	cTUIUNIpic := "@E 999,999.999"
	nTUIUNItam := 10
	nTUIUNIdec := 3

	cTUITOTpic := "@E 999,999,999,999.999"
	nTUITOTtam := 16
	nTUITOTdec := 3

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT33Ver
Valida execução do Update na empresa.

@author Wagner Sobral de Lacerda
@since 26/06/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMNT33Ver()

If !NGUPDGFR()
	Return .F.
EndIf

Return .T.
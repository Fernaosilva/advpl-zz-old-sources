#INCLUDE	"UPDINDIC.ch"
#INCLUDE	"Protheus.ch"

#DEFINE _nVersao	4 //Versao do update

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDIND02
Update que atualiza o dicionário/tabelas para a utilização dos Indicadores Gráficos.

TABELAS:
TZ9 - Indicadores Gráficos
TZA - Fórmulas dos Indicadores Gráficos
TZB - Painéis de Indicadores
TZC - Indicadores dos Painéis de Indicadores
TZD - Configurações dos Painéis de Indicadores (estilo 'Profile')
TZE - Histórico dos Resultados e Metas processados dos Indicadores
TZF - Histórico dos Dados processados dos Indicadores
TZG - Histórico dos Parâmetros processados dos Indicadores
TZH - Permissão de Acesso aos Painéis de Indicadores
TZI - Histórico dos Resultados das Variáveis processadas dos Indicadores

@author Wagner Sobral de Lacerda
@since 23/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
User Function UPDIND02()
	
	Local cModulo := "ESP" 
	Local bPrepar := {|| fIND02Ini() }
	Local nVersao := _nVersao
	Local bFinish := Nil
	Local bVerEmp := {|| fIND02Ver() }
	
	// Tamanho dos campos da tabela TZ2
	Private nTZ2CODVAR := 1
	Private nTZ2TITULO := 1
	
	// Tamanho dos campos da tabela TZ3
	Private nTZ3ORDEM  := 1
	Private nTZ3CODPAR := 1
	
	// Tamanho dos campos da tabela TZ5
	Private nTZ5CODIND := 1
	Private nTZ5NOME   := 1
	Private nTZ5FORMUL := 1
	Private nTZ5TIPRES := 1
	Private nTZ5VALOR1 := 1
	Private nTZ5TIPVAL := 1
	
	// Tamanho dos campos da tabela TZ9
	Private nTZ9CODIGO := 1
	Private nTZ9TITULO := 1
	Private nTZ9CODUSU := 1
	Private nTZ9NOMUSU := 1
	Private nTZ9MODULO := 1
	Private nTZ9NOMMOD := 1
	
	// Tamanho dos campos da tabela TZB
	Private nTZBCODIGO := 1
	
	// Tamanho dos campos da tabela TZD
	Private nTZDFUNPAI := 1
	Private nTZDCFGTIP := 1
	Private nTZDCFGRES := 1
	
	// Tamanho dos campos da tabela TZE
	Private nTZECODIGO := 1
	
	// Tamanho dos campos da tabela TZF
	Private nTZFSEQUEN := 1
	
	// Tamanho dos campos da tabela SYP
	Private nSYPCHAVE := 1
	
	// ComboBox do campo Tipo de META
	Private cCBoxMeta := "1=Maior que;2=Maior que ou igual a;3=Menor que;4=Menor que ou igual a;5=Dentro do intervalo;6=Fora do intervalo;7=Igual a;8=Diferente de"
	
	// Variáveis do dicionário
	Private aSX2 := {}
	Private aSIX := {}
	Private aSX3 := {}
	Private aSX6 := {}
	Private aSX7 := {}
	Private aSX9 := {}
	Private aSXB := {}
	Private aHelp:= {}
	Private aSx3Alter := {}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fIND02Ini
Prepara o dicionário de dados.

@author Wagner Sobral de Lacerda
@since 23/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fIND02Ini()
	
	// Variável da Consulta SXB
	Local cConsSXB := ""
	
	// Tamanho dos campos da tabela TZ2
	Private nTZ2CODVAR := 1
	Private nTZ2TITULO := 1
	
	// Tamanho dos campos da tabela TZ3
	Private nTZ3ORDEM  := 1
	Private nTZ3CODPAR := 1
	
	// Tamanho dos campos da tabela TZ5
	Private nTZ5CODIND := 1
	Private nTZ5NOME   := 1
	Private nTZ5FORMUL := 1
	Private nTZ5TIPRES := 1
	Private nTZ5VALOR1 := 1
	Private nTZ5TIPVAL := 1
	
	// Tamanho dos campos da tabela TZ9
	Private nTZ9CODIGO := 1
	Private nTZ9TITULO := 1
	Private nTZ9CODUSU := 1
	Private nTZ9NOMUSU := 1
	Private nTZ9MODULO := 1
	Private nTZ9NOMMOD := 1
	
	// Tamanho dos campos da tabela TZB
	Private nTZBCODIGO := 1
	
	// Tamanho dos campos da tabela TZD
	Private nTZDFUNPAI := 1
	Private nTZDCFGTIP := 1
	Private nTZDCFGRES := 1
	
	// Tamanho dos campos da tabela TZE
	Private nTZECODIGO := 1
	
	// Tamanho dos campos da tabela TZF
	Private nTZFSEQUEN := 1
	
	// Tamanho dos campos da tabela SYP
	Private nSYPCHAVE := 1
	
	// ComboBox do campo Tipo de META
	Private cCBoxMeta := "1=Maior que;2=Maior que ou igual a;3=Menor que;4=Menor que ou igual a;5=Dentro do intervalo;6=Fora do intervalo;7=Igual a;8=Diferente de"
	
	// Zera variáveis Private
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSX9 := {}
	aSXB := {}
	aHelp:= {}
	aSx3Alter := {}
	
	//--------------------
	// Tamanho dos Campos
	//--------------------
	fSizeCpos()
	
	//-----
	// SX2
	//-----
	
	//--- TZ9
	aAdd(aSX2,{"TZ9", Nil, "Indicadores Gráficos", "Indicadores Gráficos", "Indicadores Gráficos", "E", "TZ9_FILIAL+TZ9_CODIGO"})
	
	//--- TZA
	aAdd(aSX2,{"TZA", Nil, "Fórmulas Ind. Gráficos", "Fórmulas Ind. Gráficos", "Fórmulas Ind. Gráficos", "E", "TZA_FILIAL+TZA_CODGRA+TZA_CODIND"})
	
	//--- TZB
	aAdd(aSX2,{"TZB", Nil, "Painéis de Indicadores", "Painéis de Indicadores", "Painéis de Indicadores", "E", "TZB_FILIAL+TZB_CODIGO"})
	
	//--- TZC
	aAdd(aSX2,{"TZC", Nil, "Itens do Painel de Ind.", "Itens do Painel de Ind.", "Itens do Painel de Ind.", "E", "TZC_FILIAL+TZC_CODPNL+TZC_CODIND"})
	
	//--- TZD
	aAdd(aSX2,{"TZD", Nil, "Config. Painel de Ind.", "Config. Painel de Ind.", "Config. Painel de Ind.", "E", "TZD_FILIAL+TZD_CODUSR+TZD_CODPNL+TZD_FUNPAI+TZD_CFGTIP+TZD_CFGAX1"})
	
	//--- TZE
	aAdd(aSX2,{"TZE", Nil, "Hist. Resultados Indicadores", "Hist. Resultados Indicadores", "Hist. Resultados Indicadores", "E", "TZE_FILIAL+TZE_CODIGO"})
	
	//--- TZF
	aAdd(aSX2,{"TZF", Nil, "Hist. Dados Indicadores", "Hist. Dados Indicadores", "Hist. Dados Indicadores", "E", "TZF_FILIAL+TZF_CODIGO+TZF_VARIAV+TZF_SEQUEN+TZF_TABELA+TZF_CAMPO"})
	
	//--- TZG
	aAdd(aSX2,{"TZG", Nil, "Hist. Parâmetros Indicadores", "Hist. Parâmetros Indicadores", "Hist. Parâmetros Indicadores", "E", "TZG_FILIAL+TZG_CODIGO+TZG_VARIAV+TZG_ORDEM+TZG_PARAM"})
	
	//--- TZH
	aAdd(aSX2,{"TZH", Nil, "Permissão de Acesso Painéis", "Permissão de Acesso Painéis", "Permissão de Acesso Painéis", "E", "TZH_FILIAL+TZH_CODPNL+TZH_TIPO+TZH_USRGRP"})
	
	//--- TZI
	aAdd(aSX2,{"TZI", Nil, "Hist. Resultados Variáveis", "Hist. Resultados Variáveis", "Hist. Resultados Variáveis", "E", "TZI_FILIAL+TZI_CODIGO+TZI_VARIAV"})
	
	//-----
	// SIX
	//-----
	
	//--- TZ9
	aAdd(aSIX,{"TZ9", "1", "TZ9_FILIAL+TZ9_CODIGO",;
				"Código Indicador Gráfico",;
				"Código Indicador Gráfico",;
				"Código Indicador Gráfico",;
				"S", "S"})
	
	aAdd(aSIX,{"TZ9", "2", "TZ9_FILIAL+DTOS(TZ9_DTCAD)+TZ9_HRCAD+TZ9_MODULO+TZ9_PROPRI",;
				"Data do Cadastro + Hora do Cadastro + Módulo do Indicador + Proprietário",;
				"Data do Cadastro + Hora do Cadastro + Módulo do Indicador + Proprietário",;
				"Data do Cadastro + Hora do Cadastro + Módulo do Indicador + Proprietário",;
				"S", "S"})
	
	//--- TZA
	aAdd(aSIX,{"TZA", "1", "TZA_FILIAL+TZA_CODGRA+TZA_CODIND",;
				"Código Indicador Gráfico + Código da Fórmula",;
				"Código Indicador Gráfico + Código da Fórmula",;
				"Código Indicador Gráfico + Código da Fórmula",;
				"S", "S"})
	aAdd(aSIX,{"TZA", "2", "TZA_FILIAL+TZA_CODIND",;
				"Código da Fórmula",;
				"Código da Fórmula",;
				"Código da Fórmula",;
				"S", "S"})
	
	//--- TZB
	aAdd(aSIX,{"TZB", "1", "TZB_FILIAL+TZB_CODIGO",;
				"Código do Painel",;
				"Código do Painel",;
				"Código do Painel",;
				"S", "S"})
	
	aAdd(aSIX,{"TZB", "2", "TZB_FILIAL+TZB_MODULO+TZB_CODIGO",;
				"Módulo + Código do Painel",;
				"Módulo + Código do Painel",;
				"Módulo + Código do Painel",;
				"S", "S"})
	
	aAdd(aSIX,{"TZB", "3", "TZB_FILIAL+TZB_MODULO+TZB_CODUSU+TZB_CODIGO",;
				"Módulo + Usuário + Código do Painel",;
				"Módulo + Usuário + Código do Painel",;
				"Módulo + Usuário + Código do Painel",;
				"S", "S"})
	
	aAdd(aSIX,{"TZB", "4", "TZB_FILIAL+TZB_CODUSU+TZB_MODULO+TZB_CODIGO",;
				"Usuário + Módulo + Código do Painel",;
				"Usuário + Módulo + Código do Painel",;
				"Usuário + Módulo + Código do Painel",;
				"S", "S"})
	
	//--- TZC
	aAdd(aSIX,{"TZC", "1", "TZC_FILIAL+TZC_CODPNL+TZC_CODIND",;
				"Código Painel + Código Indicador",;
				"Código Painel + Código Indicador",;
				"Código Painel + Código Indicador",;
				"S", "S"})
	/*
	aAdd(aSIX,{"TZC", "2", "TZC_FILIAL+TZC_CODPNL+TZC_CODIND",;
				"Código Painel + Código Indicador",;
				"Código Painel + Código Indicador",;
				"Código Painel + Código Indicador",;
				"S", "S"})
	*/
	//--- TZD
	aAdd(aSIX,{"TZD", "1", "TZD_FILIAL+TZD_CODUSR+TZD_CODPNL+TZD_FUNPAI+TZD_CFGTIP+TZD_CFGAX1",;
				"Usuário + Código Painel + Função Pai + Config. + Aux.01 + Aux.02",;
				"Usuário + Código Painel + Função Pai + Config. + Aux.01 + Aux.02",;
				"Usuário + Código Painel + Função Pai + Config. + Aux.01 + Aux.02",;
				"S", "S"})
	
	//--- TZE
	aAdd(aSIX,{"TZE", "1", "TZE_FILIAL+TZE_CODIGO",;
				"Código ID",;
				"Código ID",;
				"Código ID",;
				"S", "S"})
				
	aAdd(aSIX,{"TZE", "2", "TZE_FILIAL+TZE_INDIC+TZE_CODIGO",;
				"Código Indicador + Código ID",;
				"Código Indicador + Código ID",;
				"Código Indicador + Código ID",;
				"S", "S"})
	
	//--- TZF
	aAdd(aSIX,{"TZF", "1", "TZF_FILIAL+TZF_CODIGO+TZF_VARIAV+TZF_SEQUEN+TZF_TABELA+TZF_CAMPO",;
				"Código ID + Variável + Sequência + Tabela + Campo",;
				"Código ID + Variável + Sequência + Tabela + Campo",;
				"Código ID + Variável + Sequência + Tabela + Campo",;
				"S", "S"})
	
	aAdd(aSIX,{"TZF", "2", "TZF_FILIAL+TZF_CODIGO+TZF_VARIAV+TZF_TABELA+TZF_SEQUEN+TZF_CAMPO",;
				"Código ID + Variável + Tabela + Sequência + Campo",;
				"Código ID + Variável + Tabela + Sequência + Campo",;
				"Código ID + Variável + Tabela + Sequência + Campo",;
				"S", "S"})
	
	aAdd(aSIX,{"TZF", "3", "TZF_FILIAL+TZF_CODIGO+TZF_VARIAV+TZF_TABELA+TZF_SEQUEN+TZF_ORDEM+TZF_CAMPO",;
				"Código ID + Variável + Tabela + Sequência + Ordem + Campo",;
				"Código ID + Variável + Tabela + Sequência + Ordem + Campo",;
				"Código ID + Variável + Tabela + Sequência + Ordem + Campo",;
				"S", "S"})
	
	aAdd(aSIX,{"TZF", "4", "TZF_FILIAL+TZF_CODIGO+TZF_VARIAV+TZF_TABELA+TZF_CAMPO+TZF_SEQUEN",;
				"Código ID + Variável + Tabela + Campo + Sequência",;
				"Código ID + Variável + Tabela + Campo + Sequência",;
				"Código ID + Variável + Tabela + Campo + Sequência",;
				"S", "S"})
	
	//--- TZG
	aAdd(aSIX,{"TZG", "1", "TZG_FILIAL+TZG_CODIGO+TZG_VARIAV+TZG_ORDEM+TZG_PARAM",;
				"Código ID + Variável + Ordem + Parâmetro",;
				"Código ID + Variável + Ordem + Parâmetro",;
				"Código ID + Variável + Ordem + Parâmetro",;
				"S", "S"})
	
	aAdd(aSIX,{"TZG", "2", "TZG_FILIAL+TZG_CODIGO+TZG_VARIAV+TZG_PARAM+TZG_ORDEM",;
				"Código ID + Variável + Parâmetro + Ordem",;
				"Código ID + Variável + Parâmetro + Ordem",;
				"Código ID + Variável + Parâmetro + Ordem",;
				"S", "S"})
	
	
	//--- TZH
	aAdd(aSIX,{"TZH", "1", "TZH_FILIAL+TZH_CODPNL+TZH_TIPO+TZH_USRGRP",;
				"Painel + Tipo + Código",;
				"Painel + Tipo + Código",;
				"Painel + Tipo + Código",;
				"S", "S"})
	
	aAdd(aSIX,{"TZH", "2", "TZH_FILIAL+TZH_CODPNL+TZH_USRGRP+TZH_TIPO",;
				"Painel + Código + Tipo",;
				"Painel + Código + Tipo",;
				"Painel + Código + Tipo",;
				"S", "S"})
	
	//--- TZG
	aAdd(aSIX,{"TZI", "1", "TZI_FILIAL+TZI_CODIGO+TZI_VARIAV",;
				"Código ID + Variável",;
				"Código ID + Variável",;
				"Código ID + Variável",;
				"S", "S"})
	
	//-----
	// SX3
	//-----
	
	//--- TZ5
	aAdd(aSX3Alter, {"TZ5", "TZ5_TIPRES", "X3_CBOX"   , "#NGIND005BX()"})
	aAdd(aSX3Alter, {"TZ5", "TZ5_TIPRES", "X3_CBOXSPA", "#NGIND005BX()"})
	aAdd(aSX3Alter, {"TZ5", "TZ5_TIPRES", "X3_CBOXENG", "#NGIND005BX()"})
	
	//--- TZ9
	fTZ9Cabec()
	fTZ9Vals()
	fTZ9Cores()
	
	//--- TZA
	fTZADetail()
	
	//--- TZB
	fTZBPainel()
	
	//--- TZC
	fTZCIndics()
	
	//--- TZD
	fTZDProfile()
	
	//--- TZE
	fTZEHisRes()
	
	//--- TZF
	fTZFHisDad()
	
	//--- TZG
	fTZGHisPar()
	
	//--- TZH
	fTZHPermis()
	
	//--- TZI
	fTZIHisVar()
	
	//------------------------------
	// SX6
	//------------------------------
	
	aAdd(aSX6, {"MV_NGIND01","C",;
					"Habilita ou Desabilita o Histórico dos Indicadores",; // Desc 1 // "Habilita ou Desabilita o Histórico dos Indicadores"
		 			"Habilita ou Desabilita o Histórico dos Indicadores",; // Desc 1 // "Habilita ou Desabilita o Histórico dos Indicadores"
					"Habilita ou Desabilita o Histórico dos Indicadores",; // Desc 1 // "Habilita ou Desabilita o Histórico dos Indicadores"
		 			"0=Desabilita ; 1=Histórico Resumido ; ",; // Desc 2 // "0=Desabilita ; 1=Histórico Resumido ; "
		 			"0=Desabilita ; 1=Histórico Resumido ; ",; // Desc 2 // "0=Desabilita ; 1=Histórico Resumido ; "
				 	"0=Desabilita ; 1=Histórico Resumido ; ",; // Desc 2 // "0=Desabilita ; 1=Histórico Resumido ; "
				 	"2=Histórico Completo (oneroso)",; // Desc 3 // "3=Histórico Completo (oneroso)"
				 	"2=Histórico Completo (oneroso)",; // Desc 3 //"3=Histórico Completo (oneroso)"
				 	"2=Histórico Completo (oneroso)",; // Desc 3 //"3=Histórico Completo (oneroso)"
				 	"1","1","1",; //Conteudo
				 	"S"}) //Propri
	
	//-----
	// SX7
	//-----
	
	aAdd(aSX7,{"TZA_CODIND", "001", "TZ5->TZ5_NOME", "TZA_NOMIND", "P", "S", "TZ5", 1, 'xFilial("TZA")+M->TZ9_MODULO+M->TZA_CODIND', "", "S"})
	
	//-----
	// SXB
	//-----
	
	// Consulta das Fórmulas de Indicadores (tabela TZ5) relacionadas ao Indicador Gráfico (tabela TZ9)
	cConsSXB := "TZ5TZ9"
	fDeletSXB(cConsSXB)
	aAdd(aSXB,{cConsSXB, "1", "01", "DB", "Indicadores"         , "Indicadores"       , "Indicadores", "TZ5"})
	aAdd(aSXB,{cConsSXB, "2", "01", "01", RetTitle("TZ5_CODIND"), RetTitle("TZ5_CODIND"), RetTitle("TZ5_CODIND"), ""})
	aAdd(aSXB,{cConsSXB, "4", "01", "01", RetTitle("TZ5_CODIND"), RetTitle("TZ5_CODIND"), RetTitle("TZ5_CODIND"), "TZ5_CODIND"})
	aAdd(aSXB,{cConsSXB, "4", "01", "02", RetTitle("TZ5_NOME")  , RetTitle("TZ5_NOME")  , RetTitle("TZ5_NOME")  , "TZ5_NOME"})
	aAdd(aSXB,{cConsSXB, "4", "01", "03", RetTitle("TZ5_MODULO"), RetTitle("TZ5_MODULO"), RetTitle("TZ5_MODULO"), "TZ5_MODULO"})
	aAdd(aSXB,{cConsSXB, "5", "01", ""  , ""                    , ""                  , "" , "TZ5->TZ5_CODIND"})
	aAdd(aSXB,{cConsSXB, "6", "01", ""  , ""                    , ""                  , "" , "TZ5->TZ5_MODULO == M->TZ9_MODULO"})
	
	// Consulta da tabela TZB (Painéis de Indicadores)
	cConsSXB := "TZB"
	fDeletSXB(cConsSXB)
	aAdd(aSXB,{cConsSXB, "1", "01", "DB", "Painéis de Indicadores", "Painéis de Indicadores", "Painéis de Indicadores", "TZB"})
	aAdd(aSXB,{cConsSXB, "2", "01", "01", "Painel", "Painel", "Painel", ""})
	aAdd(aSXB,{cConsSXB, "4", "01", "01", "Painel", "Painel", "Painel", "TZB_CODIGO"})
	aAdd(aSXB,{cConsSXB, "4", "01", "02", "Nome", "Nome", "Nome", "TZB_NOME"})
	aAdd(aSXB,{cConsSXB, "4", "01", "03", "Usuário", "Usuário", "Usuário", "UsrFullName(TZB->TZB_CODUSU)"})	
	aAdd(aSXB,{cConsSXB, "5", "01", ""  , "", "", "", "TZB->TZB_CODIGO"})
	aAdd(aSXB,{cConsSXB, "6", "01", ""  , "", "", "", "TZB->TZB_MODULO == Str(nModulo,2) .And. TZB->TZB_ATIVO == '1'"})
	
	// Consulta do Histórico de Indicadores
	cConsSXB := "TZE"
	fDeletSXB(cConsSXB)
	aAdd(aSXB,{cConsSXB, "1", "01", "DB", "Histórico Indicadores", "Histórico Indicadores", "Histórico Indicadores", "TZE"})
	aAdd(aSXB,{cConsSXB, "2", "01", "01", "Código", "Código", "Código", ""})
	aAdd(aSXB,{cConsSXB, "2", "02", "01", "Indicador", "Indicador", "Indicador", ""})
	aAdd(aSXB,{cConsSXB, "4", "01", "01", "Código", "Código", "Código", "TZE_CODIGO"})
	aAdd(aSXB,{cConsSXB, "4", "01", "02", "Indicador", "Indicador", "Indicador", "TZE_INDIC"})
	aAdd(aSXB,{cConsSXB, "4", "01", "02", "Data", "Data", "Data", "TZE_DATA"})
	aAdd(aSXB,{cConsSXB, "4", "01", "03", "Hora", "Hora", "Hora", "TZE_HORA"})
	aAdd(aSXB,{cConsSXB, "5", "01", ""  , "", "", "", "TZE->TZE_CODIGO"})
	aAdd(aSXB,{cConsSXB, "6", "01", ""  , "", "", "", "TZE->TZE_MODULO == Str(nModulo,2)"})
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fSizeCpos
Recebe o tamanho dos campos de acordo com a Empresa aberta.

@author Wagner Sobral de Lacerda
@since 07/03/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fSizeCpos()
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	// Tamanho dos campos da tabela TZ2
	nTZ2CODVAR := If(dbSeek("TZ2_CODVAR"), SX3->X3_TAMANHO, TAMSX3("TZ2_CODVAR")[1])
	nTZ2TITULO := If(dbSeek("TZ2_TITULO"), SX3->X3_TAMANHO, TAMSX3("TZ2_TITULO")[1])
	
	// Tamanho dos campos da tabela TZ3
	nTZ3ORDEM  := If(dbSeek("TZ3_ORDEM") , SX3->X3_TAMANHO, TAMSX3("TZ3_ORDEM")[1])
	nTZ3CODPAR := If(dbSeek("TZ3_CODPAR"), SX3->X3_TAMANHO, TAMSX3("TZ3_CODPAR")[1])
	
	// Tamanho dos campos da tabela TZ5
	nTZ5CODIND := If(dbSeek("TZ5_CODIND"), SX3->X3_TAMANHO, TAMSX3("TZ5_CODIND")[1])
	nTZ5NOME   := If(dbSeek("TZ5_NOME")  , SX3->X3_TAMANHO, TAMSX3("TZ5_NOME")[1]  )
	nTZ5FORMUL := If(dbSeek("TZ5_FORMUL"), SX3->X3_TAMANHO, TAMSX3("TZ5_FORMUL")[1])
	nTZ5TIPRES := If(dbSeek("TZ5_TIPRES"), SX3->X3_TAMANHO, TAMSX3("TZ5_TIPRES")[1])
	nTZ5VALOR1 := If(dbSeek("TZ5_VALOR1"), SX3->X3_TAMANHO, TAMSX3("TZ5_VALOR1")[1])
	nTZ5TIPVAL := If(dbSeek("TZ5_TIPVAL"), SX3->X3_TAMANHO, TAMSX3("TZ5_TIPVAL")[1])
	
	// Tamanho dos campos da tabela TZ9
	nTZ9CODIGO := 03
	nTZ9TITULO := 25
	nTZ9CODUSU := 06
	nTZ9NOMUSU := 40
	nTZ9MODULO := 02
	nTZ9NOMMOD := 40
	
	// Tamanho dos campos da tabela TZB
	nTZBCODIGO := 06
	nTZBSEQPNL := 02
	
	// Tamanho dos campos da tabela TZD
	nTZDFUNPAI := 15
	nTZDCFGTIP := 15
	nTZDCFGRES := 100
	
	// Tamanho dos campos da tabela TZE
	nTZECODIGO := 15
	
	// Tamanho dos campos da tabela TZF
	nTZFSEQUEN := 05
	
	// Tamanho dos campos da tabela SYP
	nSYPCHAVE := If(dbSeek("YP_CHAVE"), SX3->X3_TAMANHO, TAMSX3("YP_CHAVE")[1])
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fDeletSXB
Deleta uma Consulta do SXB.

@author Wagner Sobral de Lacerda
@since 03/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fDeletSXB(cCodSXB)
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	dbSeek(cCodSXB, .T.)
	While !Eof() .And. AllTrim(SXB->XB_ALIAS) == AllTrim(cCodSXB)
		RecLock("SXB", .F.)
		dbDelete()
		MsUnlock("SXB")
		dbSelectArea("SXB")
		dbSkip()
	End
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZ9                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZ9Cabec
Prepara o dicionário de dados: Cabeçalho Principal

@author Wagner Sobral de Lacerda
@since 24/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZ9Cabec()

	aAdd(aSX3,{	"TZ9",Nil,"TZ9_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_CODIGO","C",nTZ9CODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código Indicador Gráfico","Código Indicador Gráfico","Código Indicador Gráfico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, GETSXENUM("TZ9", "TZ9_CODIGO"), TZ9->TZ9_CODIGO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_TITULO","C",nTZ9TITULO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Título","Título","Título",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Título do Indicador","Título do Indicador","Título do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_SUBTIT","C",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Subtítulo","Subtítulo","Subtítulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Subtítulo do Indicador","Subtítulo do Indicador","Subtítulo do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_DESCRI","M",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descrição","Descrição","Descrição",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Descrição do Indicador","Descrição do Indicador","Descrição do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "", MsMM(TZ9->TZ9_CODDES, , , , 3))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_CODDES","C",nSYPCHAVE,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código Desc.","Código Desc.","Código Desc.",; //Tit. Port.,Tit.Esp.,Tit.Ing. // "aaa" ### "aaa" ### "aaa"
				"Código da Descrição SYP","Código da Descrição SYP","Código da Descrição SYP",;//Desc. Port.,Desc.Esp.,Desc.Ing. // "aaa" ### "aaa" ### "aaa"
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
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_PROPRI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Proprietário","Proprietário","Proprietário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Proprietário do Indicador","Proprietário do Indicador","Proprietário do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "2", TZ9->TZ9_PROPRI)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
					"1=Protheus;2=Usuário",;
					"1=Protheus;2=Usuário",;
					"1=Protheus;2=Usuário",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_DTCAD","D",08,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Dt. Cad.","Dt. Cad.","Dt. Cad.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Data do Cadastro","Data do Cadastro","Data do Cadastro",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"99/99/9999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, dDataBase, TZ9->TZ9_DTCAD)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_HRCAD","C",05,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Hr. Cad.","Hr. Cad.","Hr. Cad.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Hora do Cadastro","Hora do Cadastro","Hora do Cadastro",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"99:99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, SubStr(Time(),1,5), TZ9->TZ9_HRCAD)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_USCAD","C",nTZ9CODUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Usuário","Usuário","Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Usuário do Cadastro","Usuário do Cadastro","Usuário do Cadastro",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, RetCodUsr(), TZ9->TZ9_USCAD)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_NOCAD","C",nTZ9NOMUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Usuário","Nome Usuário","Nome Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Usuário do Cad.","Nome do Usuário do Cad.","Nome do Usuário do Cad.",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, UsrFullName(RetCodUsr()), UsrFullName(TZ9->TZ9_USCAD))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'UsrFullName(TZ9->TZ9_USCAD)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_ATIVO","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ativo?","Ativo?","Ativo?",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Indicador Ativo?","Indicador Ativo?","Indicador Ativo?",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "1", TZ9->TZ9_ATIVO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;//Box Port.,Box Esp.,Box Ing.
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_MODULO","C",nTZ9MODULO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Módulo","Módulo","Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Módulo do Indicador","Módulo do Indicador","Módulo do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'NGIND007MD()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(INCLUI, Str(nModulo,2), TZ9->TZ9_MODULO)',;//Relacao
				"MNTGEN",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_NOMMOD","C",nTZ9NOMMOD,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Módulo","Nome Módulo","Nome Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Módulo do Painel","Nome do Módulo do Painel","Nome do Módulo do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, NGRetModNa(nModulo), NGRetModNa(TZ9->TZ9_MODULO))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'NGRetModNa(TZ9->TZ9_MODULO)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_MODELO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Modelo","Modelo","Modelo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Modelo do Indicador","Modelo do Indicador","Modelo do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'Pertence("123")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "1", TZ9->TZ9_MODELO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
					"#NGIND007BX()",;
					"#NGIND007BX()",;
					"#NGIND007BX()",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_TIPCON","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Conteúdo","Conteúdo","Conteúdo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Conteúdo","Tipo de Conteúdo","Tipo de Conteúdo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "1", TZ9->TZ9_TIPCON)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
					"1=Numérico;2=Horário",;
					"1=Numérico;2=Horário",;
					"1=Numérico;2=Horário",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZ9_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZ9_CODIGO","Código identificador do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_TITULO","Título do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_SUBTIT","Subtítulo do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_DESCRI","Descrição do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_PROPRI","Proprietário do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_DTCAD" ,"Data do Cadastro do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_HRCAD" ,"Hora do Cadastro do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_USCAD" ,"Código do Usuário do Cadastro do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_NOCAD" ,"Nome do Usuário do Cadastro do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_ATIVO" ,"Indica se o"+" "+"Indicador Gráfico"+" "+"está ativo"+"." + CRLF + ;
								"Se estiver inativo, significa que não poderá ser consultado.",Nil,Nil})
	aAdd(aHelp,{"TZ9_MODULO","Indica para qual Módulo do Ambiente o"+" "+"Indicador Gráfico"+" "+"está ativo"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_MODELO","Modelo do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_TIPCON","Tipo de Conteúdo do"+" "+"Indicador Gráfico"+"." + CRLF + ;
								"Este conteúdo influencia na apresentação dos valores no Indicador.",Nil,Nil})
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZ9Vals
Prepara o dicionário de dados: Valores do Indicador

@author Wagner Sobral de Lacerda
@since 24/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZ9Vals()
	
	Local cAuxCodigo := ""
	Local nX := 0
	
	// Quantidade Máxima de Valores no Indicador
	Local nQtdVAL := 7
	Local nTamVAL := 9
	Local nDecVAL := 2
	Local nTamLEG := 060
	
	For nX := 1 To nQtdVAL
		cAuxCodigo := PADL(nX,2,"0")
		
		aAdd(aSX3,{	"TZ9",Nil,"TZ9_VAL"+cAuxCodigo,"N",nTamVAL,nDecVAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Valor"+" "+cAuxCodigo,"Valor"+" "+cAuxCodigo,"Valor"+" "+cAuxCodigo,; //Tit. Port.,Tit.Esp.,Tit.Ing.
					"Valor"+" "+cAuxCodigo,"Valor"+" "+cAuxCodigo,"Valor"+" "+cAuxCodigo,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@E 999,999.99",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	Next nQtdVAL
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_SECMIN","N",nTamVAL,nDecVAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Sec. Mín.","Sec. Mín.","Sec. Mín.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Porcentagem Seção Mínima","Porcentagem Seção Mínima","Porcentagem Seção Mínima",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 999.99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_SECMAX","N",nTamVAL,nDecVAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Sec. Máx.","Sec. Máx.","Sec. Máx.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Porcentagem Seção Máxima","Porcentagem Seção Máxima","Porcentagem Seção Máxima",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 999.99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_LEGMIN","C",nTamLEG,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Leg. Mín.","Leg. Mín.","Leg. Mín.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Legenda Seção Mínima","Legenda Seção Mínima","Legenda Seção Mínima",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_LEGMED","C",nTamLEG,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Leg. Inter.","Leg. Inter.","Leg. Inter.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Legenda Seção Intermed.","Legenda Seção Intermed.","Legenda Seção Intermed.",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZ9",Nil,"TZ9_LEGMAX","C",nTamLEG,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Leg. Máx.","Leg. Máx.","Leg. Máx.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Legenda Seção Máxima","Legenda Seção Máxima","Legenda Seção Máxima",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	For nX := 1 To nQtdVAL
		cAuxCodigo := PADL(nX,2,"0")
		
		aAdd(aHelp,{"TZ9_VAL"+cAuxCodigo,"Valor"+" "+cAuxCodigo+" "+"do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	Next nQtdVAL
	aAdd(aHelp,{"TZ9_SECMIN","Valor que indica a distribuição da Seção Mínima (o quanto ela ocupa) no"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_SECMAX","Valor que indica a distribuição da Seção Máxima (o quanto ela ocupa) no"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZ9_LEGMIN","Legenda da Seção Mínima.",Nil,Nil})
	aAdd(aHelp,{"TZ9_LEGMED","Legenda da Seção Intermediária.",Nil,Nil})
	aAdd(aHelp,{"TZ9_LEGMAX","Legenda da Seção Máxima.",Nil,Nil})
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZ9Cores
Prepara o dicionário de dados: Cores do Indicador

@author Wagner Sobral de Lacerda
@since 24/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZ9Cores()
	
	Local cAuxCodigo := ""
	Local cAuxTitulo := "", cAuxDescri := ""
	Local nX := 0
	
	//Quantidade Maxima de Cores no Indicador
	Local nQtdSOM := 3
	Local nQtdCOR := 14
	Local nTamCOR := 7
	
	For nX := 1 To nQtdSOM
		cAuxCodigo := PADL(nX,2,"0")
		If nX == 1
			cAuxTitulo := "Centr."
			cAuxDescri := "Central"
		ElseIf nX == 2
			cAuxTitulo := "Inf."
			cAuxDescri := "Inferior"
		ElseIf nX == 3
			cAuxTitulo := "Aux."
			cAuxDescri := "Auxiliar"
		EndIf
		
		aAdd(aSX3,{	"TZ9",Nil,"TZ9_SOMB"+cAuxCodigo,"C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Somb."+" "+cAuxTitulo,"Somb."+" "+cAuxTitulo,"Somb."+" "+cAuxTitulo,; //Tit. Port.,Tit.Esp.,Tit.Ing.
					"Sombreamento"+" "+cAuxDescri,"Sombreamento"+" "+cAuxDescri,"Sombreamento"+" "+cAuxDescri,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI, "2", TZ9->'+"TZ9_SOMB"+cAuxCodigo+')',;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	Next nX
	
	For nX := 1 To nQtdCOR
		cAuxCodigo := PADL(nX,2,"0")
		
		aAdd(aSX3,{	"TZ9",Nil,"TZ9_COR"+cAuxCodigo,"C",nTamCOR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Cor"+" "+cAuxCodigo,"Cor"+" "+cAuxCodigo,"Cor"+" "+cAuxCodigo,; //Tit. Port.,Tit.Esp.,Tit.Ing.
					"Cor"+" "+cAuxCodigo,"Cor"+" "+cAuxCodigo,"Cor"+" "+cAuxCodigo,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	Next nQtdCOR
	
	//-------
	// HELPS
	//-------
	For nX := 1 To nQtdSOM
		cAuxCodigo := PADL(nX,2,"0")
		If nX == 1
			cAuxDescri := "Central"
		ElseIf nX == 2
			cAuxDescri := "Inferior"
		ElseIf nX == 3
			cAuxDescri := "Auxiliar"
		EndIf
		
		aAdd(aHelp,{"TZ9_SOMB"+cAuxCodigo,"Sombreamento"+" "+cAuxDescri+" "+"do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	Next nQtdVAL
	For nX := 1 To nQtdCOR
		cAuxCodigo := PADL(nX,2,"0")
		
		aAdd(aHelp,{"TZ9_COR"+cAuxCodigo,"Cor"+" "+cAuxCodigo+" "+"do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	Next nQtdVAL
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZA                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZADetail
Prepara o dicionário de dados: Fórmulas relacionadas ao Indicador Gráfico.

@author Wagner Sobral de Lacerda
@since 24/01/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZADetail()
	
	aAdd(aSX3,{	"TZA",Nil,"TZA_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZA",Nil,"TZA_CODGRA","C",nTZ9CODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cód. Gráf.","Cód. Gráf.","Cód. Gráf.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código Indicador Gráfico","Código Indicador Gráfico","Código Indicador Gráfico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'ExistCpo("TZ9", M->TZA_CODGRA, 1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZA",Nil,"TZA_CODIND","C",nTZ5CODIND,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cód. Fórm.","Cód. Fórm.","Cód. Fórm.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código da Fórmula","Código da Fórmula","Código da Fórmula",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'NGIND007FO()',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TZ5TZ9",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZA",Nil,"TZA_NOMIND","C",nTZ5NOME,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Fórm.","Nome Fórm.","Nome Fórm.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome da Fórmula","Nome da Fórmula","Nome da Fórmula",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "", Posicione("TZ5", 1, TZA->TZA_FILIAL+Str(nModulo,2)+TZA->TZA_CODIND, "TZ5_NOME"))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'Posicione("TZ5", 1, TZA->TZA_FILIAL+Str(nModulo,2)+TZA->TZA_CODIND, "TZ5_NOME")',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZA_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZA_CODGRA","Código relacionado ao Código identificador do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZA_CODIND","Código do Indicador (Fórmula) relacionado ao"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZA_NOMIND","Nome do Indicador (Fórmula) relacionado ao"+" "+"Indicador Gráfico"+".",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZB                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZBPainel
Prepara o dicionário de dados: Painéis de Indicadores.

@author Wagner Sobral de Lacerda
@since 13/04/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZBPainel()
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_CODIGO","C",nTZBCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código do Painel","Código do Painel","Código do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, GETSXENUM("TZB", "TZB_CODIGO"), TZB->TZB_CODIGO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_NOME","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Painel","Nome Painel","Nome Painel",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Painel","Nome do Painel","Nome do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_CODUSU","C",nTZ9CODUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Usuário","Usuário","Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Usuário do Sistema","Usuário do Sistema","Usuário do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, RetCodUsr(), TZB->TZB_CODUSU)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_NOMUSU","C",nTZ9NOMUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Usuário","Nome Usuário","Nome Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Usuário","Nome do Usuário","Nome do Usuário",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, UsrFullName(RetCodUsr()), UsrFullName(TZB->TZB_CODUSU))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'UsrFullName(TZB->TZB_CODUSU)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_MODULO","C",nTZ9MODULO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Módulo","Módulo","Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Módulo do Painel","Módulo do Painel","Módulo do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, Str(nModulo,2), TZB->TZB_MODULO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_NOMMOD","C",nTZ9NOMMOD,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Módulo","Nome Módulo","Nome Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Módulo do Painel","Nome do Módulo do Painel","Nome do Módulo do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, NGRetModNa(nModulo), NGRetModNa(TZB->TZB_MODULO))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'NGRetModNa(TZB->TZB_MODULO)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZB",Nil,"TZB_ATIVO","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ativo?","Ativo?","Ativo?",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Painel Ativo?","Painel Ativo?","Painel Ativo?",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, "1", TZB->TZB_ATIVO)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;
						"1=Sim;2=Não",;//Box Port.,Box Esp.,Box Ing.
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZB_FILIAL", "Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZB_CODIGO", "Código do Painel.",Nil,Nil})
	aAdd(aHelp,{"TZB_CODUSU", "Usuário do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZB_NOMUSU", "Nome do Usuário.",Nil,Nil})
	aAdd(aHelp,{"TZB_MODULO", "Módulo do Painel.",Nil,Nil})
	aAdd(aHelp,{"TZB_NOMMOD", "Nome do Módulo do Painel.",Nil,Nil})
	aAdd(aHelp,{"TZB_ATIVO" , "Indica se o Painel de Indicadores está ativo"+".",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZC                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZCIndics
Prepara o dicionário de dados: Indicadores dos Painéis de Indicadores.

@author Wagner Sobral de Lacerda
@since 16/04/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZCIndics()
	
	aAdd(aSX3,{	"TZC",Nil,"TZC_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZC",Nil,"TZC_CODPNL","C",nTZBCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código do Painel","Código do Painel","Código do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZC",Nil,"TZC_CODIND","C",nTZ5CODIND,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cód. Fórm.","Cód. Fórm.","Cód. Fórm.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código da Fórmula","Código da Fórmula","Código da Fórmula",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZC_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZC_CODPNL","Código do Painel"+".",Nil,Nil})
	aAdd(aHelp,{"TZC_CODIND","Código Indicador Gráfico" + ".",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZD                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZDProfile
Prepara o dicionário de dados: Configurações do Profile para o
Painel de Indicadores.

@author Wagner Sobral de Lacerda
@since 06/09/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZDProfile()
	
	Local cAuxTitulo := "", cAuxDescri := ""
	Local nQtdCpoAux := 1
	Local nX := 0
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_CODUSR","C",nTZ9CODUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Usuário","Usuário","Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Usuário do Sistema","Usuário do Sistema","Usuário do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_CODPNL","C",nTZBCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código do Painel","Código do Painel","Código do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_FUNPAI","C",nTZDFUNPAI,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Função Pai","Função Pai","Função Pai",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código da Função Pai","Código da Função Pai","Código da Função Pai",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_CFGTIP","C",nTZDCFGTIP,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo Config.","Tipo Config.","Tipo Config.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Configuração","Tipo de Configuração","Tipo de Configuração",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	For nX := 1 To nQtdCpoAux
		cAuxTitulo := "Auxiliar" + " " + PADL(nX,2,"0")
		cAuxDescri := "Auxiliar" + " " + PADL(nX,2,"0") + " " + "de Config."
		
		aAdd(aSX3,{	"TZD",Nil,"TZD_CFGAX"+cValToChar(nX),"C",nTZDCFGTIP,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					cAuxTitulo,cAuxTitulo,cAuxTitulo,; //Tit. Port.,Tit.Esp.,Tit.Ing.
					cAuxDescri,cAuxDescri,cAuxDescri,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	Next nX
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_CFGDAT","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo de Dado","Tipo de Dado","Tipo de Dado",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Dado da Resposta","Tipo de Dado da Resposta","Tipo de Dado da Resposta",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZD",Nil,"TZD_CFGRES","C",nTZDCFGRES,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Resposta","Resposta","Resposta",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Resposta da Configuração","Resposta da Configuração","Resposta da Configuração",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZD_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZD_CODUSR","Usuário do Sistema"+".",Nil,Nil})
	aAdd(aHelp,{"TZD_CODPNL","Código relacionado ao Código identificador do"+" "+"Indicador Gráfico"+".",Nil,Nil})
	aAdd(aHelp,{"TZD_FUNPAI","Código da Função Pai a qual contém o Painel de Indicadores"+".",Nil,Nil})
	aAdd(aHelp,{"TZD_CFGTIP","Tipo de Configuração do Painel de Indicadores, podendo definir parâmetros de visibilidade e até mesmo para cálculos"+".",Nil,Nil})
	For nX := 1 To nQtdCpoAux
		aAdd(aHelp,{"TZD_CFGAX"+cValToChar(nX),"Campo para auxiliar na identificação da configuração"+"." + "(" + PADL(nX,2,"0") + ")",Nil,Nil})
	Next nX
	aAdd(aHelp,{"TZD_CFGRES","Resposta, ou definição, da configuração do Painel de Indicadores"+".",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DO DA TABELA: TZE                                                              ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZEHisRes
Prepara o dicionário de dados: Histórico dos Resultados e das Metas
calculadas.

@author Wagner Sobral de Lacerda
@since 14/09/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZEHisRes()
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_CODIGO","C",nTZECODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código ID do Histórico","Código ID do Histórico","Código ID do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_MODULO","C",nTZ9MODULO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Módulo","Módulo","Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Módulo do Sistema","Módulo do Sistema","Módulo do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_NOMMOD","C",nTZ9NOMMOD,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Módulo","Nome Módulo","Nome Módulo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Módulo","Nome do Módulo","Nome do Módulo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, NGRetModNa(nModulo), NGRetModNa(TZE->TZE_MODULO))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'NGRetModNa(TZE->TZE_MODULO)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_INDIC","C",nTZ5CODIND,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Indicador","Indicador","Indicador",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Indicador (Fórmula)","Indicador (Fórmula)","Indicador (Fórmula)",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_NOMFOR","C",nTZ5NOME,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome","Nome","Nome",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Indicador","Nome do Indicador","Nome do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'NGIND007IP("TZE_NOMFOR")',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'NGIND007IB("TZE_NOMFOR")',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_FORMUL","C",nTZ5FORMUL,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Fórmula","Fórmula","Fórmula",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Fórmula","Fórmula","Fórmula",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_DATA","D",08,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Data","Data","Data",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Data do Histórico","Data do Histórico","Data do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"99/99/99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_HORA","C",05,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Hora","Hora","Hora",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Hora do Histórico","Hora do Histórico","Hora do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_TIPMET","C",nTZ5TIPRES,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo Meta","Tipo Meta","Tipo Meta",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Meta","Tipo Meta","Tipo Meta",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#NGIND005BX()","#NGIND005BX()","#NGIND005BX()",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_META","N",25,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Meta","Meta","Meta",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Meta do Indicador","Meta do Indicador","Meta do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 9,999,999,999,999,999.999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_META2","N",25,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Meta 2","Meta 2","Meta 2",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Meta 2 do Indicador","Meta 2 do Indicador","Meta 2 do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 9,999,999,999,999,999.999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_TIPVAL","C",nTZ5TIPVAL,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo Valor","Tipo Valor","Tipo Valor",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Valor","Tipo de Valor","Tipo de Valor",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"1=Numérico;2=Hora","1=Numérico;2=Hora","1=Numérico;2=Hora",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_RESULT","N",25,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Resultado","Resultado","Resultado",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Resultado do Indicador","Resultado do Indicador","Resultado do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 9,999,999,999,999,999.999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_FUNPAI","C",nTZDFUNPAI,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Função Pai","Função Pai","Função Pai",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código da Função Pai","Código da Função Pai","Código da Função Pai",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_CODUSR","C",nTZ9CODUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Usuário","Usuário","Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Usuário do Sistema","Usuário do Sistema","Usuário do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZE",Nil,"TZE_NOMUSR","C",nTZ9NOMUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Usuário","Nome Usuário","Nome Usuário",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Usuário","Nome do Usuário","Nome do Usuário",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI, UsrFullName(RetCodUsr()), UsrFullName(TZE->TZE_CODUSR))',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'UsrFullName(TZE->TZE_CODUSR)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZE_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZE_CODIGO","Código de Identificação do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZE_MODULO","Módulo do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZE_NONMOD","Nome do Módulo do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZE_INDIC" ,"Código do Indicador (Fórmula).",Nil,Nil})
	aAdd(aHelp,{"TZE_NOMFOR","Nome do Indicador (Fórmula).",Nil,Nil})
	aAdd(aHelp,{"TZE_FORMUL","Fórmula do Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZE_DATA"  ,"Data do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZE_HORA"  ,"Hora do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZE_META"  ,"Meta do Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZE_META2" ,"Meta auxiliar do Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZE_TIPMET","Tipo de Meta do Indicador. (maior que, menor que, igual a, etc.)",Nil,Nil})
	aAdd(aHelp,{"TZE_TIPVAL","Tipo de Valor do Indicador. (horário ou numérico)",Nil,Nil})
	aAdd(aHelp,{"TZE_RESULT","Resultado (numérico) do Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZE_FUNPAI","Código da Função Pai, a qual chamou o cálculo do indicador (histórico)"+".",Nil,Nil})
	aAdd(aHelp,{"TZE_CODUSR","Código do Usuário (logado), o qual chamou o cálculo do indicador (histórico)"+".",Nil,Nil})
	aAdd(aHelp,{"TZE_NOMUSR","Nome do Usuário (logado), o qual chamou o cálculo do indicador (histórico)"+".",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZF                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZFHisDad
Prepara o dicionário de dados: Histórico dos Dados processados nas
Fórmulas.

@author Wagner Sobral de Lacerda
@since 06/09/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZFHisDad()
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_CODIGO","C",nTZECODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código ID do Histórico","Código ID do Histórico","Código ID do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_VARIAV","C",nTZ2CODVAR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Variável","Variável","Variável",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Variável (Função)","Variável (Função)","Variável (Função)",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_SEQUEN","C",nTZFSEQUEN,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Sequência","Sequência","Sequência",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Sequência do Histórico","Sequência do Histórico","Sequência do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_TABELA","C",03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tabela","Tabela","Tabela",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tabela do Processo","Tabela do Processo","Tabela do Processo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_CAMPO","C",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Campo","Campo","Campo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Campo do Processo","Campo do Processo","Campo do Processo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	"TZF",Nil,"TZF_ORDEM","C",02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ordem Campo","Ordem Campo","Ordem Campo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Ordem do Campo","Ordem do Campo","Ordem do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_TIPDAD","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo de Dado","Tipo de Dado","Tipo de Dado",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Dado do Campo","Tipo de Dado do Campo","Tipo de Dado do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_CONTEU","C",100,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Conteúdo","Conteúdo","Conteúdo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Conteúdo do Campo","Conteúdo do Campo","Conteúdo do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_AUXTIT","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Título","Título","Título",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Título do Campo","Título do Campo","Título do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_AUXTAM","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tamanho","Tamanho","Tamanho",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tamanho do Campo","Tamanho do Campo","Tamanho do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_AUXDEC","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Decimal","Decimal","Decimal",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Decimal do Campo","Decimal do Campo","Decimal do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_AUXPIC","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Picture","Picture","Picture",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Picture do Campo","Picture do Campo","Picture do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZF",Nil,"TZF_AUXOPC","C",200,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Opções","Opções","Opções",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Opções do Campo","Opções do Campo","Opções do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZF_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZF_CODIGO","Código de Identificação do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZF_VARIAV","Variável (Função) executada.",Nil,Nil})
	aAdd(aHelp,{"TZF_SEQUEN","Sequência do registro na função.",Nil,Nil})
	aAdd(aHelp,{"TZF_TABELA","Tabela processada no histórico.",Nil,Nil})
	aAdd(aHelp,{"TZF_CAMPO" ,"Campo da Tabela, processado no histórico.",Nil,Nil})
	aAdd(aHelp,{"TZF_ORDEM" ,"Ordem do Campo na Tabela.",Nil,Nil})
	aAdd(aHelp,{"TZF_TIPDAD","Tipo de Dado do campo (data, numérico, caractere, etc.)",Nil,Nil})
	aAdd(aHelp,{"TZF_CONTEU","Conteúdo do campo.",Nil,Nil})
	aAdd(aHelp,{"TZF_AUXTIT","Título auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZF_AUXTAM","Tamanho auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZF_AUXDEC","Decimal auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZF_AUXPIC","Picture auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZF_AUXOPC","Opções (ComboBox) auxiliar do campo.",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZG                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZGHisPar
Prepara o dicionário de dados: Histórico dos Dados processados nas
Fórmulas.

@author Wagner Sobral de Lacerda
@since 14/09/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZGHisPar()
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_CODIGO","C",nTZECODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código ID do Histórico","Código ID do Histórico","Código ID do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_VARIAV","C",nTZ2CODVAR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Variável","Variável","Variável",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Variável (Função)","Variável (Função)","Variável (Função)",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_ORDEM","C",nTZ3Ordem,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ordem","Ordem","Ordem",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Ordem do Parâmetro","Ordem do Parâmetro","Ordem do Parâmetro",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_PARAM","C",nTZ3CODPAR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Parâmetro","Parâmetro","Parâmetro",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Parâmetro do Processo","Parâmetro do Processo","Parâmetro do Processo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_TIPDAD","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo de Dado","Tipo de Dado","Tipo de Dado",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Dado do Campo","Tipo de Dado do Campo","Tipo de Dado do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_CONTEU","C",100,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Conteúdo","Conteúdo","Conteúdo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Conteúdo do Campo","Conteúdo do Campo","Conteúdo do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_AUXTIT","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Título","Título","Título",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Título do Campo","Título do Campo","Título do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_AUXTAM","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tamanho","Tamanho","Tamanho",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tamanho do Campo","Tamanho do Campo","Tamanho do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_AUXDEC","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Decimal","Decimal","Decimal",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Decimal do Campo","Decimal do Campo","Decimal do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_AUXPIC","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Picture","Picture","Picture",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Picture do Campo","Picture do Campo","Picture do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZG",Nil,"TZG_AUXOPC","C",200,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Opções","Opções","Opções",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Opções do Campo","Opções do Campo","Opções do Campo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZG_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZG_CODIGO","Código de Identificação do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZG_VARIAV","Variável (Função) executada.",Nil,Nil})
	aAdd(aHelp,{"TZG_ORDEM" ,"Ordem do Parâmetro no Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZG_PARAM" ,"Código do Parâmetro do Indicador.",Nil,Nil})
	aAdd(aHelp,{"TZG_TIPDAD","Tipo de Dado do campo (data, numérico, caractere, etc.)",Nil,Nil})
	aAdd(aHelp,{"TZG_CONTEU","Conteúdo do campo.",Nil,Nil})
	aAdd(aHelp,{"TZG_AUXTIT","Título auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZG_AUXTAM","Tamanho auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZG_AUXDEC","Decimal auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZG_AUXPIC","Picture auxiliar do campo.",Nil,Nil})
	aAdd(aHelp,{"TZG_AUXOPC","Opções (ComboBox) auxiliar do campo.",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZH                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZHPermis
Prepara o dicionário de dados: Permissão de Acesso aos Paineis de
Indicadores.

@author Wagner Sobral de Lacerda
@since 10/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZHPermis()
	
	aAdd(aSX3,{	"TZH",Nil,"TZH_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZH",Nil,"TZH_CODPNL","C",nTZBCODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código do Painel","Código do Painel","Código do Painel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZH",Nil,"TZH_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo","Tipo","Tipo",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Tipo de Permissão","Tipo de Permissão","Tipo de Permissão",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"1=Usuário;2=Grupo","1=Usuário;2=Grupo","1=Usuário;2=Grupo",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZH",Nil,"TZH_USRGRP","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código do Usuário/Grupo","Código do Usuário/Grupo","Código do Usuário/Grupo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"USR",1,X3_NAOUSADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZH",Nil,"TZH_NOME","C",nTZ9NOMUSU,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome","Nome","Nome",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome do Usuário/Grupo","Nome do Usuário/Grupo","Nome do Usuário/Grupo",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'NGIND012RE(TZH->TZH_TIPO, TZH->TZH_USRGRP)',;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'NGIND012RE(TZH->TZH_TIPO, TZH->TZH_USRGRP)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZH_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZH_CODPNL","Código do Painel"+".",Nil,Nil})
	aAdd(aHelp,{"TZH_TIPO"  ,"Tipo de Permissão (1=Usuário ou 2=Grupo).",Nil,Nil})
	aAdd(aHelp,{"TZH_USRGRP","Código do Usuário ou Grupo do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZH_NOME"  ,"Nome do Usuário ou Grupo do Sistema.",Nil,Nil})
	
Return .T.

/*/
############################################################################################
##                                                                                        ##
## CRIAÇÃO DA TABELA: TZH                                                                 ##
##                                                                                        ##
############################################################################################
/*/

//---------------------------------------------------------------------
/*/{Protheus.doc} fTZIHisVar
Prepara o dicionário de dados: Histórico de Resultados das Variáveis
dos Indicadores.

@author Wagner Sobral de Lacerda
@since 10/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTZIHisVar()
	
	aAdd(aSX3,{	"TZI",Nil,"TZI_FILIAL","C",Nil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial","Filial","Filial",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Filial do Sistema","Filial do Sistema","Filial do Sistema",;//Desc. Port.,Desc.Esp.,Desc.Ing.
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
	
	aAdd(aSX3,{	"TZI",Nil,"TZI_CODIGO","C",nTZECODIGO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Código","Código","Código",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Código ID do Histórico","Código ID do Histórico","Código ID do Histórico",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZI",Nil,"TZI_VARIAV","C",nTZ2CODVAR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Variável","Variável","Variável",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Variável (Função)","Variável (Função)","Variável (Função)",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZI",Nil,"TZI_VARNOM","C",nTZ2TITULO,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Var.","Nome Var.","Nome Var.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome da Variável","Nome da Variável","Nome da Variável",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TZI",Nil,"TZI_RESULT","N",25,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Resultado","Resultado","Resultado",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Resultado do Indicador","Resultado do Indicador","Resultado do Indicador",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 9,999,999,999,999,999.999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------
	// HELPS
	//-------
	aAdd(aHelp,{"TZI_FILIAL","Filial do Sistema.",Nil,Nil})
	aAdd(aHelp,{"TZI_CODIGO","Código de Identificação do Histórico.",Nil,Nil})
	aAdd(aHelp,{"TZI_VARIAV","Variável (Função) executada.",Nil,Nil})
	aAdd(aHelp,{"TZI_VARNOM","Nome da Variável (Função) executada.",Nil,Nil})
	aAdd(aHelp,{"TZI_RESULT","Resultado (numérico) da Variável.",Nil,Nil})
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fIND02Ver
Valida se a empresa pode rodar este update.

@author Wagner Sobral de Lacerda
@since 07/01/2013

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fIND02Ver()
	
	// Valida se utiliza Indicadores
	If !AliasInDic("TZ1")
		NGUpdObserv("Empresa não possui definição de Indicadores. Favor executar primeiro o update UPDINDIC.", .F.)
		Return .F.
	EndIf
	
Return .T.
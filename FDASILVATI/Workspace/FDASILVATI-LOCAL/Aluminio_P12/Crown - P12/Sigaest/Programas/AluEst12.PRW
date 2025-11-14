#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUEST12  |AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao padrao para exibir Browser da tabela de Controle dos³±±
±±³          ³ arquivos xml processados no sistema                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³09/03/11³Separar os programas de recebimento do xml    ³±±
±±³               ³        ³do operador logistico(projeto PIA) do         ³±±
±±³               ³        ³recebimento do xml dos demais fornecedores.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function ALUEST12()

//Variaveis com nome padrao do sistema para execucao de MBROWSER

Private cCadastro := "Controle do Processamento dos Arquivos XML"

Private aRotina := { {"Pesquisar"		,"AxPesqui"		,0,1} ,;
		             {"Visualizar"		,"AxVisual"		,0,2} ,;
		             {"Processar XML OP.LOG.","u_ALUEST11"	,0,4} ,;     //Alberto -09/03/11
		             {"Processar XML Outros"	,"u_ALUEST25"	,0,4} ,; //Alberto -09/03/11
		             {"Relatório XML"	,"u_ALUEST13"	,0,4}  }

Private cDelFunc := ".T." 

Private cString := "ZZB"

if Select("SX2") == 0
	prepare environment empresa "01" filial "02" funname "SigaEST"
endif

if select(cString) == 0
	inTab(cString)
endif

Chkfile(cString) 	//Abre em modo Exclusivo(.T.) ou compartilhado(.F.)
OpenIndx(cString)	//Forca criar os Indices
dbclosearea()

dbSelectArea(cString)
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 06, 01, 22, 75, cString)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³inTab     |AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao para coletar os dados para criacao de tabela, campos³±±
±±³          ³ e indice.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function inTab(_cString)

local _cTab, _cAlias, _aCampos, _aIdx

_cTab 		:= _cString
_cNome 		:= "Controle dos XML"
_cModo		:= "C"
_aCampos	:= {}
_aIdx		:= {}

If upper(Substr(_cTab,1,1)) == "S"
	_cAlias := Substr(_cTab,2,2)
Else
	_cAlias := upper(Alltrim(_cTab))
endif

				//Tabela,Ordem,Campo, Tipo, Tamanho, Decimal, Picture, Valid, Relacao, F3, Browser, Visual, Context, Obrigatorio, Usado, Nivel, Reserv, Check, Trigger, Propri, VldUser, CBox, PictVar, When, Ortogra, Idxfld
aAdd (_aCampos, {_cTab, "01", "FILIAL", 	"C", 02, 0, "Filial",   	"@!",		"", "",		"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "02", "EMP", 		"C", 02, 0, "Empresa", 		"@!",		"", "",		"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "03", "FIL", 		"C", 02, 0, "Filial Emp",	"@!",		"", "", 	"",		"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "04", "CNPJD",		"C", 16, 0, "CNPJ Dest",	"@!",		"", "", 	"",		"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "05", "DATA", 		"D", 08, 0, "Data",			"@!",		"", "", 	"",		"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "06", "HORA", 		"C", 05, 0, "Hora", 		"@!",		"", "", 	"",		"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "07", "CNPJE",		"C", 16, 0, "CNPJ Emis",	"@!",		"", "", 	"",		"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "08", "FORNEC",		"C", 08, 0, "Fornecedor", 	"@!",		"", "", 	"SA2", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "09", "DOC",  		"C", 09, 0, "Numero NF", 	"@!", 		"", "", 	"SF1", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "10", "SERIE", 		"C", 03, 0, "Serie NF", 	"@!",	 	"", "", 	"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "11", "CHAVE", 		"C", 44, 0, "Chave Nfe", 	"@!", 		"", "", 	"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "12", "STATUS", 	"C", 50, 0, "Status", 		"@!", 		"", "", 	"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })
aAdd (_aCampos, {_cTab, "13", "ARQUIV",		"C", 80, 0, "Arquivo", 		"@!",	 	"", "", 	"", 	"S", "A", "R", ""	, "€€€€€€€€€€€€€€ ", 0, "þA", "", "", "U", "", "", "", "","N", "N" })

		   		//Tabela, Ordem, Campos, Descricao, Propri, ShowPesq
aAdd (_aIdx, 	{_cTab,"1", _cAlias +"_FILIAL+"+_cAlias +"_CNPJD+"+_cAlias +"_DATA+"+_cAlias +"_HORA+"+_cAlias +"_DOC+"+_cAlias +"_SERIE" , "Codigo", "U", "S"})

Begin Transaction
	CriaTab(_cTab, _cAlias, _cNome, _cModo)
	CriaCampo(_cTab, _cAlias, _aCampos)
	CriaIdx(_cTab, _cAlias, _aIdx)
End Transaction

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CriaTab   |AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 05/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao para criar no SX2 uma nova tabela                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function criaTab(_cTab, _cAlias, _cNome, _cModo)

local _lRet,_lFound

dbselectarea("SX2")
dbsetorder(1)
dbgotop()
dbseek(_cTab)

if !found()
	_lFound	:=	.T.
else
	_lFound	:= .F.
endif

if (_lFound)

	_lRet	:=	.F.

	RecLock("SX2",_lFound)
		SX2->X2_CHAVE	:=	_cTab
		SX2->X2_ARQUIVO	:=	_cTab + cEmpAnt + "0"
		SX2->X2_NOME	:=	_cNome
		SX2->X2_NOMESPA	:=	_cNome
		SX2->X2_NOMEENG	:=	_cNome
		SX2->X2_MODO	:=	_cModo
		SX2->X2_DELET	:=	0
		SX2->X2_UNICO	:=	""
		SX2->X2_MODULO	:=	0
	MsUnlock()

endif

Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CriaCampo |AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 05/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao para criar no SX3 os campos referentes a tabela nova³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function criaCampo(_cTab, _cAlias, _aCampos)

Local _lRet,_lFound, _cAlias

dbselectarea("SX3")
dbsetorder(1)
dbgotop()
dbseek(_cTab)

if !found()
	_lFound	:=	.T.
else
	_lFound	:= .F.
endif

if (_lFound)

	_lRet	:=	.F.

	for _nX := 1 to len(_aCampos)
	
		RecLock("SX3",_lFound)
			SX3->X3_ARQUIVO	:=	_cTab
			SX3->X3_ORDEM	:=	StrZero(_nX,2)
			SX3->X3_CAMPO	:=	_cAlias + "_" + upper(_aCampos[_nX,03])
			SX3->X3_TIPO	:=	upper(_aCampos[_nX,04])
			SX3->X3_TAMANHO	:=	_aCampos[_nX,05]
			SX3->X3_DECIMAL	:=	_aCampos[_nX,06]
			SX3->X3_TITULO	:=	_aCampos[_nX,07]
			SX3->X3_PICTURE	:=	_aCampos[_nX,08]
			SX3->X3_VALID	:=	_aCampos[_nX,09]
			SX3->X3_RELACAO	:=	_aCampos[_nX,10]
			SX3->X3_F3		:=	_aCampos[_nX,11]
			SX3->X3_BROWSE	:=	_aCampos[_nX,12]
			SX3->X3_VISUAL	:=	_aCampos[_nX,13]
			SX3->X3_CONTEXT	:=	_aCampos[_nX,14]
			SX3->X3_OBRIGAT	:=	_aCampos[_nX,15]
			SX3->X3_USADO	:=	_aCampos[_nX,16]
			SX3->X3_TITSPA	:=	SX3->X3_TITULO
			SX3->X3_TITENG	:=	SX3->X3_TITULO
			SX3->X3_DESCRIC	:=	SX3->X3_TITULO
			SX3->X3_DESCSPA	:=	SX3->X3_TITULO
			SX3->X3_DESCENG	:=	SX3->X3_TITULO
			SX3->X3_NIVEL	:=	_aCampos[_nX,17]
			SX3->X3_RESERV	:=	_aCampos[_nX,18]
			SX3->X3_CHECK	:=	_aCampos[_nX,19]
			SX3->X3_TRIGGER	:=	_aCampos[_nX,20]
			SX3->X3_PROPRI	:=	_aCampos[_nX,21]
			SX3->X3_VLDUSER	:=	_aCampos[_nX,22]
			SX3->X3_CBOX	:=	_aCampos[_nX,23]
			SX3->X3_CBOXSPA	:=	SX3->X3_CBOX
			SX3->X3_CBOXENG	:=	SX3->X3_CBOX
			SX3->X3_PICTVAR	:=	_aCampos[_nX,24]
			SX3->X3_WHEN	:=	_aCampos[_nX,25]
			if upper(Substr(SX3->X3_RELACAO,1,9)) == "POSICIONE"
				SX3->X3_INIBRW	:=	SX3->X3_RELACAO
			else
				SX3->X3_INIBRW	:=	""
			endif
			SX3->X3_ORTOGRA	:=	_aCampos[_nX,26]
			SX3->X3_IDXFLD	:=	_aCampos[_nX,27]
		MsUnlock()
	
	Next _nX

endif

return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CriaIdx   |AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 05/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao para criar no SXI os Indices referentes a tabela    ³±±
±±³          ³ nova.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function criaIDX(_cTab, _cAlias,_aIdx)

local _lRet,_lFound

dbselectarea("SIX")
dbsetorder(1)
dbgotop()
dbseek(_cTab)

if !found()
	_lFound	:=	.T.
else
	_lFound	:= .F.
endif

if (_lFound)

	_lRet	:=	.F.

	for _nX := 1 to len(_aIdx)

		RecLock("SIX",_lFound)
			SIX->INDICE		:=	_cTab
			SIX->ORDEM		:=	_aIdx[_nX,02]
			SIX->CHAVE		:=	_aIdx[_nX,03]
			SIX->DESCRICAO	:=	_aIdx[_nX,04]
			SIX->DESCSPA	:=	SIX->DESCRICAO
			SIX->DESCENG	:=	SIX->DESCRICAO
			SIX->PROPRI		:=	_aIdx[_nX,05]
			SIX->SHOWPESQ	:=	_aIdx[_nX,06]
		MsUnlock()

	Next _nX

endif

Return(_lRet)
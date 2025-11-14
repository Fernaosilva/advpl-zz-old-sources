#INCLUDE "Protheus.ch"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R157 ³Autor  ³ Paulo Henrique C Cardoso³Data  ³ 22.04.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriâ€¡â€žo ³ Controle de Diarias		                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R157()

Local aRet       := {{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//³ aRet[08] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TMS11R157Des()

aRet[1] := TMS157SX2()
aRet[2] := TMS157SIX()
aRet[3] := TMS157SX3()
aRet[4] := TMS157SX5()
aRet[5] := TMS157SX7()

TMSAtuHlp()

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS157SX2 ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX2                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS157SX2()
Local aSX2 := {}
Local cEmpr     := ""
Local cPath     := ""

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DYS
//
aAdd( aSX2, { ;
	'DYS'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYS'+cEmpr																, ; //X2_ARQUIVO
	'Cadastro de Diárias'													, ; //X2_NOME
	'Archivo de diarias'													, ; //X2_NOMESPA
	'Stay Register'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYS_FILIAL+DYS_IDDIA'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DYT
//
aAdd( aSX2, { ;
	'DYT'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYT'+cEmpr																, ; //X2_ARQUIVO
	'Itens de Diárias'														, ; //X2_NOME
	'Items de diarias'														, ; //X2_NOMESPA
	'Stay Items'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYT_FILIAL+DYT_IDDIA+DYT_ITEM'											, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DYU
//
aAdd( aSX2, { ;
	'DYU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYU'+cEmpr																, ; //X2_ARQUIVO
	'Parametrização de Diarias'												, ; //X2_NOME
	'Parametrizacion diarias'												, ; //X2_NOMESPA
	'Stay Parameterization'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYU_FILIAL+DYU_IDPDIA'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DYV
//
aAdd( aSX2, { ;
	'DYV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYV'+cEmpr																, ; //X2_ARQUIVO
	'Controle de Diárias'													, ; //X2_NOME
	'Control de diarias'													, ; //X2_NOMESPA
	'Stay Control'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYV_FILIAL+DYV_IDCDIA'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DYX
//
aAdd( aSX2, { ;
	'DYX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYX'+cEmpr																, ; //X2_ARQUIVO
	'Itens Controle de Diarias'												, ; //X2_NOME
	'Items control de diarias'												, ; //X2_NOMESPA
	'Stay Control Items'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYX_FILIAL+DYX_IDCDIA+DYX_ITEM'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO
	
Return ( aSX2 )
	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS157SIX ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SIX                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS157SIX()
Local aSIX      := {}

//
// Tabela DYS
//
aAdd( aSIX, { ;
	'DYS'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYS_FILIAL+DYS_IDDIA'													, ; //CHAVE
	'Cod.Diaria'															, ; //DESCRICAO
	'Cod.Diaria'															, ; //DESCSPA
	'Daily Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYS'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYS_FILIAL+DYS_ROTA+DYS_TIPVIA+DYS_IDDIA'								, ; //CHAVE
	'Rota + Tipo Viagem + Cod.Diaria'										, ; //DESCRICAO
	'Ruta + Tipo Viaje + Cod.Diaria'										, ; //DESCSPA
	'Route + Trip Type + Daily Code'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYT
//
aAdd( aSIX, { ;
	'DYT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYT_FILIAL+DYT_IDDIA+DYT_ITEM'											, ; //CHAVE
	'Cod.Diaria + Item'														, ; //DESCRICAO
	'Cod.Diaria + Item'														, ; //DESCSPA
	'Daily Code + Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYU
//
aAdd( aSIX, { ;
	'DYU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYU_FILIAL+DYU_IDPDIA'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYV
//
aAdd( aSIX, { ;
	'DYV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYV_FILIAL+DYV_IDCDIA'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYV'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYV_FILIAL+DYV_CODMOT+DYV_IDCDIA'										, ; //CHAVE
	'Cd.Motorista + Codigo'													, ; //DESCRICAO
	'Cd.Conductor + Codigo'													, ; //DESCSPA
	'Driver Cd + Code'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYX
//
aAdd( aSIX, { ;
	'DYX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYX_FILIAL+DYX_IDCDIA+DYX_ITEM'									, ; //CHAVE
	'Codigo + Item'														, ; //DESCRICAO
	'Codigo + Item'														, ; //DESCSPA
	'Code + Item'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'DYX'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYX_FILIAL+DYX_PRETIT+DYX_NUMTIT'									, ; //CHAVE
	'Prefixo Tit.+No.Titulo'												, ; //DESCRICAO
	'Prefixo Tit.+No.Titulo'												, ; //DESCSPA
	'Prefixo Tit.+No.Titulo'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

Return ( aSIX )	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS157SX3 ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS157SX3()
Local aSX3      := {}  
Local cOrdemOld := ""
Local cOrdem	:= "" 

If SX3->(!DbSeek("DUP_PAGDIA"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DUP"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUP"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem

	//
	// Tabela DUP
	//
	aAdd( aSX3, { ;
		'DUP'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUP_PAGDIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pag.Diaria'															, ; //X3_TITULO
		'Pago Diaria'															, ; //X3_TITSPA
		'Stay Paym.'															, ; //X3_TITENG
		'Pagamento de Diaria'													, ; //X3_DESCRIC
		'Pago de Diaria'														, ; //X3_DESCSPA
		'Stay Payment'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")  .OR.  EMPTY(M->DUP_PAGDIA)'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
		'1=Si;2=No'																, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																		} ) //X3_PYME
EndIf


//
// Tabela DYS
//
aAdd( aSX3, { ;
	'DYS'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYS_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYS'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYS_IDDIA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Diaria'															, ; //X3_TITULO
	'Cod.Diaria'															, ; //X3_TITSPA
	'Daily Code'															, ; //X3_TITENG
	'Codigo Diaria'															, ; //X3_DESCRIC
	'Codigo Diaria'															, ; //X3_DESCSPA
	'Daily Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"GETSXENUM('DYS', 'DYS_IDDIA')"											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYS'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYS_ROTA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DTQ_ROTA")[1]													, ; //X3_TAMANHO																	, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rota'																	, ; //X3_TITULO
	'Ruta'																	, ; //X3_TITSPA
	'Route'																	, ; //X3_TITENG
	'Rota'																	, ; //X3_DESCRIC
	'Ruta'																	, ; //X3_DESCSPA
	'Route'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DA8", M->DYS_ROTA, 1) .OR. Empty(M->DYS_ROTA)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DU5'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYS'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYS_DESROT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Praca Princ.'															, ; //X3_TITULO
	'Plaza Princ.'															, ; //X3_TITSPA
	'Main Square'															, ; //X3_TITENG
	'Praca Principal'														, ; //X3_DESCRIC
	'Plaza Principal'														, ; //X3_DESCSPA
	'Main Square'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF( INCLUI, "", POSICIONE("DA8", 1, XFILIAL("DA8") + DYS->DYS_ROTA, "DA8_DESC") )', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DA8", 1, XFILIAL("DA8") + DYS->DYS_ROTA, "DA8_DESC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYS'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYS_TIPVIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Viagem'															, ; //X3_TITULO
	'Tipo Viaje'															, ; //X3_TITSPA
	'Trip Type'																, ; //X3_TITENG
	'Tipo Viagem'															, ; //X3_DESCRIC
	'Tipo Viaje'															, ; //X3_DESCSPA
	'Type Trip'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12345") .OR. Empty(M->DYS_TIPVIA)'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Normal;2=Vazia;3=Planejada;4=Socorro;5=Redespacho'					, ; //X3_CBOX
	'1=Normal;2=Vacia;3=Planeada;4=Socorro;5=Redespacho'					, ; //X3_CBOXSPA
	'1=Regular;2=Empty;3=Planned;4=Help;5=Redispatch'						, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela DYT
//
aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYT_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYT_IDDIA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Diaria'															, ; //X3_TITULO
	'Cod.Diaria'															, ; //X3_TITSPA
	'Daily Code'															, ; //X3_TITENG
	'Codigo Diaria'															, ; //X3_DESCRIC
	'Codigo Diaria'															, ; //X3_DESCSPA
	'Daily Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->DYS_IDDIA'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYT_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	'Item'																	, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYT_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Vehicul'															, ; //X3_TITSPA
	'Type Vehicle'															, ; //X3_TITENG
	'Tipo do Veiculo'														, ; //X3_DESCRIC
	'Tipo del Vehiculo'														, ; //X3_DESCSPA
	'Type Vehicle'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT", M->DYT_TIPVEI, 1)  .OR. Empty(M->DYT_TIPVEI)'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYT_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tipo'																, ; //X3_TITULO
	'Desc.Tipo'																, ; //X3_TITSPA
	'Desc Type'																, ; //X3_TITENG
	'Descricao Tipo'														, ; //X3_DESCRIC
	'Descripcion Tipo'														, ; //X3_DESCSPA
	'Description Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI, ' + DUPLAS  + '' + DUPLAS  + ', POSICIONE(' + DUPLAS  + 'DUT' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'DUT' + DUPLAS  + ') + DYT->DYT_TIPVEI, ' + SIMPLES + 'DUT_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYT_CONDUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp. Condutor'															, ; //X3_TITULO
	'Tp Conductor'															, ; //X3_TITSPA
	'Driver Tp.'															, ; //X3_TITENG
	'Tp. Condutor'															, ; //X3_DESCRIC
	'Tp. Conductor'															, ; //X3_DESCSPA
	'Driver Tp.'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Principal;2=Auxiliar'												, ; //X3_CBOX
	'1=Principal;2=Auxiliar'												, ; //X3_CBOXSPA
	'1=Main;2=Auxiliary'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYT_TIPVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Valor'															, ; //X3_TITULO
	'Tipo Valor'															, ; //X3_TITSPA
	'Type Amount'															, ; //X3_TITENG
	'Tipo Valor'															, ; //X3_DESCRIC
	'Tipo Valor'															, ; //X3_DESCSPA
	'Type Amount'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5", "MS" + M->DYT_TIPVAL)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MS'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYT_DESVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Valor'															, ; //X3_TITULO
	'Desc. Valor'															, ; //X3_TITSPA
	'Value Desc'															, ; //X3_TITENG
	'Descricao Tipo Valor'													, ; //X3_DESCRIC
	'Descripcion Tipo Valor'												, ; //X3_DESCSPA
	'Description Type Value'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI, ' + DUPLAS  + '' + DUPLAS  + ', POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ') +' + DUPLAS  + 'MS' + DUPLAS  + '+ DYT->DYT_TIPVAL, ' + SIMPLES + 'X5_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYT_QTDE'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Qtde Diaria'															, ; //X3_TITULO
	'Ctd. Diaria'															, ; //X3_TITSPA
	'Daily Qty'																, ; //X3_TITENG
	'Quantidade Diaria'														, ; //X3_DESCRIC
	'Cantidad Diaria'														, ; //X3_DESCSPA
	'Daily Quantity'														, ; //X3_DESCENG
	'@E 9.99'																, ; //X3_PICTURE
	'AB10CalTot()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(159) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYT_VLRUNI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Unitario'															, ; //X3_TITULO
	'Vlr Unitario'															, ; //X3_TITSPA
	'Unit Value'															, ; //X3_TITENG
	'Valor Unitario'														, ; //X3_DESCRIC
	'Valor Unitario'														, ; //X3_DESCSPA
	'Unit Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. AB10CalTot()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(159) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYT'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYT_VLRTOT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Total'																, ; //X3_TITULO
	'Vlr Total'																, ; //X3_TITSPA
	'Total Value'															, ; //X3_TITENG
	'Valor Total'															, ; //X3_DESCRIC
	'Valor Total'															, ; //X3_DESCSPA
	'Total Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(159) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela DYU
//
aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYU_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYU_IDPDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Codigo'																, ; //X3_DESCRIC
	'Codigo'																, ; //X3_DESCSPA
	'Code'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSXENUM("DYU", "DYU_IDPDIA")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYU_TPHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp. Hora'																, ; //X3_TITULO
	'Tp. Hora'																, ; //X3_TITSPA
	'Tp Hour'																, ; //X3_TITENG
	'Tipo de Hora'															, ; //X3_DESCRIC
	'Tipo de Hora'															, ; //X3_DESCSPA
	'Type Hour'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Fixo;2=Variavel;3=Nao Utiliza'										, ; //X3_CBOX
	'1=Fijo;2=Variable;3=No Utiliza'										, ; //X3_CBOXSPA
	'1=Fixed;2=Variable;3=Does not Use'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYU_HORAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Horas'																	, ; //X3_TITULO
	'Horas'																	, ; //X3_TITSPA
	'Hours'																	, ; //X3_TITENG
	'Horas'																	, ; //X3_DESCRIC
	'Horas'																	, ; //X3_DESCSPA
	'Hours'																	, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYU_TOLERA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tolerancia'															, ; //X3_TITULO
	'Tolerancia'															, ; //X3_TITSPA
	'Tolerance'																, ; //X3_TITENG
	'Tolerancia'															, ; //X3_DESCRIC
	'Tolerancia'															, ; //X3_DESCSPA
	'Tolerance'																, ; //X3_DESCENG
	'9999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYU_PGFLDS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pg Fil Dest'															, ; //X3_TITULO
	'Pg Suc Dest'															, ; //X3_TITSPA
	'Pay Tgt Bran'															, ; //X3_TITENG
	'Paga Filial Destino'													, ; //X3_DESCRIC
	'Pago Sucursal Destino'													, ; //X3_DESCSPA
	'Pay Target Branch'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYU_STAVIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Viage'															, ; //X3_TITULO
	'Estatus Viaj'															, ; //X3_TITSPA
	'Trip Status'															, ; //X3_TITENG
	'Status da Viagem'														, ; //X3_DESCRIC
	'Estatus del Viaje'														, ; //X3_DESCSPA
	'Trip Status'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Encerrado;2=Chegada em Filial'										, ; //X3_CBOX
	'1=Finalizado;2=Llegada en Sucursal'									, ; //X3_CBOXSPA
	'1=Closed;2=Arrival at Branch'											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYU_INIVIG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ini.Vigencia'															, ; //X3_TITULO
	'Ini.Vigencia'															, ; //X3_TITSPA
	'St Validity'															, ; //X3_TITENG
	'Inicio Vigencia'														, ; //X3_DESCRIC
	'Inicio Vigencia'														, ; //X3_DESCSPA
	'Start Validity'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYU_FIMVIG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fim Vigencia'															, ; //X3_TITULO
	'Final Vigenc'															, ; //X3_TITSPA
	'End Validity'															, ; //X3_TITENG
	'Fim Vigencia'															, ; //X3_DESCRIC
	'Final Vigencia'														, ; //X3_DESCSPA
	'End Validity'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSB20VLD()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYU_AGLUTI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aglu Tit Fec'															, ; //X3_TITULO
	'Aglu Tit Fin'															, ; //X3_TITSPA
	'Grp.Cl.Bills'															, ; //X3_TITENG
	'Aglutina Titulos Fechamen'												, ; //X3_DESCRIC
	'Aglutina Titulos Finaliza'												, ; //X3_DESCSPA
	'Group Closing Bills'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYU_PREFIX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E2_PREFIXO")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prefixo'																, ; //X3_TITULO
	'Prefijo'																, ; //X3_TITSPA
	'Prefix'																, ; //X3_TITENG
	'Prefixo do titulo'														, ; //X3_DESCRIC
	'Prefijo del titulo'													, ; //X3_DESCSPA
	'Title Prefix'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYU_TPTCRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Cred'																, ; //X3_TITULO
	'Tipo Cred'																, ; //X3_TITSPA
	'Tp Cred'																, ; //X3_TITENG
	'Tipo do Titulo Cred'													, ; //X3_DESCRIC
	'Tipo del Titulo Cred'													, ; //X3_DESCSPA
	'Type Cred Document'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"ExistCpo('SX5','05'+ M->DYU_TPTCRE)"									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'05'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYU_TPTDEB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Debit'															, ; //X3_TITULO
	'Tipo Debit'															, ; //X3_TITSPA
	'Tp Debit'																, ; //X3_TITENG
	'Tipo do Titulo Debit'													, ; //X3_DESCRIC
	'Tipo del Titulo Debit'													, ; //X3_DESCSPA
	'Type Debit Document'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"ExistCpo('SX5','05'+ M->DYU_TPTDEB)"									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"NDF"'																	, ; //X3_RELACAO
	'05'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DYU_NATDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("ED_CODIGO")[1]																			, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Natureza'																, ; //X3_TITULO
	'Modalidad'																, ; //X3_TITSPA
	'Class'																	, ; //X3_TITENG
	'Natureza do Titulo'													, ; //X3_DESCRIC
	'Modalidad del Titulo'													, ; //X3_DESCSPA
	'Title Class'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SED",M->DYU_NATDIA)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SED'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DYU_DESNAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Natur.'															, ; //X3_TITULO
	'Desc. Modal.'															, ; //X3_TITSPA
	'Class Desc.'															, ; //X3_TITENG
	'Descricao Natureza'													, ; //X3_DESCRIC
	'Descripcion Modalidad'													, ; //X3_DESCSPA
	'Description Class'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI, ' + DUPLAS  + '' + DUPLAS  + ', POSICIONE(' + DUPLAS  + 'SED' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SED' + DUPLAS  + ') + DYU->DYU_NATDIA, ' + SIMPLES + 'ED_DESCRIC ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DYU_CODDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT7_CODDES")[1] 																	, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Despesa'															, ; //X3_TITULO
	'Cod Gasto'																, ; //X3_TITSPA
	'Expense Code'															, ; //X3_TITENG
	'Codigo da Despesa'														, ; //X3_DESCRIC
	'Codigo del Gasto'														, ; //X3_DESCSPA
	'Expense Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DT7", M->DYU_CODDES)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DT7'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYU'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DYU_DESDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Despesa'															, ; //X3_TITULO
	'Desc.Gasto'															, ; //X3_TITSPA
	'Expense Desc'															, ; //X3_TITENG
	'Desc.Despesa'															, ; //X3_DESCRIC
	'Desc. Gasto'															, ; //X3_DESCSPA
	'Expense Desc.'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI, POSICIONE("DT7", 1, XFILIAL("DT7") + DYU->DYU_CODDES, "DT7_DESCRI" ), "")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DT7", 1, XFILIAL("DT7") + DYU->DYU_CODDES, "DT7_DESCRI" )'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela DYV
//
aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYV_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYV_IDCDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Codigo'																, ; //X3_DESCRIC
	'Codigo'																, ; //X3_DESCSPA
	'Code'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSXENUM("DYV", "DYV_IDCDIA")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYV_CODMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DA4_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Motorista'															, ; //X3_TITULO
	'Cd.Conductor'															, ; //X3_TITSPA
	'Driver Cd'																, ; //X3_TITENG
	'Codigo do Motorista'													, ; //X3_DESCRIC
	'Codigo del Conductor'													, ; //X3_DESCSPA
	'Driver Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DA4")   .AND.  AB30ValMot()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTO'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYV_NOMMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motorista'																, ; //X3_TITULO
	'Conductor'																, ; //X3_TITSPA
	'Driver'																, ; //X3_TITENG
	'Nome do Motorista'														, ; //X3_DESCRIC
	'Nombre del Conductor'													, ; //X3_DESCSPA
	'Driver Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI, "", POSICIONE("DA4", 1, XFILIAL("DA4") + M->DYV_CODMOT, "DA4_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DA4", 1, XFILIAL("DA4") + DYV->DYV_CODMOT, "DA4_NOME")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYV_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc. Origen'															, ; //X3_TITSPA
	'Orig Branch'															, ; //X3_TITENG
	'Filial Origem da Viagem'												, ; //X3_DESCRIC
	'Sucursal Origen del Viaje'												, ; //X3_DESCSPA
	'Trip Origin Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DL5'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYV_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DTQ_VIAGEM")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Numero del Viaje'														, ; //X3_DESCSPA
	'Trip Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TB30VlViag()'																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYV'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYV_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status'																, ; //X3_DESCRIC
	'Estatus'																, ; //X3_DESCSPA
	'Status'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'â‚¬'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Nao Pendente;2=Pendente'												, ; //X3_CBOX
	'1=No Pendiente;2=Pendiente'											, ; //X3_CBOXSPA
	'1=Not Pending;2=Pending'												, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela DYX
//
aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYX_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DT6_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYX_IDCDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Codigo'																, ; //X3_DESCRIC
	'Codigo'																, ; //X3_DESCSPA
	'Code'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->DYV_IDCDIA'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYX_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	'Item'																	, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYX_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status'																, ; //X3_DESCRIC
	'Estatus'																, ; //X3_DESCSPA
	'Status'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12345")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Pendente sem Restricao;2=Pendente com Restricao;3=Aprovado;4=Reprovado;5=Cancelado', ; //X3_CBOX
	'1=Pendiente sin Restriccion;2=Pendiente con Restriccion;3=Aprobado;4=Reprobado;5=Anulado', ; //X3_CBOXSPA
	'1=Pending w/o Restriction;2=Pending w/ Restriction;3=Approved;4=Rejected;5=Canceled', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYX_TIPDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Diaria'															, ; //X3_TITULO
	'Tipo Diaria'															, ; //X3_TITSPA
	'Stay Type'																, ; //X3_TITENG
	'Tipo da Diaria'														, ; //X3_DESCRIC
	'Tipo de Diaria'														, ; //X3_DESCSPA
	'Stay Type'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Credito;2=Debito'													, ; //X3_CBOX
	'1=Credito;2=Debito'													, ; //X3_CBOXSPA
	'1=Credit;2=Debit'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYX_DATDIA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Diaria'																, ; //X3_TITULO
	'Fch Diaria'															, ; //X3_TITSPA
	'Stay Date'																, ; //X3_TITENG
	'Data Diaria'															, ; //X3_DESCRIC
	'Fecha Diaria'															, ; //X3_DESCSPA
	'Stay Date'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'DDATABASE'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYX_TIPVIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Viagem'															, ; //X3_TITULO
	'Tipo Viaje'															, ; //X3_TITSPA
	'Type of Trip'															, ; //X3_TITENG
	'Tipo Viagem'															, ; //X3_DESCRIC
	'Tipo Viaje'															, ; //X3_DESCSPA
	'Type of Trip'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12345")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Normal;2=Vazia;3=Planejada;4=Socorro;5=Redespacho'					, ; //X3_CBOX
	'1=Normal;2=Vacia;3=Planeada;4=Socorro;5=Redespacho'					, ; //X3_CBOXSPA
	'1=Regular;2=Empty;3=Planned;4=Help;5=Redispatch'						, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYX_CONDUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp. Condutor'															, ; //X3_TITULO
	'Tp. Conducto'															, ; //X3_TITSPA
	'Driver Tp.'															, ; //X3_TITENG
	'Tipo do Condutor'														, ; //X3_DESCRIC
	'Tipo del Conductor'													, ; //X3_DESCSPA
	'Driver Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Principal;2=Auxiliar'												, ; //X3_CBOX
	'1=Principal;2=Auxiliar'												, ; //X3_CBOXSPA
	'1=Main;2=Auxiliary'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYX_TIPVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Valor'																, ; //X3_TITULO
	'Tp.Valor'																, ; //X3_TITSPA
	'Value Type'															, ; //X3_TITENG
	'Tipo de Valor'															, ; //X3_DESCRIC
	'Tipo de Valor'															, ; //X3_DESCSPA
	'Value Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5", "MS" + M->DYX_TIPVAL)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MS'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYX_DESVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Valor'															, ; //X3_TITULO
	'Desc. Valor'															, ; //X3_TITSPA
	'Value Desc'															, ; //X3_TITENG
	'Descricao Tipo Valor'													, ; //X3_DESCRIC
	'Descripcion Tipo Valor'												, ; //X3_DESCSPA
	'Description Value Type'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI, ' + DUPLAS  + '' + DUPLAS  + ', POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ') +' + DUPLAS  + 'MS' + DUPLAS  + '+ DYX->DYX_TIPVAL, ' + SIMPLES + 'X5_DESCRI' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYX_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Vehicul'															, ; //X3_TITSPA
	'Vehicle Type'															, ; //X3_TITENG
	'Tipo do Veiculo'														, ; //X3_DESCRIC
	'Tipo do Vehiculo'														, ; //X3_DESCSPA
	'Vehicle Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT", M->DYX_TIPVEI, 1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYX_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tipo'																, ; //X3_TITULO
	'Desc.Tipo'																, ; //X3_TITSPA
	'Type Desc.'															, ; //X3_TITENG
	'Descricao Tipo'														, ; //X3_DESCRIC
	'Descripcion Tipo'														, ; //X3_DESCSPA
	'Type Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT", M->DYX_TIPVEI, 1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(INCLUI, ' + DUPLAS  + '' + DUPLAS  + ', POSICIONE(' + DUPLAS  + 'DUT' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'DUT' + DUPLAS  + ') + DYX->DYX_TIPVEI, ' + SIMPLES + 'DUT_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYX_QTDE'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Qtde Diaria'															, ; //X3_TITULO
	'Ctd Diaria'															, ; //X3_TITSPA
	'Daily Amount'															, ; //X3_TITENG
	'Quantidade Diaria'														, ; //X3_DESCRIC
	'Cantidad Diaria'														, ; //X3_DESCSPA
	'Daily Amount'															, ; //X3_DESCENG
	'@E 9.99'																, ; //X3_PICTURE
	'AB30CalTot()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DYX_VLRUNI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr. Unit.'															, ; //X3_TITULO
	'Vlr. Unit.'															, ; //X3_TITSPA
	'Unit Value'															, ; //X3_TITENG
	'Valor unitario'														, ; //X3_DESCRIC
	'Valor unitario'														, ; //X3_DESCSPA
	'Unit Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. AB30CalTot()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DYX_VLRTOT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Total'																, ; //X3_TITULO
	'Vlr Total'																, ; //X3_TITSPA
	'Total Value'															, ; //X3_TITENG
	'Valor Total'															, ; //X3_DESCRIC
	'Valor Total'															, ; //X3_DESCSPA
	'Total Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DYX_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Origem'																, ; //X3_TITULO
	'Origen'																, ; //X3_TITSPA
	'Source'																, ; //X3_TITENG
	'Origem'																, ; //X3_DESCRIC
	'Origen'																, ; //X3_DESCSPA
	'Source'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(INCLUI .OR. ALTERA, 1, )'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Manual;2=Automatico'													, ; //X3_CBOX
	'1=Manual;2=Automatico'													, ; //X3_CBOXSPA
	'1=Manual;2=Automatic'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DYX_OBS'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observacao'															, ; //X3_TITULO
	'Observacion'															, ; //X3_TITSPA
	'Note'																	, ; //X3_TITENG
	'Observacao'															, ; //X3_DESCRIC
	'Observacion'															, ; //X3_DESCSPA
	'Note'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DYX_OBSRES'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obs.Restri'															, ; //X3_TITULO
	'Obs.Restri'															, ; //X3_TITSPA
	'Restr. Note'															, ; //X3_TITENG
	'Obs. Restricao'														, ; //X3_DESCRIC
	'Obs. Restriccion'														, ; //X3_DESCSPA
	'Restriction Note'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DYX_HORDIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Diaria'															, ; //X3_TITULO
	'Hora Diaria'															, ; //X3_TITSPA
	'Stay Time'																, ; //X3_TITENG
	'Hora Diaria'															, ; //X3_DESCRIC
	'Hora Diaria'															, ; //X3_DESCSPA
	'Stay Time'																, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'STRTRAN(SUBSTR(TIME(), 1, 5), ":", "")'								, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DYX_NUMREC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Recibo'																, ; //X3_TITULO
	'No.Recibo'																, ; //X3_TITSPA
	'Receipt No.'															, ; //X3_TITENG
	'Numero do Recibo'														, ; //X3_DESCRIC
	'Numero del Recibo'														, ; //X3_DESCSPA
	'Receipt Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DYX_PRETIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E2_PREFIXO")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prefixo Tit.'															, ; //X3_TITULO
	'Prefijo Tit.'															, ; //X3_TITSPA
	'Title Prefix'															, ; //X3_TITENG
	'Prefixo do Titulo'														, ; //X3_DESCRIC
	'Prefijo del Titulo'													, ; //X3_DESCSPA
	'Title Prefix'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DYX_NUMTIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E2_NUM")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Titulo'																, ; //X3_TITULO
	'No.Titulo'																, ; //X3_TITSPA
	'Bill Number'															, ; //X3_TITENG
	'Numero do Titulo'														, ; //X3_DESCRIC
	'Numero del Titulo'														, ; //X3_DESCSPA
	'Bill Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DYX_NUMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DG_DOC")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nro Despesa'															, ; //X3_TITULO
	'Nro Gasto'																, ; //X3_TITSPA
	'Expense No.'															, ; //X3_TITENG
	'Numero da Despesa'														, ; //X3_DESCRIC
	'Numero del Gasto'														, ; //X3_DESCSPA
	'Expense Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DYX_DATAPR'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Aprov'																, ; //X3_TITULO
	'Fch.Aprob'																, ; //X3_TITSPA
	'Approval Dt.'															, ; //X3_TITENG
	'Data de Aprovacao'														, ; //X3_DESCRIC
	'Fecha de Aprobacion'													, ; //X3_DESCSPA
	'Approval Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DYX_USRAPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Usuario'															, ; //X3_TITULO
	'Cod.Usuario'															, ; //X3_TITSPA
	'User Code'																, ; //X3_TITENG
	'Cd.Usuario Aprov'														, ; //X3_DESCRIC
	'Cd.Usuario Aprob'														, ; //X3_DESCSPA
	'Aprov. User Cd.'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DYX_NOMUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nombre Usuar'															, ; //X3_TITSPA
	'User Name'																, ; //X3_TITENG
	'Nome do Usuario Aprovacao'												, ; //X3_DESCRIC
	'Nombre de Usuario Aprobac'												, ; //X3_DESCSPA
	'Approval User Name'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF( EMPTY(DYX->DYX_USRAPR), "",USRFULLNAME(DYX->DYX_USRAPR) )'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DYX_FORNEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("A2_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Forne Titulo'															, ; //X3_TITULO
	'Prov. Titulo'															, ; //X3_TITSPA
	'Bill Sup.'																, ; //X3_TITENG
	'Fornecedor do Titulo'													, ; //X3_DESCRIC
	'Proveedor del Titulo'													, ; //X3_DESCSPA
	'Bill Supplier'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA2'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DYX_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("A2_LOJA")[1]																			, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Titulo'															, ; //X3_TITULO
	'Tien Titulo'															, ; //X3_TITSPA
	'Bill Store'															, ; //X3_TITENG
	'Loja do Titulo'														, ; //X3_DESCRIC
	'Tienda del Titulo'														, ; //X3_DESCSPA
	'Bill Store'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYX'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DYX_VALTIT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Valor Titulo'															, ; //X3_TITULO
	'Valor Titulo'															, ; //X3_TITSPA
	'Bill Value'															, ; //X3_TITENG
	'Valor Titulo'															, ; //X3_DESCRIC
	'Valor Titulo'															, ; //X3_DESCSPA
	'Bill Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS157SX5 ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX5                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS157SX5()
Local aSX5      := {}

//
// Tabela 00
//
aAdd( aSX5, { ;
	'00'																	, ; //X5_TABELA
	'MS'																	, ; //X5_CHAVE
	'TIPO DE VALOR'															, ; //X5_DESCRI
	''																		, ; //X5_DESCSPA
	''																		} ) //X5_DESCENG
//
// Tabela MS
//
aAdd( aSX5, { ;
	'MS'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'PERNOITE'																, ; //X5_DESCRI
	'PERNOITE'																, ; //X5_DESCSPA
	'PERNOITE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'MS'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'DIARIA'																, ; //X5_DESCRI
	'DIARIA'																, ; //X5_DESCSPA
	'DIARIA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'MS'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'REFEICAO'																, ; //X5_DESCRI
	'REFEICAO'																, ; //X5_DESCSPA
	'REFEICAO'																} ) //X5_DESCENG		
					
Return aClone( aSX5 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS157SX7 ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX7                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS157SX7()
Local aSX7      := {}    

//
// Campo DYS_ROTA
//
aAdd( aSX7, { ;
	'DYS_ROTA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DA8", 1, xFilial("DA8") + M->DYS_ROTA, "DA8_DESC")'			, ; //X7_REGRA
	'DYS_DESROT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYT_TIPVAL
//
aAdd( aSX7, { ;
	'DYT_TIPVAL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ') +' + DUPLAS  + 'MS' + DUPLAS  + '+ M->DYT_TIPVAL, ' + SIMPLES + 'X5_DESCRI ' + SIMPLES + ')', ; //X7_REGRA
	'DYT_DESVAL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYT_TIPVEI
//
aAdd( aSX7, { ;
	'DYT_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DUT", 1, xFilial("DUT") + M->DYT_TIPVEI, "DUT_DESCRI")'		, ; //X7_REGRA
	'DYT_DESTIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYU_CODDES
//
aAdd( aSX7, { ;
	'DYU_CODDES'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("DT7", 1, XFILIAL("DT7") + M->DYU_CODDES, "DT7_DESCRI" )'	, ; //X7_REGRA
	'DYU_DESDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYU_NATDIA
//
aAdd( aSX7, { ;
	'DYU_NATDIA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE(' + DUPLAS  + 'SED' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SED' + DUPLAS  + ') + M->DYU_NATDIA, ' + SIMPLES + 'ED_DESCRIC' + SIMPLES + ')', ; //X7_REGRA
	'DYU_DESNAT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYV_CODMOT
//
aAdd( aSX7, { ;
	'DYV_CODMOT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DA4", 1, FwxFilial("DA4") + M->DYV_CODMOT, "DA4_NOME")'		, ; //X7_REGRA
	'DYV_NOMMOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYX_TIPVAL
//
aAdd( aSX7, { ;
	'DYX_TIPVAL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ') +' + DUPLAS  + 'MS' + DUPLAS  + '+ M->DYX_TIPVAL, ' + SIMPLES + 'X5_DESCRI ' + SIMPLES + ')', ; //X7_REGRA
	'DYX_DESVAL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYX_TIPVEI
//
aAdd( aSX7, { ;
	'DYX_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione(' + DUPLAS  + 'DUT' + DUPLAS  + ', 1, xFilial(' + DUPLAS  + 'DUT' + DUPLAS  + ') + M->DYX_TIPVEI, ' + SIMPLES + 'DUT_DESCRI ' + SIMPLES + ')', ; //X7_REGRA
	'DYX_DESTIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
Return aClone( aSX7 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSAtuHlp ³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna os dados para atualizacao dos Helps                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local cTexto 	:= ""

//
// Helps Tabela DUP
//
aHlpPor := {}
aAdd( aHlpPor, 'Utilizado no controle de diárias de' )
aAdd( aHlpPor, 'motoristas do tipo próprio.' )
aAdd( aHlpPor, 'Indica se haverá pagamento de diária' )
aAdd( aHlpPor, 'para o motorista.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDUP_PAGDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYS
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo referente ao valor da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYS_IDDIA ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Rota que determina a trajetória da' )
aAdd( aHlpPor, 'viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYS_ROTA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Rota' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYS_DESROT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo da Viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYS_TIPVIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYT
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da Diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_IDDIA ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do veículo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_TIPVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo do Veiculo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_DESTIP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Condutor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_CONDUT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo de valor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_TIPVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe a descrição do tipo de valor.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_DESVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a quantidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_QTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Unitario da Diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_VLRUNI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Total da Diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYT_VLRTOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYU
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo de parametrização da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_IDPDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo de Hora, onde:' )
aAdd( aHlpPor, 'Fixo -  indica que para cálculo da' )
aAdd( aHlpPor, 'diária será considerado a partir de um' )
aAdd( aHlpPor, 'determinado horário.' )
aAdd( aHlpPor, 'Variável-  indica que para cálculo da' )
aAdd( aHlpPor, 'diária será considerado o prazo de' )
aAdd( aHlpPor, 'horas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_TPHORA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Horario ou o Prazo em horas' )
aAdd( aHlpPor, 'para cálculo da diária.' )
aAdd( aHlpPor, 'Este campo deverá ser preenchido' )
aAdd( aHlpPor, 'conforme preenchimento do campo' )
aAdd( aHlpPor, 'DYU_TPHORA, onde:' )
aAdd( aHlpPor, 'Se Fixo -  indica que para cálculo da' )
aAdd( aHlpPor, 'diária será considerado a partir de um' )
aAdd( aHlpPor, 'determinado horário.' )
aAdd( aHlpPor, 'Se Variável-  indica que para cálculo da' )
aAdd( aHlpPor, 'diária será considerado o prazo de' )
aAdd( aHlpPor, 'horas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_HORAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a tolerância para o controle de' )
aAdd( aHlpPor, 'diária. Com base neste valor, o sistema' )
aAdd( aHlpPor, 'irá calcular a diária.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_TOLERA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se na Filial em que o motorista' )
aAdd( aHlpPor, 'se encontra permite que seja incluída' )
aAdd( aHlpPor, 'uma diária manualmente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_PGFLDS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o status da viagem que deverá' )
aAdd( aHlpPor, 'ser considerado para o cálculo da' )
aAdd( aHlpPor, 'quantidade de diárias.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_STAVIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicio de vigencia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_INIVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Helps de Campos" + SX3->X3_CAMPO + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data fim de vigencia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_FIMVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Aglutina Titulos no Fechamento de Viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_AGLUTI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o prefixo que será utilizado no' )
aAdd( aHlpPor, 'titulo do financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do título de credito que' )
aAdd( aHlpPor, 'será gerado no financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_TPTCRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do título de debito que' )
aAdd( aHlpPor, 'será gerado no financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_TPTDEB", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a natureza do título que será' )
aAdd( aHlpPor, 'gerado no financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_NATDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe a Descrição da Natureza' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_DESNAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Digite o código da despesa' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_CODDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Despesa' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYU_DESDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYV
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo de controle de diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_IDCDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Codigo do Motorista' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_CODMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Motorista' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_NOMMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial de Origem da viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )


aHlpPor := {}
aAdd( aHlpPor, 'Informe o número da viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_VIAGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe o Status' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYV_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYX
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo de controle de diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_IDCDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Status da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo da Diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_TIPDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Data da inclusão da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_DATDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo da Viagem' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_TIPVIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Condutor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_CONDUT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Valor da Diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_TIPVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe a Descrição do tipo de valor.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_DESVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do veículo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_TIPVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo do Veiculo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_DESTIP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a quantidade de diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_QTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe o Valor Unitario' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_VLRUNI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Valor Total da Diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_VLRTOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Origem da inclusão da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Observação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Observação referente a Restrição da' )
aAdd( aHlpPor, 'inclusão da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_OBSRES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Horario da digitação da diaria' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_HORDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Composição do Numero do Recibo + Item do' )
aAdd( aHlpPor, 'controle de diárias' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_NUMREC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_PRETIT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Numero da composição da chave do título' )
aAdd( aHlpPor, 'SE2' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_NUMTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Documento referente a' )
aAdd( aHlpPor, 'Movimentação do Custo de Transporte' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_NUMDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Dt Aprovacao da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_DATAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do usuário da aprovação da diária' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_USRAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe o Nome do Usuário de Aprovação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_NOMUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe o Fornecedor do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_FORNEC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe a Loja do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_LOJA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Recebe o Valor do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYX_VALTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )

Return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R157Des³ Autor ³Paulo Henrique C Cardoso³Data  ³ 03.12.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a Descricao do Update                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R157Des()

Local aRet 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, 'TMS11R157' )
AAdd( aRet, 'Controle de diarias para motoristas proprios' )
AAdd( aRet, AliasIndic("DUP") .And. DUP->(FieldPos('DUP_PAGDIA')) > 0 ) 
AAdd( aRet, 'TPRNKZ' ) 
AAdd( aRet, '' )
Return( aRet )

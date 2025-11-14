#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R128º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente XXXXXXXXXXXXXXXXXXXXXX PL XX        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R128  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R128()  

Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }


//Atualiza helps
TMSAtuHlp()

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
TMS11R128DES()

aRet[1] := TMS128SX2()
aRet[2] := TMS128SIX()
aRet[3] := TMS128SX3()
aRet[4] := TMS128SX5()                                         
aRet[5] := TMS128SX7()
aRet[6] := TMS128SXA()
aRet[7] := TMS128SXB()

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SX2 º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SX2   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )     


//
// Tabela DAX
//
aAdd( aSX2, { ;
	'DAX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAX'+cEmpr																, ; //X2_ARQUIVO
	'CADASTRO DE JUSTIFICATIVAS'											, ; //X2_NOME
	'CADASTRO DE JUSTIFICATIVAS'											, ; //X2_NOMESPA
	'CADASTRO DE JUSTIFICATIVAS'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DAX_FILIAL+DAX_CODJUS'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DAY
//
aAdd( aSX2, { ;
	'DAY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAY'+cEmpr																, ; //X2_ARQUIVO
	'APONTAMENTOS DE JUSTIFICATIVAS'										, ; //X2_NOME
	'APONTAMENTOS DE JUSTIFICATIVAS'										, ; //X2_NOMESPA
	'APONTAMENTOS DE JUSTIFICATIVAS'										, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''		   																, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DAY_FILIAL+DAY_CODMOT+DAY_APTJOR+DTOS(DAY_DATAPT)+DAY_HORAPT'			, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DEW
//
aAdd( aSX2, { ;
	'DEW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DEW'+cEmpr																, ; //X2_ARQUIVO
	'CONTROLE DA JORNADA'													, ; //X2_NOME
	'CONTROLE DA JORNADA'													, ; //X2_NOMESPA
	'CONTROLE DA JORNADA'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DEW_FILIAL+DEW_CODMOT+DEW_APTJOR+DTOS(DEW_DATAPT)+DEW_HORAPT'	, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DEX
//
aAdd( aSX2, { ;
	'DEX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DEX'+cEmpr															, ; //X2_ARQUIVO
	'SALDOS DE HORAS'													, ; //X2_NOME
	'SALDOS DE HORAS'													, ; //X2_NOMESPA
	'SALDOS DE HORAS'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'DEX_FILIAL+DEX_CODMOT+DTOS(DEX_DATA)+DEX_TIPO'			, ; //X2_UNICO
	'E'																	, ; //X2_MODOEMP
	'E'																	, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela DEY
//
aAdd( aSX2, { ;
	'DEY'																		, ; //X2_CHAVE
	cPath																		, ; //X2_PATH
	'DEY'+cEmpr																, ; //X2_ARQUIVO
	'PARAMETROS JORN. TRAB. MOT.'										, ; //X2_NOME
	'PARAMETROS JORN. TRAB. MOT.'										, ; //X2_NOMESPA
	'PARAMETROS JORN. TRAB. MOT.'										, ; //X2_NOMEENG
	0																			, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																			, ; //X2_TTS
	''																			, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DEY_FILIAL+DEY_SERTMS+DEY_TIPTRA+DEY_CODPAR+DEY_TIPVEI'	, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																	  		} ) //X2_MODULO

 
//
// Tabela DEz
//
aAdd( aSX2, { ;
	'DEZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DEZ'+cEmpr															, ; //X2_ARQUIVO
	'CABECALHO PARAMETROS '											, ; //X2_NOME
	'CABECALHO PARAMETROS '											, ; //X2_NOMESPA
	'CABECALHO PARAMETROS '											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''			 															, ; //X2_ROTINA
	'S'																	, ; //X2_PYME
	'DEZ_FILIAL+DEZ_SERTMS+DEZ_TIPTRA'							, ; //X2_UNICO
	'E'																	, ; //X2_MODOEMP
	'E'																	, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SX3 º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SX3()
Local aSX3      := {}  

//
// Tabela DAX
//
aAdd( aSX3, { ;
	'DAX'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAX_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAX'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAX_CODJUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Justif.'															, ; //X3_TITULO
	'Cod. Justif.'															, ; //X3_TITSPA
	'Cod. Justif.'															, ; //X3_TITENG
	'Código de Justificativa'												, ; //X3_DESCRIC
	'Código de Justificativa'												, ; //X3_DESCSPA
	'Código de Justificativa'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DAX")'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''							 											, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Iif(!INCLUI .AND. !Empty(FwFldGet("DAX_CODJUS")),.F.,.T.)   '			, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME          
	
aAdd( aSX3, { ;
	'DAX'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAX_DESJUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Justif.'															, ; //X3_TITULO
	'Desc.Justif.'															, ; //X3_TITSPA
	'Desc.Justif.'															, ; //X3_TITENG
	'Descr. de Justificativa'												, ; //X3_DESCRIC
	'Descr. de Justificativa'												, ; //X3_DESCSPA
	'Descr. de Justificativa'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''		 																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''			  															, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAX'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAX_TIPJUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Justif.'															, ; //X3_TITULO
	'Tipo Justif.'															, ; //X3_TITSPA
	'Tipo Justif.'															, ; //X3_TITENG
	'Tipo de Justificativa'													, ; //X3_DESCRIC
	'Tipo de Justificativa'	   												, ; //X3_DESCSPA
	'Tipo de Justificativa'	   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('12')"																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Justificativa de Atraso;2=Liberação de Motorista'					, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 

//
//	Tabela DAY
//
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAY_CODMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DA4_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Motorista'			   													, ; //X3_TITULO
	'Cd.Motorista'			   													, ; //X3_TITSPA
	'Cd.Motorista'			   													, ; //X3_TITENG
	'Codigo do Motorista'													, ; //X3_DESCRIC
	'Codigo do Motorista'	   												, ; //X3_DESCSPA
	'Codigo do Motorista'   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("DA4") '						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTO'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Iif(INCLUI,.T.,.F.)'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 

aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAY_NOMMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DA4_NOME')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motorista'	 															, ; //X3_TITULO
	'Motorista'																, ; //X3_TITSPA
	'Motorista'																, ; //X3_TITENG
	'Nome do Motorista'														, ; //X3_DESCRIC
	'Nome do Motorista'														, ; //X3_DESCSPA
	'Nome do Motorista'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,POSICIONE("DA4",1,XFILIAL("DA4")+DAY->DAY_CODMOT,"DA4_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'POSICIONE("DA4",1,XFILIAL("DA4")+DAY->DAY_CODMOT,"DA4_NOME")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAY_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Fil.Origem'															, ; //X3_TITSPA
	'Fil.Origem'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Filial de Origem'		   												, ; //X3_DESCSPA
	'Filial de Origem'			   											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DL5'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 	 
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DAY_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DTQ_VIAGEM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'			  													, ; //X3_TITULO
	'Viagem'			  													, ; //X3_TITSPA
	'Viagem'			 													, ; //X3_TITENG
	'Codigo da Viagem'	 													, ; //X3_DESCRIC
	'Codigo da Viagem'	  	 												, ; //X3_DESCSPA
	'Codigo da Viagem'		   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAY'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAY_CODJUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3				  														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Justif.'															, ; //X3_TITULO
	'Cod. Justif.'															, ; //X3_TITSPA
	'Cod. Justif.'															, ; //X3_TITENG
	'Codigo da Justificativa'												, ; //X3_DESCRIC
	'Codigo da Justificativa'	   											, ; //X3_DESCSPA
	'Codigo da Justificativa'   											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DAX",M->DAY_CODJUS)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CODJUS'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAY'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAY_DESJUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Justif.'															, ; //X3_TITULO
	'Desc.Justif.'															, ; //X3_TITSPA
	'Desc.Justif.'															, ; //X3_TITENG
	'Descrição Justificativa'													, ; //X3_DESCRIC
	'Descrição Justificativa'	   												, ; //X3_DESCSPA
	'Descrição Justificativa'   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(INCLUI,"",POSICIONE("DAX",1,XFILIAL("DAX")+DAY->DAY_CODJUS,"DAX_DESJUS"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'POSICIONE("DAX",1,XFILIAL("DAX")+DAY->DAY_CODJUS,"DAX_DESJUS")'  		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 	

 
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DAY_DATAPT'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Apont.'															, ; //X3_TITULO
	'Data Apont.'															, ; //X3_TITSPA
	'Data Apont.'															, ; //X3_TITENG
	'Data de Apontamento'	  														, ; //X3_DESCRIC
	'Data de Apontamento'	 		  												, ; //X3_DESCSPA
	'Data de Apontamento'	  		   												, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 	
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DAY_HORAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Apont.'															, ; //X3_TITULO
	'Hora Apont.'															, ; //X3_TITSPA
	'Hora Apont.'															, ; //X3_TITENG
	'Hora de Apontamento'	  														, ; //X3_DESCRIC
	'Hora de Apontamento'	 		  												, ; //X3_DESCSPA
	'Hora de Apontamento'	  		   												, ; //X3_DESCENG
	'@R 99:99'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'					 											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 	 
	

aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DAY_APTJOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Apont.Jorn.'															, ; //X3_TITULO
	'Apont.Jorn.'															, ; //X3_TITSPA
	'Apont.Jorn.'															, ; //X3_TITENG
	'Apont. de Jornada'	  													, ; //X3_DESCRIC
	'Apont. de Jornada'	 		  											, ; //X3_DESCSPA
	'Apont. de Jornada'	  		   											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAY'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DAY_DESAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Apont.'															, ; //X3_TITULO
	'Desc.Apont.'															, ; //X3_TITSPA
	'Desc.Apont.'															, ; //X3_TITENG
	'Desc. do Apontamento'														, ; //X3_DESCRIC
	'Desc. do Apontamento' 		  												, ; //X3_DESCSPA
	'Desc. do Apontamento' 		   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''	  																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,TmsValField("DAY->DAY_APTJOR",.F.,"DAY_DESAPT"),"")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'TmsValField("DAY->DAY_APTJOR",.F.,"DAY_DESAPT")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 

aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DAY_CODPAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Param.Atraso'														, ; //X3_TITULO
	'Cd. Param'																, ; //X3_TITSPA
	'Cd. Param'																, ; //X3_TITENG
	'Codigo do parametro'													, ; //X3_DESCRIC
	'Codigo do parametro'													, ; //X3_DESCSPA
	'Codigo do parametro'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSValField("M->DAY_CODPAR", .T. ,"DAY_DESPAR")'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DAY'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DAY_DESPAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Param.'															, ; //X3_TITULO
	'Desc. Param.'															, ; //X3_TITSPA
	'Desc. Param.'															, ; //X3_TITENG
	'Descricao dos Parametros'												, ; //X3_DESCRIC
	'Descricao dos Parametros'												, ; //X3_DESCSPA
	'Descricao dos Parametros'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI, TmsValField("DAY->DAY_CODPAR", .F., "DAY_DESPAR")  , "" )'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'TmsValField("DAY->DAY_CODPAR", .F., "DAY_DESPAR")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DAY_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'			 													, ; //X3_TITULO
	'Status'			 													, ; //X3_TITSPA
	'Status'			 													, ; //X3_TITENG
	'Status do Apontamento'	  		  										, ; //X3_DESCRIC
	'Status do Apontamento'		  											, ; //X3_DESCSPA
	'Status do Apontamento'			 	  									, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	"Pertence('12')"					 							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		,; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Justificado;2=Pendente de Justificativa'								, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''									  									, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME    
	
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DAY_MOTAPT'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo'																, ; //X3_TITULO
	'Motivo'					 											, ; //X3_TITSPA
	'Motivo'					 											, ; //X3_TITENG
	'Motivo do Apontamento'	  												, ; //X3_DESCRIC
	'Motivo do Apontamento'	 	 											, ; //X3_DESCSPA
	'Motivo do Apontamento' 												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->DAY_STATUS =="2" '													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME   
	
aAdd( aSX3, { ;
	'DAY'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DAY_OBS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observação'															, ; //X3_TITULO
	'Observação'															, ; //X3_TITSPA
	'Observação'															, ; //X3_TITENG
	'Observação'	  														, ; //X3_DESCRIC
	'Observação'	 		  												, ; //X3_DESCSPA
	'Observação'	  		   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					 													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	
//
// Tabela DEW
//
aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DEW_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEW'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DEW_APTJOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Apont. Jorn.'															, ; //X3_TITULO
	'Apont. Jorn.'															, ; //X3_TITSPA
	'Apont. Jorn.'															, ; //X3_TITENG
	'Apontamento da Jornada'												, ; //X3_DESCRIC
	'Apontamento da Jornada'												, ; //X3_DESCSPA
	'Apontamento da Jornada'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSValField("M->DEW_APTJOR",.T.,"DEW_DESAPT")'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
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
	'DEW'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DEW_DESAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Apont.'															, ; //X3_TITULO
	'Desc. Apont.'															, ; //X3_TITSPA
	'Desc. Apont.'															, ; //X3_TITENG
	'Descricao Apontamento'													, ; //X3_DESCRIC
	'Descricao Apontamento'													, ; //X3_DESCSPA
	'Descricao Apontamento'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,TmsValField("DEW->DEW_APTJOR",.F.,"DEW_DESAPT"),"")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'TmsValField("DEW->DEW_APTJOR",.F.,"DEW_DESAPT")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DEW_CODMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Motorista'																	, ; //X3_TITULO
	'Cd.Motorista'																, ; //X3_TITSPA
	'Cd.Motorista'																, ; //X3_TITENG
	'Codigo do Motorista'													, ; //X3_DESCRIC
	'Codigo do Motorista'													, ; //X3_DESCSPA
	'Codigo do Motorista'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DEW'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DEW_NOMMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motorista'															, ; //X3_TITULO
	'Conductor'															, ; //X3_TITSPA
	'Driver'															, ; //X3_TITENG
	'Nome do Motorista'														, ; //X3_DESCRIC
	'Nome do Motorista'														, ; //X3_DESCSPA
	'Nome do Motorista'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,POSICIONE("DA4",1,XFILIAL("DA4")+DEW->DEW_CODMOT,"DA4_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'POSICIONE("DA4",1,XFILIAL("DA4")+DEW->DEW_CODMOT,"DA4_NOME")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DEW_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Fil.Origem'															, ; //X3_TITSPA
	'Fil.Origem'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Filial de Origem'														, ; //X3_DESCSPA
	'Filial de Origem'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DEW_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viagem'																, ; //X3_TITSPA
	'Viagem'																, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Numero da Viagem'														, ; //X3_DESCSPA
	'Numero da Viagem'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEW'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DEW_DATAPT'														, ; //X3_CAMPO
	'D'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Apont.'														, ; //X3_TITULO
	'Dt. Apont.'														, ; //X3_TITSPA
	'Dt. Apont.'														, ; //X3_TITENG
	'Data do apontamento'											, ; //X3_DESCRIC
	'Data do apontamento'											, ; //X3_DESCSPA
	'Data do apontamento'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''                              							   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSAO35Whe("DEW_DATAPT")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DEW_HORAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Apont.'															, ; //X3_TITULO
	'Hora Apont.'															, ; //X3_TITSPA
	'Hora Apont.'															, ; //X3_TITENG
	'Hora do Apontamento'													, ; //X3_DESCRIC
	'Hora do Apontamento'													, ; //X3_DESCSPA
	'Hora do Apontamento'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSAO35Whe("DEW_HORAPT")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DEW_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Status'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status'																, ; //X3_DESCRIC
	'Status'																, ; //X3_DESCSPA
	'Status'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('123')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Ok;2=Atrasado e pendente de justificativa;3=Atrasado e justificado'		, ; //X3_CBOX
	'1=Ok;2=Atrasado e pendente de justificativa;3=Atrasado e justificado'		, ; //X3_CBOXSPA
	'1=Ok;2=Atrasado e pendente de justificativa;3=Atrasado e justificado'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DEW_TIPAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Apont.'															, ; //X3_TITULO
	'Tipo Apont.'															, ; //X3_TITSPA
	'Tipo Apont.'															, ; //X3_TITENG
	'Tipo do Apontamento'													, ; //X3_DESCRIC
	'Tipo do Apontamento'													, ; //X3_DESCSPA
	'Tipo do Apontamento'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Apontamento automatico;2=Apontamento manual'							, ; //X3_CBOX
	'1=Apontamento automatico;2=Apontamento manual'							, ; //X3_CBOXSPA
	'1=Apontamento automatico;2=Apontamento manual'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEW'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DEW_OBSAPT'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obs. Apont.'															, ; //X3_TITULO
	'Obs. Apont.'															, ; //X3_TITSPA
	'Obs. Apont.'															, ; //X3_TITENG
	'Observacao do Apontamento'												, ; //X3_DESCRIC
	'Observacao do Apontamento'												, ; //X3_DESCSPA
	'Observacao do Apontamento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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


//
// Tabela DEX
//
aAdd( aSX3, { ;
	'DEX'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DEX_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEX'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DEX_CODMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA4_COD")[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Motorista'																, ; //X3_TITULO
	'Cd.Motorista'															, ; //X3_TITSPA
	'Cd.Motorista'															, ; //X3_TITENG
	'Codigo Motorista'														, ; //X3_DESCRIC
	'Codigo Motorista'														, ; //X3_DESCSPA
	'Codigo Motorista'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEX'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DEX_NOMMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA4_NOME")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motorista'															, ; //X3_TITULO
	'Motorista'														, ; //X3_TITSPA
	'Motorista'														, ; //X3_TITENG
	'Nome do Motorista'														, ; //X3_DESCRIC
	'Nome do Motorista'														, ; //X3_DESCSPA
	'Nome do Motorista'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,POSICIONE("DA4",1,XFILIAL("DA4")+DEX->DEX_CODMOT,"DA4_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'POSICIONE("DA4",1,XFILIAL("DA4")+DEX->DEX_CODMOT,"DA4_NOME")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEX'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DEX_MATMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA4_MAT")[1]															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matricula'																, ; //X3_TITULO
	'Matricula'																, ; //X3_TITSPA
	'Matricula'																, ; //X3_TITENG
	'Matricula do Motorista'												, ; //X3_DESCRIC
	'Matricula do Motorista'												, ; //X3_DESCSPA
	'Matricula do Motorista'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,POSICIONE("DA4",1,XFILIAL("DA4")+DEX->DEX_CODMOT,"DA4_MAT"),"")'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'POSICIONE("DA4",1,XFILIAL("DA4")+DEX->DEX_CODMOT,"DA4_MAT")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEX'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DEX_DATA'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data'																	, ; //X3_TITULO
	'Data'																	, ; //X3_TITSPA
	'Data'																	, ; //X3_TITENG
	'Data'																	, ; //X3_DESCRIC
	'Data'																	, ; //X3_DESCSPA
	'Data'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'M->DEX_DATA<=dDataBase'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEX'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DEX_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Tipo'																	, ; //X3_TITENG
	'Tipo do Saldo'															, ; //X3_DESCRIC
	'Tipo do Saldo'															, ; //X3_DESCSPA
	'Tipo do Saldo'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'#AO40CBOX()' 														, ; //X3_CBOX
	'#AO40CBOX()'			 											, ; //X3_CBOXSPA
	'#AO40CBOX()'			  											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEX'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DEX_SALDO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Saldo Horas'															, ; //X3_TITULO
	'Saldo Horas'															, ; //X3_TITSPA
	'Saldo Horas'															, ; //X3_TITENG
	'Saldo de Horas'														, ; //X3_DESCRIC
	'Saldo de Horas'														, ; //X3_DESCSPA
	'Saldo de Horas'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
// Tabela DEY
//
aAdd( aSX3, { ;
	'DEY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DEY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DEY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DEY_SERTMS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serv.Transp'															, ; //X3_TITULO
	'Serv.Transp'															, ; //X3_TITSPA
	'Serv.Transp'															, ; //X3_TITENG
	'Servico de Transporte'													, ; //X3_DESCRIC
	'Servico de Transporte'													, ; //X3_DESCSPA
	'Servico de Transporte'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	'DEY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DEY_TIPTRA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tip. Transp'															, ; //X3_TITULO
	'Tip. Transp'															, ; //X3_TITSPA
	'Tip. Transp'															, ; //X3_TITENG
	'Tipo de Transporte'													, ; //X3_DESCRIC
	'Tipo de Transporte'													, ; //X3_DESCSPA
	'Tipo de Transporte'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'', 																; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEY'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DEY_CODPAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd. Param'															, ; //X3_TITULO
	'Cd. Param'																, ; //X3_TITSPA
	'Cd. Param'																, ; //X3_TITENG
	'Codigo do parametro'													, ; //X3_DESCRIC
	'Codigo do parametro'													, ; //X3_DESCSPA
	'Codigo do parametro'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSValField("M->DEY_CODPAR", .T. ,"DEY_DESPAR")'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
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
	'DEY'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DEY_DESPAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Param.'															, ; //X3_TITULO
	'Desc. Param.'															, ; //X3_TITSPA
	'Desc. Param.'															, ; //X3_TITENG
	'Descricao dos Parametros'												, ; //X3_DESCRIC
	'Descricao dos Parametros'												, ; //X3_DESCSPA
	'Descricao dos Parametros'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI, TmsValField("DEY->DEY_CODPAR", .F., "DEY_DESPAR")  , "" )'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'TmsValField("DEY->DEY_CODPAR", .F., "DEY_DESPAR")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DEY'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DEY_TEMPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tmp Duracao'															, ; //X3_TITULO
	'Tmp Duracao'															, ; //X3_TITSPA
	'Tmp Duracao'															, ; //X3_TITENG
	'Tempo de Duracao'														, ; //X3_DESCRIC
	'Tempo de Duracao'														, ; //X3_DESCSPA
	'Tempo de Duracao'														, ; //X3_DESCENG
	'@R 999:99'																, ; //X3_PICTURE
	'TMSAO30Vld("DEY_TEMPO")'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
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
	'DEY'																  		, ; //X3_ARQUIVO
	'07'																		, ; //X3_ORDEM
	'DEY_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																	 		, ; //X3_TAMANHO
	0																			, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Veiculo'															, ; //X3_TITSPA
	'Tipo Veiculo'															, ; //X3_TITENG
	'Tipo Veiculo'															, ; //X3_DESCRIC
	'Tipo Veiculo'															, ; //X3_DESCSPA
	'Tipo Veiculo'															, ; //X3_DESCENG
	'@!'																  		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("DUT",M->DEY_TIPVEI)'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'DEY'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DEY_DTPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tp.Veic'															, ; //X3_TITULO
	'Desc.Tp.Veic'															, ; //X3_TITSPA
	'Desc.Tp.Veic'															, ; //X3_TITENG
	'Desc.Tipo Veiculo'														, ; //X3_DESCRIC
	'Desc.Tipo Veiculo'														, ; //X3_DESCSPA
	'Desc.Tipo Veiculo'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(INCLUI,"",POSICIONE("DUT",1,XFILIAL("DUT")+DEY->DEY_TIPVEI,"DUT_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'POSICIONE("DUT",1,XFILIAL("DUT")+DEY->DEY_TIPVEI,"DUT_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME



//
// Tabela DEZ
//
aAdd( aSX3, { ;
	'DEZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DEZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3('DT5_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DEZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DEZ_SERTMS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serv.Transp'															, ; //X3_TITULO
	'Serv.Transp'															, ; //X3_TITSPA
	'Serv.Transp'															, ; //X3_TITENG
	'Servico de Transporte'													, ; //X3_DESCRIC
	'Servico de Transporte'													, ; //X3_DESCSPA
	'Servico de Transporte'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSValField("M->DEZ_SERTMS",.T.,"DEZ_DESSVT")'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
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
	'DEZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DEZ_DESSVT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Sv.Tran'															, ; //X3_TITULO
	'Desc.Sv.Tran'															, ; //X3_TITSPA
	'Desc.Sv.Tran'															, ; //X3_TITENG
	'Desc.Servico Transporte'												, ; //X3_DESCRIC
	'Desc.Servico Transporte'												, ; //X3_DESCSPA
	'Desc.Servico Transporte'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,TmsValField("DEZ->DEZ_SERTMS",.F.,"DEZ_DESSVT"),"")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'TmsValField("DEZ->DEZ_SERTMS",.F.,"DEZ_DESSVT")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DEZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DEZ_TIPTRA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tip. Transp'															, ; //X3_TITULO
	'Tip. Transp'															, ; //X3_TITSPA
	'Tip. Transp'															, ; //X3_TITENG
	'Tipo de Transporte'													, ; //X3_DESCRIC
	'Tipo de Transporte'													, ; //X3_DESCSPA
	'Tipo de Transporte'													, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE 
	'TMSValField("M->DEZ_TIPTRA",.T.,"DEZ_DESTPT",,,.T.) '	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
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
	'DEZ'																			, ; //X3_ARQUIVO
	'05'																			, ; //X3_ORDEM
	'DEZ_DESTPT'																, ; //X3_CAMPO
	'C'																			, ; //X3_TIPO
	30																				, ; //X3_TAMANHO
	0																				, ; //X3_DECIMAL
	'Desc.Tp.Tran'																, ; //X3_TITULO
	'Desc.Tp.Tran'																, ; //X3_TITSPA
	'TranTp.Desc'																, ; //X3_TITENG
	'Desc.Tipo Transporte'													, ; //X3_DESCRIC
	'Desc.Tipo Transporte'													, ; //X3_DESCSPA
	'Transport Type Desc.'													, ; //X3_DESCENG
	'@!'																	  		, ; //X3_PICTURE
	''																	  			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)						, ; //X3_USADO
	'Iif(!INCLUI,TmsValField("DEZ->DEZ_TIPTRA",.F.,"DEZ_DESTPT",,,.T.),"")'		, ; //X3_RELACAO
	''																			, ; //X3_F3
	0																			, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																			, ; //X3_CHECK
	''																			, ; //X3_TRIGGER
	''																			, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																			, ; //X3_OBRIGAT
	''																			, ; //X3_VLDUSER
	''																			, ; //X3_CBOX
	''																	 		, ; //X3_CBOXSPA
	''																	  		, ; //X3_CBOXENG
	''																	  		, ; //X3_PICTVAR
	''																	  		, ; //X3_WHEN
	'TmsValField("DEZ->DEZ_TIPTRA",.F.,"DEZ_DESTPT",,,.T.)'	, ; //X3_INIBRW
	''																			, ; //X3_GRPSXG
	''																			, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
//DAO
//

aAdd( aSX3, { ;
	'DAO'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAO_APTJOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Apont.Jorn.'															, ; //X3_TITULO
	'Apont.Jorn.'															, ; //X3_TITSPA
	'Apont.Jorn.'															, ; //X3_TITENG
	'Apont. de Jornada'	  													, ; //X3_DESCRIC
	'Apont. de Jornada'	 		  											, ; //X3_DESCSPA
	'Apont. de Jornada'	  		   											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSValField("M->DAO_APTJOR",.T.,"DAO_DESAPT")'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'DAO'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAO_DESAPT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Apont.'															, ; //X3_TITULO
	'Desc.Apont.'															, ; //X3_TITSPA
	'Desc.Apont.'															, ; //X3_TITENG
	'Desc. do Apontamento'														, ; //X3_DESCRIC
	'Desc. do Apontamento' 		  												, ; //X3_DESCSPA
	'Desc. do Apontamento' 		   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''	  																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(!INCLUI,TmsValField("DAO->DAO_APTJOR",.F.,"DAO_DESAPT"),"")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'TmsValField("DAO->DAO_APTJOR",.F.,"DAO_DESAPT")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME 

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SIX º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SIX   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SIX()
Local aSIX      := {}

//
// Tabela DAX
//
aAdd( aSIX, { ;
	'DAX'																	, ; //INDICE
	'1'																	, ; //ORDEM
	'DAX_FILIAL+DAX_CODJUS'		 									, ; //CHAVE
	'Filial+Codigo Justif'		 					   			, ; //DESCRICAO
	'Filial+Codigo Justif'		 									, ; //DESCSPA
	'Filial+Codigo Justif'		 									, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAX'																	, ; //INDICE
	'2'																	, ; //ORDEM
	'DAX_FILIAL+DAX_TIPJUS+DAX_CODJUS'		 					, ; //CHAVE
	'Filial+Tipo Justif.+Codigo Justif'				   		, ; //DESCRICAO
	'Filial+Tipo Justif.+Codigo Justif'							, ; //DESCSPA
	'Filial+Tipo Justif.+Codigo Justif'							, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAX'																	, ; //INDICE
	'3'																	, ; //ORDEM
	'DAX_FILIAL+DAX_DESJUS'		 									, ; //CHAVE
	'Filial+Descr. Justif.'			   				   		, ; //DESCRICAO
   'Filial+Descr. Justif.'			   		  				   , ; //DESCSPA
	'Filial+Descr. Justif.'				 							, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ    
//
// Tabela DAY
//
aAdd( aSIX, { ;
	'DAY'																	         , ; //INDICE
	'1'																		      , ; //ORDEM
	'DAY_FILIAL+DAY_CODMOT+DAY_APTJOR+DTOS(DAY_DATAPT)+DAY_HORAPT'	, ; //CHAVE
	'Filial+Cod. Motorista.+Apont. Jorn.+Data Apont.+Hora Apont.'  , ; //DESCRICAO
	'Filial+Cod. Motorista.+Apont. Jorn.+Data Apont.+Hora Apont.'	, ; //DESCSPA
	'Filial+Cod. Motorista.+Apont. Jorn.+Data Apont.+Hora Apont.'	, ; //DESCENG
	'S'																		      , ; //PROPRI
	''																		         , ; //F3
	''																	       	   , ; //NICKNAME
	'S'																		      } ) //SHOWPESQ   
	
aAdd( aSIX, { ;
	'DAY'																	        , ; //INDICE
	'2'																		     , ; //ORDEM
	'DAY_FILIAL+DAY_CODMOT+DAY_FILORI+DAY_VIAGEM'					  , ; //CHAVE
	'Filial+Cod. Motorista.+Filial Orig.+Cod. Viag'	   			  , ; //DESCRICAO
	'Filial+Cod. Motorista.+Filial Orig.+Cod. Viag'					  , ; //DESCSPA
	'Filial+Cod. Motorista.+Filial Orig.+Cod. Viag'					  , ; //DESCENG
	'S'																		     , ; //PROPRI
	''																		        , ; //F3
	''																		        , ; //NICKNAME
	'S'																		     } ) //SHOWPESQ  

aAdd( aSIX, { ;
	'DAY'																	, ; //INDICE
	'3'																	, ; //ORDEM
	'DAY_FILIAL+DAY_CODMOT+DAY_STATUS'							, ; //CHAVE
	'Filial+Cod. Motorista.+Status'	    						, ; //DESCRICAO
	'Filial+Cod. Motorista.+Status'								, ; //DESCSPA
	'Filial+Cod. Motorista.+Status'								, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ 

//
// Tabela DEW
//
aAdd( aSIX, { ;
	'DEW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DEW_FILIAL+DEW_CODMOT+DEW_APTJOR+DTOS(DEW_DATAPT)+DEW_HORAPT'			, ; //CHAVE
	'Filial+Cod. Mot.+Apont. Jorn.+Dt. Apont.+Hora Apont.'					, ; //DESCRICAO
	'Filial+Cod. Mot.+Apont. Jorn.+Dt. Apont.+Hora Apont.'					, ; //DESCSPA
	'Filial+Cod. Mot.+Apont. Jorn.+Dt. Apont.+Hora Apont.'					, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ   
	
aAdd( aSIX, { ;
	'DEW'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DEW_FILIAL+DEW_CODMOT+DTOS(DEW_DATAPT)+DEW_HORAPT'			, ; //CHAVE
	'Filial+Cod. Mot.+Dt. Apont.+Hora Apont.'					, ; //DESCRICAO
	'Filial+Cod. Mot.+Dt. Apont.+Hora Apont.'					, ; //DESCSPA
	'Filial+Cod. Mot.+Dt. Apont.+Hora Apont.'					, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DEY
//
aAdd( aSIX, { ;
	'DEY'																	   , ; //INDICE
	'1'																		, ; //ORDEM
	'DEY_FILIAL+DEY_SERTMS+DEY_TIPTRA+DEY_CODPAR+DEY_TIPVEI'	, ; //CHAVE
	'Filial+Svt. Transp.+Tip. Tra+Parametros+Tip. Vei'			, ; //DESCRICAO
	'Filial+Svt. Transp.+Tip. Tra+Parametros+Tip. Vei'			, ; //DESCSPA
	'Filial+Svt. Transp.+Tip. Tra+Parametros+Tip. Vei'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		   , ; //F3
	''																		   , ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DEZ
//

aAdd( aSIX, { ;
	'DEZ'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DEZ_FILIAL+DEZ_SERTMS+DEZ_TIPTRA'								, ; //CHAVE
	'Filial+Svt. Transp.+Tip. Tra'									, ; //DESCRICAO
	'Filial+Svt. Transp.+Tip. Tra'		 							, ; //DESCSPA
	'Filial+Svt. Transp.+Tip. Tra'		 							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

 
//
// Tabela DEX
//

aAdd( aSIX, { ;
	'DEX'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DEX_FILIAL+DEX_CODMOT+DTOS(DEX_DATA)+DEX_TIPO'				, ; //CHAVE
	'Filial+Cod. Mot.+Data+Tip. Apont.'								, ; //DESCRICAO
	'Filial+Cod. Mot.+Data+Tip. Apont.'		 						, ; //DESCSPA
	'Filial+Cod. Mot.+Data+Tip. Apont.'		 						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SX7 º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SX7   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SX7()
Local aSX7      := {}    

//
// Campo DAY_CODJUS
//
aAdd( aSX7, { ;
	'DAY_CODJUS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DAX->DAX_DESJUS'						   									, ; //X7_REGRA
	'DAY_DESJUS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DAX'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DAY")+M->DAY_CODJUS'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->DAY_CODJUS) '												} ) //X7_CONDIC
	

//
// Campo DEW_APTJOR
//
aAdd( aSX7, { ;
	'DEW_APTJOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'TMSValField("M->DEW_APTJOR", .F.,"DEW_DESAPT")'						, ; //X7_REGRA
	'DEW_DESAPT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DEY_CODPAR
//
aAdd( aSX7, { ;
	'DEY_CODPAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'TMSValField("M->DEY_CODPAR", .F.,"DEY_DESPAR")'						, ; //X7_REGRA
	'DEY_DESPAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DEY_TIPVEI
//
aAdd( aSX7, { ;
	'DEY_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DUT->DUT_DESCRI'														, ; //X7_REGRA
	'DEY_DTPVEI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DUT'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial()+M->DEY_TIPVEI'												, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC      
	

	
//
// Campo DEZ_SERTMS
//
aAdd( aSX7, { ;
	'DEZ_SERTMS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'TMSValField("M->DEZ_SERTMS",.F.,"DEZ_DESSVT")'							, ; //X7_REGRA
	'DEZ_DESSVT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DEZ_TIPTRA
//
aAdd( aSX7, { ;
	'DEZ_TIPTRA'															, ; //X7_CAMPO
	'001'																  		, ; //X7_SEQUENC
	'TMSValField("M->DEZ_TIPTRA",.F.,"DEZ_DESTPT",,,.T.)'		, ; //X7_REGRA
	'DEZ_DESTPT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																			, ; //X7_ALIAS
	0																			, ; //X7_ORDEM
	''																			, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																			} ) //X7_CONDIC
//
// Campo DAO_APTJOR
//

aAdd( aSX7, { ;
	'DAO_APTJOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'TMSValField("M->DAO_APTJOR", .F.,"DAO_DESAPT")'						, ; //X7_REGRA
	'DAO_DESAPT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SXA º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SXA   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SXA()
Local aSXA      := {}


Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SXB º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SXB   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SXB()
Local aSXB      := {}      

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('CODJUS'))
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'1',;							// Tipo
	"01",;							// Sequencia
	"DB",;							// Coluna
	"Cod de Justif.",;	   			// Descricao
	"",;							// Descricao - Espanhol
	"",;							// Descricao - Ingles
	"DAX",;					     	// Conteudo
	"" 	} )			      			// WContem
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'2',;							// Tipo
	"01",;							// Sequencia
	"02",;							// Coluna
	'Filial+codigo Justif',;		// Descricao
	'Filial+codigo Justif',;		// Descricao - Espanhol
	'Filial+codigo Justif',;		// Descricao - Ingles
	"",;		     				// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'4',;							// Tipo
	"01",;							// Sequencia
	"01",;							// Coluna
	"Filial",;						// Descricao
	"Filial",;						// Descricao - Espanhol
	"Filial",; 			 			// Descricao - Ingles
	"DAX_FILIAL",;			     	// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'4',;							// Tipo
	"01",;							// Sequencia
	"02",;							// Coluna
	"Cod. Justif.",;				// Descricao
	"Cod. Justif.",;				// Descricao - Espanhol
	"Cod. Justif.",;	 			// Descricao - Ingles
	"DAX_CODJUS",;			     	// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'4',;							// Tipo
	"01",;							// Sequencia
	"03",;							// Coluna
	"Desc. Justif",;				// Descricao
	"Desc. Justif",;				// Descricao - Espanhol
	"Desc. Justif",;		 		// Descricao - Ingles
	"DAX_DESJUS",;			     	// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'5',;							// Tipo
	"01",;							// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;							// Descricao - Espanhol
	"",;			 				// Descricao - Ingles
	"DAX->DAX_CODJUS",;		   		// Conteudo
	"" } )	      		   			// WContem    
	
	Aadd(aSXB,{'CODJUS',;			// Alias
	'5',;							// Tipo
	"02",;							// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;							// Descricao - Espanhol
	"",;			 				// Descricao - Ingles
	"DAX->DAX_DESJUS",;		   		// Conteudo
	"" } )	      		   			// WContem    
		
EndIf

Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS128SX5 º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS128SX5   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS128SX5()
Local aSX5      := {}

SX5->(dbSetOrder(1))
If SX5->(!MsSeek(xFilial('SX5')+'MBJ1'))
	aadd(aSX5,{	'MB',; //Tabela
					'J1',; //Chave
					'BLQ. LANCAMENTO PENDENTE DE JUSTIFICATIVA',; // Descricao
					'BLQ. LANCAMENTO PENDENTE DE JUSTIFICATIVA',; // Espanhol
					'BLQ. LANCAMENTO PENDENTE DE JUSTIFICATIVA'}) // Ingles 
EndIf
					
Return aClone( aSX5 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Jefferson Tomaz        ³ Data ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMSAtuHlp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         


PutHelp('PTMSAO3501',{'IV - Inicio de Viagem não pode ser ',' apontado manualmente.'},;
						  	{'IV - Top Travel no puede ser señalado',' de forma manual.'},;
		  					{'IV - Top Travel can not be pointed',' manually.'},.T.)  
				
PutHelp('STMSAO3501',{'O apontamento deve ser realizado pela',' rotina Operações de Viagens.'},;
						  	{'La designación debe ser hecha por las',' Operaciones rutinarias de Viajes.'},;
		  					{'The appointment must be made by the ','routine Operations of Travel.'},.T.)  	  
		  						  					
		  					
PutHelp('PTMSAO3502',{'FV - Fim de Viagem não pode ser ','apontado manualmente.'},;
						  	{'FV - Viaje final no puede ser dirigido',' manualmente.'},;
		  					{'FV - End Travel can not be manually ','aimed.'},.T.)  
		  					
PutHelp('STMSAO3502',{'O apontamento deve ser realizado pela',' rotina Operações de Viagens.'},;
						  	{'La designación debe ser hecha por las',' Operaciones rutinarias de Viajes.'},;
		  					{'The appointment must be made by the ','routine Operations of Travel.'},.T.)  


PutHelp('PTMSAO3503',{'ID - Inicio do Descanso deve estar ','em aberto.'},;
						  	{'ID - Hogar de Reposo debe estar ','abierto.'},;
		  					{'ID - Begin of Rest must be open.'},.T.)  

PutHelp('PTMSAO3504',{'IR - Inicio de Refeição deve estar',' em aberto.'},;
						  	{'IR - Inicio de la Comida debe estar',' abierto.'},;
		  					{'IR - Top of Meal must be open.'},.T.)  		  								


PutHelp('PTMSAO3505',{'IV - Inicio de Viagem deve estar ','em aberto.'},;
						  	{'IV - Top Travel debe estar abierto.'},;
		  					{'IV - Top Travel must be open.'},.T.)  

PutHelp('PTMSAO3506',{'IJ - Inicio da Jornada deve estar ','em aberto.'},;
						  	{'IJ - Inicio del Viaje debe estar ','abierto.'},;
		  					{'IJ - Beginning of the Journey must',' be open.'},.T.)  

		  					

PutHelp('PTMSAO3507',{'IR - Inicio de Refeição em aberto.'},;
                     {'IR - Principio de la comida ','está abierto.'},;
                     {'IR - Beginning of the Meal is open'},.T.)                                                                                                           
                                                                                                             
PutHelp('STMSAO3507',{'Finalize a Refeição. - FR'},;
                    {'Finalizar la comida. - FR'},;
                    {'Finish the meal. - FR'},.T.) 
                                                                                                             
                                                                                                             
PutHelp('PTMSAO3508',{'ID - Inicio de Descanso em aberto.'},;
                      {'ID - Inicio de Descanso ','está abierto.'},;
                      {'ID - Beginning of the Rest is open'},.T.)                                                                                                            
                                                                                                                                                                                                                           

PutHelp('STMSAO3508',{'Finalize o Descanso. - FD'},;
                     {'Finalizar el Descanso. - FD'},;
                     {'Finish the rest. - FD'},.T.)
PutHelp('PTMSAO3509',{'Não são permitidos apontamentos do ','mesmo tipo seguidos.'},;
                      {'Notas No se permite el mismo tipo en',' una fila.'},;
                      {'Notes are not allowed the same type ','in a row.'},.T.)  
                      
PutHelp('PTMSAO3510',{'Inicio de Jornada não pode ser ','apontado manualmente com MV_CONTVEI ativo.'},;
                      {'Viaje a Casa no puede ser manualmente',' señaló MV_CONTVEI activo.'},;
                      {'Journey Home can not be manually ','pointed to MV_CONTVEI active.'},.T.) 
                      
PutHelp('PTMSAO3511',{'Fim de Jornada não pode ser apontado',' manualmente com MV_CONTVEI ativo.'},;
                      {'Al final del día no puede ser ','manualmente señaló MV_CONTVEI activo.'},;
                      {'End of Day can not be manually pointed',' to MV_CONTVEI active.'},.T.) 
 
PutHelp('PTMSAO3512',{'Não é permitido excluir este registro.'},;
                      {'No se permite eliminar este registro.'},;
                      {'It is not allowed to delete this record.'},.T.) 
 
PutHelp('PTMSAO3513',{'Inicio de refeicao nao pode estar ',' em aberto'},;
                      {'Principio de la comida no se puede ','abrir'},;
                      {'Top of meal can not be open'},.T.) 
 
PutHelp('PTMSAO3514',{'Inicio de descanso nao pode estar ','em aberto'},;
                      {'Top de descanso no puede ser abierta'},;
                      {'Top of rest can not be open'},.T.) 
 
PutHelp('PTMSAO3515',{'Inicio de descanso nao pode ','estar em aberto'},;
                      {'Top de descanso no puede ser abierta'},;
                      {'Top of rest can not be open'},.T.) 
 
PutHelp('PTMSAO3516',{'Inicio de refeicao nao pode ','estar em aberto'},;
                      {'Principio de la comida no se ','puede abrir'},;
                      {'Top of meal can not be open'},.T.) 
            

PutHelp('PTMSAO3001',{'O registro já existe'},;
					 		{'El registro ya existe'},;
		  					{'The record already exists'},.T.)    

PutHelp('PTMSAO3002',{'Controle de jornada do motorista',' deve estar habilitado.'},;
						  	{'Control del viaje del conductor ','debe estar activado.'},;
		  					{'Control of the drivers journey',' must be enabled.'},.T.)  
 
PutHelp('STMSAO3002',{'Para habilitar configure o parâmetro','  MV_CONTJOR.'},;
						  	{'Para permitir que el conjunto de  ',' parámetros MV_CONTJOR.'},;
		  					{'To enable the parameter set ','  MV_CONTJOR.'},.T.)                          
		  					
//-- DAX
PutHelp('PDAX_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)     

PutHelp('PDAX_CODJUS',{'Código da Justificativa.'},;
						  	{'Código Justificación'},;
		  					{'Justification code'},.T.)    

PutHelp('PDAX_DESJUS',{'Descrição da Justificativa.'},;
						  	{'Código Descripción'},;
		  					{'Justification description'},.T.)    
		  					
PutHelp('PDAX_TIPJUS',{'Tipo de Justificativa utilizada','1=Justificativa de Atraso;','2=Liberacao de Motorista.'},;
						  	{'Tipo de Justificativa utilizada'},;
		  					{'Tipo de Justificativa utilizada'},.T.)  
//-- DAY
PutHelp('PDAY_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)  
		  					
PutHelp('PDAY_CODMOT',{'Código do motorista'},;
						  	{'Código do motorista'},;
		  					{'Driver Code'},.T.)     
		  					
PutHelp('PDAY_NOMMOT',{'Nome do motorista'},;
						  	{'Nome do motorista'},;
		  					{'Driver name'},.T.) 
		  					
PutHelp('PDAY_FILORI',{'Filial de Origem da viagem'},;
						  	{'Código do motorista'},;
		  					{'Driver Code'},.T.)     
		  					
PutHelp('PDAY_VIAGEM',{'Código da viagem'},;
						  	{'Código da viagem'},;
		  					{'Código da viagem'},.T.)    

PutHelp('PDAY_CODJUS',{'Código da Justificativa.'},;
						  	{'Código Justificación'},;
		  					{'Justification code'},.T.)    

PutHelp('PDAY_DESJUS',{'Descrição da Justificativa.'},;
						  	{'Código Descripción'},;
		  					{'Justification description'},.T.)    
		  					 
		  					
PutHelp('PDAY_DATAPT',{'Data do apontamento'},;
						  	{'Data do apontamento'},;
		  					{'Data do apontamento'},.T.)     
		  					
PutHelp('PDAY_HORAPT',{'Hora do apontamento'},;
						  	{'Hora do apontamento'},;
		  					{'Hora do apontamento'},.T.)  
		  					
PutHelp('PDAY_APTJOR',{'Código do Apontamento da Jornada'},;
						  	{'Código do Apontamento da Jornada'},;
		  					{'Código do Apontamento da Jornada'},.T.)  
		  					
PutHelp('PDAY_DESAPT',{'Descrição do Apontamento da Jornada'},;
						  	{'Descrição do Apontamento da Jornada'},;
		  					{'Descrição do Apontamento da Jornada'},.T.)
		  					
PutHelp('PDAY_CODPAR',{'Parametro de atraso'},;
						  	{'Parametro de atraso'},;
		  					{'Parametro de atraso'},.T.)  
		  					
PutHelp('PDAY_DESPAR',{'Descrição do parâmetro de atraso'},;
						  	{'Descrição do parâmetro de atraso'},;
		  					{'Descrição do parâmetro de atraso'},.T.)  
		  					
PutHelp('PDAY_STATUS',{'Status do apontamento','1=Justificativa analisada','2=Justificativa pendente de analise','3=Justificativa rejeitada'},;
						  	{'Status do apontamento'},;
		  					{'Status do apontamento'},.T.)  
		  					
PutHelp('PDAY_MOTAPT',{'Informar o motivo do apontamento em questão'},;
						  	{'Motivo do apontamento'},;
		  					{'Motivo do apontamento'},.T.)     
		  					
PutHelp('PDAY_OBS',{'Observação Complementar sobre o apontamento'},;
						  	{'Observação sobre o apontamento'},;
		  					{'Observação sobre o apontamento'},.T.)  		  								   

//-- DEW
PutHelp('PDEW_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)  
		  					
PutHelp('PDEW_CODMOT',{'Código do motorista'},;
						  	{'Código do motorista'},;
		  					{'Driver Code'},.T.)     
		  					
PutHelp('PDEW_NOMMOT',{'Nome do motorista'},;
						  	{'Nome do motorista'},;
		  					{'Driver name'},.T.) 
		  					
PutHelp('PDEW_FILORI',{'Filial de Origem da viagem'},;
						  	{'Código do motorista'},;
		  					{'Driver Code'},.T.)     
		  					
PutHelp('PDEW_VIAGEM',{'Código da viagem'},;
						  	{'Código da viagem'},;
		  					{'Código da viagem'},.T.)    
		  					
PutHelp('PDEW_DATAPT',{'Data do apontamento'},;
						  	{'Data do apontamento'},;
		  					{'Data do apontamento'},.T.)     
		  					
PutHelp('PDEW_HORAPT',{'Hora do apontamento'},;
						  	{'Hora do apontamento'},;
		  					{'Hora do apontamento'},.T.)    
		  					
PutHelp('PDEW_APTJOR',{'Código do Apontamento da Jornada'},;
						  	{'Código do Apontamento da Jornada'},;
		  					{'Código do Apontamento da Jornada'},.T.)  
		  					
PutHelp('PDEW_DESAPT',{'Descrição do Apontamento da Jornada'},;
						  	{'Descrição do Apontamento da Jornada'},;
		  					{'Descrição do Apontamento da Jornada'},.T.)
		  					
		  					
PutHelp('PDEW_STATUS',{'Status da Jornada','1=Ok','2=Atraso e pendente de justificativa','3=Atraso e justificado'},;
						  	{'Status do Jornada'},;
		  					{'Status do Jornada'},.T.)  
		  					
PutHelp('PDEW_TIPAPT',{'Tipo do apontamento','1=Apontamento automatico','2=Apontamento manual'},;
						  	{'Tipo do apontamento'},;
		  					{'Tipo do apontamento'},.T.)     
		  					
PutHelp('PDEW_OBSAPT',{'Observação sobre o apontamento'},;
						  	{'Observação sobre o motivo'},;
		  					{'Observação sobre o motivo'},.T.)  

//-- DEY
PutHelp('PDEY_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)

PutHelp('PDEY_TIPTRA',{'Informe o Tipo de Transporte',' utilizado(Rodoviário / Aéreo / Fluvial)'},;
						  	{'Tipo de Transporte'},;
		  					{'Tipo de Transporte'},.T.) 
	  					
PutHelp('PDEY_SERTMS',{'Serviço de Transporte'},;
						  	{'Serviço de Transporte'},;
		  					{'Serviço de Transporte'},.T.) 		  					
	  					
PutHelp('PDEY_CODPAR',{'Código do parãmetro utilizado.',' Tempo de Jornada, Permanência',' e Previsto x Real'},;
						  	{'Código do parâmetro'},;
		  					{'Código do parâmetro'},.T.) 

PutHelp('PDEY_DESPAR',{'Descrição do parâmetro'},;
						  	{'Descrição do parâmetro'},;
		  					{'Descrição do parâmetro'},.T.)  
		  					
PutHelp('PDEY_TEMPO',{'Tempo de duração padrão para',' o parâmetro selecionado'},;
						  	{'Tempo de Duração'},;
		  					{'Tempo de Duração'},.T.)
		 
PutHelp('PDEY_TIPVEI',{'Tipo de veículo informado'},;
						  	{'Tipo de veículo'},;
		  					{'Tipo de veículo'},.T.)
		  					
PutHelp('PDEY_DTPVEI',{'Descrição do tipo de veículo'},;
						  	{'Descrição do tipo de veículo'},;
		  					{'Descrição do tipo de veículo'},.T.)      

//-- DEX
PutHelp('PDEX_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)  
		  					
PutHelp('PDEX_CODMOT',{'Código do motorista'},;
						  	{'Código do motorista'},;
		  					{'Driver Code'},.T.)     
		  					
PutHelp('PDEX_NOMMOT',{'Nome do motorista'},;
						  	{'Nome do motorista'},;
		  					{'Driver name'},.T.) 		  					
		  					
PutHelp('PDEX_MATMOT',{'Matricula do motorista'},;
						  	{'Matricula do motorista'},;
		  					{'Driver name'},.T.)  
		  					
PutHelp('PDEX_DATA',{'Data de  gravação do Saldo'},;
						  	{'Data do Saldo'},;
		  					{'Data do Saldo'},.T.)     
		  					
PutHelp('PDEX_TIPO',{'Tipo do Saldo','1=Tmp Jornada de Trabalho','2=Tmp Direcao','3=Tmp Excedido','4=Tmp Espera','5=Tmp Descanso','6=Tmp Refeicao'},;
						  	{'Tipo do Saldo'},;
		  					{'Tipo do Saldo'},.T.)    
		  					  					
PutHelp('PDEX_SALDO',{'Saldo de horas de um determinado motorista',' de acordo com o Tipo de Saldo informado'},;
						  	{'Descrição do Apontamento da Jornada'},;
		  					{'Descrição do Apontamento da Jornada'},.T.)

//-- DEZ
PutHelp('PDEZ_FILIAL',{'Filial do Sistema'},;
						  	{'Sucursal del Sistema'},;
		  					{'System Branch'},.T.)

PutHelp('PDEZ_TIPTRA',{'Serviço de transporte informado',' (Rodoviário/Aereo/Fluvial)'},;
						  	{'Tipo de Transporte'},;
		  					{'Tipo de Transporte'},.T.) 

PutHelp('PDEZ_DESTPT',{'Descrição do tipo de transporte'},;
						  	{'Descrição do tipo de transporte'},;
		  					{'Descrição do tipo de transporte'},.T.) 
		  					
PutHelp('PDEZ_SERTMS',{'Serviço de Transporte utilizado',' (Coleta/Transporte/Entrega)'},;
						  	{'Serviço de Transporte'},;
		  					{'Serviço de Transporte'},.T.) 
		  					
PutHelp('PDEZ_DESSVT',{'Descrição do serviço de transporte'},;
						  	{'Descrição do serviço de transporte'},;
		  					{'Descrição do serviço de transporte'},.T.) 
		  					

//-- DAO
PutHelp('PDAO_APTJOR',{'Informe o codigo do apontamento ',' da jornada do motorista. '},;
						  	{'Introduzca el código de la ',' designación del viaje del conductor.'},;
		  					{'Enter the code of the appointment ',' of the journey the driver.'},.T.) 
		  					
PutHelp('PDAO_DESAPT',{'Descricao do apontamento. '},;
						  	{'Descrição do serviço de transporte'},;
		  					{'Descrição do serviço de transporte'},.T.) 		  					
		  							  					 				
Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R128º Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R128  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R128DES()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R128")
aAdd( aRet, "Controle Jornada de Trabalho")
aAdd( aRet, AliasInDic('DAX') )
AAdd( aRet, 'TGTCLI')
AAdd( aRet, '' )     

Return( aRet )


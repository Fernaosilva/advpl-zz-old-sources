#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R182 º Autor ³ Rafael Souza      º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente Regras de Restrições de Embarque    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R182   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R182()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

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
//³ aRet[08] - Array Ajuste Rotinas                                      ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := TMS182SX2()
aRet[2] := TMS182SIX()
aRet[3] := TMS182SX3()
aRet[4] := TMS182SX5()
aRet[5] := TMS182SX7()
aRet[7] := TMS182SXB()
aRet[9] := TMS182SX6()

TMS182HLP()
AjustaSX3()
AjustaSX7()

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SX2 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS182SX2   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DJ0
//
aAdd( aSX2, { ;
	'DJ0'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ0'+cEmpr															, ; //X2_ARQUIVO
	'Cadastro de Caracteristicas'										, ; //X2_NOME
	'Archivo de caracteristicas'											, ; //X2_NOMESPA
	'Characteristics Register'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ0_FILIAL+DJ0_CODIGO'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ2
//
aAdd( aSX2, { ;
	'DJ2'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ2'+cEmpr															, ; //X2_ARQUIVO
	'Motoristas x Caracteristicas'										, ; //X2_NOME
	'Conductores vs Caracteristicas'										, ; //X2_NOMESPA
	'Drivers x Characteristics'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DJ2_FILIAL+DJ2_CODMOT+DJ2_CODCAR'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ3
//
aAdd( aSX2, { ;
	'DJ3'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ3'+cEmpr																, ; //X2_ARQUIVO
	'Cadastro Check List'													, ; //X2_NOME
	'Archivo Check List'													, ; //X2_NOMESPA
	'Checklist Register'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DJ3_FILIAL+DJ3_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ4
//
aAdd( aSX2, { ;
	'DJ4'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ4'+cEmpr															, ; //X2_ARQUIVO
	'Regras de Restrições Embarque'										, ; //X2_NOME
	'Reglas de restricciones embarq'										, ; //X2_NOMESPA
	'Shipment Restrictions Rules'										, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ4_FILIAL+DJ4_CODRRE'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ5
//
aAdd( aSX2, { ;
	'DJ5'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ5'+cEmpr															, ; //X2_ARQUIVO
	'Itens da RRE'														, ; //X2_NOME
	'Items de RRE'															, ; //X2_NOMESPA
	'RRE Items'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ5_FILIAL+DJ5_CODRRE+DJ5_ITEM'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ6
//
aAdd( aSX2, { ;
	'DJ6'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ6'+cEmpr															, ; //X2_ARQUIVO
	'Caracteristicas dos Itens RRE'										, ; //X2_NOME
	'Caracteristicas de Itens RRE'											, ; //X2_NOMESPA
	'RRE Items Characteristics'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ6_FILIAL+DJ6_CODRRE+DJ6_ITEM+DJ6_CODCAR'						, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ7
//
aAdd( aSX2, { ;
	'DJ7'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ7'+cEmpr															, ; //X2_ARQUIVO
	'Check-List dos Itens RRE'											, ; //X2_NOME
	'Check-List de Items RRE'												, ; //X2_NOMESPA
	'RRE Items Checklist'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ7_FILIAL+DJ7_CODRRE+DJ7_ITEM+DJ7_IDCHK'						, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJ8
//
aAdd( aSX2, { ;
	'DJ8'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ8'+cEmpr															, ; //X2_ARQUIVO
	'Veiculos x Caracteristicas'										, ; //X2_NOME
	'Vehiculos vs Caracteristicas'											, ; //X2_NOMESPA
	'Vehicles x Characteristics'										, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DJ8_FILIAL+DJ8_CODVEI+DJ8_CODCAR'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO
                        
//
// Tabela DJ9
//
aAdd( aSX2, { ;
	'DJ9'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJ9'+cEmpr																, ; //X2_ARQUIVO
	'Chek List da Viagem'													, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJ9_FILIAL+DJ9_FILORI+DJ9_VIAGEM+DJ9_IDCHK'							, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

//
// Tabela DJA
//
aAdd( aSX2, { ;
	'DJA'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJA'+cEmpr																, ; //X2_ARQUIVO
	'Controle de Liberação Seguro'											, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJA_FILIAL+DJA_FILORI+DJA_VIAGEM+DJA_ALIAS+DJA_CHAVE+DJA_ITEM'			, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return (aSX2)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SX3 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SX3()
Local aSX3      := {}
Local cOrdem	  := ""
Local cOrdemOld := ""

//--- DT4_STATUS
dbSelectArea('SX3')
dbSetOrder(2)
If MsSeek("DT4_STATUS") .And. !('Pertence("123459")'$Upper(SX3->X3_VALID))
	RecLock('SX3', .F.)
	Replace X3_VALID   With 'Pertence("123459")'
	Replace X3_CBOX    With '1=Pendente;2=Bloqueada;3=Aprovada;4=Encerrada;5=Divergência De Produtos/RRE;9=Cancelada'
	MsUnlock()
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("DA3"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DA3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

//
// Tabela DA3
//
aAdd( aSX3, { ;
	'DA3'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA3_LIBSEG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lib.Seguro'															, ; //X3_TITULO
	'Lib.Seguro'															, ; //X3_TITSPA
	'Insur Rel'																, ; //X3_TITENG
	'No.Liberacao Seguro'													, ; //X3_DESCRIC
	'Nº Liberacion seguro'													, ; //X3_DESCSPA
	'Insurance Release Number'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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

cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem     := cOrdemOld		//Guarda a Ultima ordem
	
aAdd( aSX3, { ;
	'DA3'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA3_DTIVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Ini.Seg'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data Inicio Nro.Lib.Seg'											, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Ctod("")'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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

cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem     := cOrdemOld		//Guarda a Ultima ordem

aAdd( aSX3, { ;
	'DA3'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA3_DTFVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Fim Seg'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data Fim Nro.Lib.Seg.'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Ctod("")'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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

SX3->(DbSetOrder(1))
SX3->(MsSeek("DA4"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DA4"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

//
// Tabela DA4
//       

aAdd( aSX3, { ;
	'DA4'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA4_DTIVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Ini.Seg'														, ; //X3_TITULO
	'Fch Ini. Seg'														, ; //X3_TITSPA
	'Ins St Dt'															, ; //X3_TITENG
	'Data Inicio Nro.Lib.Seg'											, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Oms040Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Ctod("")'																, ; //X3_RELACAO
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
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem     := cOrdemOld		//Guarda a Ultima ordem

aAdd( aSX3, { ;
	'DA4'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA4_DTFVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Fim Seg'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data Fim Nro.Lib.Seg.'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Oms040Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Ctod("")'																, ; //X3_RELACAO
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
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("DUO"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUO"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

//
// Tabela DUO
//
aAdd( aSX3, { ;
	'DUO'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DUO_RRE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sep.RRE'																, ; //X3_TITULO
	'Sep.RRE'																, ; //X3_TITSPA
	'Sep RRE'																, ; //X3_TITENG
	'Separa RRE'															, ; //X3_DESCRIC
	'Separa RRE'															, ; //X3_DESCSPA
	'Separates RRE'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("01")'														, ; //X3_VALID       --- Incluir 2- Separa Documentos
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não Utiliza;1=Bloqueia Lote'										, ; //X3_CBOX   ---- Incluir 2- Separa Documentos
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


//
// Tabela DJ0
//
aAdd( aSX3, { ;
	'DJ0'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ0_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ0'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ0_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Caracter'															, ; //X3_TITULO
	'Cod.Caracter'															, ; //X3_TITSPA
	'Charac Cod'															, ; //X3_TITENG
	'Codigo Caracteristica'													, ; //X3_DESCRIC
	'Codigo caracteristica'													, ; //X3_DESCSPA
	'Characteristic Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DJ0")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'DJ0'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ0_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição da Caracteristi'												, ; //X3_DESCRIC
	'Descripcion Caracteristic'												, ; //X3_DESCSPA
	'Characteristic Descriptio'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(149) + Chr(128)														, ; //X3_RESERV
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
	'DJ0'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ0_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Tipo da Caracteristica'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Characteristic Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	'1=Veiculos;2=Motoristas'												, ; //X3_CBOX
	'1=Vehiculos;2=Conductores'												, ; //X3_CBOXSPA
	'1=Vehicles;2=Drivers'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ0'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ0_CODDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Docto.'															, ; //X3_TITULO
	'Cod. Docto.'															, ; //X3_TITSPA
	'Doc Code'																, ; //X3_TITENG
	'Codigo do Documento'													, ; //X3_DESCRIC
	'Codigo del documento'													, ; //X3_DESCSPA
	'Document Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"ExistCpo('DD0',M->DJ0_CODDOC)"											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DD0'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'M->DJ0_TIPO="2"'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ0'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJ0_DESDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Docto.'															, ; //X3_TITULO
	'Desc. Docto.'															, ; //X3_TITSPA
	'Doc Descr'																, ; //X3_TITENG
	'Descricao do Documento'												, ; //X3_DESCRIC
	'Descripcion Documento'													, ; //X3_DESCSPA
	'Document Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	"If(!Inclui,Posicione('DD0',1,xFilial('DD0')+DJ0->DJ0_CODDOC,'DD0_DESDOC'),'')", ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("DD0",1,xFilial("DD0")+DJ0->DJ0_CODDOC,"DD0_DESDOC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//
// Tabela DJ2
//
aAdd( aSX3, { ;
	'DJ2'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ2_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ2_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ2'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ2_CODMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA4_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Motorista'															, ; //X3_TITULO
	'Cd.Conductor'															, ; //X3_TITSPA
	'Drivr Code'															, ; //X3_TITENG
	'Codigo do Motorista'													, ; //X3_DESCRIC
	'Codigo del conductor'													, ; //X3_DESCSPA
	'Drivers code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. (ExistCpo("DA4"))'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ2_CODCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Caracter'															, ; //X3_TITULO
	'Cod.Caracter'															, ; //X3_TITSPA
	'Charac Code'															, ; //X3_TITENG
	'Codigo da Caracteristica'												, ; //X3_DESCRIC
	'Codigo de la Caracterist'												, ; //X3_DESCSPA
	'Characteristic Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DJ0",M->DJ2_CODCAR,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DJ0M'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ2'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ2_DESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Caracte'															, ; //X3_TITULO
	'Desc.Caracte'															, ; //X3_TITSPA
	'Charac Desc'															, ; //X3_TITENG
	'Descrição da Caracteristi'												, ; //X3_DESCRIC
	'Descripcion Caracterist'												, ; //X3_DESCSPA
	'Characteristic Descriptio'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DJ0",1,xFilial("DJ0")+DJ2->DJ2_CODCAR,"DJ0_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//
// Tabela DJ3
//
aAdd( aSX3, { ;
	'DJ3'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ3_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ3'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ3_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Codigo Check List'														, ; //X3_DESCRIC
	'Codigo Check List'														, ; //X3_DESCSPA
	'Checklist Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DJ3")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'DJ3'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ3_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Item'																, ; //X3_TITULO
	'Desc.Item'																, ; //X3_TITSPA
	'Item Desc'																, ; //X3_TITENG
	'Descrição do Item'														, ; //X3_DESCRIC
	'Descripcion del item'													, ; //X3_DESCSPA
	'Item Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(149) + Chr(128)														, ; //X3_RESERV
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

//
// Tabela DJ4
//
aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ4_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1] 												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ4_CODRRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo RRE'															, ; //X3_TITULO
	'Codigo RRE'															, ; //X3_TITSPA
	'RRE Code'																, ; //X3_TITENG
	'Codigo da RRE'															, ; //X3_DESCRIC
	'Codigo de la RRE'														, ; //X3_DESCSPA
	'RRE Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DJ4") .And. FreeForUse("DJ4",M->DJ4_CODRRE)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSx8Num("DJ4","DJ4_CODRRE")'											, ; //X3_RELACAO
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ4_CODCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Cliente'															, ; //X3_TITULO
	'Cod.Cliente'															, ; //X3_TITSPA
	'Cust Code'																, ; //X3_TITENG
	'Codigo do Cliente'														, ; //X3_DESCRIC
	'Codigo del cliente'													, ; //X3_DESCSPA
	'Customer Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSA035Vld()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																	, ; //X3_F3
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ4_LOJCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Cliente'															, ; //X3_TITULO
	'Tienda Clien'															, ; //X3_TITSPA
	'Cust Store'															, ; //X3_TITENG
	'Loja do Cliente'														, ; //X3_DESCRIC
	'Tienda del cliente'													, ; //X3_DESCSPA
	'Customer Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSA035Vld()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ4_NOMCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome do Cliente'														, ; //X3_DESCRIC
	'Nombre del cliente'													, ; //X3_DESCSPA
	'Customer Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,"",Posicione("SA1",1,xFilial("SA1")+DJ4->DJ4_CODCLI+DJ4->DJ4_LOJCLI,"A1_NOME"))', ; //X3_RELACAO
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
	'Posicione("SA1",1,xFilial("SA1")+DJ4->DJ4_CODCLI+DJ4->DJ4_LOJCLI,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJ4_ABRANG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Abrangencia'															, ; //X3_TITULO
	'Amplitud'																, ; //X3_TITSPA
	'Scope'																	, ; //X3_TITENG
	'Abrangencia'															, ; //X3_DESCRIC
	'Amplitud'																, ; //X3_DESCSPA
	'Scope'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('12')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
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
	'1=Cliente/Loja;2=Cliente'												, ; //X3_CBOX
	'1=Cliente/Tienda;2=Cliente'											, ; //X3_CBOXSPA
	'1=Customer/Store;2=Customer'											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJ4_RSPRAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Res.Rastream'															, ; //X3_TITULO
	'Res.Rastreo'															, ; //X3_TITSPA
	'Trace Resp'															, ; //X3_TITENG
	'Responsavel Rastreamento'												, ; //X3_DESCRIC
	'Responsable rastreo'													, ; //X3_DESCSPA
	'Track Responsible'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Cliente;2=Transportador'												, ; //X3_CBOX
	'1=Cliente;2=Transportista'												, ; //X3_CBOXSPA
	'1=Customer;2=Carrier'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DJ4_TIPFRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Frota'																, ; //X3_TITULO
	'Tp.Flota'																, ; //X3_TITSPA
	'Freight Tp'															, ; //X3_TITENG
	'Tipo Frota Homolog.'													, ; //X3_DESCRIC
	'Tipo flota Homolog.'													, ; //X3_DESCSPA
	'Homolog Fleet Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234") .And. Tmsa035Vld()'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"4"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Propria;2=Terceiro;3=Agregado;4=Todos'							, ; //X3_CBOX
	'1=Propia;2=Tercero;3=Agregado;4=Todos'							, ; //X3_CBOXSPA
	'1=Own;2=Third Party;3=Aggregated;4=All'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'TmsRetCbx("DJ4_TIPFRO",DJ4->DJ4_TIPFRO)'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DJ4_TIPMOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Motorista'															, ; //X3_TITULO
	'Tp.Conductor'															, ; //X3_TITSPA
	'Driver Tp'																, ; //X3_TITENG
	'Tipo Motoristas Homolog.'												, ; //X3_DESCRIC
	'Tipo conductores Homolog.'												, ; //X3_DESCSPA
	'Homolog Drivers Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234") .And. Tmsa035Vld()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"4"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Propria;2=Terceiro;3=Agregado;4=Todos'							, ; //X3_CBOX
	'1=Propia,2=Tercero;3=Agregado;4=Todos'							, ; //X3_CBOXSPA
	'1=Owna;2=Third Party;3=Aggregated;4=All'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'TmsRetCbx("DJ4_TIPMOT",DJ4->DJ4_TIPMOT)'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DJ4_LME'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Lim.Max.Emb.'															, ; //X3_TITULO
	'Lim.Max.Emb.'															, ; //X3_TITSPA
	'Ship Max Lim'															, ; //X3_TITENG
	'Limite Maximo Embarque'												, ; //X3_DESCRIC
	'Limite maximo embarque'												, ; //X3_DESCSPA
	'Shipment Maximum Limit'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'												, ; //X3_PICTURE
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'S'																		, ; //X3_OBRIGAT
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
	'DJ4'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DJ4_LIV'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lim.Id.Veic.'															, ; //X3_TITULO
	'Lim.Ed.Vehi.'															, ; //X3_TITSPA
	'Veh Id Lim'															, ; //X3_TITENG
	'Limite Idade Veiculo'													, ; //X3_DESCRIC
	'Limite edad vehiculo'													, ; //X3_DESCSPA
	'Vehicle Age Limit'														, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DJ4_DATINI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Inicio'															, ; //X3_TITULO
	'Fch Inicial'															, ; //X3_TITSPA
	'St Dt'																	, ; //X3_TITENG
	'Data Inicio de Vigencia'												, ; //X3_DESCRIC
	'Fecha inicial de vigencia'												, ; //X3_DESCSPA
	'Validity Start Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'NaoVazio() .And. TMSA035Vld()'											, ; //X3_VALID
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DJ4_DATFIM'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Fim'																, ; //X3_TITULO
	'Fecha final'															, ; //X3_TITSPA
	'End Dt'																, ; //X3_TITENG
	'Data Fim de Vigencia'													, ; //X3_DESCRIC
	'Fecha final de vigencia'												, ; //X3_DESCSPA
	'Validity End Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. TMSA035Vld()'											, ; //X3_VALID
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DJ4_RREVGE'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Abrang.Viagem'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	
aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DJ4_RRECOL'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sol.Coleta'															, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Abrang.Sol.Coleta'													, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	
aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'16'																, ; //X3_ORDEM
	'DJ4_RRECOT'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cotacao'															, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Abrang.Cotacao'													, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	
aAdd( aSX3, { ;
	'DJ4'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DJ4_RRECAL'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cal.Frete'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Abrang.Calc.Frete'													, ; //X3_DESCRIC
	''																	, ; //X3_DESCSPA
	''																	, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


//
// Tabela DJ5
//
aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ5_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ5_CODRRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo RRE'															, ; //X3_TITULO
	'Codigo RRE'															, ; //X3_TITSPA
	'RRE Cpde'																, ; //X3_TITENG
	'Codigo da RRE'															, ; //X3_DESCRIC
	'Codigo de la RRE'														, ; //X3_DESCSPA
	'RRE Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ5_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item da RRE'															, ; //X3_DESCRIC
	'Item de la RRE'														, ; //X3_DESCSPA
	'RRE Item'																, ; //X3_DESCENG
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ5_CODGRP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo Prod.'															, ; //X3_TITULO
	'Grupo Prod.'															, ; //X3_TITSPA
	'Prod Grp'																, ; //X3_TITENG
	'Grupo de Produtos'														, ; //X3_DESCRIC
	'Grupo de productos'													, ; //X3_DESCSPA
	'Products Group'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SBM")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SBM'																	, ; //X3_F3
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
	'Empty(FwFldGet("DJ5_CODPRO"))'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ5_DESGRP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Grp.Prd'															, ; //X3_TITULO
	'Desc.Grp.Prd'															, ; //X3_TITSPA
	'Prod Grp Des'															, ; //X3_TITENG
	'Descrição Grp. Produtos'												, ; //X3_DESCRIC
	'Descripcion Grp. Producto'												, ; //X3_DESCSPA
	'Products Group Descriptio'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(Inclui,"",Posicione("SBM",1,xFilial("SBM")+DJ5->DJ5_CODGRP,"BM_DESC"))', ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJ5_CODPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("B1_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Produto'															, ; //X3_TITULO
	'Cod.Producto'															, ; //X3_TITSPA
	'Prod Code'																, ; //X3_TITENG
	'Codigo do Produto'														, ; //X3_DESCRIC
	'Codigo del producto'													, ; //X3_DESCSPA
	'Product Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SB1")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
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
	'Empty(FwFldGet("DJ5_CODGRP"))'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJ5_DESPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Produto'															, ; //X3_TITULO
	'Desc.Product'															, ; //X3_TITSPA
	'Prod Desc'																, ; //X3_TITENG
	'Descrição do Produto'													, ; //X3_DESCRIC
	'Descripcion del producto'												, ; //X3_DESCSPA
	'Products Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'Iif(Inclui,"",Posicione("SB1",1,xFilial("SB1")+DJ5->DJ5_CODPRO,"B1_DESC"))', ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DJ5_LIV'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lim.Id.Vei.'															, ; //X3_TITULO
	'Lim.Ed.Vehi.'															, ; //X3_TITSPA
	'Veh Id Lim'															, ; //X3_TITENG
	'Limite Idade do Veiculo'												, ; //X3_DESCRIC
	'Limite edad del vehiculo'												, ; //X3_DESCSPA
	'Vehicle Age Limit'														, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DJ5_VALMER'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Valor Mercad'														, ; //X3_TITULO
	'Valor Mercad'														, ; //X3_TITSPA
	'Goods Value'															, ; //X3_TITENG
	'A partir do Valor Mercad.'											, ; //X3_DESCRIC
	'A Valor mercaderia'													, ; //X3_DESCSPA
	'To Goods Value'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'												, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DJ5_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Vehicul'															, ; //X3_TITSPA
	'Vehicle Tp'															, ; //X3_TITENG
	'Tipo do Veiculo'														, ; //X3_DESCRIC
	'Tipo del vehiculo'														, ; //X3_DESCSPA
	'Vehicle Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT",M->DJ5_TIPVEI,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DJ5_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tipo'																, ; //X3_TITULO
	'Desc.Tipo'																, ; //X3_TITSPA
	'Tp Desc'																, ; //X3_TITENG
	'Descrição Tipo Veiculo'												, ; //X3_DESCRIC
	'Descripcion tipo vehiculo'												, ; //X3_DESCSPA
	'Vehicle Type Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,' + DUPLAS  + '' + DUPLAS  + ',Posicione(' + DUPLAS  + 'DUT' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'DUT' + DUPLAS  + ')+DJ5->DJ5_TIPVEI,' + SIMPLES + 'DUT_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ5'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DJ5_PESO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso'																	, ; //X3_TITULO
	'Peso'																	, ; //X3_TITSPA
	'Weight'																, ; //X3_TITENG
	'Peso'																	, ; //X3_DESCRIC
	'Peso'																	, ; //X3_DESCSPA
	'Weight'																, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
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
	'DJ5'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DJ5_PESOM3'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Cubado'															, ; //X3_TITULO
	'Peso Cubicad'															, ; //X3_TITSPA
	'Cubed Weight'															, ; //X3_TITENG
	'Peso Cubado'															, ; //X3_DESCRIC
	'Peso cubicado'															, ; //X3_DESCSPA
	'Cubed Weight'															, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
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
	'DJ5'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DJ5_BLQVLR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Bloqueio'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Gera Bloqueio?'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'S'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


//
// Tabela DJ6
//
aAdd( aSX3, { ;
	'DJ6'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ6_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(148) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ6'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ6_CODRRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo RRE'															, ; //X3_TITULO
	'Codigo RRE'															, ; //X3_TITSPA
	'RRE Code'																, ; //X3_TITENG
	'Codigo da RRE'															, ; //X3_DESCRIC
	'Codigo de la RRE'														, ; //X3_DESCSPA
	'RRE Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ6'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ6_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item RRE'																, ; //X3_TITULO
	'Item RRE'																, ; //X3_TITSPA
	'RRE Item'																, ; //X3_TITENG
	'Item da RRE'															, ; //X3_DESCRIC
	'Item de la RRE'														, ; //X3_DESCSPA
	'RRE Item'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ6'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ6_CODCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Caract.'															, ; //X3_TITULO
	'Cod.Caract.'															, ; //X3_TITSPA
	'Charac Code'															, ; //X3_TITENG
	'Codigo da Caracteristica'												, ; //X3_DESCRIC
	'Codigo de la Caracterist'												, ; //X3_DESCSPA
	'Characteristic Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DJ0",M->DJ6_CODCAR,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DJ0'																	, ; //X3_F3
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ6'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ6_DESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Caract.'															, ; //X3_TITULO
	'Desc.Caract.'															, ; //X3_TITSPA
	'Charac Desc'															, ; //X3_TITENG
	'Descrição Caracteristica'												, ; //X3_DESCRIC
	'Descripcion Caracteristic'												, ; //X3_DESCSPA
	'Characteristic Descr'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,' + DUPLAS  + '' + DUPLAS  + ',Posicione(' + DUPLAS  + 'DJ0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'DJ0' + DUPLAS  + ')+DJ6->DJ6_CODCAR,' + SIMPLES + 'DJ0_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


//
// Tabela DJ7
//
aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ7_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'@!'																	, ; //X3_TITULO
	'@!'																	, ; //X3_TITSPA
	'@!'																	, ; //X3_TITENG
	'Filial'																, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ7_CODRRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo RRE'															, ; //X3_TITULO
	'Codigo RRE'															, ; //X3_TITSPA
	'RRE Code'																, ; //X3_TITENG
	'Codigo da RRE'															, ; //X3_DESCRIC
	'Codigo de la RRE'														, ; //X3_DESCSPA
	'RRE Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ7_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item da RRE'															, ; //X3_DESCRIC
	'Item de la RRE'														, ; //X3_DESCSPA
	'RRE Item'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ7_IDCHK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id.CheckList'															, ; //X3_TITULO
	'Id.CheckList'															, ; //X3_TITSPA
	'Checklist Id'															, ; //X3_TITENG
	'Identificador Check List'												, ; //X3_DESCRIC
	'Identificador Check List'												, ; //X3_DESCSPA
	'Checklist Identifier'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DJ3",M->DJ7_IDCHK,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DJ3'																	, ; //X3_F3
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ7_DESCHK'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Chk.Lst'															, ; //X3_TITULO
	'Desc.Chk.Lst'															, ; //X3_TITSPA
	'Desc.Chk.Lst'															, ; //X3_TITENG
	'Descrição Id. Check List'												, ; //X3_DESCRIC
	'Descripcion Id. Check List'												, ; //X3_DESCSPA
	'Checklist Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,' + DUPLAS  + '' + DUPLAS  + ',Posicione(' + DUPLAS  + 'DJ3' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'DJ3' + DUPLAS  + ')+DJ7->DJ7_IDCHK,' + SIMPLES + 'DJ3_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ7'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJ7_OBRIGA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obrigatorio'															, ; //X3_TITULO
	'Obligatorio'															, ; //X3_TITSPA
	'Mandatory'																, ; //X3_TITENG
	'Obrigatorio'															, ; //X3_DESCRIC
	'Obligatorio'															, ; //X3_DESCSPA
	'Mandatory'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX    
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//
// Tabela DJ8
//
aAdd( aSX3, { ;
	'DJ8'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ8_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ8'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ8_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ8'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ8_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'															, ; //X3_TITSPA
	'Veh Code'																, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	'Codigo del vehiculo'													, ; //X3_DESCSPA
	'Vehicle Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. (ExistCpo('DA3'))"										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ8'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ8_CODCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Caracter'															, ; //X3_TITULO
	'Cod.Caracter'															, ; //X3_TITSPA
	'Charac Code'															, ; //X3_TITENG
	'Codigo da Caracteristica'												, ; //X3_DESCRIC
	'Codigo de la Caracterist'												, ; //X3_DESCSPA
	'Characteristic Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DJ0",M->DJ8_CODCAR,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DJ0V'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ8'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ8_DESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Caracte'															, ; //X3_TITULO
	'Desc.Caracte'															, ; //X3_TITSPA
	'Charac Desc'															, ; //X3_TITENG
	'Descr. da Caracteristica'												, ; //X3_DESCRIC
	'Descr. de la Caracterist'												, ; //X3_DESCSPA
	'Characteristic Descr'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DJ0",1,xFilial("DJ0")+DJ8->DJ8_CODCAR,"DJ0_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("DJ0",1,xFilial("DJ0")+FwFldGet("DJ8_CODCAR"),"DJ0_DESCRI")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


//
// Tabela DJ9
//
aAdd( aSX3, { ;
	'DJ9'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJ9_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ9'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJ9_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc Origen'															, ; //X3_TITSPA
	'Source Branc'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de origen'													, ; //X3_DESCSPA
	'Source Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ9'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJ9_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_VIAGEM")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Número del viaje'														, ; //X3_DESCSPA
	'Trip Number'															, ; //X3_DESCENG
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
	'DJ9'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJ9_IDCHK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id.CheckList'															, ; //X3_TITULO
	'Id.CheckList'															, ; //X3_TITSPA
	'Id.CheckList'															, ; //X3_TITENG
	'Identificador Check List'												, ; //X3_DESCRIC
	'Identificador Check List'												, ; //X3_DESCSPA
	'Checklist Identifier'													, ; //X3_DESCENG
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
	'DJ9'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJ9_DESCHK'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Chk.Lst'															, ; //X3_TITULO
	'Desc.Chk.Lst'															, ; //X3_TITSPA
	'Checkl Desc'															, ; //X3_TITENG
	'Descricao Id. Check List'												, ; //X3_DESCRIC
	'Descrip. Id. de Chek List'												, ; //X3_DESCSPA
	'Checklist Id Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,' + DUPLAS  + '' + DUPLAS  + ',Posicione(' + DUPLAS  + 'DJ3' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'DJ3' + DUPLAS  + ')+DJ9->DJ9_IDCHK,' + SIMPLES + 'DJ3_DESCRI ' + SIMPLES + '))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ9'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJ9_IDMARK'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Marca'																	, ; //X3_TITULO
	'Marca'																	, ; //X3_TITSPA
	'Markup'																, ; //X3_TITENG
	'Marcador'																, ; //X3_DESCRIC
	'Marcador'																, ; //X3_DESCSPA
	'Markup'																, ; //X3_DESCENG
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
	'DJ9'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJ9_DATCHK'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data'																	, ; //X3_TITULO
	'Fecha'																	, ; //X3_TITSPA
	'Date'																	, ; //X3_TITENG
	'Data Marcação Chek List'												, ; //X3_DESCRIC
	'Fch registro de Chek List'												, ; //X3_DESCSPA
	'Checklist Markup Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'CToD("")'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'DJ9'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DJ9_HORCHK'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora'																	, ; //X3_TITULO
	'Hora'																	, ; //X3_TITSPA
	'Time'																	, ; //X3_TITENG
	'Hora Marcação Chek List'												, ; //X3_DESCRIC
	'Hora marcada Chek List'												, ; //X3_DESCSPA
	'Checklist Markup Time'													, ; //X3_DESCENG
	'@R99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJ9'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DJ9_CODUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Usuario'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo do Usuario'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'DJ9'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DJ9_NOMUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Nome do Usuario'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'AllTrim(UsrFullName(DJ9->DJ9_CODUSR))'									, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'DJ9'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DJ9_OBRIGA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obrigatorio'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Obrigatorio Check List'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

//
// Tabela DJA
//
aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJA_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJA_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc.Origen'															, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de Origen'													, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJA_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_VIAGEM")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Numero de Viagem'														, ; //X3_DESCRIC
	'Número de Viaje'														, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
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
	'DJA'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJA_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Ítem'																	, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	'Ítem'																	, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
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
	'DJA'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJA_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Alias Da Chave De Busca'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJA_CHAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Chave Indexacao'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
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
	'DJA'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJA_DESCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Descrição Chave'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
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
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DJA_LIBSEG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lib.Seguro'															, ; //X3_TITULO
	'Aut.Seguro'															, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'No.Liberacao Seguro'													, ; //X3_DESCRIC
	'No.Autorización Seguro'												, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA240VLD()'														, ; //X3_VALID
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
	'DJA'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DJA_DTIVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Ini.Seg'															, ; //X3_TITULO
	'Fch Ini  Seg'															, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data Inicio Nro.Lib.Seg'												, ; //X3_DESCRIC
	'Fecha Inicio Nro.Aut.Seg'												, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA240VLD()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'CtoD("")'																, ; //X3_RELACAO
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
	'TMSA240Whe("M->DJA_DTIVSG")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJA'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DJA_DTFVSG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Fim Seg'															, ; //X3_TITULO
	'Fch Fin Seg'															, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data Fim Nro.Lib.Seg.'													, ; //X3_DESCRIC
	'Fecha Fin Nro.Aut.Seg.'												, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA240VLD()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'CtoD("")'																, ; //X3_RELACAO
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
	'TMSA240Whe("M->DJA_DTFVSG")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


Return (aSX3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SIX º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS182SIX   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SIX()
Local aSIX      := {}

//
// Tabela DJ0
//
aAdd( aSIX, { ;
	'DJ0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ0_FILIAL+DJ0_CODIGO'												, ; //CHAVE
	'Cod.Caracter'														, ; //DESCRICAO
	'Cod.Caracter'														, ; //DESCSPA
	'Charac Cod'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ0'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ0_FILIAL+DJ0_DESCRI+DJ0_CODIGO'									, ; //CHAVE
	'Descrição + Cod.Caracter'											, ; //DESCRICAO
	'Descripcion + Cod.Caracter'										, ; //DESCSPA
	'Description + Charac Cod'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ2
//
aAdd( aSIX, { ;
	'DJ2'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ2_FILIAL+DJ2_CODMOT+DJ2_CODCAR'									, ; //CHAVE
	'Cd.Motorista + Cod.Caracter'										, ; //DESCRICAO
	'Cd.Conductor + Cod.Caracter'										, ; //DESCSPA
	'Drivr Code + Charac Code'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ2'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ2_FILIAL+DJ2_CODCAR+DJ2_CODMOT'									, ; //CHAVE
	'Cod.Caracter + Cd.Motorista'										, ; //DESCRICAO
	'Cod.Caracter + Cd.Conductor'										, ; //DESCSPA
	'Charac Code + Drivr Code'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ3
//
aAdd( aSIX, { ;
	'DJ3'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ3_FILIAL+DJ3_CODIGO'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ3'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ3_FILIAL+DJ3_DESCRI+DJ3_CODIGO'										, ; //CHAVE
	'Desc.Item + Codigo'													, ; //DESCRICAO
	'Desc.Item + Codigo'													, ; //DESCSPA
	'Item Desc + Code'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ4
//
aAdd( aSIX, { ;
	'DJ4'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ4_FILIAL+DJ4_CODRRE'													, ; //CHAVE
	'Codigo RRE'															, ; //DESCRICAO
	'Codigo RRE'															, ; //DESCSPA
	'RRE Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ4'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ4_FILIAL+DJ4_CODCLI+DJ4_LOJCLI+DJ4_CODRRE'							, ; //CHAVE
	'Cod.Cliente + Loja Cliente + Codigo RRE'								, ; //DESCRICAO
	'Cod.Cliente + Tienda Clien + Codigo RRE'								, ; //DESCSPA
	'Cust Code + Cust Store + RRE Code'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ5
//
aAdd( aSIX, { ;
	'DJ5'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ5_FILIAL+DJ5_CODRRE+DJ5_ITEM'										, ; //CHAVE
	'Codigo RRE + Item'														, ; //DESCRICAO
	'Codigo RRE + Item'														, ; //DESCSPA
	'RRE Cpde + Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ5'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ5_FILIAL+DJ5_CODRRE+DJ5_CODGRP+DJ5_ITEM'								, ; //CHAVE
	'Codigo RRE + Grupo Prod. + Item'										, ; //DESCRICAO
	'Codigo RRE + Grupo Prod. + Item'										, ; //DESCSPA
	'RRE Cpde + Prod Grp + Item'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ5'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'DJ5_FILIAL+DJ5_CODRRE+DJ5_CODPRO+DJ5_ITEM'								, ; //CHAVE
	'Codigo RRE + Cod.Produto + Item'										, ; //DESCRICAO
	'Codigo RRE + Cod.Producto + Item'										, ; //DESCSPA
	'RRE Cpde + Prod Code + Item'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ6
//
aAdd( aSIX, { ;
	'DJ6'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ6_FILIAL+DJ6_CODRRE+DJ6_ITEM+DJ6_CODCAR'								, ; //CHAVE
	'Codigo RRE + Item RRE + Cod.Caract.'									, ; //DESCRICAO
	'Codigo RRE + Item RRE + Cod.Caract.'									, ; //DESCSPA
	'RRE Code + RRE Item + Charac Code'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ7
//
aAdd( aSIX, { ;
	'DJ7'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ7_FILIAL+DJ7_CODRRE+DJ7_ITEM+DJ7_IDCHK'								, ; //CHAVE
	'Codigo RRE + Item + Id.CheckList'										, ; //DESCRICAO
	'Codigo RRE + Item + Id.CheckList'										, ; //DESCSPA
	'RRE Code + Item + Checklist Id'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJ8
//
aAdd( aSIX, { ;
	'DJ8'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ8_FILIAL+DJ8_CODVEI+DJ8_CODCAR'										, ; //CHAVE
	'Cod.Veiculo + Cod.Caracter'											, ; //DESCRICAO
	'Cod.Vehiculo + Cod.Caracter'											, ; //DESCSPA
	'Veh Code + Charac Code'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJ8'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJ8_FILIAL+DJ8_CODCAR+DJ8_CODVEI'								   		, ; //CHAVE
	'Cod.Caracter + Cod.Veiculo'											, ; //DESCRICAO
	'Cod.Caracter + Cod.Vehiculo'											, ; //DESCSPA
	'Charac Code + Veh Code'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
           
//
// Tabela DJ9
//
aAdd( aSIX, { ;
	'DJ9'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJ9_FILIAL+DJ9_FILORI+DJ9_VIAGEM+DJ9_IDCHK'							, ; //CHAVE
	'Fil.Origem + Viagem + Id.CheckList'									, ; //DESCRICAO
	'Suc.Origen + Viaje + Trip + Id.CheckList'								, ; //DESCSPA
	'Orig.Branch + Numero del Viaje + Id.CheckList'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DJA
//
aAdd( aSIX, { ;
	'DJA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJA_FILIAL+DJA_FILORI+DJA_VIAGEM+DJA_ALIAS+DJA_CHAVE+DJA_ITEM'			, ; //CHAVE
	'Fil.Origem + Viagem + Alias + Chave + Item'							, ; //DESCRICAO
	'Suc.Origen + Viaje +  +  + Ítem'										, ; //DESCSPA
	'+  +  +  +'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJA_FILIAL+DJA_ALIAS+DJA_LIBSEG'										, ; //CHAVE
	'Alias + Lib.Seguro'													, ; //DESCRICAO
	'+ Aut.Seguro'															, ; //DESCSPA
	'+'																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

Return (aSIX)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SX7 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS182SX7   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SX7()
Local aSX7      := {}

//
// Campo DJ0_CODDOC
//
aAdd( aSX7, { ;
	'DJ0_CODDOC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DD0->DD0_DESDOC'														, ; //X7_REGRA
	'DJ0_DESDOC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DD0'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"XFILIAL('DD0')+M->DJ0_CODDOC"											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ2_CODCAR
//
aAdd( aSX7, { ;
	'DJ2_CODCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DJ0",1,xFilial("DJ0")+FwFldGet("DJ2_CODCAR"),"DJ0_DESCRI")'		, ; //X7_REGRA
	'DJ2_DESCAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ4_CODCLI
//
aAdd( aSX7, { ;
	'DJ4_CODCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DJ4_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DJ4_CODCLI+M->DJ4_LOJCLI'							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DJ4_CODCLI)'													} ) //X7_CONDIC

//
// Campo DJ4_LOJCLI
//
aAdd( aSX7, { ;
	'DJ4_LOJCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DJ4_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DJ4_CODCLI+M->DJ4_LOJCLI'							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ5_CODGRP
//
aAdd( aSX7, { ;
	'DJ5_CODGRP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SBM",1,xFilial("SBM")+FwFldGet("DJ5_CODGRP"),"BM_DESC")'	, ; //X7_REGRA
	'DJ5_DESGRP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ5_CODPRO
//
aAdd( aSX7, { ;
	'DJ5_CODPRO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1",1,xFilial("SB1")+FwFldGet("DJ5_CODPRO"),"B1_DESC")'	, ; //X7_REGRA
	'DJ5_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ5_TIPVEI
//
aAdd( aSX7, { ;
	'DJ5_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DUT",1,xFilial("DUT")+FwFldGet("DJ5_TIPVEI"),"DUT_DESCRI")'		, ; //X7_REGRA
	'DJ5_DESTIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ6_CODCAR
//
aAdd( aSX7, { ;
	'DJ6_CODCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DJ0",1,xFilial("DJ0")+FwFldGet("DJ6_CODCAR"), "DJ0_DESCRI")'	, ; //X7_REGRA
	'DJ6_DESCAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ7_IDCHK
//
aAdd( aSX7, { ;
	'DJ7_IDCHK'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DJ3",1,xFilial("DJ3")+FwFldGet("DJ7_IDCHK"), "DJ3_DESCRI")'		, ; //X7_REGRA
	'DJ7_DESCHK'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DJ8_CODCAR
//
aAdd( aSX7, { ;
	'DJ8_CODCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DJ0",1,xFilial("DJ0")+FwFldGet("DJ8_CODCAR"),"DJ0_DESCRI")', ; //X7_REGRA
	'DJ8_DESCAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

Return (aSx7)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SXB º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SXB()
Local aSXB      := {}

//
// Consulta DJ0
//
aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Caracteristicas'														, ; //XB_DESCRI
	'Caracteristicas'														, ; //XB_DESCSPA
	'Caracteristicas'														, ; //XB_DESCENG
	'DJ0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod.caracter'															, ; //XB_DESCRI
	'Cod.caracter'															, ; //XB_DESCSPA
	'Charac Cod'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod.Caracter'															, ; //XB_DESCRI
	'Cod.Caracter'															, ; //XB_DESCSPA
	'Charac Cod'															, ; //XB_DESCENG
	'DJ0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DJ0_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	'DJ0_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DJ0->DJ0_CODIGO'														} ) //XB_CONTEM

//
// Consulta DJ0M
//
aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Caract DA4-Motorista'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'DA4-Driver Charact'													, ; //XB_DESCENG
	'DJ0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DJ0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DJ0_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DJ0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0M'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"DJ0_TIPO=='2'"															} ) //XB_CONTEM

//
// Consulta DJ0V
//
aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Caract. DA3-Veiculos'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'DA3Driver Charact'														, ; //XB_DESCENG
	'DJ0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DJ0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DJ0_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cód. Doc. Exigidos'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Demanded Doc Code'														, ; //XB_DESCENG
	'DJ0_CODDOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DJ0_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DJ0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ0V'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"DJ0_TIPO=='1'"															} ) //XB_CONTEM

//
// Consulta DJ3
//
aAdd( aSXB, { ;
	'DJ3'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Check List'															, ; //XB_DESCRI
	'Check List'															, ; //XB_DESCSPA
	'Check List'															, ; //XB_DESCENG
	'DJ3'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ3'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DJ3_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc.Item'																, ; //XB_DESCRI
	'Desc.Item'																, ; //XB_DESCSPA
	'Item Desc'																, ; //XB_DESCENG
	'DJ3_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DJ3'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DJ3->DJ3_CODIGO'														} ) //XB_CONTEM

Return (aSXB)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SX5 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS182SX5   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SX5()
Local aSX5      := {}

//
// Tabela MB
//
                 
SX5->(dbSetOrder(1))
If SX5->(!MsSeek(xFilial('SX5')+'MBRR'))
	aAdd( aSX5, {'MB'															, ; //X5_TABELA
		'RR'																	, ; //X5_CHAVE
		'BLQ.REGRA DE RESTRICAO DE EMBARQUE'									, ; //X5_DESCRI
		'BLQ.REGRA DE RESTRICAO DE EMBARQUE'									, ; //X5_DESCSPA
		'BLQ.REGRA DE RESTRICAO DE EMBARQUE'									} ) //X5_DESCENG
EndIf
	
Return (aSX5)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182SX6 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS182SX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182SX6()
Local aSX6      := {}

SX6->(DbSetOrder(1))
If SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSRRE", Len( SX6->X6_VAR ) ) ) )
	RecLock("SX6")
	SX6->(dbDelete())
	MsUnlock()
EndIf
	
aAdd( aSX6, { ;
	Space( Len( SX6->X6_FIL ) )											, ; //X6_FIL
	'MV_TMSRRE'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Define a Abrangencia da Regra de Restrição de'	       		, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'Embarque (1=Calculo Frete;2=Cotação;3=Viagem;'					, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'4=Sol.Coleta;Em Branco=Nao Controla)'								, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

Return aClone( aSX6 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS182HLPº Autor ³ TOTVS Protheus     º Data ³  23/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS182HLP()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema ' )
PutHelp( "PDJ0_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe um Codigo para a Característica.')
aAdd( aHlpPor, 'Este Codigo será utilizado para vincular ')
aAdd( aHlpPor, ' às Características de um Motorista,')
aAdd( aHlpPor, 'Veiculo e a uma Regra de Restrição de')
aAdd( aHlpPor, 'Embarque (RRE).' )
PutHelp( "PDJ0_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Descrição da Característica.')
aAdd( aHlpPor, 'A descrição são definições detalhadas')
aAdd( aHlpPor, ' para dar particularidade a um Veiculo')
aAdd( aHlpPor, ' ou Motorista.')
PutHelp( "PDJ0_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Tipo da Característica.')
aAdd( aHlpPor, 'O Tipo é utilizado para identificar se')
aAdd( aHlpPor, 'a Característica se refere ao Veiculo ou')
aAdd( aHlpPor, ' Motorista, permitindo assim filtrar ao')
aAdd( aHlpPor, 'operador as possíveis características no')
aAdd( aHlpPor, ' momento de vincular o motorista ou veiculo')
aAdd( aHlpPor, 'à característica.')
PutHelp( "PDJ0_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo do Documento Exigido.')
aAdd( aHlpPor, 'Este Codigo se refere ao Controle de')
aAdd( aHlpPor, 'Entrega dos Documentos Exigidos do')
aAdd( aHlpPor, 'Motorista. Ao preencher este campo, o')
aAdd( aHlpPor, 'sistema irá validar a regra definida no')
aAdd( aHlpPor, 'Cadastro de Motoristas x Doctos Exigidos.')
PutHelp( "PDJ0_CODDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
                                                        
aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição do Documento Exigido.')
PutHelp( "PDJ0_DESDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Filial do Sistema.')
PutHelp( "PDJ2_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Item do Cadastro de Motorista x')
aAdd( aHlpPor, 'Caracteristicas. ')
PutHelp( "PDJ2_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo do Motorista.')
PutHelp( "PDJ2_CODMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Característica do Motorista.')
aAdd( aHlpPor, 'Esta Característica será utilizado para')
aAdd( aHlpPor, 'validar as Regras de Restrições de')
aAdd( aHlpPor, 'Embarque (RRE).')  
PutHelp( "PDJ2_CODCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Descrição da Característica')
PutHelp( "PDJ2_DESCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Filial do Sistema.')
PutHelp( "PDJ3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe um codigo para o item do')
aAdd( aHlpPor, 'Check-list. Este codigo será utilizado')
aAdd( aHlpPor, 'na configuração de uma Regra de')
aAdd( aHlpPor, 'Restrição de Embarque (RRE),')
aAdd( aHlpPor, 'gerando uma lista de verificações que')
aAdd( aHlpPor, 'serão apresentadas na inclusão de uma')
aAdd( aHlpPor, 'viagem.')
PutHelp( "PDJ3_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Descrição do Item do')
aAdd( aHlpPor, 'Chek List.')
PutHelp( "PDJ3_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Filial do Sistema.')
PutHelp( "PDJ4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe um Codigo para a Regra de')
aAdd( aHlpPor, 'Restrição de Embarque (RRE).')
PutHelp( "PDJ4_CODRRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo do Cliente que será')
aAdd( aHlpPor, 'definida as Regras de Restrições de')
aAdd( aHlpPor, 'Embarque (RRE).')
PutHelp( "PDJ4_CODCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Loja do Cliente.')
PutHelp( "PDJ4_LOJCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Nome do Cliente.')
PutHelp( "PDJ4_NOMCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Indica se na validação da Regra de')
aAdd( aHlpPor, 'Restrição de Embarque, serão')
aAdd( aHlpPor, 'considerados apenas o Cliente/Loja')
aAdd( aHlpPor, 'ou Todas as Lojas deste Cliente.')
PutHelp( "PDJ4_ABRANG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Responsável pelo Rastreamento')
aAdd( aHlpPor, 'da Carga.')
PutHelp( "PDJ4_RSPRAS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Indica o Tipo de Frotas Homologadas')
aAdd( aHlpPor, 'para Transporte no Cliente.')
PutHelp( "PDJ4_TIPFRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Indica o Tipo de Motoristas')
aAdd( aHlpPor, 'Homologados para Transporte no Cliente.')
PutHelp( "PDJ4_TIPMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Valor Limite de Mercadoria')
aAdd( aHlpPor, 'para embarque em uma viagem.')
aAdd( aHlpPor, 'Caso a soma dos produtos de todos os')
aAdd( aHlpPor, 'documentos da viagem do determinado')
aAdd( aHlpPor, 'Cliente ultrapassar este Valor, será')
aAdd( aHlpPor, 'gerado um Bloqueio de Viagem.')
PutHelp( "PDJ4_LME", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Define o Limite de Idade do Veiculo')
aAdd( aHlpPor, 'para Transporte.')
aAdd( aHlpPor, 'Caso o veiculo da viagem possua uma')
aAdd( aHlpPor, 'Idade superior a este limite, será')
aAdd( aHlpPor, 'gerado um Bloqueio de Viagem.')
PutHelp( "PDJ4_LIV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data de Inicio de Vigencia')
aAdd( aHlpPor, 'para a Regra de Restrição de Embarque.')
PutHelp( "PDJ4_DATINI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Fim de Vigência')
aAdd( aHlpPor, 'para a Regra de Restrição de Embarque.')
PutHelp( "PDJ4_DATFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Abrangencia da RRE ')
aAdd( aHlpPor, 'para a Viagem.')
PutHelp( "PDJ4_RREVGE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Abrangencia da RRE ')
aAdd( aHlpPor, 'para a Cotação de Frete.')
PutHelp( "PDJ4_RRECOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Abrangencia da RRE ')
aAdd( aHlpPor, 'para o Cálculo do Frete.')
PutHelp( "PDJ4_RRECAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Abrangencia da RRE ')
aAdd( aHlpPor, 'para a Solicitação de Coleta.')
PutHelp( "PDJ4_RRESOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Filial do Sistema.')
PutHelp( "PDJ5_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo da Regra de Restrição')
aAdd( aHlpPor, '(RRE).')
PutHelp( "PDJ5_CODRRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Codigo do Item da RRE.')
aAdd( aHlpPor, '(Numero Sequencial)')
PutHelp( "PDJ5_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Grupo de Produtos.')
aAdd( aHlpPor, 'Vale ressaltar que o item da RRE')
aAdd( aHlpPor, 'pode ser por Grupo de Produtos ou')
aAdd( aHlpPor, 'Produtos. ')
PutHelp( "PDJ5_CODGRP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição do Grupo de Produtos.')
PutHelp( "PDJ5_DESGRP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo do Produto.')
aAdd( aHlpPor, 'Vale ressaltar que o item da RRE')
aAdd( aHlpPor, 'pode ser por Grupo de Produtos ou')
aAdd( aHlpPor, 'Produtos. ')
PutHelp( "PDJ5_CODPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição do Produto.')
PutHelp( "PDJ5_DESPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Define o Limite de Idade do Veículo')
aAdd( aHlpPor, 'para Transporte do Produto/Grupo de')
aAdd( aHlpPor, 'Produtos. Caso o veiculo da viagem')
aAdd( aHlpPor, 'possua uma idade superior, será')
aAdd( aHlpPor, 'gerado um Bloqueio de Viagem.')
PutHelp( "PDJ5_LIV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Valor Limite de Mercadoria')
aAdd( aHlpPor, 'do Produto para embarque em uma viagem.')
aAdd( aHlpPor, 'Caso a somatorio dos valores dos Produtos')
aAdd( aHlpPor, 'e ou Gpo de Produtos dos documentos da')
aAdd( aHlpPor, 'viagem do determinado Cliente')
aAdd( aHlpPor, 'ultrapassar a este Valor, será gerado')
aAdd( aHlpPor, 'um Bloqueio de Viagem.')                     
PutHelp( "PDJ5_VALMER", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Indica o Tipo de Veiculo que deverá ser')
aAdd( aHlpPor, 'utilizado no Transporte para o Produto e')
aAdd( aHlpPor, 'ou Gpo de Produtos e Faixa de Valor')
aAdd( aHlpPor, 'informado. Se o Tipo de Veiculo')
aAdd( aHlpPor, 'informado na viagem for diferente, será')
aAdd( aHlpPor, 'gerado um Bloqueio de Viagem.')
PutHelp( "PDJ5_TIPVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição do Tipo do Veiculo.')
PutHelp( "PDJ5_DESTIP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Peso Total dos Produtos a serem')
aAdd( aHlpPor, 'transportados. Caso o Peso dos')
aAdd( aHlpPor, 'documentos for maior que o informado')
aAdd( aHlpPor, 'será gerado um Bloqueio de Viagem.')
PutHelp( "PDJ5_PESO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Peso Cubado Total dos Produtos a serem')
aAdd( aHlpPor, 'transportados. Caso o Peso Cubado dos')
aAdd( aHlpPor, 'documentos for maior que o informado,')
aAdd( aHlpPor, 'será gerado um Bloqueio de Viagem.')
PutHelp( "PDJ5_PESOM3", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Filial do Sistema.')
PutHelp( "PDJ6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo da Regra de Restrição')
aAdd( aHlpPor, 'de Embarque.')
PutHelp( "PDJ6_CODRRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Item da Regra de Restrição de Embarque.')
PutHelp( "PDJ6_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Característica da RRE.') 
aAdd( aHlpPor, 'Esta Característica será utilizada para')
aAdd( aHlpPor, 'validar as Regras de Restrições de')
aAdd( aHlpPor, 'Embarque (RRE) x Caracteristicas do')
aAdd( aHlpPor, 'Motorista e ou Veiculo.')
PutHelp( "PDJ6_CODCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição da Caracteristica.')
PutHelp( "PDJ6_DESCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Filial do Sistema.')
PutHelp( "PDJ7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo da Restrição de Embarque')
PutHelp( "PDJ7_CODRRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Item da Regra de Restrição')
aAdd( aHlpPor, 'de Embarque ')
PutHelp( "PDJ7_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o codigo do Cadastro do')
aAdd( aHlpPor, 'Chek List. Estes itens serão listados ')
aAdd( aHlpPor, 'ao usuário na inclusão de uma Viagem.')
PutHelp( "PDJ7_IDCHK", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Descrição do Item do Check List.')
PutHelp( "PDJ7_DESCHK", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Indica se para este Codigo é obrigatório')
aAdd( aHlpPor, 'a confirmação do usuário na tela do Chek')
aAdd( aHlpPor, 'List da Viagem.')
aAdd( aHlpPor, 'Exemplo:')
aAdd( aHlpPor, 'Obrigatorio – SIM,  se o usuário não')
aAdd( aHlpPor, 'confirmar o item na lista de verificações')
aAdd( aHlpPor, ' na inclusão da viagem, será gerado um')
aAdd( aHlpPor, 'bloqueio de viagem.')
PutHelp( "PDJ7_OBRIGA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Filial do Sistema.')
PutHelp( "PDJ8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Item da caracterista do veiculo.')
PutHelp( "PDJ8_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Codigo do Veiculo.')
PutHelp( "PDJ8_CODVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a característica do Veiculo.')
aAdd( aHlpPor, 'Esta característica será utilizado para')
aAdd( aHlpPor, 'validar as Regras de Restrições de')
aAdd( aHlpPor, 'Embarque (RRE).')
PutHelp( "PDJ8_CODCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Descrição da Característica.')
PutHelp( "PDJ8_DESCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Numero de Liberação do Seguro.')
PutHelp( "PDA3_LIBSEG", aHlpPor, aHlpEng, aHlpSpa, .T. )
   
aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Inicio de Validade')
aAdd( aHlpPor, 'do Numero de Liberação do Seguro.')
PutHelp( "PDA3_DTIVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Fim de Validade do')
aAdd( aHlpPor, 'Numero da Liberação do Seguro.')
PutHelp( "PDA3_DTFVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Inicio de Validade')
aAdd( aHlpPor, 'do Numero de Liberação do Seguro.')
PutHelp( "PDA4_DTIVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Fim de Validade do')
aAdd( aHlpPor, 'Numero da Liberação do Seguro.')
PutHelp( "PDA4_DTFVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Define se na rotina de Cálculo de Frete')
aAdd( aHlpPor, 'o Sistema deverá bloquear o Lote quando')
aAdd( aHlpPor, 'houver uma Regra de Restrição de Embarque')
aAdd( aHlpPor, '(RRE)')
PutHelp( "PDUO_RRE", aHlpPor, aHlpEng, aHlpSpa, .T. )   
                                                          
aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe o Numero de Liberação do Seguro.')
PutHelp( "PDJA_LIBSEG", aHlpPor, aHlpEng, aHlpSpa, .T. )
   
aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Inicio de Validade')
aAdd( aHlpPor, 'do Numero de Liberação do Seguro.')
PutHelp( "PDJA_DTIVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Informe a Data Fim de Validade do')
aAdd( aHlpPor, 'Numero da Liberação do Seguro.')
PutHelp( "PDJA_DTFVSG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}                                           
aAdd( aHlpPor, 'Alias da Tabela referente ao')
aAdd( aHlpPor, ' campo Chave.')
PutHelp( "PDJA_ALIAS", aHlpPor, aHlpEng, aHlpSpa, .T. )         

aHlpPor := {}   
aAdd( aHlpPor, 'Indica a Chave de Indexacao,') 
aAdd( aHlpPor, 'composto por Filial da Tabela + Codigo')
PutHelp( "PDJA_CHAVE", aHlpPor, aHlpEng, aHlpSpa, .T. )          

aHlpPor := {}
aAdd( aHlpPor, 'Informe se deverá gerar um Bloqueio')
aAdd( aHlpPor, 'de Valor para o Item da RRE.')
aAdd( aHlpPor, 'Opção SIM - Será gerado bloqueio')
aAdd( aHlpPor, 'conforme Itens/Características')
aAdd( aHlpPor, 'configurados na RRE e apresentará')
aAdd( aHlpPor, 'Check-List no Fechamento da Viagem.')
aAdd( aHlpPor, 'Opção NAO - Será gerado somente o,')
aAdd( aHlpPor, 'Bloqueio referente a Caracteristicas')
aAdd( aHlpPor, 'do Veiculo/Motorista da Viagem e ')
aAdd( aHlpPor, 'apresentará o Check-List no Fechamento')
aAdd( aHlpPor, 'da Viagem.')
PutHelp( "PDJ5_BLQVLR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Data somente pode ser alterada')
aAdd( aHlpPor, 'com Novo Número de Liberação')
aAdd( aHlpPor, 'de Seguro.')
PutHelp("PTMSA24077"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Data somente pode ser alterada')
aAdd( aHlpPor, 'com Novo Número de Liberação')
aAdd( aHlpPor, 'de Seguro do Primeiro Reboque.')
PutHelp("PTMSA24073"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Data somente pode ser alterada')
aAdd( aHlpPor, 'com Novo Número de Liberação')
aAdd( aHlpPor, 'de Seguro do Segundo Reboque.')     
PutHelp("PTMSA24074"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Cliente não existe !')
aAdd( aHlpPor, 'Verifique o Cadastro.')
PutHelp("PTMSA03501"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)

aHlpPor := {}
aAdd( aHlpPor, 'Não será permitido efetuar o')
aAdd( aHlpPor, 'Fechamento da Viagem, pois')
aAdd( aHlpPor, 'existem bloqueios pendentes')     
aAdd( aHlpPor, 'para liberação.')
PutHelp("PTMSA31025"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Efetue a Liberação dos Bloqueios')
aAdd( aHlpPor, 'da Viagem.')
PutHelp("STMSA31025"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.F.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Numero de Liberação de Seguros')
aAdd( aHlpPor, 'já utilizado em outra Viagem. ')
PutHelp("PTMSA24078"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)    

aHlpPor := {}
aAdd( aHlpPor, 'Data de Validade do Seguro')
aAdd( aHlpPor, 'Invalida! ')
PutHelp("PTMSA24079"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)                                         

aAdd( aHlpPor, 'Verifique a Data Inicio e Data Fim')
aAdd( aHlpPor, 'do Seguro. ')
PutHelp("STMSA24079"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)      

aHlpPor := {}
aAdd( aHlpPor, 'Data de Validade do Seguro')
aAdd( aHlpPor, 'Invalida! ')
PutHelp("POMSA04010"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)                                         

aHlpPor := {}
aAdd( aHlpPor, 'Verifique a Data Inicio e Data Fim')
aAdd( aHlpPor, 'do Seguro. ')
PutHelp("SOMSA04010"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)       

aHlpPor := {}
aAdd( aHlpPor, 'Não há Check List para esta Viagem.')
PutHelp("PTMSA14436"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)       

aHlpPor := {}
aAdd( aHlpPor, 'Efetue o Fechamento da Viagem')
aAdd( aHlpPor, 'para gerar o Check List.')
PutHelp("STMSA14436"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)

aHlpPor := {}
aAdd( aHlpPor, 'Este cliente ja possui outra Regra de')
aAdd( aHlpPor, 'Restrição de Embarque que coincide com')
aAdd( aHlpPor, 'o mesmo Periodo ou Tipo de Frota ou')
aAdd( aHlpPor, 'Tipo de Motorista ou Abrangencia RRE.')
PutHelp("PTMSA03502"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)

aHlpPor := {}
aAdd( aHlpPor, 'O Parametro MV_TMSRRE não está de')
aAdd( aHlpPor, 'acordo com as Abrangencias informadas')
aAdd( aHlpPor, 'na RRE.')
PutHelp("PTMSA03503"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)      

aHlpPor := {}
aAdd( aHlpPor, 'Obrigatório informar a Abrangencia')
aAdd( aHlpPor, 'da RRE.')
PutHelp("PTMSA03504"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)  

aHlpPor := {}
aAdd( aHlpPor, 'Este cliente ja possui uma Regra de')
aAdd( aHlpPor, 'Restrição de Embarque Vigente para')
aAdd( aHlpPor, 'a Abrangencia.')
PutHelp("PTMSA03505"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)

aHlpPor := {}
aAdd( aHlpPor, 'Somente é permitido uma RRE vigente')
aAdd( aHlpPor, 'para as Abragencias: Solicitação de')
aAdd( aHlpPor, 'Coleta, Cotação de Frete e Cálculo')
aAdd( aHlpPor, 'de Frete.')
PutHelp("STMSA03505"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)

aHlpPor := {}
aAdd( aHlpPor, 'A opção TODOS somente poderá ser')
aAdd( aHlpPor, 'utilizada para o Tipo de Frota')
aAdd( aHlpPor, 'e Tipo de Motorista igual a')
aAdd( aHlpPor, 'TODOS.')
PutHelp("PTMSA03506"  ,aHlpPor ,aHlpEng ,aHlpSpa ,.T.)
                             

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R182 º Autor ³ TOTVS Protheus     º Data ³  01/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R182   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R182DES()
Local aRet   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R182")
aAdd( aRet, "RRE - Regra de Restrições de Embarque")
aAdd( aRet, AliasIndic('DJ5') .And.  DJ5->(FieldPos('DJ5_BLQVLR')) > 0  )
aAdd( aRet, "PCREQ-150 - RRE - Regras de Restrições de Embarque" )
aAdd( aRet, '')

Return( aRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaSX3 ³ Autor:³ Katia                 ³ Data:³17/08/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta a Tabela SX3 referente ao campo DA4_DTVLSG           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local cOrdem   := ""
Local cOrdemOld:= ""

DbSelectArea("SX3")
DbSetOrder(2)

If MsSeek("DUP_LIBSEG")
	RecLock("SX3")
	SX3->X3_WHEN	:= "TMSA240Whe('M->DUP_LIBSEG')"
	MsUnlock()
EndIf

//--- Campos que foram criados inicialmente no update, porem foram substituidos
//--- por Data Inicio e Fim
If MsSeek("DA4_DTVLSG")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DUP_DTVLSG")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DJ4_LME   ") //.And. SX3->X3_TAMANHO <> 14
	RecLock("SX3")
	SX3->X3_TAMANHO := 14
	SX3->X3_USADO	  := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					
	SX3->X3_RESERV  := Chr(151) + Chr(128)
	SX3->X3_OBRIGAT := 'S'
	MsUnLock()
EndIf 

If MsSeek("DJ5_VALMER") .And. SX3->X3_TAMANHO <> 14
	RecLock("SX3")
	SX3->X3_TAMANHO := 14
	MsUnLock()
EndIf 

If MsSeek("DTR_LIBSEG")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DTR_DTVLSG")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DTR_LIBSR1")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DTR_DTVLR1")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DTR_LIBSR2")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DTR_DTVLR2")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	MsUnlock()
EndIf

If MsSeek("DA3_DTVLSG")
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	SX3->X3_BROWSE   := 'N'
	MsUnlock()
EndIf


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("DA3"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DA3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

//-- Campo será desabilitado, pois será utilizado o DJA_ABRRRE
DbSetOrder(2)
If MsSeek("DJ4_CALFRE")   
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	SX3->X3_ORDEM  	:= cOrdem
	MsUnlock()
EndIf


//------ Fase 2, substituindo campo DJ4_ABRRRE e DJ5_BLQVGE para os novos
DbSelectArea("SX3")
DbSetOrder(2)
If MsSeek("DJ4_ABRRRE")   
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	SX3->X3_BROWSE	:= "N"
	MsUnlock()
EndIf

If MsSeek("DJ5_BLQVGE")   
	RecLock("SX3")
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV	:= "†A"
	SX3->X3_BROWSE	:= "N"
	MsUnlock()
EndIf

If SX3->( MsSeek( "DJ4_TIPFRO" ) ) .And. Empty(SX3->X3_INIBRW) 
	RecLock('SX3',.F.)
	SX3->X3_VALID  := 'Pertence("1234") .And. Tmsa035Vld()'
	SX3->X3_INIBRW := "TmsRetCbx('DJ4_TIPFRO',DJ4->DJ4_TIPFRO)"
	SX3->X3_BROWSE := "S"
	MsUnlock()		
EndIf
                    
If SX3->( MsSeek( "DJ4_TIPMOT" ) ) .And. Empty(SX3->X3_INIBRW)
	RecLock('SX3',.F.)
	SX3->X3_VALID  := 'Pertence("1234") .And. Tmsa035Vld()'
	SX3->X3_INIBRW := "TmsRetCbx('DJ4_TIPMOT',DJ4->DJ4_TIPMOT)"
	SX3->X3_BROWSE := "S"
	MsUnlock()		
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaSX7 ³ Autor:³ Katia                 ³ Data:³29/10/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Exclusao dos gatilhos									         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7()
Local aArea	   := GetArea()
Local aCpos      := {}
Local i          := 0
//Local aEstrutSX7 := {"X7_CAMPO","X7_SEQUENC","X7_REGRA"	,"X7_CDOMIN"	,"X7_TIPO"		,"X7_SEEK",;
//						"X7_ALIAS","X7_ORDEM" ,"X7_CHAVE"	,"X7_CONDIC"   ,"X7_PROPRI"	}

AAdd(aCpos,{"DTR_CODRB1","002","DA3->DA3_LIBSEG","DTR_LIBSR1","P","N","",0,"","","S"})
AAdd(aCpos,{"DTR_CODRB1","003","DA3->DA3_DTVLSG","DTR_DTVLR1","P","N","",0,"","","S"})
AAdd(aCpos,{"DTR_CODRB2","002","DA3->DA3_LIBSEG","DTR_LIBSR2","P","N","",0,"","","S"})
AAdd(aCpos,{"DTR_CODRB2","003","DA3->DA3_DTVLSG","DTR_DTVLR2","P","N","",0,"","","S"})
AAdd(aCpos,{"DTR_CODVEI","006","DA3->DA3_LIBSEG","DTR_LIBSEG","P","N","",0,"","","S"})
AAdd(aCpos,{"DTR_CODVEI","007","DA3->DA3_DTVLSG","DTR_DTVLSG","P","N","",0,"","","S"})

dbSelectArea("SX7")
dbSetOrder(1)
For i:=1 to Len(aCpos)
	If dbSeek(aCpos[i,1]+aCpos[i,2])
	   RecLock('SX7',.F.)
	   SX7->(DBDelete())
	   SX7->(MsUnlock())
	Endif
Next i

RestArea(aArea)
Return 
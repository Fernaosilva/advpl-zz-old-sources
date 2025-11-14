#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R171
Atualizações referentes a a melhoria no tratamento da conciliação de sobras e faltas,
 permitindo a conciliação total e parcial dos volumes.

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R171()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - Array com os dados SX2
// aRet[02] - Array com os dados SIX
// aRet[03] - Array com os dados SX3
// aRet[04] - Array com os dados SX5
// aRet[05] - Array com os dados SX7
// aRet[06] - Array com os dados SXA
// aRet[07] - Array com os dados SXB
// aRet[08] - Array Ajuste Rotinas                                      
// aRet[09] - Array com os dados SX6                                    
//------------------------------------------------------------------------

TMS171SX1()

aRet[1] := TMS171SX2()
aRet[2] := TMS171SIX()
aRet[3] := TMS171SX3()
aRet[4] := TMS171SX5()
aRet[5] := TMS171SX7()
aRet[6] := TMS171SXA()
aRet[7] := TMS171SXB()
aRet[9] := TMS171SX6()

TMS171Hlp()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R171Des
Retorna a Descrição do Update

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R171Des()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R171 ")
aAdd( aRet, "Conciliação Parcial de Sobras x Faltas")
aAdd( aRet, AliasIndic('DIP').AND. AliasIndic('DYW') .AND. AliasIndic('DYY') .AND. AliasIndic('DYZ'))
aAdd( aRet, "PCREQ-127 - Sobras e Faltas" )
aAdd( aRet, '' )

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DIP
//

aAdd( aSX2, { ;
	'DIP'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DIP'+cEmpr															, ; //X2_ARQUIVO
	'Atribuição Responsabilidades'										, ; //X2_NOME
	'Atribucion Responsabilidades'										, ; //X2_NOMESPA
	'Responsibility Attribution'										, ; //X2_NOMEENG
	0																		, ;	//X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DIP_FILIAL+DIP_FILPND+DIP_NUMPND+DIP_ITEM'						, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		, ; //X2_MODULO
	''																		, ; //X2_SYSOBJ	
	''																		, ; //X2_USROBJ
	''																		} ) //X2_DISPLAY

//
// Tabela DYW
//
aAdd( aSX2, { ;
	'DYW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYW'+cEmpr															, ; //X2_ARQUIVO
	'Cadastro de Responsabilidades'										, ; //X2_NOME
	'Archivo de Responsabilidades'										, ; //X2_NOMESPA
	'File of Responsibilities'											, ; //X2_NOMEENG
	0																		, ;	//X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYW_FILIAL+DYW_CODRSP'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		, ; //X2_MODULO	
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		} ) //X2_DISPLAY	

//
// Tabela DYY
//
aAdd( aSX2, { ;
	'DYY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYY'+cEmpr															, ; //X2_ARQUIVO
	'Cadastro de Motivos'												, ; //X2_NOME
	'Archivo de Motivos'													, ; //X2_NOMESPA
	'Reasons File'														, ; //X2_NOMEENG
	0																		, ;	//X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYY_FILIAL+DYY_CODMTC'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		, ; //X2_MODULO	
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		} ) //X2_DISPLAY	

//
// Tabela DYZ
//
aAdd( aSX2, { ;
	'DYZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYZ'+cEmpr															, ; //X2_ARQUIVO
	'Conciliação Sobras e Faltas'										, ; //X2_NOME
	'Conciliacion Sobras y Faltas'										, ; //X2_NOMESPA
	'Remainign and Lack Reconc.'										, ; //X2_NOMEENG
	0																		, ;	//X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYZ_FILIAL+DYZ_FILPND+DYZ_NUMPND+DYZ_NUMNFC+DYZ_SERNFC+DYZ_FILCON+DYZ_NUMCON', ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		, ; //X2_MODULO	
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		} ) //X2_DISPLAY

Return(aSX2)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SIX()
Local aSIX      := {}

//
// Tabela DIP
//

aEstrutSIX := {	"INDICE"	, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
				"NICKNAME", "SHOWPESQ"}

aAdd( aSIX, { ;
	'DIP'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DIP_FILIAL+DIP_FILPND+DIP_NUMPND+DIP_ITEM'						, ; //CHAVE
	'Fil.Orig.Pnd + No.Pendencia + Item'								, ; //DESCRICAO
	'Suc.Orig.Pnd + Num.Pendenci + Item'								, ; //DESCSPA
	'Pnd Sce Brch + Pending Nr. + Item'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYW
//
aAdd( aSIX, { ;
	'DYW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYW_FILIAL+DYW_CODRSP'												, ; //CHAVE
	'Cod.Respon'															, ; //DESCRICAO
	'Cod.Respon'															, ; //DESCSPA
	'Respons Cod'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYW'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYW_FILIAL+DYW_DESCRI+DYW_CODRSP'									, ; //CHAVE
	'Descrição + Cod.Respon'												, ; //DESCRICAO
	'Descripcion + Cod.Respon'											, ; //DESCSPA
	'Description + Respons Cod'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYY
//
aAdd( aSIX, { ;
	'DYY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYY_FILIAL+DYY_CODMTC'												, ; //CHAVE
	'Cod.Motivo'															, ; //DESCRICAO
	'Cod.Motivo'															, ; //DESCSPA
	'Reason Cod'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYY'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYY_FILIAL+DYY_DESCRI+DYY_CODMTC'									, ; //CHAVE
	'Descrição + Cod.Motivo'												, ; //DESCRICAO
	'Descripcion + Cod.Motivo'											, ; //DESCSPA
	'Description + Reason Cod'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYZ
//
aAdd( aSIX, { ;
	'DYZ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYZ_FILIAL+DYZ_FILPND+DYZ_NUMPND+DYZ_NUMNFC+DYZ_SERNFC+DYZ_FILCON+DYZ_NUMCON', ; //CHAVE
	'Fil.Orig.Pnd + No.Pendencia + Doc.Cliente + Serie Dc.Cli + Fil.Concili'	, ; //DESCRICAO
	'Suc.Orig.Pnd + No.Pendencia + Doc.Cliente + Serie Dc.Cli + Suc.Concili'	, ; //DESCSPA
	'Pnd Srce Fil + Pending Nr + Cust Bill + Cust Dc Serl + Reconc. Brch +'		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYZ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYZ_FILIAL+DYZ_FILCON+DYZ_NUMCON+DYZ_STACON+DYZ_FILPND+DYZ_NUMPND'		, ; //CHAVE
	'Fil.Concilia + Nr.Concilia + St Concilia + Fil.Orig.Pnd + No.Pendencia'	, ; //DESCRICAO
	'Suc.Concilia + Nr.Concilia + Est Concilia + Suc.Orig.Pnd + No.Pendenci'	, ; //DESCSPA
	'Reconc. Brch + Reconc. Nr. + Reconc St + Pnd Srce Fil + Pending Nr'	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


Return(aSIX)
*/

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SX3()
Local aSX3      := {}
Local cUsado := ""

//
// Campos Tabela DIP
//
aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DIP_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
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
	'S'																		, ; //X3_PYME	
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DIP_FILPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Orig.Pnd'															, ; //X3_TITULO
	'Suc.Orig.Pnd'															, ; //X3_TITSPA
	'Pnd Sce Brch'															, ; //X3_TITENG
	'Filial de Orig.Pendencia'												, ; //X3_DESCRIC
	'Sucursal de Orig.Pendenci'												, ; //X3_DESCSPA
	'Pending Srce Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DIP_NUMPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Pendencia'															, ; //X3_TITULO
	'Num.Pendenci'															, ; //X3_TITSPA
	'Pending Nr.'															, ; //X3_TITENG
	'Numero da Pendencia'													, ; //X3_DESCRIC
	'Numero de la Pendencia'												, ; //X3_DESCSPA
	'Pending Number'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		

aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DIP_ITEM'																, ; //X3_CAMPO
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DIP_FILRSP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Resp.'															, ; //X3_TITULO
	'Sucursal Res'															, ; //X3_TITSPA
	'Resp Branch'															, ; //X3_TITENG
	'Filial Responsavel'													, ; //X3_DESCRIC
	'Sucursal  Responsable'													, ; //X3_DESCSPA
	'Responsible Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SM0",cEmpAnt+M->DIP_FILRSP)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SM0'																	, ; //X3_F3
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		

aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DIP_NOMFIL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Filial'															, ; //X3_TITULO
	'Nombre Sucur'															, ; //X3_TITSPA
	'Branch Name'															, ; //X3_TITENG
	'Nome Filial Responsavel'												, ; //X3_DESCRIC
	'Nom. Sucursal Responsable'												, ; //X3_DESCSPA
	'Branch Name Responsible'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Altera,"",FWFilialName(,DIP->DIP_FILRSP))'							, ; //X3_RELACAO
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DIP'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DIP_PERCEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'% Percentual'															, ; //X3_TITULO
	'% Porcentaje'															, ; //X3_TITSPA
	'% Percentage'															, ; //X3_TITENG
	'Percentual'															, ; //X3_DESCRIC
	'Porcentaje'															, ; //X3_DESCSPA
	'Percentage'															, ; //X3_DESCENG
	'@E 999.99'																, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
//
// Campos Tabela DTC
//
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	'D2'																	, ; //X3_ORDEM
	'DTC_IDREM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id. Remessa'															, ; //X3_TITULO
	'Id. Envio'																, ; //X3_TITSPA
	'Remit Id.'																, ; //X3_TITENG
	'Identificador Remessa'													, ; //X3_DESCRIC
	'Identificador Envio'													, ; //X3_DESCSPA
	'Remit Identifier'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
//
// Campos Tabela DUU
//

	
aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'DUU_CODMTC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Motivo'															, ; //X3_TITULO
	'Cod.Motivo'															, ; //X3_TITSPA
	'Reason Code'															, ; //X3_TITENG
	'Codigo de Motivo'														, ; //X3_DESCRIC
	'Codigo de Motivo'														, ; //X3_DESCSPA
	'Reason Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DYY",M->DUU_CODMTC)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DYY'																	, ; //X3_F3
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
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'DUU_DESMTC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Motivo'															, ; //X3_TITULO
	'Desc.Motivo'															, ; //X3_TITSPA
	'Reason Desc'															, ; //X3_TITENG
	'Descrição do Motivo'													, ; //X3_DESCRIC
	'Descripcion del Motivo'												, ; //X3_DESCSPA
	'Reason Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(INCLUI,"",Posicione("DYY",1,xFilial("DYY")+DUU->DUU_CODMTC,"DYY_DESCRI"))', ; //X3_RELACAO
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
	'Posicione("DYY",1,xFilial("DYY")+DUU->DUU_CODMTC,"DYY_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'DUU_QTDCON'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Vol.Con'															, ; //X3_TITULO
	'Ctd.Vol.Con'															, ; //X3_TITSPA
	'Con Vol Qty'															, ; //X3_TITENG
	'Qtde Volumes Conciliados'												, ; //X3_DESCRIC
	'Ctd Volumenes Conciliados'												, ; //X3_DESCSPA
	'Reconciled Volume Qty'													, ; //X3_DESCENG
	'@E 99,999'																, ; //X3_PICTURE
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
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'DUU_QTDSLD'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Saldo'																, ; //X3_TITULO
	'Ctd.Saldo'																, ; //X3_TITSPA
	'Balance Qty'															, ; //X3_TITENG
	'Qtd.de Saldo de Vol.'													, ; //X3_DESCRIC
	'Ctd.de Saldo de Vol.'													, ; //X3_DESCSPA
	'Volume Balance Qty'													, ; //X3_DESCENG
	'@E 99,999'																, ; //X3_PICTURE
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
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'DUU_IDRSP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id.Responsab'															, ; //X3_TITULO
	'Id.Responsab'															, ; //X3_TITSPA
	'Responsab Id'															, ; //X3_TITENG
	'Identificador Responsavel'												, ; //X3_DESCRIC
	'Identificador Responsable'												, ; //X3_DESCSPA
	'Responsible Identifier'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('1234')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(148) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Filial;2=Cliente;3=Indefinido;4=Localizado'							, ; //X3_CBOX
	'1=Sucursal;2=Cliente;3=Indefinido;4=Localizado'						, ; //X3_CBOXSPA
	'1=Branch;2=Customer;3=Undefined;4=Localized'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'DUU_CODRSP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Respons.'															, ; //X3_TITULO
	'Cod.Respons.'															, ; //X3_TITSPA
	'Respons Code'															, ; //X3_TITENG
	'Cod.Responsabilidade'													, ; //X3_DESCRIC
	'Cod.Responsabilidad'													, ; //X3_DESCSPA
	'Responsibility Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DYW",M->DUU_CODRSP)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DYW'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'DUU_DESRSP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Respons'															, ; //X3_TITULO
	'Desc.Respons'															, ; //X3_TITSPA
	'Respons Desc'															, ; //X3_TITENG
	'Desc. Responsabilidade'												, ; //X3_DESCRIC
	'Desc. Responsabilidad'													, ; //X3_DESCSPA
	'Responsibility Desc.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(INCLUI,"",Posicione("DYW",1,xFilial("DYW")+DUU->DUU_CODRSP,"DYW_DESCRI"))', ; //X3_RELACAO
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
	'Posicione("DYW",1,xFilial("DYW")+DUU->DUU_CODRSP,"DYW_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		

aAdd( aSX3, { ;
	'DUU'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'DUU_DATRSP'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Analise'															, ; //X3_TITULO
	'Fch Analisis'															, ; //X3_TITSPA
	'Anal Date'																, ; //X3_TITENG
	'Data Analise Responsab.'												, ; //X3_DESCRIC
	'Fecha  Analisis Responsab'												, ; //X3_DESCSPA
	'Responsib. Analysis Date'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Campos Tabela DV4
//
aAdd( aSX3, { ;
	'DV4'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DV4_IDPRD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ident.Produt'															, ; //X3_TITULO
	'Ident. Prod.'															, ; //X3_TITSPA
	'Product ID'															, ; //X3_TITENG
	'Identificação do Produto'												, ; //X3_DESCRIC
	'Identificacion Producto'												, ; //X3_DESCSPA
	'Product Identification'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"<< Enter >>"'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA360SF()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		

//
// Campos Tabela DYL
//
aAdd( aSX3, { ;
	'DYL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYL_FLTOBR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filtro Obrig'															, ; //X3_TITULO
	'Filtro Oblig'															, ; //X3_TITSPA
	'Mandat Filt'															, ; //X3_TITENG
	'Filtro Obrigatorio'													, ; //X3_DESCRIC
	'Filtro Obligatorio'													, ; //X3_DESCSPA
	'Mandatory Filter'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'															, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->(dbSeek('DYL_DETPIC'))

	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO														, ; //X3_ARQUIVO
		SX3->X3_ORDEM  														, ; //X3_ORDEM
		SX3->X3_CAMPO  														, ; //X3_CAMPO
		SX3->X3_TIPO   														, ; //X3_TIPO
		SX3->X3_TAMANHO														, ; //X3_TAMANHO
		SX3->X3_DECIMAL														, ; //X3_DECIMAL
		SX3->X3_TITULO 														, ; //X3_TITULO
		SX3->X3_TITSPA 														, ; //X3_TITSPA
		SX3->X3_TITENG 														, ; //X3_TITENG
		SX3->X3_DESCRIC														, ; //X3_DESCRIC
		SX3->X3_DESCSPA														, ; //X3_DESCSPA
		SX3->X3_DESCENG														, ; //X3_DESCENG
		SX3->X3_PICTURE														, ; //X3_PICTURE
		SX3->X3_VALID  														, ; //X3_VALID
		SX3->X3_USADO  														, ; //X3_USADO
		'IF(INCLUI,"",TABELA("ET",DYL->DYL_CODPIC,.F.))'					, ; //X3_RELACAO
		SX3->X3_F3     														, ; //X3_F3
		SX3->X3_NIVEL  														, ; //X3_NIVEL
		SX3->X3_RESERV 														, ; //X3_RESERV
		SX3->X3_CHECK  														, ; //X3_CHECK
		SX3->X3_TRIGGER														, ; //X3_TRIGGER
		SX3->X3_PROPRI 														, ; //X3_PROPRI
		SX3->X3_BROWSE 														, ; //X3_BROWSE
		SX3->X3_VISUAL 														, ; //X3_VISUAL
		SX3->X3_CONTEXT														, ; //X3_CONTEXT
		SX3->X3_OBRIGAT														, ; //X3_OBRIGAT
		SX3->X3_VLDUSER														, ; //X3_VLDUSER
		SX3->X3_CBOX   														, ; //X3_CBOX
		SX3->X3_CBOXSPA														, ; //X3_CBOXSPA
		SX3->X3_CBOXENG														, ; //X3_CBOXENG
		SX3->X3_PICTVAR														, ; //X3_PICTVAR
		SX3->X3_WHEN   														, ; //X3_WHEN
		SX3->X3_INIBRW 														, ; //X3_INIBRW
		SX3->X3_GRPSXG 														, ; //X3_GRPSXG
		SX3->X3_FOLDER 														, ; //X3_FOLDER
		SX3->X3_PYME   														, ; //X3_PYME
		SX3->X3_ORTOGRA	 													, ; //X3_ORTOGRA
		SX3->X3_IDXFLD 														} ) //X3_IDXFLD
		
EndIf


dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->(dbSeek('DYL_CODPIC'))

	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO														, ; //X3_ARQUIVO
		SX3->X3_ORDEM  														, ; //X3_ORDEM
		SX3->X3_CAMPO  														, ; //X3_CAMPO
		SX3->X3_TIPO   														, ; //X3_TIPO
		SX3->X3_TAMANHO														, ; //X3_TAMANHO
		SX3->X3_DECIMAL														, ; //X3_DECIMAL
		SX3->X3_TITULO 														, ; //X3_TITULO
		SX3->X3_TITSPA 														, ; //X3_TITSPA
		SX3->X3_TITENG 														, ; //X3_TITENG
		SX3->X3_DESCRIC														, ; //X3_DESCRIC
		SX3->X3_DESCSPA														, ; //X3_DESCSPA
		SX3->X3_DESCENG														, ; //X3_DESCENG
		SX3->X3_PICTURE														, ; //X3_PICTURE
		'EXISTCPO("SX5","ET"+M->DYL_CODPIC)' 								, ; //X3_VALID
		SX3->X3_USADO  														, ; //X3_USADO
		SX3->X3_RELACAO														, ; //X3_RELACAO
		'ET'			   														, ; //X3_F3
		SX3->X3_NIVEL  														, ; //X3_NIVEL
		SX3->X3_RESERV 														, ; //X3_RESERV
		SX3->X3_CHECK  														, ; //X3_CHECK
		SX3->X3_TRIGGER														, ; //X3_TRIGGER
		SX3->X3_PROPRI 														, ; //X3_PROPRI
		SX3->X3_BROWSE 														, ; //X3_BROWSE
		SX3->X3_VISUAL 														, ; //X3_VISUAL
		SX3->X3_CONTEXT														, ; //X3_CONTEXT
		SX3->X3_OBRIGAT														, ; //X3_OBRIGAT
		SX3->X3_VLDUSER														, ; //X3_VLDUSER
		SX3->X3_CBOX   														, ; //X3_CBOX
		SX3->X3_CBOXSPA														, ; //X3_CBOXSPA
		SX3->X3_CBOXENG														, ; //X3_CBOXENG
		SX3->X3_PICTVAR														, ; //X3_PICTVAR
		SX3->X3_WHEN   														, ; //X3_WHEN
		SX3->X3_INIBRW 														, ; //X3_INIBRW
		SX3->X3_GRPSXG 														, ; //X3_GRPSXG
		SX3->X3_FOLDER 														, ; //X3_FOLDER
		SX3->X3_PYME   														, ; //X3_PYME
		SX3->X3_ORTOGRA	 													, ; //X3_ORTOGRA
		SX3->X3_IDXFLD 														} ) //X3_IDXFLD
		
EndIf

				
	
//
// Campos Tabela DYM
//
aAdd( aSX3, { ;
	'DYM'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYM_NUMNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTC_NUMNFC")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Doc.Cliente'															, ; //X3_TITULO
	'Doc.Cliente'															, ; //X3_TITSPA
	'Customer Doc'															, ; //X3_TITENG
	'Doc.Cliente'															, ; //X3_DESCRIC
	'Doc.Cliente'															, ; //X3_DESCSPA
	'Customer Bill'															, ; //X3_DESCENG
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
	'019'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYM'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYM_SERNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Dc.Cli'														, ; //X3_TITULO
	'Serie Dc.Cli'														, ; //X3_TITSPA
	'Cust Bll Ser'														, ; //X3_TITENG
	'Serie Docto. Cliente'												, ; //X3_DESCRIC
	'Serie Docto. Cliente'												, ; //X3_DESCSPA
	'Customer Bill Serial'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
//
// Campos Tabela DYW
//
aAdd( aSX3, { ;
	'DYW'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYW_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYW'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYW_CODRSP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Respon'															, ; //X3_TITULO
	'Cod.Respon'															, ; //X3_TITSPA
	'Respons Cod'															, ; //X3_TITENG
	'Codigo Responsabilidade'												, ; //X3_DESCRIC
	'Codigo Responsabilidad'												, ; //X3_DESCSPA
	'Responsibility Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"GETSXENUM('DYW','DYW_CODRSP')"											, ; //X3_RELACAO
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYW'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYW_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição Responsabilid.'												, ; //X3_DESCRIC
	'Descr. Responsabilidad'												, ; //X3_DESCSPA
	'Responsibility Descriptn'												, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
//
// Campos Tabela DYY
//
aAdd( aSX3, { ;
	'DYY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYY_CODMTC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Motivo'															, ; //X3_TITULO
	'Cod.Motivo'															, ; //X3_TITSPA
	'Reason Cod'															, ; //X3_TITENG
	'Codigo Motivo Conciliação'												, ; //X3_DESCRIC
	'Codigo Motivo Conciliacio'												, ; //X3_DESCSPA
	'Reconciliation Reason Cd'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"GETSXENUM('DYY','DYY_CODMTC')"											, ; //X3_RELACAO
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	

aAdd( aSX3, { ;
	'DYY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYY_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição do Motivo'													, ; //X3_DESCRIC
	'Descripcion del Motivo'												, ; //X3_DESCSPA
	'Reason Description'													, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Campos Tabela DYZ
//
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYZ_FILPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Orig.Pnd'															, ; //X3_TITULO
	'Suc.Orig.Pnd'															, ; //X3_TITSPA
	'Pnd Srce Fil'															, ; //X3_TITENG
	'Filial de Orig.Pendencia'												, ; //X3_DESCRIC
	'Sucursal Orig.Pendencia'												, ; //X3_DESCSPA
	'Pending Srce Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYZ_NUMPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Pendencia'															, ; //X3_TITULO
	'No.Pendencia'															, ; //X3_TITSPA
	'Pending Nr'															, ; //X3_TITENG
	'Numero da Pendencia'													, ; //X3_DESCRIC
	'Numero de Pendencia'													, ; //X3_DESCSPA
	'Pending Number'														, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYZ_DATPND'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data'																	, ; //X3_TITULO
	'Fecha'																	, ; //X3_TITSPA
	'Date'																	, ; //X3_TITENG
	'Data da Pendencia'														, ; //X3_DESCRIC
	'Fecha de Pendencia'													, ; //X3_DESCSPA
	'Pending Item Date'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYZ_HORPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora'																	, ; //X3_TITULO
	'Hora'																	, ; //X3_TITSPA
	'Time'																	, ; //X3_TITENG
	'Hora da Pendencia'														, ; //X3_DESCRIC
	'Hora de Pendencia'														, ; //X3_DESCSPA
	'Pending Item Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYZ_TIPPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Pendencia'														, ; //X3_TITULO
	'Tp.Pendencia'														, ; //X3_TITSPA
	'Pending Type'														, ; //X3_TITENG
	'Tipo da Pendencia'													, ; //X3_DESCRIC
	'Tipo de Pendencia'													, ; //X3_DESCSPA
	'Pending Item Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYZ_DESPND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des.Tip.Pend'															, ; //X3_TITULO
	'Des.Tip.Pend'															, ; //X3_TITSPA
	'Pend Typ Des'															, ; //X3_TITENG
	'Descrição Tipo Pendencia'												, ; //X3_DESCRIC
	'Descripcion Tipo Pendenci'												, ; //X3_DESCSPA
	'Pending Type Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!Inclui,TMSValField("DYZ->DYZ_TIPPND",.F.,"DYZ_DESPND"),"")'		, ; //X3_RELACAO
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
	'TMSValField("DYZ->DYZ_TIPPND",.F.,"DYZ_DESPND")'						, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYZ_CODOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Oco'																, ; //X3_TITULO
	'Cod.Ocurrenc'															, ; //X3_TITSPA
	'Occur Cod'																, ; //X3_TITENG
	'Codigo da Ocorrencia'													, ; //X3_DESCRIC
	'Codigo de Ocurrencia'													, ; //X3_DESCSPA
	'Occurrence Code'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYZ_DESOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Ocorre'															, ; //X3_TITULO
	'Desc.Ocurre'															, ; //X3_TITSPA
	'Occur Desc'															, ; //X3_TITENG
	'Descrição da Ocorrencia'												, ; //X3_DESCRIC
	'Descripcion de Ocurrencia'												, ; //X3_DESCSPA
	'Occurrence Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Posicione("DT2",1,xFilial("DT2")+DYZ->DYZ_CODOCO,"DT2_DESCRI")'		, ; //X3_RELACAO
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
	'Posicione("DT2",1,xFilial("DT2")+DYZ->DYZ_CODOCO,"DT2_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYZ_QTDOCO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Vol.Oco'															, ; //X3_TITULO
	'Ctd.Vol.Ocu'															, ; //X3_TITSPA
	'Occur Vol Qt'															, ; //X3_TITENG
	'Qtd.Volumes na Ocorrencia'												, ; //X3_DESCRIC
	'Ctd.Volumenes Ocurrencia'												, ; //X3_DESCSPA
	'Volume Qty in Occurrence'												, ; //X3_DESCENG
	'@E 99,999'																, ; //X3_PICTURE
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYZ_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc.Origen'															, ; //X3_TITSPA
	'Source Brch'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de Origen'													, ; //X3_DESCSPA
	'Source Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYZ_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_VIAGEM")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Travel'																, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Numero del Viaje'														, ; //X3_DESCSPA
	'Travel Number'															, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYZ_FILDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DT6_FILDOC")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Docto'																, ; //X3_TITULO
	'Suc.Docto'																, ; //X3_TITSPA
	'Doc Brch'																, ; //X3_TITENG
	'Filial do Documento'													, ; //X3_DESCRIC
	'Sucursal del Documento'												, ; //X3_DESCSPA
	'Document Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DYZ_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DT6_DOC")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Docto'																, ; //X3_TITULO
	'Num.Docto'																, ; //X3_TITSPA
	'Doc Nr.'																, ; //X3_TITENG
	'Numero do Documento'													, ; //X3_DESCRIC
	'Numero del Documento'													, ; //X3_DESCSPA
	'Document Number'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DYZ_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Docto'															, ; //X3_TITULO
	'Serie Docto'															, ; //X3_TITSPA
	'Doc Serial'															, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Document Serial'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DYZ_NUMNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTC_NUMNFC")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Doc.Cliente'															, ; //X3_TITULO
	'Doc.Cliente'															, ; //X3_TITSPA
	'Cust Bill'																, ; //X3_TITENG
	'Doc.Cliente'															, ; //X3_DESCRIC
	'Doc.Cliente'															, ; //X3_DESCSPA
	'Customer Bill'															, ; //X3_DESCENG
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
	'019'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DYZ_SERNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Dc.Cli'															, ; //X3_TITULO
	'Serie Dc.Cli'															, ; //X3_TITSPA
	'Cust Dc Serl'															, ; //X3_TITENG
	'Serie Docto. Cliente'													, ; //X3_DESCRIC
	'Serie Docto. Cliente'													, ; //X3_DESCSPA
	'Customer Bill Serial'													, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DYZ_CODCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]   												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cliente'																, ; //X3_TITULO
	'Cliente'																, ; //X3_TITSPA
	'Customer'																, ; //X3_TITENG
	'Cod.Cliente'															, ; //X3_DESCRIC
	'Cod.Cliente'															, ; //X3_DESCSPA
	'Customer Code'															, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DYZ_LOJCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1]		    										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Cliente'														, ; //X3_TITULO
	'Tienda Clien'														, ; //X3_TITSPA
	'Customer Shp'														, ; //X3_TITENG
	'Loja Cliente'														, ; //X3_DESCRIC
	'Tienda Cliente'														, ; //X3_DESCSPA
	'Customer Shop'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DYZ_NOMCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_NOME")[1]								  					, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Cliente'															, ; //X3_TITULO
	'Nombre Clien'															, ; //X3_TITSPA
	'Customer Nam'															, ; //X3_TITENG
	'Nome Cliente'															, ; //X3_DESCRIC
	'Nombre Cliente'														, ; //X3_DESCSPA
	'Customer Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CODCLI+DYZ->DYZ_LOJCLI,"A1_NOME")', ; //X3_RELACAO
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
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CODCLI+DYZ->DYZ_LOJCLI,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DYZ_QTDVOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd. Volumes'															, ; //X3_TITULO
	'Ctd.Volumen.'															, ; //X3_TITSPA
	'Qty Volumes'															, ; //X3_TITENG
	'Qtde de Volumes'														, ; //X3_DESCRIC
	'Ctde de Volumenes'														, ; //X3_DESCSPA
	'Qty Volumes'															, ; //X3_DESCENG
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DYZ_CLIREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]  												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Remente'																, ; //X3_TITULO
	'Remitente'																, ; //X3_TITSPA
	'Sender'																, ; //X3_TITENG
	'Remetente'																, ; //X3_DESCRIC
	'Remitente'																, ; //X3_DESCSPA
	'Sender'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DYZ_LOJREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1]     											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Remet.'															, ; //X3_TITULO
	'Tienda Remit'															, ; //X3_TITSPA
	'Sender Shop'															, ; //X3_TITENG
	'Loja Remetente'														, ; //X3_DESCRIC
	'Tienda Remitente'														, ; //X3_DESCSPA
	'Sender Shop'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DYZ_NOMREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_NOME")[1]	    											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Remet.'															, ; //X3_TITULO
	'Nombre Remit'															, ; //X3_TITSPA
	'Sender Name'															, ; //X3_TITENG
	'Nome Remetente'														, ; //X3_DESCRIC
	'Nombre Remitente'														, ; //X3_DESCSPA
	'Sender Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CLIREM+DYZ->DYZ_LOJREM,"A1_NOME")', ; //X3_RELACAO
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
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CLIREM+DYZ->DYZ_LOJREM,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DYZ_CLIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]  												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Destinatario'														, ; //X3_TITULO
	'Destinatario'														, ; //X3_TITSPA
	'Addressee'															, ; //X3_TITENG
	'Cliente Destinatario'												, ; //X3_DESCRIC
	'Cliente Destinatario'												, ; //X3_DESCSPA
	'Addressee Customer'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DYZ_LOJDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1] 												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Dest.'															, ; //X3_TITULO
	'Tienda Dest.'															, ; //X3_TITSPA
	'Trgt Shop'																, ; //X3_TITENG
	'Loja Destinatario'														, ; //X3_DESCRIC
	'Tienda Destinatario'													, ; //X3_DESCSPA
	'Addressee Shop'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DYZ_NOMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_NOME")[1] 												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Dest.'															, ; //X3_TITULO
	'Nombre Dest.'															, ; //X3_TITSPA
	'Trgt Name'																, ; //X3_TITENG
	'Nome Destinatario'														, ; //X3_DESCRIC
	'Nombre Destinatario'													, ; //X3_DESCSPA
	'Addressee Name'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CLIDES+DYZ->DYZ_LOJDES,"A1_NOME")', ; //X3_RELACAO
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
	'Posicione("SA1",1,xFilial("SA1")+DYZ->DYZ_CLIDES+DYZ->DYZ_LOJDES,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DYZ_FILCON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Concilia'															, ; //X3_TITULO
	'Suc.Concilia'															, ; //X3_TITSPA
	'Reconc. Brch'															, ; //X3_TITENG
	'Filial de Conciliação'													, ; //X3_DESCRIC
	'Sucursal de Conciliacion'												, ; //X3_DESCSPA
	'Reconciliation Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DYZ_NUMCON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nr.Concilia'															, ; //X3_TITULO
	'Nr.Concilia'															, ; //X3_TITSPA
	'Reconc. Nr.'															, ; //X3_TITENG
	'Numero da Conciliação'													, ; //X3_DESCRIC
	'Numero de Conciliacion'												, ; //X3_DESCSPA
	'Reconciliation Number'													, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'DYZ_DATCON'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Concilia'															, ; //X3_TITULO
	'Fc Concilia'															, ; //X3_TITSPA
	'Reconc. Dt'															, ; //X3_TITENG
	'Data Concilição'														, ; //X3_DESCRIC
	'Fecha Conciliacion'													, ; //X3_DESCSPA
	'Reconciliation Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'DYZ_STACON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'St Concilia'															, ; //X3_TITULO
	'Est Concilia'															, ; //X3_TITSPA
	'Reconc St'																, ; //X3_TITENG
	'Status Conciliação'													, ; //X3_DESCRIC
	'Estatus Conciliacion'													, ; //X3_DESCSPA
	'Reconciliation Status'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12345")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Pendente;2=Localizado;3=Conciliado;4=Conciliado Item;5=Encerrado'	, ; //X3_CBOX
	'1=Pendiente;2=Localizado;3=Conciliado;4=Conciliado Item;5=Finalizado'		, ; //X3_CBOXSPA
	'1=Pending;2=Localized;3=Reconciled;4=Reconciled Item;5=Closed'			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'DYZ_QTDCON'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Concilia'															, ; //X3_TITULO
	'Ctd.Concilia'															, ; //X3_TITSPA
	'Reconc. Qty'															, ; //X3_TITENG
	'Qtde Conciliação'														, ; //X3_DESCRIC
	'Ctd Conciliacion'														, ; //X3_DESCSPA
	'Reconciliation Qty'													, ; //X3_DESCENG
	'@E 99,999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'DYZ_CODMTC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Mot.Con'															, ; //X3_TITULO
	'Cod.Mot.Con'															, ; //X3_TITSPA
	'Con Reas Cod'															, ; //X3_TITENG
	'Cod. Motivo Conciliação'												, ; //X3_DESCRIC
	'Cod. Motivo Conciliacion'												, ; //X3_DESCSPA
	'Reconciliation Reason Cod'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DYY",M->DYZ_CODMTC) .And. TMSA541Vld()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DYY'																	, ; //X3_F3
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
	'TMSA541Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD	

aAdd( aSX3, { ;
	'DYZ'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'DYZ_DESMTC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des.Mot.Conc'															, ; //X3_TITULO
	'Des.Mot.Conc'															, ; //X3_TITSPA
	'Conc Reas De'															, ; //X3_TITENG
	'Descrição Motivo Concilia'												, ; //X3_DESCRIC
	'Descrip. Mot.Conciliacion'												, ; //X3_DESCSPA
	'Reconc Reason Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Iif(Altera,' + SIMPLES + '' + SIMPLES + ',Posicione(' + DUPLAS  + 'DYY' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'DYY' + DUPLAS  + ')+DYZ->DYZ_CODMTC,' + DUPLAS  + 'DYY_DESCRI' + DUPLAS  + '))', ; //X3_RELACAO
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
	'Posicione("DYY",1,xFilial("DYY")+DYZ->DYZ_CODMTC,"DYY_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
//Alteração de usado para não usado dos campos DUU_STACON e DUU_NUMCON
cUsado	:= Posicione( "SX3", 2, 'DUU_FILIAL', 'X3_USADO' )

dbSelectArea("SX3")       

DbSetOrder(2) //CAMPO

If SX3->(DbSeek("DUU_STACON"))
	
//
// Campos Tabela DUU
//
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO														, ; //X3_ARQUIVO
		SX3->X3_ORDEM															, ; //X3_ORDEM
		SX3->X3_CAMPO															, ; //X3_CAMPO
		SX3->X3_TIPO															, ; //X3_TIPO
		SX3->X3_TAMANHO														, ; //X3_TAMANHO
		SX3->X3_DECIMAL														, ; //X3_DECIMAL
		SX3->X3_TITULO														, ; //X3_TITULO
		SX3->X3_TITSPA														, ; //X3_TITSPA
		SX3->X3_TITENG														, ; //X3_TITENG
		SX3->X3_DESCRIC														, ; //X3_DESCRIC
		SX3->X3_DESCSPA														, ; //X3_DESCSPA
		SX3->X3_DESCENG														, ; //X3_DESCENG
		SX3->X3_PICTURE														, ; //X3_PICTURE
		SX3->X3_VALID															, ; //X3_VALID
		cUsado																	, ; //X3_USADO
		SX3->X3_RELACAO														, ; //X3_RELACAO
		SX3->X3_F3																, ; //X3_F3
		SX3->X3_NIVEL															, ; //X3_NIVEL
		SX3->X3_RESERV														, ; //X3_RESERV
		SX3->X3_CHECK															, ; //X3_CHECK
		SX3->X3_TRIGGER														, ; //X3_TRIGGER
		SX3->X3_PROPRI														, ; //X3_PROPRI
		SX3->X3_BROWSE														, ; //X3_BROWSE
		SX3->X3_VISUAL														, ; //X3_VISUAL
		SX3->X3_CONTEXT														, ; //X3_CONTEXT
		SX3->X3_OBRIGAT														, ; //X3_OBRIGAT
		SX3->X3_VLDUSER														, ; //X3_VLDUSER
		SX3->X3_CBOX															, ; //X3_CBOX
		SX3->X3_CBOXSPA														, ; //X3_CBOXSPA
		SX3->X3_CBOXENG														, ; //X3_CBOXENG
		SX3->X3_PICTVAR														, ; //X3_PICTVAR
		SX3->X3_WHEN															, ; //X3_WHEN
		SX3->X3_INIBRW														, ; //X3_INIBRW
		SX3->X3_GRPSXG														, ; //X3_GRPSXG	
		SX3->X3_FOLDER														, ; //X3_FOLDER
		SX3->X3_PYME															, ; //X3_PYME	
		SX3->X3_ORTOGRA														, ; //X3_ORTOGRA		
		SX3->X3_IDXFLD														} ) //X3_IDXFLD
		
Endif

If SX3->(DbSeek("DUU_NUMCON"))
	
//
// Campos Tabela DUU
//
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO														, ; //X3_ARQUIVO
		SX3->X3_ORDEM															, ; //X3_ORDEM
		SX3->X3_CAMPO															, ; //X3_CAMPO
		SX3->X3_TIPO															, ; //X3_TIPO
		SX3->X3_TAMANHO														, ; //X3_TAMANHO
		SX3->X3_DECIMAL														, ; //X3_DECIMAL
		SX3->X3_TITULO														, ; //X3_TITULO
		SX3->X3_TITSPA														, ; //X3_TITSPA
		SX3->X3_TITENG														, ; //X3_TITENG
		SX3->X3_DESCRIC														, ; //X3_DESCRIC
		SX3->X3_DESCSPA														, ; //X3_DESCSPA
		SX3->X3_DESCENG														, ; //X3_DESCENG
		SX3->X3_PICTURE														, ; //X3_PICTURE
		SX3->X3_VALID															, ; //X3_VALID
		cUsado																	, ; //X3_USADO
		SX3->X3_RELACAO														, ; //X3_RELACAO
		SX3->X3_F3																, ; //X3_F3
		SX3->X3_NIVEL															, ; //X3_NIVEL
		SX3->X3_RESERV														, ; //X3_RESERV
		SX3->X3_CHECK															, ; //X3_CHECK
		SX3->X3_TRIGGER														, ; //X3_TRIGGER
		SX3->X3_PROPRI														, ; //X3_PROPRI
		SX3->X3_BROWSE														, ; //X3_BROWSE
		SX3->X3_VISUAL														, ; //X3_VISUAL
		SX3->X3_CONTEXT														, ; //X3_CONTEXT
		SX3->X3_OBRIGAT														, ; //X3_OBRIGAT
		SX3->X3_VLDUSER														, ; //X3_VLDUSER
		SX3->X3_CBOX															, ; //X3_CBOX
		SX3->X3_CBOXSPA														, ; //X3_CBOXSPA
		SX3->X3_CBOXENG														, ; //X3_CBOXENG
		SX3->X3_PICTVAR														, ; //X3_PICTVAR
		SX3->X3_WHEN															, ; //X3_WHEN
		SX3->X3_INIBRW														, ; //X3_INIBRW
		SX3->X3_GRPSXG														, ; //X3_GRPSXG	
		SX3->X3_FOLDER														, ; //X3_FOLDER
		SX3->X3_PYME															, ; //X3_PYME	
		SX3->X3_ORTOGRA														, ; //X3_ORTOGRA		
		SX3->X3_IDXFLD														} ) //X3_IDXFLD
		
Endif


Return(aSX3)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SX7()
Local aSX7      := {}

//
// Campo DIP_FILRSP
//
aAdd( aSX7, { ;
	'DIP_FILRSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'FWFilialName(,M->DIP_FILRSP)'											, ; //X7_REGRA
	'DIP_NOMFIL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DUU_CODMTC
//
aAdd( aSX7, { ;
	'DUU_CODMTC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DYY->DYY_DESCRI'														, ; //X7_REGRA
	'DUU_DESMTC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DYY'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DYY')+M->DUU_CODMTC"											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DUU_CODMTC)'													} ) //X7_CONDIC

//
// Campo DUU_CODRSP
//
aAdd( aSX7, { ;
	'DUU_CODRSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DYW->DYW_DESCRI'														, ; //X7_REGRA
	'DUU_DESRSP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DYW'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DYW')+M->DUU_CODRSP"											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DUU_CODRSP)'													} ) //X7_CONDIC

//
// Campo DYZ_CODMTC
//
aAdd( aSX7, { ;
	'DYZ_CODMTC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DYY->DYY_DESCRI'														, ; //X7_REGRA
	'DYZ_DESMTC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DYY'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DYY") + FwFldGet("DYZ_CODMTC")'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYL_CODPIC
//
aAdd( aSX7, { ;
	'DYL_CODPIC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX5->X5_DESCRI'														, ; //X7_REGRA
	'DYL_DETPIC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5")+"ET"+M->DYL_CODPIC'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return(aSX7)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SXA()
Local aSXA      := {}
	
//
// Tabela DUU
//
	
aAdd( aSXA, { ;
	'DUU'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Encerramento'															, ; //XA_DESCRIC
	'Cierre'																, ; //XA_DESCSPA
	'Closing'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI
	
aAdd( aSXA, { ;
	'DUU'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Conciliação'															, ; //XA_DESCRIC
	'Conciliacion'															, ; //XA_DESCSPA
	'Reconciliation'														, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI
	
Return(aSXA)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SXB()
Local aSXB      := {}

//
// Consulta DYW
//
aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Responsabilidades'													, ; //XB_DESCRI
	'Responsabilidades'													, ; //XB_DESCSPA
	'Responsibilities'													, ; //XB_DESCENG
	'DYW'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG	
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG	
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'														, ; //XB_DESCRI
	'Incluye Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DYW_CODRSP'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG	
	'DYW_DESCRI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG	
	'DYW_DESCRI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG	
	'DYW_CODRSP'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYW'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG	
	'DYW_CODRSP'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

//
// Consulta DYY
//
aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Motivos Conciliação'												, ; //XB_DESCRI
	'Motivos Conciliacion'												, ; //XB_DESCSPA
	'Conciliation Reasons'												, ; //XB_DESCENG
	'DYY'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG	
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'														, ; //XB_DESCRI
	'Incluye Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG	
	'01'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG	
	'DYY_CODMTC'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG	
	'DYY_DESCRI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DYY_DESCRI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG	
	'DYY_CODMTC'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DYY'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DYY_CODMTC'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	


Return(aSXB)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  13/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SX1()

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TMS541        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Aadd( aHelpPor, "Considera o conteúdo do Filtro ")
Aadd( aHelpPor, "Obrigatorio configurado na ")
Aadd( aHelpPor, "Identificação do Produto.")
Aadd( aHelpPor, "SIM - Considera somente as")
Aadd( aHelpPor, "Pendencias com Identificação de")
Aadd( aHelpPor, "Produto com Filtro Obrigatorio")
Aadd( aHelpPor, "igual a Sim.")
Aadd( aHelpPor, "NÃO - Considera somente as")
Aadd( aHelpPor, "Pendencias com Identificação de")
Aadd( aHelpPor, "Produto com Filtro Obrigatorio")
Aadd( aHelpPor, "diferente de Sim.")
Aadd( aHelpSpa, "")
Aadd( aHelpEng, "")
PutSx1( "TMA541", "01", "Considera Filtro Obrigat.?","","",;
"MV_CH1","N" ,1,0,3,"C","","","","","mv_par01","Sim","Si","Yes","","Nao","No","No","Todos","Todos","All",,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:= {}
Aadd( aHelpPor, "Através da ativação desse parâmetro")
Aadd( aHelpPor, "será possível pesquisar identificações ")
Aadd( aHelpPor, "de produtos com mesma descrição.")

Aadd( aHelpSpa, "")
Aadd( aHelpEng, "")
PutSx1( "TMA541", "02", "Pesquisa Identif. de Produtos?","","",;
"MV_CH2","N" ,1,0,1,"C","","","","","mv_par02","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

RestArea( aAreaDic )
RestArea( aArea )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171Hlp
Atualiza o Help dos Campos

@author TOTVS Protheus
@since  19/11/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171Hlp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação dos Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutHelp('PDIP_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)
								
PutHelp('PDIP_FILPND',	{'Filial Origem da Pendencia'},;
								{'Informe la sucursal de la pendencia'},;
								{'Enter Pendency Branch '},.F.)		
								
PutHelp('PDIP_NUMPND',	{'Numero da Pendencia'},;
								{'Numero de asunto pendiente'},;
								{'Pendency Number  '},.F.)
								
PutHelp('PDIP_ITEM',	{'Numero Sequencial'},;
								{'Numero secuencial'},;
								{'Sequential number'},.F.)
								
PutHelp('PDIP_FILRSP',	{'Filial Responsavel'},;
								{'Sucursal responsable'},;
								{'Responsible Branch'},.F.)
								
PutHelp('PDIP_NOMFIL',	{'Nome da Filial Responsavel'},;
								{'Nombre de la sucursal responsable'},;
								{'Responsible Branch Name'},.F.)
								
PutHelp('PDIP_PERCEN',	{'Informe o Percentual de rateio'},;
								{'Informe el Porcentaje de prorrateo'},;
								{'Enter apportionment percentage'},.F.)

PutHelp('PDTC_IDREM',	{'Identificador da Remessa'},;
								{'Identificador de la remisa'},;
								{'Shipment Identifier'},.F.)
								
PutHelp('PDUU_CODMTC',	{'Informe o Codigo do Motivo','para o Encerramento'},;
								{'Informe el Codigo del Motivo para cierre'},;
								{'Enter Code of Reason for Closing'},.F.)
								
PutHelp('PDUU_DESMTC',	{'Descrição do Motivo'},;
								{'Descripcion del motivo'},;
								{'Reason Description'},.F.)
								
PutHelp('PDUU_QTDCON',	{'Quantidade de volumes conciliados'},;
								{'Cantidad de volumenes conciliados'},;
								{'Quantity of reconciled volumes'},.F.)
								
PutHelp('PDUU_QTDSLD',	{'Quantidade de saldo de volumes','da conciliação de Sobras e Faltas'},;
								{'Cantidad de saldo de volumenes','de la conciliacion de sobras y faltas'},;
								{'Amount reconciliation balance volumes Surplus and Lacks'},.F.)
								
PutHelp('PDUU_IDRSP',	{'Identificador do Responsavel'},;
								{'Identificador del responsable'},;
								{'Identifier of Person in Charge'},.F.)
								
PutHelp('PDUU_CODRSP',	{'Informe o codigo do cadastro','de responsabilidade'},;
								{'Informe el codigo del archivo','de responsabilidad'},;
								{'Enter code of responsibility register'},.F.)
								
PutHelp('PDUU_DESRSP',	{'Descrição da Responsabilidade'},;
								{'Descripcion de la responsabilidad '},;
								{'Responsibility Description'},.F.)
								
PutHelp('PDUU_DATRSP',	{'Informe a Data Analise da Atribuição','de Responsabilidade'},;
								{'Informe la fecha analisis de la','atribucion de responsabilidad'},;
								{'Enter the Analysis Date of','Responsibility Attribution'},.F.)
								
PutHelp('PDYL_FLTOBR',	{'Indica se o tipo de identificação de','produto deve existir no filtro de','pesquisa dos itens para conciliação','de sobras e faltas.'},;
								{'Indica si el tipo de identificacion de','producto debe existir en el filtro','de busqueda de los items para','conciliacion de sobras y faltas.'},;
								{'It indicates whether the type of','identification of the product  must be','in the items search filter for','conciliation of surplus and absences.'},.F.)
								
PutHelp('PDYM_NUMNFC',	{'Numero Documento Cliente'},;
								{'Numero documento cliente'},;
								{'Customer Document Number'},.F.)
								
PutHelp('PDYM_SERNFC',	{'Serie Documento do Cliente'},;
								{'Serie documento del cliente'},;
								{'Customer Document Serial'},.F.)
								
PutHelp('PDYW_FILIAL',	{'Filial do Sistema'},;
								{'Sucursal del sistema'},;
								{'System Branch'},.F.)
								
PutHelp('PDYW_CODRSP',	{'Informe o codigo da Responsabilidade'},;
								{'Informe el codigo de la responsabilidad'},;
								{'Enter Responsibility code'},.F.)
								
PutHelp('PDYW_DESCRI',	{'Informe a descrição da','Responsabilidade'},;
								{'Informe la descripcion','de la responsabilidad '},;
								{'Enter the Responsibility description.'},.F.)
								
PutHelp('PDYY_FILIAL',	{'Filial do Sistema'},;
								{'Sucursal del sistema'},;
								{'System Branch'},.F.)
								
PutHelp('PDYY_DESCRI',	{'Informe a descrição do Motivo '},;
								{'Informe la descripcion del motivo '},;
								{'Enter reason description'},.F.)
								
PutHelp('PDYY_CODMTC',	{'Codigo do Motivo Conciliação'},;
								{'Codigo del motivo conciliacion'},;
								{'Code of Reconciliation Reason '},.F.)
								
PutHelp('PDYZ_FILIAL',	{'Filial do Sistema'},;
								{'Sucursal del sistema'},;
								{'System Branch'},.F.)
								
PutHelp('PDYZ_FILPND',	{'Informe a Filial da Pendencia'},;
								{'Informe la sucursal de la pendencia'},;
								{'Enter Pendency Branch '},.F.)
								
PutHelp('PDYZ_NUMPND',	{'Informe o numero da Pendencia'},;
								{'Informe el numero de la pendencia'},;
								{'Enter Pendency number'},.F.)
								
PutHelp('PDYZ_DATPND',	{'Data da Pendencia'},;
								{'Fecha de la pendencia'},;
								{'Pendency Date'},.F.)
								
PutHelp('PDYZ_HORPND',	{'Hora da Pendencia'},;
								{'Hora de la pendencia'},;
								{'Pendency Time'},.F.)
								
PutHelp('PDYZ_TIPPND',	{'Tipo da Pendencia'},;
								{'Tipo de pendencia'},;
								{'Type of Pendency'},.F.)
								
PutHelp('PDYZ_DESPND',	{'Descrição da Pendencia'},;
								{'Descripcion de la pendencia'},;
								{'Pending description'},.F.)
								
PutHelp('PDYZ_CODOCO',	{'Codigo da Ocorrencia'},;
								{'Codigo de la ocurrencia '},;
								{'Occurrence Code'},.F.)
								
PutHelp('PDYZ_DESOCO',	{'Descrição da Ocorrencia'},;
								{'Descripcion de la ocurrencia'},;
								{'Occurrence description'},.F.)
								
PutHelp('PDYZ_QTDOCO',	{'Quantidade de Volumes na Ocorrencia'},;
								{'Cantidad de volumenes en la ocurrencia'},;
								{'Amount of occurrence volumes'},.F.)
								
PutHelp('PDYZ_FILORI',	{'Filial de Origem da Viagem'},;
								{'Sucursal de origen del viaje'},;
								{'Trip Source Branch.'},.F.)
								
PutHelp('PDYZ_VIAGEM',	{'Numero da Viagem'},;
								{'Numero del viaje'},;
								{'Trip Number'},.F.)
								
PutHelp('PDYZ_FILDOC',	{'Filial do Documento'},;
								{'Sucursal del documento '},;
								{'Document Branch'},.F.)
								
PutHelp('PDYZ_DOC',	{'Numero Documento de Transporte'},;
								{'Numero documento de transporte'},;
								{'Number of Transport Document '},.F.)
								
PutHelp('PDYZ_SERIE',	{'Serie do Documento de Transporte'},;
								{'Serie del documento de transporte'},;
								{'Series of Transport Document'},.F.)
								
PutHelp('PDYZ_NUMNFC',	{'Doc.Cliente'},;
								{'Doc.Cliente '},;
								{'Customer Doc'},.F.)
								
PutHelp('PDYZ_SERNFC',	{'Serie Docto. Cliente'},;
								{'Serie Docto. Cliente'},;
								{'Customer Doc. Series'},.F.)
								
PutHelp('PDYZ_CODCLI',	{'Codigo do Cliente'},;
								{'Codigo del cliente '},;
								{'Customer Code '},.F.)
								
PutHelp('PDYZ_LOJCLI',	{'Loja do Cliente'},;
								{'Tienda del cliente'},;
								{'Customer Store'},.F.)
								
PutHelp('PDYZ_NOMCLI',	{'Nome do Cliente'},;
								{'Nombre del cliente'},;
								{'Customers Name'},.F.)
								
PutHelp('PDYZ_QTDVOL',	{'Quantidade de Volumes'},;
								{'Cantidad de volumenes '},;
								{'Amount of volumes'},.F.)
								
PutHelp('PDYZ_CLIREM',	{'Codigo Cliente Remetente'},;
								{'Codigo Cliente remitente'},;
								{'Code of Sender Customer'},.F.)
								
PutHelp('PDYZ_LOJREM',	{'Loja Cliente Remetente'},;
								{'Tienda del Cliente remitente.'},;
								{'Store of Sender Customer'},.F.)
								
PutHelp('PDYZ_NOMREM',	{'Nome Cliente Remetente'},;
								{'Nombre Cliente remitente.'},;
								{'Name of Sender Customer'},.F.)								

PutHelp('PDYZ_CLIDES',	{'Cliente Destinatario'},;
								{'Cliente destinatario '},;
								{'Recipient Customer'},.F.)
								
PutHelp('PDYZ_LOJDES',	{'Loja do Destinatario'},;
								{'Tienda del destinatario'},;
								{'Customer Store'},.F.)
								
PutHelp('PDYZ_NOMDES',	{'Nome do Destinatario'},;
								{'Nombre del destinatario'},;
								{'Name of Recipient'},.F.)
								
PutHelp('PDYZ_FILCON',	{'Filial da Concilicao'},;
								{'Sucursal de la conciliacion'},;
								{'Reconciliation Branch'},.F.)
								
PutHelp('PDYZ_NUMCON',	{'Numero da Conciliação'},;
								{'Numero de la conciliacion'},;
								{'Reconciliation Number'},.F.)

PutHelp('PDYZ_DATCON',	{'Data de Conciliação'},;
								{'Fecha de conciliacion'},;
								{'Conciliation date'},.F.)
								
PutHelp('PDYZ_STACON',	{'Status da conciliação'},;
								{'Estatus de la conciliacion'},;
								{'Conciliation status'},.F.)
								
PutHelp('PDYZ_QTDCON',	{'Informe a quantidade a ser conciliada.'},;
								{'Informe la cantidad que se conciliara.'},;
								{'Enter amount to be conciliated.'},.F.)
								
PutHelp('PDYZ_CODMTC',	{'Codigo do Motivo da Conciliação'},;
								{'Codigo del motivo de la conciliacion'},;
								{'Code of the Conciliation Reason '},.F.)
								
PutHelp('PDYZ_DESMTC',	{'Descrição do Motivo da Conciliação'},;
								{'Descripcion del motivo de la conciliacion'},;
								{'Conciliation Reason Description'},.F.)
								
PutHelp('PDV4_IDPRD',	{'Identificação do Produto para','Pendencias do Tipo Sobra e Falta'},;
								{'Identificacion del producto para','pendencias del tipo sobra y falta'},;
								{'Product Identification for Pendencies','of Type Surplus and Absence'},.F.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS171SX6 º Autor ³ TOTVS Protheus     º Data ³  03/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS171SX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS171SX6()
Local aSX6      := {}

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSCOSB", Len( SX6->X6_VAR ) ) ) )	
	aAdd( aSX6, { ;
		Space( Len( SX6->X6_FIL ) )											, ; //X6_FIL
		'MV_TMSCOSB'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Define se deverá ser informado a Identificação do'				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'Produto para Conciliação de Sobras e Faltas'						, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'0=Não Utiliza,1=Obrigatório,2=Não Obrigatório'					, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'0'																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf

Return aClone( aSX6 )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS171SX5
Função para transferir os dados da tabela DW para a tabela ET do SX5.
@author TOTVS Protheus
@since  09/10/2015
@obs    Ajuste realizado devido a troca da utilizcao das tabelas.
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS171SX5()

Local aSX5 := {}

If SX5->(dbSeek(FwxFilial('SX5')+'DW'))

	While SX5->(!Eof() .And. SX5->X5_TABELA == 'DW' )
		Aadd(aSX5,{"ET",;			
			SX5->X5_CHAVE,;
			SX5->X5_DESCRI,;
			SX5->X5_DESCSPA,;
			SX5->X5_DESCENG})
		SX5->(dbSkip())
	End
	
EndIf

Return aSX5
#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R194
Atualizações referente XXXXXXXXXXXXXXXXXXXXXX PL XX

@author TOTVS Protheus
@since  27/05/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R194()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }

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
// aRet[08] - Array com os dados SX6 
//------------------------------------------------------------------------


TMS11R194Des()

aRet[1] := TMS194SX2()
aRet[2] := TMS194SIX()
aRet[3] := TMS194SX3()
aRet[5] := TMS194SX7()
aRet[7] := TMS194SXB()


TMS194Sx1()
TMS194HLP()

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Fun‡…o    ³TMS194SX2 ³ Autor ³Leandro Paulino        ³ Data ³ 27.05.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do  SX2                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS194SX2()


//-- Executado a partir do TMSP11R1, apos a criacao dos novos campos da tabelas DDK E DDL
Local cPath	   	:= ''
Local cEmpr	   	:= ''
Local aSx2	       := {}
Local lAtuChvUni 	:= .F.
Local cSX2Unico	:= ''

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DDK_FILCAR" ) )  .And. SX3->( MsSeek( "DDK_CARREG" ) )  .And.  SX3->( MsSeek( "DDK_VERSAO" ) ) 
	lAtuChvUni:= .T.
EndIf

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

cSx2Unico := 'DDK_FILIAL+DDK_FILCAR+DDK_CARREG+DDK_VERSAO'
SX2->(dbSetOrder(1))
If SX2->(dbSeek("DDK"))
	If lAtuChvUni
		If !(Alltrim(SX2->X2_UNICO)) $ cSx2Unico
			RecLock("SX2",.F.)
			SX2->X2_UNICO := cSx2Unico	
			MsUnLock()
		EndIf
	Else
		If AllTrim(SX2->X2_UNICO) $ cSx2Unico
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DDK_FILIAL+DDK_FILORI+DDK_VIAGEM+DDK_CODVEI+DDK_VEICAR'	
			MsUnLock()
		EndIf
	EndIf	
Else
	//
	// Tabela DDK
	//
	aAdd( aSX2, { ;
		'DDK'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'DDK'+cEmpr																, ; //X2_ARQUIVO
		'Carreg.Grafico'														, ; //X2_NOME
		'Carg.Grafico'															, ; //X2_NOMESPA
		'Graphic Load'															, ; //X2_NOMEENG
		0																		,;  //X2_DELET		
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'DDK_FILIAL+DDK_FILCAR+DDK_CARREG+DDK_VERSAO'							, ; //X2_UNICO
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		43																		} ) //X2_MODULO
	
EndIf

lAtuChvUni := .F.
DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DDL_FILCAR" ) )  .And. SX3->( MsSeek( "DDL_CARREG" ) )  .And.  SX3->( MsSeek( "DDL_VERSAO" ) ) 
	lAtuChvUni:= .T.
EndIf
cSx2Unico := 'DDL_FILIAL+DDL_FILCAR+DDL_CARREG+DDL_VERSAO+DDL_UNITIZ+DDL_CODANA+DDL_CODPOS'

If SX2->(dbSeek("DDL"))
	If lAtuChvUni
		If !(AllTrim(SX2->X2_UNICO)) $ cSx2Unico 
			RecLock("SX2",.F.)
			SX2->X2_UNICO := cSx2Unico	
			MsUnLock()
		EndIf
	Else
		If AllTrim(SX2->X2_UNICO) $ cSx2Unico
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DDL_FILIAL+DDL_FILORI+DDL_VIAGEM+DDL_CODVEI+DDL_UNITIZ+DDL_CODANA+DDL_CODPOS'	
			MsUnLock()
		EndIf
	EndIf
Else
	aAdd( aSX2, { ;
		'DDL'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'DDL'+cEmpr																, ; //X2_ARQUIVO
		'Itens Carreg.Grafico'													, ; //X2_NOME
		'Items Carg.Grafico'													, ; //X2_NOMESPA
		'Graphic Load Items'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'DDL_FILIAL+DDL_FILCAR+DDL_CARREG+DDL_VERSAO+DDL_UNITIZ+DDL_CODANA+DDL_CODPOS', ; //X2_UNICO
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		43																		} ) //X2_MODULO
EndIf

lAtuChvUni := .F.
DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DTA_CODANA" ) )  .And. SX3->( MsSeek( "DTA_UNITIZ" ) ) 
	lAtuChvUni:= .T.
EndIf
cSx2Unico := 'DTA_FILIAL+DTA_FILDOC+DTA_DOC+DTA_SERIE+DTA_UNITIZ+DTA_CODANA+DTA_FILORI+DTA_VIAGEM'
If SX2->(dbSeek("DTA"))	
	If lAtuChvUni 
		If !AllTrim(SX2->X2_UNICO) $ cSx2Unico 
			RecLock("SX2",.F.)
			SX2->X2_UNICO := cSx2Unico	
			MsUnLock()
		EndIf
	ElseIf AllTrim(SX2->X2_UNICO) $ cSx2Unico
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'DTA_FILIAL+DTA_FILDOC+DTA_DOC+DTA_SERIE+DTA_FILORI+DTA_VIAGEM'	
		MsUnLock()
	EndIf	
EndIf

//--Verifica se a tabela DUH foi atualizada sem a existencia dos campos DUH_CODANA e DUH_UNITIZ
lAtuChvUni := .F.
DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DUH_CODANA" ) )  .And. SX3->( MsSeek( "DUH_UNITIZ" ) ) 
	lAtuChvUni:= .T.
EndIf	
cSx2Unico := 'DUH_FILIAL+DUH_FILORI+DUH_NUMNFC+DUH_SERNFC+DUH_CLIREM+DUH_LOJREM+DUH_CODPRO+DUH_LOCAL+DUH_LOCALI+DUH_UNITIZ+DUH_CODANA' 
If SX2->(dbSeek("DUH"))
	If lAtuChvUni
		If !AllTrim(SX2->X2_UNICO) $ cSx2Unico 
			RecLock("SX2",.F.)
			SX2->X2_UNICO := cSx2Unico	
			MsUnLock()
		EndIf
	ElseIf AllTrim(SX2->X2_UNICO) $ cSx2Unico
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'DUH_FILIAL+DUH_FILORI+DUH_NUMNFC+DUH_SERNFC+DUH_CLIREM+DUH_LOJREM+DUH_CODPRO+DUH_LOCAL+DUH_LOCALI'
		MsUnLock()
	EndIf
EndIf          
        
          
Return aSx2

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R194
Retorna a Descrição do Update

@author TOTVS Protheus
@since  27/05/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------

Function TMS194SX3()
Local aSX3    	:= {}
Local cOrdem		:= ''
Local cOrdemOld	:= ''

//
// Campos Tabela DDK
//
SX3->(dbSetorder(1))



aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDK_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del sistema'												, ; //X3_DESCSPA
	'System Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDK_FILCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Carreg.'															, ; //X3_TITULO
	'Suc.Carg.'																, ; //X3_TITSPA
	'Loading Brch'															, ; //X3_TITENG
	'Filial Carreg.Grafico'													, ; //X3_DESCRIC
	'Sucursal Carg.Grafico'													, ; //X3_DESCSPA
	'Graph Loading Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	'cFilAnt'																, ; //X3_RELACAO
	'DDK'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDK_CARREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Crg.Grf.'															, ; //X3_TITULO
	'Num.Crg.Grf.'															, ; //X3_TITSPA
	'Grf Crg Nr.'															, ; //X3_TITENG
	'Num. Carregamento Grafico'												, ; //X3_DESCRIC
	'Num. Cargamento Grafico'												, ; //X3_DESCSPA
	'Graphic Loading Nr.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'T215Versao(1)'															, ; //X3_RELACAO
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
	'TMSA215Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDK_VERSAO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versão'																, ; //X3_TITULO
	'Version'																, ; //X3_TITSPA
	'Version'																, ; //X3_TITENG
	'Versão do Carreg.Grafico'												, ; //X3_DESCRIC
	'Version del Carg.Grafic'												, ; //X3_DESCSPA
	'Graph Loading Version'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'T215Versao(2)'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'TMSA215Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDK_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc.Origen'															, ; //X3_TITSPA
	'Orig Branch'															, ; //X3_TITENG
	'Filial de Origem'													, ; //X3_DESCRIC
	'Sucursal de origen'													, ; //X3_DESCSPA
	'Origin Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. Tmsa215Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO	
	''																		, ; //X3_RELACAO
	'DTQ1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV													, ; //X3_RESERV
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
	'TMSA215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDK_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTQ_VIAGEM')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Viagem do Carregamento'												, ; //X3_DESCRIC
	'Viaje de Cargamento'												, ; //X3_DESCSPA
	'Load Trip'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. Tmsa215Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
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
	'TMSA215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDK_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'														, ; //X3_TITSPA
	'Vehc.Code'															, ; //X3_TITENG
	'Codigo do Veiculo'													, ; //X3_DESCRIC
	'Codigo del vehiculo'												, ; //X3_DESCSPA
	'Vehicle Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSA215Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
	'T215Versao(3)'														, ; //X3_RELACAO
	'DI2'																	, ; //X3_F3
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDK_CODRB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.1o.Reboq'														, ; //X3_TITULO
	'Cod.1o.Remol'														, ; //X3_TITSPA
	'1stTTruckCod'														, ; //X3_TITENG
	'Codigo do 1o.Reboque'												, ; //X3_DESCRIC
	'Codigo del 1o.Remolque'												, ; //X3_DESCSPA
	'First Tow Truch Code'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDK_CODRB2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.2o.Reboq'														, ; //X3_TITULO
	'Cod.2o.Remol'														, ; //X3_TITSPA
	'2ndTTruckCod'														, ; //X3_TITENG
	'Codigo do 2o.Reboque'												, ; //X3_DESCRIC
	'Codigo del 2o.Remolque'												, ; //X3_DESCSPA
	'Sec. Tow Truch Code'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGTC
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDK_VEICAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vei.Carreg.'															, ; //X3_TITULO
	'Vehi.cargam'															, ; //X3_TITSPA
	'Load Vl'																, ; //X3_TITENG
	'Veiculo do Carregamento'											, ; //X3_DESCRIC
	'Vehiculo del cargamento'											, ; //X3_DESCSPA
	'Load Vehicle'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Veiculo;1=1ºReboque;2=2ºReboque'								, ; //X3_CBOX
	'0=Vehiculo;1=1ºRemolque;2=2ºRemolque'								, ; //X3_CBOXSPA
	'0=Vehicle;1=1stTowTruck;2=2nd TowTruck'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Tmsa215Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDK_UNITIZ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DCO_UNITIZ')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unitizador'															, ; //X3_TITULO
	'Unitizador'															, ; //X3_TITSPA
	'Unitizer'																, ; //X3_TITENG
	'Codigo do Unitizador'												, ; //X3_DESCRIC
	'Codigo del Unitizador'												, ; //X3_DESCSPA
	'Unitizer Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. (ExistCpo("DC1") .And. TMSA215VLD())'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUH1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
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
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME
aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDK_FILDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Destino'															, ; //X3_TITULO
	'Suc.Destino'															, ; //X3_TITSPA
	'Target Brch'															, ; //X3_TITENG
	'Fil.Dest.Carreg.Grafico'											, ; //X3_DESCRIC
	'Suc.Dest.Carg.Grafico'												, ; //X3_DESCSPA
	'Graph Loading Target Brch'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLB'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDK_DATCAR'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Carreg.'														, ; //X3_TITULO
	'Fecha Carg.'															, ; //X3_TITSPA
	'Loading Date'														, ; //X3_TITENG
	'Data do Carreg.Grafico'												, ; //X3_DESCRIC
	'Fecha del Carg.Grafico'												, ; //X3_DESCSPA
	'Graph Loading Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'dDataBase'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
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
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDK_HORCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Carreg.'															, ; //X3_TITULO
	'Hora Carg.'															, ; //X3_TITSPA
	'Loading Tm'															, ; //X3_TITENG
	'Hora do Carreg.Grafico'												, ; //X3_DESCRIC
	'Hora del Carg.Grafico'													, ; //X3_DESCSPA
	'Graph Loading Time'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TmsA215Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Iif(Inclui,Left(StrTran(Time(),":",""),4),DDK->DDK_HORCAR)'			, ; //X3_RELACAO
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
	'Tmsa215Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DDK_DTFCAR'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Fim Carre'														, ; //X3_TITULO
	'Fc.Fin Carg'															, ; //X3_TITSPA
	'Load End Dt'															, ; //X3_TITENG
	'Data Fim carregamento'												, ; //X3_DESCRIC
	'Fecha Fin cargamento'												, ; //X3_DESCSPA
	'Load End Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	'Tmsa215Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DDK_HRFCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Carre'														, ; //X3_TITULO
	'Hr.Fin Carg'															, ; //X3_TITSPA
	'Load End Tim'														, ; //X3_TITENG
	'Hora Fim do Carregamento'											, ; //X3_DESCRIC
	'Hora Fin de Cargamento'												, ; //X3_DESCSPA
	'Load End Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME



aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDK_RESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Resp.Carreg.'														, ; //X3_TITULO
	'Resp.Carg.'															, ; //X3_TITSPA
	'Loading Resp'														, ; //X3_TITENG
	'Responsável Carregamento'											, ; //X3_DESCRIC
	'Responsable Cargamiento'											, ; //X3_DESCSPA
	'Loading Responsible'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("DAU")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DAU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DDK_NOMRCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_NOME')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Res.Car'														, ; //X3_TITULO
	'Nom. Res.Car'														, ; //X3_TITSPA
	'Ldng Resp Nm'														, ; //X3_TITENG
	'Nome Resp.Carregamento'												, ; //X3_DESCRIC
	'Nombre Resp.Cargamento'												, ; //X3_DESCSPA
	'Loading Resp Name'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'If(Inclui,"",Posicione("DAU",1,FwxFilial("DAU")+DDK->DDK_RESCAR,"DAU_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DDK_DATDSC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Descarreg'														, ; //X3_TITULO
	'Fc.Descargam'														, ; //X3_TITSPA
	'Unloading Dt'														, ; //X3_TITENG
	'Data do Descarregamento'											, ; //X3_DESCRIC
	'Fecha del Descargamiento'											, ; //X3_DESCSPA
	'Unloading Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DDK_HORDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Descarreg'														, ; //X3_TITULO
	'Hr.Descarg'															, ; //X3_TITSPA
	'Unloading Tm'														, ; //X3_TITENG
	'Hora do Descarregamento'											, ; //X3_DESCRIC
	'Hora del Descargamiento'											, ; //X3_DESCSPA
	'Unloading Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DDK_RESDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Resp.Descar.'														, ; //X3_TITULO
	'Resp.Descar.'														, ; //X3_TITSPA
	'Unloading Re'														, ; //X3_TITENG
	'Respons. Descarregamento'											, ; //X3_DESCRIC
	'Respons. Descargamiento'											, ; //X3_DESCSPA
	'Unloading Respons.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("DAU")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DAU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DDK_NOMRDS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_NOME')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Resp.Ds'														, ; //X3_TITULO
	'Nom. Resp.Ds'														, ; //X3_TITSPA
	'Ds Resp Name'														, ; //X3_TITENG
	'Nome Resp.Descarregamento'											, ; //X3_DESCRIC
	'Nombre Resp.Descargamient'											, ; //X3_DESCSPA
	'Unloading Resp Name'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'If(Inclui,"",Posicione("DAU",1,FwxFilial("DAU")+DDK->DDK_RESDSC,"DAU_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DDK_HRFDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Desca'														, ; //X3_TITULO
	'Hr.Fin Desca'														, ; //X3_TITSPA
	'Unl End Tim'															, ; //X3_TITENG
	'Hr.Fim do Descarregamento'											, ; //X3_DESCRIC
	'Hr.Fin de Descargamiento'											, ; //X3_DESCSPA
	'Unload End Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DDK_OBSERV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observacao'															, ; //X3_TITULO
	'Observacion'															, ; //X3_TITSPA
	'Note'																	, ; //X3_TITENG
	'Observacao Carreg.Grafico'											, ; //X3_DESCRIC
	'Observacion Carg.Grafic'											, ; //X3_DESCSPA
	'Graph Loading Note'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DDK_DTFDSC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Fim Desca'														, ; //X3_TITULO
	'Fc.Fin Desca'														, ; //X3_TITSPA
	'Unl End Dt'															, ; //X3_TITENG
	'Dt.Fim do Descarregamento'											, ; //X3_DESCRIC
	'Fc.Fin de Descargamiento'											, ; //X3_DESCSPA
	'Unload End Dt.'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsA215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDK'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DDK_OCPVIS'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'%Ocup.Visual'														, ; //X3_TITULO
	'%Ocup.Visual'														, ; //X3_TITSPA
	'%.Visual Occ'														, ; //X3_TITENG
	'Ocupacao Visual'														, ; //X3_DESCRIC
	'Ocupación visual'													, ; //X3_DESCSPA
	'Visual Occupation'													, ; //X3_DESCENG
	'@E 999.99'															, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'0'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

//
// Campos Tabela DDL
//
aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del sistema'												, ; //X3_DESCSPA
	'System Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDL_FILCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'FIl.Carreg.'															, ; //X3_TITULO
	'Suc.Carg.'															, ; //X3_TITSPA
	'Loading Brch'														, ; //X3_TITENG
	'Filial do Carregamento'												, ; //X3_DESCRIC
	'Sucursal de Cargamento'												, ; //X3_DESCSPA
	'Loading Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDL_CARREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Crg.Grf.'															, ; //X3_TITULO
	'Num.Crg.Grf.'															, ; //X3_TITSPA
	'Grph Ldng Nr'															, ; //X3_TITENG
	'Num. Carregamento Grafico'												, ; //X3_DESCRIC
	'Num. Cargamento Grafico'												, ; //X3_DESCSPA
	'Graph Loading Nr.'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDL_VERSAO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versão'																, ; //X3_TITULO
	'Version'																, ; //X3_TITSPA
	'Version'																, ; //X3_TITENG
	'Versão do Carreg.Grafico'											, ; //X3_DESCRIC
	'Version de Carg.Grafico'											, ; //X3_DESCSPA
	'Graphic Loading Version'											, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDL_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc.Origen'															, ; //X3_TITSPA
	'Orig Branch'															, ; //X3_TITENG
	'Filial de Origem'													, ; //X3_DESCRIC
	'Sucursal de origen'													, ; //X3_DESCSPA
	'Origin Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)				, ; //X3_USADO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME



aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDL_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTQ_VIAGEM')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Viagem do Carregamento'												, ; //X3_DESCRIC
	'Viaje de Cargamento'												, ; //X3_DESCSPA
	'Load Trip'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTQ'																	, ; //X3_F3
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDL_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'														, ; //X3_TITSPA
	'Vehc.Code'															, ; //X3_TITENG
	'Codigo do Veiculo'													, ; //X3_DESCRIC
	'Codigo del vehiculo'												, ; //X3_DESCSPA
	'Vehicle Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DA3")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDL_DESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descarregado'														, ; //X3_TITULO
	'Descargado'															, ; //X3_TITSPA
	'Discharge'															, ; //X3_TITENG
	'Unitizador descarregado?'											, ; //X3_DESCRIC
	'¿Unitizador descagado?'												, ; //X3_DESCSPA
	'Unitizer discharged?'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME



aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDL_UNITIZ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DCO_UNITIZ')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unitizador'															, ; //X3_TITULO
	'Unitizador'															, ; //X3_TITSPA
	'Unitizer'																, ; //X3_TITENG
	'Codigo do Unitizador'												, ; //X3_DESCRIC
	'Codigo del Unitizador'												, ; //X3_DESCSPA
	'Unitizer Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Tmsa215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUH'																	, ; //X3_F3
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDL_CODANA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DCO_CODANA')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.An.Unitiz'														, ; //X3_TITULO
	'Cd.An.Unitiz'														, ; //X3_TITSPA
	'Unitiz Y Cod'														, ; //X3_TITENG
	'Cod.An.do Unitizador'												, ; //X3_DESCRIC
	'Cod.An.del Unitizador'												, ; //X3_DESCSPA
	'Unitizer Previous Code'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Tmsa215Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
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
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDL_OCUPAC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Ocupacao'																, ; //X3_TITULO
	'Ocupacion'															, ; //X3_TITSPA
	'Occupation'															, ; //X3_TITENG
	'Percentual Ocupacao'												, ; //X3_DESCRIC
	'Porcentaje Ocupacion'												, ; //X3_DESCSPA
	'Occupation Perc'														, ; //X3_DESCENG
	'@E 999.99'															, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDL_FILDCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Descarga'														, ; //X3_TITULO
	'Suc Descarga'														, ; //X3_TITSPA
	'Unload Branc'														, ; //X3_TITENG
	'Filial de Descarga'													, ; //X3_DESCRIC
	'Sucursal de descarga'												, ; //X3_DESCSPA
	'Unload Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. Tmsa215Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLM'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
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
	'Tmsa215Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDL_CODPOS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Posicao'																, ; //X3_TITULO
	'Posicion'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Posicao do Unitizador'													, ; //X3_DESCRIC
	'Posicion del Unitizador'												, ; //X3_DESCSPA
	'Unitizer Status'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDL_FILDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Descarre'														, ; //X3_TITULO
	'Suc.Descarg.'														, ; //X3_TITSPA
	'Unlding Brch'														, ; //X3_TITENG
	'Fil.Descarreg.Unitizador'											, ; //X3_DESCRIC
	'Suc.Descarg.Unitizador'												, ; //X3_DESCSPA
	'Unitizing Mch Unload. Brc'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'cFilAnt'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DDL_DATCAR'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Carreg.'															, ; //X3_TITULO
	'Fecha Carg.'															, ; //X3_TITSPA
	'Loading Date'															, ; //X3_TITENG
	'Data Carreg.do Unitizador'												, ; //X3_DESCRIC
	'Fecha Carg.de Unitizador'												, ; //X3_DESCSPA
	'Unitizing Mch Loading Dat'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DDL_HORCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora do Carr'															, ; //X3_TITULO
	'Hora del Car'															, ; //X3_TITSPA
	'Ldng Time'																, ; //X3_TITENG
	'Hora Carreg.do Unitizador'												, ; //X3_DESCRIC
	'Hora Carg.del Unitizador'												, ; //X3_DESCSPA
	'Unitizing Mch Loading Tim'												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDL_DATDSC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Descarreg'														, ; //X3_TITULO
	'Fc.Descarg.'															, ; //X3_TITSPA
	'Unloading Dt'														, ; //X3_TITENG
	'Data do Desc.Unitizador'											, ; //X3_DESCRIC
	'Fecha del Desc.Unitizador'											, ; //X3_DESCSPA
	'Unitizing Mch Desc Date'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID	
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DDL_HORDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Descarreg'														, ; //X3_TITULO
	'Hr.Descarg.'															, ; //X3_TITSPA
	'Unloading Tm'														, ; //X3_TITENG
	'Hora do Descarregamento'											, ; //X3_DESCRIC
	'Hora del Descargamiento'											, ; //X3_DESCSPA
	'Unloading Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME



aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DDL_RESCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Resp.Carreg.'														, ; //X3_TITULO
	'Resp.Carg.'															, ; //X3_TITSPA
	'Loading Resp'														, ; //X3_TITENG
	'Resp Carreg. Unitizador'											, ; //X3_DESCRIC
	'Resp Carg. Unitizador'												, ; //X3_DESCSPA
	'Unitz Mch Loading Resp'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DAU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DDL_NOMRCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_NOME')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Res.Car'														, ; //X3_TITULO
	'Nom. Res.Car'														, ; //X3_TITSPA
	'Ld Res Name'															, ; //X3_TITENG
	'Nome Resp.Carreg.Unitiz.'											, ; //X3_DESCRIC
	'Nombre Resp.Carg.Unitiz.'											, ; //X3_DESCSPA
	'Unitz. Loading Resp Name'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'If(Inclui,"",Posicione("DAU",1,FwxFilial("DAU")+DDL->DDL_RESCAR,"DAU_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DDL_RESDSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Resp.Descar.'														, ; //X3_TITULO
	'Resp.Descar.'														, ; //X3_TITSPA
	'Unloading Re'														, ; //X3_TITENG
	'Resp.Descar.do Unitizador'											, ; //X3_DESCRIC
	'Resp.Descar.de Unitizador'											, ; //X3_DESCSPA
	'Unitz Mch Loading Resp'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DAU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DDL_NOMRDS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DAU_NOME')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Resp.Ds'														, ; //X3_TITULO
	'Nom. Resp.Ds'														, ; //X3_TITSPA
	'Ds Resp Name'														, ; //X3_TITENG
	'Nome Resp.Desc.Unitizador'											, ; //X3_DESCRIC
	'Nom. Resp.Desc.Unitizador'											, ; //X3_DESCSPA
	'Unitz Mch Desc Resp Name'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'If(Inclui,"",Posicione("DAU",1,FwxFilial("DAU")+DDL->DDL_RESDSC,"DAU_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDL'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DDL_OBSERV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observaçao'															, ; //X3_TITULO
	'Observacion'															, ; //X3_TITSPA
	'Note'																	, ; //X3_TITENG
	'Observaçao do Unitizador'											, ; //X3_DESCRIC
	'Observacion de Unitizador'											, ; //X3_DESCSPA
	'Unitz Mch Note'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


//////////////////////////////////////////////////////////////
// ULTIMO DO DUT                                            //
//////////////////////////////////////////////////////////////
SX3->(dbSetOrder(1))
SX3->(dbSeek('DUT'+'z',.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'DUT'
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DUT_QTUNIH"))
	
	aAdd( aSX3, { ;
		'DUT'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUT_QTUNIH'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Qtd.Uni.Hor'															, ; //X3_TITULO
		'Ctd.Uni.Hor'															, ; //X3_TITSPA
		'Hor.Uni.Qty'															, ; //X3_TITENG
		'Qtd.Unitiz.Horizontal'													, ; //X3_DESCRIC
		'Ctd.Unitiz.Horizontal'													, ; //X3_DESCSPA
		'Horizontal Unitiz. Qty'												, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'(M->DUT_CATVEI <> "2")'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		} ) //X3_PYME
	
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem		
Endif
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DUT_QTUNIV"))

	aAdd( aSX3, { ;
		'DUT'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUT_QTUNIV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Qtd.Uni.Ver.'														, ; //X3_TITULO
		'Ctd.Unit.Ver'														, ; //X3_TITSPA
		'Vert.Qty.Uni'														, ; //X3_TITENG
		'Qtd.Unitiz.Vertical'												, ; //X3_DESCRIC
		'Ctd.Unitiz.Vertical'												, ; //X3_DESCSPA
		'Vertical Unitiz. Qty'												, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'(M->DUT_CATVEI <> "2")'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		} ) //X3_PYME
EndIf

//
// Campos Tabela DUH
//

//////////////////////////////////////////////////////////////
// ULTIMO DO DUH                                            //
//////////////////////////////////////////////////////////////

SX3->(dbSetOrder(1))
SX3->(dbSeek('DUH'+'z',.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'DUH'
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem
SX3->(DbSetOrder(2))

If SX3->(!MsSeek("DUH_VERINC"))
	aAdd( aSX3, { ;
		'DUH'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUH_VERINC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Versao Inc.'															, ; //X3_TITULO
		'Version Inc.'														, ; //X3_TITSPA
		'Version Inc.'														, ; //X3_TITENG
		'Versao de Inclusao'													, ; //X3_DESCRIC
		'Version de Inclusion'												, ; //X3_DESCSPA
		'Version Of Inclusion'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		} ) //X3_PYME

EndIf

Return aSx3

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS194SIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  23/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS194SIX()
Local aSIX      := {}

//
// Tabela DDK
//
aAdd( aSIX, { ;
	'DDK'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDK_FILIAL+DDK_FILORI+DDK_VIAGEM+DDK_CODVEI+DDK_VEICAR'		, ; //CHAVE
	'Fil.Origem + Viagem + Cod.Veiculo + Vei.Carreg.'				, ; //DESCRICAO
	'Suc.Origen + Viaje + Cod.Vehiculo + Vehi.cargam'				, ; //DESCSPA
	'Orig Branch + Trip + Vehc.Code + Load Vl'						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
	'DDK'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DDK_FILIAL+DDK_FILCAR+DDK_CARREG+DDK_VERSAO'						, ; //CHAVE
	'Fil.Carreg. + Num.Crg.Grf. + Verspo'								, ; //DESCRICAO
	'Suc.Carg. + Num.Crg.Grf. + Version'								, ; //DESCSPA
	'Loading Brch + Grf Crg Nr. + Version'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela DDL
//
aAdd( aSIX, { ;
	'DDL'																						, ; //INDICE
	'1'																							, ; //ORDEM
	'DDL_FILIAL+DDL_FILORI+DDL_VIAGEM+DDL_CODVEI+DDL_UNITIZ+DDL_CODANA+DDL_CODPOS'	, ; //CHAVE
	'Fil.Origem + Viagem + Cod.Veiculo + Unitizador + Cd.An.Unitiz + Posica'			, ; //DESCRICAO
	'Suc.Origen + Viaje + Cod.Vehiculo + Unitizador + Cd.An.Unitiz + Posici'			, ; //DESCSPA
	'Orig Branch + Trip + Vehc.Code + Unitizer + Unitiz Y Cod + Status'				, ; //DESCENG
	'S'																							, ; //PROPRI
	''																							, ; //F3
	''																							, ; //NICKNAME
	'S'																							} ) //SHOWPESQ

//
// Tabela DUT
//
aAdd( aSIX, { ;
	'DUT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DUT_FILIAL+DUT_TIPVEI'												, ; //CHAVE
	'Tipo Veiculo'														, ; //DESCRICAO
	'Tipo Vehicul'														, ; //DESCSPA
	'Tp.Vehicle'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DUT'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DUT_FILIAL+DUT_DESCRI'												, ; //CHAVE
	'Descricao'															, ; //DESCRICAO
	'Descripcion'															, ; //DESCSPA
	'Description'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


Return aSiX


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS194Sx7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  23/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS194SX7()
Local aSX7      := {}

//
// Campo DDK_RESCAR
//
aAdd( aSX7, { ;
	'DDK_RESCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DAU->DAU_NOME'															, ; //X7_REGRA
	'DDK_NOMRCA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DAU'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DAU")+M->DDK_RESCAR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DDK_RESDSC
//
aAdd( aSX7, { ;
	'DDK_RESDSC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DAU->DAU_NOME'														, ; //X7_REGRA
	'DDK_NOMRDS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DAU'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DAU")+M->DDK_RESDSC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DDL_RESCAR
//
aAdd( aSX7, { ;
	'DDL_RESCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DAU->DAU_NOME'															, ; //X7_REGRA
	'DDL_NOMRCA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DAU'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DAU")+M->DDL_RESCAR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DDL_RESDSC
//
aAdd( aSX7, { ;
	'DDL_RESDSC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DAU->DAU_NOME'															, ; //X7_REGRA
	'DDL_NOMRDS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DAU'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DAU")+M->DDL_RESDSC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
//
// Campo DDK_DESCAR
//
aAdd( aSX7, { ;
	'DDL_DESCAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'IIf(M->DDL_DESCAR=="1",cFilAnt,"")'								, ; //X7_REGRA
	'DDL_FILDSC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDL_DESCAR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'IIf(M->DDL_DESCAR=="1",ddatabase,"")'								, ; //X7_REGRA
	'DDL_DATDSC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'DDL_DESCAR'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'IIf(M->DDL_DESCAR=="1",Left(StrTran(Time(),":",""),4),)'		, ; //X7_REGRA
	'DDL_HORDSC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDL_DESCAR'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'IIf(M->DDL_DESCAR=="1",DDK->DDK_RESDSC,"")'						, ; //X7_REGRA
	'DDL_RESDSC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
Return aSx7


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS194SXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  23/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS194SXB()
Local aSXB      := {}

//
// Consulta DDK
//
aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Carregamento Grafico'												, ; //XB_DESCRI
	'Carga gráfico'														, ; //XB_DESCSPA
	'Graphic Loading'														, ; //XB_DESCENG
	'DDK'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.carreg. + Num.cr'												, ; //XB_DESCRI
	'Suc.Carg. + Nº Carg'												, ; //XB_DESCSPA
	'Load Branch + Num Cr'												, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.Carreg.'															, ; //XB_DESCRI
	'Suc.Carg.'															, ; //XB_DESCSPA
	'Loading Branch'														, ; //XB_DESCENG
	'DDK_FILCAR'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Num.Crg.Grf.'														, ; //XB_DESCRI
	'Nº Carg.Gráf.'														, ; //XB_DESCSPA
	'Grph Load No.'														, ; //XB_DESCENG
	'DDK_CARREG'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Versão'																, ; //XB_DESCRI
	'Versión'																, ; //XB_DESCSPA
	'Version'																, ; //XB_DESCENG
	'DDK_VERSAO'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDK->DDK_FILCAR'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDK->DDK_CARREG'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDK->DDK_VERSAO'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDK->DDK_FILIAL == xFilial("DDK")  .AND. DDK->DDK_CODVEI == M->DTR_CODVEI .AND. Empty(DDK->DDK_FILORI) .And. Empty(DDK->DDK_VIAGEM)', ; //XB_CONTEM
	""} ) //XB_WCONTEM

//
// Consulta DCO
//
aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Unitizador Analitico'												, ; //XB_DESCRI
	'Unitizador Analitico'												, ; //XB_DESCSPA
	'Detailed Unitizer'													, ; //XB_DESCENG	
	'DCO'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DDK'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDK->DDK_VERSAO'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM


aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo Unitizador'													, ; //XB_DESCRI
	'Codigo Unitizador'													, ; //XB_DESCSPA
	'Unitizer Code'														, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo Analitico'													, ; //XB_DESCRI
	'Codigo Analitico'													, ; //XB_DESCSPA
	'Detailed Code'														, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'														, ; //XB_DESCRI
	'Incluye Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																		, ; //XB_CONTEM
	''																	} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo Unitizador'													, ; //XB_DESCRI
	'Codigo Unitizador'													, ; //XB_DESCSPA
	'Unitizer Code'														, ; //XB_DESCENG
	'DCO_UNITIZ'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo Analitico'													, ; //XB_DESCRI
	'Codigo Analitico'													, ; //XB_DESCSPA
	'Detailed Code'														, ; //XB_DESCENG
	'DCO_CODANA'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao Unitizador'												, ; //XB_DESCRI
	'Descricao Unitizador'												, ; //XB_DESCSPA
	'Descricao Unitizador'												, ; //XB_DESCENG
	'Posicione("DC1",1,FwxFilial("DC1")+DCO_UNITIZ,"DC1_DESUNI")'	, ; //XB_CONTEM
	''	} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DCO->DCO_UNITIZ'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DCO->DCO_CODANA'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DCO'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"DCO->DCO_STATUS  <> '3'"											, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

//
// Consulta DI2
//

aAdd( aSXB, { ;
	'DI2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Veiculos TMS'														, ; //XB_DESCRI
	'Vehiculo TMS'														, ; //XB_DESCSPA
	'Vehicle  TMS'														, ; //XB_DESCENG
	'DA3'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DI2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'Tmsa210Vei(.T.)'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DI2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DA3->DA3_COD'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

//Consulta DUH

aAdd( aSXB, { ;
	'DUH'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Unitizadores'														, ; //XB_DESCRI
	'Unitizadores'														, ; //XB_DESCSPA
	'Unitizers'															, ; //XB_DESCENG
	'DUH'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'Ta215Unit()'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DCO->DCO_UNITIZ'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DCO->DCO_CODANA'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Unitizadores'														, ; //XB_DESCRI
	'Unitizadores'														, ; //XB_DESCSPA
	'Unitizers'															, ; //XB_DESCENG
	'DUH'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'Ta215Unit()'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DUH1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DCO->DCO_UNITIZ'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
//
//CONSULTA DTQ1
//

aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Viagens em Aberto'													, ; //XB_DESCRI
	'Viajes en abierto'													, ; //XB_DESCSPA
	'Travel in Open'														, ; //XB_DESCENG
	'DTQ'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Viagem'																, ; //XB_DESCRI
	'Viaje'																, ; //XB_DESCSPA
	'Travel'																, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.Origem'															, ; //XB_DESCRI
	'Branch Fuent'														, ; //XB_DESCSPA
	'Source Branc'														, ; //XB_DESCENG
	'DTQ_FILORI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	
aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Viagem'      														, ; //XB_DESCRI
	'Viaje'       														, ; //XB_DESCSPA
	'Branch'      														, ; //XB_DESCENG
	'DTQ_VIAGEM'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM	
	
aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Praca Principal'														, ; //XB_DESCRI
	'Plaza de Armas' 														, ; //XB_DESCSPA
	'Main square'    														, ; //XB_DESCENG
	'Posicione("DA8",1,xFilial("DA8")+DTQ->DTQ_ROTA,"DA8_DESC")'	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM
	
aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''				 														, ; //XB_DESCSPA
	''			    														, ; //XB_DESCENG
	'DTQ->DTQ_FILORI'                                           	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM	

aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''				 														, ; //XB_DESCSPA
	''			    														, ; //XB_DESCENG
	'DTQ->DTQ_VIAGEM'                                           	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM


aAdd( aSXB, { ;
	'DTQ1'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''				 														, ; //XB_DESCSPA
	''			    														, ; //XB_DESCENG
	'DTQ->DTQ_STATUS $ "1|4" .And. DTQ->DTQ_SERTMS == "2"'        	, ; //XB_CONTEM	
	''																		} ) //XB_WCONTEM
	
Return aSXB



//--------------------------------------------------------------------
/*/{Protheus.doc} TMS194Hlp
Retorna a Descrição do Update

@author Leandro Paulino
@since  27/05/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS194HLP()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local aSolPor := {}
Local aSolEng := {}
Local aSolEsp := {}

//
// Helps Tabela DDK
//
//CAMPO:DDK_FILCAR
aHlpPor := {}
aAdd( aHlpPor, 'Filial onde o carregamento gráfico foi' )
aAdd( aHlpPor, 'realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal donde se realizo el cargamento' )
aAdd( aHlpSpa, ' grafico.' )

aHlpEng := {}
aAdd( aHlpEng, 'Branch where the graphic loading was' )
aAdd( aHlpEng, 'performed.' )

PutHelp( "PDDK_FILCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_CARREG
aHlpPor := {}
aAdd( aHlpPor, 'Numero do carregamento gráfico.' )
aAdd( aHlpPor, 'Esse número é um sequêncial para' )
aAdd( aHlpPor, 'identificar qual foi o carregamento' )
aAdd( aHlpPor, 'gráfico realizado na viagem.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del cargamento grafico.' )
aAdd( aHlpSpa, 'Este numero es un secuencial para' )
aAdd( aHlpSpa, 'identificar cual fue el cargamento' )
aAdd( aHlpSpa, 'grafico realizado en el viaje.' )

aHlpEng := {}
aAdd( aHlpEng, 'Graphic loading number.' )
aAdd( aHlpEng, 'This number is sequential to identify the' )
aAdd( aHlpEng, 'graphic loading performed in the trip.' )


PutHelp( "PDDK_CARREG", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_VERSAO
aHlpPor := {}
aAdd( aHlpPor, 'Versão do carregamento gráfico.' )
aAdd( aHlpPor, 'Um carregamento gráfico pode conter' )
aAdd( aHlpPor, 'várias versões, cada uma com algumas' )
aAdd( aHlpPor, 'informações diferentes da outra.' )
PutHelp( "PDDK_VERSAO", aHlpPor, {}, {}, .T. )

//CAMPO:DDK_FILDES
aHlpPor := {}
aAdd( aHlpPor, 'Filial de destino do carregamento' )
aAdd( aHlpPor, 'gráfico.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal de destino del cargamento' )
aAdd( aHlpSpa, ' grafico.' )

aHlpEng := {}
aAdd( aHlpEng, 'Graphic loading target branch.' )

PutHelp( "PDDK_FILDES", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_DATCAR
aHlpPor := {}
aAdd( aHlpPor, 'Data em que o carregamento gráfico foi' )
aAdd( aHlpPor, 'realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se cargo el unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Date the unitizer was loaded in the' )
aAdd( aHlpEng, 'vehicle.' )

PutHelp( "PDDK_DATCAR", aHlpPor, {}, {}, .T. )

//CAMPO:DDK_HORCAR
aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o carregamento foi' )
aAdd( aHlpPor, 'realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que se cargo el unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the unitizer was loaded in the' )
aAdd( aHlpEng, 'vehicle.' )

PutHelp( "PDDK_HORCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_DTFCAR
aHlpPor := {}
aAdd( aHlpPor, 'Data em que o carregamento foi' )
aAdd( aHlpPor, 'concluído.' )

aHlpSpa := {}
aAdd( aHlpPor, 'Fecha en la que el cargamento se' )
aAdd( aHlpPor, 'concluyo.' )

aHlpEng := {}
aAdd( aHlpPor, 'Date when the load was finished.   ' )

PutHelp( "PDDK_DTFCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_HRFCAR
aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o carregamento foi concluído.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la que se concluyo el cargamento. ' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the loading was finished.' )


PutHelp( "PDDK_HRFCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_RESCAR
aHlpPor := {}
aAdd( aHlpPor, 'Código do ajudante responsável pelo' )
aAdd( aHlpPor, 'carregamento do veiculo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del ayudante responsable por el ' )
aAdd( aHlpSpa, 'cargamento del unitizador en el vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Assistant code responsible for the' )
aAdd( aHlpEng, 'vehicle unitizer loading.' )


PutHelp( "PDDK_RESCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_NOMRCA
aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsável pelo Carregamento do' )
aAdd( aHlpPor, 'Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del responsable por el cargamento' )
aAdd( aHlpSpa, 'del vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of responsible for the vehicle' )
aAdd( aHlpEng, 'loading.' )

PutHelp( "PDDK_NOMRCA", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_HORDSC
aHlpPor := {}
aAdd( aHlpPor, 'Data em que foi realizado o' )
aAdd( aHlpPor, 'descarregamento.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se realizo el' )
aAdd( aHlpSpa, ' descargamiento del unitizador.' )

aHlpEng := {}
aAdd( aHlpEng, 'Date when the unitizer unloading was' )
aAdd( aHlpEng, 'performed.' )

PutHelp( "PDDK_DATDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_HORDSC
aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o descarregamento foi' )
aAdd( aHlpPor, 'realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la que se realizo el' )
aAdd( aHlpSpa, 'descargamiento del unitizador.' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the unitizer unloading was rendered.' )

PutHelp( "PDDK_HORDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_RESDSC
aHlpPor := {}
aAdd( aHlpPor, 'Código do Responsável pelo' )
aAdd( aHlpPor, 'descarregamento do Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del responsable por el' )
aAdd( aHlpSpa, 'descargamiento del unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of responsible for the Vehicle' )
aAdd( aHlpEng, 'Unitizer Unloading.' )

PutHelp( "PDDK_RESDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_NOMRDS
aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsável pelo descarregamento' )
aAdd( aHlpPor, 'do Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del responsable por el' )
aAdd( aHlpSpa, 'descargamiento del unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of responsible for the Vehicle' )
aAdd( aHlpEng, 'Unitizer Unloading.           ' )

PutHelp( "PDDK_NOMRDS", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_HRFDSC
aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o descarregamento foi' )
aAdd( aHlpPor, 'concluído.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la que se concluyo el' )
aAdd( aHlpSpa, 'descargamiento. ' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the unloading was finished.' )

PutHelp( "PDDK_HRFDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_OBSERV
aHlpPor := {}
aAdd( aHlpPor, 'Observaçao do unitizador.' )
aAdd( aHlpPor, 'Neste campo pode ser informado uma' )
aAdd( aHlpPor, 'observaçao para todo o carregamento' )
aAdd( aHlpPor, 'gráfico.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Observacion del unitizador.' )
aAdd( aHlpSpa, 'En este campo se puede informar una' )
aAdd( aHlpSpa, 'observacion para todo el cargamento' )
aAdd( aHlpSpa, 'grafico.  ' )

aHlpEng := {}
aAdd( aHlpEng, 'Unitizer Note.' )
aAdd( aHlpEng, 'You can enter a note for all graphic' )
aAdd( aHlpEng, 'loading in this field.' )


PutHelp( "PDDK_OBSERV", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDK_DTFDSC
aHlpPor := {}
aAdd( aHlpPor, 'Data em que o descarregamento foi' )
aAdd( aHlpPor, 'concluído.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se concluyo el' )
aAdd( aHlpSpa, 'descargamiento. ' )

aHlpEng := {}
aAdd( aHlpEng, 'Date when the unload was finished.' )

PutHelp( "PDDK_DTFDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//
// Helps Tabela DDL
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial onde o carregamento gráfico foi' )
aAdd( aHlpPor, 'realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal donde se realizo el cargamento' )
aAdd( aHlpSpa, ' grafico.' )

aHlpEng := {}
aAdd( aHlpEng, 'Branch where the graphic loading was' )
aAdd( aHlpEng, 'performed.' )

PutHelp( "PDDL_FILCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_CARREG
aHlpPor := {}
aAdd( aHlpPor, 'Numero do carregamento gráfico.' )
aAdd( aHlpPor, 'Esse número é um sequêncial para' )
aAdd( aHlpPor, 'identificar qual foi o carregamento' )
aAdd( aHlpPor, 'gráfico realizado na viagem.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del cargamento grafico.' )
aAdd( aHlpSpa, 'Este numero es un secuencial para' )
aAdd( aHlpSpa, 'identificar cual fue el cargamento' )
aAdd( aHlpSpa, 'grafico realizado en el viaje.' )

aHlpEng := {}
aAdd( aHlpEng, 'Graphic loading number.' )
aAdd( aHlpEng, 'This number is sequential to identify the' )
aAdd( aHlpEng, 'graphic loading performed in the trip.' )

PutHelp( "PDDL_CARREG", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_VERSAO
aHlpPor := {}
aAdd( aHlpPor, 'Versão do carregamento gráfico.' )
aAdd( aHlpPor, 'Um carregamento gráfico pode conter' )
aAdd( aHlpPor, 'várias versões, cada uma com algumas' )
aAdd( aHlpPor, 'informações diferentes da outra.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Version del cargamento grafico.' )
aAdd( aHlpSpa, 'Un cargamento grafico puede contener' )
aAdd( aHlpSpa, 'varias versiones, cada una con algunas' )
aAdd( aHlpSpa, 'informaciones diferentes de la otra.' )

aHlpEng := {}
aAdd( aHlpEng, 'Graphic loading version.' )
aAdd( aHlpEng, 'A graphic loading can have several' )
aAdd( aHlpEng, 'versions, each one with information' )
aAdd( aHlpEng, ' different from the other.' )

PutHelp( "PDDL_VERSAO", aHlpPor, aHlpSpa, aHlpeng, .T. )

//CAMPO:DDL_FILDSC
aHlpPor := {}
aAdd( aHlpPor, 'Filial onde o unitizador será' )
aAdd( aHlpPor, 'descarregado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal donde el unitizador se')
aAdd( aHlpSpa, 'descargara.' )

aHlpEng := {}
aAdd( aHlpEng, 'Branch where the unitizer is unloaded.' )

PutHelp( "PDDL_FILDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_DATCAR
aHlpPor := {}
aAdd( aHlpPor, 'Data em que o unitizador foi carregado' )
aAdd( aHlpPor, 'no veiculo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se cargo el unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Date the unitizer was loaded in the' )
aAdd( aHlpEng, 'vehicle.' )

PutHelp( "PDDL_DATCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_HORCAR
aHlpPor := {}
aAdd( aHlpPor, 'Hora que o unitizador foi carregado do' )
aAdd( aHlpPor, 'veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que se cargo el unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the unitizer was loaded in the' )
aAdd( aHlpEng, 'vehicle.' )

PutHelp( "PDDL_HORCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )


//CAMPO:DDL_DATDSC
aHlpPor := {}
aAdd( aHlpPor, 'Data em que foi realizado o' )
aAdd( aHlpPor, 'descarregamento do unitizador.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se realizo el' )
aAdd( aHlpSpa, ' descargamiento del unitizador.' )

aHlpEng := {}
aAdd( aHlpEng, 'Date when the unitizer unloading was' )
aAdd( aHlpEng, 'performed.' )

PutHelp( "PDDL_DATDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_HORDSC
aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o descarregamento do' )
aAdd( aHlpPor, 'unitizador foi realizado.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la que se realizo el' )
aAdd( aHlpSpa, 'descargamiento del unitizador.' )

aHlpEng := {}
aAdd( aHlpEng, 'Time the unitizer unloading was rendered.' )
PutHelp( "PDDL_HORDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_RESCAR
aHlpPor := {}
aAdd( aHlpPor, 'Código do ajudante responsável pelo' )
aAdd( aHlpPor, 'carregamento do unitizador no veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del ayudante responsable por el ' )
aAdd( aHlpSpa, 'cargamento del unitizador en el vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Assistant code responsible for the' )
aAdd( aHlpEng, 'vehicle unitizer loading.' )


PutHelp( "PDDL_RESCAR", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_NOMRCA
aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsável pelo Carregamento do' )
aAdd( aHlpPor, 'Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del responsable por el cargamento' )
aAdd( aHlpSpa, 'del vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of responsible for the vehicle' )
aAdd( aHlpEng, 'loading.' )

PutHelp( "PDDL_NOMRCA", aHlpPor, aHlpSpa, aHlpEng, .T. )


//CAMPO:DDL_RESDSC
aHlpPor := {}
aAdd( aHlpPor, 'Código do Responsável pelo' )
aAdd( aHlpPor, 'descarregamento do Unitizador no' )
aAdd( aHlpPor, 'Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del responsable por el' )
aAdd( aHlpSpa, 'descargamiento del unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of responsible for the Vehicle' )
aAdd( aHlpEng, 'Unitizer Unloading.' )

PutHelp( "PDDL_RESDSC", aHlpPor, aHlpSpa, aHlpEng, .T. )


//CAMPO:DDL_NOMRDS
aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsável pelo descarregamento' )
aAdd( aHlpPor, 'do Unitizador do Veículo.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del responsable por el' )
aAdd( aHlpSpa, 'descargamiento del unitizador en el' )
aAdd( aHlpSpa, 'vehiculo.' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of responsible for the Vehicle' )
aAdd( aHlpEng, 'Unitizer Unloading.           ' )

PutHelp( "PDDL_NOMRDS", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DDL_OBSERV
aHlpPor := {}
aAdd( aHlpPor, 'Observaçao do unitizador.' )
aAdd( aHlpPor, 'Neste campo pode ser informado uma' )
aAdd( aHlpPor, 'observaçao para todo o carregamento' )
aAdd( aHlpPor, 'gráfico.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Observacion del unitizador.' )
aAdd( aHlpSpa, 'En este campo se puede informar una' )
aAdd( aHlpSpa, 'observacion para todo el cargamento' )
aAdd( aHlpSpa, 'grafico.  ' )

aHlpEng := {}
aAdd( aHlpEng, 'Unitizer Note.' )
aAdd( aHlpEng, 'You can enter a note for all graphic' )
aAdd( aHlpEng, 'loading in this field.' )

PutHelp( "PDDL_OBSERV", aHlpPor, aHlpSpa, aHlpEng, .T. )

//
// Helps Tabela DUT
//

//CAMPO:DUT_QTUNIH
aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de unitizadores que serão' )
aAdd( aHlpPor, 'desenhados na posiçao horizontal, na' )
aAdd( aHlpPor, 'rotina de carregamento gráfico por' )
aAdd( aHlpPor, 'unitizadores.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de unitizadores que se disenaran' )
aAdd( aHlpSpa, 'en la posicion horizontal, en la rutina' )
aAdd( aHlpSpa, 'de carga del grafico por unitizadores.' )

aHlpEng := {}
aAdd( aHlpEng, 'Quantity of unitizers that will be drawn' )
aAdd( aHlpEng, 'horizontally, on the graphic loading' )
aAdd( aHlpEng, 'routine by unitizers.' )

PutHelp( "PDUT_QTUNIH", aHlpPor, aHlpSpa, aHlpEng, .T. )

//CAMPO:DUT_QTUNIV
aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de unitizadores que serão' )
aAdd( aHlpPor, 'desenhados na posiçao vertical, na' )
aAdd( aHlpPor, 'rotina de carregamento gráfico por' )
aAdd( aHlpPor, 'unitizadores.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de unitizadores que se ' )
aAdd( aHlpSpa, 'disenaran en posicion vertical, en la' )
aAdd( aHlpSpa, 'rutina de carga grafica por' )
aAdd( aHlpSpa, 'unitizadores.' )

aHlpEng := {}
aAdd( aHlpEng, 'Quantity of unitizers that will be drawn' )
aAdd( aHlpEng, 'vertically, on the graphic loading ' )
aAdd( aHlpEng, 'routine by unitizers.    ' )

PutHelp( "PDUT_QTUNIV", aHlpPor, aHlpSpa, aHlpEng, .T. )

//--HELP TABELA DUH
//CAMPO:DUH_VERINC
aHlpPor := {}
aAdd( aHlpPor, 'Versao do carregamento grafico, na qual' )
aAdd( aHlpPor, 'o documento foi incluído.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Versión gráfica de la carga, en el que ' )
aAdd( aHlpSpa, 'se incluyó el documento.' )

aHlpEng := {}
aAdd( aHlpEng, 'Graphical version of loading, in which ' )
aAdd( aHlpEng, 'the document was included.' )

PutHelp( "PDUH_VERINC", aHlpPor, aHlpSpa, aHlpEng, .T. )


//HELP PROGRAMA

aHlpPor := {}
AAdd(aHlpPor, "Existem duas linhas ativas para o mesmo ")
AAdd(aHlpPor, "Unitizador.")

aHlpEsp := {}
AAdd(aHlpEsp, "Hay dos líneas activas de la misma ")
AAdd(aHlpEsp, "Unitizador.")

aHlpIng := {}
AAdd(aHlpIng, "There are two active lines for the same ")
AAdd(aHlpIng, "Unitizador.")

PutHelp("PTMSA21514",aHlpPor,aHlpIng,aHlpEsp,.T.)


aHlpPor:= {}
AAdd(aHlpPor, "Versionamento não pode ser realizado ")
AAdd(aHlpPor, "para carregamento gráfico sem viagem.")

aHlpEsp:= {}
AAdd(aHlpEsp, "De versiones no se puede utilizar para ")
AAdd(aHlpEsp, "trazar la carga sin viaje.")

aHlpIng:= {}
AAdd(aHlpIng, "Versioning can not be used to chart ")
AAdd(aHlpIng, "loading without trip. ")

PutHelp("PTMSA21515",aHlpPor,aHlpIng,aHlpEsp,.T.)


aHlpPor:= {}
AAdd(aHlpPor, "Veiculo utilizado em outro carregamento ")
AAdd(aHlpPor, "grafico que não possui viagem.")

aHlpEsp:= {}
AAdd(aHlpEsp, "Vehículo utilizado en la carga de otros ")
AAdd(aHlpEsp, "gráficos que no tiene recorrido.")

aHlpIng:= {}
AAdd(aHlpIng, "Vehicle used in other graphics load that ")
AAdd(aHlpIng, "has no travel. ")

PutHelp("PTMSA21516",aHlpPor,aHlpIng,aHlpEsp,.T.)


aHlpPor:= {}
AAdd(aHlpPor, "Não existe unitizador disponível. ")

aHlpEsp:= {}
AAdd(aHlpEsp, "No hay unitizador disponible.")

aHlpIng:= {}
AAdd(aHlpIng, "There is no available unitizador.")

PutHelp("PTMSA21517",aHlpPor,aHlpIng,aHlpEsp,.T.)


aHlpPor:= {}
AAdd(aHlpPor, "Informe o Codigo do Unitizador e o ")
AAdd(aHlpPor, "Codigo do Unitizador Analitico. ")


aHlpEsp:= {}
AAdd(aHlpEsp, "Dile Unitizador el Código y el Código de" )
AAdd(aHlpEsp," Unitizador Analítica.")

aHlpIng:= {}
AAdd(aHlpIng,"Tell Unitizador the Code and the Code of" )
AAdd(aHlpIng,"Unitizador Analytical.")


PutHelp("PTMSA21518",aHlpPor,aHlpIng,aHlpEsp,.T.)


aHlpPor:= {}
AAdd(aHlpPor, "Viagem indisponivel para inclusao do ")
AAdd(aHlpPor, "carregamento grafico. ")

aHlpEsp:= {}
AAdd(aHlpEsp, "No Disponible viaje a la inclusión de " )
AAdd(aHlpEsp, "la carga gráfica.")

aHlpIng:= {}
AAdd(aHlpIng,"Unavailable trip to inclusion of graphic " )
AAdd(aHlpIng,"load.")

PutHelp("PTMSA21519",aHlpPor,aHlpIng,aHlpEsp,.T.)

aSolPor:= {}
AAdd(aSolPor, "Verifique o status da viagem.")

aSolEsp:= {}
AAdd(aSolEsp, "Compruebe el estado del viaje.")

aSolEng:= {}
AAdd(aSolEsp, "Check the status of the trip.")

PutHelp("STMSA21519",aSolPor,aSolEng,aSolEsp,.F.)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMS194Sx1     ³ Autor ³Ramon Prado          ³ Data ³17/06/15	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta os Perguntes                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX1()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function TMS194Sx1()

Local aArea := GetArea()

Local aHelpPor := {'Informe a Filial de Carregamento De'}
Local aHelpEng := {'Enter the Load Branch Of'}
Local aHelpSpa := {'Introduzca la rama de carga De'}

PutSx1( 	"RTMSR30","01","Filial Carreg. De","","",;
			"mv_ch1","C",TamSX3("DT6_FILIAL")[1],0,0,"G","","SM0","033","S",;
			"mv_par01","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)			

aHelpPor := {'Informe a Filial de Carregamento Ate'}
aHelpEng := {'Enter the loading branch Ate'}
aHelpSpa := {'Introduzca la rama de carga Ate'}


PutSx1( 	"RTMSR30","02","Filial Carreg. Ate","","",;
			"mv_ch2","C",TamSX3("DT6_FILIAL")[1],0,0,"G","","SM0","033","S",;
			"mv_par02","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {'Informe o numero de Carregamento Grafico',' De'}
aHelpEng := {'Tell Grafico Loading number De'}
aHelpSpa := {'Dile Grafico Cargando número De'}

		
PutSx1( 	"RTMSR30","03","Carregamento De","","",;
			"mv_ch3","C",6,0,0,"G","","DDK","","S",;
			"mv_par03","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)


aHelpPor := {'Informe o numero de Carregamento Grafico',' Ate'}
aHelpEng := {'Tell Charging number Grafico Ate'}
aHelpSpa := {'Dile Carga número Grafico Ate'}

PutSx1( 	"RTMSR30","04","Carregamento Ate","","",;
			"mv_ch4","C",6,0,0,"G","","DDK","","S",;
			"mv_par04","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)


aHelpPor := {'Informe a versao do Carregamento Grafico',' De'}
aHelpEng := {'Enter the version of Grafico De Loading'}
aHelpSpa := {'Introduzca la versión de Grafico De ','Carga'}


PutSx1( 	"RTMSR30","05","Versao De","","",;
			"mv_ch5","C",2,0,0,"G","","","","S",;
			"mv_par05","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)


aHelpPor := {'Informe a versao do Carregamento Grafico',' Ate'}
aHelpEng := {'Enter the version of Grafico Loading Ate'}
aHelpSpa := {'Introduzca la versión de Grafico Cargando',' Ate'}

PutSx1( 	"RTMSR30","06","Versao Ate","","",;
			"mv_ch6","C",2,0,0,"G","","","","S",;
			"mv_par06","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)			

aHelpPor := {'Informe o Veiculo usado no Carregamento ','Grafico De'}
aHelpEng := {'Tell Vehicle used in Grafico Page Load'}
aHelpSpa := {'Dile vehículo utilizado en Grafico carga',' de la página'}


PutSx1( 	"RTMSR30","07","Veiculo De","","",;
			"mv_ch5","C",TamSX3("DA3_COD")[1],0,0,"G","","DA3","","S",;
			"mv_par05","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)


aHelpPor  := {'Informe o Veiculo usado no Carregamento ','Grafico Ate'}
aHelpEng  := {'Tell Vehicle used in Grafico Loading Ate'}
aHelpSpa  := {'Envía vehículo utilizado en Grafico ','Cargando Ate'}


PutSx1( 	"RTMSR30","08","Veiculo Ate","","",;
			"mv_ch6","C",TamSX3("DA3_COD")[1],0,0,"G","","DA3","","S",;
			"mv_par06","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)


aHelpPor := {'Informe a Filial de Origem da Viagem De'}
aHelpEng := {'Enter the source branch of De Travel'}
aHelpSpa := {'Introduzca la rama fuente de De Viaje'}

PutSx1( 	"RTMSR30","09","Filial Origem Viagem De","","",;
			"mv_ch7","C",TamSX3("DTQ_FILORI")[1],0,0,"G","","SM0","","S",;
			"mv_par07","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {'Informe a Filial de Origem da Viagem Ate'}
aHelpEng := {'Enter the Knot Travel Originating Branch'}
aHelpSpa := {'Introduzca el nudo de viajes Originario ','Branch'}

PutSx1( 	"RTMSR30","10","Filial Origem Viagem Ate","","",;
			"mv_ch8","C",TamSX3("DTQ_FILORI")[1],0,0,"G","","SM0","","S",;
			"mv_par08","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {'Informe a Viagem De'}
aHelpEng := {'Enter the From Travel'}	
aHelpSpa := {'Introduzca el De Viaje'}

PutSx1( 	"RTMSR30","11","Viagem De","","",;
			"mv_ch9","C",TamSX3("DTQ_VIAGEM")[1],0,0,"G","","DTQ","","S",;
			"mv_par09","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

			
aHelpPor := {'Informe a Viagem Ate'}
aHelpEng := {'Enter the Travel Ate'}
aHelpSpa := {'Introduzca el viaje Ate'}

PutSx1( 	"RTMSR30","12","Viagem Ate","","",;
			"mv_cha","C",TamSX3("DTQ_VIAGEM")[1],0,0,"G","","DTQ","","S",;
			"mv_par10","","","","","","","",;
			,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)
						

RestArea(aArea)
Return Nil


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R194Des
Retorna a Descrição do Update

@author TOTVS Protheus
@since  27/05/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R194Des()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R194")
aAdd( aRet, "Carregamento Grafico por unitizador")//--Carregamento Grafico por Unitizador
aAdd( aRet, AliasIndic('DDK') .And. DDK->(FieldPos('DDK_CARREG'))>0 )
aAdd( aRet, "PCREQ-123" )
AAdd( aRet, '' )

Return( aRet )

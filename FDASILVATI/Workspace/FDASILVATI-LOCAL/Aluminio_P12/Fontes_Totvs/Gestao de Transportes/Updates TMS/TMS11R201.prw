#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R201
Consulta Padrão para filtrar documentos de coleta.
@author TOTVS Protheus
@since  04/12/2015
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R201()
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

aRet[7] := TMS201SXB()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R201Des
Retorna a Descrição do Update

@author TOTVS Protheus
@since  03/12/2016
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R201Des()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, 'TMS11R201')
aAdd( aRet, 'Consulta Padrão para filtrar documentos de coleta.')
aAdd( aRet, !Empty(Posicione('SXB',1,"DT62",'XB_ALIAS'))) 
aAdd( aRet, 'TTSLBG' )
aAdd( aRet, '' )

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS201SXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  04/12/2015
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS201SXB()
Local aSXB      := {}

// Consulta DT62
//
aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Documentos Transp.'													, ; //XB_DESCRI
	'Documentos Transp.'													, ; //XB_DESCSPA
	'Transp Documents.'														, ; //XB_DESCENG
	'DT6'																		, ; //XB_WCONTEM
	''																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.docto. + No.doct'													, ; //XB_DESCRI
	'Suc.docto + No.docto'													, ; //XB_DESCSPA
	'Doc Branch + Doc. No'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.Docto.'															, ; //XB_DESCRI
	'Suc.Docto'																, ; //XB_DESCSPA
	'Doc Branch'															, ; //XB_DESCENG
	'DT6->DT6_FILDOC'																		, ; //XB_WCONTEM
	''															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No.Docto.'																, ; //XB_DESCRI
	'No.Docto.'																, ; //XB_DESCSPA
	'Doc. No.'																, ; //XB_DESCENG
	'DT6->DT6_DOC'																		, ; //XB_WCONTEM
	''																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Serie Docto.'															, ; //XB_DESCRI
	'Serie Docto.'															, ; //XB_DESCSPA
	'Doc. Series'															, ; //XB_DESCENG
	'DT6->DT6_SERIE'																		, ; //XB_WCONTEM
	''																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DT6->DT6_DOC'																		, ; //XB_WCONTEM
	''															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT62'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"DT6->DT6_SERTMS =='1'"																		, ; //XB_WCONTEM
	""													} ) //XB_CONTEM


Return aSXB
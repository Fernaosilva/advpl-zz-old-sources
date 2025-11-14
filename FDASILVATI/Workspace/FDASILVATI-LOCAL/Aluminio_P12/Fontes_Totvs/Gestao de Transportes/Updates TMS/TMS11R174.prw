#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R174
Atualizações referente a criação de indices na DT6 

@author Rafael Souza
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R174()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }

//Atualiza helps
TMSAtuHlp()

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

aRet[2] := TMSAtuSIX()


Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSIX()
Local aSIX      := {}

//dbSelectArea("SIX")
//dbSetOrder(1)

//
// Tabela DT6
//
aAdd( aSIX, { ;
	'DT6'																	, ; //INDICE
	'E'																		, ; //ORDEM
	'DT6_FILIAL+DTOS(DT6_PRZENT)'										, ; //CHAVE
	'Prz.Entrega'															, ; //DESCRICAO
	'Prz.Entrega'															, ; //DESCSPA
	'Prz.Entrega'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DT6'																	, ; //INDICE
	'F'																		, ; //ORDEM
	'DT6_FILIAL+DT6_CHVCTE'												, ; //CHAVE
	'Chave Cte'															, ; //DESCRICAO
	'Chave Cte'															, ; //DESCSPA
	'Chave Cte'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Rafael Souza           ³ Data ³ 04.12.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
Local aHlpPor := {}
Local aHlpIng := {}
Local aHlpEsp := {}

aHlpPor := { "Chave de Documento não localizada","ou inválida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA21059"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Informe uma chave existente no","sistema ou válida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA21059"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Documento informado anteriormente."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA21060"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Informe outro documento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA21060"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
  
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R174
Retorna a Descrição do Update

@author TOTVS Protheus
@since  21/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R174DES()
Local aRet := {}
Local lExitsix := .F.
//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------

lExitsix := VldExSIX("DT6","15")

aAdd( aRet, "TMS11R174")
aAdd( aRet, "Leitura por Cód. Barras Viagem")
aAdd( aRet, lExitsix )
aAdd( aRet, "M_DEL005 / VAR280"               )
aAdd( aRet, "VAR280 - Leitura por Cód. Barras Viagem" )

Return( aRet )
//--------------------------------------------------------------------
/*/{Protheus.doc} VldExSIX
 VERIFICAÇÃO SE EXISTE INDICE NA SIX

@author Gianni Furlan
@since  05/12/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VldExSIX(cIndice,cOrdem)
Local lRet		:= .F.
Local aArea	:= getArea()

DbSelectArea("SIX")
SIX->(DbSetOrder(1))

If(SIX->(DbSeek(cIndice+cOrdem)))
	lRet := .T.
EndIf       

restArea(aArea)

Return(lRet)





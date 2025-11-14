#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R209
Atualizações referente a criação de indices na DD9 

@author Katia
@since  06/09/2016
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R209()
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
@since  06/09/2016
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSIX()
Local aSIX      := {}
Local lExec  := .F.
//
// Tabela DD9
//
lExec:= VldExSIX("DD9","3")
If lExec
	aAdd( aSIX, { ;
		'DD9'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'DD9_FILIAL+DD9_FILDOC+DD9_DOC+DD9_SERIE+DD9_CLIREM+DD9_LOJREM'			, ; //CHAVE
		'Fil.Docto. + No.Docto. + Serie Docto. + Remetente + Loja'				, ; //DESCRICAO
		'Fil.Docto. + No.Docto. + Serie Docto. + Remitente + Tienda'			, ; //DESCSPA
		'Doc. Branch + Doc. Number + Doc. Serial + Sender + Store'				, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
EndIf
Return aClone( aSIX )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R1209
Retorna a Descrição do Update

@author TOTVS Protheus
@since  06/09/2016
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R209DES()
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

lExitsix := VldExSIX("DD9","3")

aAdd( aRet, "TMS11R209")
aAdd( aRet, "Melhoria Programacao Carregamento")
aAdd( aRet, lExitsix )
aAdd( aRet, ""               )
aAdd( aRet, "Indice na Tabela DD9 - Itens Prog.Carregamento")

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

RestArea(aArea)

Return(lRet)

#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R172
Atualizações referente a criação de indices na DTX e DT6 

@author Rafael Souza
@since  21/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R172()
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
@since  21/11/2014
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
	'DT6_FILIAL+DTOS(DT6_PRZENT)'											, ; //CHAVE
	'Prz.Entrega'																, ; //DESCRICAO
	'Prz.Entrega'																, ; //DESCSPA
	'Prz.Entrega'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DT6'																	, ; //INDICE
	'F'																		, ; //ORDEM
	'DT6_FILIAL+DT6_CHVCTE'													, ; //CHAVE
	'Chave Cte'																, ; //DESCRICAO
	'Chave Cte'																, ; //DESCSPA
	'Chave Cte'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela DTX
//
aAdd( aSIX, { ;
	'DTX'																	, ; //INDICE
	'8'																		, ; //ORDEM
	'DTX_FILIAL+DTX_FILORI+DTX_VIAGEM+DTX_FILMAN+DTX_CHVMDF'				, ; //CHAVE
	'Fil.origem + Viagem + Fil. manifes + ChaveAcesso'						, ; //DESCRICAO
	'Fil.origem + Viagem + Fil. manifes + ChaveAcesso'						, ; //DESCSPA
	'Fil.origem + Viagem + Fil. manifes + ChaveAcesso'						, ; //DESCENG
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

aHlpPor := { "Documento informado anteriormente."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360B7"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Informe outro documento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360B7"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Chave de Documento não localizada","ou inválida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360B8"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe uma chave existente no","sistema."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360B8"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Somente serão aceitas ocorrências","por Documento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360B9"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe Ocorrências por Documento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360B9"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Somente serão aceitas ocorrências","por Viagem."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C0"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe Ocorrências por Viagem."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C0"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Ocorrência não localizada."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C1"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe uma Ocorrência válida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C1"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Documento não pertence a viagem."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C2"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe documentos que pertencem","a viagem."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C2"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Serviço de transporte da Ocorrência","difere do serviço de transporte","do Documento informado."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C3"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe Ocorrências com o mesmo serviço","de transporte."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C3"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Serviço de transporte da Ocorrência","difere do serviço de transporte","da Viagem selecionada."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C4"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe Ocorrências com o mesmo serviço","de transporte."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C4"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
  
aHlpPor := { "Código da Ocorrência em branco."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C5"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe uma Ocorrência Válida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C5"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)  

aHlpPor := { "Data informada é maior que a Database","do sistema."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA360C6"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe uma Data Válida."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA360C6"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R172
Retorna a Descrição do Update

@author TOTVS Protheus
@since  21/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R172DES()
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

lExitsix := VldExSIX("DT6","F")

aAdd( aRet, "TMS11R172")
aAdd( aRet, "Leitura do Cód. Barras Ocorrência")
aAdd( aRet, lExitsix )
aAdd( aRet, "M_DEL005 / VAR278"               )
aAdd( aRet, "VAR278 - Cod. Barras Ocorrência" )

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





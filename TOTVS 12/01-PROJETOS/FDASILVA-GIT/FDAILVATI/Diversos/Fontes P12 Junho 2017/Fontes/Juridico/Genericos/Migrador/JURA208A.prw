//#INCLUDE "JURA208A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWMILEDEF.CH"

//------------------------------------------------------------------------
/*/{Protheus.doc} J208AStruct
Função para retornar as estruturas do Model e do View

@author Felipe Bonvicini Conti
@since 12/03/2013
@version P11
/*/
//------------------------------------------------------------------------
Function J208AStruct(nType, cAlias)
Local oStruct := {}

	Do Case
		Case nType == 1
			oStruct := StructModel(cAlias)

		Case nType == 2
			oStruct := StructView(cAlias)

	End Case

Return oStruct

//------------------------------------------------------------------------
/*/{Protheus.doc} StructModel
Estrutura de dados para o Model

@author Felipe Bonvicini Conti
@since 07/03/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function StructModel(cAlias)
Local aArea    := GetArea()
Local oStruct  := FWFormModelStruct():New()

	Do Case
		Case cAlias == "MIG1"

			//-----------------------------------------
			// Tabela
			//-----------------------------------------
			oStruct:AddTable( cAlias                  , ; // [01] Alias da tabela
			                 {}                       , ; // [02] Array com os campos que correspondem a primary key
			                 "Campos para o Migrador" )   // [03] Descrição da tabela
		
			//-----------------------------------------
			// Indices
			//-----------------------------------------
			oStruct:AddIndex( 1                    , ; // [01] Ordem do indice
			                  "1"                  , ; // [02] ID
			                  "MIG1_CNX3+MIG1_NEW" , ; // [03] Chave do indice
			                  "Código"             , ; // [04] Descrição do indice
			                  ""                   , ; // [05] Expressão de lookUp dos campos de indice
			                  ""                   , ; // [06] Nickname do indice
			                  .T.                  )   // [07] Indica se o indice pode ser utilizado pela interface
		
			//-----------------------------------------
			// Campos
			//-----------------------------------------
			oStruct:AddField( "Código Rel"         , ; // [01] Titulo do campo
			                  "Código Relacional"  , ; // [02] ToolTip do campo
			                  "MIG1_CNX3"          , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  6                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  FwBuildFeature( STRUCT_FEATURE_VALID, "EXISTCHAV('NX3')" ), ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .T.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  ) 	 	// [14] Indica se o campo é virtual

			oStruct:AddField( "Sequêcia"           , ; // [01] Titulo do campo 
			                  "Sequêcia ao migrar" , ; // [02] ToolTip do campo
			                  "MIG1_SEQ"           , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  2                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .T.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  FwBuildFeature( STRUCT_FEATURE_INIPAD, "J208GetSeq()" ) , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Cpo Legado"         , ; // [01] Titulo do campo 
			                  "Campo no legado"    , ; // [02] ToolTip do campo
			                  "MIG1_OLD"           , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  20                   , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  NiL                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  NiL                  , ; // [12] Indica se trata-se de um campo chave
			                  NiL                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Cpo Protheus"       , ; // [01] Titulo do campo 
			                  "Campo no Protheus"  , ; // [02] ToolTip do campo
			                  "MIG1_NEW"           , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  20                   , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .T.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Tipo"               , ; // [01] Titulo do campo 
			                  "Tipo do campo"      , ; // [02] ToolTip do campo
			                  "MIG1_TIPO"          , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  1                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  NiL                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  NiL                  , ; // [12] Indica se trata-se de um campo chave
			                  NiL                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .T.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "SetValue?"          , ; // [01] Titulo do campo 
			                  "Usa SetValue?"      , ; // [02] ToolTip do campo
			                  "MIG1_SET"           , ; // [03] Id do Field
			                  "L"                  , ; // [04] Tipo do campo
			                  1                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  NiL                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  NiL                  , ; // [12] Indica se trata-se de um campo chave
			                  NiL                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Vlr padrão"         , ; // [01] Titulo do campo 
			                  "Valor Padrão"       , ; // [02] ToolTip do campo
			                  "MIG1_VLR"           , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  250                  , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  NiL                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  NiL                  , ; // [12] Indica se trata-se de um campo chave
			                  NiL                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

		Case cAlias == "MIG2"

			//-----------------------------------------
			// Tabela
			//-----------------------------------------
			oStruct:AddTable( cAlias                                  , ; // [01] Alias da tabela
			                 {}                                       , ; // [02] Array com os campos que correspondem a primary key
			                 "Dependências dos campos para o Migrador" )  // [03] Descrição da tabela
		
			//-----------------------------------------
			// Indices
			//-----------------------------------------
			oStruct:AddIndex( 1                    , ; // [01] Ordem do indice
			                  "1"                  , ; // [02] ID
			                  "MIG2_CNX3+MIG2_TBL" , ; // [03] Chave do indice
			                  "Código"             , ; // [04] Descrição do indice
			                  ""                   , ; // [05] Expressão de lookUp dos campos de indice
			                  ""                   , ; // [06] Nickname do indice
			                  .T.                  )   // [07] Indica se o indice pode ser utilizado pela interface
		
			//-----------------------------------------
			// Campos
			//-----------------------------------------
			oStruct:AddField( "Código Rel"         , ; // [01] Titulo do campo
			                  "Código Relacional"  , ; // [02] ToolTip do campo
			                  "MIG2_CNX3"          , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  6                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  FwBuildFeature( STRUCT_FEATURE_VALID, "EXISTCHAV('NX3')" ), ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .T.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Tabela"             , ; // [01] Titulo do campo 
			                  "Tabela Relacionada" , ; // [02] ToolTip do campo
			                  "MIG2_TBL"           , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  3                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .T.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Nome Tabela"        , ; // [01] Titulo do campo 
			                  "Nome Tabela Relacionada" , ; // [02] ToolTip do campo
			                  "MIG2_DTBL"          , ; // [03] Id do Field
			                  "C"                  , ; // [04] Tipo do campo
			                  50                   , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  Nil                  , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  FwBuildFeature(STRUCT_FEATURE_INIPAD, "J208GetNameSX2()") , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .T.                  )   // [14] Indica se o campo é virtual

			oStruct:AddField( "Migrada?"           , ; // [01] Titulo do campo 
			                  "Migrada?"           , ; // [02] ToolTip do campo
			                  "MIG2_OK"            , ; // [03] Id do Field
			                  "L"                  , ; // [04] Tipo do campo
			                  1                    , ; // [05] Tamanho do campo
			                  0                    , ; // [06] Decimal do campo
			                  Nil                  , ; // [07] Code-block de validação do campo
			                  FwBuildFeature( STRUCT_FEATURE_WHEN, ".F." ) , ; // [08] Code-block de validação When do campo
			                  Nil                  , ; // [09] Lista de valores permitido do campo
			                  .F.                  , ; // [10] Indica se o campo tem preenchimento obrigatório
			                  Nil                  , ; // [11] Code-block de inicializacao do campo
			                  Nil                  , ; // [12] Indica se trata-se de um campo chave
			                  Nil                  , ; // [13] Indica se o campo pode receber valor em uma operação de update.
			                  .F.                  )   // [14] Indica se o campo é virtual

	End Case
	
	RestArea(aArea)

Return oStruct

//------------------------------------------------------------------------
/*/{Protheus.doc} StructView
Estrutura de dados para a View

@author Felipe Bonvicini Conti
@since 07/03/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function StructView(cAlias)
Local aArea     := GetArea()
Local aHelp     := {}
Local cOrdem    := "00"
Local oStruct   := FWFormViewStruct():New()

	Do Case
		Case cAlias == "MIG1"

			//-----------------------------------------
			// Campos
			//-----------------------------------------
			aHelp := {}
			aAdd( aHelp, "Código Relacional" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_CNX3"         , ; // [01] Campo
			                  cOrdem              , ; // [02] Ordem
			                  "Código Rel"        , ; // [03] Titulo
			                  "Código Relacional" , ; // [04] Descricao
			                  aHelp               , ; // [05] Help
			                  "G"                 , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                 , ; // [07] Picture
			                  Nil                 , ; // [08] PictVar
			                  Nil                 , ; // [09] F3
			                  .F.                 , ; // [10] Editavel
			                  ""                  , ; // [11] Folder
			                  ""                  , ; // [12] Group
			                  NiL                 , ; // [13] Lista Combo
			                  0                   , ; // [14] Tam Max Combo
			                  ""                  , ; // [15] Inic. Browse
			                  .F.                 )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Sequêcia ao migrar" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_SEQ"            , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Sequêcia"           , ; // [03] Titulo
			                  "Sequêcia ao migrar" , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .F.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Campo no legado" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_OLD"            , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Cpo Legado"         , ; // [03] Titulo
			                  "Campo no legado"    , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .T.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Campo no Protheus" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_NEW"            , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Cpo Protheus"       , ; // [03] Titulo
			                  "Campo no Protheus"  , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .T.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Tipo do Campo" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_TIPO"          , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Tipo"               , ; // [03] Titulo
			                  "Tipo do campo"      , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .F.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  "IIf(!INCLUI, AvSX3(FwFldGet('MIG1_NEW'),2), )" , ; // [15] Inic. Browse
			                  .T.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Usa SetValue?" )

			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_SET"           , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "SetValue?"          , ; // [03] Titulo
			                  "Usa SetValue?"      , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .T.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Valor Padrão" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG1_VLR"           , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Vlr padrão"         , ; // [03] Titulo
			                  "Valor Padrão"       , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .T.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

		Case cAlias == "MIG2"

			//-----------------------------------------
			// Campos
			//-----------------------------------------
			aHelp := {}
			aAdd( aHelp, "Código Relacional" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG2_CNX3"         , ; // [01] Campo
			                  cOrdem              , ; // [02] Ordem
			                  "Código Rel"        , ; // [03] Titulo
			                  "Código Relacional" , ; // [04] Descricao
			                  aHelp               , ; // [05] Help
			                  "G"                 , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                 , ; // [07] Picture
			                  Nil                 , ; // [08] PictVar
			                  Nil                 , ; // [09] F3
			                  .F.                 , ; // [10] Editavel
			                  ""                  , ; // [11] Folder
			                  ""                  , ; // [12] Group
			                  NiL                 , ; // [13] Lista Combo
			                  0                   , ; // [14] Tam Max Combo
			                  ""                  , ; // [15] Inic. Browse
			                  .F.                 )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Tabela Relacionada" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG2_TBL"          , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Tabela"             , ; // [03] Titulo
			                  "Tabela Relacionada" , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .F.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  ""                   , ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Nome Tabela Relacionada" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG2_DTBL"          , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Nome Tabela"        , ; // [03] Titulo
			                  "Nome Tabela Relacionada" , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .F.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  "J208GetNameSX2()"   , ; // [15] Inic. Browse
			                  .T.                  )   // [16] Virtual

			aHelp := {}
			aAdd( aHelp, "Migrada?" )
		
			cOrdem := Soma1( cOrdem )
			oStruct:AddField( "MIG2_OK"            , ; // [01] Campo
			                  cOrdem               , ; // [02] Ordem
			                  "Migrada?"           , ; // [03] Titulo
			                  "Migrada?"           , ; // [04] Descricao
			                  aHelp                , ; // [05] Help
			                  "G"                  , ; // [06] Tipo do campo   COMBO, Get ou CHECK
			                  Nil                  , ; // [07] Picture
			                  Nil                  , ; // [08] PictVar
			                  Nil                  , ; // [09] F3
			                  .F.                  , ; // [10] Editavel
			                  ""                   , ; // [11] Folder
			                  ""                   , ; // [12] Group
			                  NiL                  , ; // [13] Lista Combo
			                  0                    , ; // [14] Tam Max Combo
			                  "J208Migred(FwFldGet('MIG2_TBL'))", ; // [15] Inic. Browse
			                  .F.                  )   // [16] Virtual

	End Case

RestArea( aArea )

Return oStruct
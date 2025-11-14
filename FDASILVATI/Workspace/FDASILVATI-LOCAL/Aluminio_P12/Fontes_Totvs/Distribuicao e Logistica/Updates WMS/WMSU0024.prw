#INCLUDE "PROTHEUS.CH" 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0024()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help 
AAdd( aRet, 'WMSU0024')
AAdd( aRet, 'Alteração na tabela de Dados Adicionais do Produto (SB5)')
AAdd( aRet, 'TQNRAR')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo B5_WMSEMB",;
				  "Alteração do campo B5_SERVEMB para não usado"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

SX3->(DbSetOrder(2)) //X3_CAMPO
If SX3->(MsSeek('B5_SERVEMB'))
	aAdd( aSX3, {'SB5'      ,;    //Arquivo
			SX3->X3_ORDEM     ,;    //Ordem
			SX3->X3_CAMPO     ,;    //Campo
			SX3->X3_TIPO      ,;    //Tipo
			SX3->X3_TAMANHO   ,;    //Tamanho
			SX3->X3_DECIMAL   ,;    //Decimal
			SX3->X3_TITULO    ,;    //Titulo
			SX3->X3_TITSPA    ,;    //Titulo SPA
			SX3->X3_TITENG    ,;    //Titulo ENG
			SX3->X3_DESCRIC   ,;    //Descricao
			SX3->X3_DESCSPA   ,;    //Descricao SPA
			SX3->X3_DESCENG   ,;    //Descricao ENG
			SX3->X3_PICTURE   ,;    //Picture
			SX3->X3_VALID     ,;    //VALID
			X3_USADO_NAOUSADO ,;    //USADO
			SX3->X3_RELACAO   ,;    //RELACAO
			SX3->X3_F3        ,;    //F3
			SX3->X3_NIVEL     ,;    //NIVEL
			SX3->X3_RESERV    ,;    //RESERV
			SX3->X3_CHECK     ,;    //CHECK
			SX3->X3_TRIGGER   ,;    //TRIGGER
			SX3->X3_PROPRI    ,;    //PROPRI
			SX3->X3_BROWSE    ,;    //BROWSE
			SX3->X3_VISUAL    ,;    //VISUAL
			SX3->X3_CONTEXT   ,;    //CONTEXT
			SX3->X3_OBRIGAT   ,;    //OBRIGAT
			SX3->X3_VLDUSER   ,;    //VLDUSER
			SX3->X3_CBOX      ,;    //CBOX
			SX3->X3_CBOXSPA   ,;    //CBOX SPA
			SX3->X3_CBOXENG   ,;    //CBOX ENG
			SX3->X3_PICTVAR   ,;    //PICTVAR
			SX3->X3_WHEN      ,;    //WHEN
			SX3->X3_INIBRW    ,;    //INIBRW
			SX3->X3_GRPSXG    ,;    //SXG
			SX3->X3_FOLDER    ,;    //FOLDER
			SX3->X3_PYME})          //PYME
EndIf

If !SX3->(MsSeek('B5_WMSEMB'))
   AAdd(aSX3, {'SB5'       ,;    //Arquivo
		  'F7'               ,;    //Ordem        
		  'B5_WMSEMB'        ,;    //Campo
		  'C'                ,;    //Tipo
		  1                  ,;    //Tamanho
		  0                  ,;    //Decimal
		  'Utiliza Emb.'     ,;    //Titulo 
		  'Usos de Emb.'     ,;    //Titulo SPA
		  'Packag. Uses'     ,;    //Titulo ENG 
		  'Utiliza Embalagem',;    //Descricao 
		  'Usos de Embalaje' ,;    //Descricao SPA
		  'Packaging Uses'   ,;    //Descricao ENG
		  '@!'               ,;    //Picture
		  ''                 ,;    //VALID
		  X3_USADO_USADO     ,;    //USADO 
		  '"2"'              ,;    //RELACAO
		  ''                 ,;    //F3 
		  1                  ,;    //NIVEL 
		  '¸€'               ,;    //RESERV
		  ''                 ,;    //CHECK
		  ''                 ,;    //TRIGGER
		  ''                 ,;    //PROPRI
		  'N'                ,;    //BROWSE
		  'A'                ,;    //VISUAL 
		  'R'                ,;    //CONTEXT
		  ''                 ,;    //OBRIGAT  
		  ''                 ,;    //VLDUSER  
		  '1=Sim;2=Nao'      ,;    //CBOX  
		  '1=Si;2=No'        ,;    //CBOX SPA 
		  '1=Yes;2=No'       ,;    //CBOX ENG 
		  ''                 ,;    //PICTVAR 
		  ''                 ,;    //WHEN 
		  ''                 ,;    //INIBRW
		  ''                 ,;    //SXG
		  '4'                ,;    //FOLDER 
		  'N'})                    //PYME
EndIf

Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuSB5()})
aAdd( aRot, {|| UpdHlpSB5()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela SB5
//--------------------------------------------------------------------
Static Function UpdAtuSB5()
   cQuery := ''
   cTexto := ''
   
   oProcess:IncRegua2( "Atualizando tabela SB5 ..." )
   DbSelectArea("SB5")

   BeginTran()
   
   conout("Atualizando campo B5_WMSEMB - Parte 1 de 2")
   cQuery := "UPDATE "+RetSqlName('SB5')+" SET B5_WMSEMB = '1'"
   cQuery += " WHERE B5_SERVEMB <> ' '"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf
   
   conout("Atualizando campo B5_WMSEMB - Parte 2 de 2")
   cQuery := "UPDATE "+RetSqlName('SB5')+" SET B5_WMSEMB = '2'"
   cQuery += " WHERE B5_SERVEMB = ' '"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf
   
   EndTran()

   cTexto := "Atualizado campo B5_WMSEMB!"
   
Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela SB5
//--------------------------------------------------------------------
Static Function UpdHlpSB5()
   Local cTexto   := ''
   Local aHelpPor :={}
   Local aHelpEng :={}
   Local aHelpSpa :={}
   
   conout("Atualizando Help do campo B5_WMSEMB")
   
   aHelpPor := {"Indica se gera ou não quantidades "  ,"unitizadas para embalagem. "        }
   aHelpSpa := {"Indica si es o no genera cantidades ","unitarias para el embalaje. "       }
   aHelpEng := {"Indicates whether or not generates " ,"unitized quantities for packaging. "}      
   PutHelp( "PB5_WMSEMB", aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += "Atualizado Help do campo B5_WMSEMB"
   
Return cTexto
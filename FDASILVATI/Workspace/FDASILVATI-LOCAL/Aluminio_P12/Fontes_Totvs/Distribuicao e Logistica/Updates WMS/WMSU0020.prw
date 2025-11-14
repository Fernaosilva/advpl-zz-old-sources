#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0020()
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
//aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
//aRet[10] := UpdAtuRot()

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
AAdd( aRet, 'WMSU0020')
AAdd( aRet, 'Relacionamentos do campo IDDCF')
AAdd( aRet, 'THVOUC')
AAdd( aRet, 'WMSU0019')
AAdd( aRet, {;
             {"Criação dos relacionamentos DCF_ID",;
              "(SDB,SC9,SDC,DCT,DCV,D02,D04 e DCR)"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX9 - Relacionamentos
//--------------------------------------------------------------------
Static Function UpdAtuSX9()
Local aSX9    := {}
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)

	If !lWmsNew
		AAdd( aSX9, { ;
		   'DCF'         , ; //X9_DOM
		   '001'         , ; //X9_IDENT
		   'SDB'         , ; //X9_CDOM
		   'DCF_ID'      , ; //X9_EXPDOM
		   'DB_IDDCF'    , ; //X9_EXPCDOM
		   'S'           , ; //X9_PROPRI
		   '1'           , ; //X9_LIGDOM
		   'N'           , ; //X9_LIGCDOM
		   ''            , ; //X9_CONDSQL
		   'S'           , ; //X9_USEFIL
		   'S'           , ; //X9_ENABLE
		   '2'           } ) //X9_VINFIL
	Else
		AAdd( aSX9, { ;
		   'DCF'         , ; //X9_DOM
		   '001'         , ; //X9_IDENT
		   'D12'         , ; //X9_CDOM
		   'DCF_ID'      , ; //X9_EXPDOM
		   'D12_IDDCF'   , ; //X9_EXPCDOM
		   'S'           , ; //X9_PROPRI
		   '1'           , ; //X9_LIGDOM
		   'N'           , ; //X9_LIGCDOM
		   ''            , ; //X9_CONDSQL
		   'S'           , ; //X9_USEFIL
		   'S'           , ; //X9_ENABLE
		   '2'           } ) //X9_VINFIL
	EndIf
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '002'         , ; //X9_IDENT
	   'SC9'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'C9_IDDCF'    , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '003'         , ; //X9_IDENT
	   'SDC'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'DC_IDDCF'    , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '004'         , ; //X9_IDENT
	   'DCT'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'DCT_IDDCF'   , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	   
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '005'         , ; //X9_IDENT
	   'DCV'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'DCV_IDDCF'   , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '006'         , ; //X9_IDENT
	   'D02'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'D02_IDDCF'   , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '007'         , ; //X9_IDENT
	   'D04'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'D04_IDDCF'   , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
	
	AAdd( aSX9, { ;
	   'DCF'         , ; //X9_DOM
	   '008'         , ; //X9_IDENT
	   'DCR'         , ; //X9_CDOM
	   'DCF_ID'      , ; //X9_EXPDOM
	   'DCR_IDORI'   , ; //X9_EXPCDOM
	   'S'           , ; //X9_PROPRI
	   '1'           , ; //X9_LIGDOM
	   'N'           , ; //X9_LIGCDOM
	   ''            , ; //X9_CONDSQL
	   'S'           , ; //X9_USEFIL
	   'S'           , ; //X9_ENABLE
	   '2'           } ) //X9_VINFIL
   
Return (aSX9)

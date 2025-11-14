#INCLUDE 'PROTHEUS.CH'

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0039()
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
AAdd( aRet, 'WMSU0039')
AAdd( aRet, 'Criação do campo DCW_TPCONF e do grupo de perguntas WMSA320A.')
AAdd( aRet, '')
AAdd( aRet, '')
AAdd( aRet, {;
				 {'Criação do campo DCW_TPCONF e do grupo de perguntas WMSA320A.'};
			})

Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

//
// Campos Tabela D0K
//
aAdd( aSX3, { ;
    'DCW'                                                   ,; //X3_ARQUIVO
    '03'                                                    ,; //X3_ORDEM
    'DCW_TPCONF'                                            ,; //X3_CAMPO
    'C'                                                     ,; //X3_TIPO
    1                                                       ,; //X3_TAMANHO
    0                                                       ,; //X3_DECIMAL
    'Tipo Conf.'                                            ,; //X3_TITULO
    ''                                                      ,; //X3_TITSPA
    ''                                                      ,; //X3_TITENG
    'Tipo da Conferência'                                   ,; //X3_DESCRIC
    ''                                                      ,; //X3_DESCSPA
    ''                                                      ,; //X3_DESCENG
    '9'                                                     ,; //X3_PICTURE
    'Pertence("12")'                                        ,; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)    ,; //X3_USADO
    '"1"'                                                   ,; //X3_RELACAO
    ''                                                      ,; //X3_F3
    0                                                       ,; //X3_NIVEL
    Chr(254) + Chr(192)                                     ,; //X3_RESERV
    ''                                                      ,; //X3_CHECK
    ''                                                      ,; //X3_TRIGGER
    'S'                                                     ,; //X3_PROPRI
    'S'                                                     ,; //X3_BROWSE
    'A'                                                     ,; //X3_VISUAL
    'R'                                                     ,; //X3_CONTEXT
    ''                                                      ,; //X3_OBRIGAT
    ''                                                      ,; //X3_VLDUSER
    '1=Pré-Nota;2=Documento Entrada'                        ,; //X3_CBOX
    ''                                                      ,; //X3_CBOXSPA
    ''                                                      ,; //X3_CBOXENG
    ''                                                      ,; //X3_PICTVAR
    ''                                                      ,; //X3_WHEN
    ''                                                      ,; //X3_INIBRW
    ''                                                      ,; //X3_GRPSXG
    ''                                                      ,; //X3_FOLDER
    'S'                                                     ,; //X3_PYME
    ''                                                      ,; //X3_ORTOGRA
    'N'                                                     }) //X3_IDXFLD

Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| AtuSX1()})

Return aRot

//--------------------------------------------------------------------
/*/{Protheus.doc} AtuSX1
Atualização do SX1 - Perguntas

@author TOTVS Protheus
@since  13/03/2017
@obs    Gerado por EXPORDIC - V.5.3.1.1 EFS / Upd. V.4.21.16 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AtuSX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }

aAdd( aDados, {'WMSA320A','01','Documento De ?','¿De documento ?','Document From ?','MV_CH1','C',9,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','018','','',''} )
aAdd( aDados, {'WMSA320A','02','Documento Até ?','¿A documento ?','Document To ?','MV_CH2','C',9,0,0,'G','','MV_PAR02','','','ZZZZZZZZZ','ZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','','','018','','',''} )
aAdd( aDados, {'WMSA320A','03','Fornecedor De ?','¿De proveedor ?','Supplier From ?','MV_CH3','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','001','','',''} )
aAdd( aDados, {'WMSA320A','04','Fornecedor Até ?','¿A proveedor ?','Supplier To ?','MV_CH4','C',6,0,0,'G','','MV_PAR04','','','ZZZZZZ','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','','','001','','',''} )
aAdd( aDados, {'WMSA320A','05','Loja De ?','¿De tienda ?','Store From ?','MV_CH5','C',2,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','002','','',''} )
aAdd( aDados, {'WMSA320A','06','Loja Até ?','¿A tienda ?','Store To ?','MV_CH6','C',2,0,0,'G','','MV_PAR06','','','ZZ','ZZ','','','','','','','','','','','','','','','','','','','','','','','002','','',''} )
aAdd( aDados, {'WMSA320A','07','Data Digitação De ?','¿De fecha emision ?','Issue Date From ?','MV_CH7','D',8,0,0,'G','','MV_PAR07','','','01/01/10','01/01/10','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'WMSA320A','08','Data Digitação Até ?','¿A fecha emision ?','Issue Date To ?','MV_CH8','D',8,0,0,'G','','MV_PAR08','','','12/31/17','31/12/17','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'WMSA320A','09','Tipo Conferência?','','','MV_CH0','N',1,0,1,'C','','MV_PAR09','Pré-Nota','','','','','Docto Entrada','','','','','','','','','','','','','','','','','','','','','','','',''} )

//
// Atualizando dicionário
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aDados )
	If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

RestArea( aAreaDic )
RestArea( aArea )

Return "Grupo de perguntas WMSA320A criado com sucesso."

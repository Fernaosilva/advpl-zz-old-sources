#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0015()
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
AAdd( aRet, 'WMSU0015')
AAdd( aRet, 'Inclusão do campo Documento no grupo 018 (DCS)')
AAdd( aRet, 'IRM1193')
AAdd( aRet, 'WMSU0014')
AAdd( aRet, {;
             {"Alteração do campo DCS_DOCTO"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

//-- Verifica se o campo faz parte de um grupo e ajsuta tamanho
SX3->(DbSetOrder(2))
SXG->(DbSetOrder(1))
If SX3->(MsSeek("DCS_DOCTO")) .And. SXG->(MsSeek("018"))
   AAdd(aSX3,{'DCS',;               //Arquivo
         SX3->X3_ORDEM,;            //Ordem
         'DCS_DOCTO',;              //Campo
         SX3->X3_TIPO,;             //Tipo
         SXG->XG_SIZE,;             //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO,;           //Titulo
         SX3->X3_TITSPA,;           //Titulo SPA
         SX3->X3_TITENG,;           //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID   ,;         //VALID
         SX3->X3_USADO   ,;         //USADO
         SX3->X3_RELACAO ,;         //RELACAO
         SX3->X3_F3      ,;         //F3
         SX3->X3_NIVEL   ,;         //NIVEL
         SX3->X3_RESERV  ,;         //RESERV
         SX3->X3_CHECK   ,;         //CHECK
         SX3->X3_TRIGGER ,;         //TRIGGER
         SX3->X3_PROPRI  ,;         //PROPRI
         SX3->X3_BROWSE  ,;         //BROWSE
         SX3->X3_VISUAL  ,;         //VISUAL
         SX3->X3_CONTEXT ,;         //CONTEXT
         SX3->X3_OBRIGAT ,;         //OBRIGAT
         SX3->X3_VLDUSER ,;         //VLDUSER
         SX3->X3_CBOX    ,;         //CBOX
         SX3->X3_CBOXSPA ,;         //CBOX SPA
         SX3->X3_CBOXENG ,;         //CBOX ENG
         SX3->X3_PICTVAR ,;         //PICTVAR
         SX3->X3_WHEN    ,;         //WHEN
         SX3->X3_INIBRW  ,;         //INIBRW
         '018',;                    //SXG
         SX3->X3_FOLDER  ,;         //FOLDER
         'S'})                      //PYME
EndIf

Return (aSX3)

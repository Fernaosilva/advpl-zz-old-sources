#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de  dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0033()
Local aRet    := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }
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
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
aRet[09] := UpdAtuSX6()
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
AAdd( aRet, 'WMSU0033')
AAdd( aRet, 'Parâmetro referente ao processo de aglutinação das O.S. de expedição')
AAdd( aRet, 'TTRWSR')
AAdd( aRet, '')
AAdd( aRet, {"Criação do parâmetro MV_WMSACEX"})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6 := {}

	aAdd( aSX6, {'  ','MV_WMSACEX','C','Aglutina serviços na expedição   ?','', '','0=Não aglutina ; 1=Aglutina por Carga;','','','2=Aglutina por Carga/Cliente;','','','0','0','0','U','', '','','','',''} ) 

Return (aSX6)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------

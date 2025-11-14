#Include 'Protheus.ch' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0006()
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
AAdd( aRet, 'WMSU0006')
AAdd( aRet, 'Atualização tipos de estrutura (DC8)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Atualização tipos de estrutura (DC8)"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| AjustaSX3()})

Return (aRot)

//--------------------------------------------------------------------
// Função para atualização do VALID do campo DC8_TPESTR
//--------------------------------------------------------------------
Static Function AjustaSX3()
Local cTexto   := ''
DbSelectArea('SX3')
SX3->(DbSetOrder(2))
//--Pesquisa um campo existente para gravar
If SX3->(DbSeek('DC8_TPESTR'))
	RecLock('SX3',.F.)
	SX3->X3_VALID   := 'Pertence("123456")'
	SX3->X3_CBOX    := '1=Pulmao;2=Picking;3=Cross Docking;4=Blocado;5=Box/Doca;6=Blocado Fracionado'
	SX3->X3_CBOXSPA := '1=Pulmon;2=Picking;3=Cross Docking;4=En bloque;5=Box/Darsena;6=Blocado Fracionado'
	SX3->X3_CBOXENG := '1=Refill;2=Picking;3=Cross Docking;4=Block;5=Box/Dock;6=Fragmented Block'
	MsUnlock()
	cTexto := 'Alterado a validação do campo DC8_TPESTR'
EndIf
SX3->(DbSetOrder(1))
Return cTexto

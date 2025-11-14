#Include "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MEUFILTRO º JOSE DONIZETE DOS REIS SILVA  º Data ³  04/12/2006 º±±
±±                        JOAO CANDIDO MARCONDES NETO                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtra o TES de acordo com o tipo de movimento escolhido      º±±
±±º          ³ pelo usuário.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Filtro no SXB do SF4.                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FiltroTES

// Variáveis da Função.
Local _lRet  	:= .t.

// Verifica se o tipo de movimento foi informado.
If FUNNAME()=="MATA103"      // Se for acionado da Nota fiscal de compras
	
	If !Empty(acols[n,GDFieldPos("D1_OPER")]) // Foi informado tipo de movimento...
		If Alltrim(SF4->F4_ZZTM) == Alltrim(acols[n,GDFieldPos("D1_OPER")])
			_lRet := .t.
		Else
			_lRet := .f.
		EndIf
	Else // Não foi informado tipo de movimento.
		_lRet := .t.
	EndIf
	
ELSEIF FUNNAME()=="MATA121"  // Se for acionado do Pedido de compras

	If !Empty(acols[n,GDFieldPos("C7_OPER")]) // Foi informado tipo de movimento...
		If Alltrim(SF4->F4_ZZTM) == Alltrim(acols[n,GDFieldPos("C7_OPER")])
			_lRet := .t.
		Else
			_lRet := .f.
		EndIf
	Else // Não foi informado tipo de movimento.
		_lRet := .t.
	EndIf
	
ELSEIF FUNNAME()=="MATA410"  // Se for acionado do Pedido de vendas

	If !Empty(acols[n,GDFieldPos("C6_OPER")]) // Foi informado tipo de movimento...
		If Alltrim(SF4->F4_ZZTM) == Alltrim(acols[n,GDFieldPos("C6_OPER")])
			_lRet := .t.
		Else
			_lRet := .f.
		EndIf
	Else // Não foi informado tipo de movimento.
		_lRet := .t.
	EndIf

Else                         //  Se for acionado de outros modulos
	_lRet := .t.
EndIF

// Filtro se o TES estiver bloqueado.
If SF4->F4_MSBLQL=="1"
	_lRet := .f.
EndIf

// Fim do programa.
Return(_lRet)

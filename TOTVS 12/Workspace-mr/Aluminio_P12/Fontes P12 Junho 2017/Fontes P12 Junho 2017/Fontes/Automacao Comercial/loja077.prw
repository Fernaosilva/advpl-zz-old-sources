#INCLUDE "LOJA077.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LOJA077  º Autor ³  Vendas Clientes   º Data ³  29/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Interface do Cadastro de Pacotes x Acoes.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA077()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local cString := "MBC"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a gravacao da tabela dos pacotes MBB caso nao existam.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MBB")
DbSetOrder(1)

If !DbSeek(xFilial("MBB")+"0000001")
	RecLock("MBB",.T.)
	MBB->MBB_FILIAL := xFilial("MBB")
	MBB->MBB_CODIGO := "0000001"
	MBB->MBB_DESC   := STR0001 //"Pacote de PRODUTOS"
	MBB->(msunlock())
EndIf

If !DbSeek(xFilial("MBB")+"0000002")
	RecLock("MBB",.T.)
	MBB->MBB_FILIAL := xFilial("MBB")
	MBB->MBB_CODIGO := "0000002"
	MBB->MBB_DESC   := STR0002 //"Pacote de MANUT.PRECOS"
	MBB->(msunlock())
EndIf

If !DbSeek(xFilial("MBB")+"0000003")
	RecLock("MBB",.T.)
	MBB->MBB_FILIAL := xFilial("MBB")
	MBB->MBB_CODIGO := "0000003"
	MBB->MBB_DESC   := STR0003 //"Pacote de REGRA DE DESCONTOS"
	MBB->(msunlock())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a gravacao da tabela das acoes MBD caso nao existam.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MBD")
DbSetOrder(1)

If !DbSeek(xFilial("MBD")+"0000001")
	RecLock("MBD",.T.)
	MBD->MBD_FILIAL := xFilial("MBD")
	MBD->MBD_CODIGO := "0000001"
	MBD->MBD_DESC   := STR0004 //"Codigo de acao de atualizacao de dados"
	MBD->(msunlock())
EndIf

If !DbSeek(xFilial("MBD")+"0000002")
	RecLock("MBD",.T.)
	MBD->MBD_FILIAL := xFilial("MBD")
	MBD->MBD_CODIGO := "0000002"
	MBD->MBD_DESC   := STR0005 //"Codigo de acao de impressao de etiquetas"
	MBD->(msunlock())
EndIf

If !DbSeek(xFilial("MBD")+"0000003")
	RecLock("MBD",.T.)
	MBD->MBD_FILIAL := xFilial("MBD")
	MBD->MBD_CODIGO := "0000003"
	MBD->MBD_DESC   := STR0006 //"Codigo de acao de geraçao de cargas"
	MBD->(msunlock())
EndIf

If !DbSeek(xFilial("MBD")+"0000004")
	RecLock("MBD",.T.)
	MBD->MBD_FILIAL := xFilial("MBD")
	MBD->MBD_CODIGO := "0000004"
	MBD->MBD_DESC   := STR0007 //"Codigo de acao de geraçao dos arquivos GERTEC"
	MBD->(msunlock())
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta interface com as opcoes de Visualizacao, Inclusao, Alteracao e Exclusao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("MBC")
DbSetOrder(1)

AxCadastro(cString,STR0008,cVldAlt,cVldExc) //"Cadastro Pacote x Ações"

Return

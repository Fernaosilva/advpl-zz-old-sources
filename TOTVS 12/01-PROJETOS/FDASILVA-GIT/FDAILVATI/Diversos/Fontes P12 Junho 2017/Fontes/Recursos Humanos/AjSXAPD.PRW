#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXAPD    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±ºMatheus M.  ³ 20/09/2016³ TVWCPN      ³ Ajustes para a descrição do browse  ³±±
±±º            ³           ³             ³ na tabela de QUESTÕES não duplicar  ³±±
±±º            ³           ³             ³ os campos.                          ³±±
±±º Isabel N.  ³ 25/04/2017³ DRHPONTP-96 ³Ajuste no campo RD8_HABIL p/ trazer a³±±
±±º            ³           ³             ³RBJ ao invés da RBG na Cons.Padrão.  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Main function APDLoad()
Local lRet := .T.

lRet := fChkConv12()
If !lRet
 	Return
Endif

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

If SX3->(dbSeek("QO_QUEST")) .And. Alltrim(SX3->X3_BROWSE) <> 'N'
	RecLock("SX3",.F.)
		SX3->X3_BROWSE := 'N'
	SX3->(MsUnlock())
EndIf

// - Campo Espelho da descrição da questão. 
If SX3->(dbSeek("QO_DMEMO")) .And. Alltrim(SX3->X3_BROWSE) == 'N'
	RecLock("SX3",.F.)
		SX3->X3_BROWSE := 'S'
	SX3->(MsUnlock())
EndIf

// - Campo de Descrição Detalhada. 
If SX3->(dbSeek("QO_MEMO")) .And. Alltrim(SX3->X3_BROWSE) == 'N'
	RecLock("SX3",.F.)
		SX3->X3_BROWSE := 'S'
		SX3->X3_INIBRW := 'MSMM(SQO->QO_CODMEM,80)'
	SX3->(MsUnlock())
EndIf

// - Consulta Padrão das Habilidades Relacionadas aos itens de Competência
dbSelectArea("SXB")
dbSetOrder(1)
If (SXB->(DbSeek("RBJRD8")))
	If (SX3->(dbSeek("RD8_HABIL"))) .And. Alltrim(SX3->X3_F3) == 'RBG'
		RecLock("SX3",.F.)
			SX3->X3_F3 := 'RBJRD8'
		SX3->(MsUnlock())
	EndIf
EndIf

Return (.T.)
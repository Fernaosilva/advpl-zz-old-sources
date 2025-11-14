#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M410LIOK  º Autor ³ FENANDOSILVA     º Data ³  03/04/2017   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ VALIDAR PRODUTO REVISADO.                                  º±±
±±º          ³ VALIDAR QUANTIDADE DO MOQ DO PRODUTOS PELA TABELA DE PREÇO º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                               
                                    

User Function MT120LOK()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cString := ""
Local lRet := .T.
Local aAreaSB1 	:= SB1->(GetArea())
Local aAreaSB1 	:= SB1->(GetArea())
Local nPosProd 	:= GDFieldPos("C7_PRODUTO")
Local nTabpre	:= GDFieldPos("C7_CODTAB")
Local nMoeda	:= GDFieldPos("C7_MOEDA")
Local cAprov	:= GDFieldPos("C7_APROV")

//IF !empty(acols[n,ntabpre])
//MsgAlert("Entramos!")
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+aCols[ n , nPosProd ])
	
	If  SB1->B1_ZZREVIS <> 'S'
		MsgAlert("NÃO SERÁ POSSIVEL PROSSEGUIR PRODUTO: " + aCols[ n , nPosProd ] + " NÃO REVISADO!!")
		lRet := .F.
	ENDIF
	If nMoeda == '1'
		If cAprov<>'000009'
			MsgAlert("Para Moeda:" + nMoeda + " utilizar o grupo de Aprovadores: 000009")
			lRet := .F.
		EndIf
	Else nMoeda == '2' 
		If cAprov <>'000007'
			MsgAlert("Para Moeda:" + nMoeda + " utilizar o grupo de Aprovadores: 000007")
			lRet := .F.
		EndIf
	Else nMoeda == '3' 
		If cAprov <>'000014'
			MsgAlert("Para Moeda:" + nMoeda + " utilizar o grupo de Aprovadores: 000014")
			lRet := .F.
		EndIf
	EndIf
//ENDIF	
//MsgAlert("Sem tabela!")	
Return (lRet)
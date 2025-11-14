#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM25 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 13/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Altera o campo Produto Importado na SC por item.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Solicit. Compras - Botao Alt. Status Importado	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO A024/11 - Chamado: 235703						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                    				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM25()

Local _aAreaAtu := GetArea()
Local _cUsers   := UPPER(Alltrim(GetNewPar("CE_USRIMPO","Administrador")))
Local _nOpc     := 0
Local _nImpSC1  := 0
Local _nImpOpc  := 0
Local _bOk , _bCan
Local _oDlgImp , _oRadio

//Valida se usuario esta autorizado
If !UPPER(Alltrim(cUserName)) $ _cUsers
	Aviso( "CE_USRIMPO" , "Usuário não autorizado a utilizar essa rotina. Solicite liberação ao departamento de suprimentos !" , {"Ok"} )
	Return
EndIf

//Valida se SC esta em aberto
If SC1->C1_IMPORT == "S"
	_nImpSC1 := 1
	_nImpOpc := 1
	If !Empty(SC1->C1_NUM_SI)
		Aviso( "SC com SI" , "Não é permitido alterar a SC pois a mesma já gerou uma SI. Favor verificar !" , {"Ok"} )
		Return
	EndIf
Else
	_nImpSC1 := 2
	_nImpOpc := 2
	If !Empty(SC1->C1_PEDIDO)
		Aviso( "SC com PC" , "Não é permitido alterar a SC pois a mesma já gerou um PC. Favor verificar !" , {"Ok"} )
		Return
	ElseIf !Empty(SC1->C1_COTACAO)
		Aviso( "Cotação" , "Não é permitido alterar a SC pois a mesma já gerou uma cotação. Favor verificar !" , {"Ok"} )
		Return
	EndIf
EndIf

//Abre tela para alterar o campo C1_IMPORT
DEFINE MSDIALOG _oDlgImp TITLE OemToAnsi("Produto Importado") FROM	153,005 TO 275,361 PIXEL 
@015,010 Say "Número/Item da SC: " + SC1->C1_NUM + "/" + SC1->C1_ITEM  SIZE 150,7 OF _oDlgImp PIXEL
@025,010 Say "Produto: " + Alltrim(SC1->C1_PRODUTO) + " - " + Alltrim(Substr(SC1->C1_DESCRI,1,40)) SIZE 150,007 OF _oDlgImp PIXEL
@035,010 Say "Produto Importado:" SIZE 150,7 OF _oDlgImp PIXEL
@035,060 Radio _oRadio VAR _nImpOpc ITEMS "Sim" , "Não" SIZE 70,10 OF _oDlgImp PIXEL    
_bOk  := {|| _nOpc:=1,_oDlgImp:End() }
_bCan := {|| _nOpc:=0,_oDlgImp:End() }
ACTIVATE MSDIALOG _oDlgImp CENTERED ON INIT EnchoiceBar(_oDlgImp,_bOk,_bCan)

//Grava a Alteracao - se clicou em OK e se foi selecionado uma opcao diferente do que ja estava gravado
If _nOpc = 1 .AND. (_nImpSC1 <> _nImpOpc)
	If MsgYesNo("Confirma a alteração?" ,"AVISO") 
		Reclock("SC1",.F.)
		SC1->C1_IMPORT  := Iif(_nImpOpc=1,"S","N")
		SC1->C1_COTACAO := Iif(_nImpOpc=1,"IMPORT","")
		SC1->(MsUnlock())
		Aviso( "Sucesso" , "Solicitação alterada com sucesso !" , {"Ok"} )
	EndIf
EndIf

RestArea(_aAreaAtu)

Return
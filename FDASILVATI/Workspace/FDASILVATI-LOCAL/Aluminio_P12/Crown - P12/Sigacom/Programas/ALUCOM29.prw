#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM29 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 17/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Recusa de SC, solicitando o motivo			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Solicit. Compras - Botao Recusa SC				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO A019/09 - Chamado:  254830						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³15/05/13³ Chamado 268677 - Ajuste na funcao SendMail   ³±±
±±³               ³        ³ para email com autenticacao			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³08/10/15³ Chamado 332706 - Ajuste na conta que envia o ³±±
±±³               ³        ³ email 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM29()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _nOpc     := 0
Local _cNumSC   := SC1->C1_NUM
Local _cNomeApr := SC1->C1_NOMAPRO
Local _cSolic   := SC1->C1_USER
Local _cComprad := SC1->C1_CODCOMP
Local _dDtLibSC := SC1->C1_DATALIB

//Variaveis Privadas
Private _nMotOpc  := 0
Private _nQtdRegs := 0
Private _cMemoDet := ""
Private _cCodUsr  := ""
Private _cMot1    := ""
Private _cMot2    := ""
Private _cMot3    := ""
Private _cMot4    := ""
Private _cMotSel  := ""
Private _bOk , _bCan
Private _oDlgImp , _oRadio

//Valida se usuario pode utilizar a rotina
If !COM29USR()
	Aviso( "Acesso" , "Usuário não autorizado a utilizar essa rotina!!!" , {"Ok"} )
	RestArea(_aAreaAtu)
	Return
EndIf

//Atualiza as variaveis com os motivos
COM29MOT()

//Abre tela para selecionar o motivo da recusa da SC
DEFINE MSDIALOG _oDlgImp TITLE OemToAnsi("Recusa de SC") FROM 153,005 TO 520,550 PIXEL
@005,010 Say "Número da SC: " + SC1->C1_NUM SIZE 150,7 OF _oDlgImp PIXEL
@015,010 Say "Selecione abaixo o motivo da recusa: " SIZE 150,7 OF _oDlgImp PIXEL
@025,010 Radio _oRadio VAR _nMotOpc ITEMS _cMot1,_cMot2,_cMot3,_cMot4 SIZE 250,100 OF _oDlgImp PIXEL    
@065,010 Say "Detalhes:" SIZE 300,8 PIXEL OF _oDlgImp
@075,010 Get _cMemoDet SIZE 250,90 MEMO PIXEL OF _oDlgImp
_bOk  := {|| _nOpc:=1,If( COM29VLD(_cNumSC) , _oDlgImp:End() , .F. ) }
_bCan := {|| _nOpc:=0,_oDlgImp:End() }
ACTIVATE MSDIALOG _oDlgImp CENTERED ON INIT EnchoiceBar(_oDlgImp,_bOk,_bCan)

//Grava a Alteracao, se clicou em OK
If _nOpc = 1

	If MsgYesNo("Confirma Recusa da SC?" ,"AVISO") 

		//Atualiza a SC
		Processa( {|| COM29GRV(_cNumSC)} , "Aguarde!!!" , "Atualizando a SC ..." )

		//Grava Log da operacao
		COM29LOG(_cNumSC,_dDtLibSC,_cNomeApr,_cSolic,_cComprad)

		//Envia Email aos repsonsaveis
		COM29EML(_cNumSC,_cSolic,_cNomeApr)
            
		//Alerta ao usuario
		Aviso( "Sucesso" , "Solicitação recusada com sucesso !" , {"Ok"} )
		
	EndIf

EndIf

RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29USR ³ Autor ³ Felipe Geraldo        ³ Data ³ 17.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se usuario pode utilizar a rotina de Recusa da SC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Liberada apenas para aprovadores e equipe de suprimentos	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29USR()

Local _aAreaAnt := GetArea()
Local _aAreaSAK := SAK->(GetArea())
Local _aRetPSW  := {}
Local _cDepto   := ""
Local _lRet     := .F.

//Mostra a opcao caso o usuario seja de suprimentos
_cCodUsr := ""
PSWOrder(2)
If PSWSeek(cUserName,.T.)
	_aRetPSW := PSWRet(1)
	If Len(_aRetPSW) > 0
		_cCodUsr := _aRetPSW[1,1]
		_cDepto  := Upper(Alltrim(_aRetPSW[1,12]))
		If _cDepto == "SUPRIMENTOS"
			_lRet := .T.
		EndIf
	EndIf
EndIf

//Mostra a opcao caso seja aprovador
If !Empty(_cCodUsr) .AND. !_lRet
	dbSelectArea("SAK")
	dbSetOrder(2)
	If dbSeek( xFilial("SAK") + _cCodUsr  )
		_lRet := .T.
	EndIf
EndIf

RestArea(_aAreaSAK)
RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29MOT ³ Autor ³ Felipe Geraldo        ³ Data ³ 17.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ BUSCA OS MOTIVOS NO CADASTRO	PC3							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29MOT()

Local _aAreaAnt := GetArea()

dbSelectArea("PC3")
dbSetOrder(1)
PC3->(dbGoTop())
While PC3->(!Eof())
	If Empty(_cMot1)
		_cMot1 := Alltrim(PC3->PC3_DESCMO)
	ElseIf Empty(_cMot2) 
		_cMot2 := Alltrim(PC3->PC3_DESCMO)
	ElseIf Empty(_cMot3)
		_cMot3 := Alltrim(PC3->PC3_DESCMO)
	ElseIf Empty(_cMot4)
		_cMot4 := Alltrim(PC3->PC3_DESCMO)
	Else
		Exit
	EndIf
	PC3->(dbSkip())
End

RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29VLD ³ Autor ³ Felipe Geraldo        ³ Data ³ 17.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VALIDA A TELA E SE A SC PODE SER RECUSADA 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29VLD(_cNumSC)

Local _aAreaAnt := GetArea()
Local _aAreaSC1 := SC1->(GetArea())
Local _lRet := .T.

//Validacao se algum item da SC nao pode ser recusado
dbSelectArea("SC1")
dbSetOrder(1)
dbSeek( xFilial("SC1") + _cNumSC )
While SC1->(!Eof()) .AND. xFilial("SC1") == SC1->C1_FILIAL .AND. _cNumSC == SC1->C1_NUM

	If !Empty(SC1->C1_RESIDUO) //Item da SC eliminado por Residuo
		_lRet := .F.
		Aviso( "Resíduo" , "A SC não poderá ser recusada pois o  ítem " + SC1->C1_ITEM + " está eliminado por resíduo." , {"Ok"} )
		Exit
	ElseIf SC1->C1_IMPORT == "S" .AND. !Empty(SC1->C1_NUM_SI) //Item de importado que ja gerou SI
		_lRet := .F.
		Aviso( "SC com SI" , "A SC não poderá ser recusada pois o ítem " + SC1->C1_ITEM + " já gerou uma SI." , {"Ok"} )
		Exit
	ElseIf !Empty(SC1->C1_PEDIDO) //Item da SC ja gerou PC
		_lRet := .F.
		Aviso( "SC com PC" , "A SC não poderá ser recusada pois o ítem " + SC1->C1_ITEM + " já gerou um PC." , {"Ok"} )
		Exit
	ElseIf !Empty(SC1->C1_COTACAO) .AND. Alltrim(SC1->C1_COTACAO) <> "IMPORT" //Item da SC ja gerou cotacao
		_lRet := .F.
		Aviso( "Cotação" , "A SC não poderá ser recusada pis o ítem " + SC1->C1_ITEM + " já gerou uma cotação." , {"Ok"} )
		Exit
	EndIf
	
	//Contador da qtde de itens da SC
	_nQtdRegs := _nQtdRegs + 1
	
	//Posiciona proximo registro do SC1
	SC1->(dbSkip())
	
End	

//Validacao se foi selecionada alguma opcao
If _lRet .AND. _nMotOpc = 0
	Aviso( "Motivo" , "Favor selecionar um dos motivos antes de confirmar a recusa !" , {"Ok"} )
	_lRet := .F.
EndIf

//Validacao se foi informado detalhes caso selecionado outros
If _lRet .AND. _nMotOpc = 4 .AND. Empty(_cMemoDet)
	Aviso( "Detalhes" , "Favor informar os detalhes do motivo da recusa !" , {"Ok"} )
	_lRet := .F.	
EndIf

RestArea(_aAreaSC1)
RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 17.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a recusa na SC (tabela SC1)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29GRV(_cNumSC)

Local _aAreaAnt := GetArea()
Local _aAreaSC1 := SC1->(GetArea())

//Regua de Processamento
ProcRegua(_nQtdRegs)

dbSelectArea("SC1")
dbSetOrder(1)
dbSeek( xFilial("SC1") + _cNumSC )
While SC1->(!Eof()) .AND. xFilial("SC1") == SC1->C1_FILIAL .AND. _cNumSC == SC1->C1_NUM

	//Incrementa a regua de processamento
	IncProc( "Aguarde,  Atualizando a SC..." )

	//Atualiza o SC1 (status rejeicao)
	SC1->(Reclock("SC1",.F.))
	SC1->C1_APROV   := "R"
	SC1->C1_NOMAPRO := ""
	SC1->C1_WF      := ""
	SC1->C1_LIBERAD := ""
	SC1->C1_CRWUSUL := ""
	SC1->C1_CRWCOTL := ""
	SC1->C1_DATALIB := CTOD("")
	SC1->(MsUnlock())
	
	//Proximo Item da SC
	SC1->(dbSkip())

End

RestArea(_aAreaSC1)
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29LOG ³ Autor ³ Felipe Geraldo        ³ Data ³ 18.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o log de recusa da SC		    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29LOG(_cNumSC,_dDtLibSC,_cNomeApr,_cSolic,_cComprad)

Local _aAreaAnt := GetArea()

//Motivo Selecionado
_cMotSel := Iif(_nMotOpc=1,Alltrim(_cMot1),Iif(_nMotOpc=2,Alltrim(_cMot2),Iif(_nMotOpc=3,Alltrim(_cMot3),Alltrim(_cMot4))))

//Grava o Log
dbSelectArea("PC4")
PC4->(Reclock("PC4",.T.))
PC4->PC4_FILIAL := xFilial("PC4")
PC4->PC4_NUMSC  := _cNumSC
PC4->PC4_DTRECU := Date()
PC4->PC4_HRRECU := Time()
PC4->PC4_DTAPSC := _dDtLibSC
PC4->PC4_CODSOL := _cSolic
PC4->PC4_APROSC := Alltrim(_cNomeApr)
PC4->PC4_CODCOM := _cComprad
PC4->PC4_USEREC := _cCodUsr
PC4->PC4_DESCMO := _cMotSel
PC4->PC4_DETMOT := Alltrim(_cMemoDet)
PC4->(msUnlock())

RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM29EML ³ Autor ³ Felipe Geraldo        ³ Data ³ 18.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email aos responsaveis (solicitante e aprovador)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM29EML(_cNumSC,_cSolic,_cNomeApr)

Local _aAreaAnt := GetArea()
Local _aRetPSW  := {}
Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraRec	:= Time()
Local _cMensag  := ""
Local _cDestina := ""
Local _cNomeSol := ""
Local _dDataRec	:= Date()

//Busca o Email do Solicitante
PSWOrder(1)
If PSWSeek(_cSolic,.T.)
	_aRetPSW := PSWRet(1)
	If Len(_aRetPSW) > 0
		_cNomeSol := Alltrim(_aRetPSW[1,2])
		_cDestina := Iif(!Empty(_aRetPSW[1,14]),Alltrim(_aRetPSW[1,14]),"")
	EndIf
EndIf

//Se o usuario que esta recusando eh o mesmo que aprovou a SC, o aprovador nao recebe o email
If !Empty(_cNomeApr) .AND. Upper(Alltrim(cUserName)) <> Upper(Alltrim(_cNomeApr))

	//Busca o Email do Aprovador
	PSWOrder(2)
	If PSWSeek(_cNomeApr,.T.)
		_aRetPSW := PSWRet(1)
		If Len(_aRetPSW) > 0
			_cDestina := _cDestina + ";" + Iif(!Empty(_aRetPSW[1,14]),Alltrim(_aRetPSW[1,14]),"")
		EndIf
	EndIf
EndIf

If !Empty(_cDestina)

	_cMensag := "A Solicitação de Compras " + _cNumSC + " foi recusada por " + Alltrim(cUserName) + " em " + DtoC(_dDataRec) + " <br><br>"
	_cMensag += "Motivo: <br>"
	_cMensag += _cMotSel + "<br><br>"
	_cMensag += "Detalhes: <br>"
	_cMensag += Alltrim(_cMemoDet) + "<br><br>"
	_cMensag += "Favor corrigir a SC e solicitar nova aprovação. <br><br>"
	_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
	_cMensag += "Data: " + DtoC(_dDataRec) + " Hora: " + _cHoraRec + _cEOL + "<br>"
	_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
	_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
	
	EnviaEml(_cDestina,"","Solicitação de Compra " + _cNumSC + " Recusada" ,_cMensag,"",.T.,"suprimentos@crowncork.com.br")

Else
	Aviso( "Email" , "Não foi localizado o endereço de email do solicitante: " + _cSolic + " / aprovador: " + Alltrim(_cNomeApr) + ;
		". Entre em contato com a equipe de TI e solicite o ajuste no cadastro dos usuários." , {"Ok"} )
EndIf

RestArea(_aAreaAnt)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ EnviaEml ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 13/09/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao generica para envio de e-mail                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1: e-mail do destinatário                              º±±
±±º          ³ ExpC2: e-mail da cópia                                     º±±
±±º          ³ ExpC3: assunto do e-mail                                   º±±
±±º          ³ ExpC4: texto do e-mail                                     º±±
±±º          ³ ExpC5: anexos do e-mail                                    º±±
±±º          ³ ExpL1: exibe mensagem de envio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno  ³ ExpL2: .T. - envio realizado                               º±±
±±º          ³        .F. - não enviado                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Obs      ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL      	      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º PROGRAMADOR ³  DATA  ³ ALTERACAO OCORRIDA               			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             ³        ³                    				              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function EnviaEml(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem,_cFrom)

//Variaveis Locais
Local _lRet	:= .T.
Local _cCadastro := "Envio de e-mail"

// Efetua validações 
If Empty(_cMailDestino)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Conta de e-mail de destino não informada. Entre em contato com TI e solicite o ajuste do parâmetro CE_EMAILSP. Envio não será realizado.",;
				{"&Ok"},,;
				"Conta de e-mail Destino" )
	EndIf
	_lRet := .F.
EndIf

If Empty(_cAssunto)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Assunto do e-mail não informado. Envio não será realizado.",;                                       	
				{"&Ok"},,;
				"Assunto de e-mail" )
	EndIf
	_lRet := .F.
EndIf

If Empty(_cTexto)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Texto do e-mail não informado. Envio não será realizado.",;
				{"&Ok"},,;
				"Texto de e-mail" )
	EndIf
	_lRet := .F.
EndIf

If _lRet
	If _lMensagem
		Processa({|| _lRet := SendMail(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem,_cFrom)}, "Envio de E-Mail", "Preparando e-mail para envio")
	Else
		_lRet := SendMail(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem,_cFrom)
	EndIf
EndIf

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ SendMail ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 13/09/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Função complementar para envio do e-mail                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1: e-mail do destinatário                              º±±
±±º          ³ ExpC2: e-mail da cópia                                     º±±
±±º          ³ ExpC3: assunto do e-mail                                   º±±
±±º          ³ ExpC4: texto do e-mail                                     º±±
±±º          ³ ExpC5: anexos do e-mail                                    º±±
±±º          ³ ExpL1: exibe mensagem de envio                             º±±
±±º          ³ ExpC5: remetente do email - From                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno  ³ ExpL2: .T. - envio realizado                               º±±
±±º          ³        .F. - não enviado                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Obs      ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL      	      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º PROGRAMADOR ³  DATA  ³ ALTERACAO OCORRIDA               			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             ³        ³                    				              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      

Static Function SendMail(cMailDestino,cMailCopia,cAssunto,cTexto,cAnexos,lMensagem,_cFrom)

Local lConexao			:= .F.
Local lEnvio			:= .F.
Local lDesconexao		:= .F.
Local lRet				:= .F.
Local lSmtpAuth			:= GetMv("MV_RELAUTH",,.F.)
Local lMensagem		    := If( ValType(lMensagem)!= "U" , lMensagem,.T. )
Local cAssunto			:= If( ValType(cAssunto) != "U" , cAssunto , "" )
Local cTexto			:= If( ValType(cTexto)   != "U" , cTexto   , "" )
Local cAnexos			:= If( ValType(cAnexos)  != "U" , cAnexos  , "" )
Local cErro_Conexao		:= ""
Local cErro_Envio		:= ""
Local cErro_Desconexao	:= ""
Local cCadastro			:= "Envio de e-mail"
Local cMailServer	    := Alltrim(GetMv("MV_RElSERV"))
Local cMailConta		:= GetMv("MV_RELACNT") //_cFrom  //Felipe - 08/10/15 - Chamado 332706 - Ajuste na conta que envia o email
Local cMailSenha		:= GetMv("MV_RELPSW") //"crown2013"  //Felipe - 08/10/15 - Chamado 332706 - Ajuste na conta que envia o email
Local cMailDestino   	:= If( ValType(cMailDestino) != "U" , cMailDestino,  "" )

If lMensagem
	IncProc("Conectando-se ao servidor de e-mail...")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa conexao ao servidor mencionado no parametro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Connect Smtp Server cMailServer ACCOUNT cMailConta PASSWORD cMailSenha TIMEOUT 60 RESULT lConexao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Se configurado, efetua a autenticacao                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lSmtpAuth )
	//Felipe Geraldo - 15/05/13 - Ajuste para email com autenticacao
	lAutOk := MailAuth(Alltrim(cMailConta),cMailSenha)
Else
	lAutOk := .T.
EndIf 

If !lConexao
	GET MAIL ERROR cErro_Conexao
	If lMensagem
 		Aviso(	cCadastro,;
 				"Nao foi possível estabelecer conexão com o servidor - "+cErro_Conexao,;
 				{"&Ok"},,;
 				"Sem Conexão" )
	EndIf
	lRet := .F.
EndIf

If lMensagem
	IncProc("Enviando e-mail, Aguarde...")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa envio da mensagem. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cAnexos)
	If !Empty(cMailCopia)
		Send Mail From cMAILCONTA to cMAILDESTINO CC cMailCopia SubJect cASSUNTO BODY cTEXTO FORMAT TEXT ATTACHMENT cANEXOS RESULT lEnvio
	Else
		Send Mail From cMAILCONTA to cMAILDESTINO SubJect cASSUNTO BODY cTEXTO FORMAT TEXT ATTACHMENT cANEXOS RESULT lEnvio
	EndIf
Else
	If !Empty(cMailCopia)
		Send Mail From cMAILCONTA to cMAILDESTINO CC cMailCopia SubJect cASSUNTO BODY cTEXTO FORMAT TEXT RESULT lEnvio
	Else
		Send Mail From cMAILCONTA to cMAILDESTINO SubJect cASSUNTO BODY cTEXTO FORMAT TEXT RESULT lEnvio
	EndIf
EndIf

If !lEnvio
	Get Mail Error cErro_Envio
	If lMensagem
		Aviso(	cCadastro,;
				"Não foi possível enviar a mensagem - "+cErro_Envio,;
				{"&Ok"},,;
				"Falha no envio" )
	EndIf
	lRet := .F.
Else
	If lMensagem
		Aviso(	cCadastro,;
				"O e-mail foi enviado com sucesso.",;
				{"&Ok"},,;
				"Envio com Sucesso" )
	EndIf
EndIf

If lMensagem
   IncProc("Desconectando-se do servidor de e-mail...")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa disconexao ao servidor SMTP. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DisConnect Smtp Server Result lDesconexao

If !lDesconexao
	Get Mail Error cErro_Desconexao
	If lMensagem
		Aviso(	cCadastro,;
				"Não foi possível desconectar-se do servidor - "+cErro_Desconexao,;
				{"&Ok"},,;
				"Desconeção" )
	EndIf
	lRet := .F.
EndIf

Return(lRet)
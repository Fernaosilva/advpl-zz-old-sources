#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT112OK  ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 21/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Verifica se produto da SC eh Spare Parts, verifica se ha   ³±±
±±³          ³ saldo em outra(s) planta(s), e solicita emprestimo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Itens para Importacao					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO SPARE PARTS CONSOLIDADO (Chamado: 229311)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³10/01/12³ Chamado 235007 - Inclusao coluna Unid. Medida³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³23/04/14³ Chamado 294958 - Tratamento para mais de um  ³±±
±±³               ³        ³ codigo de Spare Parts                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT112OK()

Local _aAreaAtu := GetArea()
Local _aAreaSB1 := SB1->(GetArea())
Local _cTitulo  := "Saldos Consolidados"
Local _lMark    := .F.
Local _oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local _oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local _oChk     := Nil

Private _aCodSP := Alltrim(GetNewPar("CE_CODSP",""))
Private _cCodSP := ""
Private _aVetor := {}
Private _aSaldos:= {}
Private _lChk   := .F.
Private _lRet   := .F.
Private _oDlg   := Nil
Private _oLbx   := Nil

//Valida se ja nao foi solicitado emprestimo para a SC
If SC1->C1_A_EMPRE == "S"
	Aviso( "Já Solicitado","Já houve uma solicitação de empréstimo para essa SC e por isso não será permitido gerar SI !", {"Ok"} )
	_lRet := .F.
	RestArea(_aAreaAtu)	
	Return _lRet
EndIf

//Valida PartNumber
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek( xFilial("SB1") + SC1->C1_PRODUTO )
If !Found() .OR. Empty(SB1->B1_CRWPART)
	_lRet := .T.
	RestArea(_aAreaSB1)
	RestArea(_aAreaAtu)
	Return _lRet
EndIf

//Valida se produto eh Spare Parts
//Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
_aCodSP := STRTOKARR(_aCodSP,",")
For _nI:=1 To Len(_aCodSP)
	_cCodSP := _aCodSP[_nI]
	If Substr(Alltrim(SC1->C1_PRODUTO),1,3) <> _cCodSP
		_lRet := .T.
	Else
		_lRet := .F.
		Exit
	EndIf
Next

If _lRet
	RestArea(_aAreaSB1)
	RestArea(_aAreaAtu)
   Return _lRet
EndIf


//Busca o saldo nas demais plantas
_aSaldos := U_Com24Sld(.F.)

//Alimenta Array _aVetor com a coluna de marca
For _ni:=1 To Len(_aSaldos)
   aAdd( _aVetor, { _lMark , _aSaldos[_ni,1] , _aSaldos[_ni,2] , _aSaldos[_ni,3] , _aSaldos[_ni,4] , _aSaldos[_ni,5] , _aSaldos[_ni,6] , _aSaldos[_ni,7] , _aSaldos[_ni,10] , _aSaldos[_ni,11] , _aSaldos[_ni,12] , _ni , _aSaldos[_ni,14]})
Next

//Valida retorno da funcao de saldo nas demais plantas
If Len( _aVetor ) > 0

	If MsgYesNo("O Produto " + Alltrim(SC1->C1_PRODUTO) + " de PartNumber " + Alltrim(SB1->B1_CRWPART) + " possui saldo em outra(s) planta(s). Deseja Solicitar Empréstimo?" ,"AVISO")
	    
		//Nao permite confirmar a cotacao pois sera emprestado de outra planta
		_lRet := .F.
		
		//Monta tela com as informacoes
		DEFINE MSDIALOG _oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
		@ 10,10 LISTBOX _oLbx VAR _cVar FIELDS HEADER ;
		 " " , "Filial" , "Produto" , "Part Number" , "Descrição" , "Almoxarifado" , "Saldo Atual" , "Valor" , "Est. Minimo" , "Est. Maximo" , "Saldo Pedidos" , "Unid. Medida" ;
		 SIZE 230,095 OF _oDlg PIXEL ON dblClick(_aVetor[_oLbx:nAt,1] := !_aVetor[_oLbx:nAt,1],_oLbx:Refresh(),ChkUnchk(@_lMark,@_aVetor,@_oLbx,_aVetor[_oLbx:nAt,12]) )
		 
		_oLbx:SetArray( _aVetor )
		_oLbx:bLine := {|| {Iif(_aVetor[_oLbx:nAt,1],_oOk,_oNo),;
							_aVetor[_oLbx:nAt,2],;
		                    _aVetor[_oLbx:nAt,3],;
		                    _aVetor[_oLbx:nAt,4],;
		                 	_aVetor[_oLbx:nAt,5],;
		                    _aVetor[_oLbx:nAt,6],;
		                    _aVetor[_oLbx:nAt,7],;
		                    _aVetor[_oLbx:nAt,8],; 
		                    _aVetor[_oLbx:nAt,9],;
		                    _aVetor[_oLbx:nAt,10],;
		                    _aVetor[_oLbx:nAt,11],;
		                    _aVetor[_oLbx:nAt,13] }}

		DEFINE SBUTTON FROM 107,180 TYPE 2 ACTION _oDlg:End() ENABLE OF _oDlg
		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION SolEmpre() ENABLE OF _oDlg
		ACTIVATE MSDIALOG _oDlg CENTER
	
	Else
		_lRet := .T.
	EndIf

Else
	_lRet := .T.
Endif

RestArea(_aAreaSB1)
RestArea(_aAreaAtu)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ChkUnck  ³ Autor ³ Felipe Geraldo        ³ Data ³ 08.09.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desmarca as outras linhas apos a marcacao de uma			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ChkUnchk(_lChkTudo,_aAlias,_oLbx,_nMark)

Local _nCount := 0   
Local _nSize  := Len(_aAlias)

For _nj:=1 to _nSize
	If !_aAlias[_nj,1] 
		_nCount++
	EndIf
	If _aAlias[_nj,12] <> _nMark
		_aAlias[_nj,1] := .F.
	EndIf
Next

If _nCount > 0
	_lChkTudo := .F.
Else
	_lChkTudo := .T.
EndIf
_oLbx:Refresh()

Return _lChkTudo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ SolEmpre ³ Autor ³ Felipe Geraldo        ³ Data ³ 08.09.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita Produto emprestado para planta selecionada		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FunctIon SolEmpre()

Local _aAreaAnt  := GetArea()
Local _nRegistro := 0

For _Ix:=1 To Len(_aVetor)
	If _aVetor[_Ix,1]
		_nRegistro := _aVetor[_Ix,12]
		Exit
	EndIf
Next

If _nRegistro = 0
	Aviso( "Não Marcado","Marque um registro da janela antes de confirmar !", {"Ok"} )
	RestArea(_aAreaAnt)
	Return
EndIf

If MsgYesNo("Confirma a solicitação de empréstimo do produto " + Alltrim(_aVetor[_nRegistro,3]) + " de PartNumber " + Alltrim(_aVetor[_nRegistro,4]) + " junto a planta " + Alltrim(_aVetor[_nRegistro,2]) + " ?" , "AVISO" )
	Aviso( "Aviso" , "Será enviado um e-mail ao responsável da planta selecionada solicitando a aprovação da solicitação de empréstimo do produto em questão !" , {"Ok"} )
	SC1->(Reclock("SC1",.F.))
	SC1->C1_A_EMPRE := "S" //Campo de controle de solicitacao de emprestimoç
	//Devemos verificar se iremos encerrar a SC ja na solicitacao de emprestimo ou se isso devera ocorrer somente na entrada do produto
	//Atualizo da mesma forma da rotina de eliminacao de residuos para que a SC seja encerrada
	//SC1->C1_RESIDUO := "S"
	//SC1->C1_QTDORIG := SC1->C1_QUANT
	//SC1->C1_QUANT   := SC1->C1_QUJE
	SC1->(msUnlock())
	Aviso( "Aviso" , "O item " + Alltrim(SC1->C1_ITEM) + " da Solicitação de Compras no." + Alltrim(SC1->C1_NUM) + " foi bloqueado por solicitação de empréstimo e não poderá gerar cotação nem PC !" , {"Ok"} )
	MontaMail( SC1->C1_NUM , SC1->C1_ITEM , Alltrim(_aVetor[_nRegistro,3]) , Alltrim(_aVetor[_nRegistro,4]) , Alltrim(_aVetor[_nRegistro,5]) , SC1->C1_QUANT , Alltrim(_aVetor[_nRegistro,2]) )
EndIf

RestArea(_aAreaAnt)
_oDlg:End()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ MontaMail ³Autor ³ Felipe Geraldo (MRC) ³Data ³ 13/09/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Monta o e-mail e chama funcao de envio                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MontaMail(_cNumSC,_cItemSC,_cProdSolic,_cPartNumb,_cDescri,_nQtdSol,_cFilEmpre)

Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraSC	:= Time()
Local _cMensag  := ""
Local _cUsrInc  := ""
Local _cDestina := Alltrim(GetNewPar("CE_EMAILSP",""))
Local _cCopia   := Alltrim(UsrRetMail(__cUserId))
Local _dDataSC	:= Date()
Local _aRetPSW  := {}

_cMensag := "Foi solicitado o empréstimo de " + Alltrim(Str(_nQtdSol)) + " peça(s) do produto: " + Alltrim(_cProdSolic) + " - " + Alltrim(_cDescri) + " de PartNumber: " + Alltrim(_cPartNumb) + ", <br>"
_cMensag += "da filial " + Alltrim(SM0->M0_NOME) + " para a filial " + _cFilEmpre + ", pelo comprador " + Alltrim(cUserName) + ". <br><br>"
_cMensag += "Número da SC: " + _cNumSC + " / Item da SC: " + _cItemSC + ". <br><br>"
_cMensag += "Favor verificar e responder ao e-mail dos solicitantes (copiados nessa mensagem). <br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(_dDataSC) + " Hora: " + _cHoraSC + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

_cUsrInc := SubStr(Embaralha(SC1->C1_USERLGI,1),1,15)
PSWOrder(2)
If PSWSeek(_cUsrInc,.T.)
	_aRetPSW := PSWRet(1)
	If Len(_aRetPSW) > 0
		_cCopia := _cCopia + ";" + Alltrim(_aRetPSW[1,14])
	EndIf
EndIf	

U_EnviaEml( _cDestina , _cCopia , "Solicitação de Empréstimo" , _cMensag , "" , .T. )

Return
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: ณ MTA130SK ณ AUTOR ณ Felipe Geraldo (MRC)  ณ DATA ณ 07/09/11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Verifica se produto da SC eh Spare Parts, verifica se ha   ณฑฑ
ฑฑณ          ณ saldo em outra(s) planta(s), e solicita emprestimo         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ SIGACOM - Geracao de Cotacao						          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ PROJETO SPARE PARTS CONSOLIDADO (Chamado: 229311)		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe Geraldo ณ10/01/12ณ Chamado 235007 - Inclusao coluna Unid. Medidaณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe Geraldo ณ02/05/13ณ PROJETO A033/10 - Chamado 268694			  ณฑฑ
ฑฑณ               ณ        ณ Ajuste na funcao SendMail para email com     ณฑฑ
ฑฑณ               ณ        ณautenticacao								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe Geraldo ณ23/04/14ณ Chamado 294958 - Tratamento para mais de um  ณฑฑ
ฑฑณ               ณ        ณ codigo de Spare Parts                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe Geraldo ณ30/09/15ณ Chamado 330766 - Retira obrigatoriedade de   ณฑฑ
ฑฑณ               ณ        ณ copia do email     						  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function MTA130SK()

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
	Aviso( "ATENวรO","Jแ houve uma solicita็ใo de empr้stimo para essa SC. A cota็ใo deve ser gerada utilizando como fornecedor uma das empresas do grupo !", {"Ok"} )
	_lRet := .T.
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
   aAdd( _aVetor, { _lMark , _aSaldos[_ni,1] , _aSaldos[_ni,2] , _aSaldos[_ni,3] , _aSaldos[_ni,4] , _aSaldos[_ni,5] , _aSaldos[_ni,6] , _aSaldos[_ni,7] , _aSaldos[_ni,10] , _aSaldos[_ni,11] , _aSaldos[_ni,12] , _ni , _aSaldos[_ni,14] })
Next

//Valida retorno da funcao de saldo nas demais plantas
If Len( _aVetor ) > 0

	If MsgYesNo("O Produto " + Alltrim(SC1->C1_PRODUTO) + " de PartNumber " + Alltrim(SB1->B1_CRWPART) + " possui saldo em outra(s) planta(s). Deseja Solicitar Empr้stimo?" ,"AVISO")
	    
		//Nao permite confirmar a cotacao pois sera emprestado de outra planta
		_lRet := .F.
		
		//Monta tela com as informacoes
		DEFINE MSDIALOG _oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
		@ 10,10 LISTBOX _oLbx VAR _cVar FIELDS HEADER ;
		 " " , "Filial" , "Produto" , "Part Number" , "Descri็ใo" , "Almoxarifado" , "Saldo Atual" , "Valor" , "Est. Minimo" , "Est. Maximo" , "Saldo Pedidos" , "Unid. Medida" ;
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ ChkUnck  ณ Autor ณ Felipe Geraldo        ณ Data ณ 08.09.11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Desmarca as outras linhas apos a marcacao de uma			  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ SolEmpre ณ Autor ณ Felipe Geraldo        ณ Data ณ 08.09.11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Solicita Produto emprestado para planta selecionada		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	Aviso( "Nใo Marcado","Marque um registro da janela antes de confirmar !", {"Ok"} )
	RestArea(_aAreaAnt)
	Return
EndIf

If MsgYesNo("Confirma a solicita็ใo de empr้stimo do produto " + Alltrim(_aVetor[_nRegistro,3]) + " de PartNumber " + Alltrim(_aVetor[_nRegistro,4]) + " junto a planta " + Alltrim(_aVetor[_nRegistro,2]) + " ?" , "AVISO" )
	Aviso( "Aviso" , "Serแ enviado um e-mail ao responsแvel da planta selecionada solicitando a aprova็ใo da solicita็ใo de empr้stimo do produto em questใo !" , {"Ok"} )
	SC1->(Reclock("SC1",.F.))
	SC1->C1_A_EMPRE := "S" //Campo de controle de solicitacao de emprestimo็
	//Devemos verificar se iremos encerrar a SC ja na solicitacao de emprestimo ou se isso devera ocorrer somente na entrada do produto
	//Atualizo da mesma forma da rotina de eliminacao de residuos para que a SC seja encerrada
	//SC1->C1_RESIDUO := "S"
	//SC1->C1_QTDORIG := SC1->C1_QUANT
	//SC1->C1_QUANT   := SC1->C1_QUJE
	SC1->(msUnlock())
	Aviso( "Aviso" , "O item " + Alltrim(SC1->C1_ITEM) + " da Solicita็ใo de Compras no." + Alltrim(SC1->C1_NUM) + " foi bloqueado por solicita็ใo de empr้stimo e nใo poderแ gerar cota็ใo nem PC !" , {"Ok"} )
	MontaMail( SC1->C1_NUM , SC1->C1_ITEM , Alltrim(_aVetor[_nRegistro,3]) , Alltrim(_aVetor[_nRegistro,4]) , Alltrim(_aVetor[_nRegistro,5]) , SC1->C1_QUANT , Alltrim(_aVetor[_nRegistro,2]) )
EndIf

RestArea(_aAreaAnt)
_oDlg:End()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออัออออออัออออออออออออออออออออออัอออออัออออออออออปฑฑ
ฑฑบFuno    ณ MontaMail ณAutor ณ Felipe Geraldo (MRC) ณData ณ 13/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออฯออออออฯออออออออออออออออออออออฯอออออฯออออออออออนฑฑ
ฑฑบDescrio ณ Monta o e-mail e chama funcao de envio                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

_cMensag := "Foi solicitado o empr้stimo de " + Alltrim(Str(_nQtdSol)) + " pe็a(s) do produto: " + Alltrim(_cProdSolic) + " - " + Alltrim(_cDescri) + " de PartNumber: " + Alltrim(_cPartNumb) + ", <br>"
_cMensag += "da filial " + Alltrim(SM0->M0_NOME) + " para a filial " + _cFilEmpre + ", pelo comprador " + Alltrim(cUserName) + ". <br><br>"
_cMensag += "N๚mero da SC: " + _cNumSC + " / Item da SC: " + _cItemSC + ". <br><br>"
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

U_EnviaEml( _cDestina , _cCopia , "Solicita็ใo de Empr้stimo" , _cMensag , "" , .T. )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออัอออออออัอออออออออออออออออออออออัออออออัออออออออออปฑฑ
ฑฑบ Programa ณ EnviaEml ณ AUTOR ณ Felipe Geraldo (MRC)  ณ DATA ณ 13/09/11 บฑฑ
ฑฑฬออออออออออุออออออออออฯอออออออฯอออออออออออออออออออออออฯออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Funcao generica para envio de e-mail                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1: e-mail do destinatแrio                              บฑฑ
ฑฑบ          ณ ExpC2: e-mail da c๓pia                                     บฑฑ
ฑฑบ          ณ ExpC3: assunto do e-mail                                   บฑฑ
ฑฑบ          ณ ExpC4: texto do e-mail                                     บฑฑ
ฑฑบ          ณ ExpC5: anexos do e-mail                                    บฑฑ
ฑฑบ          ณ ExpL1: exibe mensagem de envio                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Retorno  ณ ExpL2: .T. - envio realizado                               บฑฑ
ฑฑบ          ณ        .F. - nใo enviado                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Obs      ณ                                                            บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL      	      บฑฑ
ฑฑฬอออออออออออออัออออออออัออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ PROGRAMADOR ณ  DATA  ณ ALTERACAO OCORRIDA               			  บฑฑ
ฑฑฬอออออออออออออุออออออออุออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ             ณ        ณ                    				              บฑฑ
ฑฑศอออออออออออออฯออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function EnviaEml(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem)

//Variaveis Locais
Local _lRet	:= .T.
Local _cCadastro := "Envio de e-mail"

// Efetua valida็๕es 
If Empty(_cMailDestino)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Conta de e-mail de destino nใo informada. Entre em contato com TI e solicite o ajuste do parโmetro CE_EMAILSP. Envio nใo serแ realizado.",;
				{"&Ok"},,;
				"Conta de e-mail Destino" )
	EndIf
	_lRet := .F.
EndIf

//Felipe - 30/09/15 - Chamado 330766 - Retira obrigatoriedade de copia do email
/*If Empty(_cMailCopia)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Conta de e-mail do solicitante nใo informada. Entre em contato com TI e solicite o ajuste no cadastro do usuแrio. Envio nใo serแ realizado.",;
				{"&Ok"},,;
				"Conta de e-mail CC" )
	EndIf
	_lRet := .F.
EndIf*/

If Empty(_cAssunto)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Assunto do e-mail nใo informado. Envio nใo serแ realizado.",;                                       	
				{"&Ok"},,;
				"Assunto de e-mail" )
	EndIf
	_lRet := .F.
EndIf

If Empty(_cTexto)
	If _lMensagem
		Aviso(	_cCadastro,;
				"Texto do e-mail nใo informado. Envio nใo serแ realizado.",;
				{"&Ok"},,;
				"Texto de e-mail" )
	EndIf
	_lRet := .F.
EndIf

If _lRet
	If _lMensagem
		Processa({|| _lRet := SendMail(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem)}, "Envio de E-Mail", "Preparando e-mail para envio")
	Else
		_lRet := SendMail(_cMailDestino,_cMailCopia,_cAssunto,_cTexto,_cAnexos,_lMensagem)
	EndIf
EndIf

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออัอออออออัอออออออออออออออออออออออัออออออัออออออออออปฑฑ
ฑฑบ Programa ณ SendMail ณ AUTOR ณ Felipe Geraldo (MRC)  ณ DATA ณ 13/09/11 บฑฑ
ฑฑฬออออออออออุออออออออออฯอออออออฯอออออออออออออออออออออออฯออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Fun็ใo complementar para envio do e-mail                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1: e-mail do destinatแrio                              บฑฑ
ฑฑบ          ณ ExpC2: e-mail da c๓pia                                     บฑฑ
ฑฑบ          ณ ExpC3: assunto do e-mail                                   บฑฑ
ฑฑบ          ณ ExpC4: texto do e-mail                                     บฑฑ
ฑฑบ          ณ ExpC5: anexos do e-mail                                    บฑฑ
ฑฑบ          ณ ExpL1: exibe mensagem de envio                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Retorno  ณ ExpL2: .T. - envio realizado                               บฑฑ
ฑฑบ          ณ        .F. - nใo enviado                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Obs      ณ                                                            บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL      	      บฑฑ
ฑฑฬอออออออออออออัออออออออัออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ PROGRAMADOR ณ  DATA  ณ ALTERACAO OCORRIDA               			  บฑฑ
ฑฑฬอออออออออออออุออออออออุออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ             ณ        ณ                    				              บฑฑ
ฑฑศอออออออออออออฯออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                      

Static Function SendMail(cMailDestino,cMailCopia,cAssunto,cTexto,cAnexos,lMensagem)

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
Local cMailConta		:= Alltrim(GetMv("MV_RELACNT"))
Local cMailSenha		:= Alltrim(GetMv("MV_RELPSW"))
Local cMailDestino   	:= If( ValType(cMailDestino) != "U" , cMailDestino,  "" )

If lMensagem
	IncProc("Conectando-se ao servidor de e-mail...")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa conexao ao servidor mencionado no parametro. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Connect Smtp Server cMailServer ACCOUNT cMailConta PASSWORD cMailSenha TIMEOUT 60 RESULT lConexao

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//| Se configurado, efetua a autenticacao |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ( lSmtpAuth ) 
	//Felipe Geraldo - 02/05/13 - Ajuste para email com autenticacao
	lAutOk := MailAuth(cMailConta,cMailSenha)
Else
	lAutOk := .T.
EndIf 

If !lConexao
	GET MAIL ERROR cErro_Conexao
	If lMensagem
 		Aviso(	cCadastro,;
 				"Nao foi possํvel estabelecer conexใo com o servidor - "+cErro_Conexao,;
 				{"&Ok"},,;
 				"Sem Conexใo" )
	EndIf
	lRet := .F.
EndIf

If lMensagem
	IncProc("Enviando e-mail, Aguarde...")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa envio da mensagem. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
				"Nใo foi possํvel enviar a mensagem - "+cErro_Envio,;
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa disconexao ao servidor SMTP. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DisConnect Smtp Server Result lDesconexao

If !lDesconexao
	Get Mail Error cErro_Desconexao
	If lMensagem
		Aviso(	cCadastro,;
				"Nใo foi possํvel desconectar-se do servidor - "+cErro_Desconexao,;
				{"&Ok"},,;
				"Descone็ใo" )
	EndIf
	lRet := .F.
EndIf

Return(lRet)
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM24 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 05/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Verifica se ha saldo em outra(s) planta(s)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Geracao de Cotacao						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO SPARE PARTS CONSOLIDADO (Chamado: 229311)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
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

User Function ALUCOM24()

Local _aAreaAtu := GetArea()
Local _aAreaSB1 := SB1->(GetArea())
Local _cTitulo  := "Saldos Consolidados"

Private _aCodSP := Alltrim(GetNewPar("CE_CODSP",""))
Private _cCodSP := ""
Private _aVetor := {}
Private oDlg    := Nil
Private oLbx    := Nil
Private _lSpareP:= .F.

//Valida PartNumber
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek( xFilial("SB1") + SC1->C1_PRODUTO )
If !Found() .OR. Empty(SB1->B1_CRWPART)
   Aviso( _cTitulo, "Produto não localizado no cadastro ou Part Number do produto da SC/Item não informado. Favor verificar !", {"Ok"} )
   Return
EndIf

//Valida se produto eh Spare Parts
//Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
_aCodSP := STRTOKARR(_aCodSP,",")
For _nI:=1 To Len(_aCodSP)
	_cCodSP := _aCodSP[_nI]
	If Substr(Alltrim(SC1->C1_PRODUTO),1,3) == _cCodSP
		_lSpareP := .T.
		Exit
	EndIf
Next

If !_lSpareP
	Aviso( _cTitulo, "O produto da SC/Item selecionado não pertence ao grupo de Spare Parts. Favor verificar !", {"Ok"} )
	Return
EndIf

//Busca o saldo nas demais plantas
_aVetor := U_Com24Sld(.T.)

//Valida retorno da funcao de saldo nas demais plantas
If Len( _aVetor ) == 0
   Aviso( _cTitulo, "Não foram encontrados produtos nas demais empresas com o Part Number: " + SB1->B1_CRWPART + ". Favor verificar !", {"Ok"} )
   Return
Endif

//Monta tela com as informacoes
DEFINE MSDIALOG oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
 @ 10,10 LISTBOX oLbx VAR _cVar FIELDS HEADER ;
 "Filial", "Produto", "Part Number", "Descrição", "Almoxarifado" , "Saldo Atual" , "Valor" , "Est. Minimo" , "Est. Maximo" , "Saldo Pedidos" , "Unid. Medida" SIZE 230,095 OF oDlg PIXEL
 
oLbx:SetArray( _aVetor )
oLbx:bLine := {|| {_aVetor[oLbx:nAt,1],;
					_aVetor[oLbx:nAt,2],;
                    _aVetor[oLbx:nAt,3],;
                    _aVetor[oLbx:nAt,4],;
                 	_aVetor[oLbx:nAt,5],;
                    _aVetor[oLbx:nAt,6],;
                    _aVetor[oLbx:nAt,7],;
                    _aVetor[oLbx:nAt,10],; 
                    _aVetor[oLbx:nAt,11],;
                    _aVetor[oLbx:nAt,12],;
                    _aVetor[oLbx:nAt,14] }}                    
                       	 
//DEFINE SBUTTON FROM 107,180 TYPE 6 ACTION Com24Imp(_aVetor) ENABLE OF oDlg
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Com24Sld ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 06.09.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca o saldo do produto nas demais empresas e aglutina no ³±±
±±³          ³ array  													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Com24Sld(_lAddTotal)

Local _aAreaAnt := GetArea()
Local _aAreaSM0 := SM0->(GetArea())
Local _aRet     := {}
Local _cQuery   := ""
Local _nQtdTot  := 0
Local _nVlrTot  := 0
Local _nSalPed  := 0

//Adiicona no array as informacoes das demais empresas e filiais
dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbGotop())
While SM0->(!Eof()) .AND. SM0->M0_CODIGO >= "01" .AND. SM0->M0_CODIGO <= "03"

	If SM0->M0_CODIGO + SM0->M0_CODFIL <> cEmpAnt + cFilAnt .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"

		If Select("PRODTMP") > 0
			PRODTMP->(dbCloseArea())
		EndIf

		_cQuery := " SELECT B1_COD , B1_LOCPAD , B1_DESC , B1_CRWPART , B2_COD , B2_LOCAL , B2_QATU , B2_VATU1 , B1_EMIN , B1_EMAX , B2_SALPEDI , B1_UM "
		_cQuery += " FROM ALUMINIO.SB1" + SM0->M0_CODIGO + "0 SB1 "
		_cQuery += " LEFT JOIN ALUMINIO.SB2" + SM0->M0_CODIGO + "0 SB2 "
		_cQuery += " ON B1_FILIAL = B2_FILIAL "
		_cQuery += " AND B1_COD = B2_COD "
		_cQuery += " AND SB2.D_E_L_E_T_ = ' ' "
		_cQuery += " WHERE B1_FILIAL = '" + SM0->M0_CODFIL + "' "
		_cQuery += " AND B1_CRWPART = '" + SB1->B1_CRWPART + "' "
		_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
		_cQuery += " ORDER BY B2_COD,B2_LOCAL "
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"PRODTMP",.T.,.T.)
		dbSelectArea("PRODTMP")
		dbGoTop()
		If PRODTMP->(!Eof())
			While PRODTMP->(!Eof())
				If PRODTMP->B2_QATU > 0

					aAdd(_aRet , { Alltrim(SM0->M0_FILIAL) , PRODTMP->B1_COD , PRODTMP->B1_CRWPART , Alltrim(PRODTMP->B1_DESC) ,;
							Iif(!Empty(PRODTMP->B2_LOCAL),PRODTMP->B2_LOCAL,PRODTMP->B1_LOCPAD) ,; 
							Iif(PRODTMP->B2_QATU <>0  ,Alltrim(Transform(PRODTMP->B2_QATU,"@E 999,999,999.999")),Alltrim(Transform(0,"@E 999,999,999.999"))) ,;
							Iif(PRODTMP->B2_VATU1<>0  ,Alltrim(Transform(PRODTMP->B2_VATU1,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
							Iif(PRODTMP->B2_QATU <>0  ,PRODTMP->B2_QATU,0) ,;
							Iif(PRODTMP->B2_VATU1<>0  ,PRODTMP->B2_VATU1,0) ,; 
							Iif(PRODTMP->B1_EMIN <>0  ,Alltrim(Transform(PRODTMP->B1_EMIN,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
							Iif(PRODTMP->B1_EMAX <>0  ,Alltrim(Transform(PRODTMP->B1_EMAX,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
							Iif(PRODTMP->B2_SALPEDI<>0,Alltrim(Transform(PRODTMP->B2_SALPEDI,"@E 999,999,999.9999")),Alltrim(Transform(0,"@E 999,999,999.9999"))) ,;
							Iif(PRODTMP->B2_SALPEDI<>0,PRODTMP->B2_SALPEDI,0) ,;
							PRODTMP->B1_UM })							
	
					_nQtdTot := _nQtdTot + PRODTMP->B2_QATU
					_nVlrTot := _nVlrTot + PRODTMP->B2_VATU1
					_nSalPed := _nSalPed + PRODTMP->B2_SALPEDI
				EndIf
				PRODTMP->(dbSkip())
			End
		EndIf
		PRODTMP->(dbCloseArea())
		
	EndIf
	
	dbSelectArea("SM0")
	SM0->(dbSkip())
	
End

If Len(_aRet) > 0 .AND. _lAddTotal
	aAdd(_aRet , { "TOTAL" , "" , "" , "" , "" , Alltrim(Transform(_nQtdTot , "@E 999,999,999.999")) , Alltrim(Transform(_nVlrTot , "@E 999,999,999.99")) , _nQtdTot , _nVlrTot , "" , "" , Alltrim(Transform(_nSalPed , "@E 999,999,999.9999")) , _nSalPed , "" })
EndIf

RestArea(_aAreaSM0)
RestArea(_aAreaAnt)

Return _aRet
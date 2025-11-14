#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include "Ap5Mail.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEST27 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 09/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Browse Principal (SB1) e chamada das demais rotinas        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEST - Alumínio       						          ³±±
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

User Function ALUEST27()

Private oDlg      := Nil
Private oDlg1     := Nil
Private oLbx      := Nil
Private aIndexSB1 := {}
Private _cCodSP   := Alltrim(GetNewPar("CE_CODSP","")) //Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
Private _aCodSP   := {}
Private cCodigoSP := _cCodSP
Private cFilt     := "B1_FILIAL == '" + xFilial('SB1') + "'"
Private cFiltSP   := "B1_FILIAL == '" + xFilial('SB1') + "' .And. SUBSTR(B1_COD,1,3) $ '" + _cCodSP + "'"
Private bFilBrw   := { || FilBrowse("SB1",@aIndexSB1,@cFilt) }
Private bFilSPBrw := { || FilBrowse("SB1",@aIndexSB1,@cFiltSP) }
Private cCadastro := "Spare Parts Consolidado"
Private aRotina   := { { "Pesquisar"       , "AxPesqui"		   , 0 , 1 , ,.F. } ,;
					   { "Visualizar"      , "AxVisual"		   , 0 , 2 } ,;
					   { "Saldos p/Codigo" , "U_Est27Con('1')" , 0 , 9 } ,;
					   { "Saldos p/Grupo"  , "U_Est27Con('2')" , 0 , 9 } }

//Filtro
If MsgYesNo("Deseja filtrar apenas Spare Parts?","AVISO")
	Eval(bFilSPBrw)
Else
	Eval(bFilBrw)
EndIf

//Monta mbrowse
dbSelectArea("SB1")
dbGoTop()
mBrowse(6,1,22,75,"SB1")

//Encerra Filtro
EndFilBrw("SB1",aIndexSB1)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Con ³ Autor ³ Felipe Geraldo        ³ Data ³ 09.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da rotina que consolida os saldos dos produtos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Estrutura do Array _aVetor  						          ³±±
±±³     	 ³ [1] Filial - C -(SM0)									  ³±±
±±³     	 ³ [2] Produto - C - (B1_COD)								  ³±±
±±³     	 ³ [3] PartNumber - C - (B1_CRWPART)						  ³±±
±±³     	 ³ [4] Descricao - C - (B1_DESC)							  ³±±
±±³     	 ³ [5] Almoxarifado - C - (B1_LOCPAD ou B2_LOCAL)			  ³±±
±±³     	 ³ [6] Saldo Atual - C - (B2_QATU)							  ³±±
±±³     	 ³ [7] Valor - C - (B2_VATU1)								  ³±±
±±³     	 ³ [8] Saldo Atual - N - (B2_QATU)							  ³±±
±±³     	 ³ [9] Valor - N - (B2_VATU1)								  ³±±
±±³     	 ³ [10] Estoque Minimo - C - (B1_EMIN)						  ³±±
±±³     	 ³ [11] Estoque Maximo - C - (B1_EMAX)						  ³±±
±±³     	 ³ [12] Saldo em Pedidos - C - (B2_SALPEDI)					  ³±±
±±³     	 ³ [13] Saldo em Pedidos - N - (B2_SALPEDI)					  ³±±
±±³     	 ³ [14] Unidade Medida - C - (B1_UM)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Est27Con(_cOpc)

Local _cTitulo := "Saldos Consolidados"
Local _aVetor  := {}
Local _lSpareP := .F.

If _cOpc == "1"
	
	If Empty(SB1->B1_CRWPART)
	   Aviso( _cTitulo, "Part Number do produto selecionado está não cadastrado. Favor verificar !", {"Ok"} )
	   Return
	EndIf

	//Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
	_aCodSP := STRTOKARR(_cCodSP,",")
	For _nI:=1 To Len(_aCodSP)
		_cCodSP := _aCodSP[_nI]
		If Substr(SB1->B1_COD,1,3) == _cCodSP
			_lSpareP := .T.
			Exit
		EndIf
	Next

	If !_lSpareP
		Aviso( _cTitulo, "Produto selecionado não é Spare Parts. Favor verificar !", {"Ok"} )
		Return
	EndIf

	//Monta o vetor 
	_aVetor := Est27Ag1()
	
	//Valida retorno
	If Len( _aVetor ) == 0
	   Aviso( _cTitulo, "Não foram encontrados produtos nas demais empresas com o Part Number: " + SB1->B1_CRWPART + ". Favor verificar !", {"Ok"} )
	   Return
	Endif
	
ElseIf _cOpc == "2"
	
	//Monta o vetor
	_aVetor := Est27Ag2()
	
	//Valida retorno
	If Len( _aVetor ) == 0
	   Aviso( _cTitulo, "Não foram encontrados produtos conforme os parametros informados. Favor verificar !", {"Ok"} )
	   Return
	Endif	
	
EndIf

DEFINE MSDIALOG oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
@ 10,10 LISTBOX oLbx VAR _cVar FIELDS HEADER ;
"Filial" , "Produto" , "Part Number" , "Descrição" , "Almoxarifado" , "Saldo Atual" , "Valor" , "Est. Minimo" , "Est. Maximo" , "Saldo Pedidos" , "Unid. Medida" SIZE 230,095 OF oDlg PIXEL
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
	                       	 
DEFINE SBUTTON FROM 107,147 TYPE 14 ACTION Est27Exc(_aVetor) ENABLE OF oDlg
DEFINE SBUTTON FROM 107,180 TYPE 6  ACTION Est27Imp(_aVetor) ENABLE OF oDlg
DEFINE SBUTTON FROM 107,213 TYPE 1  ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Ag1 ³ Autor ³ Felipe Geraldo        ³ Data ³ 09.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca os produtos das demais empresas e aglutina no array  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est27Ag1()

Local _aAreaAtu := GetArea()
Local _aAreaSM0 := SM0->(GetArea())
Local _aRet     := {}
Local _cQuery   := ""
Local _nQtdTot  := 0
Local _nVlrTot  := 0
Local _nSalPed  := 0

//Adiicona no array as informacoes da empresa e filial conectada
dbSelectArea("SB2")
dbSetOrder(1)
If dbSeek( xFilial("SB2") + SB1->B1_COD )
	While SB2->(!Eof()) .AND. SB2->B2_FILIAL + SB2->B2_COD == SB1->B1_FILIAL + SB1->B1_COD
		aAdd(_aRet , { Alltrim(SM0->M0_FILIAL) , SB2->B2_COD , SB1->B1_CRWPART , Alltrim(SB1->B1_DESC) , SB2->B2_LOCAL ,; 
		               Alltrim(Transform(SB2->B2_QATU,"@E 999,999,999.999")) ,; 
		               Alltrim(Transform(SB2->B2_VATU1,"@E 999,999,999.99")) ,;
					   SB2->B2_QATU ,; 
					   SB2->B2_VATU1 ,;
					   Alltrim(Transform(SB1->B1_EMIN,"@E 999,999,999.99")) ,; 
					   Alltrim(Transform(SB1->B1_EMAX,"@E 999,999,999.99")) ,;
					   Alltrim(Transform(SB2->B2_SALPEDI,"@E 999,999,999.9999")) ,; 
					   SB2->B2_SALPEDI ,;
					   SB1->B1_UM })

		_nQtdTot := _nQtdTot + SB2->B2_QATU
		_nVlrTot := _nVlrTot + SB2->B2_VATU1
		_nSalPed := _nSalPed + SB2->B2_SALPEDI
		
		dbSelectArea("SB2")
		SB2->(dbSkip())
	End
Else
	aAdd(_aRet , { Alltrim(SM0->M0_FILIAL) , SB1->B1_COD , SB1->B1_CRWPART , Alltrim(SB1->B1_DESC) , SB1->B1_LOCPAD , "0,000" , "0,00" , 0 , 0 , Alltrim(Transform(SB1->B1_EMIN,"@E 999,999,999.99")) , Alltrim(Transform(SB1->B1_EMAX,"@E 999,999,999.99")) , "0,0000" , 0 , SB1->B1_UM } )
EndIf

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
				PRODTMP->(dbSkip())
			End
		EndIf
		PRODTMP->(dbCloseArea())
		
	EndIf
	
	dbSelectArea("SM0")
	SM0->(dbSkip())
	
End

If Len(_aRet) > 0
	aAdd(_aRet , { "TOTAL" , "" , "" , "" , "" , Alltrim(Transform(_nQtdTot , "@E 999,999,999.999")) , Alltrim(Transform(_nVlrTot , "@E 999,999,999.99")) , _nQtdTot , _nVlrTot , "" , "" , Alltrim(Transform(_nSalPed , "@E 999,999,999.9999")) , _nSalPed , "" })
EndIf

RestArea(_aAreaSM0)
RestArea(_aAreaAtu)

Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Ag2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 12.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela para solicitar o range de produtos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est27Ag2()

Local _aDados   := {}
Local _cProdDe  := Space(15)
Local _cProdAte := Space(15)
Local _lOk      := .F.
Local _bOk      := {|| _lOk := .T. , Close(oDlg1) ,.T.}
Local _bNOk     := {|| _lOk := .F. , MsgInfo("Preencher Dados") , .F.}
Local _bValid   := {|| If ( !Empty(_cProdDe) .AND. !Empty(_cProdAte) , Eval(_bOk) , Eval(_bNOk)) }
Local _oBotaoOK
Local _oBotaoSair

DEFINE MSDIALOG oDlg1 FROM 50,10 TO 60,45 TITLE OemToAnsi("Informe o intervalo de produtos")
@ 012,010 SAY "Produto De: "  OF oDlg1 PIXEL SIZE 120,9
@ 027,010 SAY "Produto Ate: " OF oDlg1 PIXEL SIZE 120,9
@ 012,060 MSGET _cProdDe  Valid ( Empty(_cProdDe)  .OR. Substr(_cProdDe,1,3)  $ cCodigoSP ) Picture "@!" SIZE 60,9 PIXEL OF oDlg1
@ 027,060 MSGET _cProdAte Valid ( Empty(_cProdAte) .OR. Substr(_cProdAte,1,3) $ cCodigoSP ) Picture "@!" SIZE 60,9 PIXEL OF oDlg1
@ 050,020 BUTTON _oBotaoOk   prompt "Ok"      SIZE 40,11 font oDlg1:oFont ACTION Eval(_bValid) of oDlg1 PIXEL
@ 050,070 BUTTON _oBotaoSair prompt "Cancela" SIZE 40,11 font oDlg1:oFont ACTION Close(oDlg1) of oDlg1 PIXEL
ACTIVATE DIALOG oDlg1 CENTER

If _lOk
	Processa({|| _aDados := Est27Ag3(_cProdDe,_cProdAte)}, "Aguarde!!!" , "Verificando Cadastro de Produtos...")
EndIf

Return _aDados

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Ag3 ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.09.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca os produtos das demais empresas e aglutina no array  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est27Ag3(_cProdDe,_cProdAte)

Local _aAreaAtu := GetArea()
Local _aAreaSM0 := SM0->(GetArea())
Local _aRet     := {}
Local _aAux     := {}
Local _cQuery   := ""
Local _nQtdTot  := 0
Local _nVlrTot  := 0
Local _nSalPed  := 0
Local _nQtdReg  := 0

_nQtdReg := ContaRegs(_cProdDe,_cProdAte)
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek( xFilial("SB1") + _cProdDe , .T. )
ProcRegua(_nQtdReg)

While SB1->(!Eof()) .AND. SB1->B1_FILIAL == xFilial("SB1") .AND. SB1->B1_COD >= _cProdDe .AND. SB1->B1_COD <= _cProdAte 
        
	IncProc("Aguarde... Verificando Part Number!!!")
	_aAux := {}
	If !Empty(SB1->B1_CRWPART)
        
		//Adiicona no array as informacoes da empresa e filial conectada
		dbSelectArea("SB2")
		dbSetOrder(1)
		If dbSeek( xFilial("SB2") + SB1->B1_COD )
			While SB2->(!Eof()) .AND. SB2->B2_FILIAL + SB2->B2_COD == SB1->B1_FILIAL + SB1->B1_COD
				aAdd(_aAux , { Alltrim(SM0->M0_FILIAL) , SB2->B2_COD , SB1->B1_CRWPART , Alltrim(SB1->B1_DESC) , SB2->B2_LOCAL , SB2->B2_QATU , SB2->B2_VATU1 , SB2->B2_QATU , SB2->B2_VATU1 , SB1->B1_EMIN , SB1->B1_EMAX , SB2->B2_SALPEDI , SB2->B2_SALPEDI , SB1->B1_UM })
				SB2->(dbSkip())
			End
		Else
			aAdd(_aAux , { Alltrim(SM0->M0_FILIAL) , SB1->B1_COD , SB1->B1_CRWPART , Alltrim(SB1->B1_DESC) , SB1->B1_LOCPAD , 0 , 0 , 0 , 0 , SB1->B1_EMIN , SB1->B1_EMAX , 0 , 0 , SB1->B1_UM })
		EndIf
		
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
						
						For _i:=1 To Len(_aAux)
							aAdd(_aRet , { _aAux[_i,1] , _aAux[_i,2] , _aAux[_i,3] , _aAux[_i,4] , _aAux[_i,5] ,;
											Alltrim(Transform(_aAux[_i,6],"@E 999,999,999.999")) ,; 
											Alltrim(Transform(_aAux[_i,7],"@E 999,999,999.99")) ,;
											_aAux[_i,8] ,; 
											_aAux[_i,9] ,;
											Alltrim(Transform(_aAux[_i,10],"@E 999,999,999.99")) ,; 
											Alltrim(Transform(_aAux[_i,11],"@E 999,999,999.99")) ,; 
											Alltrim(Transform(_aAux[_i,12],"@E 999,999,999.9999")),; 
											_aAux[_i,13] ,;
											_aAux[_i,14] })
							_nQtdTot := _nQtdTot + _aAux[_i,6]
							_nVlrTot := _nVlrTot + _aAux[_i,7]
							_nSalPed := _nSalPed + _aAux[_i,12]
						Next
						_aAux := {}
						
						aAdd(_aRet , { Alltrim(SM0->M0_FILIAL) , PRODTMP->B1_COD , PRODTMP->B1_CRWPART , Alltrim(PRODTMP->B1_DESC) ,;
								Iif(!Empty(PRODTMP->B2_LOCAL),PRODTMP->B2_LOCAL,PRODTMP->B1_LOCPAD) ,; 
								Iif(PRODTMP->B2_QATU <>0  ,Alltrim(Transform(PRODTMP->B2_QATU,"@E 999,999,999.999")),Alltrim(Transform(0,"@E 999,999,999.999"))) ,;
								Iif(PRODTMP->B2_VATU1<>0  ,Alltrim(Transform(PRODTMP->B2_VATU1,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
								Iif(PRODTMP->B2_QATU <>0  ,PRODTMP->B2_QATU,0) ,;
								Iif(PRODTMP->B2_VATU1<>0  ,PRODTMP->B2_VATU1,0),;
								Iif(PRODTMP->B1_EMIN <>0  ,Alltrim(Transform(PRODTMP->B1_EMIN,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
								Iif(PRODTMP->B1_EMAX <>0  ,Alltrim(Transform(PRODTMP->B1_EMAX,"@E 999,999,999.99")),Alltrim(Transform(0,"@E 999,999,999.99"))) ,;
								Iif(PRODTMP->B2_SALPEDI<>0,Alltrim(Transform(PRODTMP->B2_SALPEDI,"@E 999,999,999.9999")),Alltrim(Transform(0,"@E 999,999,999.9999"))) ,;
								Iif(PRODTMP->B2_SALPEDI<>0,PRODTMP->B2_SALPEDI,0) ,;
								PRODTMP->B1_UM })								
						_nQtdTot := _nQtdTot + PRODTMP->B2_QATU
						_nVlrTot := _nVlrTot + PRODTMP->B2_VATU1
						_nSalPed := _nSalPed + PRODTMP->B2_SALPEDI
						PRODTMP->(dbSkip())
					End
				EndIf
				PRODTMP->(dbCloseArea())
				
			EndIf
			
			dbSelectArea("SM0")
			SM0->(dbSkip())
			
		End
	
	EndIf        

	RestArea(_aAreaSM0)
	dbSelectArea("SB1")
	SB1->(dbSkip())

End

If Len(_aRet) > 0
	aAdd(_aRet , { "TOTAL" , "" , "" , "" , "" , Alltrim(Transform(_nQtdTot , "@E 999,999,999.999")) , Alltrim(Transform(_nVlrTot , "@E 999,999,999.99")) , _nQtdTot , _nVlrTot , "" , "" , Alltrim(Transform(_nSalPed , "@E 999,999,999.9999")) , _nSalPed , "" })
EndIf

RestArea(_aAreaSM0)
RestArea(_aAreaAtu)

Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Exc ³ Autor ³ Felipe Geraldo        ³ Data ³ 25.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera relatorio em Excel  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est27Exc(_aDados)

Local _aCabec := {}
Local _aItens := {}

If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
_aCabec := { "Filial" , "Produto" , "Part Number" , "Descrição" , "Almoxarifado" , "Saldo Atual" , "Valor" , "Est. Minimo" , "Est. Maximo" , "Saldo Pedidos" , "Unid. Medida" }
For _ni:=1 To Len(_aDados)
	Aadd(_aItens,{ _aDados[_ni,1],_aDados[_ni,2],_aDados[_ni,3],_aDados[_ni,4],_aDados[_ni,5],_aDados[_ni,6],_aDados[_ni,7],_aDados[_ni,10],_aDados[_ni,11],_aDados[_ni,12],_aDados[_ni,14] })
Next	
	
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est27Imp ³ Autor ³ Felipe Geraldo        ³ Data ³ 16.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est27Imp(_aDados)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo   := "Spare Parts Consolidado"
cDesc1   := "Esse relatorio imprime os saldos consolidados dos produtos do "
cDesc2   := "grupo SPARE PARTS. "
cDesc3   := ""
cString  := ""
cPerg    := "Z____EST27"
Cabec1   := "FILIAL            PRODUTO           PART              DESCRIÇÃO                                    ALM      QUANTIDADE         VALOR            ESTOQUE    ESTOQUE    SALDO EM            UNID."
Cabec2   := "                                    NUMBER                                                                    (Saldo)         (Saldo)           MÍNIMO     MÁXIMO     PEDIDOS             MEDIDA"
wnrel    := "ALUEST27"
Nomeprog := "ALUEST27"
Tamanho  := "G" //"M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aOrd     := {}
nLastKey := 0
nTipo    := 0
nCntImpr := 0
Li       := 80
m_pag    := 01

ValidPerg()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,Nomeprog,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)

nLastKey := IIf(LastKey()==27,27,nLastKey)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

nLastKey:=IIf(LastKey()==27,27,nLastKey)

If nLastKey == 27
	Return
Endif

nTipo := Iif(aReturn[4]==1,15,18)

RptStatus({|| RunReport(_aDados)})

oDlg:End()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ RunReport³ Autor ³ Felipe Geraldo        ³ Data ³ 16.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_aDados)

Local _nQtdRegua  := Len(_aDados)
Local _nTotQtdPN  := 0
Local _nTotVlrPN  := 0
Local _nTotSalPN  := 0
Local _cPrtNumber := ""
Local _lImpTot    := .F.

ProcRegua(_nQtdRegua)

For _Ix:=1 To Len(_aDados)

	IncProc("Imprimindo...")

	If !Empty(_aDados[_Ix,3])
		If _Ix = 1
			_cPrtNumber := Alltrim(_aDados[_Ix,3])
			_nTotQtdPN := _nTotQtdPN + _aDados[_Ix,8]
			_nTotVlrPN := _nTotVlrPN + _aDados[_Ix,9]
			_nTotSalPN := _nTotSalPN + _aDados[_Ix,13]
		Else
			If Alltrim(_cPrtNumber) <> Alltrim(_aDados[_Ix,3])
				_lImpTot := .T.
			Else
				_nTotQtdPN := _nTotQtdPN + _aDados[_Ix,8]
				_nTotVlrPN := _nTotVlrPN + _aDados[_Ix,9]
				_nTotSalPN := _nTotSalPN + _aDados[_Ix,13]
			EndIf
		EndIf
	Else
		_lImpTot := .T.
	EndIf
	
	If li > 58
        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Li := 9
	EndIf

	If MV_PAR01 = 2 .AND. _lImpTot
	
		@ li,000 PSay "--> TOTAL PARTNUMBER: " + Alltrim(_cPrtNumber)
		@ li,110 PSay Alltrim(Transform(_nTotQtdPN,"@E 999,999,999.999")) //Quantidade (Saldo) do PartNumber
		@ li,127 PSay Alltrim(Transform(_nTotVlrPN,"@E 999,999,999.99"))  //Valor (Saldo) do PartNumber
		@ li,167 PSay Alltrim(Transform(_nTotSalPN,"@E 999,999,999.9999"))  //Saldo em Pedidos
		_cPrtNumber := Alltrim(_aDados[_Ix,3])
		_nTotQtdPN  := _aDados[_Ix,8]
		_nTotVlrPN  := _aDados[_Ix,9]
		_nTotSalPN  := _aDados[_Ix,13]
		_lImpTot    := .F.
		Li          := Li + 2
	
		If li > 58
    	    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			Li := 9
		EndIf		
		
	EndIf
	
	If Alltrim(Substr(_aDados[_Ix,1],1,5)) == "TOTAL"
		@ li,000 PSay "--> TOTAL GERAL"            //TOTAL
		@ li,110 PSay _aDados[_Ix,6]               //Quantidade (Saldo)
		@ li,127 PSay _aDados[_Ix,7]               //Valor (Saldo)
		@ li,167 PSay _aDados[_Ix,12]              //Saldo em Pedidos
	Else		
		@ li,000 PSay _aDados[_Ix,1]               //Filial
		@ li,018 PSay _aDados[_Ix,2]               //Codigo Produto
		@ li,036 PSay _aDados[_Ix,3]               //PartNumber
		@ li,054 PSay Substr(_aDados[_Ix,4],1,35)  //Descricao
		@ li,099 PSay _aDados[_Ix,5]               //Almoxarifado
		@ li,110 PSay _aDados[_Ix,6]               //Quantidade (Saldo)
		@ li,127 PSay _aDados[_Ix,7]               //Valor (Saldo)
		@ li,145 PSay _aDados[_Ix,10]              //Estoque Minimo
		@ li,156 PSay _aDados[_Ix,11]              //Estoque Maximo	
		@ li,167 PSay _aDados[_Ix,12]              //Saldo em Pedidos
		@ li,187 PSay _aDados[_Ix,14]              //Unidade Medida
	EndIf
	Li++

Next

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

Local _aArea := GetArea()
Local _aRegs := {}

aAdd(_aRegs,{cPerg,"01","Total por PartNumber ?","","","MV_CH1","N",1,0,0,"C","","MV_PAR01","Nao","","","","","Sim","","","","","","","","","","","","","","","","","","",""   ,"","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacao do SX1 com os parametros criados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !DbSeek(cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna ambiente original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(_aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ContaRegs³ Autor ³ Felipe Geraldo        ³ Data ³ 30/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conta a qtde de registros p/ montar regua de processamento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ContaRegs(_cProdDe,_cProdAte)

Local _aAreaAnt := GetArea()
Local _nRet   := 0
Local _cQuery := ""

If Select("SB1TMP") > 0
	SB1TMP->(dbCloseArea())
EndIf
_cQuery := " SELECT COUNT(*) QTD "
_cQuery += " FROM " + RetSqlName("SB1") + " WHERE "
_cQuery += " B1_FILIAL = '" + xFilial("SB1") + "' AND "
_cQuery += " B1_COD >= '" + _cProdDe  + "' AND "
_cQuery += " B1_COD <= '" + _cProdAte + "' AND "
_cQuery += " D_E_L_E_T_ = ' ' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SB1TMP",.T.,.T.)
//MEMOWRITE("ALUEST27.SQL",_cQuery)

dbSelectArea("SB1TMP")
SB1TMP->(dbGoTop())
If SB1TMP->(!Eof()) .AND. SB1TMP->QTD > 0
	_nRet := SB1TMP->QTD
EndIf

SB1TMP->(dbCloseArea())
RestArea(_aAreaAnt)

Return _nRet
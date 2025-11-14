#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include "Ap5Mail.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEST28 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 03/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Consulta Consolidada Geral						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEST - Alumínio       						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO SPARE PARTS CONSOLIDADO (Chamado: 229311)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³23/04/14³ Chamado 294958 - Tratamento para mais de um  ³±±
±±³               ³        ³ codigo de Spare Parts                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST28()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aAreaSM0 := SM0->(GetArea())

//Variaveis Globais
Private _oDlg     := Nil
Private _oLbx     := Nil
Private _nQtdTot  := 0
Private _nVlrTot  := 0
Private _aVetor   := {}
Private _aVetSP   := {}
Private _aVetIC   := {}
Private _aCodSP   := {}
Private _cCodSP   := ""
Private cCadastro := "Spare Parts Consolidado"

dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbGotop())
While SM0->(!Eof()) .AND. SM0->M0_CODIGO >= "01" .AND. SM0->M0_CODIGO <= "03"

	If SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"
		
		//Carrega os Vetores (Spare Parts)
		Processa( {|| Est28ASP()} , "Aguarde!!!" , "Verificando Cadastro de Produtos (Spare Parts)..." )
		
	EndIf
	
	dbSelectArea("SM0")
	SM0->(dbSkip())
	
End

//Adiciona no vetor linha com total de spare parts
Aadd( _aVetSP , { "TOTAL SPARE PARTS" , _nQtdTot , _nVlrTot } )

//Restaura SM0
RestArea(_aAreaSM0)

//Monta Query de Produtos que possuem PartNumber na filial corrente
Aadd(_aVetIC,{"TOTAL ITENS COMUNS",0,0,"",""})
Processa( {|| Est28AIC()} , "Aguarde!!!" , "Verificando Cadastro de Produtos (Itens Comuns)..." )

//Aglutina vetores
Processa( {|| Est28Vet()} , "Aguarde!!!" , "Consolidando Registros..." )

//Mostra Tela
Est28Tel()

//Restaura Area Original
RestArea(_aAreaAtu)

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28ASP ³ Autor ³ Felipe Geraldo        ³ Data ³ 03.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega o vetor com as informacoes de Spare Parts de cada  ³±±
±±³          ³ uma das empresas / filiais                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Estrutura do Array _aVetSP  						          ³±±
±±³     	 ³ [1] Filial      - C - (SM0)  							  ³±±
±±³     	 ³ [2] Saldo Atual - N - (B2_QATU)							  ³±±
±±³     	 ³ [3] Valor       - N - (B2_VATU1)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28ASP()

Local _cAlmSP := ""
Local _cQuery := ""
Local _cIndex := CriaTrab(nil,.f.)
Local _cChave := "X6_FIL+X6_VAR"
Local _cCodSPFil := ""
Local _aCodSPFil := {}

//Abre o SX6 de cada uma das empresas, indexa e posiciona no parametro que indica os produtos Spare Parts
dbUseArea(.T.,__LocalDriver,"\SYSTEM\SX6" + SM0->M0_CODIGO + "0.DTC","TMPSX6")
IndRegua("TMPSX6",_cIndex,_cChave,,,"Selecionando Registros...") 
TMPSX6->(dbSeek(SM0->M0_CODFIL + "CE_CODSP"))
_cCodSP := Alltrim(TMPSX6->X6_CONTEUD)
TMPSX6->(dbSeek(SM0->M0_CODFIL + "CE_ALMSP"))
_cAlmSP := Alltrim(TMPSX6->X6_CONTEUD)

//Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
_aCodSPFil := STRTOKARR(_cCodSP,",")
For _nI:=1 To Len(_aCodSPFil)
	If _nI=1
		_cCodSPFil := "'" + _aCodSPFil[_nI] + "'"
	Else
		_cCodSPFil := _cCodSPFil + ",'" + _aCodSPFil[_nI] + "'"
	EndIf
Next

//Nao adiciona da filial conectada
If SM0->M0_CODIGO + SM0->M0_CODFIL <> cEmpAnt + cFilAnt
	Aadd( _aCodSP , { SM0->M0_CODIGO , SM0->M0_CODFIL , _cCodSP , _cAlmSP } )
EndIf

If Select("TMPSP") > 0
	TMPSP->(dbCloseArea())
EndIf
_cQuery := " SELECT SUM(B2_QATU) QUANT , SUM(B2_VATU1) VALOR "
_cQuery += " FROM ALUMINIO.SB2" + SM0->M0_CODIGO + "0 "
_cQuery += " WHERE B2_FILIAL = '" + SM0->M0_CODFIL + "' "
//_cQuery += " AND SUBSTR(B2_COD,1,3) IN '" + _cCodSP + "' "
_cQuery += " AND SUBSTR(B2_COD,1,3) IN (" + _cCodSPFil + ") "
_cQuery += " AND B2_LOCAL IN (" + _cAlmSP + ") "
_cQuery += " AND B2_QATU > 0 "
_cQuery += " AND D_E_L_E_T_ = ' ' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPSP",.T.,.T.)
dbSelectArea("TMPSP")
dbGoTop()
ProcRegua(2)
While TMPSP->(!Eof())
	IncProc("Aguarde, Verificando Spare Parts em: " + Alltrim(SM0->M0_FILIAL) )
	Aadd( _aVetIC , { Alltrim(SM0->M0_FILIAL),0,0,SM0->M0_CODIGO,SM0->M0_CODFIL} )
	Aadd( _aVetSP , { Alltrim(SM0->M0_FILIAL) ,;
	                  TMPSP->QUANT ,;
	                  TMPSP->VALOR })
	_nQtdTot := _nQtdTot + TMPSP->QUANT
	_nVlrTot := _nVlrTot + TMPSP->VALOR
	TMPSP->(dbSkip())
End

If Select("TMPSP") > 0
	TMPSP->(dbCloseArea())
EndIf

If Select("TMPSX6") > 0
	TMPSX6->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28AIC ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega o vetor com as informacoes de Itens Comuns de cada ³±±
±±³          ³ uma das empresas / filiais                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Estrutura do Array _aVetIC  						          ³±±
±±³     	 ³ [1] Filial      - C - (M0_FILIAL)						  ³±±
±±³     	 ³ [2] Saldo Atual - N - (B2_QATU)							  ³±±
±±³     	 ³ [3] Valor       - N - (B2_VATU1)							  ³±±
±±³     	 ³ [4] Cod Empresa - C - (M0_CODIGO)						  ³±±
±±³     	 ³ [5] Cod Filial  - C - (M0_CODFIL)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28AIC()

Local _cQuery   := ""
Local _cCodigo  := SuperGetMV("CE_CODSP")
Local _cAlmSP   := SuperGetMV("CE_ALMSP")
Local _lComum   := .F.
Local _nQtdRegua:= 0
Local _nTotQtd  := 0
Local _nTotVlr  := 0
Local _nTamAIC  := Len(_aVetIC)
Local _nPosEmp  := 0
Local _nPosFil  := 0
Local _cCodSPFil := ""
Local _aCodSPFil := {}

//Felipe - 23/04/14 - Tratamento para mais de um codigo de Spare Parts
_aCodSPFil := STRTOKARR(_cCodigo,",")
For _nI:=1 To Len(_aCodSPFil)
	If _nI=1
		_cCodSPFil := "'" + _aCodSPFil[_nI] + "'"
	Else
		_cCodSPFil := _cCodSPFil + ",'" + _aCodSPFil[_nI] + "'"
	EndIf
Next

If Select("TMPIC") > 0
	TMPIC->(dbCloseArea())
EndIf
_cQuery := " SELECT B1_CRWPART , SUM(B2_QATU) QUANT , SUM(B2_VATU1) VALOR FROM " + RetSqlName("SB1") + " SB1 "
_cQuery += " LEFT JOIN " + RetSqlName("SB2") + " SB2 "
_cQuery += " ON  B2_FILIAL = B1_FILIAL "
_cQuery += " AND B2_COD = B1_COD "
_cQuery += " AND B2_FILIAL = '" + xFilial("SB2") + "' "
_cQuery += " AND B2_LOCAL IN (" + _cAlmSP + ") "
_cQuery += " AND SB2.D_E_L_E_T_ = ' '
_cQuery += " WHERE B1_FILIAL  = '" + xFilial("SB1") + "' "
//_cQuery += " AND SUBSTR(B1_COD,1,3) IN '" + _cCodigo + "' "
_cQuery += " AND SUBSTR(B1_COD,1,3) IN (" + _cCodSPFil + ") "
_cQuery += " AND B1_CRWPART <> ' ' "
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
_cQuery += " GROUP BY B1_CRWPART "
_cQuery += " ORDER BY B1_CRWPART "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPIC",.T.,.T.)
dbSelectArea("TMPIC")
TMPIC->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
TMPIC->(dbGoTop())
ProcRegua(_nQtdRegua)
While TMPIC->(!Eof())
	IncProc("Verificando PartNumber: " + Alltrim(TMPIC->B1_CRWPART) )
    
    //Guarda os valores do produto atual na filial corrente que sera usado caso o produto seja comum
	_nTotQtd := TMPIC->QUANT
	_nTotVlr := TMPIC->VALOR

	//Verifica se o PartNumber existe em cada uma das demais filiais
	For _nj:=1 To Len(_aCodSP)

		_lComum := .F.
		_lComum := Est28AIF(_aCodSP[_nj,1],_aCodSP[_nj,2],TMPIC->B1_CRWPART,_aCodSP[_nj,4])
		
		//Se existir na filial analisada, adiciona no array
		If _lComum
			
			//Grava na posicao do total
			_aVetIC[_nTamAIC,2] := _aVetIC[_nTamAIC,2] + _nTotQtd + TMPICF->QUANT
			_aVetIC[_nTamAIC,3] := _aVetIC[_nTamAIC,3] + _nTotVlr + TMPICF->VALOR
			
			//Grava na posicao do array referente a filial onde encontrou
			_nPosFil := aScan(_aVetIC , {|x| x[4] + x[5] == _aCodSP[_nj,1] + _aCodSP[_nj,2] })
			If _nPosFil > 0
				_aVetIC[_nPosFil,2] := _aVetIC[_nPosFil,2] + TMPICF->QUANT
				_aVetIC[_nPosFil,3] := _aVetIC[_nPosFil,3] + TMPICF->VALOR
			EndIf

			//Grava na posicao do array referente a filial corrente
			If _nTotQtd <> 0 .OR. _nTotVlr <> 0 
				_nPosEmp := aScan(_aVetIC , {|x| x[4] + x[5] == cEmpAnt + cFilAnt })
				If _nPosEmp > 0
					_aVetIC[_nPosEmp,2] := _aVetIC[_nPosEmp,2] + _nTotQtd
					_aVetIC[_nPosEmp,3] := _aVetIC[_nPosEmp,3] + _nTotVlr
				EndIf
			EndIf

			//Zera o valor da filial corrente para nao duplicar 
			_nTotQtd := 0
			_nTotVlr := 0
			_nPosEmp := 0
			_nPosFil := 0
			
		EndIf

	Next

	dbSelectArea("TMPIC")
	TMPIC->(dbSkip())
End

If Select("TMPIC") > 0
	TMPIC->(dbCloseArea())
EndIf

If Select("TMPICF") > 0
	TMPICF->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28AIF ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o part number enviado existe em cada uma das   ³±±
±±³          ³ empresas / filiais do sistema                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³                                              	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28AIF(_cEmp,_cFil,_cPartNum,_cAlmSP)

Local _cQuery := ""
Local _lRet   := .F.

If Select("TMPICF") > 0
	TMPICF->(dbCloseArea())
EndIf
_cQuery := " SELECT B1_CRWPART , SUM(B2_QATU) QUANT , SUM(B2_VATU1) VALOR "
_cQuery += " FROM ALUMINIO.SB1" + _cEmp + "0 SB1 "
_cQuery += " LEFT JOIN ALUMINIO.SB2" + _cEmp + "0 SB2 "
_cQuery += " ON B2_FILIAL = B1_FILIAL "
_cQuery += " AND B2_COD = B1_COD "
_cQuery += " AND B2_FILIAL = '" + _cFil + "' "
_cQuery += " AND B2_LOCAL IN (" + _cAlmSP + ") "
_cQuery += " AND SB2.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE B1_FILIAL = '" + _cFil + "' "
_cQuery += " AND B1_CRWPART = '" + _cPartNum + "' "
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
_cQuery += " GROUP BY B1_CRWPART "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPICF",.T.,.T.)
dbSelectArea("TMPICF")
dbGoTop()
If TMPICF->(!Eof())
	_lRet := .T.
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28Vet ³ Autor ³ Felipe Geraldo        ³ Data ³ 04.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aglutina e ordena os vetores no _aVetor					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28Vet()

Local _nQtdRegs := Len(_aVetSP) + Len(_aVetIC)
Local _nTamAIC  := Len(_aVetIC)

//Primeira Linha
Aadd(_aVetor , { "ITENS COMUNS" , "" , "" })

//Regua de Processamento
ProcRegua(_nQtdRegs)

//Adiciona no _aVetor o total de itens comuns
For _nj:=1 To Len(_aVetIC)
	IncProc("Aguarde, Consolidando Registros..." )
	Aadd(_aVetor , { Alltrim(_aVetIC[_nj,1]) ,;
        	         Alltrim(Transform(_aVetIC[_nj,3],"@E 999,999,999.99")) ,;
					 Iif(Substr(_aVetIC[_nj,1],1,5)=="TOTAL","100,00",Alltrim(Transform((_aVetIC[_nj,3]*100) / _aVetIC[_nTamAIC,3],"@E 99.99"))) })        	         
Next

//Adiciona uma linha vazia
Aadd(_aVetor , { "" , "" , "" })

//Linha Separadora entre IC e SP
Aadd(_aVetor , { "SPARE PARTS" , "" , "" })

//Adiciona no _aVetor o total de spare parts em cada planta
For _ni:=1 To Len(_aVetSP)
	IncProc("Aguarde, Consolidando Registros..." )
	Aadd(_aVetor , { Alltrim(_aVetSP[_ni,1]) ,;
        	         Alltrim(Transform(_aVetSP[_ni,3],"@E 999,999,999.99")) ,;
					 Iif(Substr(_aVetSP[_ni,1],1,5)=="TOTAL","100,00",Alltrim(Transform((_aVetSP[_ni,3]*100) / _nVlrTot,"@E 99.99"))) })
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28Tel ³ Autor ³ Felipe Geraldo        ³ Data ³ 03.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra as informacoes na tela							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28Tel()

Local _cTitulo := "Saldos Consolidados"

DEFINE MSDIALOG oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
@ 10,10 LISTBOX oLbx VAR _cVar FIELDS HEADER ;
"Filial" , "Valor" , "%Valor" SIZE 230,095 OF oDlg PIXEL
oLbx:SetArray( _aVetor )
oLbx:bLine := {|| {_aVetor[oLbx:nAt,1] ,;
                    _aVetor[oLbx:nAt,2] ,;
                    _aVetor[oLbx:nAt,3] }}
	                       	 
DEFINE SBUTTON FROM 107,147 TYPE 14 ACTION Est28Exc() ENABLE OF oDlg
DEFINE SBUTTON FROM 107,180 TYPE 6  ACTION Est28Imp() ENABLE OF oDlg
DEFINE SBUTTON FROM 107,213 TYPE 1  ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28Exc ³ Autor ³ Felipe Geraldo        ³ Data ³ 04.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera relatorio em Excel  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28Exc()

Local _aCabec := {}
Local _aItens := {}

If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
_aCabec := { "Filial" , "Valor" , "%Valor" }
For _ni:=1 To Len(_aVetor)
	Aadd(_aItens,{ _aVetor[_ni,1],_aVetor[_ni,2],_aVetor[_ni,3] })
Next	
	
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Est28Imp ³ Autor ³ Felipe Geraldo        ³ Data ³ 04.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Est28Imp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo   := "Spare Parts Consolidado"
cDesc1   := "Esse relatorio imprime os saldos consolidados dos produtos do "
cDesc2   := "grupo SPARE PARTS. "
cDesc3   := ""
cString  := ""
cPerg    := "Z____EST28"
Cabec1   := "FILIAL                      VALOR            %VALOR"
Cabec2   := "                           (Saldo)"
wnrel    := "ALUEST28"
Nomeprog := "ALUEST28"
Tamanho  := "M" //"G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aOrd     := {}
nLastKey := 0
nTipo    := 0
nCntImpr := 0
Li       := 80
m_pag    := 01

wnrel := SetPrint(cString,Nomeprog, ,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)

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

For _Ix:=1 To Len(_aVetor)

	IncProc("Imprimindo...")

	If li > 58
        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Li := 9
	EndIf

	@ li,000 PSay _aVetor[_Ix,1] //Filial
	@ li,028 PSay _aVetor[_Ix,2] //Valor
	If !Empty(_aVetor[_Ix,3])
		@ li,046 PSay _aVetor[_Ix,3] + "%" //% Valor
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
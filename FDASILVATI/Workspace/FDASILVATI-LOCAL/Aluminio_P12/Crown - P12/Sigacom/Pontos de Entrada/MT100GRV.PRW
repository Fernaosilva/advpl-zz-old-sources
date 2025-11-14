#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100GRV ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 09/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PE Executado antes de iniciar o processo de gravacao ou    ³±±
±±³          ³ exclusão de Nota de Entrada. Utilizado para enviar workflow³±± 
±±³          ³ na exclusao da NF.							              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³09/09/13³279428 ³Verifica parametro p/ enviar emails 	  ³±±
±±³Geraldo     ³        ³       ³de aviso a solicitante, comprador e      ³±±
±±³            ³        ³       ³aprovador							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³23/10/15³ 333838³ GERA TITULO TSA, ALTERADO A CHAMADA DA  ³±±
±±³            ³        ³       ³ FUNCAO, ANTES GERAVA PROBLEMA NO CTB    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³23/12/16³ 358444³ RETIRADA A GERACAO DO TITULO DE TSA     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT100GRV()

Local _lExclusao := ParamIXB[1]
Local _lEnvSoli  := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp  := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro  := GetNewPar("CE_PARWF05",.T.) 
Local _nVezTSA := 0  // RICARDO LIMA - 23/10/15
Local aAreaSD1:=SD1->(GetArea()) // RICARDO LIMA - 23/10/15
Local _cposTOT   := Ascan(aHeader, {|x| alltrim(x[2])=="D1_TOTAL"}) // RICARDO LIMA - 23/10/15 
Local _cposDESC  := Ascan(aHeader, {|x| alltrim(x[2])=="D1_DESC"})  // RICARDO LIMA - 23/10/15
Local _nDESC := 0  // RICARDO LIMA - 23/10/15
Local _nTOT  := 0  // RICARDO LIMA - 23/10/15

If Alltrim(Upper(FunName())) <> "MATA116" .AND. SF1->F1_TIPO == "N" .AND. _lExclusao
	If _lEnvSoli .OR. _lEnvComp
		U_ALUCOM47(2,_lEnvSoli,_lEnvComp) //Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
	EndIf
EndIf


// RICARDO LIMA - 23/10/15
	FOR N:=1 TO LEN(ACOLS)
	
	 _nTOT := _nTOT + ACOLS[N][_cposTOT]
	 _nDESC := _nDESC + ACOLS[N][_cposDESC]
	
	NEXT

 	Public _nValMerc := _nTOT 
	Public _nValDesc := _nDESC
	Public _cNumtit  := cnFiscal
	Private _cTpTSA  := GetMV("CE_TPTSA")
	
	if Alltrim(Upper(FunName())) = "MATA103"  .and. !_lExclusao 
	  If cTipo = 'N' .and. Alltrim(cEspecie) $ _cTpTSA .and. CUFORIG <> 'AM'
	   if _nVezTSA = 0
	     //U_ALUFIN21(cA100For)
	     _nVezTSA := 1
	   endif  	   	   
	  Endif	 
	endif
	//

SD1->(RestArea(aAreaSD1))
Return .T.
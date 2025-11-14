#INCLUDE "KEXF300.ch"
#Include "RwMake.ch"

Static nChamadas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXF300  บ Autor ณ Julio Cesar        บ Data ณ  26/07/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se a delecao de um ou mais itens de um orcamento    บฑฑ
ฑฑบ          ณ pode ser realizada.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function KEXF300()

Local nI         := 0
Local nPosAcols  := 0
Local nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Local nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})
Local nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})
Local nPosPTot   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
Local nPosProd   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Local aPosAcols  := {}
Local lRet       := .T.
Local cKVale     := IIf( cPaisLoc # "BRA" , Alltrim(GetMV("MV_KVALE")) , "" )

// Inicializa variavel estatica nChamadas, que controla a qtde de vezes que a rotina eh acessada...
If nChamadas == Nil
	nChamadas := 0
EndIf

nChamadas++
//So executa o tratamento da delecao na primeira chamada, nas demais permanece como esta...
If nChamadas == 1
	// Bloqueia a exclusao do produto Vale da Troca/Devolucao...
	If AllTrim(aCols[n][nPosProd]) == AllTrim(cKVale)
		MsgAlert(STR0001) //"O Vale nao pode ser excluido da Troca/Devolucao."
		lRet := .F.
	EndIf

	If lRet   
		// Monta array com todos os envolopes contidos no orcamento...
		For nI := 1 To Len(aCols)
			If !Empty(aCols[nI][nPosEnvelo]) 
				If (nPosAcols := aScan(aPosAcols,{|x| Trim(x[1])==Trim(aCols[nI][nPosEnvelo]) .And.;
				                  Trim(x[2])==aCols[nI][nPosCliEnv] .And. Trim(x[3])==Trim(aCols[nI][nPosLojEnv]) })) == 0
				
					AAdd(aPosAcols,{aCols[nI][nPosEnvelo],aCols[nI][nPosCliEnv],aCols[nI][nPosLojEnv],aCols[nI][nPosPTot],{nI}})
				Else
					aPosAcols[nPosAcols][04] += aCols[nI][nPosPTot]
					AAdd(aPosAcols[nPosAcols][05],nI)
				EndIf
			EndIf			
		Next nI
	
		// Verifica se existe algum envelope com saldo negativo (Sinal + A soma de todos os itens do envelope), caso
		// exista bloqueia a delecao do iten...
		If !Empty(aPosAcols)
			For nI := 1 To Len(aPosAcols)
				If aPosACols[nI][04] < 0
					lRet := .F.
					MsgAlert(STR0002) //"O orcamento selecionado nao pode ser Trocado/Devolvido parcialmente. Existe um ou mais envelopes que possuem sinal maior que a soma de seus itens."
					Exit
				EndIf
			Next nI
		EndIf
	                                           
	    // Caso possa ocorrer alguma delecao e o iten selecionado para delecao integre um envelope eh necessario
	    // deletar todos os itens do envelope...
		If lRet .And. !Empty(aCols[n][nPosEnvelo])
			nPosAcols := aScan(aPosAcols,{|x| Trim(x[1])==Trim(aCols[n][nPosEnvelo]) .And.;
			             Trim(x[2])==aCols[n][nPosCliEnv] .And. Trim(x[3])==Trim(aCols[n][nPosLojEnv]) })
	
			For nI := 1 To Len(aPosAcols[nPosAcols][05])		             
				If aPosAcols[nPosAcols][05][nI] <> n
					aCols[aPosAcols[nPosAcols][05][nI]][Len(aHeader)+1] := !aCols[aPosAcols[nPosAcols][05][nI]][Len(aHeader)+1]
				EndIf
			Next nI
		EndIf
	EndIf
Else
	nChamadas := 0
EndIf

Return( lRet )
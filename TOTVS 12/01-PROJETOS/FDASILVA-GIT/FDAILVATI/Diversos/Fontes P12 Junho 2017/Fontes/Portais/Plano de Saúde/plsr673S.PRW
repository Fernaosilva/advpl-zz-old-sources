#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR673N³ Autor ³ Luciano Aparecido      ³ Data ³ 21.03.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Demonstrativo de Análise de Contas Médicas                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR673S()                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR673S(cRda, cLocRda, cAno, cMes,cCodNFS)
LOCAL cCodOpe
LOCAL cRdaDe
LOCAL cRdaAte
LOCAL cClaPre
LOCAL wnrel
LOCAL lEnd	    := .T.
LOCAL aRet 	    := {.T.,""}
LOCAL cDesc1    := "Emite Relatório do Processamento de Contas"
LOCAL cDesc2    := ""
LOCAL cDesc3    := ""
LOCAL cString   := "BD7"
LOCAL tamanho   := "G"
PRIVATE cTitulo	:= "Demonstrativo de Análise do Processamento de Contas"
PRIVATE aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
PRIVATE nomeprog:= "PLSR673"
PRIVATE nLastKey:=0
PRIVATE cabec1  := ""
PRIVATE cabec2  := ""                   
DEFAULT cLocRda := ""  
DEFAULT cCodNFS	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLSR673S"+AllTrim(cRda+cLocRda)
wnrel := SetPrint(cString,wnrel,"",@cTitulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,tamanho,{},.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodOpe   := PlsIntPad()
cRdaDe    := cRda
cRdaAte   := cRda 
cNFSde	  := cCodNFS
cNFSAte   := cCodNFS
cClaPre   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrintFile(wnrel)
SetDefault(aReturn,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R673Imp(@lEnd, wnRel, cString, cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, @aRet, cLocRda,cNFSde,cNFSAte)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Flush																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ms_Flush()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R673Imp  ³ Autor ³ Luciano Aparecido     ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Chamada do Relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function R673Imp(lEnd, wnRel, cString,cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, aRet, cLocRda,cNFSde,cNFSAte)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cbcont,cbtxt
LOCAL i,j,x,x1,x2,x3,x4
LOCAL nProcGui 	:= 0
LOCAL nLibGui  	:= 0
LOCAL nGloGui  	:= 0
LOCAL nProcFat 	:= 0
LOCAL nLibFat  	:= 0
LOCAL nGloFat  	:= 0
LOCAL aDados 	:= {}
LOCAL li   	 	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
m_pag    := 1
nTipo	 := GetMv("MV_COMP")
aAdd(aDados, MtaDados(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, cLocRda,cNFSde,cNFSAte) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se teve retorno									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDados[1]) > 0
	For x := 1 To Len(aDados)
		
		If Len(aDados[x]) == 0
			Loop
		EndIf
		
		For i := 19 To 28
			If Len(aDados[x, i]) < 1
				For j := Len(aDados[x, i]) + 1 To 5
					If AllTrim(Str(i)) $ "19"
						aAdd(aDados[x, i], StoD(""))
					ElseIf AllTrim(Str(i)) $ "24,25,26,27"
						aAdd(aDados[x, i], 0)
					Else
						aAdd(aDados[x, i], "")
					EndIf
				Next j
			EndIf
		Next i
		
		For x1 := 1 To Len(aDados[x, 04])
			li := 80
			IF li > 58
				li := CabImp(.T.)
			End
			@ li, 0002 PSay "1 - Registro ANS"
			@ li, 0025 PSay "2 - Nome da Operadora"
			@ li, 0085 PSay "3 - CNPJ Operadora"
			@ li, 0115 PSay "4 - Número do Demonstrativo"
			@ li, 0155 PSay "5 - Data Emissão do Demonstrativo"
			li++
			@ li, 0005 PSay (aDados[x, 01])
			@ li, 0025 PSay (aDados[x, 02])
			@ li, 0085 PSay (aDados[x, 03])
			@ li, 0115 PSay (aDados[x, 04, x1])
			@ li, 0155 PSay (DtoC(aDados[x, 05, x1]))
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Dados do Prestador"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "6 - Código Prestador / CNPJ / CPF"
			@ li, 0045 PSay "7 - Nome"
			@ li, 0115 PSay "8 - Código CNES"
			li++
			@ li, 0005 PSay (aDados[x, 06, x1])
			@ li, 0045 PSay (aDados[x, 07, x1])
			@ li, 0115 PSay (aDados[x, 08, x1])
			
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			nProcGer := 0
			nLibGer  := 0
			nGloGer  := 0
			nProcFat := 0
			nLibFat  := 0
			nGloFat  := 0
			@ li, 0005 PSay "Dados da Conta"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "9 - Número da Fatura"
			li++
			@ li, 0005 PSay (aDados[x, 09, x1])
			li++
			li++
			For x2 := 1 To Len(aDados[x, 10, x1])
				IF li > 58  
					li := CabImp()
				End
				@ li, 0002 PSay "10 - Número do Lote"
				@ li, 0025 PSay "11 - Data de Envio do Lote"
				@ li, 0060 PSay "12 - Número do Protocolo"
				@ li, 0095 PSay "13 - Valor Protocolo(R$)"
				@ li, 0125 PSay "14 - Valor Glosa Protocolo(R$)"
				@ li, 0162 PSay "15 - Código Glosa Protocolo"
				
				li++
				@ li, 0005 PSay (aDados[x, 10, x1,x2])
				@ li, 0028 PSay (DtoC(aDados[x, 11,x1, x2]))
				@ li, 0063 PSay (aDados[x, 12, x1,x2])
				@ li, 0098 PSay (Transform(aDados[x, 13,x1, x2], "@E 999,999,999.99"))
				@ li, 0128 PSay (Transform(aDados[x, 14,x1, x2], "@E 999,999,999.99"))
				@ li, 0165 PSay (aDados[x, 15, x1,x2])
				li++
				li++
				For x3 := 1 To Len(aDados[x, 16, x1,x2])
					IF li > 58
						li := CabImp()
					End
					@ li, 0002 PSay "16 - Número da Guia/Senha"
					@ li, 0045 PSay "17 - Nome do Beneficiário"
					@ li, 0125 PSay "18 - Código do Beneficiário"
					
					li++
					@ li, 0005 PSay (aDados[x, 16, x1,x2, x3])
					@ li, 0048 PSay (aDados[x, 17,x1, x2, x3])
					@ li, 0128 PSay (aDados[x, 18, x1,x2, x3])
					li++
					li++
					@ li, 0002 PSay "19 - Data"
					@ li, 0024 PSay "20 - Descrição do Serviço"
					@ li, 0080 PSay "21 - Código"
					@ li, 0095 PSay "22 - Código"
					@ li, 0112 PSay "23 - Grau"
					@ li, 0127 PSay "24 - Qtde"
					@ li, 0142 PSay "25 - Valor "
					@ li, 0162 PSay "26 - Valor "
					@ li, 0182 PSay "27 - Valor "
					@ li, 0202 PSay "28 - Código"
					li++
					@ li, 0002 PSay "   Realização"
					@ li, 0080 PSay "     Tabela"
					@ li, 0095 PSay "     Serviço"
					@ li, 0112 PSay "     Part."
					@ li, 0127 PSay "     Exec."
					@ li, 0142 PSay "   Processado(R$)"
					@ li, 0162 PSay "   Liberado(R$)"
					@ li, 0182 PSay "   Glosa(R$)"
					@ li, 0202 PSay "   Glosa"
					nProcGui := 0
					nLibGui  := 0
					nGloGui  := 0
					li++
					For x4 := 1 To Len(aDados[x, 19, x1,x2, x3])
						
						@ li, 0005 PSay (IIf(Empty(aDados[x, 19, x1,x2, x3, x4]), "", DtoC(aDados[x, 19, x1,x2, x3, x4])))
						@ li, 0024 PSay (SubStr(aDados[x, 20, x1,x2, x3, x4], 1, 54))
						@ li, 0085 PSay (aDados[x, 21, x1,x2, x3, x4])
						@ li, 0098 PSay (aDados[x, 22, x1,x2, x3, x4])
						@ li, 0115 PSay (aDados[x, 23, x1,x2, x3, x4])
						@ li, 0130 PSay (IIf(Empty(aDados[x, 19, x1,x2, x3, x4]), "", Transform(aDados[x, 24, x1,x2, x3, x4], "@E 999")))
						@ li, 0142 PSay (IIf(Empty(aDados[x, 19, x1,x2, x3, x4]), "", Transform(aDados[x, 25, x1,x2, x3, x4], "@E 999,999,999.99")))
						@ li, 0162 PSay (IIf(Empty(aDados[x, 19, x1,x2, x3, x4]), "", Transform(aDados[x, 26, x1,x2, x3, x4], "@E 999,999,999.99")))
						@ li, 0182 PSay (IIf(Empty(aDados[x, 19, x1,x2, x3, x4]), "", Transform(aDados[x, 27, x1,x2, x3, x4], "@E 999,999,999.99")))
						@ li, 0202 PSay (aDados[x, 28, x1,x2, x3, x4])
						nProcGui += aDados[x, 25, x1,x2, x3, x4]
						nLibGui  += aDados[x, 26, x1,x2, x3, x4]
						nGloGui  += aDados[x, 27, x1,x2, x3, x4]
						
						IF li > 58
							li := CabImp()
						End
						li++
					Next x4
					IF li > 58
						li := CabImp()
					End
					li++
					@ li, 000 PSAY Replicate("-",220)
					li++
					@ li, 0005 PSay "Total Guia"
					@ li, 0142 PSay "29 - Valor"
					@ li, 0162 PSay "30 - Valor "
					@ li, 0182 PSay "31 - Valor "
					@ li, 0202 PSay "32 - Código "
					li++
					@ li, 0142 PSay "Processado Guia(R$)"
					@ li, 0162 PSay "  Liberado Guia(R$)"
					@ li, 0182 PSay "   Glosa Guia(R$)"
					@ li, 0202 PSay "  Glosa Guia "
					li++
					@ li, 000 PSAY Replicate("-",220)
					li++
					
					@ li, 0142 PSay (Transform(nProcGui, "@E 999,999,999.99"))
					@ li, 0162 PSay (Transform(nLibGui, "@E 999,999,999.99"))
					@ li, 0182 PSay (Transform(nGloGui, "@E 999,999,999.99"))
					@ li, 0202 PSay ("")
					
					nProcFat += nProcGui
					nLibFat  += nLibGui
					nGloFat  += nGloGui
					li++
				Next x3
				
			Next x2
			IF li > 58
				li := CabImp()
			End
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Total Fatura"
			@ li, 0142 PSay "33 - Valor "
			@ li, 0162 PSay "34 - Valor "
			@ li, 0182 PSay "35 - Valor "
			li++
			@ li, 0142 PSay "Processado Fatura(R$)"
			@ li, 0162 PSay "      Fatura(R$)"
			@ li, 0182 PSay "    Glosa Fatura(R$)"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			
			@ li, 0142 PSay(Transform(nProcFat, "@E 999,999,999.99"))
			@ li, 0162 PSay(Transform(nLibFat, "@E 999,999,999.99"))
			@ li, 0182 PSay(Transform(nGloFat, "@E 999,999,999.99"))
			
			nProcGer += nProcFat
			nLibGer  += nLibFat
			nGloGer  += nGloFat
			
			IF li > 58
				li := CabImp()
			End
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Total Geral"
			@ li, 0142 PSay "36 - Valor "
			@ li, 0162 PSay "37 - Valor "
			@ li, 0182 PSay "38 - Valor "
			li++
			@ li, 0142 PSay "Processado Geral(R$)"
			@ li, 0162 PSay "   Liberado Geral(R$)"
			@ li, 0182 PSay "      Glosa Geral(R$)"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0142 PSay(Transform(nProcGer, "@E 999,999,999.99"))
			@ li, 0162 PSay(Transform(nLibGer, "@E 999,999,999.99"))
			@ li, 0182 PSay(Transform(nGloGer, "@E 999,999,999.99"))
			
			
		Next x1
		
		IF li > 58
			li := CabImp()
		End
	Next x
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Libera impressao                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Set Printer To
	If aReturn[5] = 1
		dbCommitAll()
	Endif
Else
	aRet := {.F.,"Não existe movimentação"}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CabImp    ³ Autor ³ Alexander            ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime cabecalho										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CabImp(cTp)
LOCAL li := 5         
DEFAULT cTp := .F.

If cTp
	@ li, 000 PSAY Replicate("*",220)
	li++                     
	@ li, 000 PSAY Space(90)+"Demonstrativo de Análise do Processamento de Contas"
	li++
	@ li, 000 PSAY Replicate("*",220)
	li++
Else 
	@ li, 000 PSAY Replicate("*",220)
	li++
EndIf	

Return(li)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ MtaDados  ³ Autor ³ Luciano Aparecido    ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ chama a funcao "PLSDPGT"                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function MtaDados(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, cLocRda,cNFSde,cNFSAte)

LOCAL aDados 	:= {}
DEFAULT cLocRda := ""
// Funcao que monta o array com os dados da guia                         
aDados := PLSDACM(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, cLocRda,cNFSde,cNFSAte)

Return aDados

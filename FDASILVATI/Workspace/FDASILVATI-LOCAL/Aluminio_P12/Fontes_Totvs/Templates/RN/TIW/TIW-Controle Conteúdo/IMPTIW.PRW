#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPTIW    º Autor ³ Fabio Jadao Caires º Data ³  19/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera relatorio com os aceleradores e seus respectivos      º±±
±±º          ³ conteudos                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IMPTIW()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local   cDesc1      := "Este programa tem como objetivo imprimir relatorio "
Local   cDesc2      := "de acordo com os parametros informados pelo usuario "
Local   cDesc3      := "com os aceleradores e seus respectivos componentes"
Local   cPict       := ""
Local   titulo      := "Relatorio de Aceleradores"

Local   Cabec1      := " "
Local   Cabec2      := " "
Local   imprime     := .T.
Local   aOrd        := {}

Private nLin        := 80

Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "IMPTIW"
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "IMPTIW"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "IMPTIW"

Private cString     := "LDP"

dbSelectArea("LDP")
dbSetOrder(2)       //FILIAL+CLASSE+CODIGO

_AjustaSx1()        // Valida as perguntas do SX1, as cria caso elas ainda nao existam

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If mv_par05 == 1
	titulo := titulo + " - Detalhado"
EndIf

If mv_par15 == 2
	titulo := "Relatorio de Aceleradores - Sintetico"
EndIf 

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  19/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo)

Local nOrdem
Local _nn		:= 0

Private _cClasse := " "
Private _cCodCla := " "
Private _cVersao := " "
Private _cModulo := " "
Private _cPaises := " "
Private _cSeg    := " "

Private _aItem   := {}
Private _aProp   := {}
Private _aVersao := {}
Private _aModulo := {}
Private _aPaises := {}
Private _aSeg    := {}
Private _aLinDet := {}
Private _aLinHis := {}
Private _aStatus := {}

Private _aLinMod := {}
Private _aLinSeg := {}

Private _nPos    := 0
Private _lProx   := .T.
Private _lBack   := .F.
Private _nCont   := 0

dbSelectArea("LDP")
dbSetOrder(2)    //FILIAL+CLASSE+CODIGO

SetRegua(RecCount())

LDP->(dbGoTop())

If mv_par15 == 1  // Analitico
	
	If !Empty(mv_par01)   // Se o parametro da classe nao estiver vazio...
		LDP->(DbSeek(xFilial("LDP")+mv_par01,.T.)) // ...busca a classe do LDP
	EndIf
	
	If !Empty(mv_par01) .AND. !Empty(mv_par03)   // Se o parametro da classe nao estiver vazio...
		LDP->(DbGoTop())
		LDP->(DbSeek(xFilial("LDP")+mv_par01+mv_par03,.T.)) // ...busca a classe do LDP
	EndIf
	_aEstCat := {}
	_aEstAlo := {}
	
	While !LDP->(EOF()) .AND. LDP->LDP_CLASSE >= mv_par01 .AND. LDP->LDP_CLASSE <= mv_par02
		
		If LDP->LDP_CODIGO < mv_par03 .OR. LDP->LDP_CODIGO > mv_par04
			LDP->(DbSkip())
			Loop
		EndIf
		
		If LDP->LDP_STATUS < mv_par17 .OR. LDP->LDP_STATUS > mv_par18
			LDP->(DbSkip())
			Loop
		EndIf

		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		LDT->(DbSeek(xFilial("LDT")+LDP->LDP_CLASSE))
		_cClasse := LDT->LDT_CODIGO + "-" + Alltrim(LDT->LDT_DESCRI)
		
		LDQ->(DbSeek(xFilial("LDQ")+LDP->LDP_CODIGO+"01"))
		While LDQ->LDQ_FILIAL == xFilial("LDQ") .AND. LDQ->LDQ_CODIGO == LDP->LDP_CODIGO
			Aadd(_aItem,{LDQ->LDQ_SEQUEN, LDQ->LDQ_DESCRI, LDQ->LDQ_CONTEU, LDQ->LDQ_TIPO})
			LDQ->(DbSkip())
		EndDo
		
		nOrdLDR := LDR->(IndexOrd())
		LDR->(DbSetOrder(2))
		LDR->(DbSeek(xFilial("LDR")+LDP->LDP_CODIGO))
		While LDR->LDR_FILIAL == xFilial("LDR") .AND. LDR->LDR_CODIGO == LDP->LDP_CODIGO
			
			If mv_par06 == 1
				
				If LDR->LDR_VERSAO <> "*"
					If LDR->LDR_VERSAO >= mv_par07 .AND. LDR->LDR_VERSAO <= mv_par08
						If LDO->(DbSeek(xFilial("LDO")+LDR->LDR_VERSAO))
							_nPos := aScan(_aVersao,Substr(LDO->LDO_DESCRI,19,4)) //Antes de gravar o registro no vetor, verifica se este ja existe...
							If _nPos == 0                                         //Caso nao exista...
								Aadd(_aVersao, Substr(LDO->LDO_DESCRI,19,4))       //adiciona o registro ao vetor.
							EndIf                                                 // Esta mesma verificacao eh feita nos proximos vetores...
						Else
						    _nPos := 0
						    _nPos := aScan(_aVersao,"Versao nao informada")
						    If _nPos == 0
							   Aadd(_aVersao, "Versao nao informada")
						    EndIf
						EndIf
					EndIf
				Else
					If LDR->LDR_VERSAO == "*"
						If Len(_aVersao) < 1
							Aadd(_aVersao, "Todas")
						EndIf
					EndIf
				EndIf
				
				
				
				If LDR->LDR_PAIS <> "******"
					If LDR->LDR_PAIS >= mv_par09 .AND. LDR->LDR_PAIS <= mv_par10
						If LDZ->(DbSeek(xFilial("LDZ")+LDR->LDR_PAIS))
							_nPos := 0
							_nPos := aScan(_aPaises, Alltrim(LDZ->LDZ_DESCRI))
							If _nPos == 0
								Aadd(_aPaises, Alltrim(LDZ->LDZ_DESCRI))
							EndIf
						Else
							Aadd(_aPaises, "Pais nao informado")
						EndIf
					EndIf
				Else
					If LDR->LDR_PAIS == "******"
						If Len(_aPaises) < 1
							Aadd(_aPaises, "Todos")
						EndIf
					EndIf
				EndIf
				
				
				
				If LDR->LDR_MODULO <> "**"
					If LDR->LDR_MODULO >= mv_par11 .AND. LDR->LDR_MODULO <= mv_par12
						If LDL->(DbSeek(xFilial("LDL")+LDR->LDR_MODULO))
							_nPos := 0
							_nPos := aScan(_aModulo, Alltrim(LDL->LDL_DESCRI))
							If _nPos == 0
								Aadd(_aModulo, Alltrim(LDL->LDL_DESCRI))
							EndIf
						Else
							Aadd(_aModulo, "Modulo nao informado")
						EndIf
					EndIf
				Else
					If LDR->LDR_MODULO == "**"
						If Len(_aModulo) < 1
							Aadd(_aModulo, "Todos")
						EndIf
					EndIf
				EndIf
				
				
				
				If LDR->LDR_SEGMEN <> "**"
					If LDR->LDR_SEGMEN >= mv_par13 .AND. LDR->LDR_SEGMEN <= mv_par14
						If LDN->(DbSeek(xFilial("LDN")+LDR->LDR_SEGMEN))
							_nPos := 0
							_nPos := aScan(_aSeg, Alltrim(LDN->LDN_DESCRI))
							If _nPos == 0
								Aadd(_aSeg, Alltrim(LDN->LDN_DESCRI))
							EndIf
						Else
							Aadd(_aSeg, "Segmento nao informado")
						EndIf
					EndIf
				Else
					If LDR->LDR_SEGMEN == "**"
						If Len(_aSeg) < 1
							Aadd(_aSeg, "Todos")
						EndIf
					EndIf
				EndIf
				
			Else
				
				If LDR->LDR_VERSAO == "*"
					If Len(_aVersao) < 1
						Aadd(_aVersao, "Todas")
					EndIf
				Else
					If LDO->(DbSeek(xFilial("LDO")+LDR->LDR_VERSAO))
						_nPos := aScan(_aVersao,Substr(LDO->LDO_DESCRI,19,4)) //Antes de gravar o registro no vetor, verifica se este ja existe...
						If _nPos == 0                                         //Caso nao exista...
							Aadd(_aVersao, Substr(LDO->LDO_DESCRI,19,4))       //adiciona o registro ao vetor.
						EndIf                                                 // Esta mesma verificacao eh feita nos proximos vetores...
					Else
						//Aadd(_aVersao, "Versao nao informada")
						_nPos := 0
						_nPos := aScan(_aVersao,"Versao nao informada")
						If _nPos == 0
						   Aadd(_aVersao, "Versao nao informada")
						EndIf
					EndIf
				EndIf
				
				
				
				If LDR->LDR_PAIS == "******"
					If Len(_aPaises) < 1
						Aadd(_aPaises, "Todos")
					EndIf
				Else
					If LDZ->(DbSeek(xFilial("LDZ")+LDR->LDR_PAIS))
						_nPos := 0
						_nPos := aScan(_aPaises, Alltrim(LDZ->LDZ_DESCRI))
						If _nPos == 0
							Aadd(_aPaises, Alltrim(LDZ->LDZ_DESCRI))
						EndIf
					Else
						Aadd(_aPaises, "Pais nao informado")
					EndIf
				EndIf
				
				
				
				If LDR->LDR_MODULO == "**"
					If Len(_aModulo) < 1
						Aadd(_aModulo, "Todos")
					EndIf
				Else
					If LDL->(DbSeek(xFilial("LDL")+LDR->LDR_MODULO))
						_nPos := 0
						_nPos := aScan(_aModulo, Alltrim(LDL->LDL_DESCRI))
						If _nPos == 0
							Aadd(_aModulo, Alltrim(LDL->LDL_DESCRI))
						EndIf
					Else
						Aadd(_aModulo, "Modulo nao informado")
					EndIf
				EndIf
				
				
				
				If LDR->LDR_SEGMEN == "**"
					If Len(_aSeg) < 1
						Aadd(_aSeg, "Todos")
					EndIf
				Else
					If LDN->(DbSeek(xFilial("LDN")+LDR->LDR_SEGMEN))
						_nPos := 0
						_nPos := aScan(_aSeg, Alltrim(LDN->LDN_DESCRI))
						If _nPos == 0
							Aadd(_aSeg, Alltrim(LDN->LDN_DESCRI))
						EndIf
					Else
						Aadd(_aSeg, "Segmento nao informado")
					EndIf
				EndIf
				
			EndIf
			
			LDR->(DbSkip())
			
		EndDo
		
		
		If Len(_aVersao) == 0 .OR. Len(_aModulo) == 0 .OR. Len(_aPaises) == 0 .OR. Len(_aSeg) == 0
			_lBack := .T.
		EndIf
		
		
		If _lBack
			_lBack   := .F.
			_cVersao := " "
			_cModulo := " "
			_cPaises := " "
			_cSeg    := " "
			_aItem   := {}
			_aProp   := {}
			_aVersao := {}
			_aModulo := {}
			_aPaises := {}
			_aSeg    := {}
			
			LDP->(DbSkip())
			Loop
		EndIf
		
		
		If nLin > 50
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 7
		Endif
		
		If _lProx
			@ nLin, 001 PSAY "Classe: "+ _cClasse
			nLin += 2
			_lProx := .F.
		EndIf
		
		@ nLin, 004 PSAY LDP->LDP_CODIGO + "-" + Alltrim(LDP->LDP_DESCRI)
		nLin++
		_cStatus := " "
		Do Case
		   Case LDP->LDP_STATUS == "1"
		        _cStatus := "Incluido"
		   Case LDP->LDP_STATUS == "2"
		        _cStatus := "Em analise"
		   Case LDP->LDP_STATUS == "3"
		        _cStatus := "Analisado"
		   Case LDP->LDP_STATUS == "4"
		        _cStatus := "Homologado"
		   Case LDP->LDP_STATUS == "5"
		        _cStatus := "Descartado"
		End Case
		
		_nPosST := 0
		_nPosST := aScan(_aSTATUS, {|x| x[1] == LDP->LDP_STATUS})
		
		If _nPosST == 0
		   Aadd(_aSTATUS,{LDP->LDP_STATUS,_cStatus,1})
		Else
		   _aSTATUS[_nPosST,3] += 1
		EndIf
	
		
		@ nLin, 004 PSAY "Status: "+AllTrim(_cStatus)
		nLin++
		@ nLin, 004 PSAY "Analista alocado: "+Alltrim(LDP->LDP_MATALO)+"-"+Posicione("SA9",1,xFilial("SA9")+LDP->LDP_MATALO,"A9_NOME") //AllTrim(LDP->LDP_RESPON)
		nLin += 2
		
		@ nLin, 004 PSAY "Item"
		@ nLin, 011 PSAY "Descricao"
		@ nLin, 080 PSAY "Conteudo"
		@ nLin, 095 PSAY "Tipo"
		nLin += 2
		
		For i := 1 to Len(_aItem)
			@ nLin, 004 PSAY _aItem[i,1]
			@ nLin, 011 PSAY _aItem[i,2]
			@ nLin, 080 PSAY _aItem[i,3]
			LDM->(DbSeek(xFilial("LDM")+_aItem[i,4]))
			@ nLin, 095 PSAY Alltrim(LDM->LDM_DESCRI)
			nLin++
		Next i
		
		nLin++
		@ nLin, 004 PSAY "Propriedades"
		nLin += 2
		
		
		For  _nI := 1 to Len(_aVersao)
			_cVersao += Alltrim(_aVersao[_nI])
			If _nI < (Len(_aVersao)-1)
				_cVersao += ", "
			EndIf
			If _nI == (Len(_aVersao)-1)
				_cVersao += " e "
			EndIf
		Next _nI
		@ nLin, 004 PSAY "Versao..: "+_cVersao
		nLin++
		
		
		For  _nX := 1 to Len(_aModulo)
			_cModulo += Alltrim(_aModulo[_nX])
			If _nX < (Len(_aModulo)-1)
				_cModulo += ", "
			EndIf
			If _nX == (Len(_aModulo)-1)
				_cModulo += " e "
			EndIf
		Next _nI
		@ nLin, 004 PSAY "Modulo..:"
		_aLinMod := U_AlinText(_cModulo, 200, .F.)
		For x := 1 to Len(_aLinMod)
			If x == 1
				@ nLin, 014 PSAY _aLinMod[x]
			Else
				@ nLin, 015 PSAY _aLinMod[x]
			EndIf
			nLin++
		Next x
		
		For  _nY := 1 to Len(_aPaises)
			_cPaises += Alltrim(_aPaises[_nY])
			If _nY < (Len(_aPaises)-1)
				_cPaises += ", "
			EndIf
			If _nY == (Len(_aPaises)-1)
				_cPaises += " e "
			EndIf
		Next _nY
		@ nLin, 004 PSAY "Paises..: "+_cPaises
		nLin++
		
		
		For  _nZ := 1 to Len(_aSeg)
			_cSeg += Alltrim(_aSeg[_nZ])
			If _nZ < (Len(_aSeg)-1)
				_cSeg += ", "
			EndIf
			If _nZ == (Len(_aSeg)-1)
				_cSeg += " e "
			EndIf
		Next _nZ
		
		@ nLin, 004 PSAY "Segmento:"
		_aLinSeg := U_AlinTextLin(_cSeg, 200, .F.)
		For y := 1 to Len(_aLinSeg)
			If y == 1
				@ nLin, 014 PSAY _aLinSeg[y]
			Else
				@ nLin, 015 PSAY _aLinSeg[y]
			EndIf
			nLin++
		Next y
		
		
		If mv_par05 == 1
			nLin++
			_aLinDet := U_AlinText(Iif(!Empty(LDP->LDP_CODMEM),Alltrim(MSMM(LDP->LDP_CODMEM)),""), 200, .F.)
			
			@ nLin, 004 PSAY "Detalhes"
			nLin += 2
			
			For _nn := 1 to Len(_aLinDet)
				@ nLin, 004 PSAY _aLinDet[_nn]
				nLin++
				If nLin > 55
					nLin += 5
					Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin := 7
				Endif
			Next _nn
			
			nLin += 3
			_aLinHist := U_AlinText(Iif(!Empty(LDP->LDP_CODHIS),Alltrim(MSMM(LDP->LDP_CODHIS)),""), 200, .F.)
			
			@ nLin, 004 PSAY "Historico"
			nLin += 2
			
			For _nX := 1 to Len(_aLinHist)
			    @ nLin, 004 PSAY _aLinHist[_nX]
				nLin++
				If nLin > 55
					nLin += 5
					Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin := 7
				Endif
			Next _nX
			nLin++
		EndIf
		
		@ nLin, 001 PSAY Replicate("_",220)
		nLin++
		
		
		
		_cVersao := " "
		_cModulo := " "
		_cPaises := " "
		_cSeg    := " "
		
		_aItem   := {}
		_aProp   := {}
		_aVersao := {}
		_aModulo := {}
		_aPaises := {}
		_aSeg    := {}
		
		nLin := nLin + 1


		
		_nPos := aScan(_aEstCat, {|x| x[1] == LDP->LDP_CLASSE})
		If _nPos == 0
		   Aadd(_aEstCat, {LDP->LDP_CLASSE,1})
		Else
		   _aEstCat[_nPos,2] += 1
		EndIf

		_nPos2 := aScan(_aEstAlo, {|x| x[1] == LDP->LDP_MATALO})
		If _nPos2 == 0
		   If LDP->LDP_STATUS == "2"
		      Aadd(_aEstAlo, {LDP->LDP_MATALO,1})
		   EndIf
		Else
		   If LDP->LDP_STATUS == "2"
		      _aEstAlo[_nPos2,2] += 1
		   EndIf
		EndIf
		


		dbSkip() // Avanca o ponteiro do registro no arquivo
		_nCont++
		IncRegua()
		
		If LDT->LDT_CODIGO <> LDP->LDP_CLASSE
			_lProx := .T.
			nLin++
			@ nLin, 005 PSAY "A classe "+_cClasse+" contem "+StrZero(_nCont,3)+" aceleradores."
			nLin += 2
			@ nLin, 001 PSAY Replicate("_",220)
			nLin += 2
			
			_nCont := 0
			
		EndIf
		
		_cClasse := " "
		
	EndDo

	If mv_par16 == 1
	   ImpEstat()
	EndIf
	
Else  

	If !Empty(mv_par01)   // Se o parametro da classe nao estiver vazio...
		LDP->(DbSeek(xFilial("LDP")+mv_par01,.T.)) // ...busca a classe do LDP
	EndIf
	
	If !Empty(mv_par01) .AND. !Empty(mv_par03)   // Se o parametro da classe nao estiver vazio...
		LDP->(DbGoTop())
		LDP->(DbSeek(xFilial("LDP")+mv_par01+mv_par03,.T.)) // ...busca a classe do LDP
	EndIf
	
	_cCodCla := " "
	_nCont   := 0
	_aEstCat := {}
	_aEstAlo := {}
	
	While !LDP->(EOF()) .AND. LDP->LDP_CLASSE >= mv_par01 .AND. LDP->LDP_CLASSE <= mv_par02
		
		If LDP->LDP_CODIGO < mv_par03 .OR. LDP->LDP_CODIGO > mv_par04
			LDP->(DbSkip())
			Loop
		EndIf
		
		If LDP->LDP_STATUS < mv_par17 .OR. LDP->LDP_STATUS > mv_par18
			LDP->(DbSkip())
			Loop
		EndIf
		
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif

		If nLin > 50
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 7
		    @ nLin, 008 PSAY "Codigo            Descricao do acelerador                                              Status                   Analista alocado"
		    nLin += 2
		Endif
		
		If _cCodCla == " "
		   LDT->(DbSeek(xFilial("LDT")+LDP->LDP_CLASSE))
		   _cClasse := LDT->LDT_CODIGO + "-" + Alltrim(LDT->LDT_DESCRI)
		   @ nLin, 001 PSAY _cClasse
		   nLin += 2
		   @ nLin, 008 PSAY "Codigo            Descricao do acelerador                                              Status                   Analista alocado"
                           //999999-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                                        XXXXXXXXXX               TI9999-XXXXXXXXXXXXXX
                           //0011111111112222222222333333333344444444445555555555666666666677777777778888888888999999999900000000001111111111222222222233333333334
		                   //8901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		   nLin += 2
           _cCodCla := LDP->LDP_CLASSE
		EndIf
		
		If _cCodCla <> LDP->LDP_CLASSE
		   nLin += 2
		   @ nLin, 001 PSAY Replicate("_",200)
		   nLin++
		   @ nLin, 008 PSAY "A classe "+_cClasse+" contem "+ StrZero(_nCont,3) + " aceleradores."
		   nLin++
		   @ nLin, 001 PSAY Replicate("_",200)
		   nLin += 2

		   LDT->(DbSeek(xFilial("LDT")+LDP->LDP_CLASSE))
		   _cClasse := LDT->LDT_CODIGO + "-" + Alltrim(LDT->LDT_DESCRI)
		   
		   @ nLin, 001 PSAY _cClasse
		   nLin += 2
		   @ nLin, 008 PSAY "Codigo            Descricao do acelerador                                              Status                   Analista alocado"
		   nLin += 2
		   _nCont := 0
		EndIf       

		_cStatus := " "
		Do Case
		   Case LDP->LDP_STATUS == "1"
		        _cStatus := "Incluido"
		   Case LDP->LDP_STATUS == "2"
		        _cStatus := "Em analise"
		   Case LDP->LDP_STATUS == "3"
		        _cStatus := "Analisado"
		   Case LDP->LDP_STATUS == "4"
		        _cStatus := "Homologado"
		   Case LDP->LDP_STATUS == "5"
		        _cStatus := "Descartado"
		End Case

		_nPosST := 0
		_nPosST := aScan(_aSTATUS, {|x| x[1] == LDP->LDP_STATUS})
		
		If _nPosST == 0
		   Aadd(_aSTATUS,{LDP->LDP_STATUS,_cStatus,1})
		Else
		   _aSTATUS[_nPosST,3] += 1
		EndIf

		@ nLin, 008 PSAY LDP->LDP_CODIGO + "-" + Alltrim(LDP->LDP_DESCRI)
		//@ nLin, 095 PSAY "Status: " + _cStatus
		@ nLin, 095 PSAY _cStatus
		@ nLin, 120 PSAY Alltrim(LDP->LDP_MATALO) + "-" + Posicione("SA9",1,xFilial("SA9")+LDP->LDP_MATALO,"A9_NOME") //Alltrim(LDP->LDP_RESPON)
		nLin++
		
		_cCodCla := LDP->LDP_CLASSE
		
		_nPos := aScan(_aEstCat, {|x| x[1] == LDP->LDP_CLASSE})
		If _nPos == 0
		   Aadd(_aEstCat, {LDP->LDP_CLASSE,1})
		Else
		   _aEstCat[_nPos,2] += 1
		EndIf

		_nPos2 := aScan(_aEstAlo, {|x| x[1] == LDP->LDP_MATALO})
		If _nPos2 == 0
		   If LDP->LDP_STATUS == "2"
		      Aadd(_aEstAlo, {LDP->LDP_MATALO,1})
		   EndIf
		Else
		   If LDP->LDP_STATUS == "2"
		      _aEstAlo[_nPos2,2] += 1
		   EndIf
		EndIf
		
		LDP->(DbSkip())
		IncRegua()
		_nCont++
		
	EndDo

	nLin += 2
	@ nLin, 001 PSAY Replicate("_",200)
	nLin++
	@ nLin, 008 PSAY "A classe "+_cClasse+" contem "+ StrZero(_nCont,3) + " aceleradores."
	nLin++
	@ nLin, 001 PSAY Replicate("_",200)
	_nCont := 0
	
	If mv_par16 == 1
	   ImpEstat()
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpEstat  ³ Autor ³ Fabio Jadao Caires    ³ Data ³ 27.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera relatorio de estatisticas do IMPTIW                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpEstat()

Local titulo      := "Relatorio de Aceleradores"
Local Cabec1      := " "
Local Cabec2      := " "

Local _nTotCat    := 0
Local _nTotAlo    := 0
Local _aPrcCat    := {}
Local _aPrcAlo    := {}

Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 7

@ nLin, 004 PSAY "--------------- Carga por classes -------------------     ---------------------- Carga por analistas ---------------------"
nLin += 2
For  x := 1 to Len(_aEstCat)
     _nTotCat += _aEstCat[x,2]
Next x
For  y := 1 to Len(_aEstAlo)
     _nTotAlo += _aEstAlo[y,2]
Next y

For  i := 1 to Len(_aEstCat)     
     _nCat := (_aEstCat[i,2]/_nTotCat)*100
     Aadd(_aPrcCat, {_aEstCat[i,1],_aEstCat[i,2],_nCat})
Next i    

For  j := 1 to Len(_aEstAlo)     
     _nAlo := (_aEstAlo[j,2]/_nTotAlo)*100
     Aadd(_aPrcAlo, {_aEstAlo[j,1],_aEstAlo[j,2],_nAlo})
Next j    

_nMax := 0
If Len(_aPrcCat) > Len(_aPrcAlo)
     _nMax := Len(_aPrcCat)
Else
     _nMax := Len(_aPrcAlo)
EndIf

@ nLin, 004 PSAY "Classe                                 Qtd   Perc(%)       Analista                                          Qtd   Perc(%)"
               // XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99.999    999          XXXXXXXXXXXXXXXXXXXXXXXXX                      99.999    999
               // 000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112
               // 456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
nLin += 2
For  k := 1 to _nMax
     If k <= Len(_aPrcCat)
        LDT->(DbSeek(xFilial("LDT")+_aPrcCat[k,1]))
        @ nLin, 004 PSAY Alltrim(LDT->LDT_DESCRI)
        @ nLin, 040 PSAY _aPrcCat[k,2] Picture "@E 99,999"
        @ nLin, 050 PSAY _aPrcCat[k,3] Picture "@E 999.99"
     EndIf
     If k <= Len(_aPrcAlo)
        //@ nLin, 063 PSAY Alltrim(_aPrcAlo[k,1])
        @ nLin, 063 PSAY Alltrim(_aPrcAlo[k,1])+"-"+Posicione("SA9",1,xFilial("SA9")+_aPrcAlo[k,1],"A9_NOME")
        @ nLin, 110 PSAY _aPrcAlo[k,2] Picture "@E 99,999"
        @ nLin, 120 PSAY _aPrcAlo[k,3] Picture "@E 999.99"
     EndIf
     nLin++
Next k

nLin += 2
@ nLin, 004 PSAY "Total >>>"
@ nLin, 040 PSAY _nTotCat Picture "@E 99,999"
@ nLin, 090 PSAY _nTotAlo Picture "@E 99,999"

nLin += 2
@ nLin, 004 PSAY "-------------- Status por classes ------------------- " //    --------------------- Status por analistas ---------------------"
nLin += 2

@ nLin, 004 PSAY "Status                                 Qtd   Perc(%)  " //     Status                                            Qtd   Perc(%)"
               // XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99.999    999          XXXXXXXXXXXXXXXXXXXXXXXXX                      99.999    999
               // 000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112
               // 456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

nLin += 2

For i := 1 to Len(_aStatus)
    @ nLin, 004 PSAY Alltrim(_aStatus[i,2])+": "
    @ nLin, 040 PSAY _aStatus[i,3] Picture "@E 99,999"
    @ nLin, 050 PSAY (_aStatus[i,3]/_nTotCat)*100 Picture "@E 999.99"
    nLin++
Next
nLin += 5

@ nLin, 001 PSAY "Relacao de Analistas X Aceleradores"
nLin++
@ nLin, 001 PSAY "==================================="

nLin += 2

LDP->(DbSetOrder(3)) // FILIAL+MATALO+CLASSE+STATUS+CODIGO
LDP->(DbgOtOP())

_cAnalis := " "
_cClasse := " "
_cStatus := " "
_cSt     := " "
While !LDP->(EOF())

	  If nLin > 58
		 Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		 nLin := 7
	  Endif

      If LDP->LDP_CLASSE < mv_par01 .OR. LDP->LDP_CLASSE > mv_par02
         LDP->(DbSkip())
         Loop
      EndIf

      If LDP->LDP_CODIGO < mv_par03 .OR. LDP->LDP_CODIGO > mv_par04
         LDP->(DbSkip())
         Loop
      EndIf
      
	  If LDP->LDP_STATUS < mv_par17 .OR. LDP->LDP_STATUS > mv_par18
		 LDP->(DbSkip())
		 Loop
      EndIf
      
      
      If _cAnalis <> LDP->LDP_MATALO .OR. _cAnalis == " "
         If _cAnalis == " "
            @ nLin, 001 PSAY Alltrim(LDP->LDP_MATALO)+"-"+Posicione("SA9",1,xFilial("SA9")+LDP->LDP_MATALO,"A9_NOME")
            nLin ++
         Else
            nLin ++
            @ nLin, 001 PSAY Replicate("_",200)
            nLin ++
            @ nLin, 001 PSAY  Alltrim(LDP->LDP_MATALO)+"-"+Posicione("SA9",1,xFilial("SA9")+LDP->LDP_MATALO,"A9_NOME")
            nLin ++
         EndIf
      EndIf
      
      If _cClasse <> LDP->LDP_CLASSE .OR. _cClasse == " "
         If _cClasse == " "
            LDT->(DbSeek(xFilial("LDT")+LDP->LDP_CLASSE))
            @ nLin, 003 PSAY Alltrim(LDT->LDT_DESCRI)
            nLin ++
         Else
            nLin ++
            LDT->(DbSeek(xFilial("LDT")+ LDP->LDP_CLASSE))   //_cClasse))
            @ nLin, 003 PSAY Alltrim(LDT->LDT_DESCRI)
            nLin ++
         EndIf
      EndIf

      If _cStatus <> LDP->LDP_STATUS .OR. _cStatus == " " .OR. _cClasse <> LDP->LDP_CLASSE
		 Do Case
		    Case LDP->LDP_STATUS == "1"
		         _cSt := "Incluido"
		    Case LDP->LDP_STATUS == "2"
		         _cSt := "Em analise"
		    Case LDP->LDP_STATUS == "3"
		         _cSt := "Analisado"
		    Case LDP->LDP_STATUS == "4"
		         _cSt := "Homologado"
		    Case LDP->LDP_STATUS == "5"
		         _cSt := "Descartado"
		 End Case
         @ nLin, 005 PSAY _cSt
         nLin ++
      EndIf

      
      @ nLin, 007 PSAY LDP->LDP_CODIGO + "-" + Alltrim(LDP->LDP_DESCRI)
      nLin++

      _cAnalis := LDP->LDP_MATALO      
      _cClasse := LDP->LDP_CLASSE
      _cStatus := LDP->LDP_STATUS
      LDP->(DbSkip())      

EndDo



Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³_AjustaSX1³ Autor ³ Fabio Jadao Caires    ³ Data ³ 19.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria grupo de perguntas se nao existir                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function _AjustaSx1()
_cAlias := Alias()
_aPerg	:= {}                                                       //MV_PAR..
Aadd(_aPerg,{"Da  Classe         ","C",1 ,"G","","","LDT"})    		//    01
Aadd(_aPerg,{"Ate Classe         ","C",1 ,"G","","","LDT"})    		//	  02
Aadd(_aPerg,{"Do  Codigo         ","C",8 ,"G","","",""})       		//	  03
Aadd(_aPerg,{"Ate Codigo         ","C",8 ,"G","","",""})       		//	  04
Aadd(_aPerg,{"Detalhamento       ","C",1 ,"C","Sim","Nao",""}) 		//	  05
Aadd(_aPerg,{"Consid propriedades","C",1 ,"C","Sim","Nao",""}) 		//	  06
Aadd(_aPerg,{"Da  Versao         ","C",1 ,"G","","",""})       		//	  07
Aadd(_aPerg,{"Ate Versao         ","C",1 ,"G","","",""})       		//	  08
Aadd(_aPerg,{"Do  Pais           ","C",6 ,"G","","",""})       		//	  09
Aadd(_aPerg,{"Ate Pais           ","C",6 ,"G","","",""})       		//	  10
Aadd(_aPerg,{"Do  Modulo         ","C",2 ,"G","","",""})       		//	  11
Aadd(_aPerg,{"Ate Modulo         ","C",2 ,"G","","",""})       		//	  12
Aadd(_aPerg,{"Do  Segmento       ","C",2 ,"G","","",""})           	//	  13
Aadd(_aPerg,{"Ate Segmento       ","C",2 ,"G","","",""})           	//	  14
Aadd(_aPerg,{"Analitico/Sintetico","C",1 ,"C","Analitico","Sintetico",""}) 	//	  15
Aadd(_aPerg,{"Exibe estatisticas ","C",1 ,"C","Sim","Nao",""}) 	    //	  16
Aadd(_aPerg,{"Do  Status         ","C",1 ,"G","","",""}) 	        //	  17
Aadd(_aPerg,{"Ate Status         ","C",1 ,"G","","",""}) 	        //	  18


dbSelectArea("SX1")
For _ni := 1 To Len( _aPerg )
	If !dbSeek( cPerg + StrZero( _ni,2),.F.)
		RecLock("SX1",.T.)
		SX1->X1_GRUPO 	:= cPerg
		SX1->X1_ORDEM 	:= StrZero(_ni,2)
		SX1->X1_PERGUNT := _aPerg[_ni,1]
		SX1->X1_VARIAVL := "mv_ch"+IIF(_ni<10,Str(_ni,1),chr(55+_ni))
		SX1->X1_TIPO	:= _aPerg[_ni,2]
		SX1->X1_TAMANHO := _aPerg[_ni,3]
		SX1->X1_GSC	    := _aPerg[_ni,4]
		SX1->X1_DEF01   := _aPerg[_ni,5]
		SX1->X1_DEF02   := _aPerg[_ni,6]
		SX1->X1_F3      := _aPerg[_ni,7]
		MsUnlock()
	EndIf
Next

dbSelectArea(_cAlias)

Return

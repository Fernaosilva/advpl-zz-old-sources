#include "rwmake.ch"  

User Function crwrhfi() 

SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC2")
SetPrvt("CABEC1,NVEZ1,NVEZ2,NCOUNT,NTOTGERAL,AHFI")
SetPrvt("AHFIG,TITULO,CCRWPROD,CCRWDESC,ACAMPOS,ATAM")
SetPrvt("CARQT1,CARQT11,CARQT12,NCRWCOL,NMOT,I")
SetPrvt("CCRWMOT,_nQtdRegua")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWRHFI  ³ Autor ³ Adriano Marion        ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de HFI                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³17/10/11³ Tratamento por filial Chamado 224561            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³27/09/12³ Verificar movimento sem estorno Chamado 253371  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³18/01/13³ Chamado 224561 - Ajuste na montagem dos arrays  ³±±
±±³            ³        ³ de modo que nao duplique mais as ocorrencias nos³±±
±±³            ³        ³ arrays e sim incrementando a segundo coluna com ³±±
±±³            ³        ³ a quantidade de ocorrencias					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais 				                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			             ³
//³ mv_par01             // Data de                              ³
//³ mv_par02             // Data ate                             ³
//³ mv_par03             // Produto de                           ³
//³ mv_par04             // Produto Ate                          ³
//³ mv_par05             // Turno de                             ³
//³ mv_par06             // Turno Ate                            ³
//³ mv_par07             // Linha de                             ³
//³ mv_par08             // Linha Ate                            ³
//³ mv_par09             // Lista so totais    -> Sim - Nao      ³
//³ mv_par10             // Lista so Atuas HFI -> Sim - Nao      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "PA2"
wnrel    := "CRWRHFI"
cDesc    := "Este programa ira imprimir o Relatorio de Ocorrencias HFI."
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    :="CRWPA2"
nLastKey := 0
nomeprog := "CRWRHFI"
m_pag    := 1
nTipo    := 0
Li       := 61
cabec2   := " "
cabec1   := " Etiq. T L Mot.     Obs            Dt.Ent.   Hr. Dt.Saida  Hr.   Destino"
//           1234567890123456789012345678901234567890123456789012345678901234567890
//                    1         2         3         4         5         6
nVez1    := 1
nVez2    := 1
nCount   := 0
nTotGeral := 0
aHfi  := {}
aHfiG := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas			 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("CRWPA2",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT  						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := "Relatorio de Ocorrencias HFI" 
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","",.F.)

If nLastKey == 27
   dbClearFilter()
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   dbClearFilter()
   Return
Endif

nTipo  := IIF(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1

//Felipe - 17/09/11
Processa({||GeraTrab()}, "Aguarde... Verificando Arquivo de HFI..." )
Processa({||Relatorio()},"Aguarde... Imprimindo Relatório..." )
Processa({||TotalProd()},"Aguarde... Imprimindo Total Produto..." )
Processa({||TotalGeral()},"Aguarde... Imprimindo Total Geral..." )

If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH()

If Select("PA2TMP") > 0
	PA2TMP->(dbCloseArea())
EndIf

If Select("TRB") > 0
	TRB->(dbCloseArea())
EndIf

Return() 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ Relatorio³AUTOR: ³ 						³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gera o Relatorio											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Relatorio()

Local _nPosOcor := 0

dbSelectArea("TRB")
dbGoTop()
ProcRegua(_nQtdRegua)

Do While TRB->(!Eof())

	IncProc("Aguarde ... Imprimindo Registros...")

	If TRB->COD < mv_par03 
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif
 	If TRB->COD > mv_par04
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif
	If TRB->TURNO < mv_par05 
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif
	If TRB->TURNO > mv_par06 
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif
	If TRB->LINHA < mv_par07 
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif
	If TRB->LINHA > mv_par08 
      dbSelectArea("TRB")
      DbSkip()
      Loop
	Endif

	If Li > 60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif

	If nVez1 == 1
      cCRWProd := TRB->COD
      nVez1 := 2
      Li := Li + 1
      @Li,001 PSAY "Produto --> "
      @Li,014 PSAY cCRWProd
      DbSelectArea("SB1")
      DbSetOrder(1)
      DbSeek(xFilial("SB1") + cCRWProd)
      @Li,032 PSAY Substr(SB1->B1_DESC,1,50)
      Li := Li + 2
	Endif

	If TRB->COD <> cCRWProd
      TotalProd()
      nVez1 := 1
      Loop
	Endif

	If mv_par09 == 2  //*** Lista etiquetas
      @Li,001 PSAY ALLTRIM(TRB->CODETI)
      @Li,008 PSAY ALLTRIM(TRB->TURNO)
      @Li,010 PSAY ALLTRIM(TRB->LINHA)
      @Li,012 PSAY ALLTRIM(TRB->CODMOT)
      @Li,016 PSAY ALLTRIM(TRB->OBS)
      @Li,036 PSAY TRB->DTENT
      @Li,045 PSAY ALLTRIM(TRB->HRENT)
      @Li,051 PSAY TRB->DTSAI
      @Li,060 PSAY ALLTRIM(TRB->HRSAI)
      @Li,066 PSAY ALLTRIM(TRB->DESSAI)
      If TRB->DESSAI == "1"
         cCRWDesc := "Devolvido para o Estoque"
      ElseIf TRB->DESSAI == "2"
         cCRWDesc := "Retrabalho"
      ElseIf TRB->DESSAI == "3"
         cCRWDesc := "Sucata"
      Else
         cCRWDesc := ""
      Endif
      @Li,068 PSAY cCRWDesc
      Li := Li + 1
	Endif
	
	//Incrementa contador
	nCount := nCount + 1

	//Felipe MRC - 18/01/13 - Carrega array com ocorrencias
    _nPosOcor := 0
    _nPosOcor := aScan(aHfi,{|x| Alltrim(x[1]) == Alltrim(TRB->CODMOT) })
	If _nPosOcor = 0
		AADD(aHfi,{ Alltrim(TRB->CODMOT) , 1 })
	Else
		aHfi[_nPosOcor,2] := aHfi[_nPosOcor,2] + 1
	EndIf

	DbSelectArea("TRB")
	TRB->(dbSkip())

Enddo

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ GeraTrab ³AUTOR: ³ 						³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gera o arquivo de trabalho								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraTrab()

_nQtdRegua := 0
aCampos := {}
aTam    := {}
aTam := TamSX3("PA2_CODETI")
AADD(aCampos,{ "CODETI"     , "C", aTam[1], aTam[2] })
aTam := TamSX3("PA2_OBS")
AADD(aCampos,{ "OBS"     , "C", aTam[1], aTam[2] })
aTam := TamSX3("PA2_CODMOT")
AADD(aCampos,{ "CODMOT"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("PA2_DTENT")
AADD(aCampos,{ "DTENT"  , "D" ,  aTam[1], aTam[2] })
aTam := TamSX3("PA2_HRENT")
AADD(aCampos,{ "HRENT"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("PA2_DTSAI")
AADD(aCampos,{ "DTSAI"  , "D", aTam[1], aTam[2] })
aTam := TamSX3("PA2_HRSAI")
AADD(aCampos,{ "HRSAI"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("PA2_DESSAI")
AADD(aCampos,{ "DESSAI"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_COD")
AADD(aCampos,{ "COD"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_CTURNO")
AADD(aCampos,{ "TURNO"   , "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_CLINHA")
AADD(aCampos,{ "LINHA"   , "C", aTam[1], aTam[2] })                                                   

cArqt1  := CriaTrab(Nil, .f.)
cArqt11 := cArqt1 //+ ".DBF"
cArqt12 := cArqt1 //+ ".CDX"
dbCreate(cArqt1,aCampos)
Use &cArqt1 ALIAS TRB NEW
Index On COD + CODMOT TO &cArqt12

If Select("PA2TMP") > 0
	PA2TMP->(dbCloseArea())
EndIf
_cQry := " SELECT * FROM " + RetSqlName("PA2")
_cQry += " WHERE PA2_FILIAL = '" + xFilial("PA2") + "'"
_cQry += " AND PA2_DTENT >= '" + DTOS(MV_PAR01) + "'"
_cQry += " AND PA2_DTENT <= '" + DTOS(MV_PAR02) + "'"
If MV_PAR10 = 1
	_cQry += " AND PA2_DTSAI = ' ' "
EndIf
_cQry += " AND D_E_L_E_T_ = ' '"
_cQry += " ORDER BY PA2_FILIAL, PA2_CODETI "
_cQry := ChangeQuery(_cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQry),"PA2TMP",.T.,.T.)

dbSelectArea("PA2TMP")
PA2TMP->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
PA2TMP->(dbGoTop())
ProcRegua(_nQtdRegua)
While PA2TMP->(!Eof())

	IncProc("Aguarde ... Verificando Arquivo de HFI")

	dbSelectArea("SD3")
	dbOrderNickName("D3ETIQ")
	If dbSeek(xFilial("SD3") + ALLTRIM(PA2TMP->PA2_CODETI))
	
		//Cristiane - 27/09/12
		WHILE SD3->(!eof()) .and. SD3->D3_FILIAL==PA2TMP->PA2_FILIAL .AND. ALLTRIM(SD3->D3_ETIQ)==ALLTRIM(PA2TMP->PA2_CODETI)
			If SD3->D3_ESTORNO <> "S"
				dbSelectArea("TRB")
				If Reclock("TRB",.t.)
		            TRB->CODETI := PA2TMP->PA2_CODETI
		            TRB->CODMOT := Alltrim(PA2TMP->PA2_CODMOT)
	    	        TRB->OBS    := PA2TMP->PA2_OBS
	        	    TRB->DTENT  := STOD(PA2TMP->PA2_DTENT)
	            	TRB->HRENT  := PA2TMP->PA2_HRENT
		            TRB->DTSAI  := STOD(PA2TMP->PA2_DTSAI)
		            TRB->HRSAI  := PA2TMP->PA2_HRSAI
	    	        TRB->DESSAI := PA2TMP->PA2_DESSAI
		            TRB->COD    := SD3->D3_COD
		            TRB->TURNO  := SD3->D3_CTURNO
	    	        TRB->LINHA  := SD3->D3_CLINHA
	        	    TRB->(MsUnlock())
				Endif
				EXIT
			Endif
			SD3->(DBSKIP())
		END
		
	Endif

	dbSelectArea("PA2TMP")
	PA2TMP->(dbSkip())

End

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ TotalProd³AUTOR: ³ 						³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Totaliza por produto										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function TotalProd()

Local _nPosOcor := 0

@Li,001 PSAY "Total Ocorrencias Produto -> "
@Li,030 PSAY nCount picture "9999"
@Li,035 PSAY "( "
nCRWcol := 37
nTotGeral := nTotGeral + nCount
nCount := 0

For i:=1 to Len(aHfi)

	//Felipe MRC - 18/01/13 - Alimenta array aHfiG
	_nPosOcor := 0
    _nPosOcor := aScan(aHfiG,{|x| Alltrim(x[1]) == aHfi[i,1]  })
	If _nPosOcor = 0
		AADD(aHfiG,{ aHfi[i,1] , aHfi[i,2] })
	Else
		aHfiG[_nPosOcor,2] := aHfiG[_nPosOcor,2] + aHfi[i,2]
	EndIf
	
	//Felipe MRC - 18/01/13 - Quebra de linha
	If ncrwcol > 180
		ncrwcol:=37
		Li++
	Endif

	//Felipe MRC - 18/01/13 - Imprime motivo e a qtde ocorrencias	
	@Li,ncrwcol PSAY Alltrim(aHfi[i,1])
	ncrwcol := ncrwcol + 3
	@Li,ncrwcol PSAY "->"
	ncrwcol := ncrwcol + 3
	@Li,ncrwcol PSAY Alltrim(Str(aHfi[i,2])) picture "9999"
	If Len(aHfi) = i
		ncrwcol := ncrwcol + 4
		@Li,ncrwcol PSAY ")"
	Else
		ncrwcol := ncrwcol + 5
	EndIf

Next

//Incremente linha
Li := Li + 1

//Zera array aHfi
aHfi := {}

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³TotalGeral³AUTOR: ³ 						³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Totaliza 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function TotalGeral()

Li := Li + 1
@Li,001 PSAY "Total Ocorrencias Geral   -> "
@Li,030 PSAY nTotGeral picture "999999"
@Li,038 PSAY "( "
nCRWcol := 40

//Ordena o array aHfiG por ocorrencia
aSort(aHfiG,,,{|x,y| x[1] < y[1]}) 

For i:=1 to Len(aHfiG)

	//Quebra de linha por coluna
	If ncrwcol > 180
		ncrwcol:=40
		Li++
	Endif
	
	//Quebra de Linha
	If Li > 60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		ncrwcol:=40
	Endif

	//Felipe MRC - 18/01/13 - Imprime motivo e a qtde ocorrencias totais
	@Li,ncrwcol PSAY Alltrim(aHfiG[i,1])	
	ncrwcol := ncrwcol + 5
	@Li,ncrwcol PSAY "->"
	ncrwcol := ncrwcol + 3
	@Li,ncrwcol PSAY Alltrim(Str(aHfiG[i,2])) picture "9999"
	If Len(aHfiG) = i
		ncrwcol := ncrwcol + 4
		@Li,ncrwcol PSAY ")"
	Else
		ncrwcol := ncrwcol + 5
	EndIf

Next

//Fecha o arquivo de trabalho
dbCloseArea("TRB")

Return()
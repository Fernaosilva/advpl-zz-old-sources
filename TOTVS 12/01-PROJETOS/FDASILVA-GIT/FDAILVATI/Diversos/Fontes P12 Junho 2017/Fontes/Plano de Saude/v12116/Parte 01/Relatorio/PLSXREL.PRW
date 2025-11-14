#INCLUDE "plsxrel.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsRelCab ³ Autor ³ Eduardo Motta           ³ Data ³ 27.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emite relatorio do tipo cabecalho de acordo com o dicionario ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsRelCab(nLin,bBlock,cAlias)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nLin   - Linha Inicial a Imprimir                             ³±±
±±³          ³bBlock - Cod Block contendo funcao a chamar a cada linha      ³±±
±±³          ³         impressa.                                            ³±±
±±³          ³cAlias - Alias a imprimir                                     ³±±
±±³          ³cCabec    - Primeira linha do cabecalho (OPCIONAL)            ³±±
±±³          ³aCampos   - Array com os campos a listar                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marco Paulo   ³27/01/02³      ³Imprimindo titulo de um campo e conteudo  ³±±
±±³              ³        ³      ³de outro.                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsRelCab(nLin,bBlock,cAlias,cCabec,aCampos)
Local nCont  := 0
Local cCampo := "" 
Local cTitcamp := "" 
Local cPict
Local aArea  := sGetArea()
Local nLinAnt := nLin
Local nVez    := 0
Local nLinBak
Local aCpos := {}
Local nI
Local nTamanho
Local lCombo := .f.
Local cDesCombo
Local nPos

sGetArea(aArea,"SX3")

RegToMemory(cAlias)

If aCampos == Nil .or. Len(aCampos) == 0
   dbSelectArea("SX3")
   dbSetOrder(1)
   dbSeek(cAlias)
   While !Eof() .And. (X3_ARQUIVO == cAlias) 
      IF SX3->X3_TIPO == "M" .or. !X3USO(SX3->X3_USADO) .or. !(cNivel >= SX3->X3_NIVEL)
         DbSkip()
         Loop
      EndIf   
      aadd(aCpos,X3_CAMPO)
      DbSkip()
   EndDo
Else
   dbSelectArea("SX3")
   dbSetOrder(2)
   For nI := 1 to Len(aCampos)
      If !aCampos[nI,1]
         Loop
      EndIf   
      dbSeek(PadR(aCampos[nI,2],10))
      IF SX3->(Eof()) .or. SX3->X3_TIPO == "M" .or. !X3USO(SX3->X3_USADO) .or. !(cNivel >= SX3->X3_NIVEL)
         Loop
      EndIf   
      aadd(aCpos,PadR(aCampos[nI,2],10))
   Next       						 
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
For nI := 1 To Len(aCpos)
	dbSeek(aCpos[nI])
    cCampo   := "M->"+AllTrim(SX3->X3_CAMPO)
    cTitcamp := AllTrim(x3titulo())
    cPict    := AllTrim(SX3->X3_PICTURE)
    nTamanho := SX3->X3_TAMANHO
    If aCampos # Nil .and. Len(aCampos)>0
       nPos := aScan(aCampos, {|x| AllTrim(x[2]) == AllTrim(aCpos[nI]) })
       If aCampos[nPos,6] # NIL
          nTamanho := aCampos[nPos,6]
       EndIf   
       cCampo := aCampos[nPos,5]
       cTitcamp:= aCampos[nPos,4]
    EndIf   
    If Empty(cPict)
       cPict := NIL
    EndIf
    If nCont == 2 .or. nTamanho >= 40
       nLin++
       nCont := 0
       If bBlock # NIL
          nLinBak := nLin
          Eval(bBlock,nLin)
          If nLin < nLinBak
             nVez := 0
          EndIf
       EndIf	      
    EndIf
    If nVez == 0
       If cCabec # NIL
          @ ++nLin,00 pSay cCabec
          nLin++
       EndIf
       nVez++
    EndIf
    lCombo := .f.
    If !Empty(SX3->X3_CBOX)
       cDesCombo := X3Combo(SX3->X3_CAMPO,&cCampo)
       lCombo := .t.
    ElseIf ValType(&cCampo) == "C" .and. Len(&cCampo) > nTamanho
       &cCampo := SubStr(&cCampo,01,nTamanho)
    EndIf
//linha com problema @ nLin, 00+(nCont*60) pSay SX3->X3_TITULO
    @ nLin, 00+(nCont*60) pSay cTitcamp
    If lCombo
       @ nLin, 15+(nCont*60) pSay cDesCombo
    Else
       @ nLin, 15+(nCont*60) pSay &cCampo    Picture cPict
    EndIf   
    nCont++
    If nTamanho >= 40
       nCont := 2
    EndIf
Next

sRestArea(aArea)
Return (nLinAnt#nLin)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsRelIte ³ Autor ³ Eduardo Motta           ³ Data ³ 27.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emite relatorio do tipo item de acordo com o dicionario      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsRelIte(nLin,bBlock,cAlias,cKey,cWhile,cCondicao)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nLin      - Linha Inicial a Imprimir                          ³±±
±±³          ³bBlock    - Cod Block contendo funcao a chamar a cada linha   ³±±
±±³          ³            impressa.                                         ³±±
±±³          ³cAlias    - Alias a imprimir                                  ³±±
±±³          ³cKey      - Chave a pesquisar                                 ³±±
±±³          ³cWhile    - Condicao do While                                 ³±±
±±³          ³cCondicao - Condicao de impressao da linha                    ³±±
±±³          ³cCabec    - Primeira linha do cabecalho (OPCIONAL)            ³±±
±±³          ³aCampos   - Array com os campos a listar                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsRelIte(nLine,bBlock,cAlias,cKey,cWhile,cCondicao,cCabec,aCampos,nOrdem)
Local cCampo  := ""
Local cPict
Local aHeader := {}
Local aCols   := {}
Local nCol    := 0
Local nVez    := 0
Local nI      := 0
Local nTamanho := 0
Local nLinBak  := 0
Local cTitulo
Local nLinAnt := nLine
Local cExpressao
Local aArea

Private INCLUI  := .F.
Private nLin    := nLine
Private uContro := NIL

aArea := sGetArea(,"SX3")

If aCampos == NIL .or. Len(aCampos)==0
   dbSelectArea("SX3")
   dbSetOrder(1)
   dbSeek(cAlias)
   While !Eof() .And. (X3_ARQUIVO == cAlias) 
      IF SX3->X3_TIPO # "M" .and. X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
        nTamanho := SX3->X3_TAMANHO
	     cTitulo  := AllTrim(x3titulo())
	     cPict    := AllTrim(SX3->X3_PICTURE)
	     If Len(cTitulo) > nTamanho
	        nTamanho := Len(cTitulo)
 	     EndIf
	     If SX3->X3_TIPO == "N"
   	     If !Empty(cPict)
	           nTamanho := Len(Transform(0,cPict))
    	     EndIf
	        cTitulo := PadL(cTitulo,nTamanho)
	     EndIf
	     If SX3->X3_TIPO == "D"
	        cTitulo := PadC(cTitulo,nTamanho)
	     EndIf
	     cExpressao := NIL
	     aadd(aHeader,{cTitulo,SX3->X3_CAMPO,SX3->X3_TIPO,nTamanho,SX3->X3_DECIMAL,cPict,NIL})
      EndIf   
      SX3->(dbSkip())
   Enddo
Else
   dbSelectArea("SX3")                 
   
   dbSetOrder(2)
   For nI := 1 to Len(aCampos)
      If !aCampos[nI,1]
         Loop
      EndIf   
      cCampo   := aCampos[nI,2]
      If !dbSeek(cCampo)
         Loop
      EndIf   
      nTamanho := SX3->X3_TAMANHO
      If aCampos[nI,6] # NIL
         nTamanho := aCampos[nI,6]
      EndIf   
      cTitulo  := AllTrim(x3titulo())
      cPict    := AllTrim(SX3->X3_PICTURE)
      If Len(cTitulo) > nTamanho
        nTamanho := Len(cTitulo)
      EndIf
      If SX3->X3_TIPO == "N"
         If !Empty(cPict)
	        nTamanho := Len(Transform(0,cPict))
    	 EndIf
	     cTitulo := PadL(cTitulo,nTamanho)
      EndIf
      If SX3->X3_TIPO == "D"
         cTitulo := PadC(cTitulo,nTamanho)
      EndIf
      cExpressao := aCampos[nI,5]
      aadd(aHeader,{cTitulo,SX3->X3_CAMPO,SX3->X3_TIPO,nTamanho,SX3->X3_DECIMAL,cPict,cExpressao})
   Next
EndIf   


nLinBak := nLin
DbSelectArea(cAlias)
If cKey # NIL
   DbSetOrder(nOrdem)
   DbSeek(cKey,.t.)  // faz a pesquisa como SOFTSEEK
EndIf   
While !Eof() .and. &cWhile
   RegToMemory(cAlias)
   If nLin < nLinBak   // houve troca de pagina
      nVez := 0
      @ nLin++,00 pSay STR0001 //"(Continuacao da pagina anterior)"
   EndIf
   nLinBak := nLin
   If nVez == 0
      If cCabec # NIL
         @ nLin++,00 pSay cCabec
      EndIf
      nCol := 0
      nTotTam := 0
      For nI := 1 To Len(aHeader)
         @ nLin,nCol pSay aHeader[nI,1]
         nCol+=aHeader[nI,4]+1
      Next
      nLin++
      If FindFunction("__PrtThinLine")   // no AP6 funcionara assim. (EDUARDO MOTTA)
         @ nLin++,00 PSAY __PrtThinLine()  
      Else   
         @ nLin++,00 pSay Replicate("-",nCol-1)
      EndIf   
      nVez++
   EndIf

   If &(cCondicao)(.F.,,,,)  // Chama a funcao de checagem de condicao, passando .F. informando que ainda nao acabou o relatorio. (DEIXAR COM AS VIRGULAS)
      nCol := 0
      For nI := 1 To Len(aHeader)
         cCampo := "M->"+aHeader[nI,2]
         cPict  := aHeader[nI,6]
         nTamanho := aHeader[nI,4]
   	     If Empty(cPict)
	        cPict := NIL
	     EndIf
         If ValType(&cCampo) == "C" .and. Len(&cCampo) > nTamanho
            &cCampo := SubStr(&cCampo,01,nTamanho)
         EndIf
         If aHeader[nI,7] == NIL .or. aHeader[nI,3] == "N"
            @ nLin,nCol pSay &cCampo   Picture cPict
         Else
            @ nLin,nCol pSay &(aHeader[nI,7])
         EndIf   
         nCol+=aHeader[nI,4]+1
      Next
      If bBlock # NIL
         Eval(bBlock,nLin)
      EndIf	      
      nLin++
   EndIf
   If cKey == NIL
      Exit
   EndIf   
   DbSkip()
EndDo
&(cCondicao)(.T.,,,,)  // Chama a funcao de checagem de condicao, passando .T. informando que o relatorio foi finalizado.
sRestArea(aArea)
Return (nLinAnt#nLin)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsBR1Save³ Autor ³ Eduardo Motta	  	    ³ Data ³ 28/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Salva configuracoes do tipo de relatorio      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ PlsBR1Save(aListCab,aListIte)                  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsBR1Save(aListCab,aListIte,cCodBR1,cTitCad)
Local nI
Local nJ
Local aCampos  := {}
Local lNew     := Empty(cCodBR1)
Local nTotProc := 0
Private cCadastro := cTitCad
Private INCLUI := .T.
Private lRefresh := .T.
Private aRotina  := { { STR0002 ,'AxPesqui' , 0 ,K_Pesquisar  },; //"Pesquisar"
                       { STR0003,'PLAXCDMV' , 0 ,K_Visualizar },; //"Visualizar"
       			       { STR0004   ,'PLAXCDMV' , 0 ,K_Incluir    },; //"Incluir"
				       { STR0005   ,'PLAXCDMV' , 0 ,K_Alterar    },; //"Alterar"
                       { STR0006   ,'PLAXCDMV' , 0 ,K_Excluir    } } //"Excluir"
If PLAXCDMV("BR1",BR1->(Recno()),If(lNew,3,4)) # 1   // se opcao nao foi confirmada
   Return .F.
EndIf


cCodBR1 := BR1->BR1_CODIGO

// calcula total de registros a ser processado
nTotProc := Len(aListCab)+Len(aListIte)
BR2->(DbSetOrder(1))
BR2->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR2->(Eof()) .and. BR2->BR2_FILIAL == xFilial("BR2") .and. BR2->BR2_PROGRA == BR1->BR1_PROGRA .and. BR2->BR2_CODIGO == BR1->BR1_CODIGO
   nTotProc++
   BR2->(DbSkip())
EndDo
BR3->(DbSetOrder(1))
BR3->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR3->(Eof()) .and. BR3->BR3_FILIAL == xFilial("BR3") .and. BR3->BR3_PROGRA == BR1->BR1_PROGRA .and. BR3->BR3_CODIGO == BR1->BR1_CODIGO
   nTotProc++
   BR3->(DbSkip())
EndDo

ProcRegua(nTotProc)

BR2->(DbSetOrder(1))
BR2->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR2->(Eof()) .and. BR2->BR2_FILIAL == xFilial("BR2") .and. BR2->BR2_PROGRA == BR1->BR1_PROGRA .and. BR2->BR2_CODIGO == BR1->BR1_CODIGO
   IncProc(STR0007) //"Salvando..."
   BR2->(RecLock("BR2"))
   BR2->(DbDelete())
   BR2->(MsUnlock())
   BR2->(DbSkip())
EndDo
BR3->(DbSetOrder(1))
BR3->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR3->(Eof()) .and. BR3->BR3_FILIAL == xFilial("BR3") .and. BR3->BR3_PROGRA == BR1->BR1_PROGRA .and. BR3->BR3_CODIGO == BR1->BR1_CODIGO
   IncProc(STR0007) //"Salvando..."
   BR3->(RecLock("BR3"))
   BR3->(DbDelete())
   BR3->(MsUnlock())
   BR3->(DbSkip())
EndDo

For nI := 1 to Len(aListCab)
   IncProc(STR0007) //"Salvando..."
   BR2->(RecLock("BR2",.T.))
   BR2->BR2_FILIAL := xFilial("BR2")
   BR2->BR2_PROGRA := BR1->BR1_PROGRA
   BR2->BR2_CODIGO := BR1->BR1_CODIGO
   BR2->BR2_ALIAS  := aListCab[nI,3]
   BR2->BR2_TIPO   := "1"  // Cabecalho
   BR2->BR2_ATIVO  := If(aListCab[nI,1],"1","0")   // 0=Nao  1=Sim
   BR2->BR2_CHAVE  := aListCab[nI,4]
   BR2->BR2_WHILE  := aListCab[nI,5]
   BR2->BR2_CONDIC := aListCab[nI,6]
   BR2->BR2_INDICE := aListCab[nI,8]
   BR2->(MsUnlock())
   aCampos := aClone(aListCab[nI,7])
   For nJ := 1 to Len(aCampos)
      BR3->(RecLock("BR3",.T.))
      BR3->BR3_FILIAL := xFilial("BR3")
      BR3->BR3_PROGRA := BR1->BR1_PROGRA
      BR3->BR3_CODIGO := BR1->BR1_CODIGO
      BR3->BR3_ALIAS  := BR2->BR2_ALIAS
      BR3->BR3_CAMPO  := aCampos[nJ,2]
      BR3->BR3_ATIVO  := If(aCampos[nJ,1],"1","0")
      BR3->BR3_ORDEM  := aCampos[nJ,3]
      BR3->BR3_EXPRES := aCampos[nJ,5]
      BR3->BR3_TAMANH := aCampos[nJ,6]
      BR3->(MsUnlock())
   Next
Next
For nI := 1 to Len(aListIte)
   IncProc(STR0007) //"Salvando..."
   BR2->(RecLock("BR2",.T.))
   BR2->BR2_FILIAL := xFilial("BR2")
   BR2->BR2_PROGRA := BR1->BR1_PROGRA
   BR2->BR2_CODIGO := BR1->BR1_CODIGO
   BR2->BR2_ALIAS  := aListIte[nI,3]
   BR2->BR2_TIPO   := "2"  // Itens
   BR2->BR2_ATIVO  := If(aListIte[nI,1],"1","0")   // 0=Nao  1=Sim
   BR2->BR2_CHAVE  := aListIte[nI,4]
   BR2->BR2_WHILE  := aListIte[nI,5]
   BR2->BR2_CONDIC := aListIte[nI,6]
   BR2->BR2_INDICE := aListIte[nI,8]
   BR2->(MsUnlock())
   aCampos := aClone(aListIte[nI,7])
   For nJ := 1 to Len(aCampos)
      BR3->(RecLock("BR3",.T.))
      BR3->BR3_FILIAL := xFilial("BR3")
      BR3->BR3_PROGRA := BR1->BR1_PROGRA
      BR3->BR3_CODIGO := BR1->BR1_CODIGO
      BR3->BR3_ALIAS  := BR2->BR2_ALIAS
      BR3->BR3_CAMPO  := aCampos[nJ,2]
      BR3->BR3_ATIVO  := If(aCampos[nJ,1],"1","0")
      BR3->BR3_ORDEM  := aCampos[nJ,3]
      BR3->BR3_EXPRES := aCampos[nJ,5]
      BR3->BR3_TAMANH := aCampos[nJ,6]
      BR3->(MsUnlock())
   Next
Next
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsBR1Load³ Autor ³ Eduardo Motta	   	  ³ Data ³ 28/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Abre configuracoes do tipo de relatorio         			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ PlsBR1Load(aListCab,aListIte,oListCab,oListIte,bLineCab,bLineIte,cCodBR1,cFunDef) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsBR1Load(aListCab,aListIte,oListCab,oListIte,bLineCab,bLineIte,cCodBR1,cProgBR1,cFunDef)
Local cCodigo
Local nI,nJ
Local nPos
Local nPos2
Local aCampos := {}
Local aArea   := sGetArea(,"SX3")
Local nTotProc := 0

&(cFunDef)(aListCab,aListIte)  // Gera valores DEFAULT

BR1->(DbSeek(xFilial()+cProgBR1+cCodBR1))

// desmarca todos os campos para depois gerar os valores gravados
For nI := 1 to Len(aListCab)
   aListCab[nI,1] := .F.
Next
For nI := 1 to Len(aListIte)
   aListIte[nI,1] := .F.
Next
For nI := 1 to Len(aListCab)
   aCampos := PlsRelDic(aListCab[nI,3])
   For nJ := 1 to Len(aCampos)
      aCampos[nJ,1] := .F.
   Next
   aListCab[nI,7] := aClone(aCampos)
Next   
For nI := 1 to Len(aListIte)
   If Empty(aListIte[nI,3])
      Loop
   EndIf   
   aCampos := PlsRelDic(aListIte[nI,3])
   For nJ := 1 to Len(aCampos)
      aCampos[nJ,1] := .F.
   Next
   aListIte[nI,7] := aClone(aCampos)
Next   

BR2->(DbSetOrder(1))
BR2->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR2->(Eof()) .and. BR2->BR2_FILIAL == xFilial("BR2") .and. BR2->BR2_PROGRA == BR1->BR1_PROGRA .and. BR2->BR2_CODIGO == BR1->BR1_CODIGO
   nTotProc++
   BR2->(DbSkip())
EndDo

ProcRegua(nTotProc)

SX3->(DbSetOrder(2))
BR3->(DbSetOrder(1))
BR2->(DbSetOrder(1))
BR2->(DbSeek(xFilial()+BR1->BR1_PROGRA+BR1->BR1_CODIGO))
While !BR2->(Eof()) .and. BR2->BR2_FILIAL == xFilial("BR2") .and. BR2->BR2_PROGRA == BR1->BR1_PROGRA .and. BR2->BR2_CODIGO == BR1->BR1_CODIGO
   IncProc(STR0008) //"Carregando..."
   If BR2->BR2_TIPO == "1" // se for CABECALHO
      nPos := AScan(aListCab,{|x|x[3]==BR2->BR2_ALIAS})
      If nPos # 0
         aListCab[nPos,1] := (BR2->BR2_ATIVO=="1")   // 1=.T. 0=.F.
         aListCab[nPos,4] := AllTrim(BR2->BR2_CHAVE)
         aListCab[nPos,5] := AllTrim(BR2->BR2_WHILE)
         aListCab[nPos,6] := AllTrim(BR2->BR2_CONDIC)
         aListCab[nPos,8] := BR2->BR2_INDICE
         aCampos := aListCab[nPos,7]
         BR3->(DbSeek(xFilial()+BR2->BR2_PROGRA+BR2->BR2_CODIGO+BR2->BR2_ALIAS))
         While !BR3->(Eof()) .and. BR3->BR3_FILIAL == xFilial("BR3") .and. BR3->BR3_PROGRA == BR2->BR2_PROGRA .and. BR3->BR3_CODIGO == BR2->BR2_CODIGO .and. BR3->BR3_ALIAS == BR2->BR2_ALIAS
            SX3->(DbSeek(BR3->BR3_CAMPO))
            nPos2 := AScan(aCampos,{|x|AllTrim(x[2])==AllTrim(BR3->BR3_CAMPO)})
            If nPos2 > 0
               aCampos[nPos2] := {(BR3->BR3_ATIVO=="1"),BR3->BR3_CAMPO,BR3->BR3_ORDEM,x3titulo(),BR3->BR3_EXPRES,BR3->BR3_TAMANH}
            EndIf   
            BR3->(DbSkip())
         EndDo
         aCampos := aSort(aCampos,,,{|x,y|x[3]<y[3]})
         aListCab[nPos,7] := aClone(aCampos)
      EndIf
   Else
      nPos := AScan(aListIte,{|x|x[3]==BR2->BR2_ALIAS})
      If nPos # 0
         aListIte[nPos,1] := (BR2->BR2_ATIVO=="1")   // 1=.T. 0=.F.
         aListIte[nPos,4] := AllTrim(BR2->BR2_CHAVE)
         aListIte[nPos,5] := AllTrim(BR2->BR2_WHILE)
         aListIte[nPos,6] := AllTrim(BR2->BR2_CONDIC)
         aListIte[nPos,8] := BR2->BR2_INDICE
         aCampos := aListIte[nPos,7]
         BR3->(DbSeek(xFilial()+BR2->BR2_PROGRA+BR2->BR2_CODIGO+BR2->BR2_ALIAS))
         While !BR3->(Eof()) .and. BR3->BR3_FILIAL == xFilial("BR3") .and. BR3->BR3_PROGRA == BR2->BR2_PROGRA .and. BR3->BR3_CODIGO == BR2->BR2_CODIGO .and. BR3->BR3_ALIAS == BR2->BR2_ALIAS
            SX3->(DbSeek(BR3->BR3_CAMPO))
            nPos2 := AScan(aCampos,{|x|AllTrim(x[2])==AllTrim(BR3->BR3_CAMPO)})
            If nPos2 > 0
               aCampos[nPos2] := {(BR3->BR3_ATIVO=="1"),BR3->BR3_CAMPO,BR3->BR3_ORDEM,SX3->(X3Titulo()),BR3->BR3_EXPRES,BR3->BR3_TAMANH}
            EndIf   
            BR3->(DbSkip())
         EndDo
         aCampos := aSort(aCampos,,,{|x,y|x[3]<y[3]})
         aListIte[nPos,7] := aClone(aCampos)
      EndIf
   EndIf
   BR2->(DbSkip())
EndDo

If oListCab # NIL
   oListCab:SetArray(aListCab)
   oListCab:bLine := bLineCab
   oListCab:bLDblClick := {||aListCab[oListCab:nAt,1]:=!aListCab[oListCab:nAt,1],oListCab:SetArray(aListCab),oListCab:bLine := bLineCab,oListCab:Refresh()}
   oListCab:Refresh()
EndIf
If oListIte # NIL   
   oListIte:SetArray(aListIte)
   oListIte:bLine := bLineIte
   oListIte:bLDblClick := {||aListIte[oListIte:nAt,1]:=!aListIte[oListIte:nAt,1],oListIte:SetArray(aListIte),oListIte:bLine := bLineIte,oListIte:Refresh()}
   oListIte:Refresh()
EndIf   
sRestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsRelDic ³ Autor ³ Eduardo Motta	  	    ³ Data ³ 28/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta arrays dos campos conforme dicionario				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ PlsRelDic(cAlias)      									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsRelDic(cAlias)
Local aArea  := sGetArea()
Local aLinha := {}

sGetArea(aArea,"SX3")

DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek(cAlias))
While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == cAlias
   If SX3->X3_TIPO != "M" .And. cNivel >= SX3->X3_NIVEL
      AADD(aLinha,{X3USO(SX3->X3_USADO),SX3->X3_CAMPO,SX3->X3_ORDEM,SX3->(X3Titulo()),PadR("M->"+AllTrim(SX3->X3_CAMPO),120),SX3->X3_TAMANHO})
   EndIf
   SX3->(DbSkip())
EndDo
sRestArea(aArea)
Return aLinha

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsIndSIX ³ Autor ³ Eduardo Motta	  	     ³ Data ³ 06/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com os indices do alias de acordo com SINDEX ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ PlsIndSIX(cAlias)      									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsIndSIX(cAlias)
Local aRet := {}
Local aArea := sGetArea()

sGetArea(aArea,"SIX")

SIX->(DbSetOrder(1))
SIX->(DbSeek(cAlias))
While !SIX->(Eof()) .and. SIX->INDICE == cAlias
   aadd(aRet,SIX->ORDEM+"="+SIX->(SixDescricao()))
   SIX->(DbSkip())
EndDo

sRestArea(aArea)

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsCfgCamp³ Autor ³ Eduardo Motta         ³ Data ³ 29/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de configuracao dos campos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ CfgCampo(oListCab,oListIte,nOption,aListCab,aListIte)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 										             		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCfgCamp(oListCab,oListIte,nOption,aListCab,aListIte)
Local aCampos
Local cDesArq
Local oDlg
Local oCampos
Local bLine := { || {If(aCampos[oCampos:nAt,1],oOk,oNo),aCampos[oCampos:nAt,4],aCampos[oCampos:nAt,3]} }
Local oConteudo
Local cConteudo := Space(120)
Local oOrdem
Local cOrdem    := Space(02)
Local oKey
Local cKey      := Space(120)
Local oWhile
Local cWhile    := Space(120)
Local oCond
Local cCond     := Space(120)
Local oTamanho
Local nTamanho  := 0
Local lOk       := .F.
Local oIndice
Local cIndice   := "1"
Local aIndice := {}
Local nI      := 0

If nOption == 1
   aCampos := aClone(aListCab[oListCab:nAt,7])
   cDesArq := aListCab[oListCab:nAt,2]
   aIndice := PlsIndSIX(aListCab[oListCab:nAt,3])
   cIndice := aListCab[oListCab:nAt,8]
Else
   aCampos := aClone(aListIte[oListIte:nAt,7])
   cDesArq := aListIte[oListIte:nAt,2]
   cKey    := PadR(aListIte[oListIte:nAt,4],120)
   cWhile  := PadR(aListIte[oListIte:nAt,5],120)
   cCond   := PadR(aListIte[oListIte:nAt,6],120)
   aIndice := PlsIndSIX(aListIte[oListIte:nAt,3])
   cIndice := aListIte[oListIte:nAt,8]
EndIf

DEFINE MSDIALOG oDlg TITLE STR0009 FROM 008,010 TO 032,80 //"Configuracao"
oDlg:lEscClose := .F.

   @ 015,000 LISTBOX oCampos  FIELDS HEADERS "",STR0010,STR0011 FIELDSIZES 10, 100,2  SIZE 120,165 OF oDlg PIXEL //"Campo"###"Ordem"
   oCampos:bChange := {||AtuTel(oCampos,oConteudo,@cConteudo,oOrdem,@cOrdem,oTamanho,@nTamanho,nOption,aCampos)}
   oCampos:SetArray(aCampos)
   oCampos:bLine := bLine
   oCampos:bLDblClick := {||aCampos[oCampos:nAt,1]:=!aCampos[oCampos:nAt,1],oCampos:SetArray(aCampos),oCampos:bLine := bLine,oCampos:Refresh()}

   @ 002,002 Say STR0012+cDesArq PIXEL Of oDlg //"Arquivo : "

   @ 010,125 To 048,270 PIXEL
   @ 015,130 Say STR0013 PIXEL Of oDlg //"Conteudo "
   @ 015,160 MsGet oConteudo Var cConteudo Valid (aCampos[oCampos:nAt,5]:=cConteudo,.t.)  Size 100,08 PIXEL Of oDlg
   @ 030,130 Say STR0014 PIXEL Of oDlg //"Ordem    "
   @ 030,160 MsGet oOrdem    Var cOrdem Picture "@!" Valid (aCampos[oCampos:nAt,3]:=cOrdem,OrdCampo(aCampos,oCampos),.t.) Size 020,08 PIXEL Of oDlg
   @ 030,215 Say STR0015 PIXEL Of oDlg Size 45,08 //"Tamanho  "
   @ 030,240 MsGet oTamanho  Var nTamanho Picture "99" Valid (aCampos[oCampos:nAt,6]:=nTamanho,.t.) Size 020,08 PIXEL Of oDlg

   @ 050,125 To 160,270 PIXEL
   @ 053,130 Say STR0016            PIXEL Of oDlg //"Indice"
   @ 063,130 COMBOBOX oIndice   Var cIndice  Items aIndice Size 130,08 PIXEL Of oDlg
   @ 078,130 Say STR0017 PIXEL Of oDlg //"Chave a Pesquisar"
   @ 088,130 MsGet oKey      Var cKey  Size 130,08 PIXEL Of oDlg
   @ 103,130 Say STR0018 PIXEL Of oDlg //"Condicao da Linha"
   @ 113,130 MsGet oCond  Var cCond  Size 130,08 PIXEL Of oDlg
   If nOption == 2
      @ 128,130 Say STR0019 PIXEL Of oDlg  //"Condicao While"
      @ 138,130 MsGet oWhile    Var cWhile  Size 130,08 PIXEL Of oDlg
   EndIf
   DEFINE SBUTTON FROM 163,160 TYPE 01 ACTION (lOk:=.T.,oDlg:End()) ENABLE OF oDlg // OK
   DEFINE SBUTTON FROM 163,200 TYPE 02 ACTION (lOk:=.F.,oDlg:End()) ENABLE OF oDlg // Cancelar

ACTIVATE DIALOG oDlg ON INIT Eval(oCampos:bChange)  CENTERED

If lOk
   aCampos := aSort(aCampos,,,{|x,y|x[3]<y[3]})
   If nOption == 1
      aListCab[oListCab:nAt,7] := aClone(aCampos)
      aListCab[oListCab:nAt,4] := cKey
      aListCab[oListCab:nAt,5] := cWhile
      aListCab[oListCab:nAt,6] := cCond
      aListCab[oListCab:nAt,8] := cIndice
   Else
      aListIte[oListIte:nAt,7] := aClone(aCampos)
      aListIte[oListIte:nAt,4] := cKey
      aListIte[oListIte:nAt,5] := cWhile
      aListIte[oListIte:nAt,6] := cCond
      aListIte[oListIte:nAt,8] := cIndice
   EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³OrdCampo  ³ Autor ³ Eduardo Motta	   	  ³ Data ³ 31/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ordena array dos campos no listbox pela ordem              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ OrdCampo(aCampos,oCampos)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ PlsCfgCampo                     									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OrdCampo(aCampos,oCampos)
Local cCampAtu := aCampos[oCampos:nAt,02]
Local nPos
aCampos := aSort(aCampos,,,{|x,y|x[3]<y[3]})
nPos := AScan(aCampos,{|x|x[2]==cCampAtu})
oCampos:nAt := nPos
oCampos:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ AtuTel   ³ Autor ³ Eduardo Motta	  	     ³ Data ³ 29/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza tela nos GETs                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AtuTel(oCampos,oConteudo,cConteudo,oOrdem,cOrdem,oTamanho,  ³±± 
±±³          ³       nTamanho,nOption,aCampos)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ PlsCfgCamp              											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuTel(oCampos,oConteudo,cConteudo,oOrdem,cOrdem,oTamanho,nTamanho,nOption,aCampos)
Local nPos := oCampos:nAt
cConteudo := If(aCampos[nPos,5]#nil,aCampos[nPos,5],Space(120))
cOrdem    := If(aCampos[nPos,3]#nil,aCampos[nPos,3],Space(02))
nTamanho  := If(aCampos[nPos,6]#nil,aCampos[nPos,6],0)
oConteudo:Refresh()
oOrdem:Refresh()
oTamanho:Refresh()
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PlsConfRe³ Autor ³ Eduardo Motta          ³ Data ³ 26.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Configuracao padrao de relatorios                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PlsConfRe(cCadastro,cProg,cFunDef)                         ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cCadastro - Titulo a ser exibido                           ³±±±
±±³          ³ cProg   - Nome do programa do relatorio (ex:PLSR020)       ³±±±
±±³          ³ cFunDef - Nome da funcao para inicializar o array dos arqs.³±±±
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
Function PlsConfRe(cCadastro,cProg,cFunDef)
Local aFolders  := {}
Local aTitles   := {}
Local aPages    := {}
Local oFolders
Local nControl  := 0
Local oListCab
Local aListCab := {}
Local aListIte := {}
Local cCodBR1  := Space(06)
Local cCodOld  := Space(06)
Local oListIte
Local bLineCab := { || {If(aListCab[oListCab:nAt,1],oOk,oNo),aListCab[oListCab:nAt,2],""} }
Local bLineIte := { || {If(aListIte[oListIte:nAt,1],oOk,oNo),aListIte[oListIte:nAt,2],""} }
Local oSay
Local cSay := STR0020 //"Novo arquivo de configuracao"
Local nI
Private cCodigo
Private cLoja
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private cProgBR1 := PadR(cProg,10)

aFolders := {STR0021,STR0022} //"Cabecalho"###"Itens"

SetEnch("")
For nI := 1 to Len(aFolders)
   Aadd(aTitles,OemtoAnsi(aFolders[nI])) 
   Aadd(aPages,"HEADER "+Trim(Str(nI,2)))
   nControl++
Next

&(cFunDef)(aListCab,aListIte)

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008,010 TO 032,52
oDlg:lEscClose := .F.
   oFolder := TFolder():New(0,0,aTitles,aPages,oDlg,,,,.F.,.F.,125,172,)
   @ 173,005 Say oSay Var cSay PIXEL Of oDlg
   @ 000,000 LISTBOX oListCab FIELDS HEADERS "",STR0023,"" FIELDSIZES 10, 100,2  SIZE 120,158 OF oFolder:aDialogs[1] PIXEL //"Arquivo"
   oListCab:SetArray(aListCab)
   oListCab:bLine := bLineCab
   oListCab:bLDblClick := {||aListCab[oListCab:nAt,1]:=!aListCab[oListCab:nAt,1],oListCab:SetArray(aListCab),oListCab:bLine := bLineCab,oListCab:Refresh()}

   @ 000,000 LISTBOX oListIte FIELDS HEADERS "",STR0023,"" FIELDSIZES 10, 100,2  SIZE 120,158 OF oFolder:aDialogs[2] PIXEL //"Arquivo"
   oListIte:SetArray(aListIte)
   oListIte:bLine := bLineIte
   oListIte:bLDblClick := {||aListIte[oListIte:nAt,1]:=!aListIte[oListIte:nAt,1],oListIte:SetArray(aListIte),oListIte:bLine := bLineIte,oListIte:Refresh()}

   @ 010,130 BUTTON STR0024        SIZE 35,13 PIXEL ACTION (Processa({||PlsBR1Save(aListCab,aListIte,@cCodBR1,cCadastro)})) OF oDlg // Salvar //"&Salvar"
   @ 030,130 BUTTON STR0025   SIZE 35,13 PIXEL ACTION (cCodOld:=cCodBR1,cCodBR1:=Space(Len(cCodBR1)),Processa({||PlsBR1Save(aListCab,aListIte,@cCodBR1,cCadastro)}),If(Empty(cCodBR1),cCodBR1 := cCodOld,""),AtuSay(oSay,@cSay,cProgBR1,cCodBR1)) Of oDlg //"Salvar &Como"
   @ 050,130 BUTTON STR0026         SIZE 35,13 PIXEL ACTION (If(Pergunte("PLSBR1"),(cCodBR1:=MV_PAR01,Processa({||PlsBR1Load(aListCab,aListIte,oListCab,oListIte,bLineCab,bLineIte,MV_PAR01,cProgBR1,cFunDef)})),.T.),AtuSay(oSay,@cSay,cProgBR1,cCodBR1)) OF oDlg // Abrir //"&Abrir"
   @ 070,130 BUTTON STR0027     SIZE 35,13 PIXEL ACTION  (PlsCfgCampo(oListCab,oListIte,oFolder:nOption,aListCab,aListIte)) Of oDlg //"&Configura"
   @ 090,130 BUTTON STR0028       SIZE 35,13 PIXEL ACTION  (InvLbx(oFolder,oListCab,aListCab,oListIte,aListIte)) Of oDlg //"&Inverte"

   @ 160,130 BUTTON STR0029          SIZE 35,13 PIXEL ACTION  (oDlg:End()) Of oDlg //"Sai&r"

ACTIVATE DIALOG oDlg CENTERED

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³InvLbx   ³ Autor ³ Eduardo Motta          ³ Data ³ 26.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Inverte opcoes no listbox                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ InvLbx()                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ PlsCfgRe                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function InvLbx(oFolder,oListCab,aListCab,oListIte,aListIte)
Local aVar,nI
If oFolder:nOption == 1
   aVar := aListCab
   oVar := oListCab
Else
   aVar := aListIte
   oVar := oListIte
EndIf
For nI := 1 To Len(aVar)
   aVar[nI,1] := !(aVar[nI,1])
Next   
oVar:Refresh()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³AtuSay   ³ Autor ³ Eduardo Motta          ³ Data ³ 26.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Atualiza say de nome do arquivo                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ AtuSay()                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ PlsCfgRe                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function AtuSay(oSay,cSay,cProgBR1,cCodBR1)
BR1->(DbSeek(xFilial()+cProgBR1+cCodBR1))
cSay := BR1->BR1_CODIGO+" "+BR1->BR1_DESCRI
oSay:Refresh()
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsRelPad ³ Autor ³ Eduardo Motta           ³ Data ³ 26.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emite relatorio configurado padrao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCadastro - Titulo a ser exibido                             ³±±
±±³          ³ cProg     - Nome do programa do relatorio (ex:PLSR020)       ³±±
±±³          ³ cPerg     - Nome da pergunte a executar                      ³±±
±±³          ³ cTitRel   - Titulo do relatorio                              ³±±
±±³          ³ cFunDef   - Nome da funcao para inicializar o array dos arqs.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsRelPad(cCadastro,cProg,cPerg,cTitRel)                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRELPAD(cCadastro,cProg,cPerg,cTitRel,cFunDef)
Local nControl  := 0
Local oListCab
Local aListCab := {}
Local aListIte := {}
Local oListIte
Local bLineCab := { || {If(aListCab[oListCab:nAt,1],oOk,oNo),aListCab[oListCab:nAt,2],""} }
Local bLineIte := { || {If(aListIte[oListIte:nAt,1],oOk,oNo),aListIte[oListIte:nAt,2],""} }
Local cTexto   := ""
Local oTexto
Local oFont
Local lButCfg := .T.
Local lButPar := .F.
Local cCodBR1 := Space(06)
Private cCodigo
Private cLoja
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private cProgBR1 := PadR(cProg,10)

If !Pergunte(cPerg)
   Return .F.
EndIf   
cCodBR1 := MV_PAR01
BR1->(DbSetOrder(1))
If !BR1->(DbSeek(xFilial()+cProgBR1+cCodBR1))
   HELP(" ",1,"REGNOIS")
   Return .F.
EndIf
If !Empty(BR1->BR1_PERGUN)
   If !Pergunte(BR1->BR1_PERGUN)
      Return .F.
   EndIf   
EndIf   
If cTitRel==NIL
   cTitRel := ""
EndIf
cTitRel +="-"+BR1->BR1_DESCRI

Processa({||PlsBR1Load(aListCab,aListIte,,,,,cCodBR1,cProgBR1,cFunDef)})
PlsImpPad(aListCab,aListIte,BR1->BR1_ALIAS,BR1->BR1_INDICE,BR1->BR1_CHAVE,BR1->BR1_CONDIC,BR1->BR1_WHILE,BR1->BR1_FUNCAB,BR1->BR1_EXPCAB,BR1->BR1_DESCAB,cTitRel)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsImpPad ³ Autor ³ Eduardo Motta	  	        ³ Data ³ 29/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite relatorio conforme definido                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PlsImpPad(aListCab,aListIte,cAlias,cIndice,cChave,cCondic,    ³±±
±±³          ³           cWhile,cFunCab)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 											                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
melhorias a fazer: TEM MUITA VARIAVEL PRIVATE, VERIFICAR AS QUE REALMENTE SAO NECESSARIAS E AS QUE NAO FOREM
                   DEIXAR COMO LOCAL.
*/
Function PlsImpPad(aListCab,aListIte,cAliRel,cIndice,cChave,cCondic,cWhile,cFunCab,cExpCab,cDesCab,cTitRel)
Local nLin := 0
Local nI      := 0
Local cTitCab := ""
Local cTitIte := ""
Local aSvArea := {}
Local cKey
PRIVATE nQtdLin     := 55
PRIVATE cNomeProg   := cProgBR1
PRIVATE nLimite     := 232
PRIVATE cTamanho    := "GG"
PRIVATE cTitulo     := cTitRel
PRIVATE cDesc1      := STR0030 //"Cadastro"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := cAliRel
PRIVATE cPerg       := NIL
PRIVATE cNRel        := cProgBR1
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .t.
PRIVATE lFiltro     := .F.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { STR0031, 1,STR0032, 1, 1, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := If(!Empty(cDesCab),RTrim(&(AllTrim(cDesCab))),"")
PRIVATE cCabec2     := ""
PRIVATE Inclui := .F. // NECESSARIO POIS EXISTEM CAMPOS COM INICIALIZADOR QUE VERIFICAM ESTA VARIAVEL

cFunCab := AllTrim(cFunCab)

cNRel := SetPrint(cAlias,cNRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27
   Return
Endif

SetDefault(aReturn,cAlias)

DbSelectArea(cAliRel)
cKey := &cChave
If cKey # NIL
   DbSetOrder(Val(cIndice))
   DbSeek(cKey,.T.)  // faz a pesquisa como SOFTSEEK
EndIf   
While (!Eof() .and. &cWhile) .or. cKey == NIL
   If !(&cCondic)
      DbSkip()
      Loop
   EndIf   
   nLin := nQtdLin + 1
   nLin := &(cFunCab)(nLin,nQtdLin,cExpCab)
   For nI := 1 to Len(aListCab)
      If aListCab[nI,1]
         cTitCab := "********** "+Upper(aListCab[nI,2])+" **********"
         If PlsRelCab(@nLin,{|x|nLin := &(cFunCab)(@x,nQtdLin,cExpCab)},aListCab[nI,3],cTitCab,aListCab[nI,7])
            nLin+=2
         EndIf   
      EndIf   
   Next   
   For nI := 1 to Len(aListIte)
      If aListIte[nI,1]
         cTitIte := "********** "+Upper(aListIte[nI,2])+" **********"
         If PlsRelIte(@nLin,{|x|nLin := &(cFunCab)(@x,nQtdLin,cExpCab)},aListIte[nI,3],&(aListIte[nI,4]),aListIte[nI,5],aListIte[nI,6],cTitIte,aListIte[nI,7],Val(aListIte[nI,8]))
            nLin+=2
         EndIf   
      EndIf   
   Next   
   If cKey == NIL
      Exit
   EndIf   
   DbSelectArea(cAliRel)
   DbSkip()
EndDo      

Roda(0,space(10),cTamanho)

If  aReturn[5] == 1
    Set Printer To
    Ourspool(cNRel)
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsCabPad ³ Autor ³ Eduardo Motta	  	     ³ Data ³ 29/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite cabecalho quando necessario                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ PlsCabPad(nLin,nQteLin)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 										            		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCabPad(nLin,nQteLin,cExpCab)
Local cResExp := ""
cExpCab := AllTrim(cExpCab)
If nLin > nQteLin
   If !Empty(cExpCab)
      cResExp := &(cExpCab)
   EndIf
   cCabec2     := cResExp
   nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
EndIf


Return nLin

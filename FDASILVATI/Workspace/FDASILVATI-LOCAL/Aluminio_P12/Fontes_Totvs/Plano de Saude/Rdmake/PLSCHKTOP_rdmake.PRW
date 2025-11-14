
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ CHKSTRU ³ Autor ³ Tulio Cesar            ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Ajusta Base X SX3 X SINDEX                                 ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#INCLUDE "PROTHEUS.CH"                                                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveus staticas...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static oMemo
Static cMemo := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define funcao...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function CHKTOP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da funcao...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oDlg
PRIVATE aCritica  := {}
PRIVATE lCritico  := .F.
PRIVATE cDataBase := AllTrim(TCGetDB())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa dados...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMemo    := ""
cMascara := "B  "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE "Atualizador de Estrutura - Versao 2.1" FROM 0,0 TO 330,600 PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objeto memo...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 3,3 GET oMemo  VAR cMemo MEMO SIZE 297,130 OF oDlg PIXEL
oMemo:lReadOnly := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objetos de inputs....                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 138, 003 SAY "Mascara :" OF oDlg PIXEL SIZE 050,006
@ 137, 030 GET cMascara Picture "@!" OF oDlg VALID ValidaAlias(cMascara)SIZE 050,006 PIXEL
@ 138, 085 SAY "-->>  Mascara exemplos: SA1 (Arq SA1), B (toda a familia B??)" OF oDlg PIXEL SIZE 300,006
@ 150, 085 SAY "      ou SA (para todos os SA?)     Branco=Todos" OF oDlg PIXEL SIZE 300,006
DEFINE SBUTTON FROM 152,03 TYPE 1 ACTION MsAguarde( {|| U_PLSCHKST(AllTrim(cMascara),.T.) }, "Atualizando", "", .T. ) OF oDlg ENABLE PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE DIALOG oDlg CENTERED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSCHKST ³ Autor ³ Tulio Cesar           ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Executa o processo...                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function PLSCHKST(cMascara,lMenu,lAnadel)
Local cNome := Space(20)
Local aFiles := {}
Local cArquivo
Local aStruSX3 := {}
Local cHorIni := Time()
Local lJ
Local nG
DEFAULT lAnadel := .f.

If  lMenu
    If Empty(cMascara) .And. ! MsgYesNo("Voce confirma a verificacao em todos os arquivos do SX2")
       Return
    ElseIf ! Empty(cMascara) .And. ! MsgYesNo("Voce confirma a verificacao dos arquivos com a mascara '"+cMascara+"'")
       Return
    Endif   
Endif    

cNome := Trim(cNome)
If !GetFiles(aFiles,cMascara)
   Return
EndIf

If lAnadel
	Return aFiles
Endif 

lj:= .f.                 
For nG := 1 to Len(aFiles)
   cArquivo := AllTrim(aFiles[nG,1])
   If ! Upper(SubStr(cArquivo,1,3))$"SIN/SX1/SX2/SX3/SX4/SX5/SX6/SX7/SX8/SX9/SXA/SXB/SXC/SXD/SXE/SXF/SXG"
       ConOut('Comparando estrutura do  arquivo '+cArquivo+'...')
       Info('Comparando estrutura do arquivo '+cArquivo+'...', .F.)

      aStruSx3:={}
      IF Diferente(cArquivo,@aStruSx3)
         ConOut('Diferenca encontrada. Ajustando arquivo '+cArquivo+'...')
         Info('Diferenca encontrada. Ajustando arquivo '+cArquivo+'...',lMenu)
         lj:= .t.
      EndIf
   EndIf
Next

If Len(aCritica) > 0

   If lCritico 
      MsgInfo("Atencao !!!! Atencao !!!! Observe na tela de resumo que um ou mais arquivos deverao ser restaurados"+;
              " os seus respectivos backups criados automaticamente [XXXEmpTrb].")
      MsgInfo("Atencao !!!! Atencao !!!! Observe na tela de resumo que um ou mais arquivos deverao ser restaurados"+;
              " os seus respectivos backups criados automaticamente [XXXEmpTrb].")      
      MsgInfo("Atencao !!!! Atencao !!!! Observe na tela de resumo que um ou mais arquivos deverao ser restaurados"+;
              " os seus respectivos backups criados automaticamente [XXXEmpTrb].")
   Endif           

//   If  lmenu
       PLSCRIGEN(aCritica,{ {"Tipo","@C",20} , {"Historico","@C",200 } , {"Arquivo","@C",12 } },"ChkStru Concluido Com Sucesso !!!"+Space(04)+"Horario Inicio: "+cHorIni+Space(03)+"Horario Final: "+Time())
//   Endif       
Endif  

If  lmenu
    Final("O Topconnect deve ser reiniciado")
Endif    

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ DIFERENTE ³ Autor ³ Tulio Cesar          ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se a strutura e diferente...                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Diferente(cArquivo,aStruSx3)
Local aStru :={}
Local lDif := .f.
Local nI
Local nLoc
Local nQtdeDB
Local nQtdeSX
Local nIndice
Local cChaveAtu

DbSelectArea('SX3')
DbSetOrder(1)
IF ! DbSeek(Left(cArquivo,3))
   Return .f.
EndIf

If Select(SX3->X3_ARQUIVO) > 0
   DbSelectArea(SX3->X3_ARQUIVO)
   DbCloseArea()
EndIf

dbUseArea(.t.,"TOPCONN",cArquivo,'ARQ1')
If NetErr()
   aadd(aCritica,{"Alerta","Arquivo nao pode ser aberto",cArquivo})
   Return .F.
EndIf
aStru := ARQ1->(DbStruct())
nQtdeDB:= Fcount()
ARQ1->(dbCloseArea())

DbSelectArea('SX3')
nQtdeSx := 0
While ! Eof() .and. SX3->X3_ARQUIVO == Left(cArquivo,3)
   IF X3_CONTEXT <>'V'
     aadd(aStruSX3,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
     nQtdeSx++
   Endif
   DbSkip()
End
If nQtdeSX # nQtdeDB
   lDif := .T.
Else
	For nI := 1 to Len(aStruSX3)
	   nLoc = 0
	   nLoc := aScan(aStru,{|x|alltrim(x[1]) == alltrim(aStruSX3[nI,1])})
	   If nLoc # 0
	      If aStruSX3[nI,2] # aStru[nLoc,2] .or.;
	         (aStruSX3[nI,3] # aStru[nLoc,3] .and. aStruSX3[nI,2]<>'M') .or.;
	         (aStruSX3[nI,4] # aStru[nLoc,4] .and. aStruSX3[nI,2]=='N')
	         lDif := .t.
	      EndIf
	   Else
	      lDif := .T.
	   EndIf
	Next
EndIf

If lDif
	Ajusta(cArquivo,aStruSx3)
Endif

DbSelectArea(Subs(cArquivo,1,3))	// Seleciono a area
If SIX->(DbSeek(Subs(cArquivo,1,3)))
	nIndice := 1
	While ! SIX->(Eof()) .And. SIX->INDICE = Subs(cArquivo,1,3) 
		cChaveAtu := SqlOrder((Trim(Subs(cArquivo,1,3)))->(IndexKey(nIndice)))
		If cChaveAtu <> SqlOrder(Trim(SIX->CHAVE))
	        ConOut('Diferenca encontrada. Removendo indice '+AllTrim(cArquivo)+"."+AllTrim(cArquivo)+AllTrim(Str(nIndice))+'...')
			
			If cDataBase <> "ORACLE"
			   PLSSQLEXEC("DROP INDEX "+AllTrim(cArquivo)+"."+AllTrim(cArquivo)+AllTrim(Str(nIndice)))
			Else
               PLSSQLEXEC("DROP INDEX "+AllTrim(cArquivo)+AllTrim(Str(nIndice)))			
			Endif   
		Endif
	   	nIndice ++
	   	SIX->(DbSkip())
	EndDo
Endif
(Trim(Subs(cArquivo,1,3)))->(DbCloseArea())

DbSelectArea('SX3')
Return lDif
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ AJUSTA    ³ Autor ³ Tulio Cesar          ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Ajusta arquivo que esta diferente...                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
"0" tudo ok
"1" nao foi possivel fazer o backup
"2" O backup deve ser restaurado
/*/
Static Function Ajusta(cArquivo,aStruSX3)
LOCAL __cArqTrb := AllTrim(cArquivo)+"TRB"
LOCAL cSQL                     
LOCAL nCont
LOCAL __aStruBD 
LOCAL cFieldAn:= ""     
LOCAL aStruNew
LOCAL nSQL
LOCAL aRecs   := {}         
LOCAL nRecDEL
LOCAL cAux    := Eval({ || SX3->(DbSetOrder(1)), SX3->(DbSeek(Subs(cArquivo,1,3))), SX3->X3_CAMPO })
LOCAL lOK     := .T.
Local cArea   := cFiltro := cChave := ""
Local nMin    := nMax := 0

SIX->(DbSetOrder(1))
If SIX->(DbSeek(Subs(cArquivo,1,3)))
   While ! SIX->(Eof()) .And. SIX->INDICE == Subs(cArquivo,1,3)
         SIX->(RecLock("SIX",.F.))
         SIX->(DbDelete())
         SIX->(MsUnLock())
         aadd(aRecs,SIX->(Recno()))
   SIX->(DbSkip())
   Enddo
   
   If SIX->(Dbseek("   "))
      SIX->(RecLock("SIX",.F.))       
   Else                                
      SIX->(RecLock("SIX",.T.))       
   Endif   
      
   SIX->INDICE := Subs(cArquivo,1,3)
   SIX->ORDEM  := "1"
   SIX->CHAVE  := cAux
   SIX->(MsUnLock())

   nRecDEL := SIX->(Recno())
Endif

TCDELFILE(__cArqTrb)                                                     
__aStruBD := &(Subs(cArquivo,1,3)+"->(DbStruct())")
DbCreate(__cArqTrb,__aStruBD,"TOPCONN")
cSQL := "INSERT INTO "+__cArqTrb+" ("
For nCont := 1 To Len(__aStruBD)
    cFieldAn += __aStruBD[nCont,1]+","
Next
cSQL += cFieldAn
cSQL += "D_E_L_E_T_,R_E_C_N_O_)"
cSQL += "SELECT "+cFieldAn+"D_E_L_E_T_,R_E_C_N_O_ FROM "+cArquivo

lCritico := .F.

cFiltro := 	"SELECT MIN(R_E_C_N_O_) MINRECNO, " +;
			"MAX(R_E_C_N_O_) MAXRECNO FROM " + cArquivo
dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "RECNOS", .F., .T.)
nMin := MINRECNO
nMax := MAXRECNO
DbCloseArea()

If ! Empty(cArea)
	DbSelectArea(cArea)
Endif

For nCont := nMin To nMax STEP 1024
	cChave := " WHERE R_E_C_N_O_>="+Str(nCont,10,0)+" AND R_E_C_N_O_<="+Str(nCont+1023,10,0)+""
	nSQL := PLSSQLEXEC(cSql+cChave)
	If nSQL < 0
   		lCritico := .T.
 	Endif
Next nCont

If lCritico
   aadd(aCritica,{"Erro","O Backup nao pode ser feito",cArquivo})
   VoltaDel(aRecs,nRecDEL)
   Return
Endif   

DbSelectArea(Subs(cArquivo,1,3))
DbCloseArea()
TCDELFILE(cArquivo)

DbSelectArea(Subs(cArquivo,1,3))
aStruNew := DbStruct()
DbCloseArea()

cFieldAn := ""
cSQL := "INSERT INTO "+aLLTRIM(cArquivo)+" ("
For nCont := 1 To Len(aStruNew)
    cFieldAn += aStruNew[nCont,1]+","
Next
cSQL += cFieldAn
cSQL += "D_E_L_E_T_,R_E_C_N_O_)"
cFieldAn:= ""     
For nCont := 1 To Len(aStruNew)
    nPos := Ascan(__aStruBD,{|x| x[1] == aStruNew[nCont,1] })
    
    If nPos == 0                        
       If     aStruNew[nCont,2] == "C"
              cFieldAn += "'"+Space(aStruNew[nCont,3])+"',"
       ElseIf aStruNew[nCont,2] == "D"                     
              cFieldAn += "'"+Space(8)+"',"
       ElseIf aStruNew[nCont,2] == "N"                     
              cFieldAn += "0,"
       Endif
    Else
       If __aStruBD[nPos,3] > aStruNew[nCont,3] .And. aStruNew[nCont,2] == "C"
          cFieldAn += "SUBSTRING("+aStruNew[nCont,1]+",1,"+AllTrim(Str(aStruNew[nCont,3]))+")"+","
       Else
          cFieldAn += aStruNew[nCont,1]+","          
       Endif   
    Endif
Next

cSQL += "SELECT "+cFieldAn+"D_E_L_E_T_,R_E_C_N_O_ FROM "+__cArqTrb

cArea := Alias()

cFiltro := 	"SELECT MIN(R_E_C_N_O_) MINRECNO, " +;
			"MAX(R_E_C_N_O_) MAXRECNO FROM " + __cArqTrb
dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "RECNOS", .F., .T.)
nMin := MINRECNO
nMax := MAXRECNO
DbCloseArea()

If ! Empty(cArea)
	DbSelectArea(cArea)
Endif

For nCont := nMin To nMax STEP 1024
	cChave := " WHERE R_E_C_N_O_>="+Str(nCont,10,0)+" AND R_E_C_N_O_<="+Str(nCont+1023,10,0)+""
	nSQL := PLSSQLEXEC(cSql+cChave)
	If nSQL < 0
   		lCritico := .T.
 	Endif
Next nCont

If lCritico
   aadd(aCritica,{"Erro","Houve um erro. O Arquivo "+AllTrim(cArquivo)+"TRB deve ser restaurado por cima do "+RetSQLName(Subs(cArquivo,1,3)),cArquivo})
Else                                                                                
   TCDELFILE(__cArqTrb)                                      
   If cDataBase <> "ORACLE"
      PLSSQLEXEC("DROP INDEX "+AllTrim(cArquivo)+"."+AllTrim(cArquivo)+"1")
   Else
      PLSSQLEXEC("DROP INDEX "+AllTrim(cArquivo)+"1")
   Endif   
      
   aadd(aCritica,{"Info","Arquivo alterado com sucesso!!!",cArquivo})	
Endif       

VoltaDel(aRecs,nRecDEL)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ GETFILES  ³ Autor ³ Tulio Cesar          ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se a strutura e diferente...                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetFiles(aFiles,cMascara)

DbSelectArea("SX2")
SET FILTER TO

dbGoTop()
While !Eof()
   If Subs(SX2->X2_ARQUIVO,1,Len(cMascara)) <> cMascara
      DbSkip()
      Loop    
   Endif   

   cFile := AllTrim(X2_PATH)+AllTrim(X2_ARQUIVO)+".dbf"
   AADD(aFiles,{X2_ARQUIVO,cFile})

   dbSkip()
end    

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ INFO      ³ Autor ³ Tulio Cesar          ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se a strutura e diferente...                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Info(cMensagem, lMemo)
LOCAL cAux := cMensagem+Chr(13)+Chr(10)
DEFAULT cMensagem := ''
DEFAULT lMemo := .T.
If lMemo
	cMemo:=cAux+cMemo
	oMemo:Refresh()
	oDlg:Refresh()
	oDlg:SetFocus()
Endif
MsProcTXT(cAux)
Return



Static Function VoltaDel(aRecs,nRecDEL)
LOCAL nFor                            
SET DELE OFF

For nFor := 1 TO Len(aRecs)
    
    DbSelectArea("SIX")
    SIX->(DbGoTo(aRecs[nFor]))
    SIX->(RecLock("SIX",.F.))
    RECALL
    SIX->(DbUnLock())

Next
SET DELE ON

SIX->(DbGoTo(nRecDEl))
SIX->(RecLock("SIX",.F.))
SIX->INDICE := ""
SIX->ORDEM  := ""
SIX->CHAVE  := ""
SIX->(MsUnLock())

Return


Static Function ValidaAlias(cMascara)
LOCAL lOK := .T.

If File("CHKSTRU.ALL")
   lOK := .T.
Else   
   lOK := IF(Subs(cMascara,1,1)=="B",.T.,.F.)
   
   If ! lOK
      MsgStop("Somente arquivos da familia 'B' sao permitidos")
   Endif
Endif


Return(lOK)

//Funcao   : EICDI510
//Autor    : Fernando Dourado
//Data     : 26/11/01
//Descricao: Consulta Status dos Processos de Declaracao


#INCLUDE "Eicdi510.ch"
#include "AVERAGE.CH"
//#include "FiveWin.ch"

#define COLUNA_FINAL   (oDlg:nClientWidth-4)/2


*--------------------------------------*
Function EICDI510()
*--------------------------------------*   
PRIVATE cFilEIP:=xFilial("EIP")
PRIVATE nTam:=AVSX3("EIP_VM_MSG",3)
PRIVATE lTemAdicao:= GETNEWPAR("MV_TEM_DI",.F.)
PRIVATE lTemDSI   := GETNEWPAR("MV_TEM_DSI",.F.) .AND. SW6->(FIELDPOS("W6_DSI")) # 0
PRIVATE lTemDI    := (SW6->(FIELDPOS("W6_TEM_DI")) # 0) .AND. lTemAdicao
PRIVATE lDISimples:=.F.

IF lTemDSI   // LDR - 20/09/04
   lDISimples := (SW6->W6_DSI=="1")
   IF lDiSimples
      MSGINFO(STR0026,STR0027) //STR0026 "Processo pertence a uma DI simplificada !"  //STR0027 "Atenção"
      RETURN .T.
   ENDIF   
ENDIF

IF lTemDI   // LDR - 20/09/04
   IF SW6->W6_TEM_DI = "2"
      MSGINFO(STR0028,STR0027) //STR0028 "Processo nao possui DI Eletronica !" //STR0027 "Atenção"
      RETURN .T.
   ENDIF   
ENDIF

aCampos:=array(EIP->(FCOUNT()))

cNomArq0:=E_CriaTrab("EIP",{{"EIP_RECNO","N",10,0}},'Work_EIP')

Processa( {|| DI510GrvWork() } , STR0022) //"Lendo Erros..."

aCpos_SIS:= ArrayBrowse("EIP","Work_EIP")

cDes:=ALLTRIM(AVSX3("EIP_NRPROT",5))
nPos:=ASCAN(aCpos_SIS,{|A| ALLTRIM(A[3]) == cDes } )
aCpos_SIS[nPos,1]:={|| DI510BitMap() }

cDes:=ALLTRIM(AVSX3("EIP_STATUS",5))
nPos:=ASCAN(aCpos_SIS,{|A| ALLTRIM(A[3]) == cDes } )
aCpos_SIS[nPos,1]:={|| DI510Status(2) }


AADD(aCpos_SIS,{{|| DI510INIT("MSG")},,AVSX3("EIP_VM_MSG",5)})

bOk    := {||nOpca:=0,oDlg:End()}
bCancel:= {||nOpca:=0,oDlg:End()}

Do While .T.
   nOpcao:=0
   IF !DI510TelaBotoes()
      EXIT
   ENDIF
   Work_EIP->(DBGOTOP())
   
   DEFINE MSDIALOG oDlg TITLE STR0013+ALLTRIM(Work_EIP->EIP_HAWB) ; //"Processo : "
      FROM oMainWnd:nTop+125,oMainWnd:nLeft+5 TO oMainWnd:nBottom-60,oMainWnd:nRight-10;
      OF oMainWnd PIXEL  

      @13,COLUNA_FINAL-70  BUTTON STR0002 SIZE 34,11 ACTION (nOpcao:=4,oDlg:End()) OF oDlg PIXEL //"Visualiza"
      @13,COLUNA_FINAL-115 BUTTON STR0005 SIZE 34,11 ACTION (nOpcao:=3,oDlg:End()) OF oDlg PIXEL //"Relatorio"
      @13,COLUNA_FINAL-165 BUTTON STR0003 SIZE 34,11 ACTION (nOpcao:=1,oDlg:End()) OF oDlg PIXEL //"Exclui"
      @13,COLUNA_FINAL-215 BUTTON STR0004 SIZE 34,11 ACTION (nOpcao:=2,oDlg:End()) OF oDlg PIXEL //"Atualiza"
     
     //by GFP - 07/10/2010 - 11:05
     //aCpos_SIS := aCpos_SIS(TB_Campos,"EIP","2")
     
     aCpos_SIS := AddCpoUser(aCpos_SIS,"EIP","2") // TDF - 06/04/11
     
     oMarck:= MSSELECT():New("Work_EIP",,,aCpos_SIS,,,{25,1,(oDlg:nClientHeight-6)/2,COLUNA_FINAL})

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel) 

   If nOpcao > 0
      If Work_EIP->(FIELDPOS("EIP_HAWB")) > 0 .And. Empty(Work_EIP->EIP_HAWB)
         MsgInfo("Não há registro selecionado.","Atenção")
         Loop
      Else //FDR - 19/08/11
         IF nOpcao = 1 // "Exclui"
            Del510()      
            Loop
         ElseIf nOpcao = 2 // "Atualiza"
            DI510ATU()
            Loop
         ElseIf nOpcao = 3 // "Relatorio"
            DI510Rel()
            oMarck:oBrowse:Refresh()
            Loop
         ElseIf nOpcao = 4 // "Visualiza"
            DIVis510()
            Loop
         EndIf
      EndIf
   EndIf
   Exit
EndDo                                                 

Work_EIP->(E_EraseArq(cNomArq0)) 

Return( .t.)
*-------------------------------------------*
Static Function DI510TelaBotoes
*-------------------------------------------*
LOCAL oDlg, nOpcao:=0
LOCAL nLIN,nCo1,nCo2

DO WHILE .T.
   nOpcao:=0
   nLIN:=.5
   nCo1:=2
   nCo2:=11

   DEFINE MSDIALOG oDlg TITLE STR0029 FROM 0,0 TO 15,29 Of oMainWnd //STR0029 "Informações do SISCOMEX"

    @ 0.5,nCo1 TO 2.7,nCo2 LABEL STR0030 OF oDlg //STR0030 " Diagnóstico "

    @ 1.4,nCo1+3 BUTTON STR0031     SIZE 65,14 ACTION (nOpcao:=1,oDlg:End()) OF oDlg //STR0031 "Processo Atual"


    @ 3.1,nCo1 TO 5.3,nCo2 LABEL STR0032 OF oDlg // STR0032 " Atualiza Diagnósticos "

    @ 5.0,nCo1+3 BUTTON STR0033 SIZE 65,14 ACTION (nOpcao:=2,oDlg:End()) OF oDlg //STR0033 "Todos os Processos"


    @ 5.7,nCo1 TO 7.9,nCo2 LABEL STR0034 OF oDlg //STR0034 " Busca SISCOMEX "

    @ 8.8,nCo1+3 BUTTON STR0035 SIZE 65,14 ACTION (nOpcao:=3,oDlg:End()) OF oDlg //STR0035 "Numero da D.I."

   ACTIVATE MSDIALOG oDlg CENTERED

   IF nOpcao = 1
      RETURN .T.
   ELSEIF nOpcao = 2
      DI510ATU()
      LOOP
   ELSEIF nOpcao = 3
      PROCESSA({||DI510BuscaDI()})
      LOOP
   ENDIF
   EXIT
ENDDO

RETURN .F.

*-------------------------------------------*
Static Function DI510BuscaDI()
*-------------------------------------------*
LOCAL cCaminho,c_ENTER:=CHR(13),cFilSW6:=xFilial("SW6"),nLinha:=2,nLin
LOCAL nTamArq,nBytes,cString,cBuffer:=SPACE(1),hFile1,hFile2,cLink
PRIVATE cArquivo1:="MSGDIAG.001",cArquivo2:="RESPROP.001"

cCaminho:=DI510PathMaq('MDB')

IF EMPTY(cCaminho)
   RETURN .T.
ENDIF

IF Right(alltrim(cCaminho),1)<>"\"
   cCaminho := cCaminho+"\"
ENDIF

IF(ExistBlock("EICDI510"),ExecBlock("EICDI510",.F.,.F.,"NOME_ARQUIVOS"),)

hFile1:=FOpen(cCaminho+cArquivo1,0) 

IF hFile1 == -1 
   MsgStop(STR0036+cCaminho+cArquivo1+STR0037+LTrim(Str(FError())),STR0027)//STR0036 "Erro na abertura do arquivo( " //STR0037 " ) nro. "  //STR0027 "Atenção"  
   RETURN .T. 
ENDIF

hFile2:=FOpen(cCaminho+cArquivo2,0) 

IF hFile2 == -1 
   MsgStop(STR0036+cCaminho+cArquivo2+STR0037+LTrim(Str(FError())),STR0027)//STR0036 "Erro na abertura do arquivo( " //STR0037 " ) nro. "  //STR0027 "Atenção"   
   FCLOSE(hFile1)
   RETURN .T. 
ENDIF                                              


FSEEK(hFile2,0,0)              // Inicio do arquivo 

FOR nLin:=1 TO nLinha

   cString:=""
      
   DO WHILE cBuffer<>c_ENTER      
      FREAD(hFile2,@cBuffer,1)      
      cString+=cBuffer
   ENDDO
   FREAD(hFile2,@cBuffer,1)
   cString+=cBuffer
NEXT

cHawb :=SUBSTR(cString,03,15)
cLink :=SUBSTR(cString,18,10)  // Sequencia de Numeros encontrado nos dois arquivos

nTamArq:=FSEEK(hFile1,0,2)     // Verifica tamanho do arquivo  
FSEEK(hFile1,0,0)              // Volta para inicio do arquivo 
nBytes  :=0
cString:=""
cBuffer:=SPACE(1)

PROCREGUA(nTamArq)


DO WHILE nBytes<nTamArq

   cString:=""
   
   DO WHILE cBuffer<>c_ENTER   
      INCPROC()
      FREAD(hFile1,@cBuffer,1)      
      cString+=cBuffer
   ENDDO  
       
   INCPROC()
   FREAD(hFile1,@cBuffer,1)
   cString+=cBuffer   
   nBytes+=LEN(cString)   
ENDDO

cNroDI:=STRTRAN(SUBSTR(cString,13,12),"/","")
cNroDI:=STRTRAN(cNroDI,"-","")   

IF SW6->(DBSEEK(cFilSW6+cHawb))

   IF cLink<>SUBSTR(cString,3,10)
      IF !MSGYESNO(STR0038+TRANS(cNroDI,AVSX3("W6_DI_NUM",6))+STR0039+AllTrim(cHawb)) //STR0038 "Confirma Nro D.I. " //STR0039 " para o Processo "
         FCLOSE(hFile1)
         FCLOSE(hFile2)   
         RETURN .T.
      ENDIF
   ENDIF
   
   IF !EMPTY(SW6->W6_DI_NUM) 
      IF !MSGYESNO(STR0040+Alltrim(cHawb)+STR0041) //STR0040 "Nro D.I. ja Preenchida para o Processo " //STR0041 ",Deseja Sobrepor?"
         FCLOSE(hFile1)
         FCLOSE(hFile2)
         RETURN .T.
      ENDIF         
   ENDIF   

   IF !EMPTY(cNroDI)
      SW6->(RECLOCK("SW6",.F.))
      SW6->W6_DI_NUM :=cNroDI
      SW6->W6_DTREG_D:=dDataBase
      SW6->(MSUNLOCK())
   ENDIF
   
ELSE
	   MSGINFO(STR0042+Alltrim(cHawb)+STR0043,STR0027)//STR0042 "Processo " //STR0043 " não encontrado" //STR0027 "Atenção"
ENDIF

FCLOSE(hFile1)
FCLOSE(hFile2)

RETURN .T.

*---------------------------------------------------------------------------*
Function DI510BitMap()
*---------------------------------------------------------------------------*
Local oBrw, oCol

IF oDlg:Cargo != Nil
   Return Work_EIP->EIP_NRPROT // Retorna o campo do browse
ENDIF
oDlg:Cargo:= "AVERAGE - DI510BitMap()"

//Pega o ultimo oBjeto da Dialog, o MSSELECT
oBrw := oDlg:aControls[LEN(oDlg:aControls)]

oCol:=TcColumn():New(" ", {|| DI510Status(1) } )
oCol:lBitmap := .T.
oCol:lNoLite := .T.
oCol:nWidth  := 50
oBrw:AddColumn( oCol )
oBrw:nFreeze := 1

Return Work_EIP->EIP_NRPROT // Retorna o campo do browse

*-------------------------------------------*
Static Function DI510Status(nStatus)  
*-------------------------------------------*
LOCAL cReturn1:="BRANCO"
LOCAL cReturn2:=STR0044 //STR0044 "Em Branco "

Do Case
   Case "VERMELHO" $  Work_EIP->EIP_STATUS
        cReturn1:= "BR_VERMELHO"
        cReturn2:= STR0045 //STR0045 "Impeditivo"

   Case "AMARELO"  $ Work_EIP->EIP_STATUS
        cReturn1:= "BR_AMARELO"
        cReturn2:= STR0046 //STR0046 "Aviso     "

   Case "VERDE"    $ Work_EIP->EIP_STATUS
        cReturn1:= "BR_VERDE"
        cReturn2:= STR0047 //STR0047 "Sem Erros "

EndCase

IF nStatus = 2
   Return cReturn2
ENDIF 

Return cReturn1

*------------------*
Function DIVis510() 
*------------------*           
LOCAL cCadOld:=cCadastro
cCadastro:=STR0002 //"Visualiza"
AMEMOS:={{"EIP_MSG","EIP_VM_MSG"}}

DBSelectarea("EIP")
DBGOTO(Work_EIP->EIP_RECNO)
AxVisual("EIP",Recno(),2)

DBSelectarea("Work_EIP")

cCadastro:=cCadOld

Return .T. 

*-------------------*                         
Function DI510INIT() 
*-------------------*
RETURN Memoline(Work_EIP->EIP_VM_MSG,80,1)

*------------------*
Function DI510REL()
*------------------* 
Local nRecEIP  := EIP->(RECNO())
Local nOpcb    := 0
Local nReg     := 0
Local nMaior   := 0
Local cSubTit1 := ""
Local aStruc   := {}
LOCAL aDado1   :={"Work_EIP",;
                STR0005,;       //"Relatorio"
                STR0006,;      //"Status do Processo"
                "",;
                "M",;
                132,;
                STR0013+SW6->W6_HAWB,; // "Processo"
                "",;
                STR0019,;   //"Relatorio Status do Processo de Declaracao "
                { STR0007, 1,STR0008, 1, 2, 1, "",1 },; //"Zebrado", "Importacao"
                "EICDI510" ,;
                { {|| DI510Descr()  } , {||.T.} }  }      
aCampo1:={}
AADD(aCampo1,{"EIP_NRPROT"    ,,AVSX3("EIP_NRPROT",5)})
AADD(aCampo1,{"EIP_STATUS"    ,,AVSX3("EIP_STATUS",5)})
AADD(aCampo1,{"EIP_ADICAO"    ,,AVSX3("EIP_ADICAO",5)})
AADD(aCampo1,{{|| MEMOLINE(Work_EIP->EIP_VM_MSG,nTam,1)},,AVSX3("EIP_VM_MSG",5)})

aCampo1 := E_CriarCampos(aCampo1)

DBSelectArea("Work_EIP")
DbGoTop()
lPrimeiro:=.T.
E_Report(aDado1,aCampo1)

Return .t.
*------------------------------*
FUNCTION DI510Descr()
*------------------------------*
LOCAL nInd, nColmsg, cMessage, nTotLin

IF lPrimeiro
   lPrimeiro:=.F.
   RETURN .T.
ENDIF

Work_EIP->(DBSKIP(-1))
nColMsg:=T_Len[LEN(aCampo1),2]

cMessage:=ALLTRIM(Work_EIP->EIP_VM_MSG)
nTotLin :=MLCOUNT(cMessage,nTam)

FOR nInd:=2 TO nTotLin
  If !EMPTY(MEMOLINE(cMessage,nTam,nInd))
     Linha++
     @ Linha,nColmsg PSAY ALLTRIM(MEMOLINE(cMessage,nTam,nInd))
  Endif
NEXT

Work_EIP->(DBSKIP())

RETURN .T.

*-------------------*                          
Function Del510()
*--------------------*
If MSGYESNO(STR0021)//"Confirma a Exclusao Deste Protocolo?")
   Processa({|| Del510Aux()},STR0018) //"Aguarde Processamento"
EndIf

Return .t.     
*--------------------------*
Function  Del510Aux()
*--------------------------*
LOCAL cHawb,cNrProt          

cHawb   := Work_EIP->EIP_HAWB
cNrProt := Work_EIP->EIP_NRPROT

nCont:=0
ProcRegua(10)
DBSELECTAREA("Work_EIP")
ZAP

EIP->(DBSeek(xFilial('EIP')+cHawb+cNrProt))
DO WHILE !EIP->(EOF()).AND.EIP->EIP_FILIAL==cFilEIP.AND.;
                  cHawb == EIP->EIP_HAWB.AND.;
                cNrProt == EIP->EIP_NRPROT

   IF nCont > 10
      ProcRegua(10)
      nCont:=0
   ELSE
      IncProc(STR0023+EIP->EIP_NRPROT) //"Lendo Protocolo: "
      nCont++
   ENDIF

   EIP->(RecLock("EIP",.F.))
   MSMM(EIP->EIP_MSG,,,,2)
   EIP->(dbDelete())
   EIP->(MsUnlock())

   EIP->(DBSkip())                   

ENDDO

Processa( {|| DI510GrvWork() } , STR0024) //"Lendo Erros"

Return .t.

*------------------*
Function DI510ATU()
*------------------*
Local cPathDiag,cTitulo:=AVSX3("WP_NR_MAQ",05),cTipo:='DI'
Local cMaquina:=Space(2),nOpc:=0

DO WHILE .T.                
   nOpc:=0
   
   DEFINE MSDIALOG oDlg TITLE cTitulo FROM 91,30 TO 200,350 OF oMainWnd PIXEL     

   @20,40 SAY  cTitulo SIZE 40,10 OF oDlg PIXEL
   @20,80 MSGET cMaquina F3 "Y5" SIZE 15,07 OF oDlg PIXEL 
   DEFINE SBUTTON FROM 20,130 TYPE 1 ACTION (oDlg:End(),nOpc:=1) ENABLE OF oDlg

   ACTIVATE MSDIALOG oDlg CENTERED
   
   IF nOpc==0
      RETURN .T.
   ENDIF
   
   IF !SX5->(DBSEEK(xFilial()+'Y5'+cMaquina))
      Help(" ",1,"EICMAQ")
      LOOP
   ENDIF
   
   IF !SX5->(DBSEEK(xFilial("SX5")+"CE"+cMaquina+cTipo))
      MSGSTOP(STR0048+cTipo+"'.") //STR0048 "Maquina nao Cadastrada para Tabela 'CE' Tipo '"
      LOOP
   ELSEIF EMPTY(SX5->X5_DESCRI)
      MSGSTOP(STR0049+cTipo+"'.") //STR0049 "Caminho nao preenchido para Tabela 'CE' Tipo '"
      LOOP
   ENDIF
   cPathDiag:=ALLTRIM(SX5->X5_DESCRI)
   EXIT
ENDDO  

If !MSGYESNO(STR0016)//"Confirma a Atualizacao? "
   Return .t.
Endif                   
If Right(alltrim(cPathDiag),1)<>"\"
   cPathDiag := cPathDiag+"\"
Endif

//AST - 27/06/08 - Verifica se o a utilização do siscad está configurada.
If !File(cPathDiag+'eicdiag.dbf')
   msgInfo(STR0050) //STR0050 "O diagnostico não poderá ser realizado porque o ambiente não está configurado para a utilização do Siscad."
   Return .F.
EndIf

/* RMD - 07/02/13 - O correto é utilizar DBFCDXADS sempre
If RealRDD() == "CTREE"
   //DBUSEAREA(.T.,"CTREE",cPathDiag+'eicdiag.dbf','EIC_DIAG',.F.,.F.)
   DBUSEAREA(.T.,"DBFCDX",cPathDiag+'eicdiag.dbf','EIC_DIAG',.F.,.F.) //TRP - 22/08/2012 - Ajuste na geração do diagnóstico da DI para Ctree.
Else
*/
   DBUSEAREA(.T.,"DBFCDXADS",cPathDiag+'eicdiag.dbf','EIC_DIAG',.F.,.F.)
//EndIf

If !USED()
   MSGINFO(STR0017)//"Nao foi possivel abrir o arquivo EICDIAG,Verifique"
   Return .f.   
EndIf        

Processa({|| DI510ADIC()},STR0018) //"Aguarde Processamento"
EIC_DIAG->(DBCLOSEAREA())
Return .t.                                      
*-------------------------*
Static Function DI510ADIC()
*-------------------------*
LOCAL cFilSW6:=xFilial("SW6")
ProcRegua(EIC_DIAG->(LastRec()))
SW6->(DBSETORDER(1))
EIP->(DBSETORDER(1))

EIC_DIAG->(DBGOTOP())
DO While !EIC_DIAG->(EOF())            

   IncProc(STR0023+EIC_DIAG->NR_PROT) //"Lendo Protocolo: "
   cHawb := EIC_DIAG->HAWB
   
   If SW6->(DBSeek(cFilSW6+cHawb)) //.AND. !EMPTY(EIC_DIAG->NR_PROT)
      SW6->(RECLOCK("SW6",.F.))
      SW6->W6_DI_NUM:=EIC_DIAG->DI_NUM
//      SW6->W6_DI_NUM:=EIC_DIAG->NR_PROT
      SW6->(MSUNLOCK())
   Endif

   If EIP->(DBSeek(cFilEIP+EIC_DIAG->HAWB))
      Do While !EIP->(EOF()).AND.EIP->EIP_HAWB==EIC_DIAG->HAWB
         MSMM(EIP->EIP_MSG,,,,2)
         EIP->(Reclock("EIP",.F.))
         EIP->(DBDELETE())
         EIP->(MSUNLOCK())
         EIP->(DBSKIP())
      Enddo
   Endif   

   Do While !EIC_DIAG->(EOF()).AND.EIC_DIAG->HAWB == cHawb
      EIP->(Reclock("EIP",.T.))
      EIP->EIP_FILIAL := xFilial("EIP") 
      EIP->EIP_HAWB   := EIC_DIAG->HAWB
      EIP->EIP_NRPROT := EIC_DIAG->NR_PROT
      EIP->EIP_STATUS := EIC_DIAG->STATUS
      EIP->EIP_ADICAO := EIC_DIAG->ADICAO
      If !empty(EIC_DIAG->MENSAGEM)   
         MSMM(,80,,EIC_DIAG->MENSAGEM,1,,,"EIP","EIP_MSG")
      Endif
      EIP->(MSUNLOCK())   
      EIC_DIAG->(DBSKIP())      
   Enddo
   
Enddo

DI510GrvWork()

Return .T.
*-----------------------------*
Static Function DI510GrvWork()
*-----------------------------*
DBSELECTAREA("Work_EIP")
ZAP
nCont:=0
ProcRegua(10)

EIP->(DBSeek(xFilial('EIP')+SW6->W6_HAWB))
DO WHILE !EIP->(EOF()).AND.EIP->EIP_FILIAL==cFilEIP.AND.;
           SW6->W6_HAWB == EIP->EIP_HAWB
   IF nCont > 10
      ProcRegua(10)
      nCont:=0
   ELSE
      IncProc(STR0023+EIP->EIP_NRPROT) //"Lendo Protocolo: "
      nCont++
   ENDIF

   Work_EIP->(DBAPPEND())
   Work_EIP->EIP_HAWB  :=EIP->EIP_HAWB
   Work_EIP->EIP_NRPROT:=EIP->EIP_NRPROT
   Work_EIP->EIP_STATUS:=EIP->EIP_STATUS
   Work_EIP->EIP_ADICAO:=EIP->EIP_ADICAO   
   Work_EIP->EIP_RECNO :=EIP->(RECNO())
   Work_EIP->EIP_VM_MSG:=MSMM(EIP->EIP_MSG,nTam)

   EIP->(DBSkip())  

ENDDO             

Work_EIP->(DBGOTOP())
RETURN .T.

*-----------------------------------*
STATIC FUNCTION DI510PathMaq(cTipo)
*-----------------------------------*
Local cTitulo:=AVSX3("WP_NR_MAQ",05),cMaquina:=Space(2),nOpc:=0

IF SX5->(DBSEEK(xFilial()+'Y5'))
  cMaquina:=ALLTRIM(SX5->X5_CHAVE)
ENDIF 
 
DO WHILE .T.                
   nOpc:=0
   
   DEFINE MSDIALOG oDlg TITLE cTitulo FROM 91,30 TO 200,350 OF oMainWnd PIXEL     

   @20,40 SAY  cTitulo SIZE 40,10 OF oDlg PIXEL
   @20,80 MSGET cMaquina F3 "Y5" PICTURE "@!" SIZE 15,07 OF oDlg PIXEL 
   DEFINE SBUTTON FROM 20,130 TYPE 1 ACTION (oDlg:End(),nOpc:=1) ENABLE OF oDlg

   ACTIVATE MSDIALOG oDlg CENTERED
   
   IF nOpc==0
      RETURN " "
   ENDIF
   
   IF !SX5->(DBSEEK(xFilial()+'Y5'+cMaquina))
      Help(" ",1,"EICMAQ")
      LOOP
   ENDIF
   
   IF !SX5->(DBSEEK(xFilial("SX5")+"CE"+cMaquina+cTipo))
      MSGSTOP(STR0048+cTipo+"'.") //STR0048 "Maquina não Cadastrada para Tabela 'CE' Tipo '"
      LOOP
   ELSEIF EMPTY(SX5->X5_DESCRI)
      MSGSTOP(STR0049+cTipo+"'.") //STR0049 "Caminho não preenchido para Tabela 'CE' Tipo '"
      LOOP
   ENDIF
   
   EXIT
ENDDO                         

RETURN ALLTRIM(SX5->X5_DESCRI)


//------------------------------------------------------------------------------------//
//                     FIM DO PROGRAMA EICDI510.PRW
//------------------------------------------------------------------------------------//
                

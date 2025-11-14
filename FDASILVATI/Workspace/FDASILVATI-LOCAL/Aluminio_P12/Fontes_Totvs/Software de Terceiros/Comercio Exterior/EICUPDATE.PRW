//LRS - 28/04/2015 - Arquivo salvo para atualização de datas no TFS
//------------------------------------------------------------------------------------//
//Empresa...: AVERAGE TECNOLOGIA
//Funcao....: EICUODATE()
//Autor.....: Alex Wallauer (AWR)
//Data......: 07 de Janeiro de 2004, 14:00
//Sintaxe...: EICUPDATE() - Padrao
//Uso.......: SIGAEIC
//Versao....: Protheus - 8.11
//------------------------------------------------------------------------------------//
#INCLUDE "EICUPDATE.CH"       

*--------------------------*
User Function EICUPMENU()
*--------------------------*

EICUPDATE("DO_MENU")

RETURN .T.

*------------------------------------*
Function EICUPDATE(cChamada)
*------------------------------------*
PRIVATE lMenu:=(cChamada # NIL .AND. cChamada == "DO_MENU")

DO WHILE .T.

   lGrava:=.T.

   IF lMenu

      lGrava:=MSGYESNO(STR0001)//"Confirma Atualizacao?"

   ENDIF

   IF lGrava 

      lAbortPrint:=.F.

      aEstr:={{"WKCHAMADA","C",02,00 } ,;
              {"WKORIGEM" ,"C",07,00 } ,;
              {"WKDESTINO","C",07,00 } ,;
              {"WKSEEK"   ,"C",100,00} ,;
              {"WKDATA"   ,"C",25,00 }}
             
      cFileTXT:=E_CriaTrab(,aEstr,"Work")

      IF lMenu
         Processa({|| QBG_EXCUTA() },STR0002,,.T.)//"Gravando Dados"
      ELSE
         QBG_EXCUTA()
      ENDIF
   
      IF !lMenu
         UpdInc01(STR0013)//"Finalizando."
      ENDIF
   
      Work->(E_EraseArq(cFileTXT)) 
   
   ENDIF

   EXIT  

ENDDO

Return .T.
*--------------------------------------*
STATIC Function QBG_EXCUTA()
*--------------------------------------*
cFilSWB := xFilial("SWB")
cFilSWA := xFilial("SWA")
cFilSW6 := xFilial("SW6")
cFilEE6 := xFilial("EE6")

DBSELECTAREA("SW6")
DBSELECTAREA("SWB")
DBSELECTAREA("SWA")

SW6->(DBSETORDER(1))
EE6->(DBSETORDER(1))
SWB->(DBSETORDER(1))
SWA->(DBSETORDER(1))
SWA->(DBSEEK(cFilSWA))

nContAlt:=nCont:=0

nTotal:= SWA->(LASTREC()) + SW6->( LASTREC() )
IF lMenu
   oDlgProc:= GetWndDefault()
   ProcRegua(nTotal)
ELSE
   UpdSet01(nTotal+2)
ENDIF

//01 := Desbalanceamento -> chave de origem não encontrada no destino

DO While ! SWA->(Eof()) .AND. cFilSWA  == SWA->WA_FILIAL
    
   IF QBG_IncProc(STR0004+SWA->WA_HAWB)//"Processo: "
      EXIT
   ENDIF

   // EOS - Preenchimento dos campos WB_PO_DI, WB_LINHA, WA_PO_DI e WA_LINHA que foram
   // criados p/ serem utilizados p/ o pagto antecipado. 
   lLoop:=.F.
   IF !SWB->(DBSEEK(cFilSWB+SWA->WA_HAWB))
      QBGGRVLOG("01","SWA","SWB","Filial(SWB).: "+cFilSWB+" Processo: "+SWA->WA_HAWB)
      lLoop:=.T.
   ENDIF
   
   IF !SW6->(DBSEEK(cFilSW6+SWA->WA_HAWB))
      QBGGRVLOG("02","SWA","SW6","Filial(SW6).: "+cFilSW6+" Processo: "+SWA->WA_HAWB)
      lLoop:=.T.
   ENDIF

   IF lLoop
      SWA->(DBSKIP())
      LOOP
   ENDIF

   DO While SWB->(DBSEEK(cFilSWB+SWA->WA_HAWB+" "))
      QBG_Titulo()
      SWB->(RECLOCK("SWB", .F.))    
      SWB->WB_PO_DI := "D"// Esse campo eh do Indice
      SWB->(MSUNLOCK())         
   ENDDO
   
   IF EMPTY(SWA->WA_LINHA)
      nWBSeq := 0
      SWB->(DBSEEK(cFilSWB+SWA->WA_HAWB))
      DO While ! SWB->(Eof()) .AND. cFilSWB == SWB->WB_FILIAL .AND.;
                               SWA->WA_HAWB == SWB->WB_HAWB  
         QBG_Titulo()
         nWBSeq += 1
         SWB->(RECLOCK("SWB", .F.))    
         SWB->WB_LINHA := STRZERO(nWBSeq,4) 
         SWB->(MSUNLOCK())         
         SWB->(DBSkip())
      ENDDO
   
      QBG_Titulo()
      SWA->(RecLock("SWA", .F.))
      SWA->WA_PO_DI := "D"
      SWA->WA_LINHA := nWBSeq
      SWA->(MsUnlock())
   ELSE
      QBGGRVLOG("03","SWA","SWB","Filial(SWA).: "+cFilSWB+" Processo: "+SWA->WA_HAWB+" Linha: "+STRZERO(SWA->WA_LINHA,4))
   ENDIF
   SWA->(Dbskip())
ENDDO               

SW6->(DBSEEK(cFilSW6))

Do While !SW6->( EoF() )  .And.  cFilSW6 == SW6->W6_FILIAL
    
   If QBG_IncProc(STR0004+SW6->W6_HAWB)//"Processo: "
      Exit
   EndIf

   // PLB - Preenchimento dos campos EE6_COD e EE6_VIAGEM
   If !Empty(SW6->W6_IDENTVE)  .And.  !EE6->( DBSeek(cFilEE6+AvKey(SW6->W6_IDENTVE,"EE6_COD")) )
      QBG_Titulo()
      EE6->( RecLock("EE6",.T.) )
      EE6->EE6_FILIAL := cFilEE6
      EE6->EE6_COD    := AvKey(SW6->W6_IDENTVE,"EE6_COD")
      EE6->EE6_VIAGEM := "..."
      EE6->( MSUnLock() )
   EndIf

   SW6->( DBSkip() )
EndDo

IF lMenu
   IncProc(STR0005)//"Gravando Arquivo QBGLOG.DBF no dir. dos SX's, Aguarde..."
ELSE
   UpdInc01(STR0005)//"Gravando Arquivo QBGLOG.DBF no dir. dos SX's, Aguarde..."
ENDIF

DBSELECTAREA("Work")
COPY TO QBGLOG

IF lMenu
   MSGINFO(STR0006)//"Atualizacao Concluida com Sucesso"
ELSE
   UpdInc01(STR0007+ALLTRIM(STR(nContAlt,13,0)))//"Registros Processados: "
ENDIF


SW9->(DBSETORDER(1))
SWB->(DBSETORDER(1))

RETURN .T.
*--------------------------------------*
STATIC FUNCTION QBG_Titulo()
*--------------------------------------*
IF lMenu
   nContAlt++
   oDlgProc:SetText(STR0007+ALLTRIM(STR(nContAlt,13,0)))//"Registros Processados: "
ENDIF

RETURN .T.

*--------------------------------------*
STATIC FUNCTION QBG_IncProc(cMsg)
*--------------------------------------*
nCont++
IF lMenu
   IncProc(ALLTRIM(ALLTRIM(STR(nCont,12,0)))+' / '+ALLTRIM(STR(nTotal,12,0))+" - "+cMsg)
ELSE
   UpdInc01(ALLTRIM(ALLTRIM(STR(nCont,12,0)))+' / '+ALLTRIM(STR(nTotal,12,0))+" - "+cMsg)
ENDIF

IF lAbortPrint .AND. lMenu
   lAbortPrint:=.F.
   RETURN MSGNOYES(STR0008)//"Confirma Cancelamento?"
ENDIF

RETURN .F.

*--------------------------------------------------------------*
STATIC Function QBGGRVLOG(cChamada,cOrigem,cDestino,cSeek)
*--------------------------------------------------------------*
Work->(DBAPPEND())
Work->WKCHAMADA:=cChamada
Work->WKORIGEM :=cOrigem
Work->WKDESTINO:=cDestino
Work->WKSEEK   :=cSeek
IF !lMenu
   UpdEventLog(65,{"EICUPDATE",STR0009+cChamada+;//"Chamada: "
                               STR0010+cOrigem +;//" - Origem: "
                               STR0011+cDestino+;//" - Destino: "
                               STR0012+cSeek} )  //" - Chave: "
ENDIF

RETURN .F.


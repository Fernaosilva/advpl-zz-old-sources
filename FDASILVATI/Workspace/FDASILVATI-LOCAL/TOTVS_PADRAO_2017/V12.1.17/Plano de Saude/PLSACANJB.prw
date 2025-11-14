#include "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "plsacanjb.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVSCAN ³ Autor ³ Renan Martins    ³ Data ³ 14/09/2015    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Execução genéruica de cancelamento de protocolos           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±³ *cAlias - Alias da tabela / aStatus - Status que deseja buscar na ta-  ±±±
±±³ bela(cAlias)                                                           ±±±
±±³ *cAliCpo - Nome do campo da tabela que possui o status                  ±±±
±±³ *cDataCpo - Nome do campo da tabela que possui o campo data para veri- ±±±
±±³ ficação                                                                ±±±
±±³ *cStatDs - Status desejado após a atualização                          ±±±
±±³ *cMotCpo - Campo de descrição do motivo de cancelamento                ±±±
±±³ *cCodF3 - Se a tabela possui campo F3 que necessita de preenchimento   ±±±
±±³ (motivo padrão),indique o valor que deve ser preenchido.               ±±±
±±³ *cCodMotCpo - Se a tabela possui campo F3 que necessita de preenchimento±±±
±±³ (motivo padrão), indique o nome do campo                               ±±±  
±±³ *cMsgObs - Informe a mensagem que deve ser salva no campo cMotCpo      ±±±
±±³ (motivo padrão),indique o valor que deve ser preenchido.               ±±±
±±³ *cNomParam - Se a quantidade de dias vier de um parâmetro qualquer,    ±±±
±±³ informe o nome deste parâmetro                                         ±±±
±±³ *cDatCanc - Se possuir, informe o campo em que deve ser salvo a data   ±±±
±±³ cancelamento (data do JOB)                                             ±±±
±±³ SEMPRE QUE FOR NOME DO CAMPO, PASSAR COM O UNDERLINE (ex: _DATACC)     ±±±  
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVSCAN(cAlias, aStatus, cAliCpo, cDataCpo, cStatDs, cMotCpo, cCodF3, cCodMotCpo, cMsgObs, cNomParam, cDatCanc)
LOCAL nQuantD	  	:= IIF ( Empty(cNomParam), SuperGetMv("MV_PRACAN",.F., 15), SuperGetMv(cNomParam, .F., 15) )
LOCAL nI		  	:= 0
LOCAL cStrStat	:= ""
LOCAL aDados		:= {}
Default cAlias  	:= "BOW" 
Default aStatus 	:= {"A","B"}  //A- Solicitação não concluída / B- Aguardando informação beneficiário 
Default cAliCpo 	:= "_STATUS" 
Default cDataCpo	:= "_DTDIGI"
Default cStatDs	:= "D"
dEFAULT cDatCanc	:= ""

For nI := 1 TO Len(aStatus) 
  cStrStat += aStatus[nI] + ","
Next

cStrStat := SUBSTR(cStrStat,0,Len(cStrStat)-1) 

(cAlias)->(DbSelectArea(cAlias))
(cAlias)->(DbGoTop())

  While !(cAlias)->(EOF())    
    IF( (cAlias)->&(cAlias+cAliCpo) $ cStrStat)    //Verifico se o campo escolhido contêm alguns dos status passados
      IF ( !((calias)->&(cAlias+cDataCpo) + nQuantD) >= dDataBase)  
        (cAlias)->(RecLock(cAlias),.F.)
        (cAlias)->&(cAlias+cAliCpo) := cStatDs
        IIF( !(Empty(cMotCpo)), (cAlias)->&(cAlias+cMotCpo) := IIF (Empty(cMsgObs),STR0001, cMsgObs), "")
        IIF( !(Empty(cCodF3) .AND. !(Empty(cCodMotCpo))),  (cAlias)->&(cAlias+cCodMotCpo) := cCodF3, "")  
        IIF( cAlias == "BOW", (cAlias)->&(cAlias+"_DTCANC") := dDataBase, IIF ( !(Empty(cDatCanc)), (cAlias)->&(cAlias+cDatCanc) := dDataBase, "") )
        (cAlias)->(MsUnLock())
      ENDIF
    ENDIF
  (cAlias)->(DbSkip())  
  ENDDO  
     
(cAlias)->(DbCloseArea())  
        
Return



Function PLSVSCJB(aJob)
Local cCodEm  := aJob[9]
Local cCodFil  := aJob[10]

RpcSetEnv( cCodEm, cCodFil , , ,'PLS', , )

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Execução da Tarefa de cancelamento de guias conforme status" , 0, 0, {})
 
PLSVSCAN (aJob[1],aJob[2],aJob[3],aJob[4],aJob[5],aJob[6],aJob[7],aJob[8])

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Execução Finalizada!" , 0, 0, {})
 
Return()


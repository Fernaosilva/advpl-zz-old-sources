#include "rwmake.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ACESB8   ณ Autor ณ  Wilson Keller        ณ Data ณ02/10/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ ACERTA INVENTARIO                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para Hospital SANTANA                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ACESB8() 
Private oLeTxt
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 200,1 TO 410,410 DIALOG oLeTxt TITLE OemToAnsi("Acerto LOTES")
@ 02,10 TO 080,200
@ 10,018 Say " Este programa compara o arquivo de saldo por lote <SB8> e o de "
@ 18,018 Say " inventario <SB7> gerando lancamentos com quantidade ZERO."
@ 26,018 Say " Verifica se os lotes existem no inventario, caso nao existam"
@ 34,018 Say " faz um lancamento zerando (SB7)"
@ 52,018 Say " Especifico para Hospital Santana "
@ 70,098 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 70,128 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)
Activate Dialog oLeTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OKLETXT  บ Autor ณ W.Keller           บ Data ณ  13/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao chamada pelo botao OK na tela inicial de processamenบฑฑ
ฑฑบ          ณ to. Executa a leitura do arquivo texto.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OkLeTxt
//Declara็ใo das Variแveis    
_cARQUIVO := "LOGINV.TXT"
nHdl     := fCreate(_cARQUIVO)
cFim     := CHR(13)+CHR(10)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa({|| RunCont() },"Processando...")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ RUNCONT  บ Autor ณ W.Keller           บ Data ณ  13/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunCont
// Inicia a  gravacao do arq. de LOG. grava a data e hora inicial do processamento 
cLin := "Microsiga Software S/A      Log. com os LOTES nao encontrados no SB7        Dia: "+DtoC(Date())+" as "+Time()
cLin := cLin+cFim
If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   MsgAlert("Ocorreu um erro na gravao do arquivo "+_cArquivo+", Tente Novamente !")
   Return
Endif
_CONT   :=0          
_Gravado:=0
dbSelectArea("SB8")                          
DbSetOrder(6)
DbGoTop()                                               
ProcRegua(RECCOUNT()) // Numero de registros a processar
Do While !eof()                                         
   _CONT:=_CONT+1
   IncProc("Lendo SB8...."+STRZERO(_CONT,6)+" DE "+STRZERO(RECCOUNT(),6))
   dbSelectArea("SB1")                          
   DbSetOrder(1)  
   DbSeek(xFilial("SB1")+SB8->B8_PRODUTO)
   DbSelectArea("SB7")                        
   DbSetOrder(2)
   If !DbSeek(xfilial("SB7")+Space(6)+SB8->B8_LOTECTL) .and. SB8->B8_SALDO<>0 ;
       .and. SB1->B1_GRUPO <="0001" // Somente Medicamentos
      _Gravado:=_Gravado+1
      _cTexto1:="Produto : "+SB8->B8_PRODUTO
      _cTexto2:=" Lote nao encontrado :- "+SB8->B8_LOTECTL+" Quant.: "+Alltrim(str(SB8->B8_SALDO))
      Geralog()        
   Endif                                     
   dbSelectArea("SB8")                          
   DbSkip()
Enddo  
// FIM .............................................................................
// F I N A L I Z A   ARQUIVO DE    L O G
cLin := "FINALIZADO as "+Time()+" com um total de Itens a serem gravados: "+StrZero(_Gravado,6)+" de um total: "+STRZERO(RECCOUNT(),6)
cLin := cLin+cFim
If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   MsgAlert("Ocorreu um erro na gravao do arquivo "+_cArquivo+", Tente Novamente !")
   Return
Endif
fClose(nHdl)
AtuSB7()
Return

Static Function Geralog()
cLin := _cTexto1+_cTexto2
cLin := cLin+cFim
If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   MsgAlert("Ocorreu um erro na gravao do arquivo "+_cArquivo+", Tente Novamente !")
Endif
Return



Static Function AtuSB7
Private oLeATU
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 200,1 TO 410,410 DIALOG oLeATU TITLE OemToAnsi("ATUALIZA     S B 7    ??")
@ 02,10 TO 080,200
@ 10,018 Say " VERIFIQUE O ARQUIVO DE LOGINV.TXT NO DIRETORIO SIGAADV"
@ 18,018 Say " Caso exista algum tipo de ocorrencia SAIA< X > e CORRIJA."
@ 34,018 Say " O programa ira atualizar os ARQs e NAO podera ser mais executado"
@ 52,018 Say " Especifico para Hospital Santana "
@ 70,098 BMPBUTTON TYPE 01 ACTION OkLeATU()
@ 70,128 BMPBUTTON TYPE 02 ACTION Close(oLeATU)
Activate Dialog oLeATU Centered
Return
 
Static Function OkLeATU
Processa({|| AtuARQS() },"Processando...")
Return

Static Function AtuARQS
// INICIO DA GRAVACAO..............................................................
dbSelectArea("SB8")
DbSetOrder(6)           
DbGoTop()
ProcRegua(RECCOUNT()) // Numero de registros a processar
_Gravado:=0
Do While !eof()
   IncProc("Atualizando SB7.............." +StrZero(_Gravado,6))
   dbSelectArea("SB1")                          
   DbSetOrder(1)  
   DbSeek(xFilial("SB1")+SB8->B8_PRODUTO)
   DbSelectArea("SB7")                        
   DbSetOrder(2)
   If !DbSeek(xfilial("SB7")+Space(6)+SB8->B8_LOTECTL) .and. SB8->B8_SALDO<>0 ;
       .and. SB1->B1_GRUPO <="0001" // Somente Medicamentos
/*   dbSelectArea("SB7")                          
   DbSetOrder(2)
   If !DbSeek(xFilial("SB7")+space(6)+SB8->B8_LOTECTL) .and. SB8->B8_SALDO<>0
      .and. SB1->B1_GRUPO <="0002";    // Somente Medicamentos
      .and. SB7->B7_DATA == DDATABASE  // Somente da mesma data de processamento*/
      _Gravado:=_Gravado+1
      Reclock("SB7",.T.)                                
      SB7->B7_FILIAL  := xFilial("SB7")
      SB7->B7_COD     := SB8->B8_PRODUTO
      SB7->B7_LOCAL   := SB8->B8_LOCAL
      SB7->B7_TIPO    := SB1->B1_TIPO
      SB7->B7_DOC     := "AU"+STRZERO(DAY(DDATABASE),2)+STRZERO(MONTH(DDATABASE),2)
      SB7->B7_QUANT   := 0
      SB7->B7_DATA    := DDATABASE
      SB7->B7_LOTECTL := SB8->B8_LOTECTL
      SB7->B7_DTVALID := SB8->B8_DTVALID      
      MsUnlock()      
   Endif
   DbSelectArea("SB8")  
   DbSkip()
Enddo  
Return

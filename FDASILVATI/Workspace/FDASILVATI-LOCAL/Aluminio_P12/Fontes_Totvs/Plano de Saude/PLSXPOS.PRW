#INCLUDE "plsxpos.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "TBICONN.CH"

/*/
Convencoes Utilizadas no Preenchimento dos Campos do Sistema PTU:
    O Conteudo dos campos sao entendidos tempo de execucao.
    	Exemplo:
    		"Time()" -> Este conteudo ira colocar a Hora do sistema.
    		
    Existe uma variavel do PTU para ser utilizada quando esta sendo recebido um arquivo
    a variavel: XPTU, ela, em tempo de execucao e alterada pelo valor correspondente ao 
    campo que veio no arquivo.
    
    Para arquivos de resposta exsite um modelo que ajudar na criacao:
   	Para campos que continuam com o mesmo valor, coloque no conteudo "=", o sistema automaticamente pega o valor
   	do arquivo de pedido, quando colocamos "=<Codigo do Campo>",o campo indicado que sera enviado.


	Ainda para arquivos de resposta existe um vetor que retorna o resultado da 3cao
	Sendo o seguinte: 
		aRetPTU[1]    = Autorizado (Codigo se autorizado ou Recusado)
		aRetPTU[2]    = Numero da Autorizacao
		aRetPTU[3]    = Data de Validade
		aRetPTU[4][1] = Codigo da Mensagem de Erro
		aRetPTU[4][2] = Descricao da Mensagem de Erro
		aRetPTU[5]    = Nome do Usuario
		aRetPTU[6]    = Tipo do Usuario (Juridico ou Fisico)
		aRetPTU[7]    = Tipo de Padrao de Internacao
        aRetPTU[8]    = Quantidade de dias de acomodacao autorizado 
        aRetPTU[9]    = Quantidade de dias de UTI autorizado
        

    **Este vetor pode ser Usado para preencher os campo de Resposta**
	**Este vetor pode ser usado tanto para comunicao simples o mestre detalhe**	
/*/

Static oPOS
Static aPOS := {}
Static lSai := .T.
Static oButIni
Static oButCan

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSPOS  ³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Gerenciador de P.O.S.                                      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSPOS()                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³17.07.2002³ xxxx ³ Tulio Cesar ³ Pequenos ajustes                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsPos()
Local nPosSimult := 5
Local aStatus    := {STR0001,STR0002} //"Liberado"###"Processando"
Local nI                                                
Local cDirIn     := AllTrim(GETMV("MV_PLSPOSI"))
Local cDirOut    := AllTrim(GETMV("MV_PLSPOSO"))
Local cCamIn     := PadR(cDirIn,30)
Local cCamOut    := PadR(cDirOut,30)

aPos := {}
For nI := 1 to nPosSimult
   aadd(aPos,{nI,Space(20),1})
Next

DEFINE MSDIALOG oDlg TITLE STR0003 FROM 008.2,010.3 TO 034.4,090.3 //"Gerenciador de P.O.S."
   @ 007,005 Say STR0004 PIXEL //"Caminho Entrada "
   @ 007,150 Say STR0005   PIXEL //"Caminho Saida "
   @ 005,050 Get cCamIn  Picture "@!" PIXEL Size 80,10 When lSai
   @ 005,200 Get cCamOut Picture "@!" PIXEL Size 80,10 When lSai

   @ 20,00 LISTBOX oPos FIELDS HEADER "P.O.S.",STR0006,STR0007 FIELDSIZES 030,140,040 SIZE 315,148 OF oDlg PIXEL //"Descricao"###"Status"

   oPos:SetArray(aPos)
   oPos:bLine      := {|| {StrZero(aPos[oPos:nAt,1],3),aPos[oPos:nAt,2],aStatus[aPos[oPos:nAt,3]] }}
   oPos:bLDblClick := {||.t.}
   oPos:bChange    := {||.t.}

   @ 170,010 BUTTON oButIni PROMPT STR0008     SIZE 35,13 PIXEL ACTION (lSai:=.F.,ProcPOS(cCamIn,cCamOut)) OF oDlg //"&Iniciar"
   @ 170,010 BUTTON oButCan PROMPT STR0009    SIZE 35,13 PIXEL ACTION (oButIni:Show(),oButCan:Hide(),lSai:=.T.) OF oDlg //"&Cancelar"
   oButCan:Hide()

ACTIVATE MSDIALOG oDlg CENTERED

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ProcPOS ³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica solicitacoes de POS e efetua o processamento      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSPOS(cCamIn,cCamOut)                                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cCamIn - Caminho de entrada de dados do POS                ³±±±
±±³          ³ cCamOut- Caminho de saida de dados do POS                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcPOS(cCamIn,cCamOut)
Local nI

// se estiver faltando a "\" no final do caminho sera incluido
cCamIn  := AllTrim(cCamIn)+If(SubStr(cCamIn,len(cCamIn),1)#"\","\","")
cCamOut := AllTrim(cCamOut)+If(SubStr(cCamOut,len(cCamOut),1)#"\","\","")
oButIni:Hide()
oButCan:Show()
While !lSai
   ProcessMessage()
   aDir := Directory(AllTrim(cCamIn)+"*.*")
   If Len(aDir) > 0
      For nI := 1 to len(aDir)
         //PLSTrata(cCamIn,AllTrim(aDir[nI,1]),cCamOut)
         ConOut(STR0010) //"Inicio"
         StartJob("PLSTrata",GetEnvServer(),.F.,{cCamIn,AllTrim(aDir[nI,1]),cCamOut})
         Sleep(50)   
         ConOut(STR0011) //"Fim"
      Next
   Else
      If ChkPOS(cCamOut)
         oPOS:Refresh()
      EndIf
      Sleep(100)
   EndIf
EndDo   
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTrata³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Faz o tratamento da solicitacao do POS                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ Trata(cCamIn,cArq,cCamOut)                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cCamIn - Caminho de entrada de dados do POS                ³±±±
±±³          ³ cArq   - Arquivo de solicitacao do POS                     ³±±±
±±³          ³ cCamOut- Caminho de saida de dados do POS                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Function PLSTrata(cCamIn,cArq,cCamOut)
Function PLSTrata(aPar)
Local cCamIn  := aPar[1]
Local cArq    := aPar[2]
Local cCamOut := aPar[3]
Local nNumPOS

PREPARE ENVIRONMENT Empresa "01" FILIAL "01"

nNumPOS := LockPOS(cCamOut)
If nNumPOS > 0
   aPOS[nNumPOS,2] := PadR(cCamIn+cArq,Len(aPOS[nNumPOS,2]))
   oPOS:Refresh()
   TrataPos (nNumPOS,cCamIn,cCamOut,cArq)
   //StartJob("Tratapos",GetEnvServer(),.F.,{nNumPOS,cCamIn,cCamOut,cArq})
   oPOS:Refresh()
Else
   ChkPOS(cCamOut)
EndIf   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ LockPOS ³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Aloca um numero  da solicitacao do POS                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ LockPOS(cCamOut)                                           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cCamOut- Caminho de saida de dados do POS                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LockPOS(cCamOut)
Local nNumPOS
nNumPOS := aScan(aPOS,{|x|x[3]==1})
If nNumPOS > 0
   FErase(cCamOut+"POS"+StrZero(nNumPOS,5)+".PRO")  // apaga arquivo de processo
   aPOS[nNumPOS,3] := 2
EndIf   
Return nNumPOS


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ChkPOS  ³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica todos os POSs em processamento e atualiza         ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ ChkPOS(cCamOut)                                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cCamOut- Caminho de saida de dados do POS                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkPOS(cCamOut)
Local lRet := .F.
Local cArqPro
Local aDir,nI
Local nNumPOS

aDir := Directory(AllTrim(cCamOut)+"*.PRO")
For nI := 1 to Len(aDir)
   cArqPro := aDir[nI,1]
   If fErase(cCamOut+cArqPro) # -1
      nNumPOS := Val(SubStr(cArqPro,4,5))
      If nNumPOS > 0 .and. nNumPOS <= Len(aPOS)
         aPOS[nNumPOS,2] := Space(Len(aPOS[nNumPOS,2]))
         aPOS[nNumPOS,3] := 1 // coloca STATUS de liberado
         lRet := .T.
      EndIf   
   EndIf
Next

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ TrataPOS³ Autor ³ Eduardo Motta          ³ Data ³ 23.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Avalia solicitacao do POS efetuando o retorno para o POS   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ TrataPOS(cEmp,cFil,nNumPOS,cCamIn,cCamOut,cArq)            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cEmp       - Empresa                                       ³±±±
±±³          ³ cFil       - Filial                                        ³±±±
±±³          ³ nNumPOS    - Numero do POS identificado pela funcao LOCKPOS³±±±
±±³          ³ cCamIn     - Caminho de entrada de dados do POS            ³±±±
±±³          ³ cCamOut    - Caminho de saida de dados do POS              ³±±±
±±³          ³ cArq       - Arquivo de solicitacao do POS                 ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Function TrataPOS(aPar)
Function TrataPos (nNumPOS,cCamIn,cCamOut,cArq)
//LOCAL cEmp    := aPar[1]
//LOCAL cFil    := aPar[2]
//LOCAL nNumPOS := aPar[3]
//LOCAL cCamIn  := aPar[4]
//LOCAL cCamOut := aPar[5]
//LOCAL cArq    := aPar[6]
Local nNumMens
Local nHdl
Local cArqPro := "POS"+StrZero(nNumPOS,5)+".PRO"
Local cPedido  //Grava os Campos para a Autorizacao
Local cValorCampo                               
Local aCodigoTrans  := {}


Private aVetDetalhe := {}
Private aMensLivres := {}
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Abre arquivos que serao utilizados pela JOB...                      ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RpcSetEnv ( "01", "01", "", "","","", {"BU1","BU2","BU3","BUJ","BUS","BU6"} )       


//FCopy  (cCamIn+cArq,cCamOut+Substr(cArq,1,8)+".XXX")
FRename(cCamIn+cArq,cCamOut+cArqPro) // Renomeia arquivo para depois efetuar o tratamento
nHdl := FOpen(cCamOut+cArqPro,2)     // Abre o arquivo para processar (este arquivo deve ficar aberto ate' o fim do processo)

// INICIO - neste bloco deve estar todo o processamento do pedido do POS
//ConOut("POS "+StrZero(nNumPOS,5)+" INICIADO.")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria estrutura em area de trabalho para importar arquivo                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStruc := {}
aadd(aStruc,{"CAMPO","C",200,0})
PRIVATE cTrbPos := CriaTrab(aStruc,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de trabalho da importacao do arquivo texto...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTrbPos := CriaTrab(aStruc,.T.)
DbUseArea(.T.,,cTrbPos,"TrbPos",.T.)
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o arquivo com os dados...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TrbPos")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Joga arquivo em area de trabalho...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Append From &(cCamOut+cArqPro) SDF

TRBPOS->(DbGoTop())    
            
 if TRBPOS->(EOF()) 
    TRBPOS->(DbCloseArea())
    //ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
    FClose(nHdl)  // fecha arquivo de processamento
    Return                                                               
 Endif

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Pesquisa o numero da transacao que esta dentro do arquivo...        ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 aCodigoTrans := PLSUPCLAY(PLSUTipTra(TRBPOS->CAMPO),1)
                
 if Empty(aCodigoTrans)
      ConOut(STR0012 + PLSUTipTra(TRBPOS->CAMPO)) //"Transacao Nao Configurada - "
      TRBPOS->(DbCloseArea())
      ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 endif
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Pesquiso os Campos do Cabecalho..                                   ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 BU6->(DbSetOrder(2))
 If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
      ConOut(STR0014 + aCodigoTrans[1]) //"Campos do Layout nao configurados corretamente "
      TRBPOS->(DbCloseArea())
      ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 endif         

 cPedido := "" 
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Faco enquanto nao for final do arquivo e for no layout escolhido pela ordem Seq da autorizacao... ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1])

       BU2->(DbSetOrder(1))
       
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Pesquiso o Campo no cadastro de campos...                           ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BU2->(DbSetOrder(1))
       If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
            ConOut(STR0015) //"Campo nao cadastrado"
            TRBPOS->(DbCloseArea())            
            ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                                    

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifico se existe um conteudo especifico para este campo...        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      if ! Empty(BU6->BU6_CONTEP)
         cValorCampo := BU6->BU6_CONTEP
      Else
         cValorCampo := BU2->BU2_CONTSP
      endif

       
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Pesquiso o Tipo do Campo na tabela de tipos de dados...             ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BU3->(DbSetOrder(1))
       If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
            ConOut(STR0016) //"Tipo de dados nao cadastrado"
            TRBPOS->(DbCloseArea())
            ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                               
                                                   

       cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
       cPedido += "'"+PLSUGerVal(cValorCampo,cTemp)+"',"
       BU6->(DbSkip())
 Enddo

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifico se o layout e uma 3 perna...                               ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  if aCodigoTrans[2] == "3"
      cPedido := Substr(cPedido,1,Len(cPedido)-1) //Tiro a Ultima Virgula   
      cExec := "PLSUACanc(" + cPedido + ")"
      ConOut(STR0017) //"Terceira Perna Concluida"
      TRBPOS->(DbCloseArea())
      ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
      FClose(nHdl)  // fecha arquivo de processamento
      Return
  Endif
      
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifico se o Layout e Detalhe...                                   ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  if aCodigoTrans[2] == "2"
    BU6->(DbSetOrder(4))
    If BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+aCodigoTrans[3]))
       BU2->(DbSetOrder(1))
       If BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
           nQtdDet := Val(PLSUGerVal(cValorCampo,Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)))
       Endif
   Else
     nQtdDet := 999999       
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pulo para o Proximo Registro que ja e Detalhe...	     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   TRBPOS->(DbSkip())
   BU6->(DbSetOrder(3))  
   
   //Variaveis Temporarias
   I := 1                                                                                                
   aVetTemp := {}
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Faco enquanto nao for final do arquivo e for no layout escolhid o pela ordem Seq da autorizacao... ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While !TRBPOS->(EOF()) .AND. I <= nQtdDet
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Pesquiso o primeiro campo Detalhe...	                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
          ConOut(STR0018+aCodigoTrans[1]) //"Campo nao encontrado da Transacao: "
          TRBPOS->(DbCloseArea())
          ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
          FClose(nHdl)  // fecha arquivo de processamento
          Return
       endif 

      While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1])
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³ Pesquiso o Campo no cadastro de campos...                           ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           BU2->(DbSetOrder(1))
           If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
               ConOut(STR0019 +BU6->BU6_CODCAM) //"Campo nao cadastrado - "
               TRBPOS->(DbCloseArea())
               ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
               FClose(nHdl)  // fecha arquivo de processamento
               Return
           Endif                               
       
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Verifico se existe um conteudo especifico para este campo...        ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          if ! Empty(BU6->BU6_CONTEP)
             cValorCampo := BU6->BU6_CONTEP
          Else
             cValorCampo := BU2->BU2_CONTSP
          endif

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³ Pesquiso o Tipo do Campo na tabela de tipos de dados...             ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           BU3->(DbSetOrder(1))
           If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
               ConOut(STR0020+BU2->BU2_TIPO) //"Tipo de dados nao cadastrado - "
               TRBPOS->(DbCloseArea())
               ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
               FClose(nHdl)  // fecha arquivo de processamento
               Return
           Endif                                                                                             
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³ Guardo os dados do Procedimento em um vetor...                      ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           aadd(aVetTemp,PLSUGerVal(cValorCampo,Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH),I)) 
           BU6->(DbSkip())
      Enddo                    
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Guardo os vetores de Procedimentos dentro de outro vetor...         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aadd(aVetDetalhe,aVetTemp)
      aVetTemp := {}
      I++
      TRBPOS->(DbSkip())
   EndDo

  Endif 
 
  
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciono no Primeiro Registro do Detalhe do Layout                 ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BU6->(DbSetOrder(1))
  If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
     ConOut(STR0014 + aCodigoTrans[1]) //"Campos do Layout nao configurados corretamente "
     TRBPOS->(DbCloseArea())
     ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
     FClose(nHdl)  // fecha arquivo de processamento
     Return
  Endif
                                                
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifico se devo fazer alguma instrucao lendo outros campos...      ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) 

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Posiciono no Campo                                                  ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BU2->(DbSetOrder(1))
       If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
            ConOut(STR0019 +BU6->BU6_CODCAM) //"Campo nao cadastrado - "
            TRBPOS->(DbCloseArea())
            ConOut("POS "+StrZero(nNumPOS,5)+STR0013) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                               
       
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifico se existe um conteudo especifico para este campo...        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      if ! Empty(BU6->BU6_CONTEP)
         cValorCampo := BU6->BU6_CONTEP
      Else
         cValorCampo := BU2->BU2_CONTSP
      endif

            
       if Empty(BU6->BU6_SEQAUT) .And. Empty(BU6->BU6_SEQAUT)
          if ! Empty(cValorCampo)
             PLSUExec (cValorCampo,Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH))     
          Endif    
       Endif
       BU6->(DbSkip())
  EndDo

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Peco a Autorizacao .....    									     ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 cPedido := Substr(cPedido,1,Len(cPedido)-1) //Tiro a Ultima Virgula
 cLinha  := "Autoriza (aVetDetalhes,{"+cPedido+"})"

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Verifica se existe mensagens Livres...                              ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 cMensLivres := ""
 if Len(aMensLivres) = 0 
    aAut := &cLinha    
 Else          
   aDet:= {}
   aadd (aDet,{"03",{"",""}})
   if aCodigoTrans[2] == "2"
     aAut  := {"0000000000","00000000",aDet,STR0021,"F","E","01","01"}  //"EM ANALISE"
   Else
     aAut  := {"03","0000000000","00000000",{"",""},STR0021,"F","E","01","01"} //"EM ANALISE"
   Endif      
   nNumMens := 1
   For nNumMens := 1 to Len(aMensLivres)
      cMensLivres += aMensLivre[nNumMens]
   Next NumMens
   
 Endif   
 
 TRBPOS->(DBGOTOP())  //Vai para o Cabecalho pegar informacoes do arquivo

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Salvo um Registro de Log de Transacao...                            ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 BUS->(RecLock("BUS",.T.))
 BUS->BUS_FILIAL  := xFilial("BUS")
 BUS->BUS_CODORI  := SubStr(cArq,11,3)
 BUS->BUS_NUMTRA  := SubStr(cArq,1,9)
 BUS->BUS_NOMARQ  := cArq
 BUS->BUS_DATA    := Date()
 BUS->BUS_HORA    := Time() 
 BUS->BUS_TIPTRA  := PLSUTipTra(TRBPOS->CAMPO)                       
 BUS->BUS_STATUS  := iif(aCodigoTrans[2] == "1",aAut[1],aAut[3][1][1])
 BUS->BUS_MENSLV  := cMensLivres 
 BUS->(MSUNLOCK())
 
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Localizo a Transacao de Resposta...                                 ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 BUT->(DbSetOrder(1))
 If ! BUT->(MsSeek(xFilial("BUT")+PLSUTipTra(TRBPOS->CAMPO)))
      ConOut(STR0022+PLSUTipTra(TRBPOS->CAMPO)) //"Nao foi Localizada transacao de resposta para: "
      TRBPOS->(DbCloseArea())
      ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 Endif                                                                                             

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Chamo a funcao de resposta...                                       ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 PlsuRespPos(BUT->BUT_CODRES,PLSUTipTra(TRBPOS->CAMPO),aAut,cCamOut+cArq)
 
 TRBPOS->(DbCloseArea())

 //ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
 // FIM
 FClose(nHdl)  // fecha arquivo de processamento

Return        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ RespPos ³ Autor ³ Antonio de Padua Cunha ³ Data ³ 02.06.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Cria o arquivo de Retorno para o POS                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ RespPos(cTrans,cTransPed,cCabArq,aRetAut)                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Parametros³ cTrans     - Codigo Transacao de Resposta                  ³±±±
±±³          ³ cTransPed  - Codigo da Transacao do Pedido                 ³±±±
±±³          ³ aRetAut    - Vetor do Retorno da Autorizacao               ³±±±
±±³          ³ cNomArq    - Nome do arquivo de Saida                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsuRespPos(cTrans,cTransPed,aRetAut,cNomArq)
Local i
Local nNumBU6
Local nOrdBU6
Local cLinha
Local cValorCampo

Private aRetPTU

  cLinha := ""  
  cValorCampo := ""
 
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Crio uma area para gravar os dados antes de exportar para um arquivo.. ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  PRIVATE aStruc  := {}
  aadd(aStruc,{"LINHA","C",400,0})
  PRIVATE cTrb    := CriaTrab(aStruc,.T.)
  DbUseArea(.T.,,cTrb,"Dados",.T.)
 
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Pesquisa o numero da transacao que esta dentro do arquivo...        ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  aCodigoTrans := PLSUPCLAY(cTrans,1)
  aCdTrRequisi := PLSUPCLAY(cTransPed,1)

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Gravo o vetor de autorizacao num vetor padrao usado tanto para simples como mestre/detalhe... ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  if aCodigoTrans[2] == "2" 
     aRetPTU  := {aRetAut[3][1][1],aRetAut[1],aRetAut[2],aRetAut[3][1][2],aRetAut[4],aRetAut[5],aRetAut[6],aRetAut[7],aRetAut[8]}
  Else   
     aRetPTU := aRetAut
  Endif   
  
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Pesquiso todos campos de resposta para ver se existe algum igual    ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BU6->(DbSetOrder(1))
  If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
     DADOS->(DBCLoseArea())
     Return
  Endif
                                                
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Preencho o cabecalho do arquivo...                                  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) .And. (BU6->BU6_SEQUEN < "900")
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Pesquiso o Campo para saber os valores dele...                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BU2->(DbSetOrder(1))
      If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
         DADOS->(DBCLoseArea())
         Return
      Endif        
      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifico se existe um conteudo especifico para este campo...        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      if ! Empty(BU6->BU6_CONTEP)
         cValorCampo := BU6->BU6_CONTEP
      Else
         cValorCampo := BU2->BU2_CONTSR
      endif
         
      cTemp := ""
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se o Conteudo da resposta tiver setado como = o sistema busca o conteudo do pedido... ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      if AllTrim(cValorCampo) == "=" .OR. Empty(cValorCampo) 
          nOrdBU6 := BU6->(IndexOrd())
          nNumBU6 := BU6->(Recno())
          BU6->(DbSetOrder(4))
          If BU6->(MsSeek(xFilial("BU6")+aCdTrRequisi[1]+BU6->BU6_CODCAM))
              cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
          Else
              Space(BU2->BU2_TAMANH)
          Endif                                                   
          BU6->(DbGoTo(nNumBU6))
          BU6->(DbSetOrder(nOrdBU6))
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Pode ser igual a outro campo...                                     ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Elseif Substr(cValorCampo,1,1) == "="
             nOrdBU6 := BU6->(IndexOrd())
             nNumBU6 := BU6->(Recno())
             BU6->(DbSetOrder(4))
             If BU6->(MsSeek(xFilial("BU6")+aCdTrRequisi[1]+Substr(cValorCampo,2,6)))
                cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
             Endif       
             BU6->(DbGoTo(nNumBU6))
             BU6->(DbSetOrder(nOrdBU6))
      Else    
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Caso nao tenha = entao executa a macro...                           ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          cTemp := PLSUPegVal(cValorCampo)
      Endif                                        
      
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Pesquiso se devo alterar o Conteudo do Campo de Acordo com as tabelas... |
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BU5->(DbSetOrder(1))
       If BU5->(MsSeek(xFilial("BU3")+BU6->BU6_CODCAM+cTemp))
            cTemp := BU5->BU5_VLRPTU
       Endif                               

      
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Pesquiso o Tipo do Campo na tabela de tipos de dados...             ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BU3->(DbSetOrder(1))
       If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
            ConOut(STR0016) //"Tipo de dados nao cadastrado"
            DADOS->(DBCLoseArea())
            Return
       Endif                               

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Ajusta o Tamanho do campo no arquivo...                             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      if (Len(iif(Empty(cTemp)," ",cTemp)) > BU2->BU2_TAMANH) // Se o Resultado e maior que o campo Cadastrado
          cTemp := Substr(cTemp,1,BU2->BU2_TAMANH) //Pego somente o numero de caracteres cadastrados
      Elseif Len(iif(Empty(cTemp)," ",cTemp)) < BU2->BU2_TAMANH .OR. Empty(cTemp) //Se for menor
          if (BU3->BU3_FORMAT $ "9") // E o tipo for numerico:
             cTemp := Replicate("0",BU2->BU2_TAMANH-Len(iif(Empty(cTemp),"0",cTemp)))+iif(Empty(cTemp),"0",cTemp) //Coloco Zeros a Esquerda
          Elseif (BU3->BU3_FORMAT = "@!") .OR. Empty(cTemp) // se for tipo alfa 
        		   cTemp := iif(Empty(cTemp)," ",cTemp)+Space(BU2->BU2_TAMANH-Len(iif(Empty(cTemp)," ",cTemp))) //Coloco espacos a direita        
       	  Endif
      Endif         
      cLinha += cTemp
      BU6->(DbSkip())   
  EndDo   

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Joga linha de cabecalho para arquivo...                             ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  Dados->(DbAppend())
  Dados->LINHA := cLinha
  Dados->(MsUnLock())
  cLinha := ""

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Testo se o layout tem Detalhe...                                    ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  I:= 1                 
  if aCodigoTrans[2] == "2"  
     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
     //³ Verifico a quantidade de linhas do detalhe...                       ³
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BU6->(DbSetOrder(4))
      If BU6->(MsSeek(xFilial("BU6")+aCdTrRequisi[1]+aCdTrRequisi[3]))
          BU2->(DbSetOrder(1))
          If BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
               nQtdDet := Val(PLSUGerVal(BU2->BU2_CONTSP,Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)))
          Endif
      Else
          nQtdDet := 1       
      Endif
      For I = 1 to nQtdDet                       
         
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Vou para este detalhe no arquivo de entrada...                      ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         TRBPOS->(DbSkip()) 

         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Busco o primeiro registro do detalhe...                             ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         BU6->(DbSetOrder(1))
         If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"901"))
            DADOS->(DBCLoseArea())
            Return
         Endif
      
   		 While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) .And. (BU6->BU6_SEQUEN > "900")
          	
         	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          	//³ Crio um vetor para tratar a autorizacao do detalhe caso a caso como na autorizacao simples.. ³
          	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          	aRetPTU  := {aRetAut[3][I][1],aRetAut[1],aRetAut[2],aRetAut[3][I][2],aRetAut[4],aRetAut[5],aRetAut[6],aRetAut[7],aRetAut[8]}
 
          	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          	//³ Pesquiso o Campo para saber os valores dele...                      ³
          	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          	BU2->(DbSetOrder(1))
          	If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
          	    DADOS->(DBCLoseArea())
           		Return
      	  	Endif   

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Verifico se existe um conteudo especifico para este campo...        ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            if ! Empty(BU6->BU6_CONTEP)
                cValorCampo := BU6->BU6_CONTEP
            Else
                cValorCampo := BU2->BU2_CONTSR
            endif

			cTemp := ""
      	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      		//³ Se o Conteudo da resposta tiver setado como = o sistema busca o conteudo do pedido... ³
      		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      		if AllTrim(cValorCampo) == "=" .OR. Empty(cValorCampo) 
          		nOrdBU6 := BU6->(IndexOrd())
          		nNumBU6 := BU6->(Recno())
          		BU6->(DbSetOrder(4))
          		If BU6->(MsSeek(xFilial("BU6")+aCdTrRequisi[1]+BU6->BU6_CODCAM))
              		cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
          		Else
              		Space(BU2->BU2_TAMANH)
          		Endif                                                   
          		BU6->(DbGoTo(nNumBU6))
          		BU6->(DbSetOrder(nOrdBU6))
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Pode ser igual a outro campo...                                     ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      		Elseif Substr(cValorCampo,1,1) == "="
            	nOrdBU6 := BU6->(IndexOrd())
            	nNumBU6 := BU6->(Recno())
            	BU6->(DbSetOrder(4))
            	If BU6->(MsSeek(xFilial("BU6")+aCdTrRequisi[1]+Substr(cValorCampo,2,6)))
                	cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
             	Endif       
            	BU6->(DbGoTo(nNumBU6))
            	BU6->(DbSetOrder(nOrdBU6))
      		Else    
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³ Caso nao tenha = entao executa a macro...                           ³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          		cTemp := PLSUPegVal(cValorCampo)
      		Endif          

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Pesquiso se devo alterar o Conteudo do Campo de Acordo com as tabelas... |
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            BU5->(DbSetOrder(1))
            If BU5->(MsSeek(xFilial("BU3")+BU6->BU6_CODCAM+cTemp))
               cTemp := BU5->BU5_VLRPTU
            Endif                               

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Pesquiso o Tipo do Campo na tabela de tipos de dados...             ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            BU3->(DbSetOrder(1))
            If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
                ConOut(STR0016) //"Tipo de dados nao cadastrado"
                DADOS->(DBCLoseArea())
                Return
            Endif                               

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Ajusta o Tamanho do campo no arquivo...                             ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            if (Len(iif(Empty(cTemp)," ",cTemp)) > BU2->BU2_TAMANH) // Se o Resultado e maior que o campo Cadastrado
                cTemp := Substr(cTemp,1,BU2->BU2_TAMANH) //Pego somente o numero de caracteres cadastrados
            Elseif Len(iif(Empty(cTemp)," ",cTemp)) < BU2->BU2_TAMANH .OR. Empty(cTemp) //Se for menor
                if (BU3->BU3_FORMAT $ "9") // E o tipo for numerico:
                    cTemp := Replicate("0",BU2->BU2_TAMANH-Len(iif(Empty(cTemp),"0",cTemp)))+iif(Empty(cTemp),"0",cTemp) //Coloco Zeros a Esquerda
                Elseif (BU3->BU3_FORMAT = "@!") .OR. Empty(cTemp) // se for tipo alfa 
        	    cTemp := iif(Empty(cTemp)," ",cTemp)+Space(BU2->BU2_TAMANH-Len(iif(Empty(cTemp)," ",cTemp))) //Coloco espacos a direita        
          	    Endif
            Endif         
      		cLinha += cTemp   
      		BU6->(DbSkip())   
		EndDo   
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Joga cada linha de Detalhe para arquivo...                          ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Dados->(DbAppend())
        Dados->LINHA := cLinha
        Dados->(MsUnLock())
        cLinha := ""
	  Next I	
	Endif 


DbSelectArea("Dados")
Copy To &cNomArq SDF
DADOS->(DBCLoseArea())
   
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Autoriza ³ Autor ³ Tulio/PaduaMan        ³ Data ³ 02.06.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Executa autorizacao                                        ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function Autoriza(aProcs,aParams)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Starta o job para executar a autorizacao...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLSXPOS")
   aRet := ExecBlock("PLSXPOS",.F.,.F.,{aProcs,aParams})
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                     ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return(aRet) 
*/

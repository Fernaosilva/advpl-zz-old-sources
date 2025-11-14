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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSPOS  Ё Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Gerenciador de P.O.S.                                      Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSPOS()                                                   Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё17.07.2002Ё xxxx Ё Tulio Cesar Ё Pequenos ajustes                      Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё ProcPOS Ё Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Verifica solicitacoes de POS e efetua o processamento      Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSPOS(cCamIn,cCamOut)                                     Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cCamIn - Caminho de entrada de dados do POS                Ё╠╠╠
╠╠Ё          Ё cCamOut- Caminho de saida de dados do POS                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
         FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0010 , 0, 0, {}) //"Inicio"
         StartJob("PLSTrata",GetEnvServer(),.F.,{cCamIn,AllTrim(aDir[nI,1]),cCamOut})
         Sleep(50)
         FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0011 , 0, 0, {}) //"Fim"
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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSTrataЁ Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Faz o tratamento da solicitacao do POS                     Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё Trata(cCamIn,cArq,cCamOut)                                 Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cCamIn - Caminho de entrada de dados do POS                Ё╠╠╠
╠╠Ё          Ё cArq   - Arquivo de solicitacao do POS                     Ё╠╠╠
╠╠Ё          Ё cCamOut- Caminho de saida de dados do POS                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё LockPOS Ё Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Aloca um numero  da solicitacao do POS                     Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё LockPOS(cCamOut)                                           Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cCamOut- Caminho de saida de dados do POS                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё ChkPOS  Ё Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Verifica todos os POSs em processamento e atualiza         Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё ChkPOS(cCamOut)                                            Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cCamOut- Caminho de saida de dados do POS                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё TrataPOSЁ Autor Ё Eduardo Motta          Ё Data Ё 23.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Avalia solicitacao do POS efetuando o retorno para o POS   Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё TrataPOS(cEmp,cFil,nNumPOS,cCamIn,cCamOut,cArq)            Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cEmp       - Empresa                                       Ё╠╠╠
╠╠Ё          Ё cFil       - Filial                                        Ё╠╠╠
╠╠Ё          Ё nNumPOS    - Numero do POS identificado pela funcao LOCKPOSЁ╠╠╠
╠╠Ё          Ё cCamIn     - Caminho de entrada de dados do POS            Ё╠╠╠
╠╠Ё          Ё cCamOut    - Caminho de saida de dados do POS              Ё╠╠╠
╠╠Ё          Ё cArq       - Arquivo de solicitacao do POS                 Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
Local oTempTRB

Private aVetDetalhe := {}
Private aMensLivres := {}
 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Abre arquivos que serao utilizados pela JOB...                      Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//RpcSetEnv ( "01", "01", "", "","","", {"BU1","BU2","BU3","BUJ","BUS","BU6"} )       


//FCopy  (cCamIn+cArq,cCamOut+Substr(cArq,1,8)+".XXX")
FRename(cCamIn+cArq,cCamOut+cArqPro) // Renomeia arquivo para depois efetuar o tratamento
nHdl := FOpen(cCamOut+cArqPro,2)     // Abre o arquivo para processar (este arquivo deve ficar aberto ate' o fim do processo)

// INICIO - neste bloco deve estar todo o processamento do pedido do POS
//ConOut("POS "+StrZero(nNumPOS,5)+" INICIADO.")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria estrutura em area de trabalho para importar arquivo                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aStruc := {}
aadd(aStruc,{"CAMPO","C",200,0})
PRIVATE cTrbPos

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abre o arquivo de trabalho da importacao do arquivo texto...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//--< CriaГЦo do objeto FWTemporaryTable >---
oTempTRB := FWTemporaryTable():New( "TrbPos" )
oTempTRB:SetFields( aStruc )
oTempTRB:AddIndex( "INDTRB",{ "CAMPO" } )

if( select( "TrbPos" ) > 0 )
	TrbPos->( dbCloseArea() )
endIf

oTempTRB:Create()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le o arquivo com os dados...                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("TrbPos")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Joga arquivo em area de trabalho...                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Append From &(cCamOut+cArqPro) SDF

TRBPOS->(DbGoTop())    
            
 if TRBPOS->(EOF()) 
    if( select( "TrbPos" ) > 0 )
    	oTempTRB:Delete()
    endIf
    
    //ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
    FClose(nHdl)  // fecha arquivo de processamento
    Return                                                               
 Endif

 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Pesquisa o numero da transacao que esta dentro do arquivo...        Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 aCodigoTrans := PLSUPCLAY(PLSUTipTra(TRBPOS->CAMPO),1)
                
 if Empty(aCodigoTrans)
      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0012 + PLSUTipTra(TRBPOS->CAMPO) , 0, 0, {}) //"Transacao Nao Configurada - "
	  if( select( "TrbPos" ) > 0 )
	   	oTempTRB:Delete()
	  endIf
	  
      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 endif
 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Pesquiso os Campos do Cabecalho..                                   Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 BU6->(DbSetOrder(2))
 If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0014 + aCodigoTrans[1] , 0, 0, {}) //"Campos do Layout nao configurados corretamente "

	  if( select( "TrbPos" ) > 0 )
	   	oTempTRB:Delete()
	  endIf

      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 endif         

 cPedido := "" 
 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Faco enquanto nao for final do arquivo e for no layout escolhido pela ordem Seq da autorizacao... Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1])

       BU2->(DbSetOrder(1))
       
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Pesquiso o Campo no cadastro de campos...                           Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BU2->(DbSetOrder(1))
       If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0015 , 0, 0, {}) //"Campo nao cadastrado"

			if( select( "TrbPos" ) > 0 )
				oTempTRB:Delete()
			endIf
            
            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                                    

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifico se existe um conteudo especifico para este campo...        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      if ! Empty(BU6->BU6_CONTEP)
         cValorCampo := BU6->BU6_CONTEP
      Else
         cValorCampo := BU2->BU2_CONTSP
      endif

       
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Pesquiso o Tipo do Campo na tabela de tipos de dados...             Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BU3->(DbSetOrder(1))
       If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0016 , 0, 0, {}) //"Tipo de dados nao cadastrado"

			if( select( "TrbPos" ) > 0 )
			 	oTempTRB:Delete()
			endIf

            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                               
                                                   

       cTemp := Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH)
       cPedido += "'"+PLSUGerVal(cValorCampo,cTemp)+"',"
       BU6->(DbSkip())
 Enddo

  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Verifico se o layout e uma 3 perna...                               Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  if aCodigoTrans[2] == "3"
      cPedido := Substr(cPedido,1,Len(cPedido)-1) //Tiro a Ultima Virgula   
      cExec := "PLSUACanc(" + cPedido + ")"
      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0017 , 0, 0, {}) //"Terceira Perna Concluida"

	  if( select( "TrbPos" ) > 0 )
	   	oTempTRB:Delete()
	  endIf

      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+" FINALIZADO." , 0, 0, {})
      FClose(nHdl)  // fecha arquivo de processamento
      Return
  Endif
      
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Verifico se o Layout e Detalhe...                                   Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pulo para o Proximo Registro que ja e Detalhe...	     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   TRBPOS->(DbSkip())
   BU6->(DbSetOrder(3))  
   
   //Variaveis Temporarias
   I := 1                                                                                                
   aVetTemp := {}
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Faco enquanto nao for final do arquivo e for no layout escolhid o pela ordem Seq da autorizacao... Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   While !TRBPOS->(EOF()) .AND. I <= nQtdDet
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Pesquiso o primeiro campo Detalhe...	                 Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
          FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0018+aCodigoTrans[1] , 0, 0, {}) //"Campo nao encontrado da Transacao: "

		  if( select( "TrbPos" ) > 0 )
		   	oTempTRB:Delete()
		  endIf

          FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+" FINALIZADO." , 0, 0, {})
          FClose(nHdl)  // fecha arquivo de processamento
          Return
       endif 

      While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1])
           //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
           //Ё Pesquiso o Campo no cadastro de campos...                           Ё
           //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
           BU2->(DbSetOrder(1))
           If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
               FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0019 +BU6->BU6_CODCAM , 0, 0, {}) //"Campo nao cadastrado - "

			   if( select( "TrbPos" ) > 0 )
			    	oTempTRB:Delete()
			   endIf

               FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
               FClose(nHdl)  // fecha arquivo de processamento
               Return
           Endif                               
       
          //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          //Ё Verifico se existe um conteudo especifico para este campo...        Ё
          //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          if ! Empty(BU6->BU6_CONTEP)
             cValorCampo := BU6->BU6_CONTEP
          Else
             cValorCampo := BU2->BU2_CONTSP
          endif

           //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
           //Ё Pesquiso o Tipo do Campo na tabela de tipos de dados...             Ё
           //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
           BU3->(DbSetOrder(1))
           If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
               FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0020+BU2->BU2_TIPO , 0, 0, {}) //"Tipo de dados nao cadastrado - "

			   if( select( "TrbPos" ) > 0 )
			   	oTempTRB:Delete()
			   endIf

               FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
               FClose(nHdl)  // fecha arquivo de processamento
               Return
           Endif                                                                                             
           //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
           //Ё Guardo os dados do Procedimento em um vetor...                      Ё
           //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
           aadd(aVetTemp,PLSUGerVal(cValorCampo,Substr(TRBPOS->CAMPO,BU6->BU6_POSINI,BU2->BU2_TAMANH),I)) 
           BU6->(DbSkip())
      Enddo                    
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Guardo os vetores de Procedimentos dentro de outro vetor...         Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aadd(aVetDetalhe,aVetTemp)
      aVetTemp := {}
      I++
      TRBPOS->(DbSkip())
   EndDo

  Endif 
 
  
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Posiciono no Primeiro Registro do Detalhe do Layout                 Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  BU6->(DbSetOrder(1))
  If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
     FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0014 + aCodigoTrans[1] , 0, 0, {}) //"Campos do Layout nao configurados corretamente "

	  if( select( "TrbPos" ) > 0 )
	   	oTempTRB:Delete()
	  endIf

     FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
     FClose(nHdl)  // fecha arquivo de processamento
     Return
  Endif
                                                
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Verifico se devo fazer alguma instrucao lendo outros campos...      Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) 

       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Posiciono no Campo                                                  Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BU2->(DbSetOrder(1))
       If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0019 +BU6->BU6_CODCAM , 0, 0, {}) //"Campo nao cadastrado - "

			if( select( "TrbPos" ) > 0 )
			  	oTempTRB:Delete()
			endIf

            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+STR0013 , 0, 0, {}) //" FINALIZADO."
            FClose(nHdl)  // fecha arquivo de processamento
            Return
       Endif                               
       
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifico se existe um conteudo especifico para este campo...        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Peco a Autorizacao .....    									     Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 cPedido := Substr(cPedido,1,Len(cPedido)-1) //Tiro a Ultima Virgula
 cLinha  := "Autoriza (aVetDetalhes,{"+cPedido+"})"

 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Verifica se existe mensagens Livres...                              Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Salvo um Registro de Log de Transacao...                            Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
 
 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Localizo a Transacao de Resposta...                                 Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 BUT->(DbSetOrder(1))
 If ! BUT->(MsSeek(xFilial("BUT")+PLSUTipTra(TRBPOS->CAMPO)))
      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0022+PLSUTipTra(TRBPOS->CAMPO) , 0, 0, {}) //"Nao foi Localizada transacao de resposta para: "

	  if( select( "TrbPos" ) > 0 )
	   	oTempTRB:Delete()
	  endIf

      FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "POS "+StrZero(nNumPOS,5)+" FINALIZADO." , 0, 0, {})
      FClose(nHdl)  // fecha arquivo de processamento
      Return
 Endif                                                                                             

 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 //Ё Chamo a funcao de resposta...                                       Ё
 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 PlsuRespPos(BUT->BUT_CODRES,PLSUTipTra(TRBPOS->CAMPO),aAut,cCamOut+cArq)
 
 if( select( "TrbPos" ) > 0 )
	oTempTRB:Delete()
 endIf

 //ConOut("POS "+StrZero(nNumPOS,5)+" FINALIZADO.")
 // FIM
 FClose(nHdl)  // fecha arquivo de processamento

Return        

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё RespPos Ё Autor Ё Antonio de Padua Cunha Ё Data Ё 02.06.02 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Cria o arquivo de Retorno para o POS                       Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё RespPos(cTrans,cTransPed,cCabArq,aRetAut)                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁParametrosЁ cTrans     - Codigo Transacao de Resposta                  Ё╠╠╠
╠╠Ё          Ё cTransPed  - Codigo da Transacao do Pedido                 Ё╠╠╠
╠╠Ё          Ё aRetAut    - Vetor do Retorno da Autorizacao               Ё╠╠╠
╠╠Ё          Ё cNomArq    - Nome do arquivo de Saida                      Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlsuRespPos(cTrans,cTransPed,aRetAut,cNomArq)
Local i
Local nNumBU6
Local nOrdBU6
Local cLinha
Local cValorCampo
Local oTempTable

Private aRetPTU

  cLinha := ""  
  cValorCampo := ""
 
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Crio uma area para gravar os dados antes de exportar para um arquivo.. Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  PRIVATE aStruc  := {}
  aadd(aStruc,{"LINHA","C",400,0})
  
  //--< CriaГЦo do objeto FWTemporaryTable >---
  oTempTable := FWTemporaryTable():New( "Dados" )
  oTempTable:SetFields( aStruc )
  oTempTable:AddIndex( "INDTMP",{ "LINHA" } )
	
  if( select( "Dados" ) > 0 )
	Dados->( dbCloseArea() )
  endIf
	
  oTempTable:Create()
 
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Pesquisa o numero da transacao que esta dentro do arquivo...        Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  aCodigoTrans := PLSUPCLAY(cTrans,1)
  aCdTrRequisi := PLSUPCLAY(cTransPed,1)

  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Gravo o vetor de autorizacao num vetor padrao usado tanto para simples como mestre/detalhe... Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  if aCodigoTrans[2] == "2" 
     aRetPTU  := {aRetAut[3][1][1],aRetAut[1],aRetAut[2],aRetAut[3][1][2],aRetAut[4],aRetAut[5],aRetAut[6],aRetAut[7],aRetAut[8]}
  Else   
     aRetPTU := aRetAut
  Endif   
  
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Pesquiso todos campos de resposta para ver se existe algum igual    Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  BU6->(DbSetOrder(1))
  If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"001"))
	 if( select( "Dados" ) > 0 )
		oTempTable:delete()
	 endIf
	 
     Return
  Endif
                                                
  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Preencho o cabecalho do arquivo...                                  Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) .And. (BU6->BU6_SEQUEN < "900")
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Pesquiso o Campo para saber os valores dele...                      Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BU2->(DbSetOrder(1))
      If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
		 if( select( "Dados" ) > 0 )
			oTempTable:delete()
		 endIf
		 
         Return
      Endif        
      
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifico se existe um conteudo especifico para este campo...        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      if ! Empty(BU6->BU6_CONTEP)
         cValorCampo := BU6->BU6_CONTEP
      Else
         cValorCampo := BU2->BU2_CONTSR
      endif
         
      cTemp := ""
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Se o Conteudo da resposta tiver setado como = o sistema busca o conteudo do pedido... Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Pode ser igual a outro campo...                                     Ё
        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Caso nao tenha = entao executa a macro...                           Ё
         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          cTemp := PLSUPegVal(cValorCampo)
      Endif                                        
      
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Pesquiso se devo alterar o Conteudo do Campo de Acordo com as tabelas... |
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BU5->(DbSetOrder(1))
       If BU5->(MsSeek(xFilial("BU3")+BU6->BU6_CODCAM+cTemp))
            cTemp := BU5->BU5_VLRPTU
       Endif                               

      
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Pesquiso o Tipo do Campo na tabela de tipos de dados...             Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BU3->(DbSetOrder(1))
       If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
            FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0016 , 0, 0, {}) //"Tipo de dados nao cadastrado"
            if( select( "Dados" ) > 0 )
				oTempTable:delete()
			endIf
			
            Return
       Endif                               

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Ajusta o Tamanho do campo no arquivo...                             Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Joga linha de cabecalho para arquivo...                             Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  Dados->(DbAppend())
  Dados->LINHA := cLinha
  Dados->(MsUnLock())
  cLinha := ""

  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  //Ё Testo se o layout tem Detalhe...                                    Ё
  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  I:= 1                 
  if aCodigoTrans[2] == "2"  
     //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
     //Ё Verifico a quantidade de linhas do detalhe...                       Ё
     //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
         
         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Vou para este detalhe no arquivo de entrada...                      Ё
         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         TRBPOS->(DbSkip()) 

         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Busco o primeiro registro do detalhe...                             Ё
         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         BU6->(DbSetOrder(1))
         If ! BU6->(MsSeek(xFilial("BU6")+aCodigoTrans[1]+"901"))
            if( select( "Dados" ) > 0 )
				oTempTable:delete()
			endIf
			
            Return
         Endif
      
   		 While !BU6->(EOF()) .AND. (BU6->BU6_CODLAY == aCodigoTrans[1]) .And. (BU6->BU6_SEQUEN > "900")
          	
         	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          	//Ё Crio um vetor para tratar a autorizacao do detalhe caso a caso como na autorizacao simples.. Ё
          	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          	aRetPTU  := {aRetAut[3][I][1],aRetAut[1],aRetAut[2],aRetAut[3][I][2],aRetAut[4],aRetAut[5],aRetAut[6],aRetAut[7],aRetAut[8]}
 
          	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          	//Ё Pesquiso o Campo para saber os valores dele...                      Ё
          	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          	BU2->(DbSetOrder(1))
          	If ! BU2->(MsSeek(xFilial("BU2")+BU6->BU6_CODCAM))
				if( select( "Dados" ) > 0 )
					oTempTable:delete()
				endIf
				
           		Return
      	  	Endif   

            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Verifico se existe um conteudo especifico para este campo...        Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            if ! Empty(BU6->BU6_CONTEP)
                cValorCampo := BU6->BU6_CONTEP
            Else
                cValorCampo := BU2->BU2_CONTSR
            endif

			cTemp := ""
      	  	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      		//Ё Se o Conteudo da resposta tiver setado como = o sistema busca o conteudo do pedido... Ё
      		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Pode ser igual a outro campo...                                     Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
                //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                //Ё Caso nao tenha = entao executa a macro...                           Ё
                //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          		cTemp := PLSUPegVal(cValorCampo)
      		Endif          

            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Pesquiso se devo alterar o Conteudo do Campo de Acordo com as tabelas... |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            BU5->(DbSetOrder(1))
            If BU5->(MsSeek(xFilial("BU3")+BU6->BU6_CODCAM+cTemp))
               cTemp := BU5->BU5_VLRPTU
            Endif                               

            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Pesquiso o Tipo do Campo na tabela de tipos de dados...             Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            BU3->(DbSetOrder(1))
            If ! BU3->(MsSeek(xFilial("BU3")+BU2->BU2_TIPO))
                FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0016 , 0, 0, {}) //"Tipo de dados nao cadastrado"
				if( select( "Dados" ) > 0 )
					oTempTable:delete()
				endIf
                
                Return
            Endif                               

            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Ajusta o Tamanho do campo no arquivo...                             Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Joga cada linha de Detalhe para arquivo...                          Ё
        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        Dados->(DbAppend())
        Dados->LINHA := cLinha
        Dados->(MsUnLock())
        cLinha := ""
	  Next I	
	Endif 


DbSelectArea("Dados")
Copy To &cNomArq SDF

if( select( "Dados" ) > 0 )
	oTempTable:delete()
endIf
   
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Autoriza Ё Autor Ё Tulio/PaduaMan        Ё Data Ё 02.06.02 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Executa autorizacao                                        Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ

Static Function Autoriza(aProcs,aParams)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Starta o job para executar a autorizacao...                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSXPOS")
   aRet := ExecBlock("PLSXPOS",.F.,.F.,{aProcs,aParams})
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                     Ё 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Return(aRet) 
*/

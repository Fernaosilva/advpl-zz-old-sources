/*
Programa        : AVXGERAL.PRW
Objetivo        :
Autor           : Average Tecnologia S/A
Data/Hora       : 04/12/98 15:59
Obs.            :
*/

//#include "FiveWin.ch"            
#include "average.ch"
#include "AVGERAL.CH"
#include "ap5mail.ch"
#define CRW_NewPage STR0116

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variavel estatica, utilizada na funcao IsYear4()             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static nYear

/*
Funcao          : E_MSG(cMsg,nTempo,lLimpa,cTitulo,aLinCol)
Parametros      :       cMsg    := mensagem
                                nTempo  := tempo em que a mensagem fica ativa
                                lLimpa  := manter a mensagem ativa ou limpar area usada
                                cTitulo := titulo do dialogo da mensagem
                                aLinCol := vetor com coordenadas
Retorno         : NIL
Objetivos       :
Autor           : AVERAGE
Data/Hora       :
Revisao         :
Obs.            :
*/
Function E_Msg(cMsg,nTempo,lLimpa,cTitulo,aLinCol)
IF(nTempo==NIL,nTempo:=0,)
If nTempo > 0
   MsgInfo(OemToAnsi(cMsg),If(cTitulo=NIL,STR0001,cTitulo)) //"Informação"
EndIf
Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³E_GravaTRB ³ Autor ³ AVERAGE-MJBARROS     ³ Data ³ 10/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao do Arquivo de Trabalho a partir de uma area       ³±±
±±³          ³ qualquer. Esta funcao somente pode ser utilizada quando    ³±±
±±³          ³ houver uma perfeita correspondencia entre os campos do     ³±±
±±³          ³ arquivo principal (do SX3) e o arquivo de trabalho.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ E_GravaTRB()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Alias do arquivo base, bloco de posicionamento (seek),     ³±±
±±³          ³ bloco de condicao "para" e bloco de "enquanto"             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION E_GravaTRB(cAliasArq,bSeek,bFor,bWhile,aSemSx3,bRecNo,cAliasTRB)
LOCAL xVar, bVar, bTRB, aTRB:={}, cOldAlias:=ALIAS()
IF(cAliasTRB==NIL,cAliasTRB:="TRB",)
DbSelectArea(cAliasTRB)

// gera tabela com os campos a serem atualizados no arquivo do sistema, por
// isso despreza campos virtuais, que nao fazem parte da estrutura

AEVAL(aHeader,{|acHeader| xVar:=Trim(acHeader[2]),;
                          bVar:=FIELDWBLOCK(xVar,SELECT(cAliasArq)),;
                          bTRB:=FIELDWBLOCK(xVar,SELECT(cAliasTRB)),;
                          If(acHeader[10] # "V",AADD(aTRB,{bTRB,bVar}),) })

If aSemSx3 # NIL
   aEval(aSemSx3,{|x|bVar:=FIELDWBLOCK(x[1],SELECT(cAliasArq)),;
                     bTRB:=FIELDWBLOCK(x[1],SELECT(cAliasTRB)),;
                     If((cAliasArq)->(FieldPos(x[1]))>0,AADD(aTRB,{bTRB,bVar}),) })
Endif

EVAL(bSeek)

(cAliasArq)->(DBEVAL({||(cAliasTRB)->(DBAPPEND()),;
                        AEVAL(aTRB,{|abTRB| EVAL(abTRB[1],EVAL(abTRB[2]))}),;
                        If(bRecNo#NIL,Eval(bRecNo,(cAliasArq)->(RecNo()),cAliasTRB),)},;
                      bFor,bWhile))

DbSelectArea(cOldAlias)

RETURN ( (cAliasTRB)->(LASTREC()) > 0 )
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³E_EraseArq ³ Autor ³ AVERAGE-MJBARROS     ³ Data ³ 10/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apaga Arquivo de Trabalho                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ E_EraseArq(NomeArq) - a area do arquivo deve ser a corrente³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nome do Arquivo de Trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION E_EraseArq(cNomArq,cIndice2,cIndice3)
// Destroi o arquivo TRB da GetDadDb()
dbcloseArea()
FErase(cNomArq+GetDBExtension())
FErase(cNomArq+".FPT")
FErase(cNomArq+OrdBagExt())
IF(cIndice2#NIL,FErase(cIndice2+OrdBagExt()),)
IF(cIndice3#NIL,FErase(cIndice3+OrdBagExt()),)
DbSelectArea("SX3") // sempre deve haver uma area selecionada
RETURN .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³E_Grava   ³ Autor ³ AVERAGE/MJBARROS      ³ Data ³ 21.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³E_Grava(cAlias,lInclui)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias = alias do arquivo no SX3                           ³±±
±±³          ³ lInclui= .T. cria novo registro, bloqueia registro atual   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
FUNCTION E_Grava(cAlias,lInclui,bEspecial)

//LOCAL nInd, nCampos
LOCAL nAlias := Select()
//LOCAL bVar,lRET:=.T.
Local lRet := .t.

Begin Sequence
   dbSelectArea(cAlias)
   // Alterado por Heder M Oliveira - 8/19/1999
   IF !RecLock(cAlias,lInclui)
      lRET:=.F.
      BREAK
   ENDIF       
   
   AvReplace("M",cAlias)
   
   /*
   nCampos:=FCount()
   For nInd := 1 TO nCampos
      If "FILIAL" $ Field(nInd)
         FieldPut(nInd,xFilial())
      Else
         bVar := MemVarBlock(FieldName(nInd))
         // CAF 26/07/2000 IF bVar != NIL
         IF ValType(bVar) == "B"
            FieldPut(nInd,EVAL(bVar))
         Else
            Help("",1,"AVG0001020",,"Alias = "+cAlias+; //"Erro na função E_Grava():"
                     "  Tipo = "+IF(lInclui,STR0003,STR0004)+;//"Inclusão"###"Alteração"
                     "  Descrição: MemVarBlock do campo "+FieldName(nInd)+ STR0005,2,1)//" não existe !"
                    lRET:=.F.
            Final(STR0007)//"Erro em rotina interna."
         Endif
      EndIf
   Next nInd
   */

   If(bEspecial#NIL,Eval(bEspecial),)

   (cAlias)->(MsUnlock())
End Sequence
Select(nAlias)
RETURN lRET

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³E_CriaTrab ³ Autor ³ AVERAGE-MJBARROS     ³ Data ³ 10/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo de Trabalho                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ E_CriaTab(cAlias)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCampos,                                                   ³±±
±±³          ³ aHeader = devem estar definidas como PRIVATE               ³±±
±±³          ³ Alias   = Arquivo Base p/ geracao quando todos os campos de³±±
±±³          ³(opcional) aCampos pertencerem ao mesmo arquivo; caso       ³±±
±±³          ³           contrario nao deve ser informado e a funcao bus- ³±±
±±³          ³           cara no SX3 de acordo com o prefixo do campo     ³±±
±±³          ³ aSemSX3 = campos que nao estao no SX3, mas devem ser       ³±±
±±³          ³           incluidos no arquivo de trabalho                 ³±±
±±³          ³ cAliasWork = alias do arquivo de trabalho (opcional)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function E_CriaTrab(cAlias,aSemSX3,cAliasWork,aHeaderP,lDelete)
LOCAL aCamposTRB:={}, cNomArq, aCamposMemo:={}, i := 0

IF(aHeaderP<>NIL,aHeader:=aHeaderP,)//AWR
IF(TYPE("aCampos")="U",aCampos:={},)//AWR
IF(TYPE("aHeader")="U",aHeader:={},)//AWR

//Cria WorkFile para GetDadDB()
IF(cAliasWork==NIL,cAliasWork:="TRB",)
aCamposTRB:= CriaEstru(aCampos,@aHeader,cAlias)
If(aSemSX3 # NIL,AEval(aSemSX3,{|campo| AAdd(aCamposTRB,campo) }),)

//by CAF 14/08/2001 10:55
IF lDelete = NIL//AWR
   IF aScan(aCamposTRB,{|x| Upper(Alltrim(x[1])) == "DELETE"}) == 0
      AAdd(aCamposTRB,{"DELETE","L",1,0})
   Endif
Endif

For i := 1 to Len(aCamposTRB)
   nPos := ASCAN(aCamposTRB,{|Campo|Campo[2]=="M"})
   If nPos > 1
      Aadd(aCamposMemo,aCamposTRB[nPos])
      ADEL(aCamposTRB,nPos)
      ASIZE(aCamposTRB,LEN(aCamposTRB)-1)
   EndIf   
Next

For i := 1 to Len(aCamposMemo)
    Aadd(aCamposTRB,aCamposMemo[i])
Next
//Cria arquivo de trabalho e indice
cNomArq := CriaTrab(aCamposTRB,.T.)
dbUseArea(.T.,,(cNomArq),cAliasWork, .F. , .F. )

Return cNomArq

/*
Funcao          : SimNao(cTexto,cTitulo)
Parametros      :       cTexto  := mensagem
                                aOpcoes := vetor com alternativas
                                cPrefixo:= 
                                nLin,nCol := coordenadas
                                cTitulo := titulo da janela de dialogo
Retorno         : 
Objetivos       :
Autor           : AVERAGE
Data/Hora       :
Revisao         : HEDER 08/12/98 16:03 (retirado compatibilidade com versao DOS)
Obs.            :
*/
Function SimNao(cTexto,cTitulo)
cTitulo:=If(cTitulo=NIL,STR0008+cModulo,OemToAnsi(cTitulo))//"SIGA"

Return If(MsgYesNo(OemToAnsi(cTexto),cTitulo),"S","X")




/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MATA011   ³ Autor ³ AVERAGE/MJBARROS      ³ Data ³ 05.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a abertura de arquivos necessarios ao MATA010, pois  ³±±
±±³          ³estes foram excluidos do menu devido ao estouro do numero   ³±±
±±³          ³maximo de arquivos abertos no DOS                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ....................                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ...................................                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
FUNCTION MATA011

// JA COLOCADO NO MATA010
PRIVATE aMemos:={{"B1_DESC_I","B1_VM_I"},{"B1_DESC_GI","B1_VM_GI"},;
                 {"B1_DESC_P","B1_VM_P"}}   

IF ! GETMV("MV_EASY") $ cSim
   axCadastro("SB1",STR0009,"ExcluiItem()","ValidaItemOK()")//"Atualiza‡Æo de Produtos"
ELSE
   MATA010()
ENDIF

RETURN
*----------------------*
FUNCTION ValidaItemOK()
*----------------------*
LOCAL lExiste:=ExistBlock('ICPADB1')

IF lExiste
   RETURN ExecBlock('ICPADB1',.F.,.F.)
ENDIF

RETURN .T.

*----------------------*
FUNCTION ExcluiItem()
*----------------------*
LOCAL lExiste:=ExistBlock('MTA010OK') .AND. ExistBlock('MTA010E')
LOCAL lFunc:=.F.

IF lExiste .AND. ExecBlock('MTA010OK',.F.,.F.)
   lFunc:=ExecBlock('MTA010E',.F.,.F.)
ELSE
   /*
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Estas funções que antes eram RdMakes foram incorporadas³
   //³no Programa MATA010.PRX da Microsiga. Não foi tirado o ³
   //³Ponto de Entrada para manter a Integridade do Programa ³
   //³nos Clientes .                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   */
   lFunc := Mta010ok()
   IF lFunc
      Mta010e()
   ENDIF
ENDIF

RETURN lFunc


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³E_OpenFile³ Autor ³ AVERAGE/MJBARROS      ³ Data ³ 23.07.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abertura de Arquivos nao constantes do Menu                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³E_OpenFile(aDBFS,[bProgram],lAbre)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aDBFS = array com dbfs a serem abertos                     ³±±
±±³          ³ bProgram = programa/funcao a ser executada apos a abertura ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
FUNCTION E_OpenFile(aAlias,bProgram,aClose)

LOCAL cOldScreen, lAbre:=.T.

#IFNDEF TOP    
   AEVAL(aClose,{|_dbf| ("S"+_dbf)->(DbCloseArea()) })  // fecha arquivos do eic
#ENDIF

IF ! EMPTY(aAlias)
   MsAguarde({|lEnd| E_Open({|msg| MsProcTxt(msg)},aAlias,@lAbre) },;
               STR0010)//"Abertura de Arquivos"
ENDIF
      
IF lAbre .AND. bProgram # NIL
   EVAL(bProgram)
ENDIF

#IFNDEF TOP    
   AEVAL(aAlias,{|xAlias| ("S"+xAlias)->(DBCLOSEAREA()) })
   IF ! EMPTY(aClose)
      MsAguarde({|lEnd| E_Open({|msg| MsProcTxt(msg)},aClose,@lAbre) },;
                     STR0011)//"Reabertura de Arquivos"
   ENDIF
#ENDIF

Return lAbre

*----------------------------------------------------------------------------
FUNCTION E_Open(bMsg,aAlias,lAbre)
*----------------------------------------------------------------------------
LOCAL cFileName, nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura de arquivos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nInd:=1 TO LEN(aAlias)

    cFileName:="S"+aAlias[nInd]

    Eval(bMsg,STR0012+cFileName+STR0013)//"ABRINDO ARQUIVO "###" - AGUARDE...    "

    If SELECT(cFileName) = 0
       If !ChkFile(cFileName,.F.)
          Help("",1,"AVG0001021")//"NÆo foi possivel abrir Arquivo EA700"###"Informação"
*         Help(" ",1,"EA700"+cFileName)
          lAbre:=.F.
       Endif
    Endif

Next

RETURN .T.

/*
Funcao          : E_SJ0Codigo(Codigo,Var)
Parametros      :
Retorno         :
Objetivos       :
Autor           : AVERAGE
Data/Hora       :
Revisao         :
Obs.            :
*/
Function E_SJ0Codigo(Codigo,Var)
*---------------------------*
M->&(Var):=Codigo
Return .T.

/*
Funcao          : SYQ_VALID
Parametros      :
Retorno         :
Objetivos       :
Autor           : AVERAGE
Data/Hora       :
Revisao         :
Obs.            :
*/
FUNCTION SYQ_Valid()
Local cX5_DESC
IF ! EMPTY(cX5_DESC:=Tabela("Y3",LEFT(M->YQ_COD_DI,1)))
   M->YQ_COD_DI:= Left(SX5->X5_CHAVE,1) + "-" + cX5_DESC
ELSE
   M->YQ_COD_DI:=SPACE(15)
   RETURN .F.
ENDIF
lRefresh:=.T.
RETURN .T.

/*
Funcao          : SYCRLVALID()
Parametros      : Nenhum
Retorno         : .T. / .F.
Objetivos       : Validar campo YC_COD_RL
Autor           : Heder M Oliveira
Data/Hora       : 18/12/98 13:32
Revisao         :
Obs.            :
*/
Function SYCRLVALID( )
    Local lRet:=.T.,cOldArea:=select(),cMensa:=""
    Begin sequence
                If EMPTY(M->YC_IDIOMA)
                        cMensa:=STR0016 //"Necessário informar Idioma antes de definir Relação."
                        lRet:=.F.
                Else
                        lRet:=ExistCpo("SYC",M->cFiltroTip+M->YC_IDIOMA+M->YC_COD_RL)
                        cMensa:=STR0017 //"Código inválido ou de idioma diferente"
                EndIf
                If !lRet 
                								Help("",1,"AVG0001022",,cMensa,1,2)
                EndIf
    Endsequence
    dbselectarea(cOldArea)
Return lRet


/*
Funcao          : E02FORFAB(cTipo)
Parametros      : cTipo   := FABR = FABRICANTE / FORN=FORNECEDOR
Retorno         : NIL
Objetivos       :
Autor           : Robson - Tecnologia
Data/Hora       :
Obs.            :
*/
Function E02FORFAB(cTipo)
        Local oDlg, FileWork, Tb_Campos:={}, OldArea:=SELECT(), OldOrd:=SA5->(INDEXORD())
        Local cTitulo, cCampo
        
        bReturn:={||M->EE8_FABR:=SA5->A5_FABR,oDlg:End()}

        cCampo:=IF(UPPER(cTipo)=="FABR","A5_FABR","A5_FORNECE")
        
        AADD(Tb_Campos,{cCampo ,,STR0125}) //"Codigo"
        AADD(Tb_Campos,{{||BuscaFabr_Forn(A5_FABR)},,STR0126}) //"Nome"
        AADD(Tb_Campos,{"A5_PRODUTO",,STR0127}) //"Item"
        AADD(Tb_Campos,{"A5_CODPRF",,STR0128}) //"Part-Number"

        DBSELECTAREA("SA5")

        SA5->(DBSETORDER(3))
        SA5->(DBSEEK(xFilial("SA5")+ALLTRIM(M->EE8_COD_I)))
        
        cTitulo:=STR0019+IF(UPPER(cTipo)=='FABR',STR0129,STR0130)//"Consulta Relação de Produtos x " //"Fabricantes"###"Fornecedores"

        IF UPPER(cTipo) == 'FORN'
                bReturn:={||M->EE8_FORN:=SA5->A5_FORNECE,oDlg:End()}
        ENDIF

        DEFINE MSDIALOG oDlg TITLE cTitulo FROM 4,3 TO 20,55 OF oMainWnd
                        DEFINE SBUTTON FROM 10,165 TYPE 1 ACTION (Eval(oMark:baval)) ENABLE OF oDlg PIXEL
                        DEFINE SBUTTON FROM 25,165 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg PIXEL

                        oMark:= MsSelect():New("SA5",,,TB_Campos,,,{20,6,100,160},;
                        "E02_DSel","E02_DSel")

                        oMark:baval:=bReturn
        ACTIVATE MSDIALOG oDlg

        SA5->(DBCLEARFILTER())
        SA5->(DBSETORDER(OldOrd))
        DBSELECTAREA(OldArea)

Return NIL

******************
Function E02_DSel()
******************
Return xFilial("SA5")+ALLTRIM(M->EE8_COD_I)


/*
Funcao          : BUSCAFABR_FORN(PCODIGO)
Parametros      : PCODIGO:= CODIGO FABRICANTE/FORNECEDOR
Retorno         : NOME REDUZIDO
Objetivos       : RETORNAR NOME REDUZIDO DE FABRICANTE/FORNECEDOR
Autor           : AVERAGE
Data/Hora       :
Revisao         :
Obs.            :
*/
FUNCTION BuscaFabr_Forn( PCodigo )
RETURN ( SA2->( DBSEEK(xFilial("SA2")+PCodigo) ), SA2->A2_NREDUZ )

/*
Funcao          : E_CREATE(aSTRU,lDBF)
Parametros      : 
Retorno         :
Objetivos       : Criar arquivo baseado em vetor com definicao da estrutura
Autor           : AVERAGE
Data/Hora       :
Revisao         :
Obs.            :
*/
Function E_Create(aStru,lDBF)
Local cNome
While ( File((cNome:=CriaTrab(aStru,.F.))+RetIndExt()) .OR. File(cNome+GetDBExtension()) ) ; Enddo
If lDBF
   DbCreate(cNome,aStru)
Endif
Return cNome

/*
Funcao          :
Parametros      :
Retorno         :
Objetivos       :
Autor           : 
Data/Hora       :
Revisao         :
Obs.            : EICXFUN
*/
Function EicFBOrigem(cOrigem,cTipo)
*----------------------------------------------------------------------------
LOCAL cOrigAtu, nOrdSYR:=SYR->(INDEXORD())
IF EMPTY(cOrigem)
   RETURN .T.
ENDIF

DO CASE
   CASE cTipo == "1"   ; cOrigAtu:=M->A2_ORIG_2+M->A2_ORIG_3
   CASE cTipo == "2"   ; cOrigAtu:=M->A2_ORIG_1+M->A2_ORIG_3
   CASE cTipo == "3"   ; cOrigAtu:=M->A2_ORIG_1+M->A2_ORIG_2
ENDCASE

SYR->(DBSETORDER(3))
IF ! SYR->(DBSEEK(xFilial()+cOrigem))
   HELP(" ",1,"AVG0000034")
   SYR->(DBSETORDER(nOrdSYR))
   RETURN .F.
ENDIF

SYR->(DBSETORDER(nOrdSYR))
IF AT(cOrigem,cOrigAtu) <> 0
        HELP(" ",1,"AVG0000035")
   RETURN .F.
ENDIF
RETURN .T.

/*
Funcao          : AVSX3(cCAMPO)
Parametros      : cCAMPO
Retorno         : aRET
Objetivos       :
Autor           : Heder M Oliveira/Cristiano
Data/Hora       : 11/03/99 18:48
Revisao         : Cristiano A. Ferreira - 29/03/1999
                  Heder M Oliveira - 11/05/99
Obs.            :
*/
Function AVSX3(cCampo,nRet,cAlias,lVerExiste)
Local aRet:={},nOldArea:=select(),nORDSX3:=SX3->(INDEXORD())
Local cValid :="{||.T.}", cWhen  :="{||.T.}", cIniBrw, cPasta
Local nRecno:=SX3->(RECNO()), i

Local xRet, aBox
Local nPos, aStruct, lErro

Static cCpo_Old, aRet_Old, cAliasOld

Default nRet := 0
Default lVerExiste:= .f.

Begin Sequence
   If cCpo_Old == cCampo .And. cAliasOld == cAlias
     aRet := aRet_Old
     Break
   Endif
   
   cCampo:=UPPER(ALLTRIM(cCampo))
   SX3->(DBSETORDER(2))
   If SX3->(DBSEEK(cCampo))
      IF Empty(cAlias)
         cAlias := AllTrim(SX3->X3_ARQUIVO)
      Endif
      
      If !EMPTY(SX3->X3_VALID) .OR. !EMPTY(SX3->X3_VLDUSER)
         cValid:=ALLTRIM(SX3->X3_VALID)
         If !Empty(SX3->X3_VLDUSER)
            cValid:=cValid+If(!EMPTY(cValid)," .AND. ","")+ALLTRIM(SX3->X3_VLDUSER)
         Endif
         
         cValid:="{||"+cValid+"}"
      EndIf
      
      If(!Empty(SX3->X3_WHEN),cWhen := "{|| "+ AllTrim(SX3->X3_WHEN)+"}",)
      
      If !Empty(SX3->X3_INIBRW)
         cIniBrw := AllTrim(SX3->X3_INIBRW)
      Else
         IF SX3->X3_CONTEXT == "V"
            cIniBrw := STR0117 //"'Campo Virtual'"
         ElseIf !Empty(X3Cbox())
            aBox := ComboX3Box(cCampo,X3Cbox())
            cIniBrw := ""
            
            For i:=1 To Len(aBox)
               cIniBrw += "IF("+cAlias+"->"+cCampo+" == "+IF(SX3->X3_TIPO=="C","'","")+Substr(aBox[i],1,At("=",aBox[i])-1)+IF(SX3->X3_TIPO=="C","'","")+",'"+Substr(aBox[i],At("=",aBox[i])+1)+"',"
            Next
            
            cIniBrw += "''"+Replic(")",Len(aBox))
            
         ElseIf Empty(SX3->X3_PICTURE)
            cIniBrw := cAlias+"->"+cCAMPO
         Else
            cIniBrw := "Transform("+cAlias+"->"+cCAMPO+",'"+AllTrim(SX3->X3_PICTURE)+"')"
         Endif
      Endif

      SXA->(DBSETORDER(1))
      cPasta:=IF(SXA->(DBSEEK(SX3->X3_ARQUIVO+SX3->X3_FOLDER)),ALLTRIM(SXA->XA_DESCRIC),'Outros')

      AADD(aRET,SX3->X3_ORDEM)
      AADD(aRET,SX3->X3_TIPO)
      AADD(aRET,SX3->X3_TAMANHO)
      AADD(aRET,SX3->X3_DECIMAL)
      AADD(aRET,OemToAnsi(ALLTRIM(X3TITULO())))
      AADD(aRET,ALLTRIM(SX3->X3_PICTURE))
      AADD(aRET,&(cValid))
      AADD(aRET,SX3->X3_F3)
      AADD(aRET,SX3->X3_NIVEL)
      AADD(aRET,SX3->X3_TRIGGER)
      AADD(aRET,ALLTRIM(SX3->X3_BROWSE))
      AADD(aRET,ALLTRIM(X3Cbox()))
      AADD(aRET,&(cWhen))
      AADD(aRET,cIniBrw)
      AADD(aRET,cPasta)
   Else
      lErro := .t.
      // Se for um dos dicionarios puxar o tipo/tamanho/decimal da estrutura da tabela
      IF Substr(cCampo,1,1) = "X" .And. Substr(cCampo,3,1) = "_"
         aStruct := ("S"+Substr(cCampo,1,2))->(dbStruct())
         
         nPos := aScan(aStruct,{|x| x[1] == cCampo})
         IF nPos > 0
            lErro:= .f.
            aRet := {"0",aStruct[nPos][2],aStruct[nPos][3],aStruct[nPos][4],"","",{||.T.},"",0,"","","",{||.T.},"",""}
         Endif
      Endif      
      
      IF lErro
         // Help("",1,"AVG0001022",,cCampo + STR0021+' - '+STR0022 +AllTrim(ProcName(1))+","+AllTrim(Str(ProcLine(1))),1,7)
         If !lVerExiste
            MSGSTOP("Campo "+cCampo+STR0021,STR0022+AllTrim(ProcName(1))+","+AllTrim(Str(ProcLine(1))))//###" não cadastrado no dicionário de dados !"###"Erro - Função: "
         Endif
         aRet := {"0","C",0,0,STR0118,"",{||.T.},"",0,"","","",{||.T.},"",""} //"#Erro"
      Endif
   EndIf
   
   cCpo_Old := cCampo
   cAliasOld:= cAlias
   aRet_Old := aRet
EndSequence

SX3->(DBSETORDER(nORDSX3))
SX3->(DBGOTO(nRecno))
dbselectarea(nOldArea)

IF nRet != 0
   xRet := aRet[nRet]
Else
   xRet := aRet
Endif

Return If(lVerExiste,If(aRet[1]=="0",.f.,.t.),xRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ InitYear4 ³ Autor ³Cristiano A. Ferreira ³ Data ³ 06.04.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa variavel, para o uso da funcao IsYear4()        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ void InitYear4()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Inicializacao do modulo. Ex. SIGAEIC.prw, SIGAEIF.prw      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function InitYear4()

nYear := iif( Len(DtoC(MSDate())) == 10, 4, 2)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³  IsYear4  ³ Autor ³Cristiano A. Ferreira ³ Data ³ 06.04.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Indica se o usuario usa 4 digitos no ano.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ IsYear4(), Retorna True se o usuario usa 4 digitos no ano. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IsYear4()

Return ( nYear == 4 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EICXFUN  ³ Autor ³ AVERAGE-MJBARROS      ³ Data ³ 13/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcoes Comuns utilizadas no SIGAEIC                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
*---------------------------------------------------------------------------------------
FUNCTION E_Init(lJob)                                                     //MJB-SAP-0800
*  lJob = .T. => chamada a partir de outro programa (normal via SX2)      //MJB-SAP-0800
*---------------------------------------------------------------------------------------
LOCAL Cont1:=VerItem(), CodItem, CharItem
PUBLIC _PictPO, _PictPrUn, _PictNBM, _PictPrTot,_FirstYear, _PictQtde

// *** CAF 10/07/2000 15:42 Ver508
Public cSim := "1SY"
Public cNao := "2N"
// ***

_PictPrUn := ALLTRIM(X3Picture("W3_PRECO"))
_PictPrTot:= ALLTRIM(X3Picture("W2_FOB_TOT"))
_PictQtde := ALLTRIM(X3Picture("W3_QTDE"))
_PictPO   := ALLTRIM(X3Picture("W2_PO_NUM"))
_PictNBM  := E_Tran("YD_TEC",,.T.)          //ALLTRIM(X3Picture("B1_POSIPI"))
_FirstYear:=Right(Padl(Set(_SET_EPOCH),4,"0"),2)

If lJob = NIL                                                             //MJB-SAP-0800
   IF FindFunction("EICCALEND") // LDR - 03/03/2005
      SETKEY(VK_F12,{||U_EICCALEND()})
   ENDIF   
Endif                                                                     //MJB-SAP-0800

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³E_InitVar ³ Autor ³ AVERAGE/MICROSIGA     ³ Data ³ 12.07.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa variaveis de memoria p/ campos do arquivo sele- ³±±
±±³          ³ cionado. As variaveis devem ter sido criadas previamente   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
FUNCTION E_InitVar()

LOCAL i,lInit, bCampo := { |nCPO| Field(nCPO) }

FOR i := 1 TO FCount()
    M->&(EVAL(bCampo,i)) := FieldGet(i)
    lInit := .F.
    If ExistIni(EVAL(bCampo,i))
        lInit := .t.
        M->&(EVAL(bCampo,i)) := InitPad(SX3->X3_RELACAO)
        If ValType(M->&(EVAL(bCampo,i))) = "C"
            M->&(EVAL(bCampo,i)) := PADR(M->&(EVAL(bCampo,i)),SX3->X3_TAMANHO)
        Endif
        If M->&(EVAL(bCampo,i)) == NIL
            lInit := .F.
        EndIf
    EndIf
    If !lInit
        IF ValType(M->&(EVAL(bCampo,i))) == "C"
           M->&(EVAL(bCampo,i)) := SPACE( LEN(M->&(EVAL(bCampo,i))) )
        ELSEIF ValType(M->&(EVAL(bCampo,i))) == "N"
            M->&(EVAL(bCampo,i)) := 0
        ELSEIF ValType(M->&(EVAL(bCampo,i))) == "D"
            M->&(EVAL(bCampo,i)) := dDataBase
        ELSEIF ValType(M->&(EVAL(bCampo,i))) == "L"
            M->&(EVAL(bCampo,i)) := .F.
        ENDIF
    EndIf
Next i
Return .T.

/*
Funcao    : BuscaBanco(PBanco,PReduzido)
Parametros:     PBanco:= codigo do banco
                    PReduzido:= se .T. (default) retorna nome reduzio, senao retorna nome extendido
Objetivos : Retornar Nome reduzido do banco
Autor     : Heder M Oliveira
Data/Hora : 08/10/98 15:30
Revisao   :
Obs.      :
*/
Function BuscaBanco(PBanco,PReduzido)
Local lRet:=STR0023 //"Banco não cadastrado"
default PReduzido:=.T.
SA6->( DBSETORDER(1))
If SA6->(DBSEEK(xFilial("SA6")+PBanco))
   lRet:=if(PReduzido,SA6->A6_NREDUZ,SA6->A6_NOME)
EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ AV_Justifica  ³ Autor    ³ Victor Iotti   ³ Data ³ 21/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³CoAutor   ³ Alexandro Wallauer                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Justifica uma String                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaEIC                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observa‡Æo³ NÆo usar com fontes TrueType                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
*-----------------------------*
Function AV_Justifica(cString)
*-----------------------------*
LOCAL cRetorno, nTam, cSpacs, nWinter ,nCont, cJustString

nTam  :=LEN(ALLTRIM(cString))
cSpacs:=LEN(cString)-nTam

IF cSpacs<=0
   RETURN cString
ENDIF

cString:=ALLTRIM(cString)
nWinter:=0
nCont  :=LEN(cString)

DO WHILE nCont>0

   IF SUBSTR(cString,nCont,1)=SPACE(1)
      nWinter++
      DO WHILE SUBSTR(cString,nCont,1)=SPACE(1) .and. nCont>0
          --nCont
      ENDDO
   ELSE
      nCont--
   ENDIF

END

IF nWinter=0
   RETURN cString
ENDIF

DO WHILE cSpacs>0

   cRetorno:=""
   nCont   :=LEN(cString)

   DO WHILE nCont>0

      IF SUBSTR(cString,nCont,1)=SPACE(1)
         IF cSpacs>0
            cRetorno+=SPACE(1)
            --cSpacs
         ENDIF
      ENDIF

      cRetorno+=SUBSTR(cString,nCont,1)
      nCont--

   END

   cString:=""
   FOR nCont=LEN(cRetorno) TO 1 step -1
       cString+=SUBSTR(cRetorno,nCont,1)
   NEXT

END

cJustString:=""

FOR nCont=LEN(cRetorno) TO 1 step -1
    cJustString+=SUBSTR(cRetorno,nCont,1)
NEXT

RETURN cJustString

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³E_Tran    ³ Autor ³ AVERAGE/MJBARROS      ³ Data ³ 21.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna Picture de Campos                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³E_Tran (cCampo,sAlias)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo = nome do campo no arquivo no SX3                   ³±±
±±³          ³ sAlias = nome do Alias do Campo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
FUNCTION E_Tran(cCampo,sAlias,lSoPict)

LOCAL nPos, nOrder:=SX3->(INDEXORD())
LOCAL cConteudo, cOldAlias:=ALIAS()

SX3->(DBSETORDER(2))
SX3->(DBSEEK(PADR(cCampo,10)))
SX3->(DBSETORDER(nOrder))

If lSoPict = NIL
   IF(sAlias==NIL,sAlias:=cOldAlias,)
   nPos     :=(sAlias)->(FIELDPOS(cCampo))
   cConteudo:=(sAlias)->(FIELDGET(nPos))
Else
   Return Trim(SX3->X3_PICTURE)
Endif

If ! Empty(SX3->X3_PICTURE)
   Return ( TRAN(cConteudo,AllTrim(SX3->X3_PICTURE)) )
Endif

Return cConteudo

*----------------------------------------------------------------------------
FUNCTION BuscaCCusto (PCCusto)
*----------------------------------------------------------------------------
LOCAL _LIT_CC := (SW0->(E_Tran("W0__CC")),ALLTRIM(X3TITULO()))
RETURN IF(SY3->( DBSEEK(xFilial()+PCCUSTO)), SY3->Y3_DESC ,;
                                     _LIT_CC + STR0024) //" Não cadastrado"
*----------------------------------------------------------------------------
FUNCTION Grava_Ocor (PNr_Po,PDt_Ocor,POcor,PFase)
*----------------------------------------------------------------------------
LOCAL nOldArea:=SELECT()
RecLock("SWO",.T.)
SWO->WO_FILIAL  := xFilial("SWO")
SWO->WO_PO_NUM  := PNr_PO
SWO->WO_DT      := PDt_Ocor
SWO->WO_DESC    := POcor
SWO->WO_USUARIO := SUBST(cUsuario,7,15)
IF PFase == NIL
ELSE
   SWO->WO_FASE := PFase
ENDIF
SWO->(MsUnlock())
//SWO->(DBCOMMIT())
DBSELECTAREA(nOldArea)

/*
    Funcao   : BUSCAF_F(pCODIGO,lREDUZIDO)
    Autor    : AVERAGE    
    Data     : 
    Revisao  : 
    Uso      : 
    Recebe   :
    Retorna  :

*/
FUNCTION BuscaF_F ( PCodigo,lREDUZIDO )
DEFAULT lREDUZIDO:=.F.
RETURN ( SA2->( DBSEEK(xFilial("SA2")+PCodigo) ), IF(lREDUZIDO,SA2->A2_NREDUZ,SA2->A2_NOME))



*-----------------------*
FUNCTION PO_Busca(cQual) //AWR 23/04/1999 - Usado no X3_VALID, X3_RELACAO E
*-----------------------*  X3_INIBRW do SW2
LOCAL cRet
DO CASE 
   CASE cQual = "0"

        cRet:=IF(!EMPTY(M->W2_REG_TRI),ALLTRIM(Tabela("Y2",M->W2_REG_TRI)),"")
  
   CASE cQual = "1"

        cRet:=IF(!EMPTY(SW2->W2_REG_TRI),ALLTRIM(Tabela("Y2",SW2->W2_REG_TRI)),"")
  
   CASE cQual = "2"

        SY6->(DBSEEK(xFilial("SY6")+M->W2_COND_PA+STR(M->W2_DIAS_PA,3)))
        cRet:=MSMM(SY6->Y6_DESC_P,AVSX3("Y6_VM_DESP",3),1)

   CASE cQual = "3"

        SY6->(DBSEEK(xFilial("SY6")+SW2->W2_COND_PA+STR(SW2->W2_DIAS_PA,3)))
        cRet:=MSMM(SY6->Y6_DESC_P,AVSX3("Y6_VM_DESP",3),1)

   CASE cQual = "4"

        SY6->(DBSEEK(xFilial("SY6")+M->W2_COND_EX+STR(M->W2_DIAS_EX,3)))
        cRet:=MSMM(SY6->Y6_DESC_P,AVSX3("Y6_VM_DESP",3),1)

   CASE cQual = "5"

        SY6->(DBSEEK(xFilial("SY6")+SW2->W2_COND_EX+STR(SW2->W2_DIAS_EX,3)))
        cRet:=MSMM(SY6->Y6_DESC_P,AVSX3("Y6_VM_DESP",3),1)

   CASE cQual = "6"

        M->W2_REGDESC:=IF(!EMPTY(M->W2_REG_TRI),ALLTRIM(Tabela("Y2",M->W2_REG_TRI)),"")
        cRet:=lRefresh:=.T.

ENDCASE 

RETURN cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AvButtonBar ³ Autor ³ AVERAGE-RS            ³ Data ³ 18/04/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para montagem de uma barra de Ferramentas (ToolBar)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

*----------------------------------------------------------------------*
FUNCTION AvButtonBar(oDlg,bOk,bCancel,nOpc,cToolTip,bFunction,cButton,cTitle)
*----------------------------------------------------------------------*
LOCAL oBar, bSet15, bSet24, lOk
LOCAL lVolta:=.F.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

DEFINE BUTTON oBtnCalc RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() ;
              TOOLTIP STR0025 //"Calculadora"
              oBtnCalc:cTitle:="Calc" //LRL 17/03/04 -"Calc"
DEFINE BUTTON RESOURCE "S4WB009N" OF oBar ACTION Agenda() ;
              TOOLTIP STR0026 //"Agenda"

DEFINE BUTTON oBtnGerImpre RESOURCE "S4WB010N" OF oBar ACTION OurSpool() ;
              TOOLTIP OemToAnsi(STR0027)//"Gerenciador de ImpressÆo"
              oBtnGerImpre:cTitle:="Ger.Impre" //LRL 17/03/04 -"Ger.Impre"
oBar:nGroups+=6

DEFINE BUTTON oBtnHelp RESOURCE "S4WB016N" OF oBar GROUP ;
              ACTION HelProg() TOOLTIP STR0028 //"Help de Programa"
              oBtnHelp:cTitle:= "Help" //LRL  17/03/04 - "Help"
DEFINE BUTTON oBtnButton RESOURCE cButton OF oBar GROUP ;
              ACTION (EVAL(bFunction)) TOOLTIP cToolTip
              IF cTitle != Nil             // LRL 17/03/04
                 oBtnButton:cTitle:=cTitle // Para Botão na Versão MDI este parametro
              EndIf                        // deve ser utilizado para titulo do Botão
DEFINE BUTTON oBtnOk RESOURCE "OK" OF oBar GROUP ;
              ACTION (lLoop:=lVolta,lOk:=EVAL(bOk)) ;
              TOOLTIP STR0029 //"Ok - <Ctrl-O>"
              oBtnOk:cTitle:="OK" //LRL 17/03/04 - "OK"
SETKEY(15,oBtnOK:bAction)

DEFINE BUTTON oBtnCan RESOURCE "CANCEL" OF oBar ;
       ACTION (lLoop:=.F.,EVAL(bCancel));
       TOOLTIP STR0030 //"Cancelar - <Ctrl-X>"
       oBtnCan:cTitle:="Cancelar" //LRL 17/03/04
SETKEY(24,oBtnCan:bAction)
oDlg:bSet15:=oBtnOk :bAction
oDlg:bSet24:=oBtnCan:bAction
oBar:bRClicked:={||AllwaysTrue()}
RETURN

*----------------------------------------------------------------------------
FUNCTION BuscaPais(nPais,lSigla)
*----------------------------------------------------------------------------
LOCAL cRET:=""
// Alterado por Heder M Oliveira - 7/20/1999
IF SYA->( DBSeek(xFilial("SYA")+nPais) )
   cRET:=IF(lSigla = NIL,SYA->YA_DESCR,SYA->YA_SIGLA)
ELSE
   cRET:=IF(lSigla = NIL,STR0037,'***')//"Pais não cadastrado"
ENDIF
RETURN cRET


/*
    Funcao   : E_FIELD2(pChaveP,cAlias1,nOrdem1,pRet1,pChaveP2,nCol)
    Autor    : Heder M Oliveira    
    Data     : 13/07/99 112:01
    Revisao  : 13/07/99 112:01
    Uso      : Retornar descrições para campos virtuais, inclusive de MSMM
    Recebe   : pCHAVEP :=chave de pesquisa sobre o alias
                           cALIAS1 :=alias que sera pesquisado
                           nORDEM1 :=ordem a ser utilizada na pesquisa
                           
                           pCHAVEP2:=se informado, esta chave indica o campo que 
                                                 sera utilizado na pesquisa para MSMM
                           nCOL    :=numero de colunas que deve ser retornado pelo MSMM
    Retorna  :

*/
FUNCTION E_FIELD2(pCHAVEP,cALIAS1,nORDEM1,pRET,pCHAVEP2,nCOL)
        LOCAL cRET:=""
    Local lInclui
    
    lInclui := IF(TYPE("Inclui")=="L",Inclui,.F.)
    
        DEFAULT nCOL:=60
   
        BEGIN SEQUENCE
        IF EMPTY(pChaveP) .Or. lInclui
           Break
        Endif
      
                IF ( pcount()<3 )
                        Help("",1,"AVG0001024")//"Erro no uso da E_FIELD2."###"Erro"
                        break
                ENDIF
      
                (cALIAS1)->(DBSETORDER(nORDEM1))                
                (cALIAS1)->(DBSEEK(XFILIAL(cALIAS1)+pCHAVEP))
      
                IF (pCHAVEP2#NIL  )
            cRET:=(cALIAS1)->(MSMM(&pCHAVEP2,nCOL,1))
                ELSEIF (pRET#NIL)
                        cRET:=(cALIAS1)->(&pRET)
                ELSE
                        Help("",1,"AVG0001025")//"Não foi informado identificador de retorno."###"Erro"
                        break
                ENDIF
        ENDSEQUENCE

RETURN cRET

Function BuscaITEM(pCHAVE)
    Local cRet:=""
        BEGIN SEQUENCE
        SB1->( DBSETORDER(1))
        If SB1->(DBSEEK(xFilial("SB1")+pCHAVE))
            cRet:=SB1->B1_DESC
                EndIf
        ENDSEQUENCE
Return cRet

/*
    Funcao   : ComboSX5(cTABELA,lESPACO)
    Autor    : Heder M Oliveira    
    Data     : 19/07/99 16:52
    Revisao  : 19/07/99 16:52
    Uso      : Retornar um vetor para ser usado como list-box
    Recebe   : Codigo da tabela no sx5
    Retorna  : vetor com codigo+descricao

*/
FUNCTION ComboSX5(cTABELA,lESPACO)
    LOCAL aRET:={},nRECNOSX5:=SX5->(RECNO())
	DEFAULT lESPACO:=.T.
    IF SX5->(DBSEEK(xFilial("SX5")+cTABELA))
        WHILE !SX5->(EOF()) .AND. xFIlial("SX5") == SX5->X5_FILIAL .AND. SX5->X5_TABELA == cTABELA
			IF ( lESPACO )
               AADD(aRET,SX5->X5_CHAVE+"-"+X5DESCRI())
			ELSE
            AADD(aRET,ALLTRIM(SX5->X5_CHAVE)+"-" +ALLTRIM(X5DESCRI()))
			ENDIF
            SX5->(DBSKIP())
        ENDDO
    ENDIF
    SX5->(DBGOTO(nRECNOSX5))
RETURN aRET



/*
    Funcao   : ComboX3BOX(cCAMPO)
    Autor    : Heder M Oliveira    
    Data     : 20/07/99 09:50
    Revisao  :
    Uso      : Criar um vetor com conteudo do X3_BOX de um campo para ser
                usado em list-box
    Recebe   : Campo
    Retorna  : vetor com codigo+descricao
    Revisao  : Cristiano A. Ferreira 
               15/09/1999 15:59

*/
FUNCTION ComboX3BOX(cCAMPO,cCBOX)
   LOCAL aRET:={},nCONT
   
   IF Empty(cCBOX)
      cCBOX:=AVSX3(UPPER(ALLTRIM(cCampo)))[12]
   Endif
   
   BEGIN SEQUENCE 
      While !Empty(cCBOX)
         nCONT:=AT(";",cCBOX)
         IF nCont == 0
            AADD(aRET,AllTrim(cCBOX))
            Exit
         Else
            AADD(aRET,AllTrim(SUBSTR(cCBOX,1,nCONT-1)))
         Endif 
         cCBOX:=SUBSTR(cCBOX,nCONT+1)
      Enddo
   ENDSEQUENCE
   
RETURN aRET

/*
    Funcao   : BSCBOX
    Autor    : Heder M Oliveira    
    Data     : 20/07/99 17:27
    Revisao  : 20/07/99 17:27
    Uso      : Retornar descricao de um campo que tem valor baseado no X3_CBOX
    Recebe   :
    Retorna  :

*/
FUNCTION BSCXBOX(cCAMPO,cESCBOX)
    Local cRet:=STR0042,nINC,nCONT //"ITEM NAO CADASTRADO"
    LOCAL cCBOX:=AVSX3(cCAMPO)[12]
    BEGIN SEQUENCE
        FOR nINC:=1 TO LEN(cCBOX)
            nCONT:=AT(";",cCBOX)
            nCONT:=IF(nCONT==0,LEN(cCBOX)+3,nCONT)
            IF LEFT(cCBOX,1)=cESCBOX
                cRET:=SUBSTR(cCBOX,3,nCONT-3)
                EXIT
            ENDIF
            cCBOX:=SUBSTR(cCBOX,nCONT+1)
        NEXT nINC
    ENDSEQUENCE
Return cRet

/*
Funcao      : ArrayBrowse(cAlias)
Parametros  : cAlias   := Alias do arquivo no SX3
              cAliasDad:= (opcional) Alias do browse, de onde vem a informacao
                          Exemplo: TRB
Retorno     : Array para ser passado para a MSSELECT
Objetivos   : Montar a MSSELECT, com as caracteristicas do SX3
Autor       : Cristiano A. Ferreira
Data/Hora   : 16/07/99 16:37
Revisao     : 28/02/2000 10:43
Obs.        :
*/
FUNCTION ArrayBrowse(cAlias,cAliasDad)

Local aOrd := SaveOrd("SX3")

LOCAL aRet := {}
LOCAL aField

Default cAliasDad := cAlias

SX3->(dbSetOrder(1))
SX3->(dbSeek(cAlias))

While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias

   IF SX3->X3_NIVEL > cNivel .Or. ! X3Uso(SX3->X3_USADO) .Or. SX3->X3_TIPO == "M"
      SX3->(dbSkip())
      Loop
   Endif
   
   IF Upper(SX3->X3_BROWSE) != "S"
      SX3->(dbSkip())
      Loop
   Endif
   
   IF Empty(SX3->X3_PICTURE)
      aField := { &("{|| "+cAliasDad+"->("+SX3->X3_CAMPO+") }"),"", OemToAnsi(X3TITULO()) }
   Else
      aField := { &("{|| Transf("+cAliasDad+"->("+SX3->X3_CAMPO+"),'"+AllTrim(SX3->X3_PICTURE)+"') }"),"", OemToAnsi(X3TITULO()) }
   Endif
   
   IF SX3->X3_CONTEXT == "V"
      aField[1] := NIL
   Endif
   
   IF ! Empty(SX3->X3_INIBRW)
      aField[1] := &("{|| "+cAliasDad+"->("+SX3->X3_INIBRW+") }")
   Endif
   
   IF aField[1] != Nil
      aAdd(aRet,aField)
   Endif
   
   SX3->(dbSkip())
Enddo

RestOrd(aOrd)

Return aRet

/*
    Funcao   : BUSCACLIENTE(pCODIGO)
    Autor    : AVERAGE    
    Data     : 
    Revisao  : 
    Uso      : 
    Recebe   :
    Retorna  :

*/
FUNCTION BuscaCliente (PCliente,lREDUZIDO)
   LOCAL cRET:=""
   DEFAULT lREDUZIDO:=.F.
   IF SA1->( DBSEEK(xFilial("SA1")+PCliente) )
      cRET:=IF(lREDUZIDO,SA1->A1_NREDUZ,SA1->A1_NOME)
   ENDIF          
RETURN cRET


/*
Funcao      : AVReplace(cOrigem,cDestino)
Parametros  : cOrigem  := Alias do arquivo Origem ou "M" para variavel de memoria
              cDestino := Alias do arquivo Destino ou "M" para variavel de mem.
Retorno     : Nenhum
Objetivos   : Gravar dados de um arquivo a partir de outro
Autor       : Cristiano A. Ferreira
Data/Hora   : 27/07/99 11:34
Revisao     : Gravação de campos virtuais, qdo destino for uma Work.
Obs.        :
*/
FUNCTION AVReplace(cOrigem,cDestino)

Static aCposV
Local i, nFieldCount
Local cFieldO, bFieldO
Local cFieldD, bFieldD
Local cPrefixoD := Upper(IF(Left(cDestino,1) == "S",Right(cDestino,2),Right(cDestino,3)))
Local lCopyVirtual := .f.
Local aOrdSX3, bLastHandler, xData

Local cPrefixo, cVar1, cVar2

Default cOrigem  := "M"

Begin Sequence

   cOrigem  := Upper(AllTrim(cOrigem))
   cDestino := Upper(AllTrim(cDestino))

   IF cOrigem == cDestino
      Help("",1,"AVG0001026",,STR0044 +ProcName(1)+STR0045 +ProcLine(1),2,18)//"Alias do arquivo Origem igual ao Destino."//"Rotina: "//"Linha: "###"Erro na função AVReplace"
      Break
   Endif
   
   IF cDestino == "M"
      Help("",1,"AVG0001027",,STR0048+ProcName(1)+STR0049+ProcLine(1),2,1)//"Alias Destino não pode ser M !"//"Rotina: "//"Linha: "###"Erro na função AVReplace"
      Break
   Endif

   IF Select(cOrigem) == 0 .And. cOrigem != "M"
      Help("",1,"AVG0001028",,STR0052+ProcName(1)+STR0053+ProcLine(1),2,1)//"Alias do arquivo Origem não existe."//"Rotina: ""Linha: "###"Erro na função AVReplace"
      Break
   Endif
   
   IF Select(cDestino) == 0
      Help("",1,"AVG0001029",,STR0056+ProcName(1)+STR0057+ProcLine(1),2,1)//"Alias do arquivo Destino não existe."//"Rotina: "//"Linha: "###"Erro na função AVReplace"
      Break
   Endif
   
   // by CAF 13/01/2005 - Copiar campos virtuais para Work.
   IF ValType(aCposV) == "A" .And. aCposV[1] == cOrigem
      lCopyVirtual := .t.
   Else
      aCposV  := NIL
      aOrdSX3 := SaveOrd("SX3",1)
      
      IF !SX3->(dbSeek(cDestino)) .And. SX3->(dbSeek(cOrigem))
         // Se a Origem for um campo do Dicionário e o Destino for uma Work (não está no SX2)
         
         // Montar array com os campos virtuais.
         aCposV := {cOrigem}
         
         // SX3 já posicionado pelo seek acima
         While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cOrigem
            IF SX3->X3_CONTEXT == "V" .And. !Empty(SX3->X3_RELACAO)
               IF (cDestino)->(FieldPos(SX3->X3_CAMPO)) > 0
                  lCopyVirtual := .t.                     
                  aAdd(aCposV,SX3->X3_CAMPO)
               Endif
            Endif            
            SX3->(dbSkip())
         Enddo       
         
         IF !lCopyVirtual
            aCposV := NIL
         Endif
                  
      Endif
      RestOrd(aOrdSX3,.T.)                  
   Endif
   
   IF cOrigem != "M"
      nFieldCount := (cOrigem)->(FCount())
   Else
      nFieldCount := (cDestino)->(FCount())
   Endif

   For i:=1 To nFieldCount
   
      cFieldO := cFieldD := bFieldO := bFieldD := Nil
      
      IF cOrigem != "M"
         cFieldO := (cOrigem)->(FieldName(i))
      Else
         cFieldD := (cDestino)->(FieldName(i))
      Endif
      
      IF Empty(cFieldO) .And. Empty(cFieldD)
         Loop
      Endif
      
      IF Empty(cFieldO)
         bFieldO := MemVarBlock(cFieldD)
         IF TYPE("M->"+cFieldD) = "U"
            Loop
         Endif
      Else
         bFieldO := FieldWBlock(cFieldO,Select(cOrigem))
      Endif

      //IF Empty(Eval(bFieldO))
      //   Loop
      //Endif
      
      IF Empty(cFieldD)
         IF cDestino == "M"
            bFieldD := MemVarBlock(cFieldO)
            // IF bFieldD == Nil
            IF ValType(bFieldD) != "B"
               Loop
            Endif
         Else
            IF (cDestino)->(FieldPos(cFieldO)) == 0
               Loop
            Else
               bFieldD := FieldWBlock(cFieldO,Select(cDestino))
            Endif
         Endif
      Else
         bFieldD := FieldWBlock(cFieldD,Select(cDestino))
      Endif
      
      IF Empty(cFieldD)
         cFieldD := cFieldO
      Endif
      
      //IF "FILIAL" $ Upper(cFieldD)
      //   Eval(FieldWBlock(cFieldD,Select(cDestino)),xFilial(cDestino))
      //   Loop
      //Endif
      
      // RA - 08/11/2003 - O.S. 1177/03 - Inicio
      // A gravacao da Filial esta no Final da Funcao 
      // by CAF 02/02/2005 - Alteração para tratar o prefixo do campo, estava com problema nos arquivos
      // Header e Detail
      If cPrefixoD+"_FILIAL" == Upper(AllTrim(cFieldD))
         Loop
      EndIf
      // RA - 08/11/2003 - O.S. 1177/03 - Final
      
      Eval(bFieldD,Eval(bFieldO))
   Next i

   // by CAF 13/01/05 - Gravação dos campos virtuais 
   IF ValType(aCposV) == "A"
      aOrdSX3 := SaveOrd("SX3",2)
      For i:=2 To Len(aCposV)
         cFieldD := aCposV[i]
         bFieldD := FieldWBlock(cFieldD,Select(cDestino))

         // Pegar inicializador padrão
         SX3->(dbSeek(cFieldD))
         IF !Empty(bFieldO)
            bFieldO := "{|| "+SX3->X3_RELACAO+" }"
         Else
            Loop
         Endif
         
         bLastHandler := ErrorBlock({||.f.})
         Begin Sequence
            bFieldO := &bFieldO         
            xData := Eval(bFieldO)
            IF ValType(xData) == ValType(Eval(bFieldD))                        
               Eval(bFieldD,xData)
            Endif
         End Sequence
         ErrorBlock(bLastHandler)
      Next i
      RestOrd(aOrdSX3,.t.)
   Endif

   // RA - 08/11/2003 - O.S. 1177/03 - Inicio
   // Se existir o campo Filial no Arquivo Destino, grava nele a xFilial() 
   // by CAF 02/02/2005 - Revisão gravação do campo filial
   IF (cDestino)->(FieldPos(cPrefixoD+"_FILIAL")) != 0
      (cDestino)->(FieldPut(FieldPos(cPrefixoD+"_FILIAL"),xFilial(cDestino)))
   EndIf
   
   // by CAF 02/02/2005 - Gravação dos campos memos automaticamente.
   /*
   IF Type("aMemos") == "A"     
      For i := 1 to Len(aMemos)
         cPrefixo := Substr(aMemos[i][1],1,At("_",aMemos[i][1])-1)                           
         cPrefixo := IF(Len(cPrefixo) == 2, "S"+cPrefixo, cPrefixo)
         
         IF cPrefixo <> cDestino
            Loop
         Endif         
         
         IF Type("M->"+aMemos[i][1]) <> "C" .Or.Type("M->"+aMemos[i][2]) <> "C" 
            Loop
         Endif
         
         cVar1 := aMemos[i][1]
         cVar2 := aMemos[i][2]
         
         MSMM(&cVar1,TamSx3(aMemos[i][2])[1],,&cVar2,1,,,cDestino,aMemos[i][1])
         // Locar o registro, pois a MSMM desaloca o registro.
         (cDestino)->(RecLock(cDestino,.F.))         
      Next i
   Endif 
   */

End Sequence
   
Return NIL

/*
Funcao      : AVKey(xInformacao,cCpo)
Parametros  : xInformacao := Informacao a ser pesquisada
              cCpo        := Campo no qual a informacao sera formatada
Retorno     : Informacao a ser pesquisada 
Objetivos   : Formatar a informacao de pesquisa de acordo com o SX3
Autor       : Cristiano A. Ferreira
Data/Hora   : 04/08/99 11:14
Revisao     :
Obs.        :
*/
FUNCTION AVKey(xInformacao,cCpo)

Local cRet := "", aSX3, cType, cMsg

Begin Sequence

   aSX3 := AVSX3(cCpo)
   
   IF aSX3[3] == 0 //Se o tamanho eh zero, logo nao achou no SX3
      Break
   Endif

   cType := ValType(xInformacao)
   
   do Case
      Case cType == "N"
         cRet := Str(xInformacao,aSX3[3],aSX3[4])
      
      Case cType == "D"
         cRet := Dtos(xInformacao)
      
      Case cType == "C"
         IF Len(xInformacao) > aSX3[3]
            cRet := Left(xInformacao,aSX3[3])
         Else
            cRet := xInformacao+Space(aSX3[3]-Len(xInformacao))
         Endif   
      
   OtherWise

      cMsg := STR0059+"  " //"Erro no uso da função AVKey:"
      cMsg += STR0060+"  " //"Função não compatível com o tipo de dado !"
      cMsg += STR0061+ProcName(1)+STR0062+LTrim(Str(ProcLine(1))) //"Procedure "###", linha "
      
      Help("",1,"AVG0001030",,cMsg,1,1) //MsgStop(cMsg,"Aviso")
         
   end Case
   
End Sequence

Return cRet

*----------------------------*
FUNCTION ExtPlusE(Valor,Moeda)
*----------------------------*
Local SingMoeda,PlurMoeda,SingCent,PlurCent, Extenso:="", ParteInteira,;
      VlString, Bilhoes, Milhoes, Milhares, Centenas, Centavos
Local aOrd := SaveOrd({"SYF","EE2"})
Local bRestore := {|| RestOrd(aOrd) }
// by CAF 28/08/2002 - Codigo do Idioma Ingles
Local cIngles := AvKey("INGLES","X5_CHAVE")

// ** By JBJ - 11/10/02 - 14:26 - Codigo do Idioma Ingles a partir do parâmetro MV_AVG0037.
If GetMv("MV_AVG0037",.t.,) // Parametro existe?
   cIngles := GetMv("MV_AVG0037",.f.,)
   If Empty(cIngles) .Or. cIngles == "."
      cIngles:=AvKey("INGLES","X5_CHAVE")
   EndIf
EndIf

IF Empty(Posicione("SX5",1,xFilial("SX5")+"ID"+cIngles,"X5_DESCRI"))
   // Quando integrado com o SAP, utiliza "I"
   cIngles := AvKey("I","X5_CHAVE")
Endif

cIngles := cIngles+"-"+Tabela("ID",cIngles)

SYF->(dbSetOrder(1))
EE2->(dbSetOrder(1))

IF ! SYF->(DBSEEK(xFilial()+Moeda))
   Eval(bRestore)
   RETURN "****** INVALID CURRENCY *******"
ELSE
   if ! EE2->(DBSEEK(xFilial()+"4*"+AVKey(cIngles,"EE2_IDIOMA")+AVKey(Moeda,"EE2_COD")))
      RETURN "*** DESCRICAO EM INGLES NAO CADASTRADO PARA A MOEDA "+MOEDA
   endif
   SingMoeda:= ALLTRIM(EE2->EE2_DESC_S)
   PlurMoeda:= ALLTRIM(EE2->EE2_DESC_P)
   SingCent := STR0063 //"Cent"
   PlurCent := STR0064 //"Cents"
ENDIF

Eval(bRestore)

IF Valor <= 0
   RETURN STR0065 //"Zero"
ELSEIF Valor > 999999999999.99
   RETURN STR0066 //"*** Error: Value bigger than 999.999.999.999,99 ***"
ENDIF

VlString    := STRZERO(Valor,15,2)
ParteInteira:= VAL(SUBSTR(VlString,01,12))
Bilhoes     := SUBSTR(VlString,01,3)
Milhoes     := SUBSTR(VlString,04,3)
Milhares    := SUBSTR(VlString,07,3)
Centenas    := SUBSTR(VlString,10,3)
Centavos    := "0"+SUBSTR(VlString,14,2)

IF VAL(Bilhoes) # 0
   Extenso:= VlCentenas(Bilhoes)+IF(VAL(Bilhoes) = 1,STR0067,STR0068)//" billion"###" billions"
ENDIF

IF VAL(Milhoes) # 0
   Extenso:= Extenso + IF(LEN(Extenso)#0," , ","") + ;
            VlCentenas(Milhoes) + IF(VAL(Milhoes) = 1,STR0069,STR0070)//" million"###" millions"
ENDIF

IF VAL(Milhares) # 0
   Extenso:= Extenso + IF(LEN(Extenso)#0," , ","") + ;
            VlCentenas(Milhares) + STR0071 //" thousand"
ENDIF

IF VAL(Centenas) # 0
   Extenso:= Extenso + IF(LEN(Extenso)#0," , ","") + VlCentenas(Centenas) //Extenso + IF(LEN(Extenso)#0," and ","") + VlCentenas(Centenas)
ENDIF

IF ParteInteira # 0
   IF ( VAL(Bilhoes)  # 000 .OR.  VAL(Milhoes)  # 000 ) .AND.;
      ( VAL(Milhares) = 000 .AND. VAL(Centenas) = 000 )
       Extenso:= Extenso //+ " of"
   ENDIF
   Extenso:= Extenso + IF(ParteInteira=1," " + SingMoeda," " + PlurMoeda)
ENDIF

IF VAL(Centavos) # 0
   Extenso:= Extenso + IF(LEN(Extenso)#0," and ","") + ;
            VlCentenas(Centavos) + IF(VAL(Centavos)=1," " + SingCent," " + PlurCent)
ENDIF                                                

RETURN (UPPER(SUBSTR(Extenso,1,1))+SUBSTR(Extenso,2))

*--------------------------*
FUNCTION VlCentenas(Numero)
*--------------------------*
LOCAL VlExtenso:= "", Num1:= VAL( SUBSTR(Numero,1,1) ),;
      Num2:= VAL( SUBSTR(Numero,2,1) ), Num3:= VAL( SUBSTR(Numero,3,1) )

LOCAL Unidades:={STR0072, STR0073, STR0074, STR0075, STR0076, STR0077, STR0078    ,;//"one"###"two"###"three"###"four"###"five"###"six"###"seven"
				  STR0079,STR0080, STR0081, STR0082, STR0083, STR0084, STR0085 ,; //"eight"###"nine"###"ten"###"eleven"###"twelve"###"thirteen"###"fourteen"
               STR0086, STR0087, STR0088, STR0089, STR0090}//"fifteen"###"sixteen"###"seventeen"###"eighteen"###"nineteen"

LOCAL Dezenas:={STR0091, STR0092, STR0093, STR0094, STR0095,;//"ten"###"twenty"###"thirty"###"forty"###"fifty"
              STR0096, STR0097, STR0098, STR0099}//"sixty"###"seventy"###"eighty"###"ninety"

LOCAL Centenas:={STR0100, STR0101, STR0102, STR0103           ,;//"one hundred"###"two hundred"###"three hundred"###"four hundred"
               STR0104, STR0105, STR0106, STR0107     ,;//"five hundred"###"six hundred"###"seven hundred"###"eight hundred"
               STR0108}//"nine hundred"

IF Num1 # 0
   IF Num1 = 1 .AND. Num2 = 0 .AND. Num3 = 0
      VlExtenso:= STR0109 //"One Hundred"
   ELSE
      VlExtenso:= Centenas[Num1]
   ENDIF
ENDIF

IF Num2 # 0
   IF Num2 < 2
      // VlExtenso:= VlExtenso + IF(LEN(VlExtenso)#0," and ","") + Unidades[(Num2*10+Num3)]
      VlExtenso:= VlExtenso+" "+Unidades[(Num2*10+Num3)]
   ELSE
      VlExtenso:= VlExtenso + IF(LEN(VlExtenso)#0," and ","") + Dezenas[Num2]
      IF Num3 # 0
        // VlExtenso:= VlExtenso + IF(LEN(VlExtenso)#0," and ","") + Unidades[Num3]
        VlExtenso:= VlExtenso+" "+Unidades[Num3]
      ENDIF
   ENDIF
ELSEIF Num3 # 0
   // VlExtenso := VlExtenso+IF(LEN(VlExtenso)#0," and ","") + Unidades[Num3]
   VlExtenso:= VlExtenso+" "+Unidades[Num3]
ENDIF

RETURN (VlExtenso)

/*
Funcao      : IsVazio(cAlias,bCond)
Parametros  : cAlias := Alias do Arquivo
              bCond  := Code Block que retorna .T. ou .F. (opicional)
Retorno     : .T./.F.
Objetivos   : Verificar se o arquivo tem registros 
Autor       : Cristiano A. Ferreira
Data/Hora   : 04/08/99 11:14
Revisao     :
Obs.        :
Exemplo     : IsVazio("SW2",{|| W2_MARCA == cMarca})
*/
Function IsVazio(cAlias,bCond)

Local lRet    := .T.
Local nRecOld := (cAlias)->(RecNo())

Local bWhile  := {|| .t.}
Local cCpo   

Default bCond := {|| .t. }

Begin Sequence

   IF At("FILIAL",(cAlias)->(IndexKey())) != 0
      (cAlias)->(dbSeek(xFilial()))
      cCpo   := IF(Left(cAlias,1) == "S",Subst(cAlias,2),cAlias)+"_FILIAL"
      bWhile := {|| FieldGet(FieldPos(cCpo)) == xFilial(cAlias) }
   Else
      (cAlias)->(dbGoTop())
   Endif
   
   While (cAlias)->(!Eof() .And. Eval(bWhile))
      IF ! Eval(bCond)
         (cAlias)->(dbSkip())
         Loop
      Endif
      
      lRet := .F.
      
      Exit
   Enddo

End Sequence

(cAlias)->(dbGoTo(nRecOld))

Return lRet
   

/*
Funcao      : saveOrd
Parametros  : xAlias := Nome do Alias ou Array com Nome dos Alias
              nOrdem := Nova Ordem a ser Posicionado
                        Usado qdo salva um alias
Retorno     : Array com a ordem, e registro salvo
Objetivos   : Salvar a Ordem e o Registro
Autor       : Cristiano A. Ferreira
Data/Hora   : 27/09/99 11:32
Revisao     :
Obs.        :
*/
Function saveOrd(xAlias,nOrdem)
Local aRet:={}, cAlias, i

xAlias := if(ValType(xAlias) == "C",{xAlias},xAlias)

Begin Sequence
   For i:=1 To Len(xAlias)
      cAlias := xAlias[i]
      aAdd(aRet,{cAlias,(cAlias)->(IndexOrd()),(cAlias)->(RecNo())})
      IF nOrdem != nil .And. Len(xAlias) == 1
         (cAlias)->(dbSetOrder(nOrdem))
      Endif
   Next i
End Sequence

Return aRet

/*
Funcao      : restOrd
Parametros  : aOrd := Array retornado pela salveOrd
Retorno     : Nenhum
Objetivos   : Restaurar a Ordem e o Registro
Autor       : Cristiano A. Ferreira
Data/Hora   : 27/09/99 11:36
Revisao     :17/04/2000 Heder M Oliveira 
Obs.        :
*/
Function restOrd(aOrd,lReg)
Local i, cAlias
default lReg:=.f.
Begin Sequence
   For i:=1 To Len(aOrd)
      cAlias := aOrd[i][1]
      (cAlias)->(dbSetOrder(aOrd[i][2]))

      // by CAF 28/10/02 IF lReg
      // Verificar se o Nro. do Registro é válido, para executar o dbGoTo
      IF lReg .And. aOrd[i][3] > 0
         (cAlias)->(dbGoTo(aOrd[i][3]))
      ENDIF
   Next
End Sequence
Return NIL

/*
Funcao      : AVSeekLast
Parametros  : cKey      := Chave a ser pesquisada
              lSoftSeek := Qdo true, se nao encontrar posiciona na ocorrencia mais
                           proxima. (opcional)
Retorno     : .T./.F.
Objetivos   : Pesquisa a ultima ocorrencia de xKey
Autor       : Cristiano A. Ferreira
Data/Hora   : 29/08/99 14:23
Revisao     : 01/12/05 - João Pedro Macimiano Trabbold - Tratamentos para os caracteres '9', 'Z' e 'z'.
Obs.        :
*/
Function AVSeekLast(cKey,lSoftSeek)
Local lFound := .f.
Local nRecNo := 0  
Local bIndexKey := &("{|| "+IndexKey()+" }")
Local cAux, cRight, aCpo, cIndKey, n, cAtu, cCpo, cCpo2, nLen, nStart, lStop, aInd
Local nLenKey := Len(cKey)
Local lSelect
Default lSoftSeek := .f.

Begin Sequence   
   IF Len(Eval(bIndexKey)) < nLenKey
      cKey := Left(cKey,Len(Eval(bIndexKey)))
   Endif
   
   cRight := Right(cKey,1)
  
   // ** JPM - 01/12/05
   If Len(cRight) > 0
      lSelect := (RddName() == "TOPCONN" .And. !((Asc(cRight) >= 48 .And. Asc(cRight) <= 56 ) .Or.; // números de 1 a 8
                                                 (Asc(cRight) >= 65 .And. Asc(cRight) <= 89 ) .Or.; // letras de 'A' a 'Y'
                                                 (Asc(cRight) >= 97 .And. Asc(cRight) <= 121))  )   // letras de 'a' a 'y'
   Else
      lSelect := .f.
   EndIf
   
   If lSelect
      aCpo := {}
      aInd  := {}
      cIndKey := AllTrim(IndexKey())
      nStart  := 1
      lStop := .f.
      // separa as chaves passadas no seek
      While Len(AllTrim(cIndKey)) > 0 // enquanto houver chave a ser tratada
         n := At("+",cIndKey) // procura o próximo sinal '+'
         If n > 0
            cCpo := AllTrim(SubStr(cIndKey,1,n-1)) // separa um campo da chave
            cIndKey := SubStr(cIndKey,n+1)         // recorta a chave, tirando o campo que foi separado, juntamente com o '+'
         Else
            cCpo := AllTrim(cIndKey) //separa o último campo da chave.
            If Len(cCpo) = 0
               Exit
            EndIf
            cIndKey := ""
         EndIf
         
         If !lStop
            nLen := Len(&(cCpo)) // tamanho do campo
            cAtu := SubStr(cKey,nStart,nLen) // chave passada para este campo
            If Len(cAtu) = 0 // se não passou a chave atual
               lStop := .t.  // não armazena mais as chaves no array de chaves, apenas no array dos campos de ordenação (aInd)
            EndIf
         EndIf
         
         If (n := At("DTOS",Upper(cCpo))) > 0 /* as chaves do SIX costumam usar DTOS (pra data) e STR (para numérico), porém o  
                                                 SQL reconhece apenas o STR, e o DTOS já é o formato de data do protheus no SQL */
            cCpo2 := StrTran(Upper(cCpo),"DTOS","")
         Else
            cCpo2 := cCpo
         EndIf

         If !lStop
            AAdd(aCpo,{cCpo2,cAtu,1,cCpo})
            nStart := (nStart + nLen)
         EndIf
         AAdd(aInd, cCpo2)
      EndDo
      AvAuxSeekLast(aCpo,aInd) // procura através de Query
   Else
      cAux := Substr(cKey,1,nLenKey-1)+Chr(Asc(cRight)+1)
      dbSeek(cAux,.t.)
      dbSkip(-1)
   EndIf
   // ** JPM
   
   lFound := (cKey == Left(Eval(bIndexKey),nLenKey))
   
   IF ! lSoftSeek .And. !lFound
       DbGoBottom() // Eof - chave nao encontrada.
       DbSkip()
   Endif
   
End Sequence

If Select("WkSeek") > 0
   WkSeek->(DbCloseArea())
EndIf                                                      

Return lFound

/*
Função     : AvAuxSeekLast()
Objetivos  : executar a query para AvSeekLast
Parâmetros : aCpo -> array bidimensional com campos
             aInd -> array unidimensional com indice
Autor      : João Pedro Macimiano Trabbold
Data/Hora  : 01/12/05 às 10:53
Obs.       : Função Recursiva.
*/
*--------------------------------------*
Static Function AvAuxSeekLast(aCpo,aInd)
*--------------------------------------*
Local cQry, i, j, cCpo, cAlias := Alias(), nLike, cVar, nLen

Begin Sequence
   cVar := aCpo[Len(aCpo)][2]
   If ValType(cVar) = "C" .And. (nLen := Len(&(aCpo[Len(aCpo)][4])) - Len(cVar)) > 0
      aCpo[Len(aCpo)][2] += Repl(Chr(255),nLen)
   EndIf
   
   cQry := "Select R_E_C_N_O_ REC From " + RetSqlName(Alias()) + " " + Alias() + " "
   cQry += "Where D_E_L_E_T_ <> '*' "
   For i := 1 To Len(aCpo)
      cQry += "And " + aCpo[i][1] + If(i==Len(aCpo)," > "," = ") + " '" + aCpo[i][2] + "' "
   Next
   i--

   cCpo  := AllTrim(cVar)
   nLike := aCpo[i][3]
   
   cQry += "And " + aCpo[i][1] + " Like '" + Left(cCpo,Len(cCpo)-nLike) + Repl("%",nLike)+ "' "
     
   cQry += "Order By "
   For j := 1 To Len(aInd)
      cQry += aInd[j] + ", "
   Next
   cQry += "R_E_C_N_O_ " // o recno é sempre o último elemento da chave, 
   
   aCpo[Len(aCpo)][2] := cVar
   
   cQry:=ChangeQuery(cQry)
   dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "WkSeek", .F., .T.)
   DbSelectArea(cAlias)
   If WkSeek->(EoF())
      WkSeek->(DbCloseArea())
      If nLike > Len(cCpo)
         If Len(aCpo) > 1
            ADel(aCpo,Len(aCpo))
            ASize(aCpo,Len(aCpo)-1)
         Else
            DbGoBottom()
            Return Nil
         EndIf
      Else
         aCpo[i][3]++ //incrementa o número de caracteres-coringa no Like
      EndIf
      AvAuxSeekLast(aCpo,aInd)
   Else
      DbGoTo(WkSeek->REC)
      DbSkip(-1)
   EndIf
   
End Sequence

Return Nil

/*
    Funcao   : SETMV(cID,xVALOR)
    Autor    : Heder M Oliveira    
    Data     : 27/10/99 9:19
    Revisao  : 27/10/99 9:19
    Uso      : Gravar Variavel no SX6
    Recebe   : cID := Variavel MV_???????
			   xVALOR:=valor a ser gravado
    Retorna  : .T./.F.

*/
FUNCTION SETMV(cID,xVALOR)
   LOCAL lRET:=.F.,nOLDAREA:=SELECT()
   BEGIN SEQUENCE
	  DO CASE
//               CASE VALTYPE(xVALOR)=="D"
//                  xVALOR:=DTOC(xVALOR)
		 CASE VALTYPE(xVALOR)=="L"
		    xVALOR:=IF(xVALOR,"T","F")
		 CASE VALTYPE(xVALOR)=="N"
		    xVALOR:=STR(xVALOR)
	  END
          If VALTYPE(xVALOR)=="D"
             PutMv(cID, xValor)
          ElseIF SX6->(DBSEEK(SM0->M0_CODFIL+cID)) .OR. SX6->(DBSEEK("  "+cID))
		 RECLOCK("SX6",.F.)
		 SX6->X6_CONTEUD:=xVALOR
                 SX6->X6_CONTSPA:=xVALOR
                 SX6->X6_CONTENG:=xVALOR
		 SX6->(MSUNLOCK()) 
		 lRET:=.T.
          Else
                 Help(" ",1,"AVG0000086",cId,2,1)
	  ENDIF
   END SEQUENCE
   DBSELECTAREA(nOLDAREA)
RETURN lRET

*---------------------------------*
Function E_MarkbAval(oMark,bBlock)
*---------------------------------*
IF VALTYPE(oMark) = "O" .AND. VALTYPE(bBlock) = "B"
   oMark:bAval:=bBlock
ENDIF
RETURN NIL

/*
Funcao      : SizeGets(oDlg)
Parametros  : oDlg 
Retorno     : NIL
Objetivos   : Acerta o size dos gets baseado no len das variaveis ou pictures
Autor       : Cristiano A. Ferreira
Data/Hora   : 04/11/99 10:41
Revisao     : 
Obs.        :
*/
Function SizeGets(oDlg)

Local i, nWidth
Local oGet, cPict, nLen, xBuffer
Local nAux := oDlg:GetWidth("A")

Begin Sequence
   For i:=1 To Len(oDlg:aControls)
     
      IF oDlg:aControls[i]:ClassName() != "TGET"
         Loop
      Endif
      
      oGet := oDlg:aControls[i]
      xBuffer := Eval(oGet:bSetGet)
      
      IF !Empty(cPict:= oGet:oGet:picture)
         nLen := Len(Transform(xBuffer,cPict))
      Else
         cType := ValType(xBuffer)
         do Case
            Case cType == "C"
               nLen := Len(xBuffer)
            Case cType == "N"
               nLen := 10
            Case cType == "D"
               nLen := 10
         End Case
ENDIF

      nWidth := nAux*nLen
   
      oGet:nWidth := nWidth
      oGet:Refresh()
   Next
End Sequence   

RETURN NIL

/*
Funcao      : ValidAll(oDlg)
Parametros  : oDlg 
Retorno     : .T./.F.
Objetivos   : Executa todas a validacoes da janela
Autor       : Cristiano A. Ferreira
Data/Hora   : 04/11/99 10:41
Revisao     :
Obs.        :
 */
Function ValidAll(oDlg)

Local bReadVar := MemVarBlock("__ReadVar")
Local lRet := .t.
Local cReadVOld := Eval(bReadVar)
Local bVld := nil
Local o, i

For i:=1 To Len(oDlg:aControls)
   
   o := oDlg:aControls[i]
   
   IF At(Upper(AllTrim(o:ClassName())),"TGET,TRADIO,TCHECKBOX,TCOMBOBOX") == 0
      Loop
   Endif
   
   Eval(bReadVar,o:cReadVar)
   
   bVld := o:bValid
   
   IF ValType(bVld) == "B" .And. ! Eval(bVld,o)
      oSend(o,"SetFocus")
      lRet := .f.
      Exit
   Endif
Next 

Eval(bReadVar,cReadVOld)

Return lRet

//===========================================================================
FUNCTION BuscaTaxa(PInd, PData, PFiscal,lMostraMsg,lANTERIOR,cImpExp,cTipo)
*----------------------------------------------------------------------------
// O parametro cImpExp, for igual a  "E" indica que sera
// aberto o arq. da exportacao. Este parametro só sera utilizado no modulo de Drawback.
// alterado por Heder M Oliveira 10/04/00 11:52h
//O parâmetro cTipo indica se será utilizada a taxa de venda("1") ou a taxa de compra("2")
LOCAL cFilialAtu:=xFilial("SYE")
Local aOrd := SaveOrd("SYE"), cAliasTaxa := "SYE", lAbreExp := .T.
LOCAL cMoeDolar := BuscaDolar()//ASR 24/01/2006 - cMoeDolar := GETMV("MV_SIMB2",,"US$")

DEFAULT lANTERIOR := .T.
IF(lMostraMsg==NIL,lMostraMsg:=.T.,)
IF(cImpExp==NIL,cImpExp:="I",)

If cTipo = NIL
   If nModulo = 17
      If Empty(cTipo:=GetMV("MV_IMP_TX",,""))
         cTipo:="1"
      EndIf
   ElseIf nModulo = 29
      If Empty(cTipo:=GetMV("MV_EXP_TX",,""))
         cTipo:="1"
      EndIf
   ElseIf nModulo = 50
      If Empty(cTipo:=GetMV("MV_DRAW_TX",,""))
         cTipo:="1"
      EndIf
   EndIf
EndIf

// Verifica se o Modulo e o SigaEDC
If cImpExp = "E" .AND. nModulo == 50              
   If Select("SYEEXP") = 0
      lAbreExp := AbreArqExp("SYE",ALLTRIM(GETMV("MV_EMPEXP",,"")),ALLTRIM(GETMV("MV_FILEXP",,"  ")),cFilialAtu,"SYEEXP") // Abre arq. produtos de outra Empresa/Filial de acordo com os parametros.
   Endif  
   If lAbreExp   
      cFilialAtu := If(Empty(ALLTRIM(GETMV("MV_FILEXP",,"  "))), Space(02), ALLTRIM(GETMV("MV_FILEXP",,"  ")))
      cAliasTaxa := "SYEEXP"
   Endif
Endif

(cAliasTaxa)->(DBSETORDER(2))
IF PInd==cMoeDolar .AND. !(cAliasTaxa)->(DBSEEK(cFilialAtu+cMoeDolar))
   PInd:="USD"
ENDIF
(cAliasTaxa)->(DBSEEK(cFilialAtu+PInd+DTOS(PData),lANTERIOR))
IF ( lANTERIOR )
   IF (cAliasTaxa)->(EOF())
      (cAliasTaxa)->(DBSKIP(-1))
   ENDIF
   
   Do While !(cAliasTaxa)->(BOF()) .and. (cAliasTaxa)->YE_FILIAL==cFilialAtu .and. Pind == (cAliasTaxa)->YE_MOEDA .and.;
   Empty(IF(PFiscal=NIL,If(cTipo="1",(cAliasTaxa)->YE_VLCON_CR,(cAliasTaxa)->YE_TX_COMP),(cAliasTaxa)->YE_VLFISCAL))
      (cAliasTaxa)->(DBSKIP(-1))
   EndDo
   
   IF (cAliasTaxa)->YE_DATA > PData .OR. Pind <> (cAliasTaxa)->YE_MOEDA
      (cAliasTaxa)->(DBSKIP(-1))
      IF Pind <> (cAliasTaxa)->YE_MOEDA
         (cAliasTaxa)->(DBSEEK(cFilialAtu+Pind))
      ENDIF
   ENDIF
ENDIF
IF lMostraMsg
   If PFiscal=NIL
      IF EMPTY(IF(cTipo="1",(cAliasTaxa)->YE_VLCON_C,(cAliasTaxa)->YE_TX_COMP))
         Help("",1,If(cTipo="1","AVG0005282","AVG0005283"),," "+PIND + " Em " + DTOC(PDATA)+" ("+ProcName(1)+")",1,31) //Valor de conversão de compra/venda zerado -->
      ENDIF
   ElseIf Empty((cAliasTaxa)->YE_VLFISCA)
      Help("",1,"AVG0001031",," "+PIND + " Em " + DTOC(PDATA)+" ("+ProcName(1)+")",1,31) //Valor de conversão fiscal zerado -->
   EndIf
ENDIF            

RestOrd(aORD)
RETURN IF(PFiscal=NIL,If(cTipo="1",(cAliasTaxa)->YE_VLCON_CR,(cAliasTaxa)->YE_TX_COMP),(cAliasTaxa)->YE_VLFISCAL)

/*
Funcao      : ColBrw(cField,cAlias)
Parametros  : cField := Nome do Campo
              cAlias := Nome do Alias
Retorno     : Uma linha do array do MSSELECT
Objetivos   : Montar a MSSELECT, com as caracteristicas do SX3
Autor       : Cristiano A. Ferreira
Data/Hora   : 01/03/2000 11:12
Revisao     : 
Obs.        :
*/
FUNCTION ColBrw(cField,cAlias)

Local aRet := {{|| STR0123},,STR0123} //"## erro ##"###"## erro ##"
Local cBlock 

Begin Sequence
   IF Empty(cAlias)
      cAlias := Substr(cField,1,At("_",cField)-1)
      IF Len(cAlias) == 2
         cAlias := "S"+cAlias
      Endif
   Endif
   
   cBlock := "{|| "+AVSX3(cField,14,cAlias)+"} "
   aRet := '{'+cBlock+',"","'+AVSX3(cField,5)+'" }'
   
End Sequence   

Return &(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ABREEFF  ³ Autor ³ Gilson Nascimento     ³ Data ³ 09/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Abertura do Modulo de FINANCIAMENTO              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEFF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ABREEFF()

IF cModulo == "EFF"
   Public nSUMACES:= 53 // nSUMACES //informar onde comeca os acessos deste sistema

   // *** CAF 10/07/2000 15:42 Ver508
   Public cSim := "1SY"
   Public cNao := "2N"
   // ***
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se Usuario definiu usar o Controle de Alcadas.  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// If GetMV("MV_ALCADA") $ cSim
//    if !File(cArqAlca)
//       Final(STR0124) //"SIGAMAT.ALC inexiste"
//    EndIf
// EndIf

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis padroes do sistema                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MV_RELT   := __RELDIR

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa funcao IsYear4(), que indica se o usuario usa 4 digitos   ³
   //³ no ano.                                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   InitYear4()

   E_ARQCRW(.T.)
Endif

Return Nil

/*
Funcao      : AVDelay
Parametros  : nSec := Segundos 
Retorno     : NIL
Objetivos   : Aguardar n segundos
Autor       : Cristiano A. Ferreira
Data/Hora   : 12/08/99 17:14
Revisao     :
Obs.        :
*/
FUNCTION AVDelay(nSec)

Sleep(nSec*1000)   

Return Nil
   
/*
    Funcao   : MEMFIELD(cCPO,cALIAS)
    Autor    : Cristiano A Ferreira    
    Data     : 26/10/99
    Revisao  : 26/10/99
    Uso      : Retornar valor atual de variavel de memoria ou campo
    Recebe   : cCPO := Campo (sem o alias)
               cALIAS:=Alias do campo
    Retorna  :
   
*/
FUNCTION MEMFIELD(cCPO,cALIAS)
   LOCAL xRET:=NIL,nOLDAREA:=SELECT()

   BEGIN SEQUENCE   
      xRET:=MemVarBlock(cAlias+"_"+cCpo)      
      IF Type("M->"+cAlias+"_"+cCpo) == "U"
         IF ((cALIAS)->(FIELDPOS(cAlias+"_"+cCpo))>0)
            xRET:=fieldwblock(cAlias+"_"+cCpo,select(cAlias))
         ELSE
            Help("",1,"AVG0001030",,cAlias+"_"+cCpo+" não existe no arquivo !",1,1)
            xRET:=NIL
            BREAK
         Endif
      ENDIF
      xRET:=EVAL(xRET)
   End Sequence
   
   DBSELECTAREA(nOLDAREA)
RETURN xRET

/*
    Funcao   : ArqField(cCpo,cAlias)
    Autor    : Cristiano A Ferreira    
    Data     : 15/12/1999
    Uso      : Retornar valor atual arquivo
    Recebe   : cCPO := Campo (sem o alias)
               cALIAS:=Alias do campo
    Retorna  :

*/
FUNCTION ArqField(cCpo,cAlias)
   LOCAL xRET:=NIL
   BEGIN SEQUENCE
      IF ((cALIAS)->(FIELDPOS(cAlias+"_"+cCpo))>0)
         xRET:=fieldwblock(cAlias+"_"+cCpo,select(cAlias))
      ELSE
         Help("",1,"AVG0001030",,cAlias+"_"+cCpo+" não existe no arquivo !",1,1)
         BREAK
      ENDIF
      xRET:=EVAL(xRET)
   END SEQUENCE
RETURN xRET

/*
Funcao      : BCOAGE(cBCO,cAGE)
Parametros  : cBCO:= Campo que se refere ao banco
              cAGE:= Campo que se refere a agencia
Retorno     : Agencia encontrada e deixa posicionado no registro em questão
Objetivos   : Retornar a Agencia correta do banco escolhido pelo usuário
Autor       : Cristiane C. Figueiredo
Data/Hora   : 26/06/2000 11:37
Revisao     :
Obs.        :
*/
FUNCTION BCOAGE(cBCO)
   LOCAL cRETAGE, aORD, cBCOB
   aORD := SAVEORD("SA6")

   BEGIN SEQUENCE  
      cBCOB := SA6->A6_COD
      If cBCOB == cBCO   
         cRETAGE := SA6->A6_AGENCIA
      ELSE
        SA6->(DBSETORDER(1))
        IF SA6->(dbSEEK(XFILIAL("SA6")+AVKEY(cBCO,"A6_COD")))    
          cRETAGE := SA6->A6_AGENCIA
        ELSE 
          cRETAGE := SPACE(AVSX3("A6_AGENCIA",3))
        ENDIF  
     ENDIF    
   END SEQUENCE
   RestOrd(aOrd)
RETURN cRETAGE

/*
Funcao      : AVCTOD(cData,cTipo)
Parametros  : cData:= Data (caracter) que ser  convertida
              cTipo:= Em que tipo ser  convertida (MMDDYY)
Retorno     : Data
Objetivos   : Devido a fun‡Æo AVCTOD ter sido alterada no protheus.
Autor       : Victor Iotti
Data/Hora   : 06/09/2000 22:45
Revisao     :
Obs.        :
*/
FUNCTION AVCTOD(cData,cTipo)
   IF cTipo==NIL
      If Len(cData) = 10
         cTipo:="ddmmyyyy"
      Else
         cTipo:="ddmmyy"
      EndIf
   EndIf

RETURN CTOD(cData,cTipo)

*-------------------------------------------------------------------------*
Function AbreArqExp(cAlias,cEmpExp,cFilExp,cFilAtu,cAliasOutr)
*-------------------------------------------------------------------------*
Local cArquivo
Local lRet   := .F.
Local cCodEmp 
Local cArqSx2,  cIndSx2
Local cLocal := ALLTRIM(GETMV("MV_PATH_PE",,""))
Private cDriver

IF(Right(cLocal,1) # "\", cLocal += "\",)

#IFDEF TOP
	cDriver := "TOPCONN"
#ELSE
	cDriver := "DBFCDX"
#ENDIF

If (Empty(cEmpExp) .And. Empty(cFilExp)) .or. Alltrim(cEmpExp)="." .or.;
Alltrim(cFilExp)="."
   Return .F.
Endif        

cEmpExp:=Strzero(Val(cEmpExp),2)

If SX2->(DbSeek(cAlias))                     
   // Verifica a empresa atual
   cCodEmp := Alltrim(SUBSTR(SX2->X2_ARQUIVO,4,2))
   If Empty(cEmpExp) .Or. cEmpExp == cCodEmp 
      If xFilial(cAlias) # cFilExp         
         lRet       := .F.         
      Endif   
   Elseif !Empty(cEmpExp) .And. cEmpExp # cCodEmp
      // Verifica o Codigo da empresa do arquivo encontrado no parametro
      cArqSx2   := "SX2"  + cEmpExp + "0"
      cIndSx2   := cArqSx2   
         
      // Abre o SX2 da empresa correspondente do arquivo.   
      SX2->(DbCloseArea())                   
      dbUseArea( .T.,, cLocal+(cArqSx2), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
      If RetIndExt()!=".CDX"
         SX2->(dbSetIndex( cIndSx2 ))
      Else
         SX2->(DbSetOrder(1))
      EndIf
      SX2->(DbSeek(cAlias))                             
         
      // Verifica a existencia da tabela dentro do banco de dados 			
   	  cArquivo := RetArq(cDriver, AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO),.T.)  // Nome do arquivo dependendo da Rdd
      If !MsFile(cArquivo,,cDriver)     // Se Arquivo nao existir o arquivo
         MsgStop(cArquivo + " nao Encontrado !!!", "Atencao")
         lRet := .F.
      Else								                                                           
         // Fecha o Arquivo Atual de Importacao 
         If cAliasOutr = NIL                          // Fecha o Arquivo de Importacao e abre o arquivo de exportacao
            (cAlias)->(DbCloseArea())                                      
      
            If ChkFile(cAlias)       
               DbSelectArea(cAlias) 
               (cAlias)->(DbSetOrder(1))
               lRet := .T.
            Else
               MsgStop(cArquivo + " nao foi aberto !!!", "Atencao")
               // Abre o Arquivo anterior 
               ChkFile(cAlias)          
          	   lRet := .F.  
          	Endif   
         Else								   // Abre o Arquivo de Exportacao mas mantem o arquivo de importacao tambem aberto
            If ChkFile(cAlias,.F.,cAliasOutr)            	   
               DbSelectArea(cAliasOutr) 
               (cAliasOutr)->(DbSetOrder(1))
      	       lRet := .T.
            Else
               MsgStop(cArquivo + " nao foi aberto !!!", "Atencao")
          	   lRet := .F.  
          	Endif             	          	          	          	   
    	 EndIf          					  
      Endif
    					
      // Abre o SX2 anterior
      cArqSx2 := "SX2" + cCodEmp + "0"
      cIndSx2 = cArqSx2   
         
      SX2->(DbCloseArea())                   
      dbUseArea( .T.,,(cArqSx2), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
      If RetIndExt()!=".CDX"
         SX2->(dbSetIndex(cIndSx2))
      Else
         SX2->(DbSetOrder(1))
      EndIf
   Endif    
Endif
                       
DbSelectArea(cAlias)   

Return lRet      
*----------------------------------------------*
Function FechaArqExp(cArquivo,lAbreImp)
*----------------------------------------------*

// Fecha o Arquivo Atual 
(cArquivo)->(DbCloseArea())
// Abre o Arquivo da nova filial
If lAbreImp
   ChkFile(cArquivo)
   (cArquivo)->(DbSetOrder(1))
Endif   

Return 

//Alex Wallauer (AWR) 01/03/2002
//cAlias  : Arquivo cadastrado na Tabela (SX5) 'CF' e no rdmake FTMSREL_AP6.PRW ou na Funcao MsRelation();
//cChave  : Um codigo valido na tabela do Alias passado no 1o parametro;
//cContato: Contato cadastrado para a Chave passada no 2o parametro;
//cCampo  : Campo do Arquivo SU5 para retorno passada no 2o parametro;
*----------------------------------------------------------------------------*
FUNCTION BuscaContato(cAlias,cChave,cContato,cCampo)
*----------------------------------------------------------------------------*
Local C
IF EMPTY(cAlias)
   cAlias  :=SPACE(3)
   cChave  :="" 
   cContato:=''
   lSair   :=.T.
   cFiltro :=xFilial('SX5')+"CF"
   bOk     :={|| cAlias:=ALLTRIM(SX5->X5_CHAVE), oDlg:End(), lSair:=.F. }
   aTB_Campos:={ {"X5_CHAVE",,"Tabela"},{"X5_DESCRI",,"Cadastro"}}

   oMainWnd:ReadClientCoords()
   DEFINE MSDIALOG oDlg TITLE "Escolha o Cadastrado" ;
          FROM 0,0 TO 270,360 OF oMainWnd PIXEL

       oMark:=MSSELECT():New("SX5",,,aTB_Campos,.F.,'X',{15,1,(oDlg:nClientHeight-6)/2,(oDlg:nClientWidth-4)/2},"FiltContato(cFiltro)","FiltContato(cFiltro)")
       oMark:bAval:=bOk

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,{|| oDlg:End(),lSair:=.T.}) CENTERED

   IF lSair
      RETURN ''
   ENDIF

ENDIF

IF EMPTY(cChave)
   cChave   := SPACE(20)
   cContato := ''   
   cCpoChave:= ''
   aEntidade:= MsRelation()
   nPos     := ASCAN(aEntidade,{ |A| A[1] == cAlias} )
   lSair := .T.       
   nReg  := 0
   bOk   := {|| nReg:=(cAlias)->(RECNO()), oDlg:End(), lSair:=.F. }
   aTB_Campos:={}
   IF nPos # 0
      aCpoPos   := {}
      aCpoChave := aEntidade[nPos,2]
      bCpoNome  := aEntidade[nPos,3]
      FOR C := 1 TO LEN(aCpoChave)
          nPos  := (cAlias)->(FIELDPOS( aCpoChave[C] ))
          AADD(aCpoPos,nPos)
          AADD(aTB_Campos,{ aCpoChave[C],,AVSX3(aCpoChave[C],5) })
      NEXT
      AADD(aTB_Campos,{bCpoNome ,,"Nome"})
   ELSE
      Aviso("Atencao !","Nao existe chave de relacionamento definida para o alias " + cAlias, { "Ok" } )
      RETURN ''
   ENDIF
  
   SX5->(DBSETORDER(1))
   SX5->(DBSEEK(xFilial()+'CF'+cAlias))
   cDescr:=ALLTRIM(SX5->X5_DESCRI)

   DBSELECTAREA(cAlias)
   oMainWnd:ReadClientCoords()
   DEFINE MSDIALOG oDlg TITLE cDescr;
          FROM oMainWnd:nTop+125,oMainWnd:nLeft+5 ;
          TO oMainWnd:nBottom-60,oMainWnd:nRight - 10 OF oMainWnd PIXEL

     oMark:=MSSELECT():New(cAlias,,,aTB_Campos,.F.,'X',{15,1,(oDlg:nClientHeight-6)/2,(oDlg:nClientWidth-4)/2})
     oMark:bAval:=bOk

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,{|| oDlg:End(),lSair:=.T.})

   IF lSair
      RETURN ''
   ENDIF
   cChave:=''       
   (cAlias)->(DBGOTO(nReg))
   FOR C := 1 TO LEN(aCpoPos)
       cChave+=(cAlias)->(FIELDGET(aCpoPos[C]))
   NEXT
   cChave:=RTRIM(cChave)

ENDIF

IF EMPTY(cContato)
   aCampos:={"U5_CODCONT","U5_CONTAT"}
   cFileWk:=E_CriaTrab()
   
   IF !USED()
      Help(" ",1,"E_NAOHAREA")
      RETURN ''
   ENDIF

   aTB_Campos:={}
   AADD(aTB_Campos,{"U5_CODCONT",,"Codigo"})
   AADD(aTB_Campos,{"U5_CONTAT" ,,"Nome"})

   cContato:=SPACE(LEN(SU5->U5_CODCONT))
   lSair  :=.T.
   bOk    :={|| cContato:=TRB->U5_CODCONT, oDlg:End(), lSair:=.F. }
   cFilAC8:=xFilial()        
   cFilSU5:=xFilial("SU5")
   cFil   :=xFilial(cAlias)
   bWhile :={|| cFilAC8+cAlias+cFil+cChave = AC8_FILIAL+AC8_ENTIDA+AC8_FILENT+RTRIM(AC8_CODENT) }
   bGrava :={|| TRB->(DBAPPEND()),;
                SU5->(DBSEEK(cFilSU5+AC8->AC8_CODCON)),;
                TRB->U5_CODCONT:=SU5->U5_CODCONT,;
                TRB->U5_CONTAT:=SU5->U5_CONTAT}

   SU5->(DBSETORDER(1))
   AC8->(DBSETORDER(2))
   AC8->(DBSEEK(cFilAC8+cAlias+cFil+cChave))
   AC8->(DBEVAL(bGrava,,bWhile))
   AC8->(DBSETORDER(1))
   
   oMainWnd:ReadClientCoords()//So precisa declarar uma fez para o Programa todo
   DEFINE MSDIALOG oDlg TITLE "Escolha o Contato" ;
          FROM 0,0 TO 270,360 OF oMainWnd PIXEL

       TRB->(DBGOTOP())
       oMark:=MSSELECT():New("TRB",,,aTB_Campos,.F.,'X',{15,1,(oDlg:nClientHeight-6)/2,(oDlg:nClientWidth-4)/2})
       oMark:bAval:=bOk

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,{|| oDlg:End(),lSair:=.T.}) CENTERED

   TRB->(E_EraseArq(cFileWk))

   IF lSair
      RETURN ''
   ENDIF
ENDIF                                        

SU5->(DBSETORDER(1))
SU5->(DBSEEK(xFilial()+cContato))
IF EMPTY(cCampo)
   RETURN SU5->U5_CODCONT
ELSE                      
   IF (nPos:=SU5->(FIELDPOS(cCampo))) # 0
      RETURN SU5->(FIELDGET(nPos))
   ENDIF
ENDIF

RETURN ''
*---------------------------*
FUNCTION FiltContato(cChave)
*---------------------------*
RETURN cChave

/*
Funcao          : AVTransUnid()
Parametros      : cUnid1    = Unidade DE
                  cUnid2    = Unidade PARA
                  cProd     = Produto
                  nQtd      = Quantidade na Unidade DE
                  lRetFalse = Define o retorno caso não encontre uma conversão para as unidades.
                              (.T.) para retorno NIL e (.F.) para retornar a mesma quantidade da 
                              U.M. DE.
                  aNotSearch = unidades que não devem ser buscadas na recursividade, para evitar referência circular. (JPM - 18/01/06)
                  lPreco     = Se é conversão de unidade de medida de preço.
Retorno         : Quantidade na Unidade PARA
Objetivos       : Retornar Quantidade na Unidade de Medida PARA
Autor           : AVERAGE
*/
*------------------------------------------------------------------------*
Function AVTransUnid(cUnid1,cUnid2,cProd,nQtd,lRetFalse,lPreco,aNotSearch)
*------------------------------------------------------------------------*
Local cOldArea:=Select(), nVal, lAchou:=.F.
Local cKey := "", cKeyInv := ""
Local aSearch := {}, cUn, j, i, nRet, aParam
Local c50, c60, cLb, cTon, aConvTable, nPos
Local nDe, nPara
lRetFalse := If(lRetFalse<>NIL,lRetFalse,.F.)
cProd     := If(cProd<>NIL,cProd,"")

Default lPreco     := .F.
Default aNotSearch := {}

If Alltrim(cUnid1) <> Alltrim(cUnid2)
   
   // ** JPM - 14/03/06 - Tratamentos específicos para conversões de unidades de medida de preço
   If lPreco
      nDe   := 1
      nPara := 2
   Else
      nDe   := 2
      nPara := 1
   EndIf
   
   aConvTable := Ap104ConvTable()[1]
   If (nPos := AScan(aConvTable,{|x| x[nDe]+x[nPara] == AVKey(cUnid1,"J5_DE")+AVKey(cUnid2,"J5_PARA") })) > 0
      Return Round(ApPriceConv(nPos,nQtd),AvSx3("EE8_PRECO",4))
   EndIf

   If lPreco
      cUn    := cUnid1
      cUnid1 := cUnid2
      cUnid2 := cUn
   EndIf
   // **
   
   dbSelectArea("SJ5")
   SJ5->(dbSetOrder(1))
   If !Empty(cProd)      
      cKey    := xFilial("SJ5")+AVKey(cUnid1,"J5_DE")+AVKey(cUnid2,"J5_PARA")
      cKeyInv := xFilial("SJ5")+AVKey(cUnid2,"J5_DE")+AVKey(cUnid1,"J5_PARA")
      IF SJ5->(FieldPos("J5_COD_I")) > 0
         cKey    += AVKey(cProd,"J5_COD_I")
         cKeyInv += AVKey(cProd,"J5_COD_I")
      Endif
      
      If SJ5->(dbSeek(cKey))
         lAchou := .T.
         nVal   := nQtd * SJ5->J5_COEF
      ElseIf SJ5->(dbSeek(cKeyInv))
         lAchou := .T.
         nVal   := nQtd / SJ5->J5_COEF
      EndIf
   EndIf
   If !lAchou
      If SJ5->(dbSeek(xFilial("SJ5")+AVKey(cUnid1,"J5_DE")+AVKey(cUnid2,"J5_PARA")))
         If SJ5->(FieldPos("J5_COD_I")) <= 0 .or. Empty(SJ5->J5_COD_I)
            lAchou := .T.
            nVal   := nQtd * SJ5->J5_COEF
         EndIf
      ElseIf SJ5->(dbSeek(xFilial("SJ5")+AVKey(cUnid2,"J5_DE")+AVKey(cUnid1,"J5_PARA")))
         If SJ5->(FieldPos("J5_COD_I")) <= 0 .or. Empty(SJ5->J5_COD_I)
            lAchou := .T.
            nVal   := nQtd / SJ5->J5_COEF
         EndIf
      EndIf
   EndIf

   // ** JPM - 18/01/06 - busca recursivamente as conversões
   If !lAchou
      If lPreco // Volta as unidades que foram trocadas.
         cUn    := cUnid1
         cUnid1 := cUnid2
         cUnid2 := cUn
      EndIf
      For j := 1 To 2
         aSearch := {}
         If j == 1
            SJ5->(dbSeek(xFilial("SJ5")+AVKey(cUnid1,"J5_DE")))
            While SJ5->(!EoF()) .And. SJ5->(J5_FILIAL+J5_DE) == xFilial("SJ5")+AVKey(cUnid1,"J5_DE")
               If AScan(aNotSearch,SJ5->J5_PARA) = 0
                  AAdd(aSearch,SJ5->J5_PARA)
               EndIf
               SJ5->(DbSkip())
            EndDo
            
            For i := 1 To Len(aConvTable)
               If aConvTable[i][nDe] = cUnid1
                  If AScan(aNotSearch,aConvTable[i][nPara]) = 0 .And. AScan(aSearch,aConvTable[i][nPara]) = 0
                     AAdd(aSearch,aConvTable[i][nPara])
                  EndIf
               EndIf
            Next
         Else
            SJ5->(dbSeek(xFilial("SJ5")))
            While SJ5->(!EoF())
               If SJ5->J5_PARA == AVKey(cUnid1,"J5_PARA")
                  If AScan(aNotSearch,SJ5->J5_DE) = 0
                     AAdd(aSearch,SJ5->J5_DE)
                  EndIf
               EndIf
               SJ5->(DbSkip())
            EndDo

            For i := 1 To Len(aConvTable)
               If aConvTable[i][nPara] = cUnid1
                  If AScan(aNotSearch,aConvTable[i][nDe]) = 0 .And. AScan(aSearch,aConvTable[i][nDe]) = 0
                     AAdd(aSearch,aConvTable[i][nDe])
                  EndIf
               EndIf
            Next
         EndIf
         
         aParam := AClone(aNotSearch)
         Eval({|x, y| aSize(x, Len(x)+Len(y)),;
                      aCopy(y, x,,, Len(x)-Len(y)+1 )}, aParam, aSearch)
         
         nRet := Nil
         For i := 1 To Len(aSearch)
            If ValType((nRet := AvTransUnid(cUnid1,aSearch[i],cProd,nQtd,.T.,lPreco,AClone(aParam)))) = "N"
               If ValType((nRet := AvTransUnid(aSearch[i],cUnid2,cProd,nRet,.T.,lPreco,AClone(aParam)))) = "N"
                  lAchou := .T.
                  Exit
               EndIf
            EndIf
         Next
         
         If ValType(nRet) = "N"
            nVal := nRet
            Exit
         EndIf
      Next
   EndIf
   // ** JPM - fim
   
   If !lAchou
      If(lRetFalse, nVal:=NIL, nVal := nQtd)
   EndIf

   dbSelectArea(cOldArea)
Else
   nVal := nQtd
EndIf

Return nVal
*-------------------------------*
FUNCTION Busca_UM(PChave,PChave1) //OS.:0022/02 SO.:0140/02 FCD
*-------------------------------*
Local cUniPO := ""                 
Local nTamPRD:= AVSX3("B1_COD",3)
Local nOrdSA5:= SA5->(INDEXORD())
Local nOrdSB1:= SB1->(INDEXORD())
Local nOrdSW0,nOrdSC1
SA5->(DBSETORDER(3))
SA5->(DBSEEK(xFilial("SA5")+PChave))
SB1->(DBSETORDER(1))
SB1->(DBSEEK(xFilial("SB1")+Substr(PChave,1,nTamPRD)))
cUniPO:= IF(! EMPTY(SA5->A5_UNID),SA5->A5_UNID,SB1->B1_UM)
If GETMV("MV_EASY")=="S".and.(PChave1 <> NIL.OR.!EMPTY(pChave1))                               
   nOrdSW0:= SW0->(INDEXORD())
   SW0->(DBSETORDER(1))
   If SW0->(DBSeek(xFilial("SW0")+Pchave1))   
      nOrdSC1:= SC1->(INDEXORD())
      SC1->(DBSETORDER(2))   
      If SC1->(DBSEEK(xFilial('SC1')+SUBSTR(PChave,1,nTamPRD)+SW0->W0_C1_NUM))
         If GETNEWPAR("MV_UNIDCOM",2)==2
           cUniPO := SC1->C1_SEGUM      
           // RA - 04/11/03 - O.S. 1116/03 - Inicio
           If Empty(SC1->C1_SEGUM) .And. ( SC1->C1_QTSEGUM == 0 .Or. SC1->C1_QUANT == SC1->C1_QTSEGUM )
              cUniPO := SC1->C1_UM               
           EndIf      
           // RA - 04/11/03 - O.S. 1116/03 - Final
         Else
           cUniPO := SC1->C1_UM         
         Endif
      Endif               
      SC1->(DBSETORDER(nOrdSC1))
   Endif
   SW0->(DBSETORDER(nOrdSW0))
Endif                      
SB1->(DBSETORDER(nOrdSB1))
SA5->(DBSETORDER(nOrdSA5))

Return cUniPO

*-----------------------------------------------------------------------------------------*
//Funcao....: ENVIA_EMAIL()
//Parametros: cArquivo: Dir\Nome         (C)
//            cTitulo : Titulo da Tela   (C)
//            cSubject: Titulo do E-Mail (C)
//            cBody   : Corpo do E-Mail  (C)
//            lShedule: Se for Shedulado (L)
//            cTo     : E-Mail destino   (C)
//            cCc     : E-Mail Copia     (C)
//Data/Hora.: 15/10/2003 19:00
//Retorno...: .T./.F.
//Autor.....: ALEX WALLAUER (AWR)
FUNCTION ENVIA_EMAIL(cArquivo,cTitulo,cSubject,cBody,lShedule,cTo,cCC)
*-----------------------------------------------------------------------------------------*
LOCAL cServer, cAccount, cPassword, lAutentica, cUserAut, cPassAut
LOCAL cUser,lMens:=.T.,nOp:=0,oDlg

DEFAULT cArquivo := ""
DEFAULT cTitulo  := ""
DEFAULT cSubject := ""
DEFAULT cBody    := ""
DEFAULT lShedule := .F.
DEFAULT cTo      := ""
DEFAULT cCc      := ""

IF EMPTY((cServer:=AllTrim(GetNewPar("MV_RELSERV",""))))
   IF !lShedule
      MSGINFO("Nome do Servidor de Envio de E-mail nao definido no 'MV_RELSERV'")
   ELSE
      ConOut("Nome do Servidor de Envio de E-mail nao definido no 'MV_RELSERV'")
   ENDIF
   RETURN .F.
ENDIF

IF EMPTY((cAccount:=AllTrim(GetNewPar("MV_RELACNT",""))))
   IF !lShedule
      MSGINFO("Conta para acesso ao Servidor de E-mail nao definida no 'MV_RELACNT'")
   ELSE
      ConOut("Conta para acesso ao Servidor de E-mail nao definida no 'MV_RELACNT'")
   ENDIF
   RETURN .F.
ENDIF   

IF lShedule .AND. EMPTY(cTo)
   IF !lShedule
      ConOut("E-mail para envio, nao informado.")
   ENDIF
   RETURN .F.
ENDIF   

PswOrder(1)
PswSeek(__CUSERID,.T.)
aUsuario:= PswRet()
cFrom:= Alltrim(aUsuario[1,14])
cUser:= Subs(cUsuario,7,15)
cCC  := cCC + SPACE(200)
cTo  := cTo + SPACE(200)
cSubject:=cSubject+SPACE(100)

IF EMPTY(cFrom)
   IF !lShedule
       MsgInfo("E-mail do remetente nao definido no cad. do usuario: "+cUser)
   ELSE
       ConOut("E-mail do remetente nao definido no cad. do usuario: "+cUser)
   ENDIF
   RETURN .F.
ENDIF

DO WHILE !lShedule

   nOp  :=0
   nCol1:=8
   nCol2:=33
   nSize:=225  
   nLinha:=15 

   DEFINE MSDIALOG oDlg OF oMainWnd FROM 0,0 TO 350,544 PIXEL TITLE "Envio de E-mail"
        
  		@ nLinha,nCol1 Say "Titulo:"  Size 12,8              OF oDlg PIXEL
        @ nLinha,nCol2 MSGET cTitulo  SIZE nSize,10 WHEN .F. OF oDlg PIXEL
        nLinha+=15

  		@ nLinha,nCol1 Say "Usuario:" Size 20,8              OF oDlg PIXEL
        @ nLinha,nCol2 MSGET cUser    SIZE nSize,10 WHEN .F. OF oDlg PIXEL
        nLinha+=20

  		@ 000005,nCol1-4 To nLinha   ,268 LABEL " Informacoes " OF oDlg PIXEL
        nLinha+=05
        nLinAux:=nLinha
        nLinha+=10

  		@ nLinha,nCol1 Say   "De:"      Size 012,08             OF oDlg PIXEL 
  		@ nLinha,nCol2 MSGET cFrom      Size nSize,10 WHEN .F.  OF oDlg PIXEL 
        nLinha+=15

  		@ nLinha,nCol1 Say   "Para:"    Size 016,08             OF oDlg PIXEL
  		@ nLinha,nCol2 MSGET cTo        Size nSize,10  F3 "_EM" OF oDlg PIXEL
        nLinha+=15

  		@ nLinha,nCol1 Say   "CC:"      Size 016,08             OF oDlg PIXEL
  		@ nLinha,nCol2 MSGET cCC        Size nSize,10  F3 "_EM" OF oDlg PIXEL
        nLinha+=15

  		@ nLinha,nCol1 Say   "Assunto:" Size 021,08             OF oDlg PIXEL
  		@ nLinha,nCol2 MSGET cSubject   Size nSize,10           OF oDlg PIXEL
        nLinha+=15

  		@ nLinha,nCol1 Say   "Corpo:"   Size 016,08             OF oDlg PIXEL
  		@ nLinha,nCol2 Get   cBody      Size nSize,20  MEMO     OF oDlg PIXEL HSCROLL

  		@ nLinAux,nCol1-4 To nLinha+28,268 LABEL " Dados de Envio " OF oDlg PIXEL 
        nLinha+=35

    DEFINE SBUTTON FROM nLinha,(oDlg:nClientWidth-4)/2-90 TYPE 1 ACTION (If(Empty(cTo),Help("",1,"AVG0001054"),(oDlg:End(),nOp:=1))) ENABLE OF oDlg PIXEL
    DEFINE SBUTTON FROM nLinha,(oDlg:nClientWidth-4)/2-45 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg PIXEL

   ACTIVATE MSDIALOG oDlg CENTERED

   IF nOp = 0
      RETURN .T.
   ENDIF

   EXIT

ENDDO

cAttachment:=cArquivo
cPassword := AllTrim(GetNewPar("MV_RELPSW"," "))         
lAutentica:= GetMv("MV_RELAUTH",,.F.)         //Determina se o Servidor de Email necessita de Autenticação
cUserAut  := Alltrim(GetMv("MV_RELAUSR",," "))//Usuário para Autenticação no Servidor de Email
cPassAut  := Alltrim(GetMv("MV_RELAPSW",," "))//Senha para Autenticação no Servidor de Email
cTo := AvLeGrupoEMail(cTo)
cCC := AvLeGrupoEMail(cCC)

CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lOK

If !lOK
   IF !lShedule
       MsgInfo("Falha na Conexão com Servidor de E-Mail")
   ELSE
       ConOut("Falha na Conexão com Servidor de E-Mail")
   ENDIF
ELSE                                     
   If lAutentica
      If !MailAuth(cUserAut,cPassAut)
         MSGINFO("Falha na Autenticacao do Usuario")
         DISCONNECT SMTP SERVER RESULT lOk
      EndIf
   EndIf 
   IF !EMPTY(cCC)
      SEND MAIL FROM cFrom TO cTo CC cCC SUBJECT cSubject BODY cBody ATTACHMENT cAttachment RESULT lOK
   ELSE
      SEND MAIL FROM cFrom TO cTo SUBJECT cSubject BODY cBody ATTACHMENT cAttachment RESULT lOK
   ENDIF   
   If !lOK 
      IF !lShedule
         MsgInfo("Falha no Envio do E-Mail: "+ALLTRIM(cTo))
      ELSE
         ConOut("Falha no Envio do E-Mail: "+ALLTRIM(cTo))
      ENDIF
   ENDIF
ENDIF

DISCONNECT SMTP SERVER

IF lOk 
   IF !lShedule
      MsgInfo("E-mail enviado com sucesso.")
   ELSE
      ConOut("E-mail enviado com sucesso.")
   ENDIF
ENDIF   

RETURN .T.

/*
Funcao          : MSMM_DR() Função igual a msmm porém utilizada pelo drawback quando se utiliza de duas empresas diferentes.
Autor           : Victor
*/
*---------------------------------------------------------------------------*
Function MSMM_DR(cChave,nTam,nLin,cString,nOpc,nTabSize,lWrap,cAlias,cCpochave)
*---------------------------------------------------------------------------*
Local nx, nPos, lCrLf, nRead, nTotal, nTexto
Local cAliasOld := Alias()
Local uRet      := " "
Local lUsaSx8   := (cChave == NIL .Or. Val(cChave) == 0)
Local nCrlf     := 0
Local nSubs     := 0
Local cLine     := ""
Local nFator    := 0, cByte
Local lField    := .F.
Local lYP_CAMPO := .F.
Local nLen1
Local nLen2
Local nSeq
Local lGrv := .F.
Local nPos2

Private CFILSYP := XFILIAL("SYP"), cFilSYPAux:=cFilSYP, cAliasSYP:="SYP" //Para utilizar SYP de outra Empresa/Filial

If Select("SYPEXP") = 0
   lAbriuExp := AbreArqExp("SYP",ALLTRIM(GetMV("MV_EMPEXP",,"")),ALLTRIM(GetMV("MV_FILEXP",,"")),cFilSYP,"SYPEXP") // Abre arq. produtos de outra Empresa/Filial de acordo com os parametros.   
Else
   lAbriuExp := .T.
Endif              

If lAbriuExp
   cAliasSYP  := "SYPEXP"
   cFilSYPAux := GetMV("MV_FILEXP",,Space(2))
   If(Empty(Alltrim(cFilSYPAux)),cFilSYPAux:=Space(2),) //Devido ao parâmetro vir com um espaço apenas
Endif


//verifica se o campo existe na tabela

nOpc    := If(nOpc == NIL,3,nOpc)

If nOpc <> 3
	If ( cCpoChave <> NIL )
		DbSelectArea(cAlias)
		cCpoChave := Trim(cCpoChave)
		For nx := 1 To FCount()
			If ( FieldName(nx) == cCpoChave )
				lField := .T.
				Exit
			EndIf
		Next

		If ( !lField )
			DbSelectArea(cAliasOld)
			Return uRet
		EndIf
	EndIf
EndIf

/*// Somente o Importacao usa a CHKFILE desta forma. - gilson 8/9/97
// sempre estava retornando branco qdo nao era o Importacao.
If Select("SYP") == 0   //GETMV("MV_EASY") == "S"
	If !ChkFile("SYP")
		MsgStop("SYP Open Failure")
		Return uRet
	EndIf
EndIf*/

DbSelectArea(cAliasSYP)
cChave  := If(cChave == NIL,StrZero(0,6),cChave)
cString := If(cString == NIL,"",cString)
nTam    := If(nTam == NIL,Len((cAliasSYP)->YP_TEXTO),nTam)
nLin    := If(nLin == NIL,0,nLin)
lCrLf   := If(nTam#Len((cAliasSYP)->YP_TEXTO),.T.,.F.)
lYP_CAMPO := Ascan(DbStruct(),{|x| x[1] == "YP_CAMPO"}) <> 0
DbSetOrder(1)
DbSeek(cFilSYPAux+cChave)

// Ler campo MEMO
If nOpc == 3
	While !Eof() .And. cChave == (cAliasSYP)->YP_CHAVE .And. cFilial == (cAliasSYP)->YP_FILIAL
		If nLin > 0
			If nLin # Val((cAliasSYP)->YP_SEQ)
				DbSkip()
				Loop
			EndIf
			nPos := At("\13\10",Subs((cAliasSYP)->YP_TEXTO,1,nTam+6))
			If ( nPos == 0 )
				cLine := RTrim(Subs((cAliasSYP)->YP_TEXTO,1,nTam))
				If ( nPos2 := At("\14\10", cLine) ) > 0
					cString += StrTran( cLine, "\14\10", Space(6) )
				Else
					cString += cLine
				EndIf
			Else
				cString += Subs((cAliasSYP)->YP_TEXTO,1,nPos-1)
			EndIf
			Exit
		EndIf
		nPos := At("\13\10",Subs((cAliasSYP)->YP_TEXTO,1,nTam+6))
		If ( nPos == 0 )
			cLine := RTrim(Subs((cAliasSYP)->YP_TEXTO,1,nTam))
			If ( nPos2 := At("\14\10", cLine) ) > 0
				cString += StrTran( cLine, "\14\10", Space(6) )
			Else
				cString += cLine
			EndIf
		Else
			cString += Subs((cAliasSYP)->YP_TEXTO,1,nPos-1) + CRLF
		EndIf
		DbSkip()
	End
	uRet := cString
ElseIf nOpc == 2
	// Excluir campo MEMO
    MSGSTOP(STR0002)
Else
	// Incluir/Alterar campo MEMO
    MSGSTOP(STR0002)
Endif
DbSelectArea(cAliasOld)
Return uRet

// Funcao     : EICDLL 
// Objetivo   : Chama DLL para obter Campos de uma Tabela(MDB) e Inclui em uma Work.
// Sintaxe    : EICDLL( cFonteDados, cTabela, aArrayCampos, aMensagLog,;
//              cAliasWork, lProcessa, cCompSelect, lMensagTela, lFechaDll )
//
// Parametros : cFonteDados  = Fonte de Dados(ODBC) do Usuario
//              cTabela      = Nome da Tabela
//              aArrayCampos = Colunas da Tabela/Campos do cAliasWork/Veja Observacoes
//              aMensagLog   = Nome da Matriz para armazenar as mensagens de erro
//              cAliasWork   = Alias da Work (Arquivo DBF)
//              lProcessa    = Indica se havera uso da funcao Processa() (.T.)/(.F)
//              cCompSelect  = Complemento do Comando Select ou ""
//              lMensagTela  = Indica se as mensagens devem aparecer na tela (.T.)/(.F.)
//              lFechaDll    = Indica se a DLL sera Fechada (.T.) ou nao (.F.)
//
// Default    : DEFAULT cAliasWork  := "TRB"
//              DEFAULT lProcessa   := .F.
//              DEFAULT cCompSelect := ""
//              DEFAULT lMensagTela := .T.
//              DEFAULT lFechaDll   := .T.
//
// Retorno    : .T. se obteve sucesso, ou .F. se nao obteve sucesso.
//
// Observacoes: cAliasWork deve existir e estar aberto.
//
//              aMensagLog deve ser inicializada com {} no programa chamador.
//
//              No parametro aArrayCampos, a terceira dimensao do array, contera o
//              formato da Data para Campo Data OU um Codigo de Bloco para qualquer
//              Tipo de Campo da Work OU deve ser preenchida com "".
//
//              Formato da Data : "DDMMAA", "AAMMDD", "AAAAMMDD", "DDMMAAAA",
//              "DD/MM/AA", "AA/MM/DD", "AAAA/MM/DD", "DD/MM/AAAA".
//
//              O Codigo de Bloco deve retornar o conteudo a ser gravado no Campo.
//              O conteudo que vai ser retornado pelo Codigo de Bloco deve ser 
//              compativel com o tipo de campo. Nao existe validacao pela funcao 
//              desse conteudo.
//
//              Tipos de Campos que podem ser utilizado por esta funcao =
//              C (Caracter), N (Numerico), D (Data), M (Memo), L (Logico).
//
//              Para os Campos Numericos sao aceitas as seguintes conversoes :
//              123.456.789 => 123456.789
//              123,456,789 => 123456.789
//              123.456,789 => 123456.789
//              123,456.789 => 123456.789
//              123,456     => 123.456
//              123.456     => 123.456
//              123456789   => 123456789
//
//              Para outras conversoes deve se usar o Codigo de Bloco.
//
//              Se houver algo diferente de "0123456789 -.,", o campo sera gravado
//              incorretamente na WorkArea e aMensagLog recebera a mensagem abaixo :
//              "16-Coluna na Tabela com caracteres Invalidos para o Campo Numerico !
//              Recno = "+Str((cAliasWork)->(Recno())) )
//
//              Se lMensagTela estiver como .T., a mensagem acima tambem aparecera na tela.
//
//              As mensagens 16 e 17, continuam o processamento da funcao e retornam .T. .
//              "16-Coluna na Tabela com caracteres Invalidos para o Campo Numerico !
//              Recno = "+Str((cAliasWork)->(Recno())) )
//              "17-Data gravada Incorretamente ! Recno = "+Str((cAliasWork)->(Recno()))
//
//              Na Tabela existem colunas com Tipo de Dados SIM/NAO, onde sao gravados :
//              SIM = -1 / NAO = 0, essas colunas podem ser gravadas na Work como :
//              campos do Tipo (L) - Logico e funcionarao da seguinte maneira = 
//              0 = .F. / <> 0 = .T. .               
//
//              IMPORTANTE a ultima chamada da funcao deve ser com lFechaDll = .T. !!!
//
//              A DLL deve estar em um diretorio que faca parte do PATH da estacao.
//              A DLL deve estar sempre na estacao e nunca no SERVER. 
//
//              As mensagens de 1 a 15 e de 18 a 20 terminam a funcao e retornam .F. . 
//
//              As mensagens de erros gravadas em aMensagLog tem incluidas um numero 
//              que identifica o erro e em que posicao na funcao o erro ocorreu.
//
//              Os erros que vierem da DLL terao sempre o numero 99. Sendo que essas
//              mensagens tem o seguinte formato : 99-Mensagem. #Erro: -1234567890, onde:
//              Mensagem = Mensagem de erro da Microsoft OLE DB Provider for ODBC Drivers
//              -1234567890 = Numero de erro da Microsoft OLE DB Provider for ODBC Drivers
//
//              Todas as mensagens sao para uso do Desenvolvedor/Suporte !
//
// Mensagens  : "01-Fonte de Dados nao esta preenchida corretamente !"
//              "02-Tabela nao esta prenchida corretamente !"
//              "03-Complemento do Select diferente de caracter !"
//              "04-aMensagLog deve ser uma Matriz !"
//              "05-cAliasWork nao preenchida corretamente ou nao esta em uso !" 
//              "06-aArrayCampos nao esta preenchida corretamente !"
//              "07-Na aArrayCampos, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !" )
//              "08-Campo : "+aArrayCampos[nCont,2]+" nao encontrado !"
//              "09-Tamanho do Buffer nao pode ser maior que 20000 !"
//              "10-Nao foi possivel carregar a DLL !!! nHandle = " + Str(nHandle, 2)
//              "11-Nao foi possivel Abrir a Fonte de Dados !"
//              "99-"+cBuffer // ==> Quando nao foi possivel fazer o Select na Tabela
//              "12-Erro ao fechar a Conexao !"
//              "13-O Select nao retornou nenhum registro para a WorkArea !"
//              "14-Erro ao fechar a Tabela e/ou a Conexao !"
//              "15-Erro na inclusao do registro !"
//              "16-Campo Numerico gravado Incorretamente ! Recno = "+Str((cAliasWork)->(Recno())) )
//              "17-Data gravada Incorretamente ! Recno = "+Str((cAliasWork)->(Recno()))
//              "18-Tamanho total do Conteudo dos 'campos' da tabela excedeu o limite de 19k !" 
//              "19-Erro ao Fazer a Leitura da Tabela !" 
//              "20-Erro ao fechar a Tabela e/ou a Conexao !"
//
// Autor      : Reinaldo Augusto
// Data       : 03/07/2003

#define EICDLL_ERROR -1 
#define EICDLL_OK 0
#define EICDLL_OPEN 1
#define EICDLL_SELECT 2
#define EICDLL_FIELDNAME 3
#define EICDLL_FIELD 4
#define EICDLL_CLOSE 5
#define EICDLL_FIELDTOTAL 6
#define EICDLL_RECORDTOTAL 7
#define EICDLL_EXECUTE 8
#define EICDLL_BEGINTRANS 9
#define EICDLL_COMMITTRANS 10
#define EICDLL_ROLLBACKTRANS 11
#define EICDLL_OPEN_EXEC 12
#define EICDLL_CLOSE_EXEC 13
#define EICDLL_RELEASE_SMARTPOINTER 14

// Se lMensagTela for .T. utiliza a MsgStop para mostrar a mensagem na Tela
// Se lMensagTela for .F. nao mostra a mensagem na Tela
// M = Verifica se [M]ostra a [M]ensagem
#define MsgStopM( cMensagem ) ( Iif( lMensagTela, MsgStop( cMensagem ), "" ) ) 

// Grava a cMensagem no Log de erro e chama a MsgStopM
// LM = [L]og de erro e verificar se [M]ostra a [M]ensagem 
#define MsgStopLM( cMensagem ) ;
        ( Iif( Len(aMensagLog) < 4096, Aadd ( aMensagLog, cMensagem ), ""),;
          MsgStopM( cMensagem ) )
          
*----------------------------------------------------------------------------------*
FUNCTION EICDLL( cFonteDados, cTabela, aArrayCampos, aMensagLog,;
                 cAliasWork, lProcessa, cCompSelect, lMensagTela, lFechaDll  )
*----------------------------------------------------------------------------------*

Local  nTamBuffer := 19456 // Tamanho 19K, pode ser no maximo 20000(menos de 20K)
Local  nRet, cBuffer, cAuxBuffer, nContCampos, cData, nCont
Local  nPos, nPos3, nPos4, lIncluido := .F.
Local  cDec := "", xCampo, cTipoCpo, cNomeCpo, xExecute, cTipoData, lRet := .T.
Static lAbreDll := .T. // Controle para Abrir a Dll e a Fontes de Dados
Static nHandle // Controle para guardar o nHandle entre as chamadas da Função 

DEFAULT cAliasWork  := "TRB"
DEFAULT lProcessa   := .F.
DEFAULT cCompSelect := ""
DEFAULT lMensagTela := .T.
DEFAULT lFechaDll   := .T.
   
// Verifica se cFonteDados esta preenchida corretamente
If Empty( cFonteDados ) .Or. ValType( cFonteDados ) != "C"
    MsgStopLM( "01-Fonte de Dados nao esta preenchida corretamente !" )
	Return ( .F. )
EndIf

// Verifica se cTabela esta preenchida corretamente
If Empty( cTabela )  .Or. ValType( cTabela ) != "C"
    MsgStopLM( "02-Tabela nao esta prenchida corretamente !" )
	Return ( .F. )
EndIf

// Verifica se o Complemento do Select foi passado como caracter
If ValType( cCompSelect ) != "C"
    MsgStopLM( "03-Complemento do Select diferente de caracter !" )
	Return ( .F. )
EndIf

// Verifica se aMensagLog veio como matriz
If ValType( aMensagLog ) != "A" 
    MsgStopLM( "04-aMensagLog deve ser uma Matriz !" )
	Return ( .F. )
EndIf

// Verifica se cAliasWork esta preenchida corretamente e esta em uso
If Empty( cAliasWork ) .Or. ValType( cAliasWork ) != "C" .Or.;
                            Select( cAliasWork ) < 1
    MsgStopLM( "05-cAliasWork nao preenchida corretamente ou nao esta em uso !" )
	Return ( .F. )
EndIf

// Verifica os Array's de Campos
If ValType( aArrayCampos ) != "A"
    MsgStopLM( "06-aArrayCampos nao esta preenchida corretamente !" )
	Return ( .F. )
EndIf
For nCont := 1 to Len( aArrayCampos )
	If Empty( aArrayCampos[nCont,1] ) .Or. Empty( aArrayCampos[nCont,2] ) .Or.;
           !( ValType( aArrayCampos[nCont,3] ) $ "CB" )
        MsgStopLM( "06-aArrayCampos nao esta preenchida corretamente !" )
        Return ( .F. )
	EndIf
Next
   
// Verifica no Array de Campos se o formato das Datas esta correto 
For nCont := 1 to Len( aArrayCampos )
    If ValType( (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nCont,2])) ) ) == "D" 
        If .Not.( aArrayCampos[nCont,3] == "AAAAMMDD"   .Or. aArrayCampos[nCont,3] == "AAMMDD";
           .Or.   aArrayCampos[nCont,3] == "DDMMAAAA"   .Or. aArrayCampos[nCont,3] == "DDMMAA";
           .Or.   aArrayCampos[nCont,3] == "AAAA/MM/DD" .Or. aArrayCampos[nCont,3] == "AA/MM/DD";
           .Or.   aArrayCampos[nCont,3] == "DD/MM/AAAA" .Or. aArrayCampos[nCont,3] == "DD/MM/AA";
           .Or.   ValType( aArrayCampos[nCont,3] ) == "B" )
            MsgStopLM( "07-Na aArrayCampos, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !" )
			Return ( .F. )
		EndIf	
	EndIf   
Next

// Verificar se os Campos existem
For nCont := 1 To Len( aArrayCampos )
    If (cAliasWork)->( FieldPos(aArrayCampos[nCont,2]) ) == 0
        MsgStopLM( "08-Campo : "+aArrayCampos[nCont,2]+" nao encontrado !" )
        Return ( .F. )
    EndIf   
Next
      
// Monta a Query
cQuery := 'SELECT '
For nCont := 1 To Len( aArrayCampos )
	cQuery += aArrayCampos[nCont,1] + ', '   
Next
cQuery := SubStr( cQuery, 1, Len(cQuery)-2 )
cQuery += ' FROM '+cTabela+Iif( !empty(cCompSelect), (' '+cCompSelect), "" ) 

// Verifica o Tamanho do Buffer
If nTamBuffer > 20000
   MsgStopLM( "09-Tamanho do Buffer nao pode ser maior que 20000 !" )
   Return ( .F. )
EndIf

// Se lAbreDll = .T., entao carrega a DLL e Abre a Fote de Dados
If lAbreDll 
	// Carregar a DLL AveasyConnect.DLL
	If (nHandle := ExecInDllOpen( 'AveasyConnect.dll' )) < 0    
       MsgStopLM("10-Nao foi possivel carregar a AveasyConnect.DLL !!! nHandle = " + Str(nHandle, 2) )
	   Return ( .F. )
	EndIf
	// Abrir a Fonte de Dados
	cBuffer := cFonteDados + Replicate( Chr(1), nTamBuffer - Len(cFonteDados) )
	If ExeDllRun2( nHandle, EICDLL_OPEN, @cBuffer ) == EICDLL_ERROR
       MsgStopLM( "11-Nao foi possivel Abrir a Fonte de Dados !" )
       // Deixar NULL os SmartPointers
       cBuffer := ""
       ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
       // Descarregar a DLL AveasyConnect.DLL
       ExecInDLLClose(nHandle)
       lAbreDll := .T.
       Return ( .F. )
	EndIf
	lAbreDll := .F.
EndIf         

// Fazer o Select na Tabela
cBuffer := cQuery + Replicate( Chr(1), nTamBuffer - Len(cQuery) )
If ExeDllRun2( nHandle, EICDLL_SELECT, @cBuffer ) == EICDLL_ERROR
    MsgStopLM( "99-"+cBuffer ) // Erro que vem da DLL
	If lFechaDll 
		// Fechar a Tabela/Conexao
		cBuffer := ""
		If ExeDLLRun2( nHandle, EICDLL_CLOSE, @cBuffer ) == EICDLL_ERROR
			MsgStopLM( "12-Erro ao fechar a Conexao !" )
		EndIf
		// Deixar NULL os SmartPointers
		cBuffer := ""
		ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
		// Descarregar a DLL AveasyConnect.DLL
		ExecInDLLClose(nHandle)
		lAbreDll := .T.
	EndIf
	Return ( .F. )
EndIf

// Verifica a quantidade de linhas trazidas pelo Comando Select
cBuffer := ""
If ExeDLLRun2( nHandle, EICDLL_RECORDTOTAL, @cBuffer ) == 0
    MsgStopLM( "13-O Select nao retornou nenhum registro para a WorkArea !" )
	If lFechaDll
		// Fechar a Tabela/Conexao
		cBuffer := ""
		If ExeDLLRun2( nHandle, EICDLL_CLOSE, @cBuffer ) == EICDLL_ERROR
			MsgStopLM( "14-Erro ao fechar a Tabela e/ou a Conexao !" )
		EndIf
		// Deixar NULL os SmartPointers
		cBuffer := ""
		ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
		// Descarregar a DLL AveasyConnect.DLL
		ExecInDLLClose(nHandle)
		lAbreDll := .T.
	EndIf
	Return ( .F. )
EndIf

// Envia total de registro a processar para a Funcao Processa(), se lProcessa = .T.
If lProcessa
    ProcRegua( ExeDLLRun2( nHandle, EICDLL_RECORDTOTAL, @cBuffer ) ) // Total a Processar
EndIf
	
// Buscar as Colunas da Tabela (Campos)
cBuffer := Space( nTamBuffer )
nRet := ExeDLLRun2( nHandle, EICDLL_FIELD, @cBuffer )

// Processamento = Obter Conteudo das colunas(campos) de cada linha e Gravar na Work
Do While ! ( cBuffer == "<AveasyConnect#EOF>"     .Or.;
	         cBuffer == "<AveasyConnect#INVSIZE>" .Or.;
             nRet    == EICDLL_ERROR )

    // Preparacao para buscar o primeiro campo
	cAuxBuffer := cBuffer 
	nContCampos := 1
	nPos := At( "<#>", cAuxBuffer )
	If nPos <> 0 

       // Atualiza a Barra de Processamento, se lProcessa = .T.
       If lProcessa
           IncProc("Gravando os Dados ...")
       EndIf

       // Inclui um registro em branco              
	   lIncluido := (cAliasWork)->(RecLock(cAliasWork, .T.))
	   If !lIncluido
	      MsgStopLM( "15-Erro na inclusao do registro !" )
	      Exit  
	   EndIf   

	EndIf 
   
    // Processa enquanto existirem campos
	Do While nPos <> 0 .and. lIncluido

        // Tipo do Campo
        cTipoCpo := ValType( (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nContCampos,2])) ) )

        // Conteudo do Campo
        xCampo   := SubStr(cAuxBuffer, 1, (nPos-1))

        // Nome do Campo
        cNomeCpo := aArrayCampos[nContCampos,2]
        
        // Codigo de Bloco a ser executado para o campo ou Formato da Data para o campo 
        xExecute := aArrayCampos[nContCampos,3]

        // Tratamento para cada Tipo de Campo
        If cTipoCpo $ "CM"
            If ValType( xExecute ) == "B"
                xCampo := Eval( xExecute, xCampo )
            EndIf

		ElseIf cTipoCpo == "N"
            If ValType( xExecute ) != "B"
                nPos4 := 0
                For nPos3 := Len(xCampo) To 1 Step -1
                    If !(SubStr(xCampo,nPos3,1) $ "0123456789 -.,")
                        MsgStopLM( "16-Coluna na Tabela com caracteres Invalidos para o Campo Numerico ! Recno = "+Str((cAliasWork)->(Recno())) )
                    ElseIf SubStr(xCampo,nPos3,1) $ ",." .And. nPos4 == 0
                        nPos4 := nPos3 
                    EndIf
                Next            
                xCampo := StrTran(xCampo,"E-","00" ) // Para valores negativos altos
                xCampo := StrTran(xCampo,"E+","00" ) // Para valores positivos altos
                cDec := ""
                If nPos4 <> 0
                    cDec   := "."+SubStr(xCampo,nPos4+1)
                    xCampo := SubStr(xCampo,1,nPos4-1)
                    xCampo := StrTran(xCampo,".","" )
                    xCampo := StrTran(xCampo,",","" )
                Endif
                xCampo := Val(xCampo+cDec)
            Else
                xCampo := Eval( xExecute, xCampo )
            Endif
		
		ElseIf cTipoCpo == "L"
            If ValType( xExecute ) != "B"
                xCampo := Iif( xCampo == "0", .F., .T. )       
            Else
                xCampo := Eval( xExecute, xCampo )
            EndIf

		ElseIf cTipoCpo == "D" 
            If ValType( xExecute ) != "B"
                cTipoData := xExecute
                cData := xCampo
                cData := StrTran( cData,"/","" ) //Retira as "/", se existirem
                Do Case
                    Case cTipoData == "AAAAMMDD" .Or. cTipoData == "AAAA/MM/DD" 
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 1, 4 )
                    Case cTipoData == "DDMMAAAA" .Or. cTipoData == "DD/MM/AAAA"
                        cData := SubStr( cData, 1, 2 ) + "/" + SubStr( cData, 3, 2) + "/" + SubStr( cData, 5, 4 )
                    Case cTipoData == "AAMMDD" .Or. cTipoData == "AA/MM/DD"
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 1, 2 )
                    Case cTipoData == "DDMMAA" .Or. cTipoData == "DD/MM/AA"
                        cData := SubStr( cData, 1, 2 ) + "/" + SubStr( cData, 3, 2) + "/" + SubStr( cData, 5, 2 )
                EndCase 
                If !Empty( SubStr( xCampo, 1, 1 ) ) .And. Empty( CtoD( cData ) )
                    MsgStopLM( "17-Data gravada Incorretamente ! Recno = "+Str((cAliasWork)->(Recno())) )  
                EndIf
                xCampo := CToD(cData)
            Else
                xCampo := Eval( xExecute, xCampo )
            EndIf
		EndIf

        // Grava o conteudo do campo na Work
        (cAliasWork)->(FieldPut(FieldPos(cNomeCpo), xCampo ))

        // Preparacao para buscar o proximo campo
		cAuxBuffer := SubStr( cAuxBuffer, (nPos+3), (Len(cAuxBuffer)-(nPos+2)) )
		nPos := At( "<#>", cAuxBuffer )
		nContCampos++

	EndDo

    // Se foi incluido um registro, faz o desbloqueio
	If lIncluido
		(cAliasWork)->( MSUnLock() )
	EndIf

    // Buscar as Colunas da Tabela (Campos)
	cBuffer := Space( nTamBuffer )
	nRet := ExeDLLRun2( nHandle, EICDLL_FIELD, @cBuffer )

EndDo

// Se houve algum erro, mostrar a mensagem de erro 
If cBuffer == "<AveasyConnect#INVSIZE>"
	lRet := .F. // Faz a funcao retornar falso
    MsgStopLM( "18-Tamanho total do Conteudo dos 'campos' da tabela excedeu o limite de 19k !" )
ElseIf nRet == EICDLL_ERROR
	lRet := .F. // Faz a funcao retornar falso
    MsgStopLM( "19-Erro ao Fazer a Leitura da Tabela !" )
EndIf

// Se lFechaDll = .T., entao fechar a Tabela/Conexao e Descarregar a DLL
If lFechaDll    
	// Fechar a Tabela/Conexao
	cBuffer := ""
	If ExeDLLRun2( nHandle, EICDLL_CLOSE, @cBuffer ) == EICDLL_ERROR
        MsgStopLM( "20-Erro ao fechar a Tabela e/ou a Conexao !" )
	EndIf
	// Deixar NULL os SmartPointers
	cBuffer := ""
	ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
	// Descarregar a DLL AveasyConnect.DLL
	ExecInDLLClose(nHandle)
	lAbreDll := .T.
EndIf

Return ( lRet )

// Funcao     : EICDLLSQL 
// Objetivo   : Executar INSERT/UPDATE/DELETE em uma Tabela(MDB) utilizando uma WorkArea
//
// Sintaxe    : EICDLLSQL( cFonteDados, aEicdll, cWATipoOper, aMensagLog,;
//                         cAliasWork,  cWAErro, lProcessa,   lMensagTela )
//
// Parametros : cFonteDados  = Fonte de Dados(ODBC) do Usuario
//              aEicdll      = Matriz com as informacoes abaixo mencionadas
//              cWATipoOper  = Nome do Campo na Work que contera o Tipo de Operacao(IAE) 
//              aMensagLog   = Nome da matriz para armazenar as mensagens de erro
//              cAliasWork   = Alias da Work (Arquivo DBF)
//              cWAErro      = Nome do Campo na Work que contera o erro, se existir
//              lProcessa    = Indica se havera uso da funcao Processa() (.T.)/(.F.)
//              lMensagTela  = Indica se as mensagens devem aparecer na tela (.T.)/(.F.)
//
// Matriz :     aEicdll = Matriz contendo os "parametros" abaixo mencionados :
//
//              cTipo        = "I"-Inclusao,"A"-Alteracao,"E"-Exclusao," "-Sem Operacao
//              cTabela      = Nome da Tabela
//              aArrayCampos = Colunas da Tabela/Campos do cAliasWork/Veja Observacoes
//              aArrayChaves = Colunas chaves Tab./Campos de cAliasWork/Veja Observacoes
//
// Obs. Matriz: aEicdll deve conter 3 elementos 
//              Primeiro => Inclusao
//              Segundo  => Alteracao
//              Terceiro => Exclusao          
//              Caso nao exista alguma dessas operacoes, deixar com " " o cTipo 
//              respectivo e os outros "parametros" podem ficar como NIL. 
//
// Default    : DEFAULT cAliasWork  := "TRB"
//              DEFAULT cWAErro     := ""
//              DEFAULT lProcessa   := .F. 
//              DEFAULT lMensagTela := .T.
//
// Retorno    : .T. se obteve sucesso, ou .F. se nao obteve sucesso.
//
// Observacoes: cAliasWork deve existir e estar aberto.
//
//              aMensagLog deve ser inicializada com {} no programa chamador.
//
//              No parametro aArrayCampos e no aArrayChaves, a terceira dimensao 
//              do array, contera o formato da Data para Campo Data OU um Codigo 
//              de Bloco para qualquer Tipo de Campo da Work OU deve ser preenchida 
//              com "".                                                     
//
//              Formato da Data : "DDMMAA", "AAMMDD", "AAAAMMDD", "DDMMAAAA",
//              "DD/MM/AA", "AA/MM/DD", "AAAA/MM/DD", "DD/MM/AAAA".
//
//              O Codigo de Bloco deve retornar o conteudo a ser gravado no Campo.
//              O conteudo que vai ser retornado pelo Codigo de Bloco deve ser 
//              compativel com a coluna da tabela. Nao existe validacao pela funcao 
//              desse conteudo.
//
//              No parametro aArrayCampos e no aArrayChaves, a quarta dimensao do 
//              array, contera "NULL" para os casos em a coluna da tabela precise 
//              ficar com NULL. O Tipo de campo Logico nao utilizara este recurso.
//              Se for passado "NULL" para o campo Logico, nao havera nenhum efeito,
//              ou seja, sera gravado 0 ou -1, caso se precise passar NULL para uma
//              coluna com tipo logico em uma tabela, utilize o Codigo de Bloco.
//              Para os demais campos utilizados por este funcao, sera utilizado,
//              o seguinte criterio : Se Empty(campo) entao envia NULL para a coluna.
//              Caso se passe o terceiro parametro como Codigo de Bloco e o quarto 
//              parametro como "NULL", sera utilizado o seguinte criterio :
//              Se Empty(Eval(Codigo de Bloco)) entao envia NULL para a coluna.
//  
//              Se for Inclusao ou Alteracao o aArraycampos deve estar preenchido,
//              ou seja, no minimo com o primeiro e segundo elemento preenchido, 
//              segue abaixo alguns Exemplos :
//              aArrayCampos := { { "coluna", "campo", ""                   , ""    } }
//              aArrayCampos := { { "coluna", "campo", "DDMMAAAA"           , "NULL"} }
//              aArrayCampos := { { "coluna", "campo", "DDMMAA"             , "NULL"} }
//              aArrayCampos := { { "coluna", "campo", {|X| Val(X)}         , ""    } }
//              aArrayCampos := { { "coluna", "campo", {|X| "'"+DToS(X)+"'"}, "NULL"} }
//              Caso contrario pode estar como : aArrayCampos := { { "", "", "", "" } }
//
//              Se for Alteracao ou Exclusao o aArraychaves deve estar preenchido,	
//              ou seja, no minimo com o primeiro e segundo elemento preenchido,
//              segue abaixo alguns Exemplos :
//              aArrayChaves := { { "coluna", "campo", ""          , "NULL" } }
//              aArrayChaves := { { "coluna", "campo", "DD/MM/AAAA", "NULL" } }
//              aArrayChaves := { { "coluna", "campo", "AA/MM/DD"  , "NULL" } }
//              aArrayChaves := { { "coluna", "campo", {|X| Iif((X=="-"),"'-'", "'+'"}, "" } }
//              aArrayChaves := { { "coluna", "campo", {|X| Iif((Val(X)>=0),Val(X),Val(X)*-1)}, "" } }
//              aArrayChaves := { { "coluna", "campo", {|X| "'"+DToC(X)+"'", "NULL" } }
//              Caso contrario pode estar como : aArrayChaves := { { "", "", "", "" } }
//
//              Tipos de Campos que podem ser utilizado por esta funcao =
//              C (Caracter), N (Numerico), D (Data), M (Memo), L (Logico).
//
//              Na Tabela existem colunas com Tipo de Dados SIM/NAO, onde são gravados :
//              SIM = -1 / NAO = 0. Os campos do Tipo (L)-Logico serao gravados nestas 
//              colunas da seguinte maneira : Para .T. => -1 / .F. => 0 .               
//
//              IMPORTANTE a ultima chamada da funcao deve ser com lFechaDll = .T. !!! 
//
//              A DLL deve estar em um diretorio que faca parte do PATH da estação.
//              A DLL deve estar sempre na estação e nunca no SERVER. 
//
//              As mensagens de 1 a 23 e de 26 a 29 terminam a funcao e retornam .F. .
//
//              As mensagens de erros gravadas em aMensagLog tem incluidas um numero 
//              que identifica o erro e em que posicao na funcao o erro ocorreu.
//
//              Os erros diretos da DLL terao sempre o numero 99. Sendo que essas
//              mensagens tem o seguinte formato : 99-Mensagem. #Erro: -1234567890, onde:
//              Mensagem = Mensagem de erro da Microsoft OLE DB Provider for ODBC Drivers
//              -1234567890 = Numero de erro da Microsoft OLE DB Provider for ODBC Drivers
//              ou 99-Nenhuma linha foi alterada e/ou excluida pelo comando.
//
//              As mensagens 99 sao gravadas no Log, na WorkArea e terminam a funcao.
//
//              As Mensagens : 
//                 "Tipo de Operacao na WorkArea nao passado como parametro na Funcao !" 
//                 "Tipo de Operacao na WorkArea invalido !"
//              Sao gravadas somente na WorkArea e nao terminam a funcao.
//
//              Todas as mensagens sao para uso do Desenvolvedor/Suporte !
//
// Mensagens  : "01-Tipo de aEicdll diferente de Matriz ou Tamanho diferente de 3 !"  
//              "02-cTipo do primeiro elemento da matriz deve ser Caracter!"  
//              "03-cTipo do primeiro elemento da matriz deve ser 'I' ou ' ' !"  
//              "04-cTipo do segundo elemento da matriz deve ser Caracter!"  
//              "05-cTipo do segundo elemento da matriz deve ser 'A' ou ' ' !"  
//              "06-cTipo do terceiro elemento da matriz deve ser Caracter!"  
//              "07-cTipo do terceiro elemento da matriz deve ser 'E' ou ' ' !"  
//              "08-Fonte de Dados nao esta preenchida corretamente !"  
//              "09-aMensagLog deve ser uma Matriz !"
//              "10-WorkArea nao esta preenchida corretamente!"  
//              "11-WorkArea nao esta em uso !"  
//              "12-Campo : "+cWAErro+" do Alias : "+cAliasWork+" => Erro: Tipo do campo deve ser caracter."
//              "13-Tabela nao esta prenchida corretamente !"  
//              "14-aArrayCampos nao esta preenchida corretamente !"  
//              "15-aArrayChaves nao esta preenchida corretamente !"  
//              "16-Campo : "+aArrayCampos[nCont,2]+" nao encontrado !"  
//              "17-Na aArrayCampos, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !"  
//              "18-Campo : "+aArrayChaves[nCont,2]+" nao encontrado !"  
//              "19-Na aArrayChaves, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !"  
//              "20-cTipo nao foi preenchido para nenhum elemento da matriz !"  
//              "21-Nao foi possivel carregar a DLL !!! nHandle = " + Str(nHandle, 2)  
//              "22-Nao foi possivel Abrir a Fonte de Dados !"  
//              "23-Nao foi possivel Iniciar a Transacao (BEGIN) !"  
//              "99-"+cBuffer   
//              "24-Nao foi possivel fazer a gravacao deste erro no Campo : "+cWAErro+" do Alias : "+cAliasWork+". Registro nao pode ser bloqueado para gravacao."  
//              "25-Nao foi possivel fazer a gravacao deste erro no Campo : "+cWAErro+" do Alias : "+cAliasWork+". Registro nao pode ser bloqueado para gravacao."  
//              "26-Erro ao Gravar (COMMIT) os Dados !"  
//              "27-Desfazendo as alteracoes anteriores (ROLLBACK) !"  
//              "28-Erro ao Desfazer as alteracoes anteriores (ROLLBACK) !"  
//              "29-Erro ao fechar a Tabela e/ou a Conexao !"  
//
// Autor      : Reinaldo Augusto
// Data       : 03/07/2003

// Se lMensagTela for .T. utiliza a MsgStop para mostrar a mensagem na Tela
// Se lMensagTela for .F. nao mostra a mensagem na Tela
// M = Verifica se [M]ostra a [M]ensagem
#define MsgStopM( cMensagem ) ( Iif( lMensagTela, MsgStop( cMensagem ), "" ) ) 

// Grava a cMensagem no Log de erro e chama a MsgStopM
// LM = [L]og de erro e verificar se [M]ostra a [M]ensagem 
#define MsgStopLM( cMensagem );
 ( Iif( Len(aMensagLog) < 4096, Aadd ( aMensagLog, cMensagem ), "" ),;
   MsgStopM( cMensagem ) )

*----------------------------------------------------------------------------------*
FUNCTION EICDLLSQL( cFonteDados, aEicdll, cWATipoOper, aMensagLog,;
                    cAliasWork,  cWAErro, lProcessa, lMensagTela  )
*----------------------------------------------------------------------------------*

Local cTipo        
Local cTabela          
Local aArrayCampos 
Local aArrayChaves
 
Local nCont, cExecuta, cBuffer, nHandle, cData, lOk, xExecute,  nTotProc := 0
Local nCnt,  cColuna, cTipoCpo, xCampo, xChave, lRet,cTipoData, cAuxBuffer, lNull

DEFAULT cAliasWork  := "TRB"
DEFAULT cWAErro     := ""
DEFAULT lProcessa   := .F. 
DEFAULT lMensagTela := .T.

// Verifica os elementos da Matriz
If ValType( aEicdll ) != "A" .Or. Len( aEicdll ) <> 3
    MsgStopLM( "01-Tipo de aEicdll diferente de Matriz ou Tamanho diferente de 3 !" )
	Return ( .F. )
EndIf

// Verifica o tipo do primeiro elementro da matriz
If ValType( aEicdll[1,1] ) != "C"
  	MsgStopLM( "02-cTipo do primeiro elemento da matriz deve ser Caracter!" )
	Return ( .F. )
EndIf
If !( aEicdll[1,1] $ "I " )
  	MsgStopLM( "03-cTipo do primeiro elemento da matriz deve ser 'I' ou ' ' !" )
	Return ( .F. )
EndIf

// Verifica o tipo do segundo elementro da matriz
If ValType( aEicdll[2,1] ) != "C"
  	MsgStopLM( "04-cTipo do segundo elemento da matriz deve ser Caracter!" )
	Return ( .F. )
EndIf
If !( aEicdll[2,1] $ "A " )
  	MsgStopLM( "05-cTipo do segundo elemento da matriz deve ser 'A' ou ' ' !" )
	Return ( .F. )
EndIf

// Verifica o tipo do terceiro elementro da matriz
If ValType( aEicdll[3,1] ) != "C"
  	MsgStopLM( "06-cTipo do terceiro elemento da matriz deve ser Caracter!" )
	Return ( .F. )
EndIf
If !( aEicdll[3,1] $ "E " )
  	MsgStopLM( "07-cTipo do terceiro elemento da matriz deve ser 'E' ou ' ' !" )
	Return ( .F. )
EndIf

// Verifica se cFonteDados esta preenchida
If Empty( cFonteDados ) .Or. ValType( cFonteDados ) != "C"
    MsgStopLM( "08-Fonte de Dados nao esta preenchida corretamente !" )
	Return ( .F. )
EndIf
 
// Verifica se aMensagLog veio como Matriz
If ValType( aMensagLog ) != "A" 
    MsgStopLM( "09-aMensagLog deve ser uma Matriz !" )
	Return ( .F. )
EndIf

// Verifica se cAliasWork esta preenchida e se veio com o tipo correto
If Empty( cAliasWork ) .Or. ValType( cAliasWork ) != "C"
    MsgStopLM( "10-WorkArea nao esta preenchida corretamente !" )
	Return ( .F. )
EndIf

// Verifica se cAliasWork esta em uso
If Select( cAliasWork ) < 1
	MsgStopLM( "11-WorkArea nao esta em uso !" )
	Return ( .F. )
EndIf
       
// Verifica se cWAErro esta preenchido e se o tipo de campo esta correto
If !Empty( cWAErro )
    If !( ValType ( (cAliasWork)->(FieldGet(FieldPos(cWAErro))) ) $ "CM" )
		MsgStopLM( "12-Campo : "+cWAErro+" do Alias : "+cAliasWork+" => Erro: Tipo do campo deve ser caracter." )
		Return ( .F. )
	EndIf
EndIf
 
// Verifica os outros parametros da Matriz aEicdll
For nCnt = 1 to Len( aEicdll )

    cTipo := aEicdll[nCnt,1]
            
    // Se cTipo esta em branco nao existe a Operacao
	If cTipo == " "
		Loop // Volta para o Inicio do For e Incrementa o nCnt
  	EndIf

    cTabela      := aEicdll[nCnt,2]
    aArrayCampos := aEicdll[nCnt,3]
    aArrayChaves := aEicdll[nCnt,4]

    nTotProc++ // Soma um ao Contador de Elementos da Matriz a serem processados
   
	// Verifica se cTabela esta preenchida
    If Empty( cTabela ) .Or. ValType( cTabela ) != "C"
        MsgStopLM( "13-Tabela nao esta prenchida corretamente !" )
		Return ( .F. )
	EndIf

	// Verifica o Array de Campos
	// Se for Inclusao ou Alteracao, aArrayCampos deve estar preenchida corretamente	
	If cTipo $ "IA" 
        If ValType( aArrayCampos ) != "A"
            MsgStopLM( "14-aArrayCampos nao esta preenchida corretamente !" )
            Return ( .F. )
        EndIf
		For nCont := 1 to Len( aArrayCampos )
	        If Len( aArrayCampos[nCont] ) != 4
                MsgStopLM( "14-aArrayCampos nao esta preenchida corretamente !!" )
                Return ( .F. )
            EndIf
			If Empty( aArrayCampos[nCont,1] ) .Or.;
			   Empty( aArrayCampos[nCont,2] ) .Or.;
               !( ValType( aArrayCampos[nCont,3] ) $ "CB" ) .Or.;
               ValType( aArrayCampos[nCont,4] ) != "C"  .Or.;
               ( !Empty(aArrayCampos[nCont,4]) .And. aArrayCampos[nCont,4] != "NULL" )  
			  	MsgStopLM( "14-aArrayCampos nao esta preenchida corretamente !!!" )
				Return ( .F. )
			EndIf
		Next
	EndIf

	// Verifica o Array de Chaves	 
	// Se for Alteracao ou Exclusao, aArrayChaves deve estar preenchida corretamente	
	If cTipo $ "AE" 
        If ValType( aArrayChaves ) != "A"
            MsgStopLM( "15-aArrayChaves nao esta preenchida corretamente !" )
            Return ( .F. )
        EndIf
		For nCont := 1 to Len( aArrayChaves )
	        If Len( aArrayChaves[nCont] ) != 4
                MsgStopLM( "15-aArrayChaves nao esta preenchida corretamente !!" )
                Return ( .F. )
            EndIf
			If Empty( aArrayChaves[nCont,1] ) .Or.;
			   Empty( aArrayChaves[nCont,2] ) .Or.;
               !( ValType( aArrayChaves[nCont,3] ) != "CB" ) .Or.;
	           ValType( aArrayChaves[nCont,4] ) != "C"  .Or.;
	           ( !Empty(aArrayChaves[nCont,4]) .And. aArrayChaves[nCont,4] != "NULL" )  
			  	MsgStopLM( "15-aArrayChaves nao esta preenchida corretamente !!!" )
				Return ( .F. )
			EndIf
  		Next
	EndIf

	If cTipo $ "IA"  

		// Verificar se os Campos existem
		For nCont := 1 To Len( aArrayCampos )
            If (cAliasWork)->( FieldPos(aArrayCampos[nCont,2]) ) == 0
                MsgStopLM( "16-Campo : "+aArrayCampos[nCont,2]+" nao encontrado !" )
				Return ( .F. )
			EndIf   
		Next

		// Verifica no Array de Campos se o formato das Datas esta correto 
		For nCont := 1 to Len( aArrayCampos )
            If ValType( (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nCont,2])) ) ) == "D" 
                If .Not.( aArrayCampos[nCont,3] == "AAAAMMDD"   .Or. aArrayCampos[nCont,3] == "AAMMDD";
                   .Or.   aArrayCampos[nCont,3] == "DDMMAAAA"   .Or. aArrayCampos[nCont,3] == "DDMMAA";   
                   .Or.   aArrayCampos[nCont,3] == "AAAA/MM/DD" .Or. aArrayCampos[nCont,3] == "AA/MM/DD";
                   .Or.   aArrayCampos[nCont,3] == "DD/MM/AAAA" .Or. aArrayCampos[nCont,3] == "DD/MM/AA" );
                   .Or.   ValType( aArrayCampos[nCont,3] ) == "B"
                    MsgStopLM( "17-Na aArrayCampos, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !" )
					Return ( .F. )
				EndIf	
			EndIf   
		Next

	EndIf

	If cTipo $ "AE"   

		// Verificar se as Chaves tem o tipo correto
		For nCont := 1 To Len( aArrayChaves )
            If (cAliasWork)->( FieldPos(aArrayChaves[nCont,2]) ) == 0
	            MsgStopLM( "18-Campo : "+aArrayChaves[nCont,2]+" nao encontrado !" )
				Return ( .F. )
			EndIf   
		Next

		// Verifica no Array de Chaves se o formato das Datas esta correto 
		For nCont := 1 to Len( aArrayChaves )
            If ValType( (cAliasWork)->( FieldGet(FieldPos(aArrayChaves[nCont,2])) ) ) == "D" 
                If .Not.( aArrayChaves[nCont,3] == "AAAAMMDD"   .Or. aArrayChaves[nCont,3] == "AAMMDD";
                   .Or.   aArrayChaves[nCont,3] == "DDMMAAAA"   .Or. aArrayChaves[nCont,3] == "DDMMAA";   
                   .Or.   aArrayChaves[nCont,3] == "AAAA/MM/DD" .Or. aArrayChaves[nCont,3] == "AA/MM/DD";
                   .Or.   aArrayChaves[nCont,3] == "DD/MM/AAAA" .Or. aArrayChaves[nCont,3] == "DD/MM/AA" );   
                   .Or.   ValType( aArrayChaves[nCont,3] ) == "B"
	                MsgStopLM( "19-Na aArrayChaves, o formato da data esta incorreto para o Campo : "+aArrayCampos[nCont,2]+" !" )
                    Return ( .F. )
				EndIf	
			EndIf   
		Next

	EndIf

Next
 
// Se cTipo nao foi preenchido para nenhum elemento da matriz, mostra erro e retorna .F.
If nTotProc == 0
	MsgStopLM( "20-cTipo nao foi preenchido para nenhum elemento da matriz !" )
	Return ( .F. )
EndIf

// Carregar a DLL AveasyConnect.DLL
If (nHandle := ExecInDllOpen( 'AveasyConnect.dll' )) < 0    
  	MsgStopLM( "21-Nao foi possivel carregar a AveasyConnect.DLL !!! nHandle = " + Str(nHandle, 2) )
  	Return ( .F. )
EndIf

// Abrir a Fonte de Dados
cBuffer := cFonteDados 
If ExeDllRun2( nHandle, EICDLL_OPEN_EXEC, @cBuffer ) == EICDLL_ERROR
  	MsgStopLM( "22-Nao foi possivel Abrir a Fonte de Dados !" )
	// Deixar NULL os SmartPointers
	cBuffer := ""
	ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
  	// Descarregar a DLL AveasyConnect.DLL
  	ExecInDLLClose(nHandle)
  	Return ( .F. )
EndIf

// Iniciar a Transacao
cBuffer := ""
If ExeDllRun2( nHandle, EICDLL_BEGINTRANS, @cBuffer ) == EICDLL_ERROR
  	MsgStopLM( "23-Nao foi possivel Iniciar a Transacao (BEGIN) !" )
	// Deixar NULL os SmartPointers
	cBuffer := ""
	ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )
  	// Descarregar a DLL AveasyConnect.DLL
  	ExecInDLLClose(nHandle)
  	Return ( .F. )
EndIf

// Envia total de registro a processar para a Funcao Processa(), se lProcessa = .T.
If lProcessa
    ProcRegua( (cAliasWork)->( LastRec() ) )
EndIf

// Seta lOk (Controle do Processamento) como verdadeira para iniciar o Processamento
lOk := .T. 

// Inicia o Processamento
// Monta e Executa o comando SQL para cada registro da WorkArea 
// de acordo com o tipo ( Inclusao / Alteracao / Exclusao )
(cAliasWork)->( DbGoTop() )
Do While !( (cAliasWork)->( Eof() ) ) 

    // Atualiza a Barra de Processamento, se lProcessa = .T.
    If lProcessa
        IncProc("Processando os Dados ...")
    EndIf

    // Tipo de Operacao que vem da WorkArea
    cTipoCPo := (cAliasWork)->( FieldGet(FieldPos(cWATipoOper)) ) 

	// Se for Inclusao
    If  cTipoCpo == "I" .And. aEicdll[1,1] == "I"
		cTipo 		 := aEicdll[1,1]
        cTabela      := aEicdll[1,2]
		aArrayCampos := aEicdll[1,3]
		aArrayChaves := aEicdll[1,4]
        // Montagem do Comando INSERT
		cExecuta := 'INSERT INTO '+cTabela+' ('
		For nCont := 1 To Len( aArrayCampos )
            xCampo := (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nCont,2])) ) 
			cExecuta += aArrayCampos[nCont,1] + ', '  
		Next
		cExecuta := SubStr( cExecuta, 1, Len(cExecuta)-2 )
		cExecuta += ') VALUES ('
		For nCont := 1 To Len( aArrayCampos )
            // Codigo de Bloco a ser executado para o campo ou Formato da Data para o campo 
            xExecute := aArrayCampos[nCont,3]
            // Coluna precisa de NULL (.T./.F.)
            lNull := Iif( aArrayCampos[nCont,4] == "NULL", .T., .F. )
            // Campo 
            xCampo := (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nCont,2])) )
            If ValType( xExecute ) == "B" // Se tem Codigo de Bloco, ja executa 
            	If !lNull // Verifica se foi passado NULL no quarto parametro
                	cExecuta += Eval( xExecute, xCampo ) + ", "
                Else
                	cExecuta += Iif( !Empty( Eval( xExecute, xCampo ) ),; 
                	                         Eval( xExecute, xCampo ) + ", ",;
                	                         "NULL, " ) 
                EndIf	
            ElseIf ValType ( xCampo ) $ "CM"                    
            	If !lNull 
                    cExecuta += "'" + xCampo + "', "
                Else
                	cExecuta += Iif( !Empty(xCampo),("'" + xCampo + "', "), "NULL, " ) 
                EndIf	
            ElseIf ValType ( xCampo ) == "N"      
             	If !lNull
                    cExecuta += Str( xCampo ) + ", " 
                Else
                	cExecuta += Iif( !Empty(xCampo),(Str( xCampo ) + ", "), "NULL, " )
                EndIf	
            ElseIf ValType ( xCampo ) == "L" 
                // Se foi passado NULL no quarto parametro nao faz o tratamento de NULL
                cColuna := Iif( xCampo, "-1", "0" ) 
                cExecuta += cColuna + ", " 
            ElseIf ValType ( xCampo ) == "D"
                cTipoData := aArrayCampos[nCont,3]
                cData := DToS( xCampo )
				Do Case
                    Case cTipoData == "AAAAMMDD"
                        // cData := cData
                    Case cTipoData == "DDMMAAAA"
					  	cData := SubStr( cData, 7, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 1, 4 )
                    Case cTipoData == "AAMMDD"
					  	cData := SubStr( cData, 3, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 7, 2 )
                    Case cTipoData == "DDMMAA"
					  	cData := SubStr( cData, 7, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 3, 2 )
                    Case cTipoData == "AAAA/MM/DD"
                        cData := SubStr( cData, 1, 4 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 7, 2 )
                    Case cTipoData == "DD/MM/AAAA"
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 1, 4 )
                    Case cTipoData == "AA/MM/DD"
                        cData := SubStr( cData, 3, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 7, 2 )
                    Case cTipoData == "DD/MM/AA"
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 3, 2 )
				EndCase	
            	If !lNull
					cExecuta += "'" + cData + "', "
                Else
                	cExecuta += Iif( !Empty(xCampo),("'" + cData + "', "), "NULL, " )
                EndIf	
 			EndIf   		
		Next
		cExecuta := SubStr( cExecuta, 1, Len(cExecuta)-2 ) +	')'
 		
	// Na WorkArea existe uma Inclusao e nao foi passado esta opcao na aEicdll
    ElseIf cTipoCpo == "I" .And. aEicdll[1,1] == " "
		lOk := .F.

	// Se for Alteracao	 
    ElseIf cTipoCpo == "A" .And. aEicdll[2,1] == "A"  
		cTipo 		 := aEicdll[2,1]
        cTabela      := aEicdll[2,2]
		aArrayCampos := aEicdll[2,3]
		aArrayChaves := aEicdll[2,4]
        // Montagem do Comando UPDATE
		cExecuta := 'UPDATE '+cTabela+' SET '
		For nCont := 1 To Len( aArrayCampos )
            // Codigo de Bloco a ser executado para o campo ou Formato da Data para o campo 
            xExecute := aArrayCampos[nCont,3]
            // Coluna precisa de NULL (.T./.F.)
            lNull := Iif( aArrayCampos[nCont,4] == "NULL", .T., .F. )
            // Campo
            xCampo := (cAliasWork)->( FieldGet(FieldPos(aArrayCampos[nCont,2])) )
            // Montagem do Comando
			cExecuta += aArrayCampos[nCont,1] + ' = '
            If ValType( xExecute ) == "B" // Se tem Codigo de Bloco, ja executa 
            	If !lNull // Verifica se foi passado NULL no quarto parametro
                	cExecuta += Eval( xExecute, xCampo ) + ", "
                Else
                	cExecuta += Iif( !Empty( Eval( xExecute, xCampo ) ),; 
                  	                         Eval( xExecute, xCampo ) + ", ",;
                	                         "NULL, " ) 
                EndIf	
            ElseIf ValType ( xCampo ) $ "CM"                    
            	If !lNull
                    cExecuta += "'" + xCampo + "', "
                Else
                	cExecuta += Iif( !Empty(xCampo),("'" + xCampo + "', "), "NULL, " ) 
                EndIf	
            ElseIf ValType ( xCampo ) == "N"      
             	If !lNull
                    cExecuta += Str( xCampo ) + ", " 
                Else
                	cExecuta += Iif( !Empty(xCampo),(Str( xCampo ) + ", "), "NULL, " )
                EndIf	
            ElseIf ValType ( xCampo ) == "L" 
                // Se foi passado NULL no quarto parametro nao faz o tratamento de NULL
                cColuna := Iif( xCampo, "-1", "0" ) 
                cExecuta += cColuna + ", " 
            ElseIf ValType ( xCampo ) == "D"
                cTipoData := aArrayCampos[nCont,3]
                cData := DToS( xCampo )
				Do Case
                    Case cTipoData == "AAAAMMDD"
                        // cData := cData
                    Case cTipoData == "DDMMAAAA" 
                        cData := SubStr( cData, 7, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 1, 4 )
                    Case cTipoData == "AAMMDD"
                        cData := SubStr( cData, 3, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 7, 2 )
                    Case cTipoData == "DDMMAA"
                        cData := SubStr( cData, 7, 2 ) + SubStr( cData, 5, 2) +  SubStr( cData, 3, 2 )
                    Case cTipoData == "AAAA/MM/DD"
                        cData := SubStr( cData, 1, 4 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 7, 2 )
                    Case cTipoData == "DD/MM/AAAA"
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 1, 4 )
                    Case cTipoData == "AA/MM/DD"
                        cData := SubStr( cData, 3, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 7, 2 )
                    Case cTipoData == "DD/MM/AA"
                        cData := SubStr( cData, 7, 2 ) + "/" + SubStr( cData, 5, 2) + "/" + SubStr( cData, 3, 2 )
				EndCase	
            	If !lNull
					cExecuta += "'" + cData + "', "
                Else
                	cExecuta += Iif( !Empty(xCampo),("'" + cData + "', "), "NULL, " )
                EndIf	
			EndIf
		Next
        // Continuacao da montagem do Comando UPDATE
		cExecuta := SubStr( cExecuta, 1, Len(cExecuta)-2 )
		cExecuta += ' WHERE '
		For nCont := 1 To Len( aArrayChaves )
            // Codigo de Bloco a ser executado para o campo ou Formato da Data para o campo 
            xExecute := aArrayChaves[nCont,3]
            // Coluna precisa de NULL (.T./.F.)
            lNull := Iif( aArrayChaves[nCont,4] == "NULL", .T., .F. )
            // Chave
            xChave := (cAliasWork)->( FieldGet(FieldPos(aArrayChaves[nCont,2])) )
            // Continuacao da montagem do Comando
			cExecuta += aArrayChaves[nCont,1]
            If ValType( xExecute ) == "B" // Se tem Codigo de Bloco, ja executa 
            	If !lNull // Verifica se foi passado NULL no quarto parametro
                	cExecuta += " = " + Eval( xExecute, xChave ) + " AND "
                Else
                	cExecuta += Iif( !Empty( Eval( xExecute, xChave ) ),; 
                	                 " = " + Eval( xExecute, xChave ) + " AND ",;
                	                         " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) $ "CM"                    
                If !lNull
                    cExecuta += " = '" + xChave + "' AND " 
                Else
                	cExecuta += Iif( !Empty(xChave),(" = '" + xChave + "' AND "), " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) == "N"      
            	If !lNull
                    cExecuta += " = " + Str(xChave) + " AND " 
                Else
                    cExecuta += Iif( !Empty(xChave),(" = " + Str(xChave) + " AND "), " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) == "L"      
                // Se foi passado NULL no quarto parametro nao faz o tratamento de NULL
                cColuna := Iif( xChave, "-1", "0" ) 
                cExecuta += " = " + cColuna + " AND " 
            ElseIf ValType ( xChave ) == "D"
                cTipoData := aArrayChaves[nCont,3] // Neste caso, somente para documentacao
                cData := DToS( xChave )
	            // Para o Where o formato da data deve ser #MM/DD/AAAA# (MDB)
                cData := SubStr( cData, 5, 2 ) + "/" + SubStr( cData, 7, 2) + "/" + SubStr( cData, 1, 4 )
           	    If !lNull
                    cExecuta += " = #" + cData + "# AND " 
                Else
                 	cExecuta += Iif( !Empty(xChave),(" = #" + cData + "# AND "), " IS NULL AND " )
                EndIf	
 			EndIf   		
		Next
		cExecuta := SubStr( cExecuta, 1, Len(cExecuta)-5 )
 		
	// Na WorkArea existe uma Alteracao e nao foi passado esta opcao na aEicdll
    ElseIf cTipoCpo == "A" .And. aEicdll[2,1] == " "
		lOk := .F.

	// Se for Exclusao	 
    ElseIf cTipoCpo == "E" .And. aEicdll[3,1] == "E" 
		cTipo 		 := aEicdll[3,1]
        cTabela      := aEicdll[3,2]
		aArrayCampos := aEicdll[3,3]
		aArrayChaves := aEicdll[3,4]
        // Montagem do Comando DELETE
		cExecuta := 'DELETE FROM '+cTabela+' WHERE '
		For nCont := 1 To Len( aArrayChaves )
            // Codigo de Bloco a ser executado para o campo ou Formato da Data para o campo 
            xExecute := aArrayChaves[nCont,3]
            // Coluna precisa de NULL (.T./.F.)
            lNull := Iif( aArrayChaves[nCont,4] == "NULL", .T., .F. )
            // Chave
            xChave := (cAliasWork)->( FieldGet(FieldPos(aArrayChaves[nCont,2])) )  
            // Montagem do Comando
			cExecuta += aArrayChaves[nCont,1]   
            If ValType( xExecute ) == "B" // Se tem Codigo de Bloco, ja executa 
            	If !lNull // Verifica se foi passado NULL no quarto parametro
                	cExecuta += " = " + Eval( xExecute, xChave ) + " AND "
                Else
                	cExecuta += Iif( !Empty( Eval( xExecute, xChave ) ),; 
                	                 " = " + Eval( xExecute, xChave ) + " AND ",;
                	                         " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) $ "CM"                    
                If !lNull
                    cExecuta += " = '" + xChave + "' AND " 
                Else
                	cExecuta += Iif( !Empty(xChave),(" = '" + xChave + "' AND "), " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) == "N"      
            	If !lNull
                    cExecuta += " = " + Str(xChave) + " AND " 
                Else
                    cExecuta += Iif( !Empty(xChave),(" = " + Str(xChave) + " AND "), " IS NULL AND " ) 
                EndIf	
            ElseIf ValType ( xChave ) == "L"      
                // Se foi passado NULL no quarto parametro nao faz o tratamento de NULL
                cColuna := Iif( xChave, "-1", "0" ) 
                cExecuta += " = " + cColuna + " AND " 
            ElseIf ValType ( xChave ) == "D"
                cTipoData := aArrayChaves[nCont,3] // Neste caso, somente para documentacao
                cData := DToS( xChave )
	            // Para o Where o formato da data deve ser  #MM/DD/AAAA# (MDB)
                cData := SubStr( cData, 5, 2 ) + "/" + SubStr( cData, 7, 2) + "/" + SubStr( cData, 1, 4 )
           	    If !lNull
                    cExecuta += " = #" + cData + "# AND " 
                Else
                 	cExecuta += Iif( !Empty(xChave),("= #" + cData + "# AND "), " IS NULL AND " )
                EndIf	
			EndIf   		
		Next
		cExecuta := SubStr( cExecuta, 1, Len(cExecuta)-5 )

	// Na WorkArea existe uma Exclusao e nao foi passado esta opcao na aEicdll
    ElseIf cTipoCpo == "E" .And. aEicdll[3,1] == " "
		lOk := .F.
		
	// Na WorkArea existe um registro que nao tem o tipo de operacao preenchido corretamente
    ElseIf !( cTipoCpo $ "IAE" )
		lOk := .F.

	EndIf

    // Se o Tipo de Operacao na WorkArea existe como opcao na Funcao (dentro do aEicdll)
	If lOK
		// Executar o Comando na Tabela
		cBuffer := cExecuta + Replicate( Chr(1), 512 - Len(cExecuta) )
		If ExeDllRun2( nHandle, EICDLL_EXECUTE, @cBuffer ) == EICDLL_ERROR

            // Tirar Chr(0) que vem da DLL (StrTran E AllTrim nao funcionam neste caso)  
            cAuxBuffer:=""
            For nCont := 1 To Len(cBuffer)
                If SubStr(cBuffer,nCont,1) != Chr(0)
                    cAuxBuffer += SubStr(cBuffer,nCont,1)
                Else
                    Exit
                EndIf
            Next             
            cBuffer:=cAuxBuffer
				 
	 	    MsgStopLM( "99-"+cBuffer ) 
			// cWAErro = Nome do Campo na Work que contera o erro, se existir
			If !Empty( cWAErro )
                If ValType ( (cAliasWork)->(FieldGet(FieldPos(cWAErro))) ) $ "CM"
                    If (cAliasWork)->( RecLock( cAliasWork, .F.) )
                        (cAliasWork)->( FieldPut( FieldPos(cWAErro), ("99-"+cBuffer) ) )
                        (cAliasWork)->( MSUnlock() )
					Else	
						MsgStopLM( "24-Nao foi possivel fazer a gravacao deste erro no Campo : "+cWAErro+" do Alias : "+cAliasWork+". Registro nao pode ser bloqueado para gravacao." )
					EndIf
				EndIf			
			EndIf
		    lOk := .F. // Deixa lOk falsa, pois este erro bloqueia o processamento
		    Exit
		EndIf
	Else
		// cWAErro = Nome do Campo na Work que contera o erro, se existir
		If !Empty( cWAErro )
            If ValType ( (cAliasWork)->(FieldGet(FieldPos(cWAErro))) ) $ "CM"
                If (cAliasWork)->( RecLock( cAliasWork, .F.) )
                    If cTipoCpo $ "IAE"
                        (cAliasWork)->( FieldPut( FieldPos(cWAErro), "Tipo de Operacao na WorkArea nao passado como parametro na Funcao !" ) ) 
                    Else
                        (cAliasWork)->( FieldPut( FieldPos(cWAErro), "Tipo de Operacao na WorkArea invalido !" ) ) 
                    EndIf 
                    (cAliasWork)->( MSUnlock() )
				Else	
					MsgStopLM( "25-Nao foi possivel fazer a gravacao deste erro no Campo : "+cWAErro+" do Alias : "+cAliasWork+". Registro nao pode ser bloqueado para gravacao." )
				EndIf
			EndIf			
		EndIf
		lOk := .T. // Deixa lOk verdadeira, pois este erro nao bloqueia o processamento
   EndIf
   (cAliasWork)->( DbSkip() )   
EndDo

If lOk // Se executou todos os comandos com sucesso, grava a Transacao
	lRet := .T. // Faz a funcao retornar verdadeiro
	cBuffer := ""
	If ExeDLLRun2( nHandle, EICDLL_COMMITTRANS, @cBuffer ) == EICDLL_ERROR
		MsgStopLM( "26-Erro ao Gravar (COMMIT) os Dados !" )
	EndIf
Else // Se nao executou todos os comandos com sucesso, desfaz a Transacao
	lRet := .F. // Faz a funcao retornar falso
    MsgStopLM( "27-Desfazendo as alteracoes anteriores (ROLLBACK) !" )
	cBuffer := ""
	If ExeDLLRun2( nHandle, EICDLL_ROLLBACKTRANS, @cBuffer ) == EICDLL_ERROR
		MsgStopLM( "28-Erro ao Desfazer as alteracoes anteriores (ROLLBACK) !" )
	EndIf
EndIf	
         
// Fechar a Tabela/Conexao
cBuffer := ""
If ExeDLLRun2( nHandle, EICDLL_CLOSE_EXEC, @cBuffer ) == EICDLL_ERROR
	MsgStopLM( "29-Erro ao fechar a Tabela e/ou a Conexao !" )
EndIf

// Deixar NULL os SmartPointers
cBuffer := ""
ExeDLLRun2( nHandle, EICDLL_RELEASE_SMARTPOINTER, @cBuffer )

// Descarregar a DLL AveasyConnect.DLL
ExecInDLLClose(nHandle)
	 
Return ( lRet )

*-------------------------------------------------------------------------------------------------------------------*
//Funcao.....: AvgNumSeq(cAlias,cCampo)
//Autor......: ALEX WALLAUER
//Data.......: 23, Junho de 2004
//Parametros.: cAlias := Alias do cCampo
//             cCampo := Campo onde vai ser lida a sequencia
//Objetivo...: Trazer o Proximo Numero da sequencia gravada no campo
//Retorno....: Proximo Numero
FUNCTION AvgNumSeq(cAlias,cCampo)
*-------------------------------------------------------------------------------------------------------------------*
LOCAL aSemSX3,cConteudo,nPosicao,nPos,nPosFilial
LOCAL lAchou    :=.F.
LOCAL cArquivo  :="AVG_SEQ"
LOCAL cAvg_Seq  :="Avg_Seq"
LOCAL nOldArea  :=SELECT()
LOCAL nRecAtual :=(cAlias)->(RECNO())
LOCAL cSequencia:=""
LOCAL cAvgFilial:=UPPER(PADR(xFilial(cAlias)+x2path(cAlias),50))
cCampo:=UPPER(cCampo)

If !File( cArquivo+GetDBExtension() )
   aSemSX3:={{"AVG_CAMPO"  ,"C",10,00},;
             {"AVG_SEQ"    ,"C",20,00},;
             {"AVG_FILIAL" ,"C",50,00}}

   DBCreate(cArquivo,aSemSX3,__LocalDriver)
   If NetERR()
      MSGSTOP("Nao foi possivel criar o arquivo: "+cArquivo)
      DbSelectArea(nOldArea)
      RETURN ""
   EndIf

ENDIF

IF Select(cAvg_Seq) <= 0
   USE (cArquivo) ALIAS (cAvg_Seq) SHARED NEW VIA __LocalDriver
   If NetERR()
      MSGSTOP("Nao foi possivel abrir o arquivo: "+cArquivo)
      DbSelectArea(nOldArea)
      RETURN ""
   EndIf
ENDIF

(cAvg_Seq)->(DBGOTOP())
DO WHILE (cAvg_Seq)->(!EOF())
   IF (cAvg_Seq)->AVG_FILIAL == cAvgFilial .AND. ALLTRIM((cAvg_Seq)->AVG_CAMPO) == cCampo
      lAchou:=.T.
      EXIT
   ENDIF
   (cAvg_Seq)->(DBSKIP())
ENDDO

IF !lAchou

   cConteudo :=""
   nPosicao  :=(cAlias)->(FIELDPOS(cCampo))
   If nPosicao = 0
      MSGSTOP("Campo: "+cCampo+" nao existe no arquivo: "+cAlias)
      DbSelectArea(nOldArea)
      RETURN ""
   EndIf
   nPos      :=AT("_",cCampo)
   nPosFilial:=(cAlias)->(FIELDPOS(SUBSTR(cCampo,1,nPos)+"FILIAL"))
   If nPosFilial = 0
      MSGSTOP("Campo: "+SUBSTR(cCampo,1,nPos)+"FILIAL nao existe no arquivo: "+cAlias)
      DbSelectArea(nOldArea)
      RETURN ""
   EndIf
   (cAlias)->(DBSEEK(xFilial()))
   DO WHILE (cAlias)->(!EOF()) .AND. (cAlias)->(FIELDGET(nPosFilial)) == xFilial(cAlias)

      IF !EMPTY( (cConteudo:=(cAlias)->(FIELDGET(nPosicao))) )
         IF cConteudo > cSequencia
            cSequencia:=cConteudo
         ENDIF
      ENDIF

      (cAlias)->(DBSKIP())
   ENDDO
   (cAlias)->(DBGOTO(nRecAtual))

   IF EMPTY(cSequencia)
      cSequencia:=STRZERO(1,LEN( (cAlias)->(FIELDGET(nPosicao)) ))
   ELSE
      cSequencia:=Soma1( cSequencia )
   ENDIF

   (cAvg_Seq)->(RECLOCK(cAvg_Seq,.T.))
   (cAvg_Seq)->AVG_FILIAL:=cAvgFilial
   (cAvg_Seq)->AVG_CAMPO :=cCampo

ELSE

   cSequencia:=(cAvg_Seq)->AVG_SEQ
   (cAvg_Seq)->(RECLOCK(cAvg_Seq,.F.))

ENDIF

(cAvg_Seq)->AVG_SEQ:=Soma1(cSequencia)
(cAvg_Seq)->(MSUNLOCK())

DbSelectArea(nOldArea)

RETURN ALLTRIM(cSequencia)

*------------------------------------------------------------------------------------------------------*  
Function AvgMBrowseFil(cTabela,cTitulo,aFilSel,Tb_Campos,cCampo,aDBF,bMarca,aRetFields,lPesquisa)
*------------------------------------------------------------------------------------------------------*
#DEFINE MEIO_DIALOG    Int(((oMainWnd:nBottom-60)-(oMainWnd:nTop+125))/4)
#DEFINE FINAL_ENCHOICE MEIO_DIALOG-1
#DEFINE COLUNA_FINAL   (oDlg:nClientWidth-4)/2
#DEFINE FINAL_SELECT   (oDlg:nClientHeight-6)/2

LOCAL WorkFile, aMarcados:={}, oDlg, bAval, nI, aMontaCampos:={}                                
LOCAL aPesquisa:={}
PRIVATE cMarca , lInverte := .F.

aSize(TB_Campos,len(TB_Campos)+2)
aSize(aDBF,len(aDBF)+2)

aIns(aDBF,1)
aIns(aDBF,2)
aIns(TB_Campos,1)
aIns(TB_Campos,2)

TB_Campos[1]:={"WKMARCA","",""}
TB_Campos[2]:={ {||WorkFil->WKFILIAL+'-'+AvgFilName({WorkFil->WKFILIAL})[1]},"",AVSX3("W2_FILIAL",5) }

aDBF[1]:={"WKMARCA","C",2,0}      
aDBF[2]:={"WKFILIAL","C",AVSX3("W2_FILIAL",3),0}

WorkFile:=E_Create(aDBF,.T.)
DBUSEAREA(.T.,,WorkFile,"WorkFil", .F.)
cMarca := GetMark(,"WorkFil","WKMARCA")
ZAP

//JAP - 22/08/06 - Indice necessário para pesquisa na função AvgMPesqFil.
IF lPesquisa
   IndRegua("WorkFil",WorkFile+OrdBagExt(),"WKFILIAL+"+cCampo)// ‚ obrigat¢ria a cria‡Æo de ¡ndice p/  
   aAdd(aPesquisa,{"PESQUISA" ,{|| AvgMPesqFil(cTitulo,cTabela) },"Pesquisar"})
ELSE
   IndRegua("WorkFil",WorkFile+OrdBagExt(),"WKFILIAL")// ‚ obrigat¢ria a cria‡Æo de ¡ndice p/
EndIf                                       

Processa({|lEnd|AvgGrvWorkFil(aFilSel,aDBF,cTabela,cCampo)},"")

While .T.
   oMainWnd:ReadClientCoords()

   nOpca:=0

 	DEFINE MSDIALOG oDlg TITLE cTITULO FROM 10,0 TO 38,90 OF oMainWnd 

   dbSelectArea("WorkFil")
   dbGoTop()

   bAval:={||(WorkFil->WKMARCA:=IF(EMPTY(WorkFil->WKMARCA),cMarca,SPACE(02))),.T.}   // default 
   
   if bMarca <> NIL   // passado a partir do ip150 - rs 11/01/06
      bAval:=bMarca
   endif
   
   oMark:=MsSelect():New("WorkFil","WKMARCA",,TB_Campos,@lInverte,@cMarca,{15,1,(oDlg:nHeight-30)/2,(oDlg:nClientWidth-3)/2})
   oMark:bAval := bAval
   oMark:oBrowse:Refresh()
   
   ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nopca:=2,oDlg:End()},{||oDlg:End()},,aPesquisa)) CENTERED
   
   if nopca == 2 
      WorkFil->(DBGOTOP())
      WHILE ! WorkFil->(EOF()) 
       
       IF ! EMPTY(WorkFil->WKMARCA)      
          
          if aRetFields == NIL
             AADD(aMarcados,{WorkFil->WKFILIAL,WorkFil->(FIELDGET(FIELDPOS(cCampo)))}) 
             WorkFil->(DBSKIP()) ; LOOP
          endif
          
          aMontaCampos:=ACLONE(aRetFields)
          FOR nI:=1 to LEN(aRetFields)
              cCampo:=aRetFields[nI]
              aMontaCampos[nI]:=WorkFil->(FIELDGET(FIELDPOS(cCampo)))
          NEXT             
          AADD(aMarcados,{WorkFil->WKFILIAL,aMontaCampos})                                  
       ENDIF
       WorkFil->(DBSKIP())
      END
   endif
   Exit
Enddo
WorkFil->(E_EraseArq(WorkFile,WorkFile))
RETURN aMarcados

*---------------------------------------------------------*
Function AvgGrvWorkFil(aFilSel,aDBF,cTabela,cCampo) 
*---------------------------------------------------------*
LOCAL cNomeCampo:=RIGHT(cTabela,2)+"_FILIAL", cFil, nI,n, xCampo,xConteudo
LOCAL cCampoOri, cSvFilAnt:=cFilAnt
if ! EMPTY(cTabela)
   ProcRegua((cTabela)->(Lastrec()))
endif
For nI:=1 to LEN(aFilSel)
    cFil:=aFilSel[nI]
    cFilAnt:=cFil
    
    if empty(cTabela)    // a partir do ip150 - rs 11/01/06
       WorkFil->(DBAPPEND()) 
       WorkFil->WKFILIAL:=cFil      
       LOOP
    endif             
    
    (cTabela)->(dbseek(xFilial(cTabela)))
    WHILE ! (cTabela)->(EOF()) .AND. (cTabela)->(FIELDGET(FIELDPOS(cNomeCampo))) == cFil
    
       cCampoOri:= (cTabela)->(FIELDGET(FIELDPOS(cCampo)))
       IncProc(AVSX3("W2_FILIAL",5)+" "+cFil+" Item "+cCampoOri)
       WorkFil->(DBAPPEND()) 
       WorkFil->WKFILIAL:=cFil      
       FOR n:=1 TO LEN(aDBF)  
           IF aDBF[n,1] == "WKMARCA"  .OR. aDBF[n,1] == "WKFILIAL"
              LOOP
           ENDIF
           xcampo:=aDBF[n,1]
           xConteudo:=(cTabela)->(FIELDGET(FIELDPOS(xcampo)))                      
           WorkFil->(FIELDPUT(n,xConteudo))          
       NEXT
       (cTabela)->(DBSKIP())
    END
Next    
cFilAnt:=cSvFilAnt
RETURN .T.

//REVISÃO - ALCIR ALVES - 15-03-05 - PERMITIR FECHAR A JANELA DE MULTIFILIAL
//LRL 07/12/04-------------------------------------------------------------------------------------------------------
/*
Função    : AvgSelectFil
Autor     : Lucas Rolim Rosa Lopes
Data      : 06/12/2004
Descrição : Gera Array com as filiais selecionadas pelo usuario
*/
Function  AvgSelectFil(lPerg,cAliasC,cAliasE)
Local i 
Local lOk := .F.
Local nRec := SM0->(RecNo())
Default lPerg:= .T.

Private lPergRDM := lPerg //AAF 09/06/05 - Passa lPerg para Private, usado em RDMs.
Private aFiliais :={}, lPVez := .T.
Private aFil  := {}
Private cFiliais  :=""
Private cTodasFil :="" //AAF 09/06/05 - String com todas as filiais.
Private oDlg,oCmbFil,oBtnOK
PRIVATE aFilSelect:={}
Private lRet_AVG:=.F. //caso não seja clicado em Ok esta variavel será o retorno da função - Alcir Alves - 15-03-05 - adaptação para fechamento da janela retorna nulo quando fechado a janela
Private cFil := cFilDe := cFilAte :=  "  "

If Valtype(cAliasC) == "C"  
  If Posicione("SX2",1,cAliasC,"X2_MODO") == "C"
     AADD(aFilSelect,xFilial(cAliasC))
     Return aFilSelect
  EndIf
EndIf     
If Valtype(cAliasE) == "C"  
  If Posicione("SX2",1,cAliasE,"X2_MODO") == "E"
     AADD(aFilSelect,cFilAnt)
     Return aFilSelect
  EndIf
EndIf 
If VerSenha(115)           
   For i := 1 To Len(aEmpresas)
      If Subs(aEmpresas[i],1,2) == cEmpAnt
         AADD(aFiliais,Subs(aEmpresas[i],3,4))       
      EndIf     
   Next i    
   If ExistBlock("AVGERAL")                       
      ExecBlock("AVGERAL",.F.,.F.,"AVGSELECTFIL_AJUSTA_FILIAIS")
   EndIf
   If !lPerg
      aSort(aFilSelect)
      aFilSelect:=aFiliais
   Else 
      aSort(aFilSelect)
      aFilSelect:=aFiliais
      For i:=1 to len(aFilSelect)
         cFiliais += aFilSelect[i] + "\"
         cTodasFil+= aFilSelect[i] + "\" //AAF 09/06/05
      Next

      SM0->(DbGoTop())
      aAdd(aFil,"Todas")
      While SM0->(!EOF())
         If SM0->M0_CODIGO == cEmpAnt .AND. aScan(aFiliais,SM0->M0_CODFIL) > 0
            aAdd(aFil,SM0->M0_CODFIL +" - " + SM0->M0_FILIAL)
         EndIf 
         SM0->(DbSkip())
      EndDo
      
      //** AAF 09/06/05 - Ponto de Entrada antes da tela com os gets.
      If ExistBlock("AVGERAL")
         ExecBlock("AVGERAL",.F.,.F.,"AVGSELECTFIL_ANTES_GETS")
      EndIf
      //**
      
      SM0->(DbGoTo(nRec))          
         DEFINE MSDIALOG oDlg TITLE STR0132 FROM 10,10 TO 274,290 OF oMainWnd  PIXEL //"Seleção de Filiais"		
            @ 02, 006 To 056,135 of Odlg Pixel
            @ 08, 010 Say STR0133  of oDlg Pixel   //"Filiais"   
            @ 20, 010 Say STR0134  of oDlg Pixel  //"De :"
            @ 18, 031 MsGet cFilDe VALID ValidFil (2) Of oDlg Pixel Size 20,6
            @ 20, 065 Say STR0135  of oDlg Pixel //"Ate :"
            @ 18, 095 MsGet cFilAte VALID ValidFil (2) Of oDlg Pixel Size 20,6
            @ 35, 010 Say STR0136  of oDlg Pixel //"Filial :"
            @ 34, 030 ComboBox oCmbFil Var cFil Items aFil  Of oDlg Pixel Size 85,6   
            @ 34, 118 BUTTON "OK" SIZE 10,10 ACTION   ValidFil (1) Of oDlg Pixel 
            @ 62, 006 To 110,135 of Odlg Pixel
            @ 68, 048 Say STR0137 Of oDlg Pixel  //"Filiais Selecionadas" 
            @ 78, 012 Get cFiliais Of oDlg Pixel Size 116,6  When .F.
            @ 94, 012 BUTTON "Limpar" SIZE 116,10 ACTION Eval({|| cFiliais:="", aFilSelect:={} }) Of oDlg Pixel
            DEFINE SBUTTON oBtnOk  from 115,65 type 1 action (if(!Empty(aFilSelect),Eval({|| lOK := .T.,lRet_AVG:=.T., oDlg:End()}),MsgInfo(STR0138))) ENABLE OF oDlg pixel //"Informe as filiais que o sistema deve considerar"
            DEFINE SBUTTON oBtnCancel from 115,108 type 2 action(lRet_AVG:=.F.,oDlg:End()) ENABLE OF oDlg pixel //"Fechar"
         ACTIVATE MSDIALOG oDlg  CENTERED
         //Alcir Alves - 15-03-05 - adaptação para fechamento da janela - retorna "False" quando fechado a janela
         if lRet_AVG==.F.
            aFilSelect:={}
            aadd(aFilSelect,"WND_CLOSE")
         endif
         //
   EndIf
Else
   AADD(aFilSelect,cFilAnt)
EndIf
Return aFilSelect

/*
Função    : ValidFil
Autor     : Lucas Rolim Rosa Lopes
Data      : 06/12/2004
Descrição : Usado pela função AvgSetFIlter
*/

Function ValidFil (nTipo)
Local i
cFiliais:=""
If nTipo == 1
   If lPVez
      aFilSelect:={}
      lPVez := .F.
   EndIf

   If Alltrim(cFil) = "Todas"
      aFilSelect:= {}
      For i:=1 to Len(aFiliais)
          If Val(aFiliais[i]) > 0
             AAdd(aFilSelect,Left(aFiliais[i],2))
          EndIf                 
      Next           
   Else
      If aScan(aFilSelect,Left(cFil,2)) == 0  
         AAdd(aFilSelect,Left(cFil,2)) 
      EndIf                            
   EndIf

Else
  If  !Empty(cFilDe) .And.  !Empty(cFilAte)
        For i:= Val(cFilDe) to Val(cFilAte)
           If aScan(aFiliais,StrZero(i,2)) > 0 .And.  aScan(aFilSelect,StrZero(i,2)) == 0  
             AAdd(aFilSelect,StrZero(i,2)) 
           EndIf                 
        Next
  EndIf   
EndIF             

If ExistBlock("AVGERAL")                       
   ExecBlock("AVGERAL",.F.,.F.,"ValidFil_AJUSTA_FILIAIS")
EndIf

aSort(aFilSelect)
For i:=1 to len(aFilSelect)
  cFiliais+= aFilSelect[i] + "\"
Next

Return .t.
//-------------------------------------------------------------------------------------------------------LRL 07/12/04

/*
Função    : AvgFilName(aFiliais)
Autor     : Alessandro Alves Ferreira
Data      : 18/12/2004 15:30
Descrição : Retorna o Nome das filiais recebidas no parametro aFiliais.
*/
Function AvgFilName(aFiliais,lCod)
Local nOldPos := SM0->( RecNo() )
Local aRet    := Array(Len(aFiliais))
Default lCod  := .F.
aFill(aRet,"")

//Percorre o SM0 pelas filiais do array aFiliais da Empresa atualmente logada.
SM0->( dbGoTop() )
Do While !SM0->( EoF() )
   If SM0->M0_CODIGO == cEmpAnt
      nPos:= aScan(aFiliais,SM0->M0_CODFIL)
      If nPos > 0
         aRet[nPos] := IF(lCod,SM0->M0_CODFIL + " - " ,"") + SM0->M0_FILIAL
      Endif
   Endif
   SM0->( dbSkip() )
EndDo

SM0->( dbGoTo(nOldPos) )
Return aRet

/*
Função    : AvgExistCpo()
Autor     : Alessandro Alves Ferreira
Data      : 06/01/2005 12:00
Descrição : Validação de uma chave em uma tabela, verificando em todas as filiais do parametro aFiliais.
*/
Function AvgExistCpo(cAlias,cChave,nOrdem,aFiliais)
Local nFil, lRet := .F.

If ValType(cAlias) <> "C" .OR. ValType(cChave) <> "C"
   MsgStop(STR0139)//"Erro no Uso da Função AvgExistCpo."
   RETURN
Endif

//Define ordem padrão e as filiais visiveis
Default nOrdem   := 1
Default aFiliais := AvgSelectFil(.F.,cAlias)

nOldInd := (cAlias)->( IndexOrd() )
nOldReg := (cAlias)->( RecNo() )

(cAlias)->( dbSetOrder(nOrdem) )

//Pesquisa em todas as filiais
For nFil := 1 To Len(aFiliais)
   lRet  := (cAlias)->( dbSeek(aFiliais[nFil]+cChave) )
   If lRet
      Exit
   Endif   
Next

//Retorna o Indice e o Registro
(cAlias)->( dbSetOrder(nOldInd) )
(cAlias)->( dbGoTo(nOldReg) )

If !lRet
   Help("",1,"REGNOIS")
Endif

Return lRet
/*
Função    : AvgExistChave()
Autor     : Lucas Rolim Rosa Lopes
Revisão   : Alessandro Alves Ferreira - 25/02/05 - Validação deve ser feita em todas as filiais do sistema e não apenas,
                                                   nas filiais que o usuário possui acesso.
Data      : 26/01/2005 10:00
Descrição : Validação de uma chave em uma tabela, verificando em todas as filiais do sistema.
          : Retorno .F. caso ja exista o campo
*/
Function AvgExistChav(cAlias,cChave,nOrdem)
Local nFil, lRet := .T., aFiliais:= {}
Local cFilGrv := ""

If ValType(cAlias) <> "C" .OR. ValType(cChave) <> "C"
   MsgStop("Erro no Uso da Função AvgExistChave.")
   RETURN
Endif

//Define ordem padrão
Default nOrdem   := 1

//** AAF 25/02/05 - Carrega todas as filiais
nRec:= SM0->( RecNo() )
SM0->( dbGoTop() )
Do While !SM0->( EoF() )
  If SM0->M0_CODIGO == cEmpAnt
     aAdd(aFiliais,SM0->M0_CODFIL)
  EndIf
  SM0->(DbSkip())
EndDo
SM0->( dbGoTo(nRec) )
//**

nOldInd := (cAlias)->( IndexOrd() )
nOldReg := (cAlias)->( RecNo() )

(cAlias)->( dbSetOrder(nOrdem) )

//Pesquisa em todas as filiais
For nFil := 1 To Len(aFiliais)
   lRet  := !(cAlias)->( dbSeek(aFiliais[nFil]+cChave) )
   If !lRet
      cFilGrv := AvgFilName({aFiliais[nFil]},.T.)[1]
      Exit
   Endif
Next

//Retorna o Indice e o Registro
(cAlias)->( dbSetOrder(nOldInd) )
(cAlias)->( dbGoTo(nOldReg) )

If !lRet
   MsgStop(STR0140+cFilGrv)//"Já existe registro com essa informação gravado na filial "
Endif

Return lRet


/*
Funcao          : PosDlg(oDlg)
Parametros      : oDlg := Objeto da Dialog
Retorno         : Array com Coordenadas para Posicionamento de Objetos
Objetivos       : Posicionar Objeto em Toda a Dialog
Autor           : Cristiano A. Ferreira
Data/Hora       :
Revisao         :
Obs.            :
*/
Function PosDlg(oDlg)
Return {15,1,(oDlg:nClientHeight-6)/2,(oDlg:nClientWidth-4)/2}

/*
Funcao          : PosDlgUp(oDlg)
Parametros      : oDlg := Objeto da Dialog
Retorno         : Array com Coordenadas para Posicionamento de Objetos
Objetivos       : Posicionar Objeto na Parte de Cima da Dialog
Autor           : Cristiano A. Ferreira
Data/Hora       :
Revisao         :
Obs.            :
*/
Function PosDlgUp(oDlg)
Return {15,1,(oDlg:nClientHeight-6)/4-1,(oDlg:nClientWidth-4)/2}

/*
Funcao          : PosDlgUp(oDlg)
Parametros      : oDlg := Objeto da Dialog
Retorno         : Array com Coordenadas para Posicionamento de Objetos
Objetivos       : Posicionar Objeto na Parte de Cima da Dialog
Autor           : Cristiano A. Ferreira
Data/Hora       :
Revisao         :
Obs.            :
*/
Function PosDlgDown(oDlg)
Return {(oDlg:nClientHeight-6)/4+1,1,(oDlg:nClientHeight-6)/2,(oDlg:nClientWidth-4)/2}

/*
Funcao          : AVG_CORD(nTam)
Parametros      : nTam := Tamanho do Objeto
Retorno         : Tamanho calculado conforme a resolução de tela ou tema utilizado
Objetivos       : Corrigir problemas com o reflesh da MsGetDB e com a resolução da tela e com o tema FLAT
Autor           : Alexandre Soares Reis
Data/Hora       : 14/12/2005
Revisao         : 
Obs.            : 
*/
*--------------------------------------------------------------*
Function AVG_CORD(nTam)
*--------------------------------------------------------------*
Local nHRes	:= oMainWnd:nClientWidth	//Resolucao horizontal do monitor      
Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)

/*
Funcao          : AVG_TELA()
Parametros      : -
Retorno         : Array com as posições calculada para o objeto
Objetivos       : Corrigir problemas com o reflesh da MsGetDB e com a resolução da tela e com o tema FLAT
Autor           : Alexandre Soares Reis
Data/Hora       : 14/12/2005
Revisao         : 
Obs.            : 
*/
*--------------------------------------------------------------*
Function AVG_TELA()
*--------------------------------------------------------------*
Private aSize := MsAdvSize()
Private aObjects := {}
AADD(aObjects, {100, 100, .T., .T.})
Private aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
Private aPosObj := MsObjSize(aInfo, aObjects, .T.)
Return aPosObj  

/*
Funcao          : AvgMPesqFil()
Parametros      : cTitulo,cTabela
Retorno         : -
Objetivos       : Pesquisa de acordo com a tabela e parâmetro(lPesquisa = .T.) definidos na função AvgMBrowseFil. 
Autor           : José Augusto Pereira Alves
Data/Hora       : 22/08/2006 - 14:00
Revisao         : 
Obs.            : 
*/                                                
*--------------------------------------------------*
Function AvgMPesqFil(cTitulo,cTabela)  
*--------------------------------------------------*

   DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 To 18,45 OF oMainWnd    
   
        @ nLinSay,nColSay SAY cTitulo SIZE 50,08

        @ nLinGet,nColGet MSGET TCOD F3 cTabela PICTURE "@!" SIZE 60,10 

   ACTIVATE MSDIALOG oDlg ON INIT ;
              EnchoiceBar(oDlg,{||If(!Empty(TCOD),;
                                (nOpca:=1,oDlg:End()),)},;
                               {||nOpca:=0,oDlg:End()}) CENTERED
                                       
   If nOpca == 1                          
      DBSELECTAREA("WorkFil")
      WorkFil->(DBSETORDER())
      IF !WorkFil->(DBSEEK(xFilial()+TCOD))
         MsgInfo(cTitulo+STR0111,STR0122)
         WorkFil->(DbGoTop())
      EndIf
   EndIf                                   
                                  
RETURN .T.


//-----------------------------------------------------------------------------------------------------------------*
//                                   FIM DO PROGRAMA AVGERAL.PRW
//-----------------------------------------------------------------------------------------------------------------*

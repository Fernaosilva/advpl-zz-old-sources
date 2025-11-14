#include "rwmake.ch"
#include "kexa270.CH"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA271  |Autor  TI1469 - Paulo Felix | Data    16/08/00   |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina complementar a KEXA271  - Configuracao de boletos   |
+----------+------------------------------------------------------------|
|Funcao    | Atualizar os arquivos especificos PC1 e PC2 com a configu- |
|          | racao de boleto bancario fornecida pelo usuario.           |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 22/09/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : ADAPTACOES PARA 5.08 E MELHORIAS DE DESEMPENHO           |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  :                                                          |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA271(cOper)

PRIVATE aHeader, aCols, aImpCampos
PRIVATE cCodModel, cNomeModel
PRIVATE nOp

//
// aImpCampos e uma variavel que define os inicializador do aCols.
//                            
aImpCampos :={{"01", STR007, "xDtVenc" , "E1_VENCTO" }, ; 	// DT VENCIMENTO
              {"02", STR008, "xDtEmis" , "E1_EMISSAO"}, ; 	// DT EMISSAO
              {"03", STR009, "xNBoleto", "E1_NUM"    }, ; 	// NUMERO DO BOLETO
              {"04", STR010, "xTotBol" , "E1_VALOR"  }, ; 	// TOTAL DO BOLETO
              {"05", STR011, "xNomeCli", "A1_NOME"   }, ; 	// NOME DO CLIENTE
              {"06", STR012, "xEnder"  , "A1_END"    }, ; 	// ENDERECO
              {"07", STR013, "xBairro" , "A1_BAIRRO" }, ; 	// BAIRRO
              {"08", STR014, "xCidade" , "A1_CIDADE" }, ; 	// MUNICIPIO
              {"09", STR015, "xUF"     , "A1_EST"    }, ; 	// UF
              {"10", STR025, "xCEP"    , "A1_CEP"    }, ; 	// CEP
              {"11", STR024, "xCGC"    , "A1_CGC"    }, ; 	// CGC DO CLIENTE
              {"12", STR026, "xLPagam" , "PC2_MENSAG"}, ; 	// LOCAL DE PAGAMENTO
              {"13", STR016, "xMens1"  , "PC2_MENSAG"}, ; 	// MENSAGEM 1
              {"14", STR017, "xMens2"  , "PC2_MENSAG"}, ; 	// MENSAGEM 2
              {"15", STR018, "xMens3"  , "PC2_MENSAG"}, ; 	// MENSAGEM 3
              {"16", STR019, "xMens4"  , "PC2_MENSAG"}, ; 	// MENSAGEM 4
              {"17", STR020, "xMens5"  , "PC2_MENSAG"}, ;  	// MENSAGEM 5
              {"18", STR030, "xAceite" , "PC2_MENSAG" }, ; 	// Aceite
              {"19", STR031, "xCartei" , "PC2_MENSAG"}, ; 	// Carteira
              {"20", STR032, "xCedent" , "PC2_MENSAG"},;  	// Cedente
              {"21", STR027, "xTipo"   , "E1_TIPO"   }, ; 	// Especie Doc
              {"22", STR028, "xEspeci" , GETMV("MV_SIMB1")}, ; 	 // Especie
              {"23", STR029, "xDataba" , DTOC(dDataBase)},;     // Data Processamento
              {"24", STR033, "xToLin"  , "PC2_MENSAG"}}      		// Ultima posicao do formuladiro
             
//
// Inicializa variavel de controle de operacao
//
nOp := 2
               
IF     cOper == "I"
   Kx271Inc()
ELSEIF cOper == "A"
   Kx271Alt()
ELSEIF cOper == "V"
   Kx271Vis()
ELSEIF cOper == "X"
   Kx271Exc()
ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX271VIS |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Visualizacao de registros de configuracao de boletos       |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271VIS()

KX271TELA("V",PC1->PC1_CODIGO)

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX271ALT |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Alteracao de registros de configuracao                     |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271ALT()

LOCAL nLin
LOCAL cItem

IF KX271TELA("A", PC1->PC1_CODIGO) == 1
   dbSelectArea("PC1")
   dbSetOrder(1)
   dbSeek(xFilial("PC1")+cCodModel)
   
   RecLock("PC1",.F.)
   PC1->PC1_FILIAL := xFilial("PC1")
   PC1->PC1_CODIGO := cCodModel
   PC1->PC1_NOME   := cNomeModel
   MsUnlock()
   
   // 
   // Faz a gravacao do conteudo do aCols no arquivo PC2
   //
   FOR nLin := 1 TO LEN(aCols)
      cItem := aCols[nLin][1]              
      //
      // Localiza o item e atualiza o registro
      //
      dbSelectArea("PC2")
      dbSetOrder(1)
      dbGoTop()
      dbSeek(xFilial("PC2")+cCodModel+cItem)
   
      RecLock("PC2",.F.)
      PC2->PC2_FILIAL := xFilial("PC2")
      PC2->PC2_COD    := cCodModel
      PC2->PC2_ITEM   := aCols[nLin][1]
      PC2->PC2_NOME   := aCols[nLin][2]
      PC2->PC2_LINHA  := STRZERO(VAL(aCols[nLin][3]),3)
      PC2->PC2_COLUNA := STRZERO(VAL(aCols[nLin][4]),3)
      PC2->PC2_TAM    := STRZERO(VAL(aCols[nLin][5]),3)
      PC2->PC2_MENSAG := aCols[nLin][6]
      PC2->PC2_VAR    := aImpCampos[nLin][3]
      PC2->PC2_CAMPO  := aImpCampos[nLin][4]

      MsUnlock()
   NEXT
ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX271EXC |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Eliminacao de registros de configuracao                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271EXC()

LOCAL nLin
LOCAL cItem

IF KX271TELA("X", PC1->PC1_CODIGO) == 1
   dbSelectArea("PC1")
   dbSetOrder(1)
   dbSeek(xFilial("PC1")+cCodModel)
   
   RecLock("PC1",.F.)
   dbDelete()
   MsUnlock()
   
   // 
   // Faz a gravacao do conteudo do aCols no arquivo PC2
   //
   FOR nLin := 1 TO LEN(aCols)
      cItem := aCols[nLin][1]              
      //
      // Localiza o item e atualiza o registro
      //
      dbSelectArea("PC2")
      dbSetOrder(1)
      dbGoTop()
      dbSeek(xFilial("PC2")+cCodModel+cItem)
   
      RecLock("PC2",.F.)
      dbDelete()
      MsUnlock()
   NEXT
ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX271INC |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Inclusao de registros de configuracao                      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271INC()

LOCAL nLin

IF KX271TELA("I") == 1
   dbSelectArea("PC1")
   RecLock("PC1",.T.)
   PC1->PC1_FILIAL := xFilial("PC1")
   PC1->PC1_CODIGO := cCodModel
   PC1->PC1_NOME   := cNomeModel
   MsUnlock()
   
   dbSelectArea("PC2")
   // 
   // Faz a gravacao do conteudo do aCols no arquivo PC2
   //
   FOR nLin := 1 TO LEN(aCols)
      RecLock("PC2",.T.)
      PC2->PC2_FILIAL := xFilial("PC2")
      PC2->PC2_COD    := cCodModel
      PC2->PC2_ITEM   := aCols[nLin][1]
      PC2->PC2_NOME   := aCols[nLin][2]
      PC2->PC2_LINHA  := STRZERO(VAL(aCols[nLin][3]),3)
      PC2->PC2_COLUNA := STRZERO(VAL(aCols[nLin][4]),3)
      PC2->PC2_TAM    := STRZERO(VAL(aCols[nLin][5]),3)
      PC2->PC2_MENSAG := aCols[nLin][6]
      PC2->PC2_VAR    := aImpCampos[nLin][3]
      PC2->PC2_CAMPO  := aImpCampos[nLin][4]
      MsUnlock()
   NEXT
ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX271TELA|Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Exibicao da tela de mensagens                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271TELA(cOp, cModelo)

LOCAL lWhenCod, lWhenNome
LOCAL cValidCod, cValidNome
LOCAL nFor, nOp, nMaxLin

//
// Verifica a operacao para definir validacao para GETs e Multiline
//
IF cOp == "I"
   lWhenCod  := .T.
   lWhenNome := .T.
ELSEIF cOp == "A"
   lWhenCod  := .F.
   lWhenNome := .T.
ELSE
   lWhenCod  := .F.
   lWhenNome := .F.
ENDIF

//
// A partir do parametro cModelo passado pela funcao que chama a tela,
// monta o aHeader e o aCols
//
aHeader := { }
aCols   := { }

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("PC2")

WHILE !EOF() .AND. X3_ARQUIVO == "PC2"
   IF ALLTRIM(X3_CAMPO) == "PC2_ITEM"  .OR. ALLTRIM(X3_CAMPO) == "PC2_NOME" .OR.;
      ALLTRIM(X3_CAMPO) == "PC2_LINHA" .OR. ALLTRIM(X3_CAMPO) == "PC2_COLUNA" .OR.;
      ALLTRIM(X3_CAMPO) == "PC2_TAM"   .OR. ALLTRIM(X3_CAMPO) == "PC2_MENSAG"
      // Verifica a versao para adicionar corretamente ao aHeader
      //
     AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
   ENDIF
   dbSkip()
END

//
// Carrega o aCols com os dados em disco ou inicializa para inclusao
//
IF cOp == "I"
   FOR nFor := 1 TO Len(aImpCampos)
      AADD(aCols,{aImpCampos[nFor][1], aImpCampos[nFor][2], "000", "000", "000", CriaVar("PC2_MENSAG")})
   NEXT
ELSE
   dbSelectArea("PC2")
   dbSetOrder(1)  
   dbGoTop()
   
   dbSeek(xFilial("PC2")+cModelo)
   WHILE PC2_FILIAL == xFilial("PC2") .AND. PC2_COD == cModelo
      AADD(aCols,{PC2_ITEM, PC2_NOME, PC2_LINHA, PC2_COLUNA, PC2_TAM, PC2_MENSAG})
      dbSkip()
   END
ENDIF

//
// Inicializa variaveis de modelo
//
IF cOp == "I"
   cCodModel  := CriaVar("PC1_CODIGO")
   cNomeModel := CriaVar("PC1_NOME")
ELSE
   dbSelectArea("PC1")
   dbGoTop()
   dbSeek(xFilial("PC1")+cModelo)
   cCodModel   := PC1->PC1_CODIGO
   cNomeModel  := PC1->PC1_NOME
ENDIF                         

//
// Define o tamanho maximo do aCols
//
nMaxLin := LEN(aImpCampos)

//
// Desenha a tela
//
@ 070,008 TO 295+150,505 DIALOG oDlg TITLE STR021 // CONFIGURACAO DE BOLETOS
@ 002,004 TO 031+100,240 TITLE STR022 // MODELO DO BOLETO

@ 015,009 GET cCodModel  VALID Kx271Exist(cCodModel) PICTURE "9999" WHEN lWhenCod  SIZE 025,010
@ 015,040 GET cNomeModel VALID !EMPTY(cNomeModel)    PICTURE "@!"  WHEN lWhenNome SIZE 195,010

IF cOp == "I" .OR. cOp == "A"
   @ 030,004 TO 090+70,240 MULTILINE MODIFY VALID KX271VLIN() OBJECT oMultiline
ELSE
   @ 030,004 TO 090+70,240 MULTILINE OBJECT oMultiline
ENDIF
 
@ 095+70,175 BMPBUTTON TYPE 1 ACTION (oDlg:End(), nOp := 1)
@ 095+70,210 BMPBUTTON TYPE 2 ACTION (oDlg:End(), nOp := 2)
oMultiline:nmax:= nMaxlin

ACTIVATE DIALOG oDlg CENTERED

RETURN(nOp)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX271EXIST|Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Validacao do codigo de modelo                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271EXIST(cCodigo)

LOCAL aSvArea
LOCAL lRet

aSvArea := GetArea()

IF EMPTY(cCodigo)
   lRet := .F.
ELSE
   dbSelectArea("PC1")
   IF dbSeek(xFilial("PC1")+cCodigo)
      lRet := .F.
   ELSE
      lRet := .T.
   ENDIF
ENDIF

RETURN(lRet)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX271VLIN |Autor  TI1469 - Paulo Felix | Data   17/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Validacao para mudanca de linha no aCols                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX271VLIN()

LOCAL lRet

IF n < 12  .OR. n > 20 .or. n = 24
   IF !EMPTY(aCols[n][6])
      aCols[n][6] := ""
   ENDIF
ENDIF

IF VAL(aCols[n][3]) < 0 .OR. VAL(aCols[n][4]) < 0
   MsgBox(STR023,,"ALERT")
   lRet := .F.
ELSE
   lRet := .T.
ENDIF

RETURN(lRet)
#include "rwmake.ch"
#include "kexr060.ch"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR060  |Autor  TI1469 - Paulo Felix | Data    31/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Log de Manutencao em Arquivos                              |
+----------+------------------------------------------------------------|
|Funcao    | Emitir um relatorio que relacione as operacoes de inclusao |
|          | e alteracao efetuadas nos arquivos do microsiga.           |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 07/10/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : INCLUSAO DA CHAVE DO RELATORIO                           |
|                                                                       |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 20/09/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : ADAPTACAO DO RELATORIO PARA EXECUCAO NO SIGA 5.08        |
|                                                                       |
|Autor       : TI1601 - MARCIO DOMINGOS       Data Solicit: 16/10/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : CORRECAO PARA IMPRIMIR SOMENTE AS ALTERACOES             |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR060()

//+--------------------------------------------------------------+
//| Parametros do programa                                       |
//| "Do Arquivo         ?"			"MV_PAR01"                      |
//| "Ate o Arquivo      ?"			"MV_PAR02"                      |
//| "Da Data            ?"			"MV_PAR03"                      |
//| "Ate a Data         ?"			"MV_PAR04"                      |
//+--------------------------------------------------------------+
LOCAL   nFor     := 0
PRIVATE ctitulo  := STR001
PRIVATE cDesc1   := STR002
PRIVATE cDesc2   := STR003
PRIVATE cDesc3   := ""    
PRIVATE aReturn  := {STR004, 1,STR005, 2, 2, 1, "",}
PRIVATE nomeprog := "KEXR060"
PRIVATE cPerg    := "KEX060"
PRIVATE nLastKey := 0
PRIVATE lContinua:= .T.
PRIVATE m_pag    := 1
PRIVATE cwnrel   := "KEXR060"
PRIVATE li       := 70
PRIVATE limite   := 180
PRIVATE cTam     := "G"
PRIVATE cString  := "SX2"

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+
Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.," ", ,cTam, , )

If nLastKey == 27
   Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
   Return(Nil)
Endif

RptStatus({|| RodaRel()})

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | RODAREL  |Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Log de manutencao em arquivos                              |
+----------+------------------------------------------------------------|
|Funcao    | Selecionar o relatorio e direcionar a impressao            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION RodaRel()
LOCAL   aArqs, aTrabStru
LOCAL   nFor, nLin, nRecno
LOCAL   cTrbAlias, cTrbInc,cTrbAlt, cTrbLog, cTrbUsr, cNomArq, cNomInd, cIndChave
LOCAL   cGrupoAtu, cNomeGrupo, cChaveData
LOCAL   dTrbData
LOCAL   lChGrupo
PRIVATE cCabec1, cCabec2, cIndice


// 
// aArqs é um array multidimensional que armazena as informacoes dos arquivos que
// serao processados no relatorio. Os elementos do array sao:
//
// aArqs[linha][1] - alias do arquivo
// aArqs[linha][2] - campo de controle de inclusao
// aArqs[linha][3] - campo de controle de alteracao
// aArqs[linha][4] - nome do arquivo
// aArqs[linha][5] - chave para exibicao
// aArqs[linha][6] - descricao do indice
//
//
aArqs     := {{"SB9","B9_USERLGI","B9_USERLGA","","",""},;
              {"SC5","C5_USERLGI","C5_USERLGA","","",""},;
              {"SC6","C6_USERLGI","C6_USERLGA","","",""},;
              {"SC7","C7_USERLGI","C7_USERLGA","","",""},;
              {"SD1","D1_USERLGI","D1_USERLGA","","",""},;
              {"SD2","D2_USERLGI","D2_USERLGA","","",""},;
              {"SD3","D3_USERLGI","D3_USERLGA","","",""},;
              {"SE1","E1_USERLGI","E1_USERLGA","","",""},;
              {"SE2","E2_USERLGI","E2_USERLGA","","",""},;
              {"SE5","E5_USERLGI","E5_USERLGA","","",""},;
              {"SF1","F1_USERLGI","F1_USERLGA","","",""},;
              {"SF2","F2_USERLGI","F2_USERLGA","","",""},;
              {"SL1","L1_USERLGI","L1_USERLGA","","",""},;
              {"SL2","L2_USERLGI","L2_USERLGA","","",""},;
              {"SL4","L4_USERLGI","L4_USERLGA","","",""},;
              {"PA1","PA1_USERGI","PA1_USERGA","","",""},;
              {"PA2","PA2_USERGI","PA2_USERGA","","",""},;
              {"PA3","PA3_USERGI","PA3_USERGA","","",""},;
              {"PA4","PA4_USERGI","PA4_USERGA","","",""},;
              {"PA5","PA5_USERGI","PA5_USERGA","","",""},;
              {"PA6","PA6_USERGI","PA6_USERGA","","",""},;
              {"SLK","LK_USERLGI","LK_USERLGA","","",""},;
              {"PA8","PA8_USERGI","PA8_USERGA","","",""},;
              {"PA9","PA9_USERGI","PA9_USERGA","","",""},;
              {"PB1","PB1_USERGI","PB1_USERGA","","",""},;
              {"PB2","PB2_USERGI","PB2_USERGA","","",""},;
              {"PB3","PB3_USERGI","PB3_USERGA","","",""},;
              {"PB4","PB4_USERGI","PB4_USERGA","","",""},;
              {"PB5","PB5_USERGI","PB5_USERGA","","",""},;
              {"PB6","PB6_USERGI","PB6_USERGA","","",""},;
              {"PB7","PB7_USERGI","PB7_USERGA","","",""},;
              {"PB8","PB8_USERGI","PB8_USERGA","","",""},;
              {"PB9","PB9_USERGI","PB9_USERGA","","",""},;
              {"PC1","PC1_USERGI","PC1_USERGA","","",""},;
              {"PC2","PC2_USERGI","PC2_USERGA","","",""},;
              {"PC3","PC3_USERGI","PC3_USERGA","","",""},;
              {"PC4","PC4_USERGI","PC4_USERGA","","",""},;
              {"PC5","PC5_USERGI","PC5_USERGA","","",""},;
              {"PC6","PC6_USERGI","PC6_USERGA","","",""},;
              {"PC7","PC7_USERGI","PC7_USERGA","","",""},;
              {"PC8","PC8_USERGI","PC8_USERGA","","",""},;
              {"PC9","PC9_USERGI","PC9_USERGA","","",""},;
              {"PD1","PD1_USERGI","PD1_USERGA","","",""},;
              {"PD2","PD2_USERGI","PD2_USERGA","","",""}}

// Preenche o array com o nome do arquivo, chave de indice e descricao da chave
//
FOR nFor := 1 TO LEN(aArqs)
	aArqs[nFor][4] := BuscaNome(aArqs[nFor][1])
	aArqs[nFor][5] := MontaChave(aArqs[nFor][1])
	aArqs[nFor][6] := NomeChave(aArqs[nFor][1])
NEXT
//
// Monta estrutura do arquivo temporario para transacao
//
aTrabStru := {{"ALIAS"   ,"C",03,0},;
              {"USUARIO" ,"C",13,0},;
              {"OPERACAO","C",01,0},;
              {"REGISTRO","N",10,0},;
              {"DATAO"   ,"D",08,0},;
              {"CHAVE"   ,"C",170,0}}
              
//
// Cria arquivo temporario e inicializa indice
//
cNomArq   := CriaTrab(aTrabStru)
cNomInd   := CriaTrab(NIL, .F.)
dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)

//
// Inicia processamento dos arquivos
//
FOR nFor := 1 TO LEN(aArqs)
   cTrbAlias := aArqs[nFor][1]
   cTrbInc   := aArqs[nFor][2]
   cTrbAlt   := aArqs[nFor][3]

   // Verifica se o arquivo esta na faixa selecionada pelo usuario
   //
   IF cTrbAlias < mv_par01 .OR. cTrbAlias > mv_par02
      LOOP
   ENDIF

   //
   // Posiciona o arquivo a ser verificado
   //
   dbSelectArea(cTrbAlias)
   dbSetOrder(1)
   dbGoTop()
   
   WHILE !EOF()
   
   /* //		Marcio
      //
      // Verifica se ha controle de log no registro (inclusao)
      //

      IF !EMPTY(&(cTrbInc))
         //
         // Recupera informacoes do registro de log (inclusao)
         //
         cTrbLog       := Embaralha(&(cTrbInc),1)
         cTrbUsr       := Subs(cTrbLog,1,15)
         dTrbData      := CTOD("01/01/96") + Load2in4(Substr(cTrbLog,16))
         nRecno        := RECNO()
         cChaveData    := &(aArqs[nFor][5])

         IF dTrbData >= mv_par03 .AND. dTrbData <= mv_par04
            dbSelectArea("TRB")
            RecLock("TRB",.T.)

            TRB->ALIAS    := cTrbAlias
            TRB->USUARIO  := cTrbUsr
            TRB->OPERACAO := "1"
            TRB->REGISTRO := nRecno
            TRB->DATAO    := dTrbData
            TRB->CHAVE    := cChaveData
         
            MsUnlock("TRB") 
            dbSelectArea(cTrbAlias)
         ENDIF
      ENDIF
      
   */// 		Marcio 		
   
   
      //
      // Verifica se ha controle de log no registro (alteracao)
      //
      IF !EMPTY(&(cTrbAlt))
         //
         // Recupera informacoes do registro de log (inclusao)
         //
         cTrbLog       := Embaralha(&(cTrbInc),1)
         cTrbUsr       := Subs(cTrbLog,1,15)
         dTrbData      := CTOD("01/01/96") + Load2in4(Substr(cTrbLog,16))
         nRecno        := RECNO()
         cChaveData    := &(aArqs[nFor][5])

         IF dTrbData >= mv_par03 .AND. dTrbData <= mv_par04
            dbSelectArea("TRB")
            RecLock("TRB",.T.)

            TRB->ALIAS    := cTrbAlias
            TRB->USUARIO  := cTrbUsr
            TRB->OPERACAO := "2"
            TRB->REGISTRO := nRecno
            TRB->DATAO    := dTrbData
            TRB->CHAVE    := cChaveData
         
            MsUnlock("TRB") 
            dbSelectArea(cTrbAlias)
         ENDIF
      ENDIF

      dbSelectArea(cTrbAlias)
      dbSkip()
   END
NEXT

//
// Processa o indice temporario
//
cIndChave := "ALIAS+USUARIO+DTOS(DATAO)+OPERACAO"
IndRegua("TRB", cNomInd, cIndChave,,,STR007)  // Organizando arquivo temporario
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)
dbGoTop()

//
// Inicio de impressao do relatorio
//            
dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

IF RECCOUNT() == 0
   MSGBOX(STR009,STR010,"ALERT")
	dbSelectArea("TRB")
	dbCloseArea()
	If File(cNomArq)
		FErase(cNomArq+".dbf")
		FErase(cNomInd+OrdBagExt())   
	EndIf
	Return
ENDIF

SetRegua(RECCOUNT())
   
//
// Inicializa as variaveis de impressao
//
cGrupoAtu  := TRB->ALIAS
lChGrupo   := .T.
cCabec1    := STR006
cCabec2    := ""
   
WHILE !EOF()
   IncRegua()
   nLastKey := Inkey()

   IF lEnd
		// CANCELADO PELO OPERADOR
		@ PROW()+1, 001 PSAY STR008 // "Operacao Cancelada pelo Operador"
		EXIT
	ENDIF 
		
	nTipo:= IF(aReturn[4]==1,15,18)
			  
   IF lChGrupo
	   IF li >= 50 
	   	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTam,nTipo)
	   	li := PROW() + 1		//8
	   ELSE
	   	li++
	   ENDIF
		cNomeGrupo := TRB->ALIAS
		nLin       := ASCAN(aArqs,{|x| x[1] == TRB->ALIAS})
		cNomeGrupo += " - " + aArqs[nLin][4]
   
		@ li,000 PSAY STR015 + cNomeGrupo
		@ li,054 PSAY aArqs[nLin][6]
		li++
		lChGrupo   := .F.
	ELSE
	   IF li >= 55 
	   	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTam,nTipo)
	   	li := PROW() + 1		//8
			@ li,000 PSAY STR015 + cNomeGrupo
			@ li,054 PSAY aArqs[nLin][6]
			li++
	   ENDIF
   ENDIF

	//              Alias  Usuario        Data      Operacao   Registro   Dados do Registro
	//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678012
	//                       1         2         3         4         5         6         7         8         9        10        11        12       13
	//               123   12345678901    00/00/00  123456789  11111111   12345678901234567890123456789012345678901234567890123456789012345678901234567890

   @ li,001 PSAY TRB->ALIAS
   @ li,007 PSAY TRB->USUARIO
   @ li,022 PSAY TRANSFORM(TRB->DATAO,"99/99/99")
   @ li,032 PSAY IIF(TRB->OPERACAO=="1",STR013,STR014)
   @ li,043 PSAY TRANSFORM(TRB->REGISTRO,"@E 99999999")
   @ li,054 PSAY ALLTRIM(TRB->CHAVE)
                                             
   dbSkip()
   
   li++

   IF TRB->ALIAS # cGrupoAtu
      lChGrupo  := .T.
      cGrupoAtu := TRB->ALIAS
   ENDIF   
END

Roda(0,"",cTam)
Set Filter To

If  aReturn[5] == 1
    Set Printer To
    Commit
    ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

dbSelectArea("TRB")
dbCloseArea()
FErase(cNomArq+".dbf")
FErase(cNomInd+OrdBagExt())

MS_FLUSH() //Libera fila de relatorios em spool

Return(Nil)
                                     
/*
+----------+----------+----------------------------+--------------------+
|Programa  | BuscaNome|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recuperar nome de arquivos                                 |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function BuscaNome(cAlias)
LOCAL cTmpAlias, cNome
LOCAL nTmpRecno, nTmpInd
Local _cSX2Filtro := SX2->(DbFilter())

dbSelectArea("SX2")
Set Filter to
dbSeek(cAlias)

#IFDEF SPANISH
      cNome     := SX2->X2_NOMESPA
#ELSE
   #IFDEF ENGLISH
      cNome     := SX2->X2_NOMEENG
   #ELSE
      cNome     := SX2->X2_NOME
   #ENDIF
#ENDIF

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return(cNome)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |MontaChave|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Montar chave de indice para os arquivos                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function MontaChave(cAlias)
LOCAL aArea
LOCAL nPos, nPosPro, nPosTmp, nTam
LOCAL cIndAtu, cIndTmp

aArea  := GetArea()

dbSelectArea("SIX")
dbSeek(cAlias+"1")

cIndAtu := SIX->CHAVE
cIndTmp := "" // cAlias + "->"
nPos    := AT("+", cIndAtu)
nPosPro := nPos + 1
nPosFim := nPos - 1
nTam    := LEN(cIndAtu)

WHILE nPos <> 0
	cIndTmp += SUBSTR(cIndAtu, 1, nPosFim) + '+" / "+' //+ cAlias + "->"
	cIndAtu := SUBSTR(cIndAtu, nPosPro, nTam)
	nPos    := AT("+", cIndAtu)
	nPosPro := nPos + 1
	nPosFim := nPos - 1
	nTam    := LEN(cIndAtu)
END

cIndTmp += SUBSTR(cIndAtu, 1, nTam)

RestArea(aArea)

RETURN(cIndTmp)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | NomeChave|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna o nome da chave para o alias selecionado           |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function NomeChave(cAlias)
LOCAL aArea
LOCAL cIndNome

aArea := GetArea()

dbSelectArea("SIX")
dbSeek(cAlias+"1")

#IFDEF SPANISH
		cIndNome := SIX->DESCSPA  
#ELSE
   #IFDEF ENGLISH
		cIndNome := SIX->DESCENG
   #ELSE
		cIndNome := SIX->DESCRICAO
   #ENDIF
#ENDIF

RestArea(aArea)

RETURN(cIndNome)
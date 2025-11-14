#include "rwmake.ch"
#include "kexa120.ch"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA120  |Autor  TI1469 - Paulo Felix | Data    21/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de limpeza e arquivamento de dados                  |
+----------+------------------------------------------------------------|
|Funcao    | Executar backup do sistema em uma area a parte e limpar a  |
|          | base de dados do cliente, eliminando todos os              |
|          | registros com data anterior a informada.                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 01/09/2000  |
|Solicitante : Anderson Gusmon                                          |
|Alteracoes  : As operacoes de arquivamento passam a ter os arquivos de |
|              dados gravados em diferentes diretorios abaixo da pasta  |
|              \AP5\ARQ. O nome da pasta e a data-base de arquivamento  |
|              no formato aammdd.                                       |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  :                                                          |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA120(lPar)

//Alterado para chamar a nova rotina de archiving/limpeza. Nesta rotina sempre e
//feito o arquivamento e a limpeza dos dados, nao sendo possivel somente limpar ou
//somente arquivar
KEXA121()


/*
// define as variaveis utilizadas na rotina
PRIVATE nOp, nOp2
PRIVATE cArq, cIndArq, cArqT, cIndT, aCriaEstru
PRIVATE cAlias, cIndex, cExt
PRIVATE dDtBase       
PRIVATE nRadio
PRIVATE nPA1, nPA2, nPA3, nPA4, nPA5, nPC3, nSB6, nSB9, nSF1, nSD1, nSF2, nSD2
PRIVATE nSD3, nSC5, nSC6, nSC9, nSE1, nSE2, nSE3, nSL1, nSL2, nSL4
PRIVATE nOriAlias, nDstAlias, nDstArq, nNome, nProcessa, nIndice
PRIVATE lErroAbre, lFim, lProssegue
PRIVATE aArqs, aPerg, aRadio
PRIVATE oDlg, oDlg2, oDlg3
PRIVATE labreSE1 := .F. // Variavel logica para controlar o acesso ao SE1, na funcao 
						// Kx120Abre()

cAlias    := Alias()
cIndex    := IndexOrd()
nRadio    := 1
nOp       := 2
nOp2      := 2
dDtBase   := dDataBase - 60
lErroAbre := .F.

// Variaveis de controle de posicao no array
//
nPA1       :=  1
nPA2       :=  2
nPA3       :=  3
nPA4       :=  4
nPA5       :=  5
nPC3       :=  6
nSB6       :=  7
nSB9       :=  8
nSF1       :=  9
nSD1       := 10
nSF2       := 11
nSD2       := 12
nSD3       := 13
nSC5       := 14
nSC6       := 15
nSC9       := 16
nSE1       := 17
nSE2       := 18
nSE3       := 19
nSL1       := 20
nSL2       := 21
nSL4       := 22
nOriAlias  := 1
nDstAlias  := 2
nDstArq    := 3
nNome      := 4
nProcessa  := 5
nIndice    := 6
nRecChave  := 7
nCpoFilial := 8

// A matriz aArqs controla todo o processamento dos arquivos durante a limpeza de
// dados. Seu formato e:
//
//        aArqs[n][1] - Alias do Arquivo Original
//        aArqs[n][2] - Alias do Arquivo de Backup
//        aArqs[n][3] - Nome fisico do arquivo de backup
//        aArqs[n][4] - Descricao do Arquivo
//        aArqs[n][5] - .t. indica que o arquivo sera processado
//                      .f. indica que o arquivo sera ignorado durante o processamento
//        aArqs[n][6] - Indice temporario para processamento
//        aArqs[n][7] - Indice principal do arquivo
//        aArqs[n][8] - Campo de Filial do arquivo
//
aArqs :={{"PA1","TPA1","","",.T.,"PA1_FILIAL+DTOS(PA1_DTAINC)+PA1_ENVELO" ,"","PA1_FILIAL"},;
          {"PA2","TPA2","","",.T.,													"","","PA2_FILIAL"},;
          {"PA3","TPA3","","",.T.,"PA3_FILIAL+DTOS(PA3_DATA)"				  ,"","PA3_FILIAL"},;
          {"PA4","TPA4","","",.T.,                                       "","","PA4_FILIAL"},;
          {"PA5","TPA5","","",.T.,                                       "","","PA5_FILIAL"},;
          {"PC3","TPC3","","",.T.,                                       "","","PC3_FILIAL"},;
          {"SB6","TSB6","","",.T.,                                       "","","B6_FILIAL" },;
          {"SB9","TSB9","","",.T.,"B9_FILIAL+DTOS(B9_DATA)"                ,"","B9_FILIAL" },;
          {"SF1","TSF1","","",.T.,"F1_FILIAL+DTOS(F1_EMISSAO)"             ,"","F1_FILIAL" },;
          {"SD1","TSD1","","",.T.,                                       "","","D1_FILIAL" },;
          {"SF2","TSF2","","",.T.,"F2_FILIAL+DTOS(F2_EMISSAO)"             ,"","F2_FILIAL" },;
          {"SD2","TSD2","","",.T.,                                       "","","D2_FILIAL" },;
          {"SD3","TSD3","","",.T.,"D3_FILIAL+DTOS(D3_EMISSAO)"             ,"","D3_FILIAL" },;
          {"SC5","TSC5","","",.T.,                                       "","","C5_FILIAL" },;
          {"SC6","TSC6","","",.T.,                                       "","","C6_FILIAL" },;
          {"SC9","TSC9","","",.T.,                                       "","","C9_FILIAL" },;
          {"SE1","TSE1","","",.T.,"E1_FILIAL+DTOS(E1_EMISSAO)"             ,"","E1_FILIAL" },;
          {"SE2","TSE2","","",.T.,"E2_FILIAL+DTOS(E2_EMISSAO)"             ,"","E2_FILIAL" },;
          {"SE3","TSE3","","",.T.,                                       "","","E3_FILIAL" },;
          {"SL1","TSL1","","",.T.,"L1_FILIAL+DTOS(L1_EMISSAO)"             ,"","L1_FILIAL" },;
          {"SL2","TSL2","","",.T.,                                       "","","L2_FILIAL" },;
          {"SL4","TSL4","","",.T.,                                       "","","L4_FILIAL" }}

//Se PCOUNT == 0 nao foi passado nenhum parametro, caso contrario significa que foi chamado pela	   
//rotina de limpeza de arquivos KEXA110
IF PCOUNT() == 1
   Kx120Limp()
ELSE
	// Nomes dos arquivos para backup
	aRadio  := {STR006, STR007}
	
	@ 100,050 TO 245,390 DIALOG oDlg TITLE STR001 //"Arquivamento de dados"
	@ 005,005 SAY STR002 SIZE 160,7 //"Esta rotina pode realizar uma copia dos dados ate a data base"
	@ 015,005 SAY STR003 SIZE 160,7 //"informada, efetuando um processo de limpeza da base ou "
	@ 025,005 SAY STR004 SIZE 160,7 //"recuperar informacoes arquivadas anteriormente."
	
	@ 035,005 SAY STR005 SIZE 160,7 //"Por favor, selecione a operacao:"
	@ 035,090 RADIO aRadio VAR nRadio
	
	@ 055,100 BMPBUTTON TYPE 01 ACTION (oDlg:End(), nOp:=1)
	@ 055,135 BMPBUTTON TYPE 02 ACTION (oDlg:End(), lErroAbre := .T.)
	ACTIVATE DIALOG oDlg CENTERED
	
	IF nOp == 1
	   IF nRadio == 1
	      @ 100,050 TO 230,400 DIALOG oDlg2 TITLE STR001 //"Arquivamento de dados"
	      @ 005,005 SAY STR008 SIZE 160,7 //"Esta rotina sera executada a partir de uma data-base informada."
	      @ 015,005 SAY STR009 SIZE 160,7 //"Os dados anteriores serao copiados em backup e apagados."
	
	      @ 030,005 SAY STR010 SIZE 080,7 //"Por favor, informe a data-base:"
	      @ 030,090 GET dDtBase PICTURE "99/99/9999" VALID (dDtBase <= dDataBase .AND. NaoVazio()) SIZE 080,7
	
	      @ 043,100 BMPBUTTON TYPE 01 ACTION (oDlg2:End(), nOp2:=1)
	      @ 043,135 BMPBUTTON TYPE 02 ACTION (oDlg2:End(), lErroAbre := .T.)
	      ACTIVATE DIALOG oDlg2 CENTERED
	      
	      IF nOp2 == 1
	         Processa({||RodaArq("A")}) // Rotina de arquivamento de dados
	      ENDIF
	   ELSE
	      @ 100,050 TO 230,400 DIALOG oDlg2 TITLE STR001 //"Arquivamento de dados"
	      @ 005,005 SAY STR042 SIZE 160,7 //"Esta rotina possibilita recuperar os dados ja arquivados,"
	      @ 015,005 SAY STR043 SIZE 160,7 //"recolocando-os na base de dados ativa."
	      
	      @ 030,005 SAY STR044 SIZE 160,7 //"Para prosseguir com esta operacao, clique em OK"
	
	      @ 043,100 BMPBUTTON TYPE 01 ACTION (oDlg2:End(), nOp2:=1)
	      @ 043,135 BMPBUTTON TYPE 02 ACTION (oDlg2:End(), lErroAbre := .T.)
	      ACTIVATE DIALOG oDlg2 CENTERED
	
	      IF nOp2 == 1     
	         Processa({||RodaRec()}) // Rotina de recuperacao de dados
	      ENDIF                          
	   ENDIF
	ENDIF
ENDIF
	
IF !lErroAbre
   MsgBox(STR012,STR011,"INFO") //"Os arquivos foram atualizados com sucesso."
ELSE
   MsgBox(STR013,STR011,"ALERT") //"A atualizacao foi interrompida pelo usuario."
ENDIF
*/
Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX120LIMP |Autor  TI1469 - Paulo Felix | Data   29/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Exibicao da tela de limpeza de dados                       |
+----------+------------------------------------------------------------|
|Funcao    | Selecao dos parametros para limpeza de dados               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Limp()

@ 100,050 TO 230,400 DIALOG oDlg TITLE STR029 //"Eliminacao de registros antigos"
@ 005,005 SAY STR030 SIZE 160,7 //"Esta rotina elimina todas as movimentacoes ocorridas no periodo"
@ 015,005 SAY STR031 SIZE 160,7 //"anterior a data-base informada."

@ 030,005 SAY STR010 SIZE 080,7 //"Por favor, informe a data-base:"
@ 030,090 GET dDtBase PICTURE "99/99/99" VALID (dDtBase <= dDataBase .AND. NaoVazio()) SIZE 080,7

@ 043,100 BMPBUTTON TYPE 01 ACTION (oDlg:End(), nOp:=1)
@ 043,135 BMPBUTTON TYPE 02 ACTION (oDlg:End(), lErroAbre := .T.)
ACTIVATE DIALOG oDlg CENTERED

IF nOp == 1
   Processa({||RodaArq("L")})
ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | RODAARQ  |Autor  TI1469 - Paulo Felix | Data    18/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | execucao da rotina de limpeza                              |
+----------+------------------------------------------------------------|
|Funcao    | Sao eliminados registros antigos nos seguintes arquivos:   |
|          | SL1,SL2,SL4,SE1,SE2,SF2,SD2,SF1,SD1,SB9                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION RodaArq(cOper)

LOCAL nOpc, nFor, nFor2, nErro, nRecProc
LOCAL cDtBase, cDir
LOCAL aTrabStru, aBkArq, aBkAlias, aDados
LOCAL aProcPA1, aProcSL1, aProcSE1, aProcSE2, aProcSF1, aProcSF2, aProcSB9
LOCAL lComis
//PRIVATE aDeleRegs, aDeleArqs, aGuia
PRIVATE aDeleRegs, aGuia
PRIVATE lTitPag, lTitRec, lComiss
PRIVATE cArq  

lComiss    := .F.
lProssegue := .F.  
nOpc       := 2
//aDeleArqs  := { }

@ 100,050 TO 250,400 DIALOG oDlg3 TITLE STR014 //"Algum cliente usando o sistema"
@ 005,005 SAY STR015 SIZE 160,7 //"** ATENCAO **"
@ 014,005 SAY STR016 SIZE 160,7 //"Esta rotina so podera ser executada se nao houver nenhum cliente"
@ 023,005 SAY STR017 SIZE 160,7 //"utilizando o sistema. Por favor, retire todos os usuarios e"
@ 032,005 SAY STR018 SIZE 190,7 //"clique em OK. Esta operacao pode ser cancelada agora."

@ 047,100 BMPBUTTON TYPE 01 ACTION (oDlg3:End(), nOpc:=1)
@ 047,135 BMPBUTTON TYPE 02 ACTION (oDlg3:End(), lErroAbre:=.T.)
ACTIVATE DIALOG oDlg3 CENTERED

IF nOpc <> 1
   lErroAbre := .T.
   RETURN
ENDIF

IF cOper <> "L"
	// Inicializa variaveis de processamento
	cDtBase    := TRANSFORM(dDtBase,"99/99/99")
	cDir       := "\ARQ\"+SUBSTR(DTOS(dDtBase),3,6)
	cExt       := ".ARQ"      // Extensao do arquivo backup
	
	// Cria o diretorio para execucao do arquivamento
	//
	MontaDir("\ARQ\")
	MontaDir(cDir)
	cDir +="\"
	
	//
	// Inicializa registro de log da operacao
	//
	IF !KX120Reg("A",cFilial,dDtBase,dDataBase)
	   RETURN(.T.)
	ENDIF
	
	// Nomes dos arquivos de backup (correspondente ao aArqs)
	// Composicao KE <ALIAS> <EMPRESA> . ARQ
	// Exemplo:
	//         -> para o arquivo SL1, empresa 99 -- KESL199.ARQ
	FOR nFor := 1 TO LEN(aArqs)
	   aArqs[nFor][nDstArq] := cDir + "KE" + aArqs[nFor][nOriAlias] + SubStr(cNumEmp,1,2) + cExt
	NEXT
ENDIF
	
// Inicializa os arquivos em modo exclusivo e abre/cria os arquivos de backup
//
nRecProc := IIF(cOper == "L", Kx120Ini("L"), Kx120Ini("A"))

IF nRecProc < 1
   RETURN
ELSE
   ProcRegua(nRecProc)
ENDIF

IF aArqs[nPA1][nProcessa]
     // Abre o arquivo com o indice exclusivo
    aProcPA1 := Kx120Abre("PA1",aArqs[nPA1][nIndice])
    dbGoTop()
    dbSeek(xFilial("PA1"))

    WHILE !EOF() .AND. PA1->PA1_FILIAL == xFilial("PA1") .AND. DTOS(PA1->PA1_DTAINC) < DTOS(dDtBase)
       IncProc(STR023 + aArqs[nPA1][nNome])
       // Verifica a situacao do envelope
       //
       IF !(UPPER(PA1->PA1_FLGSTA) $ "C/F/T/A")  // CANCELADOS, FATURADOS, ENTREGUES CLIENTE, FALTANTES
          dbSkip()
          LOOP
       ENDIF

       // Verifica os relacionamentos do envelope
       //
       IF !Kx120Relac(PA1->PA1_ENVELO, PA1->PA1_CODCLI, PA1->PA1_LOJA, nPA2, nPA4, nPA5, nPC3,;
                      nSB6, nSB9, nSF1, nSD2, nSC5, nSC6, nSE1, nSL2, nSL4, nNome)

       	 dbSelectArea("PA1")
          dbSkip()
          LOOP

       ENDIF

       dbSelectArea("PA1")

       // Marca o registro no arquivo temporario de controle
       //
       Kx120Regis(aArqs[nPA1][nOriAlias], RECNO(), aArqs[nPA1][nDstAlias])

       dbSelectArea("PA1")
       dbSkip()
    END
ENDIF

//
// Processa SL1
//
 aProcSL1 := Kx120Abre("SL1",aArqs[nSL1][nIndice])
dbSeek(xFilial("SL1"))

WHILE  !EOF() .AND. SL1->L1_FILIAL <> xFilial("SL1") .AND. DTOS(SL1->L1_EMISSAO) < DTOS(dDtBase)
   IncProc(STR023 + aArqs[nSL1][nNome])

   // Executa limpeza do arquivo SL2 - Itens do Orcamento
   dbSelectArea("SL2")
   dbSetOrder(1)
   dbGoTop()
   IF dbSeek(SL1->L1_FILIAL+SL1->L1_NUM)
      IncProc(STR023 + aArqs[nSL2][nNome])
      WHILE !EOF() .AND. SL2->L2_FILIAL == SL1->L1_FILIAL .AND. ;
                    SL2->L2_NUM == SL1->L1_NUM
        	// Marca o registro no arquivo temporario de controle
			//
      	Kx120Regis(aArqs[nSL2][nOriAlias], RECNO(), aArqs[nSL2][nDstAlias])
      	dbSkip()
      END
   ENDIF

   // Executa limpeza do arquivo SL4 - Condicoes Negociadas
   dbSelectArea("SL4")
   dbSetOrder(1)
   dbGoTop()
   IF dbSeek(SL1->L1_FILIAL+SL1->L1_NUM)
      IncProc()
      WHILE !EOF() .AND. SL4->L4_FILIAL == SL1->L1_FILIAL .AND. SL4->L4_NUM == SL1->L1_NUM
        	// Marca o registro no arquivo temporario de controle
         //
         Kx120Regis(aArqs[nSL4][nOriAlias], RECNO(), aArqs[nSL4][nDstAlias])
         dbSkip()
      END
   ENDIF

   // Marca o registro no arquivo temporario de controle
   //
   dbSelectArea("SL1")
   Kx120Regis(aArqs[nSL1][nOriAlias], RECNO(), aArqs[nSL1][nDstAlias])

   dbSkip()
END

// Processa SE1
aProcSE1 := Kx120Abre("SE1",aArqs[nSE1][nIndice])
dbSeek(xFilial("SE1"))

WHILE !EOF() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. DTOS(SE1->E1_EMISSAO) < DTOS(dDtBase)
   IncProc(STR023 + aArqs[nSE1][nNome])

   // Verifica a existencia de saldo no arquivo
   IF E1_SALDO > 0
      // Verifica se o usuario ja respondeu a pergunta de titulos em aberto
      IF ValType(lTitRec) <> "L"
         IF !MsgBox(STR037,STR015,"YESNO") // Ha titulos em aberto. Deseja apaga-los?
            lTitRec := .F.
            dbSkip()
            LOOP
         ELSE
            lTitRec := .T.
         ENDIF
      ENDIF
      // Se ja houver respondido e a resposta for negativa, pula o titulo
      IF !lTitRec
         dbSkip()
         LOOP
      ENDIF
   ENDIF

    // Verifica comissoes para este titulo
    dbSelectArea("SE3")
    dbSetOrder(1)
    IF dbSeek(xFilial("SE3") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA)
       WHILE !EOF() .AND. SE3->E3_FILIAL == xFilial("SE3") .AND. SE3->E3_PREFIXO == SE1->E1_PREFIXO .AND.;
             SE3->E3_NUM == SE1->E1_NUM .AND. SE3->E3_PARCELA == SE1->E1_PARCELA
             // Cancela o processo se a comissao ainda nao tenha sido paga
             //
          IF EMPTY(SE3->E3_DATA)
             lComiss := .T.
             EXIT
          ENDIF

           // Marca o registro no arquivo temporario de controle
           //
           Kx120Regis(aArqs[nSE3][nOriAlias], RECNO(), aArqs[nSE3][nDstAlias])
          dbSkip()
       END
    ENDIF

    dbSelectArea("SE1")
    // Se houver comissao em aberto nao processa
    //
    IF !lComiss
       // Marca o registro no arquivo temporario de controle
       //
       Kx120Regis(aArqs[nSE1][nOriAlias], RECNO(), aArqs[nSE1][nDstAlias])
    ENDIF
    lComiss := .F.
    dbSkip()
END

// Processa SE2
aProcSL1 := Kx120Abre("SE2",aArqs[nSE2][nIndice])
dbSeek(xFilial("SE2"))

WHILE !EOF() .AND. SE2->E2_FILIAL == xFilial("SE2") .AND. DTOS(SE2->E2_EMISSAO) < DTOS(dDtBase)
   IncProc(STR023 + aArqs[nSE2][nNome])

   // Verifica a existencia de saldo no arquivo
   IF E2_SALDO > 0
      // Verifica se o usuario ja respondeu a pergunta de titulos em aberto
      IF ValType(lTitPag) <> "L"
         IF !MsgBox(STR038,STR015,"YESNO") // Ha titulos em aberto. Deseja apaga-los?
            lTitPag := .F.
            dbSkip()
            LOOP
         ELSE
            lTitPag := .T.
         ENDIF
      ENDIF
      // Se ja houver respondido e a resposta for negativa, pula o titulo
      IF !lTitPag
         dbSkip()
         LOOP
      ENDIF
   ENDIF

   // Marca o registro no arquivo temporario de controle
   //
   dbSelectArea("SE2")
   Kx120Regis(aArqs[nSE2][nOriAlias], RECNO(), aArqs[nSE2][nDstAlias])
   dbSkip()
END

// Verifica se a data de fechamento do estoque e anterior a data-base
IF GETMV("MV_ULMES") > dDtBase
   // Processa SF2
     aProcSF2 := Kx120Abre("SF2",aArqs[nSF2][nIndice])
   dbSeek(xFilial("SF2"))

   WHILE !EOF() .AND. SF2->F2_FILIAL == xFilial("SF2") .AND. DTOS(SF2->F2_EMISSAO) < DTOS(dDtBase)
      IncProc(STR023 + aArqs[nSF2][nNome])

      // Executa limpeza do arquivo SD2 - Itens da Nota Fiscal
      dbSelectArea("SD2")
      dbSetOrder(3)
      dbGoTop()
      IF dbSeek(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
         WHILE !EOF() .AND. SD2->D2_FILIAL == SF2->F2_FILIAL .AND. SD2->D2_DOC == SF2->F2_DOC;
                       .AND. SD2->D2_SERIE == SF2->F2_SERIE .AND. SD2->D2_CLIENTE == SF2->F2_CLIENTE;
                       .AND. SD2->D2_LOJA == SF2->F2_LOJA

               // Marca o registro no arquivo temporario de controle
               //
               Kx120Regis(aArqs[nSD2][nOriAlias], RECNO(), aArqs[nSD2][nDstAlias])
            dbSkip()
         END
      ENDIF

       // Marca o registro no arquivo temporario de controle
     //
    dbSelectArea("SF2")
        Kx120Regis(aArqs[nSF2][nOriAlias], RECNO(), aArqs[nSF2][nDstAlias])
      dbSkip()
   END

   // Processa SF1
     aProcSF1 := Kx120Abre("SF1",aArqs[nSF1][nIndice])
   dbSeek(xFilial("SF1"))

   WHILE !EOF() .AND. SF1->F1_FILIAL == xFilial("SF1") .AND. SF1->F1_EMISSAO < dDtBase
      IncProc(STR023+STR028)

      // Executa limpeza do arquivo SD1 - Itens da Nota Fiscal Entrada
      dbSelectArea("SD1")
      dbSetOrder(1)
      dbGoTop()
      IF dbSeek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
         WHILE !EOF() .AND. SD1->D1_FILIAL == SF1->F1_FILIAL .AND. SD1->D1_DOC == SF1->F1_DOC;
                       .AND. SD1->D1_SERIE == SF1->F1_SERIE .AND. SD1->D1_FORNECE == SF1->F1_FORNECE;
                       .AND. SD1->D1_LOJA == SF1->F1_LOJA

               // Marca o registro no arquivo temporario de controle
               //
               Kx120Regis(aArqs[nSD1][nOriAlias], RECNO(), aArqs[nSD1][nDstAlias])
            dbSkip()
         END
      ENDIF

       // Marca o registro no arquivo temporario de controle
     //
    dbSelectArea("SF1")
       Kx120Regis(aArqs[nSF1][nOriAlias], RECNO(), aArqs[nSF1][nDstAlias])
      dbSkip()
   END

   // Processa SB9
     aProcSF2 := Kx120Abre("SB9",aArqs[nSB9][nIndice])
   dbSeek(xFilial("SB9"))

   WHILE !EOF() .AND. SB9->B9_FILIAL == xFilial("SB9") .AND. DTOS(SB9->B9_DATA) < DTOS(dDtBase)
      IncProc(STR023+STR029)

      // Marca o registro no arquivo temporario de controle
      //
      dbSelectArea("SB9")
      Kx120Regis(aArqs[nSB9][nOriAlias], RECNO(), aArqs[nSB9][nDstAlias])
      dbSkip()
   END

   // Processa SD3
     aProcSD3 := Kx120Abre("SD3",aArqs[nSD3][nIndice])
   dbSeek(xFilial("SD3"))

   WHILE !EOF() .AND. SD3->D3_FILIAL == xFilial("SD3") .AND. DTOS(SD3->D3_EMISSAO) < DTOS(dDtBase)
      IncProc(STR023+STR031)  // Atualizando arquivo: Movimentacoes Internas

     // Marca o registro no arquivo temporario de controle
     //
       dbSelectArea("SD3")
       Kx120Regis(aArqs[nSD3][nOriAlias], RECNO(), aArqs[nSD3][nDstAlias])
      dbSkip()
   END
ELSE
   MsgBox(STR033,STR015,"ALERT") // Dt. fechamento anterior a informada
ENDIF

// Executa o arquivamento dos dados
//
Kx120Arq(cOper)

// Fecha todos os arquivos e executa a rotina padrao de abertura do Siga
dbCloseAll()
OpenFile(SubStr(cNumEmp,1,2))

IF cOper <> "L"
	// Registra a confirmacao da operacao no arquivo de log
	//
	Kx120Reg("OKA", cFilial, dDtBase, dDataBase)
ENDIF
	
RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | RODAREC  |Autor  TI1469 - Paulo Felix | Data    24/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de restauracao de dados                             |
+----------+------------------------------------------------------------|
|Funcao    | Sao recuperados registros antigos nos seguintes arquivos:  |
|          | SL1,SL2,SL4,SE1,SE2,SF2,SD2,SF1,SD1,SB9                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/  
STATIC FUNCTION RodaRec()

LOCAL nOpc, nFor, nFor2, nErro, nRecProc, nRecno
LOCAL cDir, cIndice, cExt, cComando
LOCAL dDtBase, dDtExec
LOCAL lTitPag, lTitRec
LOCAL aEstru
PRIVATE cArq   

lProssegue := .F.  
nOpc       := 2

@ 100,050 TO 250,400 DIALOG oDlg3 TITLE STR015 //"ATENCAO"
@ 005,005 SAY STR020 SIZE 160,7 //"Antes de restaurar dados, certifique-se que nao ha outros"
@ 014,005 SAY STR021 SIZE 160,7 //"usuarios no sistema. Execute um backup antes de continuar,"
@ 023,005 SAY STR022 SIZE 160,7 //"restaurando o mesmo apos a utilizacao da base antiga."

@ 047,065 BMPBUTTON TYPE 13 ACTION (oDlg3:End(), nOpc:=0)
@ 047,100 BMPBUTTON TYPE 01 ACTION (oDlg3:End(), nOpc:=1)
@ 047,135 BMPBUTTON TYPE 02 ACTION (oDlg3:End(), lErroAbre:=.T.)
ACTIVATE DIALOG oDlg3 CENTERED

IF nOpc > 1
   lErroAbre := .T.
   RETURN()
ENDIF

IF nOpc == 0
   cComando := ALLTRIM(GetMV("MV_ARQCOM"))
   WinExec(cComando)
ENDIF

//
// Verifica qual data deve ser utilizada para realizar o arquivamento
dbSelectArea("PD1")
dbSetOrder(1)
dbGoBottom()
WHILE !BOF() .AND. PD1->PD1_REST == "S" .AND. PD1->PD1_OKREST == "S"
   dbSkip(-1)
END

IF BOF()
   MSGBOX(STR045, STR015, "ALERT")
   RETURN(.T.)
ENDIF

// Inicializa variaveis de processamento
cDir      := "\ARQ\"+ALLTRIM(PD1->PD1_DIRARQ)
dDtBase   := PD1->PD1_DTARQ
dDtExec   := PD1->PD1_DTEXE
cExt      := ".ARQ"      // Extensao do arquivo backup
cIndice   := ""

// Marca inicio da recuperacao de dados
//
Kx120Reg("R", cFilial, dDtBase, dDtExec)
cDir += "\"

// Nomes dos arquivos de backup (correspondente ao aArqs)
// Composicao KE <ALIAS> <EMPRESA> . ARQ
// Exemplo:
//         -> para o arquivo SL1, empresa 99 -- KESL199.ARQ
FOR nFor := 1 TO LEN(aArqs)
   aArqs[nFor][nDstArq] := cDir + "KE" + aArqs[nFor][nOriAlias] + SubStr(cNumEmp,1,2) + cExt
NEXT

// Inclui no array aChaves as chaves dos arquivos para pesquisa
//
FOR nFor := 1 TO LEN(aArqs)
   IncProc(STR036)
   dbSelectArea("SIX")
   IF dbSeek(aArqs[nFor][nOriAlias])
      aArqs[nFor][nRecChave] := SIX->CHAVE
   ENDIF
NEXT

// Inicializa os arquivos em modo exclusivo e abre/cria os arquivos de backup
//
nRecProc := Kx120Ini("R")

IF nRecProc < 1
   RETURN
ELSE
   ProcRegua(nRecProc)
ENDIF

FOR nFor := 1 TO LEN(aArqs)
   cCpoFilial := aArqs[nFor][nCpoFilial]
   cOriAlias  := aArqs[nFor][nOriAlias]
   cDestAlias := aArqs[nFor][nDstAlias]

   dbSelectArea(cDestAlias)  // Abre o alias do backup
   dbGoTop()
     	   
   // Executa a restauracao dos registros do arquivo de backup na base de producao
   //
   WHILE !EOF()
      IncProc(STR035 + aArqs[nFor][nNome])
      cIndice := &(aArqs[nFor][nRecChave])
      
      IF &(cCpoFilial) == xFilial(cOriAlias)
	      dbSelectArea(cOriAlias)
	      dbSetOrder(1)

	      // Verifica a existencia do registro contido no arquivo de backup dentro
	      // do arquivo de producao
	      //
   	   IF !dbSeek(cIndice)
			   // Recupera dados do registro selecionado
	   		//
	   		dbSelectArea(cDestAlias)
			   aEstru := dbStruct()
		   	aDados := Kx120Dados()
			   // Seleciona area de trabalho de backup
	   		//
			   dbSelectArea(cOriAlias)
		   	Reclock(cOriAlias, .T.)
	
			   FOR nFor2 := 1 TO LEN(aDados)
	   			&(aEstru[nFor2][1]) := aDados[nFor2]
			   NEXT
	
		   	MsUnlock()
      	ENDIF
      ENDIF

      dbSelectArea(cDestAlias)
      dbSkip()
   END
NEXT

// Fecha todos os arquivos e executa a rotina padrao de abertura do Siga
//
dbCloseAll()
OpenFile(SubStr(cNumEmp,1,2))
// Marca final da recuperacao de dados
//
Kx120Reg("OKR", cFilial, dDtBase, dDtExec)

RETURN(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx120Relac|Autor  TI1469 - Paulo Felix | Data   25/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Verifica os relacionamentos do arquivo PA1                 |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Retorno   | lRet - .T. se o envelope pode ser apagado                  |
|          |        .F. se o envelope deve ser mantido                  |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Relac(cCodEnv, cCliCod, cCliLoja, nPA2, nPA4, nPA5, nPC3,;
                           nSB6, nSB9, nSF1, nSD2, nSC5, nSC6, nSE1, nSL2, nSL4, nNome)

//LOCAL aArea, aRecDel, aProcSE1, aDados
LOCAL aArea, aRecDel, aDados
LOCAL nFor
LOCAL lRet, lComiss

// Limpa o arquivo temporario de registros a apagar caso exista
//
Kx120Regis(,,,"L")

aArea   := GetArea()
aRecDel := { }
lRet    := .T.
lComiss := .F.

dbSelectArea("PA2")
dbSetOrder(1)
IF dbSeek(xFilial("PA2") + cCodEnv + cCliCod + cCliLoja)
   WHILE !EOF() .AND. PA2->PA2_FILIAL == xFilial("PA2") .AND. PA2->PA2_ENVELO == cCodEnv .AND. ;
         PA2->PA2_CLIENT == cCliCod .AND. PA2->PA2_LOJA == cCliLoja
      IncProc(STR023 + aArqs[nPA2][nNome])
      
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nPA2][nOriAlias], RECNO(), aArqs[nPA2][nDstAlias], "R")

      dbSelectArea("PA2")
      dbSetOrder(1)
      dbSkip()
   END
ENDIF

dbSelectArea("PA4")
dbSetOrder(2)
IF dbSeek(xFilial("PA4") + cCodEnv + cCliCod + cCliLoja)
   WHILE !EOF() .AND. PA4->PA4_FILIAL == xFilial("PA4") .AND. PA4->PA4_ENVELO == cCodEnv .AND.;
         PA4->PA4_CODCLI == cCliCod  .AND. PA4->PA4_LOJA == cCliLoja
      IncProc(STR023 + aArqs[nPA4][nNome])
      IF EMPTY(PA4_DTBAIX)
         lRet := .F.
         RETURN(lRet)
      ENDIF
      
      dbSelectArea("PA3")
      dbSetOrder(1)
      dbSeek(xFilial("PA3") + PA4->PA4_GUIA)
      
      IF PA3->PA3_DATA >= dDtBase
         lRet := .F.
         RETURN(lRet)
      ENDIF
      
      dbSelectArea("PA4")
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nPA4][nOriAlias], RECNO(), aArqs[nPA4][nDstAlias], "R")

      dbSelectArea("PA4")
      dbSetOrder(2)
      dbSkip()
   END
ENDIF

dbSelectArea("PA5")
dbSetOrder(1)
IF dbSeek(xFilial("PA5") + cCodEnv + cCliCod + cCliLoja)
   WHILE !EOF() .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. PA5->PA5_ENVELO == cCodEnv .AND. ;
         PA5->PA5_CLIENT == cCliCod .AND. PA5->PA5_LOJA == cCliLoja
      IncProc(STR023 + aArqs[nPA5][nNome])

      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nPA5][nOriAlias], RECNO(), aArqs[nPA5][nDstAlias], "R")

      dbSelectArea("PA5")
      dbSetOrder(1)
      dbSkip()           
   END
ENDIF
                
dbSelectArea("PC3")
dbSetOrder(1)
IF dbSeek(xFilial("PC3") + cCodEnv + cCliCod + cCliLoja)
   WHILE !EOF() .AND. PC3_FILIAL == xFilial("PC3") .AND. PC3_ENVELO == cCodEnv .AND. ;
         PC3_CODCLI == cCliCod .AND. PC3_LOJA == cCliLoja
      IncProc(STR023 + aArqs[nPC3][nNome])

      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nPC3][nOriAlias], RECNO(), aArqs[nPC3][nDstAlias], "R")

      dbSelectArea("PC3")
      dbSetOrder(1)
      dbSkip()
   END
ENDIF

dbSelectArea("SL2")
//dbSetOrder(5)
DbOrderNickName("KEXSL21")
IF dbSeek(xFilial("SL2") + cCodEnv + cCliCod + cCliLoja)
   WHILE !EOF() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_ENVELO == cCodEnv .AND. ;
         SL2->L2_CLIENV == cCliCod .AND. SL2->L2_LOJENV == cCliLoja
      // Verifica se a data de emissao do orcamento esta dentro da faixa
      // admissivel para limpeza
      //
      IncProc(STR023 + aArqs[nSL2][nNome])
      IF DTOS(SL2->L2_EMISSAO) >= DTOS(dDtBase)
         lRet := .F.
         RETURN(lRet)
      ELSE
         dbSelectArea("SL1")
         dbSetOrder(1)
         dbSeek(SL2->L2_FILIAL + SL2->L2_NUM)
	      // Marca o registro no arquivo temporario de controle
	      //
	      Kx120Regis(aArqs[nSL1][nOriAlias], RECNO(), aArqs[nSL1][nDstAlias], "R")

         dbSelectArea("SL4")
         dbSetOrder(1)
         dbSeek(SL2->L2_FILIAL + SL2->L2_NUM)

         WHILE !EOF() .AND. SL4->L4_FILIAL == xFilial("SL4") .AND. SL4->L4_NUM == SL2->L2_NUM
            IncProc(STR023 + aArqs[nSL4][nNome])
	         // Marca o registro no arquivo temporario de controle
	         //
   	      Kx120Regis(aArqs[nSL4][nOriAlias], RECNO(), aArqs[nSL4][nDstAlias], "R")

   	      dbSelectArea("SL4")
            dbSkip()
         END

      ENDIF
      
      dbSelectArea("SL2")
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nSL2][nOriAlias], RECNO(), aArqs[nSL2][nDstAlias])

      dbSelectArea("SL2")
      dbSkip()
   END
ENDIF

// Processa SE1
If !labreSE1 
	// Primeiro acesso ao SE1, cria o arquivo temporario e o indice...
	Kx120Abre("SE1", "E1_FILIAL + E1_ENVELO + E1_CLIENTE + E1_LOJA")
	labreSE1 := .T.
Endif
dbSelectArea("SE1")
dbSeek(xFilial("SE1") + cCodEnv + cCliCod + cCliLoja)
   
WHILE !EOF() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. SE1->E1_ENVELO == cCodEnv .AND.;
      SE1->E1_CLIENTE == cCliCod .AND. SE1->E1_LOJA == cCliLoja
   // Verifica a existencia de saldo no arquivo
   //
   IncProc(STR023 + aArqs[nSE1][nNome])
   IF SE1->E1_SALDO > 0
      // Verifica se o usuario ja respondeu a pergunta de titulos em aberto
      //
      IF ValType(lTitRec) <> "L"
         IF !MsgBox(STR037,STR015,"YESNO") // Ha titulos em aberto. Deseja apaga-los?
            lTitRec := .F.
         ELSE
            lTitRec := .T.
         ENDIF
      ENDIF
      // Se ja houver respondido e a resposta for negativa, pula o titulo
      IF !lTitRec
         lRet    := .F.
         RETURN(lRet)
      ENDIF
   ENDIF
	   
   // Verifica comissoes para este titulo
   dbSelectArea("SE3")
   dbSetOrder(1)
   IF dbSeek(xFilial("SE3") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA)
      WHILE !EOF() .AND. SE3->E3_FILIAL == xFilial("SE3") .AND. SE3->E3_PREFIXO == SE1->E1_PREFIXO .AND.;
            SE3->E3_NUM == SE1->E1_NUM .AND. SE3->E3_PARCELA == SE1->E1_PARCELA
            // Cancela o processo se a comissao ainda nao tenha sido paga
            //
         IF EMPTY(SE3->E3_DATA)
            lComiss := .T.
            EXIT
         ENDIF
      
	      // Marca o registro no arquivo temporario de controle
	      //
	      Kx120Regis(aArqs[nSE3][nOriAlias], RECNO(), aArqs[nSE3][nDstAlias], "R")
         dbSkip()
      END
   ENDIF
   
   dbSelectArea("SE1")
   // Se houver comissao em aberto nao processa
   //
   IF !lComiss   
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nSE1][nOriAlias], RECNO(), aArqs[nSE1][nDstAlias], "R")
   ENDIF

   lComiss := .F.
	dbSelectArea("SE1")
   dbSkip()
END
   
// Apenas processa arquivos de materiais se o estoque estiver fechado
//
IF GETMV("MV_ULMES") > dDtBase
   dbSelectArea("SD2")
//   dbSetOrder(9)
   DbOrderNickName("KEXSD21")	
   
   // Verifica os arquivos de movimentos de estoques relacionados
   //
   // SD2, SF2, SB6
   //   
   IF dbSeek(xFilial("SD2") + cCodEnv + cCliCod + cCliLoja)
      WHILE !EOF() .AND. SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_ENVELO == cCodEnv .AND.;
            SD2->D2_CLIENTE == cCliCod .AND. SD2->D2_LOJA == cCliLoja
         // Verifica data de emissao da Nota Fiscal
         //
         IncProc(STR023 + aArqs[nSD2][nNome])
         IF DTOS(D2_EMISSAO) >= DTOS(dDtBase)
            lRet := .F.
            RETURN(lRet)
         ELSE
            // Verifica relacionamento com outros arquivos
            //
            dbSelectArea("SF2")
            dbSetOrder(1)
            dbSeek(SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA)
	   	   // Marca o registro no arquivo temporario de controle
		      //
		      Kx120Regis(aArqs[nSF2][nOriAlias], RECNO(), aArqs[nSF2][nDstAlias], "R")
         
            dbSelectArea("SB6")
            dbSetOrder(1)
            IF dbSeek(SD2->D2_FILIAL + SD2->D2_COD + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_IDENTB6)
		   	   // Verifica se ha saldo em poder3
		   	   //
		   	   IF SB6->B6_SALDO > 0
		   	      lRet := .F.
		   	      RETURN(lRet)
		   	   ENDIF
		   	   
		   	   // Marca o registro no arquivo temporario de controle
			      //
			      Kx120Regis(aArqs[nSB6][nOriAlias], RECNO(), aArqs[nSB6][nDstAlias], "R")
			   ENDIF
         ENDIF
         
         dbSelectArea("SD2")
	      // Marca o registro no arquivo temporario de controle
	      //
	      Kx120Regis(aArqs[nSD2][nOriAlias], RECNO(), aArqs[nSD2][nDstAlias], "R")
	      
	      dbSelectArea("SD2")
         dbSkip()
      END
   ENDIF
   
   // Verifica os arquivos de pedidos relacionados
   //
   dbSelectArea("SC6")
   dbSetOrder(9)
   dbSeek(xFilial("SC6") + cCodEnv + cCliCod)
   
   WHILE !EOF() .AND. SC6->C6_FILIAL == xFilial("SC6") .AND. SC6->C6_ENVELO == cCodEnv .AND. SC6->C6_CLI == cCliCod
      dbSelectArea("SC5")
      dbSetOrder(1)
      dbSeek(SC6->C6_FILIAL + SC6->C6_NUM)
      
      // Verifica a data do pedido
      //
      IncProc(STR023 + aArqs[nSC5][nNome])
      IF DTOS(SC5->C5_EMISSAO) >= DTOS(dDtBase)
         lRet := .F.
         RETURN(lRet)
      ENDIF
      
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nSC5][nOriAlias], RECNO(), aArqs[nSC5][nDstAlias])
      
      // Verifica o faturamento do pedido
      //
      IF SC6->C6_QTDVEN <> SC6->C6_QTDENT
         lRet := .F.
         RETURN(lRet)
      ENDIF
      
      dbSelectArea("SC9")
      dbSetOrder(1)
      dbSeek(SC6->C6_FILIAL + SC6->C6_NUM)
      WHILE !EOF() .AND. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_PEDIDO == SC6->C6_NUM
         // Verifica se o produto corresponde ao que esta sendo verificado
         //
         IncProc(STR023 + aArqs[nSC6][nNome])
         IF SC9->C9_PRODUTO <> SC6->C6_COD
            dbSkip()
         ENDIF
         
         // Verifica se o produto ja foi faturado
         IF EMPTY(SC9->C9_NFISCAL) .AND. EMPTY(SC9->C9_SERIENF)
            lRet := .F.
            RETURN(lRet)
         ENDIF
         
	      // Marca o registro no arquivo temporario de controle
	      //
	      Kx120Regis(aArqs[nSC9][nOriAlias], RECNO(), aArqs[nSC9][nDstAlias], "R")
      
      	dbSelectArea("SC9")   
         dbSkip()
      END
      
      dbSelectArea("SC6")
      // Marca o registro no arquivo temporario de controle
      //
      Kx120Regis(aArqs[nSC6][nOriAlias], RECNO(), aArqs[nSC6][nDstAlias], "R")
      dbSelectArea("SC6")
      dbSkip()
   END
ENDIF

// Adiciona os registros selecionados ao controle de registros a apagar
//
Kx120Regis(,,,"T")

// Adiciona o arquivo temporario ao controle de arquivos a apagar
//
//RetIndex("SE1")
//AADD(aDeleArqs, aProcSE1[1])

RestArea(aArea)

RETURN(lRet)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx120Ini |Autor  TI1469 - Paulo Felix | Data   22/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Abre os arquivos a processar em modo exclusivo e conta     |
|          | o numero de registros a processar                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Retorno   | nRec - numero de registros a processar                     |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Ini(cPar)

LOCAL aCriaStru
local nFor

PRIVATE nRec, nErro
PRIVATE lErro
	
IncProc(STR027)                 

aCriaStru := { }
nRec := 0
lErro:= .F.
          
CriaArq()	//Cria arquivos de trabalho
AbreArq()	//Abre arquivos em modo exclusivo

// Verifica se houve erro na abertura dos arquivos em modo exclusivo
IF lErro
   // Fecha todos os arquivos e apos abrir executa novamente a rotina
   //
	nRec := 0
	lErro := .F.
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))  
	CriaArq()	//Cria arquivos de trabalho
	AbreArq()	//Abre arquivos em modo exclusivo
ELSE
  nRec += LEN(aArqs) * 6
ENDIF

IF cPar == "A"
	FOR nFor := 1 TO LEN(aArqs)
	   IF !FILE(aArqs[nFor][nDstArq])
	      //
	      // Monta estrutura a partir do X3
	      //
	      dbSelectArea("SX3")
	      dbGoTop()
	      dbSeek(aArqs[nFor][nOriAlias])
	      WHILE X3_ARQUIVO == aArqs[nFor][nOriAlias] .AND. !EOF()
	         AADD(aCriaStru, {X3_CAMPO, X3_TIPO, X3_TAMANHO, X3_DECIMAL})
	         dbSkip()
	      END
	      dbCreate(aArqs[nFor][nDstArq],aCriaStru)
	      aCriaStru := { }
	   ENDIF
	   dbUseArea(.T.,,aArqs[nFor][nDstArq],aArqs[nFor][nDstAlias],.F.,.F.)
	NEXT
ELSEIF cPar == "R"
	FOR nFor := 1 TO LEN(aArqs)
	   dbUseArea(.T.,,aArqs[nFor][nDstArq],aArqs[nFor][nDstAlias],.F.,.F.)
	NEXT
ENDIF

RETURN(nRec)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx120Abre|Autor  TI1469 - Paulo Felix | Data   22/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Abre o arquivo com o indice especifico a processar         |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Retorno   | cTempArq - nome do arquivo temporario criado               |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Abre(cAlias, cChave)

LOCAL cTempInd
LOCAL nTempInd

dbSelectArea(cAlias)
cTempInd := CriaTrab(NIL,.F.)
IndRegua(cAlias, cTempInd, cChave,,,)
nTempInd := RetIndex(cAlias)
#IFNDEF TOP
   dbSetIndex(cTempInd+OrdBagExt())
#ENDIF
nTempInd++
dbSetOrder(nTempInd)

RETURN({cTempInd, nTempInd})
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX120ARQ |Autor  TI1469 - Paulo Felix | Data   27/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Arquivamento dos dados nos arquivos de backup              |
+----------+------------------------------------------------------------|
|Funcao    | Grava os dados do registro informado no arquivo temporario |
|          | correspondente                                             |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Arq(cOper)

LOCAL aDados, aArea, aEstru
LOCAL nFor, nLen

// Grava area de trabalho atual
//
aArea := GetArea()           
dbSelectArea("RECARQ")
dbGoTop()

FOR nLen := 1 TO LASTREC()
   IncProc(IIF(cOper == "A", STR024, STR028))
   
   dbSelectArea("RECARQ")
   // Inicia gravacao do registro
   //
   dbSelectArea(RECARQ->ORIALIAS)
   dbGoto(RECARQ->NUMREG)
   
   IF cOper == "A"
	   // Recupera dados do registro selecionado
	   //
	   aEstru := dbStruct()
	   aDados := Kx120Dados()
	   // Seleciona area de trabalho de backup
	   //
	   dbSelectArea(RECARQ->DESTALIAS)
	   Reclock(RECARQ->DESTALIAS, .T.)
	
	   FOR nFor := 1 TO LEN(aDados)
	   	&(aEstru[nFor][1]) := aDados[nFor]
	   NEXT
	
	   MsUnlock()
	   
	   // Inicia exclusao do registro
	   //
	   dbSelectArea(RECARQ->ORIALIAS)
	   dbGoto(RECARQ->NUMREG)
	ENDIF
	
   Reclock(RECARQ->ORIALIAS, .F.)
   dbDelete()
   Msunlock()

   // Reinicializa variavel de dados
   aDados := { }           
   
   // Posiciona no proximo registro
   dbSelectArea("RECARQ")
   dbSkip()
NEXT

FOR nFor := 1 	TO LEN(aArqs)
   dbSelectArea(aArqs[nFor][nOriAlias])
   PACK
NEXT

RestArea(aArea)

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX120REGIS|Autor  TI1469 - Paulo Felix | Data   27/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna dados do registro atual                            |
+----------+------------------------------------------------------------|
|Funcao    | Retorna uma matriz com os dados do registro atual          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Regis(cAliasOri, nRecno, cAliasDest, cTipo)

LOCAL aArea
LOCAL nFor

aArea := GetArea()

IF PCOUNT() == 3
   dbSelectArea("RECARQ")

   IF !dbSeek(cAliasOri + cAliasDest + STRZERO(nRecno, 10))
      Reclock("RECARQ", .T.)
      RECARQ->ORIALIAS := cAliasOri
      RECARQ->DESTALIAS:= cAliasDest
      RECARQ->NUMREG   := nRecno
      Msunlock()
   ENDIF
ELSE
   IF cTipo == "R"   // Indica que e registro de dados no arquivo de transferencia
      dbSelectArea("TEMPARQ")
      IF !dbSeek(cAliasOri + cAliasDest + STRZERO(nRecno, 10))
         Reclock("TEMPARQ", .T.)
         TEMPARQ->ORIALIAS := cAliasOri
         TEMPARQ->DESTALIAS:= cAliasDest
         TEMPARQ->NUMREG   := nRecno
         Msunlock()
      ENDIF
   ELSEIF cTipo == "T"  // Transfere dados do arquivo temporario para o de spool
      dbSelectArea("TEMPARQ")
      dbGotop()
      
      WHILE !EOF()
         dbSelectArea("RECARQ")
         IF !dbSeek(TEMPARQ->ORIALIAS + TEMPARQ->DESTALIAS + STRZERO(TEMPARQ->NUMREG, 10))
            Reclock("RECARQ", .T.)
            RECARQ->ORIALIAS := TEMPARQ->ORIALIAS 
            RECARQ->DESTALIAS:= TEMPARQ->DESTALIAS
            RECARQ->NUMREG   := TEMPARQ->NUMREG
            Msunlock()
         ENDIF
         dbSelectArea("TEMPARQ")
         dbSkip()
      END
      
      dbSelectArea("TEMPARQ")
      ZAP
   ELSEIF cTipo == "L"
   	dbSelectArea("TEMPARQ")
   	ZAP
   ENDIF
ENDIF

RestArea(aArea)

RETURN()
/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX120DADOS|Autor  TI1469 - Paulo Felix | Data   27/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna dados do registro atual                            |
+----------+------------------------------------------------------------|
|Funcao    | Retorna uma matriz com os dados do registro atual          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx120Dados()

LOCAL aDados
LOCAL nFor

aDados := { }

FOR nFor := 1 TO FCOUNT()
  AADD(aDados, FIELDGET(nFor))
NEXT

RETURN(aDados)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX120REG |Autor  TI1469 - Paulo Felix | Data   04/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Registro de dados no PD1                                   |
+----------+------------------------------------------------------------|
|Funcao    | Atualiza o arquivo de Log de Arquivamento (PD1), indicando |
|          | a execucao do archiving ou a execucao da restauracao.      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/  
STATIC FUNCTION KX120REG(cOperacao,cFil,dArq,dExec)

LOCAL nOp
LOCAL aAreaSv

aAreaSv := GetArea()

//
// Verifica o tipo de operacao que esta sendo realizada
//
IF     cOperacao == "R"   //  Operacao de restore
   dbSelectArea("PD1")
   dbSetOrder(1)
   dbGoTop()
   dbSeek(cFil+DTOS(dArq)+DTOS(dExec))
   RecLock("PD1",.F.)
   PD1->PD1_USURES := SUBSTR(cUsuario, 7, 15)
   PD1->PD1_DTREST := dDataBase
   PD1->PD1_REST   := "S"
   MsUnlock()
ELSEIF cOperacao == "OKR"  // Finalizacao de restore (operacao bem sucedida)
   dbSelectArea("PD1")
   dbSetOrder(1)
   dbGoTop()
   dbSeek(cFil+DTOS(dArq)+DTOS(dExec))
   RecLock("PD1",.F.)
   // 
   // O campo PD1_OKREST é preenchido com "S" quando a operacao de restore
   // é concluída com sucesso.
   //
   PD1->PD1_OKREST := "S"
   MsUnlock()
ELSEIF cOperacao == "A"   //  Operacao de arquivamento
   dbSelectArea("PD1")
   dbSetOrder(1)
   dbGoTop()
   IF dbSeek(cFil+DTOS(dArq)+DTOS(dExec))
      nOp := 1
      IF PD1->PD1_OKARQ == "S" .AND. PD1->PD1_REST # "S"
         IF !MSGBOX(STR046,STR015,"YESNO")
            nOp := 0
         ENDIF
      ENDIF
      
      IF nOp == 1
         RecLock("PD1",.F.)
      ELSE
         RETURN(.F.)
      ENDIF
   ELSE
      RecLock("PD1",.T.)
   ENDIF

   PD1->PD1_FILIAL := cFilial
   PD1->PD1_DTARQ  := dDtBase
   PD1->PD1_DTEXE  := dDataBase
   PD1->PD1_USUARQ := SUBSTR(cUsuario, 7, 15)
   PD1->PD1_DIRARQ := SUBSTR(DTOS(dDtBase),3,6)
   PD1->PD1_USURES := SPACE(15)
   PD1->PD1_DTREST := CTOD("  /  /  ")
   PD1->PD1_REST   := " "
   MsUnlock()

ELSEIF cOperacao == "OKA"  // Finalizacao de arquivamento (operacao bem sucedida)
   dbSelectArea("PD1")
   dbSetOrder(1)
   dbGoTop()
   dbSeek(cFil+DTOS(dArq)+DTOS(dExec))
   RecLock("PD1",.F.)
   // 
   // O campo PD1_OKARQ  é preenchido com "S" quando a operacao de arquivamento
   // é concluída com sucesso.
   //
   PD1->PD1_OKARQ  := "S"
   MsUnlock()
ENDIF

RestArea(aAreaSv)

RETURN(.T.)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaArq  |Autor  TI1469 - Paulo Felix | Data   04/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Cria arquivos de trabalho                                  |
+----------+------------------------------------------------------------|
|Funcao    | Cria os arquivos emporario RECARQ e TEMPARQ						|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/  
Static Function CriaArq()

// Cria area de trabalho
//
aCriaEstru := {{"ORIALIAS" ,"C", 3, 0},;
               {"DESTALIAS","C", 4, 0},;
               {"NUMREG"   ,"N",10, 0}}
cArq       := CriaTrab(aCriaEstru, .T.)
cIndArq    := CriaTrab(NIL,.F.)
dbUseArea(.T.,,cArq,"RECARQ",.F.,.F.)
dbSelectArea("RECARQ")
IndRegua("RECARQ",cIndArq,"ORIALIAS+DESTALIAS+STRZERO(NUMREG, 10)",,,)
dbSetIndex(cIndArq+OrdBagExt())
dbSetOrder(1)

cArqT      := CriaTrab(aCriaEstru, .T.)
cIndT      := CriaTrab(NIL,.F.)
dbUseArea(.T.,,cArqT,"TEMPARQ",.F.,.F.)
dbSelectArea("TEMPARQ")
IndRegua("TEMPARQ",cIndT,"ORIALIAS+DESTALIAS+STRZERO(NUMREG, 10)",,,)
dbSetIndex(cIndT+OrdBagExt())
dbSetOrder(1)

Return
/*
+----------+----------+----------------------------+--------------------+
|Programa  | AbreArq  |Autor  TI1469 - Paulo Felix | Data   04/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Abre os arquivos em modo compartilhado.                    |
+----------+------------------------------------------------------------|
|Funcao    | Abre os arquivos em modo compartilhado.							|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/  
Static Function AbreArq()

LOCAL nFor
Local _cSX2Filtro := SX2->(DbFilter())

FOR nFor := 1 TO LEN(aArqs)
   // Recupera o nome do arquivo no SX2
   //
   dbSelectArea("SX2")
   Set Filter to
   dbSetOrder(1)
   dbSeek(aArqs[nFor][nOriAlias])
   
   dbSelectArea(aArqs[nFor][nOriAlias])
   dbGoTop()
   nRec += (LASTREC())
  #IFDEF SPANISH
      aArqs[nFor][nNome]     := SX2->X2_NOMESPA
      aArqs[nFor][nProcessa] := IIF(EOF(), .F., .T.)
   #ELSE
      #IFDEF ENGLISH
         aArqs[nFor][nNome]     := SX2->X2_NOMEENG
         aArqs[nFor][nProcessa] := IIF(EOF(), .F., .T.)
      #ELSE
         aArqs[nFor][nNome]     := SX2->X2_NOME
         aArqs[nFor][nProcessa] := IIF(EOF(), .F., .T.)
      #ENDIF
   #ENDIF
   
   dbCloseArea()
   // Inicia abertura dos arquivos em modo exclusivo
   //
   WHILE !ChkFile(aArqs[nFor][nOriAlias],.T.)
      // Se nao conseguiu abrir os arquivos, mostra mensagem de alerta
      //
      IF !MsgBox(STR019+aArqs[nFor][nNome],STR015,"YESNO")
         nErro := nFor
         lErro := .T.
         EXIT
      ENDIF
   END

   IF lErro
      EXIT
   ENDIF
NEXT

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
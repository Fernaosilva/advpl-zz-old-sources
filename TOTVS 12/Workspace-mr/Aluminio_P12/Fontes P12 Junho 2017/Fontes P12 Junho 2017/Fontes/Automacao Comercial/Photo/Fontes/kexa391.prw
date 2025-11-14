#INCLUDE "RwMake.ch"
#INCLUDE "KEXA390.CH"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA391  |Autor  TI1601 - Marcio Dom. | Data    01/09/00   |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina complementar a KEXA391  - Configuracao de Envelopes |
+----------+------------------------------------------------------------|
|Funcao    | Atualizar os arquivos especificos PC8 e PC9 com a configu- |
|          | racao de imp.   envelope fornecida pelo usuario.           |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : Kelly Christine Lopes          Data Solicit: 10/10/00    |
|Solicitante : Validacao                                                |
|Alteracoes  : Somente sera possivel incluir Mensagens nos campos       |
|              MENSAGEM1, MENSAGEM2, MENSAGEM3, MENSAGEM4 e MENSAGEM5.  |
|              Os demais sao tratados automaticamente no KEXR380 (Im-   |
|              pressao de Envelopes Padronizados).                      |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : Sergio Morilo Rodrigues        Data Solicit: 16/01/01    |
|Solicitante : Validacao                                                |
|Alteracoes  : Inclusao de registros em branco no PC8/PC9 ao incluir    |
|              novas configuracoes de envelope.                         |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA391(cOper)
PRIVATE aHeader, aCols, aImpCampos
PRIVATE cCodModel, cNomeModel
PRIVATE nOp, nQEnv

//
// aImpCampos e uma variavel que define os inicializador do aCols.
//                            
aRadio     :={STR046, STR047}                                                      
aImpCampos :={	{"01",STR024, "xData1"		, "DATE()"    },; 	// Data             ---+
              	{"02",STR025, "xHora1"		, "TIME()"    },;	// Hora                |
  					{"03",STR026, "xEnv1" 		, "PA1_ENVELO"},; 	// Envelope            |
					{"04",STR027, "xNome1" 		, "A1_NREDUZ"},; 	// Nome                +-> Canhoto
              	{"05",STR028, "xTel1" 		, "A1_TEL"},; 	// Telefone            |
              	{"06",STR049, "xEnd1"     , "A1_END"},; // Endereço do cliente |
              	{"07",STR050, "xCid1"     , "A1_MUN"},; // Cidade              |
              	{"08",STR051, "xEst1"     , "A1_EST"},; // Estado           ---+
					{"09",STR029, "xEnv2" 		, "PA1_ENVELO"},; 	// Envelope         ---+
					{"10",STR030, "xNome2" 		, "A1_NREDUZ"},; 	// Nome                |
			   	{"11",STR033, "xTel2" 		, "A1_TEL"},; 	// Telefone            |
              	{"12",STR052, "xEnd2"     , "A1_END"},; 	// Endereço do cliente |
              	{"13",STR053, "xCid2"     , "A1_MUN"},; 	// Cidade              |
              	{"14",STR054, "xEst2"     , "A1_EST"},; 	// Estado              |
              	{"15",STR048, "xRota2"    , "A1_ROTA"},; // Rota de Faturamento |
              	{"16",STR031, "xData2"		, "DATE()"    },;	// Data                |
              	{"17",STR032, "xHora2"		, "TIME()"    },; 	// Hora                |
   				{"18",STR034, "xMens1"  	, "PC9_MENSAG"},; 	// MENSAGEM            +-> Corpo do Envelope
		    		{"19",STR035, "xMens2"  	, "PC9_MENSAG"},; 	// MENSAGEM            |
		    		{"20",STR036, "xMens3"  	, "PC9_MENSAG"},;	// MENSAGEM            |
		    		{"21",STR037, "xMens4"  	, "PC9_MENSAG"},;	// MENSAGEM            |
		    		{"22",STR038, "xMens5"  	, "PC9_MENSAG"},; 	// MENSAGEM            |
					{"23",STR039, "xDataInc"	, "PA1_DTAINC"},; 	// Data Inclusao 		  |         	 				
					{"24",STR040, "xDataPre"	, "PA1_DTAPRE"},;	// Data Prevista   	  |
					{"25",STR041, "xRespon"		, "PA1_RESPON"},;	// Responsavel   		  |          				
					{"26",STR042, "xVend"		, "PA1_VEND"  },; 		// Vendedor          --+
					{"27",STR055,  "xUltpos"	, "PC9_MENSAG"}} 		// Vendedor          --+
               
//
// Inicializa variavel de controle de operacao
//
nOp   := 2
nQEnv := 1
               
IF cOper == "I" .OR. cOper == "A"
   Kx391Inc(cOper)
ELSEIF cOper == "V"
   Kx391Vis()
ELSEIF cOper == "X"
   Kx391Exc()
ENDIF

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX391VIS |Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Visualizacao de registros de configuracao de Envelopes     |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391VIS()

KX391TELA("V",PC8->PC8_CODIGO)

RETURN()
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX391EXC |Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Eliminacao de registros de configuracao                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391EXC()
LOCAL nLin
LOCAL cItem

IF KX391TELA("X", PC8->PC8_CODIGO) == 1
   dbSelectArea("PC8")
   dbSetOrder(1)
   dbSeek(xFilial("PC8")+cCodModel)
   
   RecLock("PC8",.F.)
   dbDelete()
   MsUnlock()
   
   // 
   // Faz a exclusao dos registros do PC9
   //
   dbSelectArea("PC9")
   dbSetOrder(1)

   FOR nLin := 1 TO LEN(aCols)
      cItem := aCols[nLin][1]              
      //
      // Localiza o item e exclui o registro  
      //
      dbSeek(xFilial("PC9")+cCodModel+cItem)
   
      RecLock("PC9",.F.)
      dbDelete()
      MsUnlock()
   NEXT
ENDIF

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX391INC |Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Inclusao de registros de configuracao                      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391INC(cOper)
LOCAL nLin

IF KX391TELA(cOper) == 1
   dbSelectArea("PC8")
   IF cOper == "A"
   	RecLock("PC8",.F.)
   ELSE
   	RecLock("PC8",.T.)
   ENDIF
   
   PC8->PC8_FILIAL := xFilial("PC8")
   PC8->PC8_CODIGO := cCodModel
   PC8->PC8_NOME   := cNomeModel
   PC8->PC8_NENV   := nQEnv
   MsUnlock()
   
   dbSelectArea("PC9")
   dbSetOrder(1)
   // 
   // Faz a gravacao do conteudo do aCols no arquivo PC9
   //
   FOR nLin := 1 TO LEN(aCols)
 		If dbSeek(xFilial("PC9") + cCodModel + StrZero(Val(aCols[nLin][1]),2))
      	RecLock("PC9",.F.)
   	Else
   		RecLock("PC9",.T.)
	   EndIf

	   PC9->PC9_FILIAL 	:= xFilial("PC9")
	   PC9->PC9_COD    	:= cCodModel
	   PC9->PC9_ITEM   	:= STRZERO(VAL(aCols[nLin][1]),2)
	   PC9->PC9_NOME   	:= aCols[nLin][2]
	   PC9->PC9_LINHA  	:= STRZERO(VAL(aCols[nLin][3]),3)
	   PC9->PC9_COLUNA 	:= STRZERO(VAL(aCols[nLin][4]),3)
	   PC9->PC9_COL2     := STRZERO(VAL(aCols[nLin][5]),3)
	   PC9->PC9_TAM		:= STRZERO(VAL(aCols[nLin][6]),3)

   	IF	Subst(PC9->PC9_CAMPO,1,3) == "PC9"
		   PC9->PC9_MENSAG 	:= aCols[nLin][7]
		ENDIF

	   PC9->PC9_CAMPO  	:= aImpCampos[nLin][4]
      PC9->PC9_VAR    	:= aImpCampos[nLin][3]
      MsUnlock()
   NEXT
ENDIF

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX391TELA|Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Exibicao da tela de mensagens                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391TELA(cOp, cModelo)
LOCAL lWhenCod, lWhenNome
LOCAL cValidCod, cValidNome
LOCAL nFor, nOp, nMaxLin

//
// Verifica a operacao para definir validacao para GETs e Multiline
//
Do Case
   Case cOp == "I"
      lWhenCod  := .T.
      lWhenNome := .T.
   Case cOp == "A"
      lWhenCod  := .F.
      lWhenNome := .T.
   OtherWise
      lWhenCod  := .F.
      lWhenNome := .F.
EndCase
      
//
// A partir do parametro cModelo passado pela funcao que chama a tela,
// monta o aHeader e o aCols
//
aHeader := { }
aCols   := { }
aAux	  := { }

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("PC9_ITEM")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,".F.",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_NOME")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_LINHA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_COLUNA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_COL2")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_TAM")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
dbSeek("PC9_MENSAG")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
//dbSeek("PC9_VAR")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,".F.",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})


//
// Carrega o aCols com os dados em disco ou inicializa para inclusao
//
                
//{"05",	"ENVELOPE 1"	, "xEnv1" 		, "PA1_ENVELO"}
IF cOp == "I" 
  For nFor := 1 to Len(aImpCampos)
    AADD(aCols,{aImpCampos[nFor][1],aImpCampos[nFor][2],"000","000","000","000", CriaVar("PC9_MENSAG")})
  Next  
ELSE
  dbSelectArea("PC9")
  dbSetOrder(1)  
  dbGoTop()
   
  dbSeek(xFilial("PC9") + PC8->PC8_CODIGO)
  WHILE !Eof() .and. PC9_FILIAL == xFilial("PC9") .AND. PC9_COD == PC8->PC8_CODIGO
      AADD(aCols,{PC9_ITEM, PC9_NOME, PC9_LINHA, PC9_COLUNA, PC9_COL2, PC9_TAM, PC9_MENSAG})
      dbSkip()
  END
ENDIF
//
// Inicializa variaveis de modelo
//
IF cOp == "I"
   cCodModel  := CriaVar("PC8_CODIGO")
   cNomeModel := CriaVar("PC8_NOME")
ELSE
   dbSelectArea("PC8")
   cCodModel   := PC8->PC8_CODIGO
   cNomeModel  := PC8->PC8_NOME
   nQEnv       := PC8->PC8_NENV
ENDIF                         

//
// Define o tamanho maximo do aCols
//
nMaxLin := LEN(aImpCampos)

//
// Desenha a tela
//
@ 070,008 TO 380,495 DIALOG oDlg TITLE STR021   // Configuracao de Envelopes Padronizados
@ 002,004 TO 045,240 TITLE STR022               // MODELO DO ENVELOPE

@ 012,009 SAY STR043
@ 012,030 GET cCodModel  VALID Kx391Exist(cCodModel) PICTURE "9999" WHEN lWhenCod  SIZE 025,010
@ 012,070 SAY STR044
@ 012,100 GET cNomeModel VALID !EMPTY(cNomeModel)    PICTURE "@!"  WHEN lWhenNome SIZE 130,010
@ 025,009 SAY STR045
@ 025,070 RADIO aRadio VAR nQEnv

IF cOp == "I" .OR. cOp == "A"
   @ 050,004 TO 130,240 MULTILINE MODIFY VALID KX391VLIN() OBJECT oMultiline
ELSE
   @ 050,004 TO 130,240 MULTILINE OBJECT oMultiline
ENDIF
 
@ 135,175 BMPBUTTON TYPE 1 ACTION (oDlg:End(), nOp := 1)
@ 135,210 BMPBUTTON TYPE 2 ACTION (oDlg:End(), nOp := 2)
oMultiline:nmax:= nMaxlin
//oMultiline:ForceRefresh()
Activate Dialog oDlg CENTERED

RETURN(nOp)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX391EXIST|Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Validacao do codigo de modelo                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391EXIST(cCodigo)
LOCAL aSvArea
LOCAL lRet

aSvArea := GetArea()

IF EMPTY(cCodigo)
   lRet := .F.
ELSE
   dbSelectArea("PC8")
   IF dbSeek(xFilial("PC8")+cCodigo)
      lRet := .F.
   ELSE
      lRet := .T.
   ENDIF
ENDIF

RETURN(lRet)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX391VLIN |Autor  TI1601 - Marcio D. . | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Validacao para mudanca de linha no aCols                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX391VLIN()
LOCAL lRet

IF n < 18 .OR. n > 22 .or. n = 27 // Somente sera Possivel incluir mensagem nas linhas
   IF !EMPTY(aCols[n][7])         // de Mensagem (MENSAGEM1 a MENSAGEM5)
      aCols[n][7] := ""
   ENDIF
ENDIF

IF VAL(aCols[n][5]) # 0 .AND. nQEnv == 1
	aCols[n][5] := "000"
	lRet := .T.
ENDIF

IF VAL(aCols[n][3]) < 0
   aCols[n][3] := "000"
   lRet := .T.
ELSEIF VAL(aCols[n][4]) < 0
   aCols[n][4] := "000"
   lRet := .T.
ELSEIF VAL(aCols[n][5]) < 0
   aCols[n][5] := "000"
   lRet := .T.
ELSEIF VAL(aCols[n][6]) < 0
   aCols[n][6] := "000"
   lRet := .T.
ELSE
	aCols[n][3]:= STRZERO(VAL(aCols[n][3]),3)
	aCols[n][4]:= STRZERO(VAL(aCols[n][4]),3)
	aCols[n][5]:= STRZERO(VAL(aCols[n][5]),3)
	aCols[n][6]:= STRZERO(VAL(aCols[n][6]),3)
 	lRet := .T.
ENDIF

RETURN(lRet)
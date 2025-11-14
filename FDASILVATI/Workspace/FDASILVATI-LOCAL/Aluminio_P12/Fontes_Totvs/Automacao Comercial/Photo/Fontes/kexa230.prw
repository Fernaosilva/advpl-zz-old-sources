#include "rwmake.ch"
#include "kexa230.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA230   ºAutor  ³TI1469 - Paulo Felixº Data ³  10/jul/00  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao multipla de contas a pagar                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³Autor       : TI1469 - Paulo Felix                          º±±
±±º          ³Data Solicit: 30/09/2000                                    º±±
±±º          ³Solicitante : Anderson Gusmon                               º±±
±±º          ³Alteracoes  : Atualizacao do programa para a versao 5.08    º±±
±±º          ³                                                            º±±
±±º          ³Autor       : Kelly Christine Lopes                         º±±
±±º          ³Data Solicit: 27/10/2000                                    º±±
±±º          ³Solicitante : Anderson Gusmon                               º±±
±±º          ³Alteracoes  : Inclusao dos Seguintes campos para Gravacao:  º±±
±±º          ³    E2_EMISSAO - Grava a Data Base do Sistema               º±±
±±º          ³    E2_EMIS1   - Grava a Data Base do Sistema               º±±
±±º          ³    E2_HIST    - Grava Msg: "Ger. Mult. Cta Pagar"          º±±
±±º          ³    E2_VENCORI - Grava mesma Data do Vencimento             º±±
±±º          ³    E2_MOEDA   - Criacao GET para escolher cod. Moeda       º±±
±±º          ³    E2_RATEIO  - "N"                                        º±±
±±º          ³    E2_DESDOBR - "N"                                        º±±
±±º          ³                                                            º±±
±±º          ³Autor       : Fabio Fongaro                                 º±±
±±º          ³Data Solicit: 17/02/2003                                    º±±
±±º          ³Alteracoes  : Gravar no E2_ORIGEM == "FINA050" para permitirº±±
±±º          ³    a exclusao do titulo pela rotina do padrao              º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Projeto Kodak                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION KEXA230()

//
// Declaracao de Variaveis
//
LOCAL cKocodfor, cCodLoja, cCodNat, cCodTipo
LOCAL nValParc, nParc, nOp
LOCAL aOpcoes
LOCAL dVencIni
LOCAL nJuros	:= 0			// JUROS DIARIOS POR ATRASO
LOCAL	nMoeda   := 1			// Codigo da Moeda utilizada
PRIVATE nOpcoes
PRIVATE cNomeFor, cNomeTipo         

cKocodfor := CriaVar("E2_FORNECE")
cCodLoja  := "01"
cNomeFor  := CriaVar("E2_NOMFOR")
cCodNat   := CriaVar("E2_NATUREZA")
cCodTipo  := CriaVar("E2_TIPO")
cNomeTipo := CriaVar("X5_DESCRI")
dVencIni  := dDataBase
nValParc  := 0
nParc     := 0
nOpcoes   := 1
nOp       := 2
aOpcoes   := {STR015,STR016,STR017} // Semanal, Quinzenal, Mensal

WHILE .T.

	//
	// Criacao da Interface
	//
	@ 201,037 TO 505,577 DIALOG oDlg TITLE STR001                                     // "Agendamento de contas a pagar"
	
	@ 005,003 TO 035,262 TITLE STR002                                                 // " Informacoes Gerais "
	@ 037,003 TO 086,262 TITLE STR003                                                 // " Dados dos titulos a pagar "
	@ 090,003 TO 133,262 TITLE STR004                                                 // " Dados para o agendamento "
	
	@ 013,007 SAY STR005 SIZE 230,08 // "Atraves desta rotina, pode ser gerado agendamento para Contas a Pagar em um periodo pre-"
	@ 025,007 SAY STR006 SIZE 230,08 // "determinado. Digite os dados dos titulos abaixo e clique OK para confirmar."
	
	@ 047,007 SAY STR007    SIZE  39,08 // "Fornecedor:"
	@ 047,048 GET cKocodfor   PICTURE "@!" F3 "SA2" VALID ExistCPO("SA2", cKocodfor) SIZE  45,10
	@ 047,095 GET cCodLoja  PICTURE "@!"          VALID ChkDados(1, cKocodfor, cCodLoja) SIZE  15,10
	@ 047,112 GET cNomeFor  WHEN .F.              SIZE 147,10
	
	@ 061,007 SAY STR008    SIZE  62,08 // "Data Vencimento Inicial"
	@ 060,073 GET dVencIni  PICTURE "99/99/99"    VALID dVencIni >= dDataBase SIZE  44,10
	
	@ 061,125 SAY STR010                                                    SIZE  53,08 // "Valor das parcelas"
	@ 060,182 GET nValParc  PICTURE PesqPict("SE2","E2_VALOR",15,nMoeda) VALID nValParc > 0 SIZE  76,10  //"@E 9999,999,999.99" 
	
	@ 075,007 SAY STR009                          SIZE  66,08 // "Natureza dos Pagamentos"
	@ 074,073 GET cCodNat   PICTURE "@!" F3 "SED" VALID ExistCPO("SED", cCodNat) SIZE  44,10
	
	@ 075,125 SAY STR014                          SIZE  53,08 // Tipo de Titulo
	@ 074,209 GET cNomeTipo PICTURE "@!"          WHEN .F.                  SIZE  50,10
	@ 074,182 GET cCodTipo  PICTURE "@!" F3 "05"  VALID ChkDados(2,,,cCodTipo) SIZE  25,10
	
	@ 097,007 SAY STR026                          SIZE  72,08 // Moeda
	@ 097,030 GET nMoeda    Picture "@E 9"        Valid ChkDados(3,,,,nMoeda)	SIZE  22,10
	
	@ 107,007 SAY STR013                          SIZE  72,08 // Numero de parcelas a gerar:
	@ 107,080 GET nParc     Picture "@E 99"       VALID nParc > 0 SIZE  22,10
	
	@ 119,007 SAY STR025    SIZE  72,08 // Juro Mensal
	@ 119,080 GET nJuros    Picture "@E 99.99"    VALID nJuros >= 0  SIZE  22,10
	
	@ 097,150 SAY STR012                          SIZE  99,09 // Periodicidade para geracao dos titulos
	@ 105,210 RADIO aOpcoes VAR nOpcoes
	
	@ 134,185 BMPBUTTON TYPE 1 ACTION (oDlg:End(), nOp := 1)
	@ 134,227 BMPBUTTON TYPE 2 ACTION (oDlg:End(), nOp := 2)
	
	ACTIVATE DIALOG oDlg CENTERED
	
	//
	// Avalia opcao do usuario
	//
	IF nOp == 1
		Processa({||Kx230Grava(cKocodfor,cNomeFor,cCodLoja,cCodNat,cCodTipo,cNomeTipo,nValParc,nOpcoes,nParc,dVencIni,nJuros,nMoeda)})
		EXIT
	ELSE
		EXIT
	ENDIF
	
END

                                                                            
RETURN()
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx230Grava|Autor  TI1469 - Paulo Felix | Data    10/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Geracao dos titulos a pagar                                |
+----------+------------------------------------------------------------|
|Funcao    | Atualiza SE2 gerando os titulos informados pelo usuario    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx230Grava(cKocodfor,cNomeFor,cCodLoja,cCodNat,cCodTipo,cNomeTipo,nValParc,nOpcoes,nParc,dVencIni,nJuros,nMoeda)

LOCAL cParcAtu, cCodPref, cNumTit
LOCAL dDtVenc
LOCAL nFor
LOCAL lRet
Local nDecs
lRet     := .F.
dDtVenc  := dVencIni
cCodPref := "AGD"
cParcAtu := GetMv("MV_1DUP")		//"A"
cNumTit  := GetSX8Num("SE2","E2_NUM")

PROCREGUA(nParc)

// Faz validação de todos os cadastros
//
dbSelectArea("SA2")
dbGotop()
IF !dbSeek(xFilial("SA2")+cKocodfor+cCodLoja)
   MSGBOX(STR021, STR001, "ALERT")
   RETURN(lRet)
ENDIF

dbSelectArea("SED")
dbGotop()
IF !dbSeek(xFilial("SED")+cCodNat)
   MSGBOX(STR022, STR001, "ALERT")
   RETURN(lRet)
ENDIF

dbSelectArea("SX5")
dbGotop()
IF !dbSeek(xFilial("SX5")+"05"+cCodTipo)
   MSGBOX(STR023, STR001, "ALERT")
   RETURN(lRet)
ENDIF

// Inicia Loop de gravacao
//
FOR nFor := 1 TO nParc

   IncProc(STR024)

	cParcAtu := If(nFor>1,MaParcela(cParcAtu),IIF(Empty(cParcAtu),"A",cParcAtu))
	   
   dbSelectArea("SE2")
   dbSetOrder(1)
   dbGoTop()
   IF dbSeek(xFilial("SE2")+cCodPref+cNumTit+cParcAtu+cCodTipo+cKocodfor+cCodLoja)
      LOOP
   ENDIF

	nDecs := MsDecimais(nMoeda)	

   RecLock("SE2",.T.)
   SE2->E2_FILIAL  := xFilial("SE2")
   SE2->E2_PREFIXO := cCodPref
   SE2->E2_NUM     := cNumTit
   SE2->E2_TIPO    := cCodTipo           
   SE2->E2_PARCELA := cParcAtu
   SE2->E2_NATUREZ := cCodNat
   SE2->E2_FORNECE := cKocodfor
   SE2->E2_LOJA    := cCodLoja
   SE2->E2_NOMFOR  := cNomeFor
   SE2->E2_EMISSAO := dDataBase 
   SE2->E2_EMIS1   := dDataBase 
   SE2->E2_VENCTO  := dDtVenc
   SE2->E2_VENCREA := DataValida(dDtVenc,.T.)
   SE2->E2_VENCORI := dDtVenc
	If cPaisLoc <> "BRA"			//Chile e Mexico
      SE2->E2_VLCRUZ  := Round(nValParc,nDecs)
      SE2->E2_VALOR   := Round(nValParc,nDecs)
      SE2->E2_SALDO   := Round(nValParc,nDecs)
	Else		//Brasil
      SE2->E2_VLCRUZ  := nValParc
      SE2->E2_VALOR   := nValParc
      SE2->E2_SALDO   := nValParc
	Endif
	SE2->E2_MOEDA   := nMoeda
   SE2->E2_ORIGEM  := "FINA050" // "KEXA230"
   SE2->E2_FLUXO   := "S"
   SE2->E2_PORCJUR := ROUND((nJuros/30), 2)
   SE2->E2_HIST    := OemToAnsi(STR028)	// "Ger. Mult. Cta. Pagar"
	SE2->E2_RATEIO  := "N"
	SE2->E2_DESDOBR := "N"
   MsUnlock()
   
   ConfirmSX8()

   IF nOpcoes == 1
      dDtVenc := dDtVenc + 7
   ELSEIF nOpcoes == 2
      dDtVenc := dDtVenc + 14
   ELSEIF nOpcoes == 3
      //dDtVenc := dDtvenc + 30
      dDtVenc := OutroMes(dDtVenc,1)
   ENDIF
   
	//Atualiza saldo do Fornecedor
   AtuSldFor(SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_VALOR)

   cNumTit 	:= IIF(cParcAtu == "Z", GetSX8Num("SE2","E2_NUM"), cNumTit)
//   cParcAtu := IIF(cParcAtu == "Z", "A", CHR(ASC(cParcAtu)+1))

NEXT

lRet := .T.

RETURN(lRet)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | ChkDados |Autor  TI1469 - Paulo Felix | Data    10/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Validacao para campos de digitacao                         |
+----------+------------------------------------------------------------|
|Funcao    | Retorna validacao para campos da tela de entrada de dados  |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION ChkDados(nCheck, cKocodfor, cCodLoja, cCodTipo,nMoeda)

LOCAL aSvArea
LOCAL lRet

lRet := .F.
aSvArea := GetArea()

IF nCheck == 1

   dbSelectArea("SA2")
   dbSetOrder(1)
   dbGoTop()
   IF EMPTY(cCodLoja)
      MSGBOX(STR018, STR001, "ALERT")
      RETURN(lRet)
   ENDIF
   
   IF dbSeek(xFilial("SA2")+cKocodfor+cCodLoja)
      cNomeFor := SA2->A2_NREDUZ
      lRet     := .T.
   ELSE
  	  Help(" ",1,"A290FOR")
   ENDIF

ELSEIF nCheck == 2

   dbSelectArea("SX5")
   dbSetOrder(1)
   dbGoTop()
   
   IF EMPTY(cCodTipo)
      MSGBOX(STR020, STR001, "ALERT")
      RETURN(lRet)
   ENDIF
                   
   IF dbSeek(xFilial("SX5")+"05"+cCodTipo)
      cNomeTipo := SX5->X5_DESCRI
      lRet      := .T.
   ELSE
      MSGBOX(STR019, STR001, "ALERT")
      lRet      := .F.      
   ENDIF

ElseIf	nCheck == 3

	If		nMoeda >	5 .OR. nMoeda < 1
			MsgInfo(OemToAnsi(STR027))	// Digite um codigo de Moeda Valido, de 1 a 5.
			lRet 	:=	.F.
	Else
			lRet	:= .T.			
	Endif
	
ENDIF

RestArea(aSvArea)

RETURN(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OutroMes  ºAutor  ³Fabio Fongaro       º Data ³  02/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³A partir de uma data, devolve os proximos, n meses          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION OutroMes(_dData,_nX)
       LOCAL _nDia := DAY(_dData)
       LOCAL _nMes := MONTH(_dData)
       LOCAL _nAno := YEAR(_dData)
       LOCAL _cAux := 0
       
       // Calcula o proximo mes
       _nMes += _nX
       WHILE _nMes > 12
             _nAno ++
             _nMes -= 12
       ENDDO
       _cAux    := STRZERO(_nDia,2)+"/"+STRZERO(_nMes,2)+"/"+STRZERO(_nAno,4)
       _dResult := CTOD(_cAux)
RETURN _dResult
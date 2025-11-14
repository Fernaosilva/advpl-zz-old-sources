#include "rwmake.ch"
#include "kexa261.ch"
#Define CTRL Chr(13)+Chr(10)
                         
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA261  |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de sangria simplificada                             |
+----------+------------------------------------------------------------|
|Funcao    | Rotina de digitacao de informacoes de sangria de forma     |
|          | simplificada.                                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |                    
+-----------------------------------------------------------------------+            
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : Ronaldo Ricardo                Data Solicit: 24/10/00    |
|Solicitante :                                                          |
|Alteracoes  : Inclusao da verificacao das sangrias ja efetuadas no dia.|
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 19/04/01    |
|Solicitante : Leandro DGaspari                                         |
|Alteracoes  : Localizacao Chile. Ao efetuar a Sangria do Caixa, foi    |
|              incluida na chave de pesquisa o campo A6_AGENCIA, especi-|
|              ficando em qual caixa (Codigo + Moeda) estara' sendo efe-|
|              tuada a Sangria.                                         |
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 30/10/02    |
|Solicitante : Sergio Morilo                                            |
|Alteracoes  : Quando houver troco para cliente padrao, sera forcado    |
|              ao caixa efetuar esse troco em dinheiro, atraves da      |
|              Sangria.                                                 |
|                                                                       |
|Autor       : Kelly Christine                Data Solicit: 08/11/02    |
|Alteracoes  : Foi implementada a chamada para o Ponto de Entrada       |
|              KEXF120 para tratar a emissao do Controle de Sangria    |
|              na utilizacao de Impressora Fiscal.                      |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA261(cParam)

PRIVATE cCaixa, cNomeCaixa, cCodNum, cNomeNum, cCodMot, cNomeMot, cAgencia
PRIVATE nValor, nOp, nDoc
PRIVATE nDataSang

IF cParam == "S"
   Kx261Sang(0)
ELSEIF cParam == "C"
   //Kx261Can()  Esta chamando direto do kexa260
ELSEIF cParam == "V"
   Kx261Vis()
ENDIF

RETURN(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kx261Vis  ºAutor  ³Paulo Felix TI1469  º Data ³  19/09/2000 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de visualizacao de dados                            º±±
±±º          ³ Funcao: Rotina de digitacao de informacoes de sangria      º±±
±±º          ³ de forma simplificada.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico projeto Kodak                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³19.07.05³083660³Verifica se a chamada foi feita pelo      ³±±
±±³ro          ³        ³      |KRMSATALHO.                               ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Kx261Vis(_lVDados,nVr,_cVCaixa,_cVNomCX,_cVAgCx,_cVForma,_cVNomFor,_cVCodMot,_cVNomMot,_dVData)

Local lRetorno := .F.
Local nMoeda   := 1
Local _lAtalho   := KProcName("Sangria")
Local _lCaptacao := KProcName("Captacao")
Local _cFunName  := ALLTRIM(Upper(FunName()))

// Verifica se foi chamado pelo KRMSATALHO 
_cFunName := IIf(_lAtalho,"KEXA260",_cFunName)
_cFunName := IIf(_lCaptacao,"KEXA010",_cFunName)

If _lVDados == Nil
	_lVDados := .F.
EndIf

cNomeCaixa:= ""
cNomeNum  := ""
cNomeMot  := ""

If !_lVDados
	nValor    := SE5->E5_VALOR
	cCaixa    := SE5->E5_BANCO
	cAgencia  := SE5->E5_AGENCIA
	
	DO CASE
		CASE cPaisLoc == "BRA"
			cCodNum := SE5->E5_MOEDA
		OTHERWISE // Chile - Mexico - Venezuela
			cCodNum := SE5->E5_TIPO
	ENDCASE
	cCodMot   := SE5->E5_MOTSANG
	
	dDataSang := SE5->E5_DATA
	
	Existe(1)
	Existe(2)
	Existe(3)
	
Else

	cCaixa 	 := _cVCaixa
	cAgencia  := _cVAgCx
	nValor    := nVr
	cCodNum 	 := _cVForma
	cCodMot   := _cVCodMot
	dDataSang := _dVData
	cNomeCaixa:= _cVNomCX
	cNomeNum  := _cVNomFor
	cNomeMot  := _cVNomMot
	
EndIf

@ 196,285 To 437,736 Dialog oDlg Title STR005  //"Sangria Simplificada do Caixa"                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
@ 001,003 To 027,220

@ 030,003 To 101,220 Title STR006 //" Informacoes de sangria "
@ 007,007 Say STR007 Size 210,8   //"Esta rotina possibilita ao usuario informar os valores obtidos em caixa apos a sangria"
@ 015,007 Say STR008 Size 199,8   //"de forma simplificada. Informe os dados abaixo e clique OK."                                                                                                                                                                                                                                                                                                                                                                                                                                     

DO CASE
   CASE cPaisLoc == "BRA"
        @ 041,007 Say STR009 Size 029,008 // Cod.Caixa
        @ 040,037 Get cCaixa     F3 "K20" VALID Existe(1)       WHEN .F. Size 025,010
        @ 040,065 Get cNomeCaixa                                WHEN .F. Size 142,010

   OTHERWISE //	Chile - Mexico - Venezuela -  Tratamento para Multi Moeda - Kelly Christine.
        @ 041,007 Say STR009 Size 029,008 // Cod.Caixa
        @ 040,037 Get cCaixa                    WHEN .F. Size 025,010
        @ 040,065 Get cAgencia                  WHEN .F. Size 025,010
        @ 040,093 Get cNomeCaixa                WHEN .F. Size 113,010
        Kx261SetMoeda(cAgencia,@nMoeda)
ENDCASE
      

@ 056,007 Say STR010 Size 028,008 // Cod Numerario
@ 055,037 Get cCodNum    F3 "24" VALID Existe(2) WHEN .F. Size 025,010
@ 055,065 Get cNomeNum                            WHEN .F. Size 142,010

@ 071,007 Say STR012 Size 028,008  // Motivo da Sangria	
@ 070,037 Get cCodMot    F3 "K2" VALID Existe(3) WHEN .F. Size 025,010
@ 070,065 Get cNomeMot                           WHEN .F. Size 142,010

@ 085,007 Say STR013 Size 042,008  // Data da Sangria
@ 085,037 Get dDataSang  VALID (Existe(4) .AND. NaoVazio()) WHEN .F.Size 059,010
                
@ 085,120 Say STR011 Size 28,8  // Valor
@ 085,149 Get nValor     PICTURE PesqPict("SE5","E5_VALOR",15,nMoeda) VALID Existe(5,nMoeda) WHEN .F. Size 061,010

@ 104,150 BMPButton Type 1 Action IIF(Val_Tot(),(lOpcao := .T.,lTela:=.T.,oDlg:End()), )

If "KEXAA30" $ _cFunName
	@ 104,180 BMPButton Type 2 Action (lRetorno := .F.,oDlg:End())
Endif

@ 104,150 BMPButton Type 1 Action (lRetorno := .T.,oDlg:End())

Activate Dialog oDlg centered

RETURN(lRetorno)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx261Sang |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de sangria simplificada                             |
+----------+------------------------------------------------------------|
|Funcao    | Rotina de digitacao de informacoes de sangria de forma     |
|          | simplificada.                                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Alteracao | Marcelo L. Hruschka - 07/03/2002                           |
|          | Bloqueia a digitacao do valor da sangria caso parametro    |
|          | _lCkValor for .F. (Falso)                                  |
|          |                                                            |
|Alteracao | Fabio Fongaro - 19/07/05 - Bops 083660                     |
|          | Verifica se a chamada foi feita pelo KRMSATALHO            |
|          |                                                            |
|Alteracao | Danilo Calil  - 14/02/06 - Bops 092841                     |
|          | Na venda, caso seja necessário realizar Sangria			|
|		   | para cliente padrão e estando saldo do caixa em zero		|
|		   | forca a sangria no SE5										|
+-----------------------------------------------------------------------+

*/
Function Kx261Sang(nVr,_lCkValor,_cVCaixa,_cVAgCx,_lVGrava,_lVDados,;
_cVForma,_cVNomFor,_cVCodMot,_cVNomMot,_dVData,_lVCompl)

Local nMoeda  := 1
Local _cSangria := ""

Local _lAtalho   := KProcName("Sangria")
Local _lCaptacao := KProcName("Captacao")
Local _cFunName  := ALLTRIM(Upper(FunName()))
Local cCliente   := SA1->A1_COD 		// Armazena o codigo do Cliente
Local cLojaCli	 := SA1->A1_LOJA		// Armazena a loja do Cliente
Local nSldCaixa  := 0          			// Saldo do Caixa corrente
Local cVerCaixa	 						// Codigo do Caixa corrente
Local cVerAgencia						// Agencia do Caixa corrente


// Verifica se foi chamado pelo KRMSATALHO 
_cFunName := IIf(_lAtalho,"KEXA260",_cFunName)
_cFunName := IIf(_lCaptacao,"KEXA010",_cFunName)


//Local nVr   
PRIVATE cCaixa, cNomeCaixa, cCodNum, cNomeNum, cCodMot, cNomeMot, cAgencia
PRIVATE lOpcao := .F.
PRIVATE nDoc
PRIVATE dDataSang
Private nValor := nVr
Private lTela  := .f.

If _lCkValor == NIL
   _lCkValor := .T.
Endif   

If _lVDados == NIL
	_lVDados := .T.
EndIf

If _lVCompl == NIL
	_lVCompl := .T.
EndIf

If _lVGrava == NIL
	_lVGrava := .T.
EndIf

nOp       := 2
If _cVCaixa == NIL
	cCaixa    := CriaVar("A6_COD")
	cNomeCx   := CriaVar("A6_NOME")
	cCodNum   := CriaVar("X5_CHAVE")
	cNomeNum  := CriaVar("X5_DESCRI")
	cCodMot   := CriaVar("X5_CHAVE")
	cNomeMot  := CriaVar("X5_DESCRI")
	dDataSang := dDataBase
Else
	cCaixa    := _cVCaixa
	cAgencia  := _cVAgCx
	cCodNum   := _cVForma
	cNomeNum  := _cVNomFor
	cCodMot   := _cVCodMot
	cNomeMot  := _cVNomMot
	dDataSang := _dVData
	Existe(1)
EndIf	

If _cFunName $("LOJA020|LOJA010|LOJA220|LOJA021")
	cCaixa 	:= xNumCaixa()         
	cCodnum 	:= GetMv("MV_SIMB1")
Endif

//Verificar se permite informar a sangria
_cSangria     := SubStr(cStrAcesso,5,1)

If	_cSangria == "N"
	MsgInfo(OemToAnsi(STR030),OemToAnsi(STR029))	//"Usuario sem permissao informar troco." ### "Atencao!"	
	Return(.F.)
ElseIf _cSangria == "X" 
	If !KSenhaU(STR031,.T.)	//"E necessario informar a senha do superior do caixa"
		Return()		
	EndIf 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao para ver se ‚ caixa, se est  aberto, etc... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Lj220ChkVenda()
	Return()
Endif

If FunName() $ "LOJA010|LOJA220"
	
	cVerCaixa	 := SA6->A6_COD			// Codigo do Caixa corrente
	cVerAgencia	 := SA6->A6_AGENCIA 	// Agencia do Caixa corrente

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o Saldo do Caixa atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nSldCaixa := KSldCaixa(cVerCaixa, cVerAgencia, dDataSang, cCodNum) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso haja alguma Sangria a ser feita para o Cliente Padrão,³
	//³e não tenha saldo em Caixa, mesmo assim gera o SE5         ³
	//³como Sangria.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nSldCaixa < nValor .AND. SuperGetMV("MV_CLIPAD") == cCliente	 .AND. SuperGetMV("MV_LOJAPAD") == cLojaCli
			//"O Saldo do seu Caixa é inferior ao Valor da Devolução."
			//" Não poderá ser gerada uma Nota de Crédito para Cliente Padrão, por isso, será realizada uma Sangria."		
			//"Posteriormente, realize uma entrada de Troco acessando a rotina Atualizações->Trans.Finanças->Movimento Bancário, opção Receber, com o valor de: "		
			MsgAlert(STR033+STR034+Chr(10)+Chr(10)+STR035+Transform(nValor,"@E 999,999,999.99"))
			//ÚÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera o SE5³
			//ÀÄÄÄÄÄÄÄÄÄÄÙ
			Grava261(	cVerCaixa,cCodNum,nValor,cCodMot,;
						dDataBase,dDataSang)
			Return .T.
    EndIf
EndIf
@ 196,285 To 437,736 Dialog oDlg Title STR005  //"Sangria Simplificada do Caixa"                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
@ 001,003 To 027,220
	
@ 030,003 To 101,220 Title STR006 //" Informacoes de sangria "
@ 007,007 Say STR007 Size 210,8   //"Esta rotina possibilita ao usuario informar os valores obtidos em caixa apos a sangria"
@ 015,007 Say STR008 Size 199,8   //"de forma simplificada. Informe os dados abaixo e clique OK."                                                                                                                                                                                                                                                                                                                                                                                                                                     

DO CASE
   CASE cPaisLoc == "BRA"
        @ 041,007 Say STR009 Size 029,008 // Cod.Caixa
        @ 040,037 Get cCaixa     F3 "K20"       VALID Existe(1)                 WHEN _lVDados Size 025,010
        @ 040,065 Get cNomeCaixa                                                WHEN .F. Size 142,010

   OTHERWISE //	Chile - Mexico - Venezuela - Tratamento para Multi Moeda - Kelly Christine.
        @ 041,007 Say STR009 Size 029,008 // Cod.Caixa
        @ 040,037 Get cCaixa            F3 "SA6"        VALID   (ExistCpo("SA6") .AND. Existe(6))       WHEN _lVDados Size 025,010
        @ 040,065 Get cAgencia          PICTURE PesqPict("SA6","A6_AGENCIA");
                  VALID Existe(1) .AND. Kx261SetMoeda(cAgencia,@nMoeda)   WHEN _lVDados Size 035,010
        @ 040,103 Get cNomeCaixa    WHEN .F. Size 103,010
ENDCASE

@ 056,007 Say STR010 Size 028,008 // Cod Numerario
@ 055,037 Get cCodNum    F3 "24" VALID Existe(2) WHEN _lVCompl Size 025,010
@ 055,065 Get cNomeNum                           WHEN .F. Size 142,010

@ 071,007 Say STR012 Size 028,008  // Motivo da Sangria
@ 070,037 Get cCodMot    F3 "K2" VALID Existe(3) WHEN .T. Size 025,010
@ 070,065 Get cNomeMot                           WHEN .F. Size 142,010

@ 085,007 Say STR013 Size 042,008  // Data da Sangria
@ 085,037 Get dDataSang  VALID (Existe(4) .AND. NAOVAZIO()) WHEN _lVDados Size 059,010
              
@ 085,120 Say STR011 Size 28,8  // Valor
@ 085,149 Get nValor     PICTURE PesqPict("SE5","E5_VALOR",15,nMoeda) VALID Existe(5,nMoeda) WHEN _lCkValor Size 061,010

@ 104,150 BMPButton Type 1 Action IIF(Val_Tot(),(lOpcao := .T.,lTela:=.T.,oDlg:End()), )

If !(_cFunName $("LOJA020|LOJA010|LOJA220|LOJA021|KEXA401") .AND. GetMv("MV_CLIPAD") == cCliente)
	// Forca a Sangria para Cliente Padrao! - Kelly.
	@ 104,180 BMPButton Type 2 Action (lOpcao := .F.,lTela:=.T.,oDlg:End())
Endif

Activate Dialog oDlg centered valid lTela

IF lOpcao .AND. nValor > 0
	
	If _lVGrava
		Grava261(cCaixa,cCodNum,nValor,cCodMot,dDataBase,dDataSang)
	EndIf
	
	nVr := nValor
	_cVForma  := cCodNum
	_cVNomFor := cNomeNum
	_cVCodMot := cCodMot
	_cVNomMot := cNomeMot
	
ENDIF

Return(lOpcao)


Static Function Val_Tot
IF !(EXISTE(1) .AND. EXISTE(6) .AND. EXISTE(2) .AND. EXISTE(3) .AND. EXISTE(4) .AND. EXISTE(5))
   Return (.f.)
Endif                
Return(.t.)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Existe   |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de sangria simplificada                             |
+----------+------------------------------------------------------------|
|Funcao    | Rotina de digitacao de informacoes de sangria de forma     |
|          | simplificada.                                              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------|
|Alteracao | Fabio Fongaro - 19/07/05 - Bops 083660                     |
|          | Verifica se a chamada foi feita pelo KRMSATALHO            |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Existe(nCon,nMoeda)

LOCAL lRet    :=  .F.
LOCAL nSldAtu :=   0
LOCAL nMoedaPict  := IIf(ValType(nMoeda)=="N",nMoeda,1)

Local _lAtalho   := KProcName("Sangria")
Local _lCaptacao := KProcName("Captacao")
Local _cFunName  := ALLTRIM(Upper(FunName()))          

// Verifica se foi chamado pelo KRMSATALHO 
_cFunName := IIf(_lAtalho,"KEXA260",_cFunName)
_cFunName := IIf(_lCaptacao,"KEXA010",_cFunName)

IF nCon == 1

   DO CASE
      CASE cPaisLoc == "BRA"
           DbSelectArea("SA6")
           dbSetOrder(1)
           IF !MsSeek(xFilial("SA6")+cCaixa)
              RETURN(lRet)
           ENDIF

           IF ALLTRIM(SA6->A6_AGENCIA) # "." .OR. ALLTRIM(SA6->A6_NUMCON) # "."
              MSGBOX(STR014, STR015, "ALERT")
              RETURN(lRet)
           ENDIF

      OTHERWISE     //      Localizacao Chile - Mexico - Venezuela - Kelly Christine
                    //      A Moeda utilizada fica gravada no campo A6_AGENCIA.
           DbSelectArea("SA6")
           dbSetOrder(1)
    	   IF !MsSeek(xFilial("SA6")+cCaixa+cAgencia)
              HELP(" ",1,"REGNOIS")
              RETURN(lRet)
           ENDIF 
	
           IF ALLTRIM(SA6->A6_NUMCON) # "."
              MSGBOX(STR014, STR015, "ALERT")
              RETURN(lRet)
           ENDIF
   ENDCASE
   
   IF EMPTY(SA6->A6_DATAABR)
      MSGBOX(STR020, STR015, "ALERT")
   	RETURN(lRet)
   ENDIF
   cNomeCaixa := SA6->A6_NOME
	cAgencia	  := SA6->A6_AGENCIA
   lRet       := .T.

ELSEIF nCon == 2

   DbSelectArea("SX5")
   dbSetOrder(1)
   IF !MsSeek(xFilial("SX5")+"24"+cCodNum)
      RETURN(lRet)
   ENDIF
   cNomeNum   := X5Descri()		//SX5->X5_DESCRI

   if ALLTRIM(cCodNum) $ "CS|DP|CR"
      lRet    := .F.
   Else
      lRet    := .T.
   Endif

ELSEIF nCon == 3
   DbSelectArea("SX5")
   dbSetOrder(1)
   IF !MsSeek(xFilial("SX5")+"K2"+cCodMot)
      RETURN(lRet)
   ENDIF
   cNomeMot   := X5Descri()		//SX5->X5_DESCRI
   lRet       := .T.

ELSEIF nCon == 4
   IF DTOS(dDataSang) <> DTOS(SA6->A6_DATAABR)
      MSGBOX(STR021, STR015, "ALERT")
   	RETURN(lRet)
   ENDIF
   lRet       := .T.

ELSEIF nCon == 5

	nSldAtu := KSldCaixa(cCaixa, cAgencia, dDataSang, cCodNum) 
	//Se o valor for negativo nao deixa fazer a sangria
	If nSldAtu < 0
		nSldAtu := 0		
	EndIf
	IF nValor > nSldAtu
		MSGBOX(STR022+GETMV("MV_SIMB1")+TRANSFORM(nSldAtu,PesqPict("SE5","E5_VALOR",15,nMoedaPict)), STR015)  //"@E 9999,999,999.99"
		RETURN(lRet)
	ENDIF 

	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
      IF _cFunName $("KEXA010")
         If nValor > PA1->PA1_SINAL
       		//#DEFINE STR024  "O valor da Sangria esta Incorreto..Ultrapassa o valor do Sinal"
            MsgInfo(STR024)
            RETURN(lRet)
         Endif
      Endif
   	EndIf
   
   	lRet       := .T.

ELSEIF nCon == 6

   DO CASE
      CASE cPaisLoc	<>	"BRA"	//Chile - Mexico - Venezuela
           cAgencia := "   "    //      No Caso do Chile, aqui e' gravada a Moeda do Caixa
           DbSelectArea("SA6")

           If !Eof() .AND. !Bof()       //      O Registro ja esta posicionado
              cAgencia := SA6->A6_AGENCIA
           ENDIF
   ENDCASE
   lRet       := .T.

ENDIF

RETURN(lRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Kx261Can  ³ Autor ³ Wagner Xavier 		³ Data ³ 30/04/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cancela Movimento de Caixa								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³FA100Canc()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA100													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Kx261Can(cAlias, nReg, nOpc)

Local nOpcA,lExiste:=.F.
Local aAC := {OemToAnsi("Abandona"),OemToAnsi("Confirma")}	// "Abandona"###"Confirma"
Local lPadrao,cPadrao,nHdlPrv:=0,nTotal:=0
Local lMostra,lAglutina
Local cSinal := Iif(SE5->E5_RECPAG=="P","+","-")
Local lMovBco := .T.
Local lFa100CAN := ExistBlock("FA100CAN")
Local lFa100CA2 := ExistBlock("FA100CA2")
Local lRet := .T.
Local oDlg,i,bCampo
Local _cSangria := ""

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Monta a entrada de dados do arquivo 						    ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0]

While .T.

	DbSelectArea( "SE5" )
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Envia para processamento dos Gets			 ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpcA:=0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se data do movimento n„o ‚ menor que data limite de ³
	//³ movimentacao no financeiro    										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !DtMovFin(SE5->E5_DATA)
		Exit
	Endif

	IF E5_SITUACA = "C"
//		Help(" ",1,"JA-CANCEL")
		MsgInfo(OemToAnsi(STR028),OemToAnsi(STR029))	//"Esta sangria ja esta estornada." ### "Atencao!"
		Exit
	End
    /*
	If !Empty(SE5->E5_TIPODOC)
		If SE5->E5_TIPODOC<>"CD"
			Help ( " ", 1, "FA100BAIXA" )
			Exit
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se tem titulo CH ligado … mov. Bancaria ³
			//³ e se o mesmo pode ser Apagado.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If E5_RECPAG="P" .AND. E5_MOEDA $ "C1şC2şC3şC4şC5"
				DbSelectArea("SE2")
				DbSetOrder(1)
				If MsSeek(SE5->E5_FILIAL + SE5->E5_PREFIXO + SE5->E5_NUMERO + ;
						SE5->E5_PARCELA + SE5->E5_TIPO) .AND. ;
						(SE2->E2_FORNECE + SE2->E2_LOJA == SE5->E5_CLIFOR + SE5->E5_LOJA)
					If SE2->E2_SALDO <> SE2->E2_VALOR
						Help(" ",1,"FA100CANCH")
						Return
					Endif
				Endif
			Endif
		EndIf
	EndIf */
	IF !SoftLock( "SE5")
		Return
	EndIf 
	DbSelectArea( "SE5" )
	nOpcA:=1
	bCampo := {|nCPO| Field(nCPO) }
	FOR i := 1 TO FCount()
		M->&(EVAL(bCampo,i)) := FieldGet(i)
	NEXT i


   /*
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	EnChoice( cAlias, nReg, nOpc, ,"AC",OemToAnsi("Quanto ao cancelamento?"))
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()})
   */



   If !(alltrim(SE5->E5_TIPODOC) $ "SG")
		//#DEFINE STR025  "Este Lancamento nao e uma Sangria portando nao pode ser estornado"
      MsgInfo( STR025)
      return(.f.) 
   Endif
   

   IF DTOS(SE5->E5_DATA) <> DTOS(SA6->A6_DATAABR)
      MSGBOX(STR030, STR015, "ALERT")
     	Return(.F.)
   ENDIF

   
   nOpca := 2
	//DEFINE STR026  "Confirma o estorno desta sangria"
   lRet:=MsgYesNo( STR026)


	IF nOpcA == 2  .AND. lRet

		//Verificar se permite informar a sangria
		_cSangria     := SubStr(cStrAcesso,5,1)
		
		If	_cSangria == "N"
			MsgInfo(OemToAnsi(STR030),OemToAnsi(STR029))	//"Usuario sem permissao informar troco." ### "Atencao!"	
			Return(.F.)
		ElseIf _cSangria == "X" 
			If !KSenhaU(STR031,.T.)	//"E necessario informar a senha do superior do caixa"
				Return()		
			EndIf 
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto Entrada para confirmacao da exclusao			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFa100Ca2
			lRet := Execblock("FA100CA2",.f.,.f.)
		Endif

		If !lREt
			Return
		EndIf

		Begin Transaction
			DbSelectArea( "SED" )
			MsSeek( cFilial + SE5->E5_NATUREZ )
			DbSelectArea("SA6")
			MsSeek(cFilial+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA)

			IF SE5->E5_VENCTO > SE5->E5_DATA
				lMovBco := .f.
			ElseIf SE5->E5_MOEDA$"C1/C2/C3/C4/C5".AND.;
					(Empty(SE5->E5_NUMCHEQ) .OR. Substr(SE5->E5_NUMCHEQ,1,1)=="*")
				lMovbco := .f.
			Endif

			If lMovbco
				AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,cSinal)
			EndIf

			DbSelectArea( "SE5" )
			Reclock("SE5")
			SE5->E5_SITUACAO := "C"     //Cancelado
			DbSelectArea( "SE5" )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancela o Novo Cheque emitido										  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF E5_RECPAG="P" .AND. E5_MOEDA $ "C1şC2şC3şC4şC5"
				fA100CanCh()
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa ponto de entrada         						  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFa100Can
				Execblock("FA100CAN",.f.,.f.)
			Endif
			If SE5->E5_RATEIO == "S"
				cPadrao := Iif(SE5->E5_RECPAG=="R","517","516")
			Else
				cPadrao := IIF ( E5_RECPAG="P","564","565" )
			End

			IF cPadrao $ "516/517"
				cArq := fa050rate( cPadrao , "FINA100" ,"E",@nHdlPrv,@cArquivo)
				If !Empty(cArquivo)
					cA100Incl(cArquivo,nHdlPrv,3,cLote,.T.,.F.)
				End
			Else
				*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				*³Lan‡amento Contabil																 ³
				*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lPadrao:=VerPadrao(cPadrao)
				IF lPadrao .AND. SubStr(SE5->E5_LA,1,1) == "S"
					nHdlPrv:=HeadProva(cLote,"FINA100",Substr(cUsuario,7,6),@cArquivo)
					nTotal+=DetProva(nHdlPrv,cPadrao,"FINA100",cLote)
					RodaProva(nHdlPrv,nTotal)
					lAglutina:=Iif(mv_par01==1,.t.,.f.)
					lMostra  :=Iif(mv_par02==1,.t.,.f.)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Envia para Lancamento Contabil 							  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cA100Incl(cArquivo,nHdlPrv,3,cLote,lMostra,lAglutina)
				End
			End
		End Transaction
		// Para Estorno de Sangria, imprime-se na ECF um Cupom Nao Fiscal referente a
		// Suprimento (Troco). - Kelly.
	  
		KEXF120(SE5->E5_BANCO, SE5->E5_BANCO, SE5->E5_CONTA,,,,;
			"TR",,SE5->E5_VALOR,,,STR027,,,.T.)
	    	    		
	Else
		MsUnlock( )
	End
	Exit
End

DbSelectArea( cAlias )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Grava261  ºAutor  ³Ronaldo Ricardo     º Data ³  06/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina criada para gravar os dados da sangria. Foi criada  º±±
±±º          ³ para tambem ser chamada pelo assistente de fechto (KEXAA30)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS.                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Grava261(cCaixa,cCodNum,nValor,cCodMot,dDataBase,dDataSang)

DbSelectArea("SE5")
RecLock("SE5",.T.)
SE5->E5_FILIAL  	:= xFilial("SE5")
SE5->E5_TIPODOC 	:= "SG"
SE5->E5_DATA    	:= dDataSang
SE5->E5_TIPO		:=	cCodNum

DO CASE
	CASE cPaisLoc == "BRA"
		SE5->E5_MOEDA := cCodNum
		
	OTHERWISE     //      Chile - Mexico - Venezuela - Multi Moeda
		SE5->E5_MOEDA := "0" + AllTrim(Str(SA6->A6_MOEDA))
ENDCASE

// Atencao: NO SA6 o campo A6_MOEDA e Numerico de 2
// 			NO SE5 o campo E5_MOEDA e Caracter de 2
SE5->E5_VALOR   	:= nValor
SE5->E5_NATUREZ 	:= STR023			//"SANGRIA"
SE5->E5_BANCO   	:= cCaixa
SE5->E5_AGENCIA 	:= SA6->A6_AGENCIA
SE5->E5_CONTA   	:= SA6->A6_NUMCON
SE5->E5_VENCTO  	:= dDataSang
SE5->E5_RECPAG  	:= "P"
SE5->E5_DTDIGIT 	:= dDataBase
SE5->E5_RATEIO  	:= "N"
SE5->E5_DTDISPO 	:= dDataSang
SE5->E5_SITUACA 	:= ""
SE5->E5_MOTSANG 	:= cCodMot
MsUnLock()

AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"-")

		KEXF120(cCaixa, SA6->A6_AGENCIA, SA6->A6_NUMCON,,,,;
			   "SG",,nValor,,,STR023,,,.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kx261SetMoºAutor  ³Fernando Machima    º Data ³  20/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Setar a moeda de acordo com o banco(Caixa) selecionado     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS.                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx261SetMoeda(cAgencia,nMoeda)

Local _nX

If AllTrim(cAgencia) == "."
   nMoeda  := 1
Else
   For _nX := 2 to MoedFin()
      If GetMV("MV_SIMB"+Str(_nX,1)) == cAgencia
         nMoeda  := _nX
         Exit
      EndIf
   Next _nX
EndIf   

Return .T.
#INCLUDE "RwMake.ch"
#INCLUDE "KEXR270.CH"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR270  |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao padronizada de boletos bancarios                 |
+----------+------------------------------------------------------------|
|Funcao    | Imprimir o boleto bancario configurado pelo usuario        |
|          | via configurador KEXA270                                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : ti1469 Paulo Felix             Data Solicit: 22/09/2000  |
|Solicitante : Anderson Gusmon                                          |
|Alteracoes  : Atualizacao para a 5.08                                  |
|                                                                       |
|Autor       : TI1584 Mauricio Canalle        Data Solicit: 10/04/2001  |
|Solicitante : Leandro Degaspari                                        |
|Alteracoes  : Implementacao e tratamento do parametro 05/06 para com-  |
|templar multi-moedas e conversao de moedas                             |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR270()
//+--------------------------------------------------------------+
//| Variaveis utilizadas para parametros                         |
//| mv_par01             // Do Boleto                            |
//| mv_par02             // Ate o Boleto                         |
//| mv_par03             // Da Serie                             |
//| mv_par04             // Modelo de boleto                     |
//| mv_par05             // Moedas                               |
//| mv_par06             // Outras Moedas                        |
//+--------------------------------------------------------------+

PRIVATE CbTxt, CbCont, tamanho, titulo, cDesc1, cDesc2, cDesc3, cNatureza
PRIVATE cString, wnrel, nomeprog, cPerg
PRIVATE nLastKey, nLin, nOrdem, nTamNf, limite
PRIVATE lContinua
PRIVATE aReturn

CbTxt     := ""
CbCont    := ""
tamanho   := "P"
titulo    := STR0001
cDesc1    := STR0002 // "Este programa emite Boleto Bancario configurado"
cDesc2    := STR0003 // "pelo usuario no Configurador de Boletos."
cDesc3    := ""
cNatureza := ""
cString   := "SE1"
wnrel     := "KEXR270"
nomeprog  := "KEXR270"
cPerg     := "KEX270"
limite    := 220
nLastKey  := 0
nLin      := 0
nOrdem    := 0
nTamNf    := 32
lContinua := .T.
aReturn   :=  {STR0004, 1,STR0005, 1, 2, 1, "",1 }

//+-------------------------------------------------------------+
//| Verifica as perguntas selecionadas                          |
//+-------------------------------------------------------------+
CriaSXB()
CriaPerg()
pergunte(cPerg,.F.)

//+-------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                       |
//+-------------------------------------------------------------+
ChkFile("SE1",.F.)
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

RptStatus({|| KX270PROC()})
Return

/*
+----------+----------+----------------------------+--------------------+
|Programa  |KX270PROC |Autor  TI1469 - Paulo Felix | Data    18/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Processamento de impressao do boleto bancario              |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX270PROC()
PRIVATE xNBoleto, xDtEmis, xDtVenc, xTotBol,  xCodCliente,  xLoja
PRIVATE xNomeCli, xEnder, xBairro, xCEP, xCidade, xUF, xCGC, xTipo, xEspeci, xDataBa
Private nMoeda := IIf(cPaisLoc <> "BRA",mv_par05,1) //CHILE - MEXICO - VENEZUELA                           
If cPaisLoc <> "BRA"		//CHILE - MEXICO - VENEZUELA
   Private nDecs := GetMv("MV_CENT"+(IIF(mv_par05>1,STR(mv_par05,1),""))) 
Else
   Private nDecs := GetMv("MV_CENT")
EndIf	

//
// Guarda Empresa que esta sendo emitido nota fiscal
//

dbSelectArea("SE1")
dbSetOrder(1)
dbSeek(xFilial("SE1") + mv_par03 + mv_par01,.T.)

While !EOF() .and. SE1->E1_FILIAL == xFILIAL("SE1");
		.and. SE1->E1_NUM  <= mv_par02 ;
		.and. SE1->E1_PREFIXO == mv_par03 ;
		.and. lContinua      == .T.

	If lAbortPrint
		@ 00,01 PSAY STR0006 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	Endif
                                                  
    If cPaisLoc <> "BRA"		//Ser for diferente do Brasil CHILE - MEXICO - VENEZUELA
       If mv_par06 == 2  //Opcao de Nao Imprimir titulos em moeda diferente de mv_par05(nMoeda)
          If SE1->E1_MOEDA != nMoeda
             SE1->(DbSkip())
             Loop
          EndIf
       EndIf    
    Endif   
	
   If SE1->E1_SALDO == 0
      dbSkip()
      LOOP
   Endif
   nLinIni:=nLin
	
	//
	// Passa a recuperar os dados do arquivo de contas a receber
	//
	xNBoleto    := SE1->E1_PREFIXO + "/" + SE1->E1_NUM + IIF(!EMPTY(SE1->E1_PARCELA),"/" + SE1->E1_PARCELA,"") // Numero
	xDtEmis     := SE1->E1_EMISSAO         // Data de Emissao
	xDtVenc     := SE1->E1_VENCTO          // Data de Vencimento
	xTotBol     := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,nDecs+1) // Valor Total da Duplicata
	xCodCliente := SE1->E1_CLIENTE         // Codigo do Cliente
	xLoja       := SE1->E1_LOJA            // Loja do Cliente
 	xTipo       := SE1->E1_TIPO				 // Tipo do Documento
 	xEspeci     := GETMV("MV_SIMB1")
 	xDataBa     := dDataBase
 	
	dbSelectArea("SA1")                   // Cadastro de Clientes
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+xCodCliente+xLoja)
	
	xNomeCli    := SA1->A1_NOME               // Nome
	xEnder      := SA1->A1_END                // Endereco
	xBairro     := SA1->A1_BAIRRO             // Bairro
	xCEP        := SA1->A1_CEP                // CEP
	xCidade     := SA1->A1_MUN                // Municipio
	xUF         := SA1->A1_EST                // Estado
	xCGC        := SA1->A1_CGC                // CGC
	
	Kx270Imp()

   //
   // Marca posicionamento do cursor para primeira linha e coluna
   //
	SetPrc(0,0)
	
	dbSelectArea("SE1")
	dbSkip()
End

//+--------------------------------------------------------------+
//| Fechamento do Programa da Nota Fiscal                        |
//+--------------------------------------------------------------+

dbCommitAll()
SetPrc(0,0)

dbSelectArea("SE1")
dbSetOrder(1)
Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX270IMP |Autor  TI1469 - Paulo Felix | Data    18/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao de detalhes                                      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function KX270IMP()
PRIVATE cDados, cPicture, cVariavel, cCampo
PRIVATE nFor, nLinha, nColuna              

dbSelectArea("PC2")
dbSetOrder(2)
dbSeek(xFilial("PC2")+ mv_par04)
nFor := 1

WHILE !EOF() .AND. PC2_COD == mv_par04

   //
   // Recupera linha e coluna do arquivo de configuracao
   //
   nLinha    := VAL(PC2->PC2_LINHA)
   nColuna   := VAL(PC2->PC2_COLUNA)
   cCampo    := ALLTRIM(PC2->PC2_CAMPO)
   cVariavel := ALLTRIM(PC2->PC2_VAR)

   //
   // Despreza Impressao caso o parametro seja 0
   //
   IF nLinha == 0 .AND. nColuna == 0
      dbSelectArea("PC2")
      dbSkip()
      nFor++
      LOOP
   ENDIF
   //
   // Executa a rotina de checagem de dados e picture
   //   
   Kx270Var()

   //
   // Imprime a mensagem
   
   @ nLinha, nColuna PSAY cDados

   dbSelectArea("PC2")
   dbSkip()
   nFor++
END

RETURN	

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KX270VAR |Autor  TI1469 - Paulo Felix | Data    18/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Verificacao de picture e dados                             |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION KX270VAR()
LOCAL cCampoP
LOCAL aSvArea

aSvArea := GetArea()

//
// Busca no SX3 a picture do campo a ser impresso
//

If cCampo = "E1_VALOR"  // Campo valor utiliza picture especifica conforme a moeda
   cPicture := PesqPict("SE1","E1_VALOR",,nMoeda)     
Else
   dbSelectArea("SX3")
   dbSetOrder(2)
   dbSeek(cCampo)

   cPicture := IIF(!EMPTY(SX3->X3_PICTURE), SX3->X3_PICTURE, "@!")
Endif   

//
// Caso seja campo de mensagem, busca a mensagem no PC2
//
IF cCampo == "PC2_MENSAG"
   cDados   := PC2->PC2_MENSAG
ELSE
   cDados   := TRANSFORM(&(cVariavel), cPicture)
ENDIF

If Len(cDados) > Val(PC2->PC2_TAM)
	cDados := SubStr(cDados,1,Val(PC2->PC2_TAM))
EndIf

RestArea(aSvArea)

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaPerg |Autor  TI1469 - Paulo Felix | Data    02/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Atualizacao de perguntas SX1                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function CriaPerg()
LOCAL nFor1, nFor2
LOCAL aPerg

aPerg := { }

AADD(aPerg,{cPerg,"01",STR0007,STR0007,STR0007,"MV_CH1","C",TamSX3("E1_NUM")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SE1",""})  // Titulo Inicial
AADD(aPerg,{cPerg,"02",STR0008,STR0008,STR0008,"MV_CH2","C",TamSX3("E1_NUM")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SE1",""})  // Titulo Final
AADD(aPerg,{cPerg,"03",STR0009,STR0009,STR0009,"MV_CH3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) // Serie
AADD(aPerg,{cPerg,"04",STR0010,STR0010,STR0010,"MV_CH4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","PC1",""}) // Modelo de Boleto

If cPaisLoc <> "BRA"  //CHILE - MEXICO - VENEZUELA
   AADD(aPerg,{cPerg,"05",OemToAnsi(STR0023),OemToAnsi(STR0023),OemToAnsi(STR0023),"MV_CH5","N",2,0,1,"C","","mv_par05",OemToAnsi(STR0025),OemToAnsi(STR0025),OemToAnsi(STR0025),"","",OemToAnsi(STR0026),OemToAnsi(STR0026),OemToAnsi(STR0026),"","",OemToAnsi(STR0027),OemToAnsi(STR0027),OemToAnsi(STR0027),"","",OemToAnsi(STR0028),OemToAnsi(STR0028),OemToAnsi(STR0028),"","",OemToAnsi(STR0029),OemToAnsi(STR0029),OemToAnsi(STR0029),"","",""}) // Moedas
   AADD(aPerg,{cPerg,"06",OemToAnsi(STR0024),OemToAnsi(STR0024),OemToAnsi(STR0024), "MV_CH6","N",1,0,1,"C","","mv_par06",OemToAnsi(STR0030),OemToAnsi(STR0030),OemToAnsi(STR0030),"","",OemToAnsi(STR0031),OemToAnsi(STR0031),OemToAnsi(STR0031),"","","","","","","","","","","","","","","","","",""})  // Outras Moedas
Endif   
   
ValidPerg(aPerg,cPerg)

RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaSXB  |Autor  Marcelo Almeida      | Data    07/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Criar consulta padronizada no SXB                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function CriaSXB()
Local aRegs := {}         
Local cSXB	:= "SE1" 
Local i
Local j

aArea := GetArea()

aAdd(aRegs,{cSXB,"1","01","DB",STR0011,STR0011,STR0011,"SE1"})          // Base de Dados
aAdd(aRegs,{cSXB,"2","01","01",STR0012,STR0012,STR0012,""})             // Indice
aAdd(aRegs,{cSXB,"4","01","01",STR0013,STR0013,STR0013,"E1_PREFIXO"})   // Campos
aAdd(aRegs,{cSXB,"4","01","02",STR0014,STR0014,STR0014,"E1_NUM"})
aAdd(aRegs,{cSXB,"4","01","02",STR0015,STR0015,STR0015,"E1_PARCELA"})
aAdd(aRegs,{cSXB,"4","01","02",STR0016,STR0016,STR0016,"E1_CLIENTE"})
aAdd(aRegs,{cSXB,"5","01","01",STR0017,STR0017,STR0017,"E1_NUM"})       // Retorno

dbSelectArea("SXB")
If !dbSeek(cSXB)
   For i:=1 to Len(aRegs)
       RecLock("SXB",.T.)
       For j:=1 to FCount()
           If j <= Len(aRegs[i])
              FieldPut(j,aRegs[i,j])
           Endif
       Next
       MsUnlock()
   Next
Endif

aRegs := { }
cSXB	:= "PC1"

aAdd(aRegs,{cSXB,"1","01","DB",STR0018,STR0018,STR0018,"PC1"})          // Base de Dados
aAdd(aRegs,{cSXB,"2","01","01",STR0019,STR0019,STR0019,""})             // Indice
aAdd(aRegs,{cSXB,"4","01","01",STR0020,STR0020,STR0020,"PC1_CODIGO"})   // Campos
aAdd(aRegs,{cSXB,"4","01","02",STR0021,STR0021,STR0021,"PC1_NOME"})
aAdd(aRegs,{cSXB,"5","01","01",STR0022,STR0022,STR0022,"PC1_CODIGO"})       // Retorno

dbSelectArea("SXB")
If !dbSeek(cSXB)
   For i:=1 to Len(aRegs)
       RecLock("SXB",.T.)
       For j:=1 to FCount()
           If j <= Len(aRegs[i])
              FieldPut(j,aRegs[i,j])
           Endif
       Next
       MsUnlock()
   Next
Endif

RestArea(aArea)

RETURN()
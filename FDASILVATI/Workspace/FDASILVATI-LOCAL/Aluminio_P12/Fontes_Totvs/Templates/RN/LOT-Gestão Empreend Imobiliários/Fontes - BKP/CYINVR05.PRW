#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR05  º Autor ³ Ricardo Beraldo    º Data ³  17/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Composicao de Extrato do Contrato                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CYINVR05


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Composicao de Saldo de Contrato"
Local cPict         := ""
Local titulo       	:= "EXTRATO DE CONTRATO"
Local titulo2      	:= "EXTRATO DE CONTRATO"
Local nLin         	:= 80

Local Cabec1       	:=	"                      Data   Dias     Valor       Valor      Valor        Valor        Valor        Valor        Valor        Valor      Data       Valor        Saldo"
//						 XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
Local Cabec2       	:= 	"Par Tipo Parcela     Vencto  Atso   Principal     Juros    Correcao      Parcela     Desconto       Multa        Juros      CM Atraso    Pagto      Pagto       Parcela"
//						 XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
//                        1   5               21       30   35           48        58           71           84           97           120          133          146      155          168

Local imprime      	:= .T.
Local aOrd 			:= {}
Local lOk           := .T.

Private lEnd        := .F.
Private lAbortPrint := .F.
//Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "G"
Private nomeprog    := "CYINVR05" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "CYINVR05" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "LEB"

Private cPerg 		:= "INVR05"
Private _cEmpresa   := ""
Private _nSaldo		:= 0, _nResiduo := 0
Private aParcela 	:= {}
Private aTotParcela	:= {}
Private aLote 		:= {}
Private _cEmpreend 	:= ""
Private aResiduo    := {}

ValidPerg()

if pergunte(cPerg,.T.)

	titulo := titulo2 + ": " + mv_par01
	MsgRun("Calculando Parcelas.","Aguarde...",{||lOk := CalcParc()})
	
	If !lOk
		Return
	EndIf

	If mv_par02 == 1
		MsgRun("Calculando Residuo.","Aguarde...",{||aResiduo := T_MostraRes(.F.)})
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

	If nLastKey == 27
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey == 27
	   Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  28/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local _i := 0
//Local nOrdem, cQry
Local nIaRes, nI
Local Cabec3 :=	"Parc. Cnj  Tipo   Dt Base CM Indice    %     Res Mes    Res Acum  CM Res Ant  Dt CM"
//				 XXXX  XX XXXXXXXXX XXXXXXXXXX XXXXX XXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXX
//				 47    53 56        66         77    83      91         102        113        124

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   

// Filtra no LEB os contratos bloqueados

aTotParcela := {}

Aadd(aTotParcela,{	0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0})

For _i := 1 to Len(aParcela)

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If lAbortPrint
      	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio...                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      	Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
		nLin := 6
		@nLin,01 PSAY "Cliente...: " + SA1->A1_COD + " " + SA1->A1_LOJA + " - " + SA1->A1_NOME
		nLin += 1
		@nLin,01 PSAY "Empreend..: " + _cEmpreend
		@nLin,50 PSAY "Data Venda: " + DTOC(LEB->LEB_DTVEND)
		@nLin,80 PSAY "Vencto Residuo: " + DTOC(LF8->LF8_DTRESI)
		nLin += 2
		@nLin,01 PSAY Cabec1      	
		nLin += 1
		@nLin,01 PSAY Cabec2
		nLin += 1
//						 XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
//						 XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
//                        1   5               21       30   35           48        58           71           84           97           120          133          146      155          168
//                        1   5               21       30   35                     48           61           74           87           110          123          136      145          158
		@nLin,01 PSAY   "--- --------------- -------- ---- ------------ --------- ------------ ------------ ------------ ------------ ------------ ------------ -------- ------------ ------------"				

      	nLin := 12
   	Endif

	@nLin,01 PSAY aParcela[_i,01]
	@nLin,05 PSAY substr(aParcela[_i,02],1,15)
	@nLin,21 PSAY aParcela[_i,04]
	if aParcela[_i,15] > 0 
		if (dDataBase - aParcela[_i,04]) > 0
			@nLin,30 PSAY Transform((dDataBase - aParcela[_i,04]),"@E 9999")
		EndIf
	EndIf                          
	@nLin,035 PSAY Transform(aParcela[_i,06],"@E 9,999,999.99")
	@nLin,048 PSAY Transform(aParcela[_i,16],"@E 99,999.99")
	@nLin,058 PSAY Transform(aParcela[_i,07],"@E 9,999,999.99")
	@nLin,071 PSAY Transform(aParcela[_i,08],"@E 9,999,999.99")
	@nLin,084 PSAY Transform(aParcela[_i,11],"@E 9,999,999.99")
	@nLin,097 PSAY Transform(aParcela[_i,12],"@E 9,999,999.99")
	@nLin,110 PSAY Transform(aParcela[_i,13],"@E 9,999,999.99")
	@nLin,123 PSAY Transform(aParcela[_i,14],"@E 9,999,999.99")
	@nLin,136 PSAY aParcela[_i,10]
	@nLin,145 PSAY Transform(aParcela[_i,09],"@E 9,999,999.99")
	@nLin,158 PSAY Transform(aParcela[_i,15],"@E 9,999,999.99")

// "                      Data   Dias     Valor       Valor      Valor        Valor        Valor        Valor        Valor        Valor      Data       Valor        Saldo"
//  XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
// "Par Tipo Parcela     Vencto  Atso   Original      Juros    Correcao      Parcela     Desconto       Multa        Juros      CM Atraso    Pagto      Pagto       Parcela"
//  XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX 
//  1   5               21       30   35           48        58           71           84           97           120          133          146      155          168
//  1   5               21       30   35                     48           61           74           87           110          123          136      145          158

	aTotParcela[1,06] += aParcela[_i,06]
	aTotParcela[1,07] += aParcela[_i,07]
	aTotParcela[1,08] += aParcela[_i,08]
	aTotParcela[1,11] += aParcela[_i,11]
	aTotParcela[1,12] += aParcela[_i,12]
	aTotParcela[1,13] += aParcela[_i,13]
	aTotParcela[1,14] += aParcela[_i,14]
	aTotParcela[1,09] += aParcela[_i,09]
	aTotParcela[1,15] += aParcela[_i,15]
	aTotParcela[1,16] += aParcela[_i,16]
                                       
/*		01	"Parc.",;
		02	"Tipo",;
		03	"Vencto",;
		04	"Venc.Real",;
		05	"Status da Parcela",;
		06	"Vlr Base",;
		07	"Correcao",;
		08	"Vlr Parcela",;
		09	"Vlr Baixa",;
		10	"Data Baixa",;
		11	"Desconto",;
		12	"Multa",;
		13	"Mora",;
		14	"CM Atraso",;
		15	"Saldo"
		16  "Juros"
*/			

   	nLin += 1 // Avanca a linha de impressao
   	
Next

nLin += 1 // Avanca a linha de impressao


@nLin,035 PSAY "------------"
@nLin,048 PSAY "---------"
@nLin,058 PSAY "------------"
@nLin,071 PSAY "------------"
@nLin,084 PSAY "------------"
@nLin,097 PSAY "------------"
@nLin,110 PSAY "------------"
@nLin,123 PSAY "------------"
@nLin,145 PSAY "------------"
@nLin,158 PSAY "------------"

nLin += 1

@nLin,020 PSAY "TOTAL: " 
@nLin,035 PSAY Transform(aTotParcela[1,06],"@E 9,999,999.99")
@nLin,048 PSAY Transform(aTotParcela[1,16],"@E 99,999.99")
@nLin,058 PSAY Transform(aTotParcela[1,07],"@E 9,999,999.99")
@nLin,071 PSAY Transform(aTotParcela[1,08],"@E 9,999,999.99")
@nLin,084 PSAY Transform(aTotParcela[1,11],"@E 9,999,999.99")
@nLin,097 PSAY Transform(aTotParcela[1,12],"@E 9,999,999.99")
@nLin,110 PSAY Transform(aTotParcela[1,13],"@E 9,999,999.99")
@nLin,123 PSAY Transform(aTotParcela[1,14],"@E 9,999,999.99")
@nLin,145 PSAY Transform(aTotParcela[1,09],"@E 9,999,999.99")
@nLin,158 PSAY Transform(aTotParcela[1,15],"@E 9,999,999.99")

nLin++
If mv_par02 == 1 .And. (nIaRes := Len(aResiduo)) > 0
	nLin += 2
	@nLin,47 PSAY Cabec3
	nLin += 1
	@nLin,47 PSAY "----  -- -------- ---------- ----- ------- ---------- ---------- ---------- --------"
	nLin++
	For ni := 1 To nIaRes
		If nI > 1 .And. aResiduo[nI,10] != aResiduo[nI-1,10]
			nLin++
		EndIf
	   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	      	Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
			nLin := 6
			@nLin,47 PSAY Cabec3
			nLin++
			@nLin,47 PSAY "----  -- -------- ---------- ----- ------- ---------- ---------- ---------- --------"
			nLin++
//						   XXXX  XX XXXXXXXXX XXXXXXXXXX XXXXX XXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXX
//						   47    53 56        66         77    83      91         102        113        124
	   	Endif
		@nLin,47  PSay aResiduo[ni,8]
		@nLin,53  PSay aResiduo[ni,10]		
		@nLin,56  Psay aResiduo[nI,1]
		@nLin,66  Psay aResiduo[nI,2]
		@nLin,77  Psay aResiduo[nI,3]
		@nLin,83  Psay Transform(aResiduo[nI,4],"@e 999.999")
		@nLin,91  Psay Transform(aResiduo[nI,5],"@e 999,999.99")
		@nLin,102 Psay Transform(aResiduo[nI,7],"@e 999,999.99")
		@nLin,113 Psay Transform(aResiduo[nI,6],"@e 999,999.99")
		@nLin,124 Psay aResiduo[nI,9]
		nLin++
	Next
EndIf

nLin += 2
@nLin,90 PSAY "RESIDUO:  " + Transform(_nResiduo,"@E 9,999,999.99")
@nLin,122 PSAY "SALDO CONTRATO: "
@nLin,148 PSAY Transform(aTotParcela[1,15]+_nResiduo,"@E 9,999,999.99")
nLin += 2


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
LOTES
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
if nLin <= 49
	@nLin,01 PSAY 	"---------------------------------------------------------------------------------------------------------------------------------------------------------------"					
    nLin += 1
	@nLin,01 PSAY 	"   Codigo    Descricao                     Cidade                        Tp    Area M2     Valor M2    Valor Total"
    nLin += 1
	@nLin,01 PSAY 	"------------ ----------------------------- ----------------------------- -- ------------ ------------ ------------"
    nLin += 1
Else
	if Len(aLote) > 0
		@nLin,01 PSAY 	"CONTINUA..."
	EndIf
	nLin := 80	
EndIf


For _i := 1 to Len(aLote)

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If lAbortPrint
      	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio...                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      	Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
		nLin := 6
		@nLin,01 PSAY "Cliente...: " + SA1->A1_COD + " " + SA1->A1_LOJA + " - " + SA1->A1_NOME
		nLin += 1
		@nLin,01 PSAY "Empreend..: " + _cEmpreend
		@nLin,50 PSAY "Data Venda: " + DTOC(LEB->LEB_DTVEND)
		@nLin,80 PSAY "Vencto Residuo: " + DTOC(LF8->LF8_DTRESI)
		nLin += 1
		@nLin,01 PSAY "---------------------------------------------------------------------------------------------------------------------------------------------------------------"				
      	nLin := 10
        nLin += 1
   		@nLin,01 PSAY 	"   Codigo    Descricao                     Cidade                        Tp    Area M2     Valor M2    Valor Total"
	    nLin += 1
		@nLin,01 PSAY 	"------------ ----------------------------- ----------------------------- -- ------------ ------------ ------------"
   	 	nLin += 1   	
   	Endif


//	"XXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX
//   1            14                            44                            74 77           90           103
    
	@nLin,001 PSAY substr(aLote[_i,01],1,12)
	@nLin,014 PSAY aLote[_i,02]
	@nLin,044 PSAY substr(aLote[_i,03],1,2)
	@nLin,074 PSAY aLote[_i,04]
	@nLin,077 PSAY Transform(aLote[_i,05],"@E 9,999,999.99")
	@nLin,090 PSAY Transform(aLote[_i,06],"@E 9,999,999.99")
	@nLin,103 PSAY Transform(aLote[_i,07],"@E 9,999,999.99")
					    
   	nLin += 1 // Avanca a linha de impressao
   	
Next

@nLin,01 PSAY "---------------------------------------------------------------------------------------------------------------------------------------------------------------"					


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA AS PERGUNTAS INCLUINDO-AS CASO NAO EXISTAM		
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local _sAlias := Alias()
Local aRegs := {}
Local i := 0
Local j := 0
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

aAdd(aRegs,{cPerg,"01","Contrato","Contrato","Contrato","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Demonstra Residuo?","Demonstra Residuo?","Demonstra Residuo?","mv_ch2","N",1,0,0,"C","","mv_par02","Sim","Si","Yes","","","Nao","No","No","","","","","","",""})

//aAdd(aRegs,{cPerg,"02","Ate Data ? ","¨Fecha Fin         ?","To Date  ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/10","","","","","","","","","","",""})
//aAdd(aRegs,{cPerg,"04","Considera Anuladas?","¨Considera Anuladas ?","Consider deleted?","mv_ch4","N",1,0,0,"C","","mv_par04","Sim","Si","Yes","","","Nao","No","No","","","","","","",""})
//aAdd(aRegs,{cPerg,"01","Contrato","Contrato","Contrato","mv_ch1","N",1,0,0,"C","","mv_par01","IVA Vendas","IVA Ventas","IVA Sales","","","IVA Compras","IVA Compras","IVA Purchase","","","Resumen","Resumo","Summary","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next  

dbSelectArea(_sAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CALCULO DAS PARCELAS
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CalcParc()
Local aArea := GetArea(), _cStatus := space(15)

_nSaldo		:= 0 
_nResiduo 	:= 0
aParcela 	:= {}
aLote       := {}
_cEmpreend	:= ""

LEB->(DbSetOrder(2))
If LEB->(DbSeek(xFilial("LEB")+mv_par01))
	
	If LEC->(DbSeek(xFilial("LEC")+LEB->LEB_PROPOS))
		Do While !LEC->(Eof()) .and. LEC->LEC_PROPOS == LEB->LEB_PROPOS

		   	LE8->(dbSetOrder(1))
			If len(alltrim(_cEmpreend)) = 0
	   			If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,1)+Space(Len(LEC->LEC_IMOVEL)-1)))   
   		   			_cEmpreend	:= alltrim(LE8->LE8_DESC)
    	   	 	EndIf
        	EndIf

   			If LE8->(DbSeek(xFilial("LE8") + LEC->LEC_IMOVEL))
				Aadd(aLote,{	LE8->LE8_COD,;
								LE8->LE8_DESC,;
								LE8->LE8_CIDADE,;
								LE8->LE8_TIPO,;
								LE8->LE8_AREA,;
								LEC->LEC_VLRM2,;
								LEC->LEC_VALOR})
			EndIf
			LEC->(DbSkip())
		EndDo
	EndIf
	
	SA1->(DbSetOrder(1)) 
	SA1->(DbSeek(xFilial("SA1")+LEB->LEB_TITULA+LEB->LEB_LOJA))

	LF7->(DbSetOrder(1))
	LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))

//	SE1->(DbSetOrder(18))
	SE1->(DbOrderNickName("TPL4"))
	If SE1->(DbSeek(xFilial("SE1")+LF7->LF7_PREFIX+LEB->LEB_CONTRA))
		While !SE1->(Eof()) .and. SE1->E1_NUM == LEB->LEB_CONTRA .and. SE1->E1_PREFIXO == LF7->LF7_PREFIX
			LFD->(DbSeek(xFilial("LFD")+SE1->E1_CYTIPO))

      	  	LF7->(DbSetOrder(2))
       	 	LF7->(DbSeek(xFilial("LF7")+SE1->E1_PREFIXO+LEB->LEB_PROPOS+SE1->E1_PARCELA))
        
	        LF8->(DbSetOrder(1))
   	     	LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Substr(LF7->LF7_CNDPAG,1,2))) 
		
			If SE1->E1_SALDO == 0
				_cStatus := "Baixada"
			Else
				If SE1->E1_SALDO == SE1->E1_VALOR
					_cStatus := "Em Aberto"
				Else
					_cStatus := "Parcial"
				Endif
			Endif
        
    	    if alltrim(LF7->LF7_STATUS) == "R" .or. alltrim(LF7->LF7_STATUS) == "FR"
				_cStatus := _cStatus + "/Renegociada"
       	 	ElseIf alltrim(LF7->LF7_STATUS) == "D" .or. alltrim(LF7->LF7_STATUS) == "FD"
				_cStatus := _cStatus + "/Distratada"
			EndIf

/*			"Parc.",;
			"Tipo",;
			"Vencto",;
			"Venc.Real",;
			"Status da Parcela",;
			"Vlr Base",;
			"Correcao",;
			"Vlr Parcela",;
			"Vlr Baixa",;
			"Data Baixa",;
			"Desconto",;
			"Multa",;
			"Mora",;
			"CM Atraso",;
			"Saldo"
			"Juros"
*/			

			Aadd(aParcela,{	SE1->E1_PARCELA,;
					Alltrim(LFD->LFD_DESC),;
							SE1->E1_VENCTO,;
							SE1->E1_VENCREA,;
							_cStatus,;
							SE1->E1_VALOR-SE1->E1_CYPRICE,;
						   (SE1->E1_CYCMP+SE1->E1_CYCCMP)+(SE1->E1_CYCMJ+SE1->E1_CYCCMJ) + (SE1->E1_CYCMFP+SE1->E1_CYCCMFP)+(SE1->E1_CYCMFJ+SE1->E1_CYCCMFJ),;
						    SE1->E1_VALOR+(SE1->E1_CYCMP+SE1->E1_CYCCMP)+(SE1->E1_CYCMJ+SE1->E1_CYCCMJ)+(SE1->E1_CYCMFP+SE1->E1_CYCCMFP)+(SE1->E1_CYCMFJ+SE1->E1_CYCCMFJ),;						   
							T_E5ValPag(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA),;
							SE1->E1_BAIXA,;
						   	SE1->E1_DESCONT,;
							SE1->E1_MULTA,;
							SE1->E1_JUROS,;
							SE1->E1_CYCMATR,;
						    SE1->E1_SALDO+(SE1->E1_CYCMP+SE1->E1_CYCMJ)+(SE1->E1_CYCMFP+SE1->E1_CYCMFJ),;
   							SE1->E1_CYPRICE})
						   	       	
			_nSaldo	+= (SE1->E1_SALDO+(SE1->E1_CYCMP+SE1->E1_CYCMJ+SE1->E1_CYCMFP+SE1->E1_CYCMFJ)) 
		
			SE1->(DbSkip())
		End
	
		// Busca Residuo acumulado para compor o saldo do contrato
		LF8->(DbSetOrder(1))
  		If LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS))
   	 		While LF8->LF8_FILIAL == xFilial("LF8") .and. LEB->LEB_PROPOS == LF8->LF8_PROPOS .and. !LF8->(Eof())
	              _nResiduo += LF8->LF8_RESTOT
    	          LF8->(DbSkip())
   	 		End
		Endif

    	_nSaldo += _nResiduo
  
  	Else
		Alert("Nao foram localizadas as parcelas do contrato no Financeiro. Verifique.")
		RestArea(aArea)
		Return .F.
	Endif
Else
	Alert("Contrato nao encontrato.")
	RestArea(aArea)
	Return .F.
EndIf

RestArea(aArea)

Return .T.

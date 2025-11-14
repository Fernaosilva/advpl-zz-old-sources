#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR05  º Autor    ³ Ricardo Beraldo       º Data ³  17/12/03   º±±
±±º		     ³		    º Alterado ³ Wanderley V. Carvalho º Data ³  18/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Composicao de Extrato do Contrato                                º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CYINVR05

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Composicao de Saldo de Contrato"
Local Titulo       	:= "Extrato de Contrato"
Local nLin         	:= 80

Local aOrd 			:= {}
Local lOk           := .T.

Private Cabec1      :=	"                      Data   Dias Indice        Ultima     Ultimo        Valor        Valor        Valor        Valor        Valor        Valor        Valor        Valor   Data          Valor        Saldo              "
Private Cabec2      := 	"Par Tipo de Parcela  Vencto  Atso Aplicado     Correcao    Indice    Principal        Juros     Correcao      Parcela     Desconto        Multa        Juros    CM Atraso   Pagto         Pagto      Parcela Observacao   "    
Private Cabec6	    :=  "--- --------------- -------- ---- ------------ -------- --------- ------------ ------------ ------------ ------------ ------------ ------------ ------------ ------------ -------- ------------ ------------ -------------"
//						 XXX XXXXXXXXXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXX XXXXXXXX 999.9999% XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXXX
//                                 0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2
//                                 1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1
//                       0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456

Private lAbortPrint := .F.
Private Limite      := 80
Private Tamanho     := "G"
Private NomeProg    := "CYINVR05" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private m_Pag       := 1

Private wnRel       := "CYINVR05" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "LEB"
Private cPerg 		:= "INV05R"

Private _nSaldo		:= 0, _nResiduo := 0
Private aParcela 	:= {}
Private aTotParcela	:= {}
Private aLote 		:= {}
Private _cEmpreend 	:= ""
Private aResiduo    := {}
Private _dDtResi    := dDataBase

ValidPerg()

If Pergunte(cPerg,.T.)
	MsgRun("Selecionando Parcelas... ","Aguarde...",{||lOk := CalcParc()})
	
	If !lOk
		Return
	Endif

	If mv_Par02 == 1
		MsgRun("Selecionando movimento de Residuo... ","Aguarde...",{||aResiduo := T_MostraRes(.F.)})
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnRel := SetPrint(cString, NomeProg, "", @Titulo, cDesc1, cDesc2, cDesc3, .T., aOrd, .T., Tamanho, , .T.)

	If nLastKey == 27
		 Return
	Endif

	SetDefault(aReturn, cString)

	If nLastKey == 27
	    Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Cabec1, Cabec2, Titulo, nLin) }, Titulo)

Endif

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

Static Function RunReport(Cabec1, Cabec2, Titulo, nLin)

Local nIaRes, nI, _I
Local Cabec3 :=	"Parc. Cnj  Tipo   Dt Base CM Indice    %     Res Mes    Res Acum  CM Res Ant  Dt CM  "
Local Cabec4 := "----  -- -------- ---------- ------ ------- ---------- ---------- ---------- --------"
//				 XXXX  XX XXXXXXXXX XXXXXXXXXX XXXXX XXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXX
//				 47    53 56        66         77    83      91         102        113        124

Local Cabec7 := "Codigo       Descricao Imovel              Cidade                        Tp      Area M2     Valor M2  Valor Total"
Local Cabec8 := "------------ ----------------------------- ----------------------------- -- ------------ ------------ ------------"
//				 XXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX XXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXX
//			     1            14                            44                            74 77           90           103

Local Cabec5 := "Cliente: " + SA1->A1_COD + " " + SA1->A1_LOJA + " -" + SA1->A1_NOME + Space(65) + "Contrato: " +	mv_Par01 
	  Cabec5 += Space(2) + "Data Venda: " + DTOC(LEB->LEB_DTVEND) + Space(2) + "Vencto Residuo: " + DTOC(_dDtResi)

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

    IncRegua()

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If lAbortPrint
       	 @nLin,00 Psay "*** CANCELADO PELO OPERADOR ***"
       	 Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio...                              ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If nLin > 60 // Salto de Página. Neste caso o formulario esta no formato paisagem
      	Cabec(Titulo, Space((220-Len(_cEmpreend))/2) + _cEmpreend, Space((210-Len(Cabec5))/2) + Cabec5, NomeProg, Tamanho, nTipo)
		nLin := 9

		@nLin,001 Psay Cabec1      	
		nLin += 1
		@nLin,001 Psay Cabec2
		nLin += 1
		@nLin,001 Psay Cabec6
       
      	nLin += 1
   	Endif
    
	@nLin,001 Psay aParcela[_i ,01]						 // 01 -Parcela
	@nLin,005 Psay Substr(aParcela[_i ,02] ,1 ,15)      // 02 -Tipo
	@nLin,021 Psay aParcela[_i ,04]                      // 04 -Vencimento

	If aParcela[_i,15] > 0 
		If (dDataBase - aParcela[_i,04]) > 0
			@nLin,029 Psay Transform((dDataBase - aParcela[_i,04]), "@E 9999")
		Endif
	Endif                          
    
	If aParcela[_i,18] <> 0
	     @nLin,035 Psay aParcela[_i,19]	
	     @nLin,048 Psay aParcela[_i,17]
	     @nLin,057 Psay Transform(aParcela[_i,18], "@E 999.9999%")
	Endif
	
    If Substr(Lower(Trim(aParcela[_i,02])) ,1 ,15) = "residuo"          
    	 aParcela[_i,07] += aParcela[_i,06]
         aParcela[_i,06] := 0                    
         aParcela[_i,16] := 0
         @nLin,067 Psay Transform(aParcela[_i,06], "@E 9,999,999.99")   	// 06 -Vlr Principal
         @nLin,080 Psay Transform(aParcela[_i,16], "@E 9,999,999.99")		// 16 -Juros
         @nLin,093 Psay Transform(aParcela[_i,07], "@E 9,999,999.99")   	// 07 -Correcao
    Else 
	     @nLin,067 Psay Transform(aParcela[_i,06], "@E 9,999,999.99")   	// 06 -Vlr Principal
	     @nLin,080 Psay Transform(aParcela[_i,16], "@E 9,999,999.99")		// 16 -Juros
	     @nLin,093 Psay Transform(aParcela[_i,07], "@E 9,999,999.99")   	// 07 -Correcao
	Endif
	
	@nLin,106 Psay Transform(aParcela[_i,08], "@E 9,999,999.99")			// 08 -Vlr Parcela
	@nLin,119 Psay Transform(aParcela[_i,11], "@E 9,999,999.99")			// 11 -Desconto
	@nLin,132 Psay Transform(aParcela[_i,12], "@E 9,999,999.99")     		// 12 -Multa
	@nLin,145 Psay Transform(aParcela[_i,13], "@E 9,999,999.99")			// 13 -Mora
	@nLin,158 Psay Transform(aParcela[_i,14], "@E 9,999,999.99")			// 14 -CM Atraso
	@nLin,171 Psay aParcela[_i,10]											// 10 -Data Baixa
	@nLin,180 Psay Transform(aParcela[_i,09], "@E 9,999,999.99")			// 09 -Vlr Baixa
	@nLin,193 Psay Transform(aParcela[_i,15], "@E 9,999,999.99")			// 15 -Saldo
	@nLin,206 Psay aParcela[_i,05]
	
	aTotParcela[1,06] += aParcela[_i,06]     // 06	-Vlr Base
	aTotParcela[1,07] += aParcela[_i,07]     // 07	-Correcao
	aTotParcela[1,08] += aParcela[_i,08]     // 08	-Vlr Parcela
	aTotParcela[1,11] += aParcela[_i,11]     // 11	-Desconto
	aTotParcela[1,12] += aParcela[_i,12]     // 12	-Multa
	aTotParcela[1,13] += aParcela[_i,13]     // 13	-Mora
	aTotParcela[1,14] += aParcela[_i,14]     // 14	-CM Atraso
	aTotParcela[1,09] += aParcela[_i,09]     // 09	-Vlr Baixa
	aTotParcela[1,15] += aParcela[_i,15]     // 15	-Saldo
	aTotParcela[1,16] += aParcela[_i,16]     // 16 -Juros
                                       
   	nLin += 1 // Avanca a linha de impressao
Next

@nLin,067 Psay "------------"
@nLin,080 Psay "------------"
@nLin,093 Psay "------------"
@nLin,106 Psay "------------"
@nLin,119 Psay "------------"
@nLin,132 Psay "------------"
@nLin,145 Psay "------------"
@nLin,158 Psay "------------"
@nLin,180 Psay "------------"
@nLin,193 Psay "------------"

nLin += 1

@nLin,052 Psay "Total: " 
@nLin,066 Psay Transform(aTotParcela[1,06], "@E 99,999,999.99")		// 06 -Vlr Base
@nLin,079 Psay Transform(aTotParcela[1,16], "@E 99,999,999.99")		// 16 -Juros
@nLin,092 Psay Transform(aTotParcela[1,07], "@E 99,999,999.99")		// 07 -Correcao
@nLin,105 Psay Transform(aTotParcela[1,08], "@E 99,999,999.99")		// 08 -Vlr Parcela
@nLin,118 Psay Transform(aTotParcela[1,11], "@E 99,999,999.99")		// 11 -Desconto
@nLin,131 Psay Transform(aTotParcela[1,12], "@E 99,999,999.99")		// 12 -Multa
@nLin,144 Psay Transform(aTotParcela[1,13], "@E 99,999,999.99")		// 13 -Mora
@nLin,157 Psay Transform(aTotParcela[1,14], "@E 99,999,999.99")		// 14 -CM Atraso
@nLin,179 Psay Transform(aTotParcela[1,09], "@E 99,999,999.99")		// 09 -Vlr Baixa
@nLin,192 Psay Transform(aTotParcela[1,15], "@E 99,999,999.99")		// 15 -Saldo

nLin += 2
@nLin,175 Psay "Saldo do Residuo: " + Transform(_nResiduo, 						"@E 9,999,999.99")
nLin += 2
@nLin,174 Psay "Saldo do Contrato: " + Transform(aTotParcela[1,15]+_nResiduo, 	"@E 9,999,999.99")
nLin += 2

If mv_Par02 == 1 .And. (nIaRes := Len(aResiduo)) > 0
	@nLin,047 Psay Cabec3
	nLin += 1
	@nLin,047 Psay Cabec4
	nLin++

	For ni := 1 To nIaRes
		If nI > 1 .And. aResiduo[nI,10] != aResiduo[nI-1,10]
			nLin++
		Endif

	   	If nLin > 60 // Salto de Página. Neste caso o formulario esta no formato paisagem
	      	Cabec(Titulo, Space((220-Len(_cEmpreend))/2) + _cEmpreend, Space((210-Len(Cabec5))/2) + Cabec5, NomeProg, Tamanho, nTipo)
		    nLin := 9
			
			@nLin,047 Psay Cabec3
			nLin += 1
			@nLin,047 Psay Cabec4
			nLin++
		Endif
		
		@nLin,047 Psay aResiduo[ni,8]
		@nLin,053 Psay aResiduo[ni,10]		
		@nLin,056 Psay aResiduo[nI,1]
		@nLin,066 Psay aResiduo[nI,2]
		@nLin,077 Psay aResiduo[nI,3]
		@nLin,083 Psay Transform(aResiduo[nI,4], "@E 999.999")
		@nLin,091 Psay Transform(aResiduo[nI,5], "@E 999,999.99")
		@nLin,102 Psay Transform(aResiduo[nI,7], "@E 999,999.99")
		@nLin,113 Psay Transform(aResiduo[nI,6], "@E 999,999.99")
		@nLin,124 Psay aResiduo[nI,9]
		nLin++
	Next
	nLin += 2
Endif

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
LOTES
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
If nLin <= 59
    @nLin,031 Psay "Objeto do Contrato"
    nLin += 1       
 	@nLin,031 Psay "------------------------------------------------------------------------------------------------------------------"					
    nLin += 1
	@nLin,031 Psay Cabec7
    nLin += 1
	@nLin,031 Psay Cabec8
    nLin += 1
Else
	If Len(aLote) > 0
		@nLin,021 Psay 	"CONTINUA..."
	Endif
	nLin := 80	
Endif

For _i := 1 to Len(aLote)

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If lAbortPrint
      	 @nLin,00 Psay "*** CANCELADO PELO OPERADOR ***"
      	 Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio...                              ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If nLin > 60 // Salto de Página. Neste caso o formulario esta no formato paisagem
      	 Cabec(Titulo, Space((220-Len(_cEmpreend))/2) + _cEmpreend, Space((210-Len(Cabec5))/2) + Cabec5, NomeProg, Tamanho, nTipo)
		 nLin := 9
		
   		 @nLin,031 Psay Cabec7
	     nLin += 1
		 @nLin,031 Psay Cabec8
   	 	 nLin += 1   	                                                                                                                           
   	Endif

	@nLin,031 Psay Substr(aLote[_i,01],1,12)
	@nLin,044 Psay aLote[_i,02]
	@nLin,074 Psay Substr(aLote[_i,03],1,2)
	@nLin,104 Psay aLote[_i,04]
	@nLin,107 Psay Transform(aLote[_i,05], "@E 9,999,999.99")
	@nLin,120 Psay Transform(aLote[_i,06], "@E 9,999,999.99")
	@nLin,133 Psay Transform(aLote[_i,07], "@E 9,999,999.99")
					    
   	nLin += 1 // Avanca a linha de impressao
Next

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
Local j,i
Local _sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

aAdd(aRegs,{cPerg,"01", "Contrato",			    "Contrato",		      "Contrato",         	"mv_ch1",	"C", 6, 0, 0, "G", "", "mv_par01", "",    "",   "",    "", "", "",    "",   "",   "", "", "", "", "", "", ""})
aAdd(aRegs,{cPerg,"02", "Demonstra Residuo?" , "Demonstra Residuo?", "Demonstra Residuo?", "mv_ch2",	"N", 1, 0, 0, "C", "", "mv_par02", "Sim", "Si", "Yes", "", "", "Nao", "No", "No", "", "", "", "", "", "", ""})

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
Local aArea := GetArea(), _cStatus := Space(15)

_nSaldo		:= 0 
_nResiduo 	:= 0
aParcela 	:= {}
aLote       := {}
_cEmpreend	:= ""

LEB->(DbSetOrder(2))
If LEB->(DbSeek(xFilial("LEB") + mv_par01))
	
	If LEC->(DbSeek(xFilial("LEC")+LEB->LEB_PROPOS))
		Do While !LEC->(Eof()) .And. LEC->LEC_PROPOS == LEB->LEB_PROPOS

		   	LE8->(dbSetOrder(1))
			If Len(allTrim(_cEmpreend)) = 0
	   			If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,1)+Space(Len(LEC->LEC_IMOVEL)-1)))   
   		   			_cEmpreend	:= AllTrim(LE8->LE8_DESC)
    	   	 	Endif
        	Endif

   			If LE8->(DbSeek(xFilial("LE8") + LEC->LEC_IMOVEL))
				Aadd(aLote,{LE8->LE8_COD,;
							LE8->LE8_DESC,;
							LE8->LE8_CIDADE,;
							LE8->LE8_TIPO,;
							LE8->LE8_AREA,;
							LEC->LEC_VLRM2,;
							LEC->LEC_VALOR})
			Endif
			LEC->(DbSkip())
		EndDo
	Endif
	
	SA1->(DbSetOrder(1)) 
	SA1->(DbSeek(xFilial("SA1") + LEB->LEB_TITULA + LEB->LEB_LOJA))

	LF7->(DbSetOrder(1))
	LF7->(DbSeek(xFilial("LF7") + LEB->LEB_PROPOS))

//	SE1->(DbSetOrder(18))
	SE1->(DbOrderNickName("TPL4"))
	If SE1->(DbSeek(xFilial("SE1") + LF7->LF7_PREFIX + LEB->LEB_CONTRA))
		While !SE1->(Eof()) .And. SE1->E1_NUM == LEB->LEB_CONTRA .And. SE1->E1_PREFIXO == LF7->LF7_PREFIX
			LFD->(DbSeek(xFilial("LFD")+SE1->E1_CYTIPO))

      	  	LF7->(DbSetOrder(2))
       	 	LF7->(DbSeek(xFilial("LF7") + SE1->E1_PREFIXO + LEB->LEB_PROPOS + SE1->E1_PARCELA))
           
	  	    LF8->(DbSetOrder(1))
   	     	LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Substr(LF7->LF7_CNDPAG,1,2))) 
		   
			dbSelectArea("AAE")
		    AAE->(DbSetOrder(1)) 		//CODIND + DATA
		    AAE->(DbSeek(xFilial("AAE") + LF8->LF8_INDICE + Dtos(SE1->E1_CYDTCOR) )) 		

			If SE1->E1_SALDO == 0
				_cStatus := "Baixada "
			Else
				If SE1->E1_SALDO == SE1->E1_VALOR
					_cStatus := " "
				Else
					_cStatus := "Baixa Parcial"
				Endif
			Endif
        
    	    If AllTrim(LF7->LF7_STATUS) == "R" .Or. AllTrim(LF7->LF7_STATUS) == "FR"
				_cStatus := _cStatus + " -Renegociada"
       	 	ElseIf AllTrim(LF7->LF7_STATUS) == "D" .Or. AllTrim(LF7->LF7_STATUS) == "FD"
				_cStatus := _cStatus + " -Distratada"
			Endif

/*	01		Parc.
	02		Tipo"
	03		Vencto
	04		Venc.Real
	05		Status da Parcela
	06		Vlr Base
	07		Correcao
	08		Vlr Parcela
	09		Vlr Baixa
	10		Data Baixa
	11		Desconto
	12		Multa
	13		Mora
	14		CM Atraso
	15		Saldo
	16		Juros
	17      Data Ult. Correcao
	18      Indice aplicado
	19      Taxa Indice Aplicado
*/			
/* 01	*/	Aadd(aParcela,{	SE1->E1_PARCELA,;                       
/* 02	*/	 			    AllTrim(LFD->LFD_DESC),;
/* 03	*/					SE1->E1_VENCTO,;
/* 04	*/					SE1->E1_VENCREA,;
/* 05	*/					_cStatus,;
/* 06	*/					SE1->E1_VALOR - SE1->E1_CYPRICE,;
/* 07	*/				    SE1->E1_CYCMP + SE1->E1_CYCCMP + SE1->E1_CYCMFP + SE1->E1_CYCCMFP,;
/* 08	*/				    SE1->E1_VALOR + SE1->E1_CYCMP + SE1->E1_CYCCMP + SE1->E1_CYCMJ + SE1->E1_CYCCMJ + SE1->E1_CYCMFP + SE1->E1_CYCCMFP + SE1->E1_CYCMFJ + SE1->E1_CYCCMFJ,;						   
/* 09	*/					T_E5ValPag(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA)[1],;
/* 10	*/					SE1->E1_BAIXA,;
/* 11	*/					SE1->E1_DESCONT,;
/* 12	*/					SE1->E1_MULTA,;
/* 13	*/					SE1->E1_JUROS,;
/* 14	*/					SE1->E1_CYCMATR,;
/* 15	*/					SE1->E1_SALDO + (SE1->E1_CYCMP + SE1->E1_CYCMJ) + (SE1->E1_CYCMFP + SE1->E1_CYCMFJ),;
/* 16	*/   				SE1->E1_CYPRICE + SE1->E1_CYCMJ + SE1->E1_CYCCMJ + SE1->E1_CYCMFJ + SE1->E1_CYCCMFJ,;    
/* 17	*/   				SE1->E1_CYDTCOR,;
/* 18	*/   				AAE->AAE_INDICE,;
/* 19	*/   				LF8->LF8_INDICE})

			_nSaldo	+= (SE1->E1_SALDO + (SE1->E1_CYCMP + SE1->E1_CYCMJ + SE1->E1_CYCMFP + SE1->E1_CYCMFJ)) 
		
			SE1->(DbSkip())
		End
       
        _dDtResi := LEB->LEB_Residu
        
		// Busca Residuo acumulado para compor o saldo do contrato
		LF8->(DbSetOrder(1))
  		If LF8->(DbSeek(LEB->LEB_Filial + LEB->LEB_Propos))
   	 		While LF8->LF8_FILIAL == xFilial("LF8") .and. LEB->LEB_PROPOS == LF8->LF8_PROPOS .and. !LF8->(Eof())
	                _nResiduo += LF8->LF8_RESTOT
	                
	                //guardo a data do vencimento do residuo
	                If !Empty(LF8->LF8_DtResi) .And. LF8->LF8_DtResi > _dDtResi 
	                     _dDtResi := LF8->LF8_DtResi
	                Endif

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
Endif

RestArea(aArea)

Return .T.

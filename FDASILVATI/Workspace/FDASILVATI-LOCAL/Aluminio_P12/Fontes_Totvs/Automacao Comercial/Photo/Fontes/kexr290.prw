#include "rwmake.ch"
#include "KEXR290.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR290	³ Autor ³ ALMEIDA               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Demonstrativo de Resultados              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ KEXR290(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao tem													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ 31/01/2001 - Ronaldo 									  ³±±
±±³          ³ Alterado para considerar o campo MSFIL no lugar do campo   ³±±
±±³    		 ³ FILIAL dos arquivo SE1, SE2 e SE5.						  ³±±
±±³    		 ³                                    						  ³±±
±±³ Alteracao³ 11/05/2004 - Vanderlei Piasse          					  ³±±
±±³			 ³ Adaptado para Guatemala as mesmas condicoes de Venezuela	  ³±±
±±³			 ³ pelo fato da NF ter o mesmo tamanho.                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR290()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1      := OemToAnsi(STR0001) //"Imprime Demonstrativo de Resultados                   "
Local cDesc2      := OemToAnsi(STR0002) //"Receitas, Despesas e Impostos a Deduzir e a Recuperar."
Local cDesc3      := "                                                      "
Local cQuery      := ""
Local aRegs       := {}

Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SE1"
Private cTitulo   := OemToAnsi(STR0003) //"Relatorio Demonstrativo de Resultados."
Private cTit_Desc := ""
Private cPerg     := "KEX290"
Private cWnrel    := "KEXR290"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }
Private cTit_Desc := ""
Private nMoeda    := 1
Private nDecs     := GetMv("MV_CENT")
Private nValIvi   := 0
Private nValIvd   := 0

Private cNomeArq  := ""
Private cNomeArq2 := ""
Private cNomeArq3 := "" 
Private cIndex	   := ""
Private cCondx	   := ""
Private cIndex2   := ""
Private cCondx2   := ""
Private cIndex3   := ""
Private cCondx3   := ""
Private nTotFilial:= 0
Private lEnd	 := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
*ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
*³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
*³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
*³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
*³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
*³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0006),OemToAnsi(STR0006),OemToAnsi(STR0006),"mv_ch1","D",08,0,0,"G","VALPAR01()","mv_par01",""    ,"01/01/00",""      ,"","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0007),OemToAnsi(STR0007),OemToAnsi(STR0007),"mv_ch2","D",08,0,0,"G","VALPAR02()","mv_par02",""    ,"12/12/00","",""      ,"","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0043),OemToAnsi(STR0043),OemToAnsi(STR0043),"mv_ch3","C",02,0,0,"G","","mv_par03",""    ,"",""      ,"","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0044),OemToAnsi(STR0044),OemToAnsi(STR0044),"mv_ch4","C",02,0,0,"G","VALPAR04()","mv_par04",""    ,"ZZ"         ,"",""      ,"","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0064),OemToAnsi(STR0064),OemToAnsi(STR0064),"mv_ch5","N",01,0,1,"C","","mv_par05",OemToAnsi(STR0065),OemToAnsi(STR0065),OemToAnsi(STR0065),"","",OemToAnsi(STR0066),OemToAnsi(STR0066),OemToAnsi(STR0066),"","","","","","","","","","","","","","","","","",""})

If cPaisLoc <> "BRA"
	AADD(aRegs,{cPerg,"06",OemToAnsi(STR0051),OemToAnsi(STR0051),OemToAnsi(STR0051),"mv_ch6","N",2,0,1,"C","","mv_par06",OemToAnsi(STR0053),OemToAnsi(STR0053),OemToAnsi(STR0053),"","",OemToAnsi(STR0054),OemToAnsi(STR0054),OemToAnsi(STR0054),"","",OemToAnsi(STR0055),OemToAnsi(STR0055),OemToAnsi(STR0055),"","",OemToAnsi(STR0056),OemToAnsi(STR0056),OemToAnsi(STR0056),"","",OemToAnsi(STR0057),OemToAnsi(STR0057),OemToAnsi(STR0057),"","",""})
	AADD(aRegs,{cPerg,"07",OemToAnsi(STR0052),OemToAnsi(STR0052),OemToAnsi(STR0052),"mv_ch7","N",1,0,1,"C","","mv_par07",OemToAnsi(STR0058),OemToAnsi(STR0058),OemToAnsi(STR0058),"","",OemToAnsi(STR0059),OemToAnsi(STR0059),OemToAnsi(STR0059),"","","","","","","","","","","","","","","","","",""})
Endif

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| LJK070Imp(cTamanho)},cTitulo)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio Demostrativo de Resultado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ 08/03/2006 - Danilo Calil								  ³±±
±±³          ³ Recalcula impostos no relatorio se houver devolucao        ³±±
±±³    		 ³ em dinheiro para troca de produto.						  ³±±
±±³ 		 ³ Caso também exista Sangria o relatorio considera como 	  ³±±
±±³			 ³ despesas.												  ³±±
±±³			 ³ Se houver Baixas a Pagar ou a Receber com juros, mostra o  ³±±
±±³			 ³ valor do titulo mais o acressimo.						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho)

Local cCabec1     := ""
Local cCabec2     := ""
Local cnomeprog   := "KEXR290"
Local cTipo       := ""
Local cNivel      := ""
Local cFiliald    := MV_PAR03
Local aCampos     := {}
Local nNivQuebra  := 1
Local nMes        := month(MV_PAR01)
Local nYear       := Year(MV_PAR01)
Local nRegAtu     := 0
Local lGerou      := .F.
Local cTipoAtu    := ""
Local Orc_Saida   := {}
Local Orc_Entrada := {}
Local T           := 0
Local nValor1     := 0
Local nX
Local i

Private cFilAtu     := ""
Private cIndexSE1,cIndexSE2,cIndexSE5
Private cChaveSE1,cChaveSE2,cChaveSE5
Private nIndexSE1,nIndexSE2,nIndexSE5

Private li        := 80
//Private cTitulo   := OemToAnsi(STR0008)+DTOC(MV_PAR01)+OemToAnsi(STR0009)+DTOC(MV_PAR02)+". "+;
//                     OemToAnsi(STR0046)+cFilAtu

Private aMes      := {{01,SUBSTR(OemToAnsi(STR0010),1,3)},{02,SUBSTR(OemToAnsi(STR0011),1,3)},;
{03,SUBSTR(OemToAnsi(STR0012),1,3)},{04,SUBSTR(OemToAnsi(STR0013),1,3)},;
{05,SUBSTR(OemToAnsi(STR0014),1,3)},{06,SUBSTR(OemToAnsi(STR0015),1,3)},;
{07,SUBSTR(OemToAnsi(STR0016),1,3)},{08,SUBSTR(OemToAnsi(STR0017),1,3)},;
{09,SUBSTR(OemToAnsi(STR0018),1,3)},{10,SUBSTR(OemToAnsi(STR0019),1,3)},;
{11,SUBSTR(OemToAnsi(STR0020),1,3)},{12,SUBSTR(OemToAnsi(STR0021),1,3)},;
{13,SUBSTR(OemToAnsi(STR0022),1,3)}}

nMoeda := IIf(cPaisLoc <> "BRA",mv_par06,1)

If cPaisLoc <> "BRA"
	nDecs := GetMv("MV_CENT"+(IIF(mv_par06>1,STR(mv_par06,1),"")))
Endif

AADD(aCampos,{"FILIAL"  ,"C",02,0})    // FILIAL
AADD(aCampos,{"TIPO"    ,"C",01,0})    // 1,2,3,4,5
AADD(aCampos,{"NIVEL"   ,"C",14,0})    // RECEITAS E DESPESAS => R$,CH,CC,CD
//            IMPOSTOS => ICM, ISS, IPI

for i = 1 to 12
	If nMes > 12
		nMes := 1
		nYear:= nYear+ 1
	Endif
	AADD(aCampos,{aMes[nMes,2]+strzero(nYear,4),"N",16,2})
	nMes:=nMes + 1
next
AADD(aCampos,{aMes[13,2],"N",16,2})

cNomeArq:=CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

cNomeArq2:=CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq2, "TOTAL", if(.F. .OR. .F., !.F., NIL), .F. )

cNomeArq3:=CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq3, "SOMAT", if(.F. .OR. .F., !.F., NIL), .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Indice                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cIndex	 := CriaTrab(nil,.f.)
cCondx	 :="FILIAL+TIPO+NIVEL"
IndRegua("TRB",cIndex,cCondx,,,OemToAnsi(STR0023))     //"Aguarde Gerando Arquivo"
dbClearIndex()
dbSelectArea("TRB")
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)

// Separado por Filial
cIndex2 := CriaTrab(nil,.f.)
cCondx2 :="FILIAL+TIPO"
IndRegua("TOTAL",cIndex2,cCondx2,,,OemToAnsi(STR0023)) //"Aguarde Gerando Arquivo"
dbClearIndex()
dbSelectArea("TOTAL")
dbSetIndex(cIndex2+OrdBagExt())
dbSetOrder(1)


// Somatoria de Todas as Filias 
cIndex3 := CriaTrab(nil,.f.)
cCondx3 :="TIPO"
IndRegua("SOMAT",cIndex3,cCondx3,,,OemToAnsi(STR0023)) //"Aguarde Gerando Arquivo"
dbClearIndex()
dbSelectArea("SOMAT")
dbSetIndex(cIndex3+OrdBagExt())
dbSetOrder(1)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Entra com as Receitas / Separadas por NIVEL       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE1")

If mv_par05 == 1
	cChaveSe1 := "E1_MSFIL+DTOS(E1_VENCTO)+E1_PORTADO+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
Else
	cChaveSe1 := "E1_MSFIL+DTOS(E1_VENCREA)+E1_PORTADO+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
Endif

#IFNDEF TOP
	cIndexSe1 := CriaTrab(nil,.f.)
	IndRegua("SE1",cIndexSe1,cChaveSe1,,,STR0060)
	nIndexSE1 := RetIndex("SE1")
	dbSetIndex(cIndexSe1+OrdBagExt())
	dbSetOrder(nIndexSe1+1)
#ELSE
	if TcSrvType() == "AS/400"
		cIndexSe1 := CriaTrab(nil,.f.)
		IndRegua("SE1",cIndexSe1,cChaveSe1,,,STR0060) 
		nIndexSE1 := RetIndex("SE1")
		dbSetOrder(nIndexSe1+1)
	else
		cOrder := SqlOrder(cChaveSe1)
	endif
#ENDIF


MsSeek(MV_PAR03+DTOS(MV_PAR01),.T.)	//MsSeek(MV_PAR03+DTOS(MV_PAR01))

While SE1->(!EOF()) .AND. SE1->E1_MSFIL  >= MV_PAR03 .AND. SE1->E1_MSFIL  <= MV_PAR04
	
	If mv_par05 == 1
		If SE1->E1_VENCTO < mv_par01 .OR. SE1->E1_VENCTO > mv_par02
			SE1->(DbSkip())
			LOOP
		EndIf	
	Else
		If SE1->E1_VENCREA < mv_par01 .OR. SE1->E1_VENCREA > mv_par02
			SE1->(DbSkip())
			LOOP
		EndIf
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Considera no relatorio se houver juros na baixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(SE1->E1_BAIXA)
	   	nValor1:= SE1->E1_VALOR
	Else 
		If SE1->E1_SALDO > 0
			If SE1->E1_JUROS > 0 					
				nValor1:= (SE1->E1_VALOR - SE1->E1_SALDO) + SE1->E1_JUROS
			Else
				nValor1:= (SE1->E1_VALOR - SE1->E1_SALDO)
			EndIf				
		Else
			If SE1->E1_JUROS > 0
				nValor1:= SE1->E1_VALOR + SE1->E1_JUROS
			Else
				nValor1:= SE1->E1_VALOR
			EndIf			
		EndIf        
		
	EndIf

	If cPaisLoc <> "BRA"		//Ser for diferente do Brasil
		If mv_par07 == 2  //Opcao de Nao Imprimir titulos em moeda diferente de mv_par12(nMoeda)
			If SE1->E1_MOEDA <> nMoeda
				SE1->(DbSkip())
				Loop
			EndIf
		EndIf
  	   nValor1 := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,(IF(MV_PAR05==1,SE1->E1_VENCTO,SE1->E1_VENCREA)),nDecs+1)
	EndIf

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Receitas derivadas de Consorcio  E1_PREFIXO = "CON"    ³
	//³ Receitas derivadas de Sinal      E1_ORIGEM  = "KEXA020"³
	//³ Receitas Contas a Receber        E1_ORIGEM  = "KEXA040"³
	//³ Despesas derivadas do Fina050     E2_ORIGEM = "FINA040"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	ALLTRIM(SE1->E1_PREFIXO) = "CON" .OR. (ALLTRIM(SE1->E1_ORIGEM) ="KEXA020" .AND. ;
   	!(SE1->E1_TIPO $ "NCC|CS |AB-") .AND. SE1->E1_PREFIXO <> "SIN") .OR. ; // Sinal e' Receita de Servicos
    	ALLTRIM(SE1->E1_ORIGEM)  = "KEXA040"  .OR.  ALLTRIM(SE1->E1_ORIGEM) = "FINA040"
        
		cTipo := "1"   // Receitas Diversas estou lancando como produtos
		cNivel      := SE1->E1_NATUREZ     
		
		Grava(SE1->E1_MSFIL,cTipo,cNivel,(IF(MV_PAR05==1,SE1->E1_VENCTO,SE1->E1_VENCREA)),nValor1,aMes)
	ELSE


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Receitas derivadas de Vendas                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DBSELECTAREA("SF2")             // INDX - FILIAL+DOC+SERIE
		DBSETORDER(1)
		IF MsSeek(SE1->E1_MSFIL+SE1->E1_NUM+SUBSTR(SE1->E1_PREFIXO,1,3)) 
		                          

			//Gravo o Numero dos orcamentos para retirar os Impostos Encidentes
			If ASCAN(ORC_SAIDA,{ |x| x[1] = SE1->E1_NUM+SUBSTR(SE1->E1_PREFIXO,1,3)})=0
				AADD(ORC_SAIDA,{SE1->E1_NUM+SUBSTR(SE1->E1_PREFIXO,1,3)})
			Endif
  
      Endif   
      DBSelectArea("SE1")

		//Nao colocar Alltrim e nao retirar os espacos em branco porque estava 
		//encontrando "CC" em NCC   
  		IF !(SE1->E1_TIPO $ "CS |DP |NCC|CR |AB-")     
			// Por este motivo nao Entra no Credito do Caixa.

			If SE1->E1_PREFIXO == "SIN" .AND. SE1->E1_ORIGEM = "KEXA020"
				cTipo := "2"	// A captacao somente gera sinal para SERVICOS.
			Else
				// cTipo 1 ==> Receitas de Produtos // cTipo 2==>Receitas de Servicos
				cTipo       := IIf(SE1->E1_ISS ==0,"1","2")
			Endif
			// cNivel  ==> R$, CH, CC, CD
			cNivel      := SE1->E1_NATUREZ
				
			Grava(SE1->E1_MSFIL,cTipo,cNivel,(IF(MV_PAR05==1,SE1->E1_VENCTO,SE1->E1_VENCREA)),nValor1,aMes)
		Endif
	Endif
	DBSELECTAREA("SE1")
	SE1->(DBSKIP())
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troco gerado apartir do          (Sangrias)       ³
//³ Origens: kexa170|kexa020|Loja010|LOJA020 e        ³
//³ Devolucoes visto nao estar sendo tratado p/ sist. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SE5")  // Surgir a necessidade de se criar este indice
                      // mas em funcao do produto estar fechado foi
                      // o Sr. Leandro sugeriu a criacao deste indice temporario
                      // o que pode deixar o sistema mais lento.

cChaveSE5 := "E5_MSFIL+DTOS(E5_DATA)"
#IFNDEF TOP
	cIndexSE5 := CriaTrab(nil,.f.)
	IndRegua("SE5",cIndexSE5,cChaveSE5,,,STR0060) 
	nIndexSE5 := RetIndex("SE5")
	dbSetIndex(cIndexSE5+OrdBagExt())
	dbSetOrder(nIndexSE5+1)
#ELSE
	if TcSrvType() == "AS/400"
		cIndexSE5 := CriaTrab(nil,.f.)
		IndRegua("SE5",cIndexSE5,cChaveSE5,,,STR0060) //"Selecionando Registros..."
		nIndexSE5 := RetIndex("SE5")
		dbSetOrder(nIndexSE5+1)
	else
		cOrder := SqlOrder(cChaveSE5)
	endif
#ENDIF

DbSelectArea("SE5")

MsSeek(MV_PAR03+DTOS(MV_PAR01),.T.)		//MsSeek(MV_PAR03+DTOS(MV_PAR01))

While SE5->(!EOF()) .AND. SE5->E5_MSFIL >= MV_PAR03 .AND. SE5->E5_MSFIL  <= MV_PAR04
	
	If SE5->E5_DATA < mv_par01 .OR. SE5->E5_DATA > mv_par02
		SE5->(DbSkip())
		LOOP
	EndIf
	
	
	nValor1 := SE5->E5_VALOR
	
	If cPaisLoc <> "BRA"
  	   If mv_par07 == 2   
   	   If VAL(SE5->E5_MOEDA) # nMoeda
		   	SE5->(DbSkip())
		   	LOOP
		   Endif
  	   Endif
  		nValor1 := xMoeda(SE5->E5_VALOR,val(SE5->E5_MOEDA),nMoeda,SE5->E5_DATA,nDecs+1)
	EndIf
	
	// Devolucoes
	If "DEV./"  $ SE5->E5_NATUREZ
		cTipo       := "5"
		cNivel      := STR0061 //#define STR0061  "DEVOLUCOES"
		Grava(SE5->E5_MSFIL,cTipo,cNivel,SE5->E5_DATA,nValor1,aMes)
	Endif
	
	// Troco somente outros paises
	if cPaisLoc <> "BRA"
		If SE5->E5_RECPAG == "P" .AND. UPPER(ALLTRIM(SE5->E5_NATUREZ)) == "VUELTO"
			cTipo       := "1"
			cNivel      := "VUELTO"
			Grava(SE5->E5_MSFIL,cTipo,cNivel,SE5->E5_DATA,nValor1 * -1,aMes)
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄ¿
	//³Sangrias³
	//ÀÄÄÄÄÄÄÄÄÙ
	If SE5->E5_TIPODOC == "SG" .AND. SE5->E5_RECPAG == "P"
		cTipo       := "5"
		cNivel      := STR0067 //SANGRIA
		Grava(SE5->E5_MSFIL,cTipo,cNivel,SE5->E5_DATA,nValor1,aMes)
	Endif		

 	SE5->(DBSKIP())
	
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Entra com as Despesas / Separadas por NIVEL       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE2")
//DbSetOrder(12)   //DbSetOrder(3)                        // INDX - FILIAL+VENCREA
If mv_par05 == 1                                                                          
	cChaveSe2 := "E2_MSFIL+DTOS(E2_VENCTO)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO"
Else
	cChaveSe2 := "E2_MSFIL+DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO"
Endif
#IFDEF TOP
	if TcSrvType() == "AS/400"
		cIndexSe2 := CriaTrab(nil,.f.)
		IndRegua("SE2",cIndexSe2,cChaveSe2,,,STR0060) //"Selecionando Registros..."
		nIndexSE2 := RetIndex("SE2")
		dbSetOrder(nIndexSe2+1)
	else
		cOrder := SqlOrder(cChaveSe2)
	endif
#ELSE
	cIndexSe2 := CriaTrab(nil,.f.)
	IndRegua("SE2",cIndexSe2,cChaveSe2,,,STR0060)    //"Selecionando Registros..."
	nIndexSE2 := RetIndex("SE2")
	dbSetIndex(cIndexSe2+OrdBagExt())
	dbSetOrder(nIndexSe2+1)
#ENDIF

MsSeek(MV_PAR03+DTOS(MV_PAR01),.T.)		//MsSeek(MV_PAR03+DTOS(MV_PAR01))


While SE2->(!EOF())  .AND. SE2->E2_MSFIL  >= MV_PAR03 .AND. SE2->E2_MSFIL  <= MV_PAR04
	
	If mv_par05 == 1                                                                          
		If SE2->E2_VENCTO < mv_par01 .OR. SE2->E2_VENCTO > mv_par02
			SE2->(DbSkip())
			LOOP
		Endif
	Else
		If SE2->E2_VENCREA < mv_par01 .OR. SE2->E2_VENCREA > mv_par02
			SE2->(DbSkip())
			LOOP
		Endif
   Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se houver juros na baixa, considera no relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If Empty(SE2->E2_BAIXA)
	   	nValor1:= SE2->E2_VALOR
	Else 
		If SE2->E2_SALDO > 0
			If SE2->E2_JUROS > 0 					
				nValor1:= (SE2->E2_VALOR - SE2->E2_SALDO) + SE2->E2_JUROS
			Else
				nValor1:= (SE2->E2_VALOR - SE2->E2_SALDO)
			EndIf				
		Else
			If SE2->E2_JUROS > 0
				nValor1:= SE2->E2_VALOR + SE2->E2_JUROS
			Else
				nValor1:= SE2->E2_VALOR
			EndIf			
		EndIf        
	EndIf
   
	If cPaisLoc <> "BRA"		//Ser for diferente do Brasil
		If mv_par07 == 2  //Opcao de Nao Imprimir titulos em moeda diferente de mv_par12(nMoeda)
			If SE2->E2_MOEDA <> nMoeda
				SE2->(DbSkip())
				Loop
			EndIf
		EndIf
      nValor1 := xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,nDecs+1)
	EndIf
	
   
	cFiliald := SE2->E2_MSFIL		//se2->e2_filial
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Despesas derivadas de Titulos     E2_PREFIXO= "AGD"    ³
	//³ Despesas derivadas do Fina050     E2_ORIGEM = "FINA050"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ALLTRIM(SE2->E2_PREFIXO) = "AGD" .OR.  ALLTRIM(SE2->E2_ORIGEM) = "FINA050"
		cTipo       := "5" // Despesas
		cNivel      := SE2->E2_NATUREZ

		Grava(cFiliald,cTipo,cNivel,(IF(MV_PAR05==1,SE2->E2_VENCTO,SE2->E2_VENCREA)),nValor1,aMes)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Despesas  derivadas de Compras                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF1")             // INDX - ORCAMENTO+SERIE
		DbSetOrder(1)
		
		IF MsSeek(SE2->E2_MSFIL+SE2->E2_NUM+SUBSTR(SE2->E2_PREFIXO,1,3))
			
			// Gravo o Numero dos orcamentos para retirar os Impostos Encidentes
			If ASCAN(ORC_ENTRADA,{ |X| x[1] = SE2->E2_NUM+SUBSTR(SE2->E2_PREFIXO,1,3)})=0
				AADD(ORC_ENTRADA,{SE2->E2_NUM+SUBSTR(SE2->E2_PREFIXO,1,3)})
			Endif
			
			cTipo       := "3" // Compras
			cNivel      := SE2->E2_NATUREZ
			
			Grava(cFiliald,cTipo,cNivel,(IF(MV_PAR05==1,SE2->E2_VENCTO,SE2->E2_VENCREA)),nValor1,aMes)
			
			//            SE2->(DBSKIP())
			
		Endif
	Endif
	DbselectArea("SE2")
	SE2->(DBSKIP())
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TRATA SAIDAS - IMPOSTOS A DEDUZIR                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR T = 1 TO LEN(ORC_SAIDA)
	DbSelectArea("SF2")
	DbSetOrder(1)                        // INDX FILIAL+ORCAMENTO+SERIE
	If MsSeek(xFilial("SF2")+ORC_SAIDA[T,1])

		DbSelectArea("SD2")
		DbSetOrder(3)
		If MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
				
			While !SD2->(Eof()) .AND. SD2->D2_FILIAL == xFilial("SD2") .AND.;
					SF2->F2_DOC = SD2->D2_DOC .AND. SF2->F2_SERIE = SD2->D2_SERIE .AND.;
						SF2->F2_CLIENTE = SD2->D2_CLIENTE .AND. SF2->F2_LOJA = SD2->D2_LOJA;
						.AND. Empty(SD2->D2_QTDEDEV)
	
				cFiliald     := SD2->D2_FILIAL
				
				If cPaisLoc == "BRA"
					// TRATA ICM
					cTipo       := "6"
					cNivel      := "ICM"
					Grava(cFiliald,cTipo,cNivel,SD2->D2_EMISSAO,SD2->D2_VALICM,aMes)
					// TRATA IPI
					cTipo       := "6"
					cNivel      := "IPI"
					Grava(cFiliald,cTipo,cNivel,SD2->D2_EMISSAO,SD2->D2_VALIPI,aMes)
					// TRATA ISS
					cTipo       := "6"
					cNivel      := "ISS"
					Grava(cFiliald,cTipo,cNivel,SD2->D2_EMISSAO,SD2->D2_VALISS,aMes)
				Else

					// Calcula os impostos descriminados e inclusos
					nValIvi := 0
					nValIvd := 0
						
					aImpostos := {}
						
					dbSelectArea("SF4")
					dbSetOrder(1)
					MsSeek(xFilial("SF4")+SD2->D2_TES)  //TES
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
					//³ item 															    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aImpostos := TesImpInf(SD2->D2_TES)
					
					For nX := 1 to Len(aImpostos)
						cCampo := aImpostos[nX][2]  //Nome do campo onde grava os impostos
						aTam:=TamSX3(cCampo)
						cCampo := "SD2->"+cCampo
						If aImpostos[nX][3]=="1"  //Verifica se o imposto soma no total da fatura
							nVALIVD	+=	xMoeda(&(cCampo),SF2->F2_MOEDA,nMoeda,SD2->D2_EMISSAO,nDecs+1)
						Else
							nVALIVI	+=	xMoeda(&(cCampo),SF2->F2_MOEDA,nMoeda,SD2->D2_EMISSAO,nDecs+1)
						EndIf
					Next nX
					
					If nValIvd <> 0
						cTipo       := "6"
						
						Do Case
							Case cPaisLoc == "CHI"
								cNivel      := "IVD"
							Case cPaisLoc $ "MEX|VEN|SAL|GUA" // Mexico - Venezuela - El Salvador - Guatemala
								cNivel      := "IVA"
						EndCase
						
						Grava(cFiliald,cTipo,cNivel,SF2->F2_EMISSAO,nValIvd,aMes)
					Endif
					
					If nValIvi <> 0
						cTipo       := "6"
						
						Do Case
							Case cPaisLoc == "CHI"
								cNivel      := "IVI"
							Case cPaisLoc $ "MEX|VEN|SAL|GUA" // Mexico - Venezuela - El Salvador - Guatemala
								cNivel      := "IVA"
						EndCase
						
						Grava(cFiliald,cTipo,cNivel,SF2->F2_EMISSAO,nValIvi,aMes)
					Endif
					
				Endif
				SD2->(DbSkip())
			End
		EndIf 
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TRATA ENTRADAS - IMPOSTOS A RECUPERAR             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR T = 1 TO LEN(ORC_ENTRADA)
	DbSelectArea("SF1")
	DbSetOrder(1)                        // INDX FILIAL+ORCAMENTO+SERIE
	IF MsSeek(xFilial("SF1")+ORC_ENTRADA[T,1])
		IF SF1->F1_EMISSAO >= MV_PAR01 .AND. SF1->F1_EMISSAO <= MV_PAR02
			cFiliald     := SF1->F1_FILIAL
			
			If cPaisLoc == "BRA"
				// TRATA ICM
				cTipo       := "8"
				cNivel      := "ICM"
				Grava(cFiliald,cTipo,cNivel,SF1->F1_EMISSAO,SF1->F1_VALICM,aMes)
				// TRATA IPI
				cTipo       := "8"
				cNivel      := "IPI"
				Grava(cFiliald,cTipo,cNivel,SF1->F1_EMISSAO,SF1->F1_VALIPI,aMes)
			Else
				// Calcula os impostos descriminados e inclusos
				
				DbSelectArea("SD1")
				DbSetOrder(1)
				MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
				
				nValIvi := 0
				nValIvd := 0
				
				While !SD1->(Eof()) .AND. SD1->D1_FILIAL == xFilial("SD1") .AND.;
					SF1->F1_DOC = SD1->D1_DOC .AND. SF1->F1_SERIE = SD1->D1_SERIE .AND.;
					SF1->F1_FORNECE = SD1->D1_FORNECE .AND. SF1->F1_LOJA = SD1->D1_LOJA
					
					aImpostos := {}
					
					dbSelectArea("SF4")
					dbSetOrder(1)
					MsSeek(xFilial("SF4")+SD1->D1_TES)  //TES
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
					//³ item 															   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aImpostos := TesImpInf(SD1->D1_TES)
					
					For nX := 1 to Len(aImpostos) 
						cCampo := aImpostos[nX][2]  //Nome do campo onde grava os impostos
						aTam:=TamSX3(cCampo)						
						cCampo := "SD1->"+cCampo
						If aImpostos[nX][3]=="1"  //Verifica se o imposto soma no total da fatura
							nVALIVD	+=	xMoeda(&(cCampo),SF1->F1_MOEDA,nMoeda,SD1->D1_EMISSAO,nDecs+1)
						Else
							nVALIVI	+=	xMoeda(&(cCampo),SF1->F1_MOEDA,nMoeda,SD1->D1_EMISSAO,nDecs+1)
						EndIf
					Next nX
					
					SD1->(Dbskip())
				End
				
				If nValIvd <> 0
					cTipo       := "8"
					
					Do Case
						Case cPaisLoc == "CHI"
							cNivel      := "IVD"
						Case cPaisLoc $ "MEX|VEN|SAL|GUA" // Mexico - Venezuela - El Salvador - Guatemala
							cNivel      := "IVA"
					EndCase
					
					Grava(cFiliald,cTipo,cNivel,SF1->F1_EMISSAO,nValIvd,aMes)
				Endif
				
				If nValIvi <> 0
					cTipo       := "8"
					
					Do Case
						Case cPaisLoc == "CHI"
							cNivel      := "IVI"
						Case cPaisLoc $  "MEX|VEN|SAL|GUA" // Mexico - Venezuela - El Salvador - Guatemala"
							cNivel      := "IVA"
					EndCase
					
					Grava(cFiliald,cTipo,cNivel,SF1->F1_EMISSAO,nValIvi,aMes)
				Endif
				
			Endif
			
		Endif
	Endif
Next


AA:=TRB->(RECCOUNT())
If AA == 0
	
	MsgInfo(OemToAnsi(STR0024)) // "Nenhum Registro foi encontrado."

	SET DEVICE TO SCREEN	

	TRB->(DbCloseArea())
	Ferase(cIndex+OrdBagExt())
	Ferase(cNomeArq)
	
	TOTAL->(DbCloseArea())
	Ferase(cIndex2+OrdBagExt())
	Ferase(cNomeArq2)
	
	SOMAT->(DbCloseArea())
	Ferase(cIndex3+OrdBagExt())
	Ferase(cNomeArq3)	

	Return

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ As quebras ocorrem na sequinte seguencia                 ³
	//³ Tipo 1 == Receitas Prod.                                 ³
	//³ Tipo 2 == Receitas Serv.                                 ³
	//³ Tipo 3 == Compras                                        ³
	//³ Tipo 5 == Despesas                                       ³
	//³ Tipo 6 == Impostos a Deduzir   (S)                       ³
	//³ Tipo 8 == Impostos a Recuperar (E)                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	li:=80
	SetRegua(AA)
	TRB->(DBGOTOP())
	cTipoAtu  := trb->Tipo
	cFilAtu   := trb->Filial
	While Trb->(!Eof())
	
		IncRegua()
		nLastKey := Inkey()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancelamento pelo operador                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lEnd
			@PROW()+1,001 PSAY  OemToAnsi(STR0025) // "Operacao Cancelada pelo Operador"
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cabecalho                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If li >= 58
			li:=Quebra(cTipoAtu,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,LI)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebras com Totais                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipoAtu # TRB->TIPO
			
			li:=li+1
			li:=ImpQuebra(OemToAnsi(STR0022)+"...      ",cFilAtu,cTipoAtu,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,"TOTAL")   // Imprime Somatoria da Quebra
			
			cTipoAtu := TRB->TIPO
			
			li:=li+2
			li:=ImpDescri(cTipoAtu,LI)            // Descricao do Proximo Detalhe
			li:=li+1
			
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Detalhe do Relatorio                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		li:=li+1
		li:=ImpDetalhe(MV_PAR01,li)
		
		TRB->(DBSKIP())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Resultado do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ficou neste ponto a finalizacao em funcao de filial      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TRB->(Eof()) .OR. cFilAtu # trb->Filial
	     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime ultima quebra                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			li:=li+1
			// Imprime Somatoria da Quebra
			li:=ImpQuebra(OemToAnsi(STR0022)+"...      ",cFilAtu,cTipoAtu,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,"TOTAL")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Final - Somatoria da Filial Corrente             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			li:=ImpFinal(cFilAtu,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,"TOTAL")
			DbSelectArea("TRB")
			If TRB->(Eof())
				Exit
			Endif
	      nTotFilial:= nTotFilial + 1
			cFilAtu   := Trb->Filial  // Inicializa Relatorio
			li:=80                    // Troca Filial
		Endif
	Enddo
	
	
	If nTotFilial <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cabecalho                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If li >= 58
			li:=Quebra(cTipoAtu,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,LI)
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Final - Somatoria de Todas as Filias             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		li:=ImpFinal(cFilAtu,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,"SOMAT")
	
	Endif

Endif

TRB->(DbCloseArea())
Ferase(cIndex+OrdBagExt())
Ferase(cNomeArq)

TOTAL->(DbCloseArea())
Ferase(cIndex2+OrdBagExt())
Ferase(cNomeArq2)

SOMAT->(DbCloseArea())
Ferase(cIndex3+OrdBagExt())
Ferase(cNomeArq3)


Roda(0,"",cTamanho)

#IFNDEF TOP
	dbSelectArea("SE1")
	dbClearFil(NIL)
	RetIndex( "SE1" )
	If !Empty(cIndexSE1)
		FErase (cIndexSE1+OrdBagExt())
	Endif
	dbSetOrder(1)
#ELSE
	if TcSrvType() <> "AS/400"
		dbSelectArea("SE1")
		dbCloseArea()
		ChKFile("SE1")
		dbSelectArea("SE1")
		dbSetOrder(1)
	else
		dbSelectArea("SE1")
		dbClearFil(NIL)
		RetIndex( "SE1" )
		If !Empty(cIndexSE1)
			FErase (cIndexSE1+OrdBagExt())
		Endif
		dbSetOrder(1)
	endif
#ENDIF




#IFNDEF TOP
	dbSelectArea( "SE2" )
	dbClearFil(NIL)
	RetIndex( "SE2" )
	If !Empty(cIndexSE2)
		FErase (cIndexSE2+OrdBagExt())
	Endif
	dbSetOrder(1)
#ELSE
	if TcSrvType() <> "AS/400"
		dbSelectArea("SE2")
		dbCloseArea()
		ChKFile("SE2")
		dbSetOrder(1)
	else
		dbSelectArea( "SE2" )
		dbClearFil(NIL)
		RetIndex( "SE2" )
		If !Empty(cIndexSE2)
			FErase (cIndexSE2+OrdBagExt())
		Endif
		dbSetOrder(1)
	endif
#ENDIF


#IFNDEF TOP
	dbSelectArea("SE5")
	dbClearFil(NIL)
	RetIndex( "SE5" )
	If !Empty(cIndexSE5)
		FErase (cIndexSE5+OrdBagExt())
	Endif
	dbSetOrder(1)
#ELSE
	if TcSrvType() <> "AS/400"
		dbSelectArea("SE5")
		dbCloseArea()
		ChKFile("SE5")
		dbSelectArea("SE5")
		dbSetOrder(1)
	else
		dbSelectArea("SE5")
		dbClearFil(NIL)
		RetIndex( "SE5" )
		If !Empty(cIndexSE5)
			FErase (cIndexSE5+OrdBagExt())
		Endif
		dbSetOrder(1)
	endif
#ENDIF


If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ImpFinal  ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define o Resultado // Lucro                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpFinal(cFiliald,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)

Private aResGeral:={}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o Resultado                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aResGeral,{0,0,0,0,0,0,0,0,0,0,0,0,0})


// Titulo Resultado
li:=li+2

If cAlias == "TOTAL"
	li:=ImpDescri("RF",LI)  // RESULTADO - FILIAL XX
ELSE
	li:=ImpDescri("R",LI)   // RESULTADO
Endif

li:=li+1


// Apensa adiona a Matriz o 1 item (Receitas de Produtos)
li:=GeraResul("              ",cFiliald,"1",aResGeral,LI,MV_PAR01,"+",cAlias)
// (+) Receitas Produtos
li:=ImpQuebra(OemToAnsi(STR0033),cFiliald,"1",MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)
// (+) Receitas Servicos
li:=ImpQuebra(OemToAnsi(STR0034),cFiliald,"2",MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)
// (=) Total
li:=GeraResul(OemToAnsi(STR0035),cFiliald,"2",aResGeral,LI,MV_PAR01,"+",cAlias)
// (-) Compras ctipo == 3           Compras
li:=ImpQuebra(OemToAnsi(STR0036),cFiliald,"3",MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)
// (=) Liquido
li:=GeraResul(OemToAnsi(STR0037),cFiliald,"3",aResGeral,LI,MV_PAR01,"-",cAlias)
// (-) Despesas
li:=ImpQuebra(OemToAnsi(STR0038),cFiliald,"5",MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)
// (=) Total
li:=GeraResul(OemToAnsi(STR0035),cFiliald,"5",aResGeral,LI,MV_PAR01,"-",cAlias)

Return(li)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GeraResul ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera o Resultado                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraResul(cTit_Desc,cFiliald,cTipoSoma,aResGeral,LI,MV_PAR01,cSinal,cAlias)

Local i        := 0
Local nMes     := month(MV_PAR01)
Local nYear    := Year(MV_PAR01)
Local nSoma    := 0
Local I        := 0
Local XI       := 0


If cAlias == "TOTAL"                // Executa a Soma por Filial

	DbSelectArea("TOTAL")
	DbSetorder(1)
	IF MsSeek(cFiliald+cTipoSoma)
		For  I = 1 to 12
			If nMes > 12
				nMes := 1
				nYear:= nYear+ 1
			Endif
			IF cSinal="+"
				aResGeral[1][i]:= aResGeral[1][i] + TOTAL->&(aMes[nMes,2]+strzero(nYear,4))
			Else
				aResGeral[1][i]:= aResGeral[1][i] - TOTAL->&(aMes[nMes,2]+strzero(nYear,4))
			Endif
			nSoma:=nSoma+aResGeral[1][i]
			nMes:=nMes + 1
		Next I
	Else
		// Apenas Soma para chegar no valor atual
		For I=1 to 12
			nSoma:=nSoma+aResGeral[1][i]
		Next
	Endif

else                      // Executa a Soma de Todas as Filiais

	DbSelectArea("SOMAT")
	DbSetorder(1)
	IF MsSeek(cTipoSoma)
		For  I = 1 to 12
			If nMes > 12
				nMes := 1
				nYear:= nYear+ 1
			Endif
			IF cSinal="+"
				aResGeral[1][i]:= aResGeral[1][i] + SOMAT->&(aMes[nMes,2]+strzero(nYear,4))
			Else
				aResGeral[1][i]:= aResGeral[1][i] - SOMAT->&(aMes[nMes,2]+strzero(nYear,4))
			Endif
			nSoma:=nSoma+aResGeral[1][i]
			nMes:=nMes + 1
		Next I
	Else
		// Apenas Soma para chegar no valor atual
		For I=1 to 12
			nSoma:=nSoma+aResGeral[1][i]
		Next
	Endif

Endif

// Imprime o Resultado
If cTipoSoma#"1"
	li:=li+1
	@ li,000 pSay cTit_Desc
	For XI = 1 to 12
		@ li,pCol() PSay  aResGeral[1][XI] PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda) //"@E 999,999,999.99"
	NEXT XI
	@ li,pCol() PSay  nSoma PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)
	li:=li+1
Endif

Return(LI)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Quebra    ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define o Tipo de Quebra do Relatorio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja             									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Quebra(cTipo,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,LI)

Local nMes        := month(MV_PAR01)
Local nYear       := Year(MV_PAR01)
Local xi

cCabec1           := "."+space(24)

For xi = 1 to 12
	If nMes > 12
		nMes := 1
		nYear:= nYear+ 1
	Endif
	cCabec1 := cCabec1 + aMes[nMes,2] + SPACE(11)
	nMes:=nMes + 1
Next

cCabec1 := cCabec1 + aMes[13,2]
cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)

li:=PRow()+2
li:=ImpDescri(cTipo,LI)
li:=li+1

Return(li)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ImpDescri ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define o Tipo de Quebra do Relatorio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 							            					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDescri(cTipoAtu,LI)

Do Case
	Case cTipoAtu == "1"
		@ li,000 PSay OemToAnsi(STR0027)       // "RECEITAS DE  PRODUTOS"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0027))
	Case cTipoAtu == "2"
		@ li,000 PSay OemToAnsi(STR0028)       // "RECEITAS  DE  SERVICOS"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0028))
	Case cTipoAtu == "3"
		@ li,000 PSay OemToAnsi(STR0047)       // "COMPRAS"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0047))
	Case cTipoAtu == "5"
		@ li,000 PSay OemToAnsi(STR0050)       // "DESPESAS"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0050))
	Case cTipoAtu == "6"
		@ li,000 PSay OemToAnsi(STR0030)       // "IMPOSTOS A DEDUZIR"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0030))
	Case cTipoAtu == "8"                            
		@ li,000 PSay OemToAnsi(STR0031)       // "IMPOSTOS A RECUPERAR"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0031))
	Case cTipoAtu == "9"
		@ li,000 PSay OemToAnsi(STR0061)   // "DEVOLUCOES"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0061))
	Case cTipoAtu == "R"
		@ li,000 PSay OemToAnsi(STR0062)      //"R E S U L T A D O    G E R A L"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0062))
	Case cTipoAtu == "RF"
		@ li,000 PSay OemToAnsi(STR0063) +": "+cFilAtu	//"R E S U L T A D O -  F I L I A L"
		li:=li+1
		@ li,000 PSay Replicate("-",len(STR0063+": "+cFilAtu))
Endcase

return(LI)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ImpDetalhe³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime as Detalhes                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 											            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDetalhe(MV_PAR01,li)

Local i
nMes        := month(MV_PAR01)
nYear       := Year(MV_PAR01) 



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As quebras ocorrem na sequinte seguencia                 ³
//³ Tipo 1 == Receitas Prod.                                 ³
//³ Tipo 2 == Receitas Serv.                                 ³
//³ Tipo 3 == Compras                                        ³
//³ Tipo 5 == Despesas                                       ³
//³ Tipo 6 == Impostos a Deduzir   (S)                       ³
//³ Tipo 8 == Impostos a Recuperar (E)                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ li,000 pSay TRB->NIVEL

For i = 1 to 12
	If nMes > 12
		nMes := 1
		nYear:= nYear+ 1
	Endif
	@ li,pCol() PSay  TRB->&(aMes[nMes,2]+strzero(nYear,4)) PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)
	nMes:=nMes + 1
Next
@ li,pCol() PSay  TRB->&(aMes[13,2]) PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)

Return(LI)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ImpQuebra³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime as Totais das Quebras                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpQuebra(cTit_Desc,cFiliald,cTipo,MV_PAR01,LI,cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,cAlias)

Local nMes        := month(MV_PAR01)
Local nYear       := Year(MV_PAR01)
Local i           := 0
Local cNivel      := ""
Local lAchou      := .T.
Local nSoma       := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As quebras ocorrem na sequinte seguencia                 ³
//³ Tipo 1 == Receitas Prod.                                 ³
//³ Tipo 2 == Receitas Serv.                                 ³
//³ Tipo 3 == Compras                                        ³
//³ Tipo 5 == Despesas                                       ³
//³ Tipo 6 == Impostos a Deduzir   (S)                       ³
//³ Tipo 8 == Impostos a Recuperar (E)                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cAlias == "TOTAL"
	DbSelectArea("TOTAL")
	DbSetOrder(1)
	IF !MsSeek(cFiliald+cTipo+cNivel)
		lAchou:=.F.
	Endif
Else
	DbSelectArea("SOMAT")
	DbSetOrder(1)
	IF !MsSeek(cTipo+cNivel)
		lAchou:=.F.
	Endif
Endif


If li >= 58
	li:=Quebra(@cTipo,@cTitulo,@cCabec1,@cCabec2,@cNomeprog,@cTamanho,@LI)
Endif


li:=li+1
@ li,00      pSay Substr(cTit_Desc,1,14)  // "TOTAL...."
For i = 1 to 12
	If nMes > 12
		nMes := 1
		nYear:= nYear+ 1
	Endif
	If lAchou
		@ li,pCol() PSay  &(cAlias+"->"+aMes[nMes,2]+strzero(nYear,4)) PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)
		nSoma:=&(cAlias+"->"+aMes[13,2])
	Else
		@ li,pCol() PSay  0.00 PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)
		nSoma:=0.00
	Endif
	nMes:=nMes + 1
Next
@ li,pCol() PSay  nSoma PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda)
li:=li+1
DbSelectArea("TRB")

Return(LI)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Grava    ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³    Grava arquivo Temporario                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Grava(cFiliald,cTipo,cNivel,dEmissao,nValor,aMes)

nMes        := month(dEmissao)
nYear       := Year(dEmissao)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As quebras ocorrem na sequinte seguencia                 ³
//³ Tipo 1 == Receitas Prod.                                 ³
//³ Tipo 2 == Receitas Serv.                                 ³
//³ Tipo 3 == Compras                                        ³
//³ Tipo 5 == Despesas                                       ³
//³ Tipo 6 == Impostos a Deduzir   (S)                       ³
//³ Tipo 8 == Impostos a Recuperar (E)                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GRAVA DETALHE NO TRB                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cTipo  :=Alltrim(cTipo)  // Grupo do Relatorio
//cNivel :=Alltrim(cNivel) // Natureza do Grupo
DbselectArea("TRB")
DbSetOrder(1)
If (MsSeek(cFiliald+cTipo+cNivel))
	Reclock("TRB",.F.)
	// Lanca no Mes
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= TRB->&(aMes[nMes,2]+strzero(nYear,4)) + nValor
	// Lanca no Total do Item
	Field->&(aMes[13,2]):= TRB->&(aMes[13,2]) + nValor
	MsUnlock()
Else
	Reclock("TRB",.T.)
	Field->FILIAL   := cFiliald
	Field->TIPO     := cTipo
	Field->NIVEL    := cNivel
	// Lanca no Mes
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= nValor
	// Lanca no Total do Item
	Field->&(aMes[13,2]):= nValor
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GRAVA SUBTOTAIS NO ARQUIVO TOTAL                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	case cTipo == "1"
		cNivel = Substr(OemToAnsi(STR0034),1,14) //"Rec.Producto(+)"
	case cTipo == "2"
		cNivel = Substr(OemToAnsi(STR0035),1,14) //"Rec.Servicio(+)"
	case cTipo == "3"
		cNivel = Substr(OemToAnsi(STR0048),1,14)  //"Compras     (-)"
	case cTipo == "5"
		cNivel = Substr(OemToAnsi(STR0049),1,14)  //"Despesas    (-)"
	case cTipo == "6"
		cNivel = Substr(OemToAnsi(STR0037),1,14) //"Imp.Deducir (-)"
	case cTipo == "8"
		cNivel = Substr(OemToAnsi(STR0038),1,14) //"Imp.Recupera(+)"
Endcase

DbselectArea("TOTAL")
DbSetOrder(1)
If MsSeek(cFiliald+cTipo)
	Reclock("TOTAL",.F.)
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= TOTAL->&(aMes[nMes,2]+strzero(nYear,4)) + nValor
	Field->&(aMes[13,2]):= TOTAL->&(aMes[13,2]) + nValor
	MsUnlock()
Else
	Reclock("TOTAL",.T.)
	Field->FILIAL   := cFiliald
	Field->TIPO     := cTipo
	Field->NIVEL    := cNivel
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= nValor
	Field->&(aMes[13,2]):= nValor
	MsUnlock()
Endif


// Somatoria de Totas as Filials
DbselectArea("SOMAT")
DbSetOrder(1)
If MsSeek(cTipo)
	Reclock("SOMAT",.F.)
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= SOMAT->&(aMes[nMes,2]+strzero(nYear,4)) + nValor
	Field->&(aMes[13,2]):= SOMAT->&(aMes[13,2]) + nValor
	MsUnlock()
Else
	Reclock("SOMAT",.T.)
	Field->FILIAL   := cFiliald
	Field->TIPO     := cTipo
	Field->NIVEL    := cNivel
	Field->&(aMes[nMes,2]+strzero(nYear,4)):= nValor
	Field->&(aMes[13,2]):= nValor
	MsUnlock()
Endif



Return (.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ VALPAR01 ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data Inicial do Parametro                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValPAR01()

If Empty(MV_PAR01)
	MsgInfo(OemToAnsi(STR0039)) // "E obrigatorio o preenchimento da Data Inicial e Final."
	Return(.F.)
Endif

RETURN (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ VALPAR02 ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data no Parametro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 											                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValPAR02()

do case
	case Empty(MV_PAR02)
		MsgInfo(OemToAnsi(STR0039)) // "E obrigatorio o preenchimento da Data Inicial e Final.")
		return(.F.)
	case MV_PAR02 < MV_PAR01
		MsgInfo(OemToAnsi(STR0040)) // "A data Inicial deve ser Menor que a data Final.")
		return(.F.)
	case year(MV_PAR02) > (year(MV_PAR01)+1)
		MsgInfo(OemToAnsi(STR0041)) // "Perido maximo aceitavel de 12 meses.")
		return(.F.)
	case month(MV_PAR02) >= month(MV_PAR01) .AND. year(MV_PAR02) > year(MV_PAR01)
		MsgInfo(OemToAnsi(STR0042)) // "Perido maximo aceitavel de 12 meses.")
		return(.F.)
Endcase

RETURN (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ VALPAR04 ³ Autor ³ Almeida               ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data no Parametro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 											            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValPAR04()

If MV_PAR04 < MV_PAR03
	MsgInfo(OemToAnsi(STR0045)) //"O Cod. da Filial Inicial deve ser menor que o Cod. da Filial Final"
	Return(.F.)
Endif

Return(.T.)



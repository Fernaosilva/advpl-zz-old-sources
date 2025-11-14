#include "rwmake.ch"    
#include "KEXR180.ch"    
/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR180	³ Autor ³ ALMEIDA               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Movimentacao de Conta Corrente          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ KEXR180(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao tem												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KODAK		 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³  Progr  ³      Descricao da Alteracao    		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 15/09/00 ³ Ronaldo ³ Juncao com o relatorio KEXR190 (Contas Corrente) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 22/09/00 ³ Humberto³ Inclusao de Paramero Sintetico/Analitico         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 27/11/00 ³ Kelly   ³ Inclusao do Flag E1_CORRENT  para imprimir "so-  ³±±
±±³          ³         ³ mente" Clientes Conta Corrente.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 11/04/04 ³ Vanderlei Piasse                                           ³±±
±±³			 ³ Adaptado para Guatemala as mesmas condicoes de Venezuela	  ³±±
±±³			 ³ pelo fato da NF ter o mesmo tamanho.                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ 10/11/04 ³ Priscila Prado                                             ³±±
±±³			 ³ Adaptado para Nicaragua, devido ao tamanho da NF possuir   ³±±
±±³			 ³ 12 caracteres.                                         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR180()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := OemToAnsi(STR0001)  //"Imprime Movimentacao de Conta Corrente do Cliente com base"
Local cDesc2      := OemToAnsi(STR0002)  //"nos parametros informados.                                "
Local cDesc3      := OemToAnsi(STR0003)  //"Relatorio de Movimentacao de Conta Corrente"                              
Local aRegs       := {}  
Local aHelpPerg   := {}
Local aTipoCli    := {}
Local cTipoCli    := ""
Local _nI

Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SE1"
Private cTitulo   := OemToAnsi(STR0003) //"Relatorio de Movimentacao de Conta Corrente"
Private cPerg     := "KEXR18"
Private cWnrel    := "KEXR180"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }  //Zebrado, Administracao
Private lEnd	  := .F.
           
/*Do Case
   Case cPaisLoc == "BRA"
      Private aOrdem    := {OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0010)}  //"Data/Cliente","Data/Nome do Cliente"," Por CGC/CPF"
   Case cPaisLoc $ "CHI|SAL"
      Private aOrdem    := {OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0037)}  //"Data/Cliente","Data/Nome do Cliente","Por RUT/Fecha"	   
   Case cPaisLoc ==  "MEX"
      Private aOrdem    := {OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0053)}  //"Data/Cliente","Data/Nome do Cliente","Por RFC/Fecha"	
   Case cPaisLoc $ "VEN|GUA"
      Private aOrdem    := {OemToAnsi(STR0008),OemToAnsi(STR0009),OemToAnsi(STR0060)}  //"Data/Cliente","Data/Nome do Cliente","Por RIF/Fecha"	   
EndCAse  
*/                            

// Serve para todos os países. (Priscila)
Private aOrdem    := {STR0008,STR0009,"Por "+RetTitle("A1_CGC")}  //"Data/Cliente","Data/Nome do Cliente","Por RIF/Fecha"	   

Kxr180Perg()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Atualização de help das perguntas   
//  Parametros: Primeiro - String de identificacao da pergunta
//              Segundo  - String do CH que corresponde ao help da pergunta
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

// Busca os tipos de cliente no X3_COMBO do A1_TIPO para compor o help dos parametros 03/04
aTipoCli := RetSx3Box(Posicione("SX3",2,"A1_TIPO","X3_CBOX"),,,14)
For _nI := 1 to Len(aTipoCli)
   cTipoCli += " "+Alltrim(aTipoCli[_nI,1])
Next

AADD(aHelpPerg, {"P.KEXR1801.", STR0067})
AADD(aHelpPerg, {"P.KEXR1802.", STR0068})
AADD(aHelpPerg, {"P.KEXR1803.", STR0069+cTipoCli})
AADD(aHelpPerg, {"P.KEXR1804.", STR0070+cTipoCli})
AADD(aHelpPerg, {"P.KEXR1805.", STR0071})
AADD(aHelpPerg, {"P.KEXR1806.", STR0072})
AADD(aHelpPerg, {"P.KEXR1807.", STR0073})
AADD(aHelpPerg, {"P.KEXR1808.", STR0074})
AADD(aHelpPerg, {"P.KEXR1809.", STR0075})
AADD(aHelpPerg, {"P.KEXR1810.", STR0076})
AADD(aHelpPerg, {"P.KEXR1811.", STR0077})
AADD(aHelpPerg, {"P.KEXR1812.", STR0078})
AADD(aHelpPerg, {"P.KEXR1813.", STR0079})

ValidHelp(aHelpPerg)                                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros³
//³ mv_par01	  // Cliente de     	 	 ³
//³ mv_par02	  // Cliente Ate       	 ³
//³ mv_par03	  // Tipo Cliente de   	 ³
//³ mv_par04	  // Tipo Cliente ate  	 ³
//³ mv_par05	  // Data de    	     	 ³
//³ mv_par06	  // Data ate		 	 	 ³
//³ mv_par07	  // Nome de   			 ³
//³ mv_par08	  // Nome ate   		 	 ³
//³ mv_par09	  // CPF/CGC de   		 ³
//³ mv_par10	  // CPF/CGC ate   		 ³
//³ mv_par11	  // Tipo de Impressao   ³
//³ mv_par12	  // Moeda      		 	 ³
//³ mv_par13	  // Outras Moedas       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| LJR180Imp(cTamanho)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Auditoria de Envelopes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR180Imp(cTamanho) 

Local cCabec1     := ""   
Local cCabec2     := ""   
Local cnomeprog   := "KEXR180"
Local aCampos     := {}          
Local nDecs	

If cPaisLoc <> "BRA"
	nDecs	      := GetMv("MV_CENT"+(IIF(mv_par12>1,STR(mv_par12,1),""))) 
Else
	nDecs       := GetMv("MV_CENT")
EndIf	

Private li        := 80
Private nSaldoTot := 0
Private nSaldoCli := 0
Private nSaldoDat := 0
Private nSaldoMes := 0
Private nValorTot := 0
Private nValorCli := 0
Private nValorDat := 0
Private nValorMes := 0
Private nTotReg   := 0
Private nSal      := 0
Private nVal      := 0
Private nAntCliente, nAntNomCli, nAntCGC, nAntLoja, nAntData, nAntMes
Private nOpc      := 0
Private nMoeda      := IIf(cPaisLoc <> "BRA",mv_par12,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra por Data                                   ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndSE1  := CriaTrab(nil,.f.)
DbSelectArea("SE1")
DbSetorder(1)
cChavSE1 := IndexKey()  // Filial+Cliente+dtos(data)+Status
IndRegua("SE1",cIndSE1,cChavSE1,,Lr070chec(),OemToAnsi(STR0021))  //"Aguarde...Gerando Arquivo..."
//nIndSE1  := RetIndex("SE1")
dbSelectArea("SE1")
//#IFNDEF TOP			//Desabilitado por causa do Btrieve
//	dbSetIndex(cIndSE1+OrdBagExt())
//#ENDIF
//dbSetOrder(nIndSE1+1)
//dbGoTop()

If Bof() .And. EOF()
   Set Device To Screen
   MsgInfo(OemToAnsi(STR0022))  //"Nao existem dados para este relatorio. Verifique os parametros."
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Restaura os indices 					               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   RetIndex("SE1")
   Set Filter To
   dbGoTop()
   Ferase(cIndSE1+OrdBagExt())
   Return
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo temporario que ira receber a selecao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam := TamSX3("E1_CLIENTE")        
AADD(aCampos,{"E1_CLIENTE","C",aTam[1],aTam[2]})
aTam := TamSX3("E1_LOJA")  
AADD(aCampos,{"E1_LOJA","C",aTam[1],aTam[2]})  
aTam := TamSX3("A1_CGC")  
AADD(aCampos,{"A1_CGC","C",aTam[1],aTam[2]})  
aTam := TamSX3("A1_NREDUZ")        
AADD(aCampos,{"A1_NREDUZ","C",aTam[1],aTam[2]})
aTam := TamSX3("A1_TEL")  
AADD(aCampos,{"A1_TEL","C",aTam[1],aTam[2]})  
aTam := TamSX3("E1_PREFIXO")  
AADD(aCampos,{"E1_PREFIXO","C",aTam[1],aTam[2]})  
aTam := TamSX3("E1_NUM")  
AADD(aCampos,{"E1_NUM","C",aTam[1],aTam[2]})  
aTam := TamSX3("E1_PARCELA")  
AADD(aCampos,{"E1_PARCELA","C",aTam[1],aTam[2]})  
aTam := TamSX3("A1_TIPO")
AADD(aCampos,{"A1_TIPO","C",aTam[1],aTam[2]})
aTam := TamSX3("A1_ULTCOM")  
AADD(aCampos,{"A1_ULTCOM" ,"D",aTam[1],aTam[2]})  
aTam := TamSX3("E1_TIPO")
AADD(aCampos,{"E1_TIPO","C",aTam[1],aTam[2]})
aTam := TamSX3("E1_EMISSAO")
AADD(aCampos,{"E1_EMISSAO","D",aTam[1],aTam[2]})
aTam := TamSX3("E1_VALOR")
AADD(aCampos,{"E1_VALOR","N",aTam[1],aTam[2]})
aTam := TamSX3("E1_SALDO")
AADD(aCampos,{"E1_SALDO","N",aTam[1],aTam[2]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Temporario                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomeArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os itens Selecionados                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SE1->(DBGOTOP())
While SE1->(!EOF())

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se e' Cliente Conta Corrente             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      If	SE1->E1_CORRENT <> "S"
			SE1->(DBSKIP())
         LOOP
      Endif   			
			
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Filtra SA1 conforme os parametros                 ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      SA1->(Dbseek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
       
      If !(SA1->A1_COD    >= mv_par01 .And. SA1->A1_COD   <= mv_par02 .And.;
           SA1->A1_TIPO   >= mv_par03 .And. SA1->A1_TIPO   <= mv_par04 .And.;
           SA1->A1_NREDUZ >= mv_par07 .And. SA1->A1_NREDUZ <= mv_par08 .And.;
           SA1->A1_CGC    >= mv_par09 .And. SA1->A1_CGC    <=mv_par10)
         SE1->(DBSKIP())
         LOOP
      Endif   
      
		If cPaisLoc <> "BRA"		//Ser for diferente do Brasil 
      	  If mv_par13 == 2  //Opcao de Nao Imprimir titulos em moeda diferente de mv_par12(nMoeda)
	         If SE1->E1_MOEDA != nMoeda
	            SE1->(DbSkip())
	            Loop
	         EndIf
	      EndIf    
        EndIf
      
      Reclock("TRB",.T.)
      TRB->E1_CLIENTE := SE1->E1_CLIENTE
      TRB->A1_CGC     := SA1->A1_CGC  
      TRB->E1_LOJA    := SE1->E1_LOJA  
      TRB->A1_NREDUZ  := SA1->A1_NREDUZ
      TRB->A1_TEL     := SA1->A1_TEL  
      TRB->E1_PREFIXO := SE1->E1_PREFIXO  
      TRB->E1_NUM     := SE1->E1_NUM  
      TRB->A1_TIPO    := SA1->A1_TIPO  
      TRB->A1_ULTCOM  := SA1->A1_ULTCOM 
      TRB->E1_TIPO    := SE1->E1_TIPO
      TRB->E1_EMISSAO := SE1->E1_EMISSAO
      TRB->E1_VALOR   := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,nDecs+1)
      TRB->E1_SALDO   := xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,nDecs+1)      
      
      MsUnlock()   
      SE1->(DBSKIP())
Enddo
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ha registros                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If RecCount() == 0
   TRB->(DbCloseArea())
   Ferase(cNomeArq) 
   Ferase(cIndSE1+OrdBagExt())
   RetIndex("SE1")   
   MsgInfo(OemToAnsi(STR0022))  //"Nao existem dados para este relatorio. Verifique os parametros."
   Return 
Endif
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexa por Cliente / Emissao , Nome/Emissao , CGC/Emissao          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cIndex	 := CriaTrab(nil,.f.)
IF MV_PAR11 == 1
	Do Case
		Case aReturn[8] == 1
			cCond2   := "E1_CLIENTE+E1_LOJA+DTOS(E1_EMISSAO)"                                                                                                                                                              
			
			Do Case
			   Case cPaisLoc == "BRA"			
	   			   cCabec1  := OemToAnsi(STR0024) //"CLIENTE  LJ     CGC/CPF        NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			   Case cPaisLoc $ "CHI|SAL"						
				   cCabec1  := OemToAnsi(STR0040) //"CLIENTE  LJ       RUT          NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"			
			   Case cPaisLoc == "MEX"						
				   cCabec1  := OemToAnsi(STR0056) //"CLIENTE  LJ       RFC          NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"					   
			   Case cPaisLoc $ "VEN|GUA|NIC"	
				   cCabec1  := OemToAnsi(STR0063) //"CLIENTE  LJ       RIF          NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"					   				   
			EndCase
			  
			cTitulo := cTitulo + " - " + STR0008 + " - " +STR0032
		Case aReturn[8] == 2
		   cCond2   := "A1_NREDUZ+DTOS(E1_EMISSAO)"
		   
		    Do Case
			   Case cPaisLoc == "BRA"			
			       cCabec1  :=  OemToAnsi(STR0025) //"NOME DO CLIENTE       CLIENTE  LJ     CGC/CPF         TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
		       Case cPaisLoc $ "CHI|SAL"
			       cCabec1  :=  OemToAnsi(STR0041) //"NOME DO CLIENTE       CLIENTE  LJ       RUT           TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		    
		       Case cPaisLoc == "MEX"
			       cCabec1  :=  OemToAnsi(STR0057) //"NOME DO CLIENTE       CLIENTE  LJ       RFC           TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		    		       
			    Case cPaisLoc $ "VEN|GUA|NIC"
			       cCabec1 := OemToAnsi(STR0064) //"NOME DO CLIENTE       CLIENTE  LJ       RIF           TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		    		       
		    EndCase
		       
			cTitulo := cTitulo + " - " + STR0009 + " - " +STR0032		   
		Case aReturn[8] == 3
		   cCond2   := "A1_CGC+DTOS(E1_EMISSAO)"                                                                                                                                                                           
		   
		   Do Case
		      Case cPaisLoc == "BRA"		   
			      cCabec1  :=  OemToAnsi(STR0026) //"   CGC/CPF      CLIENTE  LJ    NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			      cTitulo := cTitulo + " - " + STR0010 + " - " +STR0032		   
		      Case cPaisLoc $ "CHI|SAL"
			      cCabec1  :=  OemToAnsi(STR0042) //"     RUT        CLIENTE  LJ    NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		   
			      cTitulo := cTitulo + " - " + STR0037 + " - " +STR0032		   		   
		      Case cPaisLoc == "MEX"
			      cCabec1  :=  OemToAnsi(STR0058) //"     RFC        CLIENTE  LJ    NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		   
			   Case cPaisLoc == "VEN|GUA"
			      cCabec1  :=  OemToAnsi(STR0065) //"     RIF        CLIENTE  LJ    NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"		   			      
			      cTitulo := cTitulo + " - " + STR0053 + " - " +STR0032		   		   		      			      
		   EndCase
		   
	EndCase	    
ELSE	
	Do Case
		Case aReturn[8] == 1
			cCond2   := "E1_CLIENTE+E1_LOJA+DTOS(E1_EMISSAO)"
			cCabec1  := OemToAnsi(STR0034) //"CLIENTE                                                                                                                  DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			cTitulo := cTitulo + " - " + STR0008 + " - " +STR0033			
		Case aReturn[8] == 2
		   cCond2   := "A1_NREDUZ+DTOS(E1_EMISSAO)"
		   cCabec1  :=  OemToAnsi(STR0035) //"NOME DO CLIENTE                                                                                                          DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			cTitulo := cTitulo + " - " + STR0009 + " - " +STR0033					   
		Case aReturn[8] == 3
		   cCond2   := "A1_CGC+DTOS(E1_EMISSAO)"
		   
		   Do Case
		      Case cPaisLoc == "BRA"		   
			      cCabec1  :=  OemToAnsi(STR0036) //"   CGC/CPF                                                                                                               DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			      cTitulo := cTitulo + " - " + STR0010 + " - " +STR0033					   
		      Case cPaisLoc $ "CHI|SAL"
			      cCabec1  :=  OemToAnsi(STR0043) //"     RUT                                                                                                                 DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
			      cTitulo := cTitulo + " - " + STR0037 + " - " +STR0033					   		   
		      Case cPaisLoc == "MEX"
			      cCabec1  :=  OemToAnsi(STR0059) //"     RFC                                                                                                                 DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
		      Case cPaisLoc == "VEN|GUA|NIC"
			      cCabec1  :=  OemToAnsi(STR0066) //"     RIF                                                                                                                 DATA EMISSAO        VR.TOTAL            SALDO ATUAL"			      
			      cTitulo := cTitulo + " - " + STR0053 + " - " +STR0033					   		   		      
		   EndCase
		      
	EndCase	    
ENDIF
IndRegua("TRB",cIndex,cCond2,,,OemToAnsi(STR0021))  //"Aguarde...Gerando Arquivo..."
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dBSetOrder(1)
       
SetRegua(RecCount())

TRB->(DBGOTOP())

nAntCliente := TRB->E1_CLIENTE
nAntLoja    := TRB->E1_LOJA
nAntNomCli  := TRB->A1_NREDUZ
nAntCGC     := TRB->A1_CGC
nAntData    := TRB->E1_EMISSAO
nAntMes     := Month(TRB->E1_EMISSAO)

While TRB->(!Eof()) 
	  
      IncRegua()
      nLastKey := Inkey()
      
      IF lEnd  // CANCELADO PELO OPERADOR
		   @PROW()+1,001 PSAY OemToAnsi(STR0007)// "Operacao Cancelada pelo Operador"
		   Exit
	   EndIf 
	  
      If li >= 58
	      cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	      li := PROW() + 1		//6
	   End
	   
	   QuebraCli()   
	   
	  /*/
     "CLIENTE  LJ     CGC/CPF        NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
Ord1  xxxxxx   xx  xxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxx  xxx xxxxxx x       x      99/99/99      xxx            xx/xx/xx        999.999.999,99      999.999.999,99     
     "NOME DO CLIENTE       CLIENTE  LJ     CGC/CPF         TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
Ord2  xxxxxxxxxxxxxxxxxxxx  xxxxxx   xx  xxxxxxxxxxxxxx  
     "   CGC/CPF      CLIENTE  LJ    NOME DO CLIENTE        TELEFONE      NUMERO TITULO   CLASSE    DT.ULT.VD   TIPO TIT.      DATA EMISSAO        VR.TOTAL            SALDO ATUAL"
Ord3  xxxxxxxxxxxxxx  xxxxxx   xx  xxxxxxxxxxxxxxxxxxxx
      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	   0			 1         2 	      3		    4 	     5		   6		    7 	     8         9		    0 		  1			2			 3 		  4			5			 6 		  7			8			 9 		  0			1			 2 		  3
	   0																																	100																																 200
	  /*/

     	IF MV_PAR11 == 1
      	li := li + 1
	      Do Case
				Case aReturn[8] == 1
			      @ li,000 PSay TRB->E1_CLIENTE  
			      @ li,009 PSay TRB->E1_LOJA	  
			      @ li,013 PSay TRB->A1_CGC
			      @ li,029 PSay TRB->A1_NREDUZ
				Case aReturn[8] == 2
				   @ li,000 PSay TRB->A1_NREDUZ
			      @ li,022 PSay TRB->E1_CLIENTE  
			      @ li,031 PSay TRB->E1_LOJA	  
			      @ li,035 PSay TRB->A1_CGC
				Case aReturn[8] == 3
	  		      @ li,000 PSay TRB->A1_CGC
			      @ li,016 PSay TRB->E1_CLIENTE  
			      @ li,025 PSay TRB->E1_LOJA	  
			      @ li,029 PSay TRB->A1_NREDUZ
            EndCase
          If cPaisLoc $ "BRA|MEX"
             @ li,051 PSay TRB->A1_TEL
             @ li,068 PSay TRB->E1_PREFIXO
             @ li,072 PSay TRB->E1_NUM
             @ li,079 PSay TRB->E1_PARCELA
             @ li,087 PSay TRB->A1_TIPO
             @ li,094 Psay TRB->A1_ULTCOM  Picture "99/99/99"
             @ li,108 PSay TRB->E1_TIPO
             @ li,123 PSay TRB->E1_EMISSAO Picture "99/99/99"
             @ li,132 PSay TRB->E1_VALOR   Picture PesqPict("SE1","E1_VALOR",,nMoeda)
          Else // "CHI|VEN|GUA"
             @ li,051 PSay TRB->A1_TEL
             @ li,068 PSay TRB->E1_PREFIXO
             @ li,072 PSay TRB->E1_NUM
             @ li,084 PSay TRB->E1_PARCELA
             @ li,087 PSay TRB->A1_TIPO
             @ li,094 Psay TRB->A1_ULTCOM  Picture "99/99/99"
             @ li,108 PSay TRB->E1_TIPO
             @ li,123 PSay TRB->E1_EMISSAO Picture "99/99/99"
             @ li,132 PSay TRB->E1_VALOR   Picture PesqPict("SE1","E1_VALOR",,nMoeda)
          EndIf
      ENDIF
      If Alltrim(TRB->E1_TIPO) = "NCC"
  	      nSal:= TRB->E1_SALDO * -1
         nVal:= TRB->E1_VALOR * -1
      Else   
         nSal:= TRB->E1_SALDO
         nVal:= TRB->E1_VALOR
      Endif  
      IF MV_PAR11 == 1
	      @ li,152 PSay nSal   Picture PesqPict("SE1","E1_SALDO",,nMoeda)
      ENDIF
      
      nSaldoTot := nSaldoTot + nSal
      nSaldoCli := nSaldoCli + nSal
      nSaldoDat := nSaldoDat + nSal
      nSaldoMes := nSaldoMes + nSal
      nValorTot := nValorTot + nVal
      nValorCli := nValorCli + nVal
      nValorDat := nValorDat + nVal
      nValorMes := nValorMes + nVal
      nTotReg   := nTotReg   + 1
      
      TRB->(DBSKIP())
      
Enddo

If nTotReg > 0
   nOpc:=1
	QbrData()  //Imprime quebra de Data
	QbrMes()   //Imprime quebra de Mes

	li := li + 1
   IF MV_PAR11 == 1
		@ li,000 PSay STR0027  //"Total do Cliente "
		Do Case
			Case aReturn[8] == 1
				@ li,020 PSay   nAntCliente + " " + nAntLoja
			Case aReturn[8] == 2
				@ li,020 PSay   nAntNomCli
			Case aReturn[8] == 3
				@ li,020 PSay   nAntCGC
		EndCase
	ELSE
		Do Case
			Case aReturn[8] == 1
				@ li,000 PSay   nAntCliente + " " + nAntLoja
			Case aReturn[8] == 2
				@ li,000 PSay   nAntNomCli
			Case aReturn[8] == 3
				@ li,000 PSay   nAntCGC
		EndCase
	ENDIF
	@ li,132 PSay   nValorCli    Picture PesqPict("SE1","E1_VALOR",,nMoeda)
	@ li,152 PSay   nSaldoCli    Picture PesqPict("SE1","E1_SALDO",,nMoeda)
   IF MV_PAR11 == 1
		li := li + 1    
	ENDIF
	nSaldoCli := 0
	nValorCli := 0

	li := li + 2
	@ li,000 PSay STR0028  //"*** Total Geral ***"
	@ li,132 PSay nValorTot Picture PesqPict("SE1","E1_VALOR",,nMoeda)
	@ li,152 PSay nSaldoTot Picture PesqPict("SE1","E1_SALDO",,nMoeda)
	li := li + 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivo temporario				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(DbCloseArea())
Ferase(cNomeArq)
Ferase(cIndSE1+OrdBagExt())

RetIndex("SE1")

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
±±³Fun‡…o	 ³ Lr070Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros									      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr070Chec() 												  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
STATIC Function Lr070chec()             

Local cQuery 

cQuery :=          'E1_CLIENTE      >="' +    mv_par01    + '" .And.'
cQuery := cQuery + 'E1_CLIENTE      <="' +    mv_par02    + '" .And.'
cQuery := cQuery + 'DTOS(E1_EMISSAO)>="' + DTOS(mv_par05) + '" .And.'
cQuery := cQuery + 'DTOS(E1_EMISSAO)<="' + DTOS(mv_par06) + '"'       
                                          
memowrite("c:\kexr180.sql",cQuery)

Return (cQuery)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QuebraCli ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 15/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica quebra do relatorio						      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 				 												  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function QuebraCli()

nOpc  := 2
QbrData()  //Verifica quebra de Data
QbrMes()   //Verifica quebra de Mes

Do Case
  	Case aReturn[8] == 1
   	If nAntCliente <> TRB->E1_CLIENTE .Or. nAntLoja <> TRB->E1_LOJA
   	   If nValorDat <> 0
   	      nOpc:=1
   	      QbrData()  //Imprime quebra de Data
   	   EndIf
   	   If nValorMes <> 0  
		  nOpc:=1
   	      QbrMes()   //Imprime quebra de Mes
   	   EndIf
	   	li := li + 1                  
         IF MV_PAR11 == 1
		      @ li,000 PSay STR0027  //"Total do Cliente "
		      @ li,020 PSay   nAntCliente + " " + nAntLoja
         ELSE
				Do Case
					Case aReturn[8] == 1
						@ li,000 PSay   nAntCliente + "  " + nAntLoja
					Case aReturn[8] == 2
						@ li,000 PSay   nAntNomCli
					Case aReturn[8] == 3
						@ li,000 PSay   nAntCGC
				EndCase
         ENDIF
	      @ li,132 Psay   nValorCli    Picture PesqPict("SE1","E1_VALOR",,nMoeda)
         @ li,152 PSay   nSaldoCli    Picture PesqPict("SE1","E1_SALDO",,nMoeda)
		   IF MV_PAR11 == 1
				li := li + 2
			ELSE
				li := li + 1    
			ENDIF
         nSaldoCli   :=0
         nValorCli   :=0
         nAntCliente := TRB->E1_CLIENTE
         nAntLoja    := TRB->E1_LOJA
      Endif
   Case aReturn[8] == 2
	   If nAntNomCli <> TRB->A1_NREDUZ
     	   If nValorDat <> 0
			   nOpc:=1
   	      QbrData()  //Imprime quebra de Data
   	   EndIf
	  	   If nValorMes <> 0  
			   nOpc:=1
   	      QbrMes()   //Imprime quebra de Mes
   	   EndIf
		   li := li + 1
	      @ li,000 PSay STR0027  //"Total do Cliente "
	      @ li,020 PSay   nAntNomCli
	      @ li,132 Psay   nValorCli    Picture PesqPict("SE1","E1_VALOR",,nMoeda)
	      @ li,152 PSay   nSaldoCli    Picture PesqPict("SE1","E1_SALDO",,nMoeda)
		   IF MV_PAR11 == 1
				li := li + 2
			ELSE
				li := li + 1    
			ENDIF
	      nSaldoCli  :=0
	      nValorCli  :=0
	      nAntNomCli := TRB->A1_NREDUZ
	   EndIf
	Case aReturn[8] == 3
	   If nAntCGC <> TRB->A1_CGC
     	   If nValorDat <> 0
			   nOpc:=1
   	      QbrData()  //Imprime quebra de Data
   	   EndIf
   	   If nValorMes <> 0  
			   nOpc:=1
   	      QbrMes()   //Imprime quebra de Mes
   	   EndIf
		   li := li + 1
		   @ li,000 PSay STR0027  //"Total do Cliente "
		   @ li,020 PSay   nAntCGC
		   @ li,132 Psay   nValorCli    Picture PesqPict("SE1","E1_VALOR",,nMoeda)
           @ li,152 PSay   nSaldoCli    Picture PesqPict("SE1","E1_SALDO",,nMoeda)
		   IF MV_PAR11 == 1	
				li := li + 2
			ELSE
				li := li + 1    
			ENDIF
         nSaldoCli :=0
         nValorCli :=0
         nAntCGC   := TRB->A1_CGC
      EndIf
EndCase

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QbrData   ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 15/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica quebra de data								      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 				 												  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function QbrData()

If nOpc == 1 .Or. (nOpc == 2 .And. TRB->E1_EMISSAO <> nAntData)
   IF MV_PAR11 == 1
		li := li + 2
		@ li,000 PSay STR0029   //"Total no Dia " 
        @ li,016 PSay   nAntData     Picture "99/99/99"
	ELSE
		li := li + 1
		Do Case
			Case aReturn[8] == 1
				@ li,000 PSay   nAntCliente + " " + nAntLoja
			Case aReturn[8] == 2
				@ li,000 PSay   nAntNomCli
			Case aReturn[8] == 3
				@ li,000 PSay   nAntCGC
		EndCase
		@ li,027 PSay nAntData     Picture "99/99/99"
	ENDIF	
	@ li,132 Psay   nValorDat    Picture PesqPict("SE1","E1_VALOR",,nMoeda)
	@ li,152 PSay   nSaldoDat    Picture PesqPict("SE1","E1_SALDO",,nMoeda)
	li := li + 1
	nSaldoDat :=0
	nValorDat :=0
	nAntData  := TRB->E1_EMISSAO
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QbrMes    ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica quebra de Mes								      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 				 												  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function QbrMes()

If nOpc == 1 .Or. (nOpc == 2 .And. Month(TRB->E1_EMISSAO) <> nAntMes)
   IF MV_PAR11 == 1	
		li := li + 2
	ELSE
		li := li + 1    
	ENDIF
   @ li,000 PSay STR0030  //"Total no Mes "
    @ li,016 PSay nAntMes
   @ li,132 PSay nValorMes   Picture PesqPict("SE1","E1_VALOR",,nMoeda)
   @ li,152 PSay nSaldoMes   Picture PesqPict("SE1","E1_SALDO",,nMoeda) 
   IF MV_PAR11 == 1	
		li := li + 2
	ELSE
		li := li + 1    
	ENDIF
   nSaldoMes :=0
   nValorMes :=0
   nAntMes   := Month(TRB->E1_EMISSAO)
EndIf 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Kxr180Perg³ Autor ³ Fernando Machima      ³ Data ³ 15/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata as perguntas do relatorio							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kxr180Perg() 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function Kxr180Perg()

Local cNomeDoc  := ""

If cPaisLoc $ "CHI|SAL"	
   cNomeDoc  := "RUT"
ElseIf cPaisLoc == "MEX"	
   cNomeDoc  := "RFC"
ElseIf cPaisLoc $ "VEN|GUA"	
   cNomeDoc  := "RIF"
Else
   cNomeDoc  := "CGC/CPF"   
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutSx1( cPerg     ,"01"                   ,"Cliente de          ","De cliente          ","From Customer       ",;
        "mv_ch1"  ,"C"                    ,6                     ,0                     ,0                     ,;
        "G"       ,""     				  ,"CLI"                 ,"001"                 ,""                    ,;
	    "mv_par01",""     				  ,""                    ,""                    ,""                    ,;
	    ""        ,""     				  ,""                    ,""                    ,""                    ,;
	    ""        ,""     				  ,""                    ,""                    ,""                    ,;
	    ""        ,""  				       )

PutSx1( cPerg     ,"02"                   ,"Cliente ate         ","A cliente           ","To Customer         ",;
        "mv_ch2"  ,"C"                    ,6                     ,0                     ,0                     ,;
        "G"       ,"(mv_par02>=mv_par01)" ,"CLI"                 ,"001"                 ,""                    ,;
	    "mv_par02",""                     ,""                    ,""                    ,"ZZZZZZ"              ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     )

PutSx1( cPerg     ,"03"                   ,"Tipo de Cliente de  ","De tipo de cliente  ","From Client Type    ",;
        "mv_ch3"  ,"C"                    ,1                     ,0                     ,0                     ,;
        "G"       ,""                     ,""                    ,""                    ,""                    ,;
	    "mv_par03",""     ,""             ,""                    ,""                    ,;
	    ""        ,""     ,""             ,""                    ,""                    ,;
	    ""        ,""     ,""             ,""                    ,""                    ,;
	    ""        ,""      )

PutSx1( cPerg     ,"04"                   ,"Tipo de Cliente ate ","A tipo de cliente   ","To Client Type      ",;
        "mv_ch4"  ,"C"                    ,1                     ,0                     ,0                     ,;
        "G"       ,"(mv_par04>=mv_par03)" ,""                    ,""                    ,""                    ,;
	    "mv_par04",""                     ,""                    ,""                    ,"Z"                   ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                      )

PutSx1( cPerg     ,"05"                   ,"Data de             ","De fecha            ","From Date           ",;
        "mv_ch5"  ,"D"                    ,8                     ,0                     ,0                     ,;
        "G"       ,""                     ,""                    ,""                    ,""                    ,;
	    "mv_par05",""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                      )

PutSx1( cPerg     ,"06"                   ,"Data ate            ","A fecha             ","To Date             ",;
        "mv_ch6"  ,"D"                    ,8                     ,0                     ,0                     ,;
        "G"       ,"(mv_par06>=mv_par05)" ,""                    ,""                    ,""                    ,;
	    "mv_par06",""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                      )

PutSx1( cPerg     ,"07"                   ,"Nome de	            ","De nombre		    ","From Name  	       ",;
        "mv_ch7"  ,"C"                    ,20                    ,0                     ,0                     ,;
        "G"       ,""                     ,""                    ,""                    ,""                    ,;
	    "mv_par07",""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""      )
           
PutSx1( cPerg     ,"08"                   ,"Nome ate            ","A nombre		        ","To Name  	       ",;
        "mv_ch8"  ,"C"                    ,20                    ,0                     ,0                     ,;
        "G"       ,"(mv_par08>=mv_par07)" ,""                    ,""                    ,""                    ,;
	    "mv_par08",""                     ,""                    ,""                    ,"ZZZZZZZZZZZZZZZZZZZZ",;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""      )

PutSx1( cPerg     ,"09"                   ,"De "+cNomeDoc        ,"De "+cNomeDoc        ,"From "+cNomeDoc      ,;
        "mv_ch9"  ,"C"                    ,14                    ,0                     ,0                     ,;
        "G"       ,""                     ,""                    ,""                    ,""                    ,;
	    "mv_par09",""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""      )

PutSx1( cPerg     ,"10"                   ,"Ate "+cNomeDoc       ,"A "+cNomeDoc        ,"To "+cNomeDoc         ,;
        "mv_chA"  ,"C"                    ,14                    ,0                     ,0                     ,;
        "G"       ,"(mv_par10>=mv_par09)" ,""                    ,""                    ,""                    ,;
	    "mv_par10",""                     ,""                    ,""                    ,"ZZZZZZZZZZZZZZ"      ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""                     ,""                    ,""                    ,""                    ,;
	    ""        ,""      )

PutSx1( cPerg      ,"11"                   ,"Tipo de Impressao  ?","¿Tipo de informe   ?","Report Type        ?",;
        "mv_chB"   ,"N"                    ,1                     ,0                     ,0                     ,;
        "C"        ,""                     ,""                    ,""                    ,""                    ,;
	    "mv_par11" ,"Analitico"			   ,"Analitico"           ,"Detailed"            ,""                    ,;
	    "Sintetico","Sintetico"            ,"Summarized"          ,""                    ,""                    ,;
	    ""         ,""                     ,""                    ,""                    ,""                    ,;
	    ""         ,""      )
           
If cPaisLoc <> "BRA"
   PutSx1( cPerg       ,"12"                   ,"Moeda"               ,"Moneda"              ,"Currency"            ,;
           "mv_chC"    ,"N"                    ,1                     ,0                     ,0                     ,;
           "C"         ,""                     ,""                    ,""                    ,""                    ,;
	       "mv_par12"  ,"Moeda 1"              ,"Moneda 1"            ,"Currency 1"          ,""                    ,;
	       "Moeda 2"   ,"Moneda 2"             ,"Currency 2"          ,"Moeda 3"             ,"Moneda 3"            ,;
	       "Currency 3","Moeda 4"              ,"Moneda 4"            ,"Currency 4"          ,"Moeda 5"             ,;
	       "Moneda 5"  ,"Currency 5"            )
   

   PutSx1( cPerg         ,"13"                   ,"Outras moedas"       ,"Otras monedas"       ,"Other Currencies"    ,;
           "mv_chD"      ,"N"                    ,1                     ,0                     ,0                     ,;
           "C"           ,""                     ,""                    ,""                    ,""                    ,;
	       "mv_par13"    ,"Converter"            ,"Convertir"           ,"Translate"           ,""                    ,;
	       "Nao imprimir","No imprimir"          ,"Do not Print"        ,""                    ,""                    ,;
	       ""            ,""                     ,""                    ,""                    ,""                    ,;
	       ""            ,""                      )
Endif

Return .T.
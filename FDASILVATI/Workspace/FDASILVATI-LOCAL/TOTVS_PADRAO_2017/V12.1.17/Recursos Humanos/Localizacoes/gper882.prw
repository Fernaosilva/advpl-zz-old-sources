#INCLUDE "PROTHEUS.CH"                       
#INCLUDE "RWMAKE.CH"  
#INCLUDE "TOPCONN.CH"  
#INCLUDE "report.ch"  
#INCLUDE "GPER882.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPER882  ³ Autor ³ Alceu Pereira         ³ Data ³ 10.02.10	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao de Liquidacao por pago de utilidades                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPER882()                                                	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - PERU                                              	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC       ³  Motivo da Alteracao 		                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Erika K.    ³29/07/10³015037/2010³Ajustes na impressao dos valores de Utilidades. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function GPER882()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := STR0001
Local cDesc2        := STR0002
Local cDesc3        := ""
Local titulo        := "Liquidacion Por pago de Utilidades"
Local nLin          := 80

Local Cabec1        := "Liquidación Por Pago de Utilidades"
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd   		:= {STR0006,STR0007,STR0008} //"Matricula"###"C.Custo"###"Nome"
Local cPerg 		:=	"GPER882"
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 80
Private tamanho     := "P"       
Private nomeprog    := "GPER882" 
Private nTipo       := 18
Private aReturn  := { 'Zebrado',1,'Administra‡„o',2,2,1,"",1 }

Private nLastKey    := 0
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "GPER882" 
Private cString 	:= "SRA"   

Private cPict1    := "999999999999,99"
Private cPict2	  := "@E 99.99"	
Private nNomEmp   := ""			//Nome da Empresa 
Private cCidade   := ""			//Cidade da Empresa 
Private cAtiv     := ""			//Atividade da Empresa 
Private nValMont  := 0		    //Valor Monto
Private nValPerc  := 0			//Valor Percentagem 
Private nDiasTt   := 0          // Total de dias trab. por todos os trabalhadores
Private nValTt    := 0          // Total de remuneracao receb. por todos os trabalhadores
Private nVal1     := 0 			// 50% do Monto a Distribuir 
Private nDtTrab   := 0          // Total de dias trabalhados pelo trabalhador 
Private nTotAnTrab := 0	   		// Total de Remuneracao anual do trabalhador 

Private nValRes1  := 0          // Resultado em funcao dos dias trabalhados
Private nValRes2  := 0          // Resultado em proporcao as remuneracoes  
Private nValRes3  := 0          // Resultado Total 
Private cVal	  := ""	

Private cFilialAnt := ""
Private aPerAberto	:= {}
Private aPerFechado	:= {}
Private aPerTodos	:= {}
Private nOrdem 
Private aCodFol   := {}
Private aInfo  	  := {}            

nOrdem    := aReturn[8]
dbSelectArea("SRA")

pergunte(cPerg,.F.)  
                                    
If nLastKey == 27
   Return
Endif

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,tamanho,,.T.)   

If nLastKey == 27
   Return
Endif       

SetDefault(aReturn,cString)  

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Ano?      					           ³ 
³ mv_par02        //  Filial De?					           ³
³ mv_par03        //  Filial Ate?                              |
³ mv_par04        //  Matricula De?                            ³
³ mv_par05        //  Matricula Ate?                           ³
³ mv_par06        //  Nome De?                      		   ³
³ mv_par07        //  Nome Ate?                     		   ³
³ mv_par08        //  Centro de Custo De?                      ³
³ mv_par09        //  Centro de Custo Ate?                     ³
³ mv_par10        //  Situacoes a Imp.?                        ³
³ mv_par11        //  Categorias a Imp.?                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

cAno		:= mv_par01
cFilDe      := mv_par02 
cFilAte     := mv_par03
cMatDe      := mv_par04
cMatAte     := mv_par05
cNomeDe		:= mv_par06
cNomeAte	:= mv_par07
cCustoDe    := mv_par08
cCustoAte   := mv_par09
cSit        := mv_par10
cCat        := mv_par11

//Utilidades do ano será calculado sempre no ano subsequente, já que deverá ter todos os periodos fechados para apuracao.
//Assim, deve-se procurar os valores para impressao no ano subsequente:
cAnoCalc:= Str(Val(cAno) + 1)                                                                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a ordem do Index que será usada pelo o SRA.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem == 1
	dbSetOrder(1)
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_MAT"
	cFim     := cFilAte + cMatAte
ElseIf nOrdem == 2
	dbSetOrder(2)
	dbSeek(cFilDe + cCustoDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT"
	cFim     := cFilAte + cCustoAte + cMatAte
ElseIf nOrdem == 3
	dbSetOrder(3)
	dbSeek(cFilDe + cNomeDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_NOME + SRA->RA_MAT"
	cFim     := cFilAte + cNomeAte + cMatAte
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  10/02/10   º±±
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

Fp_CodFol(@aCodFol,SRA->RA_FILIAL)

SetRegua(SRA->(RecCount()))

While !("SRA")->( Eof() ) .And. &cInicio <= cFim
				
	If nLastKey == 27
	   Return
	Endif
	
	If lAbortPrint
		Exit
	Endif
	
	If (SRA->RA_NOME < cNomeDe) .Or. (SRA->RA_NOME > cNomeAte) .Or. ;
		(SRA->RA_MAT < cMatDe) .Or. (SRA->RA_MAT > cMatAte)  .Or. ;
		(SRA->RA_CC < cCustoDe) .Or. (SRA->RA_CC > cCustoAte)
		SRA->(dbSkip())
		Loop
	EndIf
		
	fLimpaVarRel()	   // Limpa variáveis  utilizadas no corpo do relatório     
	
	fBuscaDadosRel()  // Alimeta variáveis utilizadas no corpo do relatório
	
	fSomaValores()
	
   	If lAbortPrint
    	@nLin,00 PSAY STR0005
     	Exit
   	Endif
	
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,tamanho,nTipo)
	nLin := 10
	   
		nLin ++     
	
		@nLin,25 PSAY  AllTrim(cCidade) + ","+ Str(Day(dDataBase))+ Space(1) + "de" + Space(1) + AllTrim(MesExtenso(dDatabase)) + Space(1) + "del" + Space(1) + AllTrim(Str(Year(dDataBase)))+"."
		
		nLin := nLin + 4  
			
		@nLin,02 PSAY  "Señor"
		
		nLin := nLin + 3   
		
		@nLin,02 PSAY SRA->RA_NOME
	
		nLin := nLin + 3	                                    	
		
		@nLin,02 PSAY "La empresa" + Space(1) + AllTrim(nNomEmp) + Space(1) + "," +Space(1)+ "dedicada a la actividad de" + Space(1) + Alltrim(cAtiv) + Space(1)+ "ha" 
	
		nLin ++ 		      
	    	
		@nLin,02 PSAY "obtenido una renta anual antes de impuestos ascendente al monto de S/."+StrTran(AllTrim(Transform(nValMont,cPict1)),",",".")+"." 
		
		nLin ++ 		
	
		@nLin,02 PSAY "De dicho monto, le corresponde distribuir el porcentaje de" +Space(1) + Alltrim(Transform(nValPerc,cPict2)) +Space(1)+"%"+ " con respeto a"
		
		nLin ++ 	       
		
		@nLin,02 PSAY "lo estabelecido en el artículo 2º del Decreto Legislativo Nº 892.El calculo de" 
	
		nLin ++ 
		
		@nLin,02 PSAY "la participación de utilidades del ejercicio econoómico correspondiente al año"
		
		nLin ++    
		
		@nLin,02 PSAY "de" +Space(1)+ cAno +","+" ha sido efectuado en base a los siguientes datos generales:"       
		
		nLin := nLin + 2
		
		@nLin,03 PSAY "- Total de días laborados por todos los trabajadores" + Space(13) + AllTrim(Str(nDiasTt))
		
		nLin := nLin + 2  
	
		@nLin,03 PSAY "- Total de remuneración percebida por todos los trabajadores"  + Space(5) + "S/."+StrTran(AllTrim(Transform(nValTt,cPict1)),",",".")
	
		nLin := nLin + 2
	           
		@nLin,02 PSAY "En su caso, la participación de utilidades obedece al desarrollo que a" 
	
		nLin ++	       
	
		@nLin,02 PSAY "continuación se detalla:"
	
		nLin := nLin + 2
		
		@nLin,02 PSAY "I) En función a los dias laborados "
		
		nLin := nLin + 2  	
		
		@nLin,04 PSAY "50% del monto a distribuir"			
		
		@nLin,57 PSAY  StrTran(AllTrim(Transform(nVal1,cPict1)),",",".")                                
		                        
		nLin ++
		
		@nLin,02 PSAY  "("  
	
		@nLin,03 PSAY + REPLICATE("-",28) + ")" +Space(1) + "dias laborados por Ud.=(------) X "+AllTrim(Str(nDtTrab))+"= S/."+StrTran(AllTrim(Str(nValRes1)),",",".")  
	
		nLin ++ 
		
		@nLin,03 PSAY "días laborados por todos los" 
		
		@nLin,57 PSAY StrTran(AllTrim(Str(nDiasTt)),",",".")
		
		nLin ++
		
		@nLin, 07 PSAY "trabajadores"
	
		nLin := nLin + 2
		
		@nLin,02 PSAY "II) En proporción a las remuneraciones "
		
		nLin := nLin + 2  
	
		@nLin,04 PSAY "50% del monto a distribuir"	    		
	
		@nLin,33 PSAY "remun. anual"
			
		@nLin,47 PSAY  StrTran(AllTrim(Transform(nVal1,cPict1)),",",".") 
		                        
		nLin ++
		
		@nLin,02 PSAY  "("  
	
		@nLin,03 PSAY + REPLICATE("-",27) + ")" +Space(1) + "perc. por Ud.=(------) X "+StrTran(AllTrim(Str(nTotAnTrab)),",",".")+"= S/."+StrTran(AllTrim(Str(nValRes2)),",",".")  
	
		nLin ++ 
		
		@nLin,03 PSAY "remuneración anual de todos" 
		
		@nLin,47 PSAY StrTran(AllTrim(Transform(nValTt,cPict1)),",",".")
		
		nLin ++
		
		@nLin, 07 PSAY "los trabajadores"
		
		nLin := nLin + 2		
	
		@nLin,02 PSAY "III) De acuerdo con la sumatoria de los parciales obtenidos,usted deberá recibir"
	
		nLin ++
		
		@nLin,02 PSAY "en concepto de participación de utilidades la suma de S/."+Space(1)+StrTran(AllTrim(Transform(nValRes3,cPict1)),",",".")+Space(1)+","+"cantidad a la"
	
		nLin ++	
		
		@nLin,02 PSAY "que se deducirá el correspondiente impuesto a la Renta de quinta categoria."
		
		nLin := nLin + 3		
		
		@nLin,02 PSAY "Copia de la presente será firmada en señal de su recepción.
		
		nLin := nLin + 6 
			
		@nLin,020 PSAY ".........................................."
		
		nLin ++      
		
		@nLin,35 PSAY "La Empresa"
	
	   	IMPR("","P")
	   	
	   	nLin := 0
	
	   	SRA->(dbSkip())
		Loop
EndDo

SET DEVICE TO SCREEN   

If aReturn[5]==1
   SET PRINTER TO
   dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fBuscaDadosRel³ Autor ³ Alceu Pereira         ³ Data ³ 10.02.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao de Liquidacao por pago de utilidades                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fBuscaDadosRel()                                            	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - PERU                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function fBuscaDadosRel()
               
Local aTabUti:= {}
Local nAux := 0

//Busca dados da empresa 
fInfo(@aInfo,Sra->Ra_Filial)
nNomEmp  := aInfo[3]  
cCidade  := aInfo[05]
cAtiv    := fTabela( "S015", 1, 10, dDataBase)
       
fCarrTab( @aTabUti, "S001", dDataBase )
If ( !(len(aTabUti) < 1) )
    aSort(aTabUti,,,{|x,y| x[1] < y[1] })
	For nAux:= 1 to len(aTabUti)
 		If aTabUti[nAux,1] == "S001" .And. aTabUti[nAux,5] == cAno
   			nValMont := aTabUti[nAux,6]
      		nValPerc := aTabUti[nAux,7]
        	nDiasTt  := aTabUti[nAux,8] 
         	nValTt   := aTabUti[nAux,9]    
        EndIF
   	End
Endif
 
Return
/*                                           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fLimpaVarRel  ³ Autor ³ Alceu Pereira         ³ Data ³ 10.02.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa variáveis usadas no While do SRA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fLimpaVarRel()                                            	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - PERU                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function fLimpaVarRel()

nNomEmp   := ""			//Nome da Empresa 
cAtiv     := ""			//Atividade da Empresa 
nValMont  := 0		    //Valor Monto
nValPerc  := 0			//Valor Percentagem 
nDiasTt   := 0          // Total de dias trab. por todos os trabalhadores
nValTt    := 0          // Total de remuneracao receb. por todos os trabalhadores
nVal1     := 0 			// Valor 1 
nDtTrab   := 0          // Valor 2 
nValRes1  := 0          // Resultado em funcao dos dias trabalhandos
nValRes2  := 0          // Resultado em proporcao as remuneracoes  
nValRes3  := 0          // Soma das variaveis nValRes1 e nValRes2
aPerAberto:= aPerFechado:= aPerTodos := {}

Return

/*                                           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fSomaValores  ³ Autor ³ Alceu Pereira         ³ Data ³ 10.02.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Soma os valores									                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fSomaValores()                                            	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - PERU                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function fSomaValores()  

Local nCont := 0                                 
Local cVerbas:= ""
Local aVerbasFunc:= {}
                 
cVerbas:= fGetCodFol("1149") + "/" 
cVerbas+= fGetCodFol("1150") + "/" 
cVerbas+= fGetCodFol("1151") + "/" 
cVerbas+= fGetCodFol("0881")      
                                    
aVerbasFunc:= fBuscaAcm( cVerbas, , CtoD("01/01/"+ cAnoCalc), CtoD("31/12/"+ cAnoCalc), , , , , .T. )

If !( len(aVerbasFunc) < 1 )                                      
	For nCont:= 1 to len(aVerbasFunc)
		Do Case
			Case aVerbasFunc[nCont,1] == aCodFol[1149,1]  
 				nDtTrab += aVerbasFunc[nCont,2]  		   // Total de Dias trabalhados pelo funcionario
 				nValRes1+= aVerbasFunc[nCont,3]           // Valor de Utilidades referentes a dias trabalhados
			Case aVerbasFunc[nCont,1] == aCodFol[1150,1]        
				nTotAnTrab += aVerbasFunc[nCont,3]		   // Valor da Remuneracao acumulado anual do funcionario  
			Case aVerbasFunc[nCont,1] == aCodFol[1151,1]  
				nValRes2 += aVerbasFunc[nCont,3]          // Valor de Utilidade referentes a remuneracao
			Case aVerbasFunc[nCont,1] == aCodFol[0881,1]  
				nValRes3 += aVerbasFunc[nCont,3]		   // Valor total de Utilidades (ja considerando teto)	
   		EndCase
	Next
Endif

nVal1    := (nValMont * nValPerc) / 2

Return  

   
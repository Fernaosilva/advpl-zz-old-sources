#INCLUDE "matr461B.ch   
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR461B  ºAutor  ³Rodrigo Aguilar     º Data ³  13/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio da CAT17 desenvolvido com conceito de T-REPORT   º±±
±±º          ³ para que os valores das colunas numericas sejam impressos  º±±
±±º          ³ corretamente.										      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTVS                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR461B()       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona Area atual do sistema ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aSv := GetArea()         
                                                 		
	Private cPerg	 :=	"MTR461"	    	
	Private cArqTMP	 := ""        
	Private oReport
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza ajuste nas perguntas do relatorio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaSX1()	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa relatorio T-REPORT                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	If TRepInUse()	     
	
		Pergunte(cPerg,.F.)
	                         
		oReport := ReportDef(cPerg)
		oReport:SetLandscape()
		oReport:PrintDialog()	
 //	EndIf  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos temporarios               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FsCat17Fim(cArqTMP)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura area inicial do sistema³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aSv) 

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Rodrigo Aguilar     º Data ³  28/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para criacao da estrutura principal do relatorio    º±±
±±º          ³ desenvolvido                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define variaveis utilizadas na rotina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local oReport
	Local cTitulo	:= STR0034 //"Controle de Estoque"
	Local cDesc1	:= STR0035 //"Emissao do controle de Estoque para mercadorias com Subst. Tributaria"
	Local cDesc2	:= STR0036 //"Metodo Permanente"
	Local cDesc3	:= "."
	Local cnomeprog	:= "MATR461"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria objeto T-REPORT, nao foram criadas secoes pois de acordo com FRAME nao eh possivel alinhar Cabecalho/Itens do relatorio ³
	//|assim as informacoes sao impressas via Say																					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= TReport():New(cnomeprog,cTitulo,cPerg,{|oReport| Iif(Mv_Par05==1 .And. Mv_Par06 <> 2,R461Imp(oReport),Aviso(STR0037,STR0038,{STR0039}))},cDesc1+cDesc2+cDesc3) //"Alerta!" #"Para impressão em TREPORT o parâmetro (Modelo ?) = Modelo 3 e o parâmetro (Imprime Apuracao) = Modelo 1"
	oReport:oPage:nPaperSize := 10
	oReport:SetEdit(.F.) //desabilita personalizar
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³R461Imp   ºAutor  ³Rodrigo Aguilar     º Data ³  28/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa o processo de impressao                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R461Imp(oReport)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis utilizadas para filtro do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDatas	    :=	DetDatas(mv_par01,mv_par02,3,1)

Private	lAbortPrint	:=	.F.
Private dDtIni	    :=	aDatas[01]
Private dDtFim	    :=	aDatas[02]
Private aApurMod1   := array(15,5)
Private aApurMod5   := array(19,5)

Private dDtAp5Ini   := 	CTOD("01/01/"+StrZero(Year(dDtIni),4))
Private dDtAp5Fim   :=	CTOD("31/12/"+StrZero(Year(dDtIni),4))
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTMP	:=	FSCAT17INI(mv_Par05)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta arquivo de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSCAT17CAL(cArqTMP,dDtIni,dDtFim,mv_Par07)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta os dados no Arquivo de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSCAT17TOT(cArqTMP,aApurMod1,mv_Par07)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Controle de Estoque³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a461Imprime(cArqTMP,Mv_Par05)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Apuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Matr461Ap(cArqTMP,Mv_Par06)	  

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction  ³R461LayoutºAutor  ³Rodrigo Aguilar     º Data ³  28/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime Cabecalho(s) do Relatorio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R461LayOut(nLayOut)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao de Variaveis para criacao dos Box(es)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLinha   		 := 300       
Local nLinFim 		 := 370		  
Local nColuna 		 := 10        
Local nColFim  		 := 3370      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavies de controle de Linha/Impressao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nImp    		 := 0                 
Local nlI     		 := 0
Local nlY     		 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Array onde sao atribuidos os valores para montagem do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aImprime       := {}     
   
Do case 
	             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nLayout seja 1 eh montado o cabecalho principal do relatorio, cada vez³
	//³que o For eh executado eh criado um bloco do cabecalho.                    ³
	//³                                                                           ³
	//³A funcao FAjLinCol() ajusta as linhas e colunas para impressao do proximo  ³
	//³bloco	                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nLayOut == 1        
	  		
	    For nlI:=1 To 5			    
		    
		    If nlI <= 3
			    oReport:Box(nLinha,nColuna,nLinFim,nColFim)       
		    EndIf				    
		    	    	 
		    If nlI == 1    
		   		aImprime    := Array(1) 
		    	aImprime[1] := Space(10)+STR0001  //"                                                                    CONTROLE DE ESTOQUES - MERCADORIAS ENQUADRADAS NA SUBSTITUICAO TRIBUTARIA                                                                                       "
		    ElseIf nlI == 2   
		    	aImprime    := Array(1) 
		    	aImprime[1] := STR0002            //"                                                                                    ( Criterio de avaliacao: Valor Medio Ponderavel Movel )                                                                                              "
		    ElseIf nlI == 3 
		    	aImprime    := Array(2) 
		    	aImprime[1] := STR0003            //" CONTRIBUINTE:                                                                                                                                             INSCRICAO ESTADUAL :                                            "
		    	aImprime[2] := STR0004            //" MES E ANO DE REFERENCIA :                                                        MERCADORIA:                                                                         UNIDADE :                      ALIQUOTA :       %    "				    	
		    ElseIf nlI == 4
		    	aImprime    := Array(7) 
		    	aImprime[1] := STR0005            //"         |              E N T R A D A S             |                                                                S A I D A S                                                           |            S A L D O S                "
		    	aImprime[2] := Replicate("-",240) //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		    	aImprime[3] := STR0006            //"   DATA  |DOCUMENTO        |         |              |DOCUMENTO    |          |                          VALOR DA BASE DE CALCULO DA RETENCAO                   |    VALOR DE CONFRONTO    |          |VALOR BASE DE CALC.RETENCAO "
		    	aImprime[4] := STR0007            //"         |FISCAL           |         |VALOR TOTAL   |FISCAL       |          |---------------------------------------------------------------------------------|--------------------------|----------|--------------------------- "
		    	aImprime[5] := STR0008            //"         |-----------------|QUANTID  |BASE CALCULO  |-------------|QUANTID   |   VALOR    |SAIDA  CONSU-| FATO GERADOR| SAIDA COM  |SAIDA PARA  |SAIDA P/COMER|BC EFET. NA  |BC EFET. DA  |          |             |              "
		    	aImprime[6] := STR0009            //"         |            |    |         |DA RETENCAO   |         |   |          |            |MIDOR/USUARIO|     NAO     |ISENCAO/NAO |            |CIALIZACAO   |SAIDA A CONS.|ENTRADA NAS  |          |   VALOR     |   VALOR      "
		    	aImprime[7] := STR0010            //"         |NUMERO      |SER |         |              |NUMERO   |SER|          |  UNITARIO  |FINAL        |  REALIZADO  |INCIDENCIA  |OUTRO ESTADO|SUBSEQUENTE  |USUAR.FINAL  |DEMAIS HIPOT.|QUANTIDADE|  UNITARIO   |   TOTAL      "
		    ElseIf nlI == 5			    			    	
		    	oReport:Line(nImp,nColuna,nImp,nColFim)
				nImp += 20	  	
				Loop
		    EndIf
			    
		    If nlI <= 3
				FAjLinCol(nlI,@nImp,@nLinha,@nLinFim,1)
			EndIf
											    		    
		    For nly := 1 To Len(aImprime)
				oReport:Say(nImp,nColuna,aImprime[nlY]) 						
		   	   	nImp += 40
		    Next nlY  
		    
		    If nlI == 3
			    oReport:Line(nImp,nColuna,nImp,nColFim)
			    nImp += 40
			EndIf   											
		Next nlI  
				 						                         							  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nLayout seja igual a 2 eh realizada impressao do resumo do relatorio (Ultima Pagina)³
    //³cada vez que o FOR eh executado eh criado um novo bloco no cabecalho						³
    //³																							³
	//³A funcao FAjLinCol() ajusta as linhas e colunas para impressao do proximo  				³
	//³bloco	                                                                  				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nLayOut == 2   
	
		oReport:SkipLine(1000)               
	            	                	        		
	    For nlI:=1 To 4
		                                    
		    oReport:Box(nLinha,nColuna,nLinFim,nColFim)       
		    	    	 
		    If nlI == 1    
		   		aImprime    := Array(1) 
		    	aImprime[1] := STR0013         //"                                                           METODO PERMANENTE - APURACAO DO IMPOSTO A SER COMPLEMENTADO OU RESSARCIDO                                                                            "  
		    ElseIf nlI == 2                    
		    	aImprime    := Array(2) 
		    	aImprime[1] := STR0014         //" CONTRIBUINTE:                                                                                                                                             INSCRICAO ESTADUAL :                                 "
		    	aImprime[2] := STR0015         //" MES E ANO DE REFERENCIA :                                                                                                                                               CNPJ :                                 "
		    ElseIf nlI == 3
		    	aImprime     := Array(18) 
		    	aImprime[1]  := ""        
		    	aImprime[2]  := STR0016        //"         APURACAO DA BASE DE CALCULO DA RETENCAO                                                                 |                  |                  |                  |                  |                  "
		    	aImprime[3]  := STR0017        //"  01 | Base de Calculo da Retencao nas Saidas a consumidor ou Usuario Final(+)                                   |                  |                  |                  |                  |                  "
		    	aImprime[4]  := STR0018        //"  02 | Base de Calculo da Retencao nas Baixas de Estoque pela nao Ocorrencia do Fato Gerador Presumido(+)        |                  |                  |                  |                  |                  "
		    	aImprime[5]  := STR0019        //"  03 | Base de Calculo da Retencao nas Saidas com Isencao ou Nao Incidencia(+)                                   |                  |                  |                  |                  |                  "
		    	aImprime[6]  := STR0020        //"  04 | Base de Calculo da Retencao nas Saidas para Outro Estado(+)                                               |                  |                  |                  |                  |                  "
		    	aImprime[7]  := STR0021        //"  05 | Total da Base de Calculo da Retencao nos Eventos Ensejadores de Complementacao ou Ressarcimento(1+2+3+4=) |                  |                  |                  |                  |                  "
		    	aImprime[8]  := STR0022        //"         APURACAO DO VALOR DE CONFRONTO                                                                          |                  |                  |                  |                  |                  "
		    	aImprime[9]  := STR0023        //"  06 | Base de Calculo Efetiva nas Saidas Destinadas a Consumidor ou Usuario Final (+)                           |                  |                  |                  |                  |                  "
		    	aImprime[10] := STR0024        //"  07 | Base de Calculo Efetiva das Entradas, nas demais Hipoteses (+)                                            |                  |                  |                  |                  |                  "
		    	aImprime[11] := STR0025        //"  08 | Total da Base de Calculo Efetiva nos Eventos Ensejadores de Complementacao ou Ressarcimento(6+7=)         |                  |                  |                  |                  |                  "
		    	aImprime[12] := STR0026        //"         APURACAO DO IMPOSTO A SER COMPLEMENTADO OU RESSARCIDO                                                   |                  |                  |                  |                  |                  "
		    	aImprime[13] := STR0027        //"  09 | Diferenca da Base de Calculo do Imposto a ser Complementado(8-5=)                                         |                  |                  |                  |                  |                  "
		    	aImprime[14] := STR0028        //"  10 | Diferenca da Base de Calculo do Imposto a ser Ressarcido(5-8=)                                            |                  |                  |                  |                  |                  "
		    	aImprime[15] := STR0029        //"  11 | Valor do Imposto a ser Complementado( 9 x Aliquota Aplicavel=)                                            |                  |                  |                  |                  |                  "
		    	aImprime[16] := STR0030        //"  12 | Valor do Imposto a ser Ressarcido(10 x Aliquota Aplicavel=)                                               |                  |                  |                  |                  |                  "
		    	aImprime[17] := STR0031        //"                          SALDO DO IMPOSTO A SER COMPLEMENTADO(Total 11 - Total 12)                                                                                                          |"
		    	aImprime[18] := STR0032        //"                          SALDO DO IMPOSTO A SER RESSARCIDO(Total 12 - Total 11)                                                                                                             |                  "
		    Else              
		    	aImprime    := Array(1)
		    	aImprime[1] := STR0033         //"                                                                                                                                                   VALORES POR ALIQUOTA                                          "
		    EndIf
		    		    		    	    						
			FAjLinCol(nlI,@nImp,@nLinha,@nLinFim,2)					
		    
		    If nlI == 3		    
		   	
		    EndIf               
		    
		    For nly := 1 To Len(aImprime)                    	
				oReport:Say(nImp,nColuna,aImprime[nlY])
		   	   	nImp += 40
		    Next nlY     			    
		    			    		        											
		Next nlI	 						                         								       
End Case  
		                                       	   
Return  Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncion   ³a461ImprimeºAutor  ³Rodrigo Aguilar     º Data ³  28/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime relatorio a partir do arquivo cArqTMP               º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a461Imprime(cArqTMP,nModelo)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavies utilizadas para impressao do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDados		 := {}
Local cProduto		 :=	""
Local _nContArray	 := 0
Local nValAnt		 := 0
Local nValUni		 := 0
Local nValTot		 := 0
Local cProd          := ""
Local cInclProxM     := GetNewPar("MV_GERPRME",.F.)
Local dPData         := Ctod("  /  /  ")             
Local nlY              
Local nlI      
Local nLinha   		 := 0 
Local aInfCabec      := Array(4,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³De acordo com instrucao do FRAME para este relatorio a melhor opcao eh      ³
//³a impressao das informacoes utilizando o objeto SAY, assim foram criadas as ³
//³variaveis de controle de impressao das 19 colunas do relatorio              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nCol01 :=10
Local nCol02 :=137
Local nCol03 :=272
Local nCol04 :=317
Local nCol05 :=487
Local nCol06 :=737
Local nCol07 :=872
Local nCol08 :=922
Local nCol09 :=1090
Local nCol10 :=1292
Local nCol11 :=1542
Local nCol12 :=1792
Local nCol13 :=2002
Local nCol14 :=2252
Local nCol15 :=2502
Local nCol16 :=2562
Local nCol17 := 2772
Local nCol18 := 2932
Local nCol19 := 3130  

Private	aL			:=	{}
Private nLin		:=	80
Private	lAbortPrint	:=	.F.     
  	   	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao para criacao do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R461LayOut(nModelo) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Roda tabela temporaria criada para impressao dos valores do relatorio da CAT17³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("RCA")   
DbGoTop()    
While RCA->(!Eof()) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define chave para impressao do primeiro produto e inicia variavel de controle de linha/contador de registros por folha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cProduto	:= RCA->TMP_MERCAD
    nLinha      := 560
    nContReg    := 0
					
	While RCA->(!Eof()) .and. ( RCA->TMP_MERCAD == cProduto ) .and. (Alltrim(RCA->TMP_NFENTR)<>"TOTAIS")
				 		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esta variavel controla a quantidade de impressao por folha, pois caso nao seja ³
		//³controlado estoura o tamanho da pagina de acordo com a qunatidade de registros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nContReg++
												
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos dados do cabecalho, na funcao R461LayOut() o Layout do cabelho eh montado, |
		//³aqui eh realizada a impressao do conteudo                                                          |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nContReg == 1
		   
			If nContReg == 1 .And. 	alltrim(RCA->TMP_NFENTR) <> "SALDO" .AND. !Empty(RCA->TMP_NFENTR)
				nContReg := 29
			EndIf
								 
			aInfCabec	    := Array(6,3)
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Contribuinte³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[1][1]	 :=	520                      							 
			aInfCabec[1][2]	 :=	230                  								 
			aInfCabec[1][3]  :=RCA->TMP_CONTRI     								 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inscricao Estadual³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[2][1]	 :=	520          							             
			aInfCabec[2][2]	 :=	2500                    							 
			aInfCabec[2][3]  :=Transform(RCA->TMP_INSCR,"@R 999.999.999.999")		 
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Mes - Ano de referencia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[3][1]	:= nLinha
			aInfCabec[3][2]	:= 400				 					
			aInfCabec[3][3]	:= RCA->TMP_MES+"/"+RCA->TMP_ANO
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Mercadoria             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[4][1]	:=	nLinha
			aInfCabec[4][2]	:=	1370
			aInfCabec[4][3]	:=	RCA->TMP_MERCAD
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Unidade                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[5][1]	:=	nLinha
			aInfCabec[5][2]	:=	2500
			aInfCabec[5][3]	:=	RCA->TMP_UNID
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aliquota               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aInfCabec[6][1]	:= nLinha
			aInfCabec[6][2]	:= 2940
			aInfCabec[6][3]	:= Transform(Iif(RCA->TMP_MERCAD ==cProd,RCA->TMP_ALIQS,RCA->TMP_ALIQ),"@E 99.99")
                                				
			For nlY:= 1 To Len(aInfCabec)
				oReport:Say(aInfCabec[nlY][1],aInfCabec[nlY][2],aInfCabec[nlY][3]) 
			Next nlY           
							
			nAliq :=  RCA->TMP_ALIQ      
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Saldos Iniciais	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			aDados      := Array(3)			
			aDados[1]	:= Iif(Alltrim(RCA->TMP_NFENTR) <> "SALDO" .and. cProd== RCA->TMP_MERCAD,nValAnt,RCA->TMP_COL17)	// Quantidade
			aDados[2]	:= Iif(Alltrim(RCA->TMP_NFENTR) <> "SALDO" .and. cProd== RCA->TMP_MERCAD ,nValUni,RCA->TMP_COL18)   // Valor Unitario
			aDados[3]	:= Iif(Alltrim(RCA->TMP_NFENTR) <> "SALDO" .and. cProd== RCA->TMP_MERCAD,nValTot,RCA->TMP_COL19)	// Valor Total
			
			nLinha := 930
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao da numeracao das colunas do relatorio, para melhor visualizacao as colunas ³
			//³sao separadas por pipe devido a possivel grande quantidade de informacoes                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oReport:Say(nLinha,nCol01+((nCol02-nCol01)/2),"1")
		  	oReport:Say(nLinha,nCol02-10,"|")
			oReport:Say(nLinha,nCol02+((nCol03-nCol02)/2),"2")  
			oReport:Say(nLinha,nCol03,"|")
			oReport:Say(nLinha,nCol03+((nCol04-nCol03)/2),"3")  
			oReport:Say(nLinha,nCol04,"|")
			oReport:Say(nLinha,nCol04+((nCol05-nCol04)/2),"4")  
			oReport:Say(nLinha,nCol05-10,"|")
			oReport:Say(nLinha,nCol05+((nCol06-nCol05)/2),"5")  
			oReport:Say(nLinha,nCol06-10,"|")
			oReport:Say(nLinha,nCol06+((nCol07-nCol06)/2),"6")  
			oReport:Say(nLinha,nCol07-10,"|")
			oReport:Say(nLinha,nCol07+((nCol08-nCol07)/2),"7")  
			oReport:Say(nLinha,nCol08-10,"|")
			oReport:Say(nLinha,nCol08+((nCol09-nCol08)/2),"8")  
			oReport:Say(nLinha,nCol09-10,"|")
			oReport:Say(nLinha,nCol09+((nCol10-nCol09)/2),"9")  
			oReport:Say(nLinha,nCol10-10,"|")
			oReport:Say(nLinha,nCol10+((nCol11-nCol10)/2),"10") 
			oReport:Say(nLinha,nCol11-10,"|")
			oReport:Say(nLinha,nCol11+((nCol12-nCol11)/2),"11") 
			oReport:Say(nLinha,nCol12-10,"|")
			oReport:Say(nLinha,nCol12+((nCol13-nCol12)/2),"12") 
			oReport:Say(nLinha,nCol13-10,"|")
			oReport:Say(nLinha,nCol13+((nCol14-nCol13)/2),"13") 
			oReport:Say(nLinha,nCol14-10,"|")
			oReport:Say(nLinha,nCol14+((nCol15-nCol14)/2),"14") 
			oReport:Say(nLinha,nCol15-50,"|")
			oReport:Say(nLinha,nCol15+((nCol16-nCol15)/2),"15") 
			oReport:Say(nLinha,nCol16,"|")
			oReport:Say(nLinha,nCol16+((nCol17-nCol16)/2),"16") 
			oReport:Say(nLinha,nCol17-10,"|")
   			oReport:Say(nLinha,nCol17+((nCol18-nCol17)/2),"17") 
            oReport:Say(nLinha,nCol18-10,"|")
            oReport:Say(nLinha,nCol18+((nCol19-nCol18)/2),"18") 
            oReport:Say(nLinha,nCol19-10,"|")                
            oReport:Say(nLinha,nCol19+100,"19")  
                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza incremento na variavel de controle de linha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLinha += 25 
			
			oReport:Line(nLinha,20,nLinha,3370)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza incremento na variavel de controle de linha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nLinha += 25
			
			oReport:Say(nLinha,10,STR0011)  //"SALDO  INICIAL  TRANSPORTADO  DO  PERIODO  OU  FOLHA  ANTERIOR"" 								
			                                    
			aDados[1] :=Transform(aDados[1],"@E 99999999.99")
			aDados[2] :=Transform(aDados[2],"@E 999,999,999.99")
			aDados[3] :=Transform(aDados[3],"@E 99,999,999,999.99")				
			 
			oReport:Say(nLinha,nCol17,Padl(aDados[1],11)+"|")
			oReport:Say(nLinha,nCol18,Padl(aDados[2],14)+"|")
			oReport:Say(nLinha,nCol19,Padl(aDados[3],17))
													
			If alltrim(RCA->TMP_NFENTR) == "SALDO"
				RCA->(dbSkip())                         	
				Loop
			Endif 					
		EndIf                        
		                         				                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aplicando mascara a todas as informacoes geradas pela FISCAT17 para correta³
		//³impressao no relatorio                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados		:=	Array(19)		
		Afill(aDados,0)
		
		aDados[01]	:=	Right(DtoS(RCA->TMP_DATA),2)+"/"+SubStr(DtoS(RCA->TMP_DATA),5,2)+"/"+SubStr(DtoS(RCA->TMP_DATA),3,2)																	// Data de Entrada/Saida da mercadoria
		aDados[02]	:=	Iif(RCA->TMP_TIPO$ "BD" .And. Empty(RCA->TMP_NFENTR),"Dev. C",RCA->TMP_NFENTR)	// Numero da NF de entrada
		aDados[03]	:=	RCA->TMP_SERENT																		// Serie da NF de Entrada
		aDados[04]	:=	Iif(RCA->TMP_QTDENT>0,Transform(RCA->TMP_QTDENT,"@E 99999999999.99"),"")			// Quantidade entrada
		
		If RCA->TMP_VTENTR>0 .And. !RCA->TMP_TIPO$ "BD" .And. !Empty(RCA->TMP_NFENTR)
			aDados[05]	:= Iif(RCA->TMP_VTENTR>0,Transform(RCA->TMP_VTENTR,"@E 99,999,999,999.99"),"") 	// Valor total da base de calculo da retencao
		Elseif RCA->TMP_TIPO$ "BD"  .And. !Empty(RCA->TMP_NFSAID)
			aDados[05]	:= Iif(RCA->TMP_VTBST > 0,Transform(RCA->TMP_VTBST *(-1),"@E 99,999,999,999.99"),"")
		Else
			aDados[05]	:= Iif(RCA->TMP_BSNDES>0,Transform(RCA->TMP_BSNDES,"@E 99,999,999,999.99"),"")
		Endif
					
		aDados[06]	:= Iif(RCA->TMP_TIPO$ "BD" .And. !Empty(RCA->TMP_NFENTR),"Dev. V",RCA->TMP_NFSAID)	// Numero da NF de saida
		aDados[07]	:= RCA->TMP_SERSAI																		// Serie da NF de Saida
		aDados[08]	:= if(RCA->TMP_QTDSAI>0,Transform(RCA->TMP_QTDSAI,"@E 99999999.99"),"")				// Quantidade da saida
		aDados[09]	:= If (!Empty(RCA->TMP_NFENTR),0,RCA->TMP_COL09)  										//Valor Unitario da saida
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valor da Base de Calculo da Retencao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados[10]	:=	RCA->TMP_VAL10	// saida a consumidor ou usuario final
		aDados[11]	:=	RCA->TMP_VAL11	// Fato gerador nao realizado
		aDados[12]	:=	RCA->TMP_VAL12	// saida com isencao/nao incidencia
		aDados[13]	:=	RCA->TMP_VAL13	// saida para outro estado
		aDados[14]	:=	RCA->TMP_VAL14	// saida para comercializacao subsequente  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valor de Confronto  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados[15]	:=	RCA->TMP_COL15	// Base de calculo efetiva na saida a consumidor ou usuario final
		aDados[16]	:=	RCA->TMP_COL16	// Base de calculo efetiva na entrada nas demais hipoteses   
		
		//ÚÄÄÄÄÄÄÄÄÄ¿
		//³ Saldos  ³
		//ÀÄÄÄÄÄÄÄÄÄÙ
		aDados[17]	:=	RCA->TMP_COL17	// Quantidade( Saldo )
		aDados[18]	:=	RCA->TMP_COL18	// Valor unitario da base de calculo da retencao
	   	aDados[18]  := 	RCA->TMP_COL18
		aDados[17]  := 	RCA->TMP_COL17
		aDados[19]	:=	RCA->TMP_COL19
						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria mascara para os campos do relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For _nContArray := 9 to 19
			If _nContArray == 9 .Or. _nContArray == 12 .Or. _nContArray == 14 .Or. _nContArray == 16 .Or. _nContArray == 18  
				aDados[_nContArray] := Iif( aDados[_nContArray] == 0 .And. _nContArray <> 18,"",Transform(aDados[_nContArray],"@E 999,999,999.99"))
			ElseIf _nContArray == 17
				aDados[_nContArray] := Iif( aDados[_nContArray] == 0 .And. _nContArray <> 17,"",Transform(aDados[_nContArray],"@E 99999999.99"))
			Else
				aDados[_nContArray] := Iif( aDados[_nContArray] == 0 .And. _nContArray <> 19,"",Transform(aDados[_nContArray],"@E 99,999,999,999.99"))
			EndIf
		Next					
		 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza incremento na variavel de controle de linha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nLinha += 30                             
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizando impressao das informacoes do relatorio da CAT17, as colunas ³
		//³sao separadas por pipe para melhor visualizacao                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:Say(nLinha,nCol01,PadL(aDados[1],8)+"|")		
		oReport:Say(nLinha,nCol02,PadR(aDados[2],9)+"|")		
	    oReport:Say(nLinha,nCol03,PadR(aDados[3],3)+"|")		
		oReport:Say(nLinha,nCol04,PadL(aDados[4],11)+"|")		
		oReport:Say(nLinha,nCol05,PadL(aDados[5],17)+"|")		
		oReport:Say(nLinha,nCol06,PadR(aDados[6],9)+"|")		
		oReport:Say(nLinha,nCol07,PadR(aDados[7],3)+"|")		
		oReport:Say(nLinha,nCol08,PadL(aDados[8],11)+"|")		
		oReport:Say(nLinha,nCol09,PadL(aDados[9],14)+"|")		
		oReport:Say(nLinha,nCol10,PadL(aDados[10],17)+"|")		
		oReport:Say(nLinha,nCol11,PadL(aDados[11],17)+"|")		
		oReport:Say(nLinha,nCol12,PadL(aDados[12],14)+"|")	  	
		oReport:Say(nLinha,nCol13,PadL(aDados[13],17)+"|")		
		oReport:Say(nLinha,nCol14,PadL(aDados[14],14)+"|")		
		oReport:Say(nLinha,nCol15,PadL(aDados[15],4)+"|")	  	
		oReport:Say(nLinha,nCol16,PadL(aDados[16],14)+"|")		
		oReport:Say(nLinha,nCol17,PadL(aDados[17],11)+"|")		
		oReport:Say(nLinha,nCol18,PadL(aDados[18],14)+"|")		
		oReport:Say(nLinha,nCol19,PadL(aDados[19],17))			
		                           											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a quantidade de registros impressos por pagina, caso seja 29         ³
		//³finalizo pagina atual e crio nova ja chamando a funcao de criacao de cabecalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nContReg == 29
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Finaliza pagina atual³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oReport:EndPage()
											                   			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza impressao do layout do cabecalho³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   			R461LayOut(nModelo)                   
    			
    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza impressao dos dados no cabecalho ja criado na funcao R461LayOut ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI:= 1 To Len(aInfCabec)
				oReport:Say(aInfCabec[nlI][1],aInfCabec[nlI][2],aInfCabec[nlI][3]) 
			Next nlY
    			    	 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao da numeracao das colunas do relatorio, para melhor visualizacao as colunas ³
			//³sao separadas por pipe devido a possivel grande quantidade de informacoes                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    			    				    			
			nLinha := 930								                                                                                                                                                				
			oReport:Say(nLinha,nCol01+((nCol02-nCol01)/2),"1")
		  	oReport:Say(nLinha,nCol02-10,"|")
			oReport:Say(nLinha,nCol02+((nCol03-nCol02)/2),"2")  
			oReport:Say(nLinha,nCol03,"|")
			oReport:Say(nLinha,nCol03+((nCol04-nCol03)/2),"3")  
			oReport:Say(nLinha,nCol04,"|")
			oReport:Say(nLinha,nCol04+((nCol05-nCol04)/2),"4")  
			oReport:Say(nLinha,nCol05-10,"|")
			oReport:Say(nLinha,nCol05+((nCol06-nCol05)/2),"5")  
			oReport:Say(nLinha,nCol06-10,"|")
			oReport:Say(nLinha,nCol06+((nCol07-nCol06)/2),"6")  
			oReport:Say(nLinha,nCol07-10,"|")
			oReport:Say(nLinha,nCol07+((nCol08-nCol07)/2),"7")  
			oReport:Say(nLinha,nCol08-10,"|")
			oReport:Say(nLinha,nCol08+((nCol09-nCol08)/2),"8")  
			oReport:Say(nLinha,nCol09-10,"|")
			oReport:Say(nLinha,nCol09+((nCol10-nCol09)/2),"9")  
			oReport:Say(nLinha,nCol10-10,"|")
			oReport:Say(nLinha,nCol10+((nCol11-nCol10)/2),"10") 
			oReport:Say(nLinha,nCol11-10,"|")
			oReport:Say(nLinha,nCol11+((nCol12-nCol11)/2),"11") 
			oReport:Say(nLinha,nCol12-10,"|")
			oReport:Say(nLinha,nCol12+((nCol13-nCol12)/2),"12") 
			oReport:Say(nLinha,nCol13-10,"|")
			oReport:Say(nLinha,nCol13+((nCol14-nCol13)/2),"13") 
			oReport:Say(nLinha,nCol14-10,"|")
			oReport:Say(nLinha,nCol14+((nCol15-nCol14)/2),"14") 
			oReport:Say(nLinha,nCol15-50,"|")
			oReport:Say(nLinha,nCol15+((nCol16-nCol15)/2),"15") 
			oReport:Say(nLinha,nCol16,"|")
			oReport:Say(nLinha,nCol16+((nCol17-nCol16)/2),"16") 
			oReport:Say(nLinha,nCol17-10,"|")
   			oReport:Say(nLinha,nCol17+((nCol18-nCol17)/2),"17") 
            oReport:Say(nLinha,nCol18-10,"|")
            oReport:Say(nLinha,nCol18+((nCol19-nCol18)/2),"18") 
            oReport:Say(nLinha,nCol19-10,"|")                
            oReport:Say(nLinha,nCol19+100,"19")  
                
			nLinha += 25 
			
			oReport:Line(nLinha,20,nLinha,3370)
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicia variavel de controle de registros por pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   			nContReg := 0
		EndIf	                 
		 			 																		
		nValAnt  := RCA->TMP_COL17
		nValUni  := RCA->TMP_COL18
		nValTot  := RCA->TMP_COL19
		cProd    := cProduto      			
		
		RCA->(DbSkip())
	EndDo         
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Totais do relatorio		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Alltrim(RCA->TMP_NFENTR) == "TOTAIS"
	   
		aDados		:=	Array(11)
		
		Afill(aDados,0)
		
		aDados[01]	:= RCA->TMP_QTDENT
		
		If  !RCA->TMP_TIPO$ "BD"
			aDados[02]	:=  RCA->TMP_VTENTR
		ElseIf RCA->TMP_TIPO$ "BD".And. !Empty(RCA->TMP_NFSAID)
			aDados[02]	:=  RCA->TMP_VTBST
		Else
			aDados[02]	:= 0
		Endif
		
		aDados[03]	:= If(!RCA->TMP_TIPO$ "BD",RCA->TMP_QTDSAI,0)
		aDados[04]	:= 0  
		aDados[05]	:= RCA->TMP_VAL10
		aDados[06]	:= RCA->TMP_VAL11
		aDados[07]	:= RCA->TMP_VAL12
		aDados[08]	:= RCA->TMP_VAL13
		aDados[09]	:= RCA->TMP_VAL14
		aDados[10]	:= RCA->TMP_COL15
		aDados[11]	:= RCA->TMP_COL16
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria mascara para os campos do relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		For _nContArray := 1 to 11    
			If _nContArray <> 1 .And. _nContArray <> 3
				aDados[_nContArray] := if( aDados[_nContArray] == 0,"",AllTrim(Transform(aDados[_nContArray],"@E 99,999,999,999.99")))
			EndIf
		next
		
		aDados[01]	:= Iif(!Empty(aDados[01]),AllTrim(Transform(RCA->TMP_QTDENT,"@E 999999999.99")),"")
		aDados[03]	:= Iif(!Empty(aDados[03]),AllTrim(Transform(RCA->TMP_QTDSAI,"@E 999999999.99")),"")
		            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizando impressao das informacoes do relatorio da CAT17, as colunas ³
		//³sao separadas por pipe para melhor visualizacao                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nLinha += 50					                                                                                      						                                                         			
		oReport:Say(nLinha,nCol01,PadL(AllTrim(STR0012),8)+"|")
		oReport:Say(nLinha,nCol02,PadR("",9)+"|")				
	    oReport:Say(nLinha,nCol03,PadR("",3)+"|")				
		oReport:Say(nLinha,nCol04,PadL(aDados[1],11)+"|")		
		oReport:Say(nLinha,nCol05,PadL(aDados[2],17)+"|")		
		oReport:Say(nLinha,nCol06,PadR("",9)+"|")				
		oReport:Say(nLinha,nCol07,PadR("",3)+"|")				
		oReport:Say(nLinha,nCol08,PadL(aDados[3],11)+"|")		
		oReport:Say(nLinha,nCol09,PadL(aDados[4],14)+"|")		
		oReport:Say(nLinha,nCol10,PadL(aDados[5],17)+"|")		
		oReport:Say(nLinha,nCol11,PadL(aDados[6],17)+"|")		
		oReport:Say(nLinha,nCol12,PadL(aDados[7],14)+"|")		
		oReport:Say(nLinha,nCol13,PadL(aDados[8],17)+"|")		
		oReport:Say(nLinha,nCol14,PadL(aDados[9],14)+"|")		
		oReport:Say(nLinha,nCol15,PadL(aDados[10],4)+"|")		
		oReport:Say(nLinha,nCol16,PadL(aDados[11],14)+"|")		
		oReport:Say(nLinha,nCol17,PadL("",11)+"|")	
		oReport:Say(nLinha,nCol18,PadL("",14)+"|")		
																						             																						
		If cInclProxM .And. Alltrim(RCA->TMP_NFENTR) =="TOTAIS"
								
			DbSetOrder()
			DbSelectArea("SFK")
			
			dPData := LastDay(dDtIni)+1                                    
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento efetuado para zerar a base do ICMS na tabela SFK, quando o campo "SFK->FK_QTDE" for == 0³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//nBIcms := If(Empty(SFK->FK_QTDE),0,RCA->TMP_COL21)
			If SFK->(dbSeek(xFilial("SFK")+RCA->TMP_MERCAD+Dtos(dPData),.T.))
				RecLock( "SFK", .F.)
				SFK->FK_AICMS 	:= RCA->TMP_ALIQS
				SFK->FK_QTDE  	:= RCA->TMP_COL17
				SFK->FK_BRICMS 	:= RCA->TMP_COL19
				SFK->FK_BASEICM := If(Empty(RCA->TMP_COL17),0,RCA->TMP_COL21)
				If SFK->(FieldPos("FK_DTFIMST")) > 0
					SFK->FK_DTFIMST	:= RCA->TMP_DTFMST //Data Final de controle de ressarcimento do ICMS-ST na CAT17 
				EndIf
			Else
				RecLock( "SFK", .T.)
				SFK->FK_FILIAL	:= xFilial("SFK")                	
				SFK->FK_DATA 	:= dPData
				SFK->FK_PRODUTO	:= RCA->TMP_MERCAD
				SFK->FK_AICMS 	:= RCA->TMP_ALIQS
				SFK->FK_QTDE  	:= RCA->TMP_COL17
				SFK->FK_BRICMS 	:= RCA->TMP_COL19
				SFK->FK_BASEICM := If(Empty(RCA->TMP_COL17),0,RCA->TMP_COL21)
				If SFK->(FieldPos("FK_DTFIMST")) > 0
					SFK->FK_DTFIMST	:= RCA->TMP_DTFMST //Data Final de controle de ressarcimento do ICMS-ST na CAT17 
				EndIf				
			EndIf
			MsUnlock() 
			
		EndIf               			                                					     	
		RCA->(DbSkip()) 
					
		If RCA->(!Eof())
			oReport:Say(nLinha,nCol01,PadL("",8))		
			oReport:Say(nLinha,nCol02,PadR("",9))		
		    oReport:Say(nLinha,nCol03,PadR("",3))		
			oReport:Say(nLinha,nCol04,PadL("",11))		
			oReport:Say(nLinha,nCol05,PadL("",17))		
			oReport:Say(nLinha,nCol06,PadR("",9))		
			oReport:Say(nLinha,nCol07,PadR("",3))		
			oReport:Say(nLinha,nCol08,PadL("",11))		
			oReport:Say(nLinha,nCol09,PadL("",14))		
			oReport:Say(nLinha,nCol10,PadL("",17))		
			oReport:Say(nLinha,nCol11,PadL("",17))		
			oReport:Say(nLinha,nCol12,PadL("",14))	  	
			oReport:Say(nLinha,nCol13,PadL("",17))		
			oReport:Say(nLinha,nCol14,PadL("",14))		
			oReport:Say(nLinha,nCol15,PadL("",4))	  	
			oReport:Say(nLinha,nCol16,PadL("",14))		
			oReport:Say(nLinha,nCol17,PadL("",11))		
			oReport:Say(nLinha,nCol18,PadL("",14))		
			oReport:Say(nLinha,nCol19,PadL("",17))		
			
			oReport:EndPage()
			
            R461LayOut(nModelo)                       			 
		EndIf    											   								 
	EndIf     
EndDo 	             			

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Matr461Ap ºAutor  ³Rodrigo Aguilar     º Data ³  28/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apuracao                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Matr461Ap(cArqTMP,nApura)

Local aDados		:= {}     
Local nlI,nlY                     
Local nLinha        := 560
Local nColuna       := 1700

Private	aL			:=	{}
Private	lAbortPrint	:=	.F.     
            
If nApura ==1  

	//ÚÄÄÄÄÄÄÄÄ¿
	//³Modelo 1³
	//ÀÄÄÄÄÄÄÄÄÙ
	R461Layout(2)
	    
	If Interrupcao(@lAbortPrint)
		Return
	Endif
	
	aDados	:= Array(02)
	aDados[1]	:=	SM0->M0_NOMECOM
	aDados[2]	:=	Transform(SM0->M0_INSC,"@R 999.999.999.999")
	
	oReport:Say(420,250,aDados[1])	
	oReport:Say(420,2500,aDados[2])	
	
	aDados	:= Array(02)
	aDados[1]	:=	StrZero(month(dDtIni),2)+"/"+StrZero(Year(dDtFim),4)
	aDados[2]	:=	Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")
	
	oReport:Say(460,400,aDados[1])	
	oReport:Say(460,2500,aDados[2])			
        
	oReport:Say(nLinha,nColuna+310,"12%|")	    
	oReport:Say(nLinha,nColuna+510,"18%|")	    
	oReport:Say(nLinha,nColuna+710,"25%|")	    
	oReport:Say(nLinha,nColuna+910," % |")	    
	oReport:Say(nLinha,nColuna+1065,"TOTAIS|")	   
	
	nLinha += 40
	
	aDados		:=  Array(05)	
	For nlI:=1 To 12
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³APURACAO DA BASE DE CALCULO DA RETENCAO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		aDados[1]	:=	Alltrim(Transform(aApurMod1[nlI,01],"@E 99,999,999,999.99"))
		aDados[2]	:=	Alltrim(Transform(aApurMod1[nlI,02],"@E 99,999,999,999.99"))
		aDados[3]	:=	Alltrim(Transform(aApurMod1[nlI,03],"@E 99,999,999,999.99"))
		aDados[4]	:=	Alltrim(Transform(aApurMod1[nlI,04],"@E 99,999,999,999.99"))
		aDados[5]	:=	Alltrim(Transform(aApurMod1[nlI,05],"@E 99,999,999,999.99")) 
		                          
		For nlY:=1 To Len(aDados)
			oReport:Say(nLinha,nColuna,Padl(aDados[nlY],25)+"|")	
			nColuna += 200
		Next nlY      
		 										
		If nlI == 5 .Or. nlI == 8 
			nLinha  += 40
			oReport:Say(nLinha,nColuna," ")	
		EndIf         
		
		nLinha  += 40		 
		nColuna := 1700
						
	Next nlI
	 		  		 				   	 				   		 				   					
	aDados[1]	:=	Alltrim(Transform(aApurMod1[13,05],"@E 99,999,999,999.99"))   
	oReport:Say(nLinha,nColuna+800,Padl(aDados[1],25)+"|")	
	
	nLinha += 40
		
	aDados[1]	:=	Alltrim(Transform(aApurMod1[14,05],"@E 99,999,999,999.99"))
	oReport:Say(nLinha,nColuna+800,Padl(aDados[1],25)+"|")	

EndIf 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAjLinCol ºAutor  ³Rodrigo Aguilar     º Data ³  28/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o incremento de valores nas linhas e colunas para  º±±
±±º          ³ criacao dos blocos do cabecalho                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR461B                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAjLinCol(nlI,nImp,nLinha,nLinFim,nEsc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sempre soma 20 na variavel de controle de linha para impressao de conteudo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nImp := (nLinha + 20)			
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza acrescimo nas variaveis de inicio e fim de linha para montagem dos box(es)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinha  += 100     
	nLinFim := (nLinha + 70)
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza acrescimos de acordo com o tamanho necessario para montagem³
	//³dos box(es)                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    		         		        												
	If nlI == 1 .And. nEsc == 2
		nLinFim := (nLinha+90)
	ElseIf nlI == 2 .And. nEsc == 1
		nLinFim := (nLinha+1550)
	ElseIf nlI == 2 .And. nEsc == 2  
		nLinFim := (nLinha + 800)
	ElseIf nlI == 3 .And. nEsc == 1
		nLinFim := (nLinha + 370)
	ElseIf nlI == 3 .And. nEsc == 2                        
		nLinha  += 720
		nLinFim := (nLinha + 90)   			
	EndIf
		                                                                                    	                  
Return Nil                                   
                                 
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Rodrigo Aguilar     º Data ³ 28/10/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |MATR461B                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aHelpPor :={} 
Local aHelpEng :={} 
Local aHelpSpa :={} 
Local nTamGrp:= Len(SX1->X1_GRUPO)

DbSelectArea("SX1")
DbSetOrder(1)
DbSeek(cPerg)
Do While SX1->X1_GRUPO == cPerg .And. !SX1->(Eof())
	If SX1->X1_ORDEM=="02" .And. SX1->X1_TAMANHO==2
       RecLock("SX1",.F.)
       SX1->X1_TAMANHO := 4
       DbCommit()
       MsUnlock()
    EndIf
    DbSkip()
EndDo
        
//Atualizando pergunta 04 - Modelo - incluir a opcao Modelo 4
If dbSeek(PadR("MTR461",nTamGrp)+"05") 
   If Empty(SX1->X1_DEF02)    
      RecLock("SX1",.F.)
      SX1->X1_DEF02 	:= 'Modelo 4'
      SX1->X1_DEFSPA2 	:= 'Modelo 4'
      SX1->X1_DEFENG2 	:= 'Model 4'
      MsUnLock()
   Endif
Endif
                 
//Atualizando pergunta 06 - Imprime apuracao - incluir a opcao Modelo 5
If dbSeek(PadR("MTR461",nTamGrp)+"06")
   If Empty(SX1->X1_DEF02)    
      RecLock("SX1",.F.)
      SX1->X1_DEF02 	:= 'Modelo 5'
      SX1->X1_DEFSPA2 	:= 'Modelo 5'
      SX1->X1_DEFENG2 	:= 'Model 5'
      MsUnLock()
   Endif
Endif

// mv_par02 - Ano Apuracao
aHelpPor :={}
aHelpEng :={}
aHelpSpa :={}
Aadd( aHelpPor, "Informe o ano de apuração." )
Aadd( aHelpEng, "Informe o ano de apuração." )
Aadd( aHelpSpa, "Informe o ano de apuração." )

PutSx1("MTR461","02","Ano Apuracao","Ano Apuracao","Ano Apuracao","mc_ch2",;
"N",4,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)

// mv_par07 - Processa CDM ?
aHelpPor :={}
aHelpEng :={}
aHelpSpa :={}
Aadd( aHelpPor, "Processa através da CDM." )
Aadd( aHelpEng, "Processa através da CDM." )
Aadd( aHelpSpa, "Processa através da CDM." )

PutSx1("MTR461","07","Processa CDM","Processa CDM","Processa CDM","mc_ch7",;
"N",1,0,0,"C","","","","","mv_par07","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)

// mv_par08 - Operacoes com pauta.?
aHelpPor :={}
aHelpEng :={}
aHelpSpa :={}
Aadd( aHelpPor, "Indique Sim,para que no relatório sejam" )
Aadd( aHelpPor, "impresso somente os valores das  ")
Aadd( aHelpPor, "operações com pauta nas colunas 10 e 15." )
aHelpEng := aHelpSpa := aHelpPor

PutSx1("MTR461","08","Operacões com pauta.","Operacões com pauta.","Operacões com pauta.","mc_ch8",;
"N",1,0,0,"C","","","","","mv_par08","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)         
      
Return Nil

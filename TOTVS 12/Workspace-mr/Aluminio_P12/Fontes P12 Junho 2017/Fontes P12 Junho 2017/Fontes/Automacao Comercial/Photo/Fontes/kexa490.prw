#INCLUDE "KEXA490.CH"
#INCLUDE "PROTHEUS.CH"
/*/
====================================================================================================
FUNCAO:		KEXA490
AUTOR	:		ALMEIDA
DATA:			02/01/1998
----------------------------------------------------------------------------------------------------
DESCRICAO:	Efetuar o calculo das comissoes dos vendedores com base D2 gerando o SE3
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:			
----------------------------------------------------------------------------------------------------
ALTERACAO:			
====================================================================================================
/*/
Function kexa490()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := OemToAnsi(STR0013)		//"Calculo de Comissoes off-line"
Local nOpca     :=  0
Local aSays     := {}
Local aButtons  := {}
Local aRegs     := {} 
Local lSEExc    := ( ! Empty(SE1->(xFilial())) ) //Recebe a filial do SE1


Private aLog    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                     ³
//³ mv_par01            // Da Data                           ³
//³ mv_par02            // Ate a Data                        ³
//³ mv_par03            // Do Vendedor                       ³
//³ mv_par04            // Ate o Vendedor                    ³
//³ mv_par05            // Da Serie                          ³
//³ mv_par06            // Ate a Serie                       ³
//³ mv_par07            // Da Filial                         ³
//³ mv_par08            // Ate a Filial                      ³
//³ mv_par09 			//Emissao ou Baixa                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{"KEX490","01",OemToAnsi(STR0001),OemToAnsi(STR0001),OemToAnsi(STR0001),"MV_CH1" ,"D",08,0,0,"G",""                    ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{"KEX490","02",OemToAnsi(STR0002),OemToAnsi(STR0002),OemToAnsi(STR0002),"MV_CH2" ,"D",08,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{"KEX490","03",OemToAnsi(STR0003),OemToAnsi(STR0003),OemToAnsi(STR0003),"MV_CH3" ,"C",06,0,0,"G",""                    ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{"KEX490","04",OemToAnsi(STR0004),OemToAnsi(STR0004),OemToAnsi(STR0004),"MV_CH4" ,"C",06,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{"KEX490","05",OemToAnsi(STR0005),OemToAnsi(STR0005),OemToAnsi(STR0005),"MV_CH5" ,"C",03,0,0,"G",""                    ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","01",""})
AADD(aRegs,{"KEX490","06",OemToAnsi(STR0006),OemToAnsi(STR0006),OemToAnsi(STR0006),"MV_CH6" ,"C",03,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","01",""})
AADD(aRegs,{"KEX490","07",OemToAnsi(STR0029),OemToAnsi(STR0029),OemToAnsi(STR0029),"MV_CH7" ,"C",02,0,0,"G",""                    ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{"KEX490","08",OemToAnsi(STR0030),OemToAnsi(STR0030),OemToAnsi(STR0030),"MV_CH8" ,"C",02,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria mais um parametro no SX1 - mv_par09³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutSx1("KEX490","09","Calcula Para:","Calcula Para:","Calculate To","mv_ch9","N",01,0,2,"C","","","","","mv_par09","Emissao","Emision","Issue","","Baixas","Bajas","Posted","","","","","","","","","","","","","")

ValidPerg(aRegs,"KEX490")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEX490",.F.)
//	#define STR0007  "Este programa tem como objetivo executar o calculo das comissoes dos Vendedores, "
//	#define STR0008  "conforme os parametros definidos pelo usuario."
//	#define STR0009  "Esta rotina permite ainda o recalculo das comissoes, caso a comissao nao tenha "
//	#define STR0014  "sido paga."
AADD(aSays,OemToAnsi(STR0007))
AADD(aSays,OemToAnsi(STR0008))
AADD(aSays,OemToAnsi(STR0009))
AADD(aSays,OemToAnsi(STR0014))

AADD(aButtons, { 5,.T.,{|| Pergunte("KEX490",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1, If( CA530Ok(), o:oWnd:End(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| fa530Processa(lSEExc),OemToAnsi(STR0012)})		//"Processando....."
EndIf

Return(.T.)
/*/
====================================================================================================
FUNCAO:		FA530PROCESSA
AUTOR	:		EDUARDO RIERA
DATA:			02/01/1998
----------------------------------------------------------------------------------------------------
DESCRICAO:	Processa
----------------------------------------------------------------------------------------------------
USO:        Generico
====================================================================================================
ALTERACAO:			
----------------------------------------------------------------------------------------------------
ALTERACAO:			
====================================================================================================
/*/
Static Function fa530Processa(lSEExc) 

Local lMv_ComiKod	:= SuperGetMV("MV_COMIKOD")
Private	nTotNF    	:= 0 

If mv_par09 == 1
	DbSelectArea("SF2")
	//DbSetOrder(7)                         // Filial + Data de Emissao
	DbOrderNickName("KEXSF22")
	MsSeek(mv_par07+DTOS(mv_par01),.T.)    // Softseek esta ativo
	
	ProcRegua(RecCount())
	

	While !SF2->(Eof()) .AND.  SF2->F2_FILIAL <= mv_par08
	
	      IncProc()
	      
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  	   //³ Filtra SF2 Pelo numero de serie da Nota Fiscal               ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      If SF2->F2_SERIE < mv_par05  .OR.  SF2->F2_SERIE > mv_par06
	         SF2->(DBSKIP())
	         LOOP
	      EndIf 
	
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  	   //³ Filtra SF2 Pela data da Nota Fiscal   			            ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      If SF2->F2_EMISSAO < mv_par01  .OR.  SF2->F2_EMISSAO > mv_par02
	         SF2->(DBSKIP())
	         LOOP
	      EndIf 
	         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o mv_par09 for Emissao, executa todo o processo³
		//³de comissao por emissao, caso contrario, executa    ³
		//³somente apos a baixa do titulo.                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		KxCalcComis(mv_par03,mv_par04)
	      nTotNF++ 
	     
	      DbSelectArea("SF2")
	      SF2->(DBSKIP())
	End      
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente realiza o calculo da comissao por baixa³
	//³se o MV_COMIKOD estiver como false.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !lMv_ComiKod == .F.
    	//O Calculo de Comissao está como ONLINE, já está sendo feito na venda por emissão
    	MsgAlert(STR0032)		
    Else
    	Kx490ProcB(lSEExc)
    EndIf

EndIf

If Len(aLog) > 0
	If MsgYesNo(OemToAnsi(STR0015),OemToAnsi(STR0011))		//Deseja imprimir o arquivo de log das comissoes?, Atencao 
		ImpLog()	
	EndIf
EndIf
	
Return
/*/
====================================================================================================
FUNCAO:		KxCALCCOMISS
AUTOR	:		ALMEIDA
DATA:			08/03/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Calcula o Porcentual de Comissao de SD2 e gera a Matriz com base no SF2
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:			
----------------------------------------------------------------------------------------------------
ALTERACAO:			
====================================================================================================
/*/
Function KxCalcComis(cVd1,cVd2)

If cPaisLoc <> "BRA"			//Chile e Mexico
	Private cCodSin    := GetMV("MV_SINAPRO")
EndIf	
Private cNumNotaT  := SF2->F2_DOC
Private cSerieT    := SF2->F2_SERIE
Private cCliNota   := SF2->F2_CLIENTE
Private cLojNota   := SF2->F2_LOJA
Private nCount     := 0
Private cVend1		 := IIf(cVd1==Nil,Space(6),cVd1)
Private cVend2     := IIf(cVd2==Nil,"ZZZZZZ",cVd2)
If Alltrim(FunName()) <> "KEXA490"
	Private aLog      := {}
EndIf	
Private aVendedor  := {}
Private lComCapitad:= GetNewPar("MV_COMISC",.F.)   // Define se calcula comissao p/ Capitador
Private cTipoComis := GetNewPar("MV_COMISK","P")    // Define Tipo de Calculo da Comissao
																		// <P> Produto
																		// <V> Vendedor
																		// <A> Ambos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aVendedor[1]  -  Nome do Vendedor                            ³
//³ aVendedor[2]  -  Percentual de Comissao do Vendedor          ³
//³ aVendedor[3]  -  Valor Base para Calculo da Comissao         ³
//³ aVendedor[4]  -  Calculo do Percentual da Comissao a ser Paga³
//³ aVendedor[5]  -  Valor da Comissao a ser Paga                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defino os Valores da Comis.em % percentual           ³
//³ e Retorno a matriz a vendedor com vendedor e comissao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aVendedor:=PorceComis()

If Len(aVendedor)=0
	Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defino os Valores da Comis.dentro da matriz aVendedor³
//³ e Retorno a matriz a vendedor com vendedor e comissao³
//³ valor base e valor da comissao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aVendedor:=ValorComis()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a gravacao da matriz aVendedor no SE3         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GravaComis()

Return(.t.)         
/*/
====================================================================================================
FUNCAO:		PORCECOMIS
AUTOR	:		ALMEIDA
DATA:			08/03/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Calcula o percentual de comissao de SD2 e gera a Matriz "aVendedor" preenchendo posicao [1] e [2]
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	
----------------------------------------------------------------------------------------------------
ALTERACAO:	
====================================================================================================
/*/
Static Function PorceComis()

aVendedor:={} 

DbSelectArea("SD2")
DbSetOrder(3)
If MsSeek(SF2->F2_FILIAL+cNumNotaT+cSerieT+cCliNota+cLojNota)
	Do  While !SD2->(Eof()) .AND. SF2->F2_FILIAL == SD2->D2_FILIAL .AND. ;
  		 (alltrim(D2_DOC) == alltrim(cNumNotaT) .AND. alltrim(D2_SERIE) == alltrim(cSerieT))
	
	
    	 //Posiciona no SL2   -  Item devolvido nao entra no calculo de Comissao.
	    DbSelectArea("SL2")
//    	 DbSetOrder(6) 
		 DbOrderNickName("KEXSL22")
       If MsSeek(SF2->F2_FILIAL+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_ITEMPV)
          If ALLTRIM(SL2->L2_STATUS) == "D"
         	 DbSelectArea("SD2")
	       	 DbSkip()
	       	 Loop
	       EndIf
	    EndIf           


       If cPaisLoc <> "BRA"		//Chile e Mexico
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ VerIfica se o produto e referente a sinal abatido na venda   ³
	       //³ e nao desconta na comissao.                                  ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
	       If Alltrim(SD2->D2_COD) == Alltrim(cCodSin)
	       	 DbSelectArea("SD2")
	       	 DbSkip()
	       	 Loop
	       EndIf
       EndIf
       
     	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Busca por vendedor aglutinando todos os vendedores que serao ³
         //³ utilizados na venda.                                         ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	 DbSelectArea("SD2")
	 	    Reclock("SD2",.F.)
	
	       // Busca todos os Vendedores da Venda
	      // Calcula o % de Comissao
	      If !EMPTY(SD2->D2_VEND1)
	         nVend := Ascan(aVendedor, { |x| x[1] = SD2->D2_VEND1 } )
	         If !nVend > 0
	             Aadd(aVendedor, {SD2->D2_VEND1, 0, 0, 0, 0, "", "", 0 } )
	             nVend:= len(aVendedor)
	         EndIf
	 	       SD2->D2_COMIS1 := AvComis(aVendedor,nVend,SD2->D2_COD,SD2->D2_CLIENTE,"Vendedor")
	      EndIf
	     
	      // Busca todos os Vendedores da Captacao 
	      // Calcula o % de Comissao
       If !EMPTY(SD2->D2_VEND2)
          nVend := Ascan(aVendedor, { |x| x[1] = SD2->D2_VEND2 } )
	       If !nVend > 0
		       Aadd(aVendedor, {SD2->D2_VEND2, 0, 0, 0, 0, "", "", 0 } )
             nVend:= len(aVendedor)
          EndIf
          SD2->D2_COMIS2 := AvComis(aVendedor,nVend,SD2->D2_COD,SD2->D2_CLIENTE,"Captacao")
		 EndIf
       MsUnLock()

	    SD2->(DBSKIP())

    End
EndIf

Return(aVendedor)
/*/
====================================================================================================
FUNCAO:		VALORCOMIS
AUTOR	:		ALMEIDA
DATA:			08/03/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Calcula o Valor da Comissao para cada Vendedor atualizando a matriz "aVendedor".
				Retorna a matriz "aVendedor" atualizada posicao [3][4]
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ALTERACAO:	
====================================================================================================
/*/
Static Function ValorComis()

Local NY      := 0
Local	nBase   := 0
Local nValCom := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soma o Valor da Comissao de Cada Vendedor            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For NY:= 1 to len(aVendedor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Com base na % de Comissao de Cada Vendedor   ³
	//³Define a Vr. de Comissao para a cada Vendedor³
	//³A posicao do vendedor e a mesma da matriz    ³
	//³aVendedor                                    ³
	//³ao mesmo tempo o Valor e Proporcional ao     ³
	//³ao valor da duplicata                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nBase   := 0
	nValCom := 0
	DbSelectArea("SD2")
	DbSetOrder(3)
	MsSeek(SF2->F2_FILIAL+cNumNotaT+cSerieT)
	While !SD2->(Eof()) .AND. SF2->F2_FILIAL == SD2->D2_FILIAL .AND. (SD2->D2_DOC == cNumNotaT .AND. SD2->D2_SERIE == cSerieT)

    	 //Posiciona no SL2   -  Item devolvido nao entra no calculo de Comissao.
	    DbSelectArea("SL2")
//    	 DbSetOrder(6) 
		 DbOrderNickName("KEXSL22")
       If MsSeek(SF2->F2_FILIAL+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_ITEMPV)
          If ALLTRIM(SL2->L2_STATUS) == "D"
         	 DbSelectArea("SD2")
	       	 DbSkip()
	       	 Loop
	       EndIf
	    EndIf           


       If cPaisLoc <> "BRA"			//Chile e Mexico
	     	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ VerIfica se o produto e referente a sinal abatido na venda   ³
	       //³ e nao desconta na comissao.                                  ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
	       If Alltrim(SD2->D2_COD) == Alltrim(cCodSin)
	       	 DbSelectArea("SD2")
	       	 DbSkip()
	       	 Loop
	       EndIf
       EndIf
       		


		// Calcula o Valor de Comissao  do Vendedor
		If !Empty(&("SD2->D2_COMIS1")) .AND. (&("SD2->D2_VEND1")) = aVendedor[NY,1]
			// nBase = Valor total sobre o qual sera  calculada a comissao
			nBase   += SD2->D2_TOTAL
			// nValcom = Somatoria de todas as comissoes por produto
			nValCom += (SD2->D2_TOTAL * (&("SD2->D2_COMIS1") / 100))
		EndIf
		
		// Calcula o Valor de Comissao do Captador
		If !Empty(&("SD2->D2_COMIS2")) .AND. (&("SD2->D2_VEND2")) = aVendedor[NY,1]
		
			If SD2->D2_VEND1 <> SD2->D2_VEND2 
				// nBase = Valor total sobre o qual sera  calculada a comissao
				nBase   += SD2->D2_TOTAL
			EndIf	
			// nValcom = Somatoria de todas as comissoes por produto
			nValCom += (SD2->D2_TOTAL * (&("SD2->D2_COMIS2") / 100))
		EndIf
		
		SD2->(DbSkip())
	End
	
	//aVendedor[NY,3]:= IIF(nBase>0,Round((((nBase*100)/SF2->F2_VALBRUT) * (SE1->E1_VALOR)) /100,2),0)
   //Em funcao de ter sido desativado a funcao E1 nao existe mais a necessidade de se fazer proporcional
   //ao valor pago
                                                                                
	aVendedor[NY,3]:= nBase                               // Valor da Base de Comissao
	aVendedor[NY,4]:= Round((nValCom/nBase)*100,2)      // Corresponte a quantos % da Venda.
	aVendedor[NY,5]:= nValCom											// Valor da Comissao
		
next NY

Return(aVendedor)
/*/
====================================================================================================
FUNCAO:		GRAVACOMIS
AUTOR	:		ALMEIDA
DATA:			08/03/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Grava a comissao no SE3 com base na matriz "aVendedor"
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	
----------------------------------------------------------------------------------------------------
ALTERACAO:	
====================================================================================================
/*/
Static Function GravaComis()

Local NY      :=  0
Local lPago   := .F.
Local nDia	   
Local	nMes	   
Local	nAno	  
Local dVencto := CtoD("")
Local nDecs
Local nMoeda := 1
Local cCond  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aVendedor[1]  -  Nome do Vendedor                            ³
//³ aVendedor[2]  -  Percentual de Comissao do Vendedor          ³
//³ aVendedor[3]  -  Valor Base para Calculo da Comissao         ³
//³ aVendedor[4]  -  Valor da Comissao a ser Paga                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua os c lculos para cada vendedor.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For NY := 1 To Len( aVendedor )

	nDecs := MsDecimais(nMoeda)		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra por Vendedor                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aVendedor[NY,1] >= cVend1 .AND. aVendedor[NY,1] <= cVend2
			
		lPago  := .F.
		nValor :=aVendedor[NY,3]
		
		If ( nValor <> Nil .AND. nValor <> 0 )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava resultado no arquivo de pgto. de comissäes.            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA3")
			DbSetOrder(1)
			MsSeek(xFilial("SA3")+aVendedor[NY,1])  
	
			DbSelectArea("SE3")
			DbSetOrder(3)
			If Empty(xFilial("SE3"))			
				MsSeek(xFilial("SE3")+aVendedor[NY,1]+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC)			
			Else
				MsSeek(SF2->F2_FILIAL+aVendedor[NY,1]+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC)
			EndIf
			If Found()
				If ( !Empty(SE3->E3_DATA) )
               // Vendedor ja Recebeu comisao alteracao nao permitida
					//RecLock("SE3",.T.)
					lPago := .T.
				Else
					lPago := .F.
					RecLock("SE3",.F.)
				EndIf
			Else
				lPago := .F.
				RecLock("SE3",.T.)
			EndIf
			
			If aVendedor[NY,3] <> NIL
				If !lPago .AND. aVendedor[NY,3]<>0
					SE3->E3_BASE    := aVendedor[NY,3]    // Valor Base da Comissao sem arredondamento para calculo
					SE3->E3_COMIS   := aVendedor[NY,5]    // Valor a Pagar ( na EmissÆo ) sem arredondamento para calculo
					//VerIfica se o SE3 esta compartilhado
					If Empty(xFilial("SE3"))
						SE3->E3_FILIAL  := xFilial("SE3")
					Else
						SE3->E3_FILIAL  := SF2->F2_FILIAL          // Filial
					EndIf
					SE3->E3_VEND    := aVendedor[NY,1]    // C¢d. Vendedor
					SE3->E3_NUM     := SF2->F2_DOC        // No. T¡tulo
					SE3->E3_SERIE   := SF2->F2_SERIE
					SE3->E3_PORC    := Round(SE3->E3_COMIS/SE3->E3_BASE,4)*100	// % da ComissÆo ( na EmissÆo )
					SE3->E3_CODCLI  := SF2->F2_CLIENTE    // C¢d. Cliente
					SE3->E3_LOJA    := SF2->F2_LOJA       // Loja
					SE3->E3_EMISSAO := SF2->F2_EMISSAO    // Data da emissÆo do t¡tulo
					SE3->E3_PREFIXO := SF2->F2_SERIE      // Prefixo do T¡tulo
					SE3->E3_BAIEMI  := "E"                 // Flag (Pago na Emisssao)
					SE3->E3_ORIGEM  := "KEXA490"
										
					If cPaisLoc <> "BRA"		//Chile e Mexico
						SE3->E3_BASE    := Round(aVendedor[NY,3],nDecs)    // Valor Base da Comissao retorna o arredondamento
						SE3->E3_COMIS   := Round(aVendedor[NY,5],nDecs)    // Valor a Pagar ( na EmissÆo ) retorna o arredondamento
					EndIf
                    
					If Empty( SA3->A3_DIA )
						dVencto := SF2->F2_EMISSAO
					Else
						dVencto := Ctod(strzero(SA3->A3_DIA,2)+"/"+;
						                 strzero(month(SF2->F2_EMISSAO),2)+"/"+;
						                 strzero( year(SF2->F2_EMISSAO),4),"ddmmyy")
						nDia := SA3->A3_DIA
						While empty( dVencto)
							nDia -= 1
							dVencto := CtoD(strzero(nDia,2)+"/"+;
							                 strzero(month(SF2->F2_EMISSAO),2)+"/"+;
							                 strzero( year(SF2->F2_EMISSAO),4),"ddmmyy")
						End
					EndIf
					
					If SA3->A3_DDD == "F" .OR. dVencto < SF2->F2_EMISSAO		//Fora o mes
						nDia := SA3->A3_DIA
						nMes := month(dVencto) + 1
						nAno := year (dVencto)
						If nMes == 13
							nMes := 01
							nAno := nAno + 1
						EndIf
						nDia	  := strzero(nDia,2)
						nMes	  := strzero(nMes,2)
						nAno	  := substr(lTrim(str(nAno)),3,2)
						dVencto := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
					Else
						nDia	  := strzero(day(dVencto),2)
						nMes	  := strzero(month(dVencto),2)
						nAno	  := substr(lTrim(str(Year(dVencto))),3,2)
					EndIf
					
					While empty( dVencto)
						nDia := If(Valtype(nDia)=="C",Val(nDia),nDia)
						nDia -= 1
						dVencto := CtoD(strzero(nDia,2)+"/"+nMes+"/"+nAno,"ddmmyy")
						If !empty( dVencto )
							If dVencto < SF2->F2_EMISSAO
								dVencto += 2
							EndIf
						EndIf
					End
					
					SE3->E3_VENCTO  := dVencto
					
   				MsUnlock()
				EndIf
			EndIf
		EndIf
	EndIf
Next NY

// VerIfico se ha algum calculo efetuado para o processo cujo o
// vendedor nao esteja contemplado e deleto desde que nao tenha sido pago a 
// comisao ainda
DbSelectArea("SE3")
DbSetOrder(1)
//VerIfica se o SE3 esta compartilhado
If Empty(xFilial("SE3"))
	cCond := "SE3->E3_FILIAL = xFilial('SE3')"
	MsSeek(xFilial("SE3")+SF2->F2_SERIE+SF2->F2_DOC,.T.) // Softseek esta ativo	
Else
	cCond := "SE3->E3_FILIAL = SF2->F2_FILIAL"
	MsSeek(SF2->F2_FILIAL+SF2->F2_SERIE+SF2->F2_DOC,.T.) // Softseek esta ativo	
EndIf

While !SE3->(Eof()) .AND. ;//SE3->E3_FILIAL = SF2->F2_FILIAL .AND.;
                       SE3->E3_CODCLI  = SF2->F2_CLIENTE .AND.;
                       SE3->E3_LOJA    = SF2->F2_LOJA    .AND.;
                       SE3->E3_PREFIXO = SF2->F2_SERIE   .AND.;
                       SE3->E3_NUM     = SF2->F2_DOC .AND. &cCond
         
      nVend := Ascan(aVendedor, { |x| x[1] = SE3->E3_VEND} )

      DbSelectArea("SA3")
      DbSetOrder(1)
      MsSeek(xFilial("SA3")+SE3->E3_VEND)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ aLog [1]  -  Codigo do Vendedor                          ³
		//³ aLog [2]  -  .t. = pago					 				       ³
		//³ aLog [3]  -  Nome do vendedor                            ³
		//³ aLog [4]  -  Nota                            				 ³		
		//³ aLog [5]  -  Serie                            				 ³		
		//³ aLog [6]  -  Cliente                            			 ³				
		//³ aLog [7]  -  Loja                            				 ³						
		//³ aLog [8]  -  Tipo 'E' - estourou a matriz					 ³	
		//³              Tipo 'D' - arquivo apagado						 ³
		//³              Tipo 'P' - pago nao pode ser apagado			 ³		
		//³ aLog [9]  -  Filial													 ³			
		//³ aLog [10] -  Data 													 ³					
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Len(aLog) <= 4000		//Para nao estourar a matriz com mais de 4000 itens
	      If nVend = 0 .AND. Empty(SE3->E3_DATA)
				aadd(aLog,{SE3->E3_VEND,.F.,SA3->A3_NREDUZ,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,"D",SF2->F2_FILIAL,SF2->F2_EMISSAO})      
	         Reclock("SE3",.F.,.T.)
	         SE3->(DBDELETE())
	         MsUnLock() 
	      ElseIf  nVend = 0 .AND. !Empty(SE3->E3_DATA) 
				aadd(aLog,{SE3->E3_VEND,.F.,SA3->A3_NREDUZ,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,"P",SF2->F2_FILIAL,SF2->F2_EMISSAO})            
	      EndIf
	      If Len(aLog) == 4000
	      	aadd(aLog,{"",.F.,"","","","","","E",""})
	      EndIf
      EndIf
      
      DbSelectArea("SE3")
      SE3->(DbSkip())  
End

Return
/*
====================================================================================================
FUNCAO:		AVCOMIS
AUTOR	:		ALMEIDA
DATA:			01/08/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	VerIfica comissoes - Retornar o percentual de comissao de cada vendedor
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	
ALTERACAO:	
====================================================================================================
*/
Static Function AvComis(aVendedor,i,cProduto,cCliente,cCapVen)

Local cAreaGarda := GetArea()  
Local cProdServ  := ""
Local nRetorno   := 0
Local lComCapitad:= GetNewPar("MV_COMISC",.F.)	// Define se calcula comissao p/ Capitador
Local cTipoComis := GetNewPar("MV_COMISK","P")	//Tipo de Calculo da Comissao (<P> Produto;<V> Vendedor;<A> Ambos)


DbSelectArea( "SB1" )                              // Posiciona a Produto para
MsSeek( xFilial("SB1") + cProduto )               // IndentIficar a especie do Produto
DbSetOrder(1)
cProdServ := SB1->B1_PROD                        
                                             
DbSelectArea( "SA3" )                              // Posiciona o Vendedor
DbSetOrder(1)
MsSeek( xFilial("SA3") + aVendedor[i,1] ) 

If cProdServ $ "PSCR"                         // Comissao somente e Calculada sobre 
                                              // Produtos, Servicos, Copias e Revelacao

   If  cCapVen = "Captacao"                          // Calcula a Comissao do Vendedor para a Captacao

       iF  !Empty(SD2->D2_ENVELO) .AND. lComCapitad

			  If SD2->D2_VEND2 == aVendedor[i,1]
              	  aVendedor[i,2] := SA3->A3_COMISKC     // Calcula a Comissao de Captacao  e um Envelope			  
				  nRetorno:=aVendedor[i,2]           			  
			  EndIf
			  
       EndIf

   Else                                               // Calcula a Comissao do Vendedor para a Venda
                                                      // Confirma se o vendedor e o que efetivou a venda.
       If SD2->D2_VEND1 == aVendedor[i,1]           // Antes de entrar no KEXFA30 ja esta posicionado no SD2
       
          Do Case 
          
             Case cTipoComis == "P"                   // Comissao sobre Produto 
               
                  aVendedor[i,2]    := SB1->B1_COMIS   
                  nRetorno          := aVendedor[i,2]
               
                
             Case cTipoComis == "V"                   // Comissao sobre Vendedor 
                   
          
                  IF cProdServ = "P"                  // Comissao sobre Produto
                     aVendedor[i,2] := SA3->A3_COMISKP 
                  Else                                // Comissao sobre Servico
                     aVendedor[i,2] := SA3->A3_COMISKS 
                  ENDIF     
                  nRetorno           := aVendedor[i,2] 
               

             Case cTipoComis == "A"                   // Comissao sobre Ambos

              
                  IF cProdServ = "P"                  // Comissao sobre Produto + Sobre o Produto
                     aVendedor[i,2] := SA3->A3_COMISKP + SB1->B1_COMIS
                  Else                                // Comissao sobre Servico + Sobre o Produto
                     aVendedor[i,2] := SA3->A3_COMISKS + SB1->B1_COMIS
                  ENDIF     
                  nRetorno          :=  aVendedor[i,2] 

             Otherwise                                                           
	                                                   // STR0001 "Favor Informar o Parametro MV_COMISK para calculo de"
                                                      // STR0002 "Comissao sendo <P> Produto <V> Vendedor <A> Ambos"
                  MsgInfo(OemToAnsi(STR0001)+chr(13)+OemToAnsi(STR0002))
          Endcase

       EndIf

   EndIf 

EndIf   

RestArea(cAreaGarda)

Return(nRetorno)
/*/
====================================================================================================
FUNCAO:		Ca530Ok
AUTOR	:		ALMEIDA
DATA:			01/08/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Confirma o calculo de comissao
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	
ALTERACAO:	
====================================================================================================
/*/
Static Function ca530Ok()

//		#define STR0010  "Confirma o Calculo de Comissao"
//		#define STR0011  "Aten‡„o" 
Return(MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011))) 
/*/
====================================================================================================
FUNCAO:		IMPDADOS
AUTOR	:		RONALDO RICARDO
DATA:			18/08/2000
----------------------------------------------------------------------------------------------------
DESCRICAO:	Este programa imprime os dados importados
----------------------------------------------------------------------------------------------------
USO:			KODAK
====================================================================================================
ALTERACAO:	Fabio Fongaro
				17/04/2001
				AJuste da impressao para suportar Notas Fiscais com tamanho de 8 caracteres
----------------------------------------------------------------------------------------------------
ALTERACAO:	
====================================================================================================
/*/
Static Function ImpLog()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   cString 	  := "SF2"
Local   aOrd 		  := {}
Local   cDesc1      := OemToAnsi(STR0016) //"Este programa tem como objetivo imprimir relatorio "
Local   cDesc2      := OemToAnsi(STR0017) //"de acordo com as comissoes calculadas"
Local   cDesc3      := OemToAnsi(STR0018) //""
Local   cPict       := ""
Local   titulo      := OemToAnsi(STR0019)		//"Relatorio das Comissoes"
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   imprime     := .T.

Private CbTxt   	  := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "G"
Private nomeprog    := "KEX490R" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { STR0020, 1, STR0021, 2, 2, 1, "", 1}  //"Zebrado", 1, "Administracao", 2, 2, 1, "", 1
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 1
Private wnrel       := "KEX490R" // Coloque aqui o nome do arquivo usado para impressao em disco

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
EndIf

nTipo := If(aReturn[4]==1,15,18)

//              1         2         3         4         5         6         7         8         9        10        11        12        13   
//    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//    FILIAL   VEND.       NOME         NOTA-SERIE   CLIENTE-LOJA      DATA                            MOTIVO
//      XX    XXXXXX  XXXXXXXXXXXXXXX  XXXXXXXX-XXX    XXXXXX-XX     XX/XX/XX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     

Cabec1 := STR0022		//" FILIAL   VEND.       NOME         NOTA-SERIE   CLIENTE-LOJA     DATA                            MOTIVO"
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  18/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ALTERACAO:	Fabio Fongaro
				17/04/2001
				AJuste da impressao para suportar Notas Fiscais com tamanho de 8 caracteres

----------------------------------------------------------------------------------------------------
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local nTotReg := 0
Local nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aLog))

For nX := 1 to Len(aLog)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ VerIfica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lAbortPrint
      @nLin,00 PSAY OemToAnsi(STR0023)   //"*** CANCELADO PELO OPERADOR ***"
      Exit
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   EndIf                                                                              

//              1         2         3         4         5         6         7         8         9        10        11        12        13   
//    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//    FILIAL   VEND.       NOME         NOTA-SERIE   CLIENTE-LOJA      DATA                            MOTIVO
//      XX    XXXXXX  XXXXXXXXXXXXXXX  XXXXXXXX-XXX    XXXXXX-XX     XX/XX/XX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aLog [1]  -  Codigo do Vendedor                          ³
	//³ aLog [2]  -  .t. = pago					 				       ³
	//³ aLog [3]  -  Nome do vendedor                            ³
	//³ aLog [4]  -  Nota                            				 ³		
	//³ aLog [5]  -  Serie                            				 ³		
	//³ aLog [6]  -  Cliente                            			 ³				
	//³ aLog [7]  -  Loja                            				 ³						
	//³ aLog [8]  -  Tipo 'E' - estourou a matriz					 ³	
	//³              Tipo 'D' - arquivo apagado						 ³
	//³              Tipo 'P' - pago nao pode ser apagado			 ³		
	//³ aLog [9]  -  Filial													 ³				
	//³ aLog [10] -  Data 													 ³						
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aLog[nX,8] == "E"
   	@ nLin,001 PSAY STR0024		//"************ A quantidade de registros no Log ultrapassou 4000 registros **************"	
   Else
	   @ nLin,001 PSAY aLog[nX,9]
	   @ nLin,009 PSAY aLog[nX,1]
	   @ nLin,017 PSAY aLog[nX,3]
	   @ nLin,034 PSAY aLog[nX,4] + "-" + aLog[nX,5]
	   @ nLin,050 PSAY aLog[nX,6] + "-" + aLog[nX,7]
	   @ nLin,064 PSAY aLog[nX,10]
	   If aLog[nX,8] == "D"
		   @ nLin,075 PSAY STR0025		//"Este registro foi apagado porque nao foi encontrado dados deste vendedor nesta venda."		
	   ElseIf aLog[nX,8] == "P"
		   @ nLin,075 PSAY STR0026		//"Este registro nao pode ser apagado porque ja foi gerado um titulo a pagar para este vendedor."	 
	   EndIf
   EndIf
   
   nTotReg := nTotReg + 1
   
   nLin := nLin + 1 // Avanca a linha de impressao      
   
   dbSkip() // Avanca o ponteiro do registro no arquivo
   
   IncRegua()   
Next

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
EndIf                                                                              

nLin := nLin + 1
@ nLin, 000 PSAY STR0027		//"Total de registros no Log"	
@ nLin, 034 PSAY nTotReg
nLin := nLin + 2
@ nLin, 000 PSAY IIF(cPaisLoc=="SAL",STR0031,STR0028)		//"Total de Notas Fiscais"	
@ nLin, 034 PSAY nTotNf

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
EndIf

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Kx490ProcB   ³ Autor ³ Danilo Calil          ³ Data ³19/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa o c lculo das comissoes pelas Baixas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc1 - Filial do SE1                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³KEXA490                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Function Kx490ProcB(lSEExc)

Local cFilDe    	:= ""											//De Filial
Local cFilAte   	:= ""       									//Ate Filial
Local aVendedor 	:= {}											//Array com dados do vendedor
Local nBase   		:= 0											//A base da comissao
Local nValCom 		:= 0											//Valor da Comissao
Local cCodVend1		:= IIf(mv_par03 == Nil , Space(6) , mv_par03)	//Armazena o vendedor inicial
Local cCodVend2 	:= IIf(mv_par04 == Nil , "ZZZZZZ" , mv_par04)	//Armazena o vendedor final
Local nPosVend		:= 0											//Posicao do vendedor no Ascan
Local lRet 			:= .F.											//Retorna a busca dentro do SD2
Local lPago       													//VerIfica se existe a comissao paga no SE3
Local nValor														//Armazena o valor da comissao
Local nDia															//Dia do vencimento para pagamento da comissao	   
Local nMes															//Mes do vencimento para pagamento da comissao	   
Local nAno	  														//Ano do vencimento para pagamento da comissao	   
Local dVencto 		 := CtoD("")                                   	//Armazena a data de emissao do SE5 (para o SE3)
Local nDecs                      		                       		//Decimais para localizados
Local nMoeda 		 := 1     										//Moeda
Local nTotTitulo 	 := 0											//Armazena o total do título pelo SF2
Local nPropBaixa 	 := 0											//Armazena a proporcao da baixa
Local cVendedor														//Armazena o vendedor       
Local lGravaVend 	 :=.T.											//Verifica se grava dados de comissao
Local nDiferenca 	 := 0											//Diferente entre o SF2 e SE1
Local nResult		 := 0											//Resultado da diferenca em %
Local z       		 := 0   
Local nX             := 0

cFilDe := cFilAte := SE5->( xFilial( "SE5" ) )

DbSelectArea("SE5")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no inicio da leitura do SE5              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsSeek(IIf( lSEExc, cFilDe, xFilial() ) + DtoS(mv_par01) , .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica as datas escolhidas no mv_par1 e mv_par2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !EOF() .AND. IIf( lSEExc, E5_FILIAL <= cFilAte, .T. ) .AND. E5_DATA <= mv_par02

	aVendedor := {}										

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se existe estorno para esta baixa                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TemBxCanc(	SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA+SE5->E5_TIPO  +;
					SE5->E5_CLIFOR + SE5->E5_LOJA + SE5->E5_SEQ)
		DbSelectArea( "SE5" )
		DbSkip()
		Loop
	EndIf
	
	DbSelectArea( "SE5" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra somente as baixas a Receber                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! (SE5->E5_TIPODOC $ "VL/BA/LJ") .OR. SE5->E5_RECPAG == "P"
		DbSkip()
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos verIficar o SE5, verIfica no SE1 se o titulo esta³
	//³baixado (integral ou parcial)                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotTitulo  := 0
	
	DbSelectArea("SE1")
	DbSetOrder(2)
	MsSeek(xFilial("SE1") + SE5->E5_CLIFOR + SE5->E5_LOJA + SE5->E5_PREFIXO + SE5->E5_NUMERO)
	While !Eof() .AND. xFilial("SE1") + SE5->E5_CLIFOR + SE5->E5_LOJA + SE5->E5_PREFIXO + SE5->E5_NUMERO == ;
	    SE1->E1_FILIAL + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM
	    
	    If SE5->E5_TIPO <> SE1->E1_TIPO
	       DbSkip()
	       Loop
	    EndIf
        
        nTotTitulo += SE1->E1_VALOR

        DbSkip()
	End
	nPropBaixa  := SE5->E5_VALOR / nTotTitulo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica no SF2, isso eh se tiver venda feita em CC ou CD,³
	//³pois existe a taxa da administradora                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("SF2")
	DbSetOrder(1)		
	If MsSeek(xFilial("SF2") + SE5->E5_NUMERO + SE5->E5_PREFIXO)
		If SF2->F2_VALBRUT <> nTotTitulo
			nDiferenca 	:= Abs(nTotTitulo - SF2->F2_VALBRUT)
		    nResult 	:= Round(1 - (nDiferenca / SF2->F2_VALBRUT),2)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos verIficar o SE1, busca os itens no SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SD2")
	DbSetOrder(3)		
	If MsSeek(xFilial("SD2") + SE5->E5_NUMERO + SE5->E5_PREFIXO)
    
		While !SD2->(Eof()) .AND. (alltrim(SD2->D2_DOC) == alltrim(SE5->E5_NUMERO) .AND.;
			alltrim(SD2->D2_SERIE) == alltrim(SE5->E5_PREFIXO))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Item devolvido nao entra no calculo de comissao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 		
			DbSelectArea("SL2")
			//DbSetOrder(6) 
			DbOrderNickName("KEXSL22")
			If MsSeek(xFilial("SD2")+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_ITEMPV)
				If ALLTRIM(SL2->L2_STATUS) == "D"
					DbSelectArea("SD2")
					SD2->(DbSkip())
					Loop
				EndIf		
			EndIf   
						
			DbSelectArea("SD2")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para todos os vendedores da venda³
			//³o percentual de comissao                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			lGravaVend  := .T.
			If !Empty(SD2->D2_VEND1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³VerIfica se ja existe comissao para o mesmo numero³
				//³de venda no SE3, se tiver, vai para o proximo item³
				//³do SD2                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				cVendedor  := SD2->D2_VEND1
				
				DbSelectArea("SE3")
				DbSetOrder(1)
				If MsSeek(xFilial("SE3") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ +;
				          cVendedor )
				          
				    If !Empty(SE3->E3_DATA)      
					   lGravaVend  := .F.
					EndIf   
				EndIf	
			    
			    If lGravaVend

				   nPosVend := Ascan(aVendedor, { |x| x[1] = cVendedor } )
				   If nPosVend == 0
					  Aadd(aVendedor, {cVendedor, 0, 0, 0, 0, "", "", 0 } )
				      nPosVend := Len(aVendedor)			
 				   EndIf
				   Reclock("SD2",.F.)								   
				   SD2->D2_COMIS1 := AvComis(@aVendedor,nPosVend,SD2->D2_COD,SD2->D2_CLIENTE,"Vendedor")				
  				   MsUnLock()
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³Caso exista direrenca no SF2 com o SE1 (valor),    ³
 				   //³entado na nBase grava o valor inteiro (sem desconto³
				   //³da administradora).                                ³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   If nResult <> 0
				      nBase   := (SD2->D2_TOTAL * nResult) * nPropBaixa
				   Else
					  nBase   := SD2->D2_TOTAL * nPropBaixa			   
				   EndIf
	
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³nValcom = Somatoria de todas as comissoes por produto³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   nValCom := (nBase * (SD2->D2_COMIS1/100))
				   
				   aVendedor[nPosVend][3] += nBase
				   aVendedor[nPosVend][5] += nValCom				   	  

  				EndIf
			EndIf             
			
		    lGravaVend  := .T.
		 	If !Empty(SD2->D2_VEND2)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³VerIfica se ja existe comissao para o mesmo numero³
				//³de venda no SE3, se tiver, vai para o proximo item³
				//³do SD2                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				cVendedor  := SD2->D2_VEND2
				DbSelectArea("SE3")
				DbSetOrder(1)
				If MsSeek(xFilial("SE3") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ +;
				          cVendedor )
				          
				    If !Empty(SE3->E3_DATA)      
					   lGravaVend  := .F.
					EndIf   
				EndIf	
		 	    
		 	    If lGravaVend

				   nPosVend := Ascan(aVendedor, { |x| x[1] = cVendedor } )
				   If nPosVend == 0
					  Aadd(aVendedor, {cVendedor, 0, 0, 0, 0, "", "", 0 } )
				      nPosVend := Len(aVendedor)			
 				   EndIf

				   Reclock("SD2",.F.)				
          		   SD2->D2_COMIS2 := AvComis(@aVendedor,nPosVend,SD2->D2_COD,SD2->D2_CLIENTE,"Captacao")									  
  				   MsUnLock()
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³VerIfica se ja existe comissao para o mesmo numero³
				   //³de venda no SE3, se tiver, vai para o proximo item³
				   //³do SD2                                            ³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				   If nResult <> 0
				      nBase   := (SD2->D2_TOTAL * nResult) * nPropBaixa
				   Else
					  nBase   := SD2->D2_TOTAL * nPropBaixa			   
				   EndIf
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³nValcom = Somatoria de todas as comissoes por produto³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   nValCom := (nBase * (SD2->D2_COMIS2/100))
				   
				   aVendedor[nPosVend][3] += nBase
				   aVendedor[nPosVend][5] += nValCom				   	  

				EndIf
			EndIf
		    nResult := 0
		    SD2->(DbSkip())	     			
        End            

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia processo para gravar no SE3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 TO Len( aVendedor )
	
		If aVendedor[nX,1] >= cCodVend1 .AND. aVendedor[nX,1] <= cCodVend2
			
			lPago  := .F.
			nValor := aVendedor[nX,3]
		
			If nValor > 0 
    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava resultado no arquivo de pgto. de comissoes.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				DbSelectArea("SA3")
				DbSetOrder(1)
				MsSeek(xFilial("SA3")+aVendedor[nX,1])  

				DbSelectArea("SE3")
				DbSetOrder(1)
				If MsSeek(xFilial("SE3") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ +;
				          aVendedor[nX,1] )
				   RecLock("SE3",.F.)          
				Else
				   RecLock("SE3",.T.)          				      
                EndIf			      
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valor da Base sem arredondamento para calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE3->E3_FILIAL  := xFilial("SE3")				
				SE3->E3_VEND    := aVendedor[nX,1]    							// C¢d. Vendedor				
				SE3->E3_BASE    := aVendedor[nX,3]                             // Base para caculo de comissao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valor a pagar sem arredondamento para calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE3->E3_COMIS   := aVendedor[nX,5]								// Comissao em valor    
				SE3->E3_NUM     := SE5->E5_NUMERO        						// No. T¡tulo
				SE3->E3_SERIE   := SE5->E5_PREFIXO                             // Serie do Titulo
				SE3->E3_PORC    := Round(SE3->E3_COMIS/SE3->E3_BASE,4)*100		// % da Comissao
				SE3->E3_CODCLI  := SE5->E5_CLIFOR    							// C¢d. Cliente
				SE3->E3_LOJA    := SE5->E5_LOJA       							// Loja
				SE3->E3_EMISSAO := SE5->E5_DTDIGIT    							// Data da emissao do t¡tulo
				SE3->E3_PREFIXO := SE5->E5_PREFIXO      						// Prefixo do T¡tulo					
				SE3->E3_PARCELA := SE5->E5_PARCELA      						// Parcela
				SE3->E3_BAIEMI  := "B"                 							// Flag (Pago na na Baixa)
				SE3->E3_SEQ		:= SE5->E5_SEQ                                 	// Sequencia
				SE3->E3_ORIGEM  := "KEXA490"                                 	// Origem da Baixa											
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Chile e Mexico³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc <> "BRA"		
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³Valor da Base sem arredondamento para calculo³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				   SE3->E3_BASE    := Round(aVendedor[nX,3],nDecs)    
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³Valor a pagar sem arredondamento para calculo³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   SE3->E3_COMIS   := Round(aVendedor[nX,5],nDecs)
				EndIf
	                    
				If Empty( SA3->A3_DIA )
				   dVencto := SE5->E5_DTDIGIT
				Else
				   dVencto := Ctod(	strzero(SA3->A3_DIA,2)+"/"+;
				                    strzero(month(SE5->E5_DTDIGIT),2)+"/"+;
							        strzero(year(SE5->E5_DTDIGIT),4),"ddmmyy")
				   nDia := SA3->A3_DIA
				   While empty( dVencto)
				      nDia -= 1
					  dVencto := CtoD( 	strzero(nDia,2)+"/"+;
							            strzero(month(SE5->E5_DTDIGIT),2)+"/"+;
										strzero( year(SE5->E5_DTDIGIT),4),"ddmmyy")
				   End
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄ¿
				//³Fora o mes³
				//ÀÄÄÄÄÄÄÄÄÄÄÙ
				If SA3->A3_DDD == "F" .OR. dVencto < SE5->E5_DTDIGIT		
				   nDia := SA3->A3_DIA
				   nMes := month(dVencto) + 1
				   nAno := year (dVencto)
				   If nMes == 13
				      nMes := 01
					  nAno := nAno + 1
				   EndIf
				   nDia	  := strzero(nDia,2)
				   nMes	  := strzero(nMes,2)
				   nAno	  := substr(lTrim(str(nAno)),3,2)
				   dVencto := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
				Else
				   nDia	  := strzero(day(dVencto),2)
				   nMes	  := strzero(month(dVencto),2)
				   nAno	  := substr(lTrim(str(Year(dVencto))),3,2)
				EndIf
						
				While Empty( dVencto)
				   nDia := If(Valtype(nDia)=="C",Val(nDia),nDia)
				   nDia -= 1
				   dVencto := CtoD(strzero(nDia,2)+"/"+nMes+"/"+nAno,"ddmmyy")
				   If !empty( dVencto )
				      If dVencto < SE5->E5_DTDIGIT
					     dVencto += 2
					  EndIf
				   EndIf
				End
						
				SE3->E3_VENCTO  := dVencto
				MsUnlock()
			EndIf
		EndIf
    Next nX
	DbSelectArea("SE5")
	dbSkip()
End

Return NIL

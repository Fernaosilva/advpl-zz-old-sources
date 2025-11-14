#INCLUDE "GAVR022.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

#DEFINE Confirma 1
#DEFINE Redigita 2
#DEFINE Abandona 3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVR022  ³ Autor ³ Jose Lucas            ³ Data ³ 21.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do relatorio pre-impresso de Faturas integrado   ³±±
±±³          ³ com Word <Arquivo.DOT> 						         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  SIGAGAV  - Gestão Advocatícia                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Cliente  ³  DEMAREST & ALMEIDA Advogados                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR022()
         
Local cDesc1		:= OemToAnsi(STR0007) 
Local cDesc2		:= OemToAnsi(STR0014) 
Local cDesc3		:= OemToAnsi(STR0009) 
Local cString		:= "FSP"
Local wnrel
Local aGVCab 		:= {}                                                                                      
Private titulo		:= OemToAnsi(STR0010) 
Private cabec1		:= ""
Private cabec2		:= ""
Private aReturn		:= { OemToAnsi(STR0011), 1,OemToAnsi(STR0012), 1, 2, 1, "",1 } // "Zebrado"###"Administra‡„o"
Private nomeprog	:= "GAVR022"
Private nLastKey	:= 0
Private cPerg		:= "GVR022    "
Private cTamanho 	:= "M"

 
AjustaSX1()

Pergunte("GVR022",.F.)

   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	
wnrel :="GAVR022"            //Nome Default do relatorio em Disco
wnrel :=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,cTamanho)
cPerg := "GVR022" //Atribui valor ao cPerg,qdo o certif. for impresso pela Rotina de Medicao.

If  !GVR022Acessos()
	MsgStop("Relatório não poderá ser impresso em disco.","Atenção")
	Return
EndIf
	                           
If nLastKey = 27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
   Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forca o nome do arquivo com o numero da Fatura...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If AllTrim(wnrel) != mv_par01
	wnrel := mv_par01
EndIf

mv_par07 := 2
	
RptStatus({|lEnd| GAVR022Imp(@lEnd,wnRel,cString)},Titulo)                                   

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVR022Imp ³ Autor ³ Jose Lucas  	      ³ Data ³ 21/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do relatorio pre-impresso de Faturas integrado     ³±±
±±³          ³ com Word <Arquivo.DOT> 								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  SIGAGAV  - Gestão Advocatícia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Cliente  ³  DEMAREST & ALMEIDA Advogados                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVR022Imp(lEnd,wnRel,cString)   

Local lMsgok		:= .F.
Local lDiferente 	:= .F.
Local lImpDados 	:= .T.    
Local lImprime		:= .F.        
Local lTabela 		:= .F.
Local dDtvcto 		:= CTOD("")		//Data de Vencimento
Local dDtEmissao	:= CTOD("")  	//Data de Emissao                       
Local dDataIni      := CTOD("")     //Data Inicial
Local dDataFim		:= CTOD("")     //Data Final       
Local nTotalc		:= 0
Local nTotalCc		:= 0
Local nEventCont	:= 0 
Local nValHonor		:= 0
Local nCondFinanc	:= 0
Local nValDesp		:= 0                         
Local nImpostos		:= 0
Local nValRet		:= 0 
Local nTxMoeda 		:= 0
Local nTotald		:= 0           
Local nContId		:= 0
Local nNumPag		:= 0
Local nMesini		:= 0                
Local nMesfim		:= 0            	    
Local nI 			:= 0
Local nTK 			:= 0     
Local nTotTip		:= 0    
Local nTottmkh		:= 0
Local nTottmkv 		:= 0     
Local nTotvalEv		:= 0
Local nContEven2	:= 0
Local nContEven		:= 0          				       
Local nNumEnvt		:= 0     
Local nContEnt 		:= 0   
Local nLines2		:= 0     
Local nLines		:= 0
Local nContAs3		:= 0
Local nContTMK		:= 0              
Local nJT			:= 0       
Local nJ			:= 0                              
Local nNumTMK		:= 0    						   
Local nIgualt		:= 0  						          							
Local nSubTotal 	:= 0  
Local nSubtotal2 	:= 0      
Local nSubTot1		:= 0
Local nSubTot2		:= 0
Local nSubTot3		:= 0
Local nCounttmk		:= 0
Local nTotal		:= 0        
Local nIrrf			:= 0      
Local nArea			:= 0      
Local nTotHonor		:= 0
Local nTotDesp		:= 0              
Local nTotEvent		:= 0  
Local nContAsto		:= 0        
Local nNumAssnt		:= 0             
Local nNumAssnt2	:= 0     
Local nContAsto2	:= 0  
Local nIgual		:= 0     
Local nTotHorasA	:= 0    
Local nTotvalA		:= 0          
Local nTotHorA2 	:= 0    
Local nTotvalA2		:= 0              
Local nCodAssunt	:= 0             
Local nSumCount		:= 0          
Local nCount 		:= 1
Local nCount2  		:= 1      
Local nContArea		:= 1              
Local nContArea2	:= 1    
Local aVretif		:= {}
Local aArrayEven	:= {}
Local aPicture 		:= {}            
Local aCondFin		:= {}
Local aArrayAs2		:= {}
Local aArrayArea 	:= {}
Local aArray1 		:= {}
Local aArray2 		:= {}
Local aArray3 		:= {}
Local aArray4 		:= {}
Local aArray5 		:= {}
Local aArray6 		:= {}
Local aArray7 		:= {}
Local aArray8 		:= {}  
Local aArray9 		:= {}
Local aArray10		:= {}
Local aArray11		:= {}       
Local aAreaDif		:= {}         
Local aAssntDif		:= {}      
Local aCodTMK 		:= {}   
Local aEvenDif		:= {}		     
Local aArrayEvn2	:= {}           
Local aArrayAst 	:= {}
Local aTmks 		:= {} 
Local aCFGMSG		:= {}
Local aCFGSUM 		:= {}    
Local aContAbert 	:= {}
Local aFatLiq		:= {}      
Local cTxMoeda		:= ""
Local cTipoTempl	:= ""        
Local cDtEmissao	:= ""
Local cData3		:= ""   
Local cdata2		:= ""
Local cdata			:= ""      
Local cIdiomaAnt	:= ""
Local cIdioma		:= ""          
Local cMesini		:= ""  
Local cMesfim		:= "" 
Local cAreaPratAnt	:= ""                   
Local cMensagem		:= ""
Local cAssuntAnt	:= ""    
Local cDescArea		:= ""        
Local cCodEvent 	:= ""         
Local cAssunt		:= ""     
Local cArea			:= ""            
Local cAreaPrat		:= ""
Local cNumFat		:= ""     
Local cNomClie 		:= ""    
Local cContato 		:= ""
Local cEndereco		:= ""
Local cNumEnd		:= ""
Local cCompEnd 		:= ""
Local cBairro 		:= ""
Local cEndCob 		:= ""
Local cCompCob		:= ""
Local cBairroC 		:= ""
Local cCidade 		:= ""
Local cEstado 		:= ""
Local cCEP 			:= ""
Local cPais 		:= ""
Local cCidadeC 		:= ""
Local cEstadoC 		:= ""
Local cCEPC 		:= ""
Local cPaisC		:= ""
Local cCGC 			:= ""    
Local cNomeEnt   	:= ""    
Local cNumFatAnt	:= ""   
Local cCFGPRE   	:= ""
Local lUseFireWall	:= ( GetNewPar("MV_GAVFIRE","1") == "1" )   
Local aAreaAux		:= {}
Local cQryRev		:= ""
Local aRevAss		:= {}
Local cTmkRevAnt	:= ""
Local nLenRevAss	:= 0
Local nLoopRev		:= 0 
Local nHdlLog	   
Local aCapaInfo   	:= {} 
Local aBillingInfo	:= {} 
Local aDescontos  	:= { 0.00, 0.00 }
Local aVlrTotApo 	:= {} // Totais de apontamentos para a capa
Local dDtVigIni		:= CTOD(" ")
Local dDtVigFim		:= CTOD(" ")  

Private nRetAplic   := 0.00
Private nDescSuple	:= 0.00
Private nDescContr	:= 0.00 
Private nDescEspec  := 0.00
Private nDescCFina  := 0.00
Private cString68	:= ""
Private cString70 	:= ""
Private cString71 	:= ""
Private cString72 	:= ""
Private cString73 	:= ""  
Private lQuebraRev	:= mv_par06 == 1
Private cAssuntoPF	:= ""
Private cTmkRev		:= ""
Private nVezes		:= 0                 
Private cSequencia	:= ""
Private cCodCli 	:= ""
Private cLojaCli 	:= ""
Private oWord       
Private aGavPath	:= GAVPATH()			//QDOPATH()
Private cQPathD 	:= aGavPath[2]			//Define onde esta o .dot original
Private cQPathTrm	:= aGavPath[3] 			//Define onde sera gravado a copia do .dot
Private cTxtWord  	:= ""					//Nome do .Dot
Private cQPathRelt	:= SuperGetMV("MV_RELT")
Private dDataFat	:= CTOD("")
Private cCodRetPar	:= GetNewPar("MV_GAVPGA")           
Private cCodRet015 	:= "015"
Private cPathDOT 	:= GetNewPar("MV_GAVMODE")
                                                                                                                                                             
Private cMoeda 		:= "" // Alexandre - atualizacao template exterior
Private nTaxaCont 	:= 0 // Alexandre - atualizacao template exterior

// Para imprimir também no outro idioma  (Inglês e português)
If mv_par04 == 1
	nVezes:=2          
Else
	nVezes:=1       	
EndIf	     
                       
		oWord:=OLE_CreateLink( "TMsOleWord97" )
		
			If aReturn[5] == 1	                          
				//Mostra a Execucao
				OLE_SetProperty( oWord, oleWdVisible,  .F. )
			Else	
				//Executa invisivel  
				OLE_SetProperty( oWord, oleWdVisible, .F. )
			EndIf	                                                                           
			OLE_SetProperty( oWord, oleWdPrintBack, .F. )


For nContId :=1 to nVezes                       
      
  	FSP->(DbSetOrder(1))                                                                                     
	FSP->(DbSeek( xFilial("FSP") + mv_par01 , .T. ))
	                                                                          
	While ! FSP->(Eof()) .and. FSP->FSP_FILIAL+FSP->FSP_NUMPFA <= xFilial("FSP")+mv_par02     
		 
		dDataFat:=FSP->FSP_DATA    			//	Data de Pré-Fatura	
	 	FTP->(DbSetOrder(1))
		FTP->(DbSeek(xFilial("FTP")+ FSP->FSP_IDPFAT))		 		
		cCondFinanc	:= alltrim(FTP->FTP_CNDFIN) 	
		cContrato	:= FTP->FTP_CONTRA 	   
		nRecnoFSC	:= GavContrato( cContrato , FSP->FSP_DATA)
		
		FSC->(DbGoTo(nRecnoFSC))  
		cContrato	:= FSC->FSC_CODIGO				
		cCFGPRE 	:= FSC->FSC_CFGPRE		//  Código do modelo      (cCFGPRE	 := GAVR022PegaCFG(FSP->FSP_IDPFAT))  
		cIdiomaAnt	:= cIdioma      		//  Idioma anterior para não carregar os strings novamente com o mesmo idioma em caso de impressão de um intervalo de pré-faturas                                                                                                        	
  	 	cIdioma		:= FSC->FSC_IDIOMA  	//	Idioma do Contrato   - 	cIdioma:= GAVR022IDM(FSP->FSP_IDPFAT)  
 		cMoeda		:= FSC->FSC_MOEDA   	//  Moeda Utilizada  -cMoeda:= GVR022Moed(FSP->FSP_IDPFAT)
     	nTxcontr	:= FSC->FSC_TXCONT		//  Taxa contratual 
     	nTaxaCont 	:= FSC->FSC_TXCONT		//  Taxa contratual 
				
		If !GVR022VCon(FSP->FSP_NUMPFA,FSP->FSP_IDPFAT)
			FSP->(DbSkip())
			Loop
		EndIf
        	
		// Idioma sempre INGLÊS caso seja modelo Exterior
		FTS->(DbSetOrder(1))
		If FTS->(DbSeek(xFilial("FTS")+cCFGPRE)) .And. FTS->FTS_TIPO == "2"

			cIdioma:="ING"

		EndIf	 
		
		// Inverte os idiomas quando for escolhido imprimir também no outro idioma   
		If nContId == 2
			cIdioma := If(cIdioma=='POR','ING','POR')
		EndIf					
	                            
	    //Se o idioma for o mesmo da pré-fatura anterior não há necessidade de carregar novamente
//	    If cIdioma!= cIdiomaAnt
		           
			// Carrega todas as Strings usadas nas macros com o idioma respectivo
			If cIdioma == "POR"             
				cSequencia:="001"                              
			    cString13:= "NOTA DE HONORÁRIOS"            
			    cString14:= "NOTA DE DESPESAS"    
			    cString15:= "TOTAL HONORÁRIOS:"
			    cString16:= "(-) DESCONTO:"        
			    cString17:= "SUB TOTAL:"   
			    cString18:= "(-) IRRF (1,5%):" 
			    cString19:= "(-) PIS/COFINS/CSLL (4,65%):"
			    cString20:= "(+)  TOTAL DESPESAS:"   
			    cString21:= "TOTAL:"     
			    cString22:= "TOTAL DESPESAS:"      	   
			    cString23:= "INFORMAÇÕES REF. FATURAMENTO" 
			    cString24:= "CONDIÇÕES FINANCEIRAS"        
			    cString25:= "OBSERVAÇÕES" 	 
			    cString26:= "FATURAS LIQUIDADAS NOS ÚLTIMOS 90 DIAS" 
			    cString27:= "CONTAS A RECEBER EM ABERTO" 
			    cString28:= "FATURAS A VENCER " 	     
			    cString29:= "Não Existem Faturas Liquidadas nos últimos 90 dias para este Cliente" 
			    cString30:= "Não Existem Contas a Receber em Aberto para este Cliente" 
			    cString31:= "Não Existem Faturas a Vencer para este Cliente" 
			    cString32:= "RESUMO POR TIMEKEEPER"  
			    cString33:= "Classificação para Faturamento" 	 
			    cString34:= "Timekeeper" 
			    cString35:= "Horas" 
			    cString36:= "Valor"   
			    cString37:= "SUMÁRIO"                    
			    cString38:= "Área"
			    cString39:= "Assunto"
			    cString40:= "Honorários"            
			    cString41:= "Despesas"
			    cString42:= "SUMÁRIO"
			    cString43:= "Adv." 
			    cString44:= "Descrição"     
			    cString45:= "Horas"
			    cString46:= "Taxa"
			    cString47:= "Valor"
			    cString48:= "RELATÓRIO DE HORAS TRABALHADAS"     
			    cString49:= "Data"
			    cString50:= "Adv." 
			    cString51:= "Horas"
			    cString52:= "Valor"
			    cString53:= "SUMÁRIO DAS DESPESAS"                  
			    cString54:= "Descrição"
			    cString55:= "Valor"
			    cString56:= "RELATÓRIO DAS DESPESAS"            
			    cString57:= "Data"
			    cString58:= "Descrição"
			    cString59:= "Valor"
			    cString60:= "SUMÁRIO DOS EVENTOS "
			    cString61:= "Descrição"
			    cString62:= "Valor"
			    cString63:= "DETALHAMENTO DOS EVENTOS"
			    cString64:= "Data"    
			    cString65:= "Descrição"
			    cString66:= "Valor"
			    cString67:= "SUB TOTAL"
			    cString68:= "TOTAL"             
			    cString70:= "PRÉ-FATURA:"     
			    cString71:= "DATA:"	             
			    cString72:= "CLIENTE:"                                     
			    cString73:= "ASSUNTO:"      
			    cString74:= "EMISSÃO:"          
			    cString75:= "PRÉ-FATURA No.:"   
			    cString76:= "PRÉ - FATURA"                            
			    cMemo01	 := "Dispensada a emissão de Nota Fiscal nos termos do § 5º do artigo 19 do decreto nº 44.540, de 29/03/2004 da Prefeitura do município de São Paulo."+ CHR(13)+ "Conforme art. 67 da lei 9.430 de 27/12/1996, está dispensada a retenção de IR quando o valor for inferior a R$ 10,00."+CHR(13)+ "Conforme Instrução Normativa SRF 381 de 02/02/2004, está dispensada a retenção do PIS,COFINS e CSLL, quando o valor for inferior a R$ 5.000,01."+CHR(13)+ "Após vencimento, os valores serão acrescidos de 3% ao mês (pro-rata-dia). Nos pagamentos em atraso por meio de depósitos bancários, os acréscimos serão cobrados na fatura seguinte." 
			    cMemo02	 := "Para outras informações sobre pagamento, favor entrar em contato com depto de cobrança, através do telefone +55(11) 2245-1691 ou e-mail  "              
			    cString77:= "cobranca@demarest.com.br."
			    cMemo03	 := "Para outras informações sobre faturamento, favor entrar em contato com depto de faturamento, através do telefone +55(11) 2245-1705 ou e-mail "       
			    cString78:= "faturamento@demarest.com.br."
			    cString79:= "Endereço de faturamento"
			    cString80:= "Endereço de cobrança"       
		  	    cString81:= "Fatura"      	                                
		  	    cString82:= "Parcela"                     
			    cString83:= "Emissão"    
			    cString84:= "Vencimento"
			    cString85:= "Valor "      
			    cString86:= "Fatura"      
			    cString87:= "Emissão"    
			    cString88:= "Vencimento"     
			    cString89:= "Vencido "    
			    cString90:= "Valor" 	        	       	      	       	   
			    cString91:= "Fatura "     
			    cString92:= "Emissão"    
			    cString93:= "Vencimento"         
			    cString94:= "Valor"           
			    cString95:= "Sem Valor Financeiro"     
			    cString96:= " até "     
			    cString97:= "Ref.: Diversos Assuntos"   
			    cString98:= "Timekeeper Revisor: " 
			    cString100	:= "Fatura"
				cString101	:= "Parcela"
				cString102	:= "Emissão"   
				cString103	:= "Vencimento" 
				cString104	:= "Valor"
				cString105	:= "Saldo"                          
	  	        cMemo04	  	:= "Para outras informações sobre pagamento, favor entrar em contato com depto de cobrança, através do telefone +55(11) 2245-1691 ou e-mail  "              
			    cString106	:="cobranca@demarest.com.br."			    	   
			    cString107	:="Para detalhes favor ler anexo"       
			    cString108	:="Taxa de Conversão (R$ "
			    cString109	:= "PREZADO SENHOR,"                                  
			    cString110	:= "OS PAGAMENTOS PODEM SER CREDITADOS"  
				cString111 := "NA CONTA BANCÁRIA ABAIXO:"  
				cString112 := "BANCO ITAÚ S.A "  
				cString113 := "AGÊNCIA 2926"  
				cString114 := "CONTA Nº.: 08690-7"  
				cString115 := "ALMEIDA ROTENBERG BOSCOLI ADVOCACIA"  
				cString116 := "CNPJ: 61074555/0001-72"
				cString117 := "(CADASTRO NACIONAL DE PESSOA JURÍDICA)"  
				cString118 := "ENDEREÇO DO BANCO: AV. PEDROSO DE MORAES, 1549"  
				cString119 := "SÃO PAULO - SP - BRASIL"    
				cString120 := "CÓDIGO SWIFT: ITAUBR-SP"    
				cString121 := "INFORMAÇÕES FINANCEIRAS" 
				cString122 := "CONDIÇÃO FINANCEIRA CONTRATADA:"
				cString123 := "VALOR TRABALHADO:"
				cString124 := "RETIFICAÇÕES APLICADAS:"
				cString125 := "EVENTOS CONTRATUAIS"
				cString126 := "DESCONTO CONTRATUAL"
				cString127 := "DESCONTO SUPLEMENTAR"
				cString128 := "DESPESAS:"   
				cString129 := "DESCONTO PROGRESSIVO"
				cString130 := "ACRÉSCIMO PROGRESSIVO"    
				cString131 := "Eventos"     
				cString132 := "Resumo das Retificações"	  
		   		cString133 := "Código"	
			   	cString134 := "Descrição"	
			   	cString135 := "Quantidade"	  
			   	cString136 := "Valor (R$)" 
			   	cString137 := "ASSUNTOS"	  
			   	cString138 := "Assunto"	 
			   	cString139 := "Descrição"
		  		cString140 := "DESCONTO CONTRATUAL:"
		  		cString141 := "DESCONTO SUPLEMENTAR"
		      	cString142 := "TOTAL DESPESAS:"   
			Else              
				cSequencia:= "002" 	                                
			    cString13:= "INVOICE FOR FEES"           
			    cString14:= "INVOICE FOR EXPENSES"                 
			    cString15:= "TOTAL FEES:" 
			    cString16:= "(-)DISCOUNT:"        
			    cString17:= "SUBTOTAL:"    
			    cString18:= "(-) IRRF (1.5%):" 
			    cString19:= "(-) PIS/COFINS/CSLL (4.65%):" 
			    cString20:= "(+)  TOTAL EXPENSES:" 
			    cString21:= "TOTAL:"      
			    cString22:= "TOTAL EXPENSES:"      	   
			    cString23:= "BILLING INFORMATION "  
			    cString24:= "FINANCIAL CONDITIONS"         
			    cString25:= "REMARKS"	           
			    cString26:= "INVOICES SETTLED IN THE PAST 90 DAYS" 
			    cString27:= "OUTSTANDING ACCOUNTS RECEIVABLE"
			    cString28:= "INVOICES COMING DUE"  	     
			    cString29:= "There Are no Invoices Settled in the past 90 days fot This Client" 
			    cString30:= "There Are No Outstanding Accounts Receivable For This Client" 
			    cString31:= "There Are No Invoices Coming Due for this Client"  
			    cString32:= "SUMMARY ACCORDING TO TIMEKEEPER"  
			    cString33:= "Classification for billing purposes" 	 
			    cString34:= "Timekeeper" 
			    cString35:= "Hours" 
			    cString36:= "Amounts"    
			    cString37:= "SUMMARY"                   
			    cString38:= "Area" 
			    cString39:= "Subject"
			    cString40:= "Fees"            
			    cString41:= "Expenses" 
			    cString42:= "SUMMARY"                                 
			    cString43:= "Tk." 
			    cString44:= "Description"     
			    cString45:= "Hours"
			    cString46:= "Rates" 
			    cString47:= "Amounts" 
			    cString48:= "REPORT ON WORKED HOURS"    
			    cString49:= "Date" 	 
			    cString50:= "Tk."  
			    cString51:= "Hours" 
			    cString52:= "Amounts" 
			    cString53:= "EXPENSES SUMMARY"                  
			    cString54:= "Description" 
			    cString55:= "Amounts" 
			    cString56:= "EXPENSES REPORT"            
			    cString57:= "Date"
			    cString58:= "Description" 
			    cString59:= "Amounts" 
			    cString60:= "EVENTS SUMMARY"    
			    cString61:= "Description" 
			    cString62:= "Amounts" 
			    cString63:= "EVENTS DETAILS "
			    cString64:= "Date"	   
			    cString65:= "Description" 
			    cString66:= "Amounts"
			    cString67:= "SUBTOTAL"
			    cString68:= "TOTAL"             
			    cString70:= "PRÉ - INVOICE:"    
			    cString71:= "DATE:"            
			    cString72:= "CLIENT:"                                   
			    cString73:= "SUBJECT:"       
			    cString74:= "ISSUANCE:"          
			    cString75:= "PRE-INVOICE No.:"   
			    cString76:= "PRE - INVOICE"                                
			    cMemo01	:= "Bill (Nota Fiscal) exempted under paragraph 5 of article 19 of Decree issued by the Municipality of São Paulo no. 44540 of 3/29/2004."+ CHR(13)+ "According to article 67 of Law 9.430 of 12/27/1996, withholding income tax is dispensed with where the amount is lower than R$10.00.."+CHR(13)+ "According to Normative Ruling SRF 381 of 2/2/2004, PIS, COFINS and CSLL taxes are dispensed with where the amount is lower than R$ 5,000.01."+CHR(13)+ "After maturity, the amounts in this invoice will be increased by 3% monthly (pro-rata day). In case of payments in arrears made through bank deposits, the increases will be charged in the following invoice." 
			    cMemo02	:= "For further payment information, please contact Gláucia Vicente Andrade on phone number  +55 (11) 2245-1691 or by e-mail to  "              
			    cString77:= "cobranca@demarest.com.br."
			    cMemo03	:= "For further billing information, please contact Ademir Oliveira on phone number  +55 (11) 2245-1705 or by e-mail to "       
			    cString78:= "faturamento@demarest.com.br."        
			    cString79:= "Billing address"
			    cString80:= "Collection address"  
		  	    cString81:= "Invoice"      
			    cString82:= "Installment"   	  	    	                                
		  	    cString83:= "Issuance"     
			    cString84:= "Maturity"     
			    cString85:= "Amounts"       
			    cString86:= "Invoice"       
			    cString87:= "Issuance"    
			    cString88:= "Maturity"    
			    cString89:= "Overdue"    
			    cString90:= "Amounts" 	        	       	      	       	   
			    cString91:= "Invoice"     
			    cString92:= "Issuance"    
			    cString93:= "Maturity"         
			    cString94:= "Amounts"           
			    cString95:= "No Financial Value"      
			    cString96:= " to "    
			    cString97:= "Ref.: Different Matters"   
			    cString98:= "Timekeeper  Reviewer: "   
			    cString100 :="Invoice"  
			    cString101 :="Installment"				
				cString102 :="Issuance"   
				cString103 :="Maturity" 			
				cString104 :="Amounts"
				cString105 :="Balance"    			
			    cMemo04	   := "For further payment information, please contact Gláucia Vicente Andrade on phone number  +55 (11) 2245-1691 or by e-mail to  "              
			    cString106 := "cobranca@demarest.com.br."			    	   
			    cString107 := "For details, please see attachment"  
			    cString108 := "Conversion Rate (R$ "  
			    cString109 := "DEAR SIR,"                                  
			    cString110 := "PAYMENTS CAN BE CREDITED TO OUR BANK"  
				cString111 := "ACCOUNT BELOW:"  
				cString112 := "BANCO ITAÚ S.A "  
				cString113 := "BRANCH 2926"  
				cString114 := "ACCOUNT NUMBER: 08690-7"  
				cString115 := "ALMEIDA ROTENBERG BOSCOLI ADVOCACIA"  
			    cString116 := "CNPJ: 61074555/0001-72"
				cString117 := "(GENERAL TAXPAYER´S REGISTER)"  
				cString118 := "BANK ADDRESS: AV. PEDROSO DE MORAES, 1549"  
				cString119 := "SÃO PAULO - SP - BRAZIL"    
				cString120 := "SWIFT CODE: ITAUBR-SP"   
				cString121 := "FINANCIAL INFORMATION"       
				cString122 := "AGREED FINANCIAL CONDITION:"
				cString123 := "WORKED VALUE:"
				cString124 := "APPLIED RECTIFICATIONS:"
				cString125 := "CONTRACTUAL EVENTS:"
				cString126 := "CONTRACTUAL DEDUCTION:"
				cString127 := "SUPPLEMENTARY:"
				cString128 := "DEDUCTION:"   
				cString129 := "PROGRESSIVE DEDUCTION:"
				cString130 := "PROGRESSIVE ACCRUAL:"  
				cString131 := "Events"	 	
		  		cString132 := "Summary of Rectification"	  
			   	cString133 := "Code"	
			   	cString134 := "Description"	
			   	cString135 := "Quantity"	  
			   	cString136 := "Amounts (R$)" 
			   	cString137 := "SUBJECTS"	  
			   	cString138 := "Subject"	 
			   	cString139 := "Description"
		  		cString140 := "CONTRACTUAL DEDUCTION:"
		  		cString141 := "SUPPLEMENTARY DEDUCTION:"
		      	cString142 := "TOTAL EXPENSES:" 
		  			
			   aCondFin	:={}
			   AADD(aCondFin,{"ACTUAL ENTRIES","MAXIMUM HOURS OR AMOUNTS","LIMIT OF HOURS OR AMOUNTS","NOT BILLED","CLOSED FOR A PRESET AMOUNT ",;
								"FIXED AMOUNTS PER PERIOD","FIXED SCALE OF HOURS/AMOUNTS","SLIDING SCALE OF HOURS/AMOUNTS","FIXED SCALE OF MATTERS",;
								"SLIDING SCALE OF MATTERS","SUCCESS UPON CASE END","BY ACT PERFORMED"})
			EndIf	                                           	
	   //	EndIf
		
	    // Posiciona no Cliente 
		SA1->( DbSetOrder(1))
		SA1->( DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))
	    
	    //Opcao para o usuario digitar mensagem de observacao
		If mv_par05 == 1	 
			// Função Cria tela para Editar Mensagem
			GAVR022MSG (FSP->FSP_NUMPFA ,SA1->A1_COD, SA1->A1_NOME,cIdioma)    
	 	End-If   	     
	
		cTxtWord := ""                                                                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre arquivo de configuracoes...			  						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTS->(DbSetOrder(1))

		If FTS->(DbSeek(xFilial("FTS")+cCFGPRE))
			cTxtWord := AllTrim(FTS->FTS_MODELO)
			cTxtWord += ".DOT"
			lImprime := .T.		 
			cTipoTempl:=FTS->FTS_TIPO
		EndIf 

		If !lImprime
			MsgStop("Verifique a configuração de Pré-Fatura no cadastro de Contratos!","Atenção")
			Return
		EndIf
					
		// Query para quebra de timekeepers revisores

		If lQuebraRev
		
			cQryRev := "SELECT FTP_ASSUNT, FSB_TMKREV, FSA_SIGLA "
			cQryRev += "FROM " + RetSqlName("FTP") + " FTP, " 
			cQryRev += RetSqlName("FSB") + " FSB, "
			cQryRev += RetSqlName("FSA") + " FSA "
			cQryRev += "WHERE  FTP_FILIAL = '" + xFilial("FTP") + "' "
			cQryRev += "  AND  FTP_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
			cQryRev += "  AND  FTP_ASSUNT != ' ' "
			cQryRev += "  AND  FTP.D_E_L_E_T_ = ' ' "
			cQryRev += "  AND  FSB_FILIAL = '" + xFilial("FSB") + "' "
			cQryRev += "  AND  FSB_CODIGO = FTP_ASSUNT "
			cQryRev += "  AND  FSB_CONTRA = FTP_CONTRA "
			cQryRev += "  AND  FSB.D_E_L_E_T_ = ' ' "
			cQryRev += "  AND  FSA.FSA_FILIAL = '" + xFilial("FSA") + "' "
			cQryRev += "  AND  FSA.FSA_CODIGO = FSB.FSB_TMKREV "
			cQryRev += "  AND  FSA.FSA_SEQ = ' ' "
			cQryRev += "  AND  FSA.D_E_L_E_T_ = ' ' "
			cQryRev += "ORDER BY FSB_TMKREV, FTP_ASSUNT "
			
			aAreaAux := GetArea()
			
			If Select("ASSREV") > 0
			
				ASSREV->(DbCloseArea())
				
			EndIf

			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQryRev), 'ASSREV', .F., .T.)
			
			ASSREV->(DbGoTop())
			
			If ! ASSREV->(Eof())
						
				cTmkRevAnt := ""
				aRevAss:={}
				While !ASSREV->(Eof())
			
					If ASSREV->FSB_TMKREV != cTmkRevAnt
				
						cTmkRevAnt := ASSREV->FSB_TMKREV
						aAdd(aRevAss,{cTmkRevAnt,{ASSREV->FTP_ASSUNT},ASSREV->FSA_SIGLA})					
					Else
				
						aAdd(aRevAss[Len(aRevAss)][2],ASSREV->FTP_ASSUNT)
					
					EndIf

					ASSREV->(DbSkip())
				
				EndDo
			Else
			
				aRevAss:={}
				aAdd(aRevAss,{"TODOS",{"TODOS"},"TODOS"})    
			  	cNomTmkrev:= "" 
			
			EndIf
			ASSREV->(DbCloseArea())
			
			RestArea(aAreaAux)
			
		Else
		
			aRevAss:={}
			aAdd(aRevAss,{"TODOS",{"TODOS"},"TODOS"})    
		  	cNomTmkrev:= "" 

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Copia arquivo .DOT do \SYSTEM\Modelos\ para Tmp.			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		CpyS2T(cQPathD+cTxtWord,cQPathTrm,.T.)

		nLenRevAss := Len(aRevAss)
		
		For nLoopRev:= 1 to nLenRevAss
		
			cTmkRev		:= aRevAss[nLoopRev][1]
			cAssuntoPF	:= GVR022AsRv(aRevAss[nLoopRev][2])   
			                                                                                                                              
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz link com MS Word.	                        		  	    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			oWord:=OLE_CreateLink( "TMsOleWord97" )
		
			// Nome do arquivo terá o odioma caso optado por imprimir também no outro idioma
			If nVezes == 2
		    	If cIdioma = "POR"
		    		WnRel := "PF"+AllTrim(FSP->FSP_NUMPFA)+If(lQuebraRev,"_"+AllTrim(aRevAss[nLoopRev][3]),"")+"_POR"+".DOC"
				Else
		    		WnRel := "PF"+AllTrim(FSP->FSP_NUMPFA)+If(lQuebraRev,"_"+AllTrim(aRevAss[nLoopRev][3]),"")+"_ING"+".DOC"
				EndIf 
			Else
				WnRel := "PF"+AllTrim(FSP->FSP_NUMPFA)+If(lQuebraRev,"_"+AllTrim(aRevAss[nLoopRev][3]),"")+".DOC"		
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Copia arquivo .DOT do \SYSTEM\Modelos\ para Tmp.			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
//			CpyS2T(cQPathD+cTxtWord,cQPathTrm,.T.)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abre o arquivo ja no diretorio de trabalho.        		        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			OLE_NewFile( oWord,cQPathTrm+cTxtWord )
//			OLE_NewFile( oWord,cPathDOT+cTxtWord )
/*					
			If aReturn[5] == 1	                          
				//Mostra a Execucao
				OLE_SetProperty( oWord, oleWdVisible,  .F. )
			Else	
				//Executa invisivel  
				OLE_SetProperty( oWord, oleWdVisible, .F. )
			EndIf	                                                                           
			OLE_SetProperty( oWord, oleWdPrintBack, .F. )*/
			lImpDados	:= .T.
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Datas de emissão e vencimento e numero da fatura...		 	    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			cNumPFA		:= FSP->FSP_NUMPFA            
			aIntervalo	:= GAVR022Intervalo(FSP->FSP_IDPFAT)
			If Len(aIntervalo) > 0
				dDtVigIni := aIntervalo[1]
				dDtVigFim := aIntervalo[2]
			EndIf	
		    dDtEmissao	:= FSP->FSP_DATA        
		
		    //Altera o formato da data para o padrao americano quando o idoma utilizado for o Inglês
		    cDtEmissao:= GAVR022Dat(dDtEmissao, cIdioma)  
			Ole_SetDocumentVar(oWord,"adv_ftr_data",cDtEmissao)							  		//Data de Emissão da Fatura	
			Ole_SetDocumentVar(oWord,"adv_ftr_numfat",Transform(cNumPFA,"999999"))	 		//Numero da Pre-Fatura	    
	   				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Montando configuracoes das mensagens... 		                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			FTV->(DbSetOrder(1))
			FTV->(DbSeek(xFilial("FTV")+cCFGPRE))
			If FTV->(Found())   		
				While !(FTV->(Eof())) .AND. FTV->FTV_FILIAL == xFilial("FTV");
					  .AND. FTV->FTV_CODIGO == cCFGPRE
					 AADD(aCFGMSG,{FTV->FTV_SEQ,FTV->FTV_HONOR,FTV->FTV_DESP,FTV->FTV_EVENT,FTV->FTV_CNDFIN,FTV->FTV_IDIOMA,FTV->FTV_CODMSG})
					 FTV->(DbSkip())
				End
			EndIf
			Ole_SetDocumentVar(oWord,"adv_nome_tit", "") //Apresenta Título Vazio. Serve apenas para o caso de Não conformidades relativa ao array aCFGMSG, o que não permite enviar o texto do título e gera erro

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprimir a Mensagem              	      	   					³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		    lMsgok:= .F.
			For nCount := 1 To Len(aCFGMSG)		   
				
				cMsgFatura := AllTrim(MSMM( aCFGMSG[nCount][7],,,,,,,,,"FTZ"))             
			     
				// Imprime título  entre os dois tipos:   NOTA DE DESPESAS - NOTA DE HONORÁRIOS
				If	FSP->FSP_VLDESP  > 0 
					If FSP->FSP_VLRHON > 0  .or. FSP->FSP_VLRCFI > 0  .or. FSP->FSP_VLEVCO > 0 
				       	Ole_SetDocumentVar(oWord,"adv_nome_tit", cString13 )                    
					Else
				       	Ole_SetDocumentVar(oWord,"adv_nome_tit", cString14)          
					EndIf      	
				Else
			    	Ole_SetDocumentVar(oWord,"adv_nome_tit", cString13)  	               	 	
				EndIf                      
			
				//  Imprime texto descritivo de acordo com as mensagens pré-cadastradas para todas as combinações de: Honorários - Despesas - Eventos -  Condição Financeira
						
				If aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="2".AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				       If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI == 0  .and. FSP->FSP_VLEVCO == 0 )   
		     			Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )      
	                    lMsgok:=.T.
		     		  EndIf	                                
		     				
				ElseIf  aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
			  	    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI == 0 .and. FSP->FSP_VLEVCO > 0 ) 
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )  
		    		 	lMsgok:=.T.        
			    	EndIf	       	
			    	
			    ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO == 0 )  
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )  
		    		 	lMsgok:=.T.      
			    	EndIf	             
			    	
			    ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO > 0)  
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )    
		    		 	lMsgok:=.T.    
			    	EndIf	     	                             
			    	   	   	
			     ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO == 0)
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )   
		    		 	lMsgok:=.T.    
			    	EndIf	                                                                                                                 
				                                     
		  		 ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO > 0)    
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura ) 
		    		 	lMsgok:=.T.        
			    	EndIf	                                          
				
				   ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO == 0)    
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )  
		    		 	lMsgok:=.T.      
			    	EndIf	                                          
			 
			       ElseIf aCFGMSG[nCount][2]=="2" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON == 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO > 0)     
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )     
		    		 	lMsgok:=.T.    
			    	EndIf	                     
			    	
			    	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO == 0)   
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura ) 
		    		 	lMsgok:=.T.       
			    	EndIf	                                                                                           
		     		     		   
		     	   ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO > 0)                  
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura ) 
		    		 	lMsgok:=.T.        
			    	EndIf	            
			    	
			    	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO == 0)   
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )   
		    		 	lMsgok:=.T.    
			    	EndIf	            
			    	
			    	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="2" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) == 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO > 0)    
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )  
		    		 	lMsgok:=.T.        
			    	EndIf	  
			    	
			       	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO == 0)
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura ) 
						lMsgok:=.T.       
			    	EndIf	  
			       
			       	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="2" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI == 0 .AND. FSP->FSP_VLEVCO > 0)     
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )      
		    		 	lMsgok:=.T.   
			    	EndIf	         
			    	
			       	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="2" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO == 0)   
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )            
		    		 	lMsgok:=.T.
			    	EndIf	    
			    	
			       	ElseIf aCFGMSG[nCount][2]=="1" .AND. aCFGMSG[nCount][3]=="1" .AND. aCFGMSG[nCount][4]=="1" .AND. aCFGMSG[nCount][5]=="1" .AND. aCFGMSG[nCount][6] == cIdioma
				    If(FSP->FSP_VLRHON > 0 .and. (FSP->FSP_VLDESP+FSP->FSP_VLEVDE) > 0 .and. FSP->FSP_VLRCFI > 0 .AND. FSP->FSP_VLEVCO > 0) 
		    		 	Ole_SetDocumentVar(oWord,"adv_a1_texto", cMsgFatura )     
		    		 	lMsgok:=.T.   
			    	EndIf	                                                           		               			 
				EndIF              
		    Next nCount       
  		    
  		    //Manda vazio caso nçao tenha encontrado mensagens por motivo de cadastro errado
		    If !lMsgok 
		   		Ole_SetDocumentVar(oWord,"adv_a1_texto", "" )  
		   	EndIf                                                  	    		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ DADOS DO CLIENTE E DADOS DO FATURAMENTO			 			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->( DbSetOrder(1))
			SA1->( DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))
			SU5->( DbSetOrder(1))
			SU5->( DbSeek(xFilial("SU5")+FSP->FSP_CONTAT))
			cCodCli	:= FSP->FSP_CODCLI 
			cLojaCli := FSP->FSP_LOJA
		  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nome do Cliente e do Contato							 		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNomClie := If(!Empty(SA1->A1_NOME),AllTrim(SA1->A1_NOME)," ")   
		    
		 	cTratament := GetNewPar("MV_E_TRATA")
			aTratament := GavStr2Arr(cTratament,";") 
			If Len(aTratament) > 0   
		  		nPos := aScan(aTratament, { | _x | Left(_x,1) == SU5->U5_TRATAME } )   			
		  		If nPos > 0
					cTrata :=  Substr(aTratament[nPos],3)  
 					cContato := If(!Empty(SU5->U5_CONTAT),cTrata+" "+AllTrim(SU5->U5_CONTAT)," ")	
 				EndIf	
 			EndIf		

			If cIdioma == "POR"		
				Ole_SetDocumentVar(oWord,"adv_a1_nome",cNomClie)						//Nome do Cliente ou Razao Social
				Ole_SetDocumentVar(oWord,"adv_a1_contato",cContato)						//Nome do Contato no Cliente
			Else
				Ole_SetDocumentVar(oWord,"adv_a1_nome",cContato)						//Nome do Contato no Cliente  
				Ole_SetDocumentVar(oWord,"adv_a1_contato",cNomClie)					//Nome do Cliente ou Razao Social
			EndIf			
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Endereco Faturamento									 		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cEndereco 	:= If(!Empty(SA1->A1_END),AllTrim(SA1->A1_END)," ")
			cNumEnd  	:= If(!Empty(SA1->A1_NUMEND),AllTrim(SA1->A1_NUMEND)," ")
			cCompEnd  	:= If(!Empty(SA1->A1_COMPEND),AllTrim(SA1->A1_COMPEND)," ")
			cBairro	 	:= If(!Empty(SA1->A1_BAIRRO),AllTrim(SA1->A1_BAIRRO)," ")
			cCidade		:= If(!Empty(SA1->A1_MUN),AllTrim(SA1->A1_MUN)," ")
			
			If cIdioma == "POR" 
				cEstado		:= If(!Empty(SA1->A1_EST),AllTrim(SA1->A1_EST)," ")
				cCEP   		:= If(!Empty(SA1->A1_CEP)," CEP "+AllTrim(SA1->A1_CEP)," ")     
			Else		
				cEstado   := If(!Empty(SA1->A1_EST),If(AllTrim(SA1->A1_EST)=="EX"," ",AllTrim(SA1->A1_EST))," ")        
				cCEP      := If(!Empty(SA1->A1_CEP),"  "+AllTrim(SA1->A1_CEP)," ")
			EndIf		
				
			SYA->( DbSeek(xFilial("SYA")+SA1->A1_PAIS))
			cPais := alltrim(If(cIdioma=="POR",SYA->YA_DESCR,SYA->YA_NOIDIOM))
		 	Ole_SetDocumentVar(oWord,"adv_a1_end",cEndereco)				 			//Endereço
			Ole_SetDocumentVar(oWord,"adv_a1_numend"," "+cNumEnd)						//Numero 		
			Ole_SetDocumentVar(oWord,"adv_a1_compend",cCompEnd)				   			//Complemento de Endereço
			Ole_SetDocumentVar(oWord,"adv_a1_bairro",cBairro)				     		//Bairro
			Ole_SetDocumentVar(oWord,"adv_a1_mun",cCidade)								//Municipio do Cliente	  
			Ole_SetDocumentVar(oWord,"adv_a1_est"," "+cEstado)							//Estado
			Ole_SetDocumentVar(oWord,"adv_a1_cep", cCEP)   								//CEP
			Ole_SetDocumentVar(oWord,"adv_a1_pais"," "+cPais)	           		     	//Pais
						  				                                                                                         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Endereco Cobranca										 	    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			cEndCob		:= If(!Empty(SU5->U5_END),AllTrim(SU5->U5_END)," ")
			cCompCob 	:= If(!Empty(SU5->U5_COMPLEM),AllTrim(SU5->U5_COMPLEM)," ")
			cBairroC	:= If(!Empty(SU5->U5_BAIRRO),AllTrim(SU5->U5_BAIRRO)+"-"," ")									
			cCidadeC	:= If(!Empty(SU5->U5_MUN),AllTrim(SU5->U5_MUN)+","," ")

			If cIdioma == "POR" 		
				cEstadoC	:= If(!Empty(SU5->U5_EST),AllTrim(SU5->U5_EST)," ")
				cCEPC   	:= If(!Empty(SU5->U5_CEP)," CEP "+AllTrim(SU5->U5_CEP)," ")   
			Else
				cEstadoC := If(!Empty(SU5->U5_EST),If(AllTrim(SU5->U5_EST)=="EX"," ",AllTrim(SU5->U5_EST))," ")        
				cCEPC    := If(!Empty(SU5->U5_CEP),AllTrim(SU5->U5_CEP)," ")	
			EndIf	
		
			SYA->( DbSeek(xFilial("SYA")+SU5->U5_PAIS))
	  		cPaisC 	:= alltrim(SYA->YA_DESCR) 

			Ole_SetDocumentVar(oWord,"adv_a1_endcob",cEndCob)						//Endereço de Cobrança 
			Ole_SetDocumentVar(oWord,"adv_a1_compcob"," "+cCompCob)	  				//Complemento
			Ole_SetDocumentVar(oWord,"adv_a1_bairroc",cBairroC)						//Bairro de Cobrança    
			Ole_SetDocumentVar(oWord,"adv_a1_munc",cCidadeC + "  ")					//Municipio de Cobrança/Faturamento  
			Ole_SetDocumentVar(oWord,"adv_a1_estc"," "+cEstadoC + "  ")				//Estado de Cobrança/Faturamento
			Ole_SetDocumentVar(oWord,"adv_a1_cepc",cCEPC) 						   	//CEP de Cobrança/Faturamento
			Ole_SetDocumentVar(oWord,"adv_a1_paisc"," "+cPaisC)						//Pais                                                                                                                                              
				        
		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Omite CNPJ para template Exterior					 		    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	If cTipoTempl == "2"   
		  		Ole_SetDocumentVar(oWord,"adv_a1_pessoa","")  
				Ole_SetDocumentVar(oWord,"adv_a1_cgc","") 							//CGC	
			Else 
			   If (SA1->A1_PESSOA = "F")
			    	Ole_SetDocumentVar(oWord,"adv_a1_pessoa","CPF:")          
			  	 	cCGC := If(!Empty(SA1->A1_CGC),Transform(SA1->A1_CGC,"@R 999.999.999-99")," ")                  
			   ElseIf  (SA1->A1_PESSOA = "J")
			    	Ole_SetDocumentVar(oWord,"adv_a1_pessoa","CNPJ:")           
			       	cCGC := If(!Empty(SA1->A1_CGC),Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")," ")      
			   EndIf  
			    Ole_SetDocumentVar(oWord,"adv_a1_cgc",cCGC) 						//CGC   
										      
			EndIf  
	    	     
		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quantidade de Assuntos na pré fatura					 	    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
		    nQtdAssunt := GAVR022QTA(FSP->FSP_IDPFAT)            
		    
		    If nQtdAssunt > 1
		    	Ole_SetDocumentVar(oWord,"adv_a2_texto",cString97)	   	   	   		//Ref.: Diversos Assuntos
		    Else
		    	Ole_SetDocumentVar(oWord,"adv_a2_texto","")			   	   			
		    End-If 	
		     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Intervalos de Datas da pré-fatura						 		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    dDataIni:= aIntervalo[1]
		    dDataFim:= aIntervalo[2]
			Ole_SetDocumentVar(oWord,"adv_data_ini",SubStr(dtoc(dDtVigIni),4))	 	 	 			//Datas - Inicial     
			Ole_SetDocumentVar(oWord,"adv_data_inter",cString96)	 	 	 		//	Datas - Final  			
			Ole_SetDocumentVar(oWord,"adv_data_fim",SubStr(dtoc(dDtVigFim),4))	 	 	 			//	Datas - Final  	     	
		   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nome e Numero da Entidade						 		        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			aEntidade:= GAVR022Ent(cCodCli,cLojaCli,FSP->FSP_IDPFAT)           		//	Retorna Nome e Numero da Entidade
			cNomeEnt:= AvCombo("FSP_ENTIDA",aEntidade[1][1])		
			Ole_SetDocumentVar(oWord,"adv_ftr_Entidade",cNomeEnt)	 		   		//	Nome da Entidade entre as opções do X3_CBOX da Tabela FSP campo FSP_ENTIDA: 1=Juncao de Contrato;2=Contrato;3=Juncao de Assunto;4=Assunto;5=J. Assunto Virtual  
		 	Ole_SetDocumentVar(oWord,"adv_ftr_numero",aEntidade[1][2])	   	   		//	Número da Entidade : FSP_CODENT	    
	  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 		VALORES PARA A CAPA E CONTRA CAPA				        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		             
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Obter as picture para os campos de totais de honorarios,        ³
			//³ descontos, despesas,	                                  	    ³
			//³ sub total e total geral...									    ³      
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                              
  			aPicture := GVNFGetPict({"CAMPOVALOR","CAMPOVALOR","HIGHVALUE","CAMPOVALOR","HIGHVALUE"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valores da Capa e Contra Capa			                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nIrrf		:= FSP->FSP_IRRF         
			
			nImpostos	:= (FSP->FSP_ISS + FSP->FSP_INSS + FSP->FSP_CSLL + FSP->FSP_PIS + FSP->FSP_COFINS )

			If cMoeda != '1'

				aVlrTotApo := GVR022TApo(FSP->FSP_IDPFAT)
				aAdd(aVlrTotApo,xMoeda(FSP->FSP_VLRCFI,Val(cMoeda),1))

			Else

				aVlrTotApo := { FSP->FSP_VLRHON, FSP->FSP_VLDESP+FSP->FSP_VLEVDE, FSP->FSP_VLEVCO,FSP->FSP_VLREAL , FSP->FSP_VLRCFI }

			EndIf

			nValDesp	:= aVlrTotApo[2]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compor valores da capa e contra-capa.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCondFinanc	:= aVlrTotApo[5]//FSP->FSP_VLRCFI
			nValHonor	:= aVlrTotApo[4]
			//nRetAplic	:= FSP->FSP_VLRHON - FSP->FSP_VLREAL  
			//nDescCFina  := nRetAplic			
		   //nSubtot1		:= nCondFinanc + nValHonor + nRetAplic				
			nEventCont	:= aVlrTotApo[3]//FSP->FSP_VLEVCO
			//nSubtot2		:= nSubtot1 + nEventCont

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Redefinicao das regras de descontos, conforme reunição realizada em ³
			//³ 30/01/2007 - Participantes da reunião.                              ³
			//³ Adriano, Claudia Vigato e Vergili (Demarest & Almeida)              ³
			//³ Lucas e Ricardo (Microsiga & BM&K)                                  ³
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//³ Memoria de Composicção dos descontos.                               ³
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//³ nDescContr = 1 -> Desconto Contratual - 015                         ³
			//³ nDescContr = 2 -> Desconto Especial (Retificao Manual - '999')      ³
			//³ nDescSuple = 3 -> Desconto Suplementar                              ³
			//³ nDescCFina = 4 -> Desconto por Condição Financeira - Exceto 015     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDescontos := { 0.00, 0.00 }		
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 1- Obter Valor do Desconto Contratual - '015'                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	    
			// nDescContr	:= FSP->FSP_DSCCON  -- Alteração realizada conforme ATA de 18/12/06			
			nDescContr := GVR022DscCon(FSP->FSP_IDPFAT)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 2 - Obter Valor do Desconto Especial Retificação Manual - '999' ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	    
			nDescEspec	:= GVR022RetP(FSP->FSP_IDPFAT)       

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 3 - Obter Valor do Desconto Suplementar.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	    
			nDescSuple	:= If(cMoeda=='1',FSP->FSP_ABATSU,xMoeda(FSP->FSP_ABATSU,Val(cMoeda),1,dDataFat))
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 4 - Obter Valor do Desconto Por Condicao Financeira, Retificacoes Aplicadas, exceto '015' ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	    
			nRetManual := GVR022RetM(FSP->FSP_IDPFAT)	
//			nRetAplic  := GVR022RetA(FSP->FSP_IDPFAT) //+ nRetManual
			nRetAplic := 0
	   	nDescCFina := GVR022DscFC(FSP->FSP_IDPFAT)  

			nDescontProg := nDescCFina
			nDescCFina *= -1 // Inversao de valores
					   
			nValDescon	:=	nDescContr + nDescEspec + nDescCFina                    

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Obter os descontos considerando as Condicoes Financeiras.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	      
			If ( cCondFinanc == '01')  .or.  (cCondFinanc == '02')
				nValDescon := nDescContr + nDescEspec + nDescCFina
				aDescontos[1] := nDescContr + nDescCfina
				aDescontos[2] := nDescEspec + nDescSuple
			EndIf
			If ( cCondFinanc == '03')
				nValDescon := nDescContr + nDescEspec
				aDescontos[1] := nDescContr 
				aDescontos[2] := nDescEspec + nDescSuple
			EndIf                    
			If ( cCondFinanc == '04')
				nValDescon := 0.00
				aDescontos[1] := 0.00 
				aDescontos[2] := 0.00				
			EndIf                    
			If ( cCondFinanc == '05')  .or.  (cCondFinanc == '06') .or. ( cCondFinanc == '09')  .or.  (cCondFinanc == '10')
				nValDescon := nDescContr + nDescEspec
				aDescontos[1] := nDescContr
				aDescontos[2] := nDescSuple + nDescEspec
			EndIf                 				  			
			If ( cCondFinanc == '07')  .or.  (cCondFinanc == '08')  	
				nValDescon   := nDescContr + nDescEspec + nDescCFina
				aDescontos[1] := nDescContr + nDescCFina
				aDescontos[2] := nDescEspec + nDescSuple
			EndIf 
			If ( cCondFinanc == '11')  .or.  (cCondFinanc == '12')
				nValDescon   := nDescContr + nDescEspec
				aDescontos[1] := nDescContr 
				aDescontos[2] := nDescSuple + nDescEspec
			EndIf      	
		
			//	
			//Quando houver RetficaÇôes Manuais, considerar o Total de Honor + Eventos + Acresc Financeiro - Retificacao Manual
			//
			If nRetManual < 0

				nRetManApply := nRetManual * -1    
				// ajuste alexandre - centavos por conta da retificacao
				
				aValAux := GAVR022TMK(cCodCli,cLojaCli,FSP->FSP_IDPFAT)
				
				If (Len(aValAux) > 0) .And. ((aVlrTotApo[4] - nRetManApply) != aValAux[Len(aValAux)][4])
				
					aVlrTotApo[4] += aValAux[Len(aValAux)][4] - (aVlrTotApo[4] - nRetManApply)
					
				EndIf
				
				// fim ajuste alexandre
				nTotHonor := If(cCondFinanc$'05|06|09|10',0,aVlrTotApo[4]) + aVlrTotApo[3] + aVlrTotApo[5] - nRetManApply
				
			Else	
			
				/// Verificar condiçoes 11 e 12, e se acrescenta mais alguma - 23/03/07
				nTotHonor := If(cCondFinanc$'05|06|09|10',0,aVlrTotApo[If(cCondFinanc$'03|11|12',1,4)]) + ;
									aVlrTotApo[3] + aVlrTotApo[5] + If(cCondFinanc$'03|11|12',nDescContr,0)
				If nRetManual > 0
					nTotHonor += nRetManual
				EndIf
				
			EndIf
			
			nTotHonor := ABS(nTotHonor)
				
			If cCondFinanc == '07'  .or.  cCondFinanc == '08' 
			                                   	   
				nTotHonor	:= aVlrTotApo[4] + aVlrTotApo[5] + nRetManual
//				nDescontProg	:=  nRetManual + nRetAplic
				nDescontProg	:= nDescContr + nDescEspec + nDescCFina

				aValAux := GAVR022TMK(cCodCli,cLojaCli,FSP->FSP_IDPFAT)
				
				If Len(aValAux) > 0 .And. ((nTotHonor) != aValAux[Len(aValAux)][4])
				
//					nDescontProg += aValAux[Len(aValAux)][4] - nTotHonor
					nTotHonor += aValAux[Len(aValAux)][4] - nTotHonor
					
				EndIf

				aDescontos[1] := nDescontProg * If(nDescontProg < 0,-1,1)
				nValDescon := aDescontos[1] + aDescontos[2]

			EndIf

			nInverte := If(nValDescon < 0, -1, 1)

			nValDescon := If(nValDescon*nInverte > nTotHonor,nTotHonor*nInverte,nValDescon)

			// Ajuste dos totais para capa -- ALEXANDRE 01/02
			nSubTotal   := nTotHonor - aDescontos[1] //- aDescontos[2]
			nSubTotal1	:= nSubTotal - aDescontos[2]
			nSubtotal2	:= ( nSubTotal1 - nIrrf - nImpostos )

			nTotalc		:=  nSubTotal2 + nValDesp

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Títulos da capa							                        	  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
  		   //Ole_SetDocumentVar(oWord,"adv_cap_tit1",	cString15)                     
		  	//Ole_SetDocumentVar(oWord,"adv_cap_tit2",	cString16)      	
		  	//Ole_SetDocumentVar(oWord,"adv_cap_tit3",	cString17)     
		  	//Ole_SetDocumentVar(oWord,"adv_cap_tit4",	cString18)     
			//Ole_SetDocumentVar(oWord,"adv_cap_tit5",	cString19)     
		  	//Ole_SetDocumentVar(oWord,"adv_cap_tit6",	cString20)     
		   //Ole_SetDocumentVar(oWord,"adv_cap_tit7",	cString21)     

		   	Ole_SetDocumentVar(oWord,"adv_cap_tit8",	cString74)                     
		   	Ole_SetDocumentVar(oWord,"adv_cap_tit9",	cString75)      
		   	Ole_SetDocumentVar(oWord,"adv_texto_fundo", cString76)
		   	Ole_SetDocumentVar(oWord,"adv_texto_descr", cMemo01)   
		   	Ole_SetDocumentVar(oWord,"adv_texto_descr1",cMemo02)                           
		   	Ole_SetDocumentVar(oWord,"adv_texto_descr2",cString77)    
		   	Ole_SetDocumentVar(oWord,"adv_texto_descr3",cMemo03)    
		  	Ole_SetDocumentVar(oWord,"adv_texto_descr4",cString78) 
		  	Ole_SetDocumentVar(oWord,"adv_texto_descr5","")        
		  	Ole_SetDocumentVar(oWord,"adv_cap_tit10",	cString79) 
		  	Ole_SetDocumentVar(oWord,"adv_cap_tit11",	cString80)             
		  	Ole_SetDocumentVar(oWord,"adv_texto_explic",cString95)
			
			If nTxcontr > 0
				nTxMoeda := Transform(nTxcontr,PesqPict("SM2","M2_MOEDA2")) 
			Else	
				SM2->(DbSetOrder(1))
				SM2->(DbSeek(dDataFat))	
				nTxMoeda:=Transform(SM2->M2_MOEDA2,PesqPict("SM2","M2_MOEDA2"))  	//	Cotação da moeda no dia do faturamento	
			EndIf	                                                
			
			cTxMoeda:=cString108+ alltrim(nTxMoeda)+ ")"
		 	Ole_SetDocumentVar(oWord,"adv_tx_moeda",cTxMoeda)				//	Taxa da moeda	  
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressão dos totais dos honorarios, descontos, despesas,       ³
			//³ sub total e total geral...						                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
			nTotHonor := NoRound(nTotHonor,2) 	//Não tirar -> Lucas

			aCapaInfo := {}
 	      cSimbMoeda := If(cIdioma == "POR","R$ ","R$ ")
 	      If nTotHonor > 0
				AADD(aCapaInfo,{cString15, " ",Transform(nTotHonor,aPicture[1]) } ) 		 
				AADD(aCapaInfo,{"","",""})
			EndIf	
			If aDescontos[1] > 0
				AADD(aCapaInfo,{cString140, " ",Transform(aDescontos[1],aPicture[2]) } ) 	 
				AADD(aCapaInfo,{"","",""})				
				AADD(aCapaInfo,{cString17, " ",Transform(nSubTotal,aPicture[3]) } ) 		 
				AADD(aCapaInfo,{"","",""})				
			EndIf
			If aDescontos[2] > 0
				AADD(aCapaInfo,{cString141, " ",Transform(aDescontos[2],aPicture[2]) } ) 	
				AADD(aCapaInfo,{"","",""})				
				AADD(aCapaInfo,{cString17, " ",Transform(nSubTotal1,aPicture[3]) } ) 		 
				AADD(aCapaInfo,{"","",""})				
			EndIf			
			If nIrrf > 0
				AADD(aCapaInfo,{cString18, " ",Transform(nIrrf,aPicture[4]) } )		 		 
				AADD(aCapaInfo,{"","",""})				
			EndIf
			If nImpostos > 0	
				AADD(aCapaInfo,{cString19, " ",Transform(nImpostos,aPicture[3]) } )		 		 
				AADD(aCapaInfo,{"","",""})				
			EndIf	
			If nValDesp > 0	
				If nTotHonor > 0
					AADD(aCapaInfo,{cString20, " ",Transform(nValDesp,aPicture[4]) } )		 		
				Else 
					AADD(aCapaInfo,{cString142, " ",Transform(nValDesp,aPicture[4]) } )		 		 		
				EndIf	
				AADD(aCapaInfo,{"","",""})				
			EndIf	
			AADD(aCapaInfo,{cString21, cSimbMoeda,Transform(nTotalc,aPicture[5]) } )	
			AADD(aCapaInfo,{"","",""})				
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gerando variaveis dos Totais da Capa para uso no documento. ³           
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Len(aCapaInfo) > 0
					For nCount := 1 To Len(aCapaInfo)
						    	OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "1", aCapaInfo[nCount][1])    
								OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "2", aCapaInfo[nCount][2]) 
								OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "3", aCapaInfo[nCount][3])
		 			Next nCount						
			EndIf	
			
  		 	
  		 	Ole_SetDocumentVar(oWord,"adv_doc",	WnRel)  
  	   	   	                                          
     	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Títulos da Cotra capa					                       	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			// Ajuste valores da contracapa -- ALEXANDRE 01/02

			// Ajuste para trazer todos os descontos como retificacoes aplicadas
			// Alterar posteriormente para descrever cada tipo em uma linha
			// ALEXANDRE -- 01/02
			nValRet := nRetAplic + nRetManual - nDescContr - nDescEspec - nDescSuple
			
			nInverte := If(nValRet < 0, -1, 1)

			nValRet := If(nValRet*nInverte > nValHonor,nValHonor*nInverte,nValRet)
			
			If nValRet < 0
			
				// ajuste alexandre - centavos por conta da retificacao
				
				aValAux := GAVR022TMK(cCodCli,cLojaCli,FSP->FSP_IDPFAT)
				If (Len(aValAux) > 0) .And. ((nValHonor + nValRet) != aValAux[Len(aValAux)][4] + If(nInverte=1,0,nRetManual * nInverte))
				
					nValHonor += aValAux[Len(aValAux)][4] + If(nInverte=1,0,nRetManual * nInverte) - (nValHonor + nValRet)
					
				EndIf
				
				// fim ajuste alexandre
				
			EndIf

			nSubTot1    := nCondFinanc + nValHonor + nValRet // nValRet pode ser negativo ou positivo
			nSubtot2		:= nSubtot1 + nEventCont
			nSubTot3		:= nSubTot2 - nIrrf - nImpostos

			If cIdioma == "POR"
				nTotalCc	:= nSubtot3 + nValDesp
			Else
				nTotalCc := nSubTot2 + nValDesp
			EndIf

			aBillingInfo := {}
			If cIdioma == "POR"

					nValHonor := NoRound(nValHonor,2)	//Não Tirar
								
					cSimbMoeda := "R$"
					AADD(aBillingInfo,{"CONDIÇÃO FINANCEIRA CONTRATADA:", cSimbMoeda,Transform(nCondFinanc,aPicture[1]) } ) 		//"CONDIÇÃO FINANCEIRA CONTRATADA:" 
					AADD(aBillingInfo,{" "," "," "})
					AADD(aBillingInfo,{"VALOR TRABALHADO:", cSimbMoeda,Transform(nValHonor,aPicture[1]) } )													//"VALOR TRABALHADO:"
					AADD(aBillingInfo,{" "," "," "})

 		 			If nValRet < 0
						AADD(aBillingInfo,{"(-) RETIFICAÇÕES APLICADAS:",  cSimbMoeda,Transform(nValRet*-1,aPicture[1]) } )							//"RETIFICAÇÕES APLICADAS:"
						AADD(aBillingInfo,{" "," "," "})
					Else      
						AADD(aBillingInfo,{"(+) RETIFICAÇÕES APLICADAS:", cSimbMoeda,Transform(nValRet,aPicture[1]) } )							//"RETIFICAÇÕES APLICADAS:"
						AADD(aBillingInfo,{" "," "," "})
					EndIf				

        		   AADD(aBillingInfo,{"         SUBTOTAL:", cSimbMoeda,Transform(nSubtot1,aPicture[1]) } )	 							//"SUBTOTAL:"
					AADD(aBillingInfo,{" "," "," "})
					AADD(aBillingInfo,{"EVENTOS CONTRATUAIS:", cSimbMoeda, Transform(nEventCont,aPicture[1]) } )						//"EVENTOS CONTRATUAIS:"
					AADD(aBillingInfo,{" "," "," "})                  
					AADD(aBillingInfo,{"         SUBTOTAL:",              cSimbMoeda,Transform(nSubtot2,aPicture[1]) } )	 							//"SUBTOTAL:"
  					AADD(aBillingInfo,{" "," "," "})

					If nIrrf > 0
			  		 	AADD(aBillingInfo,{"(-) IRRF(1,5%):", cSimbMoeda, Transform(nIrrf,aPicture[1]) } )                                         					//(-) IRRF (1,5%):"
						AADD(aBillingInfo,{" "," "," "})
		  			EndIf
			  		If nImpostos > 0 	
  		 				AADD(aBillingINfo,{"(-)PIS/COFINS/CSLL(4,65%):",cSimbMoeda, Transform(nImpostos,aPicture[1]) } )							  		//"(-)PIS/COFINS/CSLL(4,65%):"
						AADD(aBillingInfo,{" "," "," "})
  		 			EndIf

	           	AADD(aBillingInfo,{"         SUBTOTAL:",  cSimbMoeda,Transform(nSubTot3,aPicture[1]) } )	 				//"SUBTOTAL:"
					AADD(aBillingInfo,{" "," "," "})

		 			AADD(aBillingINfo,{"DESPESAS:",cSimbMoeda, Transform(nValDesp,aPicture[1]) } )					  									  				//"DESPESAS"
					AADD(aBillingInfo,{" "," "," "})
				  	AADD(aBillingINfo,{"TOTAL:",cSimbMoeda, Transform(nTotalCc,aPicture[1]) } )														  							//"TOTAL:"  		    
   				AADD(aBillingInfo,{" "," "," "})

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Para condicoes financeiras: 07 e 08					           	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ( cCondFinanc == '07')  .or.  (cCondFinanc == '08')   
							If nDescontProg < 0  
							  		nDescontProg:= nDescontProg * -1      
						 			AADD(aBillingINfo,{"DESCONTO PROGRESSIVO:",cSimbMoeda,Transform(nDescontProg,aPicture[1]) } )
									AADD(aBillingInfo,{" "," "," "})
							Else
						 			AADD(aBillingINfo,{"ACRÉSCIMO PROGRESSIVO:",cSimbMoeda,Transform(nDescontProg,aPicture[1]) } )
									AADD(aBillingInfo,{" "," "," "})
							EndIf	
					EndIf		
			Else

					nValHonor := NoRound(nValHonor,2)	//Não Tirar

					cSimbMoeda := "R$"
					AADD(aBillingInfo,{"AGREED FINANCIAL CONDITION:", cSimbMoeda,Transform(nCondFinanc,aPicture[1]) } ) 		//"CONDIÇÃO FINANCEIRA CONTRATADA:" 
					AADD(aBillingInfo,{" "," "," "})
					AADD(aBillingInfo,{"WORKED VALUE:", cSimbMoeda,Transform(nValHonor,aPicture[1]) } )													//"VALOR TRABALHADO:"
					AADD(aBillingInfo,{" "," "," "})

					If nValRet < 0  			
						AADD(aBillingInfo,{"(-) APPLIED RECTIFICATIONS:",  cSimbMoeda,Transform(nValRet*-1,aPicture[1]) } )							//"RETIFICAÇÕES APLICADAS:"
						AADD(aBillingInfo,{" "," "," "})
					Else
						AADD(aBillingInfo,{"(+) APPLIED RECTIFICATIONS:", cSimbMoeda,Transform(nValRet,aPicture[1]) } )							//"RETIFICAÇÕES APLICADAS:"
						AADD(aBillingInfo,{" "," "," "})
					EndIf				

	            AADD(aBillingInfo,{"         SUBTOTAL:",                          cSimbMoeda,Transform(nSubtot1,aPicture[1]) } )	 							//"SUBTOTAL:"
					AADD(aBillingInfo,{" "," "," "})
					AADD(aBillingInfo,{"CONTRACTUAL EVENTS:",            cSimbMoeda, Transform(nEventCont,aPicture[1]) } )						//"EVENTOS CONTRATUAIS:"
         		AADD(aBillingInfo,{" "," "," "})
					AADD(aBillingInfo,{"         SUBTOTAL:",                          cSimbMoeda,Transform(nSubtot2,aPicture[1]) } )	 							//"SUBTOTAL:"				
					AADD(aBillingInfo,{" "," "," "})
					
		 			AADD(aBillingINfo,{"COSTS:",cSimbMoeda, Transform(nValDesp,aPicture[1]) } )					  									  				//"DESPESAS"
					AADD(aBillingInfo,{" "," "," "})
				  	AADD(aBillingINfo,{"TOTAL:",cSimbMoeda, Transform(nTotalCc,aPicture[1]) } )														  							//"TOTAL:"  		    
					AADD(aBillingInfo,{" "," "," "})
   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Para condicoes financeiras: 07 e 08					           	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ( cCondFinanc == '07')  .or.  (cCondFinanc == '08')   
							If nDescontProg < 0  
							  		nDescontProg:= nDescontProg * -1      
						 			AADD(aBillingINfo,{"PROGRESSIVE DEDUCTION:",cSimbMoeda,Transform(nDescontProg,aPicture[1]) } )
									AADD(aBillingInfo,{" "," "," "})
							Else
						 			AADD(aBillingINfo,{"PROGRESSIVE ACCRUAL:",cSimbMoeda,Transform(nDescontProg,aPicture[1]) } )
									AADD(aBillingInfo,{" "," "," "})
							EndIf	
					EndIf								
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gerando variaveis para uso no documento ³           
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If  Len(aBillingInfo) > 0
					For nCount := 1 To Len(aBillingInfo)
						    	OLE_SetDocumentVar(oWord, "var_billing_cell" + AllTrim(Str(nCount)) + "1", aBillingInfo[nCount][1])    
								OLE_SetDocumentVar(oWord, "var_billing_cell" + AllTrim(Str(nCount)) + "2", aBillingInfo[nCount][2]) 
								OLE_SetDocumentVar(oWord, "var_billing_cell" + AllTrim(Str(nCount)) + "3", aBillingInfo[nCount][3])
		 			Next nCount						
			EndIf	
		  	If nRetAplic < 0
					nRetAplic	:= nRetAplic * -1                           	    //Tirar sinal negativo
			EndIf     	 

		  	Ole_SetDocumentVar(oWord,"adv_desc_progres", 0)						  	 
		 	Ole_SetDocumentVar(oWord,"adv_cap_tit_vp", "")      
						 
		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagens para Template Exterior					         	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext01",cString109)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext02",cString110)     
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext03",cString111)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext04",cString112)		  	  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext05",cString113)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext06",cString114)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext07",cString115)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext08",cString116)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext09",cString117)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext10",cString118)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext11",cString119)  
		  	Ole_SetDocumentVar(oWord,"adv_msg_ext12",cString120)    
		  	Ole_SetDocumentVar(oWord,"adv_Templ",cTipoTempl)					// Tipo do Template
				  	
  	   	    	      	
  	  		If cTipoTempl == "2"  													// Fatura em Inglês     
	 		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Textos / Template exterior 							            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	   		
	   			Ole_SetDocumentVar(oWord,"adv_texto_descr",	"")   
			  	Ole_SetDocumentVar(oWord,"adv_texto_descr1",cMemo04)                           
			  	Ole_SetDocumentVar(oWord,"adv_texto_descr2",cString106)    
			  	Ole_SetDocumentVar(oWord,"adv_texto_descr3","")  
			  	Ole_SetDocumentVar(oWord,"adv_texto_descr4","")  
			  	Ole_SetDocumentVar(oWord,"adv_texto_descr5",cString107) 
  	   	                   
  	   	  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ 	 Total em Dolar			 							        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	   		If cMoeda == "1"
  	   				If nTxcontr > 0  
		  	   			nTotald	:= nTxcontr * nTotalc  	  										//Valor em Dolar com taxa pre-fixada 
  	   		  		Else   			 		                                                       
		  	   			nTotald	:= xMoeda(nTotalc,Val('1'),Val('2'),dDataFat)     	//Valor em Dolar com taxa da data de faturamento  
		  	   		EndIf	
				Else 

			  		nTotald:=FSP->FSP_VLRHON + FSP->FSP_VLDESP + FSP->FSP_VLEVCO + FSP->FSP_VLRCFI - FSP->FSP_ABATSU
	
			  		cTxMoeda := cString108+AllTrim(Transform(nTotalc / nTotald,"@E 999.999999")) + ")"

	   		EndIf           
			 	//Ole_SetDocumentVar(oWord,"adv_total_dolar",	Transform(Round(nTotald,2),"9,999,999,999.99"))	//Total Geral em Dolar  
				AADD(aCapaInfo,{cTxMoeda,"US$",Transform(Round(nTotald,2),"9,999,999,999.99")})
				AADD(aCapaInfo,{"","",""})
				AADD(aCapaInfo,{"","",""})
				AADD(aCapaInfo,{"","",""})
				For nCount := Len(aCapaInfo)-4 To Len(aCapaInfo) 				
			    	OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "1", aCapaInfo[nCount][1])    
					OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "2", aCapaInfo[nCount][2]) 
					OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(nCount)) + "3", aCapaInfo[nCount][3])
				Next nCount
			Else
				Ole_SetDocumentVar(oWord,"adv_total_dolar",0)	
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar identificador de segurança                           ³           
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			AADD(aCapaInfo,{"","",Time()+"-"+DTOC(dDataBase)+"-"+FSP->FSP_CODCLI+FSP->FSP_LOJA})				
		   OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(Len(aCapaInfo))) + "1", aCapaInfo[Len(aCapaInfo)][1])    
			OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(Len(aCapaInfo))) + "2", aCapaInfo[Len(aCapaInfo)][2]) 
			OLE_SetDocumentVar(oWord, "var_Capa_cell" + AllTrim(Str(Len(aCapaInfo))) + "3", aCapaInfo[Len(aCapaInfo)][3])
	 	  	   
	  		Ole_SetDocumentVar(oWord,"adv_cap_moeda","R$")
	  	
 	 	
  	     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 	 Timekeeper Revisor		 							        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  	 				
		  	FSA->(DbSetOrder(1))
			If FSA->(DbSeek(xFilial("FSA")+cTmkRev+""))  
				cNomTmkrev:= cString98+ cTmkRev + "-" + Alltrim(FSA->FSA_NOME)+ " " +FSA->FSA_SOBREN   
			  	Ole_SetDocumentVar(oWord,"adv_Rev_name",cNomTmkrev) 
			Else
			  	Ole_SetDocumentVar(oWord,"adv_Rev_name","") 
			EndIf      	  	

			OLE_SetDocumentVar(oWord, "adv_pagina", If(cIdioma == "POR","Página:","Page:"))
						   	 
			OLE_SetDocumentVar(oWord, "var_tableLines_Capa", Len(aCapaInfo))
           
			OLE_UpdateFields(oWord)								// Atualiza os campos que a macro utiliza, ou seja, os campos que usufruem dos itens de aItens  

			OLE_ExecuteMacro(oWord, "ValCapa")		// Executa Macro - Monta apresentação de valores na capa
		   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fim da Impressao da 1a. pagina (CAPA).                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   	 		  	   	 		   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Montando configuracoes dos Sumarios...           	   			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		   aCFGSUM:={}
			FTW->(DbSetOrder(1))
			FTW->(DbSeek(xFilial("FTW")+cCFGPRE))
			If FTW->(Found())
				While !(FTW->(Eof())) .AND. FTW->FTW_FILIAL == xFilial("FTW");
					 .AND. FTW->FTW_CODIGO == cCFGPRE
					 AADD(aCFGSUM,{FTW->FTW_SEQ,FTW->FTW_OK,FTW->FTW_DESCRI})
					 FTW->(DbSkip())
				End
			EndIf
				
		 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao dos detalhes, demais paginas.                         ³
			//³ Utilizacao de macros no modelo de documento Word (.DOT).        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			      
			// Títulos das macros de informações
			Ole_SetDocumentVar(oWord,"var_tit_princ",	    cString23)    // INFORMAÇÕES REF. FATURAMENTO  
			Ole_SetDocumentVar(oWord,"var_tit_cnd_fin",		cString24)    // CONDIÇÕES FINANCEIRAS
			Ole_SetDocumentVar(oWord,"var_tit_obs",			cString25)    // OBSERVAÇÕES 
			Ole_SetDocumentVar(oWord,"var_tit_fat_emit",  	cString26)    // FATURAS LIQUIDADAS NOS ÚLTIMOS 90 DIAS
			Ole_SetDocumentVar(oWord,"var_tit_cnt_abert",	cString27)    // CONTAS A RECEBER EM ABERTO
			Ole_SetDocumentVar(oWord,"var_tit_prx_fat",		cString28)    // PRÓXIMOS FATURAMENTOS       
			Ole_SetDocumentVar(oWord,"var_inf_fat_ant",		cString29)    // Não Existem Faturas Anteriores para este Cliente
			Ole_SetDocumentVar(oWord,"var_inf_tit_abert",	cString30)    // Não Existem Contas a Receber em Aberto para este Cliente
			Ole_SetDocumentVar(oWord,"var_inf_prx_fat",		cString31)    // Não Existem Próximas Faturas para este Cliente            
			Ole_SetDocumentVar(oWord,"var_inf_financ",		cString121)   // INFORMAÇÕES FINANCEIRAS  			   		   	
			   		   	   
		     //Título / Retificações   
			Ole_SetDocumentVar(oWord,"adv_tit_retif1",	cString132)
			Ole_SetDocumentVar(oWord,"adv_tit_retif2",	cString133)
			Ole_SetDocumentVar(oWord,"adv_tit_retif3",	cString134)
			Ole_SetDocumentVar(oWord,"adv_tit_retif4",	cString135)
			Ole_SetDocumentVar(oWord,"adv_tit_retif5",	cString136)	  
			    		   		  	   		
			//Imprime Título: INFORMAÇÕES REF. FATURAMENTO
			If AllTrim(aCFGSUM[1][2]) == "1" .or. AllTrim(aCFGSUM[2][2]) == "1"   .or.  ;
				AllTrim(aCFGSUM[3][2]) == "1"  .or. AllTrim(aCFGSUM[4][2]) == "1"      .or. ;
				AllTrim(aCFGSUM[5][2]) == "1"  					
				OLE_ExecuteMacro(oWord, "TituloRF" )	
							
				If mv_par03 <> 3								// Não imprime a contra capa para a opção Revisor Cliente
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Valor das Retificações				                           	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 			
					aVretif:= GVR022Vret(FSP->FSP_IDPFAT)	                         
					
					aPicture := GVNFGetPict({"FS8_CODCRI","FSK_DESCRI","VALOR","VALOR","VALOR"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
					   
					    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gerando variaveis para uso no documento ³           
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
						For nCount := 1 To Len(aVretif)
							cColuna3 := Transform(aVretif[nCount][3],aPicture[3])   
							cColuna4 := Alltrim(Transform(aVretif[nCount][4],aPicture[4])) 
						   OLE_SetDocumentVar(oWord, "var_table_ret"  + AllTrim(Str(nCount)) + "1", aVretif[nCount][1])    
							OLE_SetDocumentVar(oWord, "var_table_ret"  + AllTrim(Str(nCount)) + "2", aVretif[nCount][2])
							OLE_SetDocumentVar(oWord, "var_table_ret"  + AllTrim(Str(nCount)) + "3", cColuna3)    				
							OLE_SetDocumentVar(oWord, "var_table_ret"  + AllTrim(Str(nCount)) + "4", cColuna4)	  		   							 	
					 	Next nCount						                          
						
						OLE_SetDocumentVar(oWord, "var_tableLines_ret", Len(aBillingInfo))
						OLE_ExecuteMacro(oWord, "SegundaContraCapa" )                                           
				Endif  
			EndIf	          
			
			cSimbMoeda := If( cIdioma == "POR", "R$ ", "R$ ")
				          	 			
			For nSumCount := 1 To Len(aCFGSUM)     
		           
				 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³        EXECUTA OPÇÕES DE INFORMAÇÕES  DEFINIDAS PELO USUÁRIO	      ³                                                                                                                                                                //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        
				 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                           ³                                                                                                 //
					//³				 01 - CONDIÇÕES FINANCEIRAS						 	    	  ³		                   
					//³													                          ³                                                                         //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					       
					If aCFGSUM[nSumCount][1] == "01" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"			    
                       
						If !Empty(cCondFinanc)

						   	FTX->(DbSetOrder(1))
						   	FTX->(DbSeek(xFilial("FTX")+cCondFinanc))
						   	If FTX->(Found())
						   		cDscCndFin := FTX->FTX_DESCRI
						   	EndIf	              
	  			            //Descricao da condicao financeira
				            if cIdioma == "ING" 
				            	cDscCndFin := aCondFin[1][val(cCondFinanc)]                        
				            EndIf 	
						   	
						EndIf                        
	     
			     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Descarrega a impressão			 	      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                   		
				
						If ! Empty(cDscCndFin)
				 	    	
				 	    	OLE_SetDocumentVar(oWord, "var_DscCndFin", cDscCndFin)

							OLE_SetDocumentVar(oWord,"var_DscContrato","Contrato nº : " + cContrato)

							If cCondFinanc $ '02|03' // Informacoes adicionais para maximo e limite de valor/horas
											
								aPicture := GVNFGetPict({"VALOR"},cTipoTempl)

								OLE_SetDocumentVar(oWord,"var_temlimite",1)
								
								FSC->(DbGoTo(nRecnoFSC))
								FS4->(DbOrderNickName("FS4_CONTRA"))
								FS4->(DbSeek(xFilial("FS4")+FSC->FSC_CODIGO+FSC->FSC_SEQ))
								
								OLE_SetDocumentVar(oWord,"var_tipolimite","Tipo de Limite : " + If(FS4->FS4_TPFAIX=="1"," Valor"," Horas"))
								OLE_SetDocumentVar(oWord,"var_limitepor","Limitado Por : " + If(FS4->FS4_FLGLIM=="1"," Período"," Vigência do Contrato"))
								OLE_SetDocumentVar(oWord,"var_vlrlimcfin","Limite:   " + ;
										If(FS4->FS4_TPFAIX=="1",cSimbMoeda + " ","")+;
										Transform(Round(If(FS4->FS4_TPFAIX=='1',GVR022CMoe(cMoeda,FS4->FS4_LIMITE),FS4->FS4_LIMITE),2),aPicture[1]))
                     	OLE_SetDocumentVar(oWord,"var_vlrfatcfin","Faturado: " + ;
                       			If(FS4->FS4_TPFAIX=="1",cSimbMoeda + " ","")+;
                     			Transform(Round(If(FS4->FS4_TPFAIX=='1',GVR022CMoe(cMoeda,FS4->FS4_VLRFAT),FS4->FS4_HORFAT),2),aPicture[1])+;
                     			" - (Abrange os Valores de Pré-Faturas)")
                       	OLE_SetDocumentVar(oWord,"var_vlrsldcfin","Saldo:    " + ;
                       			If(FS4->FS4_TPFAIX=="1",cSimbMoeda + " ","")+;
                       			Transform(Round(If(FS4->FS4_TPFAIX=='1',GVR022CMoe(cMoeda,FS4->FS4_LIMITE-FS4->FS4_VLRFAT),FS4->FS4_LIMITE - FS4->FS4_HORFAT),2),aPicture[1]))

							Else
							
								OLE_SetDocumentVar(oWord,"var_temlimite",0)

							EndIf

							//Executa a macro 'CondFinanc' criada nos modelos.dot
							OLE_ExecuteMacro(oWord, "CondFinanc")
							
						EndIf			

					EndIf           
					
				 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                             ³                                                                                               //
					//³						 02 - MENSAGEM GENÉRICA							 					  ³			                   
					//³												                          				     ³                                                                       //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    				   
					If aCFGSUM[nSumCount][1] == "02" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"							                                                         
			               
			    		//Mensagem opcionalmente cadastrada pelo usuário no momento da impressao
			           	cMensagem := MSMM(FSP->FSP_CODMSG,,,,,,,,,"FTZ" )
		               
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Descarrega a impressão				 		³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									
						If ! Empty(cMensagem)  											 	                                                 
				 											    
				 	    	OLE_SetDocumentVar(oWord, "var_mensagem", cMensagem)
							//Executa a macro 'Mensagem' criada nos modelos.dot
							OLE_ExecuteMacro(oWord, "Mensagem")
							
						EndIf			
					EndIf           
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                             ³                                                                                               //
					//³				03 - FATURAS LIQUIDADAS NOS ULTIMOS 90 DIAS			  				  ³	                   
					//³													                          				  ³                                                                       //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
					If aCFGSUM[nSumCount][1] == "03" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"							                                                         
					     
						    //Faturas Liquidadas nos ultimos 90 dias
			      		aFatLiq := GVR022FatL(cCodCli,cLojaCli, dDtEmissao,cIdioma,cTipoTempl,cMoeda)
				                
	              		If Len(aFatLiq) > 0
									//passa para o Word a quantidade de linhas que a tabela que a macro "SumAssuntos" utilizara.
									OLE_SetDocumentVar(oWord, "var_tablelines9", Len(aFatLiq))
									//Executa a macro "FatLiquid" criada nos modelos.dot
									OLE_ExecuteMacro(oWord, "FatLiquid")		    
					      EndIf      
			      	EndIf
			                                                                         
			                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                             ³                                                                                               
					//³		 			 04 -CONTAS A RECEBER EM ABERTO							 			  ³		                   
					//³											                              			     ³                                                                      
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
			  
			  		If aCFGSUM[nSumCount][1] == "04" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"							                                                         
			           	
				           	aContAbert := GVR022CRAB(cCodCli,cLojaCli, dDtEmissao,cIdioma,cTipoTempl,cMoeda)
					            
					        If len(aContAbert)>0							
						
								//passa para o Word a quantidade de linhas que a tabela que a macro "SumHorasTrab" utilizara.
								OLE_SetDocumentVar(oWord, "var_tableLines10", Len(aContAbert))
			    	
								//Executa a macro 'aContAbertas' criada nos modelos.dot
								OLE_ExecuteMacro(oWord, "ContAbertas")			                    
					        EndIf        
			        EndIf
			        
		   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                             ³                                                                                               //
					//³			 			 05 - RESUMO POR TIMEKEEPER						 			     ³	                   
					//³													                            			  ³                                                                       //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					If mv_par03 == 2 .or. mv_par03 ==3  	               
		
							If aCFGSUM[nSumCount][1] == "05" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"
		         
					            aTimekeeper := GAVR022TMK(cCodCli,cLojaCli,FSP->FSP_IDPFAT)
  				        
				    			     // Títulos da macro ResTimekepper
								   Ole_SetDocumentVar(oWord,"var_tit_tmk",	cString32)    // RESUMO POR TIMEKEEPER     
							  		Ole_SetDocumentVar(oWord,"var_tit_tmk1",	cString33)    // Classificação para Faturamento
									Ole_SetDocumentVar(oWord,"var_tit_tmk2",	cString34)    // TimeKeeper
								 	Ole_SetDocumentVar(oWord,"var_tit_tmk3",	cString35)    // Horas
								 	Ole_SetDocumentVar(oWord,"var_tit_tmk4",	cString36)    // Valor
			 
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Descarrega a impressão				  ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
									If Len(aTimekeeper) > 0 
			
										aPicture := GVNFGetPict({"FT2_DESCRI","FSA_APELID","CAMPOVALOR","CAMPOVALOR","CAMPOVALOR" },cTipoTempl)	 // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma		
							 
			       	 				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  			//³ Gerando variaveis para uso no documento ³           
							  			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
									   nLines:=0   
									   nTottmkh:=0           						    
									   nTottmkv:=0
							    
										For nCount := 1 to Len(aTimekeeper)-1                     			   
											If	aTimekeeper[nCount][4] > 0
												nLines++        
										      nTottmkh := nTottmkh + aTimekeeper[nCount][3]
								        		nTottmkv := nTottmkv + aTimekeeper[nCount][4]
												cColuna3 := Transform(aTimekeeper[nCount][3],aPicture[3]) 	
										      cColuna4 := "  " + Alltrim(Transform(aTimekeeper[nCount][4],aPicture[4]))   
												OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "1", aTimekeeper[nCount][1])
												OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "2", aTimekeeper[nCount][2])
												OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "3", cColuna3)
												OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "4", cColuna4)       	                 
											EndIf						
										Next nCount						
					                   					        
								      If nLines >0          
								         nLines++                 
					    			      //Total     
								         cColuna3 := Transform(nTottmkh,aPicture[3]) 	
										   cColuna4 := cSimbMoeda + Alltrim(TransForm(nTottmkv,aPicture[4]))
					    			      OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "1", aTimekeeper[Len(aTimekeeper)][1])
											OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "2", aTimekeeper[Len(aTimekeeper)][2])
								        	OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "3", cColuna3)
											OLE_SetDocumentVar(oWord, "var_table12_cell" + AllTrim(Str(nLines)) + "4", cColuna4)
								
											//passa para o Word a quantidade de linhas que a tabela que a macro "SumHorasTrab" utilizara.
											OLE_SetDocumentVar(oWord, "var_tableLines12", nLines)
											
											//Quando não tem nenhum valor( ritificado a zero) ou escolha pelo usuário através do parâmetro mv_par08, oculta-se a coluna valor da tabela			    		
										    /*
											If nTottmkv == 0  
												OLE_SetDocumentVar(oWord, "var_retzero", 0)    
											Else                
												OLE_SetDocumentVar(oWord, "var_retzero", 1)  
							    	        EndIf   
			    					        */
			    	        
							    	       	If nTottmkv == 0   
												OLE_SetDocumentVar(oWord, "var_retzero", 2)  
											Else		
												If mv_par08 == 1  
						   							OLE_SetDocumentVar(oWord, "var_retzero", 3)    
												Else                
													OLE_SetDocumentVar(oWord, "var_retzero", 4)  
					   	      					EndIf    
										    EndIf
			    	        
											//Executa a macro 'SumHorasTrab' criada nos modelos.dot
											OLE_ExecuteMacro(oWord, "ResTimekeeper")	 
										EndIf		
									EndIf  
				    		EndIf	    
				  					        	       	
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                             ³                                                                                               //
					//³			 06 - SUMARIO DE ASSUNTOS POR AREA correspondente a Fatura.		     ³				                   
					//³													                            			  ³                                                                       //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								                                 

					If aCFGSUM[nSumCount][1] == "06" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"     
					
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					    //| Tabela de assuntos para condições financeiras 09 e 10                |
					    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						If cCondFinanc == '05' .or. cCondFinanc  == '06' .or. cCondFinanc == '09' .or. cCondFinanc == '10'	
						
								
					    	aAssuntoscf := GVR22ASSUN(FSP->FSP_IDPFAT)
						   	    		
						    If Len(aAssuntoscf) > 0 

						   	Ole_SetDocumentVar(oWord,"var_Assunt_tit1",cString137)		//cString130)    // ASSUNTOS     
				   			Ole_SetDocumentVar(oWord,"var_Assunt_tit2",	cString138) 		//cString131)    // Assunto 
				   			Ole_SetDocumentVar(oWord,"var_Assunt_tit3", cString139)	//cString132)    // Descrição     

							    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Gerando variaveis para uso no documento ³           
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
								For nCount := 1 to Len(aAssuntoscf)
									OLE_SetDocumentVar(oWord, "var_assunt" + AllTrim(Str(nCount)) + "1", aAssuntoscf[nCount][1])  
									OLE_SetDocumentVar(oWord, "var_assunt" + AllTrim(Str(nCount)) + "2", aAssuntoscf[nCount][2])
								Next nCount						
							    //passa para o Word a quantidade de linhas que a tabela que a macro "SumHorasTrab" utilizara.
								OLE_SetDocumentVar(oWord, "var_assunt_line", Len(aAssuntoscf))
								//Executa a macro 'aContAbertas' criada nos modelos.dot
								OLE_ExecuteMacro(oWord, "Assuntos")
							EndIf
							
	               ElseIf cCondFinanc == '11' .or. cCondFinanc  == '12' 	                     
                        
						    	aAssuntoscf := GVR22SAEV(FSP->FSP_IDPFAT)
						   	    		
						   	Ole_SetDocumentVar(oWord,"var_Assunt_tit1",cString137)			//cString130)	  // ASSUNTOS     
				   			Ole_SetDocumentVar(oWord,"var_Assunt_tit2",	cString138) 			//cString131)    // Assunto 
				   			If mv_par14 == 1
					   				Ole_SetDocumentVar(oWord,"var_Assunt_tit3", cString139)	//cString132)    // QT     
					   		ElseIf mv_par14 == 2
					   				Ole_SetDocumentVar(oWord,"var_Assunt_tit3", cString139)	//cString132)    // Eventos     
					   		Else	
					   				Ole_SetDocumentVar(oWord,"var_Assunt_tit3", cString139)	//cString132)    // QT     
					   				Ole_SetDocumentVar(oWord,"var_Assunt_tit3", cString139)	//cString132)    // Eventos     
								EndIf					   			
				   			
	               EndIf
					
				      aAssuntos := GAVR022SA(cCodCli,cLojaCli,FSP->FSP_IDPFAT)
				                   	  
				      aAreaDif :={}            		    
						lDiferente := .F.   
						nArea:= 0
						
						If Len(aAssuntos) > 0 			                
					  	                                                           
					      //strings de Títulos para a macro SumAssuntos
					      Ole_SetDocumentVar(oWord,"var_tit_assunt",	cString37)  // SUMÁRIO      
					      Ole_SetDocumentVar(oWord,"var_tit_assunt1",	cString38)  // Área
					     	Ole_SetDocumentVar(oWord,"var_tit_assunt2",	cString39)  // Assunto
					      Ole_SetDocumentVar(oWord,"var_tit_assunt3",	cString40)  // Honorários
					      Ole_SetDocumentVar(oWord,"var_tit_assunt4",	cString41)  // Despesas               
						   Ole_SetDocumentVar(oWord,"var_tit_assunt5",	cString131)  	// Eventos    			       	

							Asort(aAssuntos,,,{ |x,y| x[1]  > y[1] } )     
						   // Verifica quantas áreas diferentes há no array e adiciona cria um array com apenas as áreas diferentes
						   For nContArea:= 1 to    Len(aAssuntos)   
								If nContArea > 1 .and. aAssuntos[nContArea-1][1] <> aAssuntos[nContArea][1]  
							  	 	nArea += 1                                                                 
							  	 	AADD(aAreaDif, {aAssuntos[nContArea-1][1]})
								End-If 	 		   			  
							Next	nContArea 					  		  
							Asort(aAreaDif,,,{ |x,y| x[1]  > y[1] } )    																										   			 				  
		  		 	 
							aPicture := GVNFGetPict({"FSB_AREAPR","FSB_CODIGO","FSB_DESCRI","HIGHVALUE","CAMPOVALOR","CAMPOVALOR"},cTipoTempl)  // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma         			   
							// Executa uma vez para cada área diferente			  
							lTabela := .F.  	    	                               	  				  	    	
				  			For nContArea2 :=1 to nArea				 				   	 													                      
								aArrayArea:={}
								nTotHonor :=0  
								nTotDesp:=0    				
				  				cArea:=	aAreaDif[nContArea2][1]
								                                                                         
				 				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³  Gera array com apenas os Registros da area comparada (cArea) ³  																			               						
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				   			For nCount := 1 To Len(aAssuntos)                                         
												
						   		If AllTrim(aAssuntos[nCount][1]) == AllTrim(cArea)
						   			                                                  
								 		AADD(aArrayArea,{aAssuntos[nCount][1],aAssuntos[nCount][2],;
							   		  		aAssuntos[nCount][3],aAssuntos[nCount][4],aAssuntos[nCount][5],aAssuntos[nCount][6]})
										             
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³  Somar total de Honorários e Despesas  ³																				              						
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nTotHonor += aArrayArea[Len(aArrayArea)][4]
										nTotDesp  += aArrayArea[Len(aArrayArea)][5]	  
										nTotEvent += aArrayArea[Len(aArrayArea)][6]												
									EndIf
								Next nCount         
							 
								Asort(aArrayArea,,,{ |x,y| x[2]  < y[2] } )  		
								If Len(aArrayArea) > 0                                                                                            
				  	    	    	 AADD(aArrayArea,{"","",cString67,nTotHonor,nTotDesp,nTotEvent})           //    Sub Total				             				 
							   		cDescArea:= GVR022Area(	cArea, cIdioma) 						
							   		// Passa descrição para o cabeçalho da tabela	   
								 	OLE_SetDocumentVar(oWord, "var_cab_sumarea", cDescArea)                                      
									nLines:=0			            	    
									For nCount := 1 To Len(aArrayArea)				                                                                          	      
					   				 	
							     		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Gerando variaveis para uso no documento ³           
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                                                           				
				   					If aArrayArea[nCount][4] + aArrayArea[nCount][5] + aArrayArea[nCount][6] > 0
				   					
							         	  	nLines++	
							         		cColuna4 := "  " + Alltrim(Transform(aArrayArea[nCount][4],aPicture[4]))
								     	 		cColuna5 := "  " + Alltrim(Transform(aArrayArea[nCount][5],aPicture[5]))    
								     			cColuna6 := "  " + Alltrim(Transform(aArrayArea[nCount][6],aPicture[6])) 								     		 
									  	     	OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "1", aArrayArea[nCount][1])
												OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "2", aArrayArea[nCount][2])
												OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "3", aArrayArea[nCount][3])
								   			OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "4", cColuna4)
												OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "5", cColuna5)	   
												OLE_SetDocumentVar(oWord, "var_table1_cell" + AllTrim(Str(nLines)) + "6", cColuna6)													 
												lTabela := .T.     // tem valores para imprimir
										EndIf					 	
									Next nCount		 
								  
								  	// Passa Valores Totais de Honorários e Despesas
								  	cColuna4 := Alltrim(Transform(aAssuntos[Len(aAssuntos)][4],aPicture[4]))
									cColuna5 := Alltrim(Transform(aAssuntos[Len(aAssuntos)][5],aPicture[5])) 
									cColuna6 := Alltrim(Transform(aAssuntos[Len(aAssuntos)][6],aPicture[6])) 									    	           		
								   OLE_SetDocumentVar(oWord, "var_table1_total3", aAssuntos[Len(aAssuntos)][3])
								   OLE_SetDocumentVar(oWord, "var_table1_total4", cColuna4)
									OLE_SetDocumentVar(oWord, "var_table1_total5", cColuna5)     
									OLE_SetDocumentVar(oWord, "var_table1_total6", cColuna6) 
								  	
									If nLines > 0			
										If	nContArea2 = nArea           	      
											OLE_ExecuteMacro(oWord, "SumAreaTotal")	 		
										EndIf		 
				               EndIf
				             
				             	//Quando não tem nenhum valor( ritificado a zero) ou escolha pelo usuário através do parâmetro mv_par08, oculta-se a coluna valor da tabela
       			                    
       			            If aAssuntos[Len(aAssuntos)][4] == 0  .and. aAssuntos[Len(aAssuntos)][5]  == 0 
										OLE_SetDocumentVar(oWord, "var_retzero", 0)    
									Else                
										OLE_SetDocumentVar(oWord, "var_retzero", 1)  
					    	      EndIf
							      // passa valor 1 que indicar último registro, para imprimir Cabeçalho  uma vez que a macro imprime na ordem inversa     
							      If nContArea2 = nArea  .and. 	lTabela == .T.          // No útimo registro, se não for o caso de todas retificas a zero, portanto não tendo impresso nenhuma tabela	
							         	OLE_SetDocumentVar(oWord, "var_sum_area", 1)
							      Else
							           	OLE_SetDocumentVar(oWord, "var_sum_area", 0)
							      EndIf
							                     	                
									//passa para o Word a quantidade de linhas que a tabela que a macro "SumAssuntos" utilizara.
							   	OLE_SetDocumentVar(oWord, "var_tablelines1", 	nLines)
					
							 		//Executa a macro 'SumAssuntos' criada nos modelos.dot
									OLE_ExecuteMacro(oWord, "SumAssuntos")
								EndIf 
							Next nArea		
						EndIf	
				    EndIf   	                                              		      
			      
			  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³                                                                             ³                                                                                                //
				//³					07 - SUMARIO DAS HORAS TRABALHADAS/FATURAMENTO			  		  ³		                   
				//³													                           			  ³                                                                         //
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			 
			       	If aCFGSUM[nSumCount][1] == "07" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"							                                                         
		         
		           		aHorasTrab := GAVR022SHT(FSP->FSP_IDPFAT)
		   		   	 
						If Len(aHorasTrab) > 0 
					        
				   		 //strings de Títulos para a macro SumAssuntos
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab",	cString42)   // SUMÁRIO	  
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab1",	cString43)   // Adv	
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab2",	cString44)   // Descrição	
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab3",	cString45)   // Horas	
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab4",	cString46)   // Taxa	
				        Ole_SetDocumentVar(oWord,"var_tit_horastrab5",	cString47)   // Valor	

							aAssntDif:={}		             				       
						    nNumAssnt:=0     
						    nIgual:=0           
						    
						   	// Verifica a quantidade de Assuntos diferentes e as adiciona ao array	    		  			
						  	For nContAsto:= 1 to    Len(aHorasTrab)   
								If nContAsto >1 .and. aHorasTrab[nContAsto-1][7] <>aHorasTrab[nContAsto][7]  
							  	 	nNumAssnt += 1                                                                 
							  	 	AADD(aAssntDif, aHorasTrab[nContAsto-1][7])
								End-If 	 		   			  
							Next nContAsto 					  		  			
					  		Asort(aAssntDif,,,{ |x,y| x  > y })
					   
						
							// Executa uma vez para cada Assunto diferente					   		
					  	  
					  		lTabela:= .F.
					  		For nContAsto2 :=1 to nNumAssnt					
										                   				  		                                        		    	    
								aArrayAst:={}
								nTotHorasA :=0  
								nTotvalA:=0    		
					  			nCodAssunt:=	aAssntDif[nContAsto2]
							   
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³  Gera array com apenas os Registros do Assunto comparado (nCodAssunt)  ³	  																			               						
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			 		        						   			
					   			For nCount := 1 To Len(aHorasTrab)          										          												                                             
							   		If AllTrim(aHorasTrab[nCount][7]) == nCodAssunt
								 		AADD(aArrayAst,{aHorasTrab[nCount][1],aHorasTrab[nCount][2],;
								   		aHorasTrab[nCount][3],aHorasTrab[nCount][4],aHorasTrab[nCount][5], aHorasTrab[nCount][6],aHorasTrab[nCount][7],aHorasTrab[nCount][8]})
										// Soma total de Honorários e Despesas																					          					
										nTotHorasA += aArrayAst[Len(aArrayAst)][3]
										nTotvalA  += aArrayAst[Len(aArrayAst)][5]													
									EndIf
								Next nCount    	 				 		
								Asort(aArrayAst,,,{ |x,y| x[1]  > y[1] } )   	 
										    		     			
								If Len(aArrayAst) > 0 .And. (nTotHorasA+nTotValA) > 0
					  	    		AADD(aArrayAst,{"",cString68,nTotHorasA,"",nTotvalA,"","",""}) 	 			
				  	    	     	aTmks:={}
				  	    	     	nTotHorA2:=0			
				  	    	     	nTotvalA2:=0	    	  
				  	    	     	nTotHorA2:=aArrayAst[1][3]     
									nTotvalA2  := aArrayAst[1][5]
							 
									//AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//
									// Agrupa o array por timekepper //
									//AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//     
								
				  	    	    	For nCount := 2 To Len(aArrayAst)          								          																	                                             
						   		
						   				If AllTrim(aArrayAst[nCount-1][1]) == AllTrim(aArrayAst[nCount][1])    .and. nCount <>  Len(aArrayAst)  		   			
											nTotHorA2 += aArrayAst[nCount][3]
											nTotvalA2 += aArrayAst[nCount][5]							 		
								  		Else          
								  			
								  			AADD(aTmks,{aArrayAst[nCount-1][1],aArrayAst[nCount-1][2],;
							   		   		nTotHorA2,nTotvalA2/nTotHorA2,nTotvalA2 , aArrayAst[nCount-1][6],aArrayAst[nCount-1][7],aArrayAst[nCount-1][8]})
								  		    
								  		    nTotHorA2 := aArrayAst[nCount][3]     
											nTotvalA2 := aArrayAst[nCount][5]	
								  		EndIf
								  		 		 
								 	Next nCount    	   
			  		                                          		
								   	Asort(aTmks,,,{ |x,y| x[8]+x[1] > y[8]+y[1] } )      
								 	AADD(aTmks,{"",cString68,nTotHorasA,"",nTotvalA,"","",""})                     //Total
									//  Imprime o detalhamento de horas para cada assunto 
								      	
			
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³  08.09 -  DETALHAMENTO DAS HORAS TRABALHADAS						  			³	  																			               						
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
										
								   	If AllTrim(aCFGSUM[8][2]) ==	"1"		  // Apenas se a opção estiver selecionada			                                                         
				 
										   aDetHoTrab := GAVR022DHT(FSP->FSP_IDPFAT,nCodAssunt)
										   
												 
											If Len(aDetHoTrab) > 0 	
									        
									      					   
									       //strings de Títulos para a macro DetHorasTrab
				        					Ole_SetDocumentVar(oWord,"var_det_horas",	cString48)   // RELATÓRIO DE HORAS TRABALHADAS		   
				        					Ole_SetDocumentVar(oWord,"var_det_horas1",	cString49)   // Data	
				        					Ole_SetDocumentVar(oWord,"var_det_horas2",	cString50)   // Adv.	
				        					Ole_SetDocumentVar(oWord,"var_det_horas3",	cString51)   // Horas	
				        					Ole_SetDocumentVar(oWord,"var_det_horas4",	cString52)   // Valor	
				        											      																	
												//	Executa uma vez para cada Timekepper diferente	
												For nTK := 1 To len(aTmks)-1
													cCodTMK := aTmks[nTK][1]        
													aArray:={}
													nTotSQTrab := 0
													nTotSHTrab := 0													
									                
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³  Gera array com apenas os Registros com o Timekepper comparado (cCodTMK) 	³   																			               						
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
									 				For nI := 1 To Len(aDetHoTrab)					
														If AllTrim(aDetHoTrab[nI][2]) == AllTrim(cCodTMK)
															AADD(aArray,{aDetHoTrab[nI][1],aDetHoTrab[nI][2],;
																	 aDetHoTrab[nI][3],aDetHoTrab[nI][4],aDetHoTrab[nI][5]})
															             
															//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
															//³  Somar total das Horas Trabalhadas por TimeKepper     ³             		
															//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
															nTotSQTrab += aArray[Len(aArray)][4]
															nTotSHTrab += aArray[Len(aArray)][5]													
														EndIf
													Next nI
														
													aPicture := GVNFGetPict({"FSL_DATA","FSA_APELID","MEMO","CAMPOVALOR","CAMPOVALOR","",""},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
													If Len(aArray) > 0
									  	    	    	AADD(aArray,{"","",cString68,nTotSQTrab,nTotSHTrab})         //Total
									  
														nLines:=0		            
														OLE_SetDocumentVar(oWord, "var_det_prim", 0)     //Não imprimir o Cabeçalho      	    
														For nCounttmk := 1 To Len(aArray)			 
												  			If aArray[nCounttmk][5] >0                                                                       
										   					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
																//³ Gerando variaveis do documento                                        ³
																//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
																If nCounttmk <> Len(aArray)
																	cSimbMoeda := "   "
																Else
																	cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
																EndIf		
																nLines++				
														      cColuna4 := Transform(aArray[nCounttmk][4],aPicture[4])
														      cColuna5 := cSimbMoeda + Alltrim(Transform(aArray[nCounttmk][5],aPicture[5]))
																If nCounttmk < Len(aArray)
																	//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
																	cdata:= GAVR022Dat(aArray[nCounttmk][1], cIdioma)
																Else 
															   		cdata:=""
																EndIf
		                                          
																OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "1", cdata)
																OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "2", aArray[nCounttmk][2])
																OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "3", aArray[nCounttmk][3])
																OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "4", cColuna4)
																OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "5", cColuna5)	   
				   										EndIf			
														Next nCounttmk 
  												                     
  												                       
  													//Quando não tem nenhum valor( ritificado a zero) ou escolha pelo usuário através do parâmetro mv_par08, oculta-se a coluna valor da tabela
  												  		If aArray[Len(aArray)][5] == 0  
													  		OLE_SetDocumentVar(oWord, "var_retzero", 3)  
													   	Else		
													  		If mv_par08 == 1  
												   				OLE_SetDocumentVar(oWord, "var_retzero", 4)    
															Else                
																OLE_SetDocumentVar(oWord, "var_retzero", 5)  
										    	        	EndIf    
												    	EndIf	    
									
														If nLines>0	                                                                                                                                      
															//passa para o Word a quantidade de linhas que a tabela que a macro "DetHorasTrab" utilizara.
															OLE_SetDocumentVar(oWord, "var_tablelines3",nLines)
															cTmKepper := aTmks[nTK][2]
															OLE_SetDocumentVar(oWord, "var_timekepper", Trim(cTmKepper))       //nome do timekepper para o cabeçalho
											
															If  nTK==len(aTmks)-1		
																// último timekepper. serve para imprimir o Título: Relatório de horas trabalhadas,uma vez que é a macro imprime na ordem inversa, 
																// o último aparecerá como o primeiro, sendo necessário a apresentação do título antes. 
																OLE_SetDocumentVar(oWord, "var_cab_tit", 2)     												   	   
															Else
																OLE_SetDocumentVar(oWord, "var_cab_tit", 0)  // Não imprime título  
															EndIf	    
																						
															OLE_SetDocumentVar(oWord, "var_num_macro", 2)  // Numero para diferenciar a chamada do cabeçalho  
															
															//Executa a macro "DetHorasTrab" criada nos modelos.dot sem cabeçalho
	
															OLE_ExecuteMacro(oWord, "DetHorasTrab") 
																		 
														EndIf		
													EndIf	
												Next nTK
											EndIf
									EndIf			           
								    adel(aTmks,len(aTmks))
								    asize(aTmks,len(aTmks)-1)
									Asort(aTmks,,,{ |x,y| x[8]+X[1]  < y[8]+Y[1] } )      
								 	AADD(aTmks,{"",cString68,nTotHorasA,"",nTotvalA,"","",""})                     //Total
								 	
									nLines2:=0  
				  					For nCount := 1 to Len(aTmks)            
							   	//	If aTmks[nCount][5]  >  0
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Monta variaveis para o Cabecalho	      		     						³
								   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								 		If nCount == 1  .and. 	     aTmks[nCount][2] <> cString68
											aGVCab:= GAVR022Cab(1,aTmks[nCount][6],aTmks[nCount][7])                                                                                
										  
									   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									   		//³ Gerando variaveis para uso no documento (cabeçalho)   ³           
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   
						                                    
											For nCount2 := 1 to Len(aGVCab)
									 					
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           
											Next nCount2									    
											      							               
									  		//passa para o Word a quantidade de linhas que a tabela da macro "Detentos" utilizara.
												OLE_SetDocumentVar(oWord, 0, 3)          	
										EndIf
													
											 
										aPicture := GVNFGetPict({"FSA_SIGLA","FSA_APELID","CAMPOVALOR","CAMPOVALOR","CAMPOVALOR","",""},cTipoTempl)  // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma    
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Gerando variaveis para uso no documento (corpo)	    ³           
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		                			If nCount <> Len(aTmks)
		                				cSimbMoeda := "   "
		                			Else 
		                				cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
		                			EndIf	
										nLines2++			  
										cColuna3 := Transform(aTmks[nCount][3],aPicture[3])
										cColuna4 := cSimbMoeda + Alltrim(Transform(aTmks[nCount][4],aPicture[4]))    
										cColuna5 := cSimbMoeda + Alltrim(Transform(aTmks[nCount][5],aPicture[5]))
											
										OLE_SetDocumentVar(oWord, "var_table2_cell" + AllTrim(Str(nLines2)) + "1", aTmks[nCount][1])
										OLE_SetDocumentVar(oWord, "var_table2_cell" + AllTrim(Str(nLines2)) + "2", aTmks[nCount][2])
										OLE_SetDocumentVar(oWord, "var_table2_cell" + AllTrim(Str(nLines2)) + "3", cColuna3)
										OLE_SetDocumentVar(oWord, "var_table2_cell" + AllTrim(Str(nLines2)) + "4", cColuna4)				       
										OLE_SetDocumentVar(oWord, "var_table2_cell" + AllTrim(Str(nLines2)) + "5", cColuna5)	     
											
										lTabela:= .T.          // tem valores para imprimir
		
							  	// 	EndIf		
									Next nCount	  
                                      
								//Quando não tem nenhum valor( ritificado a zero) ou escolha pelo usuário através do parâmetro mv_par08, oculta-se a coluna valor da tabela                                     
						           
									If aTmks[Len(aTmks)][5] == 0   
								  		OLE_SetDocumentVar(oWord, "var_retzero", 2)  
								   	Else		
								  		If mv_par08 == 1  
							   				OLE_SetDocumentVar(oWord, "var_retzero", 3)    
										Else                
											OLE_SetDocumentVar(oWord, "var_retzero", 5)  '
					    	        	EndIf    
								    EndIf   
				 
									If nContAsto2 == nNumAssnt .and. lTabela == .T.				   // No útimo registro, se não for o caso de todas retificas a zero, portanto não tendo impresso nenhuma tabela	
										OLE_SetDocumentVar(oWord, "var_sum_prim", 1)          // Quebra a página no ínicio
									Else
										OLE_SetDocumentVar(oWord, "var_sum_prim", 0)          // Não quebra página
									EndIf								   			  	
					   			 
									//passa para o Word a quantidade de linhas que a tabela que a macro "SumHorasTrab" utilizara.
									OLE_SetDocumentVar(oWord, "var_tableLines2", nLines2)
									
									OLE_SetDocumentVar(oWord, "var_num_macro", 1)  // Numero para diferenciar a chamada do cabeçalho 
									
									//Executa a macro 'SumHorasTrab' criada nos modelos.dot
									OLE_ExecuteMacro(oWord, "SumHorasTrab")
										                         			       	       
								EndIf             
							Next nContAsto2
						EndIf                     
			 		EndIf              
			   
			   		If aCFGSUM[nSumCount][1] == "08" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1" .AND. aCFGSUM[8][2] == "-1"				  
			   		
			 	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                              ³                                                                                              //
					//³					08 - DETALHAMENTO DAS HORAS TRABALHADAS					  			³	                  
					//³													                           				³                                                                      //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                                                         
			
				        	aDetHoTrab := GAVR022DHT(FSP->FSP_IDPFAT,nCodAssunt)
				        
				        
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Descarrega a impressão		   	      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	      
						If Len(aDetHoTrab) > 0 	
			
					     //strings de Títulos para a macro DetHorasTrab
				        Ole_SetDocumentVar(oWord,"var_det_horas",	cString48)   // RELATÓRIO DE HORAS TRABALHADAS		   
				      	Ole_SetDocumentVar(oWord,"var_det_horas1",	cString49)   // Data	
				        Ole_SetDocumentVar(oWord,"var_det_horas2",	cString50)   // Adv.	
				       	Ole_SetDocumentVar(oWord,"var_det_horas3",	cString51)   // Horas		 
				       	Ole_SetDocumentVar(oWord,"var_det_horas4",	cString52)   // Valor		        

							aAssntDif:={}		             				       
							nNumAssnt:=0     
			              
							// Verifica a quantidade de Assuntos diferentes e as adiciona ao array	    
							For nContAsto:= 1 to    Len(aDetHoTrab)   
								If nContAsto >1 .and. aDetHoTrab[nContAsto-1][7] <>aDetHoTrab[nContAsto][7]  
							  	 	nNumAssnt += 1                                                                 
							  	 	AADD(aAssntDif, aDetHoTrab[nContAsto-1][7])
								End-If 	 		   			  
							Next	nContAsto 	
					  		Asort(aAssntDif,,,{ |x,y| x  > y })
							 
							// Executa uma vez para cada Assunto diferente					
					  	  	lTabela:= .F.         
					  	  	For nContAsto :=1 to nNumAssnt									                                                                                                                                                                     	 
							                                                                     
							 	aArrayAst:={}
								nTotHorasA :=0  
								nTotvalA:=0    	 	
					  			nCodAssunt:=	aAssntDif[nContAsto]
					   	      
		   
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³  Gera array com apenas os Registros do Assunto comparado (nCodAssunt)³						
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
					   			For nCount := 1 To Len(aDetHoTrab)          										          												                                             
							   		If AllTrim(aDetHoTrab[nCount][7]) == nCodAssunt
								 		AADD(aArrayAst,{aDetHoTrab[nCount][1],aDetHoTrab[nCount][2],;
								   		aDetHoTrab[nCount][3],aDetHoTrab[nCount][4],aDetHoTrab[nCount][5], aDetHoTrab[nCount][6],aDetHoTrab[nCount][7],aDetHoTrab[nCount][8],aDetHoTrab[nCount][9]})
											             
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³  Somar total de Honorários e Despesas				       					³						
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nTotHorasA += aArrayAst[Len(aArrayAst)][4]
										nTotvalA  += aArrayAst[Len(aArrayAst)][5]													
									EndIf
								Next nCount   
					            AADD(aArrayAst,{"","",cString68,nTotHorasA,nTotvalA,"","",""})
							 
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Fazer a Quebra por TimeKepper...                	   		         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                  
								
								nNumTMK:=0  
								aCodTMK:={}               
								//Adiciona ao array os códigos de Timekepper diferentes
								For  nContTMK:= 1 to     (Len(aArrayAst)-1)
						     		For  nJT:= 1 to     nContTMK
						       			If 	nContTMK <> nJT       
						  	  				If aArrayAst[nContTMK][2] == aArrayAst[nJT][2]
								 				nIgualt:=1      
						  	 				EndIf
						  				EndIf		
				   					Next nJT          
				   												  	    		       
									If nIgualt <>1    
				 					 	nNumTMK += 1               
									  	AADD(aCodTMK, {aArrayAst[nContTMK][2],aArrayAst[nContTMK][6],aArrayAst[nContTMK][9]})
				  				     End If      
								     nIgualt :=0
				  	        	Next nContTMK    	 	
								Asort(aCodTMK,,,{ |x,y| x[3]  > y[3] } )   	  
														
								//	Executa uma vez para cada Timekepper diferente	
								For nTK := 1 To nNumTMK
												
									cCodTMK := aCodTMK[nTK][1]        
									aArray:={}
									nTotSQTrab := 0
									nTotSHTrab := 0													
				 					
				 					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera array com apenas os Registros com o Timekepper comparado (cCodTMK)³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	  																			               						
				 					For nI := 1 To Len(aArrayAst)-1					
										If AllTrim(aArrayAst[nI][2]) == AllTrim(cCodTMK)
											AADD(aArray,{aArrayAst[nI][1],aArrayAst[nI][2],;
													 aArrayAst[nI][3],aArrayAst[nI][4],aArrayAst[nI][5],aArrayAst[nI][6],aArrayAst[nI][7],aArrayAst[nI][8]})
										          
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³		 Somar total das Horas Trabalhadas por TimeKepper              ³   					                               
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											nTotSQTrab += aArray[Len(aArray)][4]
											nTotSHTrab += aArray[Len(aArray)][5]													
										EndIf
									Next nI
									If Len(aArray) > 0          
									   	Asort(aArray,,,{ |x,y| x[1]  < y[1] } )  
				  	    	            AADD(aArray,{"","",cString68,nTotSQTrab,nTotSHTrab,"","",""})
				  	    	            
										nLines:=0		            	   
										aPicture := GVNFGetPict({"FSL_DATA","FSA_APELID","MEMO","CAMPOVALOR","CAMPOVALOR","","",""},cTipoTempl)    // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma 
								 	  						
										For nCount := 1 To Len(aArray)			  
								//	If	aArray[nCount][5]>0  
								 			
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Monta variaveis para o Cabecalho  							        			³
								   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								 				If nCount == 1  .and. 	     aArray[nCount][3] <> cString68
													aGVCab:= GAVR022Cab(1,aArray[nCount][8],aArray[nCount][7])                                                                                
												   
											   
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Gerando variaveis do documento (cabeçalho)					        		³
								   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		             
			 							                                     
													For nCount2 := 1 to Len(aGVCab)			
														OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
														OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
														OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           
										 			Next nCount2									    
											  	    							               
									  		  		//passa para o Word a quantidade de linhas que a tabela da macro "Detentos" utilizara.
													OLE_SetDocumentVar(oWord, 0, 3)          	
												EndIf
								 						                                                                      
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Gerando variaveis do documento (corpo)				                	³
								   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 				                			If nCount <> Len(aArray)
				                				cSimbMoeda := "   "
		      		          			Else 
		            		    				cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
		                					EndIf	

										       	nLines++
										        cColuna4 := Transform(aArray[nCount][4],aPicture[4])
										        cColuna5 := cSimbMoeda + Alltrim(Transform(aArray[nCount][5],aPicture[5]))
												//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
											 
												If nCount < len(aArray)
													cdata:= GAVR022Dat(aArray[nCount][1], cIdioma)    
											    EndIf
												OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "1", cdata)
												OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "2", aArray[nCount][2])
												OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "3", aArray[nCount][3])
												OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "4", cColuna4)
												OLE_SetDocumentVar(oWord, "var_table3_cell" + AllTrim(Str(nLines)) + "5", cColuna5)				 
											    lTabela:= .T.          // tem valores para imprimir     
								//	EndIf		
										Next nCount  
				                        
				                       	If nContAsto == nNumAssnt    .and.  nTK==nNumTMK      .and. 	lTabela == .T.          // No útimo registro, se não for o caso de todas retificas a zero, portanto não tendo impresso nenhuma tabela	                             
											OLE_SetDocumentVar(oWord, "var_det_prim", 1)          // Último registro por assunto. Quebra de página
										Else		 	
				                      		OLE_SetDocumentVar(oWord, "var_det_prim", 0)         
			                    	 	EndIf		

										//Quando não tem nenhum valor( ritificado a zero) ou escolha pelo usuário através do parâmetro mv_par08, oculta-se a coluna valor da tabela			                   
			                   			//If aArray[Len(aArray)][5] == 0 .or. mv_par08 == 1
		                                                      			    									 
	  									If aArray[Len(aArray)][5] == 0  
											OLE_SetDocumentVar(oWord, "var_retzero", 3)  
									   	Else		
									  		If mv_par08 == 1  
								   				OLE_SetDocumentVar(oWord, "var_retzero", 4)    
											Else                
												OLE_SetDocumentVar(oWord, "var_retzero", 5)  
							   	        	EndIf    
								    	EndIf						
								 
										//passa para o Word a quantidade de linhas que a tabela que a macro "DetHorasTrab" utilizara.
										OLE_SetDocumentVar(oWord, "var_tablelines3",nLines)
										cTmKepper := aCodTMK[nTK][2]
										OLE_SetDocumentVar(oWord, "var_timekepper", Trim(cTmKepper))
											
										If  nTK==nNumTMK  
											OLE_SetDocumentVar(oWord, "var_cab_tit", 1)     //último registro por timekepper- impressão de cabeçalho    		
										Else
											OLE_SetDocumentVar(oWord, "var_cab_tit", 0)     
						   				EndIf           
						   				
						   				OLE_SetDocumentVar(oWord, "var_num_macro", 2)  // Numero para diferenciar a chamada do cabeçalho 
						   				
						   				//Executa a macro "DetHorasTrab" criada nos modelos.dot sem cabeçalho
										OLE_ExecuteMacro(oWord, "DetHorasTrab")          
		
									EndIf	
								Next nTK                      						
							Next nContAsto		   
		
						EndIf
			        EndIf
			        
/*			  		If aCFGSUM[nSumCount][1] == "09" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1" .AND. aCFGSUM[11][2] == "-1"  
			  		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                              ³                                                                                               //
					//³					09 - SUMARIO DAS DESPESAS		  											³			                   
					//³													                           	 			³                                                                        //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			  								                                                         
			           	aSumDespes := GAVR022SDE(FSP->FSP_IDPFAT)  		        
				        //strings de Títulos para a macro SumDespesas
				    	Ole_SetDocumentVar(oWord,"var_tit_desp",	cString53)   // SUMÁRIO DAS DESPESAS		   
				    	Ole_SetDocumentVar(oWord,"var_tit_desp1",	cString54)   // Descrição	
				    	Ole_SetDocumentVar(oWord,"var_tit_desp2",	cString55)   // Valor 	
		
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Descarrega a impressão			 	  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   	    
						If Len(aSumDespes) > 0 			
					    
							aAssntDif:={}		             				       
						    nNumAssnt2:=0     
						    nIgual2:=0	             				       
					
						   	// Verifica a quantidade de Assuntos diferentes e as adiciona ao array	  			       
					  		For  nContAsto:= 1 to     (Len(aSumDespes)-1)
						   		        
							   For  nJ:= 1 to     nContAsto
							 			       				        
									If 	nContAsto <> nJ       
										If aSumDespes[nContAsto][4] == aSumDespes[nJ][4]
						 	  				nIgual2:=1      
							  			End-If	
							  		EndIf		
								
								Next nJ          
								  	           
							  	If nIgual2 <>1    
								 	nNumAssnt2 += 1               
								  	AADD(aAssntDif, aSumDespes[nContAsto][4])
								End If      
							    nIgual2 :=0
							  	            
					  		Next nContAsto     		  	

					  		Asort(aAssntDif,,,{ |x,y| x  > y })
					  		
			           		// Executa uma vez para cada Assunto diferente   
			           	lTabela:= .F.                                                   
				  	  		For nContAs3 :=1 to nNumAssnt2			  	  		
				  	  		
				  	  				aArrayAs2:={}
									nTotvalA2:=0                       
	
					   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³  Gera array com apenas os Registros do Assunto comparado ³													
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						   
																			
								  	For nCount := 1 To Len(aSumDespes)-1
									
										If aSumDespes[nCount][4] == aAssntDif[nContAs3]
										
											AADD(aArrayAs2,{aSumDespes[nCount][1],aSumDespes[nCount][2],;
								 		   					 aSumDespes[nCount][3],aSumDespes[nCount][4]})
															             
								   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								   			//³  Somar total de Honorários e Despesas											³									
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										  		nTotvalA2  += aSumDespes[nCount][2]
										  		
								 		EndIf
								 		
									Next nCount
									
									Asort(aArrayAs2,,,{ |x,y| x[1]  < y[1] } )       							    		     			

								  	If Len(aArrayAs2) > 0   	     	 		
								   		AADD(aArrayAs2,{cString22,nTotvalA2,"",""})
							   	EndIf  	
											
									aPicture := GVNFGetPict({"FTO_DESCRI","CAMPOVALOR"},cTipoTempl)  // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
								                                                                                    
						             nLines:=0
									For nCount := 1 to Len(aArrayAs2)         
											
							   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  		//³ Gerando variaveis para o Cabecalho					               		³
							   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
								 		If nCount == 1  .and. aArrayAs2[nCount][1] <> cString68

												aGVCab:= GAVR022Cab(1,aArrayAs2[nCount][3],aArrayAs2[nCount][4])                                                                                
												   
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									  	  		//³ Gerando variaveis do documento (cabeçalho)  	  ³                                 
										 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					                                     
												For nCount2 := 1 to Len(aGVCab)
									 						
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           

												Next nCount2									    
											  	    							               
									  	 		//passa para o Word a quantidade de linhas que a tabela da macro "SumDespesas" utilizara.
											OLE_SetDocumentVar(oWord, 0, 3)          	

										EndIf
										
		                			If nCount <> Len(aArrayAs2)
		                				cSimbMoeda := "   "
		                			Else 
		                				cSimbMoeda := If(cIdioma == "POR","R$ ", "US$ ")
		                			EndIf	

										If nCount>1
											nTotTip+=aArrayAs2[nCount-1][2]
										EndIf							
										// compara os registros do array classificado por despesa para somar os valores das despesas iguais
										If nCount >1 .and. aArrayAs2[nCount-1][1] <>aArrayAs2[nCount][1]
									//	If aArrayAs2[nCount-1][2] >0     
																					                                                                                                                                    
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									   		//³ Gerando variaveis do documento (corpo)  		 	  ³                                 
										 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
												cColuna2 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,nTotTip),aPicture[2]))
									   			nLines++ 
												OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines)) + "1", aArrayAs2[nCount-1][1])
									   			OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines)) + "2", cColuna2)	 			   			 
									  			nTotTip:=0   
									  			lTabela:= .T.     // tem valor para imprimir           
									//	EndIf     							   		   				
										EndIf		    				
									Next nCount 
								 
		                   	If nContAs3 == nNumAssnt2  .and. lTabela == .T.      // No útimo registro, se não for o caso de todas retificas a zero, portanto não tendo impresso nenhuma tabela	                               

											OLE_SetDocumentVar(oWord, "var_desp_prim", 1)            // quebra de página

									Else		 	

		                      		OLE_SetDocumentVar(oWord, "var_desp_prim", 0)        

		                   	EndIf		 
  	    
								    If nLines > 0        
								       	//Total
								      	cColuna2 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,aArrayAs2[Len(aArrayAs2)][2]),aPicture[2]))
										OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines+1)) + "1", aArrayAs2[Len(aArrayAs2)][1])
										OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines+1)) + "2", cColuna2) 
										nLines++	 
						   		EndIf				
									//passa para o Word a quantidade de linhas que a tabela que a macro "SumDespesas" utilizara.
									OLE_SetDocumentVar(oWord, "var_tablelines4", nLines)
									OLE_SetDocumentVar(oWord, "var_desp_cab_tit", 1)         // variavel para indicar que é para imprimir cabeçalho pela macro												
									//Executa a macro 'SumDespesas' criada nos modelos.dot  
									
									OLE_SetDocumentVar(oWord, "var_num_macro", 3)  // Numero para diferenciar a chamada do cabeçalho     
									
		   						OLE_ExecuteMacro(oWord, "SumDespesas")    	
		 				
							Next 	nContAs3							

						EndIf

					EndIf		
			       
*/
					If aCFGSUM[nSumCount][1] == "10" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                              ³                                                                                               //
					//³					10 - DETALHAMENTO DAS DESPESAS	  			  			            ³		                  
					//³													                             				³                                                                      //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 			                                                         
				
		           	aDetDespes := GAVR022DDE(FSP->FSP_IDPFAT)
                     
						If Len(aDetDespes) > 0 	
					  
						     //strings de Títulos para a macro DetDespesas
					    	Ole_SetDocumentVar(oWord,"var_tit_detdesp",	cString56)    // RELATÓRIO DAS DESPESAS	   
					    	Ole_SetDocumentVar(oWord,"var_tit_detdesp1",	cString57)    // Data	
					    	Ole_SetDocumentVar(oWord,"var_tit_detdesp2",	cString58)    // Descrição		       
					    	Ole_SetDocumentVar(oWord,"var_tit_detdesp3",	cString59)    // Valor		    

							aAssntDif:={}		             				       
						    nNumAssnt:=0     
						    nIgual:=0	             				       
						  
							// Verifica a quantidade de Assuntos diferentes e as adiciona ao array	    		       
					  		For  nContAsto:= 1 to     (Len(aDetDespes)-1)

						      	For  nJ:= 1 to     nContAsto		       				        
									If 	nContAsto <> nJ       
										If aDetDespes[nContAsto][1] == aDetDespes[nJ][1]
						 	  				nIgual:=1      
							  			End-If	
							  		EndIf		
								Next nJ          
								  	           
							  	If nIgual <>1    
								 	nNumAssnt += 1               
								  	AADD(aAssntDif, aDetDespes[nContAsto][1])
								End If      
  								nIgual :=0		  	            

					  		Next nContAsto     	  	
					  		Asort(aAssntDif,,,{ |x,y| x  > y })
					  		                                                                  
				    	    // Executa uma vez para cada Assunto diferente      
				    	    lTabela:= .F.
				  	  		For nContAsto2 :=1 to nNumAssnt					
										                   				  		                                 	    
								aArrayAst:={}
								nTotHorasA :=0  
								nTotvalA:=0    	
				  				nCodAssunt:=	aAssntDif[nContAsto2]
								
				   			For nCount := 1 To Len(aDetDespes)          
										   
													
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							 		//³  Gera array com apenas os Registros do Assunto comparado (nCodAssunt)   ³	  																			               						
				 					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ															          												                                             
						   			If AllTrim(aDetDespes[nCount][1]) == nCodAssunt
							 			AADD(aArrayAst,{aDetDespes[nCount][1],aDetDespes[nCount][2],;
							   				aDetDespes[nCount][3],aDetDespes[nCount][4],aDetDespes[nCount][5]})
										             
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³  Somar total de Honorários e Despesas			   	 ³													          						
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nTotvalA  += aDetDespes[nCount][4]													
								  	EndIf
								Next nCount 
								Asort(aArrayAst,,,{ |x,y| x[2]  < y[2] } )   			    		     			
								
								If Len(aArrayAst) > 0   	     	 		
				  	    			AADD(aArrayAst,{"","",cString68,nTotvalA,""})
				  	    	    EndIf  					
												 
								If AllTrim(aCFGSUM[09][2]) == "1"
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³   11.10		SUMARIO DAS DESPESAS		  				           				³                                             
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							            
									If	nContAsto2 ==1	
								       	aSumDespes := GAVR022SDE(FSP->FSP_IDPFAT)        
							      EndIf   	
																	     
							      //strings de Títulos para a macro SumDespesas
							    	Ole_SetDocumentVar(oWord,"var_tit_desp",	cString53)   // SUMÁRIO DAS DESPESAS		   
							    	Ole_SetDocumentVar(oWord,"var_tit_desp1",	cString54)   // Descrição	
							    	Ole_SetDocumentVar(oWord,"var_tit_desp2",	cString55)   // Valor 	
									aArrayAs2:={}
									nTotvalA2:=0                       
																						
									For nCount := 1 To Len(aSumDespes)-1
	
										If aSumDespes[nCount][4] == nCodAssunt
										
											AADD(aArrayAs2,{aSumDespes[nCount][1],aSumDespes[nCount][2],;
								 		   				aSumDespes[nCount][3],aSumDespes[nCount][4]})
															             
								   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								   		//³  Somar total de Honorários e Despesa	 		³																		               						
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											nTotvalA2  += aSumDespes[nCount][2]													

								 		EndIf

									Next nCount 	            
								                                        			  	
									Asort(aArrayAs2,,,{ |x,y| x[1]  < y[1] } )       							    		     			
								  	If Len(aArrayAs2) > 0   	     	 		
								   		AADD(aArrayAs2,{cString22,nTotvalA2,"",""})             //Total Despesas
								   	EndIf  	
							
									aPicture := GVNFGetPict({"FTO_DESCRI","CAMPOVALOR"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
								                                                                                    
						             nLines:=0                                    
						       		OLE_SetDocumentVar(oWord, "var_desp_prim", 0)      
									OLE_SetDocumentVar(oWord, "var_desp_cab_tit", 0)   
						       		
									For nCount := 1 to Len(aArrayAs2)         
										If nCount>1
											nTotTip+=aArrayAs2[nCount-1][2]
										EndIf							
										If nCount >1 .and. aArrayAs2[nCount-1][1] <>aArrayAs2[nCount][1]
								   //		If aArrayAs2[nCount-1][2] >0                                                                                                                                         
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Gerando variaveis do documento  ³ 				  
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
												cColuna2 := "  " + Alltrim(Transform(nTotTip,aPicture[2]))
									   			nLines++ 
												OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines)) + "1", aArrayAs2[nCount-1][1])
									   			OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines)) + "2", cColuna2)	 			   			 
									  			nTotTip:=0                   
									//	EndIf     							   		   				
										EndIf		    				
									Next nCount 
								                
								    If nLines > 0        
								       	//Total
								       	cColuna2 := cSimbMoeda + Alltrim(Transform(aArrayAs2[Len(aArrayAs2)][2],aPicture[2]))
										OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines+1)) + "1", aArrayAs2[Len(aArrayAs2)][1])
										OLE_SetDocumentVar(oWord, "var_table4_cell" + AllTrim(Str(nLines+1)) + "2", cColuna2)	 
											
										//passa para o Word a quantidade de linhas que a tabela que a macro "SumDespesas" utilizara.
										OLE_SetDocumentVar(oWord, "var_tablelines4", nLines+1)
								
										OLE_SetDocumentVar(oWord, "var_num_macro", 3)  // Numero para diferenciar a chamada do cabeçalho 	
									
										//Executa a macro 'SumDespesas' criada nos modelos.dot
										OLE_ExecuteMacro(oWord, "SumDespesas")
									
									EndIf			
								EndIf			
									
								nLines2:=0
							    For nCount := 1 to Len(aArrayAst) 
							    	
						    //	If aArrayAst[nCount][4] > 0
							    					    		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Monta variaveis para o Cabecalho  ³					               
						   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						 				If nLines2 == 0 
													
											aGVCab:= GAVR022Cab(1,aArrayAst[nCount][5],aArrayAst[nCount][1])
								                                                                                         				 							                                     
					
									  		For nCount2 := 1 to Len(aGVCab)
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Gerando variaveis para uso no documento. ( cabeçalho)	  ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           
											Next nCount2									    
												               
							  					//passa para o Word a quantidade de linhas que a tabela da macro "DetEventos" utilizara.
												OLE_SetDocumentVar(oWord, 0, 3)          	
										EndIf
								    					    		
										aPicture := GVNFGetPict({"FSI_ASSUNT","FSI_DATA","MEMO","CAMPOVALOR","FSI_CONTRA"},cTipoTempl)    // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
													    		   			                                                                          
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Gerando variaveis do documento (corpo)   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		                			If nCount <> Len(aArrayAst)
		                				cSimbMoeda := "   "
		                			Else 
		                				cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
		                			EndIf	

							   			cColuna4 := cSimbMoeda + Alltrim(Transform(aArrayAst[nCount][4],aPicture[4]))			
								       	nLines2++	 
								       	         
								       	If nCount < Len(aArrayAst)
									       	//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
											cdata:= GAVR022Dat(aArrayAst[nCount][2], cIdioma)      
										Else
										  	cdata :=""	                                       
										EndIf	  
								    	OLE_SetDocumentVar(oWord, "var_table5_cell" + AllTrim(Str(nLines2)) + "1", cdata)             
										OLE_SetDocumentVar(oWord, "var_table5_cell" + AllTrim(Str(nLines2)) + "2", aArrayAst[nCount][3])	    
										OLE_SetDocumentVar(oWord, "var_table5_cell" + AllTrim(Str(nLines2)) + "3", cColuna4)	                                        
										lTabela:= .T.     // tem valores para imprimir
												
							 //	EndIf
								Next nCount 
				       
						 
								If nContAsto2  == nNumAssnt .and. lTabela == .T.   //  No útimo registro, se não for o caso de todas retificas a zero, portanto não tendo impresso nenhuma tabela	       
									OLE_SetDocumentVar(oWord, "var_desp_prim", 1)              // Quebra de página
								Else
									OLE_SetDocumentVar(oWord, "var_desp_prim", 0)
								EndIf
						
								//passa para o Word a quantidade de linhas que a tabela que a macro "DetDespesas" utilizara.
								OLE_SetDocumentVar(oWord, "var_tablelines5", nLines2)
								//Executa a macro 'DetDespesas' criada nos modelos.dot            
								
								OLE_SetDocumentVar(oWord, "var_num_macro", 4)  // Numero para diferenciar a chamada do cabeçalho     
								
								OLE_ExecuteMacro(oWord, "DetDespesas" )
					
							
							Next nContAsto2								
						EndIf				             
			    	EndIf
			    	
			    
					
					If aCFGSUM[nSumCount][1] == "11" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"			  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³                                                                              ³                                                                                               //
					//³				 		11 - SUMARIO DOS EVENTOS 							 				   ³				                   
					//³													                           				³                                                                      //
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				                                                         
					
			        	aSumEventos := GAVR022SEV(FSP->FSP_IDPFAT)      			
			   	        
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Descarrega a impressão																³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
						If Len(aSumEventos) > 0 			
		
					    	//strings de Títulos para a macro SumEventos    		
							Ole_SetDocumentVar(oWord,"var_tit_event",	cString60) 		// SUMÁRIO DOS EVENTOS  		   
				    		Ole_SetDocumentVar(oWord,"var_tit_event1",	cString61)		// Descrição 	
				    		Ole_SetDocumentVar(oWord,"var_tit_event2",	cString62) 		// Valor  
				                                                 
							aEvenDif:={}		            				       
						    nNumEnvt:=0     
						    nIgual:=0	             				       
				  
							// Verifica a quantidade de Assuntos para os eventos diferentes e os adiciona ao array	 					       
							For  nContEnt:= 1 to     (Len(aSumEventos)-1)
							   	For  nJ:= 1 to     nContEnt	 			       				        
									If 	nContEnt <> nJ       
										If aSumEventos[nContEnt][4] == aSumEventos[nJ][4]
							 	  			nIgual:=1      
								  		EndIf	
								  	EndIf		
								Next nJ          
									  	           
							  	If nIgual <>1    
								 	nNumEnvt += 1               
								  	AADD(aEvenDif, {aSumEventos[nContEnt][4]})
								End If      
							    nIgual :=0	  	            
						  	Next nContEnt     
						  			  	
						  	Asort(aEvenDif,,,{ |x,y| x[1]  > y[1] } )                                                                           
					       
					    	// Executa uma vez para cada Evento  diferente
					  	  	For nContEven :=1 to nNumEnvt													                   				  		                            	    	    
								aArrayEven:={}
								nTotvalEv:=0    		
					  			cCodEvent:=	aEvenDif[nContEven][1]    				
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							 	//³  Gera array com apenas os Registros do Assunto comparado (cCodEvent)  ³	  																			               						
				   	 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					   			For nContEven2 := 1 To Len(aSumEventos)          
																		          												                                             
									If AllTrim(aSumEventos[nContEven2][4]) == AllTrim(cCodEvent)
										AADD(aArrayEven,{aSumEventos[nContEven2][1],aSumEventos[nContEven2][2],;
										aSumEventos[nContEven2][3],aSumEventos[nContEven2][4],aSumEventos[nContEven2][5]})
											             
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³  Somar total de Honorários e Despesas		   				      		³						
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nTotvalEv  += aArrayEven[Len(aArrayEven)][2]													
									EndIf
								Next nContEven2 
					 	   
								Asort(aArrayEven,,,{ |x,y| x[5]  < y[5] } )   			    		     			
							  	If Len(aArrayEven) > 0   	     	 		
					  				AADD(aArrayEven,{cString68,nTotvalEv,"","",""})
					  	     	EndIf 
				  	     	 		
								If AllTrim(aCFGSUM[12][2]) == "1"							                                                         		
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ 12.13 - DETALHAMENTO DOS EVENTOS                                |
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							      aDetEventos := GAVR022DEV(FSP->FSP_IDPFAT)
							        			
								   	        
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Descarrega a impressão											    				³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
									If Len(aDetEventos) > 0 				
								
										aArrayEvn2:={}                                                                                           
										nTotvalA:=0          
										
										 //strings de Títulos para a macro DetEventos
				   						Ole_SetDocumentVar(oWord,"var_tit_DetEvent",	cString63)  	// DETALHAMENTO DOS EVENTOS 		   
				 						Ole_SetDocumentVar(oWord,"var_tit_DetEvent1",	cString64)  	// Data 	
				   						Ole_SetDocumentVar(oWord,"var_tit_DetEvent2",	cString65) 	 	// Descrição 		    		
			 	    		   			Ole_SetDocumentVar(oWord,"var_tit_DetEvent3",	cString66)  	// Valor 	
										
								  
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  		//³  Gera array com apenas os Registros do Assunto/Evento comparado (cCodEvent)   ³  																			               						
				   		 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ														        
										For nContEven2 := 1 To Len(aDetEventos)          
										   																									          												                                             
											If AllTrim(aDetEventos[nContEven2][6]) == AllTrim(cCodEvent)
												AADD(aArrayEvn2,{aDetEventos[nContEven2][1],aDetEventos[nContEven2][2],;
												aDetEventos[nContEven2][3],aDetEventos[nContEven2][4]})
													           
							  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  				//³  Somar total do Assunto/evento							 	               ³
						  				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	
												nTotvalA  += aArrayEvn2[Len(aArrayEvn2)][4]													
											EndIf
										Next nContEven2 
									 	       
										Asort(aArrayEvn2,,,{ |x,y| x[1]  < y[1] } )   			    		     			
										If Len(aArrayEvn2) > 0   	     	 		
									   		AADD(aArrayEvn2,{"","","",nTotvalA})
									   	EndIf 
										
										aPicture := GVNFGetPict({"FSR_MSIDEN","FSR_DATA","MEMO","CAMPOVALOR"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma	                                                                           
									    
								 		OLE_SetDocumentVar(oWord, "var_event_prim", 0)                 // Variável para indicar que não é para quebrar página
										OLE_SetDocumentVar(oWord, "var_event_cab_tit", 0)             // Variável indica para não imprimir cabeçalho
										For nCount := 1 to Len(aArrayEvn2)                                                          
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Gerando variaveis do documento                                        ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
											If aArrayEvn2[nCount][4] > 0
					              			If nCount <> Len(aArrayEvn2)
			      	          				cSimbMoeda := "   "
			         	       			Else 
		   	         	    				cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
		      	         	 			EndIf	

							  					cColuna3 := cSimbMoeda + Alltrim(Transform(aArrayEvn2[nCount][4],aPicture[4]))	   
						  			  
	  									      If nCount < Len(aArrayEvn2)
									    	   	//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
	  												cdata:= GAVR022Dat(aArrayEvn2[nCount][2], cIdioma)      
												Else
											  		cdata := cString68	                                       
												EndIf                                           
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "1", cdata)
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "2", aArrayEvn2[nCount][3])	
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "3", cColuna3)					
											EndIf	
										Next nCount 
									
										//passa para o Word a quantidade de linhas que a tabela que a macro "DetEventos" utilizara.
										OLE_SetDocumentVar(oWord, "var_tablelines7", Len(aArrayEvn2))  
										
										OLE_SetDocumentVar(oWord, "var_num_macro", 6)  // Numero para diferenciar a chamada do cabeçalho 
									
										//Executa a macro "DetEventos" criada nos modelos.dot
										OLE_ExecuteMacro(oWord, "DetEventos")
																		
									EndIf         
								EndIf
					
								aPicture := GVNFGetPict({"FTO_DESCRI","CAMPOVALOR"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
						             
								For nContEven2 := 1 to Len(aArrayEven)        
									
									If aArrayEven[nContEven2][2] > 0							
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Monta variaveis para o Cabecalho					 		             ³
							   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							 			If nContEven2 == 1 // .and. 	     aArrayAst[nCount][2] <> "TOTAL"				
											aGVCab:= GAVR022Cab(1,aArrayEven[nContEven2][3],aArrayEven[nContEven2][4])
									                                                                                                                      
											For nCount2 := 1 to Len(aGVCab)
								 				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							 					//³ Gerando variaveis para uso no documento(cabeçalho) ³           
							  			 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
												OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           
									 		Next nCount2									    
									             
											OLE_SetDocumentVar(oWord, 0, 3)          	
										EndIf  
									
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								 		//³ Gerando variaveis para uso no documento (corpo)                ³  
								 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                				If nContEven2 <> Len(aArrayEven)
		                				cSimbMoeda := "   "
	                				Else 
	                					cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")
		                			EndIf	

								  		cColuna2 := cSimbMoeda + Alltrim(Transform(aArrayEven[nContEven2][2],aPicture[2]))			
										OLE_SetDocumentVar(oWord, "var_table6_cell" + AllTrim(Str(nContEven2)) + "1", aArrayEven[nContEven2][1])
										OLE_SetDocumentVar(oWord, "var_table6_cell" + AllTrim(Str(nContEven2)) + "2", cColuna2)
							      EndIf
								Next nContEven2 								
														
						   	If nContEven == nNumEnvt                                       			                   
									OLE_SetDocumentVar(oWord, "var_event_prim", 1)   // variável indica a macro para quebrar página 							
								Else		 	
					   			OLE_SetDocumentVar(oWord, "var_event_prim", 0)        
					        	EndIf		 	
					        	                 
								//passa para o Word a quantidade de linhas que a tabela que a macro "SumEventos" utilizara.
								OLE_SetDocumentVar(oWord, "var_tablelines6", Len(aArrayEven))
								//Executa a macro 'SumAssuntos' criada nos modelos.dot       
								OLE_SetDocumentVar(oWord, "var_num_macro", 5)  // Numero para diferenciar a chamada do cabeçalho 
								OLE_ExecuteMacro(oWord, "SumEventos")
									
							Next nContEven
						EndIf
						EndIf
					EndIf		
			
					If aCFGSUM[nSumCount][1] == "12" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1" .AND. aCFGSUM[12][2] == "-1"	
					
			  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³                                                                              ³                                                                                               //
				//³						12 - DETALHAMENTO DOS EVENTOS 			   			 		   ³				                   
				//³													                           			   ³                                                                       //
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
													                                                         		
		           	aDetEventos := GAVR022DEV(FSP->FSP_IDPFAT)    			
			   	                        
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Descarrega a impressão				 												³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
						If Len(aDetEventos) > 0 			
					        
		   	         //strings de Títulos para a macro DetEventos
					 		Ole_SetDocumentVar(oWord,"var_tit_DetEvent",	cString63)  	// DETALHAMENTO DOS EVENTOS 		   
					 		Ole_SetDocumentVar(oWord,"var_tit_DetEvent1",	cString64)  	// Data 	
				   		Ole_SetDocumentVar(oWord,"var_tit_DetEvent2",	cString65) 	 	// Descrição 		    		
				 	    	Ole_SetDocumentVar(oWord,"var_tit_DetEvent3",	cString66)  	// Valor 	  	

				 			aEvenDif:={}		             				       
						    nNumEnvt:=0     
						    nIgual:=0	             		  
						  	// Verifica a quantidade de Assuntos diferentes e as adiciona ao array	 				       
					  		For  nContEnt:= 1 to     (Len(aDetEventos)-1)
							   	For  nJ:= 1 to     nContEnt	       				        
									If 	nContEnt <> nJ       
										If aDetEventos[nContEnt][6] == aDetEventos[nJ][6]
						 	  				nIgual:=1      
							  			End-If	
							  		EndIf		
								Next nJ          
								  	           
							  	If nIgual <>1    
								 	nNumEnvt += 1               
								  	AADD(aEvenDif, {aDetEventos[nContEnt][6]})
								End If      
								    nIgual :=0  	            
					  		Next nContEnt     
					  			  	
					  		Asort(aEvenDif,,,{ |x,y| x[1]  > y[1] } )
					           
					       // Executa uma vez para cada evento diferente
							For nContEven :=1 to nNumEnvt					
															                   				  		                               	    
								aArrayEven:={}
								nTotHorasA :=0  
								nTotvalA:=0    		
				  				cCodEvent:=	aEvenDif[nContEven][1]					 			
				  		  
				  				
				  				If Len(aDetEventos) > 0 				
								
										aArrayEvn2:={}
										nTotvalA:=0    
									   
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Gera array com apenas os Registros do Evento comparado (cCodEvent)  ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
																						        
										For nContEven2 := 1 To Len(aDetEventos)          
																						          												                                             
											If AllTrim(aDetEventos[nContEven2][6]) == AllTrim(cCodEvent)
												AADD(aArrayEvn2,{aDetEventos[nContEven2][1],aDetEventos[nContEven2][2],;
												aDetEventos[nContEven2][3],aDetEventos[nContEven2][4],aDetEventos[nContEven2][5],aDetEventos[nContEven2][6]})
													           
											   
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Somar total do evento  				  ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
	
												nTotvalA  += aArrayEvn2[Len(aArrayEvn2)][4]													
											EndIf
										Next nContEven2 
									 	       
										Asort(aArrayEvn2,,,{ |x,y| x[1]  < y[1] } )   			    		     			
											If Len(aArrayEvn2) > 0   	     	 		
									   			AADD(aArrayEvn2,{"",cString68,"",nTotvalA})
									   	    EndIf 
										
										aPicture := GVNFGetPict({"FSR_MSIDEN","FSR_DATA","MEMO","CAMPOVALOR"},cTipoTempl)	 // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma                                                                           
									                                                        
									
										For nCount := 1 to Len(aArrayEvn2)         

											If aArrayEvn2[nCount][4] > 0										                          
												//Impressão de Cabeçalho
												If nCount == 1  .and. aArrayEvn2[nCount][1] <> cString68
													aGVCab:= GAVR022Cab(1,aArrayEvn2[nCount][5],aArrayEvn2[nCount][6])                                                                                
												   
											   
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³ Gerando variaveis do documento (cabeçalho) 		  							³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 						                                       				 							                                     
													For nCount2 := 1 to Len(aGVCab)
									 						
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "1", aGVCab[nCount2][1])
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "2", aGVCab[nCount2][2])
													OLE_SetDocumentVar(oWord, "var_cab_cell" + AllTrim(Str(nCount2)) + "3", aGVCab[nCount2][3])           
													Next nCount2									    
											  	    							               
													OLE_SetDocumentVar(oWord, 0, 3)          	
												EndIf
										   										                                                         
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Gerando variaveis do documento (corpo)  ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												If nCount <> Len(aArrayEvn2)
													cSimbMoeda := "  "
												Else
													cSimbMoeda := If(cIdioma == "POR","R$ ", "R$ ")												
												EndIf
													
							  					cColuna3 := cSimbMoeda + Alltrim(Transform(aArrayEvn2[nCount][4],aPicture[4]))		
									      	If nCount < Len(aArrayEvn2)
									    	   	//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
													cdata:= GAVR022Dat(aArrayEvn2[nCount][2], cIdioma)      
												Else
											  		cdata :=""	                                       
												EndIf   
											 	
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "1", cData)
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "2", aArrayEvn2[nCount][3])	
												OLE_SetDocumentVar(oWord,"var_table7_cell" + AllTrim(Str(nCount)) + "3", cColuna3)					
											EndIf	
										Next nCount 

								   	If nContEven == nNumEnvt                                       			                   
												OLE_SetDocumentVar(oWord, "var_event_prim", 1)   // variavel indica para a macro quebrar página 							
										Else		 	
			                      		OLE_SetDocumentVar(oWord, "var_event_prim", 0)        
			                   	EndIf		 
								          	
										//passa para o Word a quantidade de linhas que a tabela que a macro "DetEventos" utilizara.
										OLE_SetDocumentVar(oWord, "var_tablelines7", Len(aArrayEvn2))        
										OLE_SetDocumentVar(oWord, "var_event_cab_tit", 1)      
									                                                           		
										OLE_SetDocumentVar(oWord, "var_num_macro", 6)  // Numero para diferenciar a chamada do cabeçalho 
										//Executa a macro 'SumAssuntos' criada nos modelos.dot
										OLE_ExecuteMacro(oWord, "DetEventos")
																		
									EndIf					
							Next nContEven				
					EndIf			  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Executa ponto de entrada para Sumarios definido por Usuario...        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If aCFGSUM[nSumCount][1] > "12" .AND. AllTrim(aCFGSUM[nSumCount][2]) == "1"
						If ExistBlock("GVR022SUM")
							ExecBlock("GVR022SUM",.F.,.F.)
						EndIf										                                                         		
					EndIf 
				EndIf		

			Next nSumCount			
			
			//Executa a macro 'Finaliza' ,criada nos modelos.dot, para evitar que seja impresso uma página em branco no final  
//		   nNumPag:= OLE_ExecuteMacro(oWord, "Finaliza")		
				    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³	Impressao direto na porta da impressora						     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aReturn[5] == 2 .or. aReturn[5] == 3 	//Impressao em spool ou direto na porta da impressora
			//	If mv_par03 == 1
			//		OLE_PrintFile( oWord, "PART",1,1,1) 
			 //	ElseIf mv_par03 == 2	  
					OLE_PrintFile( oWord, "ALL",1,1,1)
			 //	EndIf			 	
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar arquivo no diretório Relato    		 										 				³
				//³ Caso encontre arquivo ja gerado no server com o mesmo nome, apaga primeiramente antes ³
				//³ de gerar a nova impressao. 									                         			³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				If lUseFireWal

					If File( Alltrim( cQPathRelt + wnRel ) )
						Ferase( Alltrim( cQPathRelt + wnRel ) )
					EndIf                                                 
				 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao em disco, spool ou e-mail   							                     		³                                       
					//³ Observação: Não usar OLE_SaveFile porque existe macros de segurança anti-virus no     ³     
					//³ cliente que derrubam a aplicação e solicitam a gravação do .DOT original.             ³
					//³  OLE_SaveFile( oWord )																  						³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nHdlLog == Nil // Ainda nao criou arquivo de log
					
						nHdlLog := FCreate(AllTrim(GetMV("MV_GAVDOTP",,""))+"\Log\"+DtoS(dDataBase)+StrTran(Time(),":","")+".txt")
						
					EndIf
					
					If nHdlLog > 0
						
						FWrite(nHdlLog,wnRel+CRLF)
						
					EndIf
					
		 			OLE_SaveAsFile( oWord,( AllTrim(GetMV("MV_GAVDOTP",,"")) + wnRel ), , , .f., oleWdFormatDocument )
/*
				Else	
					OLE_SaveFile( oWord )

				EndIf								                                      */
			EndIf       
		      
		 	OLE_CloseFile( oWord )                           
//		  	OLE_CloseLink( oWord ) 	          
		
		Next nLoopRev
		
		FSP->(DbSkip())
		
	EndDo   
	
Next nContId	

OLE_CloseLink( oWord ) 	          

If ValType(nHdlLog) == "N" .And. nHdlLog > 0

	FClose(nHdlLog)
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo que foi usado como Modelo (.DOT)	           	  		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpDados
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se impressao em disco, chama o gerenciador de impressao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aReturn[5]==1
		DbCommitAll()
/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo ja no diretorio de trabalho.        				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lUseFireWall
			If File( Alltrim( cQPathRelt + cTxtWord ) )
				Ferase( Alltrim( cQPathRelt + cTxtWord ) )
			EndIf                                                 
			QA_OPENARQ(GetMV("MV_GAVDOTP",,"")+wnrel )			
		Else
			QA_OPENARQ( wnrel )
		EndIf			*/
	EndIf
Endif

MS_FLUSH()

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022Cab³ Autor ³ Jose Lucas            ³ Data ³ 02/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022Cab()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022Cab(nCab,cContrato,cAssunto)
Local aArea := GetArea()
Local aGVCab := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar no arquivo de Assuntos				 			      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSB->( DbSetOrder(3))
FSB->( DbSeek(xFilial("FSB")+cContrato+cAssunto))		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar no arquivo de Clientes 				 			      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->( DbSetOrder(1))
SA1->( DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montar as variaveis para o cabecalho			 			  		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          

AADD(aGVCab,{cString70, FSP->FSP_NUMPFA,cString71+DTOC(FSP->FSP_DATA)})
//AADD(aGVCab,{cString70, FSP->FSP_NUMPFA,cString71+FSP->FSP_DATA})
AADD(aGVCab,{cString72,SA1->A1_COD, SA1->A1_NOME})     
AADD(aGVCab,{cString73,FSB->FSB_CODIGO,SUBS(FSB->FSB_DESCRI,1,150)})     
                                                                                                                                                                                                     
	
	
RestArea(aArea)
Return   aGVCab

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |GAVR022Intervalo()³ Autor ³ Joeudo Santana   ³ Data ³20/02/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Intervalo de Datas		     	                     ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022Intervalo()  			                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Intervalo de Datas	                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function  GAVR022Intervalo(cIdPreFat)

Local aArea := GetArea()       
Local aFatInterv:={}
Local cQuery := ""
Local cAliasQry := GetNextAlias()
Local lPerFTC	:= .F.

FTP->(DbOrderNickName("FTP_IDPFAT"))

FTP->(DbSeek(xFilial("FTP")+AllTrim(cIdPreFat)))

lPerFTC := FTP->FTP_CNDFIN $ '05|06|09|10'
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Intervalo de datas	    										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		
If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf      
    						    
If lPerFTC

	cQuery := "SELECT MIN(FTC_DATINI) DATAINI, MAX(FTC_DATFIN) DATAFIN "
	cQuery += "  FROM " + RetSqlName("FTC") + " "
	cQuery += " WHERE FTC_FILIAL = '" + xFilial("FTC") + "' "
	cQuery += "   AND FTC_IDPFAT = '" + cIdPreFat + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	
Else

	cQuery := "SELECT MIN(FSL_DATA) DATAINI, MAX(FSL_DATA) DATAFIN "
	cQuery += "  FROM " + RetSqlName("FSL") + " "
	cQuery += " WHERE FSL_FILIAL = '" + xFilial("FSL") + "' "
	cQuery += "   AND FSL_IDPFAT = '" + cIdPreFat + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += "UNION "
	cQuery += "SELECT MIN(FSI_DATA) DATAINI, MAX(FSI_DATA) DATAFIN "
	cQuery += "  FROM " + RetSqlName("FSI") + " "
	cQuery += " WHERE FSI_FILIAL = '" + xFilial("FSI") + "' "
	cQuery += "   AND FSI_IDPFAT = '" + cIdPreFat + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += "UNION "
	cQuery += "SELECT MIN(FSR_DATA) DATAINI, MAX(FSR_DATA) DATAFIN "
	cQuery += "  FROM " + RetSqlName("FSR") + " "
	cQuery += " WHERE FSR_FILIAL = '" + xFilial("FSR") + "' "
	cQuery += "   AND FSR_IDPFAT = '" + cIdPreFat + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	
EndIf

cQuery := ChangeQuery(cQuery)                                  

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
TcSetField(cAliasQry,"DATAINI","D", 08, 0)
TcSetField(cAliasQry,"DATAFIN","D", 08, 0)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasQry)->(DbGoTop())
If !(cAliasQry)->(Eof())

	aFatInterv := { (cAliasQry)->DATAINI,(cAliasQry)->DATAFIN }
	(cAliasQry)->(DbSkip())

	While !(cAliasQry)->(Eof())

		aFatInterv[1] := If(Empty(aFatInterv[1]) .Or. (cAliasQry)->DATAINI < aFatInterv[1],;
									(cAliasQry)->DATAINI,;
									aFatInterv[1])
		aFatInterv[2] := If(Empty(aFatInterv[2]) .Or. (cAliasQry)->DATAFIN > aFatInterv[2],;
									(cAliasQry)->DATAFIN,;
									aFatInterv[2])
		
		(cAliasQry)->(DbSkip())
		
	EndDo
	
EndIf

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return(aFatInterv)         
         
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAVR022ENT ³ Autor ³ Joeudo Santana      ³ Data ³15/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Nome e Numero da Entidade                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022ENT() 	   			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Nome e Numero da Entidade                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GAVR022Ent(cCodCli,cLojaCli,nIdPreFat)
Local aArea := GetArea()
Local cQuery := "" 
Local aEntidade:={} 
Local nCount:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Nome e Numero da Entidade  						 			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFSP") > 0
	RPTFSP->(DbCloseArea())
EndIf

cQuery := "Select FSP.FSP_ENTIDA, FSP.FSP_CODENT "    
cQuery += "  From " 
cQuery += RetSqlName("FSP") + " FSP "	 			
cQuery += " WHERE FSP.FSP_FILIAL ='" + xFilial("FTR") + "'"      
cQuery += "  AND FSP.FSP_LOJA = '"+cLojaCli+ "'" 
cQuery += "  AND FSP.FSP_CODCLI ='"+cCodCli +"'
cQuery += "  AND FSP.D_E_L_E_T_ = ' ' "	
cQuery += "  AND FSP.FSP_IDPFAT = '" + nIdPreFat + "' " 	
cQuery := ChangeQuery(cQuery)
                               
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSP', .F., .T.)

TcSetField("RPTFSP","FSP_ENTIDA","C",1,0)
TcSetField("RPTFSP","FSP_CODENT","C",11,0)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFSP->(DbGoTop())

While !RPTFSP->(EOF())
    
	nCount ++
	AADD(aEntidade,{RPTFSP->FSP_ENTIDA,;  	
                    RPTFSP->FSP_CODENT})  	  								  		   	
	RPTFSP->(DbSkip())
End   
RestArea(aArea)
Return(aEntidade)                                                              

            
                                                                                           
              
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAVR022TMK() ³ Autor ³ Joeudo Santana    ³ Data ³15/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Resumo por Timekeeper                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022TMK()    	  			                   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Resumo por Timekeeper                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GAVR022TMK(cCodCli,cLojaCli,nIdPreFat)

Local aArea := GetArea()
Local aTimekeeper := {}
Local cQuery := ""  
Local nValtot :=0
Local nHoratot :=0
Local nCount := 0
Local nPosTMK := 0       
Local nHoras := 0
Local nValor := 0
Local nValAux	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Resumo por Timekeeper											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFT2") > 0
	RPTFT2->(DbCloseArea())
EndIf  
   				    
cQuery := "SELECT FSA.FSA_CODIGO, FT2.FT2_DESCRI, FSA.FSA_APELID, FSL.FSL_DATA, FSL.FSL_SALDO , FSL.FSL_HRCENT, FSL.FSL_VLRUNI, FSL.FSL_MSIDEN, FSA.FSA_CATEG"  
cQuery += "  FROM " 
cQuery += RetSqlName("FSA") + " FSA "
cQuery += "INNER JOIN " + RetSqlName("FSL") + " FSL "
cQuery += "   ON FSL.FSL_TIMEK = FSA.FSA_CODIGO "
cQuery += "  AND FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "  
cQuery += "  AND FSL.FSL_IDPFAT = '" + nIdPreFat + "' "
cQuery += "  AND FSL.FSL_APPRIM != '1' "
cQuery += "  AND FSL.D_E_L_E_T_ = ' ' "
If lQuebraRev
	cQuery += " AND FSL.FSL_ASSUNT IN " + cAssuntoPF + " "
EndIf
cQuery += "LEFT OUTER JOIN " + RetSqlName("FT2") + " FT2 "
cQuery += "   ON FT2.FT2_CODENT = FSA_CATEG "
cQuery += "  AND FT2.FT2_FILIAL = '" + xFilial("FT2") + "' "
cQuery += "  AND FT2.FT2_ENTIDA = 'FSJ' "
cQuery += "  AND FT2.FT2_SEQUEN = '002' "
cQuery += "  AND FT2.D_E_L_E_T_ = ' ' "
cQuery += "WHERE FSA.FSA_FILIAL = '" + xFilial("FSA") + "' " 
cQuery += "  AND FSA.FSA_SEQ    = '"+Space(TamSX3("FSA_SEQ")[1])+"' "
cQuery += "  AND FSA.D_E_L_E_T_ = ' ' " 
cQuery += " Order by FSA.FSA_CATEG,FSA.FSA_CODIGO "
cQuery := ChangeQuery(cQuery)                                

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFT2', .F., .T.)

TcSetField("RPTFT2","FSL_DATA"  ,"D",08,0)    
TcSetField("RPTFT2","FSL_SALDO","N",TamSX3("FSL_SALDO")[1],TamSX3("FSL_SALDO")[2])
TcSetField("RPTFT2","FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
TcSetField("RPTFT2","FSL_HRCENT" ,"N",TamSX3("FSL_HRCENT")[1],TamSX3("FSL_HRCENT")[2])

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFT2->(DbGoTop())

While !RPTFT2->(EOF())    
  	
	nValAux := If(cMoeda=='1',;
									RPTFT2->FSL_VLRUNI,;
									Round(xMoeda(RPTFT2->FSL_VLRUNI,Val(cMoeda),1,RPTFT2->FSL_DATA,,nTaxaCont,nTaxaCont),0))

  	If mv_par07 == 1    
  	
		nHoras:= RPTFT2->FSL_HRCENT  
		nValor:= nHoras * nValAux

		FS8->(DbSetOrder(1))
		If FS8->(DbSeek(xFilial("FS8")+"FSL"+RPTFT2->FSL_MSIDEN))               

			While FS8->FS8_FILIAL == xFilial("FS8").and. FS8->FS8_ALIAS == "FSL"  .and. FS8->FS8_IDPAI == RPTFT2->FSL_MSIDEN

			   If FS8->FS8_CODCRI <> cCodRetPar .AND. FS8->FS8_CODCRI <> cCodRet015
					If EMPTY(FS8->FS8_ORIGEM)
						If FS8->FS8_FATUR == "1"         
							nHoras+= FS8->FS8_VLROP
							nValor:= nHoras * nValAux
						ElseIf FS8->FS8_FATUR == "2"       
				   			nHoras-=  FS8->FS8_VLROP
							nValor:= nHoras * nValAux
						EndIf  				 	
		     		EndIf          
		     	EndIf	
	   	  	FS8->(DbSkip())
	     	End	
		EndIf
	Else                                           
		If (nDescContr + nDescEspec + nRetAplic + nDescCFina) != 0
			nHoras := GVR022RDES(RPTFT2->FSL_MSIDEN,RPTFT2->FSL_SALDO)	
	   Else
   	 	nHoras := RPTFT2->FSL_SALDO
	   EndIf
		nValor := nHoras * nValAux
	EndIf	

	If nValor <> 0   
		nCount ++
		nPosTmk := Ascan(aTimeKeeper,{ |x| AllTrim(x[5]) == AllTrim(RPTFT2->FSA_CODIGO)})
		If nPosTMK > 0
			aTimeKeeper[nPosTmk][3] += nHoras
			aTimeKeeper[nPosTmk][4] += nValor
		Else	
			AADD(aTimekeeper,{RPTFT2->FT2_DESCRI,;    
  						  RPTFT2->FSA_APELID,; 
  						  nHoras,;
					  	  nValor,;
				  		  RPTFT2->FSA_CODIGO})								  		  
	  	EndIf          
	EndIf  	
  	nHoraTot := nHoraTot + nHoras
  	nValtot := nValtot + nValor
  	
	RPTFT2->(DbSkip())
 
End 
If Len(aTimekeeper) > 0
	AADD(aTimekeeper,{"",cString68,nHoratot,nValtot})
EndIf
RestArea(aArea)
Return( aTimekeeper )                                               

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAVR022SA³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Sumario de Assuntos correspondente    ³±±
±±³          ³ a Fatura.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022SA()    				            				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Sumario de Assuntos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         

Static Function GAVR022SA(cCodCli,cLojaCli,nIdPreFat)
Local aArea := GetArea()
Local aAssuntos := {}       
Local cQuery	:= ""       
Local cAreaPrat := ""
Local cContrato := ""
Local cCAssunto := ""
Local cDescricao:= ""
Local nVlHonor	:= 0
Local nVlDesp	:= 0   
Local nValEven	:= 0
Local nTotHonor := 0
Local nTotVlDesp:= 0    
Local nTotVlEven:= 0
Local nCount	:= 0     
Local nHoras	:= 0
Local nValor	:= 0                  
Local nValAux	:= 0
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DE ASSUNTOS POR AREA  					                ³                                    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFSL") > 0
	RPTFSL->(DbCloseArea())
EndIf
							
  
If ! Empty(nIdPreFat)
	cQuery := "Select 	FSB.FSB_CONTRA, FSB.FSB_CODIGO, FSB.FSB_AREAPR, FSB.FSB_DESCRI, FSB.FSB_PROCES, FSB.FSB_VARA, FSB.FSB_FORO, "
	cQuery += " 0.00 FSI_VLDESP, FSL.FSL_SALDO , FSL.FSL_VLRUNI, FSL.FSL_HRCENT,FSL.FSL_MSIDEN, 0.00 FSR_VLREAL, FSL_DATA DATAAPO"
	cQuery += "  From "
	cQuery += RetSqlName("FSB") + " FSB, "
	cQuery += RetSqlName("FSL") + " FSL "				
	cQuery += "Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
	cQuery += "  And FSL.FSL_IDPFAT = '" + nIdPreFat + "' "
	cQuery += "  AND FSL.FSL_APPRIM != '1' "
	If lQuebraRev
		cQuery += " AND FSL.FSL_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	cQuery += "  And FSL.D_E_L_E_T_ = ' ' "	
	cQuery += "  And FSL.FSL_CONTRA = FSB.FSB_CONTRA  
	cQuery += "  And FSL.FSL_ASSUNT = FSB.FSB_CODIGO  
	cQuery += "  And FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
	cQuery += "  And FSB.D_E_L_E_T_ = ' ' "	
	cQuery += " UNION ALL "
	cQuery += "Select  FSB.FSB_CONTRA, FSB.FSB_CODIGO, FSB.FSB_AREAPR, FSB.FSB_DESCRI, FSB.FSB_PROCES, FSB.FSB_VARA, FSB.FSB_FORO, "
	cQuery += "(FSI.FSI_SALDO * FSI.FSI_VLRUNI) FSI_VLDESP, 0.00 ,  0.00,  0.00, FSI.FSI_MSIDEN, 0.00 FSR_VLREAL, FSI.FSI_DATA DATAAPO"
	cQuery += "  From "
	cQuery += RetSqlName("FSB") + " FSB, "
	cQuery += RetSqlName("FSI") + " FSI "				
	cQuery += "Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "  
	cQuery += "  And FSI.FSI_IDPFAT = '" + nIdPreFat + "' "
	If lQuebraRev
		cQuery += " AND FSI.FSI_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	cQuery += "  And FSI.D_E_L_E_T_ = ' ' "	
	cQuery += "  And FSI.FSI_CONTRA = FSB.FSB_CONTRA  "
	cQuery += "  And FSI.FSI_ASSUNT = FSB.FSB_CODIGO  "
	cQuery += "  And FSI.FSI_APPRIM != '1' "
	cQuery += "  And FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "  
	cQuery += "  And FSB.D_E_L_E_T_ = ' ' "	                         
	cQuery += " UNION ALL "	
	cQuery += " Select  FSB.FSB_CONTRA, FSB.FSB_CODIGO, FSB.FSB_AREAPR, FSB.FSB_DESCRI, FSB.FSB_PROCES, FSB.FSB_VARA, FSB.FSB_FORO, "
	cQuery += " 0.00 FSI_VLDESP, 0.00 , 0.00,  0.00, FSR.FSR_MSIDEN, FSR.FSR_VLREAL, FSR.FSR_DATA DATAAPO"
	cQuery += "  From "	
	cQuery += RetSqlName("FSB") + " FSB, "
	cQuery += RetSqlName("FSR") + " FSR "    
	cQuery += "Where FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "  	    
	cQuery += "  And FSR.FSR_IDPFAT = '" + nIdPreFat + "' "	    
	If lQuebraRev
		cQuery += " AND FSR.FSR_ASSUNT IN " + cAssuntoPF + " "
	EndIf	  
	cQuery += "  And FSR.D_E_L_E_T_ = ' ' "	
	cQuery += "  And FSR.FSR_CONTRA = FSB.FSB_CONTRA  "
	cQuery += "  And FSR.FSR_ASSUNT = FSB.FSB_CODIGO  "
	cQuery += "  And FSR.FSR_ANTREC != '1' "
	cQuery += "  And FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "  
	cQuery += "  And FSB.D_E_L_E_T_ = ' ' "	 	
	
	cQuery += "  order by FSB_CODIGO "	 
	cQuery := ChangeQuery(cQuery)

	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSL', .F., .T.)
	
	TcSetField("RPTFSL","DATAAPO","D",8,0)   
	TcSetField("RPTFSL","FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
	TcSetField("RPTFSL","FSL_HRCENT","N",TamSX3("FSL_SALDO")[1],TamSX3("FSL_SALDO")[2])	
	TcSetField("RPTFSL","FSI_VLDESP","N",TamSX3("FSP_VLDESP")[1],TamSX3("FSP_VLDESP")[2])     
	TcSetField("RPTFSL","FSR_VLREAL","N",TamSX3("FSR_VLREAL")[1],TamSX3("FSR_VLREAL")[2])
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array		        ³                                                 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RPTFSL->(DbGoTop())

	While !RPTFSL->(EOF())      
	
   	cContrato := RPTFSL->FSB_CONTRA
		cCAssunto := RPTFSL->FSB_CODIGO   
	 	cAreaPrat := RPTFSL->FSB_AREAPR      	 	
		cDescricao := AllTrim(RPTFSL->FSB_DESCRI)     
		IF !EMPTY(FSB_PROCES)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFSL->FSB_PROCES)
		EndIf   
		IF !EMPTY(FSB_VARA)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFSL->FSB_VARA)
		EndIf    
		IF !EMPTY(FSB_FORO)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFSL->FSB_FORO)
		EndIf      		                                                   
		
		cDescricao:= upper(cDescricao)
				
		While !RPTFSL->(EOF()) .and.;
			 	RPTFSL->FSB_CONTRA == cContrato .and.;
			 	RPTFSL->FSB_CODIGO == cCAssunto .and.;
			 	RPTFSL->FSB_AREAPR == cAreaPrat			  	
			
				nValAux := If(cMoeda=='1',;
										RPTFSL->FSL_VLRUNI,;
										Round(xMoeda(RPTFSL->FSL_VLRUNI,Val(cMoeda),1,RPTFSL->DATAAPO,,nTaxaCont,nTaxaCont),0))

		    If mv_par07 == 1      
		        nHoras:= RPTFSL->FSL_HRCENT
			 	  nValor:= nHoras * nValAux
		
				FS8->(DbSetOrder(1))
				If FS8->(DbSeek(xFilial("FS8")+"FSL"+RPTFSL->FSL_MSIDEN))           
				   While FS8->FS8_FILIAL == xFilial("FS8").and. FS8->FS8_ALIAS == "FSL"  .and. FS8->FS8_IDPAI == RPTFSL->FSL_MSIDEN 
				    	If FS8->FS8_CODCRI <> cCodRetPar .AND. FS8->FS8_CODCRI == cCodRet015
							If EMPTY(FS8->FS8_ORIGEM)
								If FS8->FS8_FATUR == "1"         
									nHoras+= FS8->FS8_VLROP
									nValor:= nHoras * nValAux
								ElseIf FS8->FS8_FATUR == "2"       
							   		nHoras-=  FS8->FS8_VLROP
								   	nValor:= nHoras * nValAux
								EndIf  				 	
				     		EndIf    
				     	EndIf	
			     		FS8->(DbSkip())
			     	End	  
			     EndIf	
			Else        
		    
	    		If (nDescContr + nDescEspec + nRetAplic + nDescCFina) != 0
					nHoras := GVR022RDES(RPTFSL->FSL_MSIDEN,RPTFSL->FSL_SALDO)	
			    Else
			    	nHoras := RPTFSL->FSL_SALDO
			    EndIf
				
				nValor := nHoras * nValAux

			EndIf	
					 
		   	nVlHonor += nValor
				If RPTFSL->FSI_VLDESP > 0
	   			nVlDesp  += If(cMoeda=='1',RPTFSL->FSI_VLDESP,Round(xMoeda(RPTFSL->FSI_VLDESP,Val(cMoeda),1,DATAAPO,,nTaxaCont,nTaxaCont)+0.005,2))
	   		EndIf
				If RPTFSL->FSR_VLREAL > 0	   		
	   			nValEven += If(cMoeda=='1',RPTFSL->FSR_VLREAL,Round(xMoeda(RPTFSL->FSR_VLREAL,Val(cMoeda),1,DATAAPO,,nTaxaCont,nTaxaCont)+0.005,2))
	   		EndIf
			
			RPTFSL->(DbSkip())     
			
		End
			
		nCount ++
		AADD(aAssuntos,{cAreaPrat,cCAssunto,cDescricao, nVlHonor, nVlDesp, nValEven})								  		  

	  	nTotHonor  += aAssuntos[nCount][4]
	   nTotVlDesp += aAssuntos[nCount][5]     
   	nTotVlEven += aAssuntos[nCount][6]
   		
      nVlHonor := 0
	   nVlDesp := 0     
   	nValEven := 0
   	  
    End
	If Len(aAssuntos) > 0
		AADD(aAssuntos,{"","",cString68,nTotHonor,nTotVlDesp, nTotVlEven})
	EndIf
EndIf	
RestArea(aArea)
Return( aAssuntos )  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022SHT³ Autor ³ Jose Lucas            ³ Data ³ 02/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com sumarios das Horas Trabalhadas e        ³±±
±±³          ³ correspondente aos apontamentos da Fatura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022SHT()    				                       	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Sumario de Horas Trabalhadas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022SHT(nIdPreFat)
Local aArea := GetArea()
Local aHorasTrab := {}
Local cQuery := ""
Local nTotSHTrab := 0            
Local nHorasTot :=0
Local nTotalTk := 0
Local nTaxa:= 0
Local nCount := 0      
Local nHoras := 0
Local nValor := 0
Local nValAux := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DAS HORAS TRABALHADAS								   	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
If Select("RPTFSA") > 0
	RPTFSA->(DbCloseArea())
EndIf
							

If ! Empty(nIdPreFat)

	cQuery := "Select FSA.FSA_SIGLA, FSA.FSA_APELID, FSL.FSL_SALDO, FSL_CONTRA, FSL_ASSUNT,FSL.FSL_HRCENT, FSL.FSL_VLRUNI, FSL.FSL_MSIDEN, FSA.FSA_CATEG, FSL.FSL_DATA "
	cQuery += "  From " 
	cQuery += RetSqlName("FSA") + " FSA, "
	cQuery += RetSqlName("FSL") + " FSL "		
	cQuery += "WHERE FSA.FSA_FILIAL = '"+xFilial("FSA")+"' "  
	cQuery += "  AND FSL.FSL_FILIAL = '"+xFilial("FSL")+"' "	
	cQuery += "  AND FSL.FSL_IDPFAT = '" + nIdPreFat + "' "
	cQuery += "  AND FSA.FSA_CODIGO = FSL.FSL_TIMEK "	
	cQuery += "  AND FSA.D_E_L_E_T_ = ' ' "  
	cQuery += "  AND FSL.D_E_L_E_T_ = ' ' "
	If lQuebraRev
		cQuery += " AND FSL.FSL_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	// Alexandre - 16/03/07 - para nao aparecerem apontamentos pais de rateio ou adiamento
	cQuery += "   And FSL.FSL_APPRIM != '1' "
	// Final - Alexandre - 16/03/07 - para nao aparecerem apontamentos pais de rateio ou adiamento
	cQuery += "  AND FSA.FSA_SEQ    = '"+Space(TamSX3("FSA_SEQ")[1])+"' "   
	cQuery += " And not exists (Select FS8.FS8_FILIAL "
	cQuery += " From " 
	cQuery += RetSqlName("FS8") + " FS8 "
	cQuery += "	Where FS8.FS8_FILIAL = '"+xFilial("FS8")+"' "  
	cQuery += "	And FS8.FS8_CODCRI = '016'"
	cQuery += "	And FS8.FS8_ALIAS = 'FSL'"
	cQuery += "	And FS8.FS8_IDPAI = FSL.FSL_MSIDEN"
	cQuery += "	And FS8.D_E_L_E_T_ = ' ' )"
	cQuery += " Order By FSL.FSL_ASSUNT"			
	cQuery := ChangeQuery(cQuery)
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSA', .F., .T.)

	TcSetField("RPTFSA","FSL_SALDO","N",TamSX3("FSL_SALDO")[1],TamSX3("FSL_SALDO")[2])
	TcSetField("RPTFSA","FSL_DATA","D",08,0)     
	TcSetField("RPTFSA","FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
	TcSetField("RPTFSA","FSL_HRCENT" ,"N",TamSX3("FSL_HRCENT")[1],TamSX3("FSL_HRCENT")[2])
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	RPTFSA->(DbGoTop())
		   
		
	While !RPTFSA->(EOF())
           
		nValAux := If(cMoeda=='1',;
								RPTFSA->FSL_VLRUNI,;
								Round(xMoeda(RPTFSA->FSL_VLRUNI,Val(cMoeda),1,RPTFSA->FSL_DATA,,nTaxaCont,nTaxaCont),0))

       	If mv_par07 == 1      
	        nHoras:= RPTFSA->FSL_HRCENT
			nValor:= nHoras * nValAux
	
			FS8->(DbSetOrder(1))
			If FS8->(DbSeek(xFilial("FS8")+"FSL"+RPTFSA->FSL_MSIDEN))           

			    While FS8->FS8_FILIAL == xFilial("FS8").and. FS8->FS8_ALIAS == "FSL"  .and. FS8->FS8_IDPAI == RPTFSA->FSL_MSIDEN   
			    	If FS8->FS8_CODCRI <> cCodRetPar  .AND. FS8->FS8_CODCRI <> cCodRet015
						If EMPTY(FS8->FS8_ORIGEM)
							If FS8->FS8_FATUR == "1"         
								nHoras+= FS8->FS8_VLROP
								nValor:= nHoras * nValAux
							ElseIf FS8->FS8_FATUR == "2"       
						   		nHoras-=  FS8->FS8_VLROP
							   	nValor:= nHoras * nValAux
							EndIf  				 	
			     		EndIf    
			    	EndIf
		     		FS8->(DbSkip())
		     	End	  
		     EndIf	
		Else       
		
			If (nDescContr + nDescEspec + nRetAplic + nDescCFina) != 0
				nHoras := GVR022RDES(RPTFSA->FSL_MSIDEN,RPTFSA->FSL_SALDO)	
		    Else
		    	nHoras := RPTFSA->FSL_SALDO
		    EndIf	    
			nValor := nHoras *  nValAux //  RPTFSA->FSL_VALTOT  
			
		EndIf	
		
		//If nValor <> 0
	  		nCount ++
  			If nValor > 0 
	  			nTaxa:= (nValor / nHoras)  
		  	Else 
		  		nTaxa := 0
	  		Endif	
			AADD(aHorasTrab,{RPTFSA->FSA_SIGLA,;
						  RPTFSA->FSA_APELID,;
						  nHoras,;
						  nTaxa,;
						  nValor,;
						  RPTFSA->FSL_CONTRA,;    
						  RPTFSA->FSL_ASSUNT,;
						  RPTFSA->FSA_CATEG})		  
								  
			nTotalTk ++
			// Somar total das Horas Trabalhadas
			nHorasTot := 	nHorasTot + nHoras
			nTotSHTrab += nHoras	 
	   //EndIf	
		RPTFSA->(DbSkip())
	End
	If Len(aHorasTrab) > 0
		AADD(aHorasTrab,{"",cString68,nHorasTot,"",nTotSHTrab, "","",""})
	EndIf
EndIf	
RestArea(aArea)
Return( aHorasTrab )  
	  	    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022DHT³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Detalhamneto das Horas Trabalhadas    ³±±
±±³          ³ correspondente aos apontamentso da Fatura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022DHT()    			                            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Detalhamento de Horas Trabalhadas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022DHT(nIdPreFat,cAssunto)
Local aArea := GetArea()
Local aDetHoTrab := {}
Local cQuery := ""
Local cMemo := ""
Local nCount := 0
Local nTotHrCent := 0
Local nTotValor := 0      
Local nValor := 0
Local nHoras := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  DETALHAMENTO DAS HORAS TRABALHADAS	  					   	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

If Select("RPTFSL") > 0
	RPTFSL->(DbCloseArea())
EndIf
								
	    	
If !Empty(nIdPreFat) 

	cQuery := "Select FSL.FSL_DATA, FSA.FSA_SIGLA, FSL.FSL_SALDO,  FSL.FSL_CODRAT, FSA.FSA_CATEG,FSA.FSA_APELID, FSL_ASSUNT, FSL_CONTRA, FSL.FSL_HRCENT, FSL.FSL_VLRUNI, FSL.FSL_MSIDEN  " 
	cQuery += "  From " 
	cQuery += RetSqlName("FSA") + " FSA, "
	cQuery += RetSqlName("FSL") + " FSL "
	cQuery += " Where FSA.FSA_FILIAL = '" + xFilial("FSA") + "' "      
	cQuery += "   And FSL.FSL_IDPFAT = '" + nIdPreFat + "' "
	cQuery += "   And FSA.D_E_L_E_T_ = ' ' "
	cQuery += "   And FSA.FSA_SEQ    = '"+Space(TamSX3("FSA_SEQ")[1])+"' "
	cQuery += "   And FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
	cQuery += "   And FSL.FSL_TIMEK = FSA.FSA_CODIGO "      
	If   ! Empty (cAssunto)
		cQuery += "   And FSL.FSL_ASSUNT = '" + cAssunto + "' "
	ElseIf lQuebraRev
		cQuery += " AND FSL.FSL_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	cQuery += "  And FSL.FSL_APPRIM != '1' "
	cQuery += "  And FSL.D_E_L_E_T_ = ' ' "        	
	cQuery += " And not exists (Select FS8.FS8_FILIAL "
	cQuery += " From " 
	cQuery +=  RetSqlName("FS8") + " FS8 "
	cQuery += "	Where FS8.FS8_FILIAL = '"+xFilial("FS8")+"' "  
	cQuery += "	And FS8.FS8_CODCRI = '016'"
	cQuery += "	And FS8.FS8_ALIAS = 'FSL'"
	cQuery += "	And FS8.FS8_IDPAI = FSL.FSL_MSIDEN"
	cQuery += "	And FS8.D_E_L_E_T_ = ' ' )"
				
	cQuery += " Order By FSL_ASSUNT"
	cQuery := ChangeQuery(cQuery)

	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSL', .F., .T.)

	TcSetField("RPTFSL","FSL_DATA"  ,"D",08,0)
	TcSetField("RPTFSL","FSL_SALDO","N",TamSX3("FSL_SALDO")[1],TamSX3("FSL_SALDO")[2])
	TcSetField("RPTFSL","FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
	TcSetField("RPTFSL","FSL_HRCENT" ,"N",TamSX3("FSL_HRCENT")[1],TamSX3("FSL_HRCENT")[2])   
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RPTFSL->(DbGoTop())

	While !RPTFSL->(EOF())
	        
		nValAux := If(cMoeda=='1',;
								RPTFSL->FSL_VLRUNI,;
								Round(xMoeda(RPTFSL->FSL_VLRUNI,Val(cMoeda),1,RPTFSL->FSL_DATA,,nTaxaCont,nTaxaCont),0))

       	If mv_par07 == 1      
	        nHoras:= RPTFSL->FSL_HRCENT
			nValor:= nHoras * nValAux
	
			FS8->(DbSetOrder(1))
			If FS8->(DbSeek(xFilial("FS8")+"FSL"+RPTFSL->FSL_MSIDEN))           
			    While FS8->FS8_FILIAL == xFilial("FS8").and. FS8->FS8_ALIAS == "FSL"  .and. FS8->FS8_IDPAI == RPTFSL->FSL_MSIDEN
			    	If FS8->FS8_CODCRI <> cCodRetPar .AND. FS8->FS8_CODCRI <> cCodRet015
						If EMPTY(FS8->FS8_ORIGEM)
							If FS8->FS8_FATUR == "1"         
								nHoras+= FS8->FS8_VLROP
								nValor:= nHoras * nValAux
							ElseIf FS8->FS8_FATUR == "2"       
						   		nHoras-=  FS8->FS8_VLROP
							   	nValor:= nHoras * nValAux
							EndIf  				 	
			     		EndIf    
			    	EndIf
		     		FS8->(DbSkip())
		     	End	
			EndIf
		Else                                                                       
			
			If (nDescContr + nDescEspec + nRetAplic + nDescCFina) != 0
				nHoras := GVR022RDES(RPTFSL->FSL_MSIDEN,RPTFSL->FSL_SALDO)	
		    Else
		    	nHoras := RPTFSL->FSL_SALDO
		    EndIf	    
			nValor := nHoras *  nValAux
				
		EndIf	
	
		
		cMemo := AllTrim(MSMM( RPTFSL->FSL_CODRAT,,,,,,,,,"FTZ"))
		cMemo := GAVR022MEM(cMemo)

		//If nValor <> 0	
			nCount ++		
			AADD(aDetHoTrab,{RPTFSL->FSL_DATA,;
								  RPTFSL->FSA_SIGLA,;
								  cMemo,;	
								  nHoras,;         
								  nValor,;  
								  RPTFSL->FSA_APELID,;     
								  RPTFSL->FSL_ASSUNT,;    
								  RPTFSL->FSL_CONTRA,;    					  
								  RPTFSL->FSA_CATEG})      					  		  
		   nTotHrCent += nHoras
	   	nTotValor += nValor
	   //EndIf	
	   RPTFSL->(DbSkip())
	End

	If Len(aDetHoTrab) > 0
		AADD(aDetHoTrab,{"","",cString68,nTotHrCent,nTotValor,"","","",""})
	EndIf

EndIf	
RestArea(aArea)
Return( aDetHoTrab )  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022SDE³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Suamrio das Depesas                   ³±±
±±³          ³ correspondente aos apontamentso da Fatura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022SDE()    				      					  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Sumario das Despesas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022SDE(nIdPreFat)
Local aArea := GetArea()
Local aSumDespes := {}
Local cQuery := ""
Local nTotSDesp := 0
Local nCount := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   SUMARIO DAS DESPESAS												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFTJ") > 0
	RPTFTJ->(DbCloseArea())
EndIf          

	    	
If ! Empty(nIdPreFat)               

	cQuery := "Select FT2.FT2_DESCRI,  FSI.FSI_VLRUNI * FSI.FSI_SALDO  FSI_VALTOT, FSI.FSI_CONTRA, FSI.FSI_ASSUNT, FSI.FSI_DATA "
	cQuery += "  From " + RetSqlName("FT2") + " FT2, "
	cQuery += RetSqlName("FSI") + " FSI "
	cQuery += " Where  	FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "   	    
 	cQuery += "   And FSI.FSI_IDPFAT = '" + nIdPreFat + "' "
 	If lQuebraRev
		cQuery += " AND FSI.FSI_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	//Alexandre - 16/03/2007 - para nao aparecerem despesas zeradas
	cQuery += "   And FSI.FSI_SALDO != 0 "
	cQuery += "   And FSI.FSI_VLRUNI != 0 "
	// Final - Alexandre - 16/03/2007 - para nao aparecerem despesas zeradas
	// Alexandre - 16/03/2007 - para nao aparecerem despesas pais de adiamentos
	cQuery += "   And FSI.FSI_APPRIM != '1' "
	// Final - Alexandre - 16/03/2007 - para nao aparecerem despesas pais de adiamentos
 	cQuery += " And FT2.FT2_FILIAL = '" + xFilial("FT2") + "' "   
	cQuery += " And FT2.FT2_ENTIDA = 'FSG' ""
	cQuery += " And FT2.FT2_CODENT = FSI_TIPOD "   
	cQuery += " And FT2.FT2_SEQUEN = '" + cSequencia + "' "             
	cQuery += " And FT2.D_E_L_E_T_ = ' ' "
	cQuery += " And FSI.D_E_L_E_T_ = ' ' "  
	cQuery += " And not exists (Select FS8.FS8_FILIAL "
	cQuery += " From " + RetSqlName("FS8") + " FS8 "
	cQuery += "	Where FS8.FS8_FILIAL = '"+xFilial("FS8")+"' "  
	cQuery += "	And FS8.FS8_CODCRI = '016'"
	cQuery += "	And FS8.FS8_ALIAS = 'FSI'"
	cQuery += "	And FS8.FS8_IDPAI = FSI.FSI_MSIDEN"
	cQuery += "	And FS8.D_E_L_E_T_ = ' ' )"	
					                      	
	cQuery += " Order By FSI.FSI_DATA"

	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTJ', .F., .T.)

TcSetField("RPTFTJ","FSI_DATA","D",8,0)
TcSetField("RPTFTJ","FSI_VALTOT","N",TamSX3("FSI_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	RPTFTJ->(DbGoTop())

	While !RPTFTJ->(EOF())
   
   	If RPTFTJ->FSI_VALTOT > 0              
			nCount ++
			AADD(aSumDespes,{RPTFTJ->FT2_DESCRI,;
								 If(cMoeda=='1',RPTFTJ->FSI_VALTOT,Round(xMoeda(RPTFTJ->FSI_VALTOT,Val(cMoeda),1,RPTFTJ->FSI_DATA,,nTaxaCont,nTaxaCont)+0.005,2)),;
								 RPTFTJ->FSI_CONTRA,;
							 RPTFTJ->FSI_ASSUNT })		  

			nTotSDesp += aSumDespes[nCount][2]
		EndIf   	
   	RPTFTJ->(DbSkip())
	End
	If Len(aSumDespes) > 0
 		AADD(aSumDespes,{cString68,nTotSDesp})
 	EndIf
EndIf	
RestArea(aArea)
Return( aSumDespes )  

            
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022DDE³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Detalhamento das Depesas              ³±±
±±³          ³ correspondente aos apontamento da Fatura.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022DDE()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Detalhamento das Despesas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022DDE(nIdPreFat)

Local aArea := GetArea()
Local aAreaAux	:= {}
Local aDetDespes := {}
Local cQuery := ""
Local cMemo := ""
Local nTotDDesp := 0
Local nCount := 0
Local dDtBaixa	:= ctod(" ")

Local nPosicao		:= 1
Local nTamanho		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   DETALHAMENTO DAS DESPESAS										    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFSI") > 0
	RPTFSI->(DbCloseArea())
EndIf          
		
FTJ->(DbOrderNickName("FTJ_CODIGO"))
	    	
If ! Empty(nIdPreFat)	

	cQuery := "Select FSI_ASSUNT, FSI.FSI_CODDOC, FSI.FSI_DATA, FSI.FSI_VLRUNI * FSI.FSI_SALDO  FSI_VALTOT, FSI.FSI_CODRAT, FSI.FSI_CONTRA, FSI.FSI_REFER "
	cQuery += "  From " + RetSqlName("FSI") + " FSI "
	cQuery += " Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
	cQuery += "   And FSI.FSI_IDPFAT = '" + nIdPreFat + "' "
	If lQuebraRev
		cQuery += " AND FSI.FSI_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	//Alexandre - 16/03/2007 - para nao aparecerem despesas zeradas
	cQuery += "   And FSI.FSI_SALDO != 0 "
	cQuery += "   And FSI.FSI_VLRUNI != 0 "
	// Final - Alexandre - 16/03/2007 - para nao aparecerem despesas zeradas
	// Alexandre - 16/03/2007 - para nao aparecerem despesas pais de adiamentos
	cQuery += "   And FSI.FSI_APPRIM != '1' "
	// Final - Alexandre - 16/03/2007 - para nao aparecerem despesas pais de adiamentos
	cQuery += "   And FSI.D_E_L_E_T_ = ' ' "		
	cQuery += " And not exists (Select FS8.FS8_FILIAL "
	cQuery += " From " + RetSqlName("FS8") + " FS8 "
	cQuery += "	Where FS8.FS8_FILIAL = '"+xFilial("FS8")+"' "  
	cQuery += "	And FS8.FS8_CODCRI = '016'"
	cQuery += "	And FS8.FS8_ALIAS = 'FSI'"
	cQuery += "	And FS8.FS8_IDPAI = FSI.FSI_MSIDEN"
	cQuery += "	And FS8.D_E_L_E_T_ = ' ' )"	
			
	cQuery += " Order By FSI.FSI_DATA"

	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSI', .F., .T.)
    
	TcSetField("RPTFSI","FSI_DATA","D",08,0)			
	TcSetField("RPTFSI","FSI_VALTOT","N",TamSX3("FSI_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array	    		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	    
	RPTFSI->(DbGoTop())

	While !RPTFSI->(EOF())

		cMemo := AllTrim(MSMM( RPTFSI->FSI_CODRAT,,,,,,,,,"FTZ"))
   			
		cMemo := GAVR022MEM(cMemo)
		
		cMemo += " #" + RPTFSI->FSI_REFER + "#" + RPTFSI->FSI_CODDOC + "#"
   
		dDtBaixa := ctod(" ")

		FTJ->(DbSeek(xFilial("FTJ")+RPTFSI->FSI_CODDOC))
		
		If FTJ->FTJ_TIPDOC != '1' // Nao e requisicao

			aAreaAux := GetArea()

			// Verifica se a despesa tem titulo no contas a receber
			// Verifica se a área temporária já está aberta
			If Select("TMPSE2") > 0
			
				TMPSE2->(DbCloseArea())
				
			EndIf
			
			cQuery := "Select E2_BAIXA "
			cQuery += "  From " + RetSqlName("SE2") + " SE2 "
			nTamanho := TamSX3("E2_FILIAL")[1]
			cQuery += " Where SE2.E2_FILIAL = '" +SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
			nPosicao += nTamanho
			nTamanho := TamSX3("E2_PREFIXO")[1]
			cQuery += "   And SE2.E2_PREFIXO = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho)+ "' "
			nPosicao += nTamanho
			nTamanho := TamSX3("E2_NUM")[1]
			cQuery += "   And SE2.E2_NUM = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
			nPosicao += nTamanho
			nTamanho := TamSX3("E2_TIPO")[1]
			cQuery += "   And SE2.E2_TIPO = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
			cQuery += "   And SE2.E2_FORNECE = '" + FTJ->FTJ_FORNEC + "' "
			cQuery += "   And SE2.E2_LOJA = '" + FTJ->FTJ_LOJA + "' "
			cQuery += "   And SE2.E2_BAIXA != ' ' "
			cQuery += "   And Round(SE2.E2_SALDO,2) = 0.00 "
			cQuery += "   And SE2.D_E_L_E_T_ = ' ' "
			cQuery += " Order by SE2.E2_BAIXA DESC "
		
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TRBSE2", .F., .F. )
			
			TcSetField("TRBSE2","E2_BAIXA","D",8,0)
			
			If !TRBSE2->(Eof()) .And. !Empty(TRBSE2->E2_BAIXA)
				dDtBaixa := TRBSE2->E2_BAIXA
			EndIf
			
			TRBSE2->(DbCloseArea())
			
			RestArea(aAreaAux)
			
		EndIf
	
		If RPTFSI->FSI_VALTOT > 0
	  		nCount ++ 			
			AADD(aDetDespes,{RPTFSI->FSI_ASSUNT,If(!Empty(dDtBaixa),dDtBaixa,RPTFSI->FSI_DATA),;
									cMemo,;
							  		If(cMoeda=='1',RPTFSI->FSI_VALTOT,Round(xMoeda(RPTFSI->FSI_VALTOT,Val(cMoeda),1,RPTFSI->FSI_DATA,,nTaxaCont,nTaxaCont)+0.005,2)),;
							  		RPTFSI->FSI_CONTRA})		  
	
			nTotDDesp += aDetDespes[nCount][4]
			
		EndIf
		 	
		RPTFSI->(DbSkip())

	End
	If Len(aDetDespes) > 0
		AADD(aDetDespes,{"","",cString68,nTotDDesp,""})
	EndIf
EndIf	
RestArea(aArea)
Return( aDetDespes )  


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022SEV³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Sumario dos Eventos                   ³±±
±±³          ³ correspondente aos apontamentso da Fatura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022SEV()    				                        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Sumario dos Eventos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022SEV(nIdPreFat)
Local aArea := GetArea()
Local aSumEventos := {}
Local cQuery := ""
Local nTotSVlrReal := 0
Local nCount := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   SUMARIO DOS EVENTOS												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFSQ") > 0
	RPTFSQ->(DbCloseArea())
EndIf          
		
		    	
If ! Empty(nIdPreFat)	
	cQuery := "Select FT2.FT2_DESCRI, FSR.FSR_VLREAL, FSR.FSR_CONTRA, FSR.FSR_ASSUNT,FSR.FSR_MSIDEN, FSR.FSR_DATA "
	cQuery += "  From " + RetSqlName("FSQ") + " FSQ, "
	cQuery += RetSqlName("FT2") + " FT2, "
	cQuery += RetSqlName("FSR") + " FSR "
	cQuery += " Where FSQ.FSQ_FILIAL = '" + xFilial("FSQ") + "' "   
	cQuery += "   And FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
	cQuery += "   And FSR.FSR_TIPEVC = FSQ.FSQ_CODIGO "      
	cQuery += "   And FSR.FSR_IDPFAT = '" + nIdPreFat + "' "
	If lQuebraRev
		cQuery += " AND FSR.FSR_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	cQuery += "   And FSR.D_E_L_E_T_ = ' ' "			                   
	cQuery += "   And FT2.FT2_FILIAL = '" + xFilial("FT2") + "' "          
	cQuery += "   And FT2.FT2_ENTIDA = 'FSQ' "
	cQuery += "   And FT2.FT2_CODENT = FSR_TIPEVC "
	cQuery += "   And FT2.FT2_SEQUEN = '" + cSequencia + "' "        
	cQuery += "   And FT2.D_E_L_E_T_ = ' ' "     
	cQuery += "   And FSQ.D_E_L_E_T_ = ' ' " 	    
	cQuery += " Order By FT2.FT2_DESCRI"
                                                                         
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSQ', .F., .T.)

	TcSetField("RPTFSQ","FSR_DATA","D",8,0)
	TcSetField("RPTFSQ","FSR_VLREAL" ,"N",12,2)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array		   		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RPTFSQ->(DbGoTop())

	While !RPTFSQ->(EOF())
      
		If RPTFSQ->FSR_VLREAL > 0
			nCount ++
			AADD(aSumEventos,{RPTFSQ->FT2_DESCRI,;
						 		   If(cMoeda=='1',RPTFSQ->FSR_VLREAL,Round(xMoeda(RPTFSQ->FSR_VLREAL,Val(cMoeda),1,RPTFSQ->FSR_DATA,,nTaxaCont,nTaxaCont)+0.005,2)),;		  
					 			   RPTFSQ->FSR_CONTRA,;	 
				 		  			RPTFSQ->FSR_ASSUNT,;	
				 		  			RPTFSQ->FSR_MSIDEN})	  
			nTotSVlrReal += aSumEventos[nCount][2]
  		EndIf
		RPTFSQ->(DbSkip())
	End
	If Len(aSumEventos) > 0
		AADD(aSumEventos,{cString68,nTotSVlrReal,"","",""})
	EndIf
EndIf	
RestArea(aArea)
Return( aSumEventos )  
 	        
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022DEV³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar Array com o Detalhamento dos Eventos              ³±±
±±³          ³ correspondente aos apontamentso da Fatura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022DEV()    				                       	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Detalhamento dos Eventos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022DEV(nIdPreFat)
Local aArea := GetArea()
Local aDetEventos := {}
Local cQuery := ""
Local cMemo := ""
Local nTotDEvent := 0
Local nCount := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  DETALHAMENTO DOS EVENTOS                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFSR") > 0
	RPTFSR->(DbCloseArea())
EndIf          
		
		    	
If ! Empty(nIdPreFat)
	cQuery := "Select FSR.FSR_MSIDEN, FSR.FSR_DATA, FSR.FSR_VLREAL, FSR.FSR_CODMPL, FSR.FSR_CONTRA, FSR.FSR_ASSUNT"
	cQuery += "  From " + RetSqlName("FSR") + " FSR "
	cQuery += " Where FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
	cQuery += "   And FSR.FSR_IDPFAT = '" + nIdPreFat + "' "
	If lQuebraRev
		cQuery += " AND FSR.FSR_ASSUNT IN " + cAssuntoPF + " "
	EndIf
	cQuery += "   And FSR.D_E_L_E_T_ = ' ' "				
	cQuery += " Order By FSR.FSR_DATA"

	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSR', .F., .T.)

	TcSetField("RPTFSR","FSR_DATA","D",08,0)			
	TcSetField("RPTFSR","FSR_VLREAL","N",12,2)
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento dos registros para incremento no Array				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	RPTFSR->(DbGoTop())	

	While !RPTFSR->(EOF())

		cMemo := AllTrim(MSMM( RPTFSR->FSR_CODMPL,,,,,,,,,"FTZ"))
   			
		cMemo := GAVR022MEM(cMemo)
     		  
     	If RPTFSR->FSR_VLREAL > 0		 	    
	    	nCount ++ 			
			AADD(aDetEventos,{RPTFSR->FSR_MSIDEN ,RPTFSR->FSR_DATA,;
								  cMemo,;    
	 							  If(cMoeda=='1',RPTFSR->FSR_VLREAL,Round(xMoeda(RPTFSR->FSR_VLREAL,Val(cMoeda),1,RPTFSR->FSR_DATA,,nTaxaCont,nTaxaCont)+0.005,2)),;
								  RPTFSR->FSR_CONTRA,;
								  RPTFSR->FSR_ASSUNT})		  

			nTotDEvent += aDetEventos[nCount][4]

		EndIf
		   	
	   RPTFSR->(DbSkip())
   
	End
	If Len(aDetEventos) > 0
		AADD(aDetEventos,{"",cString68,"",nTotDEvent,"",""})
	EndIf
EndIf	
RestArea(aArea)
Return( aDetEventos )  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022MEM³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajusto o campo memo.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVR022DEV()    				                   	     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := 							                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GAVR022MEM(cMemo)
Local cLinha := ""
Local nCntFor := 0  
    
For nCntFor := 1 To MLCOUNT(cMemo,60)
	cLinha += MEMOLINE(cMemo,60,nCntFor)               
	//cLinha += CHR(13) + CHR(10)
Next nCntFor
Return(cLinha)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVNFGetPict³Autor ³ Jose Lucas  	   ³Data  ³ 27/12/05 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pega a picture do SX3                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Sintaxe   ³ GVNFGetPict(ExpA1)  				                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Parametros³ ExpA1 := Array de Campos		             				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVNFGetPict(aCampos,cTipoTempl)
Local aArea := GetArea()
Local aPicture := {}
Local nI := 1

For nI := 1 To Len(aCampos)
	If AllTrim(aCampos[nI]) == "MEMO"
		AADD(aPicture,"")
	ElseIf AllTrim(aCampos[nI]) == "HIGHVALUE"    	
		If cTipoTempl =="2" 
  			AADD(aPicture,"9,999,999,999.99")   
		Else
			AADD(aPicture,"@E 9,999,999,999.99")			
		EndIf			
	Else	
		SX3->(DbSetOrder(2))
		If SX3->(DbSeek(AllTrim(aCampos[nI])))
			AADD(aPicture,SX3->X3_PICTURE)
		Else	
			If cTipoTempl =="2" 
  				AADD(aPicture,"999,999,999.99") 
			Else
				AADD(aPicture,"@E 999,999,999.99") 				
			EndIf
		EndIf
	EndIf
Next nI
RestArea(aArea)
Return( aPicture )			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1   ºAutor  ³ José Lucas         º Data ³  23/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Criar ou ajustar SX1 caso as perguntas não existam            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QMTR280                              						 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()

PutSx1( "GVR022", "01","Pre-Fatura de              ?","¨ Pre-Factura De   ?","Pre-Invoice from  ?","mv_ch1","C",6,0,0,"G","","FSP","","","mv_par01"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( "GVR022", "02","Pre-Fatura Até             ?","¨ Pre-Factura Hasta?","Pre-Invoice to    ?","mv_ch2","C",6,0,0,"G","","FSP","","","mv_par02"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( "GVR022", "03","Imprime                    ?","¨ Imprimi        		     ?","Print                 ?","mv_ch3","N",1,0,2,"C","",""   ,"","","mv_par03","Capa","Tapa","Cap","","Tudo","Todo","All","Revisão Cliente","","",""," "," ","","","")  
PutSX1( "GVR022", "04","Imprimir em outro idioma   ?","","","mv_ch4","N",1,0,2,"C","",""   ,"","","mv_par04","Sim","Si","Yes","","Não","No","No","","","","","","","","","")
PutSX1( "GVR022", "05","Cadastrar/Editar mensagem  ?","","","mv_ch5","N",1,0,2,"C","",""   ,"","","mv_par05","Sim","Si","Yes","","Não","No","No","","","","","","","","","")
PutSX1( "GVR022", "06","Imprimir Quebra por Revisor? ","","","mv_ch6","N",1,0,2,"C","",""   ,"","","mv_par06","Sim","Si","Yes","","Não","No","No","","","","","","","","","")
PutSx1( "GVR022", "07","Imprimir Horas/Valor       ?","","","mv_ch7","N",1,0,0,"C","","","","","mv_par07","Trabalhadas","","","","Faturadas","","", " "," "," ", " "," "," ", "","","")
PutSX1( "GVR022", "08","Ocultar Coluna Valor       ?","","","mv_ch8","N",1,0,2,"C","",""   ,"","","mv_par08","Sim","Si","Yes","","Não","No","No","","","","","","","","","")
PutSx1( "GVR022", "09","Cond.Financeira De         ?","Cond.Financeira De ?","Cond.Financeira De ?","mv_ch9","C",2,0,0,"G","","FTX","","","mv_par09"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( "GVR022", "10","Cond.Financeira Até        ?","Cond.Financeira Até?","Cond.Financeira Até?","mv_cha","C",2,0,0,"G","","FTX","","","mv_par10",""," "," ","zz"," "," "," "," "," "," "," "," "," ","","","")
PutSX1( "GVR022", "11","Seleciona Etapas           ? ","","","mv_chb","N",1,0,2,"C","",""   ,"","","mv_par11","Sim","Si","Yes","","Não","No","No","","","","","","","","","")
PutSx1( "GVR022", "12","Espécie de Etapa De      ?","Espécie de Etapa De ?","Espécie de Etapa De ?","mv_chc","C",3,0,0,"G","","FSS","","","mv_par12"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( "GVR022", "13","Espécie de Etapa Até     ?","Espécie de Etapa Até?","Espécie de Etapa Até?","mv_chd","C",3,0,0,"G","","FSS","","","mv_par13"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( "GVR022", "14","Sumário de Eventos Por  ?","Sumário de Eventos Por  ?","Sumário de Eventos Por  ?","mv_che","N",1,0,2,"C","",""   ,"","","mv_par14","Qtde","Cant","Quant","","Valor","Valor","Value","","Ambos","Ambos","Both"," "," ","","","")  

RestArea(aArea)

Return NIL                                                                             
                   
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVR022MSG  ºAutor  ³ Joeudo Santana		  Data ³  20/04/06		 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apresenta tela com mensagem para ser editada pelo usuário se quiserº±±
±±º			 ³																	 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR022MSG ()			                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      

Static Function GAVR022MSG (cPreF,cCod, cCli, cIdio)

Local lMarca	:= .T.
local cMemo 	:= MSMM(FSP->FSP_CODMSG,,,,,,,,,"FTZ" )     
Local cTitulo	:= " Configuração de Mensagem"        
Local cPreFatura:= "Pré - Fatura: " + cPreF
Local cCliente:= "Cliente: " + cCod + " - " +cCli         
Local cIdioma := ""
Private lCancel := .F.                                                                  
cMemo:=GAVR022MEM(cMemo)

If cIdio = "POR"
 cIdioma := "Idioma: " + "Português"
Else
 cIdioma := "Idioma: " + "Inglês"
EndIf

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 15,1 TO 206,506 PIXEL OF oMainWnd         
 		@ 6,4	Say cPreFatura SIZE 300,10   OF oDlg PIXEL          
 		@ 6,60	Say cCliente SIZE 300,10 OF oDlg PIXEL      
  		@ 15,4	Say cIdioma SIZE 300,10 OF oDlg PIXEL 
 		@ 25,4 GET oMemo VAR cMemo MEMO SIZE 240,50 PIXEL OF oDlg VALID ! Empty(cMemo)
		DEFINE SBUTTON oBt1 FROM 75,190 TYPE 1 ACTION  oDlg:End() ENABLE OF oDlg PIXEL
		DEFINE SBUTTON oBt2 FROM 75,220 TYPE 2 ACTION  ClickOk() ENABLE OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg CENTERED    
                                                                              
 
If !lCancel                                 
	MSMM(FSP->FSP_CODMSG,,,cMEMO,1,,,"FSP","FSP_CODMSG","FTZ")
	ConfirmSX8()     
EndIf                 
     
Return  NIL   
                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Varial lCancel = True	   	 					  		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ClickOk()
     
	lCancel:=.T.   
	oDlg:End()     
    
Return  lCancel

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR22Acessos ³ Autor ³ Jose Lucas 		  ³ Data ³  02/05/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica o acesso para impressão em disco.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL := GVR022Acessos()  				                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR020                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVR022Acessos()
Local lAcesso := .F.

If cSenha == cMestra                     
  lAcesso := .T.
ElseIf Subs(cUsuario,7,7) == "Adriano"
  lAcesso := .T.
Endif
Return( lAcesso )


                              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022QTA    ³ Autor ³ Joeudo Santana    ³ Data ³07/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Conta a quantidade de assuntos que tem na Pré Fatura       ³±±
±±³          ³                                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  GAVR022QTDASSUNT()                  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Quantidade de Assuntos							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                         		      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   

Static Function GAVR022QTA(nIdPreFat)
Local aArea := GetArea()
Local nQdtAssunt := 0
Local cQuery := ""

										    
If ! Empty(nIdPreFat)

	If Select("RPTFTP") > 0
		RPTFTP->(DbCloseArea())
	EndIf 
          
	cQuery := "SELECT COUNT(FTP_ASSUNT) QTD_ASSUNTO "
	cQuery += "FROM " 
	cQuery += RetSqlName("FTP") + " FTP "				
	cQuery += "WHERE FTP_FILIAL = '" + xFilial("FTP") + "' "
	cQuery += " AND FTP.FTP_IDPFAT = '" + nIdPreFat + "' "
	If lQuebraRev
		cQuery += " AND FTP.FTP_ASSUNT IN " + cAssuntoPF + " "
	Else
		cQuery += " AND FTP_ASSUNT <> '' "	
	EndIf
	cQuery += " AND FTP.D_E_L_E_T_ = '' " 

	cQuery := ChangeQuery(cQuery)                                 
	
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTP', .F., .T.)
	TcSetField("RPTFTP","QTD_ASSUNTO","N",10,1)  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quantidade de Assuntos da Pré Fatura							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nQdtAssunt := RPTFTP->QTD_ASSUNTO
EndIf	
RestArea(aArea)
Return (nQdtAssunt)                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAVR022Dat    ³ Autor ³ Joeudo Santana    ³ Data ³09/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Altera formato da data para o padrão americano		      ³±±
±±³          ³                                                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  GAVR022Dat()		                  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Data Formatada									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                         		   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   

Static Function GAVR022Dat(dData,cIdio)
  
Local cDataForm:=""      
Local cData:=""        
                

If ValType(dData) <> "D" .and. !Empty(dData)                                            
	cData := dData		//dtos(dData)
Else
	cData := DTOS(dData)
EndIf	
If cIdio == "ING"
	cDataForm:= Substr(cData,5,2) + "/" + right(cData,2) + "/" + left(cData,4)
Else
	cDataForm:= right(cData,2) + "/" + Substr(cData,5,2) + "/" + left(cData,4)   
Endif  
Return cDataForm         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |GVR022AsRv    ³ Autor ³ Alexandre Bueno   ³ Data ³29/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna códigos dos assuntos do revisor no formato aceito  ³±±
±±³          ³ pela intrução "IN" da query SQL                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022AsRv()	 		                  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Códigos dos assuntos do revisor					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                         		   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function GVR022AsRv(aAssuntos)

Local cRet := "("

aEval(aAssuntos,{ | _x | cRet += "'"+_x+"'," })

cRet := Left(cRet,Len(cRet)-1)
cRet += ")"

Return cRet
                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |GVR022VCon    ³ Autor ³ Alexandre Bueno   ³ Data ³03/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica condicoes financeiras e etapas da pre-fatura p/   ³±±
±±³          ³ validacao dos parametros iniciais                       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022VCon(cNumPFat,cIdPFat)               				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. se satisfaz os parametros     				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                        		   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function GVR022VCon(cNumPFat,cIdPFat)

Local lRet		:= .T.
Local aArea		:= GetArea()
Local cQuery	:= ""

cQuery := "Select Count(*) TOTAL "
cQuery += "  From " + RetSqlName("FTP") + " FTP "
cQuery += " Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "   And FTP.FTP_IDPFAT = '" + cIdPFat + "' "
cQuery += "   And FTP.FTP_ASSUNT = ' ' "
cQuery += "   And FTP.FTP_CNDFIN Between '" + mv_par09 + "' And '" + mv_par10 + "' "
cQuery += "   And FTP.D_E_L_E_T_ = ' ' "
If mv_par11 == 1 // Seleciona etapas

	cQuery += "  And Exists ( Select FSU_CODIGO "
	cQuery += "                 From " + RetSqlName("FSU") + " FSU "
	cQuery += "                 Where FSU.FSU_FILIAL = '" + xFilial("FSU") + "' "
	cQuery += "                  And FSU.FSU_PREFAT = '" + cNumPFat + "' "
	cQuery += "                  And FSU.FSU_CODETA Between '" + mv_par12 + "' And '" + mv_par13 + "' "
	cQuery += "                  And FSU.D_E_L_E_T_ = ' ') "
	
EndIf

If Select("CNTFTP") > 0

	CNTFTP->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'CNTFTP', .F., .T.)

TcSetField("CNTFTP","TOTAL","N", 12, 0)

CNTFTP->(DbGoTop())

lRet := CNTFTP->TOTAL > 0

CNTFTP->(DbCloseArea())

RestArea(aArea)

Return lRet
                                   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GVR022Crab()	³ Autor ³ Joeudo Santana 	³ Data ³03/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna  Contas a Receber em aberto     				      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ³GVR022Crab()    			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Contas a Receber em aberto                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GVR022Crab(cCodCli,cLojaCli,dDtEmissao,cIdioma,cTipoTempl,cMoeda) 
Local aArea := GetArea()
Local cQuery := ""
Local nCount := 0
Local nValTot:= 0  
Local nValSald:=0
Local aContAbert := {}  
Local cSimbMoeda := If(cIdioma == "POR","R$ ","US$ ")
Local cColuna5 := "" 
Local cColuna6 := "" 						       		              
Local cdata	:= ""   
Local cdata2	:= ""       
                                                                                                                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Contas a Receber em Aberto										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTSE1") > 0
	RPTSE1->(DbCloseArea())
EndIf					
   
cQuery := "SELECT SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_EMISSAO, SE1.E1_VENCREA, " //SE1.E1_VALOR - SE1.E1_IRRF - SE1.E1_PIS - SE1.E1_COFINS - SE1.E1_CSLL E1_VALOR, SE1.E1_SALDO - SE1.E1_IRRF - SE1.E1_PIS - SE1.E1_COFINS - SE1.E1_CSLL E1_SALDO "
cQuery += "       	ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'IR-' And E1.D_E_L_E_T_ = ' ' ),0) IRRF, "
cQuery += "       	ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'PI-' And E1.D_E_L_E_T_ = ' ' ),0) PIS, "
cQuery += "       	ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CF-' And E1.D_E_L_E_T_ = ' ' ),0) COFINS, "
cQuery += "       	ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CS-' And E1.D_E_L_E_T_ = ' ' ),0) CSLL, "
cQuery += " SE1.E1_VALOR - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'IR-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'PI-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CF-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CS-' And E1.D_E_L_E_T_ = ' ' ),0) E1_VALOR,"
cQuery += " SE1.E1_SALDO - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'IR-' And E1.D_E_L_E_T_ = ' ' ),0)"
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'PI-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CF-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CS-' And E1.D_E_L_E_T_ = ' ' ),0) E1_SALDO "   
cQuery += " FROM " 
cQuery += RetSqlName("SE1") + " SE1 "				
cQuery += "WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "	AND SE1.E1_CLIENTE = '" + alltrim(cCodCli) + "' "
cQuery += "	AND SE1.E1_LOJA   = '" + cLojaCli + "' "
cQuery += "	AND SE1.E1_TIPO = 'FT ' "
cQuery += "	AND SE1.E1_SALDO > 0 "
//cQuery += " And SE1.E1_VENCREA >= '" + DtoS(dDataBase) + "'"
//cQuery += "	AND SE1.E1_NUM >  '" + cNumFat + "'"
cQuery += "	AND SE1.D_E_L_E_T_ = ' ' 
cQuery += " ORDER BY SE1.E1_EMISSAO"
cQuery := ChangeQuery(cQuery)
                                   
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTSE1', .F., .T.)
TcSetField("RPTSE1","E1_NUM"    ,"C" ,6,0)
TcSetField("RPTSE1","E1_EMISSAO","D" ,8,0)
TcSetField("RPTSE1","E1_VENCREA","D" ,8,0)
TcSetField("RPTSE1","E1_VALOR"  ,"N" ,TamSX3("E1_VALOR")[1],TamSX3("E1_VALOR")[2])
TcSetField("RPTSE1","E1_SALDO"  ,"N" ,TamSX3("E1_SALDO")[1],TamSX3("E1_SALDO")[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTSE1->(DbGoTop())

If  !RPTSE1->(EOF())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Descarrega a impressão	  		         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   						    		 
	aPicture := GVNFGetPict({"E1_NUM","E1_PARCELA","E1_EMISSAO","E1_VENCREA","VALOR","VALOR"},cTipoTempl)  // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma    		
	Ole_SetDocumentVar(oWord,"var_cont_aberto1",	cString100)    // Fatura  
	Ole_SetDocumentVar(oWord,"var_cont_aberto2",	cString101)    // Parcela
	Ole_SetDocumentVar(oWord,"var_cont_aberto3",	cString102)    // Emissão    
	Ole_SetDocumentVar(oWord,"var_cont_aberto4",	cString103)    // Vencimento  
	Ole_SetDocumentVar(oWord,"var_cont_aberto5",	cString104)    // Valor    
	Ole_SetDocumentVar(oWord,"var_cont_aberto6",	cString105)    // Saldo     

	While !RPTSE1->(EOF())
               
		If RPTSE1->E1_VALOR > 0     
			nCount ++
			AADD(aContAbert,{RPTSE1->E1_NUM,;  	      
				 				   RPTSE1->E1_PARCELA,;
							  	   RPTSE1->E1_EMISSAO,;
            	   	  	   RPTSE1->E1_VENCREA,;       
                	   	   RPTSE1->E1_VALOR,;   
                   		   RPTSE1->E1_SALDO})    
                                  
//	      cColuna5 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,aContAbert[nCount][5]),aPicture[5])) 
//   	   cColuna6 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,aContAbert[nCount][6]),aPicture[6])) 						       		              
	      cColuna5 := cSimbMoeda + Alltrim(Transform(aContAbert[nCount][5],aPicture[5])) 
   	   cColuna6 := cSimbMoeda + Alltrim(Transform(aContAbert[nCount][6],aPicture[6])) 						       		              

 			//Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
			cdata	:= GAVR022Dat(aContAbert[nCount][3], cIdioma)   
			cdata2	:= GAVR022Dat(aContAbert[nCount][4], cIdioma)       
		
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "1", aContAbert[nCount][1])  
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "2", aContAbert[nCount][2])
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "3", cdata)
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "4", cdata2)
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "5", cColuna5)   
			OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "6", cColuna6)      								

			nValtot := nValtot + aContAbert[nCount][5]              
			nValSald := nValSald + aContAbert[nCount][6]
      EndIf
		
		RPTSE1->(DbSkip())
 
	End 
	If Len(aContAbert) > 0
		AADD(aContAbert,{"","","",cString68,nValtot,nValSald })

		nCount := Len(aContAbert)       	
//   	cColuna5 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,nValTot),aPicture[5])) 
//   	cColuna6 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,nValSald),aPicture[6])) 						       		              
       	
   	cColuna5 := cSimbMoeda + Alltrim(Transform(nValTot,aPicture[5])) 
   	cColuna6 := cSimbMoeda + Alltrim(Transform(nValSald,aPicture[6])) 						       		              

		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "1", " ")  
		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "2", " ")
		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "3", " ")
		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "4", cString68)
		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "5", cColuna5)   
		OLE_SetDocumentVar(oWord, "var_table10_cell" + AllTrim(Str(nCount)) + "6", cColuna6)      								
	EndIf
EndIf	
RestArea(aArea)
Return( aContAbert )      
			

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GVR022FatL()  ³ Autor ³ Joeudo Santana 	³ Data ³03/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna  Faturas liquidadas até 90 dias atrás		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022FatL()    	   			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := fatura liquidadas			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
  
Static Function GVR022FatL(cCodCli,cLojaCli,dDtEmissao,cIdioma,cTipotempl,cMoeda)

Local aArea := GetArea()
Local cQuery := ""
Local nCount := 0
Local nValTot:= 0   
Local aFatLiq :={}    
Local cSimbMoeda := If(cIdioma == "POR","R$ ","US$ ")
                                                                                                                                                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Faturas Liquidadas nos ultimos 90 dias								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTSE1") > 0
	RPTSE1->(DbCloseArea())
EndIf
	    
cQuery := "SELECT SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_EMISSAO, SE1.E1_VENCREA, " //SE1.E1_VALOR - SE1.E1_IRRF - SE1.E1_PIS - SE1.E1_COFINS - SE1.E1_CSLL E1_VALOR"
cQuery += " SE1.E1_VALOR - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'IR-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'PI-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CF-' And E1.D_E_L_E_T_ = ' ' ),0) "
cQuery += " - ISNULL((Select Sum(E1.E1_VALOR) From " + RetSqlName("SE1") + " E1 Where E1.E1_FILIAL = '" + xFilial("SE1") + "' And E1.E1_PREFIXO = SE1.E1_PREFIXO And E1.E1_NUM = SE1.E1_NUM And E1.E1_TIPO = 'CS-' And E1.D_E_L_E_T_ = ' ' ),0) E1_VALOR"
cQuery += " FROM " + RetSqlName("SE1") + " SE1 "				
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "	AND SE1.E1_CLIENTE = '" + alltrim(cCodCli) + "' "
cQuery += "	AND SE1.E1_LOJA   = '" + cLojaCli + "' "
cQuery += "	AND SE1.E1_TIPO = 'FT ' "
cQuery += "	AND SE1.E1_SALDO = 0 "   
cQuery += "	AND SE1.E1_BAIXA Between '" + DtoS(dDataBase-90) + "' And '" + DtoS(dDataBase) + "' "       
cQuery += "	AND SE1.D_E_L_E_T_ = ' '  

cQuery += " ORDER BY SE1.E1_EMISSAO"      
cQuery := ChangeQuery(cQuery)
                                   
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTSE1', .F., .T.)
TcSetField("RPTSE1","E1_NUM"    ,"C" ,6,0)    
TcSetField("RPTSE1","E1_PARCELA","C" ,1,0)
TcSetField("RPTSE1","E1_EMISSAO","D" ,8,0)
TcSetField("RPTSE1","E1_VENCREA","D" ,8,0)
TcSetField("RPTSE1","E1_VALOR"  ,"N" ,TamSX3("E1_VALOR")[1],TamSX3("E1_VALOR")[2])

RPTSE1->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! RPTSE1->(EOF())

	aPicture := GVNFGetPict({"E1_NUM","E1_PARCELA","E1_EMISSAO","E1_VENCREA","VALOR", "E5_DATA","VALOR"},cTipoTempl) // Passo o nome do campo inexistente para nao trazer o valor do SX3 e Utilizar as pictures de acordo com o idioma
				        	     
	Ole_SetDocumentVar(oWord,"var_tit_fat_liq1",cString81)    // Fatura  	
	Ole_SetDocumentVar(oWord,"var_tit_fat_liq2",cString82)    // Parcela    
	Ole_SetDocumentVar(oWord,"var_tit_fat_liq3",cString83)    // Emissao
	Ole_SetDocumentVar(oWord,"var_tit_fat_liq4",cString84)    // Vencimento    
	Ole_SetDocumentVar(oWord,"var_tit_fat_liq5",cString85)    // Valor    	   	        	   

	RPTSE1->(DbGoTop())

	While !RPTSE1->(EOF())
                                               
   		SE5->(DbSetOrder(7))
		    If (SE5->(DbSeek(xFilial("SE5")+"FAT"+RPTSE1->E1_NUM)))        	
   				If SE5->E5_MOTBX <> "CNF"                                                               
			  		nCount ++
   					AADD(aFatLiq,{ RPTSE1->E1_NUM,;   
									 		RPTSE1->E1_PARCELA,;
											RPTSE1->E1_EMISSAO,;
                  	   						RPTSE1->E1_VENCREA,;        
								            RPTSE1->E1_VALOR})                                    
		   			nValtot := nValtot + aFatLiq[nCount][5]              
      		  	EndIf   
    		Else
      			nCount ++
   				AADD(aFatLiq,{ RPTSE1->E1_NUM,;  	      
	 								   RPTSE1->E1_PARCELA,;
			  							RPTSE1->E1_EMISSAO,;
					               	   RPTSE1->E1_VENCREA,;        
               						   RPTSE1->E1_VALOR})    
                                 
	   			nValtot := nValtot + aFatLiq[nCount][5]              	
	    	Endif
	    
			If nCount > 0

		  	 	cColuna5 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,aFatLiq[nCount][5]),aPicture[5]))    
	
				 //Altera o formato da data para o padrao americano quando o idioma utilizado for o inglês
				cdata	:= GAVR022Dat(aFatLiq[nCount][3], cIdioma)    
				cdata2	:= GAVR022Dat(aFatLiq[nCount][4], cIdioma)     
	    		OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "1", aFatLiq[nCount][1])    
				OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "2", aFatLiq[nCount][2])
				OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "3", cdata)    
				OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "4", cdata2)				
				OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "5", cColuna5)	  		   							 	
				
			EndIf
	       
   	 	RPTSE1->(DbSkip()) 
	   	 	
	End 
EndIf	
If Len(aFatLiq) > 0
	AADD(aFatLiq,{"","","",cString68,nValTot })
	
	nCount := Len(aFatLiq)
	
 	cColuna5 := cSimbMoeda + Alltrim(Transform(GVR022CMoe(cMoeda,nValTot),aPicture[5]))    
	OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "1", "")    
	OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "2", "")
	OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "3", "")    
	OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "4", cString68)				
	OLE_SetDocumentVar(oWord, "var_table9_cell" + AllTrim(Str(nCount)) + "5", cColuna5)	  		   							 	
EndIf
RestArea(aArea)
Return( aFatLiq )      
              

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GVR022CMoe    ³ Autor ³ Joeudo Santana    ³ Data ³27/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Valor convertido para Dolar		                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  GVR022CMoe()    	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor Convertido para Dolar                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022CMoe(cMoeda, nValor)
Local nValConver := 0  

If ValType(dDataFat) == "C"
	If Len(dDataFat) == 8
		dDataFat := CTOD(Subs(dDataFat,7,2)+"/"+Subs(dDataFat,5,2)+"/"+Subs(dDataFat,1,4))    
	EndIf	
EndIf	
If cMoeda == '2'	
	If  !Empty(nValor) 						    
	nValConver	:= xMoeda(nValor,Val('2'),Val('1'),dDataFat)   
	EndIf
Else 
	nValConver := nValor 
EndIf     

Return( nValConver )
                                
    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022Area   ³ Autor ³ Joeudo Santana    ³ Data ³26/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Descrição da área 				                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022Area()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Descrição da Área		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022Area(cArea, cIdioma)
Local aArea 	:= GetArea()
Local cQuery 	:= ""
Local cDescrArea  := ""
						
If Select("RPTFT2") > 0
	RPTFT2->(DbCloseArea())
EndIf

cQuery := "SELECT FT2.FT2_DESCRI "
cQuery += " FROM " 
cQuery += RetSqlName("FT2") + " FT2 "				
cQuery += "WHERE FT2_FILIAL = '" + xFilial("FT2") + "' "
cQuery += " AND FT2.FT2_CODENT = '" + cArea + "' "    
cQuery += " AND FT2.FT2_IDIOMA = '" + cIdioma + "' "
cQuery += " AND FT2.D_E_L_E_T_ = ' ' 

cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFT2', .F., .T.) 
cDescrArea := RPTFT2->FT2_DESCRI   
  

RestArea(aArea)
Return( cDescrArea )
                            

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022Vret   ³ Autor ³ Joeudo Santana    ³ Data ³08/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Valor de retificações aplicadas	            		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022Vret()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor de Retificações aplicadas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022Vret(cIdPreFat)

Local aArea 		:= GetArea()
Local cQuery		:= ""    

Local nTotHoras	:= 0
Local nTotValor	:= 0
Local nInverte		:= 1

Local nPosRet		:= 0
Local nValAux		:= 0

Local aVretif		:= {}
						
If Select("RPTFS8") > 0
	RPTFS8->(DbCloseArea())
EndIf
                           
cQuery := "SELECT FS8.FS8_CODCRI, FSK.FSK_DESCRI, FS8.FS8_FATUR, "
cQuery += "       FS8.FS8_VLROP, FSL.FSL_VLRUNI, FSL.FSL_DATA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8, "
cQuery += RetSqlName("FSK") + " FSK "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += "   AND FSK.FSK_FILIAL = '" + xFilial("FSK") + "' "
cQuery += "   AND FSK.FSK_CODIGO = FS8.FS8_CODCRI "
cQuery += "   AND FSK.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY FS8.FS8_CODCRI "

cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFS8', .F., .T.)

TcSetField("RPTFS8","FSL_DATA"  ,"D",08,0)    
TcSetField("RPTFS8","FS8_VLROP","N",TamSX3("FS8_VLROP")[1],TamSX3("FSL_SALDO")[2])
TcSetField("RPTFS8","FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFS8->(DbGoTop())  

While !RPTFS8->(EOF())  
  
	nInverte := If(RPTFS8->FS8_FATUR=="1",1,-1)

	nValAux := If(cMoeda=='1',;
									RPTFS8->FSL_VLRUNI,;
									Round(xMoeda(RPTFS8->FSL_VLRUNI,Val(cMoeda),1,RPTFS8->FSL_DATA,,nTaxaCont,nTaxaCont),0))	

	If (nPosRet := aScan(aVRetif,{ | _aVR | _aVR[1] == RPTFS8->FS8_CODCRI } ) ) > 0

		aVRetif[nPosRet][3] += RPTFS8->FS8_VLROP * nInverte
		aVRetif[nPosRet][4] += RPTFS8->FS8_VLROP * nValAux * nInverte

	Else

		AaDD(aVRetif,{RPTFS8->FS8_CODCRI,RPTFS8->FSK_DESCRI,RPTFS8->FS8_VLROP * nInverte,RPTFS8->FS8_VLROP * nValAux * nInverte})
		
	EndIf

	nTotHoras += RPTFS8->FS8_VLROP * nInverte
	nTotValor += RPTFS8->FS8_VLROP * nValAux * nInverte

	RPTFS8->(DbSkip())

EndDo
             
If Len(aVretif) > 0
	AADD(aVretif,{"",cString68,nTotHoras,nTotValor })
EndIf
  
RestArea(aArea)

Return( aVretif )           
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    | GVR22ASSUN()	³ Autor ³ Joeudo Santana 	³ Data ³03/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna  Contas a Receber em aberto     				      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR22ASSUN()	    			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Código e descrição dos assuntos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GVR22ASSUN(cIdprefat)  
Local aArea := GetArea()
Local cQuery := ""
Local cDescricao :=""
Local aAssunt := {}    

                                                                                                                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Código e descrição dos assuntos								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFTP") > 0
	RPTFTP->(DbCloseArea())
EndIf
						
	    
cQuery := "SELECT FTP_ASSUNT, FSB_DESCRI, FSB_PROCES,FSB_VARA,FSB_FORO"
cQuery += " FROM " 
cQuery += RetSqlName("FTP") + " FTP, "   
cQuery += RetSqlName("FSB") + " FSB "  				
cQuery += "WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "     
cQuery += " AND FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
cQuery += "	AND FTP_IDPFAT = '" + cIdprefat + "' "         
cQuery += "	AND FTP_VLCFIN > 0	"
cQuery += "	AND FSB_CODIGO = FTP_ASSUNT "
cQuery += "	AND FTP.D_E_L_E_T_ = ' '   
cQuery += "	AND FSB.D_E_L_E_T_ = ' ' 
cQuery := ChangeQuery(cQuery)
           
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTP', .F., .T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFTP->(DbGoTop())

While !RPTFTP->(EOF())


    cDescricao := AllTrim(RPTFTP->FSB_DESCRI)     
	IF !EMPTY(FSB_PROCES)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_PROCES)
	EndIf   
	IF !EMPTY(FSB_VARA)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_VARA)
	EndIf    
	IF !EMPTY(FSB_FORO)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_FORO)
	EndIf      		                                                   
		
	cDescricao:= upper(cDescricao)
		 
	AADD(aAssunt,{RPTFTP->FTP_ASSUNT,;  	      
                  cDescricao})    
 
	RPTFTP->(DbSkip())
 
End 

RestArea(aArea)
Return( aAssunt )   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022RetA   ³ Autor ³ Joeudo Santana    ³ Data ³08/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Valor de retificações automáticas            		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022RetA()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor de Retificações Automáticas	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
/*
Static Function GVR022RetA(cIdPreFat)

Local aArea 	:= GetArea()
Local cQuery	:= ""    
Local nTotValor	:= 0
Local nInverte	:= 1

						
If Select("RPTFS8") > 0
	RPTFS8->(DbCloseArea())
EndIf
                           
cQuery := "SELECT FS8.FS8_FATUR, FS8.FS8_VLROP * FSL.FSL_VLRUNI VALOR, FSL.FSL_CONTRA, FSL.FSL_DATA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8 "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' " 
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' " 
cQuery += "   AND FS8_ORIGEM = 'GAVM009' "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFS8', .F., .T.)
TcSetField('RPTFS8','VALOR','N',12,2)
TcSetField('RPTFS8','FSL_DATA','D',8,0)
                                                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFS8->(DbGoTop())  

While !RPTFS8->(EOF())  
	nInverte := If(RPTFS8->FS8_FATUR=="1",1,-1)
	FSC->(DbGoTo(GavContrato(RPTFS8->FSL_CONTRA,RPTFS8->FSL_DATA)))
	nTotValor += If(cMoeda=='1',RPTFS8->VALOR,;                                                                                  
						Round(xMoeda(RPTFS8->VALOR,Val(cMoeda),1,RPTFS8->FSL_DATA,,FSC->FSC_TXCONT,FSC->FSC_TXCONT),0)) * nInverte
	RPTFS8->(DbSkip())
EndDo

RestArea(aArea)
Return( nTotValor )           
      
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022DscFC  ³ Autor ³ Joeudo Santana    ³ Data ³08/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Valor de retificações automáticas            		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022DscFC()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor de Retificações Automáticas	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022DscFC(cIdPreFat)

Local aArea 	:= GetArea()
Local cQuery	:= ""    
Local nTotValor	:= 0
Local nInverte	:= 1

						
If Select("RPTFS8") > 0
	RPTFS8->(DbCloseArea())
EndIf
                           
cQuery := "SELECT FS8.FS8_FATUR, FS8.FS8_VLROP * FSL.FSL_VLRUNI VALOR, FSL_DATA, FSL_CONTRA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8 "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' " 
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' " 
cQuery += "   AND FS8_ORIGEM = 'GAVM009' "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.FS8_CODCRI <> '015' " 
cQuery += "   AND FS8.FS8_CODCRI <> '" + cCodRetPar + "' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFS8', .F., .T.)
TcSetField('RPTFS8','VALOR','N',12,2)
TcSetField("RPTFS8","FSL_DATA","D",8,0)
                                                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFS8->(DbGoTop())  

While !RPTFS8->(EOF())  
	nInverte := If(RPTFS8->FS8_FATUR=="1",1,-1)
	FSC->(DbGoTo(GavContrato(RPTFS8->FSL_CONTRA,RPTFS8->FSL_DATA)))
	nTotValor += If(cMoeda=='1',RPTFS8->VALOR,;                                                                                  
						Round(xMoeda(RPTFS8->VALOR,Val(cMoeda),1,RPTFS8->FSL_DATA,,FSC->FSC_TXCONT,FSC->FSC_TXCONT)+0.005,0)) * nInverte
	RPTFS8->(DbSkip())
EndDo

RestArea(aArea)
Return( nTotValor )   
 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022RetM   ³ Autor ³ Joeudo Santana    ³ Data ³08/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Valor de retificações Manuais               		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022RetM()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor de Retificações Manuais		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022RetM(cIdPreFat)

Local aArea 	:= GetArea()
Local cQuery	:= ""    
Local nTotValor	:= 0
Local nInverte	:= 1

						
If Select("RPTFS8") > 0
	RPTFS8->(DbCloseArea())
EndIf
                           
cQuery := "SELECT FS8.FS8_FATUR, FS8.FS8_VLROP * FSL.FSL_VLRUNI VALOR, FSL.FSL_CONTRA, FSL.FSL_DATA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8, "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' " 
cQuery += "   AND FS8.FS8_ORIGEM = '' "
cQuery += "   AND FS8.FS8_CODCRI != '" + cCodRetPar + "'"
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFS8', .F., .T.)
TcSetField('RPTFS8','VALOR','N',12,2)
TcSetField('RPTFS8','FSL_DATA','D',8,0)
                                                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFS8->(DbGoTop())  

While !RPTFS8->(EOF())  

	nInverte := If(RPTFS8->FS8_FATUR=="1",1,-1)
	FSC->(DbGoTo(GavContrato(RPTFS8->FSL_CONTRA,RPTFS8->FSL_DATA)))
	nTotValor += If(cMoeda=='1',RPTFS8->VALOR,;                                                                                     
							Round(xMoeda(RPTFS8->VALOR,Val(cMoeda),1,RPTFS8->FSL_DATA,,FSC->FSC_TXCONT,FSC->FSC_TXCONT)+0.005,2)) * nInverte
	RPTFS8->(DbSkip())

EndDo

RestArea(aArea)
Return( nTotValor )    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022RetP   ³ Autor ³ Joeudo Santana    ³ Data ³08/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Valor da Retificação Manual, ou seja retificação 	        ³±±
±±³          ³  '999' conhecido como Desconto Especial.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022RetP()         	  		                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor da retificação, do Parametro		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function GVR022RetP(cIdPreFat)

Local aArea 	:= GetArea()
Local cQuery	:= ""   
Local nValor 	:= 0  
						
If Select("RPTFS8") > 0
	RPTFS8->(DbCloseArea())
EndIf
                           
cQuery := "SELECT  FS8.FS8_VLROP * FSL.FSL_VLRUNI VALOR, FSL.FSL_DATA, FSL.FSL_CONTRA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8 "
cQuery += " WHERE FS8_CODCRI = '" + cCodRetPar + "'"
cQuery += "   AND FSL.FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_IDPAI = FSL.FSL_MSIDEN "  
cQuery += "   AND FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' " 
 
cQuery := ChangeQuery(cQuery)                                 
	
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFS8', .F., .T.)
TcSetField('RPTFS8','VALOR','N',12,2)
TcSetField('RPTFS8','FSL_DATA','D',8,0)

RPTFS8->(DbGotop())
RPTFS8->(DbEval( { || FSC->(DbGoTo(GavContrato(RPTFS8->FSL_CONTRA,RPTFS8->FSL_DATA))),;
			nValor += If(cMoeda=='1',;
								RPTFS8->VALOR,;                                                                                             
			 					Round(xMoeda(RPTFS8->VALOR,Val(cMoeda),1,RPTFS8->FSL_DATA,,FSC->FSC_TXCONT,FSC->FSC_TXCONT)+0.005,0)) } ))

RPTFS8->(DbCloseArea())
 
RestArea(aArea)
Return( nValor )      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022RDES   ³ Autor ³ Joeudo Santana    ³ Data ³08/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Retorna o valor orinal do apontamento, tirando 			  ³±±
±±³          ³  a retificação do parÂmetro                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022RDES()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor do apontamento sem retificação do Parametro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                      

Static Function GVR022RDES(cFslmsiden, nFslSaldo)

	If FS8->(DbSeek(xFilial("FS8")+"FSL"+cFslmsiden))        
	
    	While FS8->FS8_FILIAL == xFilial("FS8").and. FS8->FS8_ALIAS == "FSL"  .and. FS8->FS8_IDPAI == cFslmsiden
    	 	 If FS8->FS8_CODCRI == cCodRetPar .Or. !Empty(FS8->FS8_ORIGEM)
  	 	     
    	 	     nFslSaldo := nFslSaldo + FS8->FS8_VLROP
    	 	     
    	 	 EndIf		  	 		 
        	FS8->(DbSkip())
        End               
    EndIf
    
Return nFslSaldo
                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022DscCon   ³ Autor ³ Lucas    ³ Data ³ 28/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Retorna o valor do desconto contratual		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022RDES()     	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Valor do apontamento sem retificação do Parametro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                      

Static Function GVR022DscCon(cIdPreFat)
Local aArea := GetArea()
Local cQuery := ""  
Local nValDscCon := 0
Local cAliasQry := GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Resumo por Timekeeper											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf  
			    
cQuery := "SELECT FSL.FSL_CONTRA, FSL.FSL_DATA, FSL.FSL_VLRUNI, FS8.FS8_VLROP, FS8.FS8_FATUR " 
cQuery += "  FROM " 
cQuery += RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FS8") + " FS8  "			
cQuery += "WHERE FSL.FSL_IDPFAT  = '" + cIdPreFat + "' "
cQuery += "  AND FSL_FILIAL = '" + xFilial("FSL") + "' "  
cQuery += "  AND FSL.D_E_L_E_T_ = ' ' " 
cQuery += "  AND FSL.FSL_MSIDEN = FS8.FS8_IDPAI "
cQuery += "  AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "  AND FS8.FS8_ALIAS = 'FSL'"
cQuery += "  AND FS8.FS8_ORIGEM <> ' '"
cQuery += "  AND FS8.FS8_CODCRI = '015'"
cQuery += "  AND FS8.D_E_L_E_T_ = ' ' " 
                                                                                                                                                                                        
cQuery := ChangeQuery(cQuery)                                

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"FSL_VLRUNI","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
TcSetField(cAliasQry,"FS8_VLROP","N",TamSX3("FS8_VLROP")[1],TamSX3("FS8_VLROP")[2])
TcSetField(cAliasQry,"FS8_FATUR","N",TamSX3("FS8_FATUR")[1],TamSX3("FS8_FATUR")[2])		
TcSetField(cAliasQry,"FSL_DATA","D",8,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || 	FSC->(DbGoTo(GavContrato((cAliasQry)->FSL_CONTRA,(cAliasQry)->FSL_DATA))),;
								nTxCont := FSC->FSC_TXCONT,;
								nValDscCon += ;
									If(cMoeda=='1',;
										(cAliasQry)->FS8_VLROP * (cAliasQry)->FSL_VLRUNI,;                                                                             
										Round(xMoeda((cAliasQry)->FS8_VLROP * (cAliasQry)->FSL_VLRUNI,Val(cMoeda),1,(cAliasQry)->FSL_DATA,nTxCont,nTxCont)+0.005,0)) } ))

RestArea(aArea)

Return( nValDscCon ) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    | GVR22SAEV	³ Autor ³ Lucas 	³ Data ³ 29/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna Sumario de Assuntos para PFe FT com Condição Financeira 12 e 13.     				      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR22SAEV()	    			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Código e descrição dos assuntos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR022                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GVR22SAEV(cIdprefat)  
Local aArea := GetArea()
Local cQuery := ""
Local cDescricao :=""
Local aAssunt := {}    

                                                                                                                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Código e descrição dos assuntos								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFTP") > 0
	RPTFTP->(DbCloseArea())
EndIf
						
	    
cQuery := "SELECT FTP_ASSUNT, FSB_DESCRI, FSB_PROCES,FSB_VARA,FSB_FORO"
cQuery += " FROM " 
cQuery += RetSqlName("FTP") + " FTP, "   
cQuery += RetSqlName("FSB") + " FSB "  				
cQuery += "WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "     
cQuery += " AND FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
cQuery += "	AND FTP_IDPFAT = '" + cIdprefat + "' "         
cQuery += "	AND FTP_VLCFIN > 0	"
cQuery += "	AND FSB_CODIGO = FTP_ASSUNT "
cQuery += "	AND FTP.D_E_L_E_T_ = ' '   
cQuery += "	AND FSB.D_E_L_E_T_ = ' ' 
cQuery := ChangeQuery(cQuery)
           
DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTP', .F., .T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFTP->(DbGoTop())

While !RPTFTP->(EOF())


    cDescricao := AllTrim(RPTFTP->FSB_DESCRI)     
	IF !EMPTY(FSB_PROCES)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_PROCES)
	EndIf   
	IF !EMPTY(FSB_VARA)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_VARA)
	EndIf    
	IF !EMPTY(FSB_FORO)      
		cDescricao := cDescricao + " - " + AllTrim(RPTFTP->FSB_FORO)
	EndIf      		                                                   
		
	cDescricao:= upper(cDescricao)
		 
	AADD(aAssunt,{RPTFTP->FTP_ASSUNT,;  	      
                  cDescricao})    
 
	RPTFTP->(DbSkip())
 
End 

RestArea(aArea)
Return( aAssunt )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GVR022TApo   ³ Autor ³ Alexandre B. Silva³ Data ³29/03/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³  Total de apontamentos da fatura              		      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVR022TApo()      	  		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR032                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVR022TApo(cIdPreFat)

Local aRet := {0,0,0,0}
Local cQuery := ""
Local aArea := GetArea()
Local cAliasQry := GetNextAlias()
Local nValAux	:= 0

cQuery := " Select 1 TIPOAPO, FSL_SALDO SALDO, FSL_VLRUNI VALOR, FSL_DATA DATAAPO, FSL_CONTRA CONTRA "
cQuery += "   From " + RetSqlName("FSL") + " "
cQuery += "  Where FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "    And FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += " Union All "
cQuery += " Select 2 TIPOAPO, 0 SALDO, FSI_SALDO * FSI_VLRUNI VALOR, FSI_DATA DATAAPO, FSI_CONTRA CONTRA "
cQuery += "   From " + RetSqlName("FSI") + " "
cQuery += "  Where FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "    And FSI_IDPFAT = '" + cIdPreFat + "' "
cQuery += "    And FSI_APPRIM != '1' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += " Union All " // Eventos de despesas
cQuery += " Select 2 TIPOAPO, 0 SALDO, FSR_VLREAL VALOR, FSR_DATA DATAAPO, FSR_CONTRA CONTRA "
cQuery += "   From " + RetSqlName("FSR") + " "
cQuery += "  Where FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "    And FSR_IDPFAT = '" + cIdPreFat + "' "
cQuery += "    And FSR_TPAPON = '2' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += " Union All " // Eventos de honorarios
cQuery += " Select 3 TIPOAPO, 0 SALDO, FSR_VLREAL VALOR, FSR_DATA DATAAPO, FSR_CONTRA CONTRA "
cQuery += "   From " + RetSqlName("FSR") + " "
cQuery += "  Where FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "    And FSR_IDPFAT = '" + cIdPreFat + "' "
cQuery += "    And FSR_TPAPON != '2' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += " Union All "
cQuery += " Select 4 TIPOAPO, FSL_HRCENT SALDO, FSL_VLRUNI VALOR, FSL_DATA DATAAPO, FSL_CONTRA CONTRA "
cQuery += "   From " + RetSqlName("FSL") + " "
cQuery += "  Where FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "    And FSL_IDPFAT = '" + cIdPreFat + "' "
cQuery += "    And FSL_APPRIM != '1' "
cQuery += "    And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"TIPOAPO","N",1,0)
TcSetField(cAliasQry,"VALOR","N",14,2)
TcSetField(cAliasQry,"DATAAPO","D",8,0)

(cAliasQry)->(DbGoTop())

While !(cAliasQry)->(Eof())

	FSC->(DbGoTo(GavContrato((cAliasQry)->CONTRA,(cAliasQry)->DATAAPO)))

	If (cAliasQry)->VALOR > 0

		If (cAliasQry)->TIPOAPO == 2 .Or. (cAliasQry)->TIPOAPO == 3
	
			aRet[(cAliasQry)->TIPOAPO] += Round(xMoeda((cAliasQry)->VALOR,Val(cMoeda),1,(cAliasQry)->DATAAPO,,;
																FSC->FSC_TXCONT,FSC->FSC_TXCONT)+0.005,2) 
																
		Else
		
			nValAux := If(cMoeda=='1',;
								(cAliasQry)->VALOR,;
								Round(xMoeda((cAliasQry)->VALOR,Val(cMoeda),1,(cAliasQry)->DATAAPO,,;
										FSC->FSC_TXCONT,FSC->FSC_TXCONT),0))
										
			aRet[(cAliasQry)->TIPOAPO] += nValAux * (cAliasQry)->SALDO
	
		EndIf
		
	EndIf
		
	(cAliasQry)->(DbSkip())
	
EndDo

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

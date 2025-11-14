#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFNfesf
Rotina para geração do XML da Nota Fiscal Eletrônica 
*XML Modelo Totvs - Modulo SIGATAF

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cTpOper   	- Tipo da Nota Fiscal (Entrada/Saida)
@param cChvNfe   	- Chave da Nota Fiscal Eletronica
@param cTpDoc 	 	- Tipo de Documento

@return Nil 
/*/
//-------------------------------------------------------------------                                       
User Function TAFNfesf(cTpOper,cChvNfe,cTpDoc)    

	Local aNota	   	:= {}    
	Local aNfVinc		:= {} 
	Local aNfVincP 	:= {}  
	Local aDest		:= {}
	Local aEntrega	:= {}
	Local aRetirad	:= {}   
	Local aProd		:= {} 
	Local aDI			:= {}  
	Local aVeiNv		:= {}  
	Local aMed			:= {}
	Local aMedic		:= {} 
	Local aArm			:= {} 
	Local aArma		:= {}  
	Local aComb		:= {} 
	Local aImp       	:= {}
	Local aImposto	:= {}
	Local aItImp		:= {} 
	Local aTotalNF	:= {}
	Local aTotTrib	:= {} 
	Local aTransp		:= {}  
	Local aVol			:= {}
	Local aDupFat		:= {}
	Local aExport	  	:= {}  
	Local aCompra		:= {}  
	Local aLacres		:= {} 
	Local aCana		:= {}   
	Local aInfoAdi	:= {}
	Local lVazio		:= .T.
	Local nPos			:= 0
	Local cNatOper 	:= ""  
	Local cString		:= ""  
	Local lBrinde		:= .F.  
	Local cParDest	:= ""
	Local cPartRet 	:= ""  
	Local cParCol	 	:= "" 	
 	Local cPartEnt  	:= ""    
	Local cAuxDI		:= "" 
	Local nQtdC3S		:= 0       
	Local cCodReg		:= ""  
	Local cIdTrans	:= ""  
	Local cNfe		   	:= "" 
	Local cIndPag		:= ""
	Local nOrdC1H	   	:= 0
	Local nRecC1H	   	:= 0 
	Local nOrdC20		:= 0
	Local nRecC20		:= 0    
	
	Default cTpOper  := PARAMIXB[1]
	Default cChvNfe  := PARAMIXB[2] 
	Default cTpDoc   := PARAMIXB[3]
   	
   	cCodReg := Posicione("C1E",3,xFilial("C1E")+PadR(AllTrim(SM0->M0_CODFIL),GetSx3Cache("C1E_FILTAF","X3_TAMANHO"))+"1","C1E_CRT")    
  
 	dbSelectArea("C20")
 	dbSetOrder(4)
 	If C20->( MsSeek(xFilial("C20")+cChvNfe) )    
		aAdd(aNota,IIf(Empty(C20->C20_SERIE),"000",AllTrim(C20->C20_SERIE)))
		aAdd(aNota,StrZero(Val(C20->C20_NUMDOC),9))
		aAdd(aNota,C20->C20_DTDOC) 
		aAdd(aNota,C20->C20_DTES)  
		aAdd(aNota,C20->C20_HSAIEN)
		  
		cIndPag := C20->C20_INDPAG
		nOrdC20	:= C20->(IndexOrd())
		nRecC20	:= C20->(Recno()) 
		
		dbSelectArea("C26")
		dbSetOrder(1)
		C26->(MsSeek(xFilial("C26")+C20->C20_CHVNF)) 
		While !C26->(Eof()) .And. C26->C26_CHVNF == C20->C20_CHVNF    
			dbSelectArea("C20")
			dbSetOrder(5)
			C20->(MsSeek(xFilial("C20")+C26->(C26_INDOPE+C26_CODMOD+C26_SERIE+C26_SUBSER+C26_NUMDOC+DTOS(C26_DTDOC)+C26_CODPAR)))     
			cModelo := Posicione('C01',3,xFilial("C01")+C26->C26_CODMOD,"C01_CODIGO")
			If cModelo == "04"                                                                                                                                                                                
				aAdd(aNfVincP, {SM0->M0_ESTCOB ;					   	   				//[1]Codigo da UF do emitente do Documento Fiscal	 //Posicone(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF,"C09_UF")
					 		 , TAFCDate(C20->C20_DTDOC,'YYMM');  		   				//[2]Ano e Mês de emissão da NF
							 , SM0->M0_CGC; 												//[3]CNPJ do emitente 
							 , VldIE(SM0->M0_INSC);          							//[4]Inscrição Estatual
							 , cModelo;                               				//[5]Modelo do documento fiscal
							 , IIf(Empty(C20->C20_SERIE),"000",C20->C20_SERIE); 		//[6]Serie do documento fiscal
					   	 	 , C20->C20_NUMDOC;                                 		//[7]Numero do documento fiscal
							 , C20->C20_CHVELE})        	                    		//[8]Chave NFe
			Else
				aAdd(aNfVinc , {SM0->M0_ESTCOB;  										//[1]Codigo da UF do emitente do Documento Fiscal   	//Posicone(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF,"C09_UF")
							 , TAFCDate(C20->C20_DTDOC,'YYMM');						//[2]Ano e Mês de emissão da NF
							 , SM0->M0_CGC; 												//[3]CNPJ do emitente   									//Verificar formulario proprio //Posicione('C0U',3,xFilial("C0U")+C20->C20_TPDOC,"C0U_CODIGO")
							 , cModelo;													//[4]Modelo do documento fiscal
					   	 	 , IIf(Empty(C20->C20_SERIE),"000",C20->C20_SERIE);		//[5]Serie do documento fiscal
							 , C20->C20_NUMDOC;											//[6]Numero do documento fiscal
							 , C20->C20_CHVELE})  										//[7]Chave NFe 		    
			EndIf
			C26->(dbSkip())
		EndDo   
		
	 	C20->(dbSetOrder(nOrdC20))
	 	C20->(dbGoTo(nRecC20))
		
		dbSelectArea("C3A")
		dbSetOrder(1)
		If C3A->(MsSeek(xFilial("C3A")+C20->C20_CHVNF))
	   		cPartRet  	:= C3A->C3A_CPARRE //Rementente
	   		cParDest  	:= C3A->C3A_CPARDE //Entrega
	   		cParCol	:= C3A->C3A_CPARCO //Transportadora Coleta	
	   		cPartEnt  	:= C3A->C3A_CPAREN //Transportadora Entrega
		EndIf
		
		dbSelectArea("C1H")
		dbSetOrder(5)
		C1H->(MsSeek(xFilial("C1H")+C20->C20_CODPAR)) 
		
		aAdd(aDest	, AllTrim(C1H->C1H_CNPJ))     													  				//[01]CNPJ do destinatário 
		aAdd(aDest	, AllTrim(C1H->C1H_CPF))                                                           		//[02]CPF do destinatário 
		aAdd(aDest	, AllTrim(C1H->C1H_NOME))                                                          		//[03]Razão Social ou nome do destinatário
		aAdd(aDest	, AllTrim(C1H->C1H_END))                                                           		//[04]Logradouro 
		aAdd(aDest	, AllTrim(C1H->C1H_NUM))                                                          		//[05]Número 
		aAdd(aDest	, AllTrim(C1H->C1H_COMPL))                                                         		//[06]Complemento 
		aAdd(aDest	, AllTrim(C1H->C1H_BAIRRO))                                                        		//[07]Bairro 
		aAdd(aDest	, AllTrim(Posicione("C07",3,xFilial("C07")+C1H->C1H_CODMUN,"C07_CODIGO")))         		//[08]Código do município 
		aAdd(aDest	, AllTrim(C07->C07_DESCRI))                                                        		//[09]Nome do município 
		aAdd(aDest	, AllTrim(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF	  ,"C09_UF")))          			//[10]Sigla da UF 
		aAdd(aDest	, AllTrim(C1H->C1H_CEP))                                                        			//[11]Código do CEP 
		aAdd(aDest	, AllTrim(Str(Val(Posicione("C08",3,xFilial("C08")+C1H->C1H_CODPAI,"C08_CODIGO")))))  	//[12]Código do País 
		aAdd(aDest	, AllTrim(C08->C08_DESCRI))                                                        		//[13]Nome do País 
		aAdd(aDest	, AllTrim(C1H->C1H_DDD) + AllTrim(C1H->C1H_FONE))                                 		//[14]Telefone 
    	aAdd(aDest	, AllTrim(C1H->C1H_IE))                   										  			//[15]IE 
		aAdd(aDest	, AllTrim(C1H->C1H_SUFRAM))                                                       		//[16]Inscrição na SUFRAMA 
		aAdd(aDest	, AllTrim(C1H->C1H_EMAIL))                                                        		//[17]Email     
		
		nOrdC1H	    := C1H->(IndexOrd())
		nRecC1H	    := C1H->(IndexOrd())
				
		If !Empty(cPartRet) .And. cTpOper == "0"  																//++ fazer tratamento para aparecer somente se for diferente do destinatário
			C1H->(MsSeek(xFilial("C1H")+cPartRet))
			aAdd(aRetirad , AllTrim(C1H->C1H_CNPJ))     											    			//[01]CNPJ do destinatário para Retirada
			aAdd(aRetirad , AllTrim(C1H->C1H_CPF))                                                      	//[02]CPF do destinatário para Retirada
			aAdd(aRetirad , AllTrim(C1H->C1H_END))                                                      	//[03]Logradouro
			aAdd(aRetirad , AllTrim(C1H->C1H_NUM))                                                      	//[04]Número
			aAdd(aRetirad , AllTrim(C1H->C1H_COMPL))                                                    	//[05]Complemento 
			aAdd(aRetirad , AllTrim(C1H->C1H_BAIRRO))                                                   	//[06]Bairro para Retirada
			aAdd(aRetirad , AllTrim(Posicione("C07",3,xFilial("C07")+C1H->C1H_CODMUN,"C07_CODIGO")))    	//[07]Código do município 
			aAdd(aRetirad , AllTrim(C07->C07_DESCRI))                                                   	//[08]Nome do município 
			aAdd(aRetirad , AllTrim(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF,"C09_UF")))           	//[09]Sigla da UF 
				 	
		ElseIf !Empty(cParDest) .And. cTpOper == "1"
			C1H->(MsSeek(xFilial("C1H")+cParDest))
			aAdd(aEntrega , AllTrim(C1H->C1H_CNPJ))     															//[01]CNPJ do destinatário para Entrega
			aAdd(aEntrega , AllTrim(C1H->C1H_CPF))                                                      	//[02]CPF do destinatário para Entrega
			aAdd(aEntrega , AllTrim(C1H->C1H_END))                                                      	//[03]Logradouro
			aAdd(aEntrega , AllTrim(C1H->C1H_NUM))                                                      	//[04]Número 
			aAdd(aEntrega , AllTrim(C1H->C1H_COMPL))                                                    	//[05]Complementod
			aAdd(aEntrega , AllTrim(C1H->C1H_BAIRRO))                                                   	//[06]Bairro 
			aAdd(aEntrega , AllTrim(Posicione("C07",3,xFilial("C07")+C1H->C1H_CODMUN,"C07_CODIGO")))    	//[07]Código do município 
			aAdd(aEntrega , AllTrim(C07->C07_DESCRI))                                                   	//[08]Nome do município 
			aAdd(aEntrega , AllTrim(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF,"C09_UF")))      			//[09]Sigla da UF 
			
		EndIf  
		
		aAdd(aTransp ,Posicione("C0X",3,xFilial("C0X")+C20->C20_INDFRT,"C0X_CODIGO"))						//[01]Modalidade do Frete
		If !Empty(cParCol) .Or. !Empty(cPartEnt)
			If !Empty(cParCol) .And. cTpOper == "0" 
		   		C1H->(MsSeek(xFilial("C1H")+cParCol))  
		 	ElseIf !Empty(cPartEnt) .And. cTpOper == "1" 
		  		C1H->(MsSeek(xFilial("C1H")+cPartEnt))
		 	EndIf          
		 	
		 	If Found() .And. cTpOper $ "01" 
				aAdd(aTransp , AllTrim(C1H->C1H_CNPJ))     											     		//[02]CNPJ do Transportador
				aAdd(aTransp , AllTrim(C1H->C1H_CPF))                                                    	//[03]CPF do Transportador		
				aAdd(aTransp , AllTrim(C1H->C1H_NOME))     											     		//[04]Razao Social ou nome   
				aAdd(aTransp , AllTrim(C1H->C1H_IE))													 			//[05]Inscricao Estadual
				aAdd(aTransp , AllTrim(C1H->C1H_END))                                                    	//[06]Logradouro
				aAdd(aTransp , AllTrim(C1H->C1H_NUM))                                                    	//[07]Número 
				aAdd(aTransp , AllTrim(C1H->C1H_COMPL))                                                  	//[08]Complemento 
				aAdd(aTransp , AllTrim(Posicione("C07",3,xFilial("C07")+C1H->C1H_CODMUN,"C07_DESCRI")))  	//[09]Nome do municipio
				aAdd(aTransp , AllTrim(Posicione("C09",3,xFilial("C09")+C1H->C1H_UF,"C09_UF")))          	//[10]Sigla da UF
			EndIf    
		EndIf 
		
		C1H->(dbSetOrder(nOrdC1H))
		C1H->(dbGoTo(nRecC1H))
		
	    dbSelectArea("C30")
		dbSelectArea(1)
		C30->(MsSeek(xFilial("C30")+C20->C20_CHVNF)) 
		cNatOper := C30->C30_CFOP     
		While C30->(!Eof()) .And. C20->C20_CHVNF == C30->C30_CHVNF
			dbSelectArea("C1L")
			dbSetOrder(3)  
			C1L->(MsSeek(xFilial("C1L")+C30->C30_CODITE))
			aAdd(aProd	,{Len(aProd)+1;      																	//[01]Número do item (AutoIncremento)
			         	, C1L->C1L_CODIGO;               														//[02]Código do produto ou serviço 
			         	, C1L->C1L_CODBAR;                                                              	//[03]Antigo código EAN ou código de barras 
			         	, C1L->C1L_DESCRI;                                                              	//[04]Descrição do produto ou serviço  
		           	, Posicione("C0A",3,xFilial("C0A")+C1L->C1L_CODNCM,"C0A_CODIGO");             	//[05]Código NCM com 8 dígitos ou 2 dígitos (gênero) 
			         	, C0A->C0A_EXNCM;                                                               	//[06]EX_TIPI 
			         	, Posicione("C0Y",3,xFilial("C0Y")+C30->C30_CFOP ,"C0Y_CODIGO");                	//[07]Código Fiscal de Operações e Prestações
			         	, Posicione("C1J",3,xFilial("C1J")+C30->C30_UM 	 ,"C1J_CODIGO");               	//[08]Unidade Comercial 
			         	, C30->C30_QUANT;                                                               	//[09]Quantidade Comercial 
			         	, (C30->C30_TOTAL/C30->C30_QUANT)+(C30->C30_VLDESC/C30->C30_QUANT);             	//[10]Valor Unitário de Comercialização 
			         	, C30->C30_TOTAL+C30->C30_VLDESC;                                               	//[11]Valor Total Bruto dos Produtos ou Serviços 
			         	, C30->C30_QUANT;                                                               	//[12]Quantidade Tributável
			         	, (C30->C30_TOTAL/C30->C30_QUANT)+(C30->C30_VLDESC/C30->C30_QUANT);     	    	//[13]Valor Unitário de tributação   
			         	, 0;                                                                            	//[14]*Valor Total do Frete  
			         	, 0;																	       			//[15]*Valor Total do Seguro
			         	, C30->C30_VLDESC;                                                              	//[16]Valor do Desconto  
			         	, C30->C30_VLOUTR;                                                              	//[17]Outras despesas acessórias 
			         	, "1"; //++                                                                     	//[18]Indica se valor do Item (vProd) entra no valor total da NF-e (vProd) 
			         	, Posicione("C03",3,xFilial("C03")+C1L->C1L_ORIMER,"C03_CODIGO");               	//[19]Origem do Produto
			         	, C1L->C1L_ALQICM;                                                              	//[20]Aliquota ICM
			         	, C1L->C1L_ALQIPI;                                                              	//[21]Aliquota IPI
			         	, C1L->C1L_REDBC;                                                               	//[22]Reducao Base Calculo
			         	, C30->C30_CSOSN;                                                              	//[23]Codigo da situacao da operacao no Simples Nacional  
			         	, C30->C30_BCRETQ;                                                        		//[24]Valor da BC do ICMS ST Retido
						, C30->C30_VLRET; 														   				//[25]Valor do ICMS ST Retido 
		             	, Posicione("C3T",3,xFilial("C3T")+C30->C30_CLENQ,"C3T_CODIGO");  					//[26]Classe de enquadramento do IPI para Cigarros e Bebidas
		            	, Posicione("C3U",3,xFilial("C3U")+C30->C30_SELO ,"C3U_CODIGO");             	//[27]Codigo do selo de controle IPI 
		            	, C30->C30_QTDSEL;                          											//[28]Qtd Selo      
		            	, "999";																					//[29]Codigo  de  Enquadramento Legal do IPI
		             	, Posicione("C0B",3,xFilial("C0B")+C30->C30_CODSER,"C0B_CODIGO");					//[30]Item da Lista de Serviços
			        	, C30->C30_DESNFE; //++C30->C30_DESCFE                                         	//[31]Informacoes adicionais do produto
						, C30->C30_NUMITEM})                                                            	//[32]Número do Item  na tabela C30 
			
			dbSelectArea("C34")
			dbSelectArea(1)
			C34->(MsSeek(xFilial("C34")+C30->(C30_CHVNF+C30_NUMITE)))
			While C34->(!Eof()) .And. C30->(C30_CHVNF+C30_NUMITE) == C34->(C34_CHVNF+C34_NUMITE) 		
				aAdd(aVeiNv	,{C34->C34_NUMITE;														//[01]Numero do Item 					
								, C34->C34_INDVEI;   													//[02]Tipo da operação
								, C34->C34_CHASSI;	 													//[03]Chassi do veículo
								, Posicione("CEL",1,xFilial("CEL")+C34->C34_CODCOR,"CEL_CODIGO");	//[04]Cor
								, CEL->CEL_DESCRI;   													//[05]Descrição da Cor 
								, C34->C34_POTENC;   													//[06]Potência Motor (CV)
								, C34->C34_CILIND;   													//[07]Cilindradas  
								, C34->C34_PESOLI;   													//[08]Peso Líquido
								, C34->C34_PESOBR;   													//[09]Peso Bruto
								, C34->C34_SERIAL;    													//[10]Serial (série)
								, Posicione("CAX",1,xFilial("CAX")+C34->C34_TPCOMB,"CAX_CODIGO");	//[11]Tipo de combustível 
								, C34->C34_NMOTOR;   													//[12]Número de Motor
								, C34->C34_TRACAO;   													//[13]Capacidade  Máxima de Tração 
								, C34->C34_DISTEI;   													//[14]Distância entre eixos
								, C34->C34_ANOMOD;   													//[15]Ano Modelo de Fabricação                              
								, C34->C34_ANOFAB;   													//[16]Ano de Fabricação
								, C34->C34_TPPINT;	 													//[17]Tipo de Pintura
								, Posicione("CAJ",1,xFilial("CAJ")+C34->C34_TPVEIC,"CAJ_CODIGO");	//[18]Tipo de Veículo
								, Posicione("CAK",1,xFilial("CAK")+C34->C34_ESPVEI,"CAK_CODIGO");	//[19]Espécie de Veículo
								, C34->C34_CONVIN;	 													//[20]Condição do VIN
								, C34->C34_CONVEI;	 													//[21]Condição do Veículo
								, C34->C34_CODMOD; 	 													//[22]Código Marca Modelo
								, Posicione("CAL",1,xFilial("CAL")+C34->C34_CORDEN,"CAL_CODIGO"); 	//[23]Código da Cor 
								, C34->C34_LOTAC;	 														//[24]Capacidade  máxima  de lotação 
								, C34->C34_RESTR})   													//[25]Restrição     
				C34->(DbSkip())
			EndDo  
			
			dbSelectArea("C31")
			dbSelectArea(1)
			C31->(MsSeek(xFilial("C31")+C30->(C30_CHVNF+C30_NUMITE))) 
			While C31->(!Eof()) .And. C30->(C30_CHVNF+C30_NUMITE) == C31->(C31_CHVNF+C31_NUMITE)    
				aAdd(aMed,C31->C31_NUMITE)     	//[1]Numero do Item
				aAdd(aMed,C31->C31_LOTE)	   		//[2]Número do Lote 
				aAdd(aMed,C31->C31_QUANT)	   	//[3]Quantidade de produto no Lote
				aAdd(aMed,C31->C31_DTFAB)	   	//[4]Data de fabricação
				aAdd(aMed,C31->C31_DTVAL)		//[5]Data de validade
				aAdd(aMed,C31->C31_VLTBMX)		//[6]Preço máximo consumidor
				aAdd(aMedic,aMed)
				aMed := {}
				C31->(DbSkip())
			EndDo  
	
			dbSelectArea("C33")
			dbSelectArea(1)
			C33->(MsSeek(xFilial("C33")+C30->(C30_CHVNF+C30_NUMITE))) 		
			While C33->(!Eof()) .And. C30->(C30_CHVNF+C30_NUMITE) == C33->(C33_CHVNF+C33_NUMITE) 
		   		aAdd(aArm,C33->C33_NUMITE)		//[1]Numero do Item
				aAdd(aArm,C33->C33_INDARM)    	//[2]Indicador do tipo de arma de fogo
				aAdd(aArm,C33->C33_NUMARM)     	//[3]Número de série da arma
				aAdd(aArm,C33->C33_NRCANO)     	//[4]Número de série do cano
				aAdd(aArm,C33->C33_DESCRI)     	//[5]Descrição completa da arma
				aAdd(aArma,aArm)
				aArm := {}
				C33->(DbSkip())  
			EndDo 
			
			dbSelectArea("C36")
			dbSelectArea(1)
			C36->(MsSeek(xFilial("C36")+C30->(C30_CHVNF+C30_NUMITE))) 		
			While C36->(!Eof()) .And. C30->(C30_CHVNF+C30_NUMITE) == C36->(C36_CHVNF+C36_NUMITE) 
			    aAdd(aComb	,{C36->C36_NUMITE;											//[1]Numero do Item
			    			, ("C0G",8,xFilial("C0G")+C1L->C1L_CODANP,"C0G_CODIGO"); 	//[2]Código de produto da ANP 
						  	, C36->C36_CODIF; 	                                     	//[3]Código de autorização / registro do CODIF
						  	, C36->C36_QTAMB;    											//[4]Quantidade de combustível
							, C36->C36_UFCONS;   											//[5]Sigla da UF de consumo
							, C36->C36_BCCIDE;   											//[6]BC da CIDE
							, C36->C36_VALIQ;    											//[7]Valor da alíquota da CIDE
							, C36->C36_VCIDE})   											//[8]Valor da CIDE
				C36->(DbSkip())  
			EndDo
			
		  	/*+-------------------------------------------------------------------+
			  |Leio tabela C3S e guardo o código e o ID de cada imposto	   		   	| 
			  |na Posição [1] em um Array Multidimensional para organização dos 	|
			  |impostos e itens.                                                 	|
			  +-------------------------------------------------------------------+*/    
			dbSelectArea('C3S')
			dbSetOrder(1)  
			C3S->(DbGoTop())
			While C3S->(!Eof())
			    aAdd(aImp,{{C30->C30_NUMITE;     	//[1]Numero do Item
			    		 	 ,  C3S->C3S_CODIGO;    	//[2]Codigo do Tributo
			    		 	 ,  C3S->C3S_ID;        	//[3]ID do Tributo
			    		 	 ,  .F.}}) 				//[4]Flag para otimizar a busca no Array
				C3S->(DbSkip())
			EndDo 
			
			dbSelectArea('C35')
			dbSetOrder(1)    
			C35->(MsSeek(xFilial("C35")+C30->(C30_CHVNF+C30_NUMITE))) 
			While C35->(!Eof()) .And. C30->(C30_CHVNF+C30_NUMITE) == C35->(C35_CHVNF+C35_NUMITE) 
				aAdd(aItImp,"")       																	//[01]Codigo do Tributo	  
				aAdd(aItImp,C35->C35_CST)    															//[02]Codigo de Situacao Tributaria (CST)
				aAdd(aItImp,Posicione("C04",3,xFilial("C04")+C35->C35_MODBC,"C04_CODIGO"))      	//[03]Modalidade da Base de Calculo
				aAdd(aItImp,C35->C35_BASE)          													//[04]Base de Calculo 
				aAdd(aItImp,C35->C35_REDBC)																//[05]Reducao da Base de Calculo
				aAdd(aItImp,C35->C35_MVA)                                                       	//[06]Margem Valor Agregado / % da margem de valor Adicionado do ICMS ST
				aAdd(aItImp,C35->C35_ALIQ)                                                      	//[07]Aliquota
				aAdd(aItImp,C35->C35_VALOR)                                                     	//[08]Valor do Tributo
				aAdd(aItImp,C35->C35_BASEQT)        													//[09]Quantidade Tributada (BC)
				aAdd(aItImp,C35->C35_ALIQQT)                                                    	//[10]Aliquota Quantidade
				aAdd(aItImp,C35->C35_ALIQRE)                                                    	//[11]Aliquota em Reais
				aAdd(aItImp,C35->C35_VLRPAU)                                                    	//[12]Valor Pauta (Quantidade Tributada (BC)*Aliquota Quantidade)
				aAdd(aItImp,C35->C35_BASENT)
				aAdd(aItImp,C35->C35_VLNT)
				aAdd(aItImp,C35->C35_VLISEN)
				aAdd(aItImp,C35->C35_VLOUTR)
				aAdd(aItImp,C35->C35_VLBCUF)
				aAdd(aItImp,C35->C35_VLUF)
				aAdd(aItImp,C35->C35_CODENQ)
				aAdd(aItImp,C35->C35_CODANT)
				aAdd(aItImp,C35->C35_MTICMS)        													//[21]Motivo da Desoneração do ICMS
	   
		 		If (nPos := aScan(aImp,{|x|x[1][3] == C35->C35_CODTRI})) > 0 
		 			aImp[nPos][1][4] := .T. 
		   	   		aAdd(aImp[nPos],aItImp)
	   			EndIf
		 		aItImp := {}   
		 		
				C35->(dbSkip())
			EndDo
			aAdd(aImposto,aImp)	
			aImp := {}		
			C30->(dbSkip())  	
		EndDo 
		
		/*+--------------------------------------------------------------------------+
		  |Os dados de importação estão divididos em 2 níveis:	   			     	 	| 
		  |1 - Item (produto)/Documento de Importação                                |
		  |2 - Adicões                                                               |
		  |*O Item do pedido deve ser igual ao item do produto para que o sistema    |  
		  | consiga fazer a amarração. 												 		|
		  +--------------------------------------------------------------------------+*/            
	 	dbSelectArea("C23")
		dbSelectArea(1)
		C23->(MsSeek(xFilial("C23")+C20->C20_CHVNF))     
		While C23->(!Eof()) .And. C20->C20_CHVNF == C23->C23_CHVNF 
			If cAuxDI <> (C23->C23_ITPED+C23->C23_NUMDOC)
				aAdd(aDI,{C23->C23_ITPED;       												//[1]Item do Pedido de Compra/Item Produto 
						, C23->C23_NUMDOC;    													//[2]Número do Documento de Importação DI/DSI/DA
						, C23->C23_DTREG;															//[3]Data de Registro da DI/DSI/DA
						, C23->C23_LOCDS;	   														//[4]Local de desembaraço
						, Posicione("C09",3,xFilial("C09")+C23->C23_UFDES,"C09_UF");		//[5]Sigla da UF onde ocorreu o Desembaraço Aduaneiro
						, C23->C23_DTDESB;														//[6]Data do Desembaraço Aduaneiro
						, C23->C23_CODEXP; 														//[7]Código do exportador  
						,{{C23->C23_ADICAO;														//[8][1]Numero da adição
						, C23->C23_SEQADI;														//[8][2]Numero seqüencial do item dentro da adição
						, Posicione("C1H",5,xFilial("C1H")+C23->C23_FABRIC,"C1H_CODPAR");	//[8][3]Código do fabricante estrangeiro
						, C23->C23_VLDESC;														//[8][4]Valor do desconto do item da  DI – adição
						, C23->C23_NUMPED;														//[8][5]Número do Pedido de Compra
						, C23->C23_BASEII;  														//[8][6]Base Imposto de Importação
						, C23->C23_VLRADU;  														//[8][7]Despesas Aduaneiras
						, C23->C23_II;      														//[8][8]Valor do Imposto de Importação
						, C23->C23_VLRIOF}}}) 													//[8][9]Valor do IOF																	  
				cAuxDI := (C23->C23_ITPED+C23->C23_NUMDOC)	  
			Else
		   		nPos := aScan(aDI,{|x|x[2] == C23->C23_NUMDOC})    
		   		If nPos > 0
					aAdd(aDI[nPos][8]   ,{C23->C23_ADICAO;  	//[8][1]Numero da adição
										, C23->C23_SEQADI;  		//[8][2]Numero seqüencial do item dentro da adição
										, C23->C23_FABRIC;  		//[8][3]Código do fabricante estrangeiro
										, C23->C23_VLDESC;  		//[8][4]Valor do desconto do item da  DI – adição
										, C23->C23_NUMPED;  		//[8][5]Número do Pedido de Compra 
										, C23->C23_BASEII;  		//[8][6]Base Imposto de Importação
										, C23->C23_VLRADU;  		//[8][7]Despesas Aduaneiras
										, C23->C23_II;      		//[8][8]Valor do Imposto de Importação
										, C23->C23_VLRIOF}) 		//[8][9]Valor do IOF
				EndIf
			EndIf 
			C23->(dbSkip())
		EndDo  
		
		C1H->(dbSetOrder(nOrdC1H))
		C1H->(dbGoTo(nRecC1H))  
		
		aAdd(aTotalNF,C20->C20_VLMERC)			//[1]Valor do Total Produtos e Servicos
		aAdd(aTotalNF,C20->C20_VLRFRT)			//[2]Valor do Total do Frete
		aAdd(aTotalNF,C20->C20_VLRSEG)			//[3]Valor do Seguro
		aAdd(aTotalNF,C20->C20_VLDESC)			//[4]Valor Total de Desconto
		aAdd(aTotalNF,C20->C20_II)				//[5]Valor Total II   
		aAdd(aTotalNF,C20->C20_VLRDA)         	//[6]Valor do Desconto
		aAdd(aTotalNF,C20->C20_VLOUDE)        	//[7]Outras Despesas acessórias
		aAdd(aTotalNF,C20->C20_VLDOC)			//[8]Valor Total do Documento
		    
	  	/*+-----------------------------------------------------------------+
		  | Reaproveito o aImp só que dessa vez não passo a posição do Item | 
		  +-----------------------------------------------------------------+*/   
		dbSelectArea('C3S')
		dbSetOrder(1)  
		C3S->(DbGoTop())
		While C3S->(!Eof())
		    aAdd(aImp,{{    "";			
		    		 	 ,  C3S->C3S_CODIGO;  	//[2]Codigo do Tributo
		    		 	 ,  C3S->C3S_ID;			//[3]ID do Tributo
		    		 	 ,  .F.}}) 				//[4]Flag para otimizar a busca no Array
			C3S->(DbSkip())
		EndDo 
		
		dbSelectArea("C2F")
		dbSetOrder(1)
		C2F->(MsSeek(xFilial("C2F")+C20->C20_CHVNF))
		While C2F->(!Eof())
			aAdd(aTotTrib,"")						//[1]Codigo do Tributo
		 	aAdd(aTotTrib,C2F->C2F_CST)     	//[2]Codigo de Situacao Tributaria (CST)
		 	aAdd(aTotTrib,C2F->C2F_BASE)       //[3]Base de Calculo
		 	aAdd(aTotTrib,C2F->C2F_ALIQ)       //[4]Aliquota
		 	aAdd(aTotTrib,C2F->C2F_VALOR)      //[5]Valor do Tributo
		 	
	 		If (nPos := aScan(aImp,{|x|x[1][3] == C2F->C2F_CODTRI})) > 0 
	 			aImp[nPos][1][4] := .T. 
	   	   		aAdd(aImp[nPos],aTotTrib)
	   		EndIf
		 	aTotTrib := {}
		 	C2F->(dbSkip())  
		EndDo 
		aTotTrib := aClone(aImp)   
		
		aAdd(aVol,C20->C20_QTDVOL)	   	//[1]Quantidade de volumes transportados
		aAdd(aVol,C20->C20_ESPVOL)		//[2]Espécie dos volumes transportados
		aAdd(aVol,C20->C20_MARCA)    	//[3]Marca dos volumes transportados	
		aAdd(aVol,C20->C20_NUMVOL)		//[4]Numeração dos volumes transportados
		aAdd(aVol,C20->C20_PESLIQ)		//[5]Peso Liquido (em kg)
		aAdd(aVol,C20->C20_PESBRT)	   	//[6]Peso Bruto (em kg)
		
		aEval(aVol,{|x|IIf(!Empty(AllTrim(x)),lVazio := .F.,.F.)})
	
		/*+--------------------------------------------------------------+
		  | Se aVol estiver Vazio zero o Array para nao criar a Tag.	  | 
		  | caso contrario restauro a variavel lVazio para uso posterior |
		  +--------------------------------------------------------------+*/   
		IIf(lVazio,aVol :={},lVazio := .T.)
		
		aAdd(aLacres,C20->C20_LACRES)		//[1]Numero dos Lacres 
		aAdd(aCompra,C20->C20_NOTEMP)		//[1]Nota de Empenho
		aAdd(aCompra,C20->C20_PEDIDO)   	//[2]Pedido
		aAdd(aCompra,C20->C20_CONTRA)   	//[3]Contrato  
		
		aEval(aCompra,{|x|IIf(!Empty(AllTrim(x)),lVazio := .F.,.F.)})
		IIf(lVazio,aCompra :={},lVazio := .T.)
		               
		dbSelectArea("C2A")
		dbSetOrder(1)
		If MSSeek(xFilial("C2A")+C20->C20_CHVNF)       
			While C2A->(!Eof()) .And. C2A->C2A_CHVNF == C20->C20_CHVNF
				If C2A->C2A_INDTIT == "00"
			  		aAdd(aDupFat	, {C2A->C2A_NUMTIT;	 	//[01]Numero da Duplicata
			  					  	,  C2A->C2A_VECTO;   	//[02]Vencimento
			  						,  C2A->C2A_VLRPAR}) 	//]03]Valor   
			 	EndIf
		  		C2A->(dbSkip())
			EndDo
		EndIf            
		
		dbSelectArea("CAI")
		dbSetOrder(1) 
		If MSSeek(xFilial("CAI")+C20->C20_CHVNF)
			While CAI->(!Eof()) .And. CAI->CAI_CHVNF == C20->C20_CHVNF 
				aAdd(aCana,CAI->CAI_SAFRA)   	//[1]Safra
				aAdd(aCana,CAI->CAI_REFER)		//[2]Referência
				aAdd(aCana,CAI->CAI_TOTMES)		//[3]Quantidade Total Mês
				aAdd(aCana,CAI->CAI_TOTANT)		//[4]Quantidade Total Anterior
				aAdd(aCana,CAI->CAI_TOTGER)		//[5]Quantidade Total Geral
				aAdd(aCana,CAI->CAI_VLFORN) 	//[6]Valor dos Fornecimentos
				aAdd(aCana,CAI->CAI_TOTDED) 	//[7]Valor Total da Dedução
				aAdd(aCana,CAI->CAI_VLLFOR)  	//[8]Valor Líquido dos Fornecimentos
				
				aAdd(aCana,{})  
				dbSelectArea("CH1")
				dbSetOrder(1)      
				MSSeek(xFilial("CH1")+C20->C20_CHVNF)
				While CH1->(!Eof()) .And. CH1->CH1_CHVNF == C20->C20_CHVNF .And. CAI->CAI_SAFRA == CH1->CH1_SAFRA .And. CAI->CAI_REFER == CH1->CH1_REFER
					aAdd(aCana[9],{CH1_DIA;		//[9][1]Dia
								 , CH1_QUANT})	//[9][2]Quantidade
				    CH1->(dbSkip())	     
				EndDo 
				
				aAdd(aCana,{}) 
				dbSelectArea("CH2")
	   			dbSetOrder(1)  
	   			If MSSeek(xFilial("CH1")+C20->C20_CHVNF)
					While CH2->(!Eof()) .And. CH2->CH2_CHVNF == C20->C20_CHVNF .And. CAI->CAI_SAFRA == CH2->CH2_SAFRA .And. CAI->CAI_REFER == CH2->CH2_REFER
						aAdd(aCana[10],{CH2_DESDED;		//[10][1]Descrição da Dedução
									  , CH2_VLDEDU})		//[11][1]Valor da Dedução
					    CH2->(dbSkip())	     
					EndDo
				EndIf
				
				CAI->(dbSkip())	
			EndDo
		EndIf
		
		aAdd(aInfoAdi,C20->C20_INFCLI) //[1]Informações complementares de interesse do cliente
		aAdd(aInfoAdi,C20->C20_INFFIS) //[2]Informações complementares de interesse do fisco
		
		dbSelectArea("C21")
		dbSetOrder(1)
		MsSeek(xFilial("C21")+C20->C20_CHVNF) 
		aAdd(aInfoAdi,Posicione("C3Q",1,xFilial("C3Q")+C21->C21_CODINF,"C3Q_CODINF"))	//[3]Grupo uso livre contribuinte - identificaçao do campo
		aAdd(aInfoAdi,C3Q->C3Q_TXTCOM)                                                 	//[4]Grupo uso livre contribuinte - conteudo
		
		dbSelectArea("C22")
		dbSetOrder(1)
		MsSeek(xFilial("C22")+C20->C20_CHVNF)
		aAdd(aInfoAdi,Posicione("C1G",1,xFilial("C1G")+C22->C22_NUMERO,"C1G_NUMPRO")) 	//[5]Numero processo referenciado
		aAdd(aInfoAdi,C1G->C1G_INDPRO)                                         		 	//[6]Indice do processo referenciado
		                                              		
		cString := '<infNFe versao="T01.00">'	                                 
		cString += NfeIde(aNota,cNatOper,cTpOper,aNfVinc,aNfVincP,cTpDoc,@cNfe,aDupfat,cIndPag)
		cString += NfeEmit(cCodReg)  
		cString += NfeDest(aDest,lBrinde) 
		cString += NfeLCRetda(aRetirad)
		cString += NfeLCEntga(aEntrega)  
		cString += NfeItem(aProd,aDI,aVeiNv,aMedic,aArma,aComb,aImposto,cCodReg,aTotalNF) 
		cString += NfeTotal(aTotalNF,aTotTrib)   
		cString += NfeTransp(aTransp,/*aImp*/,/*aVeicTsp*/,/*aReboq*/,aVol,aLacres)
	  	cString += NfeCob(aDupFat)   
		cString += NfeInfAd(aInfoAdi)
	 	cString += NfeCexComp(aCompra,aExport) 
	 	cString += NfeCana(aCana)
		cString += "</infNFe>"  
		
	EndIf
		
Return ({cNfe,EncodeUTF8(cString)})     

//-------------------------------------------------------------------
/*/{Protheus.doc} NfeIde       
Construção do XML dos Grupos:
Grupo B - Identificação da Nota Fiscal eletrônica

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aNota     	- Dados da chave da Nfe
@param cNatOper  	- Natureza da Operação
@param cTpOper 	- Tipo de Operação
@param aNfVinc   	- Notas Vinculadas
@param aNfVincP  	- Notas Vinculadas Produtor Rural
@param cTpDoc	 	- Tipo de documento
@param cChave    	- Chave do XML 
@param aDupFat   	- Array com Duplicatas
@param cIndPag	 	- Tipo de Pagamento

@return cStrIde  	- Xml do grupo  
/*/
//-------------------------------------------------------------------    	
Static Function NfeIde(aNota,cNatOper,cTpOper,aNfVinc,aNfVincP,cTpDoc,cChave,aDupFat,cIndPag) 

	Local cStrIde := ""   
	Local nX	  := 0
	Local cUFCob  := "" 
	
	cUFCob := Posicione("C09",1,xFilial("C09")+SM0->M0_ESTCOB,"C09_CODIGO")		
	cChave := cUFCob+TAFCDate(aNota[03],"YYMM")+SM0->M0_CGC+"55"+Substr(AllTrim(aNota[01]),1,3)+StrZero(Val(aNota[02]),9) 
	cChave+=TAFInverte(StrZero(Val(aNota[02]),8))
	
 	cStrIde += '<ide>'
 	cStrIde += xTafTag('cUF'		,cUFCob)
   	cStrIde += xTafTag('cNF'		,ConvType(TAFInverte(StrZero(Val(aNota[02]),Len(aNota[02]))),08)) 
   	cStrIde += xTafTag('natOp'	,cNatOper)
   	cStrIde += xTafTag('indPag'	,IIf(cIndPag == "9","2",cIndPag))  
    cStrIde += xTafTag('mod'	,"55")
  	cStrIde += xTafTag('serie'	,IIf(Empty(AllTrim(aNota[01])),"000",ConvType(Val(aNota[01]),3)))
   	cStrIde += xTafTag('nNF'		,ConvType(Val(aNota[02]),9))   
   	cStrIde += xTafTag('dEmi'	,ConvType(aNota[3])) 
   	cStrIde += xTafTag('dSaiEnt',ConvType(aNota[4])) 
   	cStrIde += xTafTag('hSaiEnt',aNota[5])	
   	cStrIde += xTafTag('tpNF'	,cTpOper)   
   	cStrIde += xTafTag('cMunFG'	,SM0->M0_CODMUN)   
   	  		 	  		
	If Len(aNfVinc) > 0 .Or. Len(aNfVincP) > 0
		cStrIde += '<NFref>'
		For nX := 1 To Len(aNfVinc) 		 
			If aNfVinc[nX][4] == "57"
	   	  		cStrIde += xTafTag('refCTe'	,aNfVinc[nX][7]) 
	   	  	ElseIf aNfVinc[nX][4] == "55"  
	   	  		cStrIde += xTafTag('refNFe'	,aNfVinc[nX][7])
	   	  	ElseIf aNfVinc[nX][4] == "01"     
		   	  	cStrIde +='<refNF>'
		   	  	cStrIde += xTafTag('cUF'		,aNfVinc[nX][1])
				cStrIde += xTafTag('AAMM'	,aNfVinc[nX][2]) 
				cStrIde += xTafTag('CNPJ'	,aNfVinc[nX][3])
				cStrIde += xTafTag('mod'		,aNfVinc[nX][4]) 
				cStrIde += xTafTag('serie'	,aNfVinc[nX][5]) 
				cStrIde += xTafTag('nNF'		,aNfVinc[nX][6]) 
		  		cStrIde +='</refNF>' 
		  	EndIf
  		Next nX	
  		
		For nX := 1 To Len(aNfVincP) 
  			cStrIde +='<refNFP>'
	   	  	cStrIde += xTafTag('cUF'		,aNfVincP[nX][1])
			cStrIde += xTafTag('AAMM'	,aNfVincP[nX][2]) 
			cStrIde += xTafTag('CNPJ'	,aNfVincP[nX][3])
			cStrIde += xTafTag('IE'		,aNfVincP[nX][4])
			cStrIde += xTafTag('mod'		,aNfVincP[nX][5]) 
			cStrIde += xTafTag('serie'	,aNfVincP[nX][6]) 
			cStrIde += xTafTag('nNF'		,aNfVincP[nX][7]) 
  		   	cStrIde +='</refNFP>'  
  		Next nX	
  		//++refECF - Criar chave para notas referenciadas Cupom Fiscal..
  		cStrIde += '</NFref>' 	
 	EndIf  
 	
 	Do Case
 		Case cTpDoc $ "00,01,05,06"
 			cTpDoc = "1"  //Normal
 		Case cTpDoc $ "02,03,04"
 	   		cTpDoc = "2"  //Complementar
 		OtherWise 
 			cTpDoc = ""   //Ajuste
 	EndCase 
 	
 	cStrIde += xTafTag('tpNFe',cTpDoc)
  	cStrIde += '</ide>' 
		  
Return (cStrIde)   
                       
//-------------------------------------------------------------------
/*/{Protheus.doc} NfeIde 
Construção do XML dos Grupos:
C - Identificação do Emitente da Nota Fiscal eletrônica 

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cCodReg    - Codigo do Regime

@return cStrEmit  - Xml do grupo  
/*/
//-------------------------------------------------------------------    	
Static Function NfeEmit(cCodReg)

	Local cStrEmit 	:= "" 
	Local cEndEmit	:= ""  
	Local cTelEmit  := "" 
	Local lGesEmp 	:= IIf(FindFunction("FWFilialName") .And. FindFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)
	Local lEndFis 	:= GetNewPar("MV_TAFEND",.F.) //MV_SPEDEND
	Local aTelEmit  := {} 
	
	cStrEmit += '<emit>'
	cStrEmit += xTafTag('CNPJ',SM0->M0_CGC) 
	cStrEmit += xTafTag('Nome',SM0->M0_NOMECOM) 
	cStrEmit += IIf(lGesEmp,xTafTag('Fant',FWFilialName()),xTafTag('Fant',SM0->M0_NOME))	
	cStrEmit += '<enderEmit>' 
	cStrEmit += xTafTag('Lgr'	,IIf(!lEndFis,TafGetEnd(SM0->M0_ENDCOB,SM0->M0_ESTCOB)[1],TafGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[1])) 
 	
	If !lEndFis
		If TafGetEnd(SM0->M0_ENDCOB,SM0->M0_ESTCOB)[2] <> 0
			cStrEmit += xTafTag('nro',TafGetEnd(SM0->M0_ENDCOB,SM0->M0_ESTCOB)[3]) 
		Else
			cStrEmit += xTafTag('nro',"SN")
	 	EndIf
	Else 
		If TafGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[2]<>0 
			cStrEmit += xTafTag('nro', TafGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[3])
		Else
			cStrEmit += xTafTag('nro',"SN")
		EndIf
	EndIf 
	
	cEndEmit :=  IIf(!lEndFis,Iif(!Empty(SM0->M0_COMPCOB),SM0->M0_COMPCOB,ConvType(TAFGetEnd(SM0->M0_ENDCOB,SM0->M0_ESTCOB)[4])),;
				 IIf(!Empty(SM0->M0_COMPENT),SM0->M0_COMPENT,ConvType(TAFGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[4])))
	
	cStrEmit += xTafTag('Cpl'  		,cEndEmit)		
	cStrEmit += xTafTag('Bairro' 	,IIf(!lEndFis,SM0->M0_BAIRCOB,SM0->M0_BAIRENT))		
	cStrEmit += xTafTag('cMun'    	,SM0->M0_CODMUN)
	cStrEmit += xTafTag('Mun' 		,IIf(!lEndFis,SM0->M0_CIDCOB,SM0->M0_CIDENT))		
	cStrEmit += xTafTag('UF' 		,IIf(!lEndFis,SM0->M0_ESTCOB,SM0->M0_ESTENT))		
	cStrEmit += xTafTag('CEP' 		,IIf(!lEndFis,SM0->M0_CEPCOB,SM0->M0_CEPENT))		
	cStrEmit += xTafTag('cPais' 	,"1058")			
	cStrEmit += xTafTag('Pais' 		,"BRASIL") 	
	
	aTelEmit := TafGetTel(SM0->M0_TEL)
    cTelEmit := IIF(aTelEmit[1] > 0,ConvType(aTelEmit[1],3),"") // Código do Pais
    cTelEmit += IIF(aTelEmit[2] > 0,ConvType(aTelEmit[2],3),"") // Código da Área
    cTelEmit += IIF(aTelEmit[3] > 0,ConvType(aTelEmit[3],9),"") // Código do Telefone
	cStrEmit += xTafTag('fone' 		,cTelEmit)   		
	cStrEmit += '</enderEmit>' 
			  
	cStrEmit += xTafTag('IE'			,VldIE(SM0->M0_INSC))	
	cStrEmit += xTafTag('IEST' 		,"") //++	
	cStrEmit += xTafTag('IM' 		,SM0->M0_INSCM) 	
	cStrEmit += xTafTag('CNAE' 		,SM0->M0_CNAE) 	
	cStrEmit += xTafTag('CRT' 		,cCodReg)		
	cStrEmit += '</emit>' 
	
Return (cStrEmit) 

//-------------------------------------------------------------------
/*/{Protheus.doc} NfeIde         
Construção do XML dos Grupos:
E - Identificação do Destinatário da Nota Fiscal eletrônica

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aDest     - Informações do Destinatário
@param lDev		 - Indica se é Devolução 

@return cStrDest - Xml do grupo  
/*/
//-------------------------------------------------------------------  
Static Function NfeDest(aDest,lDev)
    
  	Local cStrDest := "" 
  	Local cTelDest := ""
  	Local aTelDest := {} 
  	
	Default lDev := .F.   //Quando for nota de devolução o destinatário deve ser a Empresa
	
	cStrDest := '<dest>' 
	If !Empty(AllTrim(aDest[1]))
   		cStrDest += xTafTag('CNPJ'	,IIf(!lDev,aDest[01],SM0->M0_CGC))   
 	Else
		cStrDest += xTafTag('CPF'	,IIf(!lDev,aDest[02],SM0->M0_CGC))
	EndIf 
	cStrDest += xTafTag('Nome'		,IIf(!lDev,AllTrim(aDest[03]),SM0->M0_NOMECOM))    
	cStrDest += '<enderDest>'           
	cStrDest += xTafTag('Lgr'		,IIf(!lDev,AllTrim(aDest[04]),SM0->M0_ENDENT))
	
	If lDev 
		If TafGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[2] <> 0
	 		cStrDest += xTafTag('nro'	,TAFGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[3])	 
	 	Else
	 		cStrDest += xTafTag('nro'	,"SN")
	 	EndIf
	Else
		cStrDest += xTafTag('nro'		,AllTrim(aDest[05])) 
	EndIf
	
	cStrDest += xTafTag('Cpl'		,IIf(!lDev,AllTrim(aDest[06]),SM0->M0_COMPENT)) 
	cStrDest += xTafTag('Bairro'	,IIf(!lDev,AllTrim(aDest[07]),SM0->M0_BAIRENT)) 
	cStrDest += xTafTag('cMun'		,IIf(!lDev,Posicione("C09",1,xFilial("C09")+aDest[10],"C09_CODIGO")+aDest[08],SM0->M0_CODMUN))
	cStrDest += xTafTag('Mun'		,IIf(!lDev,AllTrim(aDest[09]),SM0->M0_CIDENT)) 
	cStrDest += xTafTag('UF'			,IIf(!lDev,AllTrim(aDest[10]),SM0->M0_ESTENT)) 
	cStrDest += xTafTag('CEP'		,IIf(!lDev,AllTrim(aDest[11]),SM0->M0_CEPENT)) 
	cStrDest += xTafTag('cPais'		,aDest[12]) 
	cStrDest += xTafTag('Pais'		,aDest[13])
	If lDev 
		aTelDest	:= TafGetTel(SM0->M0_TEL)
		cTelDest	:= IIf(aTelDest[1] > 0,ConvType(aTelDest[1],3),"") // Código do Pais
		cTelDest	+= IIf(aTelDest[2] > 0,ConvType(aTelDest[2],3),"") // Código da Área
		cTelDest	+= IIf(aTelDest[3] > 0,ConvType(aTelDest[3],9),"") // Código do Telefone
		xTafTag('fone',cTelDest)
	Else
		cStrDest += xTafTag('fone',AllTrim(aDest[14]))
	EndIf
 	cStrDest += '</enderDest>' 
 	cStrDest += xTafTag('IE'	  		,IIf(!lDev,AllTrim(aDest[15]),SM0->M0_INSC)) //++tratar
	cStrDest += xTafTag('ISUF'	  	,AllTrim(aDest[16])) 
	cStrDest += xTafTag('email'	  	,AllTrim(aDest[17])) 
	cStrDest += '</dest>'       
	
Return (cStrDest)     

//-------------------------------------------------------------------
/*/{Protheus.doc} NfeLCRetda
Construção do XML dos Grupos:
F - Identificação do Local de Retirada

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aRetirad    - Endereço de Retirada

@return cStrRet    - Xml do grupo  
/*/
//-------------------------------------------------------------------  
Static Function NfeLCRetda(aRetirad)

	Local cStrRet := ""   
	
	If Len(aRetirad) > 0
		cStrRet += '<retirada>' 
		If !Empty(AllTrim(aRetirad[1])) 
	  		cStrRet += xTafTag('CNPJ'	,aRetirad[1])
	  	ElseIf !Empty(AllTrim(aRetirad[2]))   
			cStrRet += xTafTag('CPF'		,aRetirad[2])  
		EndIf
		cStrRet += xTafTag('Lgr'			,aRetirad[3]) 
		cStrRet += xTafTag('nro'			,aRetirad[4]) 
		cStrRet += xTafTag('Cpl'			,aRetirad[5]) 
		cStrRet += xTafTag('Bairro'		,aRetirad[6]) 
		cStrRet += xTafTag('cMun'		,aRetirad[7]) 
		cStrRet += xTafTag('Mun'			,aRetirad[8]) 
		cStrRet += xTafTag('UF'			,aRetirad[9]) 
		cStrRet += '</retirada>'    
	EndIf

Return (cStrRet) 

//-------------------------------------------------------------------
/*/{Protheus.doc} NfeLCRetda 
Construção do XML dos Grupos:
G - Identificação do Local de Entrega

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aEntrega   - Endereço de Entrega

@return cStrEnt   - Xml do grupo  
/*/
//-------------------------------------------------------------------  
Static Function NfeLCEntga(aEntrega)

	Local   cStrEnt := ""  
	
	If Len(aEntrega) > 0
		cStrEnt += '<entrega>' 
		If !Empty(AllTrim(aEntrega[1])) 
	  		cStrEnt += xTafTag('CNPJ'	,aEntrega[1])
	  	ElseIf !Empty(AllTrim(aEntrega[2]))   
			cStrEnt += xTafTag('CPF'		,aEntrega[2])  
		EndIf
		cStrEnt += xTafTag('Lgr'			,aEntrega[3]) 
		cStrEnt += xTafTag('nro'			,aEntrega[4]) 
		cStrEnt += xTafTag('Cpl'			,aEntrega[5]) 
		cStrEnt += xTafTag('Bairro'		,aEntrega[6]) 
		cStrEnt += xTafTag('cMun'		,aEntrega[7]) 
		cStrEnt += xTafTag('Mun'			,aEntrega[8]) 
		cStrEnt += xTafTag('UF'			,aEntrega[9]) 
		cStrEnt += '</entrega>'    
	EndIf 

Return (cStrEnt)  

//-------------------------------------------------------------------
/*/{Protheus.doc} NfeItem   
Construção do XML dos Grupos:
I  - Produtos e Serviços da NF-e  
J  - Detalhamento Específico de Veículos novos
K  - Detalhamento Específico de Medicamento e de matérias-primas farmacêuticas 
L  - Detalhamento Específico de Armamentos    
L1 - Detalhamento Específico de Combustíveis
M  - Tributos incidentes no Produto ou Serviço 
N  - ICMS Normal e ST # ID Campo 
O  - Imposto sobre Produtos Industrializados  
P  - Imposto de Importação 
S  – COFINS  
T  - COFINS ST 
U  - ISSQN 
V  - Informações adicionais

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aProd     		- Dados do Produto
@param aDI        		- Informações de Importação
@param aVeiNv     		-	Informações de Veiculos Novos
@param aMedic     		- Informações de Medicamentos
@param aArma      		- Informações de Arma de fogo
@param aComb      		- Informações de Combustiveis
@param aImposto  		- Impostos
@param cCodReg    		- CST 
@param aTotalNF   	- Totais da Nfe

@return cStrItem  	- Xml do grupo  
/*/
//-------------------------------------------------------------------  
Static Function NfeItem(aProd,aDI,aVeiNv,aMedic,aArma,aComb,aImposto,cCodReg,aTotalNF)    

	Local cStrItem	:= "" 
	Local nX			:= 0   
	Local nY,nY1		:= 0  
	Local nAux			:= 0 
	Local aICMS		:= {}
	Local aICMSST		:= {} 
	Local aIPI			:= {} 
	Local aISSQN		:= {} 
	Local aPIS			:= {}
	Local aPISST		:= {}
	Local aCOFINS		:= {}
	Local aCOFINST  	:= {}  
	Local aII			:= {}  
	Local lII			:= .F.
	Local nMargem   	:= 0
	
	For nX := 1 To Len(aProd)
		cStrItem += '<det nItem="' + ConvType(aProd[nX][01]) + '">' //1-990         
		cStrItem += '<prod>' //1-1
	   	cStrItem += xTafTag('cProd'		, aProd[nX][02])
	   	cStrItem += xTafTag('EAN' 		, aProd[nX][03])
	   	cStrItem += xTafTag('Prod'		, aProd[nX][04])
	   	cStrItem += xTafTag('NCM'  		, aProd[nX][05])
	   	cStrItem += xTafTag('EXTIPI' 	, aProd[nX][06])
	 	cStrItem += xTafTag('CFOP'  	, aProd[nX][07])
		cStrItem += xTafTag('uCom'   	, aProd[nX][08])
		cStrItem += xTafTag('qCom'   	, ConvType(aProd[nX][09],12,4))
		cStrItem += xTafTag('vUnCom' 	, ConvType(aProd[nX][10],16,4))
		cStrItem += xTafTag('vProd' 	, ConvType(aProd[nX][11],15,2))
		cStrItem += xTafTag('cEANTrib'	, aProd[nX][03])
		cStrItem += xTafTag('uTrib' 	, aProd[nX][08])
		cStrItem += xTafTag('qTrib' 	, ConvType(aProd[nX][12],12,4)) 
		cStrItem += xTafTag('vUnTrib' 	, ConvType(aProd[nX][13],16,4))
		cStrItem += xTafTag('vFrete' 	, ConvType(aTotalNF[2]/Len(aProd),15,2)) //++ratear itens
		cStrItem += xTafTag('vSeg' 		, ConvType(aTotalNF[3]/Len(aProd),15,2)) //++ratear itens
		cStrItem += xTafTag('vDesc' 	, ConvType(aProd[nX][16],15,2))
		cStrItem += xTafTag('vOutro' 	, ConvType(aProd[nX][17],15,2))
		cStrItem += xTafTag('indTot' 	, aProd[nX][18]) 
		
		aII := {0,0,0,0}
 		For nY := 1 To Len(aDI) 
 			If AllTrim(aDI[nY][1]) == AllTrim(aProd[nX][32])
			    cStrItem += '<DI>' //0-100
		   		cStrItem += xTafTag('nDI'			,ConvType(aDI[nY][2]))
				cStrItem += xTafTag('dtDI'			,ConvType(aDI[nY][3])) 
				cStrItem += xTafTag('LocDesemb'		,ConvType(aDI[nY][4]))
				cStrItem += xTafTag('UFDesemb'		,ConvType(aDI[nY][5]))
				cStrItem += xTafTag('dtDesemb'		,ConvType(aDI[nY][6]))
				cStrItem += xTafTag('Exportador'	,ConvType(aDI[nY][7]))   			  
				For nY1 := 1 To Len(aDI[nY][8])   
			   		cStrItem += '<adicao>' //1-100
					cStrItem += xTafTag('Adicao'		,ConvType(aDI[nY][8][nY1][1]))
					cStrItem += xTafTag('SeqAdic'		,ConvType(aDI[nY][8][nY1][2]))
					cStrItem += xTafTag('Fabricante'	,ConvType(aDI[nY][8][nY1][3]))
					cStrItem += xTafTag('vDescDI'		,ConvType(aDI[nY][8][nY1][4],15,2))
					cStrItem += xTafTag('Ped'			,ConvType(aDI[nY][8][nY1][5]))
					cStrItem += xTafTag('nItemPed'		,ConvType(aDI[nY][1]))    
					cStrItem += '</adicao>' 
					
					/*+------------------------------------------------+
					  |Somo os valores de importação POR ITEM por que  |
					  |no Layout Totvs o Imposto de Importação é 1-1   | 
					  +------------------------------------------------+*/               
					aII[1] += aDI[nY][8][nY1][6]
					aII[2] += aDI[nY][8][nY1][7]
					aII[3] += aDI[nY][8][nY1][8]
					aII[4] += aDI[nY][8][nY1][9]
				Next nY1
				cStrItem += '</DI>
			EndIf
		Next nY
 
		If (nPos := aScan(aVeiNv,{|x|x[1] == aProd[nX][32]})) > 0 
			cStrItem += '<veicProd>'  
			cStrItem += xTafTag('tpOp'        ,aVeiNv[nPos][02])
			cStrItem += xTafTag('chassi'      ,aVeiNv[nPos][03])
			cStrItem += xTafTag('cCor'        ,aVeiNv[nPos][04])
			cStrItem += xTafTag('Cor'         ,aVeiNv[nPos][05])
			cStrItem += xTafTag('pot'         ,aVeiNv[nPos][06])
			cStrItem += xTafTag('cilin'       ,aVeiNv[nPos][07])
			cStrItem += xTafTag('pesoL'       ,aVeiNv[nPos][08])
			cStrItem += xTafTag('pesoB'       ,aVeiNv[nPos][09])
			cStrItem += xTafTag('nSerie'      ,aVeiNv[nPos][10])
			cStrItem += xTafTag('tpComb'      ,aVeiNv[nPos][11])
			cStrItem += xTafTag('nMotor'      ,aVeiNv[nPos][12])
			cStrItem += xTafTag('CMT'         ,aVeiNv[nPos][13])
			cStrItem += xTafTag('dist'        ,aVeiNv[nPos][14])
			cStrItem += xTafTag('anoMod'      ,aVeiNv[nPos][15])
			cStrItem += xTafTag('anoFab'      ,aVeiNv[nPos][16])
			cStrItem += xTafTag('tpPint'      ,aVeiNv[nPos][17])
			cStrItem += xTafTag('tpVeic'      ,aVeiNv[nPos][18])
			cStrItem += xTafTag('espVeic'     ,aVeiNv[nPos][19])
			cStrItem += xTafTag('VIN'         ,aVeiNv[nPos][20])
			cStrItem += xTafTag('condVeic'    ,aVeiNv[nPos][21])
			cStrItem += xTafTag('cMod'        ,aVeiNv[nPos][22])
			cStrItem += xTafTag('cCorDENATRAN',aVeiNv[nPos][23]) 
			cStrItem += xTafTag('lota'        ,aVeiNv[nPos][24])
			cStrItem += xTafTag('tpRest'      ,aVeiNv[nPos][25])	
		    cStrItem += '</veicProd>'  
		EndIf 
		
		If (nPos := aScan(aMedic,{|x|x[1] == aProd[nX][32]})) > 0 
			nAux := nPos
			While nAux <= Len(aMedic) .And. aMedic[nAux][1] == aProd[nX][32]    
				cStrItem += '<med>' 
				cStrItem += xTafTag('nLote'			  	,aMedic[nAux][2])
				cStrItem += xTafTag('qLote'           	,ConvType(aMedic[nAux][3],11,2))
				cStrItem += xTafTag('dFab'            	,ConvType(aMedic[nAux][4]))
				cStrItem += xTafTag('dVal'            	,ConvType(aMedic[nAux][5]))
				cStrItem += xTafTag('vPMC'            	,ConvType(aMedic[nAux][6],15,2))
				cStrItem += '</med>'  
				nAux++
			EndDo     
		EndIf  
		
		If (nPos := aScan(aArma,{|x|x[1] == aProd[nX][32]})) > 0 
			nAux := nPos
			While nAux <= Len(aArma) .And. aArma[nAux][1] == aProd[nX][32]    
				cStrItem += '<arma>' 
				cStrItem += xTafTag('tpArma'		   	,aArma[nAux][2])
				cStrItem += xTafTag('nSerie'          	,aArma[nAux][3])
				cStrItem += xTafTag('nCano'           	,aArma[nAux][4])
				cStrItem += xTafTag('descr'           	,NoAcento(aArma[nAux][5]))
				cStrItem += '</arma>'  
				nAux++
			EndDo     
		EndIf
		
  		If (nPos := aScan(aComb,{|x|x[1] == aProd[nX][32]})) > 0   
			nAux := nPos
			While nAux <= Len(aComb) .And. aComb[nAux][1] == aProd[nX][32]    
				cStrItem += '<comb>' 
				cStrItem += xTafTag('cProdANP'		   	 	,aComb[nAux][2])
				cStrItem += xTafTag('CODIF'          	 	,aComb[nAux][3])
				cStrItem += xTafTag('qTemp'             	,ConvType(aComb[nAux][4],16,2))
				cStrItem += xTafTag('UFCons'            	,aComb[nAux][5])
				If !Empty(AllTrim(aComb[nAux][4])) .Or. !Empty(AllTrim(aComb[nAux][5])) .Or. !Empty(AllTrim(aComb[nAux][6]))//0-N		
					cStrItem += '<CIDE>'  
					cStrItem += xTafTag('qBCprod'		 	,ConvType(aComb[nAux][6],16,4))
					cStrItem += xTafTag('vAliqProd'     	,ConvType(aComb[nAux][7],15,4))
					cStrItem += xTafTag('vCIDE'         	,ConvType(aComb[nAux][8],15,4))
					cStrItem += '</CIDE>' 
				EndIf
				cStrItem += '</comb>'  
				nAux++
			EndDo     
		EndIf          
		cStrItem += '</prod>'   
		 	
		aISSQN   := FTribIt(aImposto,aProd[nX][32],"01") 
		If Len(aISSQN) == 0 
		    /*+--------------------------------------------+
			  | ***************** ICMSSN ***************** |
			  +--------------------------------------------+*/ 
			If cCodReg == "1" .And. !Empty(aProd[nX][23])         
				aICMS   := FTribIt(aImposto,aProd[nX][32],"02")   
				aICMSST := FTribIt(aImposto,aProd[nX][32],"04") 
				 
				If Len(aICMS) > 0 .Or. Len(aICMSST) > 0 
					cStrItem += '<imposto>' 			
					cStrItem += xTafTag('codigo','ICMSSN')
				 	cStrItem += '<cpl>'
				   	cStrItem += xTafTag('orig'	,aProd[nX][19])
				   	cStrItem += '</cpl>' 
				   	cStrItem += '<Tributo>'
					cStrItem += xTafTag('CSOSN',aProd[nX][23])   
				EndIf    
				
	  	   		If Len(aICMS) > 0
			    	If  aProd[nX][23] == "900" 	    
						cStrItem += xTafTag('modBC'	, aICMS[3])  
						cStrItem += xTafTag('vBC>'	, ConvType(aICMS[4],15,2))	
						cStrItem += xTafTag('pRedBC', ConvType(aICMS[5],5,2))
						cStrItem += xTafTag('pICMS'	, ConvType(aICMS[7],5,2))
						cStrItem += xTafTag('vICMS'	, ConvType(aICMS[8],15,2)) 	
				    EndIf   
				    
				    If aProd[nX][23] == "500" 
				   		cStrItem += xTafTag('vBCSTRet'		,aProd[nX][24])
				   		cStrItem += xTafTag('vICMSSTRet'    ,aProd[nX][25]) 
				   		cStrItem += '</Tributo>' 
				   		cStrItem += '</imposto>'
			   		Endif     
				EndIf
			
				If  Len(aICMSST) > 0
					If aProd[nX][23] $ "201,202,203,900" 
						cStrItem += xTafTag('modBCST'		, aICMSST[5]) 
						If !Empty(AllTrim(aICMSST[5]))          
							cStrItem += xTafTag('pmvast'	, ConvType(aICMSST[6],5,2))  
						EndIf 
						If !Empty(AllTrim(aICMSST[5]))          
							cStrItem += xTafTag('pRedBCST'	, ConvType(aICMSST[5],5,2))  
						EndIf 
						
						cStrItem += xTafTag('vBCST'			, ConvType(aICMSST[4],15,2))
						cStrItem += xTafTag('pICMSST'		, ConvType(aICMSST[7],5,2))
						cStrItem += xTafTag('vICMSST'		, ConvType(aICMSST[8],15,2)) 
					EndIf
				EndIf   
				
				If Len(aICMSST) == 0 .And. Len(aICMS) > 0 
					If  aProd[nX][23] $ "201,202,203,900" 	    
						cStrItem += xTafTag('modBCST'		,0) 
						cStrItem += xTafTag('vBCST'			, ConvType(0,15,2))
						cStrItem += xTafTag('pICMSST'		, ConvType(0,5,2))
						cStrItem += xTafTag('vICMSST'		, ConvType(0,15,2)) 
					EndIf 
				EndIf
		
				If Len(aICMS) > 0
					If aaProd[nX][23] $ "201,202,203,900"   
						cStrItem += xTafTag('pCredSN'		,aICMSST[7]			, ConvType(0,5,2))
						cStrItem += xTafTag('vCredICMSSN'	,aICMSST[8]			, ConvType(0,15,2))
					EndIf 
					cStrItem += '</Tributo>' 
					cStrItem += '</imposto>'
				EndIf
			ElseIf  cCodReg <> "1"
				/*+--------------------------------------------+
				  | ****************** ICMS ****************** |
				  +--------------------------------------------+*/                         
				aICMS   := FTribIt(aImposto,aProd[nX][32],"02")
				aICMSST := FTribIt(aImposto,aProd[nX][32],"04")
				If Len(aICMS) > 0   
					cStrItem += '<imposto>' 
					cStrItem += xTafTag('codigo','ICMS')  
			 		cStrItem += '<cpl>'  
					cStrItem += xTafTag('orig' ,aProd[nX][19])
					cStrItem += '</cpl>'
					cStrItem += '<Tributo>'  
					cStrItem += xTafTag('CST',aICMS[2])     
					
					If aICMS[2] $ "00,10,20,51,70,90" 
						cStrItem += xTafTag('modBC'			, aICMS[3])	
						If aICMS[2] == "20,51,70,90"
							cStrItem += xTafTag('pRedBC'	, ConvType(aICMS[5],5,2))	
						EndIf
				   		cStrItem += xTafTag('vBC'			, ConvType(aICMS[4],15,2))
						cStrItem += xTafTag('aliquota'		, ConvType(aICMS[7],5,2))   //pICMS		
						cStrItem += xTafTag('valor'			, ConvType(aICMS[8],15,2))  //vICMS
					EndIf  
					
					If aICMS[2] $ "40,41,50" 
						If !Empty(AllTrim(aICMS[21])) 
					   		cStrItem += xTafTag('motDesICMS',aICMS[21])   
					   	EndIf
					   	If aICMS[8] > 0	     					
					   		cStrItem += xTafTag('valor'		, ConvType(aICMS[8],15,2)) //0-1
					   	EndIf
					EndIf
					
				   
					cStrItem += '</Tributo>' 
					cStrItem += '</imposto>'  
			 	EndIf   
			 	
			 	If Len(aICMSST) > 0 //.And. (IIf (Len(aICMS) > 0,!(aICMS[2] $ "10,30,70,90"),.T.))  
	 				cStrItem += '<imposto>' 			
					cStrItem += xTafTag('codigo','ICMSST')
				 	cStrItem += '<cpl>'
				    //	cStrItem += xTafTag('orig'			, aProd[nX][19])
				   	If !Empty(AllTrim(aICMSST[5]))          
						cStrItem += xTafTag('pmvast'	, ConvType(aICMSST[6],5,2))  
					EndIf 
					cStrItem += '</cpl>'
					cStrItem += '<Tributo>'  
					cStrItem += xTafTag('CST'  			, aICMSST[2]) 
			 	  
			 		If  aICMSST[2] $ "60" 	  		
						cStrItem += xTafTag('modBC'		, aICMSST[3])	
			   			cStrItem += xTafTag('pRedBC'	, ConvType(aICMSST[5],5,2))
			   			cStrItem += '</Tributo>' 
						cStrItem += '</imposto>' 
	              ElseIf aICMSST[2] == "41"   		// Tem que ser o CST não Tributado
						cStrItem += xTafTag('modBC'		, aICMSST[3])
						cStrItem += xTafTag('pRedBC'	, ConvType(aICMSST[5],5,2))
						cStrItem += xTafTag('vBC'		, ConvType(aICMSST[4],15,2)) 	
						cStrItem += xTafTag('aliquota'	, ConvType(aICMSST[7],5,2))   //pICMS		
						cStrItem += xTafTag('valor'		, ConvType(aICMSST[8],15,2))  //vICMS
					Else
						cStrItem += xTafTag('modBC'			, aICMSST[3])         
						cStrItem += xTafTag('pRedBCST'		, ConvType(aICMSST[5],5,2))  
						cStrItem += xTafTag('vBC'			, ConvType(aICMSST[4],15,2))
						cStrItem += xTafTag('pICMSST'		, ConvType(aICMSST[7],5,2))
						cStrItem += xTafTag('vICMSST'		, ConvType(aICMSST[8],15,2))
						cStrItem += xTafTag('aliquota'		, ConvType(aICMSST[7],5,2))   //pICMS	
						cStrItem += xTafTag('valor'			, ConvType(aICMSST[8],15,2))  //vICMS	
					//	cStrItem += xTafTag('qtrib'			, 0)
					//	cStrItem += xTafTag('vltrib'		, 0)
			 		EndIf  
			 		cStrItem += '</Tributo>' 
					cStrItem += '</imposto>' 	
			 	EndIf  
			
			EndIf	  
			
			
			/*+--------------------------------------------+
			  | ****************** IPI ******************  |
			  +--------------------------------------------+*/   
			aIPI := FTribIt(aImposto,aProd[nX][32],"05")
			If Len(aIPI) > 0
				cStrItem += '<imposto>' 			
				cStrItem += xTafTag('codigo','IPI')
				cStrItem += '<cpl>'
				cStrItem += xTafTag('clEnq'		, aProd[nX][26]) 
				cStrItem += xTafTag('cSelo'		, aProd[nX][27])
				cStrItem += xTafTag('qSelo'		, aProd[nX][28])
				cStrItem += xTafTag('cEnq'		, aProd[nX][29])
				cStrItem += '</cpl>'
				cStrItem += '<Tributo>'  
				cStrItem += xTafTag('CST'  		, aIPI[02])   
				cStrItem += xTafTag('modBC'		, "")   
		   		cStrItem += xTafTag('pRedBC'	, ConvType(aIPI[05],5,2))          
				cStrItem += xTafTag('vBC'		, ConvType(aIPI[04],15,2)) 
				cStrItem += xTafTag('Aliquota' 	, ConvType(aIPI[07],5,2))  
				cStrItem += xTafTag('vlTrib'	, ConvType(aIPI[12],15,4)) //valor pauta
				cStrItem += xTafTag('qTrib'    	, ConvType(aIPI[09],16,4)) 
		   		cStrItem += xTafTag('valor'		, ConvType(aIPI[08],15,2))  
		 		cStrItem += '</Tributo>' 
				cStrItem += '</imposto>' 	
			EndIf	
		Else 
		  /*+--------------------------------------------+
		  	| ***************** ISSQN ****************** |
		  	+--------------------------------------------+*/  
			cStrItem += '<imposto>' 			
			cStrItem += xTafTag('codigo','ISS')
			cStrItem += '<Tributo>'   
	   		cStrItem += xTafTag('vBC'			, ConvType(aISSQN[04],15,2))
	   		cStrItem += xTafTag('aliquota' 		, ConvType(aISSQN[07],5,2))
	   		cStrItem += xTafTag('valor'			, ConvType(aISSQN[08],15,2)) 
	   		cStrItem += '</Tributo>'  
			cStrItem += '<cpl>'
			cStrItem += xTafTag('cmunfg'		,SM0->M0_CODMUN)
			cStrItem += xTafTag('clistserv' 	,aProd[nX][30])
			cStrItem += xTafTag('cSitTrib'  	,"") //++Verificar
			cStrItem += '</cpl>'
			cStrItem += '</imposto>'  
		EndIf   				
		/*+--------------------------------------------+
		  | ****************** PIS ******************* |
		  +--------------------------------------------+*/ 
		aPIS := FTribIt(aImposto,aProd[nX][32],"06") 
		If Len(aPIS) > 0    
			cStrItem += '<imposto>'
			cStrItem += '<codigo>PIS</codigo>'
			cStrItem += '<Tributo>' 
			cStrItem += xTafTag('CST'  		, aPIS[02])
			cStrItem += xTafTag('modBC'		, "")
			cStrItem += xTafTag('pRedBC'	, "")   
			cStrItem += xTafTag('vBC'		, ConvType(aPIS[04],15,2))
			cStrItem += xTafTag('aliquota'	, ConvType(aPIS[07],5,2)) 
			cStrItem += xTafTag('vlTrib'	, ConvType(aPIS[12],15,4))
			cStrItem += xTafTag('qTrib'     , ConvType(aPIS[09],16,4))
			cStrItem += xTafTag('valor'		, ConvType(aPIS[08],15,2)) 
			cStrItem += '</Tributo>'
			cStrItem += '</imposto>' 
		EndIf
		/*+--------------------------------------------+
		  | ***************** PISST ****************** |
		  +--------------------------------------------+*/   
		aPISST := FTribIt(aImposto,aProd[nX][32],"08")
		If Len(aPISST) > 0
			cStrItem += '<imposto>'
			cStrItem += '<codigo>PISST</codigo>'
			cStrItem += '<Tributo>'
			cStrItem += xTafTag('CST'  		, aPISST[02]) 
			cStrItem += xTafTag('modBC'		, "")
			cStrItem += xTafTag('pRedBC'	, "") 
			cStrItem += xTafTag('vBC'		, ConvType(aPISST[04],15,2))
			cStrItem += xTafTag('aliquota'	, ConvType(aPISST[07],5,2))
			cStrItem += xTafTag('vlTrib'	, ConvType(aPISST[12],15,4))  	
			cStrItem += xTafTag('qTrib'     , ConvType(aPISST[09],16,4))
			cStrItem += xTafTag('valor'		, ConvType(aPISST[08],15,2)) 
			cStrItem += '</Tributo>'
			cStrItem += '</imposto>'     
		EndIf  
		/*+--------------------------------------------+
		  | ***************** COFINS ***************** |
		  +--------------------------------------------+*/ 
		aCOFINS := FTribIt(aImposto,aProd[nX][32],"07") 
		If Len(aCOFINS) > 0                            
			cStrItem += '<imposto>'
	   		cStrItem += '<codigo>COFINS</codigo>'
			cStrItem += '<Tributo>' 
			cStrItem += xTafTag('CST'  		, aCOFINS[02])
			cStrItem += xTafTag('modBC'		, "")
			cStrItem += xTafTag('pRedBC'	, "")   
			cStrItem += xTafTag('vBC'		, ConvType(aCOFINS[04],15,2))
			cStrItem += xTafTag('aliquota'	, ConvType(aCOFINS[07],5,2)) 
			cStrItem += xTafTag('vlTrib'	, ConvType(aCOFINS[12],15,4))  	
			cStrItem += xTafTag('qTrib'     , ConvType(aCOFINS[09],16,4))  	
			cStrItem += xTafTag('valor'		, ConvType(aCOFINS[08],15,2))
			cStrItem += '</Tributo>'  
			cStrItem += '</imposto>'  
		EndIf
		/*+--------------------------------------------+
		  | **************** COFINSST **************** |
		  +--------------------------------------------+*/      
		aCOFINST := FTribIt(aImposto,aProd[nX][32],"09") 
		If Len(aCOFINST) > 0   
			cStrItem += '<imposto>'
			cStrItem += '<codigo>COFINSST</codigo>' 
			cStrItem += '<Tributo>' 
			cStrItem += xTafTag('CST'  		, aCOFINST[02])
			cStrItem += xTafTag('modBC'		, "")
			cStrItem += xTafTag('pRedBC'	, "")   
			cStrItem += xTafTag('vBC'		, ConvType(aCOFINST[04],15,2))
			cStrItem += xTafTag('aliquota'	, ConvType(aCOFINST[07],5,2))
			cStrItem += xTafTag('vlTrib'	, ConvType(aCOFINST[12],15,4))  
			cStrItem += xTafTag('qTrib'     , ConvType(aCOFINST[09],16,4))  
			cStrItem += xTafTag('valor'		, ConvType(aCOFINST[08],15,2)) 
			cStrItem += '</Tributo>' 
			cStrItem += '</imposto>'
		EndIf  
		      
	 	aEval(aII, {|aII| IIf(aII <> 0, lII := .T.,)} ) 
		/*+--------------------------------------------+
		  | ******************* II ******************* |
		  +--------------------------------------------+*/  
		If Len(aISSQN) == 0 .And. lII
			cStrItem += '<imposto>'
			cStrItem += xTafTag('codigo'	,'II')
			cStrItem += '<Tributo>'
			cStrItem += xTafTag('vBC'		,aII[1])
			cStrItem += xTafTag('Valor'		,aII[3])   
			cStrItem += '</Tributo>'			
			cStrItem += '<cpl>'
			cStrItem += xTafTag('vDespAdu'	,aII[2])
			cStrItem += xTafTag('vIOF'		,aII[4])
			cStrItem += '</cpl>'						
			cStrItem += '</imposto>' 
		EndIf
		
		cStrItem += xTafTag('infadprod'	,NoAcento(aProd[nX][31])) 		
		cStrItem += '</det>'  
	Next nX      
	
Return (cStrItem) 

//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeTotal
Construção do XML dos Grupos:
W - Valores Totais da NF-e

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aTotal      - Totais Produtos e Serviços
@param aTotTrib    - Totais Impostos

@return cStrTot    - Xml do grupo  
/*/
//----------------------------------------------------------------------------  
Static Function NfeTotal(aTotal,aTotTrib)
    
    Local cStrTot := ""  
    Local aTICMS  := {}
    Local aTICMST := {} 
    Local aImpRet := {}
    Local aImpAux := {}  
    Local nI 	  := 0
    
    cStrTot += '<total>'
    aTICMS  := FTribIt(aTotTrib,,"02") 
    If Len(aTICMS) > 0
	    cStrTot += xTafTag('vBC'			, ConvType(aTICMS[3],15,2))
	    cStrTot += xTafTag('vICMS'      	, ConvType(aTICMS[5],15,2))
	EndIf       
	aTICMST := FTribIt(aTotTrib,,"04")
	If Len(aTICMST) > 0
	    cStrTot += xTafTag('vBCST'			, ConvType(aTICMST[3],15,2))
	    cStrTot += xTafTag('vICMSST'    	, ConvType(aTICMST[5],15,2))
	EndIf 
	
	cStrTot += xTafTag('despesa'    		, ConvType(aTotal[6]+aTotal[7],15,2))
	cStrTot += xTafTag('vNF'    			, ConvType(aTotal[8],15,2))
	                            
	/*+--------------------------------------------+
	  | 10 - PIS RETENCAO 						     |  
	  | 11 - COFINS RETENCAO                       |
	  | 12 - IR                                    |
	  | 13 - PREVIDENCIA (INSS)                    |
	  | 18 - CSLL                                  |
	  +--------------------------------------------+*/     	
	aImpAux := {{"10","PIS"};
	           ,{"11","COFINS"};
	           ,{"12","IRRF"};
	           ,{"13","INSS"};
	           ,{"18","CSLL"}}
	
	For nI := 1 To Len(aImpAux)
		aImpRet := FTribIt(aTotTrib,,aImpAux[nI][1]) 
		If Len(aImpRet) > 0
			cStrTot+='<TributoRetido>' 
			cStrTot += xTafTag('codigo'	,aImpAux[nI][2])
			cStrTot += xTafTag('BC'		,aImpRet[3])
			cStrTot += xTafTag('valor'	,aImpRet[5])
			cStrTot+='</TributoRetido>' 
		EndIf
		aImpRet := {}
	Next nI 	
	cStrTot += '</total>'
    
Return(cStrTot) 

//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeTransp 
Construção do XML dos Grupos:
X - Informações do Transporte da NF-e 

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aTransp    - Dados do Transportador
@param aImp       - Impostos do Transporte
@param aVeicTsp   -	Dados Veiculo de Transporte
@param aReboq     - Dados Veiculo de Reboque
@param aVol       - Volumes Transportados
@param aLacres    - Lacres dos caminhões

@return cStrTras  - Xml do grupo  
/*/
//---------------------------------------------------------------------------- 
Static Function NfeTransp(aTransp,aImp,aVeicTsp,aReboq,aVol,aLacres)

	Local cStrTras := ""   
	Local cEnd	   := ""  
	Local nI	   := 0
	
	Default aImp   		:= {}
	Default aVeicTsp	:= {} 
	Default aReboq		:= {}
	
	cStrTras += '<transp>'  
	cStrTras += xTafTag('modFrete',aTransp[1]) 
    
	If Len(aTransp) > 1 
	
		cEnd := aTransp[06]  
		cEnd += IIf(!Empty(AllTrim(aTransp[07])),", "  + aTransp[07],"")  
		cEnd += IIf(!Empty(AllTrim(aTransp[08]))," - " + aTransp[08],"")   
		
		cStrTras += '<transporta>' 
			If Empty(AllTrim(aTransp[2]))
				cStrTras += xTafTag('CNPJ'	,aTransp[02])	
			Else                          	
				cStrTras += xTafTag('CPF'	,aTransp[03])
			EndIf
			cStrTras += xTafTag('Nome' 		,aTransp[04])
			cStrTras += xTafTag('IE'    	,aTransp[05])
			cStrTras += xTafTag('Ende'		,cEnd)
			cStrTras += xTafTag('Mun'  		,aTransp[09])
			cStrTras += xTafTag('UF'    	,aTransp[10])
		cStrTras += '</transporta>'
	EndIf            
	
	If Len(aImp)>0 //Ver Fisco
		cStrTras += '<retTransp>'
		cStrTras += xTafTag('codigo',ICMS)
		cStrTras += '<Cpl>'
		cStrTras += xTafTag('vServ'		, ConvType(aImp[01],15,2))
		cStrTras += xTafTag('CFOP'		, aImp[02])
		cStrTras += xTafTag('cMunFG'	, aImp[03])	
		cStrTras += '</Cpl>'
		cStrTras += xTafTag('CST'		, aImp[04])
		cStrTras += xTafTag('MODBC'		, aImp[05])
		cStrTras += xTafTag('PREDBC'	, ConvType(aImp[06],5,2))
		cStrTras += xTafTag('VBC'		, ConvType(aImp[07],15,2))
		cStrTras += xTafTag('aliquota'	, ConvType(aImp[08],5,2))
		cStrTras += xTafTag('vltrib'	, ConvType(aImp[09],15,2))
		cStrTras += xTafTag('qtrib'		, ConvType(aImp[10],16,4))
		cStrTras += xTafTag('valor'		, ConvType(aImp[11],15,2))
	EndIf 
	
	If Len(aVeicTsp) > 0
	    //0-1
		cStrTras += '<veicTransp>'
		cStrTras += xTafTag('placa'	,"")   
		cStrTras += xTafTag('UF'	,"")
		cStrTras += xTafTag('RNTC'	,"")
		cStrTras += '</veicTransp>'   
	EndIf
	If Len(aReboq) > 0
		//0-5
		cStrTras += '<reboque>' 
		cStrTras += xTafTag('placa'	,"")   
		cStrTras += xTafTag('UF'	,"")
		cStrTras += xTafTag('RNTC'	,"")
		cStrTras += '</reboque>'  
	EndIf
	
	If Len(aVol) > 0    
		cStrTras += '<vol>' 
		cStrTras += xTafTag('qVol'	,aVol[1])
		cStrTras += xTafTag('esp'	,aVol[2]) 
		cStrTras += xTafTag('marca' ,aVol[3]) 
   		cStrTras += xTafTag('nVol' , aVol[4])
		cStrTras += xTafTag('pesoL'	,aVol[5])
		cStrTras += xTafTag('pesoB'	,aVol[6])		
		//++ No layout totvs as informacoes de vagao e balsa estao no grupo lacres
		cStrTras += '</vol>'  
		If Len(aLacres) > 0 
			For nI := 1 To Len(aLacres)
				cStrTras += '<lacres>'	
				cStrTras += xTafTag('lacre'	,aLacres[nI])   //++Lacres é 1 - N teria que ser um Grid 
				cStrTras += '</lacres>' 
			Next nI
		EndIf		
	EndIf 	
	cStrTras += '</transp>'   
	
Return (cStrTras)  

//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeCob
Construção do XML dos Grupos:
Y – Dados da Cobrança

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aDupFat  - Duplicatas

@return cStrCob - Xml do grupo  
/*/
//---------------------------------------------------------------------------- 
Static Function NfeCob(aDupFat)

	Local cStrCob := ""
	Local nI 	  := 0 

    If Len(aDupFat) > 0
		cStrCob += '<cobr>' 
			For nI := 1 To Len(aDupFat) 
				cStrCob += '<dup>'
				cStrCob += xTafTag('Dup'		,aDupFat[nI][1])
				cStrCob += xTafTag('dtVenc'	,ConvType(aDupFat[nI][2]))
				cStrCob += xTafTag('vDup'	,ConvType(aDupFat[nI][3],15,2)) 
				cStrCob += '</dup>' 
			Next nI
		cStrCob += '</cobr>'   
	EndIf
	
Return(cStrCob)    

//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeInfAd
Construção do XML dos Grupos:
Z - Informações Adicionais da NF-e

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aInfoAdi - Informações Adicionais do Documento

@return cStrInf - Xml do grupo Informações Adicionais
/*/
//---------------------------------------------------------------------------- 
Static Function NfeInfAd(aInfoAdi)

	Local cStrInf := "" 
	
	If Len(aInfoAdi) > 0
		cStrInf += '<infAdic>' 
		cStrInf += xTafTag('Fisco'			,ConvType(AllTrim(aInfoAdi[2]),Len(AllTrim(aInfoAdi[2]))))   
		cStrInf += xTafTag('Cpl' 		 	,ConvType(AllTrim(aInfoAdi[1]),Len(AllTrim(aInfoAdi[1])))) 
	  //cStrInf += xTafTag('AnfaveaCpl'  	,'') 
		If !Empty(aInfoAdi[3]) .Or. !Empty(aInfoAdi[4]) 
			cStrInf += '<obsCont>'   
			cStrInf += xTafTag('xCampo'		,AllTrim(aInfoAdi[3]))  
			cStrInf += xTafTag('xTexto'		,AllTrim(aInfoAdi[4]))
			cStrInf += '</obsCont>'  
		EndIf
		If !Empty(aInfoAdi[5]) .Or. !Empty(aInfoAdi[6]) 		
			cStrInf += '<procRef>'
			cStrInf += xTafTag('nProc'		,AllTrim(aInfoAdi[5]))
			cStrInf += xTafTag('indProc'	,AllTrim(aInfoAdi[6]))
			cStrInf += '</procRef>'  
		EndIf
		cStrInf += '</infAdic>'  
	EndIf 
	
Return (cStrInf)
       
//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeCob
Construção do XML dos Grupos:
ZA - Informações de Comércio Exterior
ZB - Informações de Compras

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aCompra  - Informações de Compra
@param aExport  - Informações de Exportação

@return cStrXXX - Xml de Exportação + Compra 
/*/
//---------------------------------------------------------------------------- 
Static Function NfeCexComp(aCompra,aExport) 

	Local cStrExp  := ""
	Local cStrComp := ""

	If Len(aExport) > 0 //++
   		cStrExp += '<Exporta>'
   		cStrExp += xTafTag('UFembarq'	,aExport[1])
   		cStrExp += xTafTag('locembarq'	,aExport[2])	     
		cStrExp += '</Exporta>'
	EndIf 
	
	If Len(aCompra) > 0 
   		cStrComp += '<Compra>'
   		cStrComp += xTafTag('NEmp'		,aCompra[1])
   		cStrComp += xTafTag('Pedido'	,aCompra[2])
   		cStrComp += xTafTag('Contrato'	,aCompra[3])	     
		cStrComp += '</Compra>'
	EndIf
	
Return(cStrExp+cStrComp)

//---------------------------------------------------------------------------
/*/{Protheus.doc} NfeCana
Construção do XML dos Grupos:
ZC - Informações do Registro de Aquisição de Cana

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aCana  	 - Informações de Aquisição de Cana

@return cStrCana - Xml do Grupo Cana
/*/
//----------------------------------------------------------------------------     
Static Function NfeCana(aCana)
                
	Local cStrCana := ""
	Local nI := 0 
   	
   	If Len(aCana) > 0
	   	cStrCana += '<cana>' 
	   	cStrCana += xTafTag('safra'		,aCana[1])
	   	cStrCana += xTafTag('ref'		,aCana[2])
	   	For nI := 1 To Len(aCana[9])
		   	cStrCana += '<forDia>' 
		   	cStrCana += xTafTag('dia'	,aCana[9][nI][1])
		   	cStrCana += xTafTag('qtde'	,aCana[9][nI][2])
		   	cStrCana += '</forDia>'   
	   	Next nI
	   	cStrCana += xTafTag('qTotMes'	,aCana[3])
	   	cStrCana += xTafTag('qTotAnt'	,aCana[4])
	   	cStrCana += xTafTag('qTotGer'	,aCana[5]) 
	   	For nI := 1 To Len(aCana[10])
		   	cStrCana += '<deduc>'  
		   	cStrCana += xTafTag('xDed'	,aCana[10][nI][1])
		   	cStrCana += xTafTag('vDed'	,aCana[10][nI][2])
		   	cStrCana += '</deduc>' 
		Next nI
	   	cStrCana += xTafTag('vFor'		,aCana[6])
	   	cStrCana += xTafTag('vTotDed'	,aCana[7])
	   	cStrCana += xTafTag('vLiqFor'	,aCana[8])	   	
	   	cStrCana += '</cana>'
	 EndIf

Return (cStrCana)

//---------------------------------------------------------------------------
/*/{Protheus.doc} FTribIt
Retorna os Valores do Imposto de acordo com o código.

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param aImp  	 - Array com os Impostos
@param cNumItem  - Numero do Item (Produto)
@param cCodImp   - Código do Imposto

@obs - Quando o cNumItem não for Informado será considerado que o Array de
	   Impostos (aImp) é de Totais. 

@return cStrCob - Xml do grupo  
/*/
//---------------------------------------------------------------------------- 
Static Function FTribIt(aImp,cNumItem,cCodImp)  

	Local nPosIt   := 0
	Local nPosImp  := 0
	Local nI 	   := 0  
	Local aRetImp  := {}
	Local cAlias := "" 
	
	Default aImp 	 := {}
	Default cNumItem := ""
	Default cCodImp  := ""
	
	/*+------------------------------------------------------+
	  | Atenção!!!								             |  
	  | Quando não for passado o cNumItem o aImp tem que ser |
	  | dos totais de impostos.                              |
	  +------------------------------------------------------+*/    	
	If Empty(cNumItem)  
		For nI := 1 To Len(aImp) 
			If aImp[nI][1][4]
				If AllTrim(aImp[nI][1][2]) == AllTrim(cCodImp)
					aRetImp := aClone(aImp[nI]) 
					nI := Len(aImp)++
				EndIf
			EndIf
		Next nI
	Else
		If (nPosIt := aScan(aImp,{|x|x[1][1][1] == cNumItem})) > 0   
			For nI := 1 To Len(aImp[nPosIt])
				If aImp[nPosIt][nI][1][4] 
					If AllTrim(aImp[nPosIt][nI][1][2]) == AllTrim(cCodImp)
						aRetImp := aClone(aImp[nPosIt][nI]) 
	                    nI := Len(aImp[nPosIt])++
					EndIf
				EndIf    
			Next nI
		EndIf   
	EndIf
	
	If Len(aRetImp) > 0
	    //Busco CST do Tributo de acordo com a tabela
		Do Case 
		Case AllTrim(aRetImp[1][2]) $ "02,03,04,17"    				//ICMS
			cAlias:= "C14"
		Case AllTrim(aRetImp[1][2]) == "05" 		   					//IPI
			cAlias := "C15"
		Case AllTrim(aRetImp[1][2]) $ "01,16" 		 					//ISSQN
	   		cAlias := "C0H"
		Case AllTrim(aRetImp[1][2]) $ "06,07,08,09,10,11,14,15"    //PIS-COFINS
		    cAlias := "C17"
		EndCase
		aRetImp[2][1] := aRetImp[1][2]
		//Troco Id pelo Codigo CST     
		aRetImp[2][2] := AllTrim(Posicione(cAlias,3,xFilial(cAlias)+aRetImp[2][2],cAlias+"_CODIGO"))   		
		/*+------------------------------------------------------------+
	  	  | Retiro a primeira posição do Array por que ela exite 	   	|  
	  	  | somente para identificar o Item.				     	   	   	|
	  	  | Os Impostos são 1-1 por esse motivo não pode haver o mesmo |
	  	  | imposto mais de 1 vez no mesmo item. Caso isso ocorra só  	|
	  	  | será considerado o primeiro item por que  na instrução     |
	  	  | aRetImp := aClone(aRetImp[1]) normalizo o array para       |
	  	  | facilitar o código na hora de criar as tags.			   		|		                             
	   	  +------------------------------------------------------------+*/
		aDel(aRetImp,1) 
		aSize(aRetImp,(Len(aRetImp)-1))
		aRetImp := aClone(aRetImp[1])     
	EndIf

Return (aRetImp)

//---------------------------------------------------------------------------
/*/{Protheus.doc} ConvType
Realiza o tratamento dos valores para as tags
*Função Original: ConvType (Autor não definido)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param xValor - Valor para Tratamento
@param nTam   - Tamanho 
@param nDec   - Numero de casas decimais

@return cNovo - Valor Convertido 
/*/
//---------------------------------------------------------------------------- 
Static Function ConvType(xValor,nTam,nDec)

Local cNovo := ""
DEFAULT nDec := 0  
DEFAULT nTam := 0       

Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam+1,nDec))	
			If Len(cNovo)>nTam
				cNovo := AllTrim(Str(xValor,nTam+1,nDec-(Len(cNovo)-nDec)))
			EndIF				 			
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := TAFCDate(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
EndCase
Return(cNovo)    

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFGetEnd
Retorna a estrutura do endereco passado
*Função Original: FisGetEnd (Autor: Rafael O de Almeida - 01.10.2009)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cEnd    - Endereço a ser tratado

@return xArray - Array com dados do Endereço 
/*/
//---------------------------------------------------------------------------- 
Static Function TAFGetEnd(cEnd)

Local	nVirgula		:= 0
Local	cNumero		   	:= ""
Local	nNumero 		:= 0
Local	cEnderec		:= ""
Local	cComplemen		:= ""

Default cEnd	 		:= ""

nVirgula	:= At(",",AllTrim(cEnd))
        
If nVirgula > 0 .Or. !Empty(cEnd) 
	cEnderec	:= SubStr(AllTrim(cEnd),1,nVirgula-1)//Rua para retorno.
	
	cEnd		:= SubStr(AllTrim(cEnd),nVirgula+1,Len(AllTrim(cEnd)))	
	nVirgula	:= At(",",AllTrim(cEnd))       
	If nVirgula > 0//Para endereços com complemento.
		cNumero		:= SubStr(AllTrim(cEnd),1,nVirgula-1)//Numero para retorno. Tipo(C) 
		nNumero		:= Val(cNumero)//Numero para retorno. Tipo(N)
				
		cEnd		:= SubStr(AllTrim(cEnd),nVirgula+1,Len(AllTrim(cEnd)))	
		nVirgula	:= At(",",AllTrim(cEnd))
		cComplemen	:= SubStr(AllTrim(cEnd),nVirgula+1,Len(AllTrim(cEnd)))//Complemento para retorno.
	Else//Para endereços sem complemento.
		cNumero		:= SubStr(AllTrim(cEnd),1,Len(AllTrim(cEnd)))//Numero para retorno. Tipo(C) 
		nNumero		:= Val(cNumero)//Numero para retorno. Tipo(N)
	EndIf	
Else        
	cEnderec := cEnd// Retorna o mesmo endereço caso a variavel não possua virgula ou esteja vazia.
EndIf	                  

Return({cEnderec,nNumero,cNumero,cComplemen})

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFGetTel
Retorna a estrutura do telefone passado  
*Função Original: FisGetTel (Autor: Eduardo Riera - 26.02.2002)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cTel  - Texto do Telefone	
@param cArea - Codigo de Area
@param cPais - Codigo do Pais

@return xArray - Array com dados do Endereço 
/*/
//---------------------------------------------------------------------------- 
Static Function TafGetTel(cTel,cArea,cPais)

Local nX      := 0
Local cAux    := ""
Local cNumero := ""
Local lFone   := .T.
Local lArea   := .F.
Local lPais   := .F.

DEFAULT cArea := ""
DEFAULT cPais := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico o que deve ser extraido do numero do telefone        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lArea := Empty(cArea)
lPais := Empty(cPais) .And. lArea
cTel := AllTrim(cTel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtenho o codigo de pais/area e telefone do Telefone          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := Len(cTel) To 1 Step -1
	cAux := SubStr(cTel,nX,1)
	If cAux >= "0" .And. cAux <= "9"
		Do Case
		Case lFone
			cNumero := cAux + cNumero
		Case lArea
			cArea := cAux + cArea
		Case lPais
			cPais := cAux + cPais
		EndCase
	Else
		Do Case
		Case lFone
			If Len(cNumero) > 5
				lFone := .F.
			EndIf
		Case lArea
			If !Empty(cArea)
				lArea := .F.
			EndIf
		EndCase
	EndIf
Next nX

Return({Val(cPais),Val(cArea),Val(cNumero)})   

//---------------------------------------------------------------------------
/*/{Protheus.doc} NoAcento
Normaliza String retirando acentuação 
*Função Original: NoAcento (Autor: Não Informado)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cString 	- String a ser normalizada

@return cString - String Normalizada
/*/
//---------------------------------------------------------------------------- 
Static Function NoAcento(cString)   

Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕ"
Local cCecid := "çÇ"
Local cMaior := "&lt;"
Local cMenor := "&gt;"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0          
			cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next

If cMaior$ cString 
	cString := strTran( cString, cMaior, "" ) 
EndIf
If cMenor$ cString 
	cString := strTran( cString, cMenor, "" )
EndIf

cString := StrTran( cString, CRLF, " " )

For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If (Asc(cChar) < 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|' 
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX             

Return cString   

//---------------------------------------------------------------------------
/*/{Protheus.doc} VldIE
Valida Inscrição Estadual
*Função Original: VldIE (Autor: Não Informado)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param cInsc 	- Numero da IE
@param lContr   - Define se a IE pode ser "ISENTO"

@return cRet    - IE 
/*/
//---------------------------------------------------------------------------- 
Static Function VldIE(cInsc,lContr)

Local cRet	:=	""
Local nI	:=	1
DEFAULT lContr  :=      .T.

For nI:=1 To Len(cInsc)
	If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
		cRet+=Subs(cInsc,nI,1)
	Endif
Next
cRet := AllTrim(cRet)
If "ISENT"$Upper(cRet)
	cRet := ""
EndIf
If lContr .And. Empty(cRet)
	cRet := "ISENTO"
EndIf
If !lContr
	cRet := ""
EndIf

Return(cRet)   

#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------

			<MenuItem Status="Enable">
				<Title lang="pt">Prima PPB-Tab5.Notas Recebidas</Title>
				<Title lang="es">Prima PPB-Tab5.Notas Recebidas</Title>
				<Title lang="en">Prima PPB-Tab5.Notas Recebidas</Title>
				<Function>PPB005A</Function>
				<Type>03</Type>
				<Access>xxxxxxxxxx</Access>
				<Module>04</Module>
				<Owner>0</Owner>
				<KeyWord>
					<KeyWord lang="pt">                         </KeyWord>
					<KeyWord lang="es">                         </KeyWord>
					<KeyWord lang="en">                         </KeyWord>
				</KeyWord>
			</MenuItem>


------------------------------------------------------------------------------------------ **/
User Function PPB004A()

Local aArea   																						:= GetArea()
Local aDataParamBox																	:= {}
Local lRetorno																						:= .F.
Local nLko																										:= 0	
Local oSay 																									:= NIL // CAIXA DE DIÁLOGO GERADA





Private cNomeTabelatemp													:= ""	// sera utilizada para ggurdar nome real da tabela cAlias01TMP para efeito de exclusão
Private	aAmb007ARQTRF_ViewCampos				:= {}
Private aPRIA001																				:= {}

Private	aDic10DicionarioCampos						:= {}		// Dicionario de Dados da Função. Informa apenas is campos e ordem
Private	aDic15DicionarioDetalhe					:= {}		// Dicionario de Dados da Função. Informa detalhes do campo
Private	cPrima10FunName													:= ProcName()

Private	aDic10DicionarioCampos						:= {}		// Dicionario de Dados da Função. Informa apenas is campos e ordem
Private	aDic15DicionarioDetalhe					:= {}		// Dicionario de Dados da Função. Informa detalhes do campo
Private CIDFUNCPPB																			:= "PPB005A-PPB_Tab5_NOTAS RECEBIDAS "

Private cPPB04A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
Private cPPB04A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
Private cPPB04A2       :=   ""     //  NFE-Grupos de material a ser considerado          
Private cPPB04A3       :=   ""     //  NFE-Armazens a ser considerado                    
Private dPPB04A4       :=   NIL    //  NFE-Data Inicio Movimento                         
Private dPPB04A5       :=   NIL    //  NFE-Data Fim Movimento                            
Private cPPB04A6       :=   ""     //  NFE-CFOP a ser considerada                        
Private cPPB04A7       :=   ""     //  NFE-TES  a ser considerada                        
Private cPPB04A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB04A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
Private cPPB04AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
Private cPPB04AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
Private cPPB04AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB04AD       :=  	""     //  NFE-Tipos de Nota a ser Considerada


Private cPPB04B0			    :=   ""     //  NFS-Codigos de material a ser considerado           
Private cPPB04B1       :=   ""     //  NFS-Tipos de material a ser considerado           
Private cPPB04B2       :=   ""     //  NFS-Grupos de material a ser considerado          
Private cPPB04B3       :=   ""     //  NFS-Armazens a ser considerado                    
Private dPPB04B4       :=   NIL    //  NFS-Data Inicio Movimento                         
Private dPPB04B5       :=   NIL    //  NFS-Data Fim Movimento                            
Private cPPB04B6       :=   ""     //  NFS-CFOP a ser considerada                        
Private cPPB04B7       :=   ""     //  NFS-TES  a ser considerada                        
Private cPPB04B8       :=   ""     //  NFS-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB04B9       :=   ""     //  NFS-CFOP A SER DESCONSIDERADA                        
Private cPPB04BA       :=   ""     //  NFS-TIPO A SER DESCONSIDERADA                        
Private cPPB04BB       :=   ""     //  NFS-GRUPOS A SER DESCONSIDERADA                        
Private cPPB04BC       :=   ""     //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB04BD       :=   ""     //  NFS-Tipos de Nota a ser Considerada


Private cPPB04C0			    :=   ""     //  SFT-Codigos de material a ser considerado           
Private cPPB04C1       :=   ""     //  SFT-Tipos de material a ser considerado           
Private cPPB04C2       :=   ""     //  SFT-Grupos de material a ser considerado          
Private cPPB04C3       :=   ""     //  SFT-Armazens a ser considerado                    
Private dPPB04C4       :=   NIL    //  SFT-Data Inicio Movimento                         
Private dPPB04C5       :=   NIL    //  SFT-Data Fim Movimento                            
Private cPPB04C6       :=   ""     //  SFT-CFOP a ser considerada                        
Private cPPB04C7       :=   ""     //  SFT-TES  a ser considerada                        
Private cPPB04C8       :=   ""     //  SFT-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB04C9       :=   ""     //  SFT-CFOP A SER DESCONSIDERADA                        
Private cPPB04CA       :=   ""     //  SFT-TIPO A SER DESCONSIDERADA                        
Private cPPB04CB       :=   ""     //  SFT-GRUPOS A SER DESCONSIDERADA                        
Private cPPB04CC       :=   ""     //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB04CD       :=  	""					//  SFT-Tipos de Nota a ser Considerada

Private cPPB04D0			    :=   ""     //  SB9-Codigos de material a ser considerado           
Private cPPB04D1       :=   ""     //  SB9-Tipos de material a ser considerado           
Private cPPB04D2       :=   ""     //  SB9-Grupos de material a ser considerado          
Private cPPB04D3       :=   ""     //  SB9-Armazens a ser considerado                    
Private dPPB04D4       :=   NIL    //  SB9-Data Inicio Movimento                         
Private dPPB04D5       :=   NIL    //  SB9-Data Fim Movimento                            
Private cPPB04D6       :=   ""     //  SB9-CFOP a ser considerada                        
Private cPPB04D7       :=   ""     //  SB9-TES  a ser considerada                        
Private cPPB04D8       :=   ""     //  SB9-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB04D9       :=   ""     //  SB9-CFOP A SER DESCONSIDERADA                        
Private cPPB04DA       :=   ""     //  SB9-TIPO A SER DESCONSIDERADA                        
Private cPPB04DB       :=   ""     //  SB9-GRUPOS A SER DESCONSIDERADA                        
Private cPPB04DC       :=   ""     //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     





//Private cPPB03A4																				:= ""     // Codigo para Produto Incentivado  020   - PRODUTO INCENTIVADO
//Private cPPB03A5																				:= ""     // Codigo para Insumo Incentivado   030   - INSUMO EXIGIDO                                         
//Private cPPB03A6																				:= ""					// Considera apenas Produtos/Insumo Exigido como filtro nas movimentações S/N

Private cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
Private cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
Private cZ9PPBA14	:= "" 	  //  OK-Modelos
Private cZ9PPBA16	:= "" 	  //  OK-PPB Classe
Private cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
Private cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
Private cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
Private cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
Private dZ9PPBA30	:= Nil   //  OK-Data Inicio
Private dZ9PPBA32	:= NIL   //  OK-Data Fim					
Private cFTCLASFIS						:= ""				// Codigo Situação Tributaria ICMS	
Private c100PPBPRD140			:= "" 	  //  NCM do Produto Incentivado
Private c110PPBPRD150			:= "" 	  //  Descrição da Classe do Produto Incentivado
Private cCNPJFormatado		:= ""				// Tratamento Mascara para Pessoa Fisica/Juridica


cPPB04A0			     :=  Upper(AllTrim(GETMV("MV_PPB04A0")))          //  NFE-Codigos de material a ser considerado           
cPPB04A1			     :=  Upper(AllTrim(GETMV("MV_PPB04A1")))          //  NFE-Tipos de material a ser considerado           
cPPB04A2        :=  Upper(AllTrim(GETMV("MV_PPB04A2")))          //  NFE-Grupos de material a ser considerado          
cPPB04A3        :=  Upper(AllTrim(GETMV("MV_PPB04A3")))          //  NFE-Armazens a ser considerado                    
dPPB04A4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04A4"))))    //  NFE-Data Inicio Movimento  / EMISSAO DA NF                       
dPPB04A5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04A5"))))    //  NFE-Data Fim Movimento  / EMISSAO DA NF                            
cPPB04A6        :=  Upper(AllTrim(GETMV("MV_PPB04A6")))          //  NFE-CFOP a ser considerada                        
cPPB04A7        :=  Upper(AllTrim(GETMV("MV_PPB04A7")))          //  NFE-TES  a ser considerada                        
cPPB04A8        :=  Upper(AllTrim(GETMV("MV_PPB04A8")))          //  NFE-Fornecedor/Cliente/Loja a ser considerado     
cPPB04A9        :=  Upper(AllTrim(GETMV("MV_PPB04A9")))          //  NFE-CFOP A SER DESCONSIDERADA                        
cPPB04AA        :=  Upper(AllTrim(GETMV("MV_PPB04AA")))          //  NFE-TIPO A SER DESCONSIDERADA                        
cPPB04AB        :=  Upper(AllTrim(GETMV("MV_PPB04AB")))          //  NFE-GRUPOS A SER DESCONSIDERADA                        
cPPB04AC        :=  Upper(AllTrim(GETMV("MV_PPB04AC")))          //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB04AD        :=  Upper(AllTrim(GETMV("MV_PPB04AD")))          //  NFE-Tipos de Nota a ser Considerada


cPPB04B0			     :=  Upper(AllTrim(GETMV("MV_PPB04B0")))          //  NFS-Codigos de material a ser considerado           
cPPB04B1        :=  Upper(AllTrim(GETMV("MV_PPB04B1")))          //  NFS-Tipos de material a ser considerado           
cPPB04B2        :=  Upper(AllTrim(GETMV("MV_PPB04B2")))          //  NFS-Grupos de material a ser considerado          
cPPB04B3        :=  Upper(AllTrim(GETMV("MV_PPB04B3")))          //  NFS-Armazens a ser considerado                    
dPPB04B4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04B4"))))    //  NFS-Data Inicio Movimento                         
dPPB04B5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04B5"))))    //  NFS-Data Fim Movimento                            
cPPB04B6        :=  Upper(AllTrim(GETMV("MV_PPB04B6")))          //  NFS-CFOP a ser considerada                        
cPPB04B7        :=  Upper(AllTrim(GETMV("MV_PPB04B7")))          //  NFS-TES  a ser considerada                        
cPPB04B8        :=  Upper(AllTrim(GETMV("MV_PPB04B8")))          //  NFS-Fornecedor/Cliente/Loja a ser considerado     
cPPB04B9        :=  Upper(AllTrim(GETMV("MV_PPB04B9")))          //  NFS-CFOP A SER DESCONSIDERADA                        
cPPB04BA        :=  Upper(AllTrim(GETMV("MV_PPB04BA")))          //  NFS-TIPO A SER DESCONSIDERADA                        
cPPB04BB        :=  Upper(AllTrim(GETMV("MV_PPB04BB")))          //  NFS-GRUPOS A SER DESCONSIDERADA                        
cPPB04BC        :=  Upper(AllTrim(GETMV("MV_PPB04BC")))          //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB04BD        :=  Upper(AllTrim(GETMV("MV_PPB04BD")))          //  NFS-Tipos de Nota a ser Considerada



cPPB04C0			     :=  Upper(AllTrim(GETMV("MV_PPB04C0")))          //  SFT-Codigos de material a ser considerado           
cPPB04C1        :=  Upper(AllTrim(GETMV("MV_PPB04C1")))          //  SFT-Tipos de material a ser considerado           
cPPB04C2        :=  Upper(AllTrim(GETMV("MV_PPB04C2")))          //  SFT-Grupos de material a ser considerado          
cPPB04C3        :=  Upper(AllTrim(GETMV("MV_PPB04C3")))          //  SFT-Armazens a ser considerado                    
dPPB04C4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04C4"))))    //  SFT-Data Inicio Movimento                         
dPPB04C5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04C5"))))    //  SFT-Data Fim Movimento                            
cPPB04C6        :=  Upper(AllTrim(GETMV("MV_PPB04C6")))          //  SFT-CFOP a ser considerada                        
cPPB04C7        :=  Upper(AllTrim(GETMV("MV_PPB04C7")))          //  SFT-TES  a ser considerada                        
cPPB04C8        :=  Upper(AllTrim(GETMV("MV_PPB04C8")))          //  SFT-Fornecedor/Cliente/Loja a ser considerado     
cPPB04C9        :=  Upper(AllTrim(GETMV("MV_PPB04C9")))          //  SFT-CFOP A SER DESCONSIDERADA                        
cPPB04CA        :=  Upper(AllTrim(GETMV("MV_PPB04CA")))          //  SFT-TIPO A SER DESCONSIDERADA                        
cPPB04CB        :=  Upper(AllTrim(GETMV("MV_PPB04CB")))          //  SFT-GRUPOS A SER DESCONSIDERADA                        
cPPB04CC        :=  Upper(AllTrim(GETMV("MV_PPB04CC")))          //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB04CD        :=  Upper(AllTrim(GETMV("MV_PPB04CD")))          //  SFT-Tipos de Nota a ser Considerada



cPPB04D0			     :=  Upper(AllTrim(GETMV("MV_PPB04D0")))          //  SB9-Codigos de material a ser considerado           
cPPB04D1        :=  Upper(AllTrim(GETMV("MV_PPB04D1")))          //  SB9-Tipos de material a ser considerado           
cPPB04D2        :=  Upper(AllTrim(GETMV("MV_PPB04D2")))          //  SB9-Grupos de material a ser considerado          
cPPB04D3        :=  Upper(AllTrim(GETMV("MV_PPB04D3")))          //  SB9-Armazens a ser considerado                    
dPPB04D4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04D4"))))   	//  SB9-Data Inicio Movimento                         
dPPB04D5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB04D5"))))    //  SB9-Data Fim Movimento                            
cPPB04D6        :=  Upper(AllTrim(GETMV("MV_PPB04D6")))          //  SB9-CFOP a ser considerada                        
cPPB04D7        :=  Upper(AllTrim(GETMV("MV_PPB04D7")))          //  SB9-TES  a ser considerada                        
cPPB04D8        :=  Upper(AllTrim(GETMV("MV_PPB04D8")))          //  SB9-Fornecedor/Cliente/Loja a ser considerado     
cPPB04D9        :=  Upper(AllTrim(GETMV("MV_PPB04D9")))          //  SB9-CFOP A SER DESCONSIDERADA                        
cPPB04DA        :=  Upper(AllTrim(GETMV("MV_PPB04DA")))          //  SB9-TIPO A SER DESCONSIDERADA                        
cPPB04DB        :=  Upper(AllTrim(GETMV("MV_PPB04DB")))          //  SB9-GRUPOS A SER DESCONSIDERADA                        
cPPB04DC        :=  Upper(AllTrim(GETMV("MV_PPB04DC")))          //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     








// Carrega Dicionario Padrão
//												                     			                               ,03																		            ,04																																				         ,05																																						          ,06																																								,"ID DO REGISTRO"																																		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 																													
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDCHV"																					,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 											,GetSx3Cache("D1_EMISSAO","X3_DECIMAL") 											,GetSx3Cache("D1_EMISSAO"	,"X3_PICTURE") 											,"Data Emissa cHAVE o"																																	  	,GetSx3Cache("D1_EMISSAO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDREG"																					,"C" 																																											,010																																															,000 																																														,NIL 																																															,"ID DO REGISTRO"																																		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDSEQ"																					,"C" 																																											,010																																															,000 																																														,NIL 																																															,"SEQUENCIA DO REGISTRO"																											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 


AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR130"																					,"C" 																																											,001																																															,000 																																														,NIL 																																															,"Tipo"																																				       ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR140"																					,"C" 																																											,020																																															,000 																																														,NIL 																																															,"Tipo Descrição"																																	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD010"																					,GetSx3Cache("FT_NFISCAL","X3_TIPO") 											,GetSx3Cache("FT_NFISCAL","X3_TAMANHO") 											,GetSx3Cache("FT_NFISCAL","X3_DECIMAL") 											,GetSx3Cache("FT_NFISCAL"	,"X3_PICTURE") 											,"Numero Documento"																															,GetSx3Cache("FT_NFISCAL","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD020"																					,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 											,GetSx3Cache("D1_EMISSAO","X3_DECIMAL") 											,GetSx3Cache("D1_EMISSAO"	,"X3_PICTURE") 											,"Data Emissao"																																	  	,GetSx3Cache("D1_EMISSAO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD021"																					,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 											,GetSx3Cache("D1_EMISSAO","X3_DECIMAL") 											,GetSx3Cache("D1_EMISSAO"	,"X3_PICTURE") 											,"Data Entrada"																																	  	,GetSx3Cache("D1_EMISSAO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD022"																					,"C" 																																											,008																																															,000 																																														,NIL 																																															,"Clie/For Loja"																																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD030"																					,GetSx3Cache("FT_SERIE","X3_TIPO") 													,GetSx3Cache("FT_SERIE","X3_TAMANHO") 													,GetSx3Cache("FT_SERIE","X3_DECIMAL") 													,GetSx3Cache("FT_SERIE"	,"X3_PICTURE") 													,"Serie"																																		         ,GetSx3Cache("FT_SERIE","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD040"																					,GetSx3Cache("F1_CHVNFE","X3_TIPO") 												,GetSx3Cache("F1_CHVNFE","X3_TAMANHO") 												,GetSx3Cache("F1_CHVNFE","X3_DECIMAL") 												,GetSx3Cache("F1_CHVNFE"	,"X3_PICTURE") 												,"Ch. de acesso NFE"																															,GetSx3Cache("F1_CHVNFE","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD050"																					,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 													 ,GetSx3Cache("A2_NOME","X3_DECIMAL") 													 ,GetSx3Cache("A2_NOME"	,"X3_PICTURE") 													 ,"Fornecedor/Cliente"																														,GetSx3Cache("A2_NOME","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD060"																					,"C" 																																											,020																																															,000 																																														,NIL 																																															,"CNPJ"                                            ,NIL             																								, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD080"																					,GetSx3Cache("FT_CFOP","X3_TIPO")  														 ,GetSx3Cache("FT_CFOP","X3_TAMANHO")                 ,GetSx3Cache("FT_CFOP","X3_DECIMAL")           ,NIL 																																															,"CFOP"																																				   ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD090"																					,GetSx3Cache("FT_PRODUTO","X3_TIPO")  										,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")            ,GetSx3Cache("FT_PRODUTO","X3_DECIMAL")            ,NIL 																																															,"Código do Produto"																															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD100"																					,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")             ,GetSx3Cache("B1_POSIPI","X3_DECIMAL")             ,GetSx3Cache("B1_POSIPI"	,"X3_PICTURE") 											 ,"NCM "																																												,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD110"																					,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")               ,GetSx3Cache("B1_DESC","X3_DECIMAL")               ,NIL 																																															,"Descrição do Produto"																												,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL })

// modelo e portaria
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR260"																					,"C" 																																											,020																																															,000 																																														,NIL 																																															,"Modelo"																																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR250"																					,"C" 																																											,100																																															,000 																																														,NIL 																																															,"Portaria de PPB Utilizada "																					,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD150"																					,GetSx3Cache("D1_QUANT","X3_TIPO")  												,GetSx3Cache("D1_QUANT","X3_TAMANHO")          	   ,GetSx3Cache("D1_QUANT","X3_DECIMAL")          	   ,NIL 																																															,"Quantidade"																																						,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD160"																					,GetSx3Cache("B1_UM","X3_TIPO")  															,GetSx3Cache("B1_UM","X3_TAMANHO")             				,GetSx3Cache("B1_UM","X3_DECIMAL")             				,NIL 																																															,"Unidade de Medida"																															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD170"																					,GetSx3Cache("D1_TOTAL","X3_TIPO")  												,GetSx3Cache("D1_TOTAL","X3_TAMANHO")             	,GetSx3Cache("D1_TOTAL","X3_DECIMAL")             	,NIL 																																															,"Valor Total em R$"																															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD180"																					,GetSx3Cache("D1_IPI","X3_TIPO")  														,GetSx3Cache("D1_IPI","X3_TAMANHO")      	       		,GetSx3Cache("D1_IPI","X3_DECIMAL")      	      		 ,NIL 																																															,"ALÍQ IP"																																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD190"																					,GetSx3Cache("D1_VALIPI","X3_TIPO")  											,GetSx3Cache("D1_VALIPI","X3_TAMANHO")      	      ,GetSx3Cache("D1_VALIPI","X3_DECIMAL")      	      ,NIL 																																															,"Valor do IPI em R$ "																													,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR005"																					,"C" 																																											,120																																															,000																																															,NIL 																																															,"PARAMETRO-IDENTIFICAÇÃO"																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A1"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Tipos de material a ser considerado"		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A2"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Grupos de material a ser considerado"	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A3"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Armazens a ser considerado"											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A4"																				,"D" 																																											,008																																													,000																																															,NIL 																																															,"Filtro-NFE-Data Inicio Movimento"																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A5"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFE-Data Fim Movimento"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A6"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-CFOP a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A7"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-TES  a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A8"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Fornecedor/Cliente/Loja a ser considerado"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04A9"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-CFOP a ser DESconsiderada"			 								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B1"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Tipos de material a ser considerado"		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B2"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Grupos de material a ser considerado"	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B3"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Armazens a ser considerado"											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B4"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFS-Data Inicio Movimento"																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B5"																				,"D" 																																											,008																																													,000																																															,NIL 																																															,"Filtro-NFS-Data Fim Movimento"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B6"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-CFOP a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B7"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-TES  a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B8"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Fornecedor/Cliente/Loja a ser considerado"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB04B9"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-CFOP a ser DESconsiderada"			 								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 








/*
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD075"																					,"C" 																																											,005																																															,000 																																														,NIL 																																															,"O/CST"																																				       ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD120"																					,"C" 																																											,015																																															,000																																															,NIL 																																															,"Produto Incentivado"																													,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD130"																					,GetSx3Cache("FT_PRODUTO","X3_TIPO")  										,240																																               ,GetSx3Cache("FT_PRODUTO","X3_DECIMAL")            ,NIL 																																															,"Código do Produto Incentivado"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD140"																					,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,240																																               ,GetSx3Cache("B1_POSIPI","X3_DECIMAL")             ,NIL 																																															,"NCM do Produto Incentivado"																						,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 



// PARAMETROS

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR010"																					,GetSx3Cache("B9_DATA","X3_TIPO") 													 ,GetSx3Cache("B9_DATA","X3_TAMANHO") 													  ,GetSx3Cache("B9_DATA","X3_DECIMAL") 													,GetSx3Cache("B9_DATA"	,"X3_PICTURE") 													 ,"De Data  Recebimento"																												,GetSx3Cache("B9_DATA","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR020"																					,GetSx3Cache("B9_DATA","X3_TIPO") 													 ,GetSx3Cache("B9_DATA","X3_TAMANHO") 													  ,GetSx3Cache("B9_DATA","X3_DECIMAL") 													,GetSx3Cache("B9_DATA"	,"X3_PICTURE") 													 ,"Ate Data  Recebimento"																											,GetSx3Cache("B9_DATA","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR030"																					,GetSx3Cache("B1_TIPO","X3_TIPO") 													 ,GetSx3Cache("B1_TIPO","X3_TAMANHO") 													  ,GetSx3Cache("B1_TIPO","X3_DECIMAL") 													,GetSx3Cache("B1_TIPO"	,"X3_PICTURE") 													 ,GetSx3Cache("B1_TIPO","X3_DESCRIC")	 												 ,GetSx3Cache("B1_TIPO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR040"																					,GetSx3Cache("B1_GRUPO","X3_TIPO") 													,GetSx3Cache("B1_GRUPO","X3_TAMANHO") 													 ,GetSx3Cache("B1_GRUPO","X3_DECIMAL") 												,GetSx3Cache("B1_GRUPO"	,"X3_PICTURE") 													,GetSx3Cache("B1_GRUPO","X3_DESCRIC")	 												,GetSx3Cache("B1_GRUPO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR050"																					,GetSx3Cache("B1_PICM","X3_TIPO") 													 ,GetSx3Cache("B1_PICM","X3_TAMANHO") 													  ,GetSx3Cache("B1_PICM","X3_DECIMAL") 													,GetSx3Cache("B1_PICM"	,"X3_PICTURE") 													 ,GetSx3Cache("B1_PICM","X3_DESCRIC")	 												 ,GetSx3Cache("B1_PICM","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR060"																					,GetSx3Cache("B1_IPI","X3_TIPO") 													  ,GetSx3Cache("B1_IPI","X3_TAMANHO") 													  	,GetSx3Cache("B1_IPI","X3_DECIMAL") 													 ,GetSx3Cache("B1_IPI"	,"X3_PICTURE") 													  ,GetSx3Cache("B1_IPI","X3_DESCRIC")	 												  ,GetSx3Cache("B1_IPI","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR070"																					,GetSx3Cache("B1_ORIGEM","X3_TIPO") 												,GetSx3Cache("B1_ORIGEM","X3_TAMANHO") 													,GetSx3Cache("B1_ORIGEM","X3_DECIMAL") 											,GetSx3Cache("B1_ORIGEM"	,"X3_PICTURE") 												,GetSx3Cache("B1_ORIGEM","X3_DESCRIC")	 											,GetSx3Cache("B1_ORIGEM","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR080"																					,GetSx3Cache("B1_PPB10","X3_TIPO") 													,GetSx3Cache("B1_PPB10","X3_TAMANHO") 													 ,GetSx3Cache("B1_PPB10","X3_DECIMAL") 												,GetSx3Cache("B1_PPB10"	,"X3_PICTURE") 													,GetSx3Cache("B1_PPB10","X3_DESCRIC")	 												,GetSx3Cache("B1_PPB10","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR090"																					,GetSx3Cache("B1_PPB11","X3_TIPO") 													,GetSx3Cache("B1_PPB11","X3_TAMANHO") 													 ,GetSx3Cache("B1_PPB11","X3_DECIMAL") 												,GetSx3Cache("B1_PPB11"	,"X3_PICTURE") 													,GetSx3Cache("B1_PPB11","X3_DESCRIC")	 												,GetSx3Cache("B1_PPB11","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR100"																					,GetSx3Cache("B1_PPB12","X3_TIPO") 													,GetSx3Cache("B1_PPB12","X3_TAMANHO") 													 ,GetSx3Cache("B1_PPB12","X3_DECIMAL") 												,GetSx3Cache("B1_PPB12"	,"X3_PICTURE") 													,GetSx3Cache("B1_PPB12","X3_DESCRIC")	 												,GetSx3Cache("B1_PPB12","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR110"																					,GetSx3Cache("B1_PPB13","X3_TIPO") 													,GetSx3Cache("B1_PPB13","X3_TAMANHO") 													 ,GetSx3Cache("B1_PPB13","X3_DECIMAL") 												,GetSx3Cache("B1_PPB13"	,"X3_PICTURE") 													,GetSx3Cache("B1_PPB13","X3_DESCRIC")	 												,GetSx3Cache("B1_PPB13","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR120"																					,GetSx3Cache("B1_PPB14","X3_TIPO") 													,GetSx3Cache("B1_PPB14","X3_TAMANHO") 													 ,GetSx3Cache("B1_PPB14","X3_DECIMAL") 												,GetSx3Cache("B1_PPB14"	,"X3_PICTURE") 													,GetSx3Cache("B1_PPB14","X3_DESCRIC")	 												,GetSx3Cache("B1_PPB14","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

// Abaixo, apenas para documentar o texto das opçoes no Browse
AADD(aDic15DicionarioDetalhe,{		NIL 								,""  																				,"B1PPB10"					                 	,"C" 																																											,050     									     										     													 ,000																																													 ,""																																																	,"PARAMETRO PPB Posição"  																										,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03A2"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(aDic15DicionarioDetalhe,{		NIL 								,""  																				,"B1PPB12"					                 	,"C" 																																											,050     									     										     													 ,000																																													 ,""																																																	,"PARAMETRO PPB Modelo"																													,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03A2"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(aDic15DicionarioDetalhe,{		NIL 								,""  																				,"B1PPB13"					                 	,"C" 																																											,050     									     										     													 ,000																																													 ,""																																																	,"PARAMETRO PPB Classe"  																											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03A2"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 


// Abaixo campos para MODELO 4

*/


/*
tipo:
1 – entrada;
2 – saída;
3 – cancelada;
4 – inutilizada;
5 – denegada.
*/


/////////////// Gera tabela temporaria			////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun220CriaTemporarios(aDic15DicionarioDetalhe) }, ,"Geração de area de trabalho " + substr(cUsuario,7,15) )	


/////////////// Gera Query			////////////////////////////////////////////////////////////////////////////////
FwMsgRun(NIL, {|oSay| FunSD1A_Seleciona(oSay)}, "Processing", "Nota Fiscal Entrada...")
FwMsgRun(NIL, {|oSay| FunSD2A_Seleciona(oSay)}, "Processing", "Nota Fiscal Saida...")


/////////////// TRATAMENTO PARA NOTAS DE ENTRADA
	// REGRAS PARA TIPO 3  INUTILIZADA                                                    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
	// FT_OBSERV = NF CANCELADA                   
	// FT_CHVNFE = DEVE ESTAR VAZIO
	// FT_DTCANC = DEVE TER CONTEUDO

	// REGRAS PARA TIPO 2  - Canceladas    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
	// FT_OBSERV = NF CANCELADA                   
	// FT_CHVNFE = DEVE TER CONTEUDO
	// FT_DTCANC = DEVE TER CONTEUDO

FwMsgRun(NIL, {|oSay| FunSD1C_NFE_Excluida(oSay)}, "Processing", "Nota Fiscal.Excluidas..")







/////////////// Apresenta Resultado 			////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| Fun240ExibeResultado(aDic15DicionarioDetalhe) }, , 	"Apresenta Resultado.... " + substr(cUsuario,7,15) )


RestArea( aArea )
Return()










/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////					
					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD1A_Seleciona
WorkView


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD1A_Seleciona(oSay)					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0


cQuery := "	SELECT SD1.R_E_C_N_O_ SD1RECNO , SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_CF , SD1.D1_TIPO,   SD1.D1_COD  , SD1.D1_ITEM, SD1.D1_TES , SD1.D1_GRUPO, SD1.D1_TP,  SD1.D1_LOCAL   , SFT.R_E_C_N_O_ SFTRECNO " 
//  CASE SFT.D1_TIPO "
//       WHEN 'N' THEN 'N-Normal' "
//       WHEN 'C' THEN 'C-Complem.Preco' "
//       WHEN 'I' THEN 'I-Complem.ICMS' "
//       WHEN 'P' THEN 'P-Complem.IPI' "
//       WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
//       WHEN 'B' THEN 'B-Beneficiamento Cliente' "
//  ELSE 'OUTROS' "
//  END D1TIPO  "
cQuery += " FROM " +RetSqlName("SD1")+" SD1 "
// cQuery += " LEFT JOIN "+ RetSqlName("SF1")+" SF1 ON  SF1.F1_DOC+SF1.F1_SERIE+SF1.F1_FORNECE+SF1.F1_LOJA+SF1.F1_EMISSAO = SD1.D1_DOC+SD1.D1_SERIE+SD1.D1_FORNECE+SD1.D1_LOJA+SD1.D1_EMISSAO    AND SF1.D_E_L_E_T_ = ' '    AND SF1.F1_FILIAL='"+xFILIAL("SF1")+"' "
cQuery += " LEFT JOIN "+ RetSqlName("SFT")+" SFT ON  SFT.FT_TIPOMOV + SFT.FT_PRODUTO + SFT.FT_ITEM  + SFT.FT_NFISCAL+SFT.FT_SERIE+SFT.FT_CLIEFOR+SFT.FT_LOJA+SFT.FT_EMISSAO = 'E' + SD1.D1_COD + SD1.D1_ITEM + SD1.D1_DOC+SD1.D1_SERIE+SD1.D1_FORNECE+SD1.D1_LOJA+SD1.D1_EMISSAO    AND SFT.D_E_L_E_T_ = ' '    AND SFT.FT_FILIAL='"+xFILIAL("SFT")+"' "
cQuery += " WHERE  SD1.D_E_L_E_T_  = ' '    AND SD1.D1_FILIAL='"+xFILIAL("SD1")+"'       "
cQuery += " AND SD1.D1_FORMUL ='S' "
cQuery += " AND SD1.D1_DTDIGIT>='"+Dtos(dPPB04A4)+"' "
cQuery += " AND SD1.D1_DTDIGIT<='"+Dtos(dPPB04A5)+"' "
cQuery += " ORDER BY SD1.D1_DTDIGIT"

/*
* cPPB04A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
* cPPB04A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
* cPPB04A2       :=   ""     //  NFE-Grupos de material a ser considerado          
* cPPB04A3       :=   ""     //  NFE-Armazens a ser considerado                    
* dPPB04A4       :=   NIL    //  NFE-Data Inicio Movimento                         
* dPPB04A5       :=   NIL    //  NFE-Data Fim Movimento                            
* cPPB04A6       :=   ""     //  NFE-CFOP a ser considerada                        
 cPPB04A7       :=   ""     //  NFE-TES  a ser considerada                        
* cPPB04A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
* cPPB04A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
* cPPB04AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
* cPPB04AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
* cPPB04AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
* cPPB04AD       :=  	""     //  NFE-Tipos de Nota a ser Considerada
*/

cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SD1', .F., .T.)},"Preparando Base de Dados") 

dBSelectArea('TRB1SD1')
dbGotop()
While !eof()
						If  !Empty(AllTrim(cPPB04AD)) // NFE-Tipos de Nota a ser Considerada
										If ! AllTrim(TRB1SD1->D1_TIPO) $  cPPB04AD  // NFE-Tipos de Nota a ser Considerada
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

									// 		00124701 00083801 00094101
						If  !Empty(AllTrim(cPPB04AC)) // NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
										If TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA $  cPPB04AC  // Fornecedores para desconsiderar					
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						If  !Empty(AllTrim(cPPB04A9)) // NFE-CFOP A SER DESCONSIDERADA    
										If TRB1SD1->D1_CF $  cPPB04A9  		// NFE-CFOP A SER DESCONSIDERADA 				
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				


						// Valida Tipo para DESCONSIDERAR
						If !Empty(cPPB04AA)
									If AllTrim(TRB1SD1->D1_TP) $ AllTrim(cPPB04AA)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Grupos para DESCONSIDERAR
						If !Empty(cPPB04AB)
									If AllTrim(TRB1SD1->D1_GRUPO) $ AllTrim(cPPB04AB)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif

						// Valida CODIGO MATERIAL para CONSIDERAR
						If !Empty(cPPB04A0)
									If ! AllTrim(TRB1SD1->D1_COD) $ AllTrim(cPPB04A0)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif


						// Valida Armazens para PROCESSAMENTO
						If !Empty(cPPB04A3)
									If !AllTrim(TRB1SD1->D1_LOCAL) $ cPPB04A3
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Tipo para Considerar
						If ! Empty(cPPB04A1)
									If ! TRB1SD1->D1_TP $ AllTrim(cPPB04A1)
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Grupos para Considerar
						If !Empty(cPPB04A2)
									If ! TRB1SD1->D1_GRUPO  $ AllTrim(cPPB04A2)
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

											// 		cPPB04A6																				:= Upper(AllTrim(GETMV("MV_PPB04A6")))   		//  - CFOP a ser considerada
						If !Empty(cPPB04A6)
									If !Upper(AllTrim(TRB1SD1->D1_CF)) $  Upper(AllTrim(cPPB04A6))
												dBSelectArea('TRB1SD1')						
												dbSkip()
												loop
									Endif
						Endif

											// 			cPPB04A8																				:= Upper(AllTrim(GETMV("MV_PPB04A8")))   		//  - Fornecedor/Cliente/Loja a ser considerado 
						If !Empty(cPPB04A8)
									If !Upper(AllTrim(TRB1SD1->D1_FORNECE)) + Upper(AllTrim(TRB1SD1->D1_LOJA))  $  Upper(AllTrim(cPPB04A8))
												dBSelectArea('TRB1SD1')						
												dbSkip()
												loop
									Endif
						Endif

						/////////////////////////////////////////////////////////////////////////////////////////////////////////					
						/////////////////////// 	INICIA PROCEDIMENTO DE GRAVAR O REGISTRO  ENTRADA //////////////////////////////
						/////////////////////////////////////////////////////////////////////////////////////////////////////////					
						FunSD1B_GravaRegistro()

						dBSelectArea('TRB1SD1')						
						dbSkip()
Enddo
dBSelectArea('TRB1SD1')
TRB1SD1->(dbCloseArea())
dBSelectArea('cAlias01TMP')
Return()						
						
						
						
						
						

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD1B_GravaRegistro

@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD1B_GravaRegistro()					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0

//					n10RegAceito	:= n10RegAceito + 1
//  			oSay:SetText("Working Aceito : " + StrZero(n10RegAceito, 6)) // ALTERA O TEXTO CORRETO
//     ProcessMessage() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
//					If n10RegAceito > 100
//								exit
//					Endif			


// 	POSICIONA NO REGISTRO DE ENTRADA

dbSelectArea("SFT")
dbGoto(TRB1SD1->SFTRECNO)

dbSelectArea("SD1")
dbGoto(TRB1SD1->SD1RECNO)

cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
cZ9PPBA14	:= "" 	  //  OK-Modelos
cZ9PPBA16	:= "" 	  //  OK-PPB Classe
cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
dZ9PPBA30	:= Nil   //  OK-Data Inicio
dZ9PPBA32	:= NIL   //  OK-Data Fim						
cFTCLASFIS:= ""				// cFTCLASFIS:= ""				// Codigo Situação Tributaria ICMS	
c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado

// Inicia propcesso de Busca para verificar se o codigo posicionado é um PRODUTO INCENTIVADO
If ! Upper(AllTrim(TRB1SD1->D1_TP))  $ " MP "
   FunSZ92ProdIncentivado(SD1->D1_COD)	
Endif

dBSelectArea('cAlias01TMP')
Reclock("cAlias01TMP",.T.)
cAlias01TMP->PPBPAR130							:= "0"			// 0 – entrada

/*
			tipo:
			1 – entrada;
			2 – saída;
			3 – cancelada;
			4 – inutilizada;
			5 – denegada.
			
			
ALTERADO POR VAQUIRIA paratipo:
o 1 – entrada =---->  0
o 2 – saída = =---->  1
o 3 – cancelada = =---->  2
o 4 – inutilizada = =---->  3
o 5 – denegada = =---->  4									
									
									
*/

cAlias01TMP->PPBPRD010     :=  SD1->D1_DOC                     // 												,GetSx3Cache("FT_NFISCAL","X3_TIPO") 													  ,GetSx3Cache("FT_NFISCAL","X3_TAMANHO") 						  ,"Numero Documento"																	
cAlias01TMP->PPBPRD020     :=  SD1->D1_EMISSAO                     // 												,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 				,"Data Emissao"																				
cAlias01TMP->PPBPRD021     :=  SD1->D1_DTDIGIT 
cAlias01TMP->PPBPRD022     :=  SD1->D1_FORNECE+SD1->D1_LOJA 

cAlias01TMP->PPBPRD030     :=  SD1->D1_SERIE                       // 												,GetSx3Cache("FT_SERIE","X3_TIPO") 													,GetSx3Cache("FT_SERIE","X3_TAMANHO") 						,"Serie"																												
cAlias01TMP->PPBPRD040     :=  SFT->FT_CHVNFE                      // 												,GetSx3Cache("F1_CHVNFE","X3_TIPO") 												,GetSx3Cache("F1_CHVNFE","X3_TAMANHO") 					,"Ch. de acesso NFE"																 

//  CASE SFT.D1_TIPO "
//       WHEN 'N' THEN 'N-Normal' "
//       WHEN 'C' THEN 'C-Complem.Preco' "
//       WHEN 'I' THEN 'I-Complem.ICMS' "
//       WHEN 'P' THEN 'P-Complem.IPI' "
//       WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
//       WHEN 'B' THEN 'B-Beneficiamento Cliente' "
//  ELSE 'OUTROS' "
//  END D1TIPO  "


Do Case 
Case AllTrim(SD1->D1_TIPO) = " D"			// D-Devolucao Compra/Cliente' "    = FT_TIPO = D 
					cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A1_NOME")			 //   SA1->A2_NOME                        // 												,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
					cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SD1->D1_FORNECE+SD1->D1_LOJA)       // POSICIONE("SA1",1,XFILIAL("SA1") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A1_CGC")    	// SA1->A2_CGC 	                       // 												,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             										 

Case AllTrim(SD1->D1_TIPO) = "B"  // Entrada para Beneficiamento de Cliente
			  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A1_NOME")			 //   SA1->A2_NOME                        // 												,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
			  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SD1->D1_FORNECE+SD1->D1_LOJA)       																										//POSICIONE("SA1",1,XFILIAL("SA1") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A1_CGC")    	// SA1->A2_CGC 	                       // 												,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             										 
Otherwise
			  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A2_NOME")			 //   SA2->A2_NOME                        // 												,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
			  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SD1->D1_FORNECE+SD1->D1_LOJA)       																										//   POSICIONE("SA2",1,XFILIAL("SA2") + SD1->D1_FORNECE+SD1->D1_LOJA  ,"A2_CGC")    	// SA2->A2_CGC 	                       // 												,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             
EndCase

cAlias01TMP->PPBPRD080     :=  SD1->D1_CF                          // 												,GetSx3Cache("FT_CFOP","X3_TIPO")  														 ,GetSx3Cache("FT_CFOP","X3_TAMANHO")       			,"CFOP"																													
cAlias01TMP->PPBPRD090     :=  SD1->D1_COD	                        // 												,GetSx3Cache("FT_PRODUTO","X3_TIPO")  														,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")      			,"Código do Insumo"																	
cAlias01TMP->PPBPRD100     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_POSIPI")                       // 												,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")   			,"NCM do Insumo"																				

If !Empty(cZ9PPBA12)
			cAlias01TMP->PPBPRD110  :=  cZ9PPBA12
Else			
			cAlias01TMP->PPBPRD110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_DESC")                    // 												,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")     			,"Descrição do Insumo"														
Endif

cAlias01TMP->PPBPRD150     :=  SD1->D1_QUANT                        // 												,GetSx3Cache("D1_QUANT","X3_TIPO")  												,GetSx3Cache("D1_QUANT","X3_TAMANHO")    			,"Quantidade"																							
cAlias01TMP->PPBPRD160     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_UM")                            // 												,GetSx3Cache("B1_UM","X3_TIPO")  															,GetSx3Cache("B1_UM","X3_TAMANHO")       			,"Unidade de Medida"																
cAlias01TMP->PPBPRD170     :=  SD1->D1_TOTAL																							//             ,GetSx3Cache("D1_TOTAL","X3_TIPO")  												,GetSx3Cache("D1_TOTAL","X3_TAMANHO")       ,"Valor Total em R$"
cAlias01TMP->PPBPRD180     :=  SD1->D1_IPI                         // 												,GetSx3Cache("D1_IPI","X3_TIPO")  														,GetSx3Cache("D1_IPI","X3_TAMANHO")      			,"ALÍQ IP"																										
cAlias01TMP->PPBPRD190     :=  SD1->D1_VALIPI                     // 												,GetSx3Cache("D1_VALIPI","X3_TIPO")  											,GetSx3Cache("D1_VALIPI","X3_TAMANHO")   			,"Valor do IPI em R$ "														
cAlias01TMP->PPBPAR260     :=  cZ9PPBA14	 	  //  OK-Modelos
cAlias01TMP->PPBPAR250     :=  cZ9PPBA20	 	  //  OK-Portaria PPB

MsUnlock()

// Implementa sequencia dos registros
dBSelectArea('cAlias01TMP')
Reclock("cAlias01TMP",.F.)
cAlias01TMP->PPBPIDREG     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"ID DO REGISTRO"																			
cAlias01TMP->PPBPIDSEQ     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"SEQUENCIA DO REGISTRO"												
MsUnlock()

Return()						










////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD2A_Seleciona
NOTA FISCAL DE SAIDA


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD2A_Seleciona(oSay)					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0


cQuery := "	SELECT SD2.R_E_C_N_O_ SD2RECNO , SD2.D2_CLIENTE,SD2.D2_LOJA , SD2.D2_CF , SD2.D2_TIPO,   SD2.D2_COD  , SD2.D2_ITEM, SD2.D2_TES , SD2.D2_GRUPO, SD2.D2_TP,  SD2.D2_LOCAL   , SFT.R_E_C_N_O_ SFTRECNO " 

/*
SD2.D2_TIPO "
WHEN 'N' THEN 'N-Normal' "
WHEN 'C' THEN 'C-Complem.Preco' "
WHEN 'I' THEN 'I-Complem.ICMS' "
WHEN 'P' THEN 'P-Complem.IPI' "
WHEN 'D' THEN 'D-Devolucao Compra' "
WHEN 'B' THEN 'B-Utiliza Fornecedor' "
*/

cQuery += " FROM " +RetSqlName("SD2")+" SD2 "
// cQuery += " LEFT JOIN "+ RetSqlName("SF2")+" SF2 ON  SF2.F2_DOC+SF2.F2_SERIE+SF2.F2_FORNECE+SF2.F2_LOJA+SF2.F2_EMISSAO = SD2.D2_DOC+SD2.D2_SERIE+SD2.D2_CLIENTE+SD2.D2_LOJA+SD2.D2_EMISSAO    AND SF2.D_E_L_E_T_ = ' '    AND SF2.F2_FILIAL='"+xFILIAL("SF2")+"' "
cQuery += " LEFT JOIN "+ RetSqlName("SFT")+" SFT ON  SFT.FT_TIPOMOV + SFT.FT_PRODUTO + SFT.FT_ITEM  + SFT.FT_NFISCAL+SFT.FT_SERIE+SFT.FT_CLIEFOR+SFT.FT_LOJA+SFT.FT_EMISSAO = 'S' + SD2.D2_COD + SD2.D2_ITEM + SD2.D2_DOC+SD2.D2_SERIE+SD2.D2_CLIENTE+SD2.D2_LOJA+SD2.D2_EMISSAO    AND SFT.D_E_L_E_T_ = ' '    AND SFT.FT_FILIAL='"+xFILIAL("SFT")+"' "
cQuery += " WHERE  SD2.D_E_L_E_T_  = ' '    AND SD2.D2_FILIAL='"+xFILIAL("SD2")+"'       "
cQuery += " AND SD2.D2_EMISSAO>='"+Dtos(dPPB04B4)+"' "
cQuery += " AND SD2.D2_EMISSAO<='"+Dtos(dPPB04B5)+"' "
cQuery += " ORDER BY SD2.D2_EMISSAO"

/*
* cPPB04B0			    :=   ""     //  NFE-Codigos de material a ser considerado           
* cPPB04B1			    :=   ""     //  NFE-Tipos de material a ser considerado           
* cPPB04B2       :=   ""     //  NFE-Grupos de material a ser considerado          
* cPPB04B3       :=   ""     //  NFE-Armazens a ser considerado                    
* dPPB04B4       :=   NIL    //  NFE-Data Inicio Movimento                         
* dPPB04B5       :=   NIL    //  NFE-Data Fim Movimento                            
* cPPB04B6       :=   ""     //  NFE-CFOP a ser considerada                        
 cPPB04B7       :=   ""     //  NFE-TES  a ser considerada                        
* cPPB04B8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
* cPPB04B9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
* cPPB04BA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
* cPPB04BB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
* cPPB04BC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
* cPPB04BD       :=  	""     //  NFE-Tipos de Nota a ser Considerada
*/

cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SD2', .F., .T.)},"Preparando Base de Dados") 

dBSelectArea('TRB1SD2')
dbGotop()
While !eof()
						If  !Empty(AllTrim(cPPB04BD)) // NFE-Tipos de Nota a ser Considerada
										If ! AllTrim(TRB1SD2->D2_TIPO) $  cPPB04BD  // NFE-Tipos de Nota a ser Considerada
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				

									// 		00124701 00083801 00094101
						If  !Empty(AllTrim(cPPB04BC)) // NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
										If TRB1SD2->D2_CLIENTE+TRB1SD2->D2_LOJA $  cPPB04BC  // Fornecedores para desconsiderar					
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				

						If  !Empty(AllTrim(cPPB04B9)) // NFE-CFOP A SER DESCONSIDERADA    
										If TRB1SD2->D2_CF $  cPPB04B9  		// NFE-CFOP A SER DESCONSIDERADA 				
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				


						// Valida Tipo para DESCONSIDERAR
						If !Empty(cPPB04BA)
									If AllTrim(TRB1SD2->D2_TP) $ AllTrim(cPPB04BA)
												dBSelectArea('TRB1SD2')
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Grupos para DESCONSIDERAR
						If !Empty(cPPB04BB)
									If AllTrim(TRB1SD2->D2_GRUPO) $ AllTrim(cPPB04BB)
												dBSelectArea('TRB1SD2')
												dbSkip()
												Loop
									Endif
						Endif

						// Valida CODIGO MATERIAL para CONSIDERAR
						If !Empty(cPPB04B0)
									If ! AllTrim(TRB1SD2->D2_COD) $ AllTrim(cPPB04B0)
												dBSelectArea('TRB1SD2')
												dbSkip()
												Loop
									Endif
						Endif


						// Valida Armazens para PROCESSAMENTO
						If !Empty(cPPB04B3)
									If !AllTrim(TRB1SD2->D2_LOCAL) $ cPPB04B3
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Tipo para Considerar
						If ! Empty(cPPB04B1)
									If ! TRB1SD2->D2_TP $ AllTrim(cPPB04B1)
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Grupos para Considerar
						If !Empty(cPPB04B2)
									If ! TRB1SD2->D2_GRUPO  $ AllTrim(cPPB04B2)
													dBSelectArea('TRB1SD2')
													dbSkip()
													Loop
										Endif
						Endif				

											// 		cPPB04B6																				:= Upper(AllTrim(GETMV("MV_PPB04A6")))   		//  - CFOP a ser considerada
						If !Empty(cPPB04B6)
									If !Upper(AllTrim(TRB1SD2->D2_CF)) $  Upper(AllTrim(cPPB04B6))
												dBSelectArea('TRB1SD2')						
												dbSkip()
												loop
									Endif
						Endif

											// 			cPPB04B8																				:= Upper(AllTrim(GETMV("MV_PPB04A8")))   		//  - Fornecedor/Cliente/Loja a ser considerado 
						If !Empty(cPPB04B8)
									If !Upper(AllTrim(TRB1SD2->D2_CLIENTE)) + Upper(AllTrim(TRB1SD2->D2_LOJA))  $  Upper(AllTrim(cPPB04B8))
												dBSelectArea('TRB1SD2')						
												dbSkip()
												loop
									Endif
						Endif

						FunSD2B_GravaRegistro()	
						
						dBSelectArea('TRB1SD2')						
						dbSkip()
Enddo
dBSelectArea('TRB1SD2')
TRB1SD2->(dbCloseArea())
dBSelectArea('cAlias01TMP')
Return()						
						









/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD2B_GravaRegistro
NOTA FISCAL DE SAIDA


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD2B_GravaRegistro()					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0

/////////////////////////////////////////////////////////////////////////////////////////////////////////					
/////////////////////// 	INICIA PROCEDIMENTO DE GRAVAR O REGISTRO  ENTRADA //////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////					

//					n10RegAceito	:= n10RegAceito + 1
//  			oSay:SetText("Working Aceito : " + StrZero(n10RegAceito, 6)) // ALTERA O TEXTO CORRETO
//     ProcessMessage() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
//					If n10RegAceito > 100
//								exit
//					Endif			


	// 	POSICIONA NO REGISTRO DE ENTRADA

	dbSelectArea("SFT")
	dbGoto(TRB1SD2->SFTRECNO)

	dbSelectArea("SD2")
	dbGoto(TRB1SD2->SD2RECNO)

	cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
	cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
	cZ9PPBA14	:= "" 	  //  OK-Modelos
	cZ9PPBA16	:= "" 	  //  OK-PPB Classe
	cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
	cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
	cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
	dZ9PPBA30	:= Nil   //  OK-Data Inicio
	dZ9PPBA32	:= NIL   //  OK-Data Fim						
	cFTCLASFIS:= ""				// cFTCLASFIS:= ""				// Codigo Situação Tributaria ICMS	
	c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado

	// Inicia propcesso de Busca para verificar se o codigo posicionado é um PRODUTO INCENTIVADO
	If ! Upper(AllTrim(TRB1SD2->D2_TP))  $ " MP "
	   FunSZ92ProdIncentivado(SD2->D2_COD)	
	Endif

	dBSelectArea('cAlias01TMP')
	Reclock("cAlias01TMP",.T.)
	cAlias01TMP->PPBPAR130							:= "1"			// 1 – Saida

	/*
				tipo:
				1 – entrada;
				2 – saída;
				3 – cancelada;
				4 – inutilizada;
				5 – denegada.
				
				
ALTERADO POR VAQUIRIA paratipo:
o 1 – entrada =---->  0
o 2 – saída = =---->  1
o 3 – cancelada = =---->  2
o 4 – inutilizada = =---->  3
o 5 – denegada = =---->  4									
									
									
*/

cAlias01TMP->PPBPRD010     :=  SD2->D2_DOC                     // 												,GetSx3Cache("FT_NFISCAL","X3_TIPO") 													  ,GetSx3Cache("FT_NFISCAL","X3_TAMANHO") 						  ,"Numero Documento"																	
cAlias01TMP->PPBPRD020     :=  SD2->D2_EMISSAO                     // 												,GetSx3Cache("D2_EMISSAO","X3_TIPO") 											,GetSx3Cache("D2_EMISSAO","X3_TAMANHO") 				,"Data Emissao"																				
cAlias01TMP->PPBPRD021     :=  SD2->D2_EMISSAO 
cAlias01TMP->PPBPRD022     :=  SD2->D2_CLIENTE+SD2->D2_LOJA 
cAlias01TMP->PPBPRD030     :=  SD2->D2_SERIE                       // 												,GetSx3Cache("FT_SERIE","X3_TIPO") 													,GetSx3Cache("FT_SERIE","X3_TAMANHO") 						,"Serie"																												
cAlias01TMP->PPBPRD040     :=  SFT->FT_CHVNFE                      // 												,GetSx3Cache("F2_CHVNFE","X3_TIPO") 												,GetSx3Cache("F2_CHVNFE","X3_TAMANHO") 					,"Ch. de acesso NFE"																 


/*
SD2.D2_TIPO "
WHEN 'N' THEN 'N-Normal' "
WHEN 'C' THEN 'C-Complem.Preco' "
WHEN 'I' THEN 'I-Complem.ICMS' "
WHEN 'P' THEN 'P-Complem.IPI' "
WHEN 'D' THEN 'D-Devolucao Compra' "
WHEN 'B' THEN 'B-Utiliza Fornecedor' "
*/

	Do Case 
	Case AllTrim(SD2->D2_TIPO) = " D"			// 'D' THEN 'D-Devolucao Compra' "
						cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A2_NOME")			 // 				,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
						cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SD2->D2_CLIENTE+SD2->D2_LOJA )       // POSICIONE("SA2",1,XFILIAL("SA2") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A2_CGC")    	// 				,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             										 
	Case AllTrim(SD2->D2_TIPO) = "B"  // B-Utiliza Fornecedor' "
				  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A2_NOME")			 //  			,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
				  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SD2->D2_CLIENTE+SD2->D2_LOJA )       // POSICIONE("SA2",1,XFILIAL("SA2") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A2_CGC")    	// 			 ,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             										 

	Otherwise
				  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A1_NOME")			 //  		 FunCGC_CNPJ("SA1",SD2->D2_CLIENTE+SD2->D2_LOJA )       //  POSICIONE("SA1",1,XFILIAL("SA1") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A1_NOME")			 //  			,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
				  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SD2->D2_CLIENTE+SD2->D2_LOJA )       // POSICIONE("SA1",1,XFILIAL("SA1") + SD2->D2_CLIENTE+SD2->D2_LOJA  ,"A1_CGC")    	// 			 ,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             										 
	EndCase

	cAlias01TMP->PPBPRD080     :=  SD2->D2_CF                          // 												,GetSx3Cache("FT_CFOP","X3_TIPO")  														 ,GetSx3Cache("FT_CFOP","X3_TAMANHO")       			,"CFOP"																													
	cAlias01TMP->PPBPRD090     :=  SD2->D2_COD	                        // 												,GetSx3Cache("FT_PRODUTO","X3_TIPO")  														,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")      			,"Código do Insumo"																	
	cAlias01TMP->PPBPRD100     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD2->D2_COD  ,"B1_POSIPI")                       // 												,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")   			,"NCM do Insumo"																				


//						cAlias01TMP->PPBPRD110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD2->D2_COD  ,"B1_DESC")                    // 												,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")     			,"Descrição do Insumo"														
If !Empty(cZ9PPBA12)
			cAlias01TMP->PPBPRD110  :=  cZ9PPBA12
Else			
			cAlias01TMP->PPBPRD110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD2->D2_COD  ,"B1_DESC")                    // 												,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")     			,"Descrição do Insumo"														
Endif

cAlias01TMP->PPBPRD150     :=  SD2->D2_QUANT                        // 												,GetSx3Cache("D2_QUANT","X3_TIPO")  												,GetSx3Cache("D2_QUANT","X3_TAMANHO")    			,"Quantidade"																							
cAlias01TMP->PPBPRD160     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD2->D2_COD  ,"B1_UM")                            // 												,GetSx3Cache("B1_UM","X3_TIPO")  															,GetSx3Cache("B1_UM","X3_TAMANHO")       			,"Unidade de Medida"																
cAlias01TMP->PPBPRD170     :=  SD2->D2_TOTAL																							//             ,GetSx3Cache("D2_TOTAL","X3_TIPO")  												,GetSx3Cache("D2_TOTAL","X3_TAMANHO")       ,"Valor Total em R$"
cAlias01TMP->PPBPRD180     :=  SD2->D2_IPI                         // 												,GetSx3Cache("D2_IPI","X3_TIPO")  														,GetSx3Cache("D2_IPI","X3_TAMANHO")      			,"ALÍQ IP"																										
cAlias01TMP->PPBPRD190     :=  SD2->D2_VALIPI                     // 												,GetSx3Cache("D2_VALIPI","X3_TIPO")  											,GetSx3Cache("D2_VALIPI","X3_TAMANHO")   			,"Valor do IPI em R$ "														
cAlias01TMP->PPBPAR260     :=  cZ9PPBA14	 	  //  OK-Modelos
cAlias01TMP->PPBPAR250     :=  cZ9PPBA20	 	  //  OK-Portaria PPB

MsUnlock()

// Implementa sequencia dos registros
dBSelectArea('cAlias01TMP')
Reclock("cAlias01TMP",.F.)
cAlias01TMP->PPBPIDREG     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"ID DO REGISTRO"																			
cAlias01TMP->PPBPIDSEQ     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"SEQUENCIA DO REGISTRO"												
MsUnlock()

Return()						

					























					
					
			

//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkView - Cria tabela temporaria para uso da interface principal
          
@param: Nil
@author    Prima projetos
@version   1.1
@since     29/09/2017
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun220CriaTemporarios(aDic15DicionarioDetalhe)


Local aCampos 							:= {}
Local cAlias  							:= ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno							:= {}
Local Lk1Next 							:= 0

For Lk1Next := 1 To Len(aDic15DicionarioDetalhe)
				//             01-Nome do Campo           ,02-Tipo Campo              ,03-Tamanho campo    							,04-Decimais Campo
				AADD(aCampos, {aDic15DicionarioDetalhe[Lk1Next][03] ,aDic15DicionarioDetalhe[Lk1Next][04] ,aDic15DicionarioDetalhe[Lk1Next][05]	,aDic15DicionarioDetalhe[Lk1Next][06] })	

		// 	 	MsgBox(aDataParamBox[Lk1Next][03]  + " ---  " + aDataParamBox[Lk1Next][04])


Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
cNomeTabelatemp		:= cNomeArq
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF

DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAlias01TMP")
DBSelectArea("cAlias01TMP")
cChave := "DTOS(PPBPRD021)+ PPBPAR130 + PPBPRD022 + PPBPRD010"    //        PPBPIDREG"						// Data Entrada / TIPO E/S / Clie/For Loja / Documento
cAlias01TMP->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil














//-------------------------------------------------------------------
/*{Protheus.doc} Fun240ExibeResultado
Exibe resultado de saldos 


@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function Fun240ExibeResultado(aDic15DicionarioDetalhe)


// ANALIASAR FWMsExcel
// FWFilter		Descrição.  Fornece um objeto que permite a inclusão, exclusão e execução de filtros nas rotinas

Local aCampos
Local nCont := 0
Local aCampos			:= {}
Local oBrowse
Local cChave := ""
Local	aIdentifica														:= {"R209_EMPC","R210_FILC","R211_FILN"}
Local	aAmb007ARQTRF_ViewCampos	:= {}

Private aCols		:= {}
Private aRotina		:= MenuDef()
Private aFieFilter := {}
	


DBSelectArea("cAlias01TMP")		
dbGotop()
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cAlias01TMP")		

oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()

oBrowse:SetUseFilter(.T.)
oBrowse:SetDBFFilter(.T.)
oBrowse:SetFieldFilter(aFieFilter)

aAmb007ARQTRF_ViewCampos := { "PPBPAR130","PPBPRD010","PPBPRD020","PPBPRD030","PPBPRD040","PPBPRD050","PPBPRD060","PPBPRD080","PPBPRD090","PPBPRD100","PPBPRD110","PPBPAR260","PPBPAR250" ,"PPBPRD150"	,"PPBPRD160"	,"PPBPRD170"	,"PPBPRD180"	,"PPBPRD190"	,    "PPBPAR005"  ,"MV_PPB04A1"	,"MV_PPB04A2"	,"MV_PPB04A3"	,"MV_PPB04A4"	,"MV_PPB04A5"	,"MV_PPB04A6"	,"MV_PPB04A7"	,"MV_PPB04A8"	,"MV_PPB04A9"	,"MV_PPB04B1"	,"MV_PPB04B2"	,"MV_PPB04B3"	,"MV_PPB04B4"	,"MV_PPB04B5"	,"MV_PPB04B6"	,"MV_PPB04B7"	,"MV_PPB04B8"	,"MV_PPB04B9"	    }  ///   "PPBPAR250","PPBPRD150","PPBPRD160","PPBPRD170","PPBPRD180","PPBPRD190"       } 











// Carrega campos padrão
For nProc1Run := 1 To Len(aAmb007ARQTRF_ViewCampos)
    // Entra em segundo loop para localizar campo do lop superior  
    For Lk1Next := 1 To Len(aDic15DicionarioDetalhe)
        If aDic15DicionarioDetalhe[Lk1Next][03] = aAmb007ARQTRF_ViewCampos[nProc1Run]
											// 																	Titulo da coluna																																																																																																																																												,Code-Block de carga dos dados																																					,Tipo de dados																										,Picture																												,2=Direita																																					,Tamanho																												, Decimal																												,Permite Editar		,apos edição													,exibe imagem		,duplo clique												,edição (ReadVar)			,clique no header		,detalhes do Browse						,Opções de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						
//oBrowse:AddColumn({IIF(aPar010Sys[aScan( aPar010Sys,{|x|x[1]=="SYS1025"})][03]= .T.,aDic15DicionarioDetalhe[Lk1Next][03]+"-"+aDic15DicionarioDetalhe[Lk1Next][08] ,aDic15DicionarioDetalhe[Lk1Next][08])						,	&("{|| cAlias01TMP->" + aDic15DicionarioDetalhe[Lk1Next][03]  +"}")								,aDic15DicionarioDetalhe[Lk1Next][04] 	 										,aDic15DicionarioDetalhe[Lk1Next][07]								,IIF(aDic15DicionarioDetalhe[Lk1Next][04]="C",1,2)								,aDic15DicionarioDetalhe[Lk1Next][05]									,aDic15DicionarioDetalhe[Lk1Next][06]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												
//							oBrowse:AddColumn({aDic15DicionarioDetalhe[Lk1Next][17]													,	&("{|| cAlias01TMP->" + aDic15DicionarioDetalhe[Lk1Next][03]  +"}")								,aDic15DicionarioDetalhe[Lk1Next][13] 	 										,aDic15DicionarioDetalhe[Lk1Next][16]								,IIF(aDic15DicionarioDetalhe[Lk1Next][13]="C",1,2)								,aDic15DicionarioDetalhe[Lk1Next][14]									,aDic15DicionarioDetalhe[Lk1Next][15]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T., aDic15DicionarioDetalhe[Lk1Next][20]	} )		

oBrowse:AddColumn({aDic15DicionarioDetalhe[Lk1Next][08]						,	&("{|| cAlias01TMP->" + aDic15DicionarioDetalhe[Lk1Next][03]  +"}")								,aDic15DicionarioDetalhe[Lk1Next][04] 	 										,aDic15DicionarioDetalhe[Lk1Next][07]								,IIF(aDic15DicionarioDetalhe[Lk1Next][04]="C",1,2)								,aDic15DicionarioDetalhe[Lk1Next][05]									,aDic15DicionarioDetalhe[Lk1Next][06]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												



											Exit
        Endif
    Next lk        
Next nProc1Run


/*
// Tratamento de MRG_A00258 - Exibe a identificação da Empresa/Filial no resultado do processo
If Upper(aPRIA100_MasterRegras[aScan(aPRIA100_MasterRegras,{|x|x[1] == "MRG_A00258"})][02] ) = "2" 	// 2=Exibir a direita
			For nProc1Run := 1 To Len(aIdentifica)
   				// Entra em segundo loop para localizar campo do lop superior  
   				For Lk1Next := 1 To Len(aDic15DicionarioDetalhe)
      					If aDic15DicionarioDetalhe[Lk1Next][03] = aIdentifica[nProc1Run]
														// 																	Titulo da coluna																																																																																																																																												,Code-Block de carga dos dados																																					,Tipo de dados																										,Picture																												,2=Direita																																					,Tamanho																												, Decimal																												,Permite Editar		,apos edição													,exibe imagem		,duplo clique												,edição (ReadVar)			,clique no header		,detalhes do Browse						,Opções de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						
														oBrowse:AddColumn({IIF(aPar010Sys[aScan( aPar010Sys,{|x|x[1]=="SYS1025"})][03]= .T.,aDic15DicionarioDetalhe[Lk1Next][03]+"-"+aDic15DicionarioDetalhe[Lk1Next][08] ,aDic15DicionarioDetalhe[Lk1Next][08])						,	&("{|| cAlias01TMP->" + aDic15DicionarioDetalhe[Lk1Next][03]  +"}")								,aDic15DicionarioDetalhe[Lk1Next][04] 	 										,aDic15DicionarioDetalhe[Lk1Next][07]								,IIF(aDic15DicionarioDetalhe[Lk1Next][04]="C",1,2)								,aDic15DicionarioDetalhe[Lk1Next][05]									,aDic15DicionarioDetalhe[Lk1Next][06]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												
														Exit
        			Endif
    			Next lk        
			Next nProc1Run
Endif			
*/
oBrowse:Activate()

dBSelectArea('cAlias01TMP')
cAlias01TMP->(dbCloseArea())

IF TCCanOpen(cNomeTabelatemp)
	TCDelFile(cNomeTabelatemp)
Endif

dbSelectArea("SA1")
Return

























//------------------------------------------------------------------------------------------
/* {Protheus.doc} CMenuDef
Menu Funcional

@author    Paulo Melo Prima
@version   1.00
@since     20/12/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE""										ACTION 'U_PPB005AB()'			OPERATION 5 ACCESS 0	
Return aRotina









Static Function FunSZ91Produto(cPar01Insumo)

// Retorna Produto incentivado para o qual será usado o insumo 

Local cQuery1 :=	""


cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
cZ9PPBA14	:= "" 	  //  OK-Modelos
cZ9PPBA16	:= "" 	  //  OK-PPB Classe
cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
dZ9PPBA30	:= Nil   //  OK-Data Inicio
dZ9PPBA32	:= NIL   //  OK-Data Fim						
c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado
c102PosIpiFormatado	:= ""

dBSelectArea('SZQ')
dbSetOrder(2)		// iNDICES DE INSUMOS
dbGotop()
dbSeek(xFilial("SZQ") + cPar01Insumo)
While !eof()
						If Upper(AllTrim(SZQ->ZQ_COMP)) <> Upper(AllTrim(cPar01Insumo))
									exit
						Endif

						// Trata as ocorrencias do CODIGO. Não permite incluir um CODIGO ja existente
						c102PosIpiFormatado	:= POSICIONE("SB1",1,XFILIAL("SB1") + SZQ->ZQ_PCOD  ,"B1_POSIPI") 	  //  NCM do Produto Incentivado
						c102PosIpiFormatado	:= Transform(c102PosIpiFormatado,"@R 9999.99.99") 
						If ! Upper(AllTrim(c102PosIpiFormatado))  $  Upper(AllTrim(c100PPBPRD140))
									If Empty(c100PPBPRD140)
												c100PPBPRD140	:= c102PosIpiFormatado 	  //  NCM do Produto Incentivado
									Else
												c100PPBPRD140	:= c100PPBPRD140 		+ " | " +     c102PosIpiFormatado	  //  NCM do Produto Incentivado
									Endif
						Endif



						If ! Upper(AllTrim(SZQ->ZQ_PCOD))  $  Upper(AllTrim(cZ9PPBA10))
									If Empty(cZ9PPBA10)
												cZ9PPBA10					:= AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado
									Else
												cZ9PPBA10					:= cZ9PPBA10 						+ " | " +  			AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado						
									Endif
						Endif

				

						// Trata as ocorrencias do CODIGO CLASSE . Não permite incluir um CODIGO ja existente
						If ! Upper(AllTrim(SZQ->ZQ_PPBA16))  $  Upper(AllTrim(cZ9PPBA16))
									cZ9PPBA16	:= cZ9PPBA16 + Upper(AllTrim(SZQ->ZQ_PPBA16))
									If Empty(cZ9PPBA18)
												cZ9PPBA18	:= Upper(AllTrim(POSICIONE("SX5",1,xFILIAL("SX5")+"70" + SZQ->ZQ_PPBA16,"X5_DESCRI") ))  //  Classe Descrição
									Else
												cZ9PPBA18	:= cZ9PPBA18 + " | " +  Upper(AllTrim(POSICIONE("SX5",1,xFILIAL("SX5")+"70" + SZQ->ZQ_PPBA16,"X5_DESCRI") ))	  //  OK-Códigos Produto Incentivado						
								Endif
  				Endif

									
//						If Empty(cZ9PPBA10)
//									cZ9PPBA10	:= AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado
//						Else
//									cZ9PPBA10	:= cZ9PPBA10 + " | " +  AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado						
//						Endif
  						dBSelectArea('SZQ')									
  						dbSkip()
Enddo						

Return()									


















Static Function FunSZ92ProdIncentivado(cPar01PPBA10)

// Retorna Produto incentivado 

Local cQuery1 :=	""


cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
cZ9PPBA14	:= "" 	  //  OK-Modelos
cZ9PPBA16	:= "" 	  //  OK-PPB Classe
cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
dZ9PPBA30	:= Nil   //  OK-Data Inicio
dZ9PPBA32	:= NIL   //  OK-Data Fim						
c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado


cQuery1 :=" SELECT SZ9.Z9_PPBA10,  SZ9.Z9_PPBA12 ,          SZ9.Z9_PPBA14, SZ9.Z9_PPBA16, SZ9.Z9_PPBA20, SZ9.Z9_PPBA22,  SZ9.Z9_PPBA26,  SZ9.Z9_PPBA30, SZ9.Z9_PPBA32   "
cQuery1 := cQuery1 + "  FROM "
cQuery1 := cQuery1 + RetSqlName("SZ9") + " SZ9 "
cQuery1 := cQuery1 + "  WHERE   SZ9.Z9_FILIAL = '" +XFILIAL("SZ9") + "'  "
cQuery1 := cQuery1 + "  AND   SZ9.D_E_L_E_T_ <>'*' "
cQuery1 := cQuery1 + "  AND   SZ9.Z9_PPBA10 ='"   + cPar01PPBA10 + "' "


cQuery1 += " ORDER BY SZ9.Z9_PPBA10 "
cQuery1:=ChangeQuery(cQuery1)
TCQUERY cQuery1 ALIAS cQuery1 NEW

dBSelectArea('cQuery1')
dbGotop()
While !eof()
						cZ9PPBA10	:= cQuery1->Z9_PPBA10 	  //  OK-Códigos Produto Incentivado
						cZ9PPBA12	:= Upper(AllTrim(cQuery1->Z9_PPBA12))    // Descrição Produto Incentivado conforme Portaria
						cZ9PPBA14	:= Upper(AllTrim(cQuery1->Z9_PPBA14)) 	  //  OK-Modelos
						cZ9PPBA16	:= Upper(AllTrim(cQuery1->Z9_PPBA16)) 	  //  OK-PPB Classe
						cZ9PPBA20	:= Upper(AllTrim(cQuery1->Z9_PPBA20)) 	  //  OK-Portaria PPB
						cZ9PPBA22	:= Upper(AllTrim(cQuery1->Z9_PPBA22)) 	  //  OK-Codigo insumo exigido
						cZ9PPBA26	:= Upper(AllTrim(cQuery1->Z9_PPBA26)) 	  //  OK-Código do  Serviço
						dZ9PPBA30	:= Stod(cQuery1->Z9_PPBA30)   //  OK-Data Inicio
						dZ9PPBA32	:= Stod(cQuery1->Z9_PPBA32)   //  OK-Data Fim						
						exit
Enddo
cQuery1->(dbCloseArea())

//Inicia processo para busca de Fabricante/Distrib e CNPJ Fabricante/Distrib

Return()									

























					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD1C_NFE_Excluida
WorkView


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/09/2017
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD1C_NFE_Excluida()					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.


/////////////// TRATAMENTO PARA NOTAS DE ENTRADA
	// REGRAS PARA TIPO 3  INUTILIZADA                                                    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
	// FT_OBSERV = NF CANCELADA                   
	// FT_CHVNFE = DEVE ESTAR VAZIO
	// FT_DTCANC = DEVE TER CONTEUDO

	// REGRAS PARA TIPO 2  - Canceladas    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
	// FT_OBSERV = NF CANCELADA                   
	// FT_CHVNFE = DEVE TER CONTEUDO
	// FT_DTCANC = DEVE TER CONTEUDO

cQuery := "	SELECT SFT.R_E_C_N_O_ SFTRECNO   " 
// PRIMA MUDAR FORMA cQuery += " SBM.R_E_C_N_O_ SBMRECNO, SF4.R_E_C_N_O_ SF4RECNO  , CT1.R_E_C_N_O_ CT1RECNO , CTT.R_E_C_N_O_ CTTRECNO , SYD.R_E_C_N_O_ SYDRECNO , SX5.R_E_C_N_O_ SX5RECNO , CTH.R_E_C_N_O_ CTHRECNO , CTD.R_E_C_N_O_ CTDRECNO    ,           "
// PRIMA MUDAR FORMA cQuery += " CASE SFT.D1_TIPO "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'N' THEN 'N-Normal' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'C' THEN 'C-Complem.Preco' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'I' THEN 'I-Complem.ICMS' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'P' THEN 'P-Complem.IPI' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'B' THEN 'B-Beneficiamento Cliente' "
// PRIMA MUDAR FORMA cQuery += " ELSE 'OUTROS' "
// PRIMA MUDAR FORMA cQuery += " END D1TIPO  "
cQuery += " FROM " +RetSqlName("SFT")+" SFT "
cQuery += " WHERE  SFT.D_E_L_E_T_  = ' '    AND SFT.FT_FILIAL='"+xFILIAL("SFT")+"'       "
cQuery += " AND SFT.FT_OBSERV = 'NF CANCELADA'  "
// cPar10FT_TIPOMOV	= "E" 
cQuery += " AND SFT.FT_ENTRADA>='"+Dtos(dPPB04A4)+"' "
cQuery += " AND SFT.FT_ENTRADA<='"+Dtos(dPPB04A5)+"' "
cQuery += " ORDER BY FT_ENTRADA"
    
cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SFT', .F., .T.)},"Preparando Base de Dados") 
dBSelectArea('TRB1SFT')
dbGotop()
While !Eof()
						// 	POSICIONA NO REGISTRO DE ENTRADA
						dbSelectArea("SFT")
						dbGoto(TRB1SFT->SFTRECNO)

						cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
						cZ9PPBA12	:= ""    // Descrição Produto Incentivado conforme Portaria
						cZ9PPBA14	:= "" 	  //  OK-Modelos
						cZ9PPBA16	:= "" 	  //  OK-PPB Classe
						cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
						cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
						cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
						dZ9PPBA30	:= Nil   //  OK-Data Inicio
						dZ9PPBA32	:= NIL   //  OK-Data Fim						
						cFTCLASFIS:= ""				// cFTCLASFIS:= ""				// Codigo Situação Tributaria ICMS	
						c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado

						// Inicia propcesso de Busca para verificar se o codigo posicionado é um PRODUTO INCENTIVADO
						If ! POSICIONE("SB1",1,XFILIAL("SB1") + SFT->FT_PRODUTO	  ,"B1_TIPO")   $ " MP "
   						FunSZ92ProdIncentivado(SFT->FT_PRODUTO)	
						Endif


						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.T.)

						Do Case
						Case Upper(AllTrim(SFT->FT_OBSERV)) = "NF CANCELADA" .AND. Empty(SFT->FT_CHVNFE)  .AND. !Empty(SFT->FT_DTCANC)  		
											// Inicio Procedimento para definição de Notas Canceladas e Notas Inutilizadas
											// REGRAS PARA TIPO 3  INUTILIZADA                                                    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
											// FT_OBSERV = NF CANCELADA                   
											// FT_CHVNFE = DEVE ESTAR VAZIO
											// FT_DTCANC = DEVE TER CONTEUDO
									  cAlias01TMP->PPBPAR130							:= "3"			// 3 – Inutilizada		
						Case Upper(AllTrim(SFT->FT_OBSERV)) = "NF CANCELADA" .AND. !Empty(SFT->FT_CHVNFE)  .AND. !Empty(SFT->FT_DTCANC)  		
									  cAlias01TMP->PPBPAR130							:= "2"			// 2 – Cancelada
											// REGRAS PARA TIPO 2  - Canceladas    NOTA EXEMPLO NF 000012209    FOI INUTILIZADA Deforma correta o campo 
											// FT_OBSERV = NF CANCELADA                   
											// FT_CHVNFE = DEVE TER CONTEUDO
											// FT_DTCANC = DEVE TER CONTEUDO
						EndCase					

						cAlias01TMP->PPBPRD010     :=  SFT->FT_NFISCAL
						cAlias01TMP->PPBPRD020     :=  SFT->FT_EMISSAO
						cAlias01TMP->PPBPRD021     :=  SFT->FT_ENTRADA 
						cAlias01TMP->PPBPRD022     :=  SFT->FT_CLIEFOR + SFT->FT_LOJA 
						cAlias01TMP->PPBPRD030     :=  SFT->FT_SERIE
						cAlias01TMP->PPBPRD040     :=  SFT->FT_CHVNFE
						cAlias01TMP->PPBPRD080     :=  SFT->FT_CFOP
						cAlias01TMP->PPBPRD090     :=  SFT->FT_PRODUTO	
						cAlias01TMP->PPBPRD100     :=  SFT->FT_POSIPI
						cAlias01TMP->PPBPRD150     :=  SFT->FT_QUANT
						cAlias01TMP->PPBPRD160     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SFT->FT_PRODUTO  ,"B1_UM")
						cAlias01TMP->PPBPRD170     :=  SFT->FT_TOTAL
						cAlias01TMP->PPBPRD180     :=  SFT->FT_ALIQIPI
						cAlias01TMP->PPBPRD190     :=  SFT->FT_VALIPI
						cAlias01TMP->PPBPAR260     :=  cZ9PPBA14	 	  //  OK-Modelos
						cAlias01TMP->PPBPAR250     :=  cZ9PPBA20	 	  //  OK-Portaria PPB

						If !Empty(cZ9PPBA12)
									cAlias01TMP->PPBPRD110  :=  cZ9PPBA12
						Else			
									cAlias01TMP->PPBPRD110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SFT->FT_PRODUTO  ,"B1_DESC")  
						Endif

						Do Case
						Case SFT->FT_TIPOMOV	= "E" 
											//  CASE SFT.D1_TIPO "
											//       WHEN 'N' THEN 'N-Normal' "
											//       WHEN 'C' THEN 'C-Complem.Preco' "
											//       WHEN 'I' THEN 'I-Complem.ICMS' "
											//       WHEN 'P' THEN 'P-Complem.IPI' "
											//       WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
											//       WHEN 'B' THEN 'B-Beneficiamento Cliente' "
											Do Case 
											Case AllTrim(SD1->D1_TIPO) = " D"			// D-Devolucao Compra/Cliente' "    = FT_TIPO = D 
																cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_NOME")
																cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SFT->FT_CLIEFOR + SFT->FT_LOJA )       //  POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_CGC")
											
											Case AllTrim(SD1->D1_TIPO) = "B"  // Entrada para Beneficiamento de Cliente
														  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_NOME")	
														  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SFT->FT_CLIEFOR + SFT->FT_LOJA )       //  POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_CGC") 
											Otherwise
														  cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_NOME")	
														  cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SFT->FT_CLIEFOR + SFT->FT_LOJA )       //  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_CGC")  
											EndCase
						Case SFT->FT_TIPOMOV	= "S" 
											Do Case
											Case SFT->FT_TIPO = "B"  // Utiliza Fornecedor    - Tipo Lançamento - ComboBox = L=Nota em Lote;S=Nota com ISS;B=Beneficiamento;D=Devolucao                                                                               
																cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_NOME")
																cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SFT->FT_CLIEFOR + SFT->FT_LOJA )       //  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_CGC") 
											Case SFT->FT_TIPO = "D"  // D-Devolucao Compra
																cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_NOME")	
																cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA2",SFT->FT_CLIEFOR + SFT->FT_LOJA )       //  POSICIONE("SA2",1,XFILIAL("SA2") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A2_CGC")  
											Otherwise
																cAlias01TMP->PPBPRD050     :=  POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_NOME")	   // FunCGC_CNPJ("SA1",SFT->FT_CLIEFOR + SFT->FT_LOJA )       // POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_NOME")	
																cAlias01TMP->PPBPRD060     :=  FunCGC_CNPJ("SA1",SFT->FT_CLIEFOR + SFT->FT_LOJA )       // POSICIONE("SA1",1,XFILIAL("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA  ,"A1_CGC") 
											EndCase
						EndCase
											
						MsUnlock()

						// Implementa sequencia dos registros
						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.F.)
						cAlias01TMP->PPBPIDREG     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"ID DO REGISTRO"																			
						cAlias01TMP->PPBPIDSEQ     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"SEQUENCIA DO REGISTRO"												
						MsUnlock()
					
						dBSelectArea('TRB1SFT')						
						dbSkip()
Enddo
dBSelectArea('TRB1SFT')
TRB1SFT->(dbCloseArea())
dBSelectArea('cAlias01TMP')
Return()						


















/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD2B_GravaRegistro
Retorna Marcara adequanda para Pessoa Fisica e Pessoa Jurica contido no Campos A1_CGC, A2_CGC


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunCGC_CNPJ(cPar10Tabela,cPar20ClieForLoja)					
					

Local cCNPJFormatado				:= ""

Do Case
Case cPar10Tabela = "SA2"
					cCNPJFormatado	:= Posicione("SA2",1,xFilial("SA2") + cPar20ClieForLoja , "A2_CGC")
					Do Case
					Case Posicione("SA2",1,xFilial("SA2") + cPar20ClieForLoja , "A2_TIPO") = "J"
										cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 99.999.999/9999-99")
					Case Posicione("SA2",1,xFilial("SA2") + cPar20ClieForLoja , "A2_TIPO") = "F"
										cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 999.999.999-99")
					EndCase									

Case cPar10Tabela = "SA1"
					cCNPJFormatado	:= Posicione("SA1",1,xFilial("SA1") + cPar20ClieForLoja , "A1_CGC")
					Do Case
					Case Posicione("SA1",1,xFilial("SA1") + cPar20ClieForLoja , "A1_PESSOA") = "J"
										cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 99.999.999/9999-99")
					Case Posicione("SA1",1,xFilial("SA1") + cPar20ClieForLoja , "A1_PESSOA") = "F"
										cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 999.999.999-99")
					EndCase									
EndCase

Return(cCNPJFormatado)


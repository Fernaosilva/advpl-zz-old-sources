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
User Function PPB005A()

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

Private cPPB05A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
Private cPPB05A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
Private cPPB05A2       :=   ""     //  NFE-Grupos de material a ser considerado          
Private cPPB05A3       :=   ""     //  NFE-Armazens a ser considerado                    
Private dPPB05A4       :=   NIL    //  NFE-Data Inicio Movimento                         
Private dPPB05A5       :=   NIL    //  NFE-Data Fim Movimento                            
Private cPPB05A6       :=   ""     //  NFE-CFOP a ser considerada                        
Private cPPB05A7       :=   ""     //  NFE-TES  a ser considerada                        
Private cPPB05A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB05A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
Private cPPB05AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
Private cPPB05AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
Private cPPB05AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB05AD       :=  	""     //  NFE-Tipos de Nota a ser Considerada


Private cPPB05B0			    :=   ""     //  NFS-Codigos de material a ser considerado           
Private cPPB05B1       :=   ""     //  NFS-Tipos de material a ser considerado           
Private cPPB05B2       :=   ""     //  NFS-Grupos de material a ser considerado          
Private cPPB05B3       :=   ""     //  NFS-Armazens a ser considerado                    
Private dPPB05B4       :=   NIL    //  NFS-Data Inicio Movimento                         
Private dPPB05B5       :=   NIL    //  NFS-Data Fim Movimento                            
Private cPPB05B6       :=   ""     //  NFS-CFOP a ser considerada                        
Private cPPB05B7       :=   ""     //  NFS-TES  a ser considerada                        
Private cPPB05B8       :=   ""     //  NFS-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB05B9       :=   ""     //  NFS-CFOP A SER DESCONSIDERADA                        
Private cPPB05BA       :=   ""     //  NFS-TIPO A SER DESCONSIDERADA                        
Private cPPB05BB       :=   ""     //  NFS-GRUPOS A SER DESCONSIDERADA                        
Private cPPB05BC       :=   ""     //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB05BD       :=   ""     //  NFS-Tipos de Nota a ser Considerada


Private cPPB05C0			    :=   ""     //  SFT-Codigos de material a ser considerado           
Private cPPB05C1       :=   ""     //  SFT-Tipos de material a ser considerado           
Private cPPB05C2       :=   ""     //  SFT-Grupos de material a ser considerado          
Private cPPB05C3       :=   ""     //  SFT-Armazens a ser considerado                    
Private dPPB05C4       :=   NIL    //  SFT-Data Inicio Movimento                         
Private dPPB05C5       :=   NIL    //  SFT-Data Fim Movimento                            
Private cPPB05C6       :=   ""     //  SFT-CFOP a ser considerada                        
Private cPPB05C7       :=   ""     //  SFT-TES  a ser considerada                        
Private cPPB05C8       :=   ""     //  SFT-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB05C9       :=   ""     //  SFT-CFOP A SER DESCONSIDERADA                        
Private cPPB05CA       :=   ""     //  SFT-TIPO A SER DESCONSIDERADA                        
Private cPPB05CB       :=   ""     //  SFT-GRUPOS A SER DESCONSIDERADA                        
Private cPPB05CC       :=   ""     //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
Private cPPB05CD       :=  	""					//  SFT-Tipos de Nota a ser Considerada

Private cPPB05D0			    :=   ""     //  SB9-Codigos de material a ser considerado           
Private cPPB05D1       :=   ""     //  SB9-Tipos de material a ser considerado           
Private cPPB05D2       :=   ""     //  SB9-Grupos de material a ser considerado          
Private cPPB05D3       :=   ""     //  SB9-Armazens a ser considerado                    
Private dPPB05D4       :=   NIL    //  SB9-Data Inicio Movimento                         
Private dPPB05D5       :=   NIL    //  SB9-Data Fim Movimento                            
Private cPPB05D6       :=   ""     //  SB9-CFOP a ser considerada                        
Private cPPB05D7       :=   ""     //  SB9-TES  a ser considerada                        
Private cPPB05D8       :=   ""     //  SB9-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB05D9       :=   ""     //  SB9-CFOP A SER DESCONSIDERADA                        
Private cPPB05DA       :=   ""     //  SB9-TIPO A SER DESCONSIDERADA                        
Private cPPB05DB       :=   ""     //  SB9-GRUPOS A SER DESCONSIDERADA                        
Private cPPB05DC       :=   ""     //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     










//Private cPPB03A4																				:= ""     // Codigo para Produto Incentivado  020   - PRODUTO INCENTIVADO
//Private cPPB03A5																				:= ""     // Codigo para Insumo Incentivado   030   - INSUMO EXIGIDO                                         
//Private cPPB03A6																				:= ""					// Considera apenas Produtos/Insumo Exigido como filtro nas movimentações S/N

Private cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
Private cZ9PPBA14	:= "" 	  //  OK-Modelos
Private cZ9PPBA16	:= "" 	  //  OK-PPB Classe
Private cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
Private cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
Private cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
Private cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
Private dZ9PPBA30	:= Nil   //  OK-Data Inicio
Private dZ9PPBA32	:= NIL   //  OK-Data Fim					
Private cFTCLASFIS:= ""				// Codigo Situação Tributaria ICMS	
Private c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado
Private c110PPBPRD150	:= "" 	  //  Descrição da Classe do Produto Incentivado

private aEstoque	:= {}
private aSimula		:= {}
Private cEstruCriada	:= ""

// forma nova de perguntas
// Parametros do relatorio
Private mv_par01		:= ""						// Codigo da Peça
Private mv_par02		:= 1							// Pai Quantidade - Quantidade a ser simulada para producao
Private mv_par03		:= 99							// Nivel da estrutura que sera exibido
Private mv_par04		:= 2   				// Exibe apenas componentes em falta
Private mv_par05		:= ""   			// Almoxarifado
Private mv_par06		:= 3  					// Tipo Material 1-importa. 2-nacional  3-Ambos


cPPB05A0			     :=  Upper(AllTrim(GETMV("MV_PPB05A0")))          //  NFE-Codigos de material a ser considerado           
cPPB05A1			     :=  Upper(AllTrim(GETMV("MV_PPB05A1")))          //  NFE-Tipos de material a ser considerado           
cPPB05A2        :=  Upper(AllTrim(GETMV("MV_PPB05A2")))          //  NFE-Grupos de material a ser considerado          
cPPB05A3        :=  Upper(AllTrim(GETMV("MV_PPB05A3")))          //  NFE-Armazens a ser considerado                    
dPPB05A4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05A4"))))    //  NFE-Data Inicio Movimento  / EMISSAO DA NF                       
dPPB05A5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05A5"))))    //  NFE-Data Fim Movimento  / EMISSAO DA NF                            
cPPB05A6        :=  Upper(AllTrim(GETMV("MV_PPB05A6")))          //  NFE-CFOP a ser considerada                        
cPPB05A7        :=  Upper(AllTrim(GETMV("MV_PPB05A7")))          //  NFE-TES  a ser considerada                        
cPPB05A8        :=  Upper(AllTrim(GETMV("MV_PPB05A8")))          //  NFE-Fornecedor/Cliente/Loja a ser considerado     
cPPB05A9        :=  Upper(AllTrim(GETMV("MV_PPB05A9")))          //  NFE-CFOP A SER DESCONSIDERADA                        
cPPB05AA        :=  Upper(AllTrim(GETMV("MV_PPB05AA")))          //  NFE-TIPO A SER DESCONSIDERADA                        
cPPB05AB        :=  Upper(AllTrim(GETMV("MV_PPB05AB")))          //  NFE-GRUPOS A SER DESCONSIDERADA                        
cPPB05AC        :=  Upper(AllTrim(GETMV("MV_PPB05AC")))          //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB05AD        :=  Upper(AllTrim(GETMV("MV_PPB05AD")))          //  NFE-Tipos de Nota a ser Considerada


cPPB05B0			     :=  Upper(AllTrim(GETMV("MV_PPB05B0")))          //  NFS-Codigos de material a ser considerado           
cPPB05B1        :=  Upper(AllTrim(GETMV("MV_PPB05B1")))          //  NFS-Tipos de material a ser considerado           
cPPB05B2        :=  Upper(AllTrim(GETMV("MV_PPB05B2")))          //  NFS-Grupos de material a ser considerado          
cPPB05B3        :=  Upper(AllTrim(GETMV("MV_PPB05B3")))          //  NFS-Armazens a ser considerado                    
dPPB05B4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05B4"))))    //  NFS-Data Inicio Movimento                         
dPPB05B5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05B5"))))    //  NFS-Data Fim Movimento                            
cPPB05B6        :=  Upper(AllTrim(GETMV("MV_PPB05B6")))          //  NFS-CFOP a ser considerada                        
cPPB05B7        :=  Upper(AllTrim(GETMV("MV_PPB05B7")))          //  NFS-TES  a ser considerada                        
cPPB05B8        :=  Upper(AllTrim(GETMV("MV_PPB05B8")))          //  NFS-Fornecedor/Cliente/Loja a ser considerado     
cPPB05B9        :=  Upper(AllTrim(GETMV("MV_PPB05B9")))          //  NFS-CFOP A SER DESCONSIDERADA                        
cPPB05BA        :=  Upper(AllTrim(GETMV("MV_PPB05BA")))          //  NFS-TIPO A SER DESCONSIDERADA                        
cPPB05BB        :=  Upper(AllTrim(GETMV("MV_PPB05BB")))          //  NFS-GRUPOS A SER DESCONSIDERADA                        
cPPB05BC        :=  Upper(AllTrim(GETMV("MV_PPB05BC")))          //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB05BD        :=  Upper(AllTrim(GETMV("MV_PPB05BD")))          //  NFS-Tipos de Nota a ser Considerada



cPPB05C0			     :=  Upper(AllTrim(GETMV("MV_PPB05C0")))          //  SFT-Codigos de material a ser considerado           
cPPB05C1        :=  Upper(AllTrim(GETMV("MV_PPB05C1")))          //  SFT-Tipos de material a ser considerado           
cPPB05C2        :=  Upper(AllTrim(GETMV("MV_PPB05C2")))          //  SFT-Grupos de material a ser considerado          
cPPB05C3        :=  Upper(AllTrim(GETMV("MV_PPB05C3")))          //  SFT-Armazens a ser considerado                    
dPPB05C4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05C4"))))    //  SFT-Data Inicio Movimento                         
dPPB05C5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05C5"))))    //  SFT-Data Fim Movimento                            
cPPB05C6        :=  Upper(AllTrim(GETMV("MV_PPB05C6")))          //  SFT-CFOP a ser considerada                        
cPPB05C7        :=  Upper(AllTrim(GETMV("MV_PPB05C7")))          //  SFT-TES  a ser considerada                        
cPPB05C8        :=  Upper(AllTrim(GETMV("MV_PPB05C8")))          //  SFT-Fornecedor/Cliente/Loja a ser considerado     
cPPB05C9        :=  Upper(AllTrim(GETMV("MV_PPB05C9")))          //  SFT-CFOP A SER DESCONSIDERADA                        
cPPB05CA        :=  Upper(AllTrim(GETMV("MV_PPB05CA")))          //  SFT-TIPO A SER DESCONSIDERADA                        
cPPB05CB        :=  Upper(AllTrim(GETMV("MV_PPB05CB")))          //  SFT-GRUPOS A SER DESCONSIDERADA                        
cPPB05CC        :=  Upper(AllTrim(GETMV("MV_PPB05CC")))          //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
cPPB05CD        :=  Upper(AllTrim(GETMV("MV_PPB05CD")))          //  SFT-Tipos de Nota a ser Considerada



cPPB05D0			     :=  Upper(AllTrim(GETMV("MV_PPB05D0")))          //  SB9-Codigos de material a ser considerado           
cPPB05D1        :=  Upper(AllTrim(GETMV("MV_PPB05D1")))          //  SB9-Tipos de material a ser considerado           
cPPB05D2        :=  Upper(AllTrim(GETMV("MV_PPB05D2")))          //  SB9-Grupos de material a ser considerado          
cPPB05D3        :=  Upper(AllTrim(GETMV("MV_PPB05D3")))          //  SB9-Armazens a ser considerado                    
dPPB05D4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05D4"))))   	//  SB9-Data Inicio Movimento                         
dPPB05D5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB05D5"))))    //  SB9-Data Fim Movimento                            
cPPB05D6        :=  Upper(AllTrim(GETMV("MV_PPB05D6")))          //  SB9-CFOP a ser considerada                        
cPPB05D7        :=  Upper(AllTrim(GETMV("MV_PPB05D7")))          //  SB9-TES  a ser considerada                        
cPPB05D8        :=  Upper(AllTrim(GETMV("MV_PPB05D8")))          //  SB9-Fornecedor/Cliente/Loja a ser considerado     
cPPB05D9        :=  Upper(AllTrim(GETMV("MV_PPB05D9")))          //  SB9-CFOP A SER DESCONSIDERADA                        
cPPB05DA        :=  Upper(AllTrim(GETMV("MV_PPB05DA")))          //  SB9-TIPO A SER DESCONSIDERADA                        
cPPB05DB        :=  Upper(AllTrim(GETMV("MV_PPB05DB")))          //  SB9-GRUPOS A SER DESCONSIDERADA                        
cPPB05DC        :=  Upper(AllTrim(GETMV("MV_PPB05DC")))          //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     



// Carrega Dicionario Padrão
//												                     			                               ,03																		            ,04																																				         ,05																																						          ,06																																								,"ID DO REGISTRO"																																		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 																													
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDCHV"																					,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 											,GetSx3Cache("D1_EMISSAO","X3_DECIMAL") 											,GetSx3Cache("D1_EMISSAO"	,"X3_PICTURE") 											,"Data Emissa cHAVE o"																																	  	,GetSx3Cache("D1_EMISSAO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDREG"																					,"C" 																																											,010																																															,000 																																														,NIL 																																															,"ID DO REGISTRO"																																		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPIDSEQ"																					,"C" 																																											,010																																															,000 																																														,NIL 																																															,"SEQUENCIA DO REGISTRO"																											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD010"																					,GetSx3Cache("FT_NFISCAL","X3_TIPO") 											,GetSx3Cache("FT_NFISCAL","X3_TAMANHO") 											,GetSx3Cache("FT_NFISCAL","X3_DECIMAL") 											,GetSx3Cache("FT_NFISCAL"	,"X3_PICTURE") 											,"Numero Documento"																																,GetSx3Cache("FT_NFISCAL","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD020"																					,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 											,GetSx3Cache("D1_EMISSAO","X3_DECIMAL") 											,GetSx3Cache("D1_EMISSAO"	,"X3_PICTURE") 											,"Data Emissao"																																	  	,GetSx3Cache("D1_EMISSAO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD030"																					,GetSx3Cache("FT_SERIE","X3_TIPO") 													,GetSx3Cache("FT_SERIE","X3_TAMANHO") 													,GetSx3Cache("FT_SERIE","X3_DECIMAL") 													,GetSx3Cache("FT_SERIE"	,"X3_PICTURE") 													,"Serie"																																		         ,GetSx3Cache("FT_SERIE","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD040"																					,GetSx3Cache("F1_CHVNFE","X3_TIPO") 												,GetSx3Cache("F1_CHVNFE","X3_TAMANHO") 												,GetSx3Cache("F1_CHVNFE","X3_DECIMAL") 												,GetSx3Cache("F1_CHVNFE"	,"X3_PICTURE") 												,"Ch. de acesso NFE"																															,GetSx3Cache("F1_CHVNFE","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD050"																					,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 													 ,GetSx3Cache("A2_NOME","X3_DECIMAL") 													 ,GetSx3Cache("A2_NOME"	,"X3_PICTURE") 													 ,"Fornecedor"																																		    ,GetSx3Cache("A2_NOME","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD060"																					,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")                ,GetSx3Cache("A2_CGC","X3_DECIMAL") 													  ,GetSx3Cache("A2_CGC"	,"X3_PICTURE") 													 ,"CNPJ"                                            ,NIL             																								, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD075"																					,"C" 																																											,005																																															,000 																																														,NIL 																																															,"O/CST"																																				       ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD080"																					,GetSx3Cache("FT_CFOP","X3_TIPO")  													,GetSx3Cache("FT_CFOP","X3_TAMANHO")               ,GetSx3Cache("FT_CFOP","X3_DECIMAL")          				 ,NIL 																																															,"CFOP"																																				        ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD090"																					,GetSx3Cache("FT_PRODUTO","X3_TIPO")  										,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")            ,GetSx3Cache("FT_PRODUTO","X3_DECIMAL")    								,NIL 																																															,"Código do Insumo"																																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD100"																					,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")             ,GetSx3Cache("B1_POSIPI","X3_DECIMAL")             ,GetSx3Cache("B1_POSIPI"	,"X3_PICTURE") 													,"NCM do Insumo"																																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD110"																					,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")               ,GetSx3Cache("B1_DESC","X3_DECIMAL")               ,NIL 																																															,"Descrição do Insumo"																													,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL })

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD120"																					,"C" 																																											,240																																															,000																																															,NIL 																																															,"Produto Incentivado"																													,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD130"																					,GetSx3Cache("FT_PRODUTO","X3_TIPO")  										,240																																               ,GetSx3Cache("FT_PRODUTO","X3_DECIMAL")            ,NIL 																																															,"Código do Produto Incentivado"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD140"																					,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,240																																               ,GetSx3Cache("B1_POSIPI","X3_DECIMAL")             ,NIL 																																															,"NCM do Produto Incentivado"																						,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD150"																					,GetSx3Cache("D1_QUANT","X3_TIPO")  												,GetSx3Cache("D1_QUANT","X3_TAMANHO")          	   ,GetSx3Cache("D1_QUANT","X3_DECIMAL")          	   ,NIL 																																															,"Quantidade"																																						,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD160"																					,GetSx3Cache("B1_UM","X3_TIPO")  															,GetSx3Cache("B1_UM","X3_TAMANHO")             				,GetSx3Cache("B1_UM","X3_DECIMAL")             				,NIL 																																															,"Unidade de Medida"																															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD170"																					,GetSx3Cache("D1_TOTAL","X3_TIPO")  												,GetSx3Cache("D1_TOTAL","X3_TAMANHO")             	,GetSx3Cache("D1_TOTAL","X3_DECIMAL")             	,NIL 																																															,"Valor Total em R$"																															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD180"																					,GetSx3Cache("D1_IPI","X3_TIPO")  														,GetSx3Cache("D1_IPI","X3_TAMANHO")      	       		,GetSx3Cache("D1_IPI","X3_DECIMAL")      	      		 ,NIL 																																															,"ALÍQ IP"																																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD190"																					,GetSx3Cache("D1_VALIPI","X3_TIPO")  											,GetSx3Cache("D1_VALIPI","X3_TAMANHO")      	      ,GetSx3Cache("D1_VALIPI","X3_DECIMAL")      	      ,NIL 																																															,"Valor do IPI em R$ "																													,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
// PARAMETROS
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR005"																					,"C" 																																											,120																																															,000																																															,NIL 																																															,"PARAMETRO-IDENTIFICAÇÃO"																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A1"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Tipos de material a ser considerado"		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A2"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Grupos de material a ser considerado"	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A3"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Armazens a ser considerado"											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A4"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFE-Data Inicio Movimento"																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A5"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFE-Data Fim Movimento"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A6"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-CFOP a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A7"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-TES  a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A8"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-Fornecedor/Cliente/Loja a ser considerado"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05A9"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFE-CFOP a ser DESconsiderada"			 								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B1"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Tipos de material a ser considerado"		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B2"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Grupos de material a ser considerado"	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B3"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Armazens a ser considerado"											,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B4"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFS-Data Inicio Movimento"																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B5"																				,"D" 																																											,008																																															,000																																															,NIL 																																															,"Filtro-NFS-Data Fim Movimento"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B6"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-CFOP a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B7"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-TES  a ser considerada"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B8"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-Fornecedor/Cliente/Loja a ser considerado"															,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"MV_PPB05B9"																				,"C" 																																											,120																																															,000																																															,NIL 																																															,"Filtro-NFS-CFOP a ser DESconsiderada"			 								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 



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
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR130"																					,"C" 																																											,001																																															,000 																																														,NIL 																																															,"Tipo"																																				       ,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR140"																					,"C" 																																											,020																																															,000 																																														,NIL 																																															,"Tipo Descrição"																																	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR150"																					,"C" 																																											,100																																															,000 																																														,NIL 																																															,"Portaria de PPB Utilizada "																					,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR160"																					,"C" 																																											,020																																															,000 																																														,NIL 																																															,"Modelo"																																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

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
FwMsgRun(NIL, {|oSay| FunSD1_SFTQuery(oSay)}, "Processing", "Starting process...")

// Verifica se obteve exito na extração de dados
If lRetorno	= .F.
			RestArea( aArea )
			Return(.F.)
Endif

/////////////// Apresenta Resultado 			////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| Fun240ExibeResultado(aDic15DicionarioDetalhe) }, , 	"Apresenta Resultado.... " + substr(cUsuario,7,15) )


RestArea( aArea )
Return()



					
					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD1_SFTQuery
WorkView


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/09/2017
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD1_SFTQuery(oSay)					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0


cQuery := "	SELECT SD1.R_E_C_N_O_ SD1RECNO , SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_CF , SD1.D1_TIPO,   SD1.D1_COD  , SD1.D1_ITEM, SD1.D1_TES , SD1.D1_GRUPO, SD1.D1_TP,  SD1.D1_LOCAL   , SFT.R_E_C_N_O_ SFTRECNO " 
// PRIMA MUDAR FORMA cQuery += " CASE SFT.D1_TIPO "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'N' THEN 'N-Normal' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'C' THEN 'C-Complem.Preco' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'I' THEN 'I-Complem.ICMS' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'P' THEN 'P-Complem.IPI' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
// PRIMA MUDAR FORMA cQuery += "      WHEN 'B' THEN 'B-Beneficiamento Cliente' "
// PRIMA MUDAR FORMA cQuery += " ELSE 'OUTROS' "
// PRIMA MUDAR FORMA cQuery += " END D1TIPO  "
cQuery += " FROM " +RetSqlName("SD1")+" SD1 "
// cQuery += " LEFT JOIN "+ RetSqlName("SF1")+" SF1 ON  SF1.F1_DOC+SF1.F1_SERIE+SF1.F1_FORNECE+SF1.F1_LOJA+SF1.F1_EMISSAO = SD1.D1_DOC+SD1.D1_SERIE+SD1.D1_FORNECE+SD1.D1_LOJA+SD1.D1_EMISSAO    AND SF1.D_E_L_E_T_ = ' '    AND SF1.F1_FILIAL='"+xFILIAL("SF1")+"' "
cQuery += " LEFT JOIN "+ RetSqlName("SFT")+" SFT ON  SFT.FT_TIPOMOV + SFT.FT_PRODUTO + SFT.FT_ITEM  + SFT.FT_NFISCAL+SFT.FT_SERIE+SFT.FT_CLIEFOR+SFT.FT_LOJA+SFT.FT_EMISSAO = 'E' + SD1.D1_COD + SD1.D1_ITEM + SD1.D1_DOC+SD1.D1_SERIE+SD1.D1_FORNECE+SD1.D1_LOJA+SD1.D1_EMISSAO    AND SFT.D_E_L_E_T_ = ' '    AND SFT.FT_FILIAL='"+xFILIAL("SFT")+"' "
cQuery += " WHERE  SD1.D_E_L_E_T_  = ' '    AND SD1.D1_FILIAL='"+xFILIAL("SD1")+"'       "
cQuery += " AND SD1.D1_EMISSAO>='"+Dtos(dPPB05A4)+"' "
cQuery += " AND SD1.D1_EMISSAO<='"+Dtos(dPPB05A5)+"' "
cQuery += " ORDER BY SD1.D1_EMISSAO"

/*
* cPPB05A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
* cPPB05A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
* cPPB05A2       :=   ""     //  NFE-Grupos de material a ser considerado          
* cPPB05A3       :=   ""     //  NFE-Armazens a ser considerado                    
* dPPB05A4       :=   NIL    //  NFE-Data Inicio Movimento                         
* dPPB05A5       :=   NIL    //  NFE-Data Fim Movimento                            
* cPPB05A6       :=   ""     //  NFE-CFOP a ser considerada                        
 cPPB05A7       :=   ""     //  NFE-TES  a ser considerada                        
* cPPB05A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
* cPPB05A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
* cPPB05AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
* cPPB05AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
* cPPB05AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
* cPPB05AD       :=  	""     //  NFE-Tipos de Nota a ser Considerada
*/

cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SD1', .F., .T.)},"Preparando Base de Dados") 

dBSelectArea('SZQ')
dbSetOrder(2)		// iNDICES DE INSUMOS
dbGotop()

dBSelectArea('TRB1SD1')
dbGotop()
While !eof()
						dBSelectArea('SZQ')
						If !dbSeek(xFilial("SZQ") + TRB1SD1->D1_COD)
						
									// n12RegRcusado	:= n12RegRcusado + 1
  							// oSay:SetText("Working at Recusados : " + StrZero(n12RegRcusado, 6)) // ALTERA O TEXTO CORRETO
     				// ProcessMessage() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT

									dBSelectArea('TRB1SD1')
									dbSkip()
									Loop
						Endif
						dBSelectArea('TRB1SD1')

						If  !Empty(AllTrim(cPPB05AD)) // NFE-Tipos de Nota a ser Considerada
										If ! AllTrim(TRB1SD1->D1_TIPO) $  cPPB05AD  // NFE-Tipos de Nota a ser Considerada
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

									// 		00124701 00083801 00094101
						If  !Empty(AllTrim(cPPB05AC)) // NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
										If TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA $  cPPB05AC  // Fornecedores para desconsiderar					
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						If  !Empty(AllTrim(cPPB05A9)) // NFE-CFOP A SER DESCONSIDERADA    
										If TRB1SD1->D1_CF $  cPPB05A9  		// NFE-CFOP A SER DESCONSIDERADA 				
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				


						// Valida Tipo para DESCONSIDERAR
						If !Empty(cPPB05AA)
									If AllTrim(TRB1SD1->D1_TP) $ AllTrim(cPPB05AA)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Grupos para DESCONSIDERAR
						If !Empty(cPPB05AB)
									If AllTrim(TRB1SD1->D1_GRUPO) $ AllTrim(cPPB05AB)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif

						// Valida CODIGO MATERIAL para CONSIDERAR
						If !Empty(cPPB05A0)
									If ! AllTrim(TRB1SD1->D1_COD) $ AllTrim(cPPB05A0)
												dBSelectArea('TRB1SD1')
												dbSkip()
												Loop
									Endif
						Endif


						// Valida Armazens para PROCESSAMENTO
						If !Empty(cPPB05A3)
									If !AllTrim(TRB1SD1->D1_LOCAL) $ cPPB05A3
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Tipo para Considerar
						If ! Empty(cPPB05A1)
									If ! TRB1SD1->D1_TP $ AllTrim(cPPB05A1)
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						// Valida Grupos para Considerar
						If !Empty(cPPB05A2)
									If ! TRB1SD1->D1_GRUPO  $ AllTrim(cPPB05A2)
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

											// 		cPPB05A6																				:= Upper(AllTrim(GETMV("MV_PPB05A6")))   		//  - CFOP a ser considerada
						If !Empty(cPPB05A6)
									If !Upper(AllTrim(TRB1SD1->D1_CF)) $  Upper(AllTrim(cPPB05A6))
												dBSelectArea('TRB1SD1')						
												dbSkip()
												loop
									Endif
						Endif

											// 			cPPB05A8																				:= Upper(AllTrim(GETMV("MV_PPB05A8")))   		//  - Fornecedor/Cliente/Loja a ser considerado 
						If !Empty(cPPB05A8)
									If !Upper(AllTrim(TRB1SD1->D1_FORNECE)) + Upper(AllTrim(TRB1SD1->D1_LOJA))  $  Upper(AllTrim(cPPB05A8))
												dBSelectArea('TRB1SD1')						
												dbSkip()
												loop
									Endif
						Endif

					
/////////////////////////////////////////////////////////////////////////////////////////////////////////					
/////////////////////// 	INICIA PROCEDIMENTO DE GRAVAR O REGISTRO  ENTRADA //////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////					

					n10RegAceito	:= n10RegAceito + 1
  			oSay:SetText("Working Aceito : " + StrZero(n10RegAceito, 6)) // ALTERA O TEXTO CORRETO
     ProcessMessage() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
//					If n10RegAceito > 100
//								exit
//					Endif			




						// 	POSICIONA NO REGISTRO DE ENTRADA

						dbSelectArea("SFT")
						dbGoto(TRB1SD1->SFTRECNO)

						dbSelectArea("SD1")
						dbGoto(TRB1SD1->SD1RECNO)

						cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
						cZ9PPBA14	:= "" 	  //  OK-Modelos
						cZ9PPBA16	:= "" 	  //  OK-PPB Classe
						cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              						
						cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
						cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
						dZ9PPBA30	:= Nil   //  OK-Data Inicio
						dZ9PPBA32	:= NIL   //  OK-Data Fim						
						cFTCLASFIS:= ""				// cFTCLASFIS:= ""				// Codigo Situação Tributaria ICMS	
						c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado
						c110PPBPRD150	:= "" 	  //  Descrição da Classe do Produto Incentivado

							FunSZ91Produto(SD1->D1_COD)			// Busca na tabela SZ9 ocorrencia do material como insumo exigido
						// Se o codigo não tiver produto incentivado, ignora registro
						If Empty(cZ9PPBA10)	
									dBSelectArea('TRB1SD1')						
									dbSkip()
									loop
						Endif



						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.T.)
						cAlias01TMP->PPBPRD010     :=  SD1->D1_DOC                         // 												,GetSx3Cache("FT_NFISCAL","X3_TIPO") 													  ,GetSx3Cache("FT_NFISCAL","X3_TAMANHO") 						  ,"Numero Documento"																	
						cAlias01TMP->PPBPRD020     :=  SD1->D1_EMISSAO                     // 												,GetSx3Cache("D1_EMISSAO","X3_TIPO") 											,GetSx3Cache("D1_EMISSAO","X3_TAMANHO") 				,"Data Emissao"																				
						cAlias01TMP->PPBPRD030     :=  SD1->D1_SERIE                       // 												,GetSx3Cache("FT_SERIE","X3_TIPO") 													,GetSx3Cache("FT_SERIE","X3_TAMANHO") 						,"Serie"																												
						cAlias01TMP->PPBPRD050     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA  ,"A2_NOME")			 //   SA2->A2_NOME                        // 												,GetSx3Cache("A2_NOME","X3_TIPO") 													 ,GetSx3Cache("A2_NOME","X3_TAMANHO") 						 ,"Fornecedor"																							
						cAlias01TMP->PPBPRD060     :=  POSICIONE("SA2",1,XFILIAL("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA  ,"A2_CGC")    	// SA2->A2_CGC 	                       // 												,GetSx3Cache("A2_CGC","X3_TIPO")  														,GetSx3Cache("A2_CGC","X3_TAMANHO")      			,"CNPJ"                             

						cAlias01TMP->PPBPRD040     :=  SFT->FT_CHVNFE                      // 												,GetSx3Cache("F1_CHVNFE","X3_TIPO") 												,GetSx3Cache("F1_CHVNFE","X3_TAMANHO") 					,"Ch. de acesso NFE"																 
 					cAlias01TMP->PPBPRD075     :=  SFT->FT_CLASFIS                          // 		FT_CLASFIS										,"C" 																																											,005																																								,"O/CST"																												

						cAlias01TMP->PPBPRD080     :=  SD1->D1_CF                          // 												,GetSx3Cache("FT_CFOP","X3_TIPO")  														 ,GetSx3Cache("FT_CFOP","X3_TAMANHO")       			,"CFOP"																													
						cAlias01TMP->PPBPRD090     :=  SD1->D1_COD	                        // 												,GetSx3Cache("FT_PRODUTO","X3_TIPO")  														,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")      			,"Código do Insumo"																	
						cAlias01TMP->PPBPRD100     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_POSIPI")      // SD1->FT_POSIPI                      // 												,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")   			,"NCM do Insumo"																				
						cAlias01TMP->PPBPRD110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_DESC")                    // 												,GetSx3Cache("B1_DESC","X3_TIPO")  													,GetSx3Cache("B1_DESC","X3_TAMANHO")     			,"Descrição do Insumo"														
						cAlias01TMP->PPBPRD120     :=  cZ9PPBA18     // AllTRim(c110PPBPRD150)	    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              						                                  // 												,"C" 																																											,015																																								,"Produto Incentivado"														

						If !Empty(cZ9PPBA10)	
									cAlias01TMP->PPBPRD130     :=  cZ9PPBA10         // 												,GetSx3Cache("FT_PRODUTO","X3_TIPO")  														,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")      			,"Código do Produto Incentivado"				
									cAlias01TMP->PPBPRD140     :=  c100PPBPRD140   		// Posicione("SB1",1,xFilial("SB1")+cZ9PPBA10,"B1_POSIPI")                                  // 												,GetSx3Cache("B1_POSIPI","X3_TIPO")  											,GetSx3Cache("B1_POSIPI","X3_TAMANHO")   			,"NCM do Produto Incentivado"							
						Endif
						
						cAlias01TMP->PPBPRD150     :=  SD1->D1_QUANT                       // 												,GetSx3Cache("D1_QUANT","X3_TIPO")  												,GetSx3Cache("D1_QUANT","X3_TAMANHO")    			,"Quantidade"																							
						cAlias01TMP->PPBPRD160     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_UM")                            // 												,GetSx3Cache("B1_UM","X3_TIPO")  															,GetSx3Cache("B1_UM","X3_TAMANHO")       			,"Unidade de Medida"																
						cAlias01TMP->PPBPRD170     :=  SD1->D1_TOTAL																							//             ,GetSx3Cache("D1_TOTAL","X3_TIPO")  												,GetSx3Cache("D1_TOTAL","X3_TAMANHO")       ,"Valor Total em R$"
						cAlias01TMP->PPBPRD180     :=  SD1->D1_IPI                         // 												,GetSx3Cache("D1_IPI","X3_TIPO")  														,GetSx3Cache("D1_IPI","X3_TAMANHO")      			,"ALÍQ IP"																										
						cAlias01TMP->PPBPRD190     :=  SD1->D1_VALIPI                       // 												,GetSx3Cache("D1_VALIPI","X3_TIPO")  											,GetSx3Cache("D1_VALIPI","X3_TAMANHO")   			,"Valor do IPI em R$ "														
						cAlias01TMP->PPBPAR010     := 	dPPB05A4
						cAlias01TMP->PPBPAR020     := 	dPPB05A5
						cAlias01TMP->PPBPAR030     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_TIPO") // SB1->B1_TIPO                                     // 												 ,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_TIPO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR040     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_GRUPO") // SB1->B1_GRUPO                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_GRUPO","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR050     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PICM") // SB1->B1_PICM                                     // 												 ,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PICM","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR060     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_IPI") // SB1->B1_IPI                                     // 												 ,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_IPI","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR070     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_ORIGEM") // SB1->B1_ORIGEM                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_ORIGEM","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR080     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PPB10") // SB1->B1_PPB10                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PPB10","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR090     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PPB11") // SB1->B1_PPB11                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PPB11","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR100     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PPB12") // SB1->B1_PPB12                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PPB12","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR110     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PPB13") // SB1->B1_PPB13                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PPB13","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
						cAlias01TMP->PPBPAR120     :=  POSICIONE("SB1",1,XFILIAL("SB1") + SD1->D1_COD  ,"B1_PPB14") // SB1->B1_PPB14                                     // 													,"GetSx3Cache("B1_TIPO","X3_DESCRIC")	"												,GetSx3Cache("B1_PPB14","X3_F3") 														, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 



/*
						cAlias01TMP->MV_PPB05A1    := cPPB05A1			   //  NFE-Tipos de material a ser considerado           
						cAlias01TMP->MV_PPB05A2    := cPPB05A2      //  NFE-Grupos de material a ser considerado          
						cAlias01TMP->MV_PPB05A3    := cPPB05A3      //  NFE-Armazens a ser considerado                    
						cAlias01TMP->MV_PPB05A4    := cPPB05A4      //  NFE-Data Inicio Movimento                         
						cAlias01TMP->MV_PPB05A5    := cPPB05A5      //  NFE-Data Fim Movimento                            
						cAlias01TMP->MV_PPB05A6    := cPPB05A6      //  NFE-CFOP a ser considerada                        
						cAlias01TMP->MV_PPB05A7    := cPPB05A7      //  NFE-TES  a ser considerada                        
						cAlias01TMP->MV_PPB05A8    := cPPB05A8      //  NFE-Fornecedor/Cliente/Loja a ser considerado     
						cAlias01TMP->MV_PPB05A9    := cPPB05A9      //  NFE-CFOP a ser DESconsiderada                        
						cAlias01TMP->MV_PPB05B1    := cPPB05B1      //  NFS-Tipos de material a ser considerado           
						cAlias01TMP->MV_PPB05B2    := cPPB05B2      //  NFS-Grupos de material a ser considerado          
						cAlias01TMP->MV_PPB05B3    := cPPB05B3      //  NFS-Armazens a ser considerado                    
						cAlias01TMP->MV_PPB05B4    := cPPB05B4      //  NFS-Data Inicio Movimento                         
						cAlias01TMP->MV_PPB05B5    := cPPB05B5      //  NFS-Data Fim Movimento                            
						cAlias01TMP->MV_PPB05B6    := cPPB05B6      //  NFS-CFOP a ser considerada                        
						cAlias01TMP->MV_PPB05B7    := cPPB05B7      //  NFS-TES  a ser considerada                        
						cAlias01TMP->MV_PPB05B8    := cPPB05B8      //  NFS-Fornecedor/Cliente/Loja a ser considerado     
						cAlias01TMP->MV_PPB05B9    := cPPB05B9      //  NFS-CFOP a ser DESconsiderada                        
*/


						MsUnlock()

						// Implementa sequencia dos registros
						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.F.)

						cAlias01TMP->PPBPAR005					:= "TABELA 5 - PLANILHA DE NOTAS RECEBIDAS  " + substr(cUsuario,7,15)  + "  |  "+Dtos(Date())+"  |  "+Substr(Time(),1,2)+":"+Substr(Time(),4,2)+":"+Substr(Time(),7,2)
						cAlias01TMP->PPBPIDREG     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"ID DO REGISTRO"																			
						cAlias01TMP->PPBPIDSEQ     := Strzero(RECNO(),10)                                     // 												,"C" 																																											,010																																								,"SEQUENCIA DO REGISTRO"												
						MsUnlock()

						dBSelectArea('TRB1SD1')						
						dbSkip()
Enddo
dBSelectArea('TRB1SD1')
TRB1SD1->(dbCloseArea())

dBSelectArea('cAlias01TMP')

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
cChave := "DTOS(PPBPAR010)+PPBPIDREG"						// Data Recebimento/Emissão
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

aAmb007ARQTRF_ViewCampos := { "PPBPRD010","PPBPRD020","PPBPRD030","PPBPRD040","PPBPRD050","PPBPRD060","PPBPRD075","PPBPRD080","PPBPRD090","PPBPRD100","PPBPRD110","PPBPRD120","PPBPRD130","PPBPRD140","PPBPRD150","PPBPRD160","PPBPRD170","PPBPRD180","PPBPRD190"  ,"PPBPAR005" ,"MV_PPB05A1"	,"MV_PPB05A2"	,"MV_PPB05A3"	,"MV_PPB05A4"	,"MV_PPB05A5"	,"MV_PPB05A6"	,"MV_PPB05A7"	,"MV_PPB05A8"	,"MV_PPB05A9"	,"MV_PPB05B1"	,"MV_PPB05B2"	,"MV_PPB05B3"	,"MV_PPB05B4"	,"MV_PPB05B5"	,"MV_PPB05B6"	,"MV_PPB05B7"	,"MV_PPB05B8"	,"MV_PPB05B9"	       }   //        ,   "PPBPAR010","PPBPAR020","PPBPAR030","PPBPAR040","PPBPAR050","PPBPAR060","PPBPAR070","B1PPB10","PPBPAR090","B1PPB12","B1PPB13","PPBPAR120"  } 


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

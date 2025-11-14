#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#DEFINE TOTVS_COLAB_ONDEMAND 3100 // TOTVS Colaboracao
 
/*{Protheus.doc} GFEX000

Função que cria uma tela onde se pode ser incluidos ou alterados os parametros que existem na base

@author Felipe Mendes / Octávio Augusto Felippe de Macedo
@since 05/10/11
@version 1.0

*/

Function GFEX000()

	AjustaSX6()

	FWExecView("Frete Embarcador", 'GFEX000', 3, , {|| .T. } )
Return NIL

//-------------------------------------------------------------------

Static Function ModelDef()

	Local oModel  := Nil
	Local oStruct := FWFormModelStruct():New()
	Local aCampos
	Local nCont
	Local aValues := {"0=Nenhum","1=Filial","2=Tipo Operação","3=Item","4=Reg Comecial","5=Grupo Emitente","6=Tipo Doc Carga","7=Classificação Frete","8=Tipo de Frete","9=Info Ctb 1","10=Info Ctb 2","11=Info Ctb 3","12=Info Ctb 4","13=Info Ctb 5","14=Representante","15=Unidade de Negócio","16=CFOP Item Doc Carga"}

	aCampos:= { ;
	{"MV_TPGRP1" , "Grupo Contábil 1"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP1") }, },;
	{"MV_TPGRP2" , "Grupo Contábil 2"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP2") }, },;
	{"MV_TPGRP3" , "Grupo Contábil 3"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP3") }, },;
	{"MV_TPGRP4" , "Grupo Contábil 4"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP4") }, },;
	{"MV_TPGRP5" , "Grupo Contábil 5"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP5") }, },;
	{"MV_TPGRP6" , "Grupo Contábil 6"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP6") }, },;
	{"MV_TPGRP7" , "Grupo Contábil 7"                                 	, "C", 02 , 0,,aValues, {|| GetMv("MV_TPGRP7") }, },;
	{"MV_DTULFE" , "Data do Último Fechamento"                        	, "D", 08 , 0,,, {||GetMv("MV_DTULFE") }, },;
	{"MV_TPGERA" , "Tipo de Geração Contábil"                         	, "C", 01 , 0,,{"1=Automática","2=Sob Demanda"}, {|| GetMv("MV_TPGERA") }, },;
	{"MV_ESCTAB" , "Critério de Seleção"                                , "C", 01 , 0,,{"1=Escolha do Usuário","2=Menor Valor Frete","3=Menor Prazo Entrega"}, {|| GetMv("MV_ESCTAB") }, },;
	{"MV_CRIRAT" , "Critério de Rateio"                                 , "C", 01 , 0,,{"0=(Não definido)","1=Peso Mercadoria","2=Valor Mercadoria","3=Volume","4=Quantidade"}, {|| IIf(Empty(GetMv("MV_CRIRAT")), "0", GetMv("MV_CRIRAT")) }, },;
	{"MV_CRIRAT2", "Critério de Rateio Frete Mín Romaneio"              , "C", 01 , 0,,{"1=Valor do Frete","2=Peso Carga","3=Valor Carga","4=Quantidade Itens","5=Volume Carga"}, {|| IIf(Empty(GetMv("MV_CRIRAT2")),"1", GetMv("MV_CRIRAT2"))}, },;
	{"MV_CRIRAT3", "Valor usado Rateio/Frete Minimo por Romaneio"     	, "C", 01 , 0,,{"1=Diferença","2=Total Frete Mínimo"}, {|| IIf(Empty(GetMv("MV_CRIRAT3")),"1", GetMv("MV_CRIRAT3"))}, },;
	{"MV_UMPESO" , "Unidade de Medida para Quilogramas"                 , "C", TamSX3("GV9_UNIFAI")[1] , 0,,, {|| GetMv("MV_UMPESO") }, },;
	{"MV_GFECRIC", "ICMS Frete"                                       	, "C", 01 , 0,,{"1=com Direito a Crédito", "2=sem Direito a Crédito"}, {|| IIf(Empty(GetMv("MV_GFECRIC")), "1", GetMv("MV_GFECRIC"))}, },;
	{"MV_CRDPAR" , "Crédito ICMS"										, "C", 01 , 0,,{"1=Total", "2=Parcial, conforme Itens Nota"}, {|| IIf(Empty(GetMv("MV_CRDPAR")), "1", GetMv("MV_CRDPAR"))}, {|| oModel:GetValue("GFEX000_01", "MV_GFECRIC") == "1" .And. oModel:GetValue("GFEX000_01", "MV_ERPGFE") == "1" },},;
	{"MV_GFEPC"  , "PIS/COFINS Frete"                                 	, "C", 01 , 0,,{"1=com Direito a Crédito", "2=sem Direito a Crédito"}, {|| IIf(Empty(GetMv("MV_GFEPC")), "1", GetMv("MV_GFEPC"))}, },;
	{"MV_PCPIS"  , "Alíquota PIS"                                     	, "N", 05 , 2,,, {|| GetMv("MV_PCPIS")  }, },;
	{"MV_PCCOFI" , "Alíquota COFINS"                                  	, "N", 05 , 2,,, {|| GetMv("MV_PCCOFI") }, },;
	{"MV_ISSBAPI", "ISS no PIS/COFINS"                                	, "C", 01 , 0,,{"1=Manter","2=Retirar"}, {|| GetMv("MV_ISSBAPI")}, },;
	{"MV_ICMBAPI", "ICMS Ret no PIS/Cofins"                             , "C", 01 , 0,,{"1=Manter","2=Retirar"}, {|| GetMv("MV_ICMBAPI")}, },;
	{"MV_DIMRET", "Imp Retido Componente "                              , "C", 01 , 0,,{"1=Manter","2=Retirar"}, {|| GetMv("MV_DIMRET")}, },;
	{"MV_DRTLOG" , "Diretório LOG"                                    	, "C", 200, 0,,, {|| GetMv("MV_DRTLOG") }, },;
	{"MV_LOGCALC", "Gera log de cálculo?"                               , "C", 01,  0,,, {|| GetMv("MV_LOGCALC") }, },;
	{"MV_CALDEV" , "Valor Devolução"                                  	, "C", 01 , 0,,{"1=Permite Alterar","2=Não Permite Alterar"}, {|| GetMv("MV_CALDEV") }, },;
	{"MV_CALREN" , "Valor Reentrega"                                  	, "C", 01 , 0,,{"1=Permite Alterar","2=Não Permite Alterar"}, {|| GetMv("MV_CALREN") }, },;
	{"MV_CALSER" , "Valor Serviço"                                    	, "C", 01 , 0,,{"1=Permite Alterar","2=Não Permite Alterar"}, {|| GetMv("MV_CALSER") }, },;
	{"MV_TIPREG" , "Regionalização"                                   	, "C", 01 , 0,,{"1=de Terceiros","2=Própria"}, {|| GetMv("MV_TIPREG") }, },;
	{"MV_GFETAB1", "Estrutura de Tabelas de Frete"                    	, "C", 01 , 0,,{"1=Uma por Transportador","2=Sem restrição"}, {|| IIf(Empty(GetMv("MV_GFETAB1")), "1", GetMv("MV_GFETAB1")) }, },;
	{"MV_APRTAB" , "Controle de Aprovação"                            	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_APRTAB") }, },;
	{"MV_PFENTR" , "Registro de Entrega"                              	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_PFENTR") }, },;
	{"MV_OBNENT" , "Cálculo Normal"                                   	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBNENT") }, },;
	{"MV_OBREDE" , "Cálculo Redespacho"                               	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBREDE") }, },;
	{"MV_OBCOMP" , "Cálculo Complementar"                             	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBCOMP") }, },;
	{"MV_OBREEN" , "Cálculo Reentrega"                                	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBREEN") }, },;
	{"MV_OBDEV"  , "Cálculo Devolução"                                	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBDEV")  }, },;
	{"MV_OBSERV" , "Cálculo Serviços"                                 	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_OBSERV") }, },;
	{"MV_CFOFR1" , "CFOP Estadual"                                    	, "C", 04 , 0,,, {|| GetMv("MV_CFOFR1")}, },;
	{"MV_CFOFR2" , "CFOP Interestadual"                               	, "C", 04 , 0,,, {|| GetMv("MV_CFOFR2")}, },;
	{"MV_GFEVLDT", "Identificação Única Doc Fret"                     	, "C", 01 , 0,,{"1=Número", "2=Número e Série", "3=Número, Série e Data de Emissão"}, {|| IIf(Empty(GetMv("MV_GFEVLDT")), "3", GetMv("MV_GFEVLDT"))}, },;
	{"MV_VLCNPJ" , "Transportador Doc Frete"                            , "C", 01 , 0,,{"1=Somente Transp Nota ", "2=Considera mesma raiz CNPJ"}, {|| IIf(Empty(GetMv("MV_VLCNPJ")), "1", GetMv("MV_VLCNPJ"))}, },;
	{"MV_GFEVLFT", "Identificação Única Fatura"                       	, "C", 01 , 0,,{"1=Número", "2=Número e Série", "3=Número, Série e Data de Emissão"}, {|| IIf(Empty(GetMv("MV_GFEVLFT")), "3", GetMv("MV_GFEVLFT"))}, },;
	{"MV_DCOUT"  , "Confere Dados da Carga?"                          	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_DCOUT") }, },;
	{"MV_DCABE"  , "Valor Detalhado"                                  	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_DCABE") }, },;
	{"MV_DCTOT"  , "Valor Total"                                      	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_DCTOT") }, },;
	{"MV_DCVAL"  , "Diferença Máxima de Valor"                        	, "N", 08 , 2,,, {|| GetMv("MV_DCVAL") }, },;
	{"MV_DCPERC" , "Diferença Máxima de Percentual"                   	, "N", 06 , 2,,, {|| GetMv("MV_DCPERC") }, },;
	{"MV_DCNEG"  , "Diferença Menor"                                  	, "C", 01 , 0,,{"1=Aprovar","2=Conferir"}, {|| GetMv("MV_DCNEG") }, },;
	{"MV_CFCONPG", "Data Vencimento"                                  	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_CFCONPG")}, },;
	{"MV_CFAGRUP", "Agrupamento"                                      	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| GetMv("MV_CFAGRUP")}, },;
	{"MV_CFVLFAT", "Valor"                                            	, "C", 01 , 0,,{"1=Sim","2=Não"}, {|| IIf(Empty(GetMv("MV_CFVLFAT")), "2", GetMv("MV_CFVLFAT")) }, },;
	{"MV_CFVLVAR", "Diferença Máxima de Valor"                        	, "N", 08 , 2,,, {|| GetMv("MV_CFVLVAR")}, },;
	{"MV_CFPCVAR", "Diferença Máxima de Percentual"                   	, "N", 06 , 2,,, {|| GetMv("MV_CFPCVAR")}, },;
	{"MV_PFOBRIG", "PF Obrigatória"                                     , "C", 01 , 0,,{"1=Sim","2=Não"}, {|| IIf(Empty(GetMv("MV_PFOBRIG")), "2", GetMv("MV_PFOBRIG")) }, {|| oModel:GetValue("GFEX000_01", "MV_CFVLFAT") == "1" }, },;
	{"MV_BASIRF" , "% Base IRRF"                                      	, "N", 06 , 2,,, {|| GetMv("MV_BASIRF") }, },;
	{"MV_DEDINS" , "INSS Base IRRF"                                   	, "C", 01 , 0,,{"1=Descontar","2=Manter"}, {|| GetMv("MV_DEDINS") }, },;
	{"MV_DEDSES" , "SEST Base IRRF"                                   	, "C", 01 , 0,,{"1=Descontar","2=Manter"}, {|| GetMv("MV_DEDSES") }, },;
	{"MV_MINIRF" , "Valor Mínimo IRRF"                                	, "N", 08 , 2,,, {|| GetMv("MV_MINIRF") }, },;
	{"MV_BASINS" , "% Base INSS"                                      	, "N", 06 , 2,,, {|| GetMv("MV_BASINS") }, },;
	{"MV_PCINAU" , "% INSS Autônomo"                                  	, "N", 05 , 2,,, {|| GetMv("MV_PCINAU") }, },;
	{"MV_VLMXRE" , "Valor Máximo de INSS"                             	, "N", 08 , 2,,, {|| GetMv("MV_VLMXRE") }, },;
	{"MV_PCINEM" , "% INSS Embarcador"                                	, "N", 06 , 2,,, {|| GetMv("MV_PCINEM") }, },;
	{"MV_PCSEST" , "% SEST/SENAT"                                     	, "N", 05 , 2,,, {|| GetMv("MV_PCSEST") }, },;
	{"MV_ESPDF1" , "Espécie CTR"                                      	, "C", 05 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(MV_ESPDF1).Or.GFEExistC("GVT",,,"GVT->GVT_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_ESPDF1") }, },;
	{"MV_ESPDF3" , "Espécie CT-e"                                     	, "C", 05 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(MV_ESPDF3).Or.GFEExistC("GVT",,,"GVT->GVT_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_ESPDF3") }, },;
	{"MV_ESPDF2" , "Espécie NFST"                                     	, "C", 05 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(MV_ESPDF2).Or.GFEExistC("GVT",,,"GVT->GVT_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_ESPDF2") }, },;
	{"MV_CADERP" , "Origem dos Cadastros"                             	, "C", 01 , 0,,{"1=ERP","2=SIGAGFE"}, {|| GetMv("MV_CADERP") }, },;
	{"MV_GFEEDIL", "Tipo de Geração de Log"                           	, "C", 01 , 0,,{"", "1=Não Gerar","2=Normal","3=Modo Debug","4=Modo Console"}, {|| IIf(Empty(SuperGetMv("MV_GFEEDIL",,"")), "", GetMv("MV_GFEEDIL"))}, },;
	{"MV_ERPGFE" , "ERP Integrado"                                    	, "C", 01 , 0,,{"","1=Datasul","2=Protheus","3=RM","4=Logix"}, {||GetMv("MV_ERPGFE") }, {|| oModel:GetValue("GFEX000_01", "MV_CADERP") == "1" }, },;
	{"MV_CDCLFR" , "Classificação de Frete Padrão"                    	, "C", 09 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_CDCLFR).Or.GFEExistC("GUB",,M->MV_CDCLFR,"GUB->GUB_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_CDCLFR") }, },;
	{"MV_EAIURL" , "Url EAI"                                          	, "C", 200, 0,,, {|| GetMv("MV_EAIURL")}, },;
	{"MV_EAIPORT", "Porta EAI"                                        	, "C", 50 , 0,,, {|| GetMv("MV_EAIPORT")}, },;
	{"MV_CADOMS" , "Origem dos Cadastros OMS"                         	, "C", 01 , 0,,{"1=OMS","2=SIGAGFE"}, {|| GetMv("MV_CADOMS") }, },;
	{"MV_PRITDF" , "Código Produto Registro de Entrada"               	, "C", TamSX3("B1_COD")[1] , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_PRITDF).Or.GFEExistC("SB1",,M->MV_PRITDF,"1==1")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_PRITDF")}, },;
	{"MV_TPOPEMB", "Tipo de Operação Padrão"                          	, "C", 10 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_TPOPEMB).Or.GFEExistC("GV4",,M->MV_TPOPEMB,"GV4->GV4_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| GetMv("MV_TPOPEMB")}, },;
	{"MV_DSESPF" , "Espécie Fatura"                                   	, "C", 02 , 0,,, {|| GetMv("MV_DSESPF") }, },;
	{"MV_DSEPRO" , "Espécie Provisão"                                 	, "C", 02 , 0,,, {|| GetMv("MV_DSEPRO") }, },;
	{"MV_DSESCT" , "Espécie Fatura Avulsa"                            	, "C", 02 , 0,,, {|| GetMv("MV_DSESCT") }, },;
	{"MV_DSOFIT" , "Código Item Documento Fiscal"                     	, "C", 16 , 0,,, {|| GetMv("MV_DSOFIT") }, },;
	{"MV_DSOFDT" , "Data Transação Documento Fiscal"                  	, "C", 01 , 0,,{"1=Entrada","2=Financeira","3=Informada"}, {|| GetMv("MV_DSOFDT") }, },;
	{"MV_DSICCD" , "Imposto ICMS Retido"                              	, "C", 05 , 0,,, {|| GetMv("MV_DSICCD") }, },;
	{"MV_DSICCL" , "Classificação ICMS Retido"                        	, "C", 05 , 0,,, {|| GetMv("MV_DSICCL") }, },;
	{"MV_DSISCD" , "Imposto ISS Retido"                               	, "C", 05 , 0,,, {|| GetMv("MV_DSISCD") }, },;
	{"MV_DSISCL" , "Classificação ISS Retido"                         	, "C", 05 , 0,,, {|| GetMv("MV_DSISCL") }, },;
	{"MV_MATREX" , "Matriz de Tradução Externa"                       	, "C", 08 , 0,,, {|| GetMv("MV_MATREX") }, },;
	{"MV_DSESCO" , "Espécie Contrato"                                 	, "C", 02 , 0,,, {|| GetMv("MV_DSESCO") }, },;
	{"MV_DSIRCD" , "Imposto IRRF"                                    	, "C", 05 , 0,,, {|| GetMv("MV_DSIRCD") }, },;
	{"MV_DSIRCL" , "Classificação IRRF"                               	, "C", 05 , 0,,, {|| GetMv("MV_DSIRCL") }, },;
	{"MV_DSIACD" , "Imposto INSS Autônomo"                            	, "C", 05 , 0,,, {|| GetMv("MV_DSIACD") }, },;
	{"MV_DSIACL" , "Classificação INSS Autônomo"                      	, "C", 05 , 0,,, {|| GetMv("MV_DSIACL") }, },;
	{"MV_DSINCD" , "Código Imposto INSS Embarcador"                   	, "C", 05 , 0,,, {|| GetMv("MV_DSINCD") }, },;
	{"MV_DSINCL" , "Classificação Imposto INSS Embarc."            	    , "C", 05 , 0,,, {|| GetMv("MV_DSINCL") }, },;
	{"MV_ADINEM" , "Adc. INSS Embarc. RE"								, "C", 01 , 0,,{"1=Sim","2=Nao"}, {|| SuperGetMV('MV_ADINEM',,'2') }, } ,;
	{"MV_DSSSCD" , "Código Imposto SEST/SENAT"                        	, "C", 05 , 0,,, {|| GetMv("MV_DSSSCD") }, },;
	{"MV_DSSSCL" , "Classificação Imposto SEST/SENAT"                 	, "C", 05 , 0,,, {|| GetMv("MV_DSSSCL") }, },;
	{"MV_XMLDIR" , "Diretório do XML Totvs Colaboração"               	, "C", 99 , 0,,, {|| GetMv("MV_XMLDIR") }, } ,;
	{"MV_GFEI19" , "Contrato com RH"                                  	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI19',,'1') }, } ,;
	{"MV_GFEI20" , "Data Integração Faturamento"                      	, "C", 08 , 0,,{"1=Automática","2=Não Integrar"}, {||SuperGetMV("MV_GFEI20",,'2') }, },;
	{"MV_GFEBI01", "Freight Expenses Fact"                            	, "C", 50 , 0,,, {|| SuperGetMV('MV_GFEBI01',,'') }, } ,;
	{"MV_GFEBI02", "Freight Occurrence Fact"                          	, "C", 50 , 0,,, {|| SuperGetMV('MV_GFEBI02',,'') }, } ,;
	{"MV_GFEBI03", "Freight LeadTime Fact"                            	, "C", 50 , 0,,, {|| SuperGetMV('MV_GFEBI03',,'') }, } ,;
	{"MV_EMPBI"  , "Empresa BI"                                    		, "C", 15 , 0,,, {|| SuperGetMV('MV_EMPBI',,'')   }, } ,;
	{"MV_FILBI"  , "Filial BI"                                    		, "C", 15 , 0,,, {|| SuperGetMV('MV_FILBI',,'')   }, } ,;
	{"MV_GFEI10" , "Nota Fiscal de Entrada"                           	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI10',,'1') }, } ,;
	{"MV_GFEI11" , "Nota Fiscal de Saída"                             	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI11',,'1') }, } ,;
	{"MV_GFEI12" , "Carga"                                            	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI12',,'1') }, } ,;
	{"MV_GFEI13" , "Doc. Frete com Fiscal"                            	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI13',,'1') }, } ,;
	{"MV_GFEI14" , "Doc. Frete com Custo"                             	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI14',,'1') }, } ,;
	{"MV_GFEI15" , "Pré-fatura com Financeiro"                        	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI15',,'1') }, } ,;
	{"MV_GFEI16" , "Fatura com Financeiro"                            	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI16',,'1') }, } ,;
	{"MV_GFEI17" , "Contrato com Financeiro"                          	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI17',,'1') }, } ,;
	{"MV_GFEI18" , "Contrato com Custo"                               	, "C", 01 , 0,,, {|| SuperGetMV('MV_GFEI18',,'1') }, } ,;
	{"MV_DSDTAP" , "Data Integração Financeiro"                       	, "C", 01 , 0,,, {|| SuperGetMV('MV_DSDTAP',,'1') }, } ,;
	{"MV_DSDTRE" , "Data Integração Recebimento"                      	, "C", 01 , 0,,, {|| SuperGetMV('MV_DSDTRE',,'1') }, } ,;
	{"MV_ITEMTRP", "Integração por Item de Transporte"					, "C", 01 , 0,,{"1=Sim","2=Nao"}, {|| SuperGetMV('MV_ITEMTRP',,'2') }, } ,;
	{"MV_WSGFE"  , "URL do WebService"                                	, "C", 40 , 0,,, {|| SuperGetMV('MV_WSGFE' ,,'')  }, } ,;
	{"MV_WSINST" , "Nome da instância"                                	, "C", 20 , 0,,, {|| SuperGetMV('MV_WSINST',,'')  }, } ,;
	{"MV_FATGFE" , "Impede Faturamento?"	                         	, "C", 01 , 0,,{"1=Sim","2=Nao"} ,{|| SuperGetMv('MV_FATGFE',.F.,"2") }, } ,;
	{"MV_PROVCON", "Provisão Contábil"                      			, "C", 01 , 0,,{"1=Despesa Total","2=Despesa menos Impostos Recuperáveis","3=Despesa menos Impostos","4=Despesa e Impostos Recuperáveis"}, {|| GetMv("MV_PROVCON") }, },;
	{"MV_NTFGFE" , "Natureza da Fatura de Frete"                      	, "C", 10 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_NTFGFE) .Or.GFEExistC("SED",,M->MV_NTFGFE,"1==1")) ,FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| SuperGetMv("MV_NTFGFE",,"") }, },;
	{"MV_GFEVLIT", "Valor do Item"                          		   	, "C", 01 , 0,,{"1=Valor Bruto","2=Valor Total"} ,{|| SuperGetMv('MV_GFEVLIT',.F.,"1") }, } ,;
	{"MV_CPDGFE" , "Condição de Pagamento do Documento de Frete"      	, "C", 03 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_CPDGFE) .Or.GFEExistC("SE4",,M->MV_CPDGFE,"1==1")) ,FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| SuperGetMv("MV_CPDGFE",,"") }, },;
	{"MV_CDTPOP" , "Código de Operação da Carga"                      	, "C", 10 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_TPOPEMB).Or.GFEExistC("GV4",,M->MV_TPOPEMB,"GV4->GV4_SIT=='1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},, {|| SuperGetMv("MV_CDTPOP",,"") }, },;
	{"MV_INTGFE" , "Integracao com o TOTVS GFE"                       	, "L", 01 , 0,,{.T.,.F.},{|| SuperGetMv("MV_INTGFE",.F.,.F.) }, } ,;
	{"MV_INTGFE2", "Integracao Direta com TOTVS GFE"                  	, "C", 01 , 0,,{"1=Sim","2=Nao"} ,{|| SuperGetMv("MV_INTGFE2",.F.,"2") }, } ,;
	{"MV_GFELIM1", "Valor Máximo Frete Romaneio"                      	, "N", 10 , 2,,,{|| SuperGetMv("MV_GFELIM1",.F.,999999.99) }, } ,;
	{"MV_GFELAC1", "Ação Frete Romaneio Excedido"                     	, "C", 01 , 0,,{"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"} ,{|| SuperGetMv("MV_GFELAC1",.F.,"0") }, } ,;
	{"MV_GFELIM2", "Valor Máximo Frete Cálculo"                       	, "N", 10 , 2,,,{|| SuperGetMv("MV_GFELIM2",.F.,999999.99) }, } ,;
	{"MV_GFELAC2", "Ação Frete Cálculo Excedido"                      	, "C", 01 , 0,,{"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"} ,{|| SuperGetMv("MV_GFELAC2",.F.,"0") }, } ,;
	{"MV_GFELIM3", "% Max Frete/Valor Carga"                          	, "N", 08 , 2,,,{|| SuperGetMv("MV_GFELIM3",.F.,9999.99) }, } ,;
	{"MV_GFELAC3", "Ação % Frete/Valor Excedido"                     	, "C", 01 , 0,,{"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"} ,{|| SuperGetMv("MV_GFELAC3",.F.,"0") }, } ,;
	{"MV_GFELIM4", "Val Max Frete/Peso Carga (Ton)"                   	, "N", 09 , 3,,,{|| SuperGetMv("MV_GFELIM4",.F.,9999.999) }, } ,;
	{"MV_GFELAC4", "Ação Val Frete/Peso Excedido"                     	, "C", 01 , 0,,{"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"} ,{|| SuperGetMv("MV_GFELAC4",.F.,"0") }, } ,;
	{"MV_GFEOVP" , "Operadora Vale Pedágio"                          	, "C", 14 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_GFEOVP).Or.GFEExistC("GU3",,M->MV_GFEOVP,"GU3->GU3_SIT=='1' .And. GU3->GU3_FORN == '1'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO}, ,{|| SuperGetMv("MV_GFEOVP",.F.,"") }, } ,;
	{"MV_EMITMP" , "Código do Emitente"                             	, "C", 01 , 0,,{"0=CNPJ/CPF","1=Numeração própria"}, {||SuperGetMv("MV_EMITMP",.F.,"0") }, {|| oModel:GetValue("GFEX000_01", "MV_INTGFE2") == "1" }, },;
	{"MV_ESCTBAT", "Critério de seleção Cálculo Automático"      	 	, "C", 01 , 0,,{"1=Menor Valor Frete","2=Menor Prazo Entrega"} 	  ,{|| SuperGetMv("MV_ESCTBAT",.F.,"1") }, },;
	{"MV_ICMSST" , "ICMS ST"      	 									, "C", 01 , 0,,{"1=com Direito a Crédito","2=sem Direito a Crédito"} 	  ,{|| SuperGetMv("MV_ICMSST",.F.,"1") },{|| oModel:GetValue("GFEX000_01", "MV_GFECRIC") == "1" }, },;
	{"MV_TMSGFE" , "Redespachos"                                    	, "L", 01 , 0,,{.T.,.F.},{|| SuperGetMv("MV_TMSGFE",.F.,.F.) }, } ,;
	{"MV_MOTCAN" , "Motivo Cancelamento Agendamento"                  	, "C", 01 , 0,,{"1=Obrigatório","2=Opcional"}, {|| GetMv("MV_MOTCAN") }, },;
	{"MV_GFEPVE" , "Permite incluir veículo na portaria?"           	, "C", 01 , 0,,{"1=Sim","2=Não"},{|| SuperGetMv("MV_GFEPVE",.F.,"2") }, } ,;
	{"MV_GFECPL" , "Código do veículo"              				   	, "C", 01 , 0,,{"1=Sugerido pelo sistema","2=Placa do veículo"},{|| SuperGetMv("MV_GFECPL",.F.,"2") }, } ,;
	{"MV_GFEPMT" , "Permite incluir motorista na portaria?"         	, "C", 01 , 0,,{"1=Sim","2=Não"},{|| SuperGetMv("MV_GFEPMT",.F.,"2") }, } ,;
	{"MV_GFEPP01", "% Tolerância PBT"         							, "N", 03 , 0,,,{|| SuperGetMv("MV_GFEPP01",.F.,000) }, } ,;
	{"MV_GFEPP02", "% Tolerância Peso Mínimo Doc Carga"         		, "N", 03 , 0,,,{|| SuperGetMv("MV_GFEPP02",.F.,000) }, } ,;
	{"MV_GFEPP03", "% Tolerância Peso Máximo Doc Carga"         		, "N", 03 , 0,,,{|| SuperGetMv("MV_GFEPP03",.F.,000) }, } ,;
	{"MV_GFEPP04", "Permite relacionar mais de 1 romaneio nas movimentações", "L", 01 , 0,,{.T.,.F.},{|| SuperGetMv("MV_GFEPP04",.F.,.T.) }, } ,;
	{"MV_ATUCTRC", "Nota de Rateio no Fiscal"                       	, "C", 01 , 0,,{"1=Atualiza pelo GFE","2=Atualiza pelo Recebimento"} ,{|| SuperGetMv("MV_ATUCTRC",.F.,"1") }, } ,;
	{"MV_TMS2GFE", "Ocorrências"  				                      	, "L", 01 , 0,,{.T.,.F.} ,{|| SuperGetMv("MV_TMS2GFE",.F.,.F.) },{|| !Empty(SuperGetMv("MV_INTTMS",.F.,.F.)) .And. SuperGetMv("MV_INTTMS",.F.,.F.)} } ,;
	{"MV_REGOCO" , "Ocorrência Entrega"  				               	, "C", 01 , 0,,{"1=sem Ocorrência","2=com Ocorrência"} ,{|| SuperGetMv("MV_REGOCO",.F.,"1") }, } ,;
	{"MV_CDTIPOE", "Código Ocorrência Entrega"  				        , "C", 06 , 0, {|A,B,C,D| FWINITCPO(A,B,C), LRETORNO := (Empty(M->MV_CDTIPOE).Or.GFEExistC("GU5",,M->MV_CDTIPOE,"GU5->GU5_SIT=='1' .And. GU5->GU5_EVENTO == '4'")),FWCLOSECPO(A,B,C,LRETORNO),LRETORNO},,{|| SuperGetMv("MV_CDTIPOE",.F.,"") },{|| FWFldGet("MV_REGOCO")== "2"} }, ;
	{"MV_EMIPRO" , "Emitente Estimativa"  				               	, "C", 14 , 0,, ,{|| SuperGetMv("MV_EMIPRO",.F.,"") }, } ,;
	{"MV_TABPRO" , "Tabela Estimativa"  				               	, "C", 06 , 0,, ,{|| SuperGetMv("MV_TABPRO",.F.,"") }, } ,;
	{"MV_NEGPRO" , "Negociação Estimativa"  				           	, "C", 06 , 0,, ,{|| SuperGetMv("MV_NEGPRO",.F.,"") }, } ,;
	{"MV_LOGCONT", "Gera log de contabilização?"                        , "C", 01,  0,,{"1=Sim", "2=Não"}, {|| SuperGetMv("MV_LOGCONT", , "2") }, },;
	{"MV_PICOTR" , "PIS/COFINS Transferências"  				       	, "C", 06 , 0,,{"1=com Direito a Crédito", "2=sem Direito a Crédito"} ,{|| SuperGetMv("MV_PICOTR",.F.,"2") }, {|| oModel:GetValue("GFEX000_01", "MV_GFEPC") == "1" } } ,;
	{"MV_PDGPIS" , "Pedágio PIS/COFINS"		 				       		, "C", 01 , 0,,{"1=Sim", "2=Não"} ,{|| SuperGetMv("MV_PDGPIS",.F.,"2") }, } ,;
	{"MV_SERVTO" , "Serviço por Tipo de Ocorrência"              		, "C", 01 , 0,,{"1=Sim","2=Não"} ,{|| SuperGetMv("MV_SERVTO",.F.,"1") }, } ,;
	{"MV_DSESIM" , "Permite Eliminação Cálculo Simulado"           		, "L", 01 , 0,,{.T.,.F.} ,{|| SuperGetMv("MV_DSESIM",.F.,.F.) }, } ,;
	{"MV_CHVNFE" , "Consulta chave do CTE no Portal SEFAZ"      	  	, "L", 01 , 0,,{.T.,.F.} ,{|| SuperGetMv("MV_CHVNFE",.F.,.F.) }, } ,;
	{"MV_GFECVFA", "Calendário Vencimento Fatura Avulsa"                , "C", 01 , 0,,{"1=Conforme Cadastro Emitente", "2=Nunca", "3=Sempre"} ,{|| SuperGetMv("MV_GFECVFA",.F.,'1') }, } ,;
	{"MV_AMBCTEC", "Ambiente Neogrid para recebimento CT-e"         	, "C", 01 , 0,,{"1=Produção","2=Homologação"} ,{|| SuperGetMv("MV_AMBCTEC",.F.,"2") }, } ,;
	{"MV_AMBICOL", "Ambiente Neogrid para recebimento NF-e"          	, "C", 01 , 0,,{"1=Produção","2=Homologação"} ,{|| SuperGetMv("MV_AMBICOL",.F.,"2") },{||EnableTc1()} } ,;
	{"MV_CONFALL", "Confirma todos os documentos Colaboração?"       	, "C", 01 , 0,,{"S=Sim","N=Não"} ,{|| SuperGetMv("MV_CONFALL",.F.,"N") },{||EnableTc1()} } ,;
	{"MV_DOCSCOL", "Tipos de documentos que o TSS deve transmitir"   	, "C", 01 , 0,,{"0=Todos","1=NFe","2=CTe","3=NFSe","4=Somente Recebimento"} ,{|| SuperGetMv("MV_DOCSCOL",.F.,"0") }, {||EnableTc1()} } ,;
	{"MV_NRETCOL", "Quantidade de registros por importação do TSS"   	, "N", 04 , 0,, ,{|| SuperGetMv("MV_NRETCOL",.F.,10) }, {||EnableTc1()} } ,;
	{"MV_USERCOL", "Usuário Totvs Colaboração"  					   	, "C", 50 , 0,, ,{|| SuperGetMv("MV_USERCOL",.F.,"") }, {||EnableTc1()} } ,;
	{"MV_PASSCOL", "Senha Totvs Colaboração"  						   	, "C", 50 , 0,, ,{|| SuperGetMv("MV_PASSCOL",.F.,"") },{||EnableTc1()} } ,;
	{"MV_SPEDCOL", "Utiliza Totvs Colaboração?"     					, "C", 01 , 0,,{"S=Sim","N=Não"} ,{|| SuperGetMv("MV_SPEDCOL",.F.,"N") }, } ,;
	{"MV_SPEDURL", "URL de comunicação com TSS"  						, "C", 50 , 0,, ,{|| SuperGetMv("MV_SPEDURL",.F.,"") }, {||EnableTc1()}},;
	{"MV_GFETRP" , "Doc Carga x Romaneio"     					   		, "C", 01 , 0,,{'1=Sem restrição','2=Somente com o mesmo Transportador'} ,{|| SuperGetMv("MV_GFETRP",.F.,"1") }, },;
	{"MV_TESGFE" , "TES Doc. Frete"										, "C", 01 , 0,,{"1=Atribuído.Sistema","2=Informado.Usuário"} 				,{|| SuperGetMv("MV_TESGFE",.F.,"1") }, },;
	{"MV_SIGFE"  , "Solicita Info Integração?"  						, "C", 01 , 0,,{"1=Sim", "2=Não"} 												,{|| SuperGetMv("MV_SIGFE",.F.,"2") }, },;
	{"MV_GFEOPC" , "Grava Peso Cubado Calculado?"  						, "C", 01 , 0,,{"0=Não","1=Sim"} ,{|| SuperGetMv("MV_GFEOPC",.F.,"0") }, },;
	{"MV_CRIVAL" , "Valida critério com os itens do Doc. Carga"  		, "L", 01 , 0,,{.T.,.F.} ,{|| SuperGetMv("MV_CRIVAL",.F.,.F.) }, },;
	{"MV_TCNEW"  , "Tipos de documento transmitidos via TOTVS Colaboração 2.0"	, "C", 30 , 0,, ,{|| SuperGetMv("MV_TCNEW",.F.,"") },{|| FwFldGet( "MV_SPEDCOL" )  == "S" .And. FwFldGet( "MV_ERPGFE" )  != "1" } } ,;
	{"MV_VERCTE" , "Versão do CTe para Totvs Colaboração 2.0"			, "C", 10 , 0,,{"","2.00","3.10"}, {|| SuperGetMv("MV_VERCTE",.F.,"2.00") }, {||EnableTc2()} } ,;
	{"MV_NGOUT"  , "Diretório de saída Totvs Colaboração 2.0"			, "C", 200, 0,, ,{|| SuperGetMv("MV_NGOUT",.F.,"") }, {||EnableTc2()} } ,;
	{"MV_NGINN"  , "Diretório de entrada Totvs Colaboração 2.0"			, "C", 200, 0,, ,{|| SuperGetMv("MV_NGINN",.F.,"N") }, {||EnableTc2()} } ,;
	{"MV_GFETOTC", "Tempo de espera para processar retorno da consulta via Totvs Colaboração 2.0", "N", 03, 0,, ,{|| SuperGetMv("MV_GFETOTC",.F.,25) }, {||EnableTc2()} },;
	{"MV_GFEOCO" , "Data retroativa para ocorrência entrega."  			, "C", 01 , 0,,{"1=Não permite data retroativa","2=Somente ocorrências EDI","3=Todas ocorrências"} ,{|| SuperGetMv("MV_GFEOCO",.F.,"1") }, },;
	{"MV_TREENTR", "Local de entrega"							  		, "C", 01 , 0,,{'0=Origem e Destino','1=Trechos do Itinerário'},{|| SuperGetMv("MV_TREENTR",.F.,'0') }, },;
	{"MV_MTNRERP", "Mantém Numeração Embarque ERP?"						, "C", 01 , 0,,{"1=Sim","2=Não"},{|| SuperGetMv("MV_MTNRERP",.F.,"2") }, },;
	{"MV_NGLIDOS", "Diretório de arquivos lidos Totvs Colaboração 2.0"	, "C", 200, 0,, ,{|| SuperGetMv("MV_NGLIDOS",.F.,"N") }, {||EnableTc2()} },;	
	{"MV_RENTNP" , "Registrar Entrega de Documentos de Carga"         	, "C", 1  , 0,,{"1=Somente Trechos Pagos", "2=Todos os Trechos"}, {|| SuperGetMv("MV_RENTNP", .F., "1") }, },;
	{"MV_NRPF"   , "Numeração Título Provisão"         				  	, "C", 1  , 0,,{"1=Número Pré-fatura", "2=Filial+Número Pré-fatura"}, {|| SuperGetMv("MV_NRPF", .F., "1") }, } ;
}

	For nCont := 1 To Len(aCampos)
		oStruct:AddField(aCampos[nCont][2], aCampos[nCont][2], aCampos[nCont][1],aCampos[nCont][3],aCampos[nCont][4],aCampos[nCont][5],aCampos[nCont][6],aCampos[nCont][9],aCampos[nCont][7]/*@aVALUES*/,.F./*lOBRIG*/,aCampos[nCont][8]/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	Next

	oModel := MPFormModel():New("GFEX000", /*bPre*/, {|oModel| GFEX000VLD(oModel)}/*bPost*/, {|oModel|GFEX000COM(oModel)} /*bCommit*/, /*bCancel*/)
	oModel:AddFields("GFEX000_01", Nil,oStruct , /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetDescription("Parâmetros")
	oModel:GetModel("GFEX000_01"):SetDescription("Pré-faturas")
	oModel:SetPrimaryKey({"MV_MOTCAN"})

Return oModel

//------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oView   := Nil
	Local oStruct := FWFormViewStruct():New()
	Local oModel  := FWLoadModel("GFEX000")
	Local aCampos
	Local aFolder
	Local nCont

	Local cCadERP	:= SuperGetMv("MV_CADERP", .F., "1")  //
	Local cERPGFE := SuperGetMv("MV_ERPGFE", .F., "2")  //

	Local aValues := {"0=Nenhum","1=Filial","2=Tipo Operação","3=Item","4=Reg Comecial","5=Grupo Emitente","6=Tipo Doc Carga ","7=Classificação Frete","8=Tipo de Frete","9=Info Ctb 1","10=Info Ctb 2","11=Info Ctb 3","12=Info Ctb 4","13=Info Ctb 5","14=Representante","15=Unidade de Negócio","16=CFOP Item Doc Carga"}
	
    aCampos :=  {;
	{"MV_GFEOVP" , "Operadora Vale Pedágio"                        			, "C", "@!"            , "GU3FOR"  , "ExpRec"  ,              	, 																							, .T.},;
	{"MV_GFETRP" , "Doc Carga x Romaneio"                   	   			, "C", "@!"            ,		   , "ExpRec"  ,              	, {'1=Sem restrição','2=Somente com o mesmo Transportador'}									, .T.},;
	{"MV_MOTCAN" , "Motivo Cancelamento Agendamento"               			, "C", "@!"            ,           , "PatPort" , "GpGeral"    	, {"1=Obrigatório","2=Opcional"}   															, .T.},;
	{"MV_GFEPVE" , "Permite incluir veículo na portaria?"          			, "C", "@!"            ,           , "PatPort" , "GpPort"     	, {"1=Sim","2=Não"}  	   																	, .T.},;
	{"MV_GFECPL" , "Código do veículo"           							, "C", "@!"            ,           , "PatPort" , "GpPort"     	, {"1=Sugerido pelo sistema","2=Placa do veículo"}											, .T.},;
	{"MV_GFEPMT" , "Permite incluir motorista na portaria?"        			, "C", "@!"            ,           , "PatPort" , "GpPort"     	, {"1=Sim","2=Não"}                                                            			   	, .T.},;
	{"MV_GFEPP01", "% Tolerância PBT"                        				, "N", "@E 999"        , 		   , "PatPort" , "GpVlPeso"     , 																							, .T.},;
	{"MV_GFEPP02", "% Tolerância Peso Mínimo Doc Carga"          			, "N", "@E 999"        ,		   , "PatPort" , "GpVlPeso"     , 																							, .T.},;
	{"MV_GFEPP03", "% Tolerância Peso Máximo Doc Carga"           			, "N", "@E 999"        ,		   , "PatPort" , "GpVlPeso"   	, 																							, .T.},;
	{"MV_GFEPP04", "Permite relacionar mais de 1 romaneio nas movimentações", "C", "@!"   		   , 		   , "PatPort" , "GpGeral"		, 																							, .T.},;
	{"MV_TPGRP1" , "Grupo Contábil 1"                              			, "C", "@!"			   ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP2" , "Grupo Contábil 2"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP3" , "Grupo Contábil 3"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP4" , "Grupo Contábil 4"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP5" , "Grupo Contábil 5"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP6" , "Grupo Contábil 6"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_TPGRP7" , "Grupo Contábil 7"                              			, "C", "@!"            ,           , "Contab"  ,              	, aValues                                                                                   , .T.},;
	{"MV_PROVCON", "Provisão Contábil"                      	   			, "C", ""         	   ,           , "Contab"  ,    		    , {"1=Despesa Total","2=Despesa menos Impostos Recuperáveis","3=Despesa menos Impostos","4=Despesa e Impostos Recuperáveis"} , .T.},;
	{"MV_DTULFE" , "Data do Último Fechamento"                     			, "D", ""              ,           , "Contab"  ,              	,                                                                                           , .T.},;
	{"MV_TPGERA" , "Tipo de Geração Contábil"                      			, "C", "@!"            ,           , "Contab"  ,                , {"1=Automática","2=Sob Demanda"}                                                          , .T.},;
	{"MV_ESCTAB" , "Critério de seleção"                              		, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"    , {"1=Escolha do Usuário","2=Menor Valor Frete","3=Menor Prazo Entrega"}                    , .T.},;
	{"MV_ESCTBAT", "Critério de seleção Cálculo Automático"           		, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Menor Valor Frete","2=Menor Prazo Entrega"}                                           , .T.},;
	{"MV_CRIRAT" , "Critério de Rateio"                               		, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"","1=Peso Mercadoria","2=Valor Mercadoria","3=Volume","4=Quantidade"}                 , .T.},;
	{"MV_CRIVAL" , "Valida critério com os itens do Doc. Carga"    			, "L", "@!"            ,           , "CalcFret", "GrpGrlFrt"   	,                                                                                           , .T.},;
	{"MV_GFEOPC" , "Grava Peso Cubado Calculado?"                	   		, "C", "@!"            ,		   		, "CalcFret", "GrpGrlFrt"	, {'0=Não','1=Sim'}									, .T.},;
	{"MV_TREENTR", "Local de Entrega"                 	   					, "N", "@!"            ,		   		, "CalcFret", "GrpGrlFrt"	, {'0=Origem e Destino','1=Trechos do Itinerário'}												, .T.},;
	{"MV_CRIRAT2", "Critério de Rateio Frete Mín Romaneio"            		, "C", "@!"            ,           , "CalcFret", "GrpFMR"     	, {"1=Valor do Frete","2=Peso Carga","3=Valor Carga","4=Quantidade Itens","5=Volume Carga"} , .T.},;
	{"MV_CRIRAT3", "Valor usado Rateio/Frete Minimo por Romaneio"  			, "C", "@!"            ,           , "CalcFret", "GrpFMR"     	, {"1=Diferença","2=Total Frete Mínimo"}                                                    , .T.},;
	{"MV_UMPESO" , "Unidade de Medida para Quilogramas"               		, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	,                                                                                           , .T.},;
	{"MV_GFECRIC", "ICMS Frete"                                    			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=com Direito a Crédito","2=sem Direito a Crédito"}                                     , .T.},;
	{"MV_CRDPAR" , "Crédito ICMS"											, "C", "@!"			,			, "CalcFret", "GrpGrlFrt"	, {"1=Total","2=Parcial, conforme Itens Nota"}													, .T.},;
	{"MV_ICMSST" ,  "ICMS ST"                                      			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=com Direito a Crédito","2=sem Direito a Crédito"}                                     , .T.},;
	{"MV_GFEPC"  , "PIS/COFINS Frete"                              			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=com Direito a Crédito","2=sem Direito a Crédito"}                                     , .T.},;
	{"MV_PICOTR" , "PIS/COFINS Transferências"                     			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=com Direito a Crédito","2=sem Direito a Crédito"}                               		, .T.},;
	{"MV_PCPIS"  , "Alíquota PIS"                                  			, "N", "@E 99.99"      ,           , "CalcFret", "GrpGrlFrt"  	,                                                                                           , .T.},;
	{"MV_PCCOFI" , "Alíquota COFINS"                               			, "N", "@E 99.99"      ,           , "CalcFret", "GrpGrlFrt"  	,                                                                                           , .T.},;
	{"MV_ISSBAPI", "ISS no PIS/COFINS"                             			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Manter","2=Retirar"}                                                                  , .T.},;
	{"MV_ICMBAPI", "ICMS Ret no PIS/COFINS"                             	, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Manter","2=Retirar"}                                                                  , .T.},;
	{"MV_DIMRET",  "Imp Retido Componente"                             		, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Manter","2=Retirar"}                                                                  , .T.},;	
	{"MV_DRTLOG" , "Diretório LOG"                                 			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	,                                                                                           , .T.},;
	{"MV_LOGCALC", "Gera log de cálculo?"                          			, "C",                 ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Sim","2=Não"}                                                                        	, .T.},;
	{"MV_CALDEV" , "Valor Devolução"                               			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Permite Alterar","2=Não Permite Alterar"}                                             , .T.},;
	{"MV_CALREN" , "Valor Reentrega"                               			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Permite Alterar","2=Não Permite Alterar"}                                             , .T.},;
	{"MV_CALSER" , "Valor Serviço"                                 			, "C", "@!"            ,           , "CalcFret", "GrpGrlFrt"  	, {"1=Permite Alterar","2=Não Permite Alterar"}                                             , .T.},;
	{"MV_GFELIM1", "Valor Máximo Frete Romaneio"                   			, "N", "@E 999,999.99" ,           , "CalcFret", "GrpRomFrt"  	,                                                                                           , .T.},;
	{"MV_GFELAC1", "Ação Frete Romaneio Excedido"                  			, "C", "@!"            ,           , "CalcFret", "GrpRomFrt"  	, {"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"}                                            , .T.},;
	{"MV_GFELIM2", "Valor Máximo Frete Cálculo"                    			, "N", "@E 999,999.99" ,           , "CalcFret", "GrpClcFrt"  	,                                                                                           , .T.},;
	{"MV_GFELAC2", "Ação Frete Cálculo Excedido"                   			, "C", "@!"            ,           , "CalcFret", "GrpClcFrt"  	, {"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"}                                            , .T.},;
	{"MV_GFELIM3", "% Max Frete/Valor Carga"                       			, "N", "@E 9,999.99"   ,           , "CalcFret", "GrpClcFrt"  	,                                                                                           , .T.},;
	{"MV_GFELAC3", "Ação % Frete/Valor Excedido"                   			, "C", "@!"            ,           , "CalcFret", "GrpClcFrt"  	, {"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"}                                            , .T.},;
	{"MV_GFELIM4", "Val Max Frete/Peso Carga (Ton)"                			, "N", "@E 9,999.999"  ,           , "CalcFret", "GrpClcFrt"  	,                                                                                           , .T.},;
	{"MV_GFELAC4", "Ação Val Frete/Peso Excedido"                  			, "C", "@!"            ,           , "CalcFret", "GrpClcFrt"  	, {"0=Nenhuma","1=Alertar","2=Desfazer Cálculo"}                                            , .T.},;
	{"MV_TIPREG" , "Regionalização"                                			, "C", "@!"            ,           , "TabFrete",              	, {"1=de Terceiros","2=Própria"}                                                            , .T.},;
	{"MV_GFETAB1", "Estrutura de Tabelas de Frete"                 			, "C", "@!"            ,           , "TabFrete",              	, {"1=Uma por Transportador","2=Sem restrição"}                                             , .T.},;
	{"MV_APRTAB" , "Controle de Aprovação"                         			, "C", "@!"            ,           , "TabFrete",              	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_SERVTO" , "Serviço por Tipo de Ocorrência"                			, "C", "@!"            ,           , "TabFrete",              	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_PFENTR" , "Registro de Entrega"                           			, "C", "@!"            ,           , "PreFat"  , 			  	, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBNENT" , "Cálculo Normal"                                			, "C", "@!"            ,           , "DocFret" , 			 	, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBREDE" , "Cálculo Redespacho"                                		, "C", "@!"            ,           , "DocFret" , 			 	, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBCOMP" , "Cálculo Complementar"                          			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBREEN" , "Cálculo Reentrega"                             			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBDEV"  , "Cálculo Devolução"                             			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_OBSERV" , "Cálculo Serviços"                              			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Obrigatório","2=Opcional"}                                                            , .T.},;
	{"MV_CFOFR1" , "CFOP Estadual"                                 			, "C", "@!"            ,           , "DocFret" ,  				,                                                                                           , .T.},;
	{"MV_CFOFR2" , "CFOP Interestadual"                            			, "C", "@!"            ,           , "DocFret" ,  				,                                                                                           , .T.},;
	{"MV_GFEVLDT", "Identificação Única Doc Frete"                 			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Número","2=Número e Série","3=Número, Série e Data de Emissão"}                       , .T.},;
	{"MV_VLCNPJ" , "Transportador Doc Frete"                       			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Somente Transp Nota ", "2=Considera mesma raiz CNPJ"}                       			, .T.},;
	{"MV_GFEVLFT", "Identificação Única Fatura"                    			, "C", "@!"            ,           , "DocFret" ,  				, {"1=Número","2=Número e Série","3=Número, Série e Data de Emissão"}                       , .T.},;
	{"MV_PDGPIS" , "Pedágio PIS/COFINS"		 				       			, "C", "@!"            ,           , "DocFret" ,				, {"1=Sim", "2=Não"} 																		, .T.},;
	{"MV_CHVNFE" , "Consulta chave do CTE no Portal SEFAZ"         			, "L", "@!"            ,           , "DocFret" , 				, 																							, .T.},;
	{"MV_GFECVFA", "Calendário Vencimento Fatura Avulsa"         			, "C", "@!"            ,           , "DocFret" , 				, {"1=Conforme Cadastro Emitente", "2=Nunca", "3=Sempre"}					, .T.},;
	{"MV_DCOUT"  , "Confere Dados da Carga?"                       			, "C", "@!"            ,           , "AudiFret", "GrpDF"      	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_DCABE"  , "Valor Detalhado"                               			, "C", "@!"            ,           , "AudiFret", "GrpDF"      	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_DCTOT"  , "Valor Total"                                   			, "C", "@!"            ,           , "AudiFret", "GrpDF"      	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_DCVAL"  , "Diferença Máxima de Valor"                     			, "N", "@E 99,999.99"  ,           , "AudiFret", "GrpDF"      	,                                                                                           , .T.},;
	{"MV_DCPERC" , "Diferença Máxima de Percentual"                			, "N", "@E 999.99"     ,           , "AudiFret", "GrpDF"      	,                                                                                           , .T.},;
	{"MV_DCNEG"  , "Diferença Menor"                               			, "C", "@!"            ,           , "AudiFret", "GrpDF"      	, {"1=Aprovar","2=Conferir"}                                                                , .T.},;
	{"MV_CFCONPG", "Data Vencimento"                               			, "C", "@!"            ,           , "AudiFret", "GrpFat"     	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_CFAGRUP", "Agrupamento"                                   			, "C", "@!"            ,           , "AudiFret", "GrpFat"     	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_CFVLFAT", "Valor"                                         			, "C", "@!"            ,           , "AudiFret", "GrpFat"     	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_CFVLVAR", "Diferença Máxima de Valor"                     			, "N", "@E 99,999.99"  ,           , "AudiFret", "GrpFat"     	,                                                                                           , .T.},;
	{"MV_CFPCVAR", "Diferença Máxima de Percentual"                			, "N", "@E 999.99"     ,           , "AudiFret", "GrpFat"     	,                                                                                           , .T.},;
	{"MV_PFOBRIG", "PF Obrigatória"          				    			, "C", "@!"		       ,           , "AudiFret", "GrpFat"     	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_BASIRF" , "% Base IRRF"                                   			, "N", "@E 999.99"     ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_DEDINS" , "INSS Base IRRF"                                			, "C", "@!"            ,           , "ContAuto",              	, {"1=Descontar","2=Manter"}                                                                , .T.},;
	{"MV_DEDSES" , "SEST Base IRRF"                                			, "C", "@!"            ,           , "ContAuto",              	, {"1=Descontar","2=Manter"}                                                                , .T.},;
	{"MV_MINIRF" , "Valor Mínimo IRRF"                             			, "N", "@E 99,999.99"  ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_BASINS" , "% Base INSS"                                   			, "N", "@E 999.99"     ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_PCINAU" , "% INSS Autônomo"                               			, "N", "@E 99.99"      ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_VLMXRE" , "Valor Máximo de INSS"                          			, "N", "@E 99,999.99"  ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_PCINEM" , "% INSS Embarcador"                             			, "N", "@E 999.99"     ,           , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_PCSEST" , "% SEST/SENAT"                                  			, "N", "@E 99.99"      ,       	   , "ContAuto",              	,                                                                                           , .T.},;
	{"MV_ESPDF1" , "Espécie CTR"                                   			, "C", "@!"            , "GVTFRT"  , "IntEDI"  ,              	,                                                                                           , .T.},;
	{"MV_ESPDF3" , "Espécie CT-e"                                  			, "C", "@!"            , "GVTFRT"  , "IntEDI"  ,              	,                                                                                           , .T.},;
	{"MV_ESPDF2" , "Espécie NFST"                                  			, "C", "@!"            , "GVTFRT"  , "IntEDI"  ,              	,                                                                                           , .T.},;
	{"MV_REGOCO" , "Ocorrência Entrega"                            			, "C", "@!"            ,    	   , "IntEDI"  ,              	, {"1=sem Ocorrência","2=com Ocorrência"}		                                       		, .T.},;
	{"MV_CDTIPOE", "Código Ocorrência Entrega"                     			, "C", "@!"            , "GU5ENT"  , "IntEDI"  ,              	, 													                                       	, .T.},;
	{"MV_GFEOCO" , "Data retroativa para ocorrência entrega"    			, "C", "@!"            ,           , "IntEDI"		,				, {"1=Não permite data retroativa","2=Somente ocorrências EDI","3=Todas ocorrências"}      , .T.},;
	{"MV_GFEEDIL", "Tipo de geração de Log"                        			, "C", "@!"            ,           , "IntEDI"  ,              	, {"", "1=Não Gerar","2=Normal","3=Modo Debug","4=Modo Console"}                            , .T.},;
	{"MV_CDCLFR" , "Classificação de Frete Padrão"                 			, "C", "@!"            , "GUB"     , "IntERP"  , "PdSug"      	,                                                                                           , .T.},;
	{"MV_CADERP" , "Origem dos Cadastros"                          			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=ERP","2=SIGAGFE"}                                                                     , .T.},;
	{"MV_ERPGFE" , "ERP Integrado"                                 			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=Datasul","2=Protheus","3=RM","4=Logix","5=Outro"}                                     , .T.},;
	{"MV_GFEI13" , "Doc. Frete Fiscal"                             			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_GFEI14" , "Doc. Frete Custo"                              			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_GFEI15" , "Pré-fatura Financeiro"                         			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_GFEI16" , "Fatura Financeiro"                             			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_GFEI17" , "Contrato Financeiro"                           			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_GFEI18" , "Contrato Custo"                                			, "C", "@!"            ,           , "IntERP"  , "OpInt1"     	, {"1=sob Demanda","2=Automática","3=Não integrar"}                                         , .T.},;
	{"MV_XMLDIR" , "Diretório do XML Totvs Colaboração"            			, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	,                                                                                           , .T.},;
	{"MV_EAIURL" , "Url EAI"                                       			, "C", ""              ,           , "IntERP"  , "Comun"      	,                                                                                           , .T.},;
	{"MV_EAIPORT", "Porta EAI"                                     			, "C", ""              ,           , "IntERP"  , "Comun"      	,                                                                                           , .T.},;
	{"MV_SPEDCOL", "Utiliza Totvs Colaboração?"     				  	 	, "C", "@!"            ,           , "TotvsCol", "ComunTC"     		, {"S=Sim","N=Não"}                                                                  , .T.},;
	{"MV_AMBCTEC", "Ambiente Neogrid para recebimento CT-e"        			, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	, {"1=Produção","2=Homologação"}                                                            , .T.},;
	{"MV_AMBICOL", "Ambiente Neogrid para recebimento NF-e"        			, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	, {"1=Produção","2=Homologação"}                                                            , .T.},;
	{"MV_CONFALL", "Confirma todos os documentos Colaboração?"      		, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	, {"S=Sim","N=Não"}                                                                         , .T.},;
	{"MV_DOCSCOL", "Tipos de documentos que o TSS deve transmitir" 			, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	, {"0=Todos","1=NFe","2=CTe","3=NFSe","4=Somente Recebimento"}                              , .T.},;
	{"MV_SPEDURL", "URL de comunicação com TSS"  				  		 	, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	,                                                                                      		, .T.},;
	{"MV_NRETCOL", "Quantidade de registros por importação do TSS" 			, "N", "@E 9999"       ,           , "TotvsCol", "ComunTC10"     	,                                                                                           , .T.},;
	{"MV_USERCOL", "Usuário"						  						, "C", "@!"            ,           , "TotvsCol", "ComunTC10"     	,                                                                                      		, .T.},;
	{"MV_PASSCOL", "Senha"						         				   	, "C", "@*"            ,           , "TotvsCol", "ComunTC10"     	,                                                                                  		 , .T.},;
	{"MV_INTGFE" , "GFE Ativo"                                     			, "L", "@!"            ,           , "IntProt" , "GpGerais"   	,                                                                                           , .T.},;
	{"MV_INTGFE2", "Modo Integração"                               			, "C", "@!"            ,           , "IntProt" , "GpGerais"   	, {"1=Direta","2=Com EAI/ESB"}                                                              , .T.},;
	{"MV_EMITMP" , "Código do Emitente"                            			, "C", "@!"            ,           , "IntProt" , "GpGerais"   	, {"0=CNPJ/CPF","1=Numeração Própria"}                                                     	, .T.},;
	{"MV_GFEI11" , "Nota Fiscal de Saída"                          			, "C", "@!"            ,           , "IntProt" , "GpFatura"   	, {"1=Integrar","2=Não integrar"}                                                           , .T.},;
	{"MV_FATGFE" , "Impede Faturamento?"                           			, "C", "@!"            ,           , "IntProt" , "GpFatura"   	, {"1=Sim","2=Nao"}                                                                         , .T.},;
	{"MV_GFEVLIT", "Valor do Item"                          	   			, "C", "@!"            ,           , "IntProt" , "GpFatura"   	, {"1=Valor Bruto","2=Valor Total"}                                                        	, .T.},;
	{"MV_GFEI12" , "Carga"                                         			, "C", "@!"            ,           , "IntProt" , "GpOms"      	, {"1=Integrar","2=Não integrar"}                                                           , .T.},;
	{"MV_CADOMS" , "Origem dos Cadastros OMS"                      			, "C", "@!"            ,           , "IntProt" , "GpOms"      	, {"1=OMS","2=SIGAGFE"}                                                                     , .T.},;
	{"MV_CDTPOP" , "Tipo Operação Padrão"                          			, "C", "@!"            , "GV4"     , "IntProt" , "GpOms"      	,                                                                                           , .T.},;
	{"MV_GFEI10" , "Nota Fiscal de Entrada"                        			, "C", "@!"            ,           , "IntProt" , "GpMate"     	, {"1=Integrar","2=Não integrar"}                                                           , .T.},;
	{"MV_CPDGFE" , "Cond. Pagto. Padrao"                           			, "C", "@!"            , "SE4"     , "IntProt" , "GpMate"     	,                                                                                           , .T.},;
	{"MV_PRITDF" , "Código Produto Registro de Entrada"            			, "C", "@!"            , "SB1"     , "IntProt" , "GpMate"     	,                                                                                           , .T.},;
	{"MV_NTFGFE" , "Natureza Título a Pagar"                       			, "C", "@!"            , "SED"     , "IntProt" , "GpFinan"    	,                                                                                           , .T.},;
	{"MV_TMSGFE" , "Redespachos"                                   			, "L", "@!"            ,           , "IntProt" , "GpTMS"  	 	,                                                                                           , .T.},;
	{"MV_TMS2GFE", "Ocorrências"                                   			, "L", "@!"            ,           , "IntProt" , "GpTMS"   	 	,                                                                                           , .T.},;
	{"MV_WSGFE"  , "URL do WebService"                             			, "C", "@!"            ,           , "IntDS"   , "GrpCfg"     	,                                                                                           , .T.},;
	{"MV_WSINST" , "Nome da instância"                             			, "C", "@!"            ,           , "IntDS"   , "GrpCfg"     	,                                                                                           , .T.},;
	{"MV_TPOPEMB", "Tipo de Operação Padrão"                       			, "C", "@!"            , "GV4"     , "IntDS"   , "GrpGrl"     	,                                                                                           , .T.},;
	{"MV_DSDTRE" , "Data Integração Recebimento"                   			, "C", "@!"            ,           , "IntDS"   , "GrpGrl"     	, {"1=Data Corrente","2=Data Criação","3=Informada Usuário","4=Financeiro"}   			   	, .T.},;
	{"MV_ITEMTRP", "Integração por Item de Transporte"             			, "C", "@!"            ,           , "IntDS"   , "GrpGrl"     	, {"1=Sim","2=Não"}   			   															, .F.},;
	{"MV_DSOFDT" , "Data Transação Documento Fiscal"               			, "C", "@!"            ,           , "IntDS"   , "GrpFsc"     	, {"1=Entrada","2=Financeira","3=Informada"}                                                , .T.},;
	{"MV_DSOFIT" , "Código Item Documento Fiscal"                  			, "C", "@!"            ,           , "IntDS"   , "GrpFsc"     	,                                                                                           , .T.},;
	{"MV_DSDTAP" , "Data Integração Financeiro"                    			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	, {"1=Data Corrente","2=Data Criação","3=Informada Usuário"}                                , .T.},;
	{"MV_DSESPF" , "Espécie Fatura"                                			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSEPRO" , "Espécie Provisão"                              			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSESCT" , "Espécie Fatura Avulsa"                         			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSICCD" , "Cód. Imposto ICMS Retido"                      			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSICCL" , "Classificação ICMS Retido"                     			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSISCD" , "Cód. Imposto ISS Retido"                       			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_DSISCL" , "Classificação ISS Retido"                      			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_MATREX" , "Matriz de Tradução Externa"                    			, "C", "@!"            ,           , "IntDS"   , "GrpFin"     	,                                                                                           , .T.},;
	{"MV_NRPF"   , "Numeração Título Provisão"         						, "C", "@!"  			  ,           , "IntDS"   , "GrpFin"      , {"1=Número Pré-fatura", "2=Filial+Número Pré-fatura"}                                     , .T.},;
	{"MV_DSESCO" , "Espécie Contrato"                              			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSIRCD" , "Cód. Imposto IRRF"                             			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSIRCL" , "Classif. IRRF"                                 			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSIACD" , "Cód. Imposto INSS Autônomo"                    			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSIACL" , "Classif. INSS Autônomo"                        			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSINCD" , "Cód. Imposto INSS Embarcador"                  			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSINCL" , "Classif. Imposto INSS Embarc."              			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_ADINEM" , "Adc. INSS Embarc. RE"                  					, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	, {"1=Sim","2=Não"}                                                                         , .T.},;
	{"MV_DSSSCD" , "Cód. Imposto SEST/SENAT"                       			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_DSSSCL" , "Classif. Imposto SEST/SENAT"                   			, "C", "@!"            ,           , "IntDS"   , "GrpFna"     	,                                                                                           , .T.},;
	{"MV_GFEI19" , "Contrato RH"                                   			, "C", "@!"            ,           , "IntDS"   , "OpInt2"     	, {"","1=sob Demanda","2=Automática","3=Não integrar"}                                      , .T.},;
	{"MV_GFEI20" , "Data Integração Faturamento"                   			, "C", ""              ,           , "IntDS"   , "OpInt2"     	, {"1=Automática","2=Não integrar"}                                     					, .T.},;
	{"MV_DSESIM" , "Permite Eliminação Cálculo Simulado"           			, "L", ""              ,           , "IntDS"   , "OpInt2"     	, 														                                    , .T.},;
	{"MV_GFEBI01", "Freight Expenses Fact"                         			, "C", ""              ,           , "IntDS"   , "GrpBI"      	,                                                                                           , .T.},;
	{"MV_GFEBI02", "Freight Occurrence Fact"                       			, "C", ""              ,           , "IntDS"   , "GrpBI"      	,                                                                                           , .T.},;
	{"MV_GFEBI03", "Freight LeadTime Fact"                         			, "C", ""              ,           , "IntDS"   , "GrpBI"      	,                                                                                           , .T.},;
	{"MV_EMPBI" , "Empresa BI"                                 				, "C", "@!"            ,           , "IntDS"   , "GrpBI"  	,                                                                                           , .T.},;
	{"MV_FILBI" , "Filial BI"                                 				, "C", "@!"            ,           , "IntDS"   , "GrpBI"  	,                                                                                           , .T.},;
	{"MV_ATUCTRC", "Nota de Rateio no Fiscal"                     			, "C", ""              , ""        , "IntDS"   , "GrpFsc"		, {"1=Atualiza pelo GFE","2=Atualiza pelo Recebimento"}										, .T.},;
	{"MV_MTNRERP", "Mantém Numeração Embarque ERP?"							, "C", "@!"			  ,				, "IntDS"	  , "OpInt2"		, {"1=Sim","2=Não"}																					 , .T.},; 
	{"MV_EMIPRO" , "Emitente Estimativa"                       	   			, "C", ""					, "GV9"     , "Contab"  , ""				, 																							, .T.},;
	{"MV_TABPRO" , "Tabela Estimativa"                      	   			, "C", ""					,           , "Contab"  , ""				, 																							, .T.},;
	{"MV_NEGPRO" , "Negociação Estimativa"                         			, "C", ""					,           , "Contab"  , ""				, 																							, .T.},;
	{"MV_LOGCONT", "Gera log de contabilização?"                   			, "C",						,           , "Contab"  , ""  			, {"1=Sim","2=Não"}                                                                        	, .T.},;
	{"MV_TESGFE" , "TES Doc. Frete"										    , "C", "@!"				,			, "IntProt"	, "GpMate"		, {"1=Atribuído.Sistema","2=Informado.Usuário"}												, },;
	{"MV_SIGFE"  , "Solicita Info Integração?"  							, "C", "@!"				,			, "IntProt"	, "GpMate"		, {"1=Sim", "2=Não"}																		, },;
	{"MV_TCNEW"  , "Tipos de documento transmitidos"						, "C", "@!"				,			, "TotvsCol", "ComunTC20"		,																							, },;
	{"MV_VERCTE" , "Versão do CTe"											, "C", "@!"				,			, "TotvsCol", "ComunTC20"		,{"","2.00","3.10"}																			, },;
	{"MV_NGOUT"  , "Diretório de saída"										, "C", "@!"				, 			, "TotvsCol", "ComunTC20"		,																							, },;
	{"MV_NGINN"  , "Diretório de entrada"									, "C", "@!"				,			, "TotvsCol", "ComunTC20"		,																							, },;
	{"MV_NGLIDOS", "Diretório de arquivos lidos"							, "C", "@!"				,			, "TotvsCol", "ComunTC20"		,																							, },;
	{"MV_GFETOTC", "Tempo de espera para processar retorno da consulta"		, "N", "@E 999"			,			, "TotvsCol", "ComunTC20"     	,                                                                              	, .T.},;  
	{"MV_RENTNP" , "Registrar Entrega de Documentos de Carga"         		, "C", "@!"  ,           , "ExpRec" , "", {"1=Somente Trechos Pagos", "2=Todos os Trechos"}, } ;
	}

	For nCont := 1 To Len(aCampos)
		AAdd(aCampos[nCont], GFEX000GTT(aCampos[nCont][1]))

	Next nCont


	aFolder := {{"ExpRec" ,"Expedição/Recebim"  }	,;
				{"PatPort" ,"Pátio/Portaria"  }	,;
				{"TabFrete","Tabela de Frete"    }	,;
				{"CalcFret","Cálculo de Frete"    }	,;
				{"PreFat"  ,"Pré-faturas"         }	,;
				{"DocFret" ,"Doc Frete/Fatura"  }	,;
				{"AudiFret","Auditoria de Frete"  }	,;
				{"ContAuto","Contrato Autônomo"  }	,;
				{"Contab"  ,"Contabilização"      }	,;
				{"TotvsCol","Totvs Colaboração"   }	,;
				{"IntEDI"  ,"Integração EDI"     }	,;
				{"IntERP"  ,"Integração ERP"     }	,;
				{"IntProt" ,"Integração Protheus"}	,;
				{"IntDS"   ,"Integração Datasul" }	}

	For nCont := 1 to Len(aFolder)
		oStruct:AddFolder(aFolder[nCont][1],aFolder[nCont][2])
	Next nCont

	oStruct:AddGroup("GrpDF" 	, "Documento de Frete", "AudiFret", 2) // "Documento de Frete"
	oStruct:AddGroup("GrpFat"	, "Fatura X Pré-Fatura", "AudiFret", 2) // "Fatura X Pré-Fatura"

	oStruct:AddGroup("GrpCfg"	, "Configuração", "IntDS", 2) // "Configuração"
	oStruct:AddGroup("GrpGrl"	, "Geral", "IntDS", 2) // "Geral"
	oStruct:AddGroup("GrpFsc"	, "Fiscal", "IntDS", 2) // "Fiscal"
	oStruct:AddGroup("GrpFin"	, "Financeiro", "IntDS", 2) // "Financeiro"
	oStruct:AddGroup("GrpFna"	, "Financeiro Autônomo", "IntDS", 2) // "Financeiro Autônomo"
	oStruct:AddGroup("OpInt1"	, "Opções de Integração", "IntDS", 2) // "Opções de Integração"
	oStruct:AddGroup("GrpBI" 	, "BI", "IntDS", 2) // "BI"

	oStruct:AddGroup("PdSug" 	, "Padrões Sugeridos"	 , "IntERP", 2) //"Padrões Sugeridos"
	oStruct:AddGroup("OpInt2" 	, "Opções de Integração", "IntERP", 2) // "Opções de Integração"
	oStruct:AddGroup("Comun" 	, "Comunicação"		 , "IntERP", 2) // "Comunicação"
	oStruct:AddGroup("ComunTC"  , "Geral" , "TotvsCol", 2) 
	oStruct:AddGroup("ComunTC10", "Versão 1.0" , "TotvsCol", 2) 
	oStruct:AddGroup("ComunTC20", "Versão 2.0" , "TotvsCol", 2) 

	oStruct:AddGroup("GpGerais"	, "Gerais"  , "IntProt", 2)
	oStruct:AddGroup("GpFatura"	, "SIGAFAT" , "IntProt", 2)
	oStruct:AddGroup("GpOms"   	, "SIGAOMS" , "IntProt", 2)
	oStruct:AddGroup("GpMate"  	, "SIGACOM" , "IntProt", 2)
	oStruct:AddGroup("GpFinan" 	, "SIGAFIN" , "IntProt", 2)
	oStruct:AddGroup("GpTMS"   	, "SIGATMS" , "IntProt", 2)

	oStruct:AddGroup("GrpGrlFrt", "Geral", "CalcFret", 2) // "Geral"
	oStruct:AddGroup("GrpRomFrt", "Romaneio", "CalcFret", 2) // "Geral"
	oStruct:AddGroup("GrpClcFrt", "Cálculo de Frete", "CalcFret", 2) // "Geral"
	oStruct:AddGroup("GrpFMR"	, "Frete Mínimo por Romaneio", "CalcFret", 2) // "Frete Mínimo Por Romaneio"

	oStruct:AddGroup("GpGeral"  , "Geral" 			 	, "PatPort", 2)
	oStruct:AddGroup("GpPort"   , "Portaria" 			, "PatPort", 2)
	oStruct:AddGroup("GpVlPeso" , "Validação Peso"	, "PatPort", 2)

	For nCont := 1 to len(aCampos)
		oStruct:AddField(aCampos[nCont][1], NTOC(nCont,32,2), aCampos[nCont][2] ,aCampos[nCont][10] , , aCampos[nCont][3], aCampos[nCont][4],/*bPICTVAR*/,aCampos[nCont][5], aCampos[nCont][9] /*lCANCHANGE*/,aCampos[nCont][6]/*cFOLDER*/,aCampos[nCont][7]/*cGRUP*/,aCampos[nCont][8]/*@aCOMBOVALUES*/,/*nMAXLENCOMBO*/," ",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	Next nCont

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "GFEX000_01" , oStruct, /*cLinkID*/ )
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddUserButton("Email", "MAGIC_BMP", {|oView| GFEX000EML(oView)}, ) // "Email"
	oView:AddUserButton("Filial x Emitente", "MAGIC_BMP", {|| GFEX000A()}, )

	If (cCadERP = "1") .AND. ( cERPGFE = "2")
		oView:AddUserButton("CFOP x CT-e", "MAGIC_BMP", {|| GFEX020() }, )
	EndIf

	oView:SetOwnerView("GFEX000_01","MASTER")

Return oView

//------------------------------------------------------------------------------------------------

Static Function GFEX000COM(oModel)
	Local oModelPF  := oModel:GetModel('GFEX000_01')
	Local nCont
	Local aCamposPF := oModelPF:GetStruct():GetFields()
	Local aOpGrp    := {"Nenhum","Filial","Tipo Operação","Item","Reg Comecial","Grupo Emitente","Tipo Doc Carga","Classificação Frete","Tipo de Frete","Info Ctb 1","Info Ctb 2","Info Ctb 3","Info Ctb 4","Info Ctb 5","Representante", "Unidade de Negócio","CFOP Item Doc Carga"}
	Local aGrpCmp   := {"GUF_GRP1","GUF_GRP2","GUF_GRP3","GUF_GRP4","GUF_GRP5","GUF_GRP6","GUF_GRP7"}
    Local cDIRXML
	Local cDIRLIDO   := "OLD\"
	
	For nCont := 1 To Len(aGrpCmp)

		dbSelectArea("SX3")
		SX3->( dbSetOrder(2) )
		If SX3->( dbSeek(aGrpCmp[nCont]) )

			RecLock("SX3", .F.)
				SX3->X3_TITULO := aOpGrp[(Val(oModel:GetValue("GFEX000_01", "MV_TP" + SubStr(aGrpCmp[nCont],5))) + 1)]
			MsUnlock("SX3")

		EndIf

	Next nCont

	For nCont := 1 To Len(aCamposPF)
		PUTMV(aCamposPF[nCont][3] , oModel:GetValue("GFEX000_01",aCamposPF[nCont][3]))
	Next nCont


	//Criação dos diretorios para Importações de CT-e
	//-- Prepara estrutura de diretorios
	cDIRXML:= GetMv("MV_XMLDIR")
	//Trata a string do campo caminho para importação - veificando se existe a barra no final
	If !Empty(cDIRXML)
		IF ISSRVUNIX()
			//if que verifica se a barra esta correta
			If AT("\",cDIRXML) > 0  //Linux Unix
			    While AT("\",cDIRXML) > 0
			    	cDIRXML := Stuff(cDIRXML,AT("\",cDIRXML),1,"/")
				Enddo
			Endif
			//if que insere a barra no final
			If right(cDIRXML,1) != "/"
				cDIRXML := cDIRXML + "/"
				PutMv("MV_XMLDIR",cDIRXML)
			EndIf
			//if que cria os diretórios
			If !ExistDir(cDIRXML)
				MakeDir(cDIRXML)
				MakeDir(cDIRXML +"/"+cDIRLIDO)
			ElseIf !ExistDir(cDIRXML + "/" + cDIRLIDO)
				MakeDir(cDIRXML +"/"+cDIRLIDO)
			EndIf
		Else
			//if que verifica se a barra esta correta
			If AT("/",cDIRXML) > 0  //Windows
				While AT("/",cDIRXML) > 0
			    	cDIRXML := Stuff(cDIRXML,AT("/",cDIRXML),1,"\")
				Enddo
			Endif
			//if que insere a barra no final
			If right(cDIRXML,1) != "\"
				cDIRXML := cDIRXML + "\"
				PutMv("MV_XMLDIR",cDIRXML)
			EndIf
			//if que cria os diretórios
			If !ExistDir(cDIRXML)
				MakeDir(cDIRXML)
				MakeDir(cDIRXML +"\"+cDIRLIDO)
			ElseIf !ExistDir(cDIRXML + "\" + cDIRLIDO)
				MakeDir(cDIRXML +"\"+cDIRLIDO)
			EndIf

		EndIf
	EndIf
Return .T.

//----------------------------------------------------------------------------------------------

Function GFEX000EML(oView)
	Local oDlg
	Local oGet
	Private cServer   := IIf( Empty(GetMv("MV_RELSERV")), Space(200), PadR(GetMv('MV_RELSERV'), 200))
	Private cEmail    := IIf( Empty(GetMv("MV_RELACNT")), Space(200), PadR(GetMv('MV_RELACNT'), 200) )
	Private cPass     := IIf( Empty(GetMv("MV_RELPSW")) , Space(20) , PadR(GetMv('MV_RELPSW') , 20))
	Private cContAuth := IIf( Empty(GetMv("MV_RELAUTH")), Space(200), PadR(GetMv('MV_RELAUTH'), 200))
	Private cPswAuth  := IIf( Empty(GetMv("MV_RELAPSW")), Space(20) , PadR(GetMv('MV_RELAPSW'), 20) )

	DEFINE MsDialog oDlg Title "Parâmetros de Email" From 0, 0 TO 175, 600 Of oDlg Pixel

	@   3,  3 Say "Servidor"       Size 40, 7 Pixel Of oDlg
	@  15,  3 Say "Conta Email"    Size 40, 7 Pixel Of oDlg
	@  27,  3 Say "Senha"          Size 40, 7 Pixel Of oDlg
	@  39,  3 Say "Conta Autentic" Size 40, 7 Pixel Of oDlg
	@  51,  3 Say "Senha Autentic" Size 40, 7 Pixel Of oDlg

	oGet := TGet():New(2, 45, {|u| If(Pcount( )>0, cServer := u, cServer ) }, oDlg, 248,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"cServer",,,,)
	oGet:cToolTip := "Parâmetro MV_RELSERV : " + GFEX000GTT("MV_RELSERV")

	oGet := TGet():New(14, 45, {|u| If(Pcount( )>0, cEmail := u, cEmail ) }, oDlg, 248,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"cEmail",,,,)
	oGet:cToolTip := "Parâmetro MV_RELACNT : " + GFEX000GTT("MV_RELACNT")

	oGet := TGet():New(26, 45, {|u| If(Pcount( )>0, cPass := u, cPass ) }, oDlg, 248,8,'@',,,,,,,.T.,,,{|| .T.},,,,,.T.,,"cPass",,,,)
	oGet:cToolTip := "Parâmetro MV_RELPSW : " + GFEX000GTT("MV_RELPSW")

	oGet := TGet():New(38, 45, {|u| If(Pcount( )>0, cContAuth := u, cContAuth ) }, oDlg, 248,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"cContAuth",,,,)
	oGet:cToolTip := "Parâmetro MV_RELAUTH : " + GFEX000GTT("MV_RELAUTH")

	oGet := TGet():New(50, 45, {|u| If(Pcount( )>0, cPswAuth := u, cPswAuth ) }, oDlg, 248,8,'@',,,,,,,.T.,,,{|| .T.},,,,,.T.,,"cPswAuth",,,,)
	oGet:cToolTip := "Parâmetro MV_RELAPSW : " + GFEX000GTT("MV_RELAPSW")

	@ 70, 205 Button "&Salvar" Size 36, 13 Message 'Salvar Parâmetros' Pixel Action Eval({|oDlg| GFEX000SV(), oDlg:End()}, oDlg)
	@ 70, 250 Button "&Fechar" Size 36, 13 Message 'Fechar'            Pixel Action oDlg:End()

	Activate MsDialog oDlg Centered

Return

//-----------------------------------------------------

Static Function GFEX000SV()

	PUTMV('MV_RELSERV', cServer)
	PUTMV('MV_RELACNT', cEmail)
	PUTMV('MV_RELPSW' , cPass)
	PUTMV('MV_RELAUTH', cContAuth)
	PUTMV('MV_RELAPSW', cPswAuth)

Return

//-----------------------------------------------------

Static Function GFEX000GTT(cPar)

Return AllTrim( Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESCRIC") + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC1")   + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC2"))   + ;
			    " | " + Alltrim(Posicione("SX6",1,xFilial("SX6")+cPar,"X6_VAR") )

//-----------------------------------------------------

Function GFEX000VLD(oModel)

	Local oMdlAdap := FWLoadModel("APCFG020")
	Local aAdapter := {} //{XX4_ROTINA,XX4_MODEL,XX4_SENDER,XX4_RECEIV,XX4_METODO,XX4_TPOPER,XX4_LOADRE,XX4_CHANEL,XX4_UNMESS,XX4_EXPFIL,bCondição de Exclusão}
	Local nCont, cOp

	If oModel:GetValue("GFEX000_01", "MV_CADERP") == "1" .And. Empty(oModel:GetValue("GFEX000_01", "MV_ERPGFE"))
		Help( ,, 'HELP',, "É necessário informar o campo ERP Integrado quando o campo Origem dos Cadastros é igual a ERP.", 1, 0)
		Return .F.
	EndIf

	//Validação que impede opção integração Automática x Data Informada (Fiscal e Financeiro)
	If (oModel:GetValue("GFEX000_01", "MV_GFEI16") == "2" .OR. oModel:GetValue("GFEX000_01", "MV_GFEI15") == "2" .OR. oModel:GetValue("GFEX000_01", "MV_GFEI17") == "2" ) ;
	.AND. oModel:GetValue("GFEX000_01", "MV_DSDTAP") == "3"
		Help( ,, 'HELP',, "Não é admitida a opção 'Data Informada' para o parâmetro 'Data Integração Financeiro' quando o tipo de uma ou mais integrações com o Financeiro é 'Automática'. Altere o(s) tipo(s) de integração para 'Sob Demanda' ou opte por 'Data Corrente' ou 'Data Criação' como 'Data de Integração Finaceiro'.", 1, 0)
		Return .F.
	EndIf

	If oModel:GetValue("GFEX000_01", "MV_EMITMP") == "1"
		dbSelectArea("GU3")
		If GU3->( FieldPos("GU3_CDERP") ) == 0
			Help( ,, 'HELP',, "Não é possível utilizar Código do Emitente com Númeração própria. (MV_EMITMP).", 1, 0)
			Return .F.
		EndIf
	EndIf

	If !Empty(oModel:GetValue("GFEX000_01", "MV_EMIPRO")) .Or. ;
	   !Empty(oModel:GetValue("GFEX000_01", "MV_TABPRO")) .Or. ;
	   !Empty(oModel:GetValue("GFEX000_01", "MV_NEGPRO"))

	   dbSelectArea("GVA")
	   GVA->( dbSetOrder(1) )

		If !GVA->( dbSeek(xFilial("GVA")+oModel:GetValue("GFEX000_01", "MV_EMIPRO")+oModel:GetValue("GFEX000_01", "MV_TABPRO")) )
			Help( ,, 'HELP',, "Tabela de frete de estimativa não encontrada (MV_EMIPRO + MV_TABPRO).", 1, 0)
			Return .F.
		EndIf

		dbSelectArea("GV9")
	   	GV9->( dbSetOrder(1) )

		If	GV9->( dbSeek(xFilial("GV9")+oModel:GetValue("GFEX000_01", "MV_EMIPRO")+oModel:GetValue("GFEX000_01", "MV_TABPRO")+oModel:GetValue("GFEX000_01", "MV_NEGPRO")) )
			If GV9->GV9_SIT == "1"
				Help( ,, 'HELP',, "Negociação da tabela de frete de estimativa deve estar com a situação 'Liberada' (MV_EMIPRO + MV_TABPRO + MV_NEGPRO).", 1, 0)
				Return .F.
			EndIf
		Else
			Help( ,, 'HELP',, "Negociação da tabela de frete de estimativa não encontrada (MV_EMIPRO + MV_TABPRO + MV_NEGPRO).", 1, 0)
			Return .F.
		EndIf

	EndIf

	If oModel:GetValue("GFEX000_01", "MV_INTGFE2") == "2"

		aAdapter := {{"GFEA044","GFEA044","2","1","2","1","GFE44REC"    ,"1","2",""								   					   																	     	, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI11') != '2'}  															}  ,;
					 {"GFEA050","GFEA050","2","1","2","1","GFEA050EAI"  ,"1","2",""									   																						 	, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI12') != '2'}  															}  ,;
					 {"GFEA055","GFEA055","1","1","2","1",""		    ,"1","2","GWJ_SITFIN=='2'  .OR. GWJ_SITFIN=='5'"																						, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI15') != '3'}  															}  ,;
					 {"GFEA065","GFEA065","1","1","2","1",""		    ,"1","2","GW3_SITFIS== '2' .OR. GW3_SITFIS== '5' .OR. GW3_SITREC== '2' .OR. GW3_SITREC== '5'"										 	, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI13') != '3' .OR. oModel:GetValue('GFEX000_01', 'MV_GFEI14') != '3'} 	}  ,;
					 {"GFEA070","GFEA070","1","1","2","1",""		    ,"1","2","GW6_SITFIN== '2' .OR. GW6_SITFIN=='5'"																						, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI16') != '3'}  															}  ,;
					 {"GFEA100","GFEA100","1","1","2","1",""		    ,"1","2","GW2_SITFIN== '2' .OR. GW2_SITFIN== '5' .OR. GW2_SITRH== '2' .OR. GW2_SITRH== '5'.OR. GW2_SITREC== '2' .OR. GW2_SITREC== '5'"	, {|| oModel:GetValue('GFEX000_01', 'MV_GFEI17') != '3' .OR. oModel:GetValue('GFEX000_01', 'MV_GFEI18') != '3' .OR. oModel:GetValue('GFEX000_01', 'MV_GFEI19') != '3' } }  ,;
					 {"GFEA011","GFEA011","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '1'}															}  ,;
					 {"GFEA012","GFEA012","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '2' .AND. oModel:GetValue('GFEX000_01', 'MV_CADOMS') == '1'}	}  ,;
					 {"GFEA015","GFEA015","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') != '5'}															}  ,;
					 {"GFEA020","GFEA020","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') != '5'}															}  ,;
					 {"GFEA043","GFEA043","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '1'}															}  ,;
					 {"GFEA045","GFEA045","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '2' .AND. oModel:GetValue('GFEX000_01', 'MV_CADOMS') == '1'}	}  ,;
					 {"GFEA046","GFEA046","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '2' .OR. (oModel:GetValue('GFEX000_01', 'MV_ERPGFE') == '2' .AND. oModel:GetValue('GFEX000_01', 'MV_CADOMS') == '1')}}  ,;
					 {"GFEA089","GFEA089","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') != '5'}															}  ,;
					 {"GFEA090","GFEA090","2","1","2","1",""			,"1","2","" 																															, {|| oModel:GetValue('GFEX000_01', 'MV_ERPGFE') != '5'}															}	}

    	//Rotina que inclui e exclui os adapters dependendo do resultado do bloco de codigo da posição 11 do array
		For nCont := 1 to len(aAdapter)
		   	If (oModel:GetValue("GFEX000_01", "MV_ERPGFE") != "5" .AND. nCont <= 6) .OR.  nCont > 6
				If EVAL(aAdapter[nCont][11])
			    	cRet :=	Adapter("1",oMdlAdap,aAdapter[nCont]) //"1" significa incluir
		    		If !Empty(cRet)
				    	Help( ,, 'HELP',, cRet , 1, 0)
	    			EndIf
				Else
					cRet :=	Adapter("2",oMdlAdap,aAdapter[nCont])   //"2" significa excluir
					If !Empty(cRet)
						Help( ,, 'HELP',, cRet , 1, 0)
		    		EndIf
				EndIf
	  		EndIf
		Next nCont
	EndIf

	If !Empty(SuperGetMv("MV_INTTMS",.F.,.F.)) .And. SuperGetMv("MV_INTTMS",.F.,.F.)
		If !Empty(FWFldGet("MV_TMSGFE")) .And. !FWFldGet("MV_TMSGFE") ;
		.And. GfeVerCmpo({"GU5_OCOTMS"}) .And. !Empty(FWFldGet("MV_TMS2GFE")) .And. FWFldGet("MV_TMS2GFE")
			Help(,, 'HELP',, "Quando a integração de ocorrências com o TMS está ativo (MV_TMS2GFE,Integração Protheus), a integração de redespachos também deve estar ativo(MV_TMSGFE)",1,0)
			Return .F.
		EndIf
	EndIf
	
	//Validação de utilização do Totvs Colaboração 2.0
	//A mesma regra existe no GFEA118.
	//Lógica copiada da função ColabGeneric.prw
	If FWFldGet("MV_SPEDCOL") == "S" .And. ( ("0" $ AllTrim(FWFldGet("MV_TCNEW"))) .Or. ("6" $ AllTrim(FWFldGet("MV_TCNEW")))) //0-Todos / 6-Recebimento
		If ((!FindFunction("FWLSEnable") .Or. !FWLSEnable(TOTVS_COLAB_ONDEMAND)) .and. !FwEmpTeste())
			Help(,, 'HELP',, "Ambiente não licenciado para o modelo TOTVS Colaboração 2.0. O campo Tipos de documento transmitidos não pode conter 0 e 6.",1,0)
			Return .F.	
		EndIf
	EndIf 	

Return .T.

/*-------------------------------------------------------*/
//Cria e Exclui automaticamente os adapters
/*-------------------------------------------------------*/

Static Function Adapter(cStatus,oMdlAdap,aCampos)

	Local cRet := ''

	If cStatus == "1"

		dbSelectArea("XX4")
		dbSetorder(2)
		If !dbSeek(xFilial("XX4")+aCampos[1])

			oMdlAdap:SetOperation( MODEL_OPERATION_INSERT )
			oMdlAdap:Activate()

			oMdlAdap:SetValue("CFGA020_XX4", "XX4_ROTINA",aCampos[1])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_MODEL" ,aCampos[2])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_SENDER",aCampos[3])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_RECEIV",aCampos[4])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_METODO",aCampos[5])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_TPOPER",aCampos[6])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_LOADRE",aCampos[7])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_CHANEL",aCampos[8])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_UNMESS",aCampos[9])
			oMdlAdap:SetValue("CFGA020_XX4", "XX4_EXPFIL",aCampos[10])

			If oMdlAdap:VldData()
				oMdlAdap:CommitData()
			Else
				cRet := oMdlAdap:GetErrorMessage()[6]
			EndIf

			oMdlAdap:Deactivate()

		EndIf

	ElseIf cStatus == "2"

		 //Exclui o adapter
		dbSelectArea("XX4")
		dbSetorder(2)
		If dbSeek(xFilial("XX4")+aCampos[1])

	  		oMdlAdap:SetOperation( MODEL_OPERATION_DELETE  )
			oMdlAdap:Activate()

			If oMdlAdap:VldData()
				oMdlAdap:CommitData()
			Else
				cRet := oMdlAdap:GetErrorMessage()[6]
			EndIf

			oMdlAdap:Deactivate()

		EndIf

	EndIf

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX6 ºAutor  ³ Andre Luis º Data ³ 27/Ago/13           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste do dicionario de Parametros.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus x RM Classis Net (RM Sistemas)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS:      ³Funcao antiga chamava-se AjustaSX6                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX6()
	Local aSx6      := {}                       //Array que armazenara os indices
	Local aEstrut   := {}                       //Array com a estrutura da tabela SX6
	Local i         := 0                        //Contador para laco
	Local j         := 0                        //Contador para laco
	Local lInclui   := .F.
	Local cFil      := SM0->M0_FILIAL
	Local cCalcNorm := GETNEWPAR('MV_OBNENT','N', cFilAnt)

	/*********************************************************************************************
	Define estrutura do array
	*********************************************************************************************/
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME" }

	/*********************************************************************************************
	Define os dados do parametro
	*********************************************************************************************/

	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELAC1','C','Acao ao exceder o limite aceitavel no valor do fre'	,'','','te calculado do romaneio.','','','','','','0','0','0','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELAC2','C','Acao ao exceder o limite aceitavel no valor do fre'	,'','','te por calculo.','','','','','','0','0','0','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELAC3','C','Acao ao exceder o percentual limite do valor do ca'	,'','','lculo pelo valor da carga.','','','','','','0','0','0','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELAC4','C','Acao ao exceder o percentual limite do valor do ca'	,'','','lculo pelo peso da carga.','','','','','','0','0','0','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELIM1','N','Define o valor limite aceitavel do frete por roman'	,'','','eio, executando a acao selecionada ao excedelo.','','','','','','999999.99','999999.99','999999.99','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELIM2','N','Define o valor limite aceitavel do frete por calcu'	,'','','lo, executando a acao selecionada ao excedelo.','','','','','','999999.99','999999.99','999999.99','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELIM3','N','Define o percentual limite do valor do calculo pel'	,'','','o valor da carga, executando a acao selecionada ao','','','excedelo.','','','9999.99','9999.99','9999.99','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFELIM4','N','Define o limite do valor do calculo pelo peso da c'	,'','','arga, executando a acao selecionada ao excedelo.','','','','','','9999.999','9999.999','9999.999','S',''} )
	aadd( aSx6, {Space(FwSizeFilial()),'MV_CRIRAT2','C','Critério de Rateio do Frete Mínimo por Romaneio.'	,'','','Utilizado quando na Negociação estiver configurada','','','com Frete Mínimo por Romaneio','','','1','1','1','S','S'})
	aadd( aSx6, {Space(FwSizeFilial()),'MV_CRIRAT3','C','Quando utilizado Frete Mínimo por Romaneio, '		,'','','realizar rateio da subtração entre Frete Mínimo ','','','e calculado ou do valor Frete Mínimo','','','1','1','1','S','S'})
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_ATUCTRC','C','Define se conhecimentos relativos a notas de entra'	,'','','da serao atualizados no modulo fiscal pelo GFE','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_PROVCON','C','Define se o valor bruto ou liquido sera integrado'	,'','','no provisionamento do contas a pagar.','','','','','','4','4','4','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_ICMSST' ,'C','Define se o ICMS será creditado quando o Documento'	,'','',' de Origem é de Substituição Tributária','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEVLIT','C','Indica se o valor do item que será integrado ao'   	,'','','GFE será composto com ad-valorem (valor total),','','','ou apenas o valor bruto.','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_SERVTO' ,'C','Servico por Tipo de Ocorrencia?(1=Sim;2=Nao)','','','','','','','','',	'2','2','2','',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_VLCNPJ' ,'C','Trasnportador do Documento de Frete','', '','','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEI20' ,'C','Indica se a Data de Faturamento será ','','','integrada','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_PICOTR' ,'C','Indica como será o PIS/Cofins nas tranferências. ','','','','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_DSESIM' ,'L','Permite a exibição e eliminação de cálculos simula','','','ados pelo ERP no Programa Frete Combinado','','','','','','.F.','.F.','.F.','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_MOTCAN' ,'C','Motivo Cancelamento Agendamento'   					,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPVE' ,'C','Permite incluir veículo na portaria?'   				,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFECPL' ,'C','Código do veículo'   									,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPMT' ,'C','Permite incluir motorista na portaria?'   			,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPP01','N','% Tolerância PBT'   										,'','','','','','','','','000','000','000','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPP02','N','% Tolerância Peso Mínimo Doc Carga'   				,'','','','','','','','','000','000','000','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPP03','N','% Tolerância Peso Máximo Doc Carga'   				,'','','','','','','','','000','000','000','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEPP04','L','Permite relacionar mais de 1 romaneio nas '   		,'','','movimentações','','','','','','.T.','.T.','.T.','S',''} )
	aadd( aSx6, {Space(FwSizeFilial()),'MV_CRIVAL' ,'L','Impede que documentos de carga sejam atualizados'	,'','',' caso a soma de seus itens não atendam o critério ','','',' de rateio de frete.','','','.F.','.F.','.F.','S','S'})
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_LOGCALC','C','Define se será gerado o log do cálculo de frete'   ,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_LOGCONT','C','Define se será gerado o log para contabilização'   ,'','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_ITEMTRP','C','Integração de itens do documento de carga por Item',' de Transporte.','','','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_PDGPIS' ,'C','Define o valor sugerido do campo GW3_PDGPIS','','','','','','','','','2','2','2','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEOPC' ,'C','Determina se o Peso Cubado dos itens do Documento ','','','de Carga será gravado durante o cálculo de romanei','','','o, utilizando o fator de cubagem da negociação','','','0','0','0','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_INTGFE2','C','Integracao direta com GFE, sem uso de EAI e ESB','Integracao direta com GFE, sem uso de EAI e ESB','Integracao direta com GFE, sem uso de EAI e ESB','(1=Sim;2=Nao).','(1=Sim;2=Nao).','(1=Sim;2=Nao).','','','','1','1','1','U',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_ICMBAPI','C','Indica se o valor calculado de ICMS será adicionado','Indica se o valor calculado de ICMS será adicionado','Indica se o valor calculado de ICMS será adicionado','(1=Mater;2=Retirar).','(1=Mater;2=Retirar).','(1=Mater;2=Retirar).','','','','1','1','1','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_DIMRET' ,'C','Indica se o valor calculado de ICMS será Retido ','Indica se o valor calculado de ICMS será Retido ','Indica se o valor calculado de ICMS será Retido ','(1=Mater;2=Retirar).','(1=Mater;2=Retirar).','(1=Mater;2=Retirar).','','','','2','1','1','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_CRDPAR' ,'C','Indica se a tributação de ICSM será Total ou Parcial(1=Total, 2= Parcial, conforme Itens Nota)','','','','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_OBREDE' ,'C','Indica se o cálculo de Redespacho é Obrigatório','Indica se o cálculo de Redespacho é Obrigatório','Indica se o cálculo de Redespacho é Obrigatório','(1=Obrigatório;2=Opcional).','(1=Obrigatório;2=Opcional).','1=Obrigatório;2=Opcional.','','','',cCalcNorm,cCalcNorm,cCalcNorm,'S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_TCNEW'  ,'C','Tipos de documento transmitidos via TOTVS Colabora','Tipos de documento transmitidos via TOTVS Colabora','Tipos de documento transmitidos via TOTVS Colabora','ção 2.0 (0=TODOS;1=NFe;2-CTe;3=NFSe;4=MDe;5=MDfe;','ção 2.0 (0=TODOS;1=NFe;2-CTe;3=NFSe;4=MDe;5=MDfe;).','ção 2.0 (0=TODOS;1=NFe;2-CTe;3=NFSe;4=MDe;5=MDfe;','6=Recebimento). Exemplo: 2,3','6=Recebimento). Exemplo: 2,3','6=Recebimento). Exemplo: 2,3','','','','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFETOTC','N','Tempo de espera para processar retorno da consulta','Tempo de espera para processar retorno da consulta','Tempo de espera para processar retorno da consulta','via TOTVS Colaboração 2.0 (em segundos).','via TOTVS Colaboração 2.0 (em segundos).','via TOTVS Colaboração 2.0 (em segundos).','','','','25','25','25','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_VERCTE' ,'C','Versão do CTe para TOTVS Colaboração 2.0','Versão do CTe para TOTVS Colaboração 2.0','Versão do CTe para TOTVS Colaboração 2.0','','','','','','','2.00','2.00','2.00','S','S'} )			
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_NGOUT'  ,'C','Diretório de saída TOTVS Colaboração 2.0','Diretório de saída TOTVS Colaboração 2.0','Diretório de saída TOTVS Colaboração 2.0','','','','','','','','','','S','S'} )			
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_NGINN'  ,'C','Diretório de entrada TOTVS Colaboração 2.0','Diretório de entrada TOTVS Colaboração 2.0','Diretório de entrada TOTVS Colaboração 2.0','','','','','','','','','','S','S'} )		
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_NGLIDOS','C','Indicar caminho do diretório dentro do ROOTPATH','Indicar caminho do diretório dentro do ROOTPATH','Indicar caminho do diretório dentro do ROOTPATH','do Protheus onde serão armazenados os arquivos','do Protheus onde serão armazenados os arquivos','do Protheus onde serão armazenados os arquivos','após lidos e processados. Ex:\NeoGrid\Lidos','após lidos e processados. Ex:\NeoGrid\Lidos','após lidos e processados. Ex:\NeoGrid\Lidos','','','','S','S'} )		
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFEOCO' ,'C','Permissão para ocorrências de entrega com datas re','','','troativas a última','','','','','','1','1','1','S',''} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_TREENTR','C','Determina a identificação de um local de entrega. ','','','','','','','','','0','0','0','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_MTNRERP','C','Determina se é mantida a numeração dos embarques ','Determina se é mantida a numeração dos embarques ','Determina se é mantida a numeração dos embarques ','do ERP.','do ERP.','do ERP.','','','','','','','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_PFOBRIG','C','Indica se todos os Documentos de Frete da Fatura ','','','devem estar relacionados a uma pré-fatura.','','','','','','2','2','2','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_ADINEM' ,'C','Indica se adiciona o valor de INSS Embarcador no ','','','Recebimento.','','','','','','2','2','2','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_RENTNP' ,'C','Registrar Entrega de Documentos de Carga (1=Soment','','','e Trechos Pagos; 2=Todos os Trechos)','','','','','', '1','1','1','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_NRPF'   ,'C','Indica a forma de numeração do Título a ser integ','','','rado com o financeiro (1=Número Pré-fatura;','','',' 2=Filial+Número Pré-fatura"}','','', '1','1','1','S','S'} )
	aAdd( aSX6, {Space(FwSizeFilial()),'MV_GFECVFA','C','Indica se o calendario para selecao do vencimento','','','da fatura avulsa deve ser apresentado: 1-Conforme','','','cadastro Emitentes; 2-Nunca; 3-Sempre','','', '1','1','1','S','S'} )

	/*********************************************************************************************
	Grava as informacoes do array na tabela SX6
	*********************************************************************************************/
	dbSelectArea("SX6")
	SX6->(DbSetOrder(1))

	For i:= 1 To Len(aSx6)
		If DbSeek(aSx6[i,1]+aSx6[i,2]) .or. DbSeek(FWCodFil()+aSx6[i,2])
			RecLock("SX6",.F.)
			lInclui := .F.
		Else
			RecLock("SX6",.T.)
			lInclui := .T.
		EndIf

		For j:=1 To Len(aSx6[i])
			if lInclui .or. !(aEstrut[j] $ "X6_FILIAL|X6_CONTEUD|X6_CONTSPA|X6_CONTENG") //Nao altera os campos jah configurados pelo usuario
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
				EndIf
			endif
		Next j
		MsUnLock()
	Next i

	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )
	If SX6->( dbSeek(Space(FwSizeFilial()) + "MV_GFECEE") )

		RecLock("SX6", .F.)
			dbDelete()
		SX6->( MSUnlock() )

	EndIf

Return

/*
Valida Campos para ativar ou desativar alterações
*/


Function GFEX000VAC(cCampo)

	Local lRet := .T.
	Default cCampo := ReadVar()



	Do Case

		Case At("GU1_SIT", cCampo) > 0

			If M->GU1_ORIGEM == '1'

				lRet := .F.
			EndIf

		Case At("GU3_SIT", cCampo) > 0

			lRet := Validacao('1')

		Case At("GU7_SIT", cCampo) > 0

			lRet := Validacao('1')

		Case At("GUG_SIT", cCampo) > 0

			If SuperGetMv("MV_CADERP",.F.,'2') == '2' .And. SuperGetMv("MV_ERPGFE",.F.,'2') == '1'

				lRet := .F.
			EndIF

		Case At("GUH_SIT", cCampo) > 0

			lRet := Validacao('1')

		Case At("GUE_SIT", cCampo) > 0

		 	lRet := Validacao('1')

		Case At("GU8_SIT", cCampo) > 0

			lRet := Validacao('2')

		Case At("GV3_SIT", cCampo) > 0

			lRet := Validacao('2')

		Case At("GUU_SIT", cCampo) > 0

			lRet := Validacao('2')

	EndCase

Return lRet
/*/
Informa o Tipo de validação que sera feita pela Function GFEX000VAC()
/*/

Static Function Validacao(cTipo)
	Local lValid := .T.

	If cTipo == '1'
		If SuperGetMv("MV_CADERP",.F.,'2') == '2'

			lValid := .F.
		EndIf
	Else
		If SuperGetMv("MV_CADOMS",.F.,'2') == '2' .And. SuperGetMv("MV_ERPGFE",.F.,'2') == '2'

			lValid := .F.
		EndIf
	EndIf

Return lValid

Static Function EnableTc1()

	If FwFldGet( "MV_ERPGFE" ) != "1" /*Não Datasul*/
		Return .T.
	ElseIf !Empty( FwFldGet( "MV_TCNEW" ) )
		Return .F.
	EndIf
Return .T.

Static Function EnableTc2()
	
	If FwFldGet( "MV_ERPGFE" ) != "1" .And. !Empty( FwFldGet( "MV_TCNEW" ) ) /*Não Datasul*/
		Return .T.
	EndIf
Return .F.

  
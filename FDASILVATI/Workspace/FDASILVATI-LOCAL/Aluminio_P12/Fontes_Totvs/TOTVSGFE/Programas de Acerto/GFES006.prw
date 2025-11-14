#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE TOTVS_COLAB_ONDEMAND 3100 // TOTVS Colaboracao
//-------------------------------------------------------------------
/*{Protheus.doc} GFES006

Programa responsável por executar as rotinas de integração do Protheus diretamente com dados informados em tela.

@author Leonardo Ribas Jimenez Hernandez
@since 20/05/16
@version 1.0

*/

User Function GFES006()
 Local aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,"Salvar"},{.T.,"Cancelar"},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
    
    FWExecView('Frete Embarcador','GFES006', MODEL_OPERATION_INSERT, , { || .T. }, , ,aButtons )

Return NIL

Static Function ModelDef()
	Local oModel  := Nil
	Local oStruct := FWFormModelStruct():New()
	Local oStructGW4 := FWFormStruct(1, "GW4")
	Local aCampos := {}
	Local nCont
	
  aCampos:= { ;
  	     {"E2_PREFIXO", "Prefixo do Título"                                     , "C", TamSx3("E2_PREFIXO")[1] , 0,,                                              , {|| SuperGetMv("E2_PREFIXO",   ,      "   ") 									                                            }, },;
  	     {"E2_NUM"    , "Número do Título"                                      , "C", TamSx3("E2_NUM")[1]     , 0,,                                              , {|| SuperGetMv("E2_NUM",       ,      "99999997 ") 									                                        }, },;
  	     {"E2_PARCELA", "Parcela do Título"                                     , "C", TamSx3("E2_PARCELA")[1] , 0,,                                              , {|| SuperGetMv("E2_PARCELA",   ,      "1") 									                                                }, },;
  	     {"E2_TIPO"   , "Tipo do Título"                                        , "C", TamSx3("E2_TIPO")[1]    , 0,,                                              , {|| SuperGetMv("E2_TIPO",      ,      "FT ") 									                                            }, },;
  	     {"E2_NATUREZ", "Código da natureza"                                    , "C", TamSx3("E2_NATUREZ")[1] , 0,,                                              , {|| SuperGetMv("E2_NATUREZ",   ,      "001") 									                                            }, },;
  	     {"E2_EMISSAO", "Data de Emissão do Título"                             , "D", 08                      , 0,,                                              , {|| SuperGetMv("E2_EMISSAO",   ,      dDataBase) 									                                        }, },;
  	     {"E2_VENCTO", "Vencimento do Titulo"                                   , "D", 08                      , 0,,                                              , {|| SuperGetMv("E2_VENCTO",    ,      dDataBase) 									                                        }, },;
  	     {"E2_VENCREA", "Vencimento real do Titulo"                             , "D", 08                      , 0,,                                              , {|| SuperGetMv("E2_VENCREA",   ,      dDataBase) 									                                        }, },;
  	     {"E2_VALOR"  , "Valor do Titulo"                                       , "N", TamSx3("E2_VALOR")[1]   , 0,,                                              , {|| SuperGetMv("E2_VALOR",     ,      999.99) 									                                            }, },;
  	     {"E2_VLCRUZ" , "Valor na moeda nacional"                               , "N", TamSx3("E2_VLCRUZ")[1]  , 0,,                                              , {|| SuperGetMv("E2_VLCRUZ",    ,      999.99) 									                                            }, },;
  	     {"E2_FORNECE", "Código do Fornecedor"                                  , "C", TamSx3("E2_FORNECE")[1] , 0,,                                              , {|| SuperGetMv("E2_FORNECE",   ,      "") 									                                        }, },;
  	     {"E2_LOJA"   , "Loja do Fornecedor"                                    , "C", TamSx3("E2_LOJA")[1]    , 0,,                                              , {|| SuperGetMv("E2_LOJA",      ,      "") 									                                            }, },;
  	     {"E2_VALJUR" , "Taxa Permanência Diária"                               , "N", TamSx3("E2_VALJUR")[1]  , 0,,                                              , {|| SuperGetMv("E2_VALJUR",    ,      0) 									                                                }, },;
  	     {"E2_DECRESC", "Valor de Decréscimo"                                   , "N", TamSx3("E2_DECRESC")[1] , 0,,                                              , {|| SuperGetMv("E2_DECRESC",       ,      0) 									                                                }, },;
  	     {"E2_ISS"    , "Valor do ISS"                                          , "N", TamSx3("E2_ISS")[1]     , 0,,                                              , {|| SuperGetMv("E2_ISS",       ,      0) 									                                                }, },;
  	     {"E2_ORIGEM" , "Origem do Título"                                      , "C", TamSx3("E2_ORIGEM")[1]  , 0,,                                              , {|| SuperGetMv("E2_ORIGEM",    ,      "TOTVSGFE") 									                                        }, },;
  	     {"E2_RATEIO" , "Rateio Centro Custo"                                   , "C", TamSx3("E2_RATEIO")[1]  , 0,,                                              , {|| SuperGetMv("E2_RATEIO",    ,      "S") 									                                                }, },;
  	     {"CTJ_DEBITO", "Conta Contábil"                                        , "C", 20                      , 0,,                                              , {|| SuperGetMv("CTJ_DEBITO",   ,      "CONTA CONTABIL 1    ") 									                            }, },;
  	     {"CTJ_VALOR" , "Valor Ratear"                                          , "N", 08                      , 0,,                                              , {|| SuperGetMv("CTJ_VALOR",    ,      107.41) 									                                            }, },;
  	     {"CTJ_CCD"   , "Centro de Custo Débito"                                , "C", 20                      , 0,,                                              , {|| SuperGetMv("CTJ_CCD",   ,         "CC 1                ") 									                            }, },;
  	     {"MV_INTGFE" , "Integracao com o TOTVS GFE"                       	    , "L", 01                      , 0,,{.T.,.F.}                                     , {|| SuperGetMv("MV_INTGFE", .F.,      .F.)                                                                                  }, },;
	     {"MV_TMSGFE" , "Redespachos"                                    		, "L", 01                      , 0,,{.T.,.F.}                                     , {|| SuperGetMv("MV_TMSGFE", .F.,      .F.)                                                                                  }, },;
	     {"MV_TMS2GFE", "Ocorrências"  				                      	    , "L", 01                      , 0,,{.T.,.F.}                                     , {|| SuperGetMv("MV_TMS2GFE",.F.,      .F.)                                                                                  }, {|| !Empty(SuperGetMv("MV_INTTMS",.F.,.F.)) .And. SuperGetMv("MV_INTTMS",.F.,.F.)} } ,;
	     {"MV_CADERP" , "Origem dos Cadastros"                                	, "C", 01                      , 0,,{"1=ERP","2=SIGAGFE"}                         , {|| GetMv("MV_CADERP")                                                                                                      }, },;
	     {"MV_ERPGFE" , "ERP Integrado"                                      	, "C", 01                      , 0,,{"","1=Datasul","2=Protheus","3=RM","4=Logix"}, {|| GetMv("MV_ERPGFE")                                                                                                      }, {|| oModel:GetValue("GFES006_01", "MV_CADERP") == "1" }, },;
	     {"MV_GFEI13" , "Doc. Frete com Fiscal"                            	    , "C", 01                      , 0,,                                              , {|| SuperGetMV('MV_GFEI13',,'1')                                                                                            }, },;
	     {"MV_GFEI14" , "Doc. Frete com Custo"                             	    , "C", 01                      , 0,,                                              , {|| SuperGetMV('MV_GFEI14',,'1')                                                                                            }, },;
	     {"MV_GFEI16" , "Fatura com Financeiro"                            	    , "C", 01                      , 0,,                                              , {|| SuperGetMV('MV_GFEI16',,'1')                                                                                            }, },;
         {"F1_DOC"     , "Número do Documento"                                  , "C", TamSx3("GW3_NRDF")[1]   , 0,,                                              , {|| SuperGetMv("F1_DOC",       ,      "99999998 ") 									                                        }, },;
         {"F1_SERIE"   , "Série"                                                , "C", TamSx3("GW3_SERDF")[1]  , 0,,                                              , {|| SuperGetMv("F1_SERIE",     ,      "   ")       									                                        }, },;
         {"F1_FORNECE" , "Fornecedor"                                           , "C", TamSx3("FM_FORNECE")[1] , 0,,                                              , {|| SuperGetMv("F1_FORNECE",   ,      "      ")    									                                        }, },; 
         {"F1_LOJA"    , "Loja"                                                 , "C", TamSx3("FM_LOJAFOR")[1] , 0,,                                              , {|| SuperGetMv("F1_LOJA",      ,      "  ")        									                                        }, },;
         {"F1_EMISSAO" , "Data Emissão"                                         , "D", 08                      , 0,,                                              , {|| SuperGetMv("F1_EMISSAO",   ,      dDataBase)   									                                        }, },;
         {"F1_COND"    , "Condição de Pagamento"                                , "C", 03                      , 0,,                                              , {|| SuperGetMv("F1_COND",      ,      "001")       									                                        }, },; 
         {"F1_EST"     , "UF das notas contidas no conhecimento"                , "C", TamSx3("F1_EST")[1]     , 0,,                                              , {|| SuperGetMv("F1_EST",       ,      "SP")        									                                        }, },; 
         {"F1_RECBMTO" , "Data Integação Fiscal"                                , "D", 08                      , 0,,                                              , {|| SuperGetMv("F1_RECBMTO",   ,      "")                                                                                   }, },;
         {"F1_CHVNFE"  , "Chave CTE"                                            , "C", TamSx3("GW3_CTE")[1]    , 0,,                                              , {|| SuperGetMv("F1_CHVNFE",    ,      "                                            ")                                       }, },;
         {"F1_TIPO"    , "Tipo"                                                 , "C", TamSx3("GW3_TPCTE")[1]  , 0,,                                              , {|| SuperGetMv("F1_TIPO",      ,      "N")              								                                    }, },; 
         {"F1_FORMUL"  , "Formul"                                               , "C", TamSx3("GW3_TPCTE")[1]  , 0,,                                              , {|| SuperGetMv("F1_FORMUL",    ,      "N")      										                                    }, },;
         {"F1_ESPECIE" , "Espécie "                                             , "C", TamSx3("GW3_CDESP")[1]  , 0,,                                              , {|| SuperGetMv("F1_ESPECIE",   ,      "CTR  ")            							                                        }, },;
         {"F1_ORIGEM"  , "Origem"                                               , "C", 08                      , 0,,                                              , {|| SuperGetMv("F1_ORIGEM",    ,      "GFEA065")         							                                        }, },;
         {"D1_ITEM"    , "Item da Nota Fiscal"                                  , "C", TamSx3("D1_ITEM")[1]    , 0,,                                              , {|| SuperGetMv("D1_ITEM",      ,      "0001") 									                                            }, },;
         {"D1_DOC"     , "Número do Documento"                                  , "C", TamSx3("D1_DOC")[1]     , 0,,                                              , {|| SuperGetMv("D1_DOC",       ,      "99999999 ")       							                                        }, },;
         {"D1_SERIE"   , "Série da Nota Fiscal"                                 , "C", TamSx3("D1_SERIE")[1]   , 0,,                                              , {|| SuperGetMv("D1_SERIE",     ,      "     ")    									                                        }, },; 
         {"D1_FORNECE" , "Código do Fornecedor"                                 , "C", TamSx3("D1_FORNECE")[1] , 0,,                                              , {|| SuperGetMv("D1_FORNECE",   ,      "      ")        								                                        }, },;
         {"D1_LOJA"    , "Loja"                                                 , "C", TamSx3("D1_LOJA")[1]    , 0,,                                              , {|| SuperGetMv("D1_LOJA",      ,      "  ")   									                                            }, },;
         {"D1_EMISSAO" , "Data Emissão"                                         , "D", 08                      , 0,,                                              , {|| SuperGetMv("D1_EMISSAO",   ,      dDataBase)       								                                        }, },; 
         {"D1_COD"     , "Código Produto Frete"                                 , "C", TamSx3("D1_COD")[1]     , 0,,                                              , {|| SuperGetMv("D1_COD",       ,      "MESA PINUS                    ")        		                                        }, },; 
         {"D1_UM"      , "Unidade de Medida"                                    , "C", TamSx3("D1_UM")[1]      , 0,,                                              , {|| SuperGetMv("D1_UM",        ,      "UN")                                                                                 }, },;
         {"D1_QUANT"   , "Quantidade do Produto"                                , "C", TamSx3("D1_QUANT")[1]   , 0,,                                              , {|| SuperGetMv("D1_QUANT",     ,      1)                                                                                    }, },;
         {"D1_VUNIT"   , "Valor Unitário"                                       , "C", TamSx3("D1_VUNIT")[1]   , 2,,                                              , {|| SuperGetMv("D1_VUNIT",     ,      999.9)              							                                        }, },; 
         {"D1_TOTAL"   , "Valor Total"                                          , "C", TamSx3("D1_TOTAL")[1]   , 2,,                                              , {|| SuperGetMv("D1_TOTAL",     ,      999.9)      									                                        }, },;
         {"D1_CONTA"   , "Código da Conta Contábil"                             , "C", TamSx3("D1_CONTA")[1]   , 0,,                                              , {|| SuperGetMv("D1_CONTA",     ,      "                    ")                                                               }, },;
         {"D1_ITEMCTA" , "Item da Conta Contábil"                               , "C", TamSx3("D1_ITEMCTA")[1] , 0,,                                              , {|| SuperGetMv("D1_ITEMCTA",   ,      "         ")         							                                        }, },;
         {"D1_CC"      , "UF das notas contidas no conhecimento"                , "C", TamSx3("D1_CC")[1]      , 0,,                                              , {|| SuperGetMv("D1_CC",        ,      "         ")        							                                        }, },; 
         {"D1_TES"     , "Tipo de entrada da nota"                              , "C", TamSx3("D1_TES")[1]     , 0,,                                              , {|| SuperGetMv("D1_TES",       ,      "001")                                                                                }, },;
         {"D1_VALICM"  , "Valor do Imposto"                                     , "C", TamSx3("D1_VALICM")[1]  , 2,,                                              , {|| SuperGetMv("D1_VALICM",    ,      9.99)                                                                                 }, },;
         {"D1_PICM"    , "Alíquota Imposto"                                     , "C", TamSx3("D1_PICM")[1]    , 0,,                                              , {|| SuperGetMv("D1_PICM",      ,      7)              							                                            }, },; 
         {"D1_BASEICM" , "Base Imposto"                                         , "C", TamSx3("D1_BASEICM")[1] , 2,,                                              , {|| SuperGetMv("D1_BASEICM",   ,      999.9)      								                                            }, },;
         {"D1_ICMSRET" , "Valor Imposto Retido"                                 , "C", TamSx3("D1_ICMSRET")[1] , 0,,                                              , {|| SuperGetMv("D1_ICMSRET",   ,      0)            							                                            }, },;
         {"MV_PAR11" , "Data inicial para filtro das notas"                     , "D", 08                      , 0,,                                              , {|| SuperGetMv("MV_PAR11",     ,      dDataBase-99999)                                                                      }, },;
         {"MV_PAR12" , "Data final para filtro das notas"                       , "D", 08                      , 0,,                                              , {|| SuperGetMv("MV_PAR12",     ,      dDataBase)                                                                            }, },;
         {"MV_PAR13" , "Operacação a ser executada"                             , "C", 01                      , 0,,{"2=Inclusão","1=Exclusao"}                   , {|| SuperGetMv("MV_PAR13",     ,      2)                                                                                    }, },; // 2-Inclusão ; 1=Exclusao
         {"MV_PAR14" , "Rementente das notas contidas no conhecimento"          , "C", TamSx3("GW3_EMISDF")[1] , 0,,                                              , {|| SuperGetMv("MV_PAR14",     ,      "      ")                                                                             }, },;
         {"MV_PAR15" , "Loja do remetente das notas contidas no conhecimento"   , "C", TamSx3("F1_LOJA")[1]    , 0,,                                              , {|| SuperGetMv("MV_PAR15",     ,      "  ")                                                                                 }, },;
         {"MV_PAR16" , "Tipo das notas contidas no conhecimento"                , "C", 01                      , 0,,{"1=Normal","2=Devol/Benef"}                  , {|| SuperGetMv("MV_PAR16",     ,      1)                                                                                    }, },; // 1=Normal ; 2=Devol/Benef
         {"MV_PAR17" , "Aglutina Itens"                                	        , "C", 01                      , 0,,{"1=Aglutina itens","2=Não aglutina itens"}   , {|| SuperGetMv("MV_PAR17",     ,      2)                                                                                    }, },; //1=Aglutina itens ; 2=Não aglutina itens
         {"MV_PAR18" , "UF das notas contidas no conhecimento"                  , "C", TamSx3("F1_EST")[1]     , 0,,                                              , {|| SuperGetMv("MV_PAR18",     ,      "  ")                                                                                 }, },;
         {"MV_PAR21"  , "Valor do conhecimento"                                 , "N", TamSx3("GW3_VLDF")[1]   , 2,,                                              , {|| SuperGetMv("MV_PAR21",     ,      999.9)                                                                                }, },;
         {"MV_PAR22" , "Formulario Proprio"                                	    , "C", 01                      , 0,,{"2=Sim","1=Não"}                             , {|| SuperGetMv("MV_PAR22",     ,      1)                                                                                    }, },; //2=Sim 1=Não
         {"MV_PAR23"  , "Numero da nota de conhecimento"                        , "C", TamSx3("GW3_NRDF")[1]   , 2,,                                              , {|| SuperGetMv("MV_PAR23",     ,      "99999999 ")                                                                          }, },;
         {"MV_PAR24" , "Serie da nota de conhecimento"                          , "C", TamSx3("GW3_SERDF")[1]  , 0,,                                              , {|| SuperGetMv("MV_PAR24",     ,      "   ")                                                                                }, },;
         {"MV_PAR25" , "Fornecedor da nota de conhecimento"                     , "C", TamSx3("FM_FORNECE")[1] , 0,,                                              , {|| SuperGetMv("MV_PAR25",     ,      "      ")                                                                             }, },;         //aForLoj[1]
         {"MV_PAR26" , "Loja do fornecedor da nota de conhecimento"             , "C", TamSx3("FM_LOJAFOR")[1] , 0,,                                              , {|| SuperGetMv("MV_PAR26",     ,      "  ")                                                                                 }, },; //aForLoj[2]
         {"MV_PAR27" , "TES a ser utilizada nos itens do conhecimento"          , "C", TamSx3("B1_TE")[1]      , 0,,                                              , {|| SuperGetMv("MV_PAR27",     ,      "001")                                                                                }, },; //cTes
         {"MV_PAR28"  , "Valor da base de calculo do ICMS retido"               , "N", TamSx3("GW3_VLDF")[1]   , 2,,                                              , {|| SuperGetMv("MV_PAR28",     ,      0)                                                                                    }, },;  
         {"MV_PAR29"  , "Valor do ICMS retido"                                  , "N", TamSx3("GW3_VLDF")[1]   , 2,,                                              , {|| SuperGetMv("MV_PAR29",     ,      0)                                                                                    }, },;  
         {"MV_PAR31"  , "Condicao de pagamento"                                 , "C", 03                      , 0,,                                              , {|| SuperGetMv("MV_PAR31",     ,      "001")                                                                                }, },;  
         {"EMISSAO" , "Data de emissao do conhecimento"                        	, "D", 08                      , 0,,                                              , {|| SuperGetMv("EMISSAO",      ,      dDataBase)                                                                            }, },; //GW3->GW3_DTEMIS  
         {"NATUREZA" , "Natureza do documento"                                  , "C", 01                      , 0,,                                              , {|| SuperGetMv("NATUREZA",     ,      "C")                                                                                  }, },;
         {"F1_CHVNFE" , "Chave CTE"                                	            , "C", TamSx3("GW3_CTE")[1]    , 0,,                                              , {|| SuperGetMv("F1_CHVNFE",    ,      "                                                                             ")      }, },;
         {"TPCTE" , "Tipo CTE"                                	                , "C", TamSx3("GW3_TPCTE")[1]  , 0,,                                              , {|| SuperGetMv("TPCTE",        ,      "")                                                                                   }, };
	      }
	For nCont := 1 To Len(aCampos)
		oStruct:AddField(aCampos[nCont][2], aCampos[nCont][2], aCampos[nCont][1],aCampos[nCont][3],aCampos[nCont][4],aCampos[nCont][5],aCampos[nCont][6],aCampos[nCont][9],aCampos[nCont][7]/*@aVALUES*/,.F./*lOBRIG*/,aCampos[nCont][8]/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	Next

    oStruct:AddField('Número do Documento','Número do Documento NRDC','NRDC' ,'C',TamSx3("GW1_NRDC")[1],0,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.)
    oStruct:AddField('Série do Documento','Série do Documento SERDC','SERDC' ,'C',TamSx3("GW1_SERDC")[1],0,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.)
    
    oStruct:AddField("ERRO103","Erro",'ERRO103','M',10,,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.)
    oStruct:AddField("ERRO116","Erro",'ERRO116','M',10,,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.)
    oStruct:AddField("ERROFIN","Erro",'ERROFIN','M',10,,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.)
    
    oStruct:AddField("DESC","Descrição",'DESC','M',100,,Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) //Descrição
    
    //Financeiro
    oStruct:SetProperty("E2_NUM",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
    oStruct:SetProperty("E2_FORNECE",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
    oStruct:SetProperty("E2_LOJA",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
    oStruct:SetProperty("E2_RATEIO",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
    
    //Fiscal
	oStruct:SetProperty("F1_FORNECE",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("F1_LOJA",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("F1_EMISSAO",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("F1_TIPO",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("F1_DOC",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("F1_FORMUL",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("D1_FORNECE",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("D1_LOJA",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	
	//Apropriação de Despesa
	oStruct:SetProperty("MV_PAR12",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("MV_PAR23",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("MV_PAR25",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("MV_PAR26",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("MV_PAR27",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	oStruct:SetProperty("NRDC",MODEL_FIELD_OBRIGAT, .T.) //obrigatório
	
	//oModel := MPFormModel():New("GFES006_MVC", /*bPre*/, {|oModel| .T.}/*bPost*/, {|oModel|GFES006COM(oModel)} /*bCommit*/, /*bCancel*/)
	oModel := MPFormModel():New("GFES006_MVC", /*bPre*/, {|oModel| .T.}/*bPost*/, {|oModel|.T.} /*bCommit*/, /*bCancel*/)
	oModel:AddFields("GFES006_01", Nil,oStruct , /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:AddGrid("GFES006_02","GFES006_01", oStructGW4, {|oMod| G065GW4VPR(oMod)}, {|oMod| G065GW4VP(oMod)}, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:SetDescription("Parâmetros")
	oModel:Setactivate({|oModel| CarregaDesc(oModel)}) //Descrição do Programa
	oModel:GetModel("GFES006_01"):SetDescription("Pré-faturas")
	oModel:SetPrimaryKey({"E2_PREFIXO"})

Return oModel

//------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oView   := Nil
	Local oStruct := FWFormViewStruct():New()
	Local oModel  := FWLoadModel("GFES006")
	Local aCampos := {}
	Local aFolder
	Local nCont
	
  aCampos :=  {;  
    {"E2_PREFIXO", "Prefixo do Título"                                          , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Prefixo do Título E2_PREFIXO"},;
    {"E2_NUM"    , "Número do Título"                                           , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Número do Título E2_NUM"},;
    {"E2_PARCELA", "Parcela do Título"                                          , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Parcela do Título E2_PARCELA"},;
    {"E2_TIPO"   , "Tipo do Título"                                             , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Tipo do Título E2_TIPO"},;
    {"E2_NATUREZ", "Código da natureza"                                         , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Código da natureza E2_NATUREZ"},;
    {"E2_EMISSAO", "Data de Emissão do Título"                                  , "D", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Data de Emissão do Título E2_EMISSAO"},;
    {"E2_VENCTO", "Vencimento do Titulo"                                        , "D", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Vencimento do Titulo E2_VENCTO"},;
    {"E2_VENCREA", "Vencimento real do Titulo"                                  , "D", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Vencimento real do Titulo E2_VENCREA"},;
    {"E2_VALOR"  , "Valor do Titulo"                                            , "N", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Valor do Titulo E2_VALOR"},;
    {"E2_VLCRUZ" , "Valor na moeda nacional"                                    , "N", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Valor na moeda nacional E2_VLCRUZ"},;
    {"E2_VALJUR" , "Taxa Permanência Diária"                                    , "N", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Taxa Permanência Diária E2_VALJUR"},;
    {"E2_DECRESC", "Valor de Decréscimo"                                        , "N", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Valor de Decréscimo E2_DECRESC"},;
    {"E2_ISS"    , "Valor do ISS"                                               , "N", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Valor do ISS E2_ISS"},;
    {"E2_ORIGEM" , "Origem do Título"                                           , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Origem do Título E2_ORIGEM"},;
    {"E2_RATEIO" , "Rateio Centro Custo"                                        , "C", ""      ,     , "Fina050"  ,"Fatura"    	 ,                                                      , .T.,"Rateio Centro Custo E2_RATEIO"},;
	{"MV_INTGFE" , "GFE Ativo"                                     			    , "L", "@!"    ,     , "ParPad"   , "GpGerais"   ,                                                      , .T.},;
	{"MV_TMSGFE" , "Redespachos"                                   			    , "L", "@!"    ,     , "ParPad"   , "GpTMS"  	 ,                                                      , .T.},;
	{"MV_TMS2GFE", "Ocorrências"                                   			    , "L", "@!"    ,     , "ParPad"   , "GpTMS"   	 ,                                                      , .T.},;
	{"MV_CADERP" , "Origem dos Cadastros"                          			    , "C", "@!"    ,     , "ParPad"   , "OpInt1"     , {"1=ERP","2=SIGAGFE"}                                , .T.},;
	{"MV_ERPGFE" , "ERP Integrado"                                 			    , "C", "@!"    ,     , "ParPad"   , "OpInt1"     , {"1=Datasul","2=Protheus","3=RM","4=Logix","5=Outro"}, .T.},;
	{"MV_GFEI13" , "Doc. Frete Fiscal"                             			    , "C", "@!"    ,     , "ParPad"   , "OpInt1"     , {"1=sob Demanda","2=Automática","3=Não integrar"}    , .T.},;
	{"MV_GFEI14" , "Doc. Frete Custo"                              			    , "C", "@!"    ,     , "ParPad"   , "OpInt1"     , {"1=sob Demanda","2=Automática","3=Não integrar"}    , .T.},;
	{"MV_GFEI16" , "Fatura Financeiro"                             			    , "C", "@!"    ,     , "ParPad"   , "OpInt1"     , {"1=sob Demanda","2=Automática","3=Não integrar"}    , .T.},;
	{"F1_DOC"    , "Número do Documento"                                        , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Número do Documento F1_DOC"},;
    {"F1_SERIE"  , "Série"                                                      , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Série F1_SERIE"},;
    {"F1_EMISSAO", "Data Emissão"                                               , "D", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Emissão F1_EMISSAO"},;  
    {"F1_COND"   , "Condição de Pagamento"                                      , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Condição de Pagamento F1_COND"},; 
    {"F1_EST"    , "UF das notas contidas no conhecimento"                      , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"UF das notas contidas no conhecimento F1_EST"},; 
    {"F1_RECBMTO", "Data Integação Fiscal"                                      , "D", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Data Integação Fiscal F1_RECBMTO"},;            
    {"F1_CHVNFE" , "Chave CTE"                                                  , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Chave CTE F1_CHVNFE"},;                         
    {"F1_TIPO"   , "Tipo"                                                       , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Tipo F1_TIPO"},;        						 
    {"F1_FORMUL" , "Formul"                                                     , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .F.,"Formul F1_FORMUL"},;							
    {"F1_ESPECIE", "Espécie "                                                   , "C", ""      ,     , "Mata103"  ,"DocFrete1"   ,                                                      , .T.,"Espécie F1_ESPECIE"},;          				
    {"F1_ORIGEM" , "Origem"                     	                            , "C", ""      ,     , "Mata103"  ,"DocFrete1" 	 ,                                                      , .T.,"Origem F1_ORIGEM"},;
    {"D1_ITEM"   , "Item da Nota Fiscal"                                        , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Item da Nota Fiscal D1_ITEM"},;
    {"D1_DOC"    , "Número do Documento"                                        , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Número do Documento D1_DOC"},;
    {"D1_SERIE"  , "Série da Nota Fiscal"                                       , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Série da Nota Fiscal D1_SERIE"},; 
    {"D1_EMISSAO", "Data Emissão"                                               , "D", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Data Emissão D1_EMISSAO"},; 
    {"D1_COD"    , "Código Produto Frete"                                       , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Código Produto Frete D1_COD"},; 
    {"D1_UM"     , "Unidade de Medida"                                          , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Unidade de Medida D1_UM"},;
    {"D1_QUANT"  , "Quantidade do Produto"                                      , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Quantidade do Produto D1_QUANT"},;
    {"D1_VUNIT"  , "Valor Unitário"                                             , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Valor Unitário D1_VUNIT"},; 
    {"D1_TOTAL"  , "Valor Total"                                                , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Valor Total D1_TOTAL"},;
    {"D1_CONTA"  , "Código da Conta Contábil"                                   , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Código da Conta Contábil D1_CONTA"},;
    {"D1_ITEMCTA", "Item da Conta Contábil"                                     , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Item da Conta Contábil D1_ITEMCTA"},;
    {"D1_CC"     , "UF das notas contidas no conhecimento"                      , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"UF das notas contidas no conhecimento D1_CC"},; 
    {"D1_TES"    , "Tipo de entrada da nota"                                    , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Tipo de entrada da nota D1_TES"},;
    {"D1_VALICM" , "Valor do Imposto"                                           , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Valor do Imposto D1_VALICM"},;
    {"D1_PICM"   , "Alíquota Imposto"                                           , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Alíquota Imposto D1_PICM"},; 
    {"D1_BASEICM", "Base Imposto"                                               , "C", ""      ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Base Imposto D1_BASEICM"},;
    {"D1_ICMSRET", "Valor Imposto Retido"                                       , "C",  ""     ,     , "Mata103"  ,"ItensDoc" 	 ,                                                      , .T.,"Valor Imposto Retido D1_ICMSRET"},;
	{"MV_PAR11"  , "Data inicial para filtro das notas"                     	, "D", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Data inicial para filtro das notas MV_PAR11"},;
	{"MV_PAR12"  , "Data final para filtro das notas"                     		, "D", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Data final para filtro das notas MV_PAR12"},;
	{"MV_PAR13"  , "Operacação a ser executada"			                        , "C", ""      ,     , "Mata116"  ,"DocFrete2"   , {"2=Inclusão","1=Exclusão"}                          , .T.,"Operacação a ser executada (2=Inclusão;1=Exclusao) MV_PAR13"},;
	{"MV_PAR14"  , "Rementente das notas contidas no conhecimento"              , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Rementente das notas contidas no conhecimento MV_PAR14"},;
	{"MV_PAR15"  , "Loja do remetente das notas contidas no conhecimento"       , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Loja do remetente das notas contidas no conhecimento MV_PAR15"},;
	{"MV_PAR16"  , "Tipo das notas contidas no conhecimento"                    , "C", "@!"    ,     , "Mata116"  ,"DocFrete2"   , {"1=Normal","2=Devol/Benef"}                         , .T.,"Tipo das notas contidas no conhecimento (1=Normal;2=Devol/Benef) MV_PAR16"},; 
	{"MV_PAR17"  , "Aglutina Itens"                     		                , "C", ""      ,     , "Mata116"  ,"DocFrete2"	 , {"1=Aglutina itens","2=Não aglutina itens"}          , .T.,"Aglutina Itens (1=Aglutina itens;2=Não aglutina itens) MV_PAR17"},;
	{"MV_PAR18"  , "UF das notas contidas no conhecimento"                     	, "C", ""      ,     , "Mata116"  ,"DocFrete2"	 ,                                                      , .T.,"UF das notas contidas no conhecimento MV_PAR18"},;
	{"MV_PAR21"  , "Valor do conhecimento"                     			        , "N", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Valor do conhecimento MV_PAR21"},;
	{"MV_PAR22"  , "Formulario Proprio"                     		 	        , "C", ""      ,     , "Mata116"  ,"DocFrete2"   , {"2=Sim","1=Não"}                                    , .T.,"Formulario Proprio (2=Sim;1=Não) MV_PAR22"},;
	{"MV_PAR23"  , "Numero da nota de conhecimento"                     	    , "C", ""      ,     , "Mata116"  ,"DocFrete2"	 ,                                                      , .T.,"Numero da nota de conhecimento MV_PAR23"},;
	{"MV_PAR24"  , "Serie da nota de conhecimento"                     			, "C", ""      ,     , "Mata116"  ,"DocFrete2"	 ,                                                      , .T.,"Serie da nota de conhecimento MV_PAR24"},;
	{"MV_PAR27"  , "TES a ser utilizada nos itens do conhecimento"              , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"TES a ser utilizada nos itens do conhecimento MV_PAR27"},;
	{"MV_PAR28"  , "Valor da base de calculo do ICMS retido"                    , "N", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Valor da base de calculo do ICMS retido MV_PAR28"},;
	{"MV_PAR29"  , "Valor do ICMS retido"                     			        , "N", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Valor do ICMS retido MV_PAR29"},;
	{"MV_PAR31"  , "Condicao de pagamento"                     			        , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Condicao de pagamento MV_PAR31"},;
	{"EMISSAO"   , "Data de emissao do conhecimento"                     		, "D", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Data de emissao do conhecimento Emissão"},;
	{"F1_ESPECIE", "Especie do documento"                     			        , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Especie do documento F1_ESPECIE"},;
	{"NATUREZA"  , "Natureza do documento"                     			        , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Natureza do documento Natureza"},;
	{"F1_CHVNFE" , "Chave CTE"                     			                    , "C", ""      ,     , "Mata116"  ,"DocFrete2"   ,                                                      , .T.,"Chave CTE F1_CHVNFE"},;
	{"TPCTE"     , "Tipo CTE"                     			                    , "C", ""      ,     , "Mata116"  ,"DocFrete2" 	 ,                                                      , .T.,"Tipo CTE TPCTE"};
	}                                                                                                                                                               
	
	For nCont := 1 To Len(aCampos)
		AAdd(aCampos[nCont], GFES006GTT(aCampos[nCont][1]))
	Next nCont
   
    oStruct:AddField('NRDC'  ,'28','Número do Documento de Carga','Número do Documento de Carga NRDC',Nil,'GET',Nil,Nil,"GW1ORI"  ,.T.,"Mata116","DocCar2",Nil,Nil,Nil,.F.)
    oStruct:AddField('SERDC'  ,'29','Série do Documento de Carga','Série do Documento de Carga SERDC',Nil,'GET',Nil,Nil,,.F.,"Mata116","DocCar2",Nil,Nil,Nil,.F.) 
    // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Armazém Origem
    
    //Fiscal
    oStruct:AddField('F1_FORNECE'  ,'40',"Forncedor","Forncedor F1_FORNECE",Nil,'GET',Nil,Nil,"SA2FOR"  ,.T.,"Mata103","DocFrete1",Nil,Nil,Nil,.F.)
    oStruct:AddField('F1_LOJA'  ,'41',"Loja","Loja F1_LOJA",Nil,'GET',Nil,Nil,,.F.,"Mata103","DocFrete1",Nil,Nil,Nil,.F.)
    
    oStruct:AddField('D1_FORNECE'  ,'11',"Forncedor","Forncedor D1_FORNECE",Nil,'GET',Nil,Nil,"SA2FOR"  ,.T.,"Mata103","ItensDoc",Nil,Nil,Nil,.F.)
    oStruct:AddField('D1_LOJA'  ,'12',"Loja","Loja D1_LOJA",Nil,'GET',Nil,Nil,,.F.,"Mata103","ItensDoc",Nil,Nil,Nil,.F.)
    
    //Apropriação de Despesa
    oStruct:AddField('MV_PAR25'  ,'50',"Forncedor","Forncedor MV_PAR25",Nil,'GET',Nil,Nil,"SA2FOR"  ,.T.,"Mata116","DocFrete2",Nil,Nil,Nil,.F.)
    oStruct:AddField('MV_PAR26'  ,'51',"Loja","Loja MV_PAR26",Nil,'GET',Nil,Nil,,.F.,"Mata116","DocFrete2",Nil,Nil,Nil,.F.)
    
    //Financeiro
    oStruct:AddField('E2_FORNECE'  ,'11',"Forncedor","Forncedor E2_FORNECE",Nil,'GET',Nil,Nil,"SA2FOR"  ,.T.,"Fina050","Fatura",Nil,Nil,Nil,.F.)
    oStruct:AddField('E2_LOJA'  ,'12',"Loja","Loja E2_LOJA",Nil,'GET',Nil,Nil,,.F.,"Fina050","Fatura",Nil,Nil,Nil,.F.)
    
    //Campos de Erro
    oStruct:AddField('ERRO103'  ,'50',"Erro","Descrição",Nil,'GET',"@!",Nil,Nil  ,.T.,"Mata103","Erro1",Nil,Nil,Nil,.F.) //Fiscal
    oStruct:AddField('ERRO116'  ,'30',"Erro","Descrição",Nil,'GET',"@!",Nil,Nil  ,.T.,"Mata116","Erro2",Nil,Nil,Nil,.F.) //Apropriação de Despesa
    oStruct:AddField('ERROFIN'  ,'50',"Erro","Descrição",Nil,'GET',"@!",Nil,Nil  ,.T.,"Fina050","Erro3",Nil,Nil,Nil,.F.) // Financeiro
    
    oStruct:AddField('DESC'  ,'50',"Orientações Gerais","Orientações Gerais",Nil,'M',"@!",Nil,Nil  ,.F.,"ParPad","Informa",Nil,Nil,Nil,.F.) // Descrição
	
	aFolder := {{"ParPad" ,"Parâmetros"  }	,;
				{"Mata103" ,"Fiscal"  }	,;
				{"Mata116" ,"Apropriação de Despesa"  }	,;
				{"Fina050" ,"Financeiro"  }	}

	For nCont := 1 to Len(aFolder)
		oStruct:AddFolder(aFolder[nCont][1],aFolder[nCont][2])
	Next nCont

	For nCont := 1 to len(aCampos)
		oStruct:AddField(aCampos[nCont][1], NTOC(nCont,32,2), aCampos[nCont][2] ,aCampos[nCont][10] , , aCampos[nCont][3], aCampos[nCont][4],/*bPICTVAR*/,aCampos[nCont][5], aCampos[nCont][9] /*lCANCHANGE*/,aCampos[nCont][6]/*cFOLDER*/,aCampos[nCont][7]/*cGRUP*/,aCampos[nCont][8]/*@aCOMBOVALUES*/,/*nMAXLENCOMBO*/," ",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	Next nCont
	
    oStruct:AddGroup("GpGerais"	, "Gerais"  , "ParPad", 2)
    oStruct:AddGroup("GpTMS"   	, "SIGATMS" , "ParPad", 2)
    oStruct:AddGroup("OpInt1"	, "Opções de Integração", "ParPad", 2) // "Opções de Integração"
    oStruct:AddGroup("Informa"	, "Informações do Programa"  , "ParPad", 2) 
    
	oStruct:AddGroup("DocFrete1"   , "Documento de Frete", "Mata103", 2)
	oStruct:AddGroup("ItensDoc"   , "Itens Documento", "Mata103", 2)
    oStruct:AddGroup("Erro1"   , "Erro", "Mata103", 2)
	 
   	oStruct:AddGroup("DocFrete2"   , "Documento de Frete", "Mata116", 2)
	oStruct:AddGroup("DocCar2"   , "Documento de Carga", "Mata116", 2)
	oStruct:AddGroup("Erro2"   , "Erro", "Mata116", 2)
	
    oStruct:AddGroup("Fatura"	, "Fatura"  , "Fina050", 2)
	oStruct:AddGroup("RatAll"	, "RatAll"  , "Fina050", 2)
	oStruct:AddGroup("Erro3"   , "Erro", "Fina050", 2)

	oView := FWFormView():New()
	oView:SetModel(oModel)	
	oView:AddField( "GFES006_01" , oStruct, /*cLinkID*/ )
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddUserButton("Validar Fiscal", "MAGIC_BMP", {|| GFES006MA3()}, )
	oView:AddUserButton("Validar Apropriação de Despesa", "MAGIC_BMP", {|| GFEA065In()}, ) //Deve ser chamado essa função do GFEA065 devido a uma condição do mata116.prw, onde o GFEA065 deve estar na pilha de chamada.
	oView:AddUserButton("Validar Financeiro", "MAGIC_BMP", {|| GFES006FIN()}, )
	oView:SetOwnerView("GFES006_01","MASTER")

Return oView

//------------------------------------------------------------------------------------------------


//-----------------------------------------------------

Static Function GFES006GTT(cPar)

Return AllTrim( Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESCRIC") + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC1")   + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC2"))   + ;
			    " | " + Alltrim(Posicione("SX6",1,xFilial("SX6")+cPar,"X6_VAR") )

//-----------------------------------------------------

/*/{Protheus.doc} -()
Função para integração com o materiais. (MATA103).
Generico

@sample
GFES006MA3()

@author Leonardo Ribas Jimenez Hernandez
@since 04/07/2016
@version 1.0
/*///-----------------------------------------------------

Function GFES006MA3()

	Local aErro := {}
	Local nX := 0
	Local lErro := .F.
	Local lRet := .F.
	Local aDocFrete := {}
	Local aItensDoc := {}
	Local aItemDoc := {}
	Local oModel := FWModelActive()
	Local oView := FwViewActive()
	Local cMsg      := ""
		
	Private lMsHelpAuto := .F.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	Private aHeader        := {}
	
	//aDocFrete103
  	aAdd(aDocFrete,{"F1_DOC",     FwFldGet("F1_DOC"),  Nil})    //Número do Documento
	aAdd(aDocFrete,{"F1_SERIE",   FwFldGet("F1_SERIE"), Nil})   //Série
	aAdd(aDocFrete,{"F1_FORNECE", FwFldGet("F1_FORNECE"), Nil}) //Fornecedor
	aAdd(aDocFrete,{"F1_LOJA",    FwFldGet("F1_LOJA"), Nil})    //Loja
	aAdd(aDocFrete,{"F1_EMISSAO", FwFldGet("F1_EMISSAO"), Nil}) //Data Emissão
	aAdd(aDocFrete,{"F1_COND",    FwFldGet("F1_COND"), Nil})      //Condição de Pagamento 
	aAdd(aDocFrete,{"F1_EST",     FwFldGet("F1_EST"), Nil})      //UF das notas contidas no conhecimento
	aAdd(aDocFrete,{"F1_RECBMTO", FwFldGet("F1_RECBMTO"), Nil}) //Data Integação Fiscal
	aAdd(aDocFrete,{"F1_CHVNFE",  FwFldGet("F1_CHVNFE"), Nil})  //Chave CTE
	aAdd(aDocFrete,{"F1_TIPO",    FwFldGet("F1_TIPO"), Nil})    //Tipo
	aAdd(aDocFrete,{"F1_FORMUL",  FwFldGet("F1_FORMUL"), Nil})  //Formul
	aAdd(aDocFrete,{"F1_ESPECIE", FwFldGet("F1_ESPECIE"), Nil}) //Espécie
	aAdd(aDocFrete,{"F1_ORIGEM",  FwFldGet("F1_ORIGEM"), Nil})  //Origem

    //aItemDoc
    aAdd(aItemDoc,{"D1_ITEM",   FwFldGet("D1_ITEM"), Nil})  //Item da Nota Fiscal
    aAdd(aItemDoc,{"D1_DOC",    FwFldGet("D1_DOC"), Nil})  //Número do Documento
    aAdd(aItemDoc,{"D1_SERIE",  FwFldGet("D1_SERIE"), Nil})  //Série da Nota Fiscal
    aAdd(aItemDoc,{"D1_FORNECE",FwFldGet("D1_FORNECE"), Nil})  //Código do Fornecedor
    aAdd(aItemDoc,{"D1_LOJA",   FwFldGet("D1_LOJA"), Nil})  //Loja
    aAdd(aItemDoc,{"D1_EMISSAO",FwFldGet("D1_EMISSAO"), Nil})  //Data Emissão
    aAdd(aItemDoc,{"D1_COD",    FwFldGet("D1_COD"), Nil})  //Código Produto Frete
    aAdd(aItemDoc,{"D1_UM",     FwFldGet("D1_UM"), Nil})  //Unidade de Medida
    aAdd(aItemDoc,{"D1_QUANT",  Val (FwFldGet("D1_QUANT")), Nil})  //Quantidade do Produto
    aAdd(aItemDoc,{"D1_VUNIT",  Val (FwFldGet("D1_VUNIT")), Nil})  //Valor Unitário
    aAdd(aItemDoc,{"D1_TOTAL",  Val (FwFldGet("D1_TOTAL")), Nil})  //Valor Total
    aAdd(aItemDoc,{"D1_CONTA",  FwFldGet("D1_CONTA"), Nil})  //Código da Conta Contábil
    aAdd(aItemDoc,{"D1_ITEMCTA",FwFldGet("D1_ITEMCTA"), Nil})  //Item da Conta Contábil
    aAdd(aItemDoc,{"D1_CC",     FwFldGet("D1_CC"), Nil})  //UF das notas contidas no conhecimento
    aAdd(aItemDoc,{"D1_TES",    FwFldGet("D1_TES"), Nil})  //Tipo de entrada da nota
    aAdd(aItemDoc,{"D1_VALICM", Val (FwFldGet("D1_VALICM")), Nil})  //Valor do Imposto
    aAdd(aItemDoc,{"D1_PICM",   Val (FwFldGet("D1_PICM")), Nil})  //Alíquota Imposto
    aAdd(aItemDoc,{"D1_BASEICM",Val (FwFldGet("D1_BASEICM")), Nil})  //Base Imposto
    aAdd(aItemDoc,{"D1_ICMSRET",Val (FwFldGet("D1_ICMSRET")), Nil})  //Valor Imposto Retido
    
    Aadd(aItensDoc, aItemDoc)

	IF !VALIDARCAMPO(aDocFrete[1][2])  //Número do Documento
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(aDocFrete[3][2])  //Fornecedor
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(aDocFrete[4][2])  //Loja
       Return lRet
    EndIf    

	IF !VALIDARCAMPO(aDocFrete[5][2])  //Data de Emissão
       Return lRet
    EndIf

	IF !VALIDARCAMPO(aDocFrete[10][2])  //Tipo
       Return lRet
    EndIf

	IF !VALIDARCAMPO(aItensDoc[1][4][2])  //Fornecedor
       Return lRet
    EndIf

	IF !VALIDARCAMPO(aItensDoc[1][5][2])  //Loja
       Return lRet
    EndIf  
       
  If !BuscaDocSF1(aDocFrete[1][2],aDocFrete[2][2],aDocFrete[3][2],aDocFrete[4][2],aDocFrete[10][2]) 
  		MsAguarde( {|| MsExecAuto( {|x,y,z| MATA103(x,y,z) }, aDocFrete,aItensDoc,3 ) }, 'Aguarde, enviando ao MATA103...' )
  
  		If lMsErroAuto
		   aErro := GetAutoGrLog()
           cMsg := ""

		   For nX := 1 To Len(aErro)
			   cMsg += aErro[nX] + CRLF
		   Next nX

		   lErro := .T.
		EndIf
			
			If lErro
				MsgInfo("Não enviado para atualização.")
		    Else
				MsgInfo("Atualizado no Fiscal")
		    EndIf

   oModel:GetModel("GFES006_01"):SetValue("ERRO103",cMsg) 
   oView:Refresh()
  End If
  
Return !lErro

//-----------------------------------------------------
/*/{Protheus.doc} -()
Função para integração com o materiais. (MATA116).
Generico

@sample
GFES006MA6()

@author Leonardo Ribas Jimenez Hernandez
@since 28/06/2016
@version 1.0
/*///-----------------------------------------------------
Function GFES006MA6()

	Local aErro := {}
	Local aEmis := {}
	Local nX := 0
	Local lErro := .F.
	Local lRet  := .F.
	Local aDocFrete := {}
	Local aNotasFis := {}
	Local oModel := FWModelActive()
	Local oView := FwViewActive()
	
	Local cMsg      := ""
	Local cNrDc	  	:= ""
	Local cSerDc    := ""
	
	Private lMsHelpAuto := .F.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	Private aHeader        := {}
	
	//aDocFrete116
  	aAdd(aDocFrete,{"MV_PAR11",  FwFldGet("MV_PAR11"),  Nil}) // Data inicial para filtro das notas //
	aAdd(aDocFrete,{"MV_PAR12",  FwFldGet("MV_PAR12"), Nil}) // Data final para filtro das notas //dDataBase
	aAdd(aDocFrete,{"MV_PAR13",  Val(FwFldGet("MV_PAR13")), Nil}) // 2-Inclusao ; 1=Exclusao
	aAdd(aDocFrete,{"MV_PAR14",  FwFldGet("MV_PAR14"), Nil}) // Rementente das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR15",  FwFldGet("MV_PAR15"), Nil}) // Loja do remetente das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR16",  Val(FwFldGet("MV_PAR16")), Nil}) // Tipo das notas contidas no conhecimento: 1=Normal ; 2=Devol/Benef
	aAdd(aDocFrete,{"MV_PAR17",  Val(FwFldGet("MV_PAR17")), Nil}) // 1=Aglutina itens ; 2=Nao aglutina itens
	aAdd(aDocFrete,{"MV_PAR18",  FwFldGet("MV_PAR18"), Nil}) // UF das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR21",  FwFldGet("MV_PAR21"), Nil}) // Valor do conhecimento
	aAdd(aDocFrete,{"MV_PAR22",  Val(FwFldGet("MV_PAR22")), Nil}) // Formulario Proprio 2=Sim 1=Nao
	aAdd(aDocFrete,{"MV_PAR23",  FwFldGet("MV_PAR23"), Nil}) // Numero da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR24",  FwFldGet("MV_PAR24"), Nil}) // Serie da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR25",  FwFldGet("MV_PAR25"), Nil}) // Fornecedor da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR26",  FwFldGet("MV_PAR26"), Nil}) // Loja do fornecedor da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR27",  FwFldGet("MV_PAR27"), Nil}) // TES a ser utilizada nos itens do conhecimento
	aAdd(aDocFrete,{"MV_PAR28",  FwFldGet("MV_PAR28"), Nil}) // Valor da base de calculo do ICMS retido
	aAdd(aDocFrete,{"MV_PAR29",  FwFldGet("MV_PAR29"), Nil}) // Valor do ICMS retido
	aAdd(aDocFrete,{"MV_PAR31",  FwFldGet("MV_PAR31"), Nil}) // Condicao de pagamento
	aAdd(aDocFrete,{"Emissao",   FwFldGet("EMISSAO" ), Nil}) // Data de emissao do conhecimento
	aAdd(aDocFrete,{"F1_ESPECIE",FwFldGet("F1_ESPECIE"), Nil}) // Especie do documento
	aAdd(aDocFrete,{"Natureza",  FwFldGet("NATUREZA" ), Nil}) //Natureza do documento
	aAdd(aDocFrete,{"F1_CHVNFE", FwFldGet("F1_CHVNFE")	, Nil}) //Chave CTE
	aAdd(aDocFrete,{"TPCTE",     FwFldGet("TPCTE"    ),nil}) //Tipo CTE
	//aAdd(aDocFrete,{"D1_OPER",FwFldGet("D1_OPER"),nil}) //Tipo de operação,
	
	// Array aNotasFis
	cNrdc := oModel:GetModel("GFES006_01"):GetValue('NRDC') 
	cNrDc  := PadR(cNrDc, TamSX3("F1_DOC")[1])
	
	cSerDc := oModel:GetModel("GFES006_01"):GetValue('SERDC')
	cSerDc := PadR(cSerDc, TamSX3("F1_SERIE")[1])
	
	//aEmis	
	AADD(aEmis, {oModel:GetModel("GFES006_01"):GetValue('MV_PAR25')})
	AADD(aEmis, {oModel:GetModel("GFES006_01"):GetValue('MV_PAR26')})
	
    Aadd(aNotasFis,{ {"PRIMARYKEY",cNrDc+cSerDc+aEmis[1][1]+aEmis[2][1],Nil} }) 
	    
	IF !VALIDARCAMPO(aDocFrete[2][2])  //Data Final para filtro das notas
       Return lRet
    EndIf
    

	IF !VALIDARCAMPO(aDocFrete[11][2])  //Número da nota de conhecimento
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(aDocFrete[13][2])  //Fornecedor da nota de conhecimento
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(aDocFrete[14][2])  //Loja do fornecedor da nota de conhecimento
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(aDocFrete[15][2])  //TES a ser utilizada nos itens de conhecimento
       Return lRet
    EndIf
    
	IF !VALIDARCAMPO(cNrDc)  //Número do documento de carga
       Return lRet
    EndIf

  If !BuscaDocSF1(aDocFrete[11][2],aDocFrete[12][2],aDocFrete[13][2],aDocFrete[14][2],aDocFrete[21][2]) 
   	 MsAguarde( {|| MsExecAuto( {|x,y| MATA116(x,y) }, aDocFrete, aNotasFis ) }, 'Aguarde, enviando ao MATA116...' )
  
     If lMsErroAuto
	    aErro := GetAutoGrLog()
        cMsg := ""

		For nX := 1 To Len(aErro)
		    cMsg += aErro[nX] + CRLF
	    Next nX
            lErro := .T.
     EndIf
			
	 If lErro
	    MsgInfo("Não enviado para atualização.")
     Else
		MsgInfo("Atualizado no Apropriação de Despesa")
	 EndIf

     oModel:GetModel("GFES006_01"):SetValue("ERRO116",cMsg) 
     oView:Refresh()
  End If
  
Return !lErro
//-----------------------------------------------------
/*/{Protheus.doc} -()
Função para integração com o financeiro. (FINA050).
Generico

@sample
GFES006FIN()

@author Leonardo Ribas Jimenez Hernandez
@since 11/07/2016
@version 1.0
/*///-----------------------------------------------------
Function GFES006FIN()

	Local aErro := {}
	Local nX := 0
	Local lErro := .F.
	Local lRet  := .F.
	Local aFatura := {}
	Local aRatCont := {}
	Local aRatAll := {}
	Local aPreAll := {}
	Local oModel := FWModelActive()
	Local oView := FwViewActive()
	
	Local nOperacao := 3
	
	Local cMsg      := ""
	
	Private lMsHelpAuto := .F.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	Private aHeader        := {}
	
	//aFatura
  	aAdd(aFatura,{"E2_PREFIXO",  FwFldGet("E2_PREFIXO"),  Nil})
	aAdd(aFatura,{"E2_NUM"    ,  FwFldGet("E2_NUM"),  Nil})
	aAdd(aFatura,{"E2_PARCELA",  FwFldGet("E2_PARCELA"),  Nil})
	aAdd(aFatura,{"E2_TIPO"   ,  FwFldGet("E2_TIPO"),  Nil})
	aAdd(aFatura,{"E2_NATUREZ",  Alltrim(FwFldGet("E2_NATUREZ")),  Nil})
	aAdd(aFatura,{"E2_EMISSAO",  FwFldGet("E2_EMISSAO"),  Nil})
	aAdd(aFatura,{"E2_VENCTO" ,  FwFldGet("E2_VENCTO"),  Nil})
	aAdd(aFatura,{"E2_VENCREA",  FwFldGet("E2_VENCREA"),  Nil})
	aAdd(aFatura,{"E2_VALOR"  ,  FwFldGet("E2_VALOR"),  Nil})
	aAdd(aFatura,{"E2_VLCRUZ" ,  FwFldGet("E2_VLCRUZ"),  Nil})
	aAdd(aFatura,{"E2_FORNECE",  FwFldGet("E2_FORNECE"),  Nil})
	aAdd(aFatura,{"E2_LOJA"   ,  FwFldGet("E2_LOJA"),  Nil})
	aAdd(aFatura,{"E2_VALJUR" ,  FwFldGet("E2_VALJUR"),  Nil})
	aAdd(aFatura,{"E2_DECRESC",  FwFldGet("E2_DECRESC"),  Nil})
	aAdd(aFatura,{"E2_ISS"    ,  FwFldGet("E2_ISS"),  Nil})
	aAdd(aFatura,{"E2_ORIGEM" ,  FwFldGet("E2_ORIGEM"),  Nil})
	aAdd(aFatura,{"E2_RATEIO" ,  FwFldGet("E2_RATEIO"),  Nil})
	
	//Dados dos Rateios
    aRatCont := { {"CTJ_DEBITO" , FWFldGet("GW7_CTACTB") , Nil },;
				{"CTJ_VALOR"  , FWFldGet("GW7_VLMOV")  , Nil },;
				{"CTJ_CCD"    , FWFldGet("GW7_CCUSTO") , Nil } }

    Aadd(aRatAll, aRatCont)
    
    IF !VALIDARCAMPO(aFatura[2][2])  //Número de Documento
       Return lRet
    EndIf
    
    IF !VALIDARCAMPO(aFatura[11][2])  //Fornecedor
       Return lRet
    EndIf
    
    IF !VALIDARCAMPO(aFatura[12][2])  //Loja
       Return lRet
    EndIf
    
    IF !VALIDARCAMPO(aFatura[17][2])  //Rateio
       Return lRet
    EndIf
    
  If !Empty(aFatura)
  	 MsAguarde( {|| MsExecAuto({ |a,b,c,d| FINA050(a,,b,,,,,c,d)}, aFatura,nOperacao,aRatAll,aPreAll ) }, 'Aguarde, enviando ao Financeiro...' )
  		
	 If lMsErroAuto
		aErro := GetAutoGrLog()
		cMsg := ""
	
	    For nX := 1 To Len(aErro)
			cMsg += aErro[nX] + CRLF
		Next nX
	       	lErro := .T.
	 EndIf
		
	 If lErro
		MsgInfo("Não enviado para atualização.")
	 Else
	    MsgInfo("Atualizado no Financeiro")
     EndIf
	
     oModel:GetModel("GFES006_01"):SetValue("ERROFIN",cMsg) 
     oView:Refresh()
  End If
  
Return !lErro

//-----------------------------------------------------
/*/{Protheus.doc} -()
Função utilizada para verificar se o campo obrigatório foi informado.
Generico

@parametros
cConteudo: Conteúdo do Campo

@sample
VALIDARCAMPO()

@author Leonardo Ribas Jimenez Hernandez
@since 14/07/2016
@version 1.0
/*///-----------------------------------------------------
Function VALIDARCAMPO(cConteudo)
	Local lRet       := .T.
	
	IF Empty(cConteudo)
		MsgInfo("Informações obrigatórias não preenchidas")
        Return !lRet
    EndIf

Return lRet

//-----------------------------------------------------
/*/{Protheus.doc} -()
Função utilizada para fazer a inclusão do campo de informações do programa.
Generico

@parametros
oModel: Modelo de dados

@sample
CarregaDesc()

@author Leonardo Ribas Jimenez Hernandez
@since 14/07/2016
@version 1.0
/*///-----------------------------------------------------
Function CarregaDesc(oModel)
Local cTexto := "Este programa especial visa testar as rotinas de integração com alguns módulos do ERP Protheus. O objetivo é verificar se o problema reportado pelo cliente depende do módulo de origem da informação ou, independente da origem o erro já ocorre."

oModel:GetModel('GFES006_01'):LoadValue('DESC',ctexto)

Return .T.

//-----------------------------------------------------
/*/{Protheus.doc} -()
Função utilizada para verificar se o documento já foi integrado na tabela SF1.
Generico

@parametros
cF1_DOC: Documento
cF1_SERIE: Série
cF1_FORNECE: Código do Fornecedor
cF1_LOJA: Loja
cF1_TIPO: Tipo

@sample
BuscaDocSF1()

@author Leonardo Ribas Jimenez Hernandez
@since 14/07/2016
@version 1.0
/*///-----------------------------------------------------
           
Function BuscaDocSF1(cF1_DOC,cF1_SERIE,cF1_FORNECE,cF1_LOJA,cF1_TIPO)
	Local lRet := .T.
	Local aAreaSF1

	cF1_DOC     := PadR(cF1_DOC, TamSX3("F1_DOC")[1])	
	cF1_SERIE   := PadR(cF1_SERIE, TamSX3("F1_SERIE")[1])	
	cF1_FORNECE := PadR(cF1_FORNECE, TamSX3("F1_FORNECE")[1])	
	cF1_LOJA    := PadR(cF1_LOJA, TamSX3("F1_LOJA")[1])	
	cF1_TIPO    := PadR(cF1_TIPO, TamSX3("F1_TIPO")[1])	
	
    aAreaSF1 := SF1->(GetArea())
	dbSelectArea("SF1")
	SF1->(dbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
	If SF1->(dbSeek(xFilial("SF1") + cF1_DOC + cF1_SERIE + cF1_FORNECE + cF1_LOJA + cF1_TIPO))
       MsgInfo("Documento já integrado")
       Return lRet          
	EndIf
	RestArea(aAreaSF1)
	aSize(aAreaSF1,0)

Return !lRet

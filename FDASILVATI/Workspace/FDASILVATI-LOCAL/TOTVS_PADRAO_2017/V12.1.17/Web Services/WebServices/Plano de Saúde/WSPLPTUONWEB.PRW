#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PtuOnLayWB
Retorna array com os layouts das transacoes PTU Online

@author  PLS TEAM
@version P11
@since   29/08/16
/*/
//------------------------------------------------------------------- 
Function PtuOnLayWB(cCodTra)
Local aStrucPtu := {}        
LOCAL lPTUOn70  := Alltrim(GetNewPar("MV_PTUVEON","70")) >= "70" 
LOCAL cVersao   := "0"+GetNewPar("MV_PTUVEON","70")
/* 
Estrutura do array de configuracao dos layouts

[01] -> Layout
[02] -> Tag (Elemento de Dado)
[03] -> Campo PTU (indicar 10 caracteres no maximo)        
[04] -> Array de trabalho
[05] -> Indica tag de abertura de no
[06] -> Conteudo pre-estabelecido caso a tag nao tenha sido informada no array de dados
[07] -> Nivel de tag (controla nos e seus filhos)  
[08] -> Tipo do Dado (C-Caracter / D-Data)
[09] -> Regra para geracao da tag
[10] -> Indica que e uma tag array que tem repeticao
[11] -> Indica a regra de repeticao da tag array
[12] -> Indica a variavel de controle do array de repeticao
[13] -> Indica se a tag e obrigatoria   
[14] -> Indica o tamanho do campo

As versoes do PTU sempre trabalham em no maximo duas versoes simultaneas.
Ao criar um novo Array de versao, remover o mais antigo.
*/    

Do Case
	
	Case cCodTra == "00600"
		
		If lPTUOn70
			
			//00600 - Pedido de Autorizacao (Versao 7.0)   
			
			//Cabecalho
			AAdd(aStrucPtu,{"00600","pedidoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00600","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00600"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00600","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00600","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())) ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00600","pedidoAutorizacao"        ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","numeroTransacaoPrestadora","NR_IDENT_O"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00600","identificacaoBeneficiario",""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoIdentificacao"      ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00600","identificacaoBiometrica"  ,"DS_BIOMETR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","numeroViaCartao"          ,"NR_VIA_CAR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","codigoCID"                ,"CD_CID"       ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","tpRedeMIN"                ,"TIPO_REDE_"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","prestador"                ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoPrestador"          ,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","nomePrestador"            ,"NM_PRESTAD"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00600","prestadorRequisitante"    ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoPrestador"          ,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","codigoEspecialidadeMedica","CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","idUrgenciaEmergencia"     ,"ID_URG_EME"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","dataAtendimento"          ,"DT_ATENDIM"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","numeroVersaoPTU"          ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","idRN"                     ,"ID_RN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpInternacao"             ,"TP_INTERNA"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","idAcidente"               ,"ID_ACIDENT"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdUnimedAtend"            ,"CD_UNI_ATE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())),2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","idAnexo"                  ,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpSexo"                   ,"TP_SEXO"      ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","nrIdade"                  ,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00600","dataSugeridaInternacao"   ,"DT_SUG_INT"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","idOrdemServico"           ,"ID_ORDEM_S"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","nrIdentOrdemServico"      ,"NR_IDE_OS"    ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00600","nrVerTiss"                ,"NR_VER_TIS"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,7})
			AAdd(aStrucPtu,{"00600","observacao"               ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","indicacaoClinica"         ,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","idLiminar"                ,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdIBGE"                   ,"CD_IBGE"      ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,7})
			AAdd(aStrucPtu,{"00600","protocoloAtendimento"     ,"PROT_ATEND"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,20})
			AAdd(aStrucPtu,{"00600","token"                    ,"TOKEN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,6})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00600","blocoServicoPedido"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","pedidoServico"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00600","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","quantidadeServico"           ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00600","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoAnvisa"                ,"CD_ANVISA"    ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00600","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00600","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00600","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00600","dadosAnexoOPME"             ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","dsOPME"                     ,"DS_OPME"      ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","justificativaTecnica"       ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00600","dsMatSolic"                 ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteOPME",""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"           ,"NM_SOLIC_O"   ,"aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"             ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"              ,"END_EM_OPM"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Quimio
			AAdd(aStrucPtu,{"00600","dadosAnexoQuimio"             ,""             ,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","descricaoDiagCitHist"         ,"DS_DIAG_QU"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","informacoesRelevantes"        ,"DS_INF_QUI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","planoTerapeutico"             ,"DS_PL_TERA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00600","dsQuimio"                     ,"DS_QUIMIO"    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","alturaBenef"                  ,"NR_ALTBENE"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00600","pesoBenef"                    ,"NR_PESOBEN"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00600","supCorp"                      ,"NR_SUPCORP"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00600","dataDiag"                     ,"DT_DIAG"      ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID1"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID2"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID3"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID4"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","estadTumor"                   ,"CD_ESTADIA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpQuimio"                     ,"TP_QUIMIO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdFinalidade"                 ,"CD_FINALID"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdEcog"                       ,"CD_ECOG"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","clTumor"                      ,"CL_TUMOR"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","clNodulo"                     ,"CL_NODULO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","clMetastase"                  ,"CL_METASTA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","numeroCiclos"                 ,"NR_CICLOS"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","cicloAtual"                   ,"NR_CL_ATUA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","qtDiasCicloAtual"             ,"QT_DIAS_CI"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","intervaloCiclos"              ,"NR_INTERV"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","dsCirurgia"                   ,"DS_CIRURGI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtCirurgia"                   ,"DT_CIRURGI"   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","dsAreaIrrad"                  ,"DS_AREA_IR"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtIrrad"                      ,"DT_IRRAD"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteQuimio",""             ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"             ,"NM_SOL_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"               ,"NR_TEL_QUI"   ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"                ,"END_EM_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Radio
			AAdd(aStrucPtu,{"00600","dadosAnexoRadio "             ,""             ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","descricaoDiagCitHist"         ,"DS_DIAG_RA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","informacoesRelevantes"        ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","dsRadio"                      ,"DS_RADIO"     ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","dataDiag"                     ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID1"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID2"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID3"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID4"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","estadTumor"                   ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdFinalidade"                 ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdEcog"                       ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdDiagImg"                    ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","qtCampos"                     ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","qtDoseDia"                    ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","qtDoseTotal"                  ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","qtDiasTratamento"             ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","dtPrevAdmin"                  ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","dsCirurgia"                   ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtCirurgia"                   ,"DT_CIRURGI"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","dsQuimio"                     ,"DS_QUIMIOT"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtQuimio"                     ,"DT_QUIMIOT"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteRadio" ,""             ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"             ,"NM_SOL_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"               ,"NR_TEL_RAD"   ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"                ,"END_EM_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		Else
		
			//00600 - Pedido de Autorizacao - Versao 6.0
		
			//Cabecalho
			AAdd(aStrucPtu,{"00600","pedidoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00600","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00600"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00600","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00600","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())) ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00600","pedidoAutorizacao"        ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","numeroTransacaoPrestadora","NR_IDENT_O"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00600","identificacaoBeneficiario",""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoIdentificacao"      ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00600","identificacaoBiometrica"  ,"DS_BIOMETR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","numeroViaCartao"          ,"NR_VIA_CAR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","codigoCID"                ,"CD_CID"       ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","tpRedeMIN"                ,"TIPO_REDE_"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","prestador"                ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoPrestador"          ,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","nomePrestador"            ,"NM_PRESTAD"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00600","prestadorRequisitante"    ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoUnimed"             ,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","codigoPrestador"          ,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","codigoEspecialidadeMedica","CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","idUrgenciaEmergencia"     ,"ID_URG_EME"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","dataAtendimento"          ,"DT_ATENDIM"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","numeroVersaoPTU"          ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","idRN"                     ,"ID_RN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpInternacao"             ,"TP_INTERNA"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","idAcidente"               ,"ID_ACIDENT"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdUnimedAtend"            ,"CD_UNI_ATE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())),2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","idAnexo"                  ,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpSexo"                   ,"TP_SEXO"      ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","nrIdade"                  ,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00600","dataSugeridaInternacao"   ,"DT_SUG_INT"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","idOrdemServico"           ,"ID_ORDEM_S"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","nrIdentOrdemServico"      ,"NR_IDE_OS"    ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00600","nrVerTiss"                ,"NR_VER_TIS"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,7})
			AAdd(aStrucPtu,{"00600","observacao"               ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","indicacaoClinica"         ,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","idLiminar"                ,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdIBGE"                   ,"CD_IBGE"      ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,7})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00600","blocoServicoPedido"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","pedidoServico"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00600","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","quantidadeServico"           ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00600","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","codigoAnvisa"                ,"CD_ANVISA"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00600","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00600","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00600","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00600","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00600","dadosAnexoOPME"             ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","dsOPME"                     ,"DS_OPME"     ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","justificativaTecnica"       ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00600","dsMatSolic"                 ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteOPME",""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"           ,"NM_SOLIC_O"   ,"aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"             ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"              ,"END_EM_OPM"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Quimio
			AAdd(aStrucPtu,{"00600","dadosAnexoQuimio"             ,""             ,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","descricaoDiagCitHist"         ,"DS_DIAG_QU"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","informacoesRelevantes"        ,"DS_INF_QUI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","planoTerapeutico"             ,"DS_PL_TERA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00600","dsQuimio"                     ,"DS_QUIMIO"    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","alturaBenef"                  ,"NR_ALTBENE"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00600","pesoBenef"                    ,"NR_PESOBEN"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00600","supCorp"                      ,"NR_SUPCORP"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00600","dataDiag"                     ,"DT_DIAG"      ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID1"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID2"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID3"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID4"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","estadTumor"                   ,"CD_ESTADIA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","tpQuimio"                     ,"TP_QUIMIO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdFinalidade"                 ,"CD_FINALID"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdEcog"                       ,"CD_ECOG"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","clTumor"                      ,"CL_TUMOR"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","clNodulo"                     ,"CL_NODULO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","clMetastase"                  ,"CL_METASTA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","numeroCiclos"                 ,"NR_CICLOS"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","cicloAtual"                   ,"NR_CL_ATUA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00600","qtDiasCicloAtual"             ,"QT_DIAS_CI"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","intervaloCiclos"              ,"NR_INTERV"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","dsCirurgia"                   ,"DS_CIRURGI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtCirurgia"                   ,"DT_CIRURGI"   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","dsAreaIrrad"                  ,"DS_AREA_IR"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtIrrad"                      ,"DT_IRRAD"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteQuimio",""             ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"             ,"NM_SOL_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"               ,"NR_TEL_QUI"   ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"                ,"END_EM_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Radio
			AAdd(aStrucPtu,{"00600","dadosAnexoRadio "             ,""             ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00600","descricaoDiagCitHist"         ,"DS_DIAG_RA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","informacoesRelevantes"        ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","dsRadio"                      ,"DS_RADIO"     ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00600","dataDiag"                     ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID1"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID2"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID3"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","cdCID"                        ,"CD_CID4"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00600","estadTumor"                   ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdFinalidade"                 ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdEcog"                       ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","cdDiagImg"                    ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00600","qtCampos"                     ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","qtDoseDia"                    ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","qtDoseTotal"                  ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00600","qtDiasTratamento"             ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00600","dtPrevAdmin"                  ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00600","dsCirurgia"                   ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtCirurgia"                   ,"DT_CIRURGI"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","dsQuimio"                     ,"DS_QUIMIOT"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00600","dtQuimio"                     ,"DT_QUIMIOT"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00600","ProfissionalSolicitanteRadio" ,""             ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00600","nomeProfissional"             ,"NM_SOL_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00600","numeroTelefone"               ,"NR_TEL_RAD"   ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00600","enderecoEmail"                ,"END_EM_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		EndIf
		
	Case cCodTra == "00605"
		
		If lPTUOn70
			
			//00605 - Pedido de Complementação de Autorização (Versao 7.0)

			//Cabecalho
			AAdd(aStrucPtu,{"00605","pedidoComplementoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00605","cabecalhoTransacao"            		,""           ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","codigoTransacao"               		,"CD_TRANS"   ,"aDados",.F.,"00605"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00605","tipoCliente"                   		,"TP_CLIENTE" ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00605","codigoUnimedPrestadora"        		,"CD_UNI_ORI" ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoUnimedOrigemBeneficiario"		,"CD_UNI_DES" ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00605","pedidoComplementoAutorizacao"		,""            ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","numeroTransacaoPrestadora"			,"NR_IDENT_O"  ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00605","numeroTransacaoOriginalPrestadora"	,"NR_TRANS_R"  ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00605","identificacaoBeneficiario"	,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoIdentificacao"      	,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00605","identificacaoBiometrica"  	,"DS_BIOMETR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","prestadorRequisitante"		,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoPrestador"          	,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","prestador"					,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoPrestador"          	,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","codigoEspecialidadeMedica"	,"CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","numeroVersaoPTU"    		,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","tpSexo"             		,"TP_SEXO"   	,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","nrIdade"          			,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","idAnexo"					,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","observacao"     			,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","indicacaoClinica"         	,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","idLiminar"          		,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00600","protocoloAtendimento"     ,"PROT_ATEND"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,20})
			AAdd(aStrucPtu,{"00600","token"                    ,"TOKEN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,6})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00605","blocoServicoPedido"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","pedidoServico"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00605","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","quantidadeServico"           ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00605","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoAnvisa"                ,"CD_ANVISA"    ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00605","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00605","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00605","dadosAnexoOPME"				,""	            ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","dsOPME"                      ,"DS_OPME"      ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","justificativaTecnica"        ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00605","dsMatSolic"                  ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteOPME" ,""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"            ,"NM_SOLIC_O"   ,"aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"              ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"               ,"EMAIL_OPME"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//QUIMIO
			AAdd(aStrucPtu,{"00605","dadosAnexoQuimio"	       ,""				,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","descricaoDiagCitHist"   ,"DS_DIAG_QU"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","informacoesRelevantes"  ,"DS_INF_QUI"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","planoTerapeutico"       ,"DS_PL_TERA"	    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00605","dsQuimio"               ,"DS_QUIMIO"	   	,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","alturaBenef"            ,"NR_ALTBENE" 	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00605","pesoBenef"              ,"NR_PESOBEN"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00605","supCorp"                ,"NR_SUPCORP"  	,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00605","dataDiag"               ,"DT_DIAG"     	,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","cdCID"                  ,"CD_CID1"  	   	,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","estadTumor"             ,"CD_ESTADIA"  	,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","tpQuimio"               ,"TP_QUIMIO"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdFinalidade"           ,"CD_FINALID"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdEcog"                 ,"CD_ECOG"    	    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","clTumor"                ,"CL_TUMOR"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","clNodulo"               ,"CL_NODULO"      ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","clMetastase"            ,"CL_METASTA"	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","numeroCiclos"           ,"NR_CICLOS"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","cicloAtual"             ,"NR_CL_ATUA"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","qtDiasCicloAtual"       ,"QT_DIAS_CI"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","intervaloCiclos"        ,"NR_INTERV"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","dsCirurgia"             ,"DS_CIRURGI"  	,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtCirurgia"             ,"DT_CIRURGI"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","dsAreaIrrad"            ,"DS_AREA_IR"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtIrrad"                ,"DT_IRRAD"   	   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteQuimio" ,""  	 	    ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"              ,"NM_SOL_QUI"  ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"                ,"NR_TEL_QUI"  ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"                 ,"END_EM_QUI"  ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//RADIO
			AAdd(aStrucPtu,{"00605","dadosAnexoRadio"	       ,""			  ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","descricaoDiagCitHist"   ,"DS_CIT_RADIO" ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","informacoesRelevantes"  ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","dsRadio"                ,"DS_RADIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","dataDiag"               ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","cdCID"                  ,"CD_CID1"  	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","estadTumor"             ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdFinalidade"           ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdEcog"                 ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdDiagImg"              ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","qtCampos"               ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","qtDoseDia"              ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","qtDoseTotal"            ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","qtDiasTratamento"       ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","dtPrevAdmin"            ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","dsCirurgia"             ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtCirurgia"             ,"DT_CIRURGA"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","dsQuimio"               ,"DS_QUIMIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtQuimio"               ,"DT_QUIMIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteRadio" ,""  			  ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"             ,"NM_SOL_RAD"  	  ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"               ,"NR_TEL_RAD"     ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"                ,"END_EM_RAD"     ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		Else
		
			//00605 - Pedido de Complementação de Autorização (Versao 6.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00605","pedidoComplementoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00605","cabecalhoTransacao"            		,""           ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","codigoTransacao"               		,"CD_TRANS"   ,"aDados",.F.,"00605"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00605","tipoCliente"                   		,"TP_CLIENTE" ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00605","codigoUnimedPrestadora"        		,"CD_UNI_ORI" ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoUnimedOrigemBeneficiario"		,"CD_UNI_DES" ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00605","pedidoComplementoAutorizacao"		,""            ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","numeroTransacaoPrestadora"			,"NR_IDENT_O"  ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00605","numeroTransacaoOriginalPrestadora"	,"NR_TRANS_R"  ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00605","identificacaoBeneficiario"	,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoIdentificacao"      	,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00605","identificacaoBiometrica"  	,"DS_BIOMETR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","prestadorRequisitante"		,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoPrestador"          	,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","prestador"					,""       		,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoUnimed"             	,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","codigoPrestador"          	,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","codigoEspecialidadeMedica"	,"CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","numeroVersaoPTU"    		,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","tpSexo"             		,"TP_SEXO"   	,"aDados",.F.,"",2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","nrIdade"          			,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","idAnexo"					,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","observacao"     			,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","indicacaoClinica"         	,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","idLiminar"          		,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00605","blocoServicoPedido"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","pedidoServico"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00605","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","quantidadeServico"           ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00605","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","codigoAnvisa"                ,"CD_ANVISA"    ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00605","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00605","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00605","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00605","dadosAnexoOPME"			   ,""	           ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","dsOPME"                      ,"DS_OPME"      ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","justificativaTecnica"        ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00605","dsMatSolic"                  ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteOPME" ,""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"            ,"NM_SOLIC_O"   ,"aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"              ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"               ,"EMAIL_OPME"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//QUIMIO
			AAdd(aStrucPtu,{"00605","dadosAnexoQuimio"	       ,""				,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","descricaoDiagCitHist"   ,"DS_DIAG_QU"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","informacoesRelevantes"  ,"DS_INF_QUI"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","planoTerapeutico"       ,"DS_PL_TERA"	    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00605","dsQuimio"               ,"DS_QUIMIO"	   	,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","alturaBenef"            ,"NR_ALTBENE" 	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00605","pesoBenef"              ,"NR_PESOBEN"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00605","supCorp"                ,"NR_SUPCORP"  	,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00605","dataDiag"               ,"DT_DIAG"     	,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","cdCID"                  ,"CD_CID1"  	   	,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","estadTumor"             ,"CD_ESTADIA"  	,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","tpQuimio"               ,"TP_QUIMIO"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdFinalidade"           ,"CD_FINALID"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdEcog"                 ,"CD_ECOG"    	    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","clTumor"                ,"CL_TUMOR"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","clNodulo"               ,"CL_NODULO"      ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","clMetastase"            ,"CL_METASTA"	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","numeroCiclos"           ,"NR_CICLOS"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","cicloAtual"             ,"NR_CL_ATUA"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00605","qtDiasCicloAtual"       ,"QT_DIAS_CI"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00605","intervaloCiclos"        ,"NR_INTERV"  	    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","dsCirurgia"             ,"DS_CIRURGI"  	,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtCirurgia"             ,"DT_CIRURGI"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","dsAreaIrrad"            ,"DS_AREA_IR"     ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtIrrad"                ,"DT_IRRAD"   	   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteQuimio" ,""  	 	    ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"              ,"NM_SOL_QUI"  ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"                ,"NR_TEL_QUI"  ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"                 ,"END_EM_QUI"  ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//RADIO
			AAdd(aStrucPtu,{"00605","dadosAnexoRadio"	       ,""			  ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00605","descricaoDiagCitHist"   ,"DS_CIT_RADIO" ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","informacoesRelevantes"  ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","dsRadio"                ,"DS_RADIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00605","dataDiag"               ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","cdCID"                  ,"CD_CID1"  	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","estadTumor"             ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdFinalidade"           ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdEcog"                 ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00605","cdDiagImg"              ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00605","qtCampos"               ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","qtDoseDia"              ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","qtDoseTotal"            ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00605","qtDiasTratamento"       ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00605","dtPrevAdmin"            ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00605","dsCirurgia"             ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtCirurgia"             ,"DT_CIRURGA"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","dsQuimio"               ,"DS_QUIMIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00605","dtQuimio"               ,"DT_QUIMIO"	  ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00605","ProfissionalSolicitanteRadio" ,""  			  ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00605","nomeProfissional"             ,"NM_SOL_RAD"  	  ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00605","numeroTelefone"               ,"NR_TEL_RAD"     ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00605","enderecoEmail"                ,"END_EM_RAD"     ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		EndIf
		
	Case cCodTra == "00501"
		
		If lPTUOn70
		
			//00501 - Resposta Pedido Autorizacao (Versao 7.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00501","respostaPedidoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00501","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00501"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00501","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00501","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00501","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00501","respostaPedidoAutorizacao"        ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00501","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00501","identificacaoBeneficiario"        ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","codigoUnimed"                     ,"CD_UNI"       ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00501","codigoIdentificacao"              ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00501","nomeBeneficiario"                 ,"NM_BENEF"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00501","dataValidadeAutorizacao"          ,"DT_VALIDAD"   ,"aDados",.F.,"",2,"D","aScan(aItens,{|item|item[aScan(item,{|value|value[1] == 'ID_AUTORIZ'})][2] $ '2'}) > 0" ,.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00501","tpAutorizacao"                    ,"TP_AUTORIZ"   ,"aDados",.F.,"1",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00501","tpAcomodacao"                     ,"TP_ACOMODA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00501","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00501","tpSexo"                           ,"TP_SEXO"      ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00501","dtNasc"                           ,"DT_NASC"      ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00501","observacao"                       ,"DS_LINHA_O"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00501","blocoServicoRespostaPedido"  ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","respostaPedidoServico"       ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00501","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00501","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00501","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00501","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00501","quantidadeAutorizada"        ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","mensagensEspecificas"        ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,500})
			AAdd(aStrucPtu,{"00501","indicaAutorizacao"           ,"ID_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			
		Else
		
			//00501 - Resposta Pedido Autorizacao (Versao 6.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00501","respostaPedidoAutorizacaoWS"})
			AAdd(aStrucPtu,{"00501","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00501"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00501","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00501","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00501","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00501","respostaPedidoAutorizacao"        ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00501","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00501","identificacaoBeneficiario"        ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","codigoUnimed"                     ,"CD_UNI"       ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00501","codigoIdentificacao"              ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00501","nome"                             ,"NM_BENEF"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00501","dataValidadeAutorizacao"          ,"DT_VALIDAD"   ,"aDados",.F.,"",2,"D","aScan(aItens,{|item|item[aScan(item,{|value|value[1] == 'ID_AUTORIZ'})][2] $ '2'}) > 0" ,.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00501","tpAutorizacao"                    ,"TP_AUTORIZ"   ,"aDados",.F.,"1",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00501","tpAcomodacao"                     ,"TP_ACOMODA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00501","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00501","tpSexo"                           ,"TP_SEXO"      ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00501","dtNasc"                           ,"DT_NASC"      ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00501","observacao"                       ,"DS_LINHA_O"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00501","blocoServicoRespostaPedido"  ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","respostaPedidoServico"       ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00501","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00501","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00501","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00501","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00501","quantidadeAutorizada"        ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00501","mensagensEspecificas"        ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","mensagem"                    ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00501","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,500})
			AAdd(aStrucPtu,{"00501","indicaAutorizacao"           ,"ID_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
		EndIf
		
	Case cCodTra == "00302"
		
		If lPTUOn70
		
			//00302 - Insistencia (Versao 7.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00302","pedidoInsistenciaWS"})
			AAdd(aStrucPtu,{"00302","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00302","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00302"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00302","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00302","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00302","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00302","pedidoInsistencia"                ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00302","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00302","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00302","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00302","mensagemLivre"                    ,"DS_MENS_LI"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
		Else
		
			//00302 - Insistencia (Versao 6.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00302","pedidoInsistenciaWS"})
			AAdd(aStrucPtu,{"00302","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00302","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00302"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00302","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00302","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00302","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00302","pedidoInsistencia"                ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00302","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00302","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00302","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00302","mensagemLivre"                    ,"DS_MENS_LI"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
		EndIf
		
	Case cCodTra == "00309"
		
		If lPTUOn70
		
			//00309 - Confirmacao (Versao 7.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00309","confirmacaoWS"})
			AAdd(aStrucPtu,{"00309","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00309","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00309"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00309","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00309","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00309","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00309","confirmacao"                      ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00309","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00309","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00309","identificador"                    ,"TP_IDENTIF"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00309","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		Else
		
			//00309 - Confirmacao (Versao 6.0)
	
			//Cabecalho
			AAdd(aStrucPtu,{"00309","confirmacaoWS"})
			AAdd(aStrucPtu,{"00309","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00309","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00309"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00309","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00309","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00309","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00309","confirmacao"                      ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00309","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00309","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00309","identificador"                    ,"TP_IDENTIF"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00309","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		EndIf
		
	Case cCodTra == "00404"
		
		If lPTUOn70
		
			//00404 - Resposta de Auditoria (Versao 7.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00404","respostaAuditoriaWS"})
			AAdd(aStrucPtu,{"00404","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00404"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00404","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00404","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00404","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00404","respostaAuditoria"                ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00404","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00404","dataValidadeAutorizacao"          ,"DT_VALIDAD"   ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00404","tpAutorizacao"                    ,"TP_AUTORIZ"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00404","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00404","mensagemLivre"                    ,"DS_LINHA_O"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
			//Bloco de eventos
			AAdd(aStrucPtu,{"00404","blocoServicoRespostaAuditoria",""            ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","respostaPedidoServico"       ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00404","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00404","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00404","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00404","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00404","quantidadeAutorizada"        ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00404","mensagensEspecificas"        ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,300})
			AAdd(aStrucPtu,{"00404","indicaAutorizacaoAuditoria"  ,"ID_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
		Else
		
			//00404 - Resposta de Auditoria (Versao 6.0)
		
			//Cabecalho
			AAdd(aStrucPtu,{"00404","respostaAuditoriaWS"})
			AAdd(aStrucPtu,{"00404","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00404"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00404","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00404","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00404","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00404","respostaAuditoria"                ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00404","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00404","dataValidadeAutorizacao"          ,"DT_VALIDAD"   ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00404","tpAutorizacao"                    ,"TP_AUTORIZ"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00404","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00404","mensagemLivre"                    ,"DS_LINHA_O"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
			//Bloco de eventos
			AAdd(aStrucPtu,{"00404","blocoServicoRespostaAuditoria",""            ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","respostaPedidoServico"       ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00404","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00404","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00404","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00404","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00404","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00404","quantidadeAutorizada"        ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00404","mensagensEspecificas"        ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","mensagem"                    ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00404","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,300})
			AAdd(aStrucPtu,{"00404","indicaAutorizacaoAuditoria"  ,"ID_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
		EndIf
		
	Case cCodTra == "00311"
		
		If lPTUOn70
		
			//00311 - Cancelamento
		
			//Cabecalho
			AAdd(aStrucPtu,{"00311","cancelamentoWS"})
			AAdd(aStrucPtu,{"00311","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00311","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00311"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00311","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00311","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00311","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00311","cancelamento"                     ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00311","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00311","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00311","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00311","descricaoMotivo"                  ,"DS_MOTIVO"    ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
		Else
		
			//00311 - Cancelamento
		
			//Cabecalho
			AAdd(aStrucPtu,{"00311","cancelamentoWS"})
			AAdd(aStrucPtu,{"00311","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00311","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00311"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00311","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00311","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00311","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00311","cancelamento"                     ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00311","numeroTransacaoPrestadora"        ,"NR_IDENT_O"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00311","numeroTransacaoOrigemBeneficiario","NR_IDENT_D"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00311","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00311","descricaoMotivo"                  ,"DS_MOTIVO"    ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,999})
		EndIf
		
	Case cCodTra == "00412"
		 
		//00412 - Consulta de dados beneficiarios
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00412","consultaDadosBeneficiarioWS"})
		AAdd(aStrucPtu,{"00412","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00412","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00412"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00412","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00412","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00412","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00412","consultaDadosBeneficiario"     ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00412","numeroTransacaoPrestadora"     ,"NR_IDENT_E"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00412","codigoUnimed"                  ,"CD_UNI"       ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00412","codigoIdentificacao"           ,"ID_BENEF"     ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,13})
		AAdd(aStrucPtu,{"00412","dataNascimento"                ,"DT_NASC"      ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
		AAdd(aStrucPtu,{"00412","nomeBeneficiario"              ,"NM_BENEF"     ,"aDados",.F.,""   ,2,"C","",.F.,"","",.F.,25})
		AAdd(aStrucPtu,{"00412","ultimoSobrenomeBeneficiario"   ,"SB_NM_BENE"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.F.,10})
		AAdd(aStrucPtu,{"00412","numeroCPF"                     ,"NR_CPF"       ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,11})
		AAdd(aStrucPtu,{"00412","numeroCNS"                     ,"NR_CNS"       ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,15})
		AAdd(aStrucPtu,{"00412","numeroVersaoPTU"               ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		
		
	Case cCodTra == "00413"
		 
		//00413 - Resposta de Consulta de dados do Beneficiário 
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00413","respostaConsultaDadosBeneficiarioWS"})
		AAdd(aStrucPtu,{"00413","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00413","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00413"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00413","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00413","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00413","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00413","respostaConsultaDadosBeneficiario",""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00413","identificaSolicitacaoConfirmada"  ,"ID_CONFIRM"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,1})
		AAdd(aStrucPtu,{"00413","codigoMensagemErro"               ,"CD_MENS_ER"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00413","numeroTransacaoPrestadora"        ,"NR_IDENT_E"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00413","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00413","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		//Bloco com os beneficiarios
		AAdd(aStrucPtu,{"00413","blocoNomes"                       ,""             ,"aItens",.T.,""   ,2,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.F.,0})
		AAdd(aStrucPtu,{"00413","identificacaoBeneficiario"        ,""             ,"aItens",.T.,""   ,3,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00413","codigoUnimed"                     ,"CD_UNI"       ,"aItens",.F.,""   ,4,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00413","codigoIdentificacao"              ,"ID_BENEF"     ,"aItens",.F.,""   ,4,"N","",.F.,"","",.T.,13})
		AAdd(aStrucPtu,{"00413","nome"                             ,"NM_BENEF"     ,"aItens",.F.,""   ,4,"C","",.F.,"","",.T.,25})
		AAdd(aStrucPtu,{"00413","dataNascimento"                   ,"DT_NASC"      ,"aItens",.F.,""   ,4,"D","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00413","nomeCompleto"                     ,"NM_COMPL_B"   ,"aItens",.F.,""   ,4,"C","",.F.,"","",.T.,120})
		AAdd(aStrucPtu,{"00413","sexoBeneficiario"                 ,"TP_SEXO"      ,"aItens",.F.,""   ,4,"N","",.F.,"","",.F.,1})
		AAdd(aStrucPtu,{"00413","nomeEmpresa"                      ,"M_EMPR_ABR"   ,"aItens",.F.,""   ,3,"C","",.F.,"","",.F.,18})
		AAdd(aStrucPtu,{"00413","nomePlano"                        ,"NM_PLANO"     ,"aItens",.F.,""   ,3,"C","",.F.,"","",.T.,20})
		AAdd(aStrucPtu,{"00413","tpAcomodacao"                     ,"TP_ACOMOD"    ,"aItens",.F.,""   ,3,"C","",.F.,"","",.T.,2})
		AAdd(aStrucPtu,{"00413","tipoAbrangencia"                  ,"TP_ABRANGE"   ,"aItens",.F.,""   ,3,"N","",.F.,"","",.T.,1})
		AAdd(aStrucPtu,{"00413","localAtendimento"                 ,"CD_LCAT"      ,"aItens",.F.,""   ,3,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00413","dataInclusaoUnimed"               ,"DT_INCL_UN"   ,"aItens",.F.,""   ,3,"D","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00413","dataExclusaoUnimed"               ,"DT_EXCL_UN"   ,"aItens",.F.,""   ,3,"D","",.F.,"","",.F.,8})
		AAdd(aStrucPtu,{"00413","dataValidadeCarteira"             ,"DT_VAL_CAR"   ,"aItens",.F.,""   ,3,"D","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00413","numeroViaCartao"                  ,"NR_VIA_CAR"   ,"aItens",.F.,""   ,3,"N","",.F.,"","",.F.,2})
		AAdd(aStrucPtu,{"00413","cdRede"                           ,"CD_REDE"      ,"aItens",.F.,""   ,3,"C","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00413","idPlano"                          ,"ID_PLANO"     ,"aItens",.F.,""   ,3,"N","",.F.,"","",.T.,1})
		
		
	Case cCodTra == "00418"
		 
		//00418 - Consulta Prestador
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00418","consultaDadosPrestadorWS"})
		AAdd(aStrucPtu,{"00418","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00418","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00418"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00418","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00418","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00418","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00418","consultaDadosPrestador"        ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00418","numeroTransacaoPrestadora"     ,"NR_IDENT_E"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00418","nomePrestador"                 ,"NM_PREST"     ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,40})
		AAdd(aStrucPtu,{"00418","cnpjCpfPrestador"              ,"CD_CGC_CPF"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,15})
		AAdd(aStrucPtu,{"00418","ct_conselhoProfissional"       ,""             ,""      ,.T.,""   ,2,"C","",.F.,"","",.F.,0})
		AAdd(aStrucPtu,{"00418","siglaConselho"                 ,"SG_CONS_PR"   ,"aDados",.F.,""   ,3,"C","",.F.,"","",.T.,12})
		AAdd(aStrucPtu,{"00418","numeroConselho"                ,"NR_CONS_PR"   ,"aDados",.F.,""   ,3,"N","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00418","unidadeFederativa"             ,"UF_CONS_PR"   ,"aDados",.F.,""   ,3,"C","",.F.,"","",.T.,2})
		AAdd(aStrucPtu,{"00418","numeroVersaoPTU"               ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		
		
	Case cCodTra == "00419"
		 
		//00419 - Consulta Prestador               								 ³
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00419","respostaConsultaDadosPrestadorWS"})
		AAdd(aStrucPtu,{"00419","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00419","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00419"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00419","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00419","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())),2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00419","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00419","respostaConsultaDadosPrestador"   ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00419","numeroTransacaoPrestadora"        ,"NR_IDENT_E"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00419","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"   ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00419","identificaSolicitacaoConfirmada"  ,"ID_CONFIRM"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,1})
		AAdd(aStrucPtu,{"00419","codigoMensagemErro"               ,"CD_MENS_ER"   ,"aDados",.F.,""   ,2,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00419","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		//Bloco com os prestadores
		AAdd(aStrucPtu,{"00419","blocoNomes"                       ,""             ,"aItens",.T.,""   ,2,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.F.,0})
		AAdd(aStrucPtu,{"00419","identificacaoPrestador"           ,""             ,"aItens",.T.,""   ,3,"C","",.F.,"","",.F.,0})
		AAdd(aStrucPtu,{"00419","codigoUnimed"                     ,"CD_UNI_PRE"   ,"aItens",.F.,""   ,4,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00419","codigoPrestador"                  ,"CD_PREST  "   ,"aItens",.F.,""   ,4,"N","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00419","nomePrestador"                    ,"NM_PREST"     ,"aItens",.F.,""   ,4,"C","",.F.,"","",.T.,40})
		AAdd(aStrucPtu,{"00419","codigoEspecialidadeMedica"        ,"CD_ESPEC"     ,"aItens",.F.,""   ,4,"N","",.F.,"","",.F.,2})
		AAdd(aStrucPtu,{"00419","tpRedeMIN"                        ,"TP_REDE_MIN"  ,"aItens",.F.,""   ,4,"N","",.F.,"","",.T.,1})
		
		
	Case cCodTra == "00360"
		
		If lPTUOn70
			 
			//00360 - Status da Transacao (Versao 7.0)
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00360","statusTransacaoWS"})
			AAdd(aStrucPtu,{"00360","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00360","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00360"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00360","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00360","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00360","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00360","statusTransacao"                ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00360","numeroTransacaoPrestadora"      ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00360","numeroVersaoPTU"                ,"NR_VERSAO"   ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		Else
			 
			//00360 - Status da Transacao (Versao 6.0)
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00360","statusTransacaoWS"})
			AAdd(aStrucPtu,{"00360","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00360","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00360"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00360","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00360","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00360","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00360","statusTransacao"                ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00360","numeroTransacaoPrestadora"      ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00360","numeroVersaoPTU"                ,"NR_VERSAO"   ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		EndIf
		
	Case cCodTra == "00361"
		
		If lPTUOn70
			 
			//00361 - Resposta de Status da Transacao (Versao 7.0)
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00361","respostaStatusTransacaoWS"})
			AAdd(aStrucPtu,{"00361","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00361"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00361","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00361","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00361","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00361","respostaStatusTransacao"          ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","numeroTransacaoPrestadora"        ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00361","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00361","tpIdentificadorConfirmacao"       ,"TP_IDENTIF"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00361","dataValidadeAutorizacao"          ,"DT_VALIDAD"  ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00361","numeroVersaoPTU"                  ,"NR_VERSAO"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00361","tpSexo"                           ,"TP_SEXO"     ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00361","dtNasc"                           ,"DT_NASC"     ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00361","observacao"                       ,"DS_OBSERVA"  ,"aDados",.F.,""   ,2,"C","",.F.,"","",.F.,999})
			//Bloco de eventos
			AAdd(aStrucPtu,{"00361","blocoServicoRespostaPedido",""           ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","respostaPedidoServico"     ,""           ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00361","servico"                   ,""           ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","sqitem"                    ,"SQ_ITEM"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00361","tipoTabela"                ,"TP_TABELA"  ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00361","codigoServico"             ,"CD_SERVICO" ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00361","descricaoServico"          ,"DS_SERVICO" ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00361","quantidadeAutorizada"      ,"QT_AUTORIZ" ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00361","mensagensEspecificas"      ,""           ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E1" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E2" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E3" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E4" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E5" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","descricaoMensagemEspec"    ,"DS_MENS_ES" ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,300})
			AAdd(aStrucPtu,{"00361","identificacaoResposta"     ,"ID_RESPOST" ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
		Else
			 
			//00361 - Resposta de Status da Transacao (Versao 6.0) 
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00361","respostaStatusTransacaoWS"})
			AAdd(aStrucPtu,{"00361","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00361"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00361","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00361","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00361","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00361","respostaStatusTransacao"          ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","numeroTransacaoPrestadora"        ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00361","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00361","tpIdentificadorConfirmacao"       ,"TP_IDENTIF"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00361","dataValidadeAutorizacao"          ,"DT_VALIDAD"  ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00361","numeroVersaoPTU"                  ,"NR_VERSAO"   ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00361","tpSexo"                           ,"TP_SEXO"     ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00361","dtNasc"                           ,"DT_NASC"     ,"aDados",.F.,""   ,2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00361","observacao"                       ,"DS_OBSERVA"  ,"aDados",.F.,""   ,2,"C","",.F.,"","",.F.,999})
			//Bloco de eventos
			AAdd(aStrucPtu,{"00361","blocoServicoRespostaPedido",""           ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","respostaPedidoServico"     ,""           ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00361","servico"                   ,""           ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00361","sqitem"                    ,"SQ_ITEM"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00361","tipoTabela"                ,"TP_TABELA"  ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00361","codigoServico"             ,"CD_SERVICO" ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00361","descricaoServico"          ,"DS_SERVICO" ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00361","quantidadeAutorizada"      ,"QT_AUTORIZ" ,"aItens",.F.,"",4,"C","Val(cConteudo) <> 0" ,.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00361","mensagensEspecificas"      ,""           ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E1" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E2" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E3" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E4" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","mensagem"                  ,"CD_MENS_E5" ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00361","descricaoMensagemEspec"    ,"DS_MENS_ES" ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,300})
			AAdd(aStrucPtu,{"00361","identificacaoResposta"     ,"ID_RESPOST" ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
		EndIf
		
	Case cCodTra == "00430"
		 
		//00430 - Requisição de Contagem de Beneficiários            			     ³
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00430","requisicaoContagemBeneficiariosWS"})
		AAdd(aStrucPtu,{"00430","cabecalhoTransacao"              ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00430","codigoTransacao"                 ,"CD_TRANS"     ,"aDados",.F.,"00430"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00430","tipoCliente"                     ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00430","codigoUnimedPrestadora"          ,"CD_UNI_REQ"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00430","codigoUnimedOrigemBeneficiario"  ,"CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00430","requisicaoContagemBeneficiarios" ,""             ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00430","dataReferencia"                  ,""             ,"aDados",.T.,""   ,2,"C","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00430","anoReferencia"                   ,"ANO_REFERE"   ,"aDados",.F.,""   ,3,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00430","mesReferencia"                   ,"MES_REFERE"   ,"aDados",.F.,""   ,3,"N","",.F.,"","",.T.,2})
		AAdd(aStrucPtu,{"00430","numeroVersaoPTU"                 ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		
		
	Case cCodTra == "00431"
		 
		//00431 - Resposta de Requisição de Contagem de Beneficiários
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00431","respostaRequisicaoContagemBeneficiariosWS"})
		AAdd(aStrucPtu,{"00431","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00431"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00431","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00431","codigoUnimedPrestadora"        ,"CD_UNI_REQ"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00431","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00431","respostaRequisicaoContagemBeneficiarios"  ,""     ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","statusResposta"                   ,"ST_RETORNO"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
		AAdd(aStrucPtu,{"00431","numeroBeneficiariosAtivos"        ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","custoOperacional"                 ,""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","pessoaFisica"                     ,""             ,"aDados",.T.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","situacao"                         ,""             ,"aDados",.T.,"",5,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","naoRepassado"                     ,"QT_PFCOLOC"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","repassadoOutraUnimed"             ,"QT_PFREPCO"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","recebidoOutraUnimed"              ,"QT_PFRECCO"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","pessoaJuridica"                   ,""             ,"aDados",.T.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","situacao"                         ,""             ,"aDados",.T.,"",5,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","naoRepassado"                     ,"QT_PJCOLOC"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","repassadoOutraUnimed"             ,"QT_PJREPCO"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","recebidoOutraUnimed"              ,"QT_PJRECCO"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","prePagamento"                     ,""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","pessoaFisica"                     ,""             ,"aDados",.T.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","situacao"                         ,""             ,"aDados",.T.,"",5,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","naoRepassado"                     ,"QT_PFPPLOC"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","repassadoOutraUnimed"             ,"QT_PFREPPP"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","recebidoOutraUnimed"              ,"QT_PFRECPP"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","pessoaJuridica"                   ,""             ,"aDados",.T.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","situacao"                         ,""             ,"aDados",.T.,"",5,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00431","naoRepassado"                     ,"QT_PJPPLOC"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","repassadoOutraUnimed"             ,"QT_PJREPPP"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","recebidoOutraUnimed"              ,"QT_PJRECPP"   ,"aDados",.F.,"",6,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00431","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		
		
	Case cCodTra == "00700"
		 
		//00700 - Comunicacao de Decurso de Prazo   								 ³
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00700","comunicacaoDecursoPrazoWS"})
		AAdd(aStrucPtu,{"00700","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00700","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00700"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00700","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00700","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00700","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00700","comunicacaoDecursoPrazo"        ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00700","numeroTransacaoPrestadora"      ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00700","numeroVersaoPTU"                ,"NR_VERSAO"   ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		
		
	Case cCodTra == "00806"
		
		If lPTUOn70
			 
			//00806 - Ordem de Servico 
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00806","ordemServicoWS"})
			AAdd(aStrucPtu,{"00806","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00806"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00806","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00806","codigoUnimedPrestadora"        ,"CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoUnimedOrigemBeneficiario","CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())),2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00806","ordemServico"             ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00806","identificacaoBeneficiario",""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoIdentificacao"      ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00806","numeroViaCartao"          ,"NR_VIA_CAR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","nomeBeneficiario"         ,"NM_BENEF"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00806","codigoCID"                ,"CD_CID"       ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","prestadorRequisitante"    ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoPrestador"          ,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","prestadorExecutante"      ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoPrestador"          ,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","codigoEspecialidadeMedica","CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","idUrgenciaEmergencia"     ,"ID_URG_EME"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","dataSugeridaInternacao"   ,"DT_PROV_AD"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dataValidadeAutorizacao"  ,"DT_VALIDAD"   ,"aDados",.F.,"",2,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","numeroTransacaoUnimedSolicitante","NR_IDENT_S"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00806","codigoUnimedSolicitante"  ,"CD_UNI_SOL"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","idRN"                     ,"ID_RN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","idAnexo"                  ,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpSexo"                   ,"TP_SEXO"      ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","nrIdade"                  ,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00806","conselhoProfissional"         ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","siglaConselhoRequisitante"    ,"SG_CONS_PR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,12})
			AAdd(aStrucPtu,{"00806","numeroConselhoRequisitante"   ,"NR_CONS_PR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00806","unidadeFederativaRequisitante","UF_CONS_PR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","nomePrestadorRequisitante"    ,"NM_PREST"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,40})
			AAdd(aStrucPtu,{"00806","tpInternacao"             ,"TP_INTERNA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","idAcidente"               ,"ID_ACIDENT"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","numeroVersaoPTU"          ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","nrVerTiss"                ,"NR_VER_TIS"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,7})
			AAdd(aStrucPtu,{"00806","observacao"               ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","indicacaoClinica"         ,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","idLiminar"                ,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdIBGE"                   ,"CD_IBGE"      ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,7})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00806","blocoServicoAutorizado"      ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","servicoAutorizado"           ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00806","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","quantidadeServico"           ,"QT_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00806","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoAnvisa"                ,"CD_ANVISA"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00806","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00806","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00806","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00806","dadosAnexoOPME"             ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","dsOPME"                     ,"DS_OPME"      ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","justificativaTecnica"       ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00806","dsMatSolic"                 ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteOPME",""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"           ,"NM_SOLIC_O","aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"             ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"              ,"END_EM_OPM"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Quimio
			AAdd(aStrucPtu,{"00806","dadosAnexoQuimio"             ,""             ,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","descricaoDiagCitHist"         ,"DS_DIAG_QU"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","informacoesRelevantes"        ,"DS_INF_QUI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","planoTerapeutico"             ,"DS_PL_TERA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00806","dsQuimio"                     ,"DS_QUIMIO"    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","alturaBenef"                  ,"NR_ALTBENE"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00806","pesoBenef"                    ,"NR_PESOBEN"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00806","supCorp"                      ,"NR_SUPCORP"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00806","dataDiag"                     ,"DT_DIAG"      ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID1"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID2"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID3"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID4"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","estadTumor"                   ,"CD_ESTADIA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpQuimio"                     ,"TP_QUIMIO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdFinalidade"                 ,"CD_FINALID"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdEcog"                       ,"CD_ECOG"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","clTumor"                      ,"CL_TUMOR"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","clNodulo"                     ,"CL_NODULO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","clMetastase"                  ,"CL_METASTA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","numeroCiclos"                 ,"NR_CICLOS"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","cicloAtual"                   ,"NR_CL_ATUA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","qtDiasCicloAtual"             ,"QT_DIAS_CI"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","intervaloCiclos"              ,"NR_INTERV"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","dsCirurgia"                   ,"DS_CIRURGI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtCirurgia"                   ,"DT_CIRURGI"   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dsAreaIrrad"                  ,"DS_AREA_IR"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtIrrad"                      ,"DT_IRRAD"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteQuimio",""             ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"             ,"NM_SOL_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"               ,"NR_TEL_QUI"   ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"                ,"END_EM_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Radio
			AAdd(aStrucPtu,{"00806","dadosAnexoRadio "             ,""             ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","descricaoDiagCitHist"         ,"DS_DIAG_RA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","informacoesRelevantes"        ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","dsRadio"                      ,"DS_RADIO"     ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","dataDiag"                     ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID1"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID2"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID3"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID4"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","estadTumor"                   ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdFinalidade"                 ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdEcog"                       ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdDiagImg"                    ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","qtCampos"                     ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","qtDoseDia"                    ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","qtDoseTotal"                  ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","qtDiasTratamento"             ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","dtPrevAdmin"                  ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","dsCirurgia"                   ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtCirurgia"                   ,"DT_CIRURGI"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dsQuimio"                     ,"DS_QUIMIOT"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtQuimio"                     ,"DT_QUIMIOT"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteRadio" ,""             ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"             ,"NM_SOL_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"               ,"NR_TEL_RAD"   ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"                ,"END_EM_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		Else
			 
			//00806 - Ordem de Servico
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00806","ordemServicoWS"})
			AAdd(aStrucPtu,{"00806","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00806"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00806","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00806","codigoUnimedPrestadora"        ,"CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoUnimedOrigemBeneficiario","CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())),2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00806","ordemServico"             ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"   ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,10})
			AAdd(aStrucPtu,{"00806","identificacaoBeneficiario",""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoIdentificacao"      ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00806","numeroViaCartao"          ,"NR_VIA_CAR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","nomeBeneficiario"         ,"NM_BENEF"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,25})
			AAdd(aStrucPtu,{"00806","codigoCID"                ,"CD_CID"       ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","prestadorRequisitante"    ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoPrestador"          ,"CD_PRE_REQ"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","prestadorExecutante"      ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoUnimed"             ,"CD_UNI_PRE"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","codigoPrestador"          ,"CD_PREST"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","codigoEspecialidadeMedica","CD_ESPEC"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","idUrgenciaEmergencia"     ,"ID_URG_EME"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","dataSugeridaInternacao"   ,"DT_PROV_AD"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dataValidadeAutorizacao"  ,"DT_VALIDAD"   ,"aDados",.F.,"",2,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","numeroTransacaoUnimedSolicitante","NR_IDENT_S"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00806","codigoUnimedSolicitante"  ,"CD_UNI_SOL"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","idRN"                     ,"ID_RN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","idAnexo"                  ,"ID_ANEXO"     ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpSexo"                   ,"TP_SEXO"      ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","nrIdade"                  ,"NR_IDADE"     ,"aDados",.F.,"",2,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00806","conselhoProfissional"         ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","siglaConselhoRequisitante"    ,"SG_CONS_PR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,12})
			AAdd(aStrucPtu,{"00806","numeroConselhoRequisitante"   ,"NR_CONS_PR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00806","unidadeFederativaRequisitante","UF_CONS_PR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","nomePrestadorRequisitante"    ,"NM_PREST"     ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,40})
			AAdd(aStrucPtu,{"00806","tpInternacao"             ,"TP_INTERNA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","idAcidente"               ,"ID_ACIDENT"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","numeroVersaoPTU"          ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","nrVerTiss"                ,"NR_VER_TIS"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,7})
			AAdd(aStrucPtu,{"00806","observacao"               ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","indicacaoClinica"         ,"DS_IND_CLI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","idLiminar"                ,"ID_LIMINAR"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdIBGE"                   ,"CD_IBGE"      ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,7})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00806","blocoServicoAutorizado"      ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","servicoAutorizado"           ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00806","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","quantidadeServico"           ,"QT_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,80})
			AAdd(aStrucPtu,{"00806","valor"                       ,"VL_SERVICO"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","valorUnitarioServico"        ,"VL_UNI_SER"   ,"aItens",.F.,"",4,"N2","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","codigoAnvisa"                ,"CD_ANVISA"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,15})
			AAdd(aStrucPtu,{"00806","referenciaMaterialFabricante","CD_REF_FAB"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,30})
			AAdd(aStrucPtu,{"00806","tpAnexo"                     ,"TP_ANEXO"     ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","dataProv"                    ,"DT_PROVAVE"   ,"aItens",.F.,"",4,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","totalDosagem"                ,"TOT_DOSAGE"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","unMedicamento"               ,"UNI_MEDIDA"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,3})
			AAdd(aStrucPtu,{"00806","cdViaAdmin"                  ,"CD_VIA_ADM"   ,"aItens",.F.,"",4,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","qtFrequencia"                ,"QT_FREQUEN"   ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00806","idPacote"                    ,"ID_PACOTE"    ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpOrdem"                     ,"TP_ORDEM"     ,"aItens",.F.,"",4,"N","",.F.,"","",.F.,1})
			//OPME
			AAdd(aStrucPtu,{"00806","dadosAnexoOPME"             ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","dsOPME"                     ,"DS_OPME"      ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","justificativaTecnica"       ,"DS_JUST_TE"   ,"aDados",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00806","dsMatSolic"                 ,"DS_MAT_SOL"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteOPME",""             ,"aDados",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"           ,"NM_SOLIC_O","aDados",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"             ,"NR_TEL_OPM"   ,"aDados",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"              ,"END_EM_OPM"   ,"aDados",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Quimio
			AAdd(aStrucPtu,{"00806","dadosAnexoQuimio"             ,""             ,"aQuimio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","descricaoDiagCitHist"         ,"DS_DIAG_QU"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","informacoesRelevantes"        ,"DS_INF_QUI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","planoTerapeutico"             ,"DS_PL_TERA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,999})
			AAdd(aStrucPtu,{"00806","dsQuimio"                     ,"DS_QUIMIO"    ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","alturaBenef"                  ,"NR_ALTBENE"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00806","pesoBenef"                    ,"NR_PESOBEN"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,6})
			AAdd(aStrucPtu,{"00806","supCorp"                      ,"NR_SUPCORP"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00806","dataDiag"                     ,"DT_DIAG"      ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID1"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID2"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID3"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID4"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","estadTumor"                   ,"CD_ESTADIA"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","tpQuimio"                     ,"TP_QUIMIO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdFinalidade"                 ,"CD_FINALID"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdEcog"                       ,"CD_ECOG"      ,"aQuimio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","clTumor"                      ,"CL_TUMOR"     ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","clNodulo"                     ,"CL_NODULO"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","clMetastase"                  ,"CL_METASTA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","numeroCiclos"                 ,"NR_CICLOS"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","cicloAtual"                   ,"NR_CL_ATUA"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00806","qtDiasCicloAtual"             ,"QT_DIAS_CI"   ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","intervaloCiclos"              ,"NR_INTERV"    ,"aQuimio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","dsCirurgia"                   ,"DS_CIRURGI"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtCirurgia"                   ,"DT_CIRURGI"   ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dsAreaIrrad"                  ,"DS_AREA_IR"   ,"aQuimio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtIrrad"                      ,"DT_IRRAD"     ,"aQuimio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteQuimio",""             ,"aQuimio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"             ,"NM_SOL_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"               ,"NR_TEL_QUI"   ,"aQuimio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"                ,"END_EM_QUI"   ,"aQuimio",.F.,"",4,"C","",.F.,"","",.F.,60})
			//Radio
			AAdd(aStrucPtu,{"00806","dadosAnexoRadio "             ,""             ,"aRadio",.T.,"",2,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00806","descricaoDiagCitHist"         ,"DS_DIAG_RA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","informacoesRelevantes"        ,"DS_INF_RAD"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","dsRadio"                      ,"DS_RADIO"     ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00806","dataDiag"                     ,"DT_DIAG"      ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID1"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID2"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID3"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","cdCID"                        ,"CD_CID4"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00806","estadTumor"                   ,"CD_ESTADIA"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdFinalidade"                 ,"CD_FINALID"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdEcog"                       ,"CD_ECOG"      ,"aRadio",.F.,"",3,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00806","cdDiagImg"                    ,"CD_DIAG_IM"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00806","qtCampos"                     ,"QT_CAMPOS"    ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","qtDoseDia"                    ,"QT_DOSE_DI"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","qtDoseTotal"                  ,"QT_DOSE_TO"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00806","qtDiasTratamento"             ,"QT_DIAS_TR"   ,"aRadio",.F.,"",3,"N","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00806","dtPrevAdmin"                  ,"DT_PREV_AD"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00806","dsCirurgia"                   ,"DS_CIRURGI"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtCirurgia"                   ,"DT_CIRURGI"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","dsQuimio"                     ,"DS_QUIMIOT"   ,"aRadio",.F.,"",3,"C","",.F.,"","",.F.,40})
			AAdd(aStrucPtu,{"00806","dtQuimio"                     ,"DT_QUIMIOT"   ,"aRadio",.F.,"",3,"D","",.F.,"","",.F.,8})
			AAdd(aStrucPtu,{"00806","ProfissionalSolicitanteRadio" ,""             ,"aRadio",.T.,"",3,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00806","nomeProfissional"             ,"NM_SOL_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.T.,70})
			AAdd(aStrucPtu,{"00806","numeroTelefone"               ,"NR_TEL_RAD"   ,"aRadio",.F.,"",4,"N","",.F.,"","",.T.,11})
			AAdd(aStrucPtu,{"00806","enderecoEmail"                ,"END_EM_RAD"   ,"aRadio",.F.,"",4,"C","",.F.,"","",.F.,60})
		EndIf
		
	Case cCodTra == "00807"
		
		If lPTUOn70
			 
			//00807 - Resposta de Ordem de Servico (Versao 7.0)
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00807","respostaOrdemServicoWS"})
			AAdd(aStrucPtu,{"00807","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00807"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00807","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00807","codigoUnimedPrestadora"        ,"CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","codigoUnimedOrigemBeneficiario","CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00807","respostaOrdemServico"            ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","numeroTransacaoUnimedSolicitante","NR_IDENT_B"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00807","codigoUnimedSolicitante"         ,"CD_UNI_SOL"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","numeroTransacaoPrestadora"       ,"NR_IDENT_E"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00807","identificacaoBeneficiario"       ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","codigoUnimed"                    ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","codigoIdentificacao"             ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00807","nomePrestador"                   ,"NM_PRESTAD"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,25})
			AAdd(aStrucPtu,{"00807","numeroVersaoPTU"                 ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00807","observacao"                      ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00807","blocoServicoAceito"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","servicoAceito"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00807","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00807","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00807","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00807","quantidadeAutorizada"        ,"QT_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","idStatus"                    ,"ID_STATUS"    ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00807","mensagensErro"               ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,500})
		Else
			 
			//00807 - Resposta de Ordem de Servico (Versao 6.0)
			 
			//Cabecalho
			AAdd(aStrucPtu,{"00807","respostaOrdemServicoWS"})
			AAdd(aStrucPtu,{"00807","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00807"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00807","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00807","codigoUnimedPrestadora"        ,"CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","codigoUnimedOrigemBeneficiario","CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00807","respostaOrdemServico"            ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","numeroTransacaoUnimedSolicitante","NR_IDENT_B"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00807","codigoUnimedSolicitante"         ,"CD_UNI_SOL"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","numeroTransacaoPrestadora"       ,"NR_IDENT_E"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00807","identificacaoBeneficiario"       ,""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","codigoUnimed"                    ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00807","codigoIdentificacao"             ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00807","nomePrestador"                   ,"NM_PRESTAD"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,25})
			AAdd(aStrucPtu,{"00807","numeroVersaoPTU"                 ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
			AAdd(aStrucPtu,{"00807","observacao"                      ,"DS_OBSERVA"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
			//Bloco de Eventos
			AAdd(aStrucPtu,{"00807","blocoServicoAceito"          ,""             ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","servicoAceito"               ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
			AAdd(aStrucPtu,{"00807","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00807","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00807","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00807","quantidadeAutorizada"        ,"QT_AUTORIZ"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00807","idStatus"                    ,"ID_STATUS"    ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00807","mensagensErro"               ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","codMensagemErro"             ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
			AAdd(aStrucPtu,{"00807","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,500})
		EndIf
		
	Case cCodTra == "00804"
		 
		//00804 - Autorizacao Ordem de Servico
		 
		//Cabecalho
		AAdd(aStrucPtu,{"00804","autorizacaoOrdemServicoWS"})
		AAdd(aStrucPtu,{"00804","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00804","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00804"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00804","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00804","codigoUnimedPrestadora"        ,"CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00804","codigoUnimedOrigemBeneficiario","CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00804","autorizacaoOrdemServico"          ,""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00804","codigoUnimedSolicitante"          ,"CD_UNI_SOL"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00804","numeroTransacaoUnimedSolicitante" ,"NR_IDENT_S"   ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00804","numeroTransacaoPrestadora"        ,"NR_IDENT_E"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00804","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
		AAdd(aStrucPtu,{"00804","dataValidadeAutorizacao"          ,"DT_VALIDAD"   ,"aDados",.F.,"",2,"D","",.F.,"","",.F.,8})
		AAdd(aStrucPtu,{"00804","numeroVersaoPTU"                  ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		AAdd(aStrucPtu,{"00804","mensagemLivre"                    ,"DS_MENS_LI"   ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,999})
		//Bloco de Eventos
		AAdd(aStrucPtu,{"00804","blocoServicoAutorizacaoOrdemServico",""      ,"aItens",.T.,"",2,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00804","respostaPedidoServico"       ,""             ,"aItens",.T.,"",3,"C","",.T.,"{||(nItem+1 <= len(aItens))}","nItem",.T.,0})
		AAdd(aStrucPtu,{"00804","servico"                     ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00804","sqitem"                      ,"SQ_ITEM"      ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,2})
		AAdd(aStrucPtu,{"00804","tipoTabela"                  ,"TP_TABELA"    ,"aItens",.F.,"",5,"N","",.F.,"","",.T.,1})
		AAdd(aStrucPtu,{"00804","codigoServico"               ,"CD_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.T.,8})
		AAdd(aStrucPtu,{"00804","descricaoServico"            ,"DS_SERVICO"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,80})
		AAdd(aStrucPtu,{"00804","quantidadeAutorizada"        ,"QT_SERVICO"   ,"aItens",.F.,"",4,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00804","mensagensEspecificas"        ,""             ,"aItens",.T.,"",4,"C","",.F.,"","",.F.,0})
		AAdd(aStrucPtu,{"00804","mensagem"                    ,"CD_MENS_E1"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00804","mensagem"                    ,"CD_MENS_E2"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00804","mensagem"                    ,"CD_MENS_E3"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00804","mensagem"                    ,"CD_MENS_E4"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00804","mensagem"                    ,"CD_MENS_E5"   ,"aItens",.F.,"",5,"N","Val(cConteudo) <> 0" ,.F.,"","",.F.,4})
		AAdd(aStrucPtu,{"00804","descricaoMensagemEspec"      ,"DS_MENS_ES"   ,"aItens",.F.,"",5,"C","",.F.,"","",.F.,500})
		AAdd(aStrucPtu,{"00804","indicaAutorizacaoAuditoria"  ,"ID_AUTORIZ"   ,"aItens",.F.,"",4,"N","",.F.,"","",.T.,1})
		
	Case cCodTra == "00310"
		 
		//00310 - Erro Inesperado	 
			 
		//Cabecalho
		AAdd(aStrucPtu,{"00310","erroInesperadoWS"})
		AAdd(aStrucPtu,{"00310","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00310","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00310"      ,2,"C","",.F.,"","",.T.,5})
		AAdd(aStrucPtu,{"00310","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
		AAdd(aStrucPtu,{"00310","codigoUnimedPrestadora"        ,"CD_UNI_EXE"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad()))  ,2,"N","",.F.,"","",.T.,4})
		AAdd(aStrucPtu,{"00310","codigoUnimedOrigemBeneficiario","CD_UNI_BEN"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
		//Corpo
		AAdd(aStrucPtu,{"00310","erroInesperado"                   ,""            ,"aDados",.T.,""   ,1,"C","",.F.,"","",.T.,0})
		AAdd(aStrucPtu,{"00310","numeroTransacaoPrestadora"        ,"NR_IDENT_E"  ,"aDados",.F.,""   ,2,"N","",.F.,"","",.F.,10})
		AAdd(aStrucPtu,{"00310","numeroTransacaoOrigemBeneficiario","NR_IDENT_B"  ,"aDados",.F.,""   ,2,"C","",.F.,"","",.F.,10})
		AAdd(aStrucPtu,{"00310","codigoMensagemExcecao"            ,"CD_MENS_EX"  ,"aDados",.F.,""   ,2,"C","",.F.,"","",.T.,4})

	Case cCodTra == "00750"
		
		If lPTUOn70
			
			//00600 - Pedido de Autorizacao (Versao 7.0)   
			
			//Cabecalho
			AAdd(aStrucPtu,{"00750","comunicacaoInternacaoAltaWS"})
			AAdd(aStrucPtu,{"00750","cabecalhoTransacao"            ,""             ,"aDados",.T.,""           ,1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00750","codigoTransacao"               ,"CD_TRANS"     ,"aDados",.F.,"00750"      ,2,"C","",.F.,"","",.T.,5})
			AAdd(aStrucPtu,{"00750","tipoCliente"                   ,"TP_CLIENTE"   ,"aDados",.F.,"UNIMED"     ,2,"C","",.F.,"","",.T.,15})
			AAdd(aStrucPtu,{"00750","codigoUnimedPrestadora"        ,"CD_UNI_ORI"   ,"aDados",.F.,cValtoChar(Val(PlsIntPad())) ,2,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00750","codigoUnimedOrigemBeneficiario","CD_UNI_DES"   ,"aDados",.F.,""           ,2,"N","",.F.,"","",.T.,4})
			//Corpo
			AAdd(aStrucPtu,{"00750","comunicacaoInternacaoAlta",""             ,"aDados",.T.,"",1,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00750","numeroTransacaoPrestadora","NR_IDENT_O"   ,"aDados",.F.,"",2,"N","",.F.,"","",.T.,10})
			AAdd(aStrucPtu,{"00750","identificacaoBeneficiario",""             ,"aDados",.T.,"",2,"C","",.F.,"","",.T.,0})
			AAdd(aStrucPtu,{"00750","codigoUnimed"             ,"CD_UNI"       ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,4})
			AAdd(aStrucPtu,{"00750","codigoIdentificacao"      ,"ID_BENEF"     ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,13})
			AAdd(aStrucPtu,{"00750","identificacaoBiometrica"  ,"DS_BIOMETR"   ,"aDados",.F.,"",3,"C","",.F.,"","",.F.,999})
			AAdd(aStrucPtu,{"00750","numeroViaCartao"          ,"NR_VIA_CAR"   ,"aDados",.F.,"",3,"N","",.F.,"","",.T.,2})
			AAdd(aStrucPtu,{"00750","idRN"                     ,"ID_RN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})   
			AAdd(aStrucPtu,{"00750","dataEvento"               ,"DT_EVENTO"    ,"aDados",.F.,"",2,"D","",.F.,"","",.T.,8})
			AAdd(aStrucPtu,{"00750","tpEvento"                 ,"TP_EVENTO"    ,"aDados",.F.,"",2,"C","",.F.,"","",.T.,1})
			AAdd(aStrucPtu,{"00750","motivoEncerramento"       ,"MT_ENCERR"    ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,2})
			AAdd(aStrucPtu,{"00750","tpInternacao"             ,"TP_INTERN"    ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,1})
			AAdd(aStrucPtu,{"00750","token"                    ,"TOKEN"        ,"aDados",.F.,"",2,"C","",.F.,"","",.F.,6})  
			AAdd(aStrucPtu,{"00750","numeroVersaoPTU"          ,"NR_VERSAO"    ,"aDados",.F.,cVersao,2,"C","",.F.,"","",.T.,3})
		EndIf	
EndCase


Return aStrucPtu                                               



//-------------------------------------------------------------------
/*/{Protheus.doc} PLPTUONCOM
Função padrao para realizar a comunicacao PTU Online

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PLPTUONCOM(aDad,aIte,aQuim,aRad,cNomArq,cMsgXsdErr)

Local cTranRet  := ""  
Local cDesTra   := ""
Local aRet      := {}
Local aRetAux   := {}
Local cCodTra   := Alltrim(PlsPtuGet("CD_TRANS",aDad)) 
Local cTratMsg   := ""   
Local nMsg      := 0
Local cAuxMs    := ""
Default aQuim   := {}
Default aRad    := {}   
Default cMsgXsdErr := ""
  
aRetAux := GeraXML(aDad,aIte,aQuim,aRad,@cMsgXsdErr)   

//Realiza comunicacao com o servidor da Brasil
If aRetAux[1]    
 
	Do Case 
		Case cCodTra == "00600"
			cDesTra := "pedidoAutorizacaoWS"
		Case cCodTra == "00605"
   			cDesTra := "pedidoComplementoAutorizacaoWS"	 	
		Case cCodTra == "00302"
   			cDesTra := "pedidoInsistenciaWS"      
		Case cCodTra == "00404"
   			cDesTra := "respostaAuditoriaWS"	
		Case cCodTra == "00311"
   			cDesTra := "cancelamentoWS"	   
   		Case cCodTra == "00412"
   			cDesTra := "consultaDadosBeneficiarioWS"	  	
		Case cCodTra == "00418"
   			cDesTra := "consultaDadosPrestadorWS"	  		
   	 	Case cCodTra == "00360"
   			cDesTra := "statusTransacaoWS"	
   	    Case cCodTra == "00700"		  		
   			cDesTra := "comunicacaoDecursoPrazoWS"	 
   		Case cCodTra == "00806"		  		
   			cDesTra := "ordemServicoWS"		
   		Case cCodTra == "00804"		  		
   			cDesTra := "autorizacaoOrdemServicoWS"
   		Case cCodTra == "00750"		  		
   			cDesTra := "comunicacaoInternacaoAltaWS"
	EndCase                        
    
    //Ponto de entrada utilizada para testes internos
	If ExistBlock( "PLWSDPTU" )
   		aRetAux := ExecBlock( "PLWSDPTU", .F., .F., {cDesTra,aRetAux[2]} )
	Else
   		aRetAux := PLPtOnWsdl(cDesTra,aRetAux[2])   
    EndIf
    
	If aRetAux[1]
		cCodTrans := 'CODIGOTRANSACAO>'
		nAt := At(cCodTrans,Upper(aRetAux[2]))  
		cAux := Substr(aRetAux[2],nAT+len(cCodTrans))
		nAt := At("</",cAux)  
		cTranRet   := Substr(cAux,1,nAt-1)  

		 
		//Definir variaveis de estrutura de repeticao para respostas		 
		nItem     := 1  
		aDados    := {}
		aItens    := {}
		aQuimio   := {}
		aRadio    := {}

		If !Empty(cTranRet)
		    aRetAux := LeSoapXml(cTranRet,aRetAux[2])  
		    If aRetAux[1]
		    	aRet := {aClone(aDados),aClone(aItens),aClone(aQuimio),aClone(aRadio)}
		    Else
		    	cMsgXsdErr := aRetAux[2]
		    EndIf
		EndIf    
		PLLmpArray(aDados)
		PLLmpArray(aItens)
		PLLmpArray(aQuimio)
		PLLmpArray(aRadio)  		
		
	Else
		cMsgXsdErr := aRetAux[3]
		cTratMsg  := 'CODIGOMENSAGEMEXCECAO>'
		If LEN(aRetAux[2])>0
			nMsg := At(cTratMsg,Upper(aRetAux[2]))  
			cAuxMs := Substr(aRetAux[2],nMsg+len(cTratMsg))    
		
			nMsg   := At("<",cAuxMs) 
			If nMsg > 0  
				cAuxMs := Substr(cAuxMs,1,nMsg-1)	
			EndIf	
			cMsgXsdErr:= "ERRO LAYOUT " + Alltrim(cAuxMs) + " - " + alltrim(cMsgXsdErr)
		EndIf
	EndIf 
EndIf

Return(aRet)   
 


//-------------------------------------------------------------------
/*/{Protheus.doc} PLVldXmlPT
Ajusta um soap de recebimento para montagem do objeto de trabalho

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PLVldXmlPT(cErro,cAviso,cSoap,cCodTra)
Local cSchema    := GetNewPar("MV_PTONXSD","ptu_Transacoes-V60_00.xsd")
Local cVersion   := GetNewPar("MV_PTONVER","V60_00") 
Local cSoapAux   := ''   
Local cNameSpace := GetNewPar("MV_PTONNAM","v60")
Local lProc00310 := GetNewPar("MV_PTON310","0") == "1"
Local nPos       := 0   
Local nPosNamSpc := 0
Local nX         := 0
Local lRet       := .T.
Local oXml
Default cCodTra  := ""

If cCodTra == "00310" .And. lProc00310
	nPos := At("DETAIL",Upper(cSoap))
	cSoapAux := Substr(cSoap,nPos+4,len(cSoap))    
	nPos := At(">",Upper(cSoapAux))
	cSoapAux := Substr(cSoapAux,nPos+1,len(cSoapAux))  
	
	nPos := At("DETAIL",Upper(cSoapAux)) 
	For nX := 1 to nPos 
		If Substr(cSoapAux,nPos-nX,1) == "<"
			cSoapAux := Substr(cSoapAux,1,nPos-(nX+1))
			Exit
		EndIf   
	Next
Else
	nPos := At("BODY",Upper(cSoap))
	cSoapAux := Substr(cSoap,nPos+4,len(cSoap))    
	nPos := At(">",Upper(cSoapAux))
	cSoapAux := Substr(cSoapAux,nPos+1,len(cSoapAux))  
	
	nPos := At("BODY",Upper(cSoapAux)) 
	For nX := 1 to nPos 
		If Substr(cSoapAux,nPos-nX,1) == "<"
			cSoapAux := Substr(cSoapAux,1,nPos-(nX+1))
			Exit
		EndIf   
	Next
EndIf

If nPos == 0 .Or. Empty(cSoap)
	cErro := "Erro com o pacote Soap recebido"
EndIf

 
//Cria diretorios  
If !ExistDir("\ptuonweb\")
	If MakeDir(GetSrvProfString ("ROOTPATH","")+"\ptuonweb\") == 3  
		cErro := "Não foi possivel criar o diretorio \ptuonweb"     
	EndIf      
EndIf

If !ExistDir("\ptuonweb\schemas\")
	If MakeDir(GetSrvProfString ("ROOTPATH","")+"\ptuonweb\schemas\") == 3
		cErro := "Não foi possivel criar o diretorio \ptuonweb\schemas\" 
	EndIf  
EndIf 
 
//Se houve erro fatal finaliza   
If !Empty(cErro)
	Return {.F.}
EndIf
 
//Realiza o parse  
cSoapAux := EncodeUTF8(cSoapAux)
oXml := XmlParser( cSoapAux ,"_",@cErro,@cAviso )    

 
//Identificar o namespace  
nPos := At("CABECALHOTRANSACAO",Upper(cSoapAux))   
If Substr(cSoapAux,nPos-1,1) == ":"
	nPosNamSpc := nPos-2
	For nX := 1 to nPosNamSpc
		If Substr(cSoapAux,nPosNamSpc-nX,1) == "<"     
			cNameSpace := Substr(cSoapAux,nPosNamSpc - nX +1,nPosNamSpc - (nPosNamSpc - nX))
			Exit
		EndIf   
	Next
EndIf
 
//Monta texto para montagem do arquivo para validacao                                                         
nPos := At(">",Upper(cSoapAux))      
cSoapPt1 := Substr(cSoapAux,1,nPos-1)
cSoapPt2 := Substr(cSoapAux,nPos,len(cSoapAux))
cSoapXml := cSoapPt1 + ' xmlns:'+cNameSpace+'="http://ptu.unimed.coop.br/schemas/'+cVersion+'"'+cSoapPt2  

 
//Faz a validação do XML gerado pelo TranXml com o XSD 
If (!XmlSVldSch(cSoapXml, "\ptuonweb\schemas\"+cSchema, @cErro,@cAviso))
 	lRet := .F.
EndIf

aMatAux 	:= classDataArr(oXml)
nPos 		:= ( At("_",SubStr( aMatAux[Len(aMatAux),1],2 ) )+1 )
cNameSpace 	:= Upper( SubStr( aMatAux[Len(aMatAux),1],1,nPos ) )
cNameEleme 	:= Upper( SubStr( aMatAux[Len(aMatAux),1],(nPos+1) ) )
 
//Estrutura bruta 
oObjXml := XmlChildEx(oXml,cNameSpace+cNameEleme)   

oXml := nil

Return {lRet,oObjXml,cNameSpace}         
                 


//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnPedAut
Funcao de recebimento de uma solicitacao do WebService pedidoAutorizacaoWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnPedAut()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00600","00501")

Return cRet 



//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnComAut
Funcao de recebimento de uma solicitacao do WebService pedidoComplementoAutorizacaoWS

@author  Lucas Nonato
@version P11
@since   22/09/16
/*/
//------------------------------------------------------------------- 
Function PTOnComAut()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00605","00501")

Return cRet
             


//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnPedIns
Funcao de recebimento de uma solicitacao do WebService pedidoInsistenciaWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnPedIns()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00302","00309")

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnResAud
Funcao de recebimento de uma solicitacao do WebService respostaAuditoriaWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnResAud()
 
 
//Definir aqui arrays de trabalho  
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00404","00309")

Return cRet       



//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnCancel
Funcao de recebimento de uma solicitacao do WebService cancelamentoWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnCancel()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00311","00309")

Return cRet
                 


//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnDadBen
Funcao de recebimento de uma solicitacao do WebService consultaDadosBeneficiarioWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnDadBen()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00412","00413")

Return cRet
   
       
  
//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnDadPre
Funcao de recebimento de uma solicitacao do WebService consultaDadosPrestadorWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnDadPre()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00418","00419")

Return cRet
              
         
//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnOrdSer
Funcao de recebimento de uma solicitacao do WebService ordemServicoWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnOrdSer()

 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00806","00807")        


Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnStaTra
Funcao de recebimento de uma solicitacao do WebService statusTransacaoWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnStaTra()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00360","00361")

Return cRet       



//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnConBen
Funcao de recebimento de uma solicitacao do WebService respostaRequisicaoContagemBeneficiariosWS

@author  Lucas Nonato
@version P11
@since   22/09/16
/*/
//------------------------------------------------------------------- 
Function PTOnConBen()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00430","00431")

Return cRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnDecPra
Funcao de recebimento de uma solicitacao do WebService comunicacaoDecursoPrazoWS

@version P11
@since   22/09/16
/*/
//------------------------------------------------------------------- 
Function PTOnDecPra()
 
 
//Definir aqui arrays de trabalho  
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00700","00309")

Return cRet 



//---------------------------------------------------------
/*/{Protheus.doc} PTOnAutOS
Funcao de recebimento de uma solicitacao do WebService autorizacaoOrdemServicoWS

@version P11
@since   22/09/16
/*/
//------------------------------------------------------------------- 
Function PTOnAutOS()
 
 
//Definir aqui arrays de trabalho 
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00804","00309")

Return cRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} PTOnComInt
Funcao de recebimento de uma solicitacao do WebService comunicacaoInternacaoAltaWS

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//------------------------------------------------------------------- 
Function PTOnComInt()
 
 
//Definir aqui arrays de trabalho  
aDados    := {}
aItens    := {}
aQuimio   := {}
aRadio    := {}
 
//Definir variaveis de estrutura de repeticao 
nItem     := 1  

cRet := PtOnRecXML("00750","00309")

Return cRet   


//-------------------------------------------------------------------
/*/{Protheus.doc} PLRetTagWB
Funcao para retornar um elemento de um Objeto baseado em um XML

Parametros:    
	cNameSpace -> Namespace padrao da estrutura
	cPai       -> Tag da estrutura principal
	cTree      -> Estrutura de tags a partir da pai que se deseja obeter a informacao

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Function PLRetTagWB(oObjXml,cNameSpace,cTree,cTpDado,nCompZero)
Local cString := ""
Local xRet    := ""
Local nX      := 0
Local aAux    := {}

Default cNameSpace := ""
Default cTpDado    := "C"
Default nCompZero  := 0

aAux := StrTokArr( cTree,"\")
cString := "oObjXml:" //+cNameSpace+cPai+":"
For nX := 1 to len(aAux)
	cString += cNameSpace+aAux[nX]+":"
Next

If Type(Substr(cString,1,len(cString)-1)) == "O"     
	xRet := &(Upper(cString+"TEXT"))
	
	If cTpDado == "D"
		xRet := Replace(xRet,"-","")	
	EndIf          
//Casos onde pode repetir a tag, mas foi enviado somente uma (codigos de glosa por exemplo) 	
ElseIf Substr(cString,len(cString)-3,4) == "[1]:"
	cString := Substr(cString,1,len(cString)-4)+":"  
	If Type(Substr(cString,1,len(cString)-1)) == "O"     
		xRet := &(Upper(cString+"TEXT"))
		
		If cTpDado == "D"
			xRet := Stod(Replace(xRet,"-",""))	
		EndIf    
	EndIf			
EndIf

If nCompZero > 0
	xRet := Strzero(Val(xRet),nCompZero)  
EndIf

Return xRet              


//-------------------------------------------------------------------
/*/{Protheus.doc} PtOnRecXML
Processa um arquivo XML e monta os arrays de trabalho

Parametros:    
	cCodTra -> Codigo da transacao que sera processada

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Function PtOnRecXML(cCodTraEnv,cCodTraRes) 
Local cEnv := GetEnvServer()
Local cEmp := AllTrim(GetPvProfString(cEnv,"JEMP","",GetADV97()))
Local cFil := AllTrim(GetPvProfString(cEnv,"JFIL","",GetADV97()))  
Local cMsgXsdErr := ""
Local cSoap      := ""  
Local aRetDad    := {}
Local cXml       := ""
Local lEnvOk     := .F.

//Variaveis para armazenar dados do envio 
If !Empty(cEmp) .And. !Empty(cFil)
	RpcSetEnv( cEmp,cFil,,,"PLS",,)  
	lEnvOk := .T.
	cXml := HttpOtherContent()        
	
	If Alltrim(GetNewPar("MV_PTUVEON","35")) >= "70"  
		HttpCtType( "text/html; charset=iso-8859-1") //Indica o Enconding
	Endif
	
	If GetNewPar("MV_PT60LOG","") == "1"
		PlsPtuLog("-----------------------------------------------")
		PlsPtuLog("Recebendo transacao: " + cCodTraEnv)    
		PlsPtuLog(Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4) + " - " + Time())
		PlsPtuLog("-----------------------------------------------")
		PlsPtuLog("Soap Recebido:")	
		PlsPtuLog(cXml)
	EndIf   
	
	aRetDad := LeSoapXml(cCodTraEnv,cXml)
	
	If aRetDad[1]
		 
		//Processo solicitacao PTU		 
		If ExistBlock("PLSTRTPTU")
			ExecBlock("PLSTRTPTU",.F.,.F.)  
			
			If Alltrim(PlsPtuGet("CD_TRANS",aDados)) == "00310" 
				cCodTraRes := "00310" 
			EndIf
			aRetDad := GeraXml(aDados,aItens,nil,nil,@cMsgXsdErr,cCodTraRes,.F.)
		EndIf 
		 
		//Monta arquivo de resposta		    
		If !Empty(cMsgXsdErr)
	 		cSoap := aRetDad[2]
	 		PlsPtuLog("*************************************************************************")
			PlsPtuLog("FORAM ENCONTRADOS PROBLEMAS NA GERAÇÃO DO ARQUIVO DE RESPOSTA PTU ONLINE")
			PlsPtuLog("TRANSACAO: " + cCodTraEnv)
			PlsPtuLog("*************************************************************************")
	 		PlsPtuLog(cMsgXsdErr)
	 		PlsPtuLog("") 	
	 	Else
	 		cSoap := aRetDad[2] 
	 	EndIf	
	Else
		cSoap := aRetDad[2]
	EndIf
Else
	cSoap := soapErro("A ENVIRONMENT ["+cEnv+" ] não tem declarada as variaveis cEmp e cFil.")
EndIf

PLLmpArray(aDados)
PLLmpArray(aItens)
PLLmpArray(aQuimio)
PLLmpArray(aRadio)

If GetNewPar("MV_PT60LOG","") == "1"
	PlsPtuLog("-----------------------------------------------")     
	PlsPtuLog(Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4) + " - " + Time())
	PlsPtuLog("-----------------------------------------------")
	PlsPtuLog("Soap Retorno:")	 
	PlsPtuLog(cSoap)
EndIf
				 
DelClassIntF()

If lEnvOk
	RpcClearEnv() 
EndIf
				 
Return cSoap              


//-------------------------------------------------------------------
/*/{Protheus.doc} GeraXml
Funcao generica para criar estrutura XML

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Static Function GeraXml(aDados,aItens,aQuimio,aRadio,cMsgXsdErr,cCodTra,lEnvSoap)

Local cSchema   := GetNewPar("MV_PTONXSD","ptu_Transacoes-V60_00.xsd")  
Local cVerPTU   := GetNewPar("MV_PTUVEON","35")         
Local cVersion  := GetNewPar("MV_PTONVER","V60_00") 
Local cXml      := ""  
Local cTag      := ""      
Local cHash     := ""
Local cErro     := ""
Local cAviso    := ""    
Local cSoap     := ""  
Local cTagRepeat:= ""
Local cErroLay  := ""
Local cNameSpace:= GetNewPar("MV_PTONNAM","v60") 
Local lOkTag    := .T.
Local lOkLay    := .T.  
Local lRet      := .F.
Local nNivSkip  := 0
Local nX        := 0
Local nDec		:= 1
Local aTagAux   := {}    
Local aStrucPtu := {}
Local aLayPTU   := {} 
Local lMntLay   := .F. 
Local cMask		:= "" 
Default aQuimio := {} 
Default aRadio  := {}  
Default cMsgXsdErr := "" 
Default lEnvSoap   := .T.       

//Joga para o aLayPtu a estrutura que sera utilizada
If Empty(cCodTra)
	cCodTra := Alltrim(PlsPtuGet("CD_TRANS",aDados))       
EndIf  

aStrucPtu := PtuOnLayWB(cCodTra) 

For nX := 1 to len(aStrucPtu)
	lOkLay := .T.
	Aadd(aLayPtu,aStrucPtu[nX])
Next

If lOkLay      
	//Sempre que criar uma tag de repeticao, indicar a variavel de controle aqui
	nItem := 1  
	
	For nX := 2 to len(aLayPTU)         
		 
		//Verifica se ha tags abertas e fecha		  
		While len(aTagAux) > 0 .And. aLayPTU[nX][7] <= aTagAux[len(aTagAux)][2]      
	
	    	cXml += "</"+cNameSpace+":"+aTagAux[len(aTagAux)][1]+">"+Chr(10) 
	
	    	If aTagAux[len(aTagAux)][3] > 0 .And. Eval(&(aTagAux[len(aTagAux)][4]) ) 
	      		//nItem ++
	      		&(aTagAux[len(aTagAux)][6]) := &(aTagAux[len(aTagAux)][6]) + 1
				nX := aTagAux[len(aTagAux)][3]	
				
				If len(aTagAux) > 1	 
					aDel(aTagAux,len(aTagAux))     
				 	aSize(aTagAux,len(aTagAux)-1)
				Else
					aTagAux := {}
				Endif    
				
				Exit  
			EndIf	
			
		   	If len(aTagAux) > 1	 
				aDel(aTagAux,len(aTagAux))     
			 	aSize(aTagAux,len(aTagAux)-1)
			Else
				aTagAux := {}
			Endif
		
		EndDo	
		 
		//Indico o array de trabalho		  
		If UPPER(aLayPTU[nX][4]) == "ADADOS"           
	  		aArrayTrab := aDados  
	  	EndIf    
	  	
	  	If UPPER(aLayPTU[nX][4]) == "AQUIMIO"           
	  		aArrayTrab := aQuimio  
	  	EndIf    
	  	
	  	If UPPER(aLayPTU[nX][4]) == "ARADIO"           
	  		aArrayTrab := aRadio
	  	EndIf    
	  	
	  	If UPPER(aLayPTU[nX][4]) == "AITENS" .And. len(aItens) > 0           
	  		aArrayTrab := aItens[nItem]
	  	EndIf      
	  	 
		//Ajusta nivel de skip de tag		  
	  	If aLayPtu[nX][7] < nNivSkip  
	  		nNivSkip := 0
	  	EndIf
		 
		//Se linha de abertura de tag		 
	  	If aLayPTU[nX][5] .And. aLayPtu[nX][7] > nNivSkip
	  		//Vou rodar as tags do nivel superior para verificar se posso gerar a tag de abertura
	    	nPosLay    := nX //armazeno a posicao que estou    
	    	nNivTagAbe := aLayPTU[nX][7]   
	    	lExistTag  := .F.   
	    	
	    	//se tag de abertura obrigatoria, cria automaticamente
	    	If aLayPTU[nX][13]
	    		lExistTag := .T.	
	    	Else
	    		nX ++  
	    		//Primeiro vou verificar se todas a tags obrigatorias foram informadas
	    		While nX <= len(aLayPtu) .And. aLayPtu[nX][7] > nNivTagAbe 
	    		    If aLayPtu[nX][13] .And. (nNivTagAbe+1) == aLayPtu[nX][7] .And. !aLayPtu[nX][5]
	    		        nPos := Ascan(aArrayTrab,{|x|Alltrim(x[1]) == Alltrim(aLayPtu[nX][3])})
	    		        If nPos == 0 .Or. (nPos > 0 .And. Empty(aArrayTrab[nPos][2]) )
	    		        	If (Upper(aLayPTU[nX][4]) == "AQUIMIO" .And. len(aQuimio) > 0 ) .Or. (Upper(aLayPTU[nX][4]) == "ARADIO" .And. len(aRadio) > 0 )
	    		        	 	cErroLay += "A tag obrigatória '"+aLayPtu[nX][2]+"' não foi informada." + Chr(10)+Chr(13)
	           					lOkLay := .F.  	
	    		        	Endif
	    		   			nNivSkip := aLayPtu[nX][7]
	    		    		Exit
	    		    	EndIf	
	    		    EndIf
	    			nX ++ 
	    		EndDo
	    	    
	    	    //Se nao fez o skip, verifica se tem pelo menos uma tag filha preenchida    		
	    		If nNivSkip == 0
			    	nX := nPosLay+1
			    	While nX <= len(aLayPtu) .And. aLayPtu[nX][7] > nNivTagAbe  
			    		lOkTag := .F.
			    		nPos := Ascan(aArrayTrab,{|x|x[1] == aLayPtu[nX][3]})
			    	    //Verifica se a tag tem regra 
			    		If nPos > 0 .And. !Empty(aArrayTrab[nPos][2])
	            			lOkTag := .T.
	            			cConteudo := aArrayTrab[nPos][2]
	            			//Verifica se tem regra de preenchimento da tag
	                        If !Empty(aLayPtu[nX][9]) .And. !(&(aLayPtu[nX][9]))   
	                        	lOkTag := .F.
	                        EndIf		
	            	    EndIf 
			    		
			    		If lOkTag  
			    			lExistTag := .T.
				  			Exit
				  		EndIf  
				  		nX ++
			    	EndDo
			    EndIf	
	    	EndIf
	    	nX := nPosLay //retorna para o registro inicial           
	    	
	    	If lExistTag      
	                                  //Tag             //Nivel          //Indica que repete        //Regra repeticao //Var controle qtde //Var controle nome
	   	   		Aadd(aTagAux,{Alltrim(aLayPTU[nX][2]), aLayPTU[nX][7], IIF(aLayPTU[nX][10],nX,0), aLayPTU[nX][11],&(aLayPTU[nX][12]) ,aLayPTU[nX][12] })  
	    	   	cXml += "<"+cNameSpace+":"+aLayPtu[nX][2]+">"+Chr(10)  
	       	EndIf	
	  	 
		//Gera uma tag de dado                     								 ³
		 	
	    ElseIf aLayPtu[nX][7] < nNivSkip .Or. nNivSkip == 0
	    	
	    		nPos := Ascan(aArrayTrab,{|x|Alltrim(x[1]) == Alltrim(aLayPtu[nX][3])})
	    		If aLayPtu[nX][13] .And. (nPos == 0 .Or. Empty(aArrayTrab[nPos][2])) .And. Empty(aLayPtu[nX][6]) 
	           	cErroLay += "A tag obrigatória '"+aLayPtu[nX][2]+"' não foi informada." + Chr(10)+Chr(13)
	           	lOkLay := .F.  
	        
	       	ElseIf nPos > 0	 .And. !Empty(aArrayTrab[nPos][2])  
				lOkTag := .T.
				  
				If  aLayPtu[nX][8] == "D"
					cConteudo := Substr(Alltrim(aArrayTrab[nPos][2]),1,4)+"-"+Substr(Alltrim(aArrayTrab[nPos][2]),5,2)+"-"+Substr(Alltrim(aArrayTrab[nPos][2]),7,2)
				ElseIf aLayPtu[nX][8] == "N" 
					cConteudo := cValtoChar(Val(aArrayTrab[nPos][2]))
					If cConteudo == "0" .And. !aLayPtu[nX][13]
						lOkTag := .F.
					EndIf
				ElseIf Len(aLayPtu[nX][8]) > 1
					cMask := ""
					For nDec := 1 To Val(SubStr(aLayPtu[nX][8],2,1))
						cMask += '9'
					Next
					cConteudo := AllTrim(cValtoChar(  Transform(Val(aArrayTrab[nPos][2]),"@E 999999999999," + cMask)   ))
					If cConteudo == "0" .And. !aLayPtu[nX][13]
						lOkTag := .F.
					EndIf
				Else 
					cConteudo := Alltrim(aArrayTrab[nPos][2])
				EndIf	 
	      
	            //Verifica regra de geracao da tag
	            If !Empty(aLayPtu[nX][9]) .And. !(&(aLayPtu[nX][9])) 
	            	lOkTag := .F.
	            EndIf 
	            
	            //Ajusta caracteres
	            If aLayPtu[nX][2] != "enderecoEmail"
	            	cConteudo := RemovChar(cConteudo)
	            EndIf
	            
	            If aLayPtu[nX][14] > 0 
	            	cConteudo := Substr(cConteudo,1,IIf(aLayPtu[nX][8]=="D",aLayPtu[nX][14]+2,aLayPtu[nX][14]))//Data adiciono 2 caracteres por causa do formato YYYY-MM-DD
	            EndIf
	             
	            If lOkTag 
				    cXml  += "<"+cNameSpace+":"+Alltrim(aLayPtu[nX][2])+">"+cConteudo+"</"+cNameSpace+":"+Alltrim(aLayPtu[nX][2])+">"+Chr(10)    
				   	cHash += cConteudo
				EndIf   	
			
			ElseIf !Empty(aLayPtu[nX][6])  
	    		If aLayPtu[nX][8] == "N" 
	    			
	    			If aLayPtu[nX][14] > 0  
	    		   		cConteudo := Substr(RemovChar(cValtoChar(Val(aLayPtu[nX][6]))),1,IIF(aLayPtu[nX][8]=="D",aLayPtu[nX][14]+2,aLayPtu[nX][14]))//Data adiciono 2 caracteres por causa do formato YYYY-MM-DD
	    			EndIf		     
	    			cXml  += "<"+cNameSpace+":"+Alltrim(aLayPtu[nX][2])+">"+ cConteudo + "</"+cNameSpace+":"+aLayPtu[nX][2]+">"+Chr(10)    
				   	cHash += cConteudo
	    		Else  
	    			If aLayPtu[nX][14] > 0 
	    				cConteudo := Substr(RemovChar(aLayPtu[nX][6]),1,IIF(aLayPtu[nX][8]=="D",aLayPtu[nX][14]+2,aLayPtu[nX][14]) )//Data adiciono 2 caracteres por causa do formato YYYY-MM-DD
	    			EndIf
					cXml  += "<"+cNameSpace+":"+Alltrim(aLayPtu[nX][2])+">"+ cConteudo + "</"+cNameSpace+":"+aLayPtu[nX][2]+">"+Chr(10)    
				   	cHash += cConteudo
				EndIf   
					
		    EndIf
		
	    EndIf
	     
		//Fecha tags pendentes se houver e for o ultimo registro		  
		While len(aTagAux) > 0 .And. (nX + 1 > len(aLayPTU))
	    	cXml += "</"+cNameSpace+":"+aTagAux[len(aTagAux)][1]+">"+Chr(10) 
	    	
	    	If aTagAux[len(aTagAux)][3] > 0 .And. Eval(&(aTagAux[len(aTagAux)][4]) )
	    		//nItem ++
	    		&(aTagAux[len(aTagAux)][6]) := &(aTagAux[len(aTagAux)][6]) + 1
		  		nX := aTagAux[len(aTagAux)][3] - 1	        
		  		
		  		If len(aTagAux) > 1	 
					aDel(aTagAux,len(aTagAux))     
					aSize(aTagAux,len(aTagAux)-1)
				Else
					aTagAux := {}
				Endif    
				
				Exit  
			EndIf	
		    
		   If len(aTagAux) > 1	 
				aDel(aTagAux,len(aTagAux))     
			 	aSize(aTagAux,len(aTagAux)-1)
			Else
				aTagAux := {}
			Endif    
		
		EndDo	
	Next     
	
	PLLmpArray(aArrayTrab)

	If lOkLay .Or. !(lEnvSoap)
		 
		//Adiciona o hash		   
		cHash := Upper( MD5(cHash,2) )      
		cXml  += "<"+cNameSpace+":hash>"+ cHash+ "</"+cNameSpace+":hash>"+Chr(10)      
		 
		//Finaliza arquivo		 
		cXml +='</'+cNameSpace+':'+aLayPTU[1][2]+">"+Chr(10)
		 
		//Grava o arquivo para processamento		    
		If lEnvSoap
			cSoap := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:'+cNameSpace+'="http://ptu.unimed.coop.br/schemas/'+cVersion+'">'+Chr(10)
	  		cSoap += '<soapenv:Header/>'+Chr(10)
			cSoap += '<soapenv:Body>'+Chr(10)  
			cSoap += '<'+cNameSpace+':'+aLayPTU[1][2]+'>'
			cSoap += cXml+Chr(10)
			cSoap += '</soapenv:Body>'+Chr(10)
			cSoap += '</soapenv:Envelope>'+Chr(10)
		ElseIf !lEnvSoap
			cSoap := '<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">'+Chr(10)   
       	cSoap += '<soap:Body>'+Chr(10)
			cSoap += '<'+aLayPTU[1][2]+' xmlns="http://ptu.unimed.coop.br/schemas/'+cVersion+'">' + Chr(13)+Chr(10)
			cSoap += cXml+Chr(10)
	   		cSoap += '</soap:Body>'
			cSoap += '</soap:Envelope>'  
 			cSoap := Replace(cSoap,cNamespace+":","")
		EndIf     
		 
		//Gera arquivo fisico		 
		cXml := '<'+cNameSpace+':'+aLayPTU[1][2]+ ' xmlns:'+cNameSpace+'="http://ptu.unimed.coop.br/schemas/'+cVersion+'">'+Chr(10) + cXml
	
		 
		//Faz a validação do XML gerado pelo TranXml com o XSD		 
		If (!XmlSVldSch( cXml, "\ptuonweb\schemas\"+cSchema, @cErro,@cAviso)) 
			cMsgXsdErr := Iif( !Empty(cErro),"Erro: " +cErro,"")
			cMsgXsdErr += Iif( !Empty(cAviso),"Aviso: "+cAviso,"")   
			lRet := .F.
		Else  
			//Arquivo gerado e validado com sucesso
			lRet := .T.
		EndIf
	Else
		cMsgXsdErr := "Erro Layout:" + Chr(10)+Chr(13) + cErroLay
	EndIf   
Else
	cMsgXsdErr := "Não foi encontrado o layout "+cCodTra
Endif	  

If !lRet .And. GetNewPar("MV_PT60LOG","") == "1"
	PlsPtuLog("-----------------------------------------------")     
	PlsPtuLog(Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4) + " - " + Time())
	PlsPtuLog("-----------------------------------------------")
	PlsPtuLog("Não foi possível gerar o Soap: "+cMsgXsdErr)	 
EndIf  

Return {lRet,cSoap}            



//-------------------------------------------------------------------
/*/{Protheus.doc} LeSoapXml
Funcao generica para leitura do SOAP

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Static Function LeSoapXml(cCodTra,cSoap)
Local lRet       := .F.
Local nX         := 0  
Local nY         := 0
Local nNivel     := 0 
Local nTotItens  := 0   
Local nPosItem   := 0
Local cVerPTU    := ""
Local cErro      := ""
Local cAviso     := ""
Local cRet       := ""
Local cNameSpace := ""  
Local cStrTag    := ""
Local cSoapRet   := ""
Local aStrucPtu  := {} 
Local aRet       := {}
Local aRetObj    := {}
Local aRetVld    := {}  
Local aNiveis    := {}
Local aLayPtu    := {}   
Local lRetObj    := .F.   
Local lOkLay     := .F.
Local lMntLay    := .F.  
Local lRepeat    := .F.
Local lItemUnic  := .F.
	
aRetObj := PLVldXmlPT(@cErro,@cAviso,cSoap,cCodTra)
If aRetObj[1]
	lRetObj    := aRetObj[1]
	oObjXml    := aRetObj[2] 
	cNameSpace := aRetObj[3]  
Else
	cSoapRet := soapErro(cErro)
EndIf  
 
//Se tudo ok, processa o arquivo 
If lRetObj 
	aStrucPtu := PtuOnLayWB(cCodTra)    
	cVerPTU   := GetNewPar("MV_PTUVEON","35") 
	
	For nX := 1 to len(aStrucPtu)
		lOkLay := .T.
		Aadd(aLayPtu,aStrucPtu[nX])
	Next
   
EndIf
 
//Layout Ok  
If lOkLay   
	lRet := .T.
	
	For nX := 2 to len(aLayPTU)
		
		//Remove o nivel se a nova tag for inferior
		While len(aNiveis) > 0 .And. aLayPTU[nX][7] <= aNiveis[len(aNiveis)][2]
			
			//Se houver tag de repeticao
			If aNiveis[len(aNiveis)][3] > 0 .And. aNiveis[len(aNiveis)][5] < aNiveis[len(aNiveis)][4]
				nX := aNiveis[len(aNiveis)][3]  
				&(aNiveis[len(aNiveis)][6]) := &(aNiveis[len(aNiveis)][6]) + 1
			EndIf 

			//Deleta nivel utilizado
			If len(aNiveis) > 1
				aDel(aNiveis,len(aNiveis))
				aSize(aNiveis,len(aNiveis)-1)
			Else
				aNiveis := {}
			Endif
		EndDo
		
		//Abertura de tag monta incrementa array de niveis
		If aLayPTU[nX][5]
			nTotItens := 0
			If aLayPTU[nX][10]
				
				cString := "oObjXml:"
				For nY := 1 to len(aNiveis)
					cString += cNameSpace+aNiveis[nY][1]+":"
				Next
				cString += cNameSpace+aLayPTU[nX][2]
				If Type(cString) <> "O" .And. Type(cString) <> "U"
					nTotItens := len( &(cString) )
				ElseIf !Empty(aLayPtu[nX][12])
					nTotItens := 1   
					lItemUnic := .T.
				EndIf
				
			EndIf
                          //Tag            //Nivel         //Posicao repeticao          //Total de itens  //Var controle qtde  //Var controle desc
			Aadd(aNiveis,{aLayPTU[nX][2], aLayPTU[nX][7], IIf(aLayPTU[nX][10],nX,0), nTotItens        ,&(aLayPTU[nX][12])  ,aLayPTU[nX][12] })

		ElseIf len(aNiveis) > 0
			
			//Monta estrutura dentro do arquivo
			nPosItem := 0
			cStrTag  := ""
			For nY := 1 to len(aNiveis)
				cStrTag += aNiveis[nY][1]+ IIf(aNiveis[nY][4]>0 .And. !lItemUnic,"["+cValToChar(aNiveis[nY][5])+"]","")+"\"
				If aNiveis[nY][4]> 0
					nPosItem := aNiveis[nY][5]
				EndIf
			Next
			cStrTag += aLayPTU[nX][2]
			
			If Substr(aLayPTU[nX][3],len(aLayPTU[nX][3]),1) $ "123456789"
				cStrTag += "["+Substr(aLayPTU[nX][3],len(aLayPTU[nX][3]),1)+"]"
			EndIf
			//Busca informacao da tag
			cRet := PLRetTagWB(oObjXml,cNameSpace,cStrTag, aLayPTU[nX][8])
			If !Empty(cRet)
				//Adiciona no array informacoes do Item
				If nPosItem > 0
					If len(&(aLayPTU[nX][4])) < nPosItem
						AaDd(&(aLayPTU[nX][4]),{})
					EndIf
					PlsPtuPut(aLayPTU[nX][3], cRet, &(aLayPTU[nX][4])[nPosItem] )
				//Adiciona no array informacoes de Cabecalho, Quimio ou Radio
				Else
					PlsPtuPut(aLayPTU[nX][3], cRet, &(aLayPTU[nX][4]) )
				EndIf
			EndIf
		EndIf
		
		//Verifica se ha tags abertas pendentes
		While len(aNiveis) > 0 .And. (nX + 1 > len(aLayPTU))
			
			//Se houver tag de repeticao
			If aNiveis[len(aNiveis)][3] > 0 .And. aNiveis[len(aNiveis)][5] < aNiveis[len(aNiveis)][4]
				nX := aNiveis[len(aNiveis)][3] - 1 
				&(aNiveis[len(aNiveis)][6]) := &(aNiveis[len(aNiveis)][6]) + 1
		    EndIf
		    
		    //Deleta nivel utilizado
			If len(aNiveis) > 1
				aDel(aNiveis,len(aNiveis))
				aSize(aNiveis,len(aNiveis)-1)
			Else
				aNiveis := {}
			Endif 

		EndDo
	Next
EndIf

If lRetObj
	freeObj(oObjXml)
	oObjXml := nil
EndIf
Return {lRet,cSoapRet}



//-------------------------------------------------------------------
/*/{Protheus.doc} soapErro
Funcao generica para leitura do SOAP

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Static Function soapErro(cErro)  
Local cRet := ""

cRet += '<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">'+Chr(10)
cRet += '<soap:Body>'+Chr(10)
cRet += '<soap:Fault>'+Chr(10)
cRet += '<faultcode>soap:Unimed</faultcode>'+Chr(10)
cRet += '<faultstring>'+cErro+'</faultstring>'+Chr(10)
cRet += '<detail>' 

cRet += cErro+Chr(10)

cRet += '</detail>'+Chr(10)
cRet += '</soap:Fault>'+Chr(10)
cRet += '</soap:Body>'+Chr(10)
cRet += '</soap:Envelope>'+Chr(10)   

Return cRet   


//-------------------------------------------------------------------
/*/{Protheus.doc} PLPtOnWsdl
Gera os arquivos .pem para conectar com o WebService

@author  PLS TEAM
@version P11
@since   06.09.16       
/*/
//-------------------------------------------------------------------     
Function PLPtOnWsdl(cAcao,cXml) 
Local oWsdl       
Local cPFX   := PLSMUDSIS("\ptuonweb\certificados\certificado.p12")
Local cCA    := PLSMUDSIS("\ptuonweb\certificados\ca.pem")   
Local cCert  := PLSMUDSIS("\ptuonweb\certificados\cert.pem")  
Local cKey   := PLSMUDSIS("\ptuonweb\certificados\key.pem")  
Local cPass  := GetNewPar("MV_PTONSEN","")
Local lLog   := GetNewPar("MV_PT60LOG","") == "1"
Local cError := ""    
Local cSoap  := ""           
Local cUrl   := ""
Local lRet   := .T.
Local nAt    := 0
Local lPTUOn70  := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "70"

//Extrai o CA do arquivo PFX  
If !File(cCA)
	If !PFXCA2PEM( cPFX, cCA, @cError, cPass )
		cError := "Não foi possível gerar o arquivo CA." + Chr(10)  
		lRet := .F.
	EndIf
EndIf

//Extrai o Cert do arquivo PFX
If !File(cCert)
	If !PFXCert2PEM( cPFX, cCert, @cError, cPass )
		cError := "Não foi possível gerar o arquivo Cert." + Chr(10)
		lRet := .F.
	EndIf
EndIf

//Extrai a Key do arquivo PFX
If !File(cKey)
	If !PFXKey2PEM( cPFX, cKey, @cError, cPass )
		cError := "Não foi possível gerar o arquivo Key." + Chr(10)      
		lRet := .F.
	EndIf        
EndIf
 
//Seta a operacao e URL                                                    ³
 
Do Case

	Case cAcao == "pedidoAutorizacaoWS"
		cOper := "PedidoAutorizacaoOperation"    
		cUrl  := GetNewPar("MV_PTOPEAU","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/pedidoAutorizacao_V60_00.wsdl")   
	
	Case cAcao == "pedidoComplementoAutorizacaoWS"
		cOper := "PedidoComplementoAutorizacaoOperation"    
		cUrl  := GetNewPar("MV_PTOPECO","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/pedidoComplementoAutorizacao_V60_00.wsdl")   
		
	Case cAcao == "pedidoInsistenciaWS"
  		cOper := "PedidoInsistenciaOperation"    
		cUrl  := GetNewPar("MV_PTOPEIS","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/pedidoInsistencia_V60_00.wsdl")

	Case cAcao == "respostaAuditoriaWS"
		cOper := "RespostaAuditoriaOperation"    
		cUrl  := GetNewPar("MV_PTOREAU","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/respostaAuditoria_V60_00.wsdl")
				
	Case cAcao == "cancelamentoWS"
   		cOper := "CancelamentoOperation"    
		cUrl  := GetNewPar("MV_PTOCANC","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/cancelamento_V60_00.wsdl")
		
	Case cAcao == "consultaDadosBeneficiarioWS"
  		cOper := "ConsultaDadosBeneficiarioOperation"    
		cUrl  := GetNewPar("MV_PTODABE","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/consultaDadosBeneficiario_V60_00.wsdl") 
		
	Case cAcao == "consultaDadosPrestadorWS"   
		cOper := "ConsultaDadosPrestadorOperation"    
		cUrl  := GetNewPar("MV_PTODAPR","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/consultaDadosPrestador_V60_00.wsdl")
	
    Case cAcao == "comunicacaoDecursoPrazoWS"		  		
   		cOper := "comunicacaoDecursoPrazoOperation"    
		cUrl  := GetNewPar("MV_PTODEPR","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/comunicacaoDecursoPrazo_V60_00.wsdl")
		
	Case cAcao == "ordemServicoWS"		  		
		cOper := "OrdemServicoOperation"    
		cUrl  := GetNewPar("MV_PTOORSE","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/ordemServico_V60_00.wsdl")
		
	Case cAcao == "autorizacaoOrdemServicoWS"		  		
		cOper := "autorizacaoOrdemServicoOperation"    
		cUrl  := GetNewPar("MV_PTOAUOS","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/autorizacaoOrdemServico_V60_00.wsdl")	
		
	Case cAcao == "statusTransacaoWS" 
		cOper := "StatusTransacaoOperation"    
		cUrl  := GetNewPar("MV_PTOSTTR","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/statusTransacao_V60_00.wsdl")	
    
    Case cAcao == "consultaA1100WS" 
		cOper := "ConsultaA1100Operation"    
		cUrl  := GetNewPar("MV_PTO1100","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/statusTransacao_V60_00.wsdl")	
    
    Case cAcao == "comunicacaoInternacaoAltaWS"
    	cOper := "ComunicacaoInternacaoAltaOperation"    
		cUrl  := GetNewPar("MV_PTOINTE","https://wsdadminpre.unimed.coop.br/wsdadmin/home/arquivos_ptu_60_pre/comunicacaoInternacaoAlta_V60_00.wsdl")
EndCase

If lRet

	oWsdl := TwsdlManager():New()
	oWsdl:cSSLCACertFile   := cCA
	oWsdl:cSSLCertFile     := cCert
	oWsdl:cSSLKeyFile      := cKey
	oWsdl:cSSLKeyPwd       := cPass   
	oWsdl:bNoCheckPeerCert := .T. 
	If lPTUOn70
		oWsdl:cEncoding       := "iso-8859-1"	
	EndIf
	 
	//Realiza o Parse da URL com o EndPoint	   
	If oWsdl:ParseURL( cURL ) 
		aOps := oWsdl:ListOperations() 
		If len(aOps) > 0  
			cOper := aOps[1][1]
			 
			//Seta a Operacao			     
			If oWsdl:SetOperation(cOper)
				 
				//Envia o SOAP				   
			   If lLog
					PlsPtuLog("-----------------------------------------------")
					PlsPtuLog(Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4) + " - " + Time())
					PlsPtuLog("-----------------------------------------------")
					PlsPtuLog("Soap Enviado:")	
					PlsPtuLog(EncodeUTF8(cXml))
			   EndIf   
				
			    oWsdl:SendSoapMsg(EncodeUTF8(cXml))
			    cSoap := (oWsdl:GetSoapResponse() )
			    
			    If lLog
					PlsPtuLog("-----------------------------------------------")
					PlsPtuLog(Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4) + " - " + Time())
					PlsPtuLog("-----------------------------------------------")
					PlsPtuLog("Soap Resposta:")	
					PlsPtuLog(cSoap)
					If !Empty(oWsdl:cError) 
						PlsPtuLog("")
						PlsPtuLog("Erro WSDL Resposta:")	   
						PlsPtuLog(oWsdl:cError)
					EndIf   
				 EndIf
				    
		    EndIf
		Else
			lRet   := .F.
			cError := "Não foi possível realizar a comunicacao: Nao foi possivel encontrar a lista de Operacoes do WebService"
		Endif		    
	EndIf  
EndIf
 
//Processa a resposta de erro     
If lRet .And. !Empty(oWsdl:cError)                  
	If (nAt := At('FAULT STRING:',Upper(oWsdl:cError)) ) > 0 
		cError := "Não foi possível realizar a comunicacao: " + Substr(oWsdl:cError,nAt+len('FAULT STRING:'),len(oWsdl:cError))
	Else
		cError := "Não foi possível realizar a comunicacao: " + oWsdl:cError
	EndIf	
	lRet := .F.
EndIf  

freeObj(oWsdl)               
oWsdl := nil

Return({lRet,cSoap,cError})         



//-------------------------------------------------------------------
/*/{Protheus.doc} PTUOSV60
Processa Ordem de Servico para a versao 50 ou superior
Gera uma guia e faz uma solicitacao (00600) para a
Operadora Origem do beneficiario
@author  PLS TEAM
@version P11
@since   06.09.16       
/*/
//------------------------------------------------------------------- 
Function PTUOSV60(cEmp,cFil,aThreads,aDados,aItens,aQuimio,aRadio)    
Local cTipo     	:= "2"  
Local cSql      	:= ""  
Local cCodUsu   	:= ""  
LOCAL cCodMed   	:= ""
Local cUni          := ""
Local cUniSol       := "" 
Local cIdBenef      := ""
Local aRet      	:= {} 
Local aIte      	:= {}
Local aPlPtuIte 	:= {}   
LOCAL aRetRDA   	:= {}
Local lIntern  	 	:= .F.  
LOCAL lConverProc	:= .F.
LOCAL lAnexo        := .F.
Local nI        	:= 0
Local nPos      	:= 0
LOCAL dDataAt      

LOCAL aIteAnexo   := {}
LOCAL cOld	      := '0'
LOCAL nPosAnexo   := 0
LOCAL lPlPTUIte   := .F.
LOCAL cCodPad     := ""
LOCAL cCodPro     := ""

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')     

lPlPTUIte   := ExistBlock("PLPTUITE")
cCodPad     := SubStr( GETMV("MV_PLSTBPD") ,1,2) 
lConverProc	:= !Empty(GetNewPar("MV_PTUTAB2"," "))
cCodMed   	:= PadL(PlsPtuGet("CD_PREST",aDados),6,"0") //PlsPtuGet("CD_PREST",aDados)
dDataAt     := dDataBase //STOD(PlsPtuGet("DT_ATENDIM",aDados))  //Data do atendimento

cIdUsuResp := GetNewPar( "MV_PLRESRN" , "" )  
cUni       := Strzero(Val(PlsPtuGet("CD_UNI",aDados)),4)    
cUniSol    := Strzero(Val(PlsPtuGet("CD_UNI_SOL",aDados)),4)     
cIdBenef   := PadL(PlsPtuGet("ID_BENEF",aDados),13,"0")

For nI := 1 to Len(aItens)      
    
    If !lAnexo
  		lAnexo	:= PlsPtuGet("TP_ANEXO",aItens[nI]) $ "1,2,3"
  	Endif	
	//Monta campos															 
	cCodPro  := PlsPtuGet("CD_SERVICO",aItens[nI])	  
		      			  
	//Ponto de entrada para troca de procedimento							   
	If lPlPTUIte
		aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECENT","",PlsPtuGet("TP_TABELA",aItens[nI]),cCodPad,PlsIntPad(),nil})
		cCodPad := aPlPtuIte[1]
		cCodPro := aPlPtuIte[2]
	Else
		//Realiza De/Para AMB/CBHPM      										     
		If lConverProc
		
			PLBusProTab(cCodPro,.F.,,,lConverProc,,,,cCodPad)					
		
			If BR8->(Found()) 				  
				cCodPad := BR8->BR8_CODPAD
				cCodPro := BR8->BR8_CODPSA					 	
			EndIf				          	
		//Realiza De/Para BR8_CODEDI ou tabela B1M 							     
		ElseIf GetNewPar("MV_PTDPION","0") == "1"
			
			PLBusProTab(cCodPro,.F.,,dDataAt,,,,,) 
			
			If BR8->(Found())
				cCodPad := BR8->BR8_CODPAD
				cCodPro := BR8->BR8_CODPSA		
			Endif	    	
		//Realiza De/Para com a tabela de terminologias TISS BTU				   
		ElseIf GetNewPar("MV_PTDPION","0") == "2"    
			
			aRetBTU := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),cCodPro,nil,.T.)
			
			If len(aRetBTU) > 0
				cCodPad := aRetBTU[1]
				cCodPro := aRetBTU[2]
			EndIf
		EndIf
    EndIf

   	nQtd := Val(Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),1,4)+"."+Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),5,4))   
	
	//Verifica se e uma consulta ou sadt									   
	If Len(aItens) == 1 .And. PLSISCON(cCodPad,cCodPro)
  		cTipo := "1"
	EndIf  
	
	//Verifica se o registro enviado e do tipo pacote    					   
	If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
	
		cSql := " SELECT BLD_CODPRO FROM "+RetSqlName("BLD")+" BLD, "+RetSqlName("BLE")+" BLE WHERE "
		cSql += "     BLD_FILIAL = '"+xFilial("BLD")+"' " 
		cSql += " AND BLE_FILIAL = '"+xFilial("BLE")+"' "
		cSql += " AND BLD_CODPRO = BLE_CODPRO "
		cSql += " AND BLE_CODOPC = '"+PlsPtuGet("CD_SERVICO",aItens[nI])+ "' "        
		cSql += " AND BLE_PRINCI = '1' "
		cSql += " AND BLD.D_E_L_E_T_ <> '*' " 
		cSql += " AND BLE.D_E_L_E_T_ <> '*' "   
            
		cSql := ChangeQuery(cSql)  
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
		    
		TmpPac->(DbGotop())
		While !TmpPac->( Eof() )
			cCodPro := Alltrim(TmpPac->BLD_CODPRO)
 			TmpPac->( dbSkip() )
		EndDo
		TmpPac->( dbClosearea() )
		
	EndIf

	//Nova Matriz															     
	AaDd(aIte,{})
	AaDd(aIte[nI],{"SEQMOV",StrZero(nI,3) })
	AaDd(aIte[nI],{"CODPAD",cCodPad })
	AaDd(aIte[nI],{"CODPRO",cCodPro })     
	AaDd(aIte[nI],{"QTD",nQtd })
	AaDd(aIte[nI],{"QTDAUT",nQtd })       
	
	AaDd(aIte[nI],{"TP_ORDEM",PlsPtuGet("TP_ORDEM",aItens[nI]) })
	AaDd(aIte[nI],{"CD_ANVISA",PlsPtuGet("CD_ANVISA",aItens[nI]) })
	AaDd(aIte[nI],{"CD_REF_FAB",PlsPtuGet("CD_REF_FAB",aItens[nI]) })
	AaDd(aIte[nI],{"CD_VIA_ADM",PlsPtuGet("CD_VIA_ADM",aItens[nI]) })
	AaDd(aIte[nI],{"QT_FREQUEN",Val(PlsPtuGet("QT_FREQUEN",aItens[nI])) })
	AaDd(aIte[nI],{"TP_ANEXO",PlsPtuGet("TP_ANEXO",aItens[nI]) })              
	AaDd(aIte[nI],{"UNI_MEDIDA",PlsPtuGet("UNI_MEDIDA",aItens[nI]) })    
	AaDd(aIte[nI],{"TOT_DOSAGE",PlsPtuGet("TOT_DOSAGE",aItens[nI]) })   

	BR8->(DbSetOrder(1))
	If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )

		//0=Procedimento	(0=AMB)						 		  
		//1=Material	    (2=Material)				 		  
		//2=Medicamento	(3=Medicamento)				 		  
		//3=Taxas			(1=Hospitalar)				 		  
		//4=Diarias		(1=Hospitalar)				 		  
		//5=Ortese/Protese	(1=Hospitalar)				 	      
		//6=Pacote 		(1=Hospitalar)				 		  
		TpTab := Iif(BR8->BR8_TPPROC=='0' .Or. BR8->BR8_TPPROC==' ','0',Iif(BR8->BR8_TPPROC=='1','2',Iif(BR8->BR8_TPPROC=='2','3',Iif(BR8->BR8_TPPROC=='6','4','1') ) ) )

		//Se for diraria e uma internacao											  
		If BR8->BR8_TPPROC == '4'
			lIntern := .T.
			cTipo	:= "3"
		EndIf
 		//se e procedimento cirurgico											     
 		AaDd(aIte[nI],{"PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0") })
	   
	EndIf   
Next  

//Vou buscar o Solicitante 													 
aRetRda := PLSRTCRDAO( cUniSol,cCodMed )   
If aRetRDA[1]
	PlsPtuPut("CDPFSO",aRetRda[6],aDados)  
	PlsPtuPut("CDPFEX",aRetRda[6],aDados)  
Else
	PlsPtuLog("VERIFICAR A RDA")
	PlsPtuLog("*** NAO AUTORIZADO ***")
	PlsPtuLog(aRetRDA[2])           
EndIf	

aRetRda := PLSRTPREST( Substr(cCodMed,len(cCodMed) - len(BAU->BAU_CODIGO)+1,len(cCodMed)),,PlsIntPad() )   
If aRetRDA[1]
	PlsPtuPut("CODRDA",aRetRda[3],aDados)  
	PlsPtuPut("CODLOC",aRetRda[4],aDados)  
	PlsPtuPut("CODESP",aRetRda[5],aDados)
	PlsPtuPut("TPPRES",aRetRda[6],aDados)  
	PlsPtuPut("TPRDA" ,aRetRda[7],aDados)  
Else
	PlsPtuLog("VERIFICAR A RDA")
	PlsPtuLog("*** NAO AUTORIZADO ***")
	PlsPtuLog(aRetRDA[2])           
EndIf	

BA1->(DbSetOrder(5)) //BA1_FILIAL + BA1_MATANT + BA1_TIPANT
If BA1->(DbSeek(xFilial("BA1")+cUni+cIdBenef))
	PlsPtuPut("USUARIO",BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),aDados)  
Else
	PlsPtuPut("USUARIO",cUni+cIdBenef,aDados)  
Endif

PlsPtuPut("INTERN",lIntern,aDados)	  		   
PlsPtuPut("TIPO",cTipo,aDados)       
If cTipo <> "3"
	PlsPtuPut("ORIGEM","2",aDados)
EndIf      
PlsPtuPut("PTUONOS",.T.,aDados) 
PlsPtuPut("NOMUSR",PlsPtuGet("NM_BENEF",aDados),aDados)  
PlsPtuPut("TRANORDSERV",StrZero( Val( PlsPtuGet("NR_IDENT_S",aDados) ),10),aDados)    
PlsPtuPut("DATPRO",dDataAt,aDados)
PlsPtuPut("OPEMOV",PlsIntPad(),aDados)
PlsPtuPut("OPESOLOS",Strzero(Val(PlsPtuGet("CD_UNI_SOL",aDados)),4),aDados)

If (nPos := aScan(aDados,{|x|x[1] == "PTUONLINE" })) > 0  
	aDados[nPos][2] := .F.
EndIf

//Grava a guia e envia a transacao 00600, apos o retorno 00501 na orderm de servico/triangulacao tenho que enviar o 00804. 	
//Neste momento dentro do xmov a funcao PLSXMOVONL sera acionada que por sua vez aciona a PLSANAINT que
//faz a comunicacao enviando 00600 e trata o retorno 00501.
										   
aRet := PLSXAUTP(aDados,aIte)     
 
//Gera guia de anexo se houver 
If lAnexo .and. PlsAliasExi("B4A")
	
	nPosAnexo := ascan(aIte[1], {|X|, X[1] == 'TP_ANEXO'})
	aItens 	  := aSort(aIte,,, { |x, y|  x[nPosAnexo,2] < y[nPosAnexo,2] })
	cOld	  := '0'
	aIteAnexo := {}
	
	For nI := 1 to len(aIte)
		
		cTpAnexo := PlsPtuGet("TP_ANEXO",aIte[nI])
		If cTpAnexo $ "1,2,3"
			If cTpAnexo <> cOld
				cOld := cTpAnexo
				If len(aIteAnexo)>0
					PLANEPTUON(aDados,aIteAnexo,aQuimio,aRadio,aRet[2],dDataAt)
				EndIf
				aIteAnexo := {}
			EndIf
			
			aadd(aIteAnexo,aIte[nI])
		Endif
	Next
	
	If len(aIteAnexo)>0
		PLANEPTUON(aDados,aIteAnexo,aQuimio,aRadio,aRet[2],dDataAt)
	EndIf
	
EndIf

Return   


//-------------------------------------------------------------------
/*/{Protheus.doc} PTUAUTOSV6
Processa triangulacao para a versao 50 Envia a confirmacao 0080

@author  PLS TEAM
@version P11
@since   06.09.16       
/*/
//------------------------------------------------------------------- 
Function PTUAUTOSV6(cEmp,cFil,aThreads,aDadosCab,aItens,cTraOrig,cTraPrest,cTraOriBen,cDatValAut,cOpeSol) 
Local aDados     := {}  
Local aGrvTraPTU := {}  
Local lWeb       := .T.  
Local nCont      := 0 
local nY		 := 0    
Local cMsgXsdErr := ""
Local cCodPad    := ""
Local dDataAt   
Local lPLPtuIte  := .F.

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')

dDataAt    := stod(PlsPtuGet("DT_ATENDIM",aDados))
cCodPad    := SubStr( GETMV("MV_PLSTBPD") ,1,2) 
lPLPtuIte  := ExistBlock("PLPTUITE")

PlsPtuLog("***********************************")
PlsPtuLog("GERANDO TRANSACAO 00804")
PlsPtuLog("***********************************")

PlsPtuLog("CD_TRANS => 00804")
PlsPtuLog("CD_UNI_EXE => "+PlsIntPad())
PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_DES",aDadosCab))
PlsPtuLog("CD_UNI_SOL => "+cOpeSol)   
PlsPtuLog("NR_IDENT_E => "+cTraPrest) 
PlsPtuLog("NR_IDENT_B => "+cTraOriBen) 
PlsPtuLog("NR_IDENT_S => "+cTraOrig)     
PlsPtuLog("DT_VALIDAD => "+cDatValAut)    
PlsPtuLog("CUNIDOM => "+cOpeSol)
PlsPtuLog("")
 
PlsPtuPut("CD_TRANS","00804",aDados)
PlsPtuPut("CD_UNI_EXE",PlsIntPad(),aDados)
PlsPtuPut("CD_UNI_BEN",PlsPtuGet("CD_UNI_DES",aDadosCab),aDados)
PlsPtuPut("CD_UNI_SOL",cOpeSol,aDados)        
PlsPtuPut("NR_IDENT_E",cTraPrest,aDados)   
PlsPtuPut("NR_IDENT_B",cTraOriBen,aDados) 
PlsPtuPut("NR_IDENT_S",cTraOrig,aDados)       
PlsPtuPut("DT_VALIDAD",cDatValAut,aDados)    
PlsPtuPut("CUNIDOM",cOpeSol,aDados)

//procedimentos
for nCont := 1 to len(aItens)

	cTpAut 	:= PlsPtuGet( "ID_AUTORIZ",aItens[nCont] )
	cTpTab  := PlsPtuGet( "TP_TABELA",aItens[nCont] )
	cCodPro	:= PlsPtuGet( "CD_SERVICO",aItens[nCont] )
	nQtd	:= PlsPtuGet( "QT_SERVICO",aItens[nCont] )
	
    PlsPtuPut("TP_TABELA",  cTpTab , aItens[nCont])
    PlsPtuPut("CD_SERVICO", cCodPro, aItens[nCont])
    PlsPtuPut("ID_AUTORIZ", cTpAut, aItens[nCont])
    PlsPtuPut("QT_AUTORIZ", nQtd ,aItens[nCont])

	if lPLPtuIte       
       aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECDES","",nil,nil,cTraOrig,nil})
       PlsPtuPut("DS_SERVICO",PadR(aPlPtuIte[3],80),aItens[nCont])
    else
	   
	   //Utiliza o De/Para BR8_CODEDI ou tabela B1M		
   	   if GetNewPar("MV_PTDPION","0") == "1"
   	                                               
   	   	   PLBusProTab(cCodPro,.F.,,dDataAt,,,,,) 
   	   	   
   	       if BR8->(found())
   	       	   
   	       	   //Descricao do procedimento
   	           PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont])     	
           	       	
   	       else  
		       //Se nao achou o De/Para, faz a pesquisa normal do sistema        		   
   	           if BR8->( dbSeek(xFilial("BR8") + cCodPad + cCodPro ) )
          	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont])
       		   else
       	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] ) 
           	   endIf    	
   	       endIf  
   	       
	   //Realiza De/Para com a tabela de terminologias TISS BTU                   
   	   elseIf GetNewPar("MV_PTDPION","0") == "2"
   	   
   	       aRetBTU := PTUDePaBTU(cCodPad,cCodPro,,.T.)
   	       				
   		   if len(aRetBTU) > 0
               PlsPtuPut("DS_SERVICO",PadR(Alltrim(aRetBTU[3]),80),aItens[nCont]) 	
           else
		       //Se nao achou o De/Para, faz a pesquisa normal do sistema        		    
   	           if BR8->( DbSeek(xFilial("BR8") + cCodPad + cCodPro ) )
          	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont] ) 
       		   else
       	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] )
           	   endIf    	
   	       endIf   
   	          
   	   else  
	       //Busca a descricao do evento                                    		    
           BR8->(DbSetOrder(1)) 
       	   if BR8->( DbSeek( xFilial("BR8")+ cCodPad + cCodPro ) ) 	
               PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont] )
           else
           	   PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] )
           endIf
       endIf    
   	endIf	
	
	//Atualiza o procedimento
	if cTpAut != "2"
	
		for nY := 1 to 5

			//Caso exista criticas	
			cCodCri := PlsPtuGet( "CD_MENS_E" + allTrim( str(nY) ) ,aItens[nCont] )
			
			if val(cCodCri) > 0
		    	PlsPtuPut( "CD_MENS_E" + allTrim( str(nY) ), cCodCri ,aItens[nCont] )
		    endIf	

		next
		
	endIf
next

aGrvTraPTU := {AllTrim(cTraOrig),PlsPtuGet("CD_TRANS",aDados),PlsIntPad(),cOpeSol,PlsPtuGet("NM_BENEF",aDadosCab)}

PlsPtuOln(aDados,aItens,AllTrim(cTraOrig)+"."+Subs(PLSINTPAD(),2,3),,lWeb,aGrvTraPTU,nil,nil,@cMsgXsdErr)        

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLLmpArray
Limpa de maneira correta o array para evitar estouro de memória

@author  Lucas Nonato
@version P11
@since   04/11/16
/*/
//------------------------------------------------------------------- 
Static Function PLLmpArray(aArray)

While Len(aArray) > 0
	aDel(aArray,len(aArray))
	aSize(aArray, len(aArray)-1)	
EndDo

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} XMLSoapAction
XMLSoapAction

@author  PLS TEAM
@version P11
@since   04/11/16
/*/
//------------------------------------------------------------------- 
STATIC Function XMLSoapAction(cSoapAction) 
Local nAt 
cSoapAction := RemAspas(Upper(cSoapAction)) 
nAt := rat('/',cSoapAction) 
If nAt > 0 
	cSoapAction := substr(cSoapAction,nAt+1) 
Endif 

Return cSoapAction 
          


//-------------------------------------------------------------------
/*/{Protheus.doc} PLTagXMLPT
Funcao para retornar um elemento de um Objeto baseado em um XML (utilizado nos WebServices Unimed)

Parametros:    
	cNameSpace -> Namespace padrao da estrutura
	cPai       -> Tag da estrutura principal
	cTree      -> Estrutura de tags a partir da pai que se deseja obeter a informacao

@author  PLS TEAM
@version P11
@since   21/07/16
/*/
//------------------------------------------------------------------- 
Function PLTagXMLPT(oObjXml,cNameSpace,cPai,cTree,cTpDado)
Local cString := ""
Local xRet    := ""
Local nX      := 0
Local aAux    := {}

Default cNameSpace := ""
Default cTpDado    := "C"

aAux := StrTokArr( cTree,"\")
cString := "oObjXml:"+cNameSpace+cPai+":"
For nX := 1 to len(aAux)
	cString += cNameSpace+aAux[nX]+":"
Next

If Type(Substr(cString,1,len(cString)-1)) == "O"     
	xRet := &(Upper(cString+"TEXT"))
	
	If cTpDado == "D"
		xRet := Stod(Replace(xRet,"-",""))	
	EndIf 
EndIf

Return xRet        



//-------------------------------------------------------------------
/*/{Protheus.doc} PLMntTagPT
Monta uma tag no arquivo Soap de resposta (utilizado nos WebServices Unimed)

@author  PLS TEAM
@version P11
@since   25/07/16
/*/
//------------------------------------------------------------------- 
Function PLMntTagPT(cSoapRet,cTag,cConteudo,lOpenTag,lCloseTag,lNameSpace,cHash,cNameSpace) 
Default cConteudo  := ""   
Default lOpenTag   := .F.
Default lClosetag  := .F.                                             
Default lNameSpace := .F.  
Default cHash      := ""
Default cNameSpace := "v1:"

//Quando e arquivo de resposta nao envia o NameSpace
If !lNameSpace
	cNameSpace := ""
EndIf

If lOpenTag
	cSoapRet += '<'+cNameSpace+cTag+'>' + Chr(13)+Chr(10)
ElseIf lCloseTag   
	cSoapRet += '</'+cNameSpace+cTag+'>'+ Chr(13)+Chr(10)
ElseIf !Empty(cConteudo)
	cSoapRet += '<'+cNameSpace+cTag+'>' + cConteudo + '</'+cNameSpace+cTag+'>' + Chr(13)+Chr(10)   
	If lNameSpace
 		cHash += cConteudo
	EndIf
EndIf
       
Return cSoapRet


//-------------------------------------------------------------------
/*/{Protheus.doc} RemovChar
Remove caracteres especiais nao permitidos pela Unimed do Brasil

@author  PLS TEAM
@version P11
@since   24/11/16
/*/
//------------------------------------------------------------------- 
Static Function RemovChar(cText)
cText := StrTran(cText,"'","")
cText := StrTran(cText,'"',"")
cText := StrTran(cText,"!","")
cText := StrTran(cText,"@","")  
cText := StrTran(cText,"#","")
cText := StrTran(cText,"$","")
cText := StrTran(cText,"%","")
cText := StrTran(cText,"¨","")
cText := StrTran(cText,"&","")
cText := StrTran(cText,"*","")
cText := StrTran(cText,"(","")
cText := StrTran(cText,")","")
cText := StrTran(cText,"_","")
cText := StrTran(cText,"=","")
cText := StrTran(cText,"+","")
cText := StrTran(cText,"´","")
cText := StrTran(cText,"`","")
cText := StrTran(cText,"[","")
cText := StrTran(cText,"]","")
cText := StrTran(cText,"{","")
cText := StrTran(cText,"}","")
cText := StrTran(cText,";","")
cText := StrTran(cText,":","")
cText := StrTran(cText,"/","")
cText := StrTran(cText,"\","")    		
cText := StrTran(cText,"|","")
cText := StrTran(cText,'?',"")
cText := StrTran(cText,"~","")
cText := StrTran(cText,"^","")         
cText := StrTran(cText,"","")       

cText := StrTran(cText,"ã","a")   
cText := StrTran(cText,"õ","o")  
cText := StrTran(cText,"Ã","A")  
cText := StrTran(cText,"Õ","O")   

cText := StrTran(cText,"á","a")
cText := StrTran(cText,"é","e")  
cText := StrTran(cText,"í","i")  
cText := StrTran(cText,"ó","o")  
cText := StrTran(cText,"ú","u") 
cText := StrTran(cText,"Á","A") 
cText := StrTran(cText,"É","E") 
cText := StrTran(cText,"Í","I") 
cText := StrTran(cText,"Ó","O") 
cText := StrTran(cText,"Ú","U") 

cText := StrTran(cText,"à","a")
cText := StrTran(cText,"è","e")  
cText := StrTran(cText,"ì","i")  
cText := StrTran(cText,"ò","o")  
cText := StrTran(cText,"ù","u") 
cText := StrTran(cText,"À","A") 
cText := StrTran(cText,"È","E") 
cText := StrTran(cText,"Ì","I") 
cText := StrTran(cText,"Ò","O") 
cText := StrTran(cText,"Ù","U") 

cText := StrTran(cText,"ç","c") 
cText := StrTran(cText,"Ç","C") 

If ExistBlock( "PLPTONCH" )
	cText := ExecBlock( "PLPTONCH", .F., .F., {cText} )
EndIf

Return(cText)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLANEPTUON
Cria guia de anexo para TISS 3.00.00

@author  PLS TEAM
@version P11
@since   06/06/17
/*/
//------------------------------------------------------------------- 
Function PLANEPTUOT(cEmp,cFil,aThreads,aDados,aItens,aQuimio,aRadio,cGuiaRef,dDataAt,lThread,cTpTran,cCodUsu)  
Local cSexo      := ""
Local cTipGui    := ""  
Local cNomSol    := ""
Local cTelSol    := ""
Local cEmailSol  := ""
Local cTpAnexo   := ""
Local cCidPri    := ""
Local cCidSec    := ""
Local cCidTer    := ""
Local cCidQua    := ""
Local cDiagHisPa := ""
Local cInfRelev  := ""
Local cDescCirur := ""       
Local cFinali    := ""    
Local cEstadi    := "" 
Local cEcog      := ""
Local cObserv    := ""
Local nI         := 0
Local nFor       := 0
Local aDadUsr    := {}
Local cSequen    := ""
Local cCodPad    := ""
Local cCodPro    := ""
Local cCodGloAud := '025'
Local nQtdPro    := 0
Local dDatPro 	 := ctod("")
Local dDataCirur := ctod("")
Local aRetAux    := {}
Local aRet       := {}
Local aHisCri  	 := {}    
Local aDadCri    := {}
Local aCabCri    := {}
Local aVetCri    := {}
Local aDadB4A    := {}
Local aChaveGen  := {}
Local lAuditoria := .F.          
Local cCodGlo    := ""
Local cDesGlo    := ""
Local cCodMot    := ""
Local cObsMot    := ""
Local cPartci    := ""
Local cUniMed    := ""   
Local cTotDosag  := ""
Local cNivAutCri := ""    
Local cChaveNiv  := ""   
Local cAliasPro  := ""
Local cAliasCri  := ""
Local cAliasAut  := ""     
Local cNodulo    := ""
Local cTumor     := ""
Local cMetastase := ""
Local cUnMedida  := "" 
Local cDiaCiclAt := ""
Local nSeqMov    := 1 
Local nSeqCri    := 1
Local cSeqB4C    := ""
Local cTmpPro    := ""
Local dDatDia	 := ctod("")
Local dDatPre  	 := ctod("")
Local lRet       := .F.
Local cNrtrol    := ""
Local cNrAope    := ""
Local aDadBA1    := {}
PRIVATE aAutForAnx := {} 
DEFAULT lThread   := .F.
DEFAULT cTpTran   := "00600"
DEFAULT cCodUsu   := ""

If lThread
	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')
EndIf
aDadBA1  := BA1->(GetArea())                      

BA1->(DbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
If !BA1->(dbSeek(xFilial("BA1")+cCodUsu))
	BA1->(DbSetOrder(5))
	BA1->(dbSeek(xFilial("BA1")+cCodUsu))
EndIf
	
aDadUsr  := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),"1", .F., dDataAt)
aRetAux  := PLSXVLDCAL(dDataBase,PLSINTPAD(),.F.,"","")
cTmpPro  := Time()
//Coleta dados para o cabecalho
If PlsPtuGet("TP_SEXO",aDados) == "1" //Masculino
	cSexo := "1"
ElseIf PlsPtuGet("TP_SEXO",aDados) == "3" //Feminino
	cSexo := "2"  	
EndIf    
  
//Quimio
If PlsPtuGet("TP_ANEXO",aItens[1]) == "1" 
	cTipGui		:= '07' 
	cTpAnexo   	:= "2"  
	cNomSol    	:= PlsPtuGet("NM_SOL_QUI",aQuimio)
	cTelSol    	:= PlsPtuGet("NR_TEL_QUI",aQuimio)
	cEmailSol  	:= PlsPtuGet("END_EM_QUI",aQuimio)
	cCidPri    	:= PlsPtuGet("CD_CID1",aQuimio) 
	cCidSec    	:= PlsPtuGet("CD_CID2",aQuimio) 
	cCidTer    	:= PlsPtuGet("CD_CID3",aQuimio) 
	cCidQua    	:= PlsPtuGet("CD_CID4",aQuimio)   
	dDataCirur 	:= Stod(PlsPtuGet("DT_CIRURGI",aQuimio))  
	dDatDia    	:= StoD(PlsPtuGet("DT_DIAG",aQuimio))      
	cFinali    	:= PlsPtuGet("CD_FINALID",aQuimio)  
	cEstadi    	:= PlsPtuGet("CD_ESTADIA",aQuimio)
	cEcog      	:= PlsPtuGet("CD_ECOG",aQuimio)  
	dDatPre    	:= Stod(PlsPtuGet("DT_IRRAD",aQuimio))
	cObserv    	:= PlsPtuGet("DS_QUIMIO",aQuimio)
	cDiagHisPa 	:= PlsPtuGet("DS_DIAG_QU",aQuimio)
	cInfRelev  	:= PlsPtuGet("DS_INF_QUI",aQuimio)    

	cDescCirur 	:= PlsPtuGet("DS_CIRURGI",aQuimio)  
	//Versão 6.0
	cNodulo    := PlsPtuGet("CL_NODULO",aQuimio)
	cTumor     := PlsPtuGet("CL_TUMOR",aQuimio)
	cMetastase := PlsPtuGet("CL_METASTA",aQuimio)
	cDiaCiclAt := PlsPtuGet("QT_DIAS_CI",aQuimio)
//Radio
ElseIf PlsPtuGet("TP_ANEXO",aItens[1]) == "2"
	cTipGui 	:= '08'
	cTpAnexo   	:= "1"      
	cNomSol    	:= PlsPtuGet("NM_SOL_RAD",aRadio)
	cTelSol    	:= PlsPtuGet("NR_TEL_RAD",aRadio)
	cEmailSol  	:= PlsPtuGet("END_EM_RAD",aRadio)                                 
	cCidPri    	:= PlsPtuGet("CD_CID1",aRadio) 
	cCidSec    	:= PlsPtuGet("CD_CID2",aRadio) 
	cCidTer    	:= PlsPtuGet("CD_CID3",aRadio) 
	cCidQua    	:= PlsPtuGet("CD_CID4",aRadio)  
	cDescCirur 	:= PlsPtuGet("DS_CIRURGI",aRadio)      
	dDataCirur 	:= Stod(PlsPtuGet("DT_CIRURGI",aRadio))  
	dDatDia    	:= StoD(PlsPtuGet("DT_DIAG",aRadio))       
	cFinali    	:= PlsPtuGet("CD_FINALID",aRadio) 
	cEstadi    	:= PlsPtuGet("CD_ESTADIA",aRadio)  
	cEcog      	:= PlsPtuGet("CD_ECOG",aRadio)   
	dDatPre    	:= Stod(PlsPtuGet("DT_PREV_AD",aRadio))
	cDiagHisPa 	:= PlsPtuGet("DS_DIAG_RA",aRadio) 
	cInfRelev  	:= PlsPtuGet("DS_INF_RAD",aRadio) 
	cObserv    	:= PlsPtuGet("DS_RADIO",aRadio)       

	
//OPME
ElseIf PlsPtuGet("TP_ANEXO",aItens[1]) == "3"
	cTipGui  	:= '09'
	cTpAnexo   	:= "3"
	cNomSol    	:= PlsPtuGet("NM_SOLIC_O",aQuimio) 
	cTelSol    	:= PlsPtuGet("NR_TEL_OPM",aQuimio)  
	cEmailSol  	:= PlsPtuGet("END_EM_OPM",aQuimio)  
	 		   
	cObserv    	:= PlsPtuGet("DS_SERVICO",aDados) 
	cNomSol    	:= PlsPtuGet("NM_SOLIC_O",aDados)
	cTelSol    	:= PlsPtuGet("NR_TEL_OPM",aDados)
	cEmailSol  	:= PlsPtuGet("END_EM_OPM",aDados)  
	dDatPre    	:= ctod("") 
Endif 	 
 
//Posiciona indices   
BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO 
BEG->(DbSetOrder(1))//BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN
BE2->(DbSetOrder(1))//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN  
 
//Posiciona na Operadora    
BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
BA0->(DbSeek(xFilial("BA0")+PlsIntPad()))
 
//Monta cabecalho B4A 
aadd(aDadB4A,{"B4A_OPEMOV",PlsIntPad() })
aadd(aDadB4A,{"B4A_REGANS",Alltrim(BA0->BA0_SUSEP) })
aadd(aDadB4A,{"B4A_GUIREF",cGuiaRef })
aadd(aDadB4A,{"B4A_DATPRO",dDataAt })
aadd(aDadB4A,{"B4A_DATSOL",dDataAt })
aadd(aDadB4A,{"B4A_GUIOPE",'' })
aadd(aDadB4A,{"B4A_MATANT",BA1->BA1_MATANT })
aadd(aDadB4A,{"B4A_OPEUSR",BA1->BA1_CODINT })
aadd(aDadB4A,{"B4A_CODEMP",BA1->BA1_CODEMP })
aadd(aDadB4A,{"B4A_CONEMP",BA1->BA1_CONEMP })
aadd(aDadB4A,{"B4A_SUBCON",BA1->BA1_SUBCON })
aadd(aDadB4A,{"B4A_VERCON",BA1->BA1_VERCON })
aadd(aDadB4A,{"B4A_VERSUB",BA1->BA1_VERSUB })
aadd(aDadB4A,{"B4A_MATRIC",BA1->BA1_MATRIC })
aadd(aDadB4A,{"B4A_TIPREG",BA1->BA1_TIPREG })
aadd(aDadB4A,{"B4A_DIGITO",BA1->BA1_DIGITO })
aadd(aDadB4A,{"B4A_NOMUSR",BA1->BA1_NOMUSR })
aadd(aDadB4A,{"B4A_CANCEL",'0' })
aadd(aDadB4A,{"B4A_PESO"  ,Val(PlsPtuGet("NR_PESOBEN",aQuimio))}) 
aadd(aDadB4A,{"B4A_ALTURA",Val(PlsPtuGet("NR_ALTBENE",aQuimio))/100}) 
aadd(aDadB4A,{"B4A_SUPCOR",Val(PlsPtuGet("NR_SUPCORP",aQuimio))}) 
aadd(aDadB4A,{"B4A_IDADE" ,Val(PlsPtuGet("NR_IDADE",aDados))  })
aadd(aDadB4A,{"B4A_SEXO"  ,cSexo })
aadd(aDadB4A,{"B4A_NOMSOL",cNomSol })
aadd(aDadB4A,{"B4A_TELSOL",cTelSol })
aadd(aDadB4A,{"B4A_EMASOL",cEmailSol })
aadd(aDadB4A,{"B4A_TIPANE",cTpAnexo})
aadd(aDadB4A,{"B4A_TIPGUI",cTipGui})
aadd(aDadB4A,{"B4A_DATDIA",IIf(!Empty(dDatDia),dDatDia,Stod('')) })
aadd(aDadB4A,{"B4A_CIDPRI",cCidPri })
aadd(aDadB4A,{"B4A_CIDSEC",cCidSec })
aadd(aDadB4A,{"B4A_CIDTER",cCidTer })
aadd(aDadB4A,{"B4A_CIDQUA",cCidQua })
aadd(aDadB4A,{"B4A_DIAIMG",PlsPtuGet("CD_DIAG_IM",aRadio) })
aadd(aDadB4A,{"B4A_ESTADI",cEstadi  })
aadd(aDadB4A,{"B4A_TIPQUI",PlsPtuGet("TP_QUIMIO",aQuimio) })
aadd(aDadB4A,{"B4A_ECOG"  ,cEcog })
aadd(aDadB4A,{"B4A_FINALI",cFinali })
aadd(aDadB4A,{"B4A_PLATER",PlsPtuGet("DS_PL_TERA",aQuimio) }) 
aadd(aDadB4A,{"B4A_DIAGCH",cDiagHisPa })
aadd(aDadB4A,{"B4A_INFREL",cInfRelev })
aadd(aDadB4A,{"B4A_CIRURG",cDescCirur})
aadd(aDadB4A,{"B4A_DATCIR",dDataCirur })
aadd(aDadB4A,{"B4A_DATIRR",Stod(PlsPtuGet("DT_IRRAD",aQuimio)) })
aadd(aDadB4A,{"B4A_QUIMIO",PlsPtuGet("DS_QUIMIOT",aRadio) })
aadd(aDadB4A,{"B4A_DATQUI",Stod(PlsPtuGet("DT_QUIMIOT",aRadio)) })
aadd(aDadB4A,{"B4A_ANOPAG",aRetAux[4] })
aadd(aDadB4A,{"B4A_MESPAG",aRetAux[5] })
aadd(aDadB4A,{"B4A_JUSTTE",PlsPtuGet("DS_JUST_TE",aDados)  })
aadd(aDadB4A,{"B4A_OBSERV",cObserv })
aadd(aDadB4A,{"B4A_NROCAM",Val(PlsPtuGet("QT_CAMPOS",aRadio)) })
aadd(aDadB4A,{"B4A_DOSDIA",Val(PlsPtuGet("QT_DOSE_DI",aRadio)) })
aadd(aDadB4A,{"B4A_DOSTOT",Val(PlsPtuGet("QT_DOSE_TO",aRadio)) })
aadd(aDadB4A,{"B4A_NRODIA",Val(PlsPtuGet("QT_DIAS_TR",aRadio)) })
aadd(aDadB4A,{"B4A_ESPMAT",PlsPtuGet("DS_MAT_SOL",aDados) })
aadd(aDadB4A,{"B4A_NROCIC",Val(PlsPtuGet("NR_CICLOS",aQuimio)) })
aadd(aDadB4A,{"B4A_CICATU",Val(PlsPtuGet("NR_CL_ATUA",aQuimio)) })
aadd(aDadB4A,{"B4A_INTCIC",Val(PlsPtuGet("NR_INTERV",aQuimio)) })
aadd(aDadB4A,{"B4A_AREA",PlsPtuGet("DS_AREA_IR",aQuimio) })
aadd(aDadB4A,{"B4A_DATPRE",IIf(!Empty(dDatPre),dDatPre,ctod('')) })

//PTU 6.0 + TISS 3.03.00(Campos criados no UPDPLSHG referente a TISS 3.03.00)
If B4A->( FieldPos("B4A_METAST") ) > 0
	aadd(aDadB4A,{"B4A_METAST",cMetastase  })
	aadd(aDadB4A,{"B4A_NODULO",cNodulo  })
	aadd(aDadB4A,{"B4A_TUMOR",cTumor  })
	aadd(aDadB4A,{"B4A_DCICAT",Val(cDiaCiclAt)  })
EndIf
 
//Busca dados da Guia Origem   
If BEA->(DbSeek(xFilial("BEA")+cGuiaRef)) .And. B4A->( FieldPos("B4A_NRTROL") ) > 0 .And. B4A->( FieldPos("B4A_NRAOPE") ) > 0   
	cNrTrol := StrZero( Val( PlsPtuGet("NR_IDENT_O",aDados) ),10)  
	BQV->(DbSetOrder(1))//BQV_FILIAL + BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN                                                                                     
	If PlsPtuGet("CD_TRANS",aDados) == "00605" .and. BEA->BEA_TIPGUI == '03'//Evolução de Internação
		If BQV->(MsSeek(xFilial("BQV")+cGuiaRef)) 
			aadd(aDadB4A,{"B4A_NRAOPE",BQV->BQV_NRAOPE })
			aadd(aDadB4A,{"B4A_NRTROL",BQV->BQV_NRTROL }) 
			cNrAope	   := BQV->BQV_NRAOPE
			cNrtrol    := BQV->BQV_NRTROL			
		EndIf
	Else
		aadd(aDadB4A,{"B4A_NRAOPE",BEA->BEA_NRAOPE })
		aadd(aDadB4A,{"B4A_NRTROL",BEA->BEA_NRTROL }) 
		cNrAope	   := BEA->BEA_NRAOPE
		cNrtrol    := BEA->BEA_NRTROL
	EndIf
	aadd(aDadB4A,{"B4A_COMUNI","1" })
EndIf   				   
 
//Carrega aHeaders	  			   
aCabProc := PLSA09AHea(cTipGui,'1')//PLSA09AHea(strzero(::AutType,2),'1')
aDadProc := PLSA09AClB(aCabProc)
aVetProc := {0}  
cAliasPro:= "B4C"
  
aCabCri  := PLSA09HCHe()  
aDadCri  := PLSA09HClB(aCabCri) 
aVetCri  := {0}               

cAliasCri := "BEG"  
Iif(cTpTran == "00605",cAliasAut := "BQV",cAliasAut := "BE2")

 
//Monta array de itens 		     
For nI:=1 to Len(aItens) 
  
	If PlsPtuGet("TP_ANEXO",aItens[nI]) $ "09"
		Loop
	EndIf
	
	cSequen := PlsPtuGet("SEQMOV",aItens[nI])    
	cSeqB4C := StrZero(nSeqMov,3)
  	cCodPad := PlsPtuGet("CODPAD",aItens[nI])
	cCodPro := PlsPtuGet("CODPRO",aItens[nI])
   	nQtdPro := PlsPtuGet("QTD",aItens[nI])							 
	dDatPro := dDataAt        
	cUnMedida := PlsPtuGet("UNI_MEDIDA",aItens[nI])     
	cTotDosag := PlsPtuGet("TOT_DOSAGE",aItens[nI]) 
	
	If cAliasAut == "BQV" //BQV busco os itens pelo NRTROL  
    	
    	cNrTrol := StrZero( Val( PlsPtuGet("NR_IDENT_O",aDados) ),10)  
    	BQV->(DbSetOrder(5))//BQV_FILIAL+BQV_NRTROL
        If BQV->(MsSeek(xFilial("BQV")+cNrtrol)) 
        	While Alltrim(BQV->BQV_NRTROL) == Alltrim(cNrTrol) .And. !BQV->(Eof())
            	If BQV->BQV_CODPAD == cCodPad .And. Alltrim(BQV->BQV_CODPRO) == Alltrim(cCodPro) 
            		cNivAutCri := &(cAliasAut+"->"+cAliasAut+"_NIVAUT")
					cChaveNiv  := &(cAliasAut+"->"+cAliasAut+"_CHVNIV")  
					lAuditoria := &(cAliasAut+"->"+cAliasAut+"_AUDITO") == "1"
				    lRet       := &(cAliasAut+"->"+cAliasAut+"_STATUS") == "1" 
				    
				    BQZ->(DbSetOrder(1))
				    If !lRet .And. BQZ->(DbSeek(xFilial("BQZ")+cGuiaRef+BQV->BQV_SEQUEN))  
				    	While BQZ->(BQZ_FILIAL+BQZ_CODOPE+BQZ_ANOINT+BQZ_MESINT+BQZ_NUMINT+BQZ_SEQUEN) == BQZ->(BQZ_FILIAL)+cGuiaRef+BQV->BQV_SEQUEN .And. !BQZ->(Eof()) 
				    	 
							//Adiciona uma linha em branco para Criticas						
							If nSeqCri <> 1
								P09ABlank(aDadCri,aCabCri,aVetCri)
							Endif 
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQUEN",aCabCri)] := cSeqB4C
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODGLO",aCabCri)] := BQZ->BQZ_CODGLO
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_DESGLO",aCabCri)] := BQZ->BQZ_DESGLO
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODMOT",aCabCri)] := BQZ->BQZ_CODMOT
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_OBSMOT",aCabCri)] := BQZ->BQZ_OBSMOT
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_PARTIC",aCabCri)] := BQZ->BQZ_PARTIC
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_UNIMED",aCabCri)] := BQZ->BQZ_UNIMED
							aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQCRI",aCabCri)] := Strzero(nSeqCri,3)
							cNivAutCri :=  &(cAliasAut+"->"+cAliasAut+"_NIVCRI")
							
							nSeqCri++
							BQZ->(DbSkip())
				    	EndDo
				    EndIf	
				    
				    Exit
            	EndIf 
            	BQV->(DbSkip())
            EndDo
        EndIf
    Else //Busco itens pelo Sequen
		If BE2->(DbSeek(xFilial("BE2")+cGuiaRef+cSequen))   
			cNivAutCri := &(cAliasAut+"->"+cAliasAut+"_NIVAUT")
			cChaveNiv  := &(cAliasAut+"->"+cAliasAut+"_CHVNIV")  
			lAuditoria := &(cAliasAut+"->"+cAliasAut+"_AUDITO") == "1"            
		    lRet       := &(cAliasAut+"->"+cAliasAut+"_STATUS") == "1"
		EndIf

	
		If BEA->(DbSeek(xFilial("BEA")+cGuiaRef)) .And. BEG->(DbSeek(xFilial("BEG")+cGuiaRef+cSequen))
	
			While BEG->(BEG_FILIAL+BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN) == BEG->(BEG_FILIAL)+cGuiaRef+cSequen .And. !BEG->(Eof()) 
				lRet := .F. //Indica que o item foi negado
			 
				//Adiciona uma linha em branco para Criticas
				If nSeqCri <> 1
					P09ABlank(aDadCri,aCabCri,aVetCri)
				Endif 
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQUEN",aCabCri)] := cSeqB4C
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODGLO",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_CODGLO")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_DESGLO",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_DESGLO")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODMOT",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_CODMOT")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_OBSMOT",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_OBSMOT")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_PARTIC",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_PARTIC")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_UNIMED",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_UNIMED")
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQCRI",aCabCri)] := Strzero(nSeqCri,3)
				cNivAutCri :=  &(cAliasAut+"->"+cAliasAut+"_NIVCRI")

				nSeqCri++
				BEG->(DbSkip())
			EndDo     
		EndIf	
	EndIf
 
	//Adiciona uma linha em branco para Procedimentos
	If nSeqMov <> 1
		P09ABlank(aDadProc,aCabProc,aVetProc)
	Endif

	BR8->(DbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
           
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_SEQUEN",aCabProc)] := cSeqB4C
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CODPAD",aCabProc)] := cCodPad
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CODPRO",aCabProc)] := cCodPro
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DESPRO",aCabProc)] := BR8->BR8_DESCRI
	
	If(PLRETPOS(cAliasPro+"_OPCAO",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_OPCAO",aCabProc)]  := PlsPtuGet("TP_ORDEM",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)] := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_VLRUNT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VLRUNT",aCabProc)] := 0,nil)
	If(PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)] := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_VLRUNA",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VLRUNA",aCabProc)] := 0,nil)
	If(PLRETPOS(cAliasPro+"_REGANV",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_REGANV",aCabProc)] := PlsPtuGet("CD_ANVISA",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_REFMAF",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_REFMAF",aCabProc)] := PlsPtuGet("CD_REF_FAB",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_AUTFUN",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_AUTFUN",aCabProc)] := "",nil)
	If(PLRETPOS(cAliasPro+"_VIAADM",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VIAADM",aCabProc)] := PlsPtuGet("CD_VIA_ADM",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_FREQUE",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_FREQUE",aCabProc)] := PlsPtuGet("QT_FREQUEN",aItens[nI]),nil)		
	If(PLRETPOS(cAliasPro+"_DATPRO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DATPRO",aCabProc)] := dDataAt,nil)
	If(PLRETPOS(cAliasPro+"_IMGSTA",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_IMGSTA",aCabProc)] := If(lRet,"ENABLE","DISABLE"),nil)
	If(PLRETPOS(cAliasPro+"_STATUS",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_STATUS",aCabProc)] := If(lRet,"1","0"),nil)
	If(PLRETPOS(cAliasPro+"_AUDITO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_AUDITO",aCabProc)] := If(lAuditoria,'1','0'),nil)
	If(PLRETPOS(cAliasPro+"_SALDO",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_SALDO",aCabProc)]  := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_NIVEL",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVEL",aCabProc)]  := BR8->BR8_NIVEL,nil)
	If(PLRETPOS(cAliasPro+"_NIVAUT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVAUT",aCabProc)] := If(lRet,cNivAutCri,Space(03)),nil)
	If(PLRETPOS(cAliasPro+"_NIVCRI",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVCRI",aCabProc)] := If(!lRet,cNivAutCri,Space(03)),nil)
	If(PLRETPOS(cAliasPro+"_CHVNIV",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CHVNIV",aCabProc)] := cChaveNiv,nil) 
	If(PLRETPOS(cAliasPro+"_NRAOPE",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NRAOPE",aCabProc)] := BEA->BEA_NRAOPE,nil)
	If(PLRETPOS(cAliasPro+"_NRTROL",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NRTROL",aCabProc)] := BEA->BEA_NRTROL,nil)
	If(PLRETPOS(cAliasPro+"_COMUNI",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_COMUNI",aCabProc)] := "1",nil)   
	If PlsPtuGet("TP_ANEXO",aItens[1]) == "1" 
		If(PLRETPOS(cAliasPro+"_UNMED",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_UNMED",aCabProc)]   := cUnMedida ,nil)   
		If(PLRETPOS(cAliasPro+"_DOSTOT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DOSTOT",aCabProc)] := cTotDosag ,nil)
		If(PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)] := IIF(Val(cTotDosag)>0,Val(cTotDosag),nQtdPro),nil)				  
		If(PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)] := IIF(Val(cTotDosag)>0,Val(cTotDosag),nQtdPro),nil)
	EndIf
	nSeqMov++        
Next    

aadd(aDadB4A,{"B4A_AUDITO",IIF(lAuditoria,'1','0')})

PlsPtuLog("")
PlsPtuLog("***********************************")         
If lThread
	PlsPtuLog("Criacao de Guia de Anexos Clinico via Thread (MV_PLTHANE)") 
EndIf                             		   		 
PlsPtuLog("Gerando Guia de anexo para a autorização -> "+cGuiaRef)                                      		   		 
	
 
//Chama funcao para gravar a guia
aRetorno := PLSA09AGRV(3,PlsIntPad(),'B4C','B4A','BEG',aDadB4A,aCabProc,aDadProc,aVetProc,aCabCri,aDadCri,aVetCri,;
						   cTipGui,dDataBase,aRetAux[4],aRetAux[5],aChaveGen,.T.)
If aRetorno[1]
	PlsPtuLog("Guia de anexo criada -> "+aRetorno[2]+aRetorno[3]+aRetorno[4]+aRetorno[5])   
EndIf

If lThread
	PlsPtuLog("Tempo de processamento : "+ElapTime(cTmpPro,Time())+" (Inicio: "+cTmpPro+" Fim : "+Time()+" )")
EndIf	
   	                                                       
RestArea(aDadBA1)
 
Return()

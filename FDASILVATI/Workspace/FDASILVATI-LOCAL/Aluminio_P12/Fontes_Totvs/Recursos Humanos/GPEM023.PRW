#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

STATIC aEfd	 := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )
Static nOrdemMult	:= 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023  ³ Autor ³ Alessandro Santos                           ³ Data ³ 03/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - TAF                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023()                                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³03/02/2014³00000000808/2014³TIFBLF   ³Criacao da tela de monitoramento para inte ³±±
±±³             ³          ³                ³         ³gracoes com o TAF e geracao de Logs dos    ³±±
±±³             ³          ³                ³         ³processos.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³07/02/2014³00000000807/2014³TIFBLI   ³Carga dos dados de Rubrica no TAF          ³±±
±±³Glaucia M.   ³10/02/2014³00000000807/2014³TIFBLI   ³Ajustes carga Rubrica                      ³±±
±±³Glaucia M.   ³10/02/2014³00000000807/2014³TIFBLI   ³Ajustes na query de Rubrica                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³10/02/2014³00000000806/2014³TIFBLJ   ³Carga funcoes e cargo no TAF               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³10/02/2014³00000000808/2014³TIFBLF   ³Carga processos no TAF                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³17/02/2014³00000000808/2014³TIFBLF   ³Ajustes na carga de Rubricas e Adicionada  ³±±
±±³             ³          ³                ³         ³funcionalidade para impressao de inconsis  ³±±
±±³             ³          ³                ³         ³tencias.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³17/02/2014³00000000806/2014³TIFBLJ   ³Ajuste para correto fechamento de parentese³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³18/02/2014³00000000807/2014³TIFBLI   ³Adicionado tratamento de filial consolidada³±±
±±³             ³          ³                ³         ³ou descentralizada.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³19/02/2014³00000000806/2014³TIFBLJ   ³Ajuste para tratamento de carga consolidada³±±
±±³             ³          ³                ³         ³ou descentralizada - Cargos e salvar area  ³±±
±±³             ³          ³                ³         ³da CR9.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³19/02/2014³00000000807/2014³TIFBLI   ³Efetuadas corecoes de sintaxe para DBF.    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³20/02/2014³00000000808/2014³TIFBLF   ³Ajustes na carga de Processos e Adicionada ³±±
±±³             ³          ³                ³         ³funcionalidade para impressao de inconsis  ³±±
±±³             ³          ³                ³         ³tencias.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³20/02/2014³00000005264/2014³TIJIHH   ³Ajuste para tratamento de funcao consolida-³±±
±±³             ³          ³                ³         ³da ou descentralizada.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³21/02/2014³00000000819/2014³TIFBOX   ³Ajustes na carga de Lotacoes e Adicionada  ³±±
±±³             ³          ³                ³         ³funcionalidade para impressao de inconsis  ³±±
±±³             ³          ³                ³         ³tencias.                                   ³±±
±±³             ³          ³                ³         ³Ajuste de sintaxe - Carga Lotacoes         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³24/02/2014³00000005248/2014³TIJHTU   ³Ajustes na carga de Portuarios e Adicionada³±±
±±³             ³          ³                ³         ³funcionalidade para impressao de inconsis  ³±±
±±³             ³          ³                ³         ³tencias.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³28/02/2014³00000005243/2014³TIJHSC   ³Ajustes na carga de Estabelecimento/Obras e³±±
±±³             ³          ³                ³         ³adicionada funcionalidade para impressao de³±±
±±³             ³          ³                ³         ³inconsistencias.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³03/03/2014³00000000805/2014³TIFBLK   ³Ajustes na carga de Horarios, adicionada as³±±
±±³             ³          ³                ³         ³funcionalidade para impressao de inconsis- ³±±
±±³             ³          ³                ³         ³tencias e visualizacao dos horarios gerados³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³25/03/2014³00000000808/2014³TIFBLF   ³Ajustes na carga de Processos para exibir  ³±±
±±³             ³          ³                ³         ³corretamente as inconsistencias e as cargas³±±
±±³             ³          ³                ³         ³geradas.                                   ³±±
±±³             ³          ³                ³         ³Ajuste na carga de Tipo de Logradouro para ³±±
±±³             ³          ³                ³         ³carga de lotacoes.                         ³±±
±±³             ³          ³                ³         ³Adicionada validacao de campos Taf.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³23/03/2014³00000000807/2014³TIFBLI   ³Efetuadas correcoes para Carga de Rubricas ³±±
±±³             ³          ³                ³         ³Codigo Incidencia Controle Previdencia e   ³±±
±±³             ³          ³                ³         ³Codigo Incidencia IRRF.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³27/03/2014³00000008946/2014³TPCA16   ³Adicionada validacao de execucao do update ³±±
±±³             ³          ³                ³         ³242: eSocial 1.2 - Cadastros..             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³01/04/2014³00000000805/2014³TIFBLK   ³Ajustes na carga de Horarios para carregar ³±±
±±³             ³          ³                ³         ³corretamente todas as filiais que pertencem³±±
±±³             ³          ³                ³         ³ao grupo de filiais.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³02/04/2014³00000009431/2014³TPDBFN   ³Ajustes na carga de lotacao, obras e portu-³±±
±±³             ³          ³                ³         ³arios para apresentar corretamente as incon³±±
±±³             ³          ³                ³         ³sistencias.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³02/04/2014³00000000808/2014³TIFBLF   ³Ajustes na carga de Processos para exibir  ³±±
±±³             ³          ³                ³         ³corretamente as inconsistencias e as cargas³±±
±±³             ³          ³                ³         ³geradas - Campo Indicativo de decisao.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³02/03/2014³00000000807/2014³TIFBLI   ³Efetuadas correcoes para Carga de Rubricas ³±±
±±³             ³          ³                ³         ³Tipo do processo vinculado a verba.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³04/04/2014³00000000805/2014³TIFBLK   ³Ajuste na validacao da rotina e melhora de ³±±
±±³             ³          ³                ³         ³performance.                               ³±±
±±³             ³          ³                ³         ³Correcao carga horarios em DBF.            ³±±
±±³             ³          ³                ³         ³Ajuste na carga de CRL - Intervalos.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³08/04/2014³00000009920/2014³TPEEA4   ³Inclusao do item Cadastramento Inicial do  ³±±
±±³             ³          ³                ³         ³Trabalhador sem vinculo - S-2600.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S ³14/04/2014³00000011229/2014³TPGYQY   ³Ajustes para integracao de filiais descen- ³±±
±±³             ³          ³                ³         ³tralizada.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³10/04/2014³00000000820/2014³TIFBQ5   ³Inclusao do item Cadastramento Inicial do  ³±±
±±³             ³          ³                ³         ³Trabalhador com vinculo - S-2100.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³15/04/2014³00000000819/2014³TIFBOX   ³Ajustes para correta exibicao das informa- ³±±
±±³             ³          ³                ³         ³coes no relatorio de inconsistencias - Lota³±±
±±³             ³          ³                ³         ³cao.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³17/04/2014³00000000807/2014³TIFBLI   ³Efetuadas correcoes para Carga de Rubricas ³±±
±±³             ³          ³                ³         ³Processos e Horarios.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Alessandro S ³22/04/2014³00000012202/2014³TPIFV7   ³Adicionado tratamento para integracao GPE  ³±±
±±³             ³          ³                ³         ³com TAF atraves do parametro MV_INTTAF e   ³±±
±±³             ³          ³                ³         ³correta integracao de varas judiciais.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³17/04/2014³00000010204/2014³TPLEQK   ³Ajuste na tabela de pre-carga de horarios, ³±±
±±³             ³          ³                ³         ³passa a ser utilizada tabela RFN.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³12/05/2014³00000014090/2014³TPNA96   ³Alterada funcao fGp23Cons para Function    ³±±
±±³             ³          ³                ³         ³pois sera utilizada em outras rotinas.     ³±±
±±³             ³          ³                ³         ³Adicionados tratamentos para integrar infor³±±
±±³             ³          ³                ³         ³macoes de todas as filiais da empresa.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³23/05/2014³00000015573/2014³TPQRLM   ³Alterada funcao de criacao de tela para se-³±±
±±³             ³          ³                ³         ³lecao das cargas iniciais, removido o obje-³±±
±±³             ³          ³                ³         ³to tNewProcess e passa a ser utilizada tela³±±
±±³             ³          ³                ³         ³montada.                                   ³±±
±±³Glaucia M.   ³16/06/2014³00000016361/2014³TPSHQL   ³Ajustes nas cargas S-2100/S-2600, para     ³±±
±±³             ³          ³                ³         ³respeitar o preenchimento da nova tela de  ³±±
±±³             ³          ³                ³         ³perguntas. Ajuste na carga de estabelecimen³±±
±±³             ³          ³                ³         ³tos ao utilizar a tabela X14.              ³±±
±±³Glaucia M.   ³01/07/2014³00000000820/2014³TIFBQ5   ³Problema na carga em Oracle, pois select   ³±±
±±³             ³          ³                ³         ³SRA usava RA_OBSDEFI, e este foi removido. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³02/07/2014³00000015573/2014³TIFBOX   ³Removida validacao do campo Data de referen³±±
±±³             ³          ³                ³         ³cia pois causava problemas no markbrowse,  ³±±
±±³             ³          ³                ³         ³validacao sera no TudoOk, efetuados ajustes³±±
±±³             ³          ³                ³         ³nas dimensoes dos objetos.                 ³±±
±±³Alessandro S.³03/07/2014³00000015573/2014³TIFBOX   ³Alterada funcao para dimensionamento dos ob³±±
±±³             ³          ³                ³         ³jetos de tela.                             ³±±
±±³Glaucia M.   ³03/07/2014³00000000820/2014³TIFBQ5   ³Adequacao do conteudo do campo RFZ_INDPEM  ³±±
±±³             ³          ³                ³         ³para o TAF.                                ³±±
±±³Gustavo M.   ³11/07/2014³				³TPPKYF   ³Ajustes para o uso do processsamento pela  ³±±
±±³             ³          ³                ³         ³tela de inconsistencias(GPEM035)			  ³±±
±±³Alessandro S.³14/07/2014³00000016351/2014³TPSHOL   ³Adicionado envio de parametro na funcao    ³±±
±±³             ³          ³                ³         ³fGp23GrLog para diferenciar Log Gravacao e ³±±
±±³             ³          ³                ³         ³de erro.                                   ³±±
±±³Marcia Moura ³18/07/2014³				³TQAUEZ   ³Criacao da rotina para carregar Rubricas   ³±±
±±³Glaucia M.   ³21/07/2014³00000000819/2014³TIFBOX   ³Adequacao do conteudo do campo RFZ_INDPEM  ³±±
±±³Gustavo M.   ³22/07/2014³				³TPPKYF   ³Ajustes para levar apenas as opcoes que im ³±±
±±³             ³          ³                ³         ³primim incons ao GPEM035.				  ³±± 
±±³Glaucia M.   ³22/07/2014³00000018677/2014³TPWTSE   ³Ajustes funcao para uso no GPEM026         ³±±
±±³Glaucia M.   ³25/07/2014³00000015573/2014³TIFBOX   ³Correcao de error.log na inconsistencia do ³±±
±±³             ³          ³                ³         ³S-1060.                                    ³±±
±±³Glaucia M.   ³23/07/2014³00000011831/2014³TPHWPH   ³Alteracao contratual S-2620.               ³±± 
±±³Marcia M.    ³15/08/2014³00000015053/2014³TPPKYF   ³Consistencias: Corr. filtros de Func e C/C ³±± 
±±³             ³          ³                ³         ³e definicao do func pelo RA_CATFUNC        ³±± 
±±³Marcia Moura |22/09/2014|                |TIEXZD   ³Chamado que prepara programas para serem   ³±±
±±³             |          |                |         ³implantados em empresas piloto e inclusao  ³±±
±±³             |          |                |         ³de diversas melhorias como checagemde dados³±±
±±³             |          |                |         ³dados mais ampla, verificação de TSV com   ³±±
±±³             |          |                |         ³mais de um vinculo no TAF e verificacao se ³±±
±±³             |          |                |         ³foi realizada a pre carga de tabelas       ³±±
±±³             |          |                |         ³este chamado sobe junto com TQKTYA e TQKUB7³±±
±±³Marcia Moura |30/10/2015|                |TTHMWK   ³Integracao do registro S-1005 com o TAF    ³±±
±±³Marcia Moura |04/11/2015|                |TTHMWK   ³Erro no SSIm                               ³±±
±±³Marcia Moura |06/11/2015|                |TTHNB7   ³Integracao do registro S-1070 com o TAF    ³±±
±±³Marcia Moura |09/11/2015|                |TTHPT7   ³Integracao do registro S-1030 com o TAF    ³±±
±±³Marcia Moura |17/11/2015|                |TTHN03   ³Integracao do registro S-1020 com o TAF    ³±±
±±³Christiane V |17/11/2015|                |TTHNFM   ³Integracao do registro S-1010 com o TAF    ³±±
±±³Marcia Moura |19/11/2015|                |TTHNKK   ³Integracao do registro S-1050 com o TAF    ³±±
±±³Marcia Moura |01/12/2015|                |TTHNTA   ³Integracao do registro S-2100 com o TAF    ³±±
±±³Marcia Moura |01/06/2017|  DRHESOCP-315  |         ³Pacote para Atendimento                    ³±±
±±³Marcia Moura |11/07/2017|  DRHESOCP-590  |         ³Correções para a Carga Inicial             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEM023() 

Local aArea		 	:= GetArea()
Local aAreaCR9  	:= {}
Local oProcesso	 	:= Nil
Local oDlgEven		:= Nil
Local cAliasTRB		:= GetNextAlias()
Local cProcesso		:= ""
Local nOpcX			:= 0
Local dDataRef		:= SToD("  /  /    ")
Local aSizeTel		:= MsAdvSize(.F.) 
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
Local aArrayFil		:= {}
Local aCheck		:= {.F., .F., .F., .F., .F., .F.}
Local aProcesso		:= {OemToAnsi(STR0114), OemToAnsi(STR0115),OemToAnsi(STR0150) } //##"Cargas Inicias" ##"Rel. Inconsistencias" ##"Tab. Hr. eSocial"
Local bFecha		:= {||oDlgEven:End()}
Local bOK			:= {||IIF(fGp23TdOk(dDataRef, aCheck, aArrayFil, cAliasTRB, cProcesso), (oDlgEven:End(), nOpcX := 1), Nil)}
Local lIntTAF			:= SuperGetMv("MV_INTTAF",, "N") == "S"
Local oFWLayer		:= FWLayer():New()
Local aBotoes  	 	:= {}

Private cSituacao	:= ""
Private cFilDe		:= ""
Private cFilAte		:= ""
Private cMatDe		:= ""
Private cMatAte		:= ""
Private cNomeDe		:= ""
Private cNomeAte	:= ""
Private cCCDe		:= ""
Private cCCAte		:= ""

//Faz o calculo automatico de dimensoes dos objetos visuais 
AAdd(aObjects,{100, 075, .T., .T.}) 
AAdd(aObjects,{100, 125, .T., .T.})
aInfo   := {aSizeTel[1], aSizeTel[2], aSizeTel[3], aSizeTel[4], 3, 3}
aPosObj := MsObjSize(aInfo, aObjects, .T.)


AjustaSx1()

Do Case
	Case !lIntTaf		//Parametro mv_inttaf deve estar igual a S, para utilizacao de funcoes do TAF
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0161), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
	Case !aEfd[4] //Valida versoes 2.2
		MsgStop(OemToAnsi(STR0076)+".", OemToAnsi(STR0036)) //##"Sua base de dados não foi compatibilizada para a criação dos campos do eSocial, leiaute 2.1. Execute o compatibilizador 287"##"Atencao" 	 		
	OtherWise
		Pergunte("GPEM023", .F.)
		cFilDe		:= MV_PAR01
		cFilAte	:= MV_PAR02
		cCCDe		:= MV_PAR03
		cCCAte		:= MV_PAR04		
		cMatDe		:= MV_PAR05
		cMatAte	:= MV_PAR06
		cNomeDe	:= MV_PAR07
		cNomeAte	:= MV_PAR08		
		cSituacao 	:= MV_PAR09
		
		aAreaCR9 := CR9->(GetArea())
		
		//Atualiza help
		fGp23Help()
				 																								
		//Dialog eventos periodicos		 		
		DEFINE MSDIALOG oDlgEven FROM aSizeTel[7], 0 TO aSizeTel[6], aSizeTel[5] TITLE STR0002 OF oMainWnd PIXEL //##"Monitoramento Envio de Eventos - TAF" 				
		
		//Get competencia 
		TSay():New(aPosObj[1, 1], aPosObj[1, 2] + 5, {|| OemToAnsi(STR0116)}, oDlgEven,,, .F., .F., .F., .T., CLR_BLUE,, 60, 10, .F., .F., .F., .F., .F.) //#"Data de Referência" 
		TGet():New(aPosObj[1, 1] + 12, aPosObj[1, 2] + 5, {|u| If(PCount() == 0, dDataRef , dDataRef := u)}, oDlgEven, 45, 10,,,,,,,, .T.,,,,,,, .F.,,, "dDataRef")
			
		//Combo processamento
		TSay():New(aPosObj[1, 1], aPosObj[1, 2] + 100, {|| OemToAnsi(STR0117)}, oDlgEven,,, .F., .F., .F., .T., CLR_BLUE,, 60, 10, .F., .F., .F., .F., .F.) //#"Processamento"
		oProcesso := TComboBox():New(aPosObj[1, 1] + 12, aPosObj[1, 2] + 100, {|u| If(Pcount() > 0, cProcesso := u, cProcesso)}, aProcesso, 60, 10, oDlgEven,,,, CLR_BLUE,, .T.,,,,,,,,,)
		
		//Get Regrava dados 
		
		//Checkbox folha de pagamento
		fGp23ChBx(oDlgEven, aPosObj, aCheck)				
		
		//Criacao do markbrowse
		fGp23MkBr(oDlgEven, aPosObj, cAliasTRB)		
		
		//Inserção dos botões na Enchoicebar
		aAdd( aBotoes, { 'CPARAM',  { || fSisParam(aCheck) }, STR0147, STR0147 } )// 'Parâmetros S-2100'
		//aAdd( aBotoes, { 'CFILTRO', { || fFiltUsua(aCheck) }, STR0148, STR0148 } )// 'Filtros S-2100'
			
		ACTIVATE MSDIALOG oDlgEven CENTERED ON INIT EnchoiceBar(oDlgEven, bOK ,bFecha, , aBotoes )
		
		RestArea(aAreaCR9)				 
EndCase	

//Fecha arquivo temporario de trabalho
If Select(cAliasTRB) > 0
	(cAliasTRB)->(dbCloseArea())
EndIf

//Se opcao Confirma e validado efetua as integracoes com TAF
If nOpcX == 1
	If aCheck[6]
		if empty(cFilAte) .and. empty(cMatAte)
			Aviso(OemToAnsi(STR0036), OemToAnsi(STR0162), {OemToAnsi(STR0059)}) //"Atencao"##"Opção disponível apenas quando selecionada a carga inicial do evento S-2100."##"Ok"
			Return()
		Endif
	Endif

	Processa({|lEnd| fGp23Pro(aArrayFil, aCheck, dDataRef, cProcesso,,)}, OemToAnsi(STR0001)) //##"Envio de Eventos - TAF"
EndIf

RestArea(aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGp23ChBx³ Autor ³ Alessandro Santos     ³ Data ³ 22/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a criacao dos objetos TCheckBox                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlgEven - Tela onde serao criados os objetos              ³±±
±±³          ³ aPosObj  - Dimensoes da tela                               ³±±
±±³          ³ aCheck   - Array para controle de selecao dos eventos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fGp23ChBx(oDlgEven, aPosObj, aCheck)

Local oGroup, oCheck1, oCheck2, oCheck3, oCheck4, oCheck5, oCheck6,  oCheckAll
Local lChkAll := .F.
 
//Grupo financeiro/faturamento
oGroup := TGROUP():New(aPosObj[1, 1] + 30, aPosObj[1, 2] + 5, aPosObj[1, 3]+17, aPosObj[1, 4], OemToAnsi(STR0124), oDlgEven, CLR_BLUE,, .T.) //#"Eventos"
//CheckBoxes 
//Lado esquerdo da tela
oCheck1 := TCheckBox():New(aPosObj[1, 1] + 45, aPosObj[1, 2] + 10, OemtoAnsi(STR0017)+" "+OemtoAnsi(STR0025), {|| aCheck[1]}, oGroup, 250, 10,, {|| aCheck[1] := !aCheck[1]},,,,,, .T.,,,) 	//##"S-1005"##"Estabelecimentos/Obras"
oCheck2 := TCheckBox():New(aPosObj[1, 1] + 57, aPosObj[1, 2] + 10, OemtoAnsi(STR0012)+" "+OemtoAnsi(STR0020), {|| aCheck[2]}, oGroup, 250, 10,, {|| aCheck[2] := !aCheck[2]},,,,,, .T.,,,) 	//##"S-1010"##"Rubricas" 		
oCheck3 := TCheckBox():New(aPosObj[1, 1] + 69, aPosObj[1, 2] + 10, OemtoAnsi(STR0013)+" "+OemtoAnsi(STR0021), {|| aCheck[3]}, oGroup, 250, 10,, {|| aCheck[3] := !aCheck[3]},,,,,, .T.,,,) 	//##"S-1020"##"Lotações Tributárias"



//Lado direito da tela
oCheck4 := TCheckBox():New(aPosObj[1, 1] + 45, aPosObj[1, 4] /4 + 10, OemtoAnsi(STR0014)+" "+OemtoAnsi(STR0022), {|| aCheck[4]}, oGroup, 250, 10,, {|| aCheck[4] := !aCheck[4]},,,,,, .T.,,,) 	//##"S-1030"##"Cargos"		
oCheck5 := TCheckBox():New(aPosObj[1, 1] + 57, aPosObj[1, 4] / 4 + 10, OemtoAnsi(STR0016)+" "+OemtoAnsi(STR0024), {|| aCheck[5]}, oGroup, 250, 10,,{|| aCheck[5] := !aCheck[5]},,,,,, .T.,,,) 	//##"S-1050"##"Horários/Turnos de Trabalho"
oCheck6 := TCheckBox():New(aPosObj[1, 1] + 69, aPosObj[1, 4] / 4 + 10, OemtoAnsi(STR0118)+" "+OemtoAnsi(STR0066), {|| aCheck[6]}, oGroup, 250, 10,,{|| aCheck[6] := !aCheck[6]},,,,,, .T.,,,) 	//##"S-2100"##"Cadastramento Inicial do Vinculo"	

//Todos os eventos
oCheckAll := TCheckBox():New(aPosObj[1, 3] + 3, aPosObj[1, 2] + 10, OemtoAnsi(STR0127), {|| lChkAll}, oGroup, 250, 10,, {|| fGp23ChAll(@lChkAll, aCheck, oCheck1, oCheck2, oCheck3, oCheck4,;
																																			oCheck5, oCheck6)},,,,,,,, .T.,,,) 	//##"Todos os eventos"

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGp34MkBr³ Autor ³ Alessandro Santos     ³ Data ³ 17/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a criacao do MarkBrowse com informacoes das filiais³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlgEven  - Tela onde serao criados os objetos             ³±±
±±³          ³ aPosObj   - Dimensoes da tela                              ³±±
±±³          ³ cAliasTRB - Alias do arquivo temporario                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fGp23MkBr(oDlgEven, aPosObj, cAliasTRB)   

Local oMarkFil		:= Nil
Local oChkAll		:= Nil
Local cArq 			:= ""
Local cQryWhere 	:= ""
Local nPos			:= 0
Local aArea		 	:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aAreaC1E    	:= C1E->(GetArea())
Local cAliasC1E  	:= GetNextAlias()
Local oView 		:= FWViewActive()	
Local aStru   		:= {}
Local aCpoBro 		:= {}
Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local lInverte  	:= .F.
Local lContinua		:= .T.
Local lChkAll 		:= .F.
Local cMark   		:= GetMark()

Private cCadastro 	:= OemToAnsi(STR0120) //##"Filiais"
Private aRotina	:= {}

//Estrutura da tabela temporaria
Aadd(aStru, {"OK"		, "C", 2						, 0})
Aadd(aStru, {"FILTAF"	, "C", TamSx3("C1E_FILTAF")[1]	, 0})
Aadd(aStru, {"NOME"  	, "C", 100						, 0})
Aadd(aStru, {"CNPJ"  	, "C", TamSx3("CTT_CEI")[1]  	, 0})
Aadd(aStru, {"DTINI" 	, "C", TamSx3("C1E_DTINI")[1]	, 0})
Aadd(aStru, {"DTFIN" 	, "C", TamSx3("C1E_DTFIN")[1]	, 0})

cArq := Criatrab(aStru, .T.)
DbUseArea(.T.,, cArq, cAliasTRB)

//Busca informacoes C1E - Complemento empresas	
#IFDEF TOP
	If !ExeInAs400()
		cQryWhere := "%C1E_ATIVO = '1'%"
		
		//Query para buscar informacoes de processos e varas		
		BeginSql alias cAliasC1E
			SELECT 
				C1E_FILTAF, C1E_NOME, C1E_DTINI, C1E_DTFIN 				
			FROM 
				%table:C1E% C1E									
			WHERE
				%exp:cQryWhere% AND C1E.%notDel% 												   			
		EndSql				
	EndIf
#ELSE
	cAliasC1E := "C1E"	
#ENDIF

//Posiciona no inicio do arquivo
dbSelectArea(cAliasC1E)
(cAliasC1E)->(dbGoTop())

While (cAliasC1E)->(!EOF())
	lContinua := .T.	
	
	//Validacao DBF
	#IFNDEF TOP
		If (cAliasC1E)->C1E_ATIVO <> "1"
			lContinua := .F.
		EndIf	
	#ENDIF
	
	//Busca CNPJ
	nPos := aScan(aSM0, {|x| x[1] == cEmpAnt .AND. AllTrim(x[2]) == AllTrim((cAliasC1E)->C1E_FILTAF)})  
	
	//Alimentando a tabela 
	RecLock(cAliasTRB, .T.)
		(cAliasTRB)->FILTAF	:= (cAliasC1E)->C1E_FILTAF
		(cAliasTRB)->NOME  	:= (cAliasC1E)->C1E_NOME
		(cAliasTRB)->CNPJ 	:= IIF(nPos > 0, aSM0[nPos, 18], "")
		(cAliasTRB)->DTINI 	:= (cAliasC1E)->C1E_DTINI		
		(cAliasTRB)->DTFIN 	:= (cAliasC1E)->C1E_DTFIN	
	(cAliasTRB)->(MsUnlock()) 
	
	(cAliasC1E)->(dbSkip())
EndDo

//Definindo a visualização das informacoes
aCpoBro	:= {{"OK"		,, " "   				, "@!"},;				
			{"FILTAF"	,, "Filial"				, "@!"},;			
			{"NOME"		,, "Nome"				, "@!"},; 
			{"CNPJ"		,, "Cnpj"				, "@R 99.999.999/9999-99"},;
			{"DTINI"	,, "Dt. Ini. Validade"	, "@!"},;
			{"DTFIN"	,, "Dt. Fin. Validade"	, "@!"}}
				
//Posicionando no inicio da tabela temporaria
(cAliasTRB)->(dbGoTop())

//Filiais
TSay():New(aPosObj[2, 1] + 15, aPosObj[2, 2] + 5, {|| OemToAnsi(STR0120)}, oDlgEven,,, .F., .F., .F., .T., CLR_BLUE,, 45, 10, .F., .F., .F., .F., .F.) //#"Filiais"

//Criacao do markbrowse
oMarkFil := MsSelect():New(cAliasTRB, "OK", "", aCpoBro, @lInverte, @cMark, {aPosObj[2, 1] + 25, aPosObj[2, 2] + 8, aPosObj[2, 3] - 20, aPosObj[2, 4]},,,,,{})
oMarkFil:bMark := {|| fGp23AlSe(cAliasTRB, cMark, oMarkFil, 1, .F.)}	

oCheckAll := TCheckBox():New(aPosObj[2, 3] - 20, aPosObj[2, 2] + 10, OemtoAnsi(STR0128), {|| lChkAll}, oDlgEven, 250, 10,,{|| (lChkAll := !lChkAll, fGp23AlSe(cAliasTRB, cMark, oMarkFil, 2, lChkAll))},,,,,, .T.,,,) 	//##"Todas as filiais"
		
#IFDEF TOP
	(cAliasC1E)->(DbCloseArea())
#ENDIF

RestArea(aAreaSM0)
RestArea(aAreaC1E)
RestArea(aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGp23AlSe³ Autor ³ Alessandro Santos     ³ Data ³ 17/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tratamento para mudanca de selecao do MsSelect das filiais ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB - Alias Utilizado para montar o MsSelect         ³±±
±±³          ³ cMark     - Variavel de controle de selecao                ³±±
±±³          ³ oMarkFil  - Objeto do markbrowse                           ³±±
±±³          ³ nOpc  	 - Marcar 1 ou todas filiais no markbrowse        ³±±
±±³          ³ lChkAll   - Opcao marcar/desmarcar para todas as filiais   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
 Static Function fGp23AlSe(cAliasTRB, cMark, oMarkFil, nOpc, lChkAll)
							 
Local aArea	 := GetArea()

//Seleciona 1 opcao no markbrowse
If nOpc == 1 
	RecLock(cAliasTRB, .F.)
	 	
	If Marked("OK")	
		(cAliasTRB)->OK := cMark
	Else	
		(cAliasTRB)->OK := "" 	
	EndIf             
	
	(cAliasTRB)->(MsUnlock())
Else //Seleciona todas opcoes no markbrowse
	//Posiciona no inicio do arquivo
	(cAliasTRB)->(dbGoTop())
				
	While (cAliasTRB)->(!EOF())														
		RecLock(cAliasTRB, .F.)	
			(cAliasTRB)->OK := IIF(lChkAll, cMark, "")	 								
		(cAliasTRB)->(MsUnlock())
		
		(cAliasTRB)->(dbSkip())
	EndDo
	
	//Reposiciona no inicio do arquivo
	(cAliasTRB)->(dbGoTop())
EndIf
 
//Atualiza o MsSelect
oMarkFil:oBrowse:Refresh()

RestArea(aArea)
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp23ChAll ³ Autor ³ Alessandro Santos     ³ Data ³ 26/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/Desmarca todos os eventos para integracao com TAF      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lChkAll - Controla se marca ou desmarca                      ³±±
±±³          ³ aCheck  - Array com os eventos                               ³±±
±±³          ³ oCheck1 - Objeto do evento 1                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 2                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 3                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 4                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 5                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 6                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 7                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 8                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 9                                 ³±±
±±³          ³ oCheck1 - Objeto do evento 10                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fGp23ChAll(lChkAll, aCheck, oCheck1, oCheck2, oCheck3, oCheck4, oCheck5,;
							oCheck6)

//Atualiza check evento atual
lChkAll := !lChkAll

//Atualiza checks de todos os eventos
aCheck[1] := lChkAll
aCheck[2] := lChkAll
aCheck[3] := lChkAll
aCheck[4] := lChkAll
aCheck[5] := lChkAll
aCheck[6] := lChkAll

//Atualiza objetos
oCheck1:Refresh()
oCheck2:Refresh()
oCheck3:Refresh()
oCheck4:Refresh()
oCheck5:Refresh()
oCheck6:Refresh()

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp23TdOk  ³ Autor ³ Alessandro Santos     ³ Data ³ 17/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo aos eventuais eSocial.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCompete  - Competencia para geracao dos eventos             ³±±
±±³          ³ cPerIni   - Periodo inicial                                  ³±±
±±³          ³ cPerFim   - Periodo final                                    ³±±
±±³          ³ aCheck    - Array para controle de selecao dos eventos       ³±±
±±³          ³ aArrayFil - Array para armazenar as filiais selecionadas     ³±±
±±³          ³ cAliasTRB - Alias do arquivo temporario                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet = .T. ou .F.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function fGp23TdOk(dDataRef, aCheck, aArrayFil, cAliasTRB, cProcesso)

Local aArea			:= GetArea()
Local nI			:= 0
Local lRet 			:= .T.
Local aCheckAux 	:= aClone(aCheck) //Salva itens selecionados

//Limpa array
aArrayFil := {}

//Validacoes da rotina
Do Case
	Case Empty(dDataRef)  //Vaida data inicial
		MsgStop(OemToAnsi(STR0121)) //##"Necessário preencher a data inicial"
		lRet := .F.	
	Case aScan(aCheck, {|x| x}) == 0 //Valida eventos 
		MsgStop(OemToAnsi(STR0122)) //##"Necessário selecionar um evento"
		lRet := .F.
	Case cProcesso == STR0074 .AND. !aCheck[5] //##"Tab. Hr. eSocial" 	
		MsgStop(OemToAnsi(STR0063)) //##"Para opção verificar horários deve-se selecionar o evento H-S-1050 Horários/Turnos de Trabalho"
		lRet := .F.
	OtherWise						
		If lRet
			//Adiciona filiais selecionadas
			(cAliasTRB)->(dbGoTop())
			
			While (cAliasTRB)->(!EOF())
				If !Empty((cAliasTRB)->OK) 
					aAdd(aArrayFil, Padr((cAliasTRB)->FILTAF, FWSIZEFILIAL()))
				EndIf
			
				(cAliasTRB)->(dbSkip())	
			EndDo 
			
			//Valida filiais 
			If Len(aArrayFil) == 0
				(cAliasTRB)->(dbGoTop())	
				MsgStop(OemToAnsi(STR0123)) //##"Necessário selecionar uma filial"
				lRet := .F.
			EndIf
		EndIf		 
EndCase

//Restaura itens selecionados
aCheck := aClone(aCheckAux)

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp23Help  ³ Autor ³ Alessandro Santos     ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Adiciona helps nos campos criados por TGet.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fGp23Help()

Local aArea		:= GetArea()
Local cKey  	:= ""
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//Help competencia
cKey := "DDATAREF"

AAdd(aHelpPor, "Informe a data de referência, que")
AAdd(aHelpPor, "será considerada como data inicial")
AAdd(aHelpPor, "na carga TAF da(s) tabela(s)")
AAdd(aHelpPor, "selecionadas. Esta data não é")
AAdd(aHelpPor, "válida para S-2100 e S-2600.")
AAdd(aHelpPor, "Uso eSocial.")
AAdd(aHelpEng, "Informe a data de referência, que")
AAdd(aHelpEng, "será considerada como data inicial")
AAdd(aHelpEng, "na carga TAF da(s) tabela(s)")
AAdd(aHelpEng, "selecionadas. Esta data não é")
AAdd(aHelpEng, "válida para S-2100 e S-2600.")
AAdd(aHelpEng, "Uso eSocial.")
AAdd(aHelpSpa, "Informe a data de referência, que")
AAdd(aHelpSpa, "será considerada como data inicial")
AAdd(aHelpSpa, "na carga TAF da(s) tabela(s)")
AAdd(aHelpSpa, "selecionadas. Esta data não é")
AAdd(aHelpSpa, "válida para S-2100 e S-2600.")
AAdd(aHelpSpa, "Uso eSocial.")									

PutHelp("P" + cKey, aHelpPor, aHelpEng, aHelpSpa, .F.)

RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp23GrLog ³ Autor ³ Alessandro Santos     ³ Data ³ 22/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua as gavacoes dos logs ocorridos nas cargas dos eventos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFilEnv  - Filial de envio do evento                         ³±±
±±³          ³ cEvento  - Evento que gerou o log                            ³±±
±±³          ³ cMsgLog  - Mensagem de log                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function fGp23GrLog(cFilEnv, cEvento, cMsgLog, cTpLog)

Local aArea		:= GetArea()

//Efetua a gravacao do log
RecLock("RFU", .T.)
	RFU->RFU_FILIAL := cFilEnv
	RFU->RFU_FUNNAM := FunName()
	RFU->RFU_EVENTO := cEvento
	RFU->RFU_USERID := __cUserId
	RFU->RFU_DATA	:= dDataBase
	RFU->RFU_TIME	:= Time()
	RFU->RFU_LOG 	:= cMsgLog
	RFU->RFU_SOLUCA := ""
	RFU->RFU_TPLOG	:= cTpLog  	
RFU->(MsUnlock())

RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Pro  ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Executas a integracao dos Processos de Integracao com TAF e ³±±
±±³          ³as geracoes de logs.                                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Pro()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fGp23Pro(aArrayFil, aCheck, dDataRef, cProcesso, lImprime,nChamada)

Local aArea			:= GetArea()
Local cPerg1	 	:= If(Type("cPerg")=="C",cPerg,"GPEM023")
Local nI			:= 0
Local aDados		:= {}
Local aTitle		:= {}
Local aFilInTaf		:= {}

Local dDataRef 	:= IF(cPerg1 == 'GPEM023',dDataRef,dDataBase) //Data de Referencia 
Local nOpca     := IF(cPerg1 == 'GPEM023',IIF(cProcesso == STR0114, 1, IIF(cProcesso == STR0115, 2, 3)),2) //Opcao de Processamento
Local cMesAno 	:= STRZERO(MONTH(dDataRef), 2) + STRZERO(YEAR(dDataRef), 4)

Private aLogProc	:= {}

Default lImprime:= .F.        

if cProcesso == STR0150 .and. cPerg1 == 'GPEM023'
	nOpca := 3 // exclusao
Endif

//Adiciona titulo para Log
Aadd(aTitle, OemToAnsi(STR0002)) //##"Monitoramento Envio de Eventos - TAF" 

//Busca grupos de filiais para envio
fGp23Cons(aFilInTaf, aArrayFil)	

//Efetua cargas iniciais para todas as filiais
For nI := 1 To Len(aFilInTaf)

	if nOpca == 3
		fExclusao(aCheck,aFilInTaf[nI,2])
	Else
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-1005 - Estabelecimentos/Obras ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[1]
			If !IsInCallStack('GPEM035')
				fObraX14(cMesAno,nOpcA,@aLogProc,@aDados, aFilInTaf[nI],dDataRef)
				fObraCTT(cMesAno,nOpcA,@aLogProc,@aDados, aFilInTaf[nI],dDataRef)
			Else
				fObraCTT(cMesAno,nOpcA,@aLogProc,@aDados, aFilInTaf[nI],dDataRef)
			Endif
		EndIf
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-1010 - Rubricas ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[2]
			fCargRubr(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
		EndIf
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-1020 - Lotacoes/Departamentos ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[3]
			fCargLota(cMesAno,nOpcA,@aLogProc,@aDados, aFilInTaf[nI])
		EndIf
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-1030 - Cargos ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[4] 
			fCargFunc(cMesAno,nOpcA,@aLogProc,@aDados, aFilInTaf[nI])
		EndIf
		
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-1050 - Horarios/Turnos de Trabalho ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[5] 
			fCargHorar(cMesAno, nOpcA, @aLogProc, @aDados, aFilInTaf[nI],aFilInTaf,nI)
		EndIf


		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ S-2100 - Cadastramento Inicial do Vinculo ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aCheck[6]
			fCargVI(nOpcA, @aLogProc, dDataRef, @aDados, aFilInTaf,nI)
		Endif
	Endif
	
Next nI


 
If nOpcA == 1 //Verifica se exibe mensagem sem carga a serem efetuadas
	If Len(aDados) > 0
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Apresenta com Log de carga ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		fMakeLog({aDados}, aTitle, Nil, Nil, cPerg1, OemToAnsi(STR0047), "M", "P",, .F.) //"Log de Ocorrencias - Cargas TAF"
	Else
		MsgAlert(OemToAnsi(STR0071)) //##"Não existem informações para serem carregadas"
	EndIf
ElseIf nOpcA == 2  //Imprimir Inconsistencias
	If Len(aLogProc) > 0
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
		³ Apresenta com Log de erros ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If cPerg1 == 'GPEM023'
			fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg1, OemToAnsi(STR0047), "M", "P",, .F.) //"Log de Ocorrencias - Cargas TAF"
		Else
			If lImprime
				fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg1, OemToAnsi(STR0047), "M", "P",, .F.)
			Else
				fTrataLog(aLogProc)
			Endif
		Endif
	Else
		MsgAlert(OemToAnsi(STR0070)) //##"Não existem informações para serem impressas"
	EndIf
EndIf

RestArea(aArea)	

Return()



/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Cons ³ Autor ³ Alessandro Santos     ³ Data ³14/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao se filial para envio ao TAF e consolidada ou    ³±± 
±±³          ³descentralizada.                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Cons()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ aFilSM0 - Array que recebera as informacoes das filiais.   ³±±
±±³          ³ aComplEmp = Array contendo os complementos de empresas que ³±± 
±±³          ³ serao consideradas, se nao for passado serao consideradas  ³±±
±±³          ³ todas.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fGp23Cons(aFilSM0, aComplEmp)

Local cFilSM0  := ""  
Local aFilCon:= {}
Local nI      	:= 0
Local nPos    	:= 0
Local aIncons  := {}  
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea())
Local aSM0    	:= FWLoadSM0(.T.,,.T.) 

Default aFilSM0 	:= {}
Default aComplEmp 	:= {}


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Posicoes do Array aFilSM0:	               	 	   	³
³                                              			³
³ 1 - .T. (Consolidado) - .F. (Descentralizado)			³
³ 2 - Filial centralizadora								³
³ 3 - Array contendo as filiais que compoem o grupo		³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
	
	For nI := 1 To Len(aSM0)
		If aSM0[nI, 1] == cEmpAnt //Verifica filiais da empresa corrente
			//cFilSM0 :=  ALLTRIM(aSM0[nI, 1])+ALLTRIM(aSM0[nI, 2])
			cFilSM0 := fTafGetFil(aSM0[nI, 1]+aSM0[nI, 2], aIncons)
			
			//Valida complementos de empresas enviados ou todos se carga inicial		
			If !Empty(cFilSM0) .AND. (aScan(aComplEmp,{|X| X == cFilSM0}) > 0 .OR. Len(aComplEmp) == 0)
				//Adiciona filiais
				nPos := aScan(aFilSM0,{|X| X[2] == cFilSM0})
				
				If nPos > 0				
					Aadd(aFilSM0[nPos][3], aSM0[nI, 2])
				Else
					aAdd(aFilSM0, {.T., cFilSM0, {aSM0[nI, 2]}})
				EndIf
			EndIf			
		EndIf
	Next nI
	
	//Verificacao Consolidada/Descentralizada	
	For nI := 1 To Len(aFilSM0)
		//Se apenas 1 registro, descentralizada
		If Len(aFilSM0[nI, 3]) == 1 
			aFilSM0[nI, 1] := .F.		
		EndIf	
	Next nI
	
	RestArea(aAreaSM0) 
	RestArea(aArea)

Return()


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Comp	³ Autor ³ Alessandro Santos     ³ Data ³05/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao do compartilhamento das tabelas SPA e SR6 para  ³±± 
±±³          ³cargas de horarios.                                         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Comp()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ cFilSPA: Filial da SPA - cFilSR6: Filial da SR6            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23Comp(cFilSPA, cFilSR6)

Local lRet 			:= .T.
Local nTamLayEmp 	:= Len(FWCompany()) //Tamanho empresa
Local nTamLayUO	  	:= Len(FWUnitBusiness()) //Tamanho Unidade Organizacional
Local aArea 		:= GetArea()

//Tratamentos para compartilhamentos SPA e SR6
If FWModeAccess("SPA", 1) == "C" .AND. FWModeAccess("SPA", 2) == "C" .AND. FWModeAccess("SPA", 3) == "C" //SPA compartilhada nao trata
	lRet := .T.
ElseIf FWModeAccess("SR6", 1) == "C" .AND. FWModeAccess("SR6", 2) == "C" .AND. FWModeAccess("SR6", 3) == "C" //SR6 compartilhada nao trata
	lRet := .T.
Else 
	Do Case
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "C" .AND. FWModeAccess("SPA", 3) == "C" //SPA com Empresa exclusiva
			If FWModeAccess("SR6", 1) == "E" //Tratamento empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf									
			EndIf
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "E" .AND. FWModeAccess("SPA", 3) == "C" //SPA com UO exclusiva
			If FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "C" //Tratamento Empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" //Tratamento Empresa e UO
				If Substr(cFilSPA, 1, nTamLayEmp + nTamLayUO) <> Substr(cFilSR6, 1, nTamLayEmp + nTamLayUO)
					lRet := .F.
				EndIf
			EndIf						
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "E" .AND. FWModeAccess("SPA", 3) == "E" //SPA totalmente exclusiva
			If FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "C" .And. FWModeAccess("SR6", 3) == "C" //Tratamento Empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" .And. FWModeAccess("SR6", 3) == "C" //Tratamento Empresa e UO
				If Substr(cFilSPA, 1, nTamLayEmp + nTamLayUO) <> Substr(cFilSR6, 1, nTamLayEmp + nTamLayUO)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" .And. FWModeAccess("SR6", 3) == "E" //Tratamento Empresa, UO e Filial
				If cFilSPA <> cFilSR6
					lRet := .F.
				EndIf
			EndIf
	EndCase
EndIf

RestArea(aArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fSisParam   ºAutor  ³Christiane Vieira   º Data ³  11/09/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Habilita a seleção dos filtros de sistema para a carga do  º±±
±±º          ³ evento S-2100.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fSisParam(aCheck)
Local lPode := fAtendeOpc(aCheck)

	If !lPode
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0149), {OemToAnsi(STR0059)}) //"Atencao"##"Opção disponível apenas quando selecionada a carga inicial do evento S-2100."##"Ok"
		Return
	Endif
	
	Pergunte("GPEM023",.T.)

	cFilDe		:= MV_PAR01
	cFilAte	:= MV_PAR02
	cCCDe		:= MV_PAR03
	cCCAte		:= MV_PAR04		
	cMatDe		:= MV_PAR05
	cMatAte	:= MV_PAR06
	cNomeDe	:= MV_PAR07
	cNomeAte	:= MV_PAR08		
	cSituacao 	:= MV_PAR09
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fFiltUsua   ºAutor  ³Christiane Vieira   º Data ³  11/09/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Disponibiliza a opção de criação de filtros de usuário.    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFiltUsua(aCheck)
Local lPode := fAtendeOpc(aCheck)

Private cSraFilter	:= ""
Private aRetFiltro	:= {}
Private aFilterExp	:= {} 

	If !lPode
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0149), {OemToAnsi(STR0059)}) //"Atencao"##"Opção disponível apenas quando selecionada a carga inicial do evento S-2100."##"Ok"
		Return
	Endif
	
	/* Retorne os Filtros que contenham os Alias Abaixo */
	aAdd( aFilterExp , { "FILTRO_ALS" , "SRA"     	, .T. , ".or." } )
	aAdd( aFilterExp , { "FILTRO_ALS" , "SRG"     	, NIL , NIL    } )
	/* Que Estejam Definidos para a Função */
	aAdd( aFilterExp , { "FILTRO_PRG" , FunName() 	, NIL , NIL    } )
	
	aRetFiltro := FilterBuildExpr( aFilterExp )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtendeOpc  ºAutor  ³Christiane Vieira   º Data ³  11/09/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se foi selecionada a opção de carga inicial e se oº±±
±±º          ³ evento S-2100 está selecionado.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- GPEM026                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAtendeOpc(aCheck)
Local lRet := .T.

If !aCheck[6]
	lRet := .F.
Endif
Return (lRet)

 



//---------------------------------------------------------------------
/*/{Protheus.doc} GrvArqTxt

Grava arquivo texto

@Author	Anderson Costa 
@Since		22/07/2015
@Version	1.0

/*/
//---------------------------------------------------------------------
Function GrvTxtArq(cTexto)

Local nHandle		:= 0
Local cFile		:= ""
Local cFileTxt	:= ""
Local cStartPath	:= GetSrvProfString( "StartPath" , "" )

//Tratamento para Linux onde a barra eh invertida
If GetRemoteType() == 2
	If !Empty( cStartPath ) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "/" )
		cStartPath +=	"/"
	EndIf
Else
	If !Empty(cStartPath) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "\" )
		cStartPath +=	"\"
	EndIf
EndIf

cFile    := AllTrim("TAF_Diagnostico_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + ".txt"
cFileTxt := cStartPath + cFile

nHandle := MsFCreate(cFileTxt)

If nHandle < 0
	Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cFile + "." + "Erro: " + cValToChar( FError() ),{"Ok"},3)
Else
	WrtStrTxt(nHandle,cTexto)
//	Aviso("Geração de Arquivo Texto","Arquivo: " + cFile + " gerado com sucesso no Diretório: " + cStartPath + ".",{"Ok"},3)
EndIf

FClose(nHandle)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fExclusao   ºAutor  ³Marcia Moura        º Data ³  11/09/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao registros TAF                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fExclusao(aCheck,cFilExc)
Local aParam := {} 
Local aRet      := {}
Local aErros  := {}
Local nP := 1
Local aTit :={}
Local aCheck2 := aCheck
Local sTipos := ""


aTit:= {"S-1005;","S-1010;","S-1020;","S-1030;","S-1050;","S-2100;"}


For nP := 1 To 6
	If aCheck2[nP]
		sTipos := sTipos + " " + aTit[nP]
	Endif
Next nP

sTipos := alltrim(substr(stipos,1,(len(sTipos)-1)))

aParam := {"","","3",sTipos}
	
If Len( aErros ) <= 0
	aRet := TAFAEXCPER( aParam, cFilExc ) 
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Marcia Moura        º Data ³  27/11/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusão de novo grupo de perguntas.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()

Local aRegs		:= {}
Local cPerg     := "GPEM023 " 
Local aHelp 	:= {}

//				X1_GRUPO;X1_ORDEM	;X1_PERGUNT						;X1_PERSPA							;X1_PERENG					;X1_VARIAVL;X1_TIPO;X1_TAMANHO	;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID		, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_GRPSXG,X1_PYME				,"X1_HELP" 
Aadd( aRegs	,{cPerg 	, "01" 		,"Filial De ?"			 	, "¿Sucursal De ?"		 			, "Branch From ?"	 		, "MV_CH1" , "C" 	, FWGETTAMFILIAL,0	, 0 		, "G" 	, ""				, "mv_par01" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "XM0", "033"		, "S"   ,{},{},{}, ".RHFILDE."  	} )
Aadd( aRegs	,{cPerg 	, "02" 		,"Filial Até ?"			 	, "¿Sucursal Ate ?"		 			, "Branch To ?"		 	, "MV_CH2" , "C" 	, FWGETTAMFILIAL,0 	, 0 		, "G" 	, "NaoVazio()"	, "mv_par02" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "XM0", "033"		, "S" 	,{},{},{}, ".RHFILAT."  	} )
Aadd( aRegs	,{cPerg 	, "03" 		,"Centro de Custo De ?"	 	, "¿Centro de Costo De ?" 			, "Cost center From?"	, "MV_CH3" , "C" 	, 9 		, 0 		, 0 		, "G" 	, ""				, "mv_par03" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "CTT", "004"	 	, "S" 	,{},{},{}, ".RHCCDE."		} )
Aadd( aRegs	,{cPerg 	, "04" 		,"Centro de Custo Até ?"		, "¿Centro de Costo Ate ?"			, "Cost center To ?" 	, "MV_CH4" , "C" 	, 9 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "mv_par04" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "CTT", "004"	 	, "S"	,{},{},{}, ".RHCCAT."	  	} )
Aadd( aRegs	,{cPerg 	, "05" 		,"Matrícula De ?"	 			, "¿Matricula De ?" 				, "Registration From?"		, "MV_CH5" , "C" 	, 6 		, 0 		, 0 		, "G" 	, ""				, "mv_par05" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "SRA", ""		, "S" 	,{},{},{}, ".RHMATD."		} )
Aadd( aRegs	,{cPerg 	, "06" 		,"Matrícula Até ?"			, "¿Matricula Ate ?"				, "Registration To ?" 		, "MV_CH6" , "C" 	, 6 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "mv_par06" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "SRA", ""		, "S" 	,{},{},{}, ".RHMATA." 		} )
Aadd( aRegs	,{cPerg 	, "07" 		,"Nome De ?"	 				, "¿Matricula De ?" 				, "Registration From?"		, "MV_CH7" , "C" 	, 40 		, 0 		, 0 		, "G" 	, ""				, "mv_par07" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "SRA", ""		, "S" 	,{},{},{}, ".RHNOMED."		} )
Aadd( aRegs	,{cPerg 	, "08" 		,"Nome Até ?"					, "¿Matricula Ate ?"				, "Registration To ?" 		, "MV_CH8" , "C" 	, 40 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "mv_par08" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "SRA", ""		, "S" 	,{},{},{}, ".RHNOMEA." 		} )
Aadd( aRegs	,{cPerg 	, "09" 		,"Situações ?"		 		, "¿Situaciones ?"	 				, "Statuses ?"			, "MV_CH9" , "C" 	, 5 		, 0 		, 0 		, "G" 	, "fSituacao()"	, "mv_par09" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , ""	, ""		, "S" 	,{},{},{}, ".RHSITUA."		} )

ValidPerg(aRegs,cPerg,.T.)

Aadd( aHelp, "Informe se deseja imprimir pelo valor")
Aadd( aHelp, "do Vale Transporte ou pela Diferença ")
Aadd( aHelp, "de Vale Transporte.")

PutSX1Help("P"+".GPEM023.",aHelp,{},{})

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Fil    ºAutor  ³Glaucia Messina     º Data ³  13/06/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de string para uso em Query por taeblas envolvidas,  º±±
±±º          ³ a partir das empresas centralizadoras escolhidas na carga  º±±
±±º          ³ TAF                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGM23Fil(aFilInTaf,nP)

Local aArea		:= GetArea()
Local x			:= 0
Local y			:= 0
Local cFilTOP	:= "%'"
Local cFilDBF	:= ""

For x:=1 to len(aFilInTaf)
	For y:=1 to len(aFilInTaf[nP,3])
		cFilTOP += aFilInTaf[nP,3,y] 
		cFilDBF += aFilInTaf[nP,3,y] + "|"
		cFilTOP += "','"
	Next y
Next x

If cFilTOP	=="%'"
	cFilTOP += "'%"
Else 
	cFilTOP := SUBSTR(cFilTOP,1,(LEN(cFilTOP)-3))
	cFilTOP += "'%"
EndIf

RestArea(aArea)
Return ({cFilTOP,cFilDBF})

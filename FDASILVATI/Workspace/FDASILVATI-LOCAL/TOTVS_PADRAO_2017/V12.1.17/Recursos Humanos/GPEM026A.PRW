#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM026.CH" 

Static lTemGC		:= fIsCorpManage( FWGrpCompany() ) // verifica se a empresa tem gestao corporativa
Static lEFDXML		:= SuperGetMV("MV_EFD",.F.,.F.)
Static __afCatEfd__
Static lXmlVerbas	:= Val(SuperGetMv("MV_FASESOC",,'2')) == 2
Static lCargSQ3		:= SuperGetMv("MV_CARGSQ3",,.F.) //Define se o envio do evento S-1030 ser„o feito pela tabela SQ3 e n„o pela SRJ (Padr„o .F. -> SRJ).
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ GPEM026A ≥ Autor ≥ Christiane Vieira                           ≥ Data ≥ 13/11/2015 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina de Envio de Eventos - Relacionados ao funcion·rio                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ GPEM026A()                                                                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥                ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Analista     ≥ Data     ≥ FNC/Requisito  ≥ Chamado ≥  Motivo da Alteracao                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Christiane V.≥01/12/2015|                ≥TTTT69   ≥Integracao do registro S-2190 com o TAF    ≥±±
±±≥Christiane V.≥08/12/2015|                ≥TTTTA0   ≥Integracao do registro S-2200 com o TAF    ≥±±
±±≥Marcia Moura ≥23/06/2016|                ≥TVKVQ0   ≥Integracao registro S2200 com o TAF 2.2.3  ≥±±
±±≥Marcia Moura ≥09/08/2016≥                ≥TVMRZU   ≥Geracao do registro S2205 leiaute 2.2.3    ≥±±
±±≥Marcia Moura  ≥19/08/2016≥               ≥TVMRZU   ≥Utilizacao do codigo unico do SRA para     ≥±±
±±≥              ≥          ≥               ≥         ≥identificacao do funcionario no TAf        ≥±±
±±≥Marcia Moura  ≥26/08/2016≥               ≥TVMRZU   ≥Tratamento para o Novo Status da TafGetStat≥±±
±±≥              ≥          ≥               ≥         ≥-1, que significa registro n„o encontrado  ≥±±
±±≥              ≥          ≥               ≥         ≥apenas para recompilar o fonte             ≥±±
±±≥Marcia Moura  ≥27/09/2016≥               ≥TVUUFA   ≥Inclusao do controle geracao S-2206        ≥±±
±±≥Marcia Moura≥27/04/2017≥DRHESOCP-38     ≥Integracao do TAF - registro s2200					  ≥±±
±±≥Marcia Moura≥08/05/2017≥DRHESOCP-40     ≥Integracao do TAF - registro s2205                    ≥±±
±±≥Marcos Cout ≥09/05/2017≥DRHESOCP-225     ≥          ≥Realizar a geraÁ„o do evento S-2300       ≥±±
±±≥            ≥          ≥                 ≥          ≥CompatibilizaÁ„o do eSocial layout 2.2.01 ≥±±
±±≥Marcia Moura≥10/05/2017≥DRHESOCP-985     ≥          ≥Realizar a geraÁ„o do evento S-2206       ≥±±
±±≥Marcos Cout.|11/05/2017|DRHESOCP-237     |          |Realizar a geraÁ„o do evento S-2300       *±±
±±≥            |          |                 |          |para o Cadastro de Dependentes (GPEA020)  ≥±±
±±≥Marcos Cout.|12/05/2017|DRHESOCP-249     |          |Realizar a geraÁ„o do evento S-2306       *±±
±±≥            |          |                 |          |para o Cad. Funcionario e Cad. Autonomo   ≥±±
±±≥Eduardo Vic |12/05/2017|DRHESOCP-224     |          |Inclus„o de Chamada de FunÁ„o para buscade*±±
±±≥            |          |                 |          |salario                                   ≥±±
±±≥Marcos Cout |29/05/2017|DRHESOCP-308     |          |Realizado ajustes para trazer os dados da *±±
±±≥            |          |                 |          |variavel de memoria do sistema (S-2190)   ≥±±
±±≥Marcos Cout |12/06/2017|DRHESOCP-384	    |          |WAR ROOM (1a Semana) + Merge              ≥±± 
±±≥            |          |                 |          |Realizado ajuste no TSV e TCV: Esta envi_ *±±
±±≥            |          |                 |          |ando TAG de estrangeiro mesmo se for BR   ≥±±
±±≥            |          |                 |          |Ajustado pesquisa do nPagoFixo e aPagoFixo≥±±
±±≥Oswaldo L   |13/06/2017|DRHESOCP-400     |          |Evita msg de alerta no loop do GPEM036    ≥±±
±±≥Oswaldo L   |13/06/2017|DRHESOCP-447     |          |Ajuste do teste da funÁ„o na pilha S1200  ≥±±
±±≥Marcos Cout |21/06/2017|DRHESOCP-458     |          |Realizar ajustes diversos na geraÁ„o do   ≥±±
±±≥            |          |                 |          |evento S2300 - Trab Sem Vinculo           ≥±±
±±≥MArcia Moura≥23/06/2017≥DRHESOCP-470     ≥         ≥Inclusao de novos campos para temporario   ≥±±
±±≥Marcos Cout |20/07/2017|DRHESOCP-403     |          |Realizar ajustes diversos na geraÁ„o do   ≥±±
±±≥            |          |                 |          |evento S2300, S2205 e S2306               ≥±±
±±≥Oswaldo L   |19/07/2017|DRHESOCP- 635    |          |Ajuste do DE\PARA da tabela de dependente ≥±±
±±≥            |          |                 |          |do e-Social para o protheus               ≥±±
±±≥Oswaldo L   |19/07/2017|DRHESOCP- 635    |          |CorreÁ„o de convers„o de datas\tipos      ≥±±
±±≥Oswaldo L   |19/07/2017|DRHESOCP- 646    |          |Exclusao de todos ependentes de uma so vez≥±±
±±≥            |          |                 |          |Gerar tipo 08 da tabela de depend do TAF  ≥±±
±±≥Oswaldo L   |27-07-17  |DRHESOCP-699     |          |Unificar opÁıes da Tag undSalFixo         ≥±±
±±≥Oswaldo L   |27-07-17  | DRHESOCP-592    |          |Unificar a lista de opÁıes da Tag         ≥±±
±±≥            |          | SubTask 709     |          |<estCiv>                                  ≥±±
±±≥Eduardo Vic |02/08/2017|DRHESOCP-744     |          |Ajustes na chamada da FunÁ„o fGp23Cons	  ≥±±
±±|Claudinei S.|04/08/2017|DRHESOCP-749 \ DRHESOCP-649 |Ajuste em fIntAdmiss() para levar no XML  |±± 
±±|            |          |                 |          |os campos RA_CASADRB E RA_FILHOBR com S/N |±±
±±|            |          |                 |          |e n„o 1 ou 2, conforme o leiaute 2205.    |±±
±±≥Eduardo Vic |07/08/2017|DRHESOCP-773     |          |Ajustes nas condicionais de envio de turno≥±±
±±≥            |          |                 |          |Inclus„o de condiÁ„o para Sindicato       ≥±±
±±≥Oswaldo L   |07/08/2017|DRHESOCP-755     |          |Merge entre vers„o 11.80 e 12.1.17        ≥±±
±±≥Eduardo V   |11/08/2017|DRHESOCP-781     |          |CorreÁıes de erros apontadas a issue 592  ≥±±
±±≥Eduardo V   |15/08/2017|DRHESOCP-878     |          |Inclus„o de tratativa para envio de turno ≥±±
±±≥Eduardo V   |21/08/2017|DRHESOCP-899     |          |Trat. no campo RA_TPCONTR, onde em caso do≥±±
±±≥Eduardo V   |          |                 |          |mesmo esteja vazio,preencher com "1" oxml.≥±±
±±≥Marcos Cout |29/08/2017|DRHESOCP-708     |          |Realizar a tratativa da TAG <estCiv> para ≥±±
±±≥            |          |                 |          |tratar a estado "Uni„o Estavel"           ≥±±
±±≥CecÌlia C.  |04/09/2017|DRHESOCP-1009    |          |Ajuste para layou 2.3 - S-2200, s-2205,   ≥±±
±±≥            |          |                 |          |S-2300.                                   ≥±±
±±≥Eduardo V.  |08/09/2017|DRHESOCP-1061    |          |Tratativa de campos para novo layout 2.3  ≥±±
±±≥Eduardo V.  |08/09/2017|DRHESOCP-1074    |          |Ajuste da Variavel cTurno				  ≥±±
±±≥Eduardo V.  |08/09/2017|DRHESOCP-1075    |          |CriaÁ„o de funÁ„o para tratar Tpde depend.≥±±
±±|Marcos Cout.|08/09/2017|DRHESOCP-887     |          |UnificaÁ„o das rotinas de integraÁ„o dos  |±±
±±|            |          |                 |          |trabalhadores. Ajustada rotina fintAdmiss |±±
±±≥Eduardo V.  |08/09/2017|DRHESOCP-1080    |          |Ajustes de variaveis com problema de decl.≥±±
±±≥Eduardo V.  |08/09/2017|DRHESOCP-1085/1082 |        |Inclus„o de tratativa de campo de salario.≥±±
±±|Claudinei S.|11/09/2017|DRHESOCP-729     |          |Leiaute 2.3, ajuste em fIntAdmiss e       |±±
±±|            |          |                 |          |fInt2206 adequaÁ„o do XML para os funcio- |±±
±±|            |          |                 |          |n·rios tempor·rios, tabelas RBW e SGW.    |±±
±±|Marcos Cout.|14/09/2017|DRHESOCP-1018    |          |Ajustes de consistencias de eventos diver_|±±
±±|            |          |                 |          |sos                                       |±±
±±≥Marcos Cout |15/09/2017|DRHESOCP-1117    |          |Realizar ajustes necess·rios para que o   ≥±±
±±≥            |          |                 |          |cÛdigo unico do trabalhador seja enviado  ≥±±
±±≥            |          |                 |          |para um trabalhador que ja tenha tido o   ≥±±
±±≥            |          |                 |          |evento S-2190 gerado previamente.         ≥±±
±±≥Renan Borges|15/09/2017|DRHESOCP-922     |          |Ajuste para enviar incapacidade do depen- ≥±±
±±≥            |          |                 |          |dente corretamente.                       ≥±± 
±±|Claudinei S.|21/09/2017|DRHESOCP-1039    |          |Ajuste na tab codCargo para que envie     |±±
±±|            |          |                 |          |a filial correta no XML.                  |±±
±±|Marcos Cout |29/09/2017| DRHESOCP-1372   |          |Realizando ajustes para o evento S-2306   |±±
±±|            |          |                 |          |CriaÁ„o de variaveis n„o declaradas. Ajus_|±±
±±|            |          |                 |          |tado posiÁ„o de inicializ da var dDataRefP|±±
±±|            |          |                 |          |Ajuste de consistÍncia no prog fIncPreAd  |±±
±±|Cecilia C.  |24/10/2017|DRHESOCP-1592    |          |Ajuste para leiaute 2.4 na geraÁ„o da tag |±±
±±|            |          |                 |          |<tmpPar> dos eventos S-2200 e A-2206.     |±±
±±|Marcos Cout |27/10/2017|DRHESOCP-1728    |          |Realizado ajustes necess·rios para q seja |±±
±±|            |          |                 |          |gerado o XML contendo os dados do estagia_|±±
±±|            |          |                 |          |rio corretamente. Corrigido as chamadas em|±±
±±|            |          |                 |          |diversos pontos da funÁ„o MSGALERT, subs_ |±±
±±|            |          |                 |          |titui por HELP. Ajustes diversos no fote  |±±
±±|            |          |                 |          |Adicionada as regras para geracao do XML  |±±
±±|            |          |                 |          |de apoio baseado no MV_EFD                |±±
±±|Cecilia C.  |30/10/2017|DRHESOCP-1764    |          |Ajuste para gerar as TAG's referentes a   |±±
±±|            |          |                 |          |cargo e remuneraÁ„o somente para as catego|±±
±±|            |          |                 |          |rias 201,202,305,721,722,731,734,738 e 731|±±
±±|            |          |                 |          |dos eventos S-2300 e S-2306.              |±±
±±|Cecilia C.  |01/11/2017|DRHESOCP-1766    |          |Ajuste para leiautes 2.3 e 2.4 na geraÁ„o |±±
±±|            |          |                 |          |da tag <localTrabGeral> dos eventos S-2200|±±
±±|            |          |                 |          |e S-2206.                                 |±±
±±|Cecilia C.  |06/11/2017|DRHESOCP-1802    |          |Ajuste para leiaute 2.4 na geraÁ„o da tag |±±
±±|            |          |                 |          |<sucessaoVinc> do evento S-2200, tag      |±±
±±|            |          |                 |          |<tpRegTrab> do S-2206.                    |±±
±±|Eduardo Vi. |06/11/2017|DRHESOCP-2204    |          |Inclus„o de tags para trabalhador sem vinc|±±
±±|            |          |                 |          |ulo, atÈ ent„o sÛ existiam no evento S2200|±±
±±|Marcos Cout |12/12/2017|DRHESOCP-2201    |          |Realizando ajustes para gerar as TAGS de  |±±
±±|            |          |                 |          |trabalhador estatut·rio no evento S2200 e |±±
±±|            |          |                 |          |S2206 dentro da fIntAdmiss                |±±
±±|Eduardo V.  |13/12/2017≥  DRHESOCP-2213  ≥          |Inclus„o de carga inicial do evento 2300  |±±
±±≥Marcos Cout |28/12/2017| DRHESOCP-2631              |Realizado criaÁ„o da opÁ„o d carga inicial≥±±
±±≥            |          |                            |do evento S-1040 - Cargos/FunÁıes Comissio≥±±
±±≥            |          |                            |nados. Ajustes na funÁ„o para gerar XML.  ≥±±
±±≥            |          |                            |Ajuste no evento S-2200 qnd trabalhador   ≥±±
±±≥            |          |                            |tiver cargo comissionado                  ≥±±
±±|Eduardo K.  |09/01/2018|MPRIMESP-13146   |          |Ajuste nas chamadas da funÁ„o STOD.		  |±±
±±≥Jo„o Balbino|24/01/2018|                            |Ajuste para geraÁ„o informaÁıes de turno do≥±±
±±≥            |          |                            |funcion·rio - evento S-2200 para que respei≥±±
±±≥            |          |                            |te as opÁıs do cadastro de turno.          ≥±±
±±≥CecÌlia Carv|31/01/2018|DRHESOCP-2687    |          |Ajuste na gravaÁ„o das tag's <ideTabRubr>  ≥±±
±±≥            |          |DRHESOCP-2220    |          |(DRHESOCP-2687) e <ideDmDev> (DRHESOCP-    ≥±±
±±≥            |          |                 |          |2220) do evento S-2299.                    ≥±±
±±≥Marcos Cout.|07/02/2018|DRHESOCP-2952               |Realizado ajustes para gerar corretamente ≥±±
±±≥            |          |                            |tag <undSalFixo>. Retirada variaveis lixos≥±±
±±≥            |          |                            |ou sem uso no fonte                       ≥±±
±±≥Marcos Cout.|09/02/2018|DRHESOCP-2924               |Realizado ajustes para geraÁ„o da TAG de  ≥±±
±±≥            |          |                            |dependente incapaz                        ≥±±
±±≥Eduardo Vice|15/02/2018|DRHESOCP-3051			   |Inclus„o de nova funcionalida para envio  ≥±±
±±≥            |          |                            |das observaÁıes contratuais e retificaÁ„o ≥±±
±±≥CecÌlia Carv|15/02/2018|DRHESOCP-2493    |          |ImplementaÁ„o do campo RBW_LOCT para gerar≥±±
±±≥            |          |                 |          |dados na tag <localTrabDom> - eventos     ≥±±
±±≥            |          |                 |          |S-2200/S-2206.                            ≥±±
±±≥Eduardo Vice|02/03/2018|DRHESOCP-3369	  |          |Tratativa do In na query de funcionarios  ≥±±
±±≥CecÌlia Carv|02/03/2018|DRHESOCP-3361    |          |Ajuste na geraÁ„o dos cÛdigos de funÁ„o,  ≥±±
±±≥            |          |                 |          |cargo, carreira p˙blica e turno dos even- ≥±±
±±≥            |          |                 |          |tos S-2200/S-2206.                        ≥±±
±±≥Marcia Moura|05/03/2018|DRHESOCP-3392    |          |Carga Incorreta para os casos de Tab de   ≥±±
±±≥            |          |                 |          |horario e funcao exclusiva                ≥±±
±±≥Eduardo Vice|07/03/2018|DRHESOCP-3441	|          |Inclus„o de tratativa com param MV_DTCGINI≥±±
±±≥Marcos Cout.|09/03/2018|DRHESOCP-3503               |Realizando ajuste na TAG <Aprend> quando o≥±±
±±≥            |          |                            |CATEFD È igual a "103"                    ≥±±
±±≥Marcia Moura|14/03/2018|DRHESOCP-3427               |Gravar corretamente a quantidade de horas ≥±±
±±≥Eduardo Vic.|24/03/2018|DRHESOCP3741				   |CORRE«√O DE GERA«√O DE S-2206			  ≥±±
±±≥Cecilia Car.|17/04/2018|DRHESCOP-4061               |Ajuste ajuste para integrar na filial do  ≥±±
±±≥            |          |                            |funcion·rio e n„o na filail logada, quando≥±±
±±≥            |          |                            | a configuraÁ„o de empresas È 1x1.        ≥±±
±±≥Cecilia Car.|09/05/2018|DRHESCOP-4658               |Ajuste para n„o gerar a tag <vlrBolsa> qdo≥±±
±±≥            |          |                            |for est·gio sem remuneraÁ„o e tratar a tag≥±±
±±≥            |          |                            |<CadIni> do evento S-2300.                ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fIncPreAd   ∫Autor  ≥Christiane Vieira   ∫ Data ≥  02/12/15 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Preliminar de Admiss„o                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM026-                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fIncPreAd()
Local cXml 		:= ""
Local cFilEnv	:= ""
Local aErros	:= {}
Local aFilInTaf := {}
Local aArrayFil := {}
Local lGravou	:= .T.
Local lIntegra	:= .T.
Local cVersEnvio:= ""

	lIntegra := Iif( FindFunction("fVersEsoc"), fVersEsoc( "S2190", .T., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio ), .T.)
	cVersEnvio := Iif( Empty(cVersEnvio), "2.2",cVersEnvio)
	
	If ( !lIntegra )
		Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A vers„o do TAF est· desatualizada, n„o ser· possivel efetuar o envio dos eventos."##"Ok"
		Return lIntegra //.F.
	EndIf
	
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
	
	If Empty(cFilEnv)
		cFilEnv:= cFilAnt
	EndIf

 	cXml += '<eSocial>'
 	cXml += '	<evtAdmPrelim>' 					 										
	cXml += '		<infoRegPrelim>'
	cXml += '			<cpfTrab>'    	+ M->RA_CIC				+ '</cpfTrab>'
	cXml += '			<dtNascto>' 	+ dTOS(M->RA_NASC)		+ '</dtNascto>'
	cXml += '			<dtAdm>'		+ dTOS(M->RA_ADMISSA)		+ '</dtAdm>' 
	cXml += '		</infoRegPrelim>'
 	cXml += '	</evtAdmPrelim>'						
 	cXml += '</eSocial>'
 	
	//Realiza geraÁ„o de XML na System
	GrvTxtArq(alltrim(cXml))
 	
	//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2			 							 	
 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2190")
 	If Len( aErros ) > 0
 		//##"AtenÁ„o"##"Funcion·rio: "##" n„o enviado(a) ao TAF. Erro: "
 		Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], 1, 0 )
 		lGravou := .F.
 	Endif
Return lGravou

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fIntAdmiss  ∫Autor  ≥Christiane Vieira   ∫ Data ≥  02/12/15 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Preliminar de Admiss„o                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM026-                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fIntAdmiss(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,aDep,cCodUn,oModel,cOrigem,aErros,cVersEnvio,oMdlRFZ,aFilial,oMdlRS9,cFilTrf,dDtAdm,aVinc,cFilDe)
Local aArea			:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 		:= {}
Local aAreaRS9		:= {}
Local aAreaSV6       := {}
Local cFilEnv    	:= ""
Local cEstCivi		:= GpeEstCivi("2")
Local aEstCivi		:= GpeEstCivi("1")
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor		:= 0 
Local nPosFil		:= 0
Local lObraParc		:= .F.
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30'},{'31'}, {'35'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= GpeUndSalFixo ()
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local nVzsTurno		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf		:= {}
Local aArrayFil		:= {}
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr        := ""
Local cDescCTT      := ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local lFilFuncao 	:= .T.
Local lFilCargo 	:= .T. 
Local CodUnico		:= ""
Local cTCVIN        := fCatTrabEFD("TCV")
Local dDataRefP 	:= CTOD("")
Local dDtTransf     := CTOD(" / / ")
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea()) 
Local aAreaQuery	:= ""
Local aAfastam		:= {}
Local cCatEFD		:= ""
Local lGravou 		:= .T.
Local cFilTrab		:= ""
Local lPriHab		:= SRA->(ColumnPos("RA_DTINCON")) > 0
Local cTurno		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local lDesRem		:= SRA->(ColumnPos("RA_DESEPS")) > 0
Local cPgtoTrab		:= ""

//Vari·veis para funcion·rio tempor·rio
Local cFilRBW		:= ""
Local cMatRBW		:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cJustRBW		:= ""
Local cTpContRBW	:= ""
Local cTpInscRBW	:= ""
Local cInscRBW		:= ""
Local cTpInstRBW	:= ""
Local cInsctRBW		:= ""
Local cCPF_2RBW		:= ""
Local cCPF_3RBW		:= ""
Local cCPF_4RBW		:= ""
Local cCPF_5RBW		:= ""
Local cCPF_6RBW		:= ""
Local cCPF_7RBW		:= ""
Local cCPF_8RBW		:= ""
Local cCPF_9RBW		:= ""
Local cLoct_RBW     := ""
Local lRbwLoct		:= RBW->(ColumnPos("RBW_LOCT")) > 0
Local lSV6          := ChkFile("SV6")
Local dDtCorte		:= SuperGetMV("MV_DTCGINI",nil,DDATABASE)

//Variavel ·ra funcion·rio Agente P˙blico
Local lAgntPub		:= .F.
Local cIndProv		:= ""
Local cTpProv		:= ""
Local dDtNome		:= ""
Local dDtPosse		:= ""
Local dDtExerc		:= ""
Local cTpPlanRP		:= ""
Local nNrPrcJd		:= ""
Local cCodCarr		:= ""
Local dDtIngCar		:= ""
Local dAdmissao		:= cToD("//")

Default oMdlRS9		:= Nil
Default lAltCad		:= .F.
Default nOpca		:= 0
Default cReg		:= "S2200"
Default cTFilial	:= ""
Default aDep		:={}
Default aVinc		:= {}
Default cCodUn		:= (cAliasSRA)->RA_CODUNIC
Default cOrigem		:= "ADM"
Default aErros		:= {}
Default cVersEnvio	:= "2.2"
Default oMdlRFZ		:= Nil
Default aFilial		:= {}
Default dDtAdm		:= cToD("//")
Default cFilTrf		:= ""
Default cFilDe		:= ""

If nOpca == 3
	cFilTrab := cFilAnt
Else
	cFilTrab:=	If(Empty((cAliasSRA)->RA_FILIAL) , cFilAnt, (cAliasSRA)->RA_FILIAL )
Endif

//Responsavel por alimentar a tag <CadIni>
If ( cOrigem  == "CRG" ) .Or. !( nModulo == 07 ) 
	RegToMemory("SRA",,,.F.)
EndIf

dAdmissao := M->RA_ADMISSA
dAdmissao := If( Empty(dDtAdm), dAdmissao, dDtAdm )
cFilTrab  := If( Empty(cFilTrf), cFilTrab, cFilTrf )
aVinculoT   := fGM23Vinc(cFilTrab, M->RA_MAT, cVersEnvio, oMdlRFZ)
If Len(aVinculoT)   >   0 
    If cVersEnvio >= "2.4"
        dDtTransf := aVinculoT[1,8]
    Else
        dDtTransf := aVinculoT[1,6]
    EndIf
EndIf

dDtTransf := If( Empty(dDtTransf) .And. !Empty(dDtAdm), dDtAdm, dDtTransf)

If dAdmissao < dDtCorte .And. (dDtTransf < dDtCorte) 
    cOrigem := "S" //Vinda da Carga Inicial
Else
    cOrigem := "N" //Vindo da Admissao
Endif
dDataRefP := Date()

//-------------------------------------------------------------
//| Se o layout de trabalho for 2.3 (S2100 e S2200 unificados)
//-------------------------------------------------------------
If( cVersEnvio >= "2.3" )
	//--------------------------------------------
	//| Se for um registro vindo da Carga Inicial
	//--------------------------------------------
	If ( cOrigem == "S" )
		//Verificar os dados de afastamento (somente para carga inicial)
		aAfastam 	:= fGM23Afast(cFilTrab, M->RA_MAT, dDataRefP)
		nPosAfast	:= aScan(aAfastam,{|x| Alltrim(x[2]) == "32"})
	
		If( nPosAfast > 0 )
			aAdd( aErros, "AFAST" )
			lGravou	:= .F.	
		EndIf		
	EndIf
EndIf

If Len(aFilial) > 0
	aFilInTaf := aFilial[1,1]
	aArrayFil := aFilial[1,2]
	cFilEnv	  := aFilial[1,3]
Else
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
EndIf

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf

//tratamento para empresa configurada como 1x1 ou 1xN
If Len(aFilInTaf[1,3]) == 1 //1X1
    cFilEnv:= cFilTrab
EndIf
	
//Retorna o Tipo de Jornada e a DescriÁ„o dela
cTurno	:= M->RA_TNOTRAB
lJorn		:= fTpJorn( cTurno, @cTpJorn, @cDscJorn, cVersEnvio,cFilTrab )

If ( !lJorn )
	If (cOrigem == "S")
		aAdd( aErros, "TPJORN" )
		lGravou	:= .F.
	Else
		aAdd( aErros, OemToAnsi(STR0062) + CRLF + CRLF + OemToAnsi(STR0063)  ) //"N„o ser· possÌvel efetuar a integraÁ„o. O trabalhador possui um turno de trabalho descontinuado ou inv·lido para o eSocial."
		lGravou	:= .T. //"Tipo de Jornada no Turno de Horas escolhido est· descontinuada, favor verificar o campo R6_TPJORN."
	EndIf
EndIf

If lGravou
	lFilFuncao	:= fGM23Func()
	lFilCargo	:= fGM23Func("SQ3","Q3")
	aSind		:= fGM23Sind() 
	aCC			:= fGM23CTT()	
	aEstb		:= fGM23SM0(.T.,.T.) 						
	lMemo		:= .F.

	nPosFil := aScan(aEstb,{|x| Alltrim(x[1]) == Alltrim(cFilTrab)})
	
	If nPosFil > 0 .And. Len(aEstb[nPosFil]) > 3 .And. !aEstb[nPosFil,4]
		If !IsBlind()
			//"TOTVS - eSocial"
			//"Funcion·rio est· vinculado a uma filial que È uma obra, porÈm È sub-empreitada, empreitada parcial ou os dados da obra n„o foram encontrados na tabela F0F."
			//"Funcion·rios devem estar vinculados a uma filial ou obra prÛpria da empresa. Verifique Dados da Filial - MÛdulo SIGACFG, ou inclus„o dos dados na tabela F0F"
			//"Deseja prosseguir com a gravaÁ„o do funcion·rio?"
			If !MsgYesNo( OemToAnsi(STR0077) + CRLF + CRLF + OemToAnsi(STR0078) + CRLF + CRLF + OemToAnsi(STR0079), OemToAnsi(STR0080) )
				Return (.F.)
			Endif			
		Endif
	Endif
			
	Begin Transaction
	
		//CATEGORIA DO FUNCIONARIO
		cCatEFD := M->RA_CATEFD

		//TRABALHADOR
		cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
		cNomTrab := FSubst(cNomAux)
		nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
		nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
		nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
		//NASCIMENTO
		cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
		//DOCUMENTOS
		nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
		//INFO DEFICI NCIA
		//#IFNDEF TOP 
			If ALLTRIM(M->RA_OBSDEFI) <> ""
				lMemo 	:= .T. 
				cObsDef	:= M->RA_OBSDEFI
			EndIf
		//#ENDIF	
		
		//DEPENDENTES
		aDependent:= {}

		If(FunName() == "GPEA020")
			If len(aDep) > 0 
				aDependent:= aDep
			EndIf
		Else
			if len(aDep) == 0
				aDependent := fGM23Dep(cFilTrab, M->RA_MAT)
			else
				aDependent:= aDep
			Endif
		EndIf	
	
	//CONTATO
		If !Empty(M->RA_DDDFONE)
			cFonePrinc := "0" + ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
		Else
			If !Empty( M->RA_TELEFON )
				cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
			EndIf
		EndIf
		cFonePrinc := AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
	
		If !Empty(M->RA_DDDCELU)
			cFoneAltern := "0" + ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
		Else
			If !Empty( M->RA_NUMCELU )
				cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
			EndIf
		EndIf		
		cFoneAltern := AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))
		
	//VINCULO
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})//Retorno: 0-CLT | >0-Estatutario
	fGM23Estag(cFilTrab,M->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord )

	If( Len(aVinc) ) > 0
		aVinculoT := aClone( aVinc )
	EndIf
	nTotVinc 	:= LEN(aVinculoT)	
	
	//FGTS
	If !empty(M->RA_OPCAO)
		lGravaOpc := .T.
		dOpcao := M->RA_OPCAO
		
		If dAdmissao >= STOD('19881004') .AND. (dAdmissao <> dOpcao)
			dOpcao := dAdmissao
			lGravaOpc := .T.
		EndIf
											
		If M->RA_CATEFD == '105' .AND. dOpcao < STOD('19980122')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '104' .AND. dOpcao < STOD('20000301')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '103' .AND. dOpcao < STOD('20001220')
			lGravaOpc := .F.
		EndIf
		
		If dOpcao < STOD('19670101')
			lGravaOpc := .F.
		EndIf
											
		//Optante pelo FGTS
		If 	dOpcao >= STOD('19881004')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				

	//--------------
	//| ESTATUTARIO
	//| Monta dados do estatut·rio 
	//-----------------------------
	If nTpRegTrab > 0
		//Vindo da tela GPEA931 - Agentes Publicos
		lAgntPub := .T.
		If Funname() == "GPEA931" .AND. oMdlRS9 != Nil
			cIndProv := AllTrim( oMdlRS9:GetValue("RS9_PROES") )
			cTpProv  := AllTrim( oMdlRS9:GetValue("RS9_TPPROV") )
			dDtNome  := DtoS( oMdlRS9:GetValue("RS9_DTNOM") )
			dDtPosse := DtoS( oMdlRS9:GetValue("RS9_DTPOSS") )
			dDtExerc := DtoS( oMdlRS9:GetValue("RS9_DTEX") )
			cTpPlanRP:= AllTrim( oMdlRS9:GetValue("RS9_SEG") )
			nNrPrcJd := Alltrim( oMdlRS9:GetValue("RS9_PROC") )
			cCodCarr := AllTrim( oMdlRS9:GetValue("RS9_CAR") )
			dDtIngCar:= DtoS( oMdlRS9:GetValue("RS9_DTCAR") )
		
		//Vindo da Carga Inicial ou Outra
		Else
			aAreaRS9 := RS9->(GetArea())
			dbSelectArea("RS9")
			RS9->(dbSetOrder(1))
			lAgntPub := .T.
			If RS9->(dbSeek(cFilTrab+M->RA_MAT))
				cIndProv := AllTrim( RS9->RS9_PROES )
				cTpProv  := AllTrim( RS9->RS9_TPPROV )
				dDtNome  := DtoS( RS9->RS9_DTNOM )
				dDtPosse := DtoS( RS9->RS9_DTPOSS )
				dDtExerc := DtoS( RS9->RS9_DTEX )
				cTpPlanRP:= AllTrim( RS9->RS9_SEG )
				nNrPrcJd := AllTrim( RS9->RS9_PROC )
				cCodCarr := AllTrim( RS9->RS9_CAR )
				dDtIngCar:= DtoS( RS9->RS9_DTCAR )
			EndIf				
			RestArea(aAreaRS9)
		EndIf
	EndIf 

	//TRABALHO TEMPORARIO
	If M->RA_TPCONTR == '2' 
		aAreaRBW := RBW->(GetArea())
		dbselectArea("RBW")
		RBW->(dbSetOrder(1))
		If Funname() == "GPEA927" .And. oModel <> Nil .And. cVersEnvio >= "2.3" 
			cFilRBW := oModel:GetValue("RBWDETAIL","RBW_FILIAL")
			cMatRBW := oModel:GetValue("RBWDETAIL","RBW_MAT")
						If Empty(cFilRBW)
			    cFilRBW := cFilTrab
			EndIf
						
			If cFilRBW + cMatRBW == cFilTrab+M->RA_MAT
				cMotSubs 	:= oModel:GetValue("RBWDETAIL","RBW_MOTIVO")	//RBW_MOTIVO
				cCPFSubs 	:= oModel:GetValue("RBWDETAIL","RBW_CPFSUB")	//RBW_CPFSUB
				cJustRBW 	:= oModel:GetValue("RBWDETAIL","RBW_JUST")		//RBW_JUST
				cTpContRBW	:= oModel:GetValue("RBWDETAIL","RBW_TPCONT")	//RBW_TPCONT
				cTpInscRBW	:= oModel:GetValue("RBWDETAIL","RBW_TPINSC")	//RBW_TPINSC
				cInscRBW	:= oModel:GetValue("RBWDETAIL","RBW_INSC")		//RBW_INSC
				cTpInstRBW	:= oModel:GetValue("RBWDETAIL","RBW_TPINST")	//RBW_TPINST
				cInsctRBW	:= oModel:GetValue("RBWDETAIL","RBW_INSCT")		//RBW_INSCT
				cCPF_2RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF2")		//RBW_CPF2
				cCPF_3RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF3")		//RBW_CPF3
				cCPF_4RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF4")		//RBW_CPF4
				cCPF_5RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF5")		//RBW_CPF5
				cCPF_6RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF6")		//RBW_CPF6
				cCPF_7RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF7")		//RBW_CPF7
				cCPF_8RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF8")		//RBW_CPF8
				cCPF_9RBW	:= oModel:GetValue("RBWDETAIL","RBW_CPF9")		//RBW_CPF9
				If lRbwLoct 
	              cLoct_RBW := oModel:GetValue("RBWDETAIL","RBW_LOCT")		//RBW_LOCT
				EndIf
			Endif
		ElseIf (MsSeek(cFilTrab+M->RA_MAT))
			cMotSubs 	:= RBW->RBW_MOTIVO
			cJustRBW 	:= RBW->RBW_JUST
			cTpContRBW	:= RBW->RBW_TPCONT
			cCPFSubs 	:= RBW->RBW_CPFSUB
			If cVersEnvio >= '2.3'
				cTpInscRBW	:= RBW->RBW_TPINSC
				cInscRBW	:= RBW->RBW_INSC
				cTpInstRBW	:= RBW->RBW_TPINST
				cInsctRBW	:= RBW->RBW_INSCT
				cCPF_2RBW	:= RBW->RBW_CPF2
				cCPF_3RBW	:= RBW->RBW_CPF3
				cCPF_4RBW	:= RBW->RBW_CPF4
				cCPF_5RBW	:= RBW->RBW_CPF5
				cCPF_6RBW	:= RBW->RBW_CPF6
				cCPF_7RBW	:= RBW->RBW_CPF7
				cCPF_8RBW	:= RBW->RBW_CPF8
				cCPF_9RBW	:= RBW->RBW_CPF9
	          If lRbwLoct 
	              cLoct_RBW := RBW->RBW_LOCT
	          EndIf
			EndIf
		EndIf
		RestArea(aAreaRBW)
	EndIf
			
	//----------------------------
	//| REMUNERACAO
	//| Realizando a lÛgica do C·lculo de Sal·rio
	//--------------------------------------------
	cPgtoTrab := fGetTpPagto(M->RA_TIPOPGT, M->RA_CATFUNC, fGetValCpo( "RA_SALARIO" ) )
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If !Empty(M->RA_CC) .AND. LEN(aCC)>0
		nPosLot := aScan(aCC,{|x| x[1] == FWxFilial("CTT") .AND. x[2] == M->RA_CC})
		If nPosLot > 0
			cTpInscr	:= aCC[nPosLot,3]
			cInscr		:= aCC[nPosLot,4]
			cDescCTT   := aCC[nPosLot,7]
		EndIf
	EndIf
	
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFilTrab)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
			cDescCTT  := ""
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HOR¡RIO CONTRATUAL
	If !Empty(M->RA_TNOTRAB)
        aTurno    := fGM23Tur("SRA",M->RA_TNOTRAB,M->RA_REGRA, M->RA_SEQTURN, IIF(Empty(cTFilial), cFilTrab,cTFilial) )
    Else
        aTurno    := fGM23Tur("SRA",,, , IIF(Empty(cTFilial), cFilTrab,cTFilial))
    EndIf
	fGrvHorTAF("SRA",If(!Empty(cTFilial), cTFilial, cFilTrab))
	
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA $ "1|2|4" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
//InÌcio da GeraÁ„o do XML
	If !(EMPTY(cFilEnv))
		//GeraÁ„o do registro S-2100 ou S-2200
		If !Empty( cCatEFD ) 
			cXml += '<eSocial>'
			if cReg == 'S2200'
				cXml += '	<evtAdmissao>'
			Elseif cReg == 'S2205'
				cXml += '	<evtAltCadastral>'
			Elseif cReg == 'S2100
				cXml += '	<evtCadInicial>'
			Endif
			
			//TRABALHADOR 			 			 					 										
			if cReg == 'S2200' .OR. cReg == 'S2100'
				cXml += '<trabalhador>'
			elseif cReg == 'S2205'
				cXml += '<ideTrabalhador>'
			endif		
	     	cXml += '<cpfTrab>'    	+ ALLTRIM(M->RA_CIC)	+ '</cpfTrab>'
	
			if cReg == 'S2205'
				cXml += '</ideTrabalhador>'
			Endif
	     	 
	       // Registro de alteracao cadastral
	     	If cReg == 'S2205' 
				cXml += '	<alteracao>' 
					cXml += ' <dtAlteracao>' + DTOS(dDataBase) + '</dtAlteracao>'
						cXml += '<dadosTrabalhador>'
			Endif
			
			if cReg == 'S2200' .OR. cReg == 'S2205' .OR. cReg == 'S2100'		
		     	cXml += '<nisTrab>'+ ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
		     	cXml += '<nmTrab>'+ cNomTrab   					+ '</nmTrab>'
		     	cXml += '<sexo>'		  	+ M->RA_SEXO	 		+ '</sexo>'
		     	cXml += '<racaCor>' 	 	+ IIf(nPosRacaCor> 0, aRacaCor[nPosRacaCor,2], "")    	+ '</racaCor>'
		     	
		     	If ( nPosEC > 0 )
		     		cXml += '<estCiv>' 		+ aEstCivi[nPosEC,2] + '</estCiv>'
		     	Else
		     		cXml += '<estCiv>' 		+ '' + '</estCiv>'
		     	EndIf
		     	
		     	cXml += '<grauInstr>'	+ IIf(nPosInstr>0,aInstrucao[nPosInstr,2], "") + '</grauInstr>'
		     	cXml += '<nmSoc>'		+ ALLTRIM(M->RA_NSOCIAL) + '</nmSoc>'
		     	
	     	endif 
	     	
			if cReg == 'S2200' .or. cReg == 'S2100'  .Or. (cReg == 'S2205' .And. cVersEnvio == "2.4.02") 
		     	if cReg == 'S2200'
		     		IF substr(M->RA_TIPOADM,2,1) == "A"
		     			cXml += '<indPriEmpr>'	+ "S" + '</indPriEmpr>'
		    		ELSE
		     			cXml += '<indPriEmpr>'	+ "N" + '</indPriEmpr>' 
					ENDIF
				Endif     	
				//NASCIMENTO				     							
				cXml += '<nascimento>' 
				cXml += '<dtNascto>'    	+ DtoS(M->RA_NASC)		+ '</dtNascto>'
				
				If M->RA_CPAISOR=="01058" .AND. M->RA_NATURAL != "EX"
					If !Empty(M->RA_CODMUNN)
						cXml += '<codMunic>'    	+ ALLTRIM(M->RA_CODMUNN)+ '</codMunic>'
					EndIf
					cXml += '<uf>' 			+ M->RA_NATURAL		+ '</uf>'
				Endif
				
				cXml += '<paisNascto>' 	+ cPais + '</paisNascto>'
				cXml += '<paisNac>'	+ fM23Pais(ALLTRIM(M->RA_NACIONC))+ '</paisNac>'
				cXml += '<nmMae>' + M->RA_MAE	+ '</nmMae>' 
		     	cXml += '<nmPai>' + M->RA_PAI	+ '</nmPai>'
		     	cXml += '</nascimento>'
		    Endif
		    
		    If cReg == 'S2200' .OR. cReg == 'S2205'.OR. cReg == 'S2100'
				//DOCUMENTOS				     	
		     	cXml += '<documentos>' 
		     	cXml += '<CTPS>'
		     	cXml += '<nrCtps>'     + M->RA_NUMCP		+ '</nrCtps>'
		     	cXml += '<serieCtps>'  + M->RA_SERCP		+ '</serieCtps>'
		     	cXml += '<ufCtps>'     + M->RA_UFCP		+ '</ufCtps>'
		     	cXml += '</CTPS>'
		     	cXml += '<RIC>'
		     	cXml += '<nrRic>'   	  + M->RA_NUMRIC		 + '</nrRic>'
		     	cXml += '<orgaoEmissor>'  + M->RA_EMISRIC    + '</orgaoEmissor>'
		     	cXml += '<dtExped>'       + DtoS(M->RA_DEXPRIC)+ '</dtExped>'
		     	cXml += '</RIC>'
		     	cXml += '<RG>'
		     	cXml += '<nrRg>'  	    + Substr(ALLTRIM(M->RA_RG),1,14) + '</nrRg>'
		     	cXml += '<orgaoEmissor>'+ M->RA_RGEXP		+ '</orgaoEmissor>'
		     	cXml += '<dtExped>'	    + DtoS(M->RA_DTRGEXP)+ '</dtExped>'
		     	cXml += '</RG>'
		     	cXml += '<RNE>'
		     	cXml += '<nrRne>'  	    + M->RA_RNE			+ '</nrRne>'
		     	cXml += '<orgaoEmissor>'+ M->RA_RNEORG		+ '</orgaoEmissor>'
		     	cXml += '<dtExped>'     + DtoS(M->RA_RNEDEXP)+ '</dtExped>'
		     	cXml += '</RNE>'
		     	cXml += '<OC>'
		     	cXml += '<nrOc>'        + M->RA_CODIGO  	+ '</nrOc>' 			 				 			 		
				cXml += '<orgaoEmissor>'+ M->RA_OCEMIS		+ '</orgaoEmissor>'
				cXml += '<dtExped>'     + DtoS(M->RA_OCDTEXP)+ '</dtExped>'
				cXml += '<dtValid>' 	+ DtoS(M->RA_OCDTVAL)		+ '</dtValid>'		 					 		
				cXml += '</OC>'
				cXml += '<CNH>'
				cXml += '<nrRegCnh>'	+ M->RA_HABILIT	+ '</nrRegCnh>'
				cXml += '<dtExped>'		+ DtoS(M->RA_DTEMCNH)	+ '</dtExped>'
				cXml += '<ufCnh>'		+ M->RA_UFCNH		+ '</ufCnh>'		 		
				cXml += '<dtValid>'		+ DtoS(M->RA_DTVCCNH) 	+ '</dtValid>'										 					 								 								 								 						 									 						 								 			 			 			 												
				If cVersEnvio >= "2.3" .And. lPriHab .And. !Empty(DtoS(M->RA_DTINCON))
				    cXml += '<dtPriHab>'	+ DtoS(M->RA_DTINCON)		+ '</dtPriHab>'				    										 					 								 								 								 						 									 						 								 			 			 			 												
				Else
				    cXml += '<dtPriHab>'	+ ""		+ '</dtPriHab>'
				EndIf
				cXml += '<categoriaCnh>'+ IIf(nPosCCNH>0, aCatCNH[nPosCCNH,2], "")+ '</categoriaCnh>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '</CNH>'
				cXml += '</documentos>'
		     	cXml += '<endereco>'
			//ENDERE«O				     	
		     	If EMPTY(M->RA_RESEXT) .OR. M->RA_RESEXT=='2'
			     	cXml += '<brasil>'
					cXml += '<tpLograd>'	+ M->RA_LOGRTP	+ '</tpLograd>'
					cXml += '<dscLograd>'	+ M->RA_LOGRDSC	+ '</dscLograd>'
					cXml += '<nrLograd>'	+ M->RA_LOGRNUM	+ '</nrLograd>'		 		
					cXml += '<complemento>'	+ M->RA_COMPLEM 	+ '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<bairro>'		+ M->RA_BAIRRO	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<cep>'			+ M->RA_CEP		+ '</cep>'
					cXml += '<codMunic>'	+ AllTrim(M->RA_CODMUN)+ '</codMunic>'		 		
					cXml += '<uf>'			+ M->RA_ESTADO 	+ '</uf>'										     	
			     	cXml += '</brasil>'
		     	Else
			     	cXml += '<exterior>'
					cXml += '<paisResid>'	+ fM23Pais(ALLTRIM(M->RA_PAISEXT)) + '</paisResid>'
					cXml += '<dscLograd>'	+ M->RA_LOGRDSC	+ '</dscLograd>'
					cXml += '<nrLograd>'	+ Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N")	+ '</nrLograd>'		 		
					cXml += '<complemento>'	+ M->RA_COMPLEM 	+ '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<bairro>'		+ M->RA_BAIRRO	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<nmCid>'		+ M->RA_MUNICIP	+ '</nmCid>'
					cXml += '<codPostal>'	+ M->RA_CPOSTAL 	+ '</codPostal>'										     	
			     	cXml += '</exterior>'
		     	Endif 
		     	cXml += '</endereco>'

			//TRABALHADOR ESTRANGEIRO				     	
			If( M->RA_CPAISOR <> "01058" .AND. !Empty( M->RA_CPAISOR ) )				     	
		     	cXml += '<trabEstrangeiro>'
		     	
				cXml += '<dtChegada>'	+ DtoS(M->RA_DATCHEG)   + '</dtChegada>'
				
				If Val(M->RA_CLASEST) == 0
					cXml += '<classTrabEstrang>'+ '' + '</classTrabEstrang>'
				Else						 
					cXml += '<classTrabEstrang>'+Alltrim(Str(Val(M->RA_CLASEST))) + '</classTrabEstrang>'
				Endif
				
				If( !Empty(M->RA_CASADBR) )
					cXml += '<casadoBr>'		+ If( M->RA_CASADBR == "1", "S", "N")	+ '</casadoBr>'		 		
				EndIf
				
				If( !Empty(M->RA_FILHOBR) )
					cXml += '<filhosBr>'		+ If( M->RA_FILHOBR == "1", "S", "N") 	+ '</filhosBr>'
				EndIf
								     	
		     	cXml += '</trabEstrangeiro>'
		    EndIf 	
		     	
			//INFO DEFICI NCIA				     	
				If lMemo .OR. M->RA_PORTDEF <> "******" 
			     	cXml += '<infoDeficiencia>'
			     	cXml += '<defFisica>'		+ IIf (AT("1",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defFisica>'
			     	cXml += '<defVisual>'		+ IIf (AT("3",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defVisual>'
			     	cXml += '<defAuditiva>'		+ IIf (AT("2",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defAuditiva>'
			     	cXml += '<defMental>'		+ IIf (AT("4",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defMental>'
			     	cXml += '<defIntelectual>'	+ IIf (AT("5",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defIntelectual>'
			     	cXml += '<reabReadap>'		+ IIf (AT("6",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</reabReadap>'
					If cVersEnvio=="2.4.02"
                          cXml += '<infoCota>'     +   IIF(M->RA_CTPCD == '1' .And. M->RA_CATEFD $ cTCVIN,'S','N')         + '</infoCota>'
                        ElseIf cVersEnvio != "2.4.02"
                          cXml += '<infoCota>'        +   IIF(M->RA_CTPCD == '1','S','N')         + '</infoCota>'
                        EndIf
	 		     	cXml += '<observacao>'		+ cObsDef										+ '</observacao>'
			     	cXml += '</infoDeficiencia>'				     	 		
		     	Endif		
			//DEPENDENTES				     	    
		     	If Len(aDependent) > 0
		     		For nI:= 1 To Len(aDependent)
				     	cXml += '<dependente>'
						cXml += fTpDep(aDependent[nI],cVersEnvio)
				     	cXml += '<nmDep>'		+ aDependent[nI,2]	+ '</nmDep>'
				     	cXml += '<dtNascto>'		+ iif (valtype(aDependent[nI,3]) == "D",DTOS(aDependent[nI,3]),aDependent[nI,3]) 	+ '</dtNascto>'
				     	cXml += '<cpfDep>'		+ aDependent[nI,4]	+ '</cpfDep>'
				     	cXml += '<depIRRF>'		+ aDependent[nI,5]	+ '</depIRRF>'
				     	cXml += '<depSF>'	    + aDependent[nI,6]  + '</depSF>'
						//Dependente Incapaz
						//Se RB_TPDEP for igual a 5 ou 11 = <incTrab> S </incTrab>
						//Se RB_INCT  for igual a 1 = <incTrab> S </incTrab>
				     	if (aDependent[nI,1] $ "05|11") .OR. (aDependent[nI,9] == "S")
					     	cXml += '<incTrab>S</incTrab>'
					    else
					     	cXml += '<incTrab>N</incTrab>'
						Endif						     	 
				     	cXml += '</dependente>'
				     Next nI				     	 
		     	
		     	Else
		     	   	cXml += '<dependente>'
				   	cXml += '</dependente>'
				Endif 	
				If !(cVersEnvio >= "2.4")	
					//APOSENTADORIA				     	
					cXml += '<aposentadoria>'
					cXml += '<trabAposent>'		+ IIf(M->RA_EAPOSEN=='1','S','N') + '</trabAposent>'
					cXml += '</aposentadoria>'
				EndIf
			//CONTATO				     																				 								 			
		     	cXml += '<contato>'
		     	cXml += '<fonePrinc>'		+ cFonePrinc				+ '</fonePrinc>'
		     	cXml += '<foneAlternat>'		+ cFoneAltern				+ '</foneAlternat>'
		     	cXml += '<emailPrinc>'		+ M->RA_EMAIL		+ '</emailPrinc>'
		     	cXml += '<emailAlternat>'	+ M->RA_EMAIL2 	+ '</emailAlternat>'
		     	cXml += '</contato>'
		    Endif
		    		
	     	if cReg == 'S2205'
				cXml += '</dadosTrabalhador>'
				cXml += '</alteracao>'
				cXml += '</evtAltCadastral>' 
			else
				if cReg == 'S2200' .or. cReg == 'S2100'
					cXml += '</trabalhador>'
				Endif
						//VINCULO						
						If cReg == 'S2200' .or. cReg == 'S2100'
							cXml += '<vinculo>'
				   			cXml += '<matricula>' + cCodUn + '</matricula>'
				   	EndIf
				   		
						If nTpRegTrab > 0
							cXml += '<tpRegTrab>' + '2' + '</tpRegTrab>'
						Else
							cXml += '<tpRegTrab>' + '1' + '</tpRegTrab>'
						Endif
										     	
				     	cXml += '<tpRegPrev>' + M->RA_TPPREVI + '</tpRegPrev>'
						if cReg == 'S2200'
					     	cXml += '<nrRecInfPrelim>'   + ""							+ '</nrRecInfPrelim>' //chris - verificar
		 			    Endif

						If cVersEnvio >= "2.3"    
							//Define de onde vem o registro: Carga ou Admiss„o 
							cXml += '<cadIni>'+ AllTrim( cOrigem ) +'</cadIni>'
						EndIf		    
				//INFO REGIME TRABALHO
					     cXml += '<infoRegimeTrab>'
					     
					//---------------------------
					//| Celetista ou Estatut·rio
					//---------------------------
					If nTpRegTrab == 0
						//INFO CELETISTA
					   cXml += '<infoCeletista>'
						if cReg == 'S2200' .or. cReg == 'S2100'
						    cXml += '<dtAdm>' 	  + dTOS(dAdmissao)		+ '</dtAdm>'
						    cXml += '<tpAdmissao>' + IIf(nTotVinc>0, aVinculoT[1,1],"1") + '</tpAdmissao>'
						    cXml += '<indAdmissao>'+ IIf(nTotVinc>0, aVinculoT[1,2],"1") + '</indAdmissao>'
						Endif
					    cXml += '<tpRegJor>'	  + M->RA_TPJORNA				+ '</tpRegJor>'
					    cXml += '<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
						If !EMPTY(M->RA_SINDICA) .AND. LEN(aSind) > 0
							nPosSind := aScan(aSind,{|x| x[1] == FWxFilial("RCE", cFilTrab) .AND. x[2] ==M->RA_SINDICA})
						    cXml += '<dtBase>'	        + IIf (nPosSind > 0, aSind[nPosSind,4], "")	+ '</dtBase>'
						    cXml += '<cnpjSindCategProf>'+ IIf (nPosSind > 0, aSind[nPosSind,3], "")	+ '</cnpjSindCategProf>'
					    Endif
					    
						if cReg == 'S2200' .or. cReg == 'S2100'
							//FGTS
						    cXml += '<FGTS>'
						    cXml += '<opcFGTS>' 	  + nOptante					+ '</opcFGTS>'
						    cXml += '<dtOpcFGTS>'  + IIF(lGravaOpc, dTOS(dOpcao), "")	+ '</dtOpcFGTS>'
						    cXml += '</FGTS>'
    
							//TRABALHADOR TEMPOR¡RIO
							If M->RA_TPCONTR == '2'
								aAreaRBW := RBW->(GetArea())
								dbSelectArea("RBW")
								RBW->(dbSetOrder(1))
								
								If RBW->(dbSeek(cFilTrab+M->RA_MAT)) .Or. FunName() == "GPEA927"
								    cXml += '					<trabTemporario>'
									    cXml += '						<hipLeg>' + cMotSubs				+ '</hipLeg>'
									    cXml += '						<justContr>' + cJustRBW 			+ '</justContr>'
									    cXml += '						<tpInclContr>' + cTpContRBW		+ '</tpInclContr>' 
									    cXml += '						<ideTomadorServ>'
									    cXml += '							<tpInsc>' + cTpInscRBW			+ '</tpInsc>'
									    cXml += '							<nrInsc>' + cInscRBW				+ '</nrInsc>'
									    cXml += '						</ideTomadorServ>'
									    
									    //Se a inscriÁ„o do tomador foi preenchida e for diferente da insriÁ„o da empresa gera no XML
									    If !Empty(cInsctRBW) .And. cInsctRBW <> cInscRBW
									    	cXml += '						<ideEstabVinc>'
									    	cXml += '							<tpInsc>' + cTpInstRBW			+ '</tpInsc>'
									    	cXml += '							<nrInsc>' + cInsctRBW			+ '</nrInsc>'
									    	cXml += '						</ideEstabVinc>'
									    Endif
									    
									    If cMotSubs == "1"
										    cXml += '						<ideTrabSubstituido>'
										    cXml += '							<cpfTrabSubst>' 	+ cCPFSubs	+ '</cpfTrabSubst>'
										    cXml += '						</ideTrabSubstituido>'						    
											If !Empty(cCPF_2RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_2RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_3RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_3RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_4RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_4RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_5RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_5RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_6RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_6RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_7RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_7RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_8RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_8RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
											If !Empty(cCPF_9RBW)
												cXml += '						<ideTrabSubstituido>'
										    	cXml += '							<cpfTrabSubst>' 	+ cCPF_9RBW	+ '</cpfTrabSubst>'
										    	cXml += '						</ideTrabSubstituido>'
											Endif
										Endif

								    cXml += '					</trabTemporario>'
							    EndIf
							    RestArea(aAreaRBW)	
							Endif
							
							//APRENDIZ
							/*A TAG voltada para aprendiz foi retirada devido a:
							De acordo com o MOS, ela sÛ dever· ser gerada para entidades educativas sem 
							fins lucrativos. para os demais empregradores, n„o dever· ser informada

							If M->RA_CATEFD == '103'
								cXml += '					<aprend>'
								cXml += '						<tpInsc>1</tpInsc>'
								nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFilTrab)})
								cXml += '						<nrInsc>'+aEstb[nPosEstb][2]+'</nrInsc>'
								cXml += '					</aprend>'
							Endif
							*/
						Endif					    	  	  
					   cXml += '</infoCeletista>'
					
					//ESTATUTARIO
					Else
						//Se ele conseguiu alimentar as variaveis relacionadas a Agente Publico
						cXml += '<infoEstatutario>'
						cXml += '	<indProvim>' + cIndProv + '</indProvim>'
						cXml += '	<tpProv>' + cTpProv + '</tpProv>'
						cXml += '	<dtNomeacao>' + dDtNome + '</dtNomeacao>'
						cXml += '	<dtPosse>' + dDtPosse + '</dtPosse>'
						cXml += '	<dtExercicio>' + dDtExerc + '</dtExercicio>'
						cXml += '	<tpPlanRP>' + cTpPlanRP + '</tpPlanRP>'
						cXml += '	<infoDecJud>'
						cXml += '		<nrProcJud>' + nNrPrcJd + '</nrProcJud>'
						cXml += '	</infoDecJud>'
						cXml += '</infoEstatutario>'

					EndIf						 
				       cXml += '</infoRegimeTrab>'
				       
					//CONTRATO				     	
				     	cXml += '<infoContrato>'
				     	
						//AGENTE PUBLICO COMISSIONADO
						//AlimentaÁ„o de TAG (FILIAL + FUNCAO) de acordo com Carga Inicial
						If lCargSQ3
							If lFilCargo
								cXml += '<codCargo>'  		+ xFilial("SQ3",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
							Else
								cXml += '<codCargo>'  		+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
							Endif

							If lFilFuncao
								cXml += '<codFuncao>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
							Else
								cXml += '<codFuncao>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
							Endif
						Else
							If lAgntPub
								If ( cTpProv == "2" ) //2 - NomeaÁ„o em cargo em comiss„o; //S-1040
									If lFilFuncao
										cXml += '<codFuncao>'  		+ xFilial("SRJ",cFilTrab)+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
									Else
										cXml += '<codFuncao>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
									Endif
								Else 
									If lFilFuncao
										cXml += '<codCargo>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
									Else
										cXml += '<codCargo>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
									Endif
								EndIf
							Else //S-1030
								If lFilFuncao
									cXml += '<codCargo>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
								Else
									cXml += '<codCargo>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
								Endif							
							EndIf
						Endif
				     	cXml += '<codCateg>'  	+ M->RA_CATEFD	+ '</codCateg>'
				     	
						If lAgntPub
							cXml += '<codCarreira>' + xFilial("RS9",cFilTrab) + cCodCarr + '</codCarreira>'
							cXml += '<dtIngrCarr>' + dDtIngCar + '</dtIngrCarr>'
						EndIf
				     	
					//REMUNERA«√O				     	
				     	cXml += '<remuneracao>'
				     	cSalario	:= transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
				     	cXml += '<vrSalFx>' 	+ cSalario	+ '</vrSalFx>'
				     	cXml += '<undSalFixo>'+ cPgtoTrab + '</undSalFixo>'
				     	If cVersEnvio >= "2.3" .And. lDesRem .And. !Empty(Alltrim(M->RA_DESEPS))
							cXml += '<dscSalVar>'+ Alltrim(M->RA_DESEPS) + '</dscSalVar>'
						Else 
							cXml += '<dscSalVar>'+ ""						+ '</dscSalVar>'
						EndIf
				     	cXml += '</remuneracao>'
				     	  
					//DURA«√O				     	
				     	cXml += '<duracao>'
				     	cXml += '<tpContr>' 	+ IIF(Empty(M->RA_TPCONTR) .Or. M->RA_TPCONTR == "3" ,"1",M->RA_TPCONTR)	+ '</tpContr>'
				     	cXml += '<dtTerm>'	+ DtoS(M->RA_DTFIMCT)	+ '</dtTerm>'
						If( M->RA_TPCONTR $ "2" ) //Tipo de Contrato DETERMINADO
							cXml += '<clauAssec>' + Iif( AllTrim( M->RA_CLAURES ) == "1", "S", "N" ) + '</clauAssec>'
						EndIf
				     	cXml += '</duracao>'
				     	
						//LOCAL DE TRABALHO				 
			           If (M->RA_TPCONTR == '2' .And. cVersEnvio < "2.3") .OR. M->RA_TPCONTR <> '2' .Or. (M->RA_TPCONTR == '2' .And. M->RA_CATEFD <> '106' .And. cVersEnvio >= "2.3")//se for tempor·rio, vai gerar somente se vers„o anterior a 2.3 	
						     	cXml += '<localTrabalho>'
							    cXml += '<localTrabGeral>'
						     	cXml += '<tpInsc>' 	+ cTpInscr					+ '</tpInsc>'
						     	cXml += '<nrInsc>'	+ cInscr					+ '</nrInsc>'
						     	cXml += '<descComp>' + cDescCTT               + '</descComp>'
						     	cXml += '</localTrabGeral>'
						     	cXml += '</localTrabalho>'
                     ElseIf (M->RA_TPCONTR == '2' .And. M->RA_CATEFD == '106' .And. cVersEnvio >= "2.3") .And. lRbwLoct .And. !Empty(cLoct_RBW)
                            If lSV6
 									aAreaSV6 := SV6->(GetArea())
									dbSelectArea("SV6")
									SV6->(dbSetOrder(1))								
								   If SV6->(dbSeek(xFilial("SV6",cFilTrab)+cLoct_RBW))
		 						     	cXml += '<localTrabalho>'
									    cXml += '<localTrabDom>'
								     	cXml += '<tpLograd>' + Alltrim(SV6->V6_LOGRT) + '</tpLograd>'
								     	cXml += '<dscLograd>' + Alltrim(SV6->V6_LOGDS) + '</dscLograd>'
								     	cXml += '<nrLograd>' + SV6->V6_LOGNU + '</nrLograd>'
								     	cXml += '<complemento>'	+ Alltrim(SV6->V6_LOGC) + '</complemento>'
								     	cXml += '<bairro>' + Alltrim(SV6->V6_BAIRRO) + '</bairro>'
								     	cXml += '<cep>' + SV6->V6_CEP + '</cep>'
								     	cXml += '<codMunic>' + SV6->V6_CODMU	 + '</codMunic>'
								     	cXml += '<uf>' + SV6->V6_ESTAD + '</uf>'						     	
								     	cXml += '</localTrabDom>'
								     	cXml += '</localTrabalho>'
									EndIf
									RestArea(aAreaSV6)
                            EndIf
                     EndIf
				     	  		
					//HOR¡RIO CONTRATUAL				     	
				     	If M->RA_TPJORNA $ "1|2|4" 
					     	cXml += '<horContratual>'
							cXml += '<qtdHrsSem>'+ Str(Int(M->RA_HRSEMAN)) + '</qtdHrsSem>'
					     	cXml += '<tpJornada>'+ cTpJorn					+ '</tpJornada>'
					     	cXml += '<dscTpJorn>'+ cDscJorn					+ '</dscTpJorn>'
					     	If cVersEnvio >= '2.4'
						     	If M->RA_HOPARC == "2" 
						     		cXml += '					<tmpParc>0</tmpParc>'
								Else
						     		If M->RA_HRSEMAN > 0 .And. M->RA_HRSEMAN <= 25 .And. cCatEFD == "104"
						     		    cXml += '					<tmpParc>1</tmpParc>'
						     		ElseIf M->RA_HRSEMAN > 0 .And. M->RA_HRSEMAN <= 26  .And. cCatEFD <> "104"  								     		
						     		    cXml += '					<tmpParc>3</tmpParc>'
						     		ElseIf M->RA_HRSEMAN > 26 .And. M->RA_HRSEMAN <= 30 .And. cCatEFD <> "104"  
						     		    cXml += '					<tmpParc>2</tmpParc>'
						     		Else
						     		    cXml += '					<tmpParc>0</tmpParc>'
						     		EndIf    
								Endif
							Else
						     	If M->RA_HOPARC == "1" 
						     		cXml += '					<tmpParc>S</tmpParc>'
								Else
						     		cXml += '					<tmpParc>N</tmpParc>'
								Endif
							EndIf	
							
							If Len(aTurno) > 99
								nVzsTurno := 99
							Else
								nVzsTurno := Len(aTurno)
							Endif
							
					     	For nI := 1 to nVzsTurno
						    	cXml += '<horario>'
				 			 	cDia := AllTrim(Str(Val(aTurno[nI,2])-1))
					     		cXml += '<dia>' 			+ cDia + '</dia>'
					     		cXml += '<codHorContrat>'+ aTurno[nI,1] + '</codHorContrat>'
					     		cXml += '</horario>'
					     	Next nI

					     	cXml += '</horContratual>'
				     	Endif
				     	
					//ALVARA JUDICIAL				     	
				     	If !EMPTY(M->RA_NJUD14)
					     	cXml += '				<alvaraJudicial>'
					     	cXml += '					<nrProcJud>'+ M->RA_NJUD14	+ '</nrProcJud>'
					     	cXml += '				</alvaraJudicial>'
				     	Endif	
                        If IsInCallStack("f933Comm")
                            cXml += cXMLS33                
                        ElseIf FindFunction("GPEA933") .And. Chkfile("SVA")
                            cXml+= fVerSVA()
                        EndIf     	     			     	  
			 	     	cXml += '			</infoContrato>'
	
				     	if cReg == 'S2200' .or. cReg == 'S2100'
		 				//SUCESSAO DE VINCULOS	
							If Len(aVinculoT) > 0 .And. aVinculot[1,1] != "1"     	
					     		cXml += '<sucessaoVinc>'
								cXml += '<cnpjEmpregAnt>'+ aVinculoT[1,4]	+ '</cnpjEmpregAnt>'
								cXml += '<matricAnt>'+ aVinculoT[1,5]	+ '</matricAnt>'
								If cVersEnvio >= "2.4"
								    cXml += '<dtTransf>'	+ dtos(aVinculoT[1,8])	+ '</dtTransf>'
								Else
									cXml += '<dtIniVinculo>'	+ dtos(aVinculoT[1,6])	+ '</dtIniVinculo>'
								EndIf
								cObsVinc := fSubst(aVinculoT[1,7])
								cXml += '<observacao>'+ cObsVinc+ '</observacao>'				     	
					     		cXml += '</sucessaoVinc>'
				    	 	Endif
				    	Endif

						//Utilizado no Layout 2.3 (UnificaÁ„o do S2100 e S2200)
						If ( cVersEnvio >= "2.3" )
								//AFASTAMENTO				     	
								If Len(aAfastam) > 0
								 	cXml += '			<afastamento>'
									cXml += '				<dtIniAfast>'	+ aAfastam[1,1]	+ '</dtIniAfast>'
									cXml += '				<codMotAfast>'	+ aAfastam[1,2]	+ '</codMotAfast>'
									cXml += '			</afastamento>'
								Endif
									
								//DESLIGAMENTO
								If !Empty(M->RA_DEMISSA)
									cXml += '			<desligamento>'
									cXml += '				<dtDeslig>'	+ DtoS(M->RA_DEMISSA) + '</dtDeslig>'
									cXml += '			</desligamento>'
								EndIf
					    	EndIf
					    	
							 If cVersEnvio < "2.3"
								//ASO  
					     		If Len(aASO) > 0
						     		cXml += '<infoASO>'
						     		cXml += '<dtAsoAdm>'+ aAso[1,1]	+ '</dtAsoAdm>'
						     		cXml += '<nrCRM>'	+ aAso[1,3]+ '</nrCRM>'
						     		cXml += '<ufCRM>'	+ aAso[1,2] + '</ufCRM>'
						     		cXml += '</infoASO>'
								Endif
							EndIf
			
				   	if cReg == 'S2205'  
						cXml += '</dadosTrabalhador>'
						cXml += '</alteracao>' 
						cXml += '</evtAltCadastral>' 
					elseif cReg == 'S2200' 
						cXml += '</vinculo>' 
						cXml += '</evtAdmissao>'
					elseif cReg == 'S2100' 
						cXml += '</vinculo>' 
						cXml += '</evtCadInicial>'
					Endif
	 		endif						
	 		cXml += '</eSocial>'
	 	Else
	 		lGravou := .F.
	 		//##"AtenÁ„o"##"Categoria n„o pode ser branca"
	 		Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0064), 1, 0 )
	 	EndIf
//Fim do XML 
		If !Empty(cTFilial) .And. IsInCallStack("Gpea180Prc")
		  cFilEnv:= cTFilial 
		EndIf	 
		//Realiza geraÁ„o de XML na System
		GrvTxtArq(alltrim(cXml))
					
		//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2			 							 	
			If ( Len(aErros) > 0 ) .AND. FUNNAME() <> "GPEM023"
				//##atencao##"Funcionario: "##"N„o enviado ao TAF"
				if !IsInCallStack("f927Comm")
				    Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], 1, 0 )
                   EndIf				
				lGravou := .F.
			Else
				aErros := TafPrepInt( cEmpAnt, If(FunName() == "GPEA180", cTFilial, cFilEnv), cXml,, "1", cReg,,,,,,, cFilDe)
				If Len( aErros ) > 0
					If !IsInCallStack("GPEM023") .And. !IsInCallStack("f927Comm")
						Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], 1, 0 )
					EndIf
					lGravou := .F.
				EndIf
			EndIf
		EndIf
	End Transaction
EndIf

RestArea(aArea)
Return lGravou

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fInt2300 ∫Autor  ≥Marcos Coutinho Araujo ∫ Data ≥  09/05/17 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Admissao Trab sem Vinculo                         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM026-                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fInt2300(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,aDadosXml,cVersEnvio,lCadEst, oMdlRFS,aErros,aFilial)
Local aArea			:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv		:= ""
Local aErros 		:= {}
Local cEstCivi		:= GpeEstCivi("2")
Local aEstCivi		:= GpeEstCivi("1")
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30'},{'31'}, {'35'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= GpeUndSalFixo ()
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local aAfastam 		:= {}
Local nPosAfast		:= 0
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T. 
Local lFilCargo		:= .T.
Local CodUnico		:= ""
Local dDataRefP 	:= CTOD("")
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea()) 
Local aAreaQuery	:= ""
Local cCatEFD		:= ""
Local cOrigem		:= ""
Local lGravou 		:= .T.
Local cFilTrab		:= If(Empty((cAliasSRA)->RA_FILIAL) , cFilAnt, (cAliasSRA)->RA_FILIAL )
Local lPriHab		:= SRA->(ColumnPos("RA_DTINCON")) > 0
Local lDesRem		:= SRA->(ColumnPos("RA_DESEPS")) > 0
Local lTAGFGTS		:= .F.
Local lGravaOpc		:= .T.
Local cTurno		:= ""
Local lTpJorn		:= .T.
Local cDescJorn		:= ""
Local cCatAux		:= "201|202|305|721|722|731|734|738|761|"
Local cPgtoTrab		:= ""
Local dDtCorte		:= SuperGetMV("MV_DTCGINI",nil,DDATABASE)

Default oMdlRFS		:= Nil
Default lAltCad		:= .F.
Default nOpca		:= 0
Default cReg		:= "S2300"
Default cTFilial	:= ""
Default aDadosXml	:= {}
Default cVersEnvio	:= "2.2"
Default lCadEst		:= .F.
Default aFilial		:= {}

If Len(aFilial) > 0
	aFilInTaf := aFilial[1,1]
	aArrayFil := aFilial[1,2]
	cFilEnv	  := aFilial[1,3]
Else
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
EndIf
		
If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf
if FunName()=="GPEM023"
	//Responsavel por alimentar a tag <CadIni>
	cOrigem := "S" //Vinda da Carga Inicial

	RegToMemory("SRA",,,.F.)
	//Verificar os dados de afastamento (somente para carga inicial)
	aAfastam 	:= fGM23Afast(cFilTrab, M->RA_MAT, dDataRefP)
	nPosAfast	:= aScan(aAfastam,{|x| Alltrim(x[2]) == "32"})

	If( nPosAfast > 0 )
		aAdd( aErros, "AFAST" )
		lGravou	:= .F.	
	EndIf
   dAdmissao := M->RA_ADMISSA
	If dAdmissao < dDtCorte 
	    cOrigem := "S" //Vinda da Carga Inicial
	Else
	    cOrigem := "N" //Vindo da Admissao
	EndIf
Else
	cOrigem := "N" //Vindo da Admissao
EndIf




dDataRefP := Date()

lFilFuncao	:= fGM23Func()
lFilCargo	:= fGM23Func("SQ3","Q3")
aSind		:= fGM23Sind() 
aCC			:= fGM23CTT()	
aEstb		:= fGM23SM0(.T.,.T.) 
						
lMemo		:= .F.
			
Begin Transaction

	//Atribui os registro do Funcionario/Autonomo a variavel de memoria
	If(FunName() == "GPEA020")   .or.  IsInCallStack("FEFD1200") 
		RegToMemory("SRA",,,.F.)	
	EndIf

	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD

	//TRABALHADOR
	cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
	cNomTrab := FSubst(cNomAux)
	nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
	nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
	nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
	//NASCIMENTO
	cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
	//DOCUMENTOS
	nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
	//INFO DEFICI NCIA
	#IFNDEF TOP 
		If ALLTRIM(M->RA_OBSDEFI) <> ""
			lMemo 	:= .T. 
			cObsDef	:= M->RA_OBSDEFI
		EndIf
	#ENDIF
		
	//DEPENDENTES
	aDependent:= {}
	If(FunName() == "GPEA020")
		aDependent := aDadosXml
	Else
		aDependent:= fGM23Dep(cFilTrab, M->RA_MAT)
	EndIf
	
	//CONTATO
	If !Empty(M->RA_DDDFONE)
		cFonePrinc := "0" + ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
	Else
		If !Empty( M->RA_TELEFON )
			cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
		EndIf
	EndIf
	cFonePrinc := AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
	
	If !Empty(M->RA_DDDCELU)
		cFoneAltern := "0" + ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
	Else
		If !Empty( M->RA_NUMCELU )
			cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
		EndIf
	EndIf	
	cFoneAltern := AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))	

	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	aVinculoT 	:= fGM23Vinc(cFilTrab, M->RA_MAT, cVersEnvio)
	fGM23Estag(cFilTrab,M->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord, lCadEst, oMdlRFS )
	nTotVinc 	:= LEN(aVinculoT)	
	
	//Verifica se deve gerar as TAGS do FGTS
	If !empty(M->RA_OPCAO) .And. M->RA_CATEFD == '721'
		dOpcao := M->RA_OPCAO
		lTAGFGTS := .T.
		
		If dOpcao >= STOD('19881004')
			lGravaOpc := .T.
		Endif				
							
		//Optante pelo FGTS
		If 	dOpcao >= STOD('19881004')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				
	
	//----------------------------
	//| REMUNERACAO
	//| Realizando a lÛgica do C·lculo de Sal·rio
	//--------------------------------------------
	cPgtoTrab := fGetTpPagto(M->RA_TIPOPGT, M->RA_CATFUNC, fGetValCpo( "RA_SALARIO" ) )
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFilTrab)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HOR¡RIO CONTRATUAL
	if Empty((cAliasSRA)->RA_TNOTRAB)
        aTurno    := fGM23Tur("SRA",M->RA_TNOTRAB,M->RA_REGRA, M->RA_SEQTURN, IIF(Empty(cTFilial), cFilTrab,cTFilial) )
    Else
        aTurno    := fGM23Tur("SRA",,,, IIF(Empty(cTFilial), cFilTrab,cTFilial) )
    EndIf
	fGrvHorTAF("SRA",cFilTrab)
	
	//Procura Turno
	cTpJorn := ""
	cDescJorn := ""
	cTurno	:= M->RA_TNOTRAB
	lTpJorn:= fTpJorn(cTurno,@cTpJorn,@cDescJorn,cVersEnvio,cFilTrab)
		
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA $ "1|2|4" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
//InÌcio da GeraÁ„o do XML
	If !(EMPTY(cFilEnv))

	 	//GeraÁ„o do registro S-2300	
	 	If !Empty( cCatEFD )
			cXml += '<eSocial>'
			cXml += '	<evtTSVInicio>'

			//------------------------
			//| Dados do Trabalhador
			//------------------------
			cXml += '		<trabalhador>'
			cXml += '			<cpfTrab>' + Alltrim( M->RA_CIC ) + '</cpfTrab>'
			cXml += '			<nisTrab>' + ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
			cXml += '			<nmTrab>' + AllTrim(cNomTrab) + '</nmTrab>'
			cXml += '			<sexo>' + AllTrim( M->RA_SEXO ) + '</sexo>'
			cXml += '			<racaCor>' + IIf( nPosRacaCor > 0, aRacaCor[nPosRacaCor,2], "") + '</racaCor>'

			If ( nPosEC > 0 )
				cXml += '<estCiv>' 		+ aEstCivi[nPosEC,2] + '</estCiv>'
			Else
				cXml += '<estCiv>' 		+ '' + '</estCiv>'
			EndIf
			
			cXml += '			<grauInstr>' + IIf( nPosInstr > 0, aInstrucao[nPosInstr,2], "") + '</grauInstr>'
			cXml += '			<nmSoc>'	+ ALLTRIM(M->RA_NSOCIAL) + '</nmSoc>'
			
			//----------------------------
			//| Nascimento do Trabalhador
			//----------------------------
			cXml += '			<nascimento>'
			cXml += '				<dtNascto>' + DtoS( M->RA_NASC ) + '</dtNascto>'
				If M->RA_CPAISOR=="01058" .AND. M->RA_NATURAL != "EX"
					If !Empty(M->RA_CODMUNN)
						cXml += '				<codMunic>'    	+ ALLTRIM(M->RA_CODMUNN)+ '</codMunic>'
					EndIf

					cXml += '				<uf>'	+ M->RA_NATURAL + '</uf>'
				Endif
			cXml += '				<paisNascto>' + fM23Pais( AllTrim( M->RA_CPAISOR ) ) + '</paisNascto>'
			cXml += '				<paisNac>' + fM23Pais( AllTrim( M->RA_NACIONC ) ) + '</paisNac>'
			cXml += '				<nmMae>'	+ M->RA_MAE			+ '</nmMae>' 
			cXml += '				<nmPai>'	+ M->RA_PAI			+ '</nmPai>'
			cXml += '			</nascimento>'
			
			//----------------------------
			//| Documentos do Trabalhador
			//----------------------------
			cXml += '			<documentos>'
			
			//CTPS
			cXml += '				<CTPS>'
			cXml += '					<nrCtps>' + AllTrim( M->RA_NUMCP ) + '</nrCtps>'
			cXml += '					<serieCtps>' + AllTrim( M->RA_SERCP ) + '</serieCtps>'
			cXml += '					<ufCtps>' + AllTrim( M->RA_UFCP ) + '</ufCtps>'
			cXml += '				</CTPS>'
			
			//RIC
			cXml += '				<RIC>'
			cXml += '					<nrRic>' + M->RA_NUMRIC + '</nrRic>'
			cXml += '					<orgaoEmissor>' + M->RA_EMISRIC + '</orgaoEmissor>'
			cXml += '					<dtExped>' + DtoS(M->RA_DEXPRIC) + '</dtExped>'
			cXml += '				</RIC>'
						
			//RG
			cXml += '				<RG>'
	     	cXml += '					<nrRg>'  	  + Substr(ALLTRIM(M->RA_RG),1,14) + '</nrRg>'
	     	cXml += '					<orgaoEmissor>'+ M->RA_RGEXP		+ '</orgaoEmissor>'
	     	cXml += '					<dtExped>'	  + DtoS(M->RA_DTRGEXP)+ '</dtExped>'
			cXml += '				</RG>'
			
			//RNE
			cXml += '				<RNE>'
		   cXml += '					<nrRne>' + M->RA_RNE	+ '</nrRne>'
		   cXml += '					<orgaoEmissor>' + M->RA_RNEORG + '</orgaoEmissor>'
		   cXml += '					<dtExped>' + DtoS(M->RA_RNEDEXP) + '</dtExped>'
			cXml += '				</RNE>'
			
			//OC

			cXml += '				<OC>'
	     	cXml += '					<nrOc>' + M->RA_CODIGO + '</nrOc>' 			 				 			 		
			cXml += '					<orgaoEmissor>' + M->RA_OCEMIS + '</orgaoEmissor>'
			cXml += '					<dtExped>' + DtoS(M->RA_OCDTEXP) + '</dtExped>'
			cXml += '					<dtValid>' + DtoS(M->RA_OCDTVAL) + '</dtValid>'		 					 		
			cXml += '				</OC>'
			
			//CNH
			cXml += '				<CNH>'
			cXml += '					<nrRegCnh>' + AllTrim( M->RA_HABILIT ) + '</nrRegCnh>'
			cXml += '					<dtExped>' + DtoS(M->RA_DTEMCNH)	+ '</dtExped>'
			cXml += '					<ufCnh>' + AllTrim( M->RA_UFCNH ) + '</ufCnh>'
			cXml += '					<dtValid>' + DtoS(M->RA_DTVCCNH) + '</dtValid>'
			If cVersEnvio >= "2.3" .And. lPriHab .And. !Empty(DtoS(M->RA_DTINCON))
			    cXml += '					<dtPriHab>'	+ DtoS(M->RA_DTINCON) + '</dtPriHab>'
			Else
			    cXml += '					<dtPriHab>'	+ "" + '</dtPriHab>'
			EndIf
			cXml += '					<categoriaCnh>' + IIf( nPosCCNH > 0 , aCatCNH[nPosCCNH,2] , "") + '</categoriaCnh>'
			cXml += '				</CNH>'
			cXml += '			</documentos>'
			
			//---------------------------
			//| Endereco do Trabalhador
			//---------------------------
			cXml += '			<endereco>'
			If Empty( M->RA_RESEXT ) .OR. M->RA_RESEXT == '2'
				//Nacional
				cXml += '				<brasil>'
				cXml += '					<tpLograd>' + AllTrim( M->RA_LOGRTP ) + '</tpLograd>'
				cXml += '					<dscLograd>' + AllTrim( M->RA_LOGRDSC ) + '</dscLograd>'
				cXml += '					<nrLograd>' + Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N") + '</nrLograd>'
				cXml += '					<complemento>'	+ M->RA_COMPLEM + '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '					<bairro>' + M->RA_BAIRRO + '</bairro>'
				cXml += '					<cep>' + M->RA_CEP + '</cep>'
				cXml += '					<codMunic>' + AllTrim( M->RA_CODMUN ) + '</codMunic>'
				cXml += '					<uf>' + M->RA_ESTADO + '</uf>'
				cXml += '				</brasil>'
			Else
				//Internacional
				cXml += '				<exterior>'
				cXml += '					<paisResid>' + fM23Pais(ALLTRIM(M->RA_PAISEXT)) + '</paisResid>'
				cXml += '					<dscLograd>' + AllTrim( M->RA_LOGRDSC ) + '</dscLograd>'
				cXml += '					<nrLograd>' + Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N" ) + '</nrLograd>'
				cXml += '					<complemento>'	+ M->RA_COMPLEM + '</complemento>'
				cXml += '					<bairro>' + M->RA_BAIRRO + '</bairro>'
				cXml += '					<nmCid>' + AllTrim( M->RA_MUNICIP ) + '</nmCid>'
				cXml += '					<codPostal>' + M->RA_CPOSTAL + '</codPostal>'
				cXml += '				</exterior>'
			EndIf
			cXml += '			</endereco>'
			
			//----------------------------
			//| Estrangeiro (Trabalhador)
			//----------------------------
			If( M->RA_CPAISOR <> "01058" .AND. !Empty( M->RA_CPAISOR ) )
				cXml += '			<trabEstrangeiro>'
				cXml += '				<dtChegada>' + DtoS(M->RA_DATCHEG) + '</dtChegada>'
				
				If Val(M->RA_CLASEST) == 0
					cXml += '<classTrabEstrang> </classTrabEstrang>'
				Else						 
					cXml += '<classTrabEstrang>'+Alltrim(Str(Val(M->RA_CLASEST))) + '</classTrabEstrang>'
				Endif
				
				If( !Empty( M->RA_CASADBR ) )
					cXml += '				<casadoBr>' + Iif( M->RA_CASADBR == "1" , "S", "N") + '</casadoBr>'
				EndIf
				
				If( !Empty( M->RA_FILHOBR ) )
					cXml += '				<filhosBr>' + Iif( M->RA_FILHOBR == "1" , "S", "N") + '</filhosBr>'
				EndIf
				cXml += '			</trabEstrangeiro>'
			EndIf		
			//----------------------------
			//| Deficiencia Trabalhador
			//----------------------------
			If lMemo .OR. M->RA_PORTDEF <> "******" 
				cXml += '			<infoDeficiencia>'
		     	cXml += '				<defFisica>'		+ IIf (AT("1",M->RA_PORTDEF) > 0 , "S" , "N") + '</defFisica>'
		     	cXml += '				<defVisual>'		+ IIf (AT("3",M->RA_PORTDEF) > 0 , "S" , "N") + '</defVisual>'
		     	cXml += '				<defAuditiva>'		+ IIf (AT("2",M->RA_PORTDEF) > 0 , "S" , "N") + '</defAuditiva>'
		     	cXml += '				<defMental>'		+ IIf (AT("4",M->RA_PORTDEF) > 0 , "S" , "N") + '</defMental>'
		     	cXml += '				<defIntelectual>'	+ IIf (AT("5",M->RA_PORTDEF) > 0 , "S" , "N") + '</defIntelectual>'
		     	cXml += '				<reabReadap>'		+ IIf (AT("6",M->RA_PORTDEF) > 0 , "S" , "N") + '</reabReadap>'
		     	cXml += '				<observacao>'		+ cObsDef											 	 + '</observacao>'
				cXml += '			</infoDeficiencia>'
			Endif

			//----------------------------
			//| Dependentes Trabalhador
			//----------------------------
			If Len(aDependent) > 0
				For nI:= 1 To Len(aDependent)
					cXml += '			<dependente>'
					cXml += fTpDep(aDependent[nI],cVersEnvio)
					cXml += '				<nmDep>' + aDependent[nI,2] + '</nmDep>'
					cXml += '				<dtNascto>' +  iif (valtype(aDependent[nI,3]) == "D",DTOS(aDependent[nI,3]),aDependent[nI,3])      + '</dtNascto>'
					cXml += '				<cpfDep>' + aDependent[nI,4] + '</cpfDep>'
					cXml += '				<depIRRF>' + aDependent[nI,5] + '</depIRRF>'
					cXml += '				<depSF>' + aDependent[nI,6] + '</depSF>'
					//Dependente Incapaz
					//Se RB_TPDEP for igual a 5 ou 11 = <incTrab> S </incTrab>
					//Se RB_INCT  for igual a 1 = <incTrab> S </incTrab>
			     	if (aDependent[nI,1] $ "05|11") .OR. (aDependent[nI,9] == "S" )
				     	cXml += '				<incTrab>S</incTrab>'
				    else
				     	cXml += '				<incTrab>N</incTrab>'
					Endif
					cXml += '			</dependente>'
				Next nI				     	 
			Endif
			
			//----------------------------
			//| Contatos trabalhador
			//----------------------------
			cXml += '			<contato>'
			cXml += '				<fonePrinc>' + AllTrim( cFonePrinc ) + '</fonePrinc>'
			cXml += '				<foneAlternat>' + Alltrim( cFoneAltern ) + '</foneAlternat>'
			cXml += '				<emailPrinc>' + AllTrim( M->RA_EMAIL ) + '</emailPrinc>'
			cXml += '				<emailAlternat>' + AllTrim( M->RA_EMAIL2 ) + '</emailAlternat>'
			cXml += '			</contato>'
			cXml += '		</trabalhador>'
			
			//----------------------------
			//| Dados TSV Inicio
			//----------------------------
			cXml += '		<infoTSVInicio>'
			If cVersEnvio >= "2.4"    
				//Define de onde vem o registro: Carga ou Admiss„o 
				cXml += '			<cadIni>'+ AllTrim( cOrigem ) +'</cadIni>'
			EndIf
			
			cXml += '			<codCateg>' + M->RA_CATEFD + '</codCateg>'
			cXml += '			<dtInicio>' + DtoS( M->RA_ADMISSA ) + '</dtInicio>'
			
			If !( M->RA_CATEFD $ '901|771|305|722|721' )
				cXml += '			<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
			EndIf
			cXml += '			<infoComplementares>'


          	If M->RA_CATEFD $ cCatAux
			
				//Cargo e Funcao
				cXml += '				<cargoFuncao>'
		
				If lCargSQ3
					If lFilCargo // Possui filial no cadastro de cargos
						cXml += '					<codCargo>' + xFilial("SQ3",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CARGO" ) + '</codCargo>' 
					Else
						cXml += '					<codCargo>' + fGetValCpo( "RA_CARGO" ) + '</codCargo>'
					Endif

					If lFilFuncao // Possui filial no cadastro de funÁıes
						cXml += '					<codFuncao>' + xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Else
						cXml += '					<codFuncao>' + fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Endif
				Else	
					If lFilFuncao // tem filial no cad funcao
						cXml += '					<codCargo>' + xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Else
						cXml += '					<codCargo>' + fGetValCpo( "RA_CODFUNC" ) + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Endif
				EndIf	
				
				//cXml += '					<codFuncao>' + AllTrim( fGetValCpo( "RA_CODFUNC" ) ) + '</codFuncao>'
				cXml += '				</cargoFuncao>'
				
				//Remuneracao
				cSalario	:= transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
				cXml += '				<remuneracao>'
				cXml += '					<vrSalFx>' + cSalario + '</vrSalFx>'
				cXml += '					<undSalFixo>' + cPgtoTrab + '</undSalFixo>'
				If cVersEnvio >= "2.3" .And. lDesRem .And. !Empty(Alltrim(M->RA_DESEPS))
				    cXml += '				<dscSalVar>'+ Alltrim(M->RA_DESEPS) + '</dscSalVar>'
	           	Else 
				    cXml += '				<dscSalVar>'+ "" + '</dscSalVar>'
				EndIf
				cXml += '				</remuneracao>'

          EndIf 
			
			//FGTS
			If lTAGFGTS
			cXml += '				<fgts>'
			cXml += '					<opcFGTS>' + nOptante + '</opcFGTS>'
			cXml += '					<dtOpcFGTS>' + IIF(lGravaOpc, dTOS(dOpcao), "") + '</dtOpcFGTS>'
			cXml += '				</fgts>'
			Endif
			
			/*//Infos Sindicais - N„o realizaremos a tratativa do Dirigente sindical
			If( M->RA_CATEFD <> '401' .AND. ( LEN(aVinculoT) > 0 ) )
				cXml += '				<infoDirigenteSindical>'
				cXml += '					<categOrig>' + AllTrim( aVinculoT[1,12] ) + '</categOrig>'
				cXml += '				</infoDirigenteSindical>'
			EndIf*/
			
			//Infos Trabalho Cedido
			If( M->RA_CATEFD $ '101*301*302*306' .AND. LEN(aVinculoT) > 0 )
				//aVinculoT baseado na tabela RFZ
				//|(1)RFZ_TPADM |(2)RFZ_INDADM|(3)RFZ_INDPEM|(4)RFZ_CNPJAN |(5)RFZ_MATANT |(6)RFZ_DTADAN
				//|(7)RFZ_OBSVAN|(8)RFZ_CNPJCE|(9)RFZ_MATCED|(10)RFZ_DTADCE|(11)RFZ_INFONU|(12)RFZ_CATODS
				cXml += '				<infoTrabCedido>'
				cXml += '					<categOrig>' + AllTrim( aVinculoT[1,12])          + '</categOrig>'
				cXml += '					<cnpjCednt>' + AllTrim( aVinculoT[1,4] )          + '</cnpjCednt>'
				cXml += '					<matricCed>' + AllTrim( aVinculoT[1,5] )          + '</matricCed>'
				cXml += '					<dtAdmCed>' +  AllTrim( aVinculoT[1,6] )          + '</dtAdmCed>'
				cXml += '					<tpRegTrab>' + AllTrim( aVinculoT[1,1] )          + '</tpRegTrab>'
				cXml += '					<tpRegPrev>' + AllTrim( M->RA_TPPREVI ) + '</tpRegPrev>'
				cXml += '					<infOnus>' +   AllTrim( aVinculoT[1,11] )         + '</infOnus>'
				cXml += '				</infoTrabCedido>'
			EndIf
			
			//Info Estagio //Se Tiver estagio, instituiÁ„o È obrigatÛrio
			If( M->RA_CATEFD $ '901' .AND. ( LEN(aEstagio) > 0 .AND. LEN(aInstit) > 0 ) )
			    cSalario := transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
				cXml += '				<infoEstagiario>'
				cXml += '					<natEstagio>' + AllTrim( aEstagio[1,1] ) + '</natEstagio>'
				cXml += '					<nivEstagio>' + AllTrim( aEstagio[1,2] ) + '</nivEstagio>'
				cXml += '					<areaAtuacao>'+ AllTrim( aEstagio[1,3] ) +'</areaAtuacao>'
				cXml += '					<nrApol>'     + AllTrim( aEstagio[1,4] ) +'</nrApol>'
				If Alltrim(cSalario) <> "0,00"
					cXml += '					<vlrBolsa>'   + cSalario +'</vlrBolsa>'
				EndIf
				cXml += '					<dtPrevTerm>' + DtoS( aEstagio[1,5] ) + '</dtPrevTerm>'
				
				cXml += '					<instEnsino>'
				cXml += '						<cnpjInstEnsino>' + AllTrim( aInstit[1,1] ) + '</cnpjInstEnsino>'
				cXml += '						<nmRazao>' +        AllTrim( aInstit[1,2] ) + '</nmRazao>'
				cXml += '						<dscLograd>'+       AllTrim( aInstit[1,3] )+'</dscLograd>'
				cXml += '						<nrLograd>'+        "" +'</nrLograd>'
				cXml += '						<bairro>'+          AllTrim( aInstit[1,4] )+'</bairro>'
				cXml += '						<cep>'+             AllTrim( aInstit[1,5] )+'</cep>'
				cXml += '						<codMunic>'+        AllTrim( aInstit[1,6] )+'</codMunic>'
				cXml += '						<uf>'+              AllTrim( aInstit[1,7] )+'</uf>'
				cXml += '					</instEnsino>'
				
				If ( Len(aAgente) > 0 )
					cXml += '					<ageIntegracao>'
					cXml += '						<cnpjAgntInteg>'+   AllTrim( aAgente[1,1] ) +'</cnpjAgntInteg>'
					cXml += '						<nmRazao>'+ 		AllTrim( aAgente[1,2] ) +'</nmRazao>'
					cXml += '						<dscLograd>'+ 		AllTrim( aAgente[1,3] ) +'</dscLograd>'
					cXml += '						<nrLograd>'+ 		AllTrim( aAgente[1,4] ) +'</nrLograd>'
					cXml += '						<bairro>'+ 			AllTrim( aAgente[1,5] ) +'</bairro>'
					cXml += '						<cep>'+ 			AllTrim( aAgente[1,6] ) +'</cep>'
					cXml += '						<codMunic>'+ 		AllTrim( aAgente[1,7] ) +'</codMunic>'
					cXml += '						<uf>'+ 				AllTrim( aAgente[1,8] ) +'</uf>'
					cXml += '					</ageIntegracao>'
				EndIf
				
				If ( Len(aCoord) > 0 )

					cXml += '					<supervisorEstagio>'
					cXml += '						<cpfSupervisor>' + AllTrim( aCoord[1,1] ) + '</cpfSupervisor>'
					cXml += '						<nmSuperv>' +      AllTrim( aCoord[1,2] ) + '</nmSuperv>'
					cXml += '					</supervisorEstagio>'
				EndIf
				cXml += '				</infoEstagiario>'
			EndIf
			cXml += '				</infoComplementares>'
			If ( cVersEnvio >= "2.4" )
				//AFASTAMENTO				     	
				If Len(aAfastam) > 0
					cXml += '			<afastamento>'
					cXml += '				<dtIniAfast>'	+ aAfastam[1,1]	+ '</dtIniAfast>'
					cXml += '				<codMotAfast>'	+ aAfastam[1,2]	+ '</codMotAfast>'
					cXml += '			</afastamento>'
				Endif
						
				//TERMINO
				If !Empty(M->RA_DEMISSA)
					cXml += '			<termino>'
					cXml += '				<dtTerm>'	+ AllTrim( DtoS(M->RA_DEMISSA) ) + '</dtTerm>'
					cXml += '			</termino>'
				EndIf
		    EndIf
			cXml += '			</infoTSVInicio>'
			cXml += '		</evtTSVInicio>'
			cXml += '</eSocial>'
	 	Else
	 		lGravou := .F.
	 		// "Atencao""Categoria n„o pode ser branca"
	 		Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0064), 1, 0 )
	 	EndIf
//Fim do XML 
		
		//Realiza geraÁ„o de XML na System
		GrvTxtArq(alltrim(cXml))
	
		if lGravou
					
			//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2			 							 	
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
			If Len( aErros ) > 0
				Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], 1, 0 )
				//"ATENCAO"##"""Funcion·rio: "##" n„o enviado(a) ao TAF. Erro: "
				lGravou := .F.
			EndIf			 			
		EndIf
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou
/* 
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±± 
±±≥Funcao    ≥fCarg2300 ≥ Autor ≥ Eduardo Vicnete       ≥ Data ≥13/04/2017≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Descricao ≥Realiza carga S-2300- Trabalhadores sem Vinculo             ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Sintaxe   ≥fCargVI()                                             	  ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Parametros≥                                                            ≥±± 
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥ Uso      ≥ GPEM023						                              ≥±± 
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */
Function fCarg2300(nPar1, aLogProc, nPar2, aDados, aPar3,nPar4,cVersEnvio)

Local aArea		 	:= GetArea()
Local cAliasSRA 		:= GetNextAlias()


Local nPosInstr	:= 0
Local nTpRegTrab	:= 0
Local nI			:= 0
Local nK			:= 0
Local nHrInicio
Local nContador	:= 0
Local nContErr	:= 0
Local nIni		:= 1
Local nX 			:= 0
Local nHrFim

Local cAliasfun 	:= "SRA"
Local aAreaQuery 	:= ""
Local nOpcaP 		:= ""
Local dDataRefP 	:= ""
Local cDadosFunc
Local cFilEnv    	:= ""
Local cTrabSVinc	:= "201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903"
Local cSitQuery		:= "%"
Local cVerbQry		:= ""
Local lGeraTAF		:= .T.
Local lDataDBF		:= .F.
Local lGravaOpc		:= .T.
Local lOk				:= .F.
Local lFilFuncao 		:= .T.
Local aErros 		:= {}
Local aAuxDados := {}
Local aConcat		:= {}
Local aFilial		:= {}
Local aArrayFil 	:= {}

Default cSituacao := " ADFT"
Default nPar1 := ""
Default nPar2 := date()
Default aPar3 := {}
Default nPar4 := 1
Default cVersEnvio := "2.2"

nOpcaP := nPar1
dDataRefP := nPar2
aFilTAF := fGM23Fil(aPar3,nPar4)
cFilEnv := aPar3[nPar4,2]

Aadd(aFilial,{aPar3,aArrayFil,cFilEnv})

//-- Modifica variaveis para a Query
If Len(cSit2300) > 0
    cSitQuery:= fSqlIN( cSit2300, 1 )
    cSitQuery:="%"+cSitQuery+"%" 
Else
    cSitQuery += "'*'%"
EndIf
if Empty(cCatEfd2300)
    cCatEfd2300:= StrTran(cTrabSVinc,"|","")
EndIF
//-- Modifica variaveis para a Query
If Len(cCatEfd2300) > 0
    cVerbQry:= fSqlIN( cCatEfd2300, 3 )
Else
    cVerbQry += "'*'"
EndIf
nI  := 0
lOk := .T.
cVerbQry:= "%"+cVerbQry+"%"
If  lOk
	
		//Pre-Cargas
		nHrInicio := Seconds()
			
		#IFDEF TOP
			If !ExeInAs400()
				//Query para buscar informacoes Trabalhadores		
				BeginSql alias cAliasSRA
					SELECT 
						RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_NOME, RA_SEXO, 
						RA_RACACOR, RA_ESTCIVI, RA_GRINRAI,
						RA_NASC, RA_CODMUNN, RA_NATURAL, RA_CPAISOR, RA_NACIONC,
						RA_MAE, RA_PAI, RA_NUMCP, RA_SERCP, RA_UFCP, 
						RA_NUMRIC,RA_EMISRIC , RA_DEXPRIC, RA_RG, RA_RGEXP,RA_DTRGEXP,
						RA_RNE, RA_RNEORG, RA_RNEDEXP, RA_CODIGO, RA_OCEMIS, RA_OCDTEXP, RA_OCDTVAL, 
						RA_HABILIT, RA_CNHORG, RA_CATCNH, RA_UFCNH, RA_DTEMCNH, RA_DTVCCNH, RA_RESEXT,
						RA_LOGRTP, RA_LOGRDSC, RA_LOGRNUM,RA_COMPLEM, RA_BAIRRO, RA_CEP, RA_CEPCXPO, 
						RA_CODMUN,RA_ESTADO, RA_PAISEXT, RA_CODMUN, RA_ESTADO, RA_MUNICIP,RA_CPOSTAL,
						RA_TELEFON, RA_DDDFONE, RA_NUMCELU, RA_DDDCELU,
						RA_DATCHEG, RA_DATNATU, RA_CASADBR, RA_FILHOBR,
						RA_PORTDEF, RA_EAPOSEN, RA_TPDEFFI, RA_CLASEST, 
						RA_TELEFON, RA_NUMCELU, RA_EMAIL, RA_EMAIL2,
						RA_ADMISSA, RA_DEMISSA, RA_VIEMRAI,RA_TPPREVI, 
						RA_TPJORNA, RA_TNOTRAB, RA_REGRA, RA_SEQTURN,
						RA_CATEFD, RA_TIPOADM, RA_SITFOLH, RA_HOPARC,
						RA_CODFUNC, RA_CARGO, RA_SALARIO, RA_CATFUNC, RA_TPCONTR, RA_DTFIMCT, RA_CTPCD, 
						RA_CC, RA_HRSEMAN, RA_NJUD14, RA_ALTOPC, RA_OPCAO, RA_SINDICA, RA_CODUNIC,RA_NSOCIAL
					FROM 	
						%table:SRA% SRA 			
					WHERE 
						SRA.RA_FILIAL IN(%exp:aFilTAF[1]%) AND
						SRA.RA_FILIAL >= (%exp: cFilDe2300%) AND SRA.RA_FILIAL <= (%exp: cFilAte2300%)
						AND SRA.RA_MAT >= (%exp: cMatDe2300%) AND SRA.RA_MAT <= (%exp: cMatAte2300%)
						AND SRA.RA_CC >= (%exp: cCCDe2300%) AND SRA.RA_CC <= (%exp: cCCAte2300%)
						AND SRA.RA_SITFOLH IN ( %exp:cSitQuery% )
 						AND SRA.RA_CATEFD IN ( %exp:cVerbQry% ) 
 						AND SRA.%notDel% 
					ORDER BY 
		   				SRA.RA_FILIAL, SRA.RA_MAT
				EndSql
				dbSelectArea(cAliasSRA)
				lPosVarAux    := .T.
			EndIf
		#ELSE
			cAliasSRA := "SRA"
			dbSelectArea(cAliasSRA)
			lDataDBF := .T.		
		#ENDIF
		
		//Posiciona no inicio do arquivo
		(cAliasSRA)->(dbGoTop())
		nK := 0
		  			
		While (cAliasSRA)->(!EOF())
			ProcRegua(nK++)
			lGeraTAF := .F.
			If  Alltrim((cAliasSRA)->RA_FILIAL) $ aFilTAF[2] .AND. ;
				(!(Empty((cAliasSRA)->RA_CIC)) .AND. !(Empty((cAliasSRA)->RA_PIS)) .AND.;
				(!(Empty((cAliasSRA)->RA_NOMECMP)) .OR. !(EMPTY((cAliasSRA)->RA_NOME))) .AND.;
				!(Empty((cAliasSRA)->RA_SEXO)) .AND. !(Empty((cAliasSRA)->RA_RACACOR)) .AND. ;
				!(Empty((cAliasSRA)->RA_GRINRAI)) .AND.;
				!(Empty((cAliasSRA)->RA_NASC)) .AND. !(Empty((cAliasSRA)->RA_CPAISOR)) .AND. ;
				!(Empty((cAliasSRA)->RA_NACIONC)) .AND. ;
				!(Empty((cAliasSRA)->RA_ADMISSA)) .AND. !(Empty((cAliasSRA)->RA_VIEMRAI)) .AND. ;
				!(Empty((cAliasSRA)->RA_TPPREVI)) .AND. ;																
				!(Empty((cAliasSRA)->RA_TPJORNA)) .AND. ;
				!(Empty((cAliasSRA)->RA_CODFUNC)) .AND. ;
				!(Empty((cAliasSRA)->RA_CATFUNC)) .AND. !(Empty((cAliasSRA)->RA_TPCONTR)) .AND. ;
				!(Empty((cAliasSRA)->RA_CC)) .AND. ;
				!(Empty((cAliasSRA)->RA_ESTCIVI)) .AND. ;
				!(Empty((cAliasSRA)->RA_OPCAO)) .AND. ;
				(cAliasSRA)->RA_ESTCIVI $ GpeEstCivi("3") .AND. (cAliasSRA)->RA_CATEFD $ cVerbQry) 
				If nOpcAP == 1
					lGeraTAF := .T.
				EndIf
			EndIf
			
			If lPosVarAux
				//na funcao fG17VSRA sistema carrega o conte˙do do ponteiro SRA para a memÛria, mas no caso da query ter sido aberta com um Alias Auxiliar, o SRA oficial n„o estara posicionado
				dbselectArea(cAliasFun)	
				DbSetOrder( 1 )
				DbSeek((cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT)
			EndIf

			//Consistir os par‚metros informados
			If !Empty(cCCAte2300)
				If (cAliasSRA)->RA_CC < cCCDe2300	 .Or. (cAliasSRA)->RA_CC > cCCAte2300
					(cAliasSRA)->(DBSKIP())	
					Loop
				Endif
			Endif
			If !Empty(cNomeAte2300)
				If (cAliasSRA)->RA_NOME < cNomeDe2300 .Or. (cAliasSRA)->RA_NOME > cNomeAte2300
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
			If !Empty(cMatAte2300)
				If (cAliasSRA)->RA_MAT < cMatDe2300 .Or. (cAliasSRA)->RA_MAT > cMatAte2300
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
			If !Empty(cFilAte)
				If (cAliasSRA)->RA_FILIAL < cFilDe2300 .Or. (cAliasSRA)->RA_FILIAL > cFilAte2300
					(cAliasSRA)->(DBSKIP())
					Loop	
				Endif
			Endif
			lValidInt:= .T.
			aAuxDados:= {}
			lGeraTAF := fG17VSRA(cAliasSRA, 2,/*nopc*/,@aAuxDados)
			if lGeraTaf
				lRet:= fInt2300(cAliasSRA,,3,,,,cVersEnvio,,,@aErros,aFilial )
			EndIf
			
			cDadosFunc := OemToAnsi(STR0065) + " " + (cAliasSRA)->RA_FILIAL + "/" + (cAliasSRA)->RA_MAT + " - " + OemToAnsi(STR0066) +": " + Alltrim((cAliasSRA)->RA_CIC) + " - " + Alltrim((cAliasSRA)->RA_NOMECMP) 
			If lGeraTaf 
				if Len(aErros)==0
					cDadosFunc:= PADR(OemToAnsi(STR0076), 25)+ PADR(cDadosFunc, 77)+" "+PADR(OemToAnsi(STR0074), 26) 
					nContador++
				Else
				//Le o erro e quebra num array de acordo com a quantidade de enter
					cDadosFunc:= PADR(OemToAnsi(STR0076), 25)+ PADR(cDadosFunc, 77)+" "+PADR(OemToAnsi(STR0075), 26) 
					aConcat := StrTokArr(aErros[1], chr(13)+chr(10))
					nContErr++
				EndIf
				aAdd(aDados,cDadosFunc)
				if Len(aConcat)>0
					For nX := 2 To len(aConcat) step 2
						aAdd(aDados, aConcat[nX] )
					Next
				EndIf
			Else
				nContErr++
				cDadosFunc:= PADR(OemToAnsi(STR0076), 25)+ PADR(cDadosFunc, 77)+" "+PADR(OemToAnsi(STR0075), 26) 
				aAdd( aDados,cDadosFunc)
				
	   			//Atribui o erro no aDados para impress„o em tela
	   			For nX := 1 To len(aAuxDados)
		   			aAdd(aDados, aAuxDados[nX] )
		   		Next
		   		aAdd(aDados, "" ) 
			EndIF 
			
			
			//Incrementa regua
			IncProc(OemToAnsi(STR0067) + " " +(cAliasSRA)->RA_FILIAL+ "-" +(cAliasSRA)->RA_MAT) //##"Gerando o registro de: "
									
			(cAliasSRA)->(DBSKIP())	 
		EndDo
		
		If nK > 0 .And. lValidInt
			aAdd(aDados,"")
			aAdd(aDados,(OemToAnsi(STR0068)+" "+ OemToAnsi(STR0069) + " " + OemToAnsi(STR0070) ))	//"Resumo" ###"Carga Inicial" "Trabalhador"
			aAdd(aDados, OemToAnsi(STR0009)+": " +  SecsToTime(nHrInicio))							//Inicio Processamento: A
			nHrFim := SecsToTime(Seconds())
			aAdd(aDados,+OemToAnsi(STR0010)+":    " + nHrFim)											//Fim Processamento:    A   
			aAdd(aDados,"")
			aAdd(aDados,OemToAnsi(STR0071)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
			aAdd(aDados,OemToAnsi(STR0072)+": "+ ALLTRIM(STR(nContador)))						//Quantidade Registro(s) enviado(s) ao TAF
			aAdd(aDados,OemToAnsi(STR0073)+": "+ ALLTRIM(STR(nContErr)))						//Quantidade Registros N„o Enviados ao TAF
			aAdd(aDados,"")	
			aAdd(aDados,"")
		EndIf	
EndIf

RestArea(aArea)

Return()
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ FSubst        ≥ Autor ≥ Cristina Ogura   ≥ Data ≥ 17/09/98 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao que substitui os caracteres especiais por espacos   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FSubst()                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ GPEM610                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function FSubst(cTexto)

Local aAcentos	:={}
Local aAcSubst	:={}
Local cImpCar	:= Space(01)
Local cImpLin	:=""
Local cAux		:=""
Local cAux1		:=""   
Local nTamTxt	:= Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ fGM26ASO      ≥ Autor ≥ Christiane Vieira≥ Data ≥ 08/12/15 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao que retorna dados do Atestado de Saude Ocupacional  ¥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ fGM26ASO(cFilial, cMatricula)                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ GPEM610                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function fGM26ASO(cFil, cMat, cNat)
Local cQuery	:= ""
Local aAso		:= {}

Default cNat := "1"

If !(cNat $ "1*2")
	Return aAso
EndIf

	cQuery := " SELECT TMY_DTEMIS, TMK_ENTCLA, TMK_NUMENT "
	cQuery += " FROM "+	RetSqlName("SRA") + " SRA"
	cQuery += " INNER JOIN " + RetSqlName("TM0") + " ON "
	cQuery += " TM0_FILIAL = RA_FILIAL AND "
	cQuery += " TM0_MAT = RA_MAT "
	cQuery += " INNER JOIN " + RetSqlName("TMY") + " ON "
	cQuery += " TMY_NUMFIC = TM0_NUMFIC "
	cQuery += " INNER JOIN " + RetSqlName("TMK") + " ON "
	cQuery += " TMK_CODUSU = TMY_CODUSU "	
	cQuery += " WHERE TM0_MAT = '" + cMat + "' AND "
	cQuery += " TMY_NATEXA = '" + cNat + "' AND "

	If TcSrvType() != "AS/400"
		cQuery += " SRA.D_E_L_E_T_ = ' ' "		
	Else
		cQuery += " @DELETED@ <> '*' "		
	EndIF
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QSRA', .F., .T.)
	dbSelectArea("QSRA")	
	While !QSRA->(Eof()) 
		If At("CRM", QSRA->TMK_ENTCLA) > 0
	 	   	Aadd(aASO,{;
	   			QSRA->TMY_DTEMIS,;
	   			Right(AllTrim(QSRA->TMK_ENTCLA),2), ;
	   			QSRA->TMK_NUMENT })
	   	Endif
	   	
		QSRA->(dbSkip())
	Enddo
	
	QSRA->( DbCloseArea() )
Return aASO


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Func   ∫Autor  ≥Glaucia Messina     ∫ Data ≥  28/03/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Carga de Funcao e CBO                                      ∫±±
±±∫          ≥ devolve em formato de Logica                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargVI                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fGM23Func(cAliasTAB, cPrefix)
Local aArea := GetArea()
Local lnLeu			:= .F.
Local lTemFilial	:= .T.

Default cAliasTab	:= "SRJ"
Default cPrefix		:= "RJ"

(cAliasTAB)->(dbGoTop())
	          		  				
While (cAliasTAB)->(!EOF()) .AND. !lnLeu	
	If EMPTY((cAliasTAB)->&(cPrefix+"_FILIAL"))
		lTemFilial := .F.
	Else
		lTemFilial := .T.
	EndIf
	lnLeu := .T.		
End

RestArea(aArea)
Return(lTemFilial)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGM23Estag  ∫Autor  ≥Glaucia Messina     ∫ Data ≥  01/04/14 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Verifica se ha cadastro de estagio, para trab sem vinculo  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM023- fCargTSV                                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fGM23Estag(cFil,cMat, dDataRef, aEstagio, aInstit, aAgente, aCoord, lCadEst, oMdl )
Local aArea 	:= GetArea()
Local lAchou	:= .T.
Local cRFSEntid
Local cRFSAgent
Local cRFSCoord
Local cRFSDtFim
Local cRFSNatur
Local cRFSApoli
Local cRFSNivel
Local cRFSAtuac

Default lCadEst	:= .F.
Default oMdl := Nil

If !lCadEst
	//---------------------------------------------
	//| Se vier da persistÍncia ou carga inicial 
	//| Posiciona no banco e da carga para memÛria
	//---------------------------------------------
	DbSelectArea("RFS")
	DbSetOrder(1)
	lAchou := DbSeek( cFil + cMat )
	
	If lAchou
		RegToMemory("RFS",,,.F.)
		cRFSEntid := M->RFS_ENTIDA
		cRFSAgent := M->RFS_AGENTE
		cRFSCoord := M->RFS_COORD
		cRFSDtFim := M->RFS_DTFIM
		cRFSNatur := M->RFS_NATUR
		cRFSApoli := M->RFS_APOLIC
		cRFSNivel := M->RFS_NIVEL
		cRFSAtuac := M->RFS_ATUA
	EndIf
	
Else
	cRFSEntid := oMdl:GetValue("RFS_ENTIDA")
	cRFSAgent := oMdl:GetValue("RFS_AGENTE")
	cRFSCoord := oMdl:GetValue("RFS_COORD")
	cRFSDtFim := oMdl:GetValue("RFS_DTFIM")
	cRFSNatur := oMdl:GetValue("RFS_NATUR")
	cRFSApoli := oMdl:GetValue("RFS_APOLIC")
	cRFSNivel := oMdl:GetValue("RFS_NIVEL")
	cRFSAtuac := oMdl:GetValue("RFS_ATUA")
EndIf

If lAchou
	If cRFSDtFim > dDataRef
	   	Aadd(aEstagio,{;
					Iif( cRFSNatur == '1','O','N'),;
					AllTrim(cRFSNivel)	,;
					AllTrim(cRFSAtuac)	,;
					AllTrim(cRFSApoli)	,;
					M->RFS_DTFIM	})
	
		If !Empty(cRFSEntid) 
			dbSelectArea("RA0")
			RA0->(DbSetOrder(1))
			If RA0->(DbSeek(FwxFilial("RA0",cFil) + cRFSEntid))
			   	Aadd(aInstit,{;
		   			RA0->RA0_CGC,;
		   			AllTrim(RA0->RA0_DESC),;
		   			AllTrim(RA0->RA0_ENDERE),;
		   			AllTrim(RA0->RA0_BAIRRO),;
		   			RA0->RA0_CEP,;
		   			RA0->RA0_CODMUN,;
		   			RA0->RA0_ESTADO})
	   		EndIf
		EndIf
		
		If !Empty(cRFSAgent)
			dbSelectArea("RFR")
			RFR->(DbSetOrder(1))
			If RFR->(MsSeek(FwxFilial("RFR",cFil) + cRFSAgent))
			   	Aadd(aAgente,{;
		   			RFR->RFR_CNPJ,;
		   			AllTrim(RFR->RFR_NOME),;
		   			AllTrim(RFR->RFR_END),;
		   			AllTrim(RFR->RFR_NREND),;
		   			AllTrim(RFR->RFR_BAIRRO),;
		   			RFR->RFR_CEP,;
		   			RFR->RFR_CODMUN,;
		   			RFR->RFR_UF})
	   		EndIf
		EndIf
		
		If !Empty(cRFSCoord) 
			dbSelectArea("RD0")
			RD0->(DbSetOrder(1))
			If RD0->(MsSeek(FwxFilial("RD0",cFil) + cRFSCoord))
			   	Aadd(aCoord,{RD0->RD0_CIC,RD0->RD0_NOME})
	   		EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fInt2206   ∫Autor  ≥Marcia Moura         ∫ Data ≥  10/05/17 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Alteracao Contratal                             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEA010                                                  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fInt2206(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,dtEf,cTurno,cRegra,cSeqT,oModel, cVersEnvio,oMdlRS9,dDtAlt,lTransf)
Local aArea		 	:= GetArea()
Local aAreaSR6		:= {}
Local aAreaRS9		:= {} 
Local aAreaSV6      := {}
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= GpeEstCivi("2")
Local aEstCivi		:= GpeEstCivi("1")
Local nPosEC 		:= 0
Local nPosFil		:= 0
Local nVzsTurno		:= 0
Local lObraParc		:= .F.
Local aTpRegTrab	:= {{'30'},{'31'}, {'35'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= GpeUndSalFixo ()
Local nPagoFixo		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dAdmissao
Local cAlsSR3		:= ""
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cDescCTT       := ""
Local cXml			:= ""
Local cObsVinc		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T.
Local lFilCargo 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= CTOD("")
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea())
Local aAreaQuery	:= ""
Local cCatEFD		:= ""
Local lGravou 		:= .T.
Local dDtCorte 		:= SuperGetMV("MV_DTCGINI",nil,DDATABASE)
Local cFilTrab		:= If(Empty((cAliasSRA)->RA_FILIAL) , cFilAnt, (cAliasSRA)->RA_FILIAL )
Local lDesRem		:= SRA->(ColumnPos("RA_DESEPS")) > 0
Local lTpJorn		:= .F.
Local cFilSGW		:= ""
Local cMatSRA		:= ""
Local cMotivoSGW	:= ""
Local cDescJorn		:= ""
Local cPgtoTrab		:= ""

//Variavel ·ra funcion·rio Agente P˙blico
Local lAgntPub		:= .F.
Local cIndProv		:= ""
Local cTpProv		:= ""
Local dDtNome		:= ""
Local dDtPosse		:= ""
Local dDtExerc		:= ""
Local cTpPlanRP		:= ""
Local nNrPrcJd		:= ""
Local cCodCarr		:= ""
Local dDtIngCar		:= ""

//Vari·veis para funcion·rio tempor·rio
Local cFilRBW		:= ""
Local cMatRBW		:= ""
Local cLoct_RBW     := ""
Local lRbwLoct		:= RBW->(ColumnPos("RBW_LOCT")) > 0
Local lSV6          := ChkFile("SV6")
Local cMsgErro		:= ""

Default oMdlRS9		:= Nil
Default cVersEnvio	:= "2.2"
Default lAltCad		:= .F.
Default nOpca		:= 0
Default cReg		:= "S2206"
Default cTFilial	:= ""
Default cTurno		:=""
Default cRegra		:=""
Default cSeqT		:=""
Default dDtAlt		:= NIL
Default lTransf		:= .F.
Private cIndRetif   :=  ""


fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf

cFilEnv := If(lTransf, cTFilial, cFilEnv)

dDataRefP := Date()

lFilFuncao	:= fGM23Func()
lFilCargo	:= fGM23Func("SQ3","Q3")
aSind		:= fGM23Sind() 
aCC			:= fGM23CTT()	
aEstb		:= fGM23SM0(.T.,.T.) 
						
lMemo		:= .F.

nPosFil := aScan(aEstb,{|x| Alltrim(x[1]) == Alltrim(cFilTrab)})
	
If nPosFil > 0 .And. Len(aEstb[nPosFil]) > 3 .And. !aEstb[nPosFil,4]
	If !IsBlind()
		//"TOTVS - eSocial"
		//"Funcion·rio est· vinculado a uma filial que È uma obra, porÈm È sub-empreitada ou empreitada parcial."
		//"Funcion·rios devem estar vinculados a uma filial ou obra prÛpria da empresa. verifique Dados da Filial - MÛdulo SIGACFG"
		//"Deseja prosseguir com a gravaÁ„o do funcion·rio?"
		If !MsgYesNo( OemToAnsi(STR0077) + CRLF + CRLF + OemToAnsi(STR0078) + CRLF + CRLF + OemToAnsi(STR0079), OemToAnsi(STR0080) )
			Return (.F.)
		Endif			
	Endif
Endif      
			
Begin Transaction

	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD
	
	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})//Retorno: 0-CLT | >0-Estatutario
	aVinculoT 	:= fGM23Vinc(cFilTrab, M->RA_MAT, cVersEnvio)
	nTotVinc 	:= LEN(aVinculoT)	

	//--------------
	//| ESTATUTARIO
	//| Monta dados do estatut·rio 
	//-----------------------------
	If nTpRegTrab > 0
		//Vindo da tela GPEA931 - Agentes Publicos
		lAgntPub := .T.
		If Funname() == "GPEA931" .AND. oMdlRS9 != Nil
			cIndProv := AllTrim( oMdlRS9:GetValue("RS9_PROES") )
			cTpProv  := AllTrim( oMdlRS9:GetValue("RS9_TPPROV") )
			dDtNome  := DtoS( oMdlRS9:GetValue("RS9_DTNOM") )
			dDtPosse := DtoS( oMdlRS9:GetValue("RS9_DTPOSS") )
			dDtExerc := DtoS( oMdlRS9:GetValue("RS9_DTEX") )
			cTpPlanRP:= AllTrim( oMdlRS9:GetValue("RS9_SEG") )
			nNrPrcJd := Alltrim( oMdlRS9:GetValue("RS9_PROC") )
			cCodCarr := AllTrim( oMdlRS9:GetValue("RS9_CAR") )
			dDtIngCar:= DtoS( oMdlRS9:GetValue("RS9_DTCAR") )
		
		//Vindo da Carga Inicial ou Outra
		Else
			aAreaRS9 := RS9->(GetArea())
			dbSelectArea("RS9")
			RS9->(dbSetOrder(1))
			lAgntPub := .T.
			If RS9->(dbSeek(cFilTrab+M->RA_MAT))
				cIndProv := AllTrim( RS9->RS9_PROES )
				cTpProv  := AllTrim( RS9->RS9_TPPROV )
				dDtNome  := DtoS( RS9->RS9_DTNOM )
				dDtPosse := DtoS( RS9->RS9_DTPOSS )
				dDtExerc := DtoS( RS9->RS9_DTEX )
				cTpPlanRP:= AllTrim( RS9->RS9_SEG )
				nNrPrcJd := AllTrim( RS9->RS9_PROC )
				cCodCarr := AllTrim( RS9->RS9_CAR )
				dDtIngCar:= DtoS( RS9->RS9_DTCAR )
			EndIf				
			RestArea(aAreaRS9)
		EndIf
	EndIf 

	cAlsSR3:= GPR3SAL(dDTCorte, cFilTrab , M->RA_MAT)	

	//PRORROGA«√O DO CONTRATO DE TRABALHO TEMPORARIO
	If M->RA_TPCONTR == '2' 
		If Funname() == "GPEA927" .And. oModel <> Nil .And. cVersEnvio >= "2.3"
			If oModel:GetModel("SGWDETAIL") <> Nil		   
				cFilSGW := oModel:GetValue("SGWDETAIL","GW_FILIAL")
				cMatSRA := oModel:GetValue("SRAMASTER","RA_MAT")
				If cFilSGW + cMatSRA == cFilTrab+M->RA_MAT
					cMotivoSGW	:= oModel:GetValue("SGWDETAIL","GW_MOTIVO")	//GW_MOTIVO
				Endif
			EndIf
		EndIf

		//TRABALHO TEMPORARIO
		aAreaRBW := RBW->(GetArea())
		dbselectArea("RBW")
		RBW->(dbSetOrder(1))

		If M->RA_CATEFD == "106" 
		   If Funname() == "GPEA927" .And. oModel <> Nil .And. cVersEnvio >= "2.3" 
		       If oModel:Getmodel("RBWDETAIL") <> Nil		   
					cFilRBW := oModel:GetValue("RBWDETAIL","RBW_FILIAL")
					cMatRBW := oModel:GetValue("RBWDETAIL","RBW_MAT")
					If Empty(cFilRBW)
					    cFilRBW := cFilTrab
					EndIf
				
					If cFilRBW + cMatRBW == cFilTrab+M->RA_MAT
				        If lRbwLoct 
				            cLoct_RBW := oModel:GetValue("RBWDETAIL","RBW_LOCT")		//RBW_LOCT
				        EndIf
					Endif
				EndIf	
			EndIf		
		ElseIf (MsSeek(cFilTrab+M->RA_MAT)) .And. cVersEnvio >= "2.3" 
	       If lRbwLoct 
	           cLoct_RBW := RBW->RBW_LOCT
	       EndIf
	    EndIf   
	    RestArea(aAreaRBW)
	EndIf			

	//----------------------------
	//| REMUNERACAO
	//| Realizando a lÛgica do C·lculo de Sal·rio
	//--------------------------------------------
	cPgtoTrab := fGetTpPagto(M->RA_TIPOPGT, M->RA_CATFUNC, fGetValCpo( "RA_SALARIO" ) )
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If !Empty(M->RA_CC) .AND. LEN(aCC)>0
		nPosLot := aScan(aCC,{|x| x[1] == FWxFilial("CTT") .AND. x[2] == M->RA_CC})
		If nPosLot > 0
			cTpInscr	:= aCC[nPosLot,3]
			cInscr		:= aCC[nPosLot,4]
			cDescCTT   := aCC[nPosLot,7]
		EndIf
	EndIf			
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFilTrab)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
			cDescCTT  := ""
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HOR¡RIO CONTRATUAL
		//Procura Turno
	if empty(cTurno)
		cTurno := M->RA_TNOTRAB
	endif
	if empty(cRegra)
		cRegra:=M->RA_REGRA
	Endif
	if empty(cSeqT)
		cSeqT:=(cAliasSRA)->RA_SEQTURN 
	Endif
		
	aTurno	:= fGM23Tur("SRA",cTurno,cRegra,cSeqT,IIF(Empty(cTFilial), cFilTrab,cTFilial))
	fGrvHorTAF("SRA",IIF(Empty(cTFilial), cFilTrab,cTFilial),cTurno,cRegra,cSeqT)
	
	cTpJorn := ""
	cDescJorn := ""
	
	lTpJorn:= fTpJorn(cTurno,@cTpJorn,@cDescJorn,cVersEnvio,IIF(Empty(cTFilial), cFilTrab,cTFilial))

	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA $ "1|2|4" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(cTurno)) .AND.  !(EMPTY(cRegra)))
		
		nPosTurno := 1
	EndIf
		
		
//InÌcio da GeraÁ„o do XML
	If !(EMPTY(cFilEnv))

		//GeraÁ„o do registro S-2100 ou S-2200
		If (cCatEFD $ '101*102*103*104*105*106*301*302*303*306*307*309') .And. (cVersEnvio < "2.3" .Or. (cVersEnvio >= "2.3" .And. lTpJorn))
			cXml += '<eSocial>'
			cXml += '	<evtAltContratual>'
            If FindFunction("GPEA933") .And. Chkfile("SVA")
				aErros:= fCheckStat(M->RA_CIC+";"+(cAliasSRA)->RA_CODUNIC,cFilEnv,IIF(dDtAlt == NIL,dDataBase,dDtAlt))
				cXml+= cIndRetif
            EndIf
			//TRABALHADOR 			 			 					 										
			cXml += '<ideVinculo>'
	     	cXml += '<cpfTrab>'    	+ ALLTRIM(M->RA_CIC)	+ '</cpfTrab>'
	       // Registro de alteracao contratual
	     	cXml += '<nisTrab>'    	+ ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
	     	cXml += '<matricula>'    	+ (cAliasSRA)->RA_CODUNIC	+ '</matricula>'
	     	cXml += '</ideVinculo>'
			cXml += '<altContratual>'
	     	cXml += ' <dtAlteracao>' + IIF(dDtAlt == NIL,DTOS(dDataBase),DTOS(dDtAlt))  + '</dtAlteracao>'
	     	if !empty(dtEf)
	     		cXml += ' <dtEf>' + dtEf  + '</dtEf>'
	     	Endif
			//VINCULO						
			cXml += '<vinculo>'
	     	If cVersEnvio <= "2.3"
				If nTpRegTrab > 0
					cXml += '<tpRegTrab>' + '2' + '</tpRegTrab>'
				Else
					cXml += '<tpRegTrab>' + '1' + '</tpRegTrab>'
				Endif				     	
           EndIf
	     	cXml += '<tpRegPrev>'     	+ M->RA_TPPREVI		+ '</tpRegPrev>'
			cXml += '</vinculo>' 
			//INFO REGIME TRABALHO
			cXml += '<infoRegimeTrab>'

			//---------------------------
			//| Celetista ou Estatut·rio
			//---------------------------
			If nTpRegTrab == 0
				cXml += '<infoCeletista>'
				cXml += '<tpRegJor>'	  + M->RA_TPJORNA				+ '</tpRegJor>'
				cXml += '<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
				If !EMPTY(M->RA_SINDICA) .AND. LEN(aSind) > 0
					nPosSind := aScan(aSind,{|x| x[1] == FWxFilial("RCE",cFilTrab) .AND. x[2] ==M->RA_SINDICA})
					cXml += '<dtBase>'	        + IIf (nPosSind > 0, aSind[nPosSind,4], "")	+ '</dtBase>'
					cXml += '<cnpjSindCategProf>'+ IIf (nPosSind > 0, aSind[nPosSind,3], "")	+ '</cnpjSindCategProf>'
				Endif
						    
				//TRABALHADOR TEMPOR¡RIO
				If M->RA_TPCONTR == '2' .And. cVersEnvio >= "2.3" .And. !Empty(cMotivoSGW)
				   	cXml += '					<trabTemp>'
			    	cXml += '						<justProrr>' + Alltrim(cMotivoSGW) + '</justProrr>'
				  	cXml += '					</trabTemp>'
				Endif
				cXml += '</infoCeletista>'
			
			//ESTATUTARIO
			Else
				//Se ele conseguiu alimentar as variaveis relacionadas a Agente Publico
				cXml += '<infoEstatutario>'
				cXml += '	<indProvim>' + cIndProv + '</indProvim>'
				cXml += '	<tpProv>' + cTpProv + '</tpProv>'
				cXml += '	<dtNomeacao>' + dDtNome + '</dtNomeacao>'
				cXml += '	<dtPosse>' + dDtPosse + '</dtPosse>'
				cXml += '	<dtExercicio>' + dDtExerc + '</dtExercicio>'
				cXml += '	<tpPlanRP>' + cTpPlanRP + '</tpPlanRP>'
				cXml += '	<infoDecJud>'
				cXml += '		<nrProcJud>' + nNrPrcJd + '</nrProcJud>'
				cXml += '	</infoDecJud>'
				cXml += '</infoEstatutario>'
			EndIf
	      cXml += '</infoRegimeTrab>'
				       
			//CONTRATO				     	
			cXml += '<infoContrato>'
			
			//AGENTE PUBLICO COMISSIONADO
			//AlimentaÁ„o de TAG (FILIAL + FUNCAO) de acordo com Carga Inicial
			If lCargSQ3
				If lFilCargo
					cXml += '<codCargo>'  		+ xFilial("SQ3",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
				Else
					cXml += '<codCargo>'  		+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
				Endif

				If lFilFuncao
					cXml += '<codFuncao>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
				Else
					cXml += '<codFuncao>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
				Endif
			Else			
				If lAgntPub
					If ( cTpProv == "2" ) //2 - NomeaÁ„o em cargo em comiss„o; //S-1040
						If lFilFuncao
							cXml += '<codFuncao>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
						Else
							cXml += '<codFuncao>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
						Endif
					Else 
						If lFilFuncao
							cXml += '<codCargo>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
						Else
							cXml += '<codCargo>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
						Endif					
					EndIf
				Else //S-1030
					If lFilFuncao
						cXml += '<codCargo>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
					Else
						cXml += '<codCargo>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>'
					Endif
				EndIf
			Endif
			cXml += '<codCateg>'  	+ M->RA_CATEFD	+ '</codCateg>'

			If lAgntPub
				cXml += '<codCarreira>' + xFilial("RS9",cFilTrab) + cCodCarr + '</codCarreira>'
				cXml += '<dtIngrCarr>' + dDtIngCar + '</dtIngrCarr>'
			EndIf

			//REMUNERA«√O				     	
			cXml += '<remuneracao>'
			if !(cAlsSR3)->(eof()) .AND. FunName() != "GPEA010"
				cSalario	:= transform((cAlsSR3)->R3_VALOR,"@E 999999999.99")
				GPR3INT((cAlsSR3)->R3_FILIAL+(cAlsSR3)->R3_MAT+(cAlsSR3)->R3_DATA+(cAlsSR3)->R3_TIPO+(cAlsSR3)->R3_PD)
			Else
				cSalario	:= transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
			EndIf
			cXml += '<vrSalFx>' 	+ cSalario	+ '</vrSalFx>'
			cXml += '<undSalFixo>'+ cPgtoTrab + '</undSalFixo>'           	
			If cVersEnvio >= '2.3' .And. lDesRem .And. !Empty(Alltrim(M->RA_DESEPS))
			    cXml += '<dscSalVar>'+ Alltrim(M->RA_DESEPS) + '</dscSalVar>'
           	Else 
			    cXml += '<dscSalVar>'+ ""	+ '</dscSalVar>'
			EndIf
			cXml += '</remuneracao>'
				     	  
			//DURA«√O				     	
			cXml += '<duracao>'
			cXml += '<tpContr>' 	+ IIF(Empty(M->RA_TPCONTR) .Or. M->RA_TPCONTR == "3" ,"1",M->RA_TPCONTR)	+ '</tpContr>'
			cXml += '<dtTerm>'	+ DtoS(M->RA_DTFIMCT)	+ '</dtTerm>'
			cXml += '</duracao>'
		
		//LOCAL DE TRABALHO
          If (M->RA_TPCONTR == '2' .And. cVersEnvio < "2.3") .OR. M->RA_TPCONTR <> '2' .Or. (M->RA_TPCONTR == '2' .And. M->RA_CATEFD <> '106' .And. cVersEnvio >= "2.3")//se for tempor·rio, vai gerar somente se vers„o anterior a 2.3 	
			     	cXml += '<localTrabalho>'
				    cXml += '<localTrabGeral>'
			     	cXml += '<tpInsc>' 	+ cTpInscr					+ '</tpInsc>'
			     	cXml += '<nrInsc>'	+ cInscr					+ '</nrInsc>'
			     	cXml += '<descComp>' + cDescCTT               + '</descComp>'
			     	cXml += '</localTrabGeral>'
			     	cXml += '</localTrabalho>'
          ElseIf (M->RA_TPCONTR == '2' .And. M->RA_CATEFD == '106' .And. cVersEnvio >= "2.3") .And. lRbwLoct .And. !Empty(cLoct_RBW)
                If lSV6
						aAreaSV6 := SV6->(GetArea())
						dbSelectArea("SV6")
						SV6->(dbSetOrder(1))								
					   If SV6->(dbSeek(xFilial("SV6",cFilTrab)+cLoct_RBW))
					     	cXml += '<localTrabalho>'
						    cXml += '<localTrabDom>'
					     	cXml += '<tpLograd>' + Alltrim(SV6->V6_LOGRT) + '</tpLograd>'
					     	cXml += '<dscLograd>' + Alltrim(SV6->V6_LOGDS) + '</dscLograd>'
					     	cXml += '<nrLograd>' + SV6->V6_LOGNU + '</nrLograd>'
					     	cXml += '<complemento>'	+ Alltrim(SV6->V6_LOGC) + '</complemento>'
					     	cXml += '<bairro>' + Alltrim(SV6->V6_BAIRRO) + '</bairro>'
					     	cXml += '<cep>' + SV6->V6_CEP + '</cep>'
					     	cXml += '<codMunic>' + SV6->V6_CODMU	 + '</codMunic>'
					     	cXml += '<uf>' + SV6->V6_ESTAD + '</uf>'						     	
					     	cXml += '</localTrabDom>'
					     	cXml += '</localTrabalho>'
						EndIf
						RestArea(aAreaSV6)
                EndIf
           EndIf
				     	  		
			//HOR¡RIO CONTRATUAL				     	
			If M->RA_TPJORNA $ "1|2|4" 
				cXml += '<horContratual>'
				cXml += '<qtdHrsSem>'+ Str(Int(M->RA_HRSEMAN)) + '</qtdHrsSem>'
				cXml += '<tpJornada>'+ cTpJorn					+ '</tpJornada>'
				cXml += '<dscTpJorn>'+ cDescJorn					+ '</dscTpJorn>'

		     	If cVersEnvio >= '2.4'
			     	If M->RA_HOPARC == "2" 
			     		cXml += '					<tmpParc>0</tmpParc>'
					Else
			     		If M->RA_HRSEMAN > 0 .And. M->RA_HRSEMAN <= 25 .And. cCatEFD == "104"
			     		    cXml += '					<tmpParc>1</tmpParc>'
			     		ElseIf M->RA_HRSEMAN > 0 .And. M->RA_HRSEMAN <= 26 .And. cCatEFD <> "104"								     		
			     		    cXml += '					<tmpParc>3</tmpParc>'
			     		ElseIf M->RA_HRSEMAN > 26 .And. M->RA_HRSEMAN <= 30 .And. cCatEFD <> "104"    
			     		    cXml += '					<tmpParc>2</tmpParc>'
			     		Else
			     		    cXml += '					<tmpParc>0</tmpParc>'
			     		EndIf    
					Endif
				Else	
			     	If M->RA_HOPARC == "1" 
			     		cXml += '					<tmpParc>S</tmpParc>'
					Else
			     		cXml += '					<tmpParc>N</tmpParc>'
					Endif
				EndIf	
	
				If Len(aTurno) > 99
					nVzsTurno := 99
				Else
					nVzsTurno := Len(aTurno)
				Endif
				
				For nI := 1 to nVzsTurno
				   	cXml += '<horario>'
				 	cDia := AllTrim(Str(Val(aTurno[nI,2])-1))
				 	cXml += '<dia>' 			+ cDia + '</dia>'
					cXml += '<codHorContrat>'+ aTurno[nI,1] + '</codHorContrat>'
					cXml += '</horario>'
				Next NI
				cXml += '</horContratual>'
			Endif
				     	
			//ALVARA JUDICIAL				     	
			If !EMPTY(M->RA_NJUD14)
				cXml += '				<alvaraJudicial>'
				cXml += '					<nrProcJud>'+ M->RA_NJUD14	+ '</nrProcJud>'
				cXml += '				</alvaraJudicial>'
		   	Endif			
            If FindFunction("GPEA933") .And. Chkfile("SVA")                                         
                If IsInCallStack("f933Comm")
                    cXml += cXMLS33
                Else
                    cXml+= fVerSVA()
                EndIf 
            EndIf 
		   	cXml += '			</infoContrato>'
			cXml += '	</altContratual>'
			cXml += '</evtAltContratual>'
	 		cXml += '</eSocial>'
	 	Else
		 	if (cVersEnvio >= "2.3" .And. !lTpJorn)
	 			//  "Atencao"## "Tipo de Jornada no Turno de Horas escolhido est· descontinuada, favor verificar o campo R6_TPJORN."
	 			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0063), 1, 0 )
			 Else
	 			//  "Atencao"## "Categoria n„o pode ser branca"
	 			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0064), 1, 0 )
			 EndIf

			 lGravou := .F.
	 	EndIf
//Fim do XML 
			 
		//Realiza geraÁ„o de XML na System
		GrvTxtArq(alltrim(cXml))
					
		//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2			 							 	
 		If Len(aErros) == 0
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
		EndIf
		If Len( aErros ) > 0
			//##"AtenÁ„o" ##Funcionario: "##"N„o integrado"
			FeSoc2Err( aErros[1], @cMsgErro , Iif( aErros[1]!='000026',1,2 ) )
			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + M->RA_MAT + OemToAnsi(STR0036) + aErros[1] + " - " + cMsgErro , 1, 0 )
			lGravou := .F.
   		EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fInt2306   ∫Autor  ≥Marcos Coutinho      ∫ Data ≥  12/05/17 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Alteracao Contratal do evento S-2306              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEA010                                                     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fInt2306(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,dtEf,cVersEnvio,lCadEst, oMdlRFS)
Local aArea		 	:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= GpeEstCivi("2")
Local aEstCivi		:= GpeEstCivi("1")
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
							 {'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30'},{'31'}, {'35'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= GpeUndSalFixo ()
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cTurno		:= ""
Local lTpJorn		:= .T.
Local cDescJorn		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T.
Local lFilCargo 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= CTOD("")
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea())
Local aAreaQuery	:= ""
Local cCatEFD		:= ""
Local lGravou		:= .T.
Local cMsgErro		:= ""
Local cFilTrab		:= If(Empty((cAliasSRA)->RA_FILIAL) , cFilAnt, (cAliasSRA)->RA_FILIAL )
Local lDesRem     	:= SRA->(ColumnPos("RA_DESEPS")) > 0
Local cCatAux		:= "201|202|305|721|722|731|734|738|761|"
Local cPgtoTrab		:= ""

Default lAltCad		:= .F.
Default nOpca		:= 0	
Default cReg		:= "S2306"
Default cTFilial	:= ""
Default cVersEnvio	:= "2.2"
Default lCadEst		:= .F.
Default oMdlRFS		:= Nil

fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf

dDataRefP := Date()

lFilFuncao	:= fGM23Func()
lFilCargo	:= fGM23Func("SQ3","Q3")
aSind		:= fGM23Sind() 
aCC			:= fGM23CTT()	
aEstb		:= fGM23SM0(.T.,.T.) 
						
lMemo		:= .F.
			
Begin Transaction

	//CATEGORIA DO FUNCIONARIO
	If(FunName() == "GPEA020")
		RegToMemory("SRA",,,.F.)
	EndIf
	
	
	cCatEFD := M->RA_CATEFD
	
	//TRABALHADOR
	cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
	cNomTrab := FSubst(cNomAux)
	nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
	nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
	nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
	//NASCIMENTO
	cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
	//DOCUMENTOS
	nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
	//INFO DEFICI NCIA
	#IFNDEF TOP 
		If ALLTRIM(M->RA_OBSDEFI) <> ""
			lMemo 	:= .T. 
			cObsDef	:= M->RA_OBSDEFI
		EndIf
	#ENDIF
		
	
	//CONTATO
	If !Empty(M->RA_DDDFONE)
		cFonePrinc := "0" + ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
		Else
			If !Empty( M->RA_TELEFON )
				cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
			EndIf
		EndIf
		cFonePrinc := AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
		
		If !Empty(M->RA_DDDCELU)
			cFoneAltern := "0" + ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
		Else
			If !Empty( M->RA_NUMCELU )
				cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
			EndIf
		EndIf	
		cFoneAltern := AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))	

	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	fGM23Estag(cFilTrab,M->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord, lCadEst, oMdlRFS )

	//FGTS
	If !empty(M->RA_OPCAO)
		lGravaOpc := .T.
		dOpcao := M->RA_OPCAO
		
		If dAdmissao >= STOD('19881004') .AND. (dAdmissao <> dOpcao)
			dOpcao := dAdmissao
			lGravaOpc := .T.
		EndIf
											
		If M->RA_CATEFD == '105' .AND. dOpcao < STOD('19980122')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '104' .AND. dOpcao < STOD('20000301')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '103' .AND. dOpcao < STOD('20001220')
			lGravaOpc := .F.
		EndIf
		
		If dOpcao < STOD('19670101')
			lGravaOpc := .F.
		EndIf
											
		//Optante pelo FGTS
		If 	dOpcao >= STOD('19881004')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				
		
	//TRABALHO TEMPORARIO
	
	//----------------------------
	//| REMUNERACAO
	//| Realizando a lÛgica do C·lculo de Sal·rio
	//--------------------------------------------
	cPgtoTrab := fGetTpPagto(M->RA_TIPOPGT, M->RA_CATFUNC, fGetValCpo( "RA_SALARIO" ) )
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFilTrab)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HOR¡RIO CONTRATUAL
	if Empty((cAliasSRA)->RA_TNOTRAB)
        aTurno    := fGM23Tur("SRA",M->RA_TNOTRAB,M->RA_REGRA, M->RA_SEQTURN, IIF(Empty(cTFilial), cFilTrab,cTFilial) )
    
    Else
        aTurno    := fGM23Tur("SRA",,, ,IIF(Empty(cTFilial), cFilTrab,cTFilial))
    EndIf
	fGrvHorTAF("SRA",cFilTrab)
	
	//Procura Turno
	cTpJorn := ""
	cDescJorn := ""
	cTurno	:= M->RA_TNOTRAB
	lTpJorn:= fTpJorn(cTurno,@cTpJorn,@cDescJorn,cVersEnvio,cFilTrab)
	
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA $ "1|2|4" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
//InÌcio da GeraÁ„o do XML
	If !(EMPTY(cFilEnv))

	 	//GeraÁ„o do registro S-2300	
	 	If(cCatEFD $ '201*202*305*308*401*410*701*711*712*721*722*723*731*734*738*741*751*761*771*781*901*902*903') 
			cXml += '<eSocial>'
			cXml += '	<evtTSVAltContr>'
			cXml += '		<ideTrabSemVinculo>'
			cXml += '			<cpfTrab>'+ Alltrim( M->RA_CIC ) +'</cpfTrab>'
			cXml += '			<nisTrab>'+ ALLTRIM(M->RA_PIS) +'</nisTrab>'
			cXml += '			<codCateg>'+ M->RA_CATEFD +'</codCateg>'
			cXml += '		</ideTrabSemVinculo>'
			cXml += '		<infoTSVAlteracao>'
			cXml += '			<dtAlteracao>'+ DTOS(dDataBase) +'</dtAlteracao>'
			cXml += '			<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
			cXml += '			<infoComplementares>'

			If M->RA_CATEFD $ cCatAux
			
			   cXml += '				<cargoFuncao>'
				If lCargSQ3
					If lFilCargo
						cXml += '<codCargo>'  		+ xFilial("SQ3",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
					Else
						cXml += '<codCargo>'  		+ fGetValCpo( "RA_CARGO" ) + '</codCargo>'
					Endif

					If lFilFuncao
						cXml += '<codFuncao>'  		+ xFilial("SRJ",IIF(Empty(cTFilial), cFilTrab,cTFilial))+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
					Else
						cXml += '<codFuncao>'  		+ fGetValCpo( "RA_CODFUNC" ) + '</codFuncao>'
					Endif
				Else
					If lFilFuncao // tem filial no cad funcao
						cXml += '					<codCargo>' + FwxFilial("SRJ",cFilAnt)+ fGetValCpo( "RA_CODFUNC" ) + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Else
						cXml += '					<codCargo>' + fGetValCpo( "RA_CODFUNC" ) + '</codCargo>' //No registro do cargo informamos a funÁ„o, conforme carga da tabela S-1030.
					Endif
				Endif
	
				cXml += '					<codFuncao>'+ "" +'</codFuncao>'
				cXml += '				</cargoFuncao>'
				cXml += '				<remuneracao>'
				cSalario	:= transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
				cXml += '					<vrSalFx>'+ cSalario +'</vrSalFx>'
				cXml += '					<undSalFixo>'+ cPgtoTrab +'</undSalFixo>'
				If cVersEnvio >= "2.3"  .And. lDesRem .And. !Empty(Alltrim(M->RA_DESEPS))
					cXml += '				<dscSalVar>'+ Alltrim(M->RA_DESEPS) + '</dscSalVar>'
				Else 
					cXml += '				<dscSalVar>'+ ""						+ '</dscSalVar>'
				EndIf
				cXml += '				</remuneracao>'

          EndIf
			
			//Dados do Estagi·rios
			//Info Estagio //Se Tiver estagio, instituiÁ„o È obrigatÛrio
			If( M->RA_CATEFD $ '901' .AND. ( LEN(aEstagio) > 0 .AND. LEN(aInstit) > 0 ) )
			     cSalario    := transform( fGetValCpo( "RA_SALARIO" ), "@E 999999999.99" )
				cXml += '				<infoEstagiario>'
				cXml += '					<natEstagio>' + AllTrim( aEstagio[1,1] ) + '</natEstagio>'
				cXml += '					<nivEstagio>' + AllTrim( aEstagio[1,2] ) + '</nivEstagio>'
				cXml += '					<areaAtuacao>'+ AllTrim( aEstagio[1,3] ) +'</areaAtuacao>'
				cXml += '					<nrApol>'     + AllTrim( aEstagio[1,4] ) +'</nrApol>'
				If Alltrim(cSalario) <> "0,00"
					cXml += '					<vlrBolsa>'   + cSalario +'</vlrBolsa>'
				EndIf
				cXml += '					<dtPrevTerm>' + DtoS( aEstagio[1,5] ) + '</dtPrevTerm>'
				
				cXml += '					<instEnsino>'
				cXml += '						<cnpjInstEnsino>' + AllTrim( aInstit[1,1] ) + '</cnpjInstEnsino>'
				cXml += '						<nmRazao>' +        AllTrim( aInstit[1,2] ) + '</nmRazao>'
				cXml += '						<dscLograd>'+       AllTrim( aInstit[1,3] )+'</dscLograd>'
				cXml += '						<nrLograd>'+        "" +'</nrLograd>'
				cXml += '						<bairro>'+          AllTrim( aInstit[1,4] )+'</bairro>'
				cXml += '						<cep>'+             AllTrim( aInstit[1,5] )+'</cep>'
				cXml += '						<codMunic>'+        AllTrim( aInstit[1,6] )+'</codMunic>'
				cXml += '						<uf>'+              AllTrim( aInstit[1,7] )+'</uf>'
				cXml += '					</instEnsino>'
				
				If ( Len(aAgente) > 0 )
					cXml += '					<ageIntegracao>'
					cXml += '						<cnpjAgntInteg>'+   AllTrim( aAgente[1,1] ) +'</cnpjAgntInteg>'
					cXml += '						<nmRazao>'+ 		AllTrim( aAgente[1,2] ) +'</nmRazao>'
					cXml += '						<dscLograd>'+ 		AllTrim( aAgente[1,3] ) +'</dscLograd>'
					cXml += '						<nrLograd>'+ 		AllTrim( aAgente[1,4] ) +'</nrLograd>'
					cXml += '						<bairro>'+ 			AllTrim( aAgente[1,5] ) +'</bairro>'
					cXml += '						<cep>'+ 			AllTrim( aAgente[1,6] ) +'</cep>'
					cXml += '						<codMunic>'+ 		AllTrim( aAgente[1,7] ) +'</codMunic>'
					cXml += '						<uf>'+ 				AllTrim( aAgente[1,8] ) +'</uf>'
					cXml += '					</ageIntegracao>'
				EndIf
				
				If ( Len(aCoord) > 0 )

					cXml += '					<supervisorEstagio>'
					cXml += '						<cpfSupervisor>' + AllTrim( aCoord[1,1] ) + '</cpfSupervisor>'
					cXml += '						<nmSuperv>' +      AllTrim( aCoord[1,2] ) + '</nmSuperv>'
					cXml += '					</supervisorEstagio>'
				EndIf
				cXml += '				</infoEstagiario>'
			EndIf
			
			cXml += '			</infoComplementares>'
			cXml += '		</infoTSVAlteracao>'
			cXml += '	</evtTSVAltContr>'
			cXml += '</eSocial>'
			
	 	Else
	 		
	 		if (cVersEnvio >= "2.3"  .And. !lTpJorn)
	 			//##"AtenÁ„o"##"Tipo de Jornada no Turno de Horas escolhido est· descontinuada, favor verificar o campo R6_TPJORN."
	 			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0063), 1, 0 )
			 Else
			 	//##"AtenÁ„o"##""Categoria n„o pode ser branca"
	 			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0064), 1, 0 )
			 EndIf
			lGravou := .F.
	 	EndIf
//Fim do XML 
			 
		//Realiza geraÁ„o de XML na System
		GrvTxtArq(alltrim(cXml))

		//Enviar como parametro a filial do Protheus na posiÁ„o 1 e o XML na posiÁ„o 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
		If Len( aErros ) > 0
			FeSoc2Err( aErros[1], @cMsgErro , Iif( aErros[1]!='000026',1,2 ) )	
			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + cMsgErro, 1, 0 )//  "Atencao"
			lGravou := .F.
   	EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fInt2399  ∫Autor  ≥Marcos Coutinho Araujo ∫ Data ≥ 27/06/17 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Registro Admissao Trab sem Vinculo                         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥GPEM026-                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fInt2399( oModel, aErros, cReg, cCodDslg, cTpRes, aPd, dDataRes, cDiaInde,cVersEnvio,nOpc)
	Local aArea 		:= GetArea()
	Local aAreaCTT 		:= {} //Centro de Custo
	Local aAreaSRV 		:= {} //Verbas
	Local aAreaRAZ 		:= {} //Multiplos Vinculos
	Local aCols040		:= {}
	Local aFilInTaf 	:= {}
	Local aArrayFil 	:= {}
	Local cFilEnv 		:= ""	
	Local cXml 			:= ""
	Local lGravou 		:= .T.
	Local cCatEFD
	Local cIdDmDev    := ""  
	
	Local nI 			:= 0
	Local nY 			:= 0
	Local aErros 		:= {}
	Local aCodBenef 	:= {}
	Local aIncRes		:= {}
	Local nPerPens		:= 0
	Local aCC 			:= fGM23CTT()
	Local aEstb 		:= fGM23SM0(.T.,.T.)
	Local cTpInscr		:= ""
	Local cTpInsc		:= ""
	Local cInscr 		:= ""
	Local nPosEstb		:= 0
	Local lSemFilCTT 	:= .F.
	Local lSemFilSRV 	:= .F.
	Local nPosPd 		:= 0
	Local nPosValor 	:= 0
	Local nPosHoras 	:= 0
	Local cIntegra 		:= ""
	Local aASO 			:= {}
	Local cSimples 		:= ""
	Local cIndSimp 		:= ""
	Local nValor 		:= 0
	Local nPensao		:= 0
	Local dDtProj 		:= ""
	Local cNrInsc		:= 0 
	Local cTpLot		:= ""
	Local lRet 			:= .T.
	Local nPosPd 
	Local nPosValor 
	Local nPosHoras
	Local aDadosRAZ 	:= {}
	Local aDadosCCT 	:= {}
	Local aDadosRHR 	:= {}
	Local cCodLot 		:= ""
	Local cCodRubr		:= ""
	Local cIdeRubr		:= ""
	Local cPrcrubr		:= "" 
	Local lGeraCod		:= .F. 
	Local nZ 			:= 0
	Local nX 			:= 0
	Local nW 			:= 0
	Local nY			:= 0
	Local cErroXERP		:= ""
	Local oModelSRG		:= NIL
	Local oGrid			:= NIL

	Local aAreaRCH		:= {}
	Local cProcess		:= ""
	Local cPeriodo		:= ""
	Local cNumPag		:= ""
	Local aDadosRHST 	:= {}
	Local aDadosRHSD 	:= {}	
	Local cBolsistas    := fCatTrabEFD("BOL") //'901|902|903|904|905|'
	Local cContrib      := '701|711|712|721|722|723|731|734|738|741|751|761|771|781'
	Local lCarrDep		:= .F.
	
	Local cFncSemVer	:= "GPEA010|GPEA265"
	
	Default cReg 		:= "S2399"
	Default cTpRes		:= "1"
	Default cVersEnvio	:= "2.2"
	Default nOpc 		:= 3
	Default oModel		:= Nil
		
	fIncRes(M->RA_FILIAL,StrZero(Val(cTpRes),2),@aIncRes)
	//----------------------------------------------------
	//| Tipo Rescisao Simples ou vinda da GPEA010/GPEA265
	//| Caso a chamada da funcao tenha vindo da GPEM040()
	//----------------------------------------------------
	If( cTpRes == "1" ) .And. nOpc != 5
		If  !(IsInCallStack("GPEA010") .OR. IsInCallStack("GPEA265")) .And. oModel != NIL
			oGrid 		:= oModel:GetModel('GPEM040_MGET')
			oModelSRG	:= oModel:GetModel('GPEM040_MSRG')
		EndIf
		
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf
		
		If cVersEnvio >= '2.3'
			If (IsInCallStack("GPEA010") .OR. IsInCallStack("GPEA265"))
				cIdDmDev := "R" + cEmpAnt + Alltrim(xFilial("SRA")) + SRA->RA_MAT
			Else
				cIdDmDev := "R" + cEmpAnt + Alltrim(xFilial("SRG")) + SRA->RA_MAT
			EndIf
		EndIf
		
		//----------------
		//| Evento S-2399
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
		
			//-----------------------------
			//| Varrendo o grid das verbas 
			//| Looping para centralizar dentro do aCols as rubricas iguais
			//| Quando funÁ„o diferente de G»A010 e GPEA265
			//--------------------------------------------------------------
			If !( FunName() $ cFncSemVer ) .And. lXmlVerbas

				//------------------------
				//| Verificacao de Filial 
				//| Verificar o compartilhamento das tabelas CTT e SRV
				//--------------------------------------------------------------			
				If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada
					lSemFilCTT := .T.
				EndIf

				For nI := 1 To oGrid:Length()
					oGrid:GoLine(nI)
					
					//--------------------------------
					//| Montagem da chave de pesquisa
					//| Realiza a montagem da chave de auxilio para localizar registro
					//----------------------------------------------------------------- 
					cChaveCCPD	:= oGrid:GetValue("RR_CC") + oGrid:GetValue("RR_PD")
					cChaveCC	:= oGrid:GetValue("RR_CC")
					
					nPosCCPD	:= Ascan( @aCols040,{|X| X[1] == cChaveCCPD })
					nPosCC		:= Ascan( @aCols040,{|X| X[12] == cChaveCC })				
					
					If cVersEnvio >= '2.3'
						If (SRA->RA_CATEFD $ cBolsistas + cContrib) .AND. ( PosSrv( oGrid:GetValue("RR_PD"), xFilial("SRA"), "RV_NATUREZ" ) $ "1409|4050|4051|1009" )
							Loop
						EndIf
					EndIf
					
					//----------------------------------
					//| Centro de Custo x Verba/Rubrica 
					//| Realiza o filtro para saber se a verba incide IRRF
					//| Seleciona a Verba dentro do SRA e pega seus respectivos dados
					//| Seleciona o CC    dentro da CTT e pega seus respectivos dados  
					//----------------------------------------------------------------
					If( !PosSrv( oGrid:GetValue("RR_PD"), xFilial("SRA"), "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83" )
						//--------------------
						//| Verbas / Rubricas
						//| Guarda a area atual, entra na SRV e recupera os dados da verba
						//------------------------------------------------------------------
						aAreaSRV := GetArea()
						DBSelectArea("SRV")
						SRV->(DbSetOrder(1))
						If( SRV->( dbSeek( xFilial("SRV") + oGrid:GetValue("RR_PD") ) ) )
						
							//Tratamento de compartilhamento da tabela SRV
				          If !Empty(xFilial("SRV"))
							    lGeraCod := .T.
							Else 
								lSemFilSRV := .T.
							EndIf							
							
							//------------------
							//| LÛgica lGeraCod
							//| .T. -> Exclusiva | .F. -> Compartilhada
							//------------------------------------------
							If lGeraCod
								cIdeRubr := Iif(!Empty(SRV->RV_FILIAL),SRV->RV_FILIAL , (xFilial("SRV"),SRV->RV_FILIAL) )
							Else
								If cVersEnvio >= "2.3"
									cIdeRubr := cEmpAnt
								Else
									cIdeRubr := ""
								EndIf
							Endif
						
							cCodRubr := SRV->RV_COD		//Codigo  da Rubrica
							cPrcRubr := SRV->RV_PERC		//Percent da Rubrica
							
							//----------------------------------------
							//| Recuperar a natureza da verba
							//| Se estiverem vazias, v„o para a geraÁ„o do log
							//-------------------------------------------------
							If Empty( SRV->RV_NATUREZ )
								If( Len(aErros) == 0 )
									aAdd(aErros, OemToAnsi( STR0054 ))
								Else
									aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC ) )
								EndIf
							ElseIf( SRV->RV_NATUREZ == "9219" ) .AND. !lCarrDep
								//-----------------
								//| Plano de Saude 
								//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
								//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcion·rio
								//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
								//---------------------------------------------------------------------------
								aAreaRCH := GetArea()
								DbSelectArea("RCH")
								RCH->( dbsetOrder( Retorder( "RCH" , "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG" ) ) )
								cProcess  := oGrid:GetValue("RR_PROCES")
								cPeriodo := oModelSRG:GetValue("RG_PERIODO")
								cNumPag  := oModelSRG:GetValue("RG_SEMANA")
								RCH->( dbSeek( xFilial("RCH") + cProcess + cRoteiro + cPeriodo + cNumPag ) )
								If Empty(RCH->RCH_DTFECH)
									cTabRH := "RHR"
								Else
								    cTabRH := "RHS"
								EndIf
								RestArea(aAreaRCH)
								GetRAssMed( xFilial("SRG"), oModelSRG:GetValue("RG_MAT"), "S016", cVersEnvio, cPeriodo, @aDadosRHST, @aDadosRHSD, cTabRH )
								lCarrDep	:= .T.
							EndIf
							
						EndIf
						RestArea(aAreaSRV)
					
						//------------------------------------------------
						//| Centro de Custo
						//| Guarda a area atual, entra na CTT e recupera os dados do cc
						//---------------------------------------------------------------
						aAreaCTT := GetArea()
						DBSelectArea("CTT")
						CTT->(DbSetOrder(1))
						If( CTT->( dbSeek( xFilial("CTT") + oGrid:GetValue("RR_CC") ) ) )
							cCodLot := IIf(lSemFilCTT, CTT->CTT_CUSTO, CTT->CTT_FILIAL+CTT->CTT_CUSTO )
							cTpInsc := CTT->CTT_TIPO2	// Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
							cNrInsc := CTT->CTT_CEI		// Codigo da inscricao 
							cTpLot  := CTT->CTT_TPLOT	// Tipo de LotaÁ„o (?!?)
							
							//Contagem da quantidade de CCs citados na rescisao
							If(nPosCC == 0)
								aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInsc, cNrInsc, cCodLot  } )
							EndIf
							
						EndIf
						RestArea(aAreaCTT)
		
						//------------------------------------------------
						//| Array de Dados
						//| Montagem do array com os dados a utilizar para o XML
						//-------------------------------------------------------
						If( nPosCCPD > 0 )
							aCols040[nPosCCPD, 17] += oGrid:GetValue("RR_VALOR") 	//Incrementa Valor
							aCols040[nPosCCPD, 18] := aCols[nPosCCPD, 18] + 1	  	//Incrementa Contador	
						Else
							aAdd(aCols040, { 	oGrid:GetValue("RR_CC")+ oGrid:GetValue("RR_PD"),;			//01 - Chave para pesquisa (CC+PD)
												"Dados da Verba",;					//02 - Separador - Verbas/Rubricas
												cCodRubr,;							//03 - Codigo da Rubrica
												cIdeRubr,;							//04 - Ident   da Rubrica
												cPrcRubr,;							//05 - Percent da Rubrica
												"Dados do CC",;						//06 - Separador - Centro de Custo
												cCodLot,;							//07 - Codigo da LotaÁ„o
												cTpInsc,;							//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
												cNrInsc,;							//09 - Codigo da inscricao 
												cTpLot,;							//10 - Tipo de LotaÁ„o (?!?)
												"Dados da Grid",;					//11 - Separador - Centro de Custo
												oGrid:GetValue("RR_CC"),;						//12 - Centro de Custo
												oGrid:GetValue("RR_PD"),;						//13 - Verba da rescis„o
												oGrid:GetValue("RR_DESCPD"),;						//14 - Descricao da verba
												oGrid:GetValue("RR_HORAS"),;						//15 - Horas da verba
												oGrid:GetValue("RR_VALOR"),;						//16 - Valor da verba
												oGrid:GetValue("RR_VALOR"),;						//17 - Acumulado da verba (valor inicial para soma)
												1}) 								//18 - Numero de registro repetidos (CC + PD)
						EndIf
		
					EndIf
		
					//----------------------
					//| Liquido da Rescis„o 
					//| Se a verba corrente tiver o ID de Calculo igual
					//| a 0126 O Sistema receber· o valor lÌquido da rescis„o
					//--------------------------------------------------------				
					If ( PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0126"
						nValor := oGrid:GetValue("RR_VALOR")
					EndIf
					
					//---------------------
					//| Pens„o Alimenticia
					//| Se a verba corrente tiver valor de DIRF igual aos informados
					//| Realizar· a soma do montante pago de pens„o Alimenticia
					//-----------------------------------------------------------
					If AllTrim( PosSrv(oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_DIRF" ) ) $ "8/C/C1/C2/C3"
						nPensao += oGrid:GetValue("RR_VALOR")
					EndIf
					
					//------------------------------
					//| Verba de Multiplos Vinculos
					//| Se a verba corrente, tiver seu ID de Calculo igual a 0318
					//| realizar· a procura dos multiplos vÌnculos do funcion·rio
					//------------------------------------------------------------
					If AllTrim( PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0318"
						aAreaRAZ := GetArea()
						DBSelectArea("RAZ")
						RAZ->(DbSetOrder(1))
						If( RAZ->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT ) ) )
							aDadosRAZ := GetMulVin( SRA->RA_FILIAL , SRA->RA_MAT)
							
						EndIf
						RestArea(aAreaCTT)
					EndIf
					
				Next nI
			
				//Tratando o Log
				 
				//aErros := {}
				If( Len(aErros) > 1 ) //Maior que 1 pois sempre vai existir o cabeÁalho do log de erros
					aAdd(aErros, OemToAnsi( STR0055 ) + " " + OemToAnsi( STR0056 ) ) //"est„o sem cÛdigo de rubrica cadastrada (RV_NATUREZ)." "N„o ser· possÌvel integraÁ„o com o TAF e a efetivaÁ„o da rescis„o."
					Return !lGravou
				EndIf
		
				//Ordena o Array separando por centro de custo
				//ASORT(aCols, , , { | x,y | x[2] < y[2] } )
				
				If !Empty(SRA->RA_CC) .AND. Len(aCC) > 0
					nPosLot := aScan(aCC, {|x| x[1] == FWxFilial("CTT") .AND. x[2] == SRA->RA_CC} )
					If nPosLot > 0
						cTpInscr := aCC[nPosLot,3]
						cInscr := aCC[nPosLot,4]
					EndIf
				EndIf
					
				If Empty(cTpInscr) .OR. Empty(cInscr)
					nPosEstb := aScan(aEstb, {|x| x[1] == AllTrim(SRA->RA_FILIAL)})
					If nPosEstb > 0
						cTpInscr := aEstb[nPosEstb,3]
						cInscr := aEstb[nPosEstb,2]
					EndIf
				EndIf
					

				fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
				
				If Empty(cFilEnv)
					cFilEnv:= cFilAnt
				EndIf
				
				fBusCadBenef(@aCodBenef,"FOL")
			 	For nI := 1 to len(aCodBenef)
					If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
						nPerPens += aCodBenef[nI,2]
					EndIf
				Next nI
		
				nI := 0
				
				DbSelectArea("SRX")
				SRX->(DbSetOrder(1))
				If SRX->(MsSeek(xFilial("SRX",SRA->RA_FILIAL) + "14"))
					DbSkip(3)
					cSimples := SubsTr(SRX->RX_TXT,17,1)
					If cSimples == "1"
						cIndSimp := SubsTr(SRX->RX_TXT,49,1)
					EndIf
				EndIf
			EndIf 
				
				If AllTrim(aIncRes[02]) $ "I/A" .And. oModelSRG != NIL
                dDtProj := oModelSRG:GetValue("RG_DTPROAV") 
				EndIf
			
				//Se vier da rotina de rescis„o, da carga na vari·vel de memÛria
			If  oModelSRG != NIL
			 RegToMemory("SRA",,,.F.)
			EndIf
			//-------------------
			//| Inicio do XML
			//------------------- 
			cXml := '<eSocial>'
			cXml += '	<evtTSVTermino>'
			cXml += '		<ideTrabSemVinculo>'
			cXml += '			<cpfTrab>' + Alltrim( M->RA_CIC ) + '</cpfTrab>'
			cXml += '			<nisTrab>' + ALLTRIM( M->RA_PIS )	+ '</nisTrab>'
			cXml += '			<codCateg>' + AllTrim( M->RA_CATEFD ) + '</codCateg>'
			cXml += '		</ideTrabSemVinculo>'
			cXml += '		<infoTSVTermino>'
			
			//Se for de rescis„o, n„o tem data de Demiss„o definida, ent„o pega vari·vel auxiliar
			If( FunName() $ cFncSemVer )
				cXml += '			<dtTerm>' + AllTrim( DtoS(M->RA_DEMISSA) ) + '</dtTerm>'
			Else
				cXml += '			<dtTerm>' + AllTrim( DtoS(dDataDem1) ) + '</dtTerm>'
			EndIf
			
			//Motivo de desligamento de Diretor n„o empregado (CatEfd = 721)
			If( M->RA_CATEFD $ '721' )
				cXml += '			<mtvDesligTSV>' + '</mtvDesligTSV>'
			EndIf
			
			//----------------------------------------------------------------------------------------
			//| Se vier do GPEA010 (Cad. Func) ou GPEA265 (Cad. Auton). N„o dever· entrar neste bloco.
			//| SÛ entrar· se vier das rotinas de demissıes (GPEM040 ou GPEM630)
			//----------------------------------------------------------------------------------------
			If !( FunName() $ cFncSemVer ) .And. lXmlVerbas
				cXml += '			<verbasResc>'
				cXml += '				<dmDev>'
				cXml += '					<ideDmDev>' + cIdDmDev + '</ideDmDev>'
				
				//Looping para detalhar os Centros de Custos que o Trab Atuou
				For nZ := 1 To Len( aDadosCCT )
					cXml += "						<ideEstabLot>"
					cXml += "							<tpInsc>" + If(Empty(aDadosCCT[nZ,2]),cTpInscr,aDadosCCT[nZ,2]) + "</tpInsc>"
					cXml += "							<nrInsc>" + If(Empty(aDadosCCT[nZ,3]),cInscr,aDadosCCT[nZ,3]) + "</nrInsc>"
					cXml += "							<codLotacao>" + aDadosCCT[nZ,4] + "</codLotacao>"
					
					//Looping nas verbas vindas	
					For nX := 1 To Len( aCols040 )
						//Se a verba corrente, tiver o mesmo centro custo do CTT corrente
						If( aCols040[nX, 12] == aDadosCCT[nZ,1] )
							cXml += "							<detVerbas>"
							cXml += "								<codRubr>" + aCols040[nX,3] + "</codRubr>"
							cXml += "								<ideTabRubr>" + aCols040[nX,4] + "</ideTabRubr>"
							cXml += "								<fatorRubr>" + AllTrim( Transform(aCols040[nX,5],"@E 999999999.99") ) + "</fatorRubr>"
							cXml += "								<vrUnit>" + AllTrim( Transform(aCols040[nX,16],"@E 999999999.99") ) + "</vrUnit>"
							cXml += "								<vrRubr>" + AllTrim( Transform(aCols040[nX,17],"@E 999999999.99") ) + "</vrRubr>"
							cXml += "							</detVerbas>"
						EndIf
					Next
								
					//Plano de Saude //Necess·rio rever o dependente
					If( Len(aDadosRHST) > 0 )
						cXml += "							<infoSaudeColet>"
						For nW := 1 To Len(aDadosRHST)			
							cXml += "								<detOper>"
							cXml += "									<cnpjOper>" + aDadosRHST[nW,6] + "</cnpjOper>"
							cXml += "									<regANS>" + aDadosRHST[nW,7] + "</regANS>"
							cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosRHST[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
							If( Len(aDadosRHSD) > 0 )
								For nY := 1 to Len(aDadosRHSD)
									cXml += "									<detPlano>"
									If cVersEnvio >= '2.3'
										cXml += "				                 		<tpDep>"+aDadosRHSD[nY,5]+"</tpDep>"
									EndIf
									cXml += "										<cpfDep>" + aDadosRHSD[nY,1] + "</cpfDep>"
									cXml += "										<nmDep>" + aDadosRHSD[nY,2] + "</nmDep>"
									cXml += "										<dtNascto>" + aDadosRHSD[nY,3] + "</dtNascto>"
									cXml += "										<vlrPgDep>" + AllTrim( Transform(aDadosRHSD[nY,4],"@E 999999999.99") ) + "</vlrPgDep>"
									cXml += "									</detPlano>"
								Next
							EndIf
							cXml += "								</detOper>"
						Next
						cXml += "							</infoSaudeColet>"
					EndIf
					If M->RA_CATEFD $ "738/731/734/201/202/"
						cXml += "							<infoAgNocivo>"
						cXml += "								<grauExp>" + Alltrim(M->RA_OCORREN) + "</grauExp>"
						cXml += "							</infoAgNocivo>"
					EndIf
					cXml += "							<infoSimples>"
					cXml += "								<indSimples>" + cIndSimp + "</indSimples>"
					cXml += "							</infoSimples>"
					cXml += "						</ideEstabLot>"
				Next
				cXml += '				</dmDev>'
				
				//InformaÁıes Multiplos Vinculos
				If ( Len( aDadosRAZ ) > 0 )
					cXml += "				<infoMV>"
					cXml += "					<indMV>" + aDadosRAZ[1,5] + "</indMV>"
					
					For nX := 1 To Len( aAreaRAZ )
						cXml += "					<remunOutrEmpr>"
						cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
						cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
						cXml += "						<codCateg>" + M->RA_CATEFD + "</codCateg>"
						cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
						cXml += "					</remunOutrEmpr>"
					Next
					cXml += "				</infoMV>"
				EndIf
				cXml += '			</verbasResc>'
			EndIf
			
			cXml += '		</infoTSVTermino>'
			cXml += '	</evtTSVTermino>'
			cXml += '</eSocial>'
			//-------------------
			//| Final do XML
			//-------------------	
		EndIf
	ElseIf ( cTpRes == "2" ) .And. nOpc != 5
		//------------------------
		//| Tipo Rescisao Coletiva
		//| Caso a chamada da funcao tenha vindo da GPEM630()
		//----------------------------------------------------
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
		
		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf

       If cVersaoEnv >= '2.3'
           cIdDmDev := "R" + cEmpAnt + Alltrim(xFilial("SRA")) + SRA->RA_MAT
	   EndIf 
		
		//----------------
		//| Evento S-2399
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
	
			//------------------------
			//| Verificacao de Filial 
			//| Verificar o compartilhamento das tabelas CTT e SRV
			//--------------------------------------------------------------			
			If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada
				lSemFilCTT := .T.
			EndIf
		
			//-----------------------------
			//| Varrendo o grid das verbas 
			//| Looping para centralizar dentro do aCols as rubricas iguais
			//--------------------------------------------------------------
			For nI := 1 To Len( aPd )
				
				//--------------------------------
				//| Montagem da chave de pesquisa
				//| Realiza a montagem da chave de auxilio para localizar registro
				//----------------------------------------------------------------- 
				cChaveCCPD	:= aPd[nI,2] + aPd[nI,1]
				cChaveCC		:= aPd[nI,2]
				
				nPosCCPD		:= Ascan( @aCols,{|X| X[1] == cChaveCCPD })
				nPosCC		:= Ascan( @aCols,{|X| X[12] == cChaveCC })				
				
				//----------------------------------
				//| Centro de Custo x Verba/Rubrica 
				//| Realiza o filtro para saber se a verba incide IRRF
				//| Seleciona a Verba dentro do SRA e pega seus respectivos dados
				//| Seleciona o CC    dentro da CTT e pega seus respectivos dados  
				//----------------------------------------------------------------
				If( !PosSrv( aPd[nI,1], xFilial("SRV"), "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83" )
					//--------------------
					//| Verbas / Rubricas
					//| Guarda a area atual, entra na SRV e recupera os dados da verba
					//------------------------------------------------------------------
					aAreaSRV := GetArea()
					DBSelectArea("SRV")
					SRV->(DbSetOrder(1))
					If( SRV->( dbSeek( xFilial("SRV") + aPd[nI,1]  ) ) )
					
						//Tratamento de compartilhamento da tabela SRV
			          If !Empty(xFilial("SRV"))
						    lGeraCod := .T.
						Else 
							lSemFilSRV := .T.
						EndIf							
						
						//------------------
						//| LÛgica lGeraCod
						//| .T. -> Exclusiva | .F. -> Compartilhada
						//------------------------------------------
						If lGeraCod
							cIdeRubr := Iif(!Empty(SRV->RV_FILIAL),SRV->RV_FILIAL , (xFilial("SRV"),SRV->RV_FILIAL) )
						Else
							If cVersEnvio >= "2.3"
								cIdeRubr := cEmpAnt
							Else
								cIdeRubr := ""
							EndIf
						Endif
					
						cCodRubr := SRV->RV_COD		//Codigo  da Rubrica
						cPrcRubr :=	SRV->RV_PERC	//Percent da Rubrica
						
						//----------------------------------------
						//| Recuperar a natureza da verba
						//| Se estiverem vazias, v„o para a geraÁ„o do log
						//-------------------------------------------------
						If Empty( SRV->RV_NATUREZ )
							If( Len(aErros) == 0 )
								aAdd(aErros, OemToAnsi( STR0054 ))
							Else
								aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC ) )
							EndIf
						ElseIf( SRV->RV_NATUREZ == "9219" )
							//-----------------
							//| Plano de Saude 
							//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
							//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcion·rio
							//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
							//---------------------------------------------------------------------------
							
							aDadosRHR := GetAssMed( SRA->RA_FILIAL, SRA->RA_MAT, "S016" )
						EndIf
						
					EndIf
					RestArea(aAreaSRV)
				
					//------------------------------------------------
					//| Centro de Custo
					//| Guarda a area atual, entra na CTT e recupera os dados do cc
					//---------------------------------------------------------------
					aAreaCTT := GetArea()
					DBSelectArea("CTT")
					CTT->(DbSetOrder(1))
					If( CTT->( dbSeek( xFilial("CTT") + aPd[nI,2]  ) ) )
						cCodLot := IIf(lSemFilCTT, CTT->CTT_CUSTO, CTT->CTT_FILIAL+CTT->CTT_CUSTO )
						cTpInsc := CTT->CTT_TIPO2	// Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
						cNrInsc := CTT->CTT_CEI		// Codigo da inscricao 
						cTpLot  := CTT->CTT_TPLOT	// Tipo de LotaÁ„o (?!?)
						
						//Contagem da quantidade de CCs citados na rescisao
						If(nPosCC == 0)
							aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInsc, cNrInsc, cCodLot  } )
						EndIf
						
					EndIf
					RestArea(aAreaCTT)
	
					//------------------------------------------------
					//| Array de Dados
					//| Montagem do array com os dados a utilizar para o XML
					//-------------------------------------------------------
					If( nPosCCPD > 0 )
						aCols[nPosCCPD, 17] += aPd[nI,5]	//Incrementa Valor
						aCols[nPosCCPD, 18] := aCols[nPosCCPD, 18] + 1	  	//Incrementa Contador	
					Else
						aAdd(aCols, { 	aPd[nI,2]+ aPd[nI,1],;	//01 - Chave para pesquisa (CC+PD)
											"Dados da Verba",;		//02 - Separador - Verbas/Rubricas
											cCodRubr,;					//03 - Codigo da Rubrica
											cIdeRubr,;					//04 - Ident   da Rubrica
											cPrcRubr,;					//05 - Percent da Rubrica
											"Dados do CC",;			//06 - Separador - Centro de Custo
											cCodLot,;					//07 - Codigo da LotaÁ„o
											cTpInsc,;					//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
											cNrInsc,;					//09 - Codigo da inscricao 
											cTpLot,;						//10 - Tipo de LotaÁ„o (?!?)
											"Dados da Grid",;			//11 - Separador - Centro de Custo
											aPd[nI,2],;					//12 - Centro de Custo
											aPd[nI,1],;					//13 - Verba da rescis„o
											"",;							//14 - Descricao da verba
											aPd[nI,4],;					//15 - Horas da verba
											aPd[nI,5],;					//16 - Valor da verba
											aPd[nI,5],;					//17 - Acumulado da verba (valor inicial para soma)
											1}) 							//18 - Numero de registro repetidos (CC + PD)
					EndIf
	
				EndIf
	
				//----------------------
				//| Liquido da Rescis„o 
				//| Se a verba corrente tiver o ID de Calculo igual
				//| a 0126 O Sistema receber· o valor lÌquido da rescis„o
				//--------------------------------------------------------				
				If ( PosSrv( aPd[nI,1], xFilial("SRV"), "RV_CODFOL" ) ) $ "0126"
					nValor := aPd[nI,5]
				EndIf
				
				//---------------------
				//| Pens„o Alimenticia
				//| Se a verba corrente tiver valor de DIRF igual aos informados
				//| Realizar· a soma do montante pago de pens„o Alimenticia
				//-----------------------------------------------------------
				If AllTrim( PosSrv( aPd[nI,1], xFilial("SRV"), "RV_DIRF" ) ) $ "8/C/C1/C2/C3"
					nPensao += aPd[nI,5]
				EndIf
				
				//------------------------------
				//| Verba de Multiplos Vinculos
				//| Se a verba corrente, tiver seu ID de Calculo igual a 0318
				//| realizar· a procura dos multiplos vÌnculos do funcion·rio
				//------------------------------------------------------------
				If AllTrim( PosSrv( aPd[nI,1], xFilial("SRV"), "RV_CODFOL" ) ) $ "0318"
					aAreaRAZ := GetArea()
					DBSelectArea("RAZ")
					RAZ->(DbSetOrder(1))
					If( RAZ->( dbSeek( xFilial("RAZ") + SRA->RA_MAT ) ) )
						aDadosRAZ := GetMulVin( SRA->RA_FILIAL , SRA->RA_MAT)
						
					EndIf
					RestArea(aAreaCTT)
				EndIf
				
			Next nI
			
			//Tratando o Log
			If( Len(aErros) > 1 ) //Maior que 1 pois sempre vai existir o cabeÁalho do log de erros
				aAdd(aErros, OemToAnsi( STR0055 ) + " " + OemToAnsi( STR0056 ) ) //"est„o sem cÛdigo de rubrica cadastrada (RV_NATUREZ)." "N„o ser· possÌvel integraÁ„o com o TAF e a efetivaÁ„o da rescis„o."
				Return !lGravou
			EndIf
	
			//Ordena o Array separando por centro de custo
			//ASORT(aCols, , , { | x,y | x[2] < y[2] } )
			
			If !Empty(SRA->RA_CC) .AND. Len(aCC) > 0
				nPosLot := aScan(aCC, {|x| x[1] == FWxFilial("CTT") .AND. x[2] == SRA->RA_CC} )
				If nPosLot > 0
					cTpInscr := aCC[nPosLot,3]
					cInscr := aCC[nPosLot,4]
				EndIf
			EndIf
				
			If Empty(cTpInscr) .OR. Empty(cInscr)
				nPosEstb := aScan(aEstb, {|x| x[1] == AllTrim(SRA->RA_FILIAL)})
				If nPosEstb > 0
					cTpInscr := aEstb[nPosEstb,3]
					cInscr := aEstb[nPosEstb,2]
				EndIf
			EndIf
				
			fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

			If Empty(cFilEnv)
				cFilEnv:= cFilAnt
			EndIf
			
			fBusCadBenef(@aCodBenef,"FOL")
		 	For nI := 1 to len(aCodBenef)
				If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
					nPerPens += aCodBenef[nI,2]
				EndIf
			Next nI
	
			nI := 0
			
			DbSelectArea("SRX")
			SRX->(DbSetOrder(1))
			If SRX->(MsSeek(xFilial("SRX",SRA->RA_FILIAL) + "14"))
				DbSkip(3)
				cSimples := SubsTr(SRX->RX_TXT,17,1)
				If cSimples == "1"
					cIndSimp := SubsTr(SRX->RX_TXT,49,1)
				EndIf
			EndIf
			
			If AllTrim(aIncRes[02]) $ "I/A"
				dDtProj := dDataRes + cDiaInde + 1
			EndIf
						
			//Se vier da rotina de rescis„o, da carga na vari·vel de memÛria
			RegToMemory("SRA",,,.F.)
			
			//-------------------
			//| Inicio do XML
			//------------------- 
			cXml := '<eSocial>'
			cXml += '	<evtTSVTermino>'
			cXml += '		<ideTrabSemVinculo>'
			cXml += '			<cpfTrab>' + Alltrim( M->RA_CIC ) + '</cpfTrab>'
			cXml += '			<nisTrab>' + ALLTRIM( M->RA_PIS )	+ '</nisTrab>'
			cXml += '			<codCateg>' + AllTrim( M->RA_CATEFD ) + '</codCateg>'
			cXml += '		</ideTrabSemVinculo>'
			cXml += '		<infoTSVTermino>'
			
			//Se for de rescis„o, n„o tem data de Demiss„o definida, ent„o pega vari·vel auxiliar
			If( FunName() $ cFncSemVer )
				cXml += '			<dtTerm>' + AllTrim( DtoS(M->RA_DEMISSA) ) + '</dtTerm>'
			Else
				cXml += '			<dtTerm>' + AllTrim( DtoS(dDataDem1) ) + '</dtTerm>'
			EndIf
			
			//Motivo de desligamento de Diretor n„o empregado (CatEfd = 721)
			If( M->RA_CATEFD $ '721' )
				cXml += '			<mtvDesligTSV>' + '</mtvDesligTSV>'
			EndIf
			
			//----------------------------------------------------------------------------------------
			//| Se vier do GPEA010 (Cad. Func) ou GPEA265 (Cad. Auton). N„o dever· entrar neste bloco.
			//| SÛ entrar· se vier das rotinas de demissıes (GPEM040 ou GPEM630)
			//----------------------------------------------------------------------------------------
			If !( FunName() $ cFncSemVer )
				cXml += '			<verbasResc>'
				cXml += '				<dmDev>'
				cXml += '					<ideDmDev>' + cIdDmDev + '</ideDmDev>'
				
				//Looping para detalhar os Centros de Custos que o Trab Atuou
				For nZ := 1 To Len( aDadosCCT )
					cXml += "						<ideEstabLot>"
					cXml += "							<tpInsc>" + If(Empty(aDadosCCT[nZ,2]),cTpInscr,aDadosCCT[nZ,2]) + "</tpInsc>"
					cXml += "							<nrInsc>" + If(Empty(aDadosCCT[nZ,3]),cInscr,aDadosCCT[nZ,3]) + "</nrInsc>"
					cXml += "							<codLotacao>" + aDadosCCT[nZ,4] + "</codLotacao>"
					
					//Looping nas verbas vindas	
					For nX := 1 To Len( aCols )
						//Se a verba corrente, tiver o mesmo centro custo do CTT corrente
						If( aCols[nX, 12] == aDadosCCT[nZ,1] )
							cXml += "							<detVerbas>"
							cXml += "								<codRubr>" + aCols[nX,3] + "</codRubr>"
							cXml += "								<ideTabRubr>" + aCols[nX,4] + "</ideTabRubr>"
							cXml += "								<fatorRubr>" + AllTrim( Transform(aCols[nX,5],"@E 999999999.99") ) + "</fatorRubr>"
							cXml += "								<vrUnit>" + AllTrim( Transform(aCols[nX,16],"@E 999999999.99") ) + "</vrUnit>"
							cXml += "								<vrRubr>" + AllTrim( Transform(aCols[nX,17],"@E 999999999.99") ) + "</vrRubr>"
							cXml += "							</detVerbas>"
						EndIf
					Next
								
					//Plano de Saude //Necess·rio rever o dependente
					If( Len(aDadosRHR) > 0 )
						cXml += "							<infoSaudeColet>"
						For nW := 1 To Len(aDadosRHR)			
							cXml += "								<detOper>"
							cXml += "									<cnpjOper>" + aDadosRHR[nW,6] + "</cnpjOper>"
							cXml += "									<regANS>" + aDadosRHR[nW,7] + "</regANS>"
							cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosRHR[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
							cXml += "								</detOper>"
						Next
						cXml += "							</infoSaudeColet>"
					EndIf
					If M->RA_CATEFD $ "738/731/734/201/202/"
						cXml += "							<infoAgNocivo>"
						cXml += "								<grauExp>" + Alltrim(M->RA_OCORREN) + "</grauExp>"
						cXml += "							</infoAgNocivo>"
					EndIf
					cXml += "							<infoSimples>"
					cXml += "								<indSimples>" + cIndSimp + "</indSimples>"
					cXml += "							</infoSimples>"
					cXml += "						</ideEstabLot>"
				Next
				cXml += '				</dmDev>'
				
				//InformaÁıes Multiplos Vinculos
				If ( Len( aDadosRAZ ) > 0 )
					cXml += "				<infoMV>"
					cXml += "					<indMV>" + aDadosRAZ[1,5] + "</indMV>"
					
					For nX := 1 To Len( aAreaRAZ )
						cXml += "					<remunOutrEmpr>"
						cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
						cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
						cXml += "						<codCateg>" + SRA->RA_CATEFD + "</codCateg>"
						cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
						cXml += "					</remunOutrEmpr>"
					Next
					cXml += "				</infoMV>"
				EndIf
				cXml += '			</verbasResc>'
			EndIf
			
			cXml += '		</infoTSVTermino>'
			cXml += '	</evtTSVTermino>'
			cXml += '</eSocial>'
			//-------------------
			//| Final do XML
			//-------------------
		EndIf
	Else		
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf
		//InExc3000(cXml,ctpEvento,cRecibo,cCpf,cPis,lFol,cIndApur,cPerApur)
		InExc3000(@cXml,'S-2399',SRA->RA_CIC,SRA->RA_CIC,SRA->RA_PIS,,)
	EndIf

	aErros := {} //Limpa o campo de erro que foi utilizado acima na validaÁ„o das verbas

	//Realiza geraÁ„o de XML na System
	GrvTxtArq(alltrim(cXml))

	If nOpc <> 5
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2399")
	Else
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S3000")
	EndIf
	If Len(aErros) > 0
		FeSoc2Err( aErros[1], @cErroXERP ,IIF(aErros[1]!='000026',1,2))
		aErros[1] := cErroXERP
		If Len(aErros)> 1
		  aErros[1] := aErros[2]
		EndIf 
		//SÛ exibe a mensagem se for Rescis„o Simples 
		If( cTpRes == "1" )
			// "Atencao"##"Funcionario: "##"N„o integrado com o TAF"
			Help( ,, OemToAnsi(STR0001) ,,OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], 1, 0 )
		EndIf
		lGravou := .F.
	Endif

	RestArea(aArea)

Return lGravou

/*/{Protheus.doc} fTpJorn(cTurno,cTpJorn,cDescJorn,cVersEnvio)
FunÁ„o para preenchimento das informaÁıes de jornada
@type  Function
@author Eduardo
@since 06/09/2017
@version 1.0
@param cTurno, param_type, cÛdigo do Turno
@param cTpJorn, param_type, Tipo da Jornada
@param cDscJorn, param_type, DescriÁ„o da jornada
@param cVersEnvio, string, Informa qual vers„o esocial esta sendo tratadol
@return lRet,boolean, Retorno se o Tipo de Jornada est· preenchido(Esse retorno È tratado na funÁ„o solicitante apenas se o layout for 2.3)
/*/
Function fTpJorn(cTurno,cTpJorn,cDscJorn,cVersEnvio,cFilTrab)
Local nTpJorn		:= 0
Local aAreaSR6		:= GetArea()
Local aTpJorn       := RetSx3Box( Posicione("SX3", 2, "R6_TPJORN", "X3CBox()" ),,, 1 )
Local lRet          := .T.

Default cTurno      := ""
Default cTpJorn     := ""
Default cDscJorn    := ""
Default cVersEnvio  := "2.2"
Default cFilTrab := ""

dbSelectArea("SR6")
SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
SR6->(dbSetOrder(1))//R6_FILIAL+R6_TURNO

IF empty(SR6->R6_FILIAL)
	cChaveSR6 := xFilial("SR6")+ cTurno
Else
	cChaveSR6 := xFilial("SR6",cFilTrab)+ cTurno
Endif

if SR6->(dbseek(cChaveSR6)) // so gera se o turno for encontrado
    If cVersEnvio < "2.3"
        if val(SR6->R6_TPJORN) >= 1
            cTpJorn := "9"
        else
            cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
        endif
        if SR6->R6_TPJORN == "02"
            cDscJorn := "ESCALA 12 X 36"
        endif 
        if SR6->R6_TPJORN == "99"
            cDscJorn := SR6->R6_DTPJOR
        endif 		
    Else
        //--------------------------------------------------------------------------
        //BLOCO A SER EXECUTADO QUANDO A VERSAO 2.3 DO ESOCIAL ESTIVER ATIVA
        //--------------------------------------------------------------------------
		nTpJorn:= Val(SR6->R6_TPJORN)
		If nTpJorn >= 1 .And. nTpJorn < 99
			cTpJorn :=  cvaltochar(val(SR6->R6_TPJORN))
			cDscJorn:=  AllTrim( aTpJorn[ Ascan( aTpJorn, { |x| substr(x[1],1,At("=",x[1])-1) == AllTrim(StrZero(val(SR6->R6_TPJORN),2,0) )} )][3] ) 
		EndIf
	EndIf
Endif	

RestArea(aAreaSR6)

If Empty(cTpJorn) .And. cVersEnvio >= "2.3"
    lRet:= .F.
EndIf

Return lRet

/*/{Protheus.doc} fTpDep(aDependent,lVer23)
FunÁ„o que retorna a string xml do tipo de dependente
@type  Function
@author Eduardo
@since 08/09/2017
@version 1.0
@param aDependent, array, array com o dependente
@param lVer23, boolean, Checagem da vers„o do esocial
@return cXml,String, retorno do tipo de dependente tratando as duas versıes do eSocial.
/*/
function fTpDep(aDependent,cVersEnvio)
Local cXml:= ""

Default cVersEnvio := "2.2"
If cVersEnvio >= "2.3"
	if val(aDependent[1])<03 
		cXml += '<tpDep>'+aDependent[1]+'</tpDep>'
	elseif val(aDependent[1])==03 .or. val(aDependent[1]) ==05
		cXml += '<tpDep>03</tpDep>'
	elseif val(aDependent[1])==04 
		cXml += '<tpDep>04</tpDep>'					     	
	elseif val(aDependent[1])>=06 .and. val(aDependent[1]) <=08							     	
		cXml += '<tpDep>06</tpDep>'
	elseif val(aDependent[1])==09
		cXml += '<tpDep>09</tpDep>'
	elseif val(aDependent[1])==10
		cXml += '<tpDep>10</tpDep>'
	elseif val(aDependent[1])==11
		cXml += '<tpDep>11</tpDep>'
	elseif val(aDependent[1])==12
		cXml += '<tpDep>12</tpDep>'
	elseif val(aDependent[1])==13						
		cXml += '<tpDep>99</tpDep>'
	Endif
Else
	if val(aDependent[1])<03 
		cXml += '<tpDep>'+aDependent[1]+'</tpDep>'
	elseif val(aDependent[1])==03 .or. val(aDependent[1]) ==05
		cXml += '<tpDep>03</tpDep>'
	elseif val(aDependent[1])==04 
		cXml += '<tpDep>08</tpDep>'					     	
	elseif val(aDependent[1])>=06 .and. val(aDependent[1]) <=08							     	
		cXml += '<tpDep>04</tpDep>'
	elseif val(aDependent[1])==09
		cXml += '<tpDep>05</tpDep>'
	elseif val(aDependent[1])==10
		cXml += '<tpDep>06</tpDep>'
	elseif val(aDependent[1])==11
		cXml += '<tpDep>07</tpDep>'
	elseif val(aDependent[1])==12
		cXml += '<tpDep>15</tpDep>'
	elseif val(aDependent[1])==13						
		cXml += '<tpDep>99</tpDep>'
	Endif
EndIF
Return cXml

/*/{Protheus.doc} fCatEfd
Consulta FopÁıes para catefd 
@type function
@author Eduardo
@since 13/12/2017
@version 1.0
@param l1Elem, ${param_type}, (DescriÁ„o do par‚metro)
@param cPreSelect, character, (DescriÁ„o do par‚metro)
@param nMaxSel, numÈrico, (DescriÁ„o do par‚metro)
@param cCpoFiltro, character, (DescriÁ„o do par‚metro)
@return lRet, lÛgico, 
/*/Function fCatEfd( l1Elem , cPreSelect,nMaxSel, cCpoFiltro )

Local aNewSelect		:= {}
Local aPreSelect		:= {}
Local aArea			:= {}
Local cFilSRV			:= xFilial("RCC")
Local cTitulo			:= ""
Local MvParDef		:= ""
Local MvRetor			:= ""
Local MvParam			:= ""
Local lRet			:= .T.
Local nFor			:= 0
Local nAuxFor			:= 1
Local MvPar     		:= NIL

DEFAULT cPreSelect		:= ""
DEFAULT l1Elem			:= .F.
DEFAULT nMaxSel			:= 10
DEFAULT cCpoFiltro		:= ""
Begin Sequence

	For nFor := 1 To Len( cPreSelect ) Step 3
		aAdd( aPreSelect , SubStr( cPreSelect , nFor , 3 ) )
	Next nFor

	cAlias 	:= Alias()
	MvPar	:= &(Alltrim(ReadVar()))
	mvRet	:= Alltrim(ReadVar())		
		
	If !( l1Elem )
		For nFor := 1 TO Len(alltrim(MvPar))
			Mvparam += Subs(MvPar,nAuxFor,3)
			MvParam += Replicate("*",3)
			nAuxFor := (nFor * 3) + 1
		Next
	Endif
	mvPar 	:= MvParam
		
	IF Empty( __afCatEfd__ )
		__afCatEfd__	:= BldafCatEfd( cFilSRV )
	EndIF
	
	IF !( lRet := !Empty( __afCatEfd__ ) )
		Help(" ",1,"GPENFILIAL")	//Cadastro de verbas nao existe para a filial
		Break
	EndIF	

	For nFor := 1 To Len( __afCatEfd__ )
		IF ( aScan( aPreSelect , SubStr( __afCatEfd__[ nFor ] , 1 , 3 ) ) == 0.00 )
			If !Empty(cCpoFiltro)
				aArea:= getArea()
				dbSelectArea("RCC")
				//POSICIONA O SRV
				PosSRV(Left(__afCatEfd__[ nFor ],3), cFilSRV)
				RestArea(aArea)
				If &cCpoFiltro $ "1/S"
					MvParDef+=Left(__afCatEfd__[ nFor ],3)
					aAdd(aNewSelect , __afCatEfd__[nFor])
				EndIf
			Else
				MvParDef+=Left(__afCatEfd__[ nFor ],3)			
				aAdd( aNewSelect , __afCatEfd__[ nFor ] )
			EndIf				
		EndIF
	Next nFor

	IF f_Opcoes(@MvPar,cTitulo,aNewSelect,MvParDef,12,49,l1Elem,3,nMaxSel)
		For nFor := 1 To Len( mVpar ) Step 3
			IF ( SubStr( mVpar , nFor , 3 ) # "***" )
				mvRetor += SubStr( mVpar , nFor , 3 )
			Endif
		Next nFor
		&MvRet := Alltrim(Mvretor)
	EndIF

End Sequence

dbSelectArea(cAlias)

Return( lRet )

/*/{Protheus.doc} BldafCatEfd
Respons·vel por montagem do array para apresentar no fpÁıes
@type function
@author Eduardo
@since 13/12/2017
@version 1.0
@param cFilRCC, character, Filial da tabela RCC
@return aCateg, array, Vetor para montagem do FOpÁıes
/*/Static Function BldafCatEfd( cFilRCC )

Local aArea		:= GetArea()
Local aQuery	:= {}
Local aCateg	:= {}
Local cCateg	:=  '201*202*305*308*401*410*701*711*712*721*722*723*731*734*738*741*751*761*771*781*901*902*903' 
Local bSkip		:= { || IIF( SUBSTR(RCC->RCC_CONTEU,1,3) $ cCateg , aAdd( aCateg , ( SUBSTR(RCC->RCC_CONTEU,1,3)   + " - " + SUBSTR(RCC->RCC_CONTEU,6,100) ) ),) , .F. }

#IFDEF TOP
	aQuery		:= Array( 03 )
	aQuery[01]	:= "RCC_FILIAL='"+cFilRCC+"'"
	aQuery[02]	:= " AND  RCC_CODIGO = 'S049'"
	aQuery[03]	:= " AND D_E_L_E_T_=' ' "
#ENDIF

RCC->( GdMontaCols(	NIL				,;	
					NIL				,;
					NIL				,;
					NIL				,;
					NIL				,;
					{				 ;
						"RCC_FILIAL"	,;
						"RCC_CODIGO"	,;
						"RCC_CONTEU"	 ;
					}				,;
					NIL				,;
					"RCC"			,;
					cFilRCC			,;
					NIL				,;
					bSkip			,;
					.F.				,;
					.F.				,;
					.F.				,;
					NIL				,;
					.F.				,;
					.F.				,;
					aQuery			,;
					.F.				,;
					.T.				,;
					.F.				,;
					.T.				,;
					.F.				,;
					.F.				,;
					.F.				 ;
				   );
	  )

RestArea( aArea )

Return( aClone( aCateg ) )

/*/{Protheus.doc} fGetTpPagto
FunÁ„o respons·vel por devolver os Tipo de Pagamento para cada trabalhador
Esta funÁ„o ser· respons·vel pela montagem das TAGs <undSalFixo>
Desenvolvido com base no roteiro de folha
@type class
@author marcos.coutinho
@since 06/02/2018
@version 1.0
@param cTpPagto (c) RA_TIPOPGT (M ou S)
@param cCatFunc (c) RA_CATFUNC (A, C, D, E, G, H, I, J, M, P, S, T) 
@param cSalario
@see OpÁıes disponiveis para a tag <undSalFixo>
#1 - Por hora
#2 - Por dia
#3 - Por semana
#4 - Por quizena
#5 - Por mÍs
#6 - Por tarefa
#7 - N„o aplic·vel
/*/
Function fGetTpPagto( cTpPagto, cCatFunc, cSalario )
Local cPagamento	:= ""
Default cTpPagto	:= ""
Default cCatFunc	:= ""
Default cSalario	:= 0

// Autonomo, Comissionado, Pro-Labore, Estag Mensal, Tarefeiro
If cCatFunc $ "A|C|E|P|T"

	// Sem Salario (zerado)
	If cSalario == 0
		//Tarefeiro sem sal·rio
		If cCatFunc == "T"
			cPagamento := "6"
			
		//Comissionado sem sal·rio
		ElseIf cCatFunc == "C"
			cPagamento := "7"
			
		EndIf
	// Com Salario
	Else
		If cTpPagto == "S"
			cPagamento := "3"
		Else
			cPagamento := "5"
		EndIf
	EndIf

// Estag Horista, Horista
ElseIf cCatFunc $ "H|G"
	cPagamento := "1"

// Diarista
ElseIf cCatFunc == "D"
	cPagamento := "2"

// Semanalista
ElseIf cCatFunc == "S"
	cPagamento := "1"
	
// Mensalista
ElseIf cCatFunc == "M"
	cPagamento := "5"

//Professor Mensalista
Elseif cCatFunc == "I"
	cPagamento := "5"
	
//Professor Aulista
Elseif cCatFunc == "J"
	cPagamento := "6"
	
EndIf

Return cPagamento

/*/{Protheus.doc} fGetValCpo
FunÁ„o respons·vel por retornar o conte˙do do campo
vari·vel de memÛria ou banco.
Caso o usu·rio n„o tenha acesso ao campo conforme o NÕVEL o campo n„o estar· na memÛria,
ent„o pegaremos o valor da tabela.
@type Function
@author claudinei.soares
@since 15/03/2018
@version 1.0
@param cCampo
/*/
Function fGetValCpo( cCampo )

Local aArea		:= GetArea()
Local xRet

Default cCampo	:= ""

If IsMemVar( cCampo )
	xRet := "M->" + cCampo
Else
	xRet := "SRA->" + cCampo 
Endif

RestArea(aArea)

Return &xRet
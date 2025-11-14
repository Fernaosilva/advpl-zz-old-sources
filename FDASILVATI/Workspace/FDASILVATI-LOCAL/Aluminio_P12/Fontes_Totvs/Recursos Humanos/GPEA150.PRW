#include "Protheus.ch"
#include "inkey.ch"
#include "setcurs.ch"
#include "siga.ch"
#INCLUDE "GPEA150.CH"
#define Confirma 1

Static lGp150Grv := ExistBlock( "GP150GRV" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA150  ³ Autor ³ J.Ricardo                   ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao Parametros                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS       ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Mauricio MR³11/01/06³------------³ Incluido campo Ano (AA1) para o parametro³±±
±±³            ³        ³------------³ 45 (Rais) e mantido o historico das infor³±±
±±³            ³        ³------------³ macoes.								    ³±±
±±³Luiz Gustavo|06/12/06³Melhor      ³ Inclusao da funcao MenuDef() para        ³±±  
±±³      	   ³--------³------------³ versao 9.12                              ³±± 
±±³Silvia      |17/01/07³107546      ³ Habilitar o parametro 20 para Agentina   ³±± 
±±³Luiz Gustavo|29/01/07³116748      ³Retiradas funcoes de ajuste de dicionario.|±±  
±±³Silvia      |13/04/07³123549      ³ Acerto Tabelas - Argentina -Paraguai     ³±± 
±±³Silvia      ³06/06/07³122838      ³ Parametro para aviso previo trabalhado   ³±±
±±³            ³        ³------------³ Argentina.     					        ³±±
±±³Pedro Eloy  ³05/10/07³134241      ³ Ajuste no tratamento do incluir MenuDef()³±±
±±³Jonatas     ³11/01/08³136032      ³ Alteracao da tabela 60-Jubilacion.       ³±±
±±³Gisele V.   ³07/02/08³109354      ³ Ajustes p/ unificar os fontes do Protheus³±±
±±³            ³        ³------------³ 9.12 (GPE) com o GSP. Alterações:        ³±±
±±³            ³        ³------------³ Filtrar tabelas para MEX e BRA(GSP).     ³±±
±±³            ³        ³------------³ Tratamento p/ AS/400.                    ³±±
±±³Marcelo     ³08/02/08³137771		 ³Incluido campo p/ calculo da aliquota de  ³±±
±±³            ³        ³      		 ³dependente no parametro 64 (Cuota Mutual).³±±
±±³Marcelo     ³21/02/08³137771		 ³Incluido campo Hasta 2.5 Sal. Minimo no   ³±±
±±³            ³        ³      		 ³parametro 64 (Cuota Mutual).              ³±±
±±³Silvia      ³04/07/07³128391	     ³Alteracao na tabela 62-IRP e inclusao da  ³±±
±±³            ³        ³     		 ³tabela 83-Deducao IRPF - URuguai          ³±±
±±³Kelly       ³20/03/08³140894		 ³Disponibilizada tabela 39 - Seguro de Vida³±±
±±³            ³        ³            ³para Paraguai.                            ³±±
±±³Raphael Z.  ³09/05/08³136327      ³Ajustada funcao fAltSR5 para Sescoop      ³±±
±±³Marcelo     ³10/06/08³145889      ³Correcao na validacao dos parametros 60,  ³±±
±±³            ³        ³            ³63,64,65 e 66 - ARG.                      ³±±
±±³Leandro Dr. ³07/11/08³004173      ³Ajuste no help dos campos da tabela X62   ³±±
±±³Marcelo     ³03/12/08³154845      ³Ajuste da picture do parametro 58.        ³±±
±±³Renata      ³16/12/08³ 10040/2008 ³Ajuste no parametro 09 - tabela IRF,      ³±±
±±³            ³        ³            ³incluindo nova faixa, e ajuste nos        ³±±
±±³            ³        ³            ³mnemonicos aTabIr e aTabIr13			    ³±±
±±³Alberto /   ³30/04/09³0010254/2009³Incluida funcao AjustaX59(), para incluir ³±± 
±±³Renata      ³        ³            ³novos campos no cadastro de tarefas (para-³±±
±±³            ³        ³            ³metro X59), devido integracao dos sistemas³±±
±±³            ³        ³            ³Protheus x RM Classis Net (RM)            ³±± 
±±³Luciana     ³08/05/09³0003255/2009³Ajuste nos Help's de campo do parametro de³±±
±±³            ³        ³            ³IR referente a nova faixa incluida.       ³±±
±±³Jonatas     ³28/05/09³0012703/2009³Ajuste em LOCSEGSOC p/ desmembrar o       ³±±
±±³            ³        ³            ³encargo do empregador no param. 69.       ³±±
±±³Luciana     ³05/08/09³0017254/2009³Ajuste na fAltSr5 para substituicao da    ³±±
±±³   		   |	    |            |Coluna de Seg. Invalidez por Comissao AFP |±±
±±³Tatiane Mati³12/08/09³            ³ Ajustes no fontes para não deixar fixo o ³±±
±±³            ³        ³            ³ tamanho do campo filial.                 ³±±
±±³Renata/     ³16/11/09³0026818/2009³ Ajustes no AjustaX59, para atualizacao do³±±
±±³Alberto     ³        ³            ³ SRX qdo mais de uma empresa.				³±±
±±³Allyson M.  ³06/01/10³0030489/2009³ Implementacao do CHKRH() p/ adicionar os ³±±
±±³			   ³        ³------------³filtros criados no "controle de acesso ao	³±±
±±³			   ³        ³------------³usuario"									³±±
±±³Marcelo     ³06/01/10³0030709/2009³Acerto em AjustaX59 para retornar a tabela³±±
±±³            ³        ³            ³SRX ao indice 1 apos checar a estrutura.  ³±±
±±³Renata      ³26/01/10³0023337/2009³Incluido Ano e Mes nos encargos da empresa³±±
±±³            ³        ³            ³(parametro 14)						    ³±±
±±³Mauricio T. ³09/03/10³0004630/2010³Na pesquisa da tabela SRX considerar a    ³±±
±±³            ³        ³      		 ³Filial do RX_COD com tamanho maximo(12)   ³±±
±±³Tatiane Mati³27/03/10³0006987/2010³Alterada a validacao do campo filial para ³±±
±±³            ³        ³      		 ³gestao corporativa.                       ³±±
±±³Alex        ³30/04/10³008393/2010 ³Incluido o AjusteX59, porque a Consulta   ³±±
±±³            ³        ³            ³Padrao e unica para todos os paises       ³±±
±±³            ³        ³            ³e para o Brasil deve ser diferente o X59. ³±±
±±³Christiane V³11/06/10³013586/2010 ³Liberacao da tabela 22 para o Uruguai     ³±±
±±³Mauricio MR ³03/09/10³0020039/2010³Complementada a chave do parametro 22- As-³±±
±±³            ³        ³            ³sistencia Medica.						    ³±±
±±³Christiane V³24/09/10³0017741/2010³Criação das funções: fAjustaSR5Uru e 	    ³±±
±±³            ³        ³            ³ConvertSRXURU	    						³±±
±±³Emerson Camp³22/11/10³0026693/2010³Ajuste para nova interface 11. Projeto    ³±±
±±³            ³        ³            ³versão 11.5	    						³±±
±±³Marcia Moura³07/01/11³27526/2010  ³Inclusao em X32 - X32_CODHOM              ³±± 
±±³Alessandro  ³18/03/11³0006427/2011³Tratamento de novas funcionalidades p/ o  ³±±
±±³Santos      ³        ³            ³calculo de professores.                   ³±±
±±³Andreia     ³10/06/11³SDOVS4      ³criacao de campo no parametro 66 do Chile.³±±
±±³Tiago Malta ³13/06/11³0012777/2011³Alteração de telas para a versão p11.5.   ³±± 
±±³Luciana     ³08/07/11³0015413/2011³Inclusao de help dos campos Cod. Tarefa,  ³±±
±±³            ³        ³            ³Cod. Homolognet e Rendimento 4 do cadastro³±±
±±³            ³        ³            ³de parametros.                            ³±±
±±³Mauricio MR ³18/07/11³0015437/2011³Ajuste no tamanho do campo x14_CODGPS.    ³±±
±±³L.Trombini  ³08/08/11³0018287/2011³Criação de um novo limite de UF para sis- ³±± 
±±³            ³        ³            ³Sistema Antigo de AFP e demais impostos   ³±± 
±±³Allyson M.  ³10/01/12³0000406/2012³Ajustes p/ criar o campo X14_RECFAT no pa-³±± 
±±³            ³        ³      TEHKYK³rametro 14.			    				³±±
±±³M.Silveira  ³13/03/12³0006391/2012³Acerto no param. 65 para corrigir o limite³±±
±±³            ³        ³      TERAYP³do campo X65_LIMSIS.                      ³±±
±±³Allyson M   ³02/04/12³0008101/2012³Ajustes p/ criar o campo X14_SESCOO p/    ³±±
±±³            ³        ³      TESZPK³compatibilizacao do ambiente.             ³±± 
±±³Allyson M   ³05/04/12³0008661/2012³Ajustes p/ criar o PE GP150GRV apos as    ³±±
±±³            ³        ³      TETPJK³inclusao/alteracao/exclusao.              ³±± 
±±³Allyson M   ³17/04/12³0009590/2012³Ajuste p/ atualizar o help do campo       ³±±
±±³            ³        ³      TEVCAK³X14_RECFAT no parametro 14.               ³±± 
±±³Natie       ³19/04/12³0009739/2012³Inclusao do campo X14_MINGPS p/armazenar  ³±± 
±±³            ³        ³      TEVHSQ³vlr minimo p/recolhimento da GPS          ³±±
±±³Natie       ³19/04/12³0009739/2012³Inclusao do HELP X14_MINGPS               ³±± 
±±³            ³        ³      TEVHSQ³                                          ³±±
±±³R.Berti	   ³16/05/12³TEYTER		 ³Ajuste tamanho do cpo X69_LIMITE p/CHILE e³±±
±±³            ³        ³            ³MANTIDO O HISTORICO: Nova funcao generica ³±±
±±³            ³        ³            ³ConvSRXAll()								³±±
±±³Gustavo M.  ³17/05/12³TEPB98	   	 ³Atualizacao do help do campo X32_FGTSMR	³±± 
±±³Allyson M   ³29/05/12³0014024/2012³Ajustes p/ aumentar o limite de registros ³±±
±±³            ³        ³      TFC258³cadastrados para 99999.		            ³±± 
±±³Allyson M   ³04/06/12³0014579/2012³Ajuste p/ corrigir gravacao do campo      ³±±
±±³            ³        ³      TFCWL6³X14_RECFAT.					            ³±± 
±±³Allyson M   ³11/06/12³0011758/2012³Ajustes p/ criar o campo X14_PERRAT no    ³±±
±±³            ³        ³      TEYSWE³parametro 14 p/ envio a SEFIP.            ³±±  
±±³Claudinei S.³14/06/12³0014951/2012³Acerto no param. 68 e 69 para corrigir o  ³±±
±±³            ³        ³      TFDN97³nome do campo ano, CHI.                   ³±± 
±±³Allyson M   ³26/06/12³0015941/2012³Criacao de funcoes p/ efetuar a conversao ³±±
±±³            ³        ³      TFFJH7³dos campos percentuas p/ 4 casas decimais ³±± 
±±³            ³        ³            ³no parametro 14.						    ³±±
±±³Gustavo M   ³30/07/12³14913/2012  ³Inclusao da filial no parametro 11 (Sal.  ³±±
±±³            ³        ³    TFDLHF  ³Minimo).					                ³±±
±±³Allyson M   ³31/08/12³0022281/2012³Ajuste na validacao da estrutura do para- ³±±
±±³            ³        ³      TFRMSP³metro 14.									³±± 
±±³Allyson M   ³03/09/12³0022581/2012³Ajuste p/ atualizar a estrutura do para-  ³±±
±±³            ³        ³      TFS540³metro 14 caso esteja desatualizado.		³±± 
±±³Allyson M   ³19/09/12³0023955/2012³Ajuste no help da pergunta X14_RECFAT     ³±±
±±³            ³        ³      TFUMBY³devido adicao de nova opcao.				³±±
±±³Gustavo M   ³26/09/12³0024096/2012³Ajuste na SRX caso seja atualizado o SIGA ³±±
±±³            ³        ³      TFUTHW³GPE.							            ³±±  
±±³Luis Artuso ³16/10/12³0024097/2012³Ajuste na funcao AcertHLP  para inclusão  ³±±
±±³            ³        ³      TFUTIA³de help nos campos: X09_ALIQ5,X09_PARC5,  ³±±
±±³            ³        ³            ³X59_HRSEXT,X59_HRSFAL,X59_DTBLOQ,         ³±±
±±³            ³        ³            ³X59_MOTBLQ								³±±
±±³Fabio G.	   ³04/01/13³TGHOU7      ³Ajuste na Funcao AjustaX59 para verificar ³±±
±±³            ³        ³            ³existencia/inclusao  do campo X59_DTREAJ.	³±±
±±³Mauricio MR ³30/01/13³TGEFOZ      ³Implementacao do P.E. GPA150MN.           ³±±
±±³            ³        ³0030287/2012³                                         	³±±
±±³Allyson M.  ³31/01/13³TGLLT4      ³Ajuste em fVerX14Dec(), p/ alterar as va- ³±±
±±³            ³        ³            ³riaveis de validacao.						³±±
±±³Allyson M.  ³20/02/13³TGQJIO      ³Ajuste nos campos do parametro 45 - RAIS. ³±±
±±³Allyson M.  ³08/03/13³TGEB40      ³Melhoria para que o usuario so consiga    ³±±
±±³            ³        ³            ³visualizar os registros da SRX com filial ³±±
±±³            ³        ³            ³em branco ou da filial a que ele possui   ³±±
±±³            ³        ³            ³acesso no Configurador.   				³±±
±±³Allyson M.  ³02/04/13³TGWCFL      ³Ajuste em Gpea150VFil() p/ nao permitir   ³±±
±±³            ³        ³            ³informar uma filial que o usuario nao tem ³±±
±±³            ³        ³            ³acesso.   								³±±
±±³Fabio G.    ³16/07/13³TGWCFL      ³Ajuste para os campos X59_DTREAJ e X59_DT-³±±
±±³            ³        ³            ³BLOQ nao mostrar data base na inclusao de ³±±
±±³            ³        ³            ³novo registro. 							³±±
±±³Cecilia C.  ³12/08/13³THNDUX      ³Ajuste para nao permitir informar uma data³±±
±±³            ³        ³            ³de bloqueio anterior a data de reajuste.  ³±±
±±³Emerson Camp³16/08/13³0011748/2013³Incuir novo campo do parâmetro 14 Encargos³±±
±±³            ³        ³THFBX6      ³Empresa para contemplar o detalhamento do ³±±
±±³            ³        ³            ³regime de tributação SIMPLES quando este  ³±± 
±±³            ³        ³            ³for adotado pela empresa.                 ³±± 
±±³Fabio G.    ³16/07/13³THPEKL      ³Ajuste para nao exibir error.log quando na³±±
±±³            ³        ³            ³acessibilidade não estiver incluida Filial³±±
±±³            ³        ³            ³e estiver priorizada.						³±±
±±³Gustavo M.  ³27/08/13³THQG99      ³Ajuste para verificar a filial da SRX.    ³±±
±±³Gustavo M.  ³28/08/13³THRJNB      ³Ajuste na busca do parametro 15.		    ³±±
±±³Fabio G.    ³18/09/13³THTXCZ      ³Ajuste para exibir Filial corretamente com³±±
±±³            ³        ³            ³ o grupo vinculado ao usuario.			³±±
±±³Emerson Camp³23/09/13³0024156/2013³Implementação do novo campo na tabela X32 ³±±
±±³            ³        ³THUVSP      ³ Tipos de rescisões                       ³±±
±±³Emerson Camp³26/09/13³0024156/2013³Ajuste no Help no campo X32_MOTDE da      ³±±
±±³            ³        ³THVKGR      ³ tabela S056                              ³±±
±±³Fabio G.    ³11/10/13³THX014      ³Ajuste p/ corrigir error.log quando usua- ³±±
±±³            ³        ³            ³rio estiver vinculado a mais de um grupo.	³±±
±±³Fabio G.    ³21/10/13³THVY21      ³Ajuste para validar "S" ou "N" no Campo   ³±±
±±³            ³        ³            ³X32_INDENI e mostrar Help correto.    	³±±
±±³Allyson M.  ³12/11/13³THXQGU      ³Ajuste em fAccess() p/ nao ocasionar erro ³±±
±±³            ³        ³            ³na verificacao dos acessos do grupo e     ³±±
±±³            ³        ³            ³ajuste para verificacao do parametro 15. 	³±±
±±³Antonio C.  ³16/01/14|TIENVX	     |Ajuste p/ layout ano base 2013 criação do ³±±
±±³            ³        |      	     |campo Tipo Ponto no parametro 45 - RAIS   ³±± 
±±³Marcia Moura³05/02/14|TIHO69      |Ajuste de Valid e Help  X32_MOTDES        ³±±
±±³Glaucia M.  ³21/02/14|TIIL14      |Ajuste de Valid e Help  X32_MOTDES        ³±±
±±³Claudinei S.³26/02/14|TIIQRY      |Alterada para considerar as permissoes    ³±±
±±³            ³        |      	     |do grupo mesmo quando SRX for exclusiva.  ³±± 
±±³Allyson M.  ³07/04/14³TIHNY6      ³Ajuste na validacao e help do campo do pa-³±±
±±³            ³        ³            ³rametro 14 - X14_RECFAT.     				³±±
±±³Fabio G.    ³08/05/14³TPHK44      ³Ajuste na funcao fVerifData() p/ nao per- ³±±
±±³            ³        ³            ³mitir que seja incluido registro com datas³±±
±±³            ³        ³            ³ja Fechadas.								³±±
±±³Renan Borges³15/05/14³TPINMU      ³Ajuste para não desconfigurar parametro 59³±±
±±³            ³        ³            ³quando houver modo de acesso exclusivo.   ³±±
±±³Claudinei S.³24/09/14³TQBGDX      ³Incluido o campo X32_MULDET para que seja ³±±
±±³            ³        ³            ³informado em qual verba sera paga a multa ³±±
±±³            ³        ³            ³do contrato determinado,incluida a segunda³±±
±±³            ³        ³            ³linha de registro no parametro 32.        ³±±
±±³Caio C F	   ³18/11/14³TQXGJQ      ³Ajuste na validação dos acessos dos grupos³±±
±±³            ³        ³            ³de usuário 								³±±
±±³Renan Borges³19/01/15³TRJNC2      ³Ajuste para realizar o tratamento dos re- ³±±
±±³            ³        ³            ³gistros do parametrô 32 mesmo quando a ta-³±±
±±³            ³        ³            ³bela de estrutura dos parametros (SR5) já ³±±
±±³            ³        ³            ³tenha sido ajustada em outra empresa.     ³±±
±±³Mariana M.  ³05/02/15³TRKESV      ³Ajuste na funcao gp150Mnt() p/ nao permi- ³±±
±±³            ³        ³            ³tir que seja incluido registro com datas  ³±±
±±³            ³        ³            ³no parametro 45.							³±±
±±³L.Trombini  ³26/03/15³TRKESV      ³Ajustado o fonte para que no cadastro do  ³±±
±±³            ³        ³            ³parametro de tarefas o campo codigo da    ³±±
±±³            ³        ³            ³verba possa conter letras  				³±±
±±³L.Trombini  ³09/04/15³TRWLWM      ³Ajustado o fonte para que no cadastro do  ³±±
±±³            ³        ³            ³parametro de rescisões o campo Pgt. Mult. ³±±
±±³            ³        ³            ³Det. para a validação aceitar brancos     ³±±
±±³Renan Borges³05/05/15³TSFVF6      ³Ajuste para verificar campo a ser alterado³±±
±±³            ³        ³            ³corretamente, para casos onde o cliente,  ³±±
±±³            ³        ³            ³volte para um RPO cuja a estrutura é seja ³±±
±±³            ³        ³            ³antiga.                                   ³±±
±±³Henrique V. ³12/05/15³TSDDDX      ³Ajuste para corrigir a Picture do campo   ³±±
±±³            ³        ³            ³X32_MULDET, para que o campo aceite caract³±±
±±³            ³        ³            ³ere junto de numeros                      ³±±
±±³Claudinei S.³29/06/15³TRMZGV      ³Criado o campo X14_SENAI5 para se informar³±±
±±³            ³        ³            ³o % do adicional da contribuicao ao SENAI ³±±
±±³            ³        ³            ³para empresas com mais de 500 funcionarios³±±
±±³Claudinei S.³30/06/15³TRMZGV      ³Ajustado o help do campo X14_SENAI5.      ³±±
±±³Claudinei S.³03/07/15³TSUDVG      ³Ajustada a funcao fX32Vld() p/ considerar ³±±
±±³            ³        ³            ³a segunda linha de registros do param. 32.³±±
±±³Mariana M.  ³18/09/15³TTAMIM      ³Ajustada a função aEmpresas para que o    ³±±
±±³            ³        ³            ³sistema mostre corretamente os acessos de ³±±
±±³            ³        ³            ³acordo configuração do usuário		    ³±±
±±³Marcia Moura³18/04/16³TURPFY      ³Ajuste para carregar novamente a data base³±±
±±³Mariana M   ³05/05/16³TVBDYM		 ³-Criado validação de Aviso para executar o³±±
±±³            ³        ³            ³compatibilizador 287 e não gerar error.log³±±
±±³            ³        ³            ³ao entrar na rotina Info Exclusivas Está- ³±±
±±³            ³        ³            ³gio(Inclusão e Alteração) TUMZW4			³±±
±±³            ³        ³            ³-Incluido no campo RA_RESCRAI e X32_RESCRA³±±
±±³            ³        ³            ³opção 63 – Falecimento decorrente de aci- ³±±
±±³            ³        ³            ³dente do trabalho de trajeto (ocorrido no ³±±
±±³            ³        ³            ³trajeto residência-trabalho-residência)	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gpeA150()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local aAliasReg:={}
Local cFiltro  :=""
Local aRet := AllGroups()                            
Local nI   := 0
Local nX   := 0
Local aGrupos := {}	
Local lPrioriza := .F.	
Local aInfoGrp	:= {}
Local aGrupos	:= {}

Private aCRA 		:= { STR0001,STR0002,STR0003 }  //"Confirma"###"Redigita"###"Abandona"
Private aCA  		:= { STR0001,STR0003 }  //"Confirma"###"Abandona"
Private aInfoUser	:= {}
Private aInfoGrup	:= AllGroups(.F.) 
Private lAdmin  	:= FWIsAdmin( __cUserID )
Private aEmp		:= {}
Private nTamFil		:= FWGETTAMFILIAL
Private nTotLinhas 	:= 0
Private nLinAcols
Private lUsadoGP 	:= IF(Empty(X3USADO("RE_TPDATO")),.F.,X3USADO("RE_TPDATO"))

PRIVATE aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina 

If cPaisLoc == "URU"
	dbSelectArea("SR5")
	If SR5->(!dbSeek(RhTamFilial(xFilial("SX5"))+"X61"+"0114") ) //Verificar se o campo existe, caso não exista não foi executado o update
			Aviso(OemToAnsi(STR0024), OemToAnsi(STR0037), {OemToAnsi(STR0036)})
	    Return
	Endif
Endif
		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Parametros											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
fAtuSR5()
SX5Resc()

Private cFilterSR5	:=	'R5_ORDEM == "00" '
If cPaisLoc == "ARG"
	cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|14|15|32|39|41|44|45|58|61")'
Elseif cPaisLoc $ "PAR"
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|14|15|20|22|24|26|32|35|41|44|45|46|58")'
ElseIf cPaisLoc == "CHI"
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|14|15|20|22|24|26|32|35|39|41|44|45|46|58")'
ElseIf cPaisLoc == "URU"
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|10|14|15|20|24|26|32|35|39|41|44|45|46|58")'
ElseIf cPaisLoc == "DOM"
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "04|05|08|09|10|14|15|20|22|24|26|32|35|39|41|44|45|46|58|59")'
ElseIf cPaisLoc == "MEX"
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|04|05|08|09|10|11|14|15|19|20|22|24|26|32|35|39|41|44|45|46|58")'
ElseIf cPaisLoc == "BRA" .AND. lUsadoGP
    cFilterSR5 += '.AND. !(SubStr(R5_CAMPO,1,2) $ "01|08|09|10|11|20|22|26|35|39|58|")'
Endif
//--- Adiciona o filtro criado p/ o usuario na tabela SR5
cFiltro := ChkRh( "GPEA150" , "SR5" , "1" )


If ( !Empty(cFiltro), cFilterSR5 += '.AND. '+cFiltro, )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Display de dados especificos deste Programa                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := OemToAnsi(STR0010)  //"Cadastro de Parƒmetros"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui novos codigos de Afastamento de acordo com a versao 5.0 da SEFIP  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncAfast()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__GPESR5PA := .T.

Chk_Pack("SRX",20)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui ou altera parametros do SIGAGPE.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fAltSr5()
AcertX14()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustar os campos de acordo com a parametrizacao da integra- ³
//³ cao com RM-Classix.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IntRMClassX59()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se usuario nao for administrador, busca os acessos do usuario³
//³ Se ele possui acesso a todas as filiais, sera administrador. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAdmin     
    //Ordem pelo ID do usuário/grupo
	PswOrder( 1 )   
	//Pesquisa por usuario - Obtem as informcoes de usuário.
	PswSeek( __cUserID, .T. )
	aInfoUser := PswRet( 2 )
	//Procura o Grupo por Codigo
	aRet := AllGroups(.F.)  
	//Obtem os Grupos no qual o usuário participa e carrega sua posicao
	aGrupoAc := UsrRetGrp()
	//-- Verifica se prioriza o grupo de acessos
	lPrioriza:= aInfoUser[1][11]               
	//--Obtem informações de grupo do usuario	
   	aEmpresas(@aEmp)  
	
	For nX:= 1 To Len(aGrupoAc)
		If lPrioriza 
			For nI := 1 to Len(aRet)
				nPos	 := Ascan(aRet, {|X| Alltrim(aRet[nI, 1, 1]) == aGrupoAc[nX]})
				If (nPos > 0)
					nRecVal  := nPos 
				EndIf		
			Next nI	
			//Verifica quais Empresa e Filiais
			aRetPrio := FWGrpEmp(aGrupoAc[nRecVal])
			//clona os acessos de Empresas e Filiais do grupo
	   		aInfoUser[1][6]:= aClone(aRetPrio)
	   	EndIf	
	Next               

 	//-- Se prioriza grupo, verifica se algum grupo eh de administrador
	IF lPrioriza                                
        lAdmin :=  fAccess(aEmp,'@@@@') 
    Endif
	
	IF !lAdmin
		IF Len(aInfoUser[1][6]) > 0
			lAdmin    := If( aInfoUser[1][6][1] == "@@@@", .T., .F. )
		Endif  
	Endif
EndIf							

dbSelectArea("SR5")
dbSetOrder(1)
Set Filter to &cFilterSR5.
dbGoTop()
mBrowse( 6, 1,22,75,"SR5" )

dbSelectArea("SR5")
Set Filter To
dbSetOrder(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Mnt  ³ Autor ³ R.H.                  ³ Data ³ 10.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Manutencao de Parametros                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp150Mnt(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Mnt(cAlias,nReg,nOpcx)

Local nCnt 			:= 0
Local nFreeze
Local cDeonde  		:= ""
Local nUsar    		:= 0
Local lRepara  		:= .T.
Local a150Field		:= {}
Local nSavRec  		:= RecNo()
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local dDtArqSl		:= DDATABASE
Private cTip    	:= SUBS(SR5->R5_ARQUIVO,2,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada espec¡fica para o Parƒmetro Semanas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTip == "01"
	GpeA170()
	Return( Nil )
Elseif cTip == "02"
	GpeA200(nOpcx)
	Return( Nil )
ElseIf cTip == "59"  .or. cTip == "45"
	dDataBase := cTod(" / / ")	
Endif

Set Filter To
cAlias := "SRX"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 030 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array de campos alteraveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0],aHeader[0],Continua:=.F.,nUsado:=0


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("Sx2")
	dbSeek(cAlias)
	dbSelectArea("SR5")
	dbSetOrder(2)
	dbSeek(RhTamFilial(xFilial("SR5")) + "X" + cTip )
	nRegistros := If(R5_TAMANHO<=0,1,R5_TAMANHO)
	cTodos     := R5_TIPO
	cParametro := R5_DESCRIC
	nFreeze    := VAL(R5_RELACAO)
	While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
		If R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
			nUsado++
			AADD(aHeader,{ Trim( R5_TITULO ),R5_CAMPO,R5_PICTURE,R5_TAMANHO,R5_DECIMAL,;
										R5_VALID,R5_USADO,R5_TIPO,R5_F3,R5_RESERV,VAL(R5_ORDEM),VAL(R5_POSICAO),R5_CHAVE } )
		Endif
		dbSkip()
	EndDo

	dbSetOrder(1)
	If Len(aHeader) = 0
		Help(" ",1,"A150SSR5")
		Exit
	Endif

	nCnt := 0
	dbSelectArea("SRX")
	dbSetOrder(1)
	dbSeek ( xFilial("SRX") + cTip )
	While ! Eof() .And. RX_FILIAL == xFilial("SRX") .And. RX_TIP == cTip
        //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
		If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
			If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0  .and. ;
				!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
				SRX->( dbSkip() )  
				Loop						
			EndIf
		EndIf
		nCnt ++
		dbSkip()
	Enddo
    If nCnt > 0  .And. nOpcx = 3    //--Quando Inclusao e existir Registro
		Help(" ",1,"A150CPFIL")
		Exit
    Elseif nCnt = 0 .And. nOpcx # 3  //--Quando Nao for Inclusao e nao existir Registro
		Help(" ",1,"A150CPFIL1")
		Exit
	Endif
	nCnt := Int(nCnt/nRegistros)
	nCnt := If (nOpcx = 3,1,nCnt)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    PRIVATE aCOLS[nCnt][nUsado+If(nOpcx=2.Or.nOpcx=6,0,1)]
	nItens := nCnt := 0                                             

	If nOpcx # 3
	    If cTip == "15"
			fCarrega15(nRegistros,@nItens,nOpcx)    
	    Else
			dbSeek( xFilial('SRX') + cTip )
			While !Eof() .And. RX_FILIAL == xFilial('SRX') .And. RX_TIP == cTip
				nReg := 1
		        //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
				If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
					If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0  .and. ;
						!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
						SRX->( dbSkip() )  
						Loop						
					EndIf
				EndIf
				nCnt ++
				If nCnt > Len(aCols)
					lRepara := .F.
					Help(" ",1,"A150REPARA")
					Exit
				Endif
				While ! Eof() .And. RX_FILIAL == xFilial('SRX') .And. RX_TIP = cTip .And. nReg <= nRegistros
					dbSelectArea("SR5")
					dbSeek( RhTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
					While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
						IF R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
							nUsar := VAL(SR5->R5_POSICAO)
							nItens ++
							cDeOnde := "SRX->" + IF (SR5->R5_DEONDE = "RX_CODCHAVE","RX_COD",SR5->R5_DEONDE)
							If R5_TIPO = "C"
								aCOLS[nCnt,nUsar] := Subs(&cDeOnde,R5_DE,R5_QUANTOS)
							ElseIf R5_TIPO = "N"
								aCOLS[nCnt,nUsar] := VAL(Subs(&cDeOnde,R5_DE,R5_QUANTOS))
							ElseIf R5_TIPO = "D"
								aCOLS[nCnt,nUsar] := if( "/" $ subs(&cDeOnde,R5_DE,R5_QUANTOS), CTOD((Subs(&cDeOnde,R5_DE,R5_QUANTOS)),"DDMMYY"),StoD((SubStr( &cDeOnde,R5_DE,R5_QUANTOS )),"DDMMYY" )	)
							Endif
						Endif
						dbSkip()
					EndDo
					dbSelectArea("SRX")
					nReg ++
					dbSkip()
				EndDo
				If nOpcx = 4
					aCOLS[nCnt][nUsado+1] := .F.
				Endif	
				nReg ++  
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Utilizada para validar se Mes/Ano podem ser alterados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTip == "45"
			   nTotlinhas:= nCnt
  			Endif 
	    Endif
		If !lRepara
			Exit
		Endif

		If nItens = 0
			Help(" ",1,"A150SP")
			Exit
		Endif
    Else
		dbSelectArea(cAlias)
		nCnt := 1
		nReg := 1
		dbSelectArea("SR5")
		dbSeek( RhTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
		While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
	
			While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
				IF R5_usado != " " .And. cNivel >= Val( R5_NIVEL )
					nUsar := VAL(SR5->R5_POSICAO)
					If R5_TIPO = "C"
						aCOLS[1,nUsar] := SPACE(R5_TAMANHO)
					ElseIf R5_TIPO = "N"
						aCOLS[1,nUsar] := 0
					ElseIf R5_TIPO = "D"
						aCOLS[1,nUsar] := CTOD("")
					Else
						nUsar --
					Endif
				Endif
				dbSkip()
			EndDo
			nReg ++
		Enddo
		aCOLS[1,nUsado+1] := .F.  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utilizada para validar se Mes/Ano podem ser alterados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotlinhas:=0
	Endif	        
	
                  
	nOpca := 0
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0011 + cTip) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL //"Parƒmetro "
	@ aObjSize[1,1]+10,aObjSize[1,2]+10  SAY OemToAnsi(cTip+"  -  "+cParametro) of oDlg Pixel
	oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,"gp150LinOk","gp150TudOk","",If(nOpcx=2.Or.nOpcx=6,Nil,.T.),,nFreeze,.F.,99999)
	oGet:lf3Header := .T.
   	ACTIVATE MSDIALOG oDlg centered ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()})

	If nOpcA == Confirma
		Begin Transaction
			nCnt := 0
			dbSelectArea(cAlias) 
			dbSetOrder(1)
			//--Alteracao
			If nOpcx = 4
				dbSeek( xFilial('SRX') + cTip )
				While !Eof() .And. RX_FILIAL == xFilial('SRX') .And.RX_TIP == cTip
			        //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
					If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
						If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0  .and. ;
							!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
							SRX->( dbSkip() )  
							Loop						
						EndIf
					EndIf	
					RecLock(cAlias,.F.,.T.)
					nCnt ++
					dbDelete()
					MsUnlock()
					dbSkip()
				Enddo
			Endif
			//--Gravacao na Inclusao e Alteracao        
			If nOpcx = 3 .Or. nOpcx = 4
				gp150Grava(cAlias,cTip,nOpcx)
				//Processa Gatilhos
				EvalTrigger()
			Endif	
			//--Delecao			
			If nOpcx = 6
				F150Dele()
			Endif	
		End Transaction
	Endif
	Exit
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SR5"
dbSelectArea(cAlias)
Set Filter to &cFilterSR5.
Go nSavRec

IF ( nOpcX == 3 )
	MBrChgLoop(.F.)
EndIf	

If cTip == "59" .OR. cTip == "45"
	DDATABASE := dDtArqSl    
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Imp  ³ Autor ³ Fernando Joly         ³ Data ³ 04.06.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Impressao de Parametros                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp150Imp(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Imp(cAlias,nReg,nOpcx)
Local cSaveMenuh,nCnt,GetList:={}
Local nFreeze
Local cDeonde := ''
Local nUsar   := 0
Local cDet1   := ''
Local lEnd    := .F.
Local lRepara := .T.
Local X

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a integridade dos dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local a150Field := {}
Local nSavRec   := RecNo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1  := 'Parametro '
Local cDesc2  := 'Ser  impresso de acordo com os Parametros solicitados pelo'
Local cDesc3  := 'usuario.'
Local cString := 'SX3' // alias do arquivo principal (Base)
Local aOrd    := {} //Ordem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { 'Zebrado',2,'Administra‡„o',1,2,1,'',1 }
Private NomeProg := 'GPEA'
Private aLinha   := {}
Private nLastKey := 0
Private cPerg    := ''
Private cTip     := SUBS(SR5->R5_ARQUIVO,2,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo   := 'IMPRESSAO DE PARAMETROS - '
Private AT_PRG   := 'GPEA'
Private wCabec0  := 1
Private wCabec1  := ''
Private Contfl   := 1
Private Li       := 0
Private nTamanho := 'P'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada espec¡fica para o Parƒmetro Semanas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTip $ '01,02'
	If cTip = '01'
		// GpeA170()
		Help(' ',1,'NODISPOPC')
	Else
		//GpeA200(nOpcx)
		Help(' ',1,'NODISPOPC')
	Endif
	Return( Nil )
Endif
Set Filter To
cAlias := 'SRX'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array de campos alteraveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0]
	Private aGETS[0]
	Private aHeader[0]
	Private Continua := .F.
	Private nUsado   := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('Sx2')
	dbSeek(cAlias)
	dbSelectArea('SR5')
	dbSetOrder(2)
	dbSeek(RhTamFilial(xFilial("SR5")) + 'X' + cTip )
	nRegistros := If(R5_TAMANHO<=0,1,R5_TAMANHO)
	cTodos     := R5_TIPO
	cParametro := R5_DESCRIC
	nFreeze    := VAL(R5_RELACAO)

	While !EOF() .And. ( R5_ARQUIVO = "X" + cTip )
		If R5_usado != ' ' .And. cNivel >= Val( R5_NIVEL )
			nUsado++
			AADD(aHeader,{ Trim( R5_TITULO ),R5_CAMPO,R5_PICTURE,R5_TAMANHO,R5_DECIMAL,;
										R5_VALID,R5_USADO,R5_TIPO,R5_F3,R5_RESERV,VAL(R5_ORDEM),VAL(R5_POSICAO),R5_CHAVE } )
		Endif
		dbSkip()
	EndDo

	dbSetOrder(1)
	If Len(aHeader) = 0
		Help(' ',1,'A150SSR5')
		Exit
	Endif

	nCnt := 0
	dbSelectArea(cAlias)
	dbSetOrder(1)
	dbSeek ( xFilial(cAlias) + cTip )

	While ! Eof() .And. RX_FILIAL == xFilial('SRX') .And.  RX_TIP = cTip
        //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
		If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
			If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0  .and. ;
				!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
				SRX->( dbSkip() )  
				Loop						
			EndIf
		EndIf
		nCnt ++
		dbSkip()
	Enddo

	nCnt := Int(nCnt/nRegistros)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aCols [ nCnt , nUsado ]

	nItens := nCnt := 0
    If cTip == "15"
		fCarrega15(nRegistros,@nItens,nOpcx)    
    Else
	
		dbSeek ( xFilial('SRX')+ cTip )
		While ! Eof() .And. RX_FILIAL == xFilial('SRX') .And. RX_TIP = cTip
			nReg := 1
		        //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
				If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
					If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0  .and. ;
						!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
						SRX->( dbSkip() )  
						Loop						
					EndIf
				EndIf
			nCnt ++
			If nCnt > Len(aCols)
				lRepara := .F.
				Help(' ',1,'A150REPARA')
				Exit
			Endif
	
			While ! Eof() .And. RX_TIP = cTip .And. RX_FILIAL == xFilial('SRX') .And. nReg <= nRegistros
				dbSelectArea('SR5')
				dbSeek(RhTamFilial(xFilial("SR5")) + 'X' + cTip + STRZERO(nReg,2) )
				While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) <= nReg
					IF R5_usado != ' ' .And. cNivel >= Val( R5_NIVEL )
						nUsar := VAL(SR5->R5_POSICAO)
						nItens ++
						cDeOnde := 'SRX->' + IF (SR5->R5_DEONDE = 'RX_CODCHAVE','RX_COD',SR5->R5_DEONDE)
						If R5_TIPO == 'C'
							aCOLS[nCnt,nUsar] := Subs(&cDeOnde,R5_DE,R5_QUANTOS)
						ElseIf R5_TIPO == 'N'
							aCOLS[nCnt,nUsar] := VAL(Subs(&cDeOnde,R5_DE,R5_QUANTOS))
						ElseIf R5_TIPO == 'D'
							aCOLS[nCnt,nUsar] := if( "/" $ subs(&cDeOnde,R5_DE,R5_QUANTOS), CTOD((Subs(&cDeOnde,R5_DE,R5_QUANTOS)),"DDMMYY"),StoD((SubStr( &cDeOnde,R5_DE,R5_QUANTOS )),"DDMMYY" )	)
						Endif
					Endif
					dbSkip()
				EndDo
				dbSelectArea('SRX')
				nReg ++
				dbSkip()
			EndDo
			nReg ++
		EndDo
    EndIf
	If !lRepara
		Exit
	Endif

	If nItens == 0
		Help(" ",1,"A150SP")
		Exit
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTit     := Titulo + Upper(AllTrim(cParametro))
	cDesc1   += AllTrim(cParametro)
	NomeProg += StrZero(Val(cTip),3)
	At_Prg   += StrZero(Val(cTip),3)
	Titulo   += Upper(AllTrim( ftAcento(cParametro) ))

	For X := 1 to Len(aHeader)
		If aHeader[X,7] == 'X'
			cDet1   :=  If(len(cdet1) == 0,'',' ') +Upper( AllTrim(ftAcento(aHeader[X,1])) )
			If Len(wCabec1) + Max(aHeader[X,4]+aHEader[X,5] ,;
					Len(aHeader[X,1]) + 1 ) > 220
				Exit
			EndIf
			wCabec1 += Space(Max(aHeader[X,4]+aHEader[X,5] ,;
				Len(aHeader[X,1]) + 1 ) - Len(cDet1) ) + cDet1
		Else
			Loop
		EndIf
	Next X

	aReturn[4] := If(Len(wCabec1)>80,1,2) // 1=Comprimido 2=Normal
	cTamRel    := nTamanho := If(aReturn[4]==1,'G','P')

	If aReturn[4] == 2 .And. Len(Titulo) > 42
		Titulo := Left(Titulo,42)
	EndIf

	WnRel :='GPEA'+ StrZero(Val(cTip),3) // Nome Default do relatorio em Disco
	WnRel :=SetPrint(cString,WnRel,cPerg,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,cTamRel)

	If nLastKey == 27
		Exit
	Endif
	SetDefault(aReturn,cString)
	If nLastKey == 27
		Exit
	Endif

	RptStatus({|lEnd| GA150Imp(@lEnd,WnRel,cString)},titulo)
	Exit
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SRX')
dbSetOrder(1)
cAlias := 'SR5'
dbSelectArea(cAlias)
Set Filter to &cFilterSR5.
Go nSavRec
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GA150Imp ³ Autor ³ R.H. - Fernando Joly  ³ Data ³ 08.05.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de Parametros.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GA150Imp(lEnd,WnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd        - A‡Æo do Codelock                             ³±±
±±³          ³ WnRel       - T¡tulo do relat¢rio                          ³±±
±±³Parametros³ cString     - Mensagem			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GA150Imp(lEnd,WnRel,cString)
Local cDet      := ""
Local cConteudo := ''
Local X
Local Y

SetRegua(Len(aCols))

FOR X := 1 to Len(aCols) // Impressao do Conteudo dos Parametros

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	For Y := 1 to Len(aHeader)
		If aHeader[Y,7] == 'X'
			If ValType(aCols[X,Y]) == 'N'
				cPict := '@E ' + Replicate('9',aHeader[Y,4])
				If aHeader[Y,4] > 0
					cPict += '.'+Replicate('9',aHeader[Y,5])
				EndIf
				cConteudo := AllTrim( Transform( aCols[X,Y], cPict ) ) + ' '
			ElseIf ValType(aCols[X,Y]) == 'D'
				cConteudo := DtoC(aCols[X,Y]) + ' '
			Else
				cConteudo := If(empty(aCols[X,Y]),aCols[X,Y],ftAcento(aCols[X,Y])) + ' '
			EndIf
			If Len(cDet) + Max( Len(aHeader[Y,1]) + 1 , ;
					aHeader[Y,4] + aHeader[Y,5] ) > 220
				Exit
			EndIf
			cDet += Space( Max( Len(aHeader[Y,1]) + 1 , ;
				aHeader[Y,4] + aHeader[Y,5] ) - Len(cConteudo) ) + cConteudo
		Else
			Loop
		EndIf
	Next Y

	Impr(cDet,'C')
	cDet := ''

NEXT X
Impr('','F')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do Relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(WnRel)
Endif

MS_Flush()

Return Nil

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Grava³ Autor ³ J. Ricardo            ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo de Valores Variaveis                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp150Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Grava(cAlias,cTip,nOpcX)
Local cChaveRX_COD 	:= ""
Local cInclFilial 	:= cFilial
Local nLin 			:= 0
Local nCol			:= 0
Local nLInAtivas 	:= 0
Local cRelacao      := ""
Local cCC2 			:= ""
Local cPD2			:= ""
Local nCnt			:= 0
Local cTpCont2      := ""     
Local nTamCod       := TamSX3("RX_COD")[1]
Local nTamTxt       := TamSX3("RX_TXT")[1]

Default lGp150Grv := ExistBlock( "GP150GRV" )

AEVAL(aCols,{ |x| If(x[nUsado+1]=.F.,++nLin,nLin) } )

Private aColsGrava [ nLin , nUsado ]

ASort(aHeader,,,{|x,y| x[11] < y[11] })

nLinAtivas := 0
For nLin := 1 To Len(aCols)
	If aCols[nLin,nUsado+1] = .F.
		++ nLinAtivas
		For nCol := 1 To Len(aHeader)
			aColsGrava[nLinAtivas,nCol] := aCols[nLin,aHeader[ncol,12]]
		Next
	Endif
Next

aCols := Aclone(aColsGrava)

For nCnt =1 TO Len(aCols)
	If substr(aHeader[1,2],1,3) == "X15"
		If aCols[nCnt,6]==0 .and. aCols[nCnt,7]==0 .and. aCols[nCnt,8]==0
			loop
		EndIf
	Endif
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta variavel sera usada no inicializador padrao do parametro³
	//³ 15.                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinAcols := nCnt

	cChaveRX_COD := ""
	nCol := 0
	nReg := 1
	cCod := SPACE(nTamCod)
	cTxt := SPACE(nTamTxt)
	dbSelectArea("SR5")
	dbSeek(RhTamFilial(xFilial("SR5")) + "X" + cTip + STRZERO(nReg,2) )
	While !EOF() .And. ( R5_ARQUIVO = "X" + cTip  )
		While !EOF() .And. ( R5_ARQUIVO = "X" + cTip ) .And. VAL(R5_REG) = nReg
			If  R5_TIPO = "F"
				If cTip = "15"
				    cRelacao := InitPad(SR5->R5_RELACAO)
				    cRelacao := if(ValType(cRelacao)=="N",alltrim(str(cRelacao)),cRelacao)
				Else
				    cRelacao := AllTrim(SR5->R5_RELACAO)
				Endif    				    
				IF R5_DEONDE = "RX_TXT"                                   
					cTxt := If(R5_DE=1,"",Subs(cTxt,1,(R5_DE-1)))+SUBS(cRelacao,1,R5_TAMANHO)+Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
				ELSEIF R5_DEONDE = "RX_COD"
					cCod := If(R5_DE=1,"",Subs(cCod,1,(R5_DE-1)))+SUBS(cRelacao,1,R5_TAMANHO)+Subs(cCod,R5_DE+R5_QUANTOS,nTamCod-(R5_DE+R5_QUANTOS))
				ENDIF
			ElseIf ( R5_usado != " " .And. cNivel >= Val( R5_nivel ) )
				nCol ++
				IF R5_DEONDE = "RX_TXT"
					cTxt := If(R5_DE=1,"",Subs(cTxt,1,(R5_DE-1))) + a150Transf(aCOLS[nCnt,nCol]) + Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
					//-- Guarda os codigos de C.custo e verba para grava-los no segundo registro 
    				If cTip == "15" .and. Alltrim(R5_CAMPO) $"X15_PD"
    				   If Alltrim(R5_CAMPO) $"X15_PD"		
	    				   cPD2 := cTxt
	    			   EndIf	   
    				ElseIf cTip == "15" .and. Alltrim(R5_CAMPO) $"X15_TPCONT"
    				   If Alltrim(R5_CAMPO) $"X15_TPCONT"
	    				   cTpCont2 := a150Transf(aCOLS[nCnt,nCol])+Subs(cTxt,R5_DE+R5_QUANTOS,nTamTxt-(R5_DE+R5_QUANTOS))
	    			   EndIf	   
    				EndIf
				ELSEIF R5_DEONDE = "RX_COD"
					If VAL(R5_REG) = 1 .And. R5_DEONDE = "RX_CODCHAVE"
						cChaveRX_COD += a150Transf(aCOLS[nCnt,nCol])
					Endif
					cCod := If(R5_DE=1,"",Subs(cCod,1,(R5_DE-1)))+a150Transf(aCOLS[nCnt,nCol])+Subs(cCod,R5_DE+R5_QUANTOS,nTamCod-(R5_DE+R5_QUANTOS))
				ENDIF
			ElseIf R5_usado = " " .And. R5_DEONDE = "RX_CODCHAVE"
				cCod := Left(cChaveRX_COD+Space(nTamCod),nTamCod)
			ElseIf cTip == "15" .and. R5_usado = " " .And. R5_DEONDE = "RX_TXT"
    			If Alltrim(R5_CAMPO) $"X15_PD2"
    			    cTxt := cPD2
   				ElseIf Alltrim(R5_CAMPO) $"X15_TPCON2"
    			    cTxt := Subs(cTxt,1,(R5_DE-1))+cTpCont2
    			ElseIf Alltrim(R5_CAMPO) $"X15_PD3" .AND. !lUsadoGP
    			    cTxt := cPD2
   				ElseIf Alltrim(R5_CAMPO) $"X15_TPCON3" .AND. !lUsadoGP
    			    cTxt := Subs(cTxt,1,(R5_DE-1))+cTpCont2
   				EndIf
			Endif
			dbSkip  ()
		EndDo
		If Len(AllTrim(cTxt+cTip+cCod)) = 0
			Exit
		Endif
		dbSelectArea("SRX")
		RecLock(cAlias,.T.)
		nPos :=  Ascan(aHeader, { |x| "FILIAL" $ x[2] } )
		If nPos > 0
			Replace SRX->RX_FILIAL WITH aCols[nCnt,nPos]
		Else
			Replace SRX->RX_FILIAL WITH cInclFilial
		Endif

		Replace SRX->RX_TIP    WITH cTip
		Replace SRX->RX_COD    WITH cCod
		Replace SRX->RX_TXT    WITH cTxt
		MsUnlock()
		nReg ++
		cTxt := Space(nTamTxt)
		cCod := Space(nTamCod)
		dbSelectArea("SR5")
	Enddo
	//    Endif
Next

//PE criado conforme solicitacao da OAS
If lGp150Grv 
	ExecBlock( "GP150GRV", .F., .F., { nOpcX, aHeader, aCols} )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150LinOk³ Autor ³ J. Ricardo            ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150LinOk(o)
Local nx,lRet 		:= .T.
Local cChave
Local nCnt 			:= 0    
Local nPosEncerr	:= 0
Local nPosDtEncerr	:= 0 
Local nPosPat		:= 0
Local nPosViAte5	:= 0
Local nPosViAci5	:= 0
Local nPosServPr	:= 0
Local nPosAdmCoz	:= 0
Local nPosRfConv	:= 0
Local nPosRfTran	:= 0
Local nPosCestAl	:= 0
Local nPosAlConv	:= 0      
Local nPosAno		:= 0
Local nPosMes		:= 0
Local nPosDtreaj    := 0
Local nPosDtbloq    := 0
Local nPosContrb	:= 0
Local nPosSimp		:= 0 

If aCols[n,nUsado+1]  = .F.
	For nx = 1 To Len(aHeader)
		If Empty(aCols[n,nx])
			If aHeader[nx,10] == "S" .And. EMPTY(aCols[n,nx])
            //o:ColPos := nx
				//o:RefreshCurrent()
				Help(" ",1,aHeader[nx,2])
				lRet := .F.
				Exit
			Endif
		Endif
	Next nx    
	
	If cTip == "14"  //Encargos Empresa
		nPosAno:= GDFieldPos('X14_AA1')
		nPosMes:= GDFieldPos('X14_MM1') 

		cChave := aCols[n,1]+aCols[n,2]+aCols[n,3]+aCols[n,4]
	    Aeval(aCols,{ |x| If ((cChave == x[1]+x[2]+x[3]+x[4] .AND. x[Len(x)]==.F.), nCnt++ ,"") })

		If nCnt > 1
			MsgInfo( STR0026 + CRLF ) //"Chave do Registro ja Cadastrada"
			lret := .F.
		Endif
				
		If ( Empty(aCols[n , nPosMes ] ) .and. Val(aCols[n , nPosAno] ) > 0  ) 
       		MsgInfo( STR0032 + CRLF  ) //"Se ano estiver preenchidom, mes nao pode ficar em branco "
			lret := .F.
	 	EndIf                   
	 	
		If ( Val(aCols[n , nPosMes ] ) > 0 .and. Empty(aCols[n , nPosAno] )  ) 
       		MsgInfo( STR0033 + CRLF  ) //"Se mes estiver preenchido, ano nao pode ficar em branco"
			lret := .F.
	 	EndIf          
	 	
	 	If fGP150_CTR()
	 		nPosContrb 	:= GDFieldPos('X14_CONTRB')
	 		nPosSimp	:= GDFieldPos('X14_SIMPLE')
	 		If ( Val(aCols[n , nPosSimp ] ) <> 1 .and. !Empty(aCols[n , nPosContrb] )  ) 
	       		MsgInfo( STR0046 + CRLF  ) //"O campo 'Id.Cntb.Sub.' só poderá ter conteúdo se o campo 'Opt. Simples' for igual a 1  "
				lret := .F.
		 	EndIf 
	 	EndIf
	ElseIf cTip == "15"  //Complemento GPS
		cChave := aCols[n,1]+aCols[n,2]+aCols[n,3]+aCols[n,4]+aCols[n,5]+aCols[n,11]
	    Aeval(aCols,{ |x| If ((cChave == x[1]+x[2]+x[3]+x[4]+x[5]+x[11] .AND. x[Len(x)]==.F.), nCnt++ ,"") })
		If nCnt > 1
			MsgInfo( STR0026 + CRLF ) //"Chave do Registro ja Cadastrada"
			lret := .F.
		Endif
	
	Elseif cTip == "45"      //Rais                          
		nPosEncerr		:= GDFieldPos('X45_CENCER')
		nPosDtEncerr	:= GDFieldPos('X45_DENCER') 
		nPosPat			:= GDFieldPos('X45_PAT') 
		nPosViAte5		:= GDFieldPos('X45_VIATE5') 	
		nPosViAci5		:= GDFieldPos('X45_VIACI5') 			
		nPosServPr		:= GDFieldPos('X45_SERVPR') 					
		nPosAdmCoz		:= GDFieldPos('X45_ADMCOZ') 					
		nPosRfConv		:= GDFieldPos('X45_RFCONV') 
		nPosRfTran		:= GDFieldPos('X45_RFTRAN') 
		nPosCestAl		:= GDFieldPos('X45_CESTAL') 
		nPosAlConv		:= GDFieldPos('X45_ALCONV') 
	    If ( 	( aCols[n , nPosEncerr] == "1" ) .AND. Empty(aCols[n , nPosDtEncerr] ) ) .OR. ;
	    		( ( aCols[n , nPosEncerr] <>  "1" ) .AND. !Empty(aCols[n , nPosDtEncerr] ))
				MsgInfo( STR0029 + CRLF  ) //"Os conteúdos dos campos 'Encerr.Ativ' e 'Dat.Ecerr.' estão incoerentes."
			lret := .F.
		Endif  
	  	If  ( aCols[n , nPosPat] == "1" ) 		.AND.;
	  	 	( Empty( aCols[n , nPosViAte5] ) 	.AND.  Empty( aCols[n , nPosViAci5] )	)	
    		MsgInfo( STR0030 + CRLF  ) //"Os campos referentes ao Programa de  Alimentação do Trabalhador - PAT , 'V.Ate 5 Min.' e 'V.Aci.5 Min.', não foram preenchidos."
			lret := .F.
		Endif   
		If  ( aCols[n , nPosPat] <> "1" ) 	.AND. (	!Empty( aCols[n , nPosViAte5] ) 	.OR. ;
			!Empty( aCols[n , nPosViAci5] ) .OR. 	!Empty( aCols[n , nPosServPr] ) 	.OR. ;
			!Empty( aCols[n , nPosAdmCoz] ) .OR. 	!Empty( aCols[n , nPosRfConv] ) 	.OR. ;
			!Empty( aCols[n , nPosRfTran] ) .OR. 	!Empty( aCols[n , nPosCestAl] ) 	.OR. ;
			!Empty( aCols[n , nPosAlConv] )	)		
    		MsgInfo( STR0031 + CRLF  ) //"Foi informado que a empresa não participa do Programa de  Alimentação do Trabalhador - PAT, mas pelo menos um dos campos referentes a esse programa foi preenchido."		
			lret := .F.
		Endif    		

	Elseif cTip == "59"      //Tarefa                          
		nPosDtreaj		:= GDFieldPos('X59_DTREAJ')
		nPosDtbloq	    := GDFieldPos('X59_DTBLOQ') 
	    If !Empty( aCols[n , nPosDtreaj] ) .And. !Empty( aCols[n , nPosDtbloq] )
    		If aCols[n , nPosDtbloq] <aCols[n , nPosDtreaj]
    	     	MsgInfo( STR0045 + CRLF  ) //"Data de Bloqueio não pode ser anterior à Data de Reajuste."    		   		
		     	lret := .F.
	        EndIf
	    EndIf
	Endif
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150TudOk³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150TudOk(o)
Local lRetorna  := .T.
Local nLin , nCol
Local nRegistros := 0
Local cString
Local aString := { }
Continua := .F.
AEVAL(aCols, { |x| If(x[nUsado+1]=.F.,++nRegistros,nRegistros) } )
For nLin := 1 To Len(aCols)
	If aCols[nLin,nUsado+1]  = .T.
		Loop
	Endif
	cString := ""
	For nCol = 1 To Len(aHeader)
		If aHeader[nCol,13] == "S"
			cString += aCols[nLin,nCol]
		Endif
	Next
	If Len(cString) > 0
		Aadd(aString,cString)
	Endif
Next
If cTodos # "A" .And. nRegistros > 1
	Help(" ",1,"A150REGUM")
	lRetorna := .F.
Else
	ASORT(aString)
	cString := "!!!!!!!!!!"
	For nLin := 1 To Len(aString)
		If cString = aString[nLin]
			Help(" ",1,"A150CHADUP")
			lRetorna := .F.
			Exit
		Endif
		cString := aString[nLin]
	Next
Endif
Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a150Transf³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a150Transf(xCampo)
If R5_TIPO = "C"
	cCampo := xCampo
ElseIf R5_TIPO = "N"
	cCampo := Str(xCampo,R5_TAMANHO,R5_DECIMAL)
ElseIf R5_TIPO = "D"
	cCampo := If( empty(xcampo) , DTOC(xCampo), DTOS(xCampo) )
Endif
Return (cCampo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp150Pes  ³ Autor ³ J. Ricardo            ³ Data ³ 20.02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp150Pes()

Local cCampo,oDlg,nOpca:=0
Local cFil:="",nChave:=1,dCampo,cOrd,oCbx,nOpt1,nI,nSavReg,nReg,cAlias
Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

cAlias  := ALIAS()

dbSelectArea(cAlias)
cCpoFil := Subs(cAlias,2,2)+"_FILIAL"
nSavReg := Recno()

dbSeek(cFilial)
If Eof()
   Help(" ",1,"A000FI")
   Return 3
Endif
dbGoTo(nSavReg)

nOpt1        := 1
Private aOrd := {}
nMaiorStr    := 0

If cAlias == "SR5"
	cIndice   := STR0019  //"N§ Parametro"
	nMaiorStr := Len(cIndice)
	Aadd(aOrd," "+cIndice)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Choices dos Campos do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrd   := aOrd[1]
cCampo := SPACE(40)
For ni := 1  To Len(aOrd)
	aOrd[nI] := OemToAnsi(aOrd[nI])
Next

IF IndexOrd() >= Len(aOrd)
	cOrd := aOrd[Len(aOrd)]
	nOpt1 := Len(aOrd)
ElseIf IndexOrd() <= 1
	cOrd := aOrd[1]
	nOpt1 := 1
Else
	cOrd := aOrd[IndexOrd()]
	nOpt1 := IndexOrd()
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]	:=	420	//horizontal
aAdvSize[6]	:=  153	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE MSDIALOG oDlg FROM aAdvSize[7], 0 TO aAdvSize[6], aAdvSize[5] TITLE OemToAnsi(STR0012) PIXEL//"Pesquisa"
bSet15 := {|| nOpca := 1,oDlg:End()}
bSet24 := {|| oDlg:End()}    

@ aObjSize[1][1],aObjSize[1][2] COMBOBOX oCBX VAR cOrd ITEMS aOrd  SIZE 165,44  ON CHANGE (nOpt1:=oCbx:nAt)  OF oDlg FONT oDlg:oFont PIXEL
@ aObjSize[2][1],aObjSize[2][2]  MSGET cCampo SIZE 165,10 PIXEL 

ACTIVATE MSDIALOG oDlg ON INIT enchoicebar(oDlg, bSet15, bSet24, Nil, Nil) CENTERED
If nOpca == 0
	Return 0
Endif
nReg := RecNo()
dbSetOrder(nOpt1)

If cAlias $ "SR5"
	dbSeek( RhTamFilial(xFilial("SR5")) + "X" + AllTrim(cCampo) , .T. )
Endif
IF Eof()
	Go nReg
	Help(" ",1,"PESQ01")
EndIF
lRefresh := .T.

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fVerifDataºAutor  ³Andreia dos Santos  º Data ³  02/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificar a existencia de Identificadores de Calculo       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVerifData()

Local lRet 	:= .T.
Local cAnoMes := substr(alltrim(str(year(dDatabase))),1,2)+aCols[n,GDFieldPos('X15_AA1')]+ aCols[n,GDFieldPos('X15_MM1')] 
Local dDtRef  := CtoD("01/"+aCols[n,GDFieldPos('X15_MM1')]+"/"+ aCols[n,GDFieldPos('X15_AA1')])

if len(alltrim(cAnoMes))==6
	If cAnoMes < getmv("MV_FOLMES")
	   AVISO("",STR0022,{STR0036} ) //""#"A Data que esta sendo alterada ja esta fechada" ### "Ok"
	   lRet := .f.
	EndIf	   
EndIf

If (len(alltrim(cAnoMes)) < 6)
	If cAnoMes < getmv("MV_FOLMES")
	   AVISO("",STR0055,{STR0036} ) //""#"Efetue primeiro o registro da Data informando os campos Mes e Ano." ### "Ok"
	   lRet := .f.
	EndIf	   
EndIf

if lRet
	fDelRegSRZ(1,"1",dDtRef)
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fValMesanoºAutor  ³Andreia dos Santos  º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se a filial, mes ou ano podem ser alterados. So podeº±±
±±º          ³rao sofrer alteracoes se a linha estiver sendo incluida.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºparametros³ exp1 => Valor da variavel de memoria                       º±±
±±º          ³ exp2 => indica qual campo esta sendo editado               º±±
±±º          ³          1 = Filial                                        º±±
±±º          ³          2 = Mes                                           º±±
±±º          ³          3 = Ano                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function fValMesano(cConteudo,cTipo)
Local lRet := .T.

if n <= nTotLinhas 
	if cTipo =="1"  // Filial
		if !empty(aCols[n,GDFieldPos('X15_EMPRE1')]) .and. (aCols[n,GDFieldPos('X15_EMPRE1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{STR0036} ) //	""#"Filial, Mes e Ano nao podem ser alterados ### "Ok"
			lRet := .F.
		Endif	
	Elseif cTipo =="2"  // Mes
		if !empty(aCols[n,GDFieldPos('X15_MM1')]) .and. (aCols[n,GDFieldPos('X15_MM1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{STR0036} ) //	""#"Filial, Mes e Ano nao podem ser alterados ### "Ok"
			lRet := .F.
		Endif	
	Elseif cTipo =="3" //Ano
		if !empty(aCols[n,GDFieldPos('X15_AA1')]) .and. (aCols[n,GDFieldPos('X15_AA1')]<> cConteudo)
		    AVISO(STR0024,STR0023,{STR0036} ) //	"Atencao"#"Filial, Mes e Ano nao podem ser alterados ### "Ok"
			lRet := .F.
		Endif	

	Endif

EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³f150del   ºAutor  ³Microsiga           º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se a linha pode ser deletada.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f150del()
Local lret := .T.
Local cAnoMes := ""

If substr(aHeader[1,2],1,3)=="X15"
	cAnoMes := substr(alltrim(str(year(dDatabase))),1,2)+aCols[n,GDFieldPos('X15_AA1')]+ aCols[n,GDFieldPos('X15_MM1')] 	
    if len(alltrim(cAnoMes))==6
		if cAnoMes < getmv("MV_FOLMES")
		   AVISO("",STR0022,{STR0036} ) //"Atencao"#"A Data que esta sendo alterada ja esta fechada" ### "Ok"
		   lRet := .f.
		EndIf            
	EndIf	
EndIf	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCalcVal  ºAutor  ³Microsiga           º Data ³  04/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ A partir da base de calculo e do percentual, retorna o     º±±
±±º          ³ valor calculado.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Exp1 => Valor da base de calculo                           º±±
±±º          ³ Exp2 => Percentual                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function fCalcVal(nBase,nPerc)
Local nValor := 0

nBase := if(nBase==nil,aCols[n,GDFieldPos('X15_BASE')],nBase)
nPerc := if(nPerc==nil,aCols[n,GDFieldPos('X15_PERC')],nPerc)

If nBase > 0 .and. nPerc > 0 
	nValor := round(nBase*nPerc/100,2)
	aCols[n,GDFieldPos('X15_VALOR')] := nValor
EndIF

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CompStr   ºAutor  ³Microsiga           º Data ³  10/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Compacta o codigo do Centro de Custo e da Verba p/ 2 bytes º±±
±±º          ³ cada.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CompStr(nLin)
Local i
Local nK1 := nK2 := nK3 := nK4 := 0
Local cSTr

cStr := aCols[nLin,GDFieldPos('X15_CC')]+aCols[nLin,GDFieldPos('X15_PD')]

For i := 1 To 6
	nK1 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 7 To 12
	nK2 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 13 To 18
	nK3 += ASC(Substr(cStr,i,1)) * i
Next i

For i := 19 To 23
	nK4 += ASC(Substr(cStr,i,1)) * i
Next i

Return CHR(nK1)+CHR(nK2)+CHR(nK3)+CHR(nK4)
                                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA150   ºAutor  ³Microsiga           º Data ³  09/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³fValAno(cCpoVal,cTipo)                                      º±±
±±º          ³cCpoVal - Campo que devera ser validado                     º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fChkAno(cCpoVal)

Local lValido	:= .T.

//-- Ano deve conter 4 digitos 
lValido := If( !Empty(cCpoVal) .and. " " $ cCpoVal , .F., .T.)

If !(lValido)
	MsgInfo(oemtoAnsi(STR0025)+ CRLF+ "Ex.:  2002 ",oemtoansi(STR0024))   //--O campo Ano deve possuir o formato AAAA"
	Return lValido
EndIf

Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCarrega15ºAutor  ³Microsiga           º Data ³  09/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega os dados do parametro 15 no aCols e o indexa        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrega15(nRegistros,nItens,nOpcx)

Local aSRX     := {}    
Local aArea    := GetArea()
Local aAreaSR5 := SR5->( GetArea() )
Local nReg     := 0
Local nCnt     := 0
Local nPosCtr1 := 0
Local nPosCod1  := 0
Local nQtosCod1 := 0

/*-------------------------
| Estrutura do array aSRX  |
| 1 - Chave1               |
| 2 - RX_TIP               |
| 3 - RX_COD               |
| 4 - RX_TXT               |
 -------------------------*/

dbSelectArea("SR5")
dbSetOrder(1)

nPosCtr1 := 0
nPosCod1  := 0
nQtosCod1 := 0


If 	SR5->( dbSeek( RhTamFilial(xFilial("SR5"))+ "X1501") )
	While SR5->( !Eof() .and. R5_FILIAL + R5_ARQUIVO + R5_REG ==  xFilial("SR5") + "X1501")
		If AllTrim(R5_CAMPO) == "X15_CTR1"
			nPosCtr1 := SR5->R5_DE       
		ElseIf AllTrim(R5_CAMPO) == "X15_COD1"
			nPosCod1  := SR5->R5_DE
			nQtosCod1 := SR5->R5_QUANTOS
		EndIf  
		SR5->( dbSkip() )
	EndDo
EndIf

SRX->(dbSetOrder(1))                                 
SRX->( dbSeek(xFilial('SRX') + "15"))

While SRX->(!Eof()) .And. SRX->RX_FILIAL = xFilial('SRX') .And. SRX->RX_TIP = "15"
	//Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD	
	If !lAdmin .And. !Empty( SubStr( SRX->RX_COD, 1, nTamFil ) )
		If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)) $ x } ) == 0 .and. ;
			!fAccess(aEmp,AllTrim(SubStr(SRX->RX_COD, 1, nTamFil)))
			SRX->(dbSkip())
			Loop
		EndIf
	EndIf
	AADD(aSRX,{ substr(SRX->RX_COD,1,nPosCtr1-1)+substr(SRX->RX_TXT,1,23)+substr(SRX->RX_TXT,55,1)+substr(SRX->RX_COD,nPosCod1,nQtosCod1), SRX->RX_TIP, SRX->RX_COD, SRX->RX_TXT,;
	substr(SRX->RX_COD,1,16) + substr(SRX->RX_TXT,01,23) + substr(SRX->RX_TXT,55,1) +	substr(SRX->RX_COD,21,1) })
	
	SRX->(dbSkip())
EndDo

Asort( aSRX ,,, { |x,y|x[5] < y[5] } )
nX := 1
While nX <= len(aSRX)
	nCnt ++
	If nCnt > Len(aCols)
		lRepara := .F.
		Help(" ",1,"A150REPARA")
		Exit
	Endif

	For nReg := 1 to nRegistros
		SR5->( DbSeek(RhTamFilial(xFilial("SR5")) + "X15" + STRZERO(nReg,2) )  )
		
		While SR5->(!EOF()) .And. ( SR5->R5_ARQUIVO = "X15") .And. VAL(SR5->R5_REG) <= nReg
			IF SR5->R5_usado != " " .And. cNivel >= Val( SR5->R5_NIVEL )
				nUsar := VAL(SR5->R5_POSICAO)
				nItens ++

				IF Alltrim(SR5->R5_DEONDE) $ "RX_CODCHAVE/RX_COD"
					cDeOnde := aSRX[nx,3] //"RX_COD"
				ElseIf	Alltrim(SR5->R5_DEONDE) $ "RX_TXT"
					cDeOnde := aSRX[nx,4] //"RX_TXT
				Endif
	
				If SR5->R5_TIPO = "C"
					aCOLS[nCnt,nUsar] := Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS)
				ElseIf SR5->R5_TIPO = "N"
					aCOLS[nCnt,nUsar] := VAL(Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS))
				ElseIf SR5->R5_TIPO = "D"
					aCOLS[nCnt,nUsar] := if( "/" $ subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS), CTOD((Subs(cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS)),"DDMMYY"),StoD((SubStr( cDeOnde,SR5->R5_DE,SR5->R5_QUANTOS )),"DDMMYY" ) )
				Endif
			Endif   
			SR5->(dbSkip())
		EndDo
		If nOpcx == 4 
		    aCOLS[nCnt][nUsado+1] := .F.
		EndIf		    
        nX ++
    Next
EndDo

RestArea(aAreaSR5)
RestArea(aArea)  

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA150   ºAutor  ³Microsiga           º Data ³  10/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function F150Dele()

Local aAreaSR5 := SR5->( GetArea() )
Local lAchou := .F.
Local cCodigo := ""
Local cTexto  := ""
Local cCodAnt := ""
Local cMat    := ""
Local nPos    := 0
Local nPosicao := 3
Local nQuantos := 2

Default lGp150Grv := ExistBlock( "GP150GRV" )

dbSelectArea("SR5")
dbSetOrder(1)

dbSelectArea("SRX")
dbSetOrder(1)
dbSeek( xFilial('SRX') + cTip )
While !EOF() .And. RX_FILIAL == xFilial('SRX') .And. RX_TIP = cTip
	If SRX->RX_TIP = "22"                 
		If SR5->( dbSeek(RhTamFilial(xFilial("SR5")) + "X220104") )
			If Alltrim(SR5->R5_CAMPO) == "X22_COD2"
				nPosicao := SR5->R5_DE
				nQuantos := SR5->R5_QUANTOS
			EndIf
		EndIf
		cCodigo := SubStr(SRX->RX_COD,nPosicao,nQuantos)
		cTexto  += cCodigo + "*"
		nPos    := 2

	ElseIf SRX->RX_TIP = "26"
		If SR5->( dbSeek(RhTamFilial(xFilial("SR5")) + "X260104") )
			If Alltrim(SR5->R5_CAMPO) == "X26_COD1"
				nPosicao := SR5->R5_DE
				nQuantos := SR5->R5_QUANTOS
			EndIf
		EndIf
		cCodigo := SubStr(SRX->RX_COD,nPosicao,nQuantos)
		cTexto += cCodigo + "*"
		nPos   := 3             
		
	ElseIf SRX->RX_TIP = "39"
		If SR5->( dbSeek(RhTamFilial(xFilial("SR5")) + "X390104") )
			If Alltrim(SR5->R5_CAMPO) == "X39_CODSE1"
				nPosicao := SR5->R5_DE
				nQuantos := SR5->R5_QUANTOS
			EndIf
		EndIf
		If cCodAnt #  SubStr(SRX->RX_COD,nPosicao,nQuantos)
			cCodigo := SubStr(SRX->RX_COD,nPosicao,nQuantos)
			cTexto  += cCodigo + "*"
			nPos    := 4
		Endif                                     
		
	ElseIf SRX->RX_TIP = "58"
		If SR5->( dbSeek(RhTamFilial(xFilial("SR5")) + "X580104") )
			If Alltrim(SR5->R5_CAMPO) == "X58_ASSME1"
				nPosicao := SR5->R5_DE
				nQuantos := SR5->R5_QUANTOS
			EndIf
		EndIf
		If cCodAnt #  SubStr(SRX->RX_COD,nPosicao,nQuantos)
			cCodigo := SubStr(SRX->RX_COD,nPosicao,nQuantos)
			cTexto  += cCodigo + "*"
			nPos    := 5
		Endif
	Endif

	cCodAnt := SubStr(SRX->RX_COD,nPosicao,nQuantos)
	dbSkip()
EndDo
cNom := Alias()
nInd := IndexOrd()

If cTip $ '22/26/39/58'	
	dbSelectArea( "SRA" )
	dbSetOrder(1)
	DbGoTop()
	While !EOF()
		If SRA->RA_SITFOLH $ " *A*F*T"
			If nPos == 1 .And. SRA->RA_SINDICA $ cTexto
				cMat   := SRA->RA_MAT + STR0013  //"  CAMPO SINDICATO"
				lAchou := .T.
				Exit
			Endif
			If nPos == 2 .And. SRA->RA_ASMEDIC $ cTexto
				cMat   := SRA->RA_MAT + STR0014  //"  CAMPO ASS. MEDICA"
				lAchou := .T.
				Exit
			Endif
			If nPos == 3 .And. SRA->RA_VALEREF $ cTexto
				cMat   := SRA->RA_MAT + STR0015  //"  CAMPO VALE REFEICAO"
				lAchou := .T.
				Exit
			Endif
			If nPos == 4 .And. SRA->RA_SEGUROV $ cTexto
				cMat   := SRA->RA_MAT + STR0016  //"  CAMPO SEGURO VIDA"
				lAchou := .T.
				Exit
			Endif
			If nPos == 5 .And. SRA->RA_ASMEDIC $ cTexto
				cMat   := SRA->RA_MAT + STR0017  //"  CAMPO ASS. MEDICA (2)"
				lAchou := .T.
				Exit
			Endif
			Endif
		dbSkip()
	EndDo

	dbSelectArea(cNom)
	dbSetOrder(nInd)
Endif

If lAchou == .F.
	dbSelectArea("SRX")
	dbSetOrder(1)
	nCnt := 0
	dbSeek( xFilial('SRX') + cTip )
	While !Eof() .And. RX_FILIAL == xFilial('SRX') .And. RX_TIP = cTip
		RecLock("SRX",.F.,.T.)
		nCnt ++
		dbDelete()
		MsUnlock()
		dbSkip()
	Enddo

	//PE criado conforme solicitacao da OAS
	If lGp150Grv 
		ExecBlock( "GP150GRV", .F., .F., { 5, aHeader, aCols} )
	EndIf

Else
	HELP(" ",1,"EXISTEPAR",,STR0018+cMat,4,2)  //"Matricula : "
Endif

RestArea(aAreaSR5)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fValidMes ºAutor  ³Microsiga           º Data ³  05/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fValidMes(cMesInf)
Local lRet := .F.

If (Val(cMesInf) >=1 .AND. Val(cMesInf) <=13) .Or. Val(cMesInf) == 99
	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  fTrocaValorºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega todos os registro de um alias conforme a chave de  º±±
±±º          ³ busca                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTrocaValor(aAliasReg, cCampo, nPosCpo, nPosValor, xNovoValor)            
Local nPos

If !Empty( nPos:= Ascan( aAliasReg, {|x| Upper(Alltrim( x[1, nPosCpo] ) ) == cCampo } ) )
	aAliasReg[nPos,1,nPosValor] := xNovoValor
Endif
Return ( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLoadCpos ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega todos os registro de um alias conforme a chave de  º±±
±±º          ³ busca                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fLoadCpos(cAlias, cChave, bCond, aAliasReg)                
Local nX          

Local aAliasLinha
Local lRet			:= .F.	
nLenCpos			:= (cAlias)->( Fcount() )

//Posiciona na Chave de Pesquisa
If (cAlias)->( dbSeek(cChave) )
   //--Conforme a condicao
   While (cAlias)->( !EOF() .AND. Eval(bCond) )
         aAliasLinha:={}
         //-- Obtem todos os campos para cada registro
         For nX := 1 To nLenCpos
             (cAlias)->( AADD( aAliasLinha, FieldGet( nX ) ) )
         Next nX 
         
         AADD( aAliasReg, {aAliasLinha, (cAlias)->(Recno()) } )   
         (cAlias)->(Dbskip())
   End While 
   lRet:= !Empty(aAliasReg)
Endif  
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gpea150VAno ºAutor  ³Mauricio MR       º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste alteracao de campos chaves Filial e Ano.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpea150VAno(xConteudo)
Local lRet:= .T.

If lRet
	lRet:=( Val( xConteudo ) > 0 )
Endif

Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gpea150VAno ºAutor  ³Mauricio MR       º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste alteracao de campos chaves Filial e Ano.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpea150VFil(xConteudo)
Local lRet		:= .T.
Local aListEmp	:= fGetSM0(.T.)

//-- Verifica se Filial está entre as filiais possíveis
Begin Sequence
	//-- Se os valores da RAIS nao serao compartilhados
	If !Empty(xConteudo) 
		If !( lRet:=!Empty( Ascan(aListEmp,{|x| Alltrim(x[1]) == Alltrim(cEmpAnt) .and. Alltrim(x[2]) == Alltrim(xConteudo) } ) ) )
			AVISO(STR0024,STR0028,{STR0036} ) //	"Atencao"#"Filial inválida." ### "Ok"
			Break
		Endif	
	Endif
			
	//-- Verifica se trata-se de registros antigos
	If n<= nTotlinhas
		If !Empty(aCols[n,GDFieldPos('X45_EMPRE1')]) .and. (aCols[n,GDFieldPos('X45_EMPRE1')]<> xConteudo)
		    AVISO(STR0024,STR0027,{STR0036} ) //	"Atencao"#"Filial e Ano nao podem ser alterados para registros já gravados" ### "Ok"
			lRet := .F.
		Endif	
	Endif  

    //Se usuario nao for administrador, deve verificar se possui acesso a filial cadastrada no RX_COD
	If !lAdmin .And. cTip $ "06*11*14*15*19*20*22*26*35*39*41*45*46*58" .And. !Empty( SubStr( xConteudo, 1, nTamFil ) )
		If aScan( aInfoUser[1][6], { |x| AllTrim(SubStr(xConteudo, 1, nTamFil)) $ x } ) == 0  .and. ;
		!fAccess(aEmp,AllTrim(SubStr(xConteudo, 1, nTamFil)))
			Aviso(STR0024, STR0028, {STR0036} ) //" Não é permitido selecionar essa Filial devido restrição de acesso"
			lRet := .F.						
		EndIf
	EndIf

End

Return ( lRet )                  

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³06/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA150                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
 Local aRotina := 	      { { STR0004 , "gp150Pes", 0 , 1,,.F.},;   	//"Pesquisa"
							{ STR0005 , "gp150Mnt", 0 , 2},;    		//"Visualizar"
							{ STR0006 , "gp150Mnt", 0 , 3,,,.T.},; 	//"Incluir"
							{ STR0007 , "gp150Mnt", 0 , 4},;   			//"Alterar"
							{ STR0008 , "gp150Imp", 0 , 6},;	   		//"Listar"
							{ STR0009 , "gp150Mnt", 0 , 5} }   			//"Excluir"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Ponto de entrada para adicionar opcoes de menu.			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ExistBlock( "GPA150MN")                                                 
	IF ( ValType( aRet := ExecBlock( "GPA150MN" ,.F.,.F.,{aClone(aRotina)}, .F. ) ) == "A" )
   		aRotina := aClone(aRet)
	Endif	
EndIf   
Return aRotina
                                                                                                                      




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaX59 ºAutor  ³Alberto Deviciente  º Data ³ 09/Jan/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta a tabela SIGAGPE - R5_ARQUIVO = X59  (Tarefas).     º±±
±±º          ³ Ajuste realizado devido a integracao entre os sistemas     º±±
±±º          ³Protheus x RM Classis Net.                                  º±±
±±º          ³                                                            º±±
±±º          ³ O parametro MV_RMCLASS = .T. indica que a integracao       º±±
±±º          ³estah ativa.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AjustaX59()
Local aArea 	:= GetArea()
Local aSr5		:= {}
Local nX, nY
Local aRECSRX 	:= {}
Local nRecSRX 	:= 0
Local cChvREG01 := ""
Local cFilREG01 := ""
Local lAtuSRX 	:= .F.
Local cCodLin1 	:= ""
Local aSXB      := {}
Local aEstrut   := {}


dbSelectArea("SR5")
dbSetOrder(1)

//Alteracao na X59 (Tarefas) devido integracao entre Protheus x RM Classis Net
If SR5->( !DbSeek( RhTamFilial() + "X59" + "0108") )
	//Novos campos no R5_REG = 01
	//		   /arq  /cpo         	/ord   /pos  /tp  /tam/deci /reg /deonde  /de/qtos /titulo         /descricao          /pict / valid 			/usado	/rela    /f3 /niv /reserv /chek /chave
	Aadd(aSR5,{"X59","X59_DTREAJ"   ,"08" ,"05" ,"D" ,8  ,0  ,"01","RX_TXT" ,46,08  ,"Dt.reajuste"   ,"Data do Reajuste",""	,"NAOVAZIO()"		,"X" 	,""     ,""	,"0"  ,""	 ,""   ,"" })	
EndIf


If SR5->( !dbSeek( RhTamFilial() + "X59" + "0109") )
	lAtuSRX := .T.
	if SR5->( dbSeek( RhTamFilial() +"X59"+"0000") )
		RecLock("SR5",.F.)
		SR5->R5_TAMANHO := 2
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() +"X59"+"0103") )
		RecLock("SR5",.F.)
		SR5->R5_ORDEM 	:= "99" //Primeiro, altera para 99 para nao dar erro de chave duplicada, depois atualiza p/ 04
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() +"X59"+"0104") )
		RecLock("SR5",.F.)
		SR5->R5_CAMPO 	:= "X59_CODTA1"
		SR5->R5_ORDEM 	:= "03"
		SR5->R5_DEONDE	:= "RX_CODCHAVE"
		SR5->R5_DE		:= 1
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() +"X59"+"0199") )
		RecLock("SR5",.F.)
		SR5->R5_ORDEM 	:= "04"
		SR5->R5_DE		:= 4
		SR5->R5_RELACAO	:= "1"
		SR5->( MsUnlock() )
	endif
	
	aSR5 := {}
	//Novos campos no R5_REG = 01
	//		   /arq  /cpo         	/ord   /pos  /tp/tam/deci /reg /deonde          /de/qtos /titulo         /descricao         /pict   / valid 							 					/usado	/rela    /f3	/niv /reserv /chek /chave
	Aadd(aSR5,{"X59","X59_CODTIT"   ,"09" ,"06" ,"C" ,2  ,0  ,"01","RX_TXT"          ,54,02  ,"Titulacao"   ,"Titulacao"    	,"@!"  	,'Vazio() .or. ExistCpo("SX5","FF"+M->X59_CODTIT)'		,"" 	,""     ,"FF"	,"0"  ,""	 ,""   ,"" })
	Aadd(aSR5,{"X59","X59_TIPFAL"   ,"10" ,"07" ,"C" ,1  ,0  ,"01","RX_TXT"          ,56,01  ,"Tipo Falta"  ,"Tipo Falta"   	,"@!"  	,'Vazio() .or. ExistCpo("SX5","GB"+M->X59_TIPFAL)'		,"" 	,""     ,"GB"	,"0"  ,""    ,""   ,"" })
	
	//Novos campos no R5_REG = 02
	Aadd(aSR5,{"X59","X59_CODTA2"   ,"11" ,""   ,"C" ,03 ,0  ,"02","RX_CODCHAVE"     ,01,03  ,"Cod. Tarefa" ,"C¢digo da Tarefa"	,"999"  ,""     							 				,"" 	,""   	,""		,"0"  ,"S"	 ,""   ,"S"})
	Aadd(aSR5,{"X59","X59_COD2"     ,"12" ,""   ,"F" ,01 ,0  ,"02","RX_COD"          ,04,01  ,"Fixo"        ,"Parte Fixa"		,"9"	,""     							 			   		,"" 	,"2"	,""		,"0"  ,""    ,""   ,""})
	Aadd(aSR5,{"X59","X59_CODATV"   ,"13" ,"08" ,"C" ,15 ,0  ,"02","RX_TXT"          ,01,15  ,"Atividade"   ,"Atividade"        ,"@!"  	,"Vazio() .or. _IntVldAti(M->X59_CODATV)"		 	,"" 	,""     ,"INT"	,"0"  ,""    ,""   ,""})
	Aadd(aSR5,{"X59","X59_CONTEX"   ,"14" ,"09" ,"C" ,02 ,0  ,"02","RX_TXT"          ,16,02  ,"Tipo Curso"  ,"Tipo Curso"       ,"99"  	,"GPM810VldC(M->X59_CONTEX)"						,"" 	,""     ,"RM1" 	,"0"  ,""    ,""   ,""})

ElseIf SR5->( !dbSeek( RhTamFilial() +"X59"+"0214") )
	//Novo campo no R5_REG = 02
	Aadd(aSR5,{"X59","X59_CONTEX"   ,"14" ,"09" ,"C" ,02 ,0  ,"02","RX_TXT"          ,16,02  ,"Tipo Curso"  ,"Tipo Curso"       ,"99"  	,"GPM810VldC(M->X59_CONTEX)"						,"" 	,""     ,"RM1" 	,"0"  ,""    ,""   ,""})
		
EndIf


// Campos para tratamento de horas-extras e faltas para professores nos lancamentos de tarefas
If SR5->( !dbSeek( RhTamFilial() + "X59" + "0218") )
	//Alteracao de campos existentes para inclusao de novos campos
	If SR5->( dbSeek( RhTamFilial() + "X59" + "0214") )
		RecLock("SR5",.F.)
		SR5->R5_POSICAO	:= "13"
		SR5->( MsUnlock() )
	EndIf

	If SR5->( dbSeek(RhTamFilial() + "X59" + "0213") )
		RecLock("SR5",.F.)
		SR5->R5_POSICAO	:= "12"
		SR5->( MsUnlock() )
	EndIf
	
	If SR5->( dbSeek(RhTamFilial() + "X59" + "0110") )
		RecLock("SR5",.F.)
		SR5->R5_POSICAO	:= "11"
		SR5->( MsUnlock() )
	EndIf
	
	If SR5->( dbSeek(RhTamFilial() + "X59" + "0109") )
		RecLock("SR5",.F.)
		SR5->R5_POSICAO	:= "10"
		SR5->( MsUnlock() )
	EndIf	

	//Novos campos no R5_REG = 02
	Aadd(aSR5,{"X59","X59_HRSEXT"   ,"15" ,"06" ,"C" ,03 ,0  ,"02","RX_TXT"          ,18,03  ,"Cod. H.E."  ,"Código H. Extra"     ,"@!"  	,"Vazio() .Or. ExistCpo('SRV')"	,"X" 	,""     ,"SRV" 	,"0"  ,""    ,""   ,""})
	Aadd(aSR5,{"X59","X59_HRSFAL"   ,"16" ,"07" ,"C" ,03 ,0  ,"02","RX_TXT"          ,21,03  ,"Cod. Faltas","Código Faltas"       	,"@!"  	,"Vazio() .Or. ExistCpo('SRV')"	,"X" 	,""     ,"SRV" 	,"0"  ,""    ,""   ,""})
	Aadd(aSR5,{"X59","X59_DTBLOQ"   ,"17" ,"08" ,"D" ,08 ,0  ,"02","RX_TXT"          ,24,08  ,"Data Bloq." ,"Data do Bloqueio"    ,""  	,""								,"X" 	,""     ,"" 	,"0"  ,""    ,""   ,""})
	Aadd(aSR5,{"X59","X59_MOTBLQ"   ,"18" ,"09" ,"C" ,03 ,0  ,"02","RX_TXT"          ,32,03  ,"Cod. Bloq." ,"Código Bloqueio"    	,"999" 	,"Vazio() .Or. ChkBlqTar()"		,"X" 	,""     ,"S26"	,"0"  ,""    ,""   ,""})
EndIf



dbSelectArea("SR5")
dbSetOrder(1)
For nx:=1 to Len(aSr5)
	If !SR5->(dbSeek(RhTamFilial() + Padr(aSr5[nx,01],TamSx3("R5_ARQUIVO")[1]) + Padr(aSr5[nx,08],TamSx3("R5_REG")[1]) + Padr(aSr5[nx,03],TamSx3("R5_ORDEM")[1]) ))
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
		SR5->R5_CAMPO    	:= aSr5[nx,02]
		SR5->R5_ORDEM    	:= aSr5[nx,03]
		SR5->R5_POSICAO  	:= aSr5[nx,04]
		SR5->R5_TIPO     	:= aSr5[nx,05]
		SR5->R5_TAMANHO  	:= aSr5[nx,06]
		SR5->R5_DECIMAL  	:= aSr5[nx,07]
		SR5->R5_REG		  	:= aSr5[nx,08]
		SR5->R5_DEONDE	  	:= aSr5[nx,09]
		SR5->R5_DE        	:= aSr5[nx,10]
		SR5->R5_QUANTOS	  	:= aSr5[nx,11]
		SR5->R5_TITULO	  	:= aSr5[nx,12]
		SR5->R5_DESCRIC		:= aSr5[nx,13]
		SR5->R5_PICTURE		:= aSr5[nx,14]
		SR5->R5_VALID		:= aSr5[nx,15]
		SR5->R5_USADO		:= aSr5[nx,16]
		SR5->R5_RELACAO		:= aSr5[nx,17]
		SR5->R5_F3			:= aSr5[nx,18]
		SR5->R5_NIVEL		:= aSr5[nx,19]
		SR5->R5_RESERV  	:= aSr5[nx,20]
		SR5->R5_CHECK		:= aSr5[nx,21]
		SR5->R5_CHAVE		:= aSr5[nx,22]
	 	MsUnlock()
	 EndIf
Next nX

If SR5->( dbSeek(RhTamFilial()+"X59"+"0218") )
	RecLock("SR5",.F.)
	SR5->R5_DE     	:= 32
	SR5->R5_F3		:= "S26"
	SR5->R5_VALID	:= "Vazio() .Or. ChkBlqTar()"
	SR5->( MsUnlock() )
EndIf

if GetNewPar("MV_RMCLASS", .F.) //Verifica se a integracao entre os sistemas Protheus x RM Classis Net (RM) estah ativa
	//Se a Integracao for ativada, deixa os campos (X59_CODTIT, X59_TIPFAL e X59_CODATV) como USADO para aparecer na tela
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0109") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0110") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0213") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0214") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
else
	//Se a Integracao for desativada, deixa os campos (X59_CODTIT, X59_TIPFAL e X59_CODATV) como NAO USADO para nao aparecer na tela
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0109") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0110") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0213") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek( RhTamFilial() + "X59"+"0214") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if GetNewPar("MV_ACATIVO", .F.) //Verifica se a integracao com o Gestao Educacional (SIGAGE) estah ativa
		//Se a Integracao for ativada, deixa o campo (X59_CODTIT) como USADO para aparecer na tela
		if SR5->( dbSeek( RhTamFilial() +"X59"+"0109") ) .and. SR5->R5_USADO <> "X"
			RecLock("SR5",.F.)
			SR5->R5_USADO 	:= "X"
			SR5->( MsUnlock() )
		endif
	endif
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a tabela SRX cujo RX_TIP = 59, devido alteracao na estrutura da X59 feita na tabela SIGAGPE  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lAtuSRX //Se nao setou para atualizar a SRX na primeira verificacao, faz a segunda verificacao para ter certeza se a tabela SRX precisa ser atualizada ou nao
	dbSelectArea("SRX")
	If(Empty(xfilial("SRX")),SRX->(dbSetOrder(2)),SRX->(dbSetOrder(1))) //RX_TIP+RX_COD / RX_FILIAL+RX_TIP+RX_COD
	If SRX->(dbSeek("59"))
		//Verifica se todos os registros da SRX estao consistentes, para saber se atualiza ou nao
		While SRX->(!Eof()) .And. SRX->RX_TIP == "59"
			cCodLin1 := SubStr(SRX->RX_COD,1,4)
		  	if SubStr(cCodLin1,4,1) == "1" //Se a Primeira linha estiver "correta", entao verifica se a segunda linha tambem estah correta
			  	SRX->(dbSkip())
				if SubStr(SRX->RX_COD,1,4) == SubStr(cCodLin1,1,3)+"2" //Verificando se o proximo registro eh continuacao do registro anterior, ou seja, se a segunda linha estah correta
					SRX->(dbSkip())
				else
					lAtuSRX := .T.
					Exit
				endif
			else
				lAtuSRX := .T.
				Exit
			endif
		End
	endif
endif
	
if lAtuSRX //Faz atualizacao na SRX
	dbSelectArea("SRX")
	SRX->(dbSetOrder(2)) //RX_TIP+RX_COD
	If SRX->(dbSeek("59"))
		While SRX->(!Eof()) .And. SRX->RX_TIP == "59"
			nRecSRX := SRX->( RECNO() )
			cChvREG01 := SubStr(SRX->RX_COD,2,3)
			SRX->(dbSkip())
			If alltrim(SRX->RX_COD) <> cChvREG01 + "2"
				AADD(aRECSRX, nRecSRX )
			endif
		Enddo
	    For nX := 1 to len( aRECSRX )
	    	SRX->( dbGoto(aRECSRX[nX]) )
	    	cFilREG01 := SRX->RX_FILIAL
	    	cChvREG01 := SubStr(SRX->RX_COD,2,3)
			RecLock("SRX",.F.)
			SRX->RX_COD := cChvREG01 + "1"
		 	SRX->(MsUnlock())
		 	
		 	//Inclui um novo registro referente ao R5_REG = 02 criado para novos campos
			RecLock("SRX",.T.,.F.)
			SRX->RX_FILIAL	:= cFilREG01
			SRX->RX_TIP		:= "59"
			SRX->RX_COD 	:= cChvREG01 + "2"
			SRX->RX_TXT 	:= ""
		 	SRX->(MsUnlock())
	    Next
	EndIf
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta a consulta padrao X59³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
if SXB->( dbSeek(Padr("X59",6)+"4"+"01"+"01") ) .and. alltrim(SXB->XB_CONTEM) <> "SubStr(SRX->RX_COD,1,3)"
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "SubStr(SRX->RX_COD,1,3)"
	SXB->( msUnlock() )
endif

if SXB->( dbSeek(Padr("X59",6)+"5"+"01"+"  ") ) .and. alltrim(SXB->XB_CONTEM) <> "SubStr(SRX->RX_COD,1,3)"
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "SubStr(SRX->RX_COD,1,3)"
	SXB->( msUnlock() )
endif

if SXB->( dbSeek(Padr("X59",6)+"6"+"01") ) .and. alltrim(SXB->XB_CONTEM) <> 'SRX->RX_TIP = "59" .And. SubStr(SRX->RX_COD,4,1) == "1"'
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := 'SRX->RX_TIP = "59" .And. SubStr(SRX->RX_COD,4,1) == "1"'
	SXB->( msUnlock() )
endif

//Cria nova consulta padrao (RM1) para Selecao do Tipo de Curso (Contexto)
if !SXB->( dbSeek(Padr("RM1",6)+"1"+"01") )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define estrutura do array³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consulta padrao Personalizada de Tipos de Curso (Contexto)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSXB,{	"RM1","1","01","RE",;				// ALIAS, TIPO, SEQ, COLUNA
				"Integracao Tipo Curso",; 			// DESCRI
				"Actividades Tipo Curso",;  		// DESC SPA
				"Integration Course Type",;  		// DESC ENG
				"SX5", "" })						// CONTEM, WCONTEM
	
	aAdd(aSXB,{	"RM1","2","01","01",;				// ALIAS, TIPO, SEQ, COLUNA
				" ",;								// DESCRI
				" ",;								// DESC SPA
				" ",;								// DESC ENG
				"GPM810Sxb2()", "" })				// CONTEM, WCONTEM
	
	aAdd(aSXB,{	"RM1","5","01"," ",;				// ALIAS, TIPO, SEQ, COLUNA
				"Tipo Curso",;						// DESCRI
				"Tipo Curso",;						// DESC SPA
				"Course Type",;						// DESC ENG
				"TRBRETCXT->TRB_RET", "" })			// CONTEM, WCONTEM
	
	dbSelectArea("SXB")
	SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ	
	For nX := 1 To Len(aSXB)
		If !dbSeek(Padr(aSXB[nX,1],6)+aSXB[nX,2]+aSXB[nX,3]+aSXB[nX,4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf
		
		For nY:=1 To Len(aSXB[nX])
			If FieldPos(aEstrut[nY]) > 0
				FieldPut(FieldPos(aEstrut[nY]),aSXB[nX,nY])
			EndIf
		Next nY
		MsUnLock()
	Next nX
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o gatilho do campo RO_CODTAR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SX7" )
dbSetOrder( 1 )//X7_CAMPO+X7_SEQUENC
if SX7->( dbseek( "RO_CODTAR" ) ) .and. alltrim(SX7->X7_CHAVE) <> 'RhTamFilial()+"59"+M->RO_CODTAR+"1"'
	RecLock("SX7",.F.)
	SX7->X7_CHAVE := 'RhTamFilial()+"59"+M->RO_CODTAR+"1"'
	SX7->( msUnlock() )
endif

 
dbSelectArea("SRX")
dbSetOrder(1)
AcertHLP() 

RestArea(aArea)
Return


//--------------------------------------------------------------------------------------------------------------------
// Atualizacao de dicionario 
//--------------------------------------------------------------------------------------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAltSr5   ³ Autor ³ R.H.                  ³ Data ³ 02.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alterar SIGAGPE.DBF e SR5 para novos Parametros             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAltSr5()   
	Local aArea := GetArea()
	Local aSr5	:= {}
	Local aAtSRX:= {}
	Local cAtuX45 := ""
	Local cValidMes
	Local nx
	Local aChave  := {}
	Local nTamCod := TamSX3("RX_COD")[1]
	Local cFil    := Space(FWGETTAMFILIAL) 
	Local lAtSRX  := .T.
	Local lAtuX45 := .F.
			
	dbSelectArea("SR5")
	dbSetOrder(1)
	
	
	If cPaisLoc == "URU"
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0000") )
			If alltrim(SR5->R5_DESCRIC) <> 'Tabla de IRPF'
				RecLock("SR5",.F.)
				SR5->R5_DESCRIC   := 'Tabla de IRPF'
				MsUnlock()
			Endif
	    Endif
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0106") )
			If alltrim(SR5->R5_TITULO) <> 'Exento (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Exento (BPC)'
				SR5->R5_DESCRIC   := 'Exento (en BPC)'
				MsUnlock()
			Endif
	    Endif
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0107") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 1 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 1 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 1 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0109") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 2 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 2 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 2 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0111") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 3 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 3 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 3 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0113") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 4 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 4 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 4 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0218") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 5 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 5 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 5 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0220") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 6 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 6 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 6 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0222") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 7 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 7 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 7 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0224") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 8 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 8 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 8 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0329") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 9 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 9 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 9 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0331") )
			If alltrim(SR5->R5_TITULO) <> 'Tramo 10 (BPC)'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Tramo 10 (BPC)'
				SR5->R5_DESCRIC   := 'Tramo 10 (en BPC)'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0333") )
			If alltrim(SR5->R5_RESERV) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_RESERV		:= ' '
				MsUnlock()
			Endif
		Endif                                                 

		If SR5->( !dbSeek(RhTamFilial(cFilial)+"X83"+"0000") )
			aSR5 := {}
			//		   /arq  /cpo            /ord /pos  /tp /tam         /deci/reg/deonde        /de/qtos/titulo       /descricao         /pict        / valid 		/usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X83","83"        ,"00" ,""  ,"A" ,1             ,0  ,"00",""      	   ,0  ,0,""            ,"Tabla de Deduc.IRPF",""         ,""   			,""   ,"" ,"","0", ""  ,"" ,""})
			Aadd(aSR5,{"X83","X83_TIP"   ,"01" ,""  ,"C" ,2             ,0  ,"00",""      	   ,0  ,0,"Tipo"        ,"Tipo do Registro"  ,"99"       ,""   			,""   ,""  ,"","0", ""  ,"" ,""})
			Aadd(aSR5,{"X83","X83_FILIAL","02" ,""  ,"C" ,FWGETTAMFILIAL,0  ,"00",""      	   ,0  ,0,"Filial"       ,"Filial"            ,"@!"       ,""   			,""   ,""  ,"","0", ""  ,"" ,""})
			Aadd(aSR5,{"X83","X83_AA1"   ,"03" ,"02","C" ,4             ,0  ,"01","RX_CODCHAVE",1  ,4,"Ano"          ,"Ano da Tabela"     ,"9999"     ,""   			,"X"  ,""  ,"","0", ""  ,"" ,"S"})
			Aadd(aSR5,{"X83","X83_MM1"   ,"04" ,"01","C" ,2             ,0  ,"01","RX_CODCHAVE",5  ,2,"Mes"          ,"Mes da Tabela"     ,"99"       ,"(Val(M->X83_MM1)>=1 .AND. Val(M->X83_MM1)<=12 ) .Or. Empty(M->X83_MM1)","X"  ,""  ,"","0", ""  ,"" ,"S"})
			Aadd(aSR5,{"X83","X83_COD1"  ,"05" ,""  ,"F" ,1             ,0  ,"01","RX_COD"     ,7  ,1,"Fixo"         ,"Numero do Registro","9"        ,""   			,""  ,"1" ,"","0", ""  ,"" ,""}) 
			Aadd(aSR5,{"X83","X83_REND1" ,"06" ,"03","N" ,6             ,2  ,"01","RX_TXT"     ,1  ,6,"Tramo 1(BPC)" ,"Tramo 1(en BPC)   ","@E 999.99","POSITIVO()","X" ,""  ,"","0", "" ,"" ,""})
			Aadd(aSR5,{"X83","X83_ALIQ1" ,"07" ,"04","N" ,6             ,2  ,"01","RX_TXT"     ,7  ,6,"Alic TR 1   " ,"Alicuota Tramo 1  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
		    Aadd(aSR5,{"X83","X83_REND2" ,"08" ,"05","N" ,6             ,2  ,"01","RX_TXT"     ,13 ,6,"Tramo 2(BPC)" ,"Tramo 2 (en BPC)  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_ALIQ2" ,"09" ,"06","N" ,6             ,2  ,"01","RX_TXT"     ,19 ,6,"Alic TR 2   " ,"Alicuota Tramo 2  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_REND3" ,"10" ,"07","N" ,6             ,2  ,"01","RX_TXT"     ,25 ,6,"Tramo 3(BPC)" ,"Tramo 3 (en BPC)  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_ALIQ3" ,"11" ,"08","N" ,6             ,2  ,"01","RX_TXT"     ,31 ,6,"Alic TR 3   " ,"Alicuota Tramo 3  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_REND4" ,"12" ,"09","N" ,6             ,2  ,"01","RX_TXT"     ,37 ,6,"Tramo 4 BPC " ,"Tramo 4 (en BPC)  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_ALIQ4" ,"13" ,"10","N" ,6             ,2  ,"01","RX_TXT"     ,43 ,6,"Alic TR 4   " ,"Alicuota Tramo 4  ","@E 999.99","POSITIVO()","X" ,""  ,"","0","S" ,"" ,""})
			Aadd(aSR5,{"X83","X83_REND5" ,"14" ,"11","N" ,6             ,2  ,"01","RX_TXT"     ,49 ,6,"Tramo 5 BPC " ,"Tramo 5 (en BPC)  ","@E 999.99","POSITIVO()","X" ,""  ,"","0"," " ,"" ,""})
			Aadd(aSR5,{"X83","X83_ALIQ5" ,"15" ,"12","N" ,6             ,2  ,"01","RX_TXT"     ,55 ,6,"Alic TR 5   " ,"Alicuota Tramo 5  ","@E 999.99","POSITIVO()","X" ,""  ,"","0"," " ,"" ,""})
	
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf
	Endif

	If cPaisLoc == "ARG"
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X20"+"0104") )
			If alltrim(SR5->R5_VALID) <> 'Vazio() .Or. chkSind(M->X20_SINDI1)'
				RecLock("SR5",.F.)
				SR5->R5_VALID		:= 'Vazio() .Or. chkSind(M->X20_SINDI1)'
				MsUnlock()
			Endif
			If alltrim(SR5->R5_F3) <> 'RCE'
				RecLock("SR5",.F.)
				SR5->R5_F3		:= 'RCE'
				MsUnlock()
			Endif
		Endif                
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X60"+"0104") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			Endif
		Endif        
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X60"+"0105") )
			If alltrim(SR5->R5_VALID) <> '(Val(M->X60_MM1)>=1 .AND. Val(M->X60_MM1)<=12 ) .OR. EMPTY(M->X60_MM1)'
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= '(Val(M->X60_MM1)>=1 .AND. Val(M->X60_MM1)<=12 ) .OR. EMPTY(M->X60_MM1)'
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X62"+"0103") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X63"+"0103") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X63"+"0104") )
			If alltrim(SR5->R5_VALID) <> '(Val(M->X63_MM1)>=1 .AND. Val(M->X63_MM1)<=12 ) .OR. EMPTY(M->X63_MM1)'
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= '(Val(M->X63_MM1)>=1 .AND. Val(M->X63_MM1)<=12 ) .OR. EMPTY(M->X63_MM1)'
				MsUnlock()
			Endif
		Endif          
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X64"+"0103") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			EndIf
		EndIf		    
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X65"+"0103") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X65"+"0104") )
			If alltrim(SR5->R5_VALID) <> '(Val(M->X65_MM1)>=1 .AND. Val(M->X65_MM1)<=12 ) .OR. EMPTY(M->X65_MM1)'
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= '(Val(M->X65_MM1)>=1 .AND. Val(M->X65_MM1)<=12 ) .OR. EMPTY(M->X65_MM1)'
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X66"+"0104") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= ' '
				MsUnlock()
			Endif
		Endif              
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X66"+"0105") )
			If alltrim(SR5->R5_VALID) <> '(Val(M->X66_MM1)>=1 .AND. Val(M->X66_MM1)<=12 ) .OR. EMPTY(M->X66_MM1)'
				RecLock("SR5",.F.)
				SR5->R5_VALID	:= '(Val(M->X66_MM1)>=1 .AND. Val(M->X66_MM1)<=12 ) .OR. EMPTY(M->X66_MM1)'
				MsUnlock()
			Endif
		Endif              
	
		If SR5->( !dbSeek(RhTamFilial(cFilial)+"X68"+"0111") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X68","X68_TRAVPR","11" ,"09","C",01,0  ,"01","RX_TXT"     ,37,01,"Aviso Trab." ,"Pre Aviso Trabajado"    ,"@!"         ,"" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf
		If SR5->( !dbSeek(RhTamFilial(cFilial)+"X68"+"0112") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X68","X68_SDOSAL","12" ,"10","C",01,0  ,"01","RX_TXT"     ,38,01,"Sdo.Salario" ,"Paga Saldo de Salario"    ,"@!"         ,"PERTENCE('SN')" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf
		
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X60"+"0108") )
		
			If SR5->R5_CAMPO == "X60_MAXPAT" .And. SR5->R5_TAMANHO == 5
			
				While !SR5->(Eof()) .And. SR5->(R5_FILIAL + R5_ARQUIVO) == cFilial + "X60"
					RecLock("SR5",.F.,.T.)
					SR5->(dbDelete())
					SR5->(MsUnlock())
					SR5->(dbSkip())
				EndDo
				
				aSR5 := {}
				//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
				Aadd(aSR5,{"X60","X60_MAXPAT" ,"08" ,"06","N",6,2  ,"01","RX_TXT"     ,11,6,"Max Pat (MP)" ,"Base max. patr. (MOPREs)"    ,"@E 999.99"         ,"" ,"X"  ,""  ,"","0", "S"  ,"" ,""})
				Aadd(aSR5,{"X60","X60_PERCF"  ,"09" ,"07","N",5,2  ,"01","RX_TXT"     ,17,5,"Ap.Empl.AFJP" ,"Aporte Empleado AFJP"    	    ,"@E 99.99"          ,"" ,"X"  ,""  ,"","0", "S"  ,"" ,""})
				Aadd(aSR5,{"X60","X60_MINEMP" ,"10" ,"09","N",5,2  ,"01","RX_TXT"     ,22,5,"Min Emp (MP)" ,"Base min. empl. (MOPREs)"	    ,"@E 99.99"          ,"" ,"X"  ,""  ,"","0", ""   ,"" ,""})
				Aadd(aSR5,{"X60","X60_MAXEMP" ,"11" ,"10","N",6,3  ,"01","RX_TXT"     ,27,6,"Max Emp (MP)" ,"Base max. empl. (MOPREs)"	    ,"@E 99.999"         ,"" ,"X"  ,""  ,"","0", ""   ,"" ,""})
				Aadd(aSR5,{"X60","X60_PERREP" ,"12" ,"08","N",5,2  ,"01","RX_TXT"     ,33,5,"Ap.Empl.Rep." ,"Aporte Empleado Reparto"	    ,"@E 99.99"          ,"" ,"X"  ,""  ,"","0", ""   ,"" ,""})
		
				For nx:=1 to Len(aSr5)
					RecLock("SR5",.T.,.T.)
				 	SR5->R5_ARQUIVO	:= aSr5[nx,01]
					SR5->R5_CAMPO    	:= aSr5[nx,02]
					SR5->R5_ORDEM    	:= aSr5[nx,03]
					SR5->R5_POSICAO  	:= aSr5[nx,04]
					SR5->R5_TIPO     	:= aSr5[nx,05]
					SR5->R5_TAMANHO  	:= aSr5[nx,06]
					SR5->R5_DECIMAL  	:= aSr5[nx,07]
					SR5->R5_REG		  	:= aSr5[nx,08]
					SR5->R5_DEONDE	  	:= aSr5[nx,09]
					SR5->R5_DE       	:= aSr5[nx,10]
					SR5->R5_QUANTOS  	:= aSr5[nx,11]
					SR5->R5_TITULO	  	:= aSr5[nx,12]
					SR5->R5_DESCRIC	:= aSr5[nx,13]
					SR5->R5_PICTURE	:= aSr5[nx,14]
					SR5->R5_VALID		:= aSr5[nx,15]
					SR5->R5_USADO		:= aSr5[nx,16]
					SR5->R5_RELACAO	:= aSr5[nx,17]
					SR5->R5_F3			:= aSr5[nx,18]
					SR5->R5_NIVEL		:= aSr5[nx,19]
					SR5->R5_RESERV  	:= aSr5[nx,20]
					SR5->R5_CHECK		:= aSr5[nx,21]
					SR5->R5_CHAVE		:= aSr5[nx,22]
				 	MsUnlock()
				Next nX
				
				dbSelectArea("SRX")
				SRX->(dbSetOrder(2))
				If SRX->(dbSeek("60"))	
					aChave := {}
					While SRX->(!Eof()) .And. SRX->RX_TIP == "60"
						If Ascan( aChave,{|X| X[1]==SUBSTR(SRX->RX_COD,1,8)+SUBSTR(SRX->RX_TXT,1,35)}) == 0
							AADD(aChave,{SUBSTR(SRX->RX_COD,1,8)+SUBSTR(SRX->RX_TXT,1,35)})
					    EndIF
						RecLock("SRX",.F.,.T.)
						SRX->(dbDelete())
						SRX->(MsUnlock())
						SRX->(dbSkip())
					Enddo
				    For nX := 1 to len( aChave )
						RecLock("SRX",.T.,.F.) 
						SRX->RX_FILIAL	:= xFilial("SRX")
						SRX->RX_TIP		:= "60"
						SRX->RX_COD 	:= Substr( aChave[nx,1],1,8)
						SRX->RX_TXT 	:= Substr( aChave[nx,1],9,10) + " " + Substr( aChave[nx,1],19,20) + "0" + Substr( aChave[nx,1],39,5)
					 	SRX->(MsUnlock())
				    Next                                  
				EndIf
			EndIf
		EndIf	
	Endif
		
	If cPaisLoc == "PAR"
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X60"+"0103") )
			If alltrim(SR5->R5_VALID) <> ' '
				RecLock("SR5",.F.)
				SR5->R5_VALID		:= '  '
				MsUnlock()
			Endif
		Endif
	Endif 

	If cPaisLoc == "URU"
		//Altera posicionamento do campo C.Costo Original
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X64"+"0108") )
			If alltrim(SR5->R5_CAMPO) == 'X64_CCCOMP'
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= '11'
				SR5->R5_POSICAO  	:= '09'
			 	MsUnlock() 
			 Endif
		Endif       
		//Altera posicionamento do campo C.Costo caso Path inicial tenha sido aplicado
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X64"+"0109") )
			If alltrim(SR5->R5_CAMPO) == 'X64_CCCOMP'
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= '11'
				SR5->R5_POSICAO  	:= '09'
			 	MsUnlock() 
			 Endif
		Endif  
		//Insere o campo Aporte Dependiente no parametro 64
		If SR5->(!dbSeek(RhTamFilial(cFilial)+"X64"+"0108") )
			aSR5 := {}
			//		   /arq  /cpo            /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo       /descricao         /pict        / valid 		/usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X64","X64_PERCD" ,"08" ,"06"  ,"N" ,5 ,2  ,"01","RX_TXT"    	 ,27  ,31,"Aporte Dep.","Aporte Dependiente","@E 99.99" ,""   			,"X"   ,"" ,"","0", "S"  ,"" ,""})
	
			For nX:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO	:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE          := aSr5[nx,10]
				SR5->R5_QUANTOS	    := aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC	    := aSr5[nx,13]
				SR5->R5_PICTURE	    := aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO	    := aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf
		//Insere o campo Hast 2.5 Sal
		If SR5->(!dbSeek(RhTamFilial(cFilial)+"X64"+"0109") )
			aSR5 := {}
			//		   /arq  /cpo            /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo       /descricao         /pict        / valid 		/usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X64","X64_PERSM" ,"09" ,"07"  ,"N" ,5 ,2  ,"01","RX_TXT"    	 ,32  ,5,"Hast 2.5 Sal","Hasta 2.5 Sal.Min.","@E 99.99" ,""   			,"X"   ,"" ,"","0", "S"  ,"" ,""})
	
			For nX:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO	:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE          := aSr5[nx,10]
				SR5->R5_QUANTOS	    := aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC	    := aSr5[nx,13]
				SR5->R5_PICTURE	    := aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO	    := aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf     
		//Insere o campo Aporte Sin Dependiente
		If SR5->(!dbSeek(RhTamFilial(cFilial)+"X64"+"0110") )
			aSR5 := {}
			//		   /arq  /cpo            /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo       /descricao         	/pict        / valid 		/usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X64","X64_PERSD" ,"10" ,"09"  ,"N" ,5 ,2  ,"01","RX_TXT"    	 ,37  ,5,"Aporte S.Dep","Aporte Sin Depedendiente","@E 99.99" ,""   		,"X"   ,"" ,"","0", "S"  ,"" ,""})
	
			For nX:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO	:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE          := aSr5[nx,10]
				SR5->R5_QUANTOS	    := aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC	    := aSr5[nx,13]
				SR5->R5_PICTURE	    := aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO	    := aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf      			 	
	ElseIf cPaisLoc == "CHI"
	
		If SR5->( dbSeek(RhTamFilial(cFilial)+"X68"+"0103") )
			If alltrim(SR5->R5_TITULO) <> 'Año'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Año'
				MsUnlock()
			EndIf
		Endif
		
    	If SR5->( dbSeek(RhTamFilial(cFilial)+"X69"+"0103") )
			If alltrim(SR5->R5_TITULO) <> 'Año'
				RecLock("SR5",.F.)
				SR5->R5_TITULO		:= 'Año'
				MsUnlock()
			EndIf
		Endif    
	
		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X60"+"0108") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X60","X60_LIMSIS","08" ,"06","N",6,2  ,"01","RX_TXT"     ,28,15,"Lim UF Ant." ,"Limite UF Antiguo"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
	    EndIf
		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X62"+"0226") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X62","X62_LIMSIS","26" ,"19","N",6,2  ,"02","RX_TXT"     ,22,6,"Lim Sis.Ant." ,"Limite Sist. Antiguo"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
	    EndIf                     
	    
	   	If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X65"+"0111") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X65","X65_LIMSIS","11" ,"10","N",6,2  ,"01","RX_TXT"     ,27,6,"Lim UF Ant" ,"Limite UF Anterior"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]      
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		Else
			If !(SR5->R5_DE == 27)
				RecLock("SR5",.F.)
				SR5->R5_DE			:= 27
				MsUnlock()
			EndIf			
	    EndIf	
		
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0111") )
			If Alltrim(SR5->R5_POSICAO) == "09" .And. Alltrim(SR5->R5_CAMPO) $ "X69_LIMITE"
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= "13"
				SR5->R5_POSICAO  	:= "11"
				MsUnlock()
			EndIf
		EndIf
		
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0110") )
			If Alltrim(SR5->R5_POSICAO) == "08" .And. Alltrim(SR5->R5_CAMPO) $ "X69_CONBAS"
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= "12"
				SR5->R5_POSICAO  	:= "10"
				MsUnlock()
			EndIf
		EndIf
	
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0109") )
			If Alltrim(SR5->R5_POSICAO) == "07" .And. Alltrim(SR5->R5_CAMPO) $ "X69_PZOFIJ"
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= "11"
				SR5->R5_POSICAO  	:= "09"
				MsUnlock()
			EndIf
		EndIf
	
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0108") )
			If Alltrim(SR5->R5_POSICAO) == "06" .And. Alltrim(SR5->R5_CAMPO) $ "X69_CONAFI"
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= "10"
				SR5->R5_POSICAO  	:= "08"
				MsUnlock()
			EndIf
		EndIf
	
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0107") )
			If Alltrim(SR5->R5_POSICAO) == "05" .And. Alltrim(SR5->R5_CAMPO) $ "X69_ALIAFI"
				RecLock("SR5",.F.)
				SR5->R5_ORDEM    	:= "09"
				SR5->R5_POSICAO  	:= "07"
				MsUnlock()
			EndIf
		EndIf
	
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X62"+"01"+"11") )
		 	If alltrim(SR5->R5_POSICAO) == '09'.AND. alltrim(SR5->R5_CAMPO) $ "X62_SRVSIS" 
				RecLock("SR5",.F.)         
				SR5->R5_CAMPO    	:= 'X62_SRVCAFP'	
				SR5->R5_TITULO    	:= 'Comis AFP'	
				SR5->R5_DESCRIC  	:= 'Comission AFP'	
				MsUnlock()
			Endif
		Endif
	   
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X11"+"0107") ) .And. SR5->R5_TAMANHO <> 6
			RecLock("SR5",.F.)
				SR5->R5_TAMANHO  	:= 6
				SR5->R5_QUANTOS	  	:= 6
				SR5->R5_PICTURE		:= "@E 999.99            "
			SR5-> ( MsUnlock() )
		Endif
	
		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0107") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde      /de/qtos/titulo         /descricao         		      /pict    / valid 					/usado /rela /f3     /niv/reserv/chek/chave
			Aadd(aSR5,{"X69","X69_ALISEG","07" ,"05","N",04,1  ,"01","RX_TXT"     ,27,4,"% Indemnizac" ,"% opcional del empleador "    ,"99.9"  ,"" ,						 "X"  ,""  ,""		,"0", ""    ,""  ,""})
			Aadd(aSR5,{"X69","X69_CONSEG","08" ,"06","C",03,0  ,"01","RX_TXT"     ,31,3,"Concepto Ind" ,"Concepto del indemnizació"    ,"999"   ,"LocGpePar('X69',,'3')" , "X"  ,""  ,"SRV"	,"0", ""    ,""  ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
		EndIf	
	   
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0113") ) .And. SR5->R5_TAMANHO <> 5
			If Alltrim(SR5->R5_CAMPO) $ "X69_LIMITE"
				RecLock("SR5",.F.)
				SR5->R5_TAMANHO  	:= 5
				SR5->R5_QUANTOS	  	:= 5
				SR5->R5_PICTURE		:= "999.9"
				SR5-> ( MsUnlock() )
			Endif
			If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0107") ) .And. SR5->R5_DE <> 27
				If Alltrim(SR5->R5_CAMPO) $ "X69_ALISEG"
					RecLock("SR5",.F.)
					SR5->R5_DE  	:= 27
					SR5-> ( MsUnlock() )
				Endif
			Endif
			If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X69"+"0108") ) .And. SR5->R5_DE <> 31
				If Alltrim(SR5->R5_CAMPO) $ "X69_CONSEG"
					RecLock("SR5",.F.)
					SR5->R5_DE  	:= 31
					SR5-> ( MsUnlock() )
				Endif
			Endif
			
			ConvSRXAll("69","LIMUF5") // Conversao SRX / Alteracao Param.69 - Campo Limite UF para 5
			
		Endif

		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X66"+"0112") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde      /de/qtos/titulo         /descricao         		      /pict    / valid 				                                 	/usado /rela /f3     /niv/reserv/chek/chave
			Aadd(aSR5,{"X66","X69_SRVEMP","12" ,"11","C",03,1  ,"01","RX_TXT"     ,56,3,"Conc.Empresa" ,"Conc.Empresa"                  ,""     ,'ExistCpo("SRV").And.LocGpePar("X66",,"3")',	 "X"  ,""   ,"SRV"	,"0", "S"    ,""  ,""})

			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
        Endif
		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X60"+"0108") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X60","X60_LIMSIS","08" ,"06","N",6,2  ,"01","RX_TXT"     ,29,6,"Lim UF Ant." ,"Limite UF Antiguo"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
   		EndIf

		If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X62"+"0226") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X62","X62_LIMSIS","26" ,"19","N",6,2  ,"02","RX_TXT"     ,22,6,"Lim Sis.Ant." ,"Limite Sist. Antiguo"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX               	
	    EndIf                     
    
	   	If SR5->( !dbSeek(RhTamFilial(xFilial('SR5'))+"X65"+"0111") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       /pict        / valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X65","X65_LIMSIS","11" ,"10","N",6,2  ,"01","RX_TXT"     ,27,6,"Lim UF Ant" ,"Limite UF Anterior"    ,"@E 999.99","Positivo()" ,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]      
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
   		EndIf
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X66"+"01"+"07") )
		 	If alltrim(SR5->R5_VALID) <> 'VAZIO() .OR. ExistCpo("SRV").And.LocGpePar("X66",,"2")' .AND. alltrim(SR5->R5_CAMPO) $ "X66_ADICNA" 
					RecLock("SR5",.F.)         
					SR5->R5_VALID    	:= 'VAZIO() .OR. ExistCpo("SRV").And.LocGpePar("X66",,"2")'	
					SR5->R5_RESERV  	:= ""

					MsUnlock()
			Endif
		Endif

		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X66"+"01"+"08") )
		 	If alltrim(SR5->R5_VALID) <> 'VAZIO() .OR. ExistCpo("SRV").And.LocGpePar("X66",,"2")' .AND. alltrim(SR5->R5_CAMPO) $ "X66_ADICAF" 
				RecLock("SR5",.F.)         
				SR5->R5_VALID    	:= 'VAZIO() .OR. ExistCpo("SRV").And.LocGpePar("X66",,"2")'	
				SR5->R5_RESERV  	:= ""
				
				MsUnlock()
			Endif
		Endif
	EndIf
	
	If cPaisLoc == "BRA" 
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X45"+"01"+"17") )
		 	If SR5->R5_DE != 50
				lAtuX45 := .T.
				RecLock("SR5",.F.)         
				SR5->R5_DE  := 50	
				MsUnlock()
			Endif
		Endif
		If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X45"+"01"+"18") )
		 	If SR5->R5_DE != 51
				RecLock("SR5",.F.)         
				SR5->R5_DE  := 51
				MsUnlock()
			Endif
		Endif

		If lAtuX45
		    IF SRX->( dbSeek( xFilial('SRX') + "45" ) )
		    	While SRX->( !EOF() .And. SRX->RX_TIP == "45" )
	    	   		RecLock("SRX",.F.)
					cAtuX45 := SubStr(SRX->RX_TXT, 1, 48) + Space(1) + SubStr(SRX->RX_TXT, 49, 9)
		   	    	SRX->RX_TXT := cAtuX45
		   	    	MsUnlock()
		   	    	SRX->(dbSkip())
		 		Enddo   
		   	Endif		
		EndIf
		
	   	If SR5->( !dbSeek(RhTamFilial() + "X14"+"04"+"52") )
			aSR5 := {}
			//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde        /de/qtos/titulo          /descricao       		/pict        	/ valid      /usado/rela/f3/niv /reserv /chek /chave
			Aadd(aSR5,{"X14","X14_SENAI5","52" ,"34","N",8,4  ,"04","RX_TXT"     ,50,8,"% Adic.SENAI" ,"% Adicional SENAI"    ,"@E 999.9999","" 	 		,"X"  ,""  ,"","0", ""  ,"" ,""})
			For nx:=1 to Len(aSr5)
				RecLock("SR5",.T.,.T.)
			 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
				SR5->R5_CAMPO    	:= aSr5[nx,02]      
				SR5->R5_ORDEM    	:= aSr5[nx,03]
				SR5->R5_POSICAO  	:= aSr5[nx,04]
				SR5->R5_TIPO     	:= aSr5[nx,05]
				SR5->R5_TAMANHO  	:= aSr5[nx,06]
				SR5->R5_DECIMAL  	:= aSr5[nx,07]
				SR5->R5_REG		  	:= aSr5[nx,08]
				SR5->R5_DEONDE	  	:= aSr5[nx,09]
				SR5->R5_DE        	:= aSr5[nx,10]
				SR5->R5_QUANTOS	  	:= aSr5[nx,11]
				SR5->R5_TITULO	  	:= aSr5[nx,12]
				SR5->R5_DESCRIC		:= aSr5[nx,13]
				SR5->R5_PICTURE		:= aSr5[nx,14]
				SR5->R5_VALID		:= aSr5[nx,15]
				SR5->R5_USADO		:= aSr5[nx,16]
				SR5->R5_RELACAO		:= aSr5[nx,17]
				SR5->R5_F3			:= aSr5[nx,18]
				SR5->R5_NIVEL		:= aSr5[nx,19]
				SR5->R5_RESERV  	:= aSr5[nx,20]
				SR5->R5_CHECK		:= aSr5[nx,21]
				SR5->R5_CHAVE		:= aSr5[nx,22]
			 	MsUnlock()
			Next nX
   		EndIf
				
		If SR5->( dbSeek( RhTamFilial() + "X32"+"00"+"00")) 
			If SR5->R5_TAMANHO == 1
				//Migra os campos da SRX para nova estrutura com 2 registros 
				fX32Migra()
				While SR5->( dbSeek( RhTamFilial() + "X32"))
					RecLock("SR5",.F.,.T.)
 					SR5->(dbDelete())
 					SR5->(MsUnlock())
					SR5->(dbSkip())
				Enddo
			
				aSR5 := {}
	
	   			//			R5_ARQUIVO R5_CAMPO	R5_ORDEM R5_POSICAO R5_TIPO R5_TAMANHO R5_DECIMAL R5_REG R5_DEONDE R5_DE R5_QUANTOS R5_TITULO    R5_DESCRIC                 R5_PICTURE      R5_VALID                                   							R5_USADO R5_RELACAO R5_F3 R5_NIVEL R5_RESERV R5_CHECK R5_CHAVE 
				//		   /arq  /cpo         	/ord 	/pos  	/tp 	/tam	/deci	/reg	/deonde  		/de	/qtos	/titulo         	/descricao         		    /pict			/ valid 					                                      		/usado	/rela 	/f3    	/niv 	/reserv/chek	/chave                    
				Aadd(aSR5,{"X32","32"         	,"00"   ,""		,"A"   	,02     ,0      ,"00"   ,""             ,0  ,0      ,""           		,"Tipos de Rescisao"     	,""				,""																		,""     ,"1"   	,""    	,"0"	,""    	,""     ,""})
				Aadd(aSR5,{"X32","X32_TIP"    	,"01"   ,""     ,"C"   	,02     ,0      ,"00"   ,""             ,0  ,0      ,"Tipo"         	,"Tipo do Registro"         ,"99"           ,""                                                                   	,""		,""		,""		,"0"   	,""    	,""  	,""})
				Aadd(aSR5,{"X32","X32_FILIAL" 	,"02"   ,""     ,"C"   	,02     ,0      ,"00"   ,"RX_FILIAL"    ,0  ,0      ,"Filial"       	,"Filial"                   ,"@!"           ,""                                                                   	,""		,""		,""		,"0"   	,""    	,""  	,""})
				Aadd(aSR5,{"X32","X32_COD"    	,"03"   ,"01"   ,"C"   	,02     ,0      ,"01"   ,"RX_CODCHAVE"  ,1  ,2      ,"Tipo Resc."   	,"Tipo da Rescisao"         ,"99"           ,""                                                                   	,"X"	,""     ,""    	,"0"   	,"S"   	,""     ,"S"})
				Aadd(aSR5,{"X32","X32_CODI"   	,"04"   ,""     ,"F"   	,01     ,0      ,"01"   ,"RX_COD"       ,3  ,1      ,"Fixo"         	,"Fixo"                     ,"9"            ,""                                                                   	,""		,"1"    ,""    	,"0"   	,""    	,""     ,""})
				Aadd(aSR5,{"X32","X32_DESCRI" 	,"05"   ,"02"   ,"C"   	,30     ,0      ,"01"   ,"RX_TXT"       ,1  ,30     ,"Descricao"    	,"Descricao"                ,"@!"           ,""                                                                   	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_INDENI" 	,"06"   ,"03"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,31 ,1      ,"Indenizacao"  	,"Indenizacao"              ,"!"            ,'fVldHelp(M->X32_INDENI) .And. PERTENCE("SN")'                       	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_AVIPRE" 	,"07"   ,"04"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,32 ,1      ,"Aviso Previo" 	,"Aviso Previo"             ,"!"            ,'PERTENCE("NTID")'                                                   	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_13RESC" 	,"08"   ,"05"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,33 ,1      ,"13o.Rescisao" 	,"13§ Salario Rescisao"     ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_FERPRO"	,"09"   ,"06"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,34 ,1      ,"Fer.Proporc." 	,"Ferias Proporcionais"     ,"!"            ,'PERTENCE("SN")'                                                  	   	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_FGTSMA" 	,"10"   ,"07"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,35 ,1      ,"FGTS Mes Ant" 	,"FGTS Mes Anterior"        ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_FGTSMR" 	,"11"   ,"08"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,36 ,1      ,"FGTS Mes Res" 	,"FGTS Mes da Rescisao"     ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_FGTS40" 	,"12"   ,"09"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,37 ,1      ,"FGTS Multa"   	,"FGTS Multa de 40%"        ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_DSRMFE" 	,"13"   ,"10"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,38 ,1      ,"DSR Med.Fer." 	,"DSR Media de Ferias"      ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_DSRM13"	,"14"   ,"11"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,39 ,1      ,"DSR Med. 13§" 	,"DSR Media de 13§ Salario" ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_DSRMAP"	,"15"   ,"12"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,40 ,1      ,"DSR M.Av.Pre" 	,"DSR Media Aviso Previo"   ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_PERCFG"	,"16"   ,"13"   ,"N"   	,05     ,2      ,"01"   ,"RX_TXT"       ,41 ,5      ,"% FGTS"       	,"Percentual FGTS"          ,"@E 99.99"     ,"Positivo()"                                                         	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_RESCRA"	,"17"   ,"14"   ,"C"   	,02     ,0      ,"01"   ,"RX_TXT"       ,46 ,2      ,"Resc. RAIS"   	,"Codigo da Rescis„o RAIS"  ,"99"           ,'NaoVazio() .And. ExistCpo("SX5","27"+M->X32_RESCRA)'                	,"X"    ,""     ,"27"  	,"0"   	,"S"   	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_AFASFG"	,"18"   ,"15"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,48 ,1      ,"Afast. FGTS"  	,"Codigo Afastamento FGTS"  ,"!"            ,'NaoVazio() .And. ExistCpo("SX5","30"+M->X32_AFASFG)'					,"X"    ,""     ,"30"  	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_CODAM"	,"19"   ,"16"   ,"C"   	,02     ,0      ,"01"   ,"RX_TXT"       ,49 ,2      ,"Codigo A.M."  	,"Codigo da A.M. FGTS"      ,"!!"           ,"NaoVazio()"                                                         	,"X"    ,""     ,""    	,"0"   	,"S"   	,""     ,""})
				Aadd(aSR5,{"X32","X32_ASSMED" 	,"20"   ,"17"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,51 ,1      ,"Ass. Medica"  	,"Desconto Assist. Medica"  ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		  		Aadd(aSR5,{"X32","X32_PGTEXP" 	,"21"   ,"18"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,52 ,1      ,"Pgt.Cont.Exp" 	,"Pagto.Multa Contr.Exp."   ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_DESEXP" 	,"22"   ,"19"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,53 ,1      ,"Des.Cont.Exp" 	,"Desc. Multa Contr.Exp."   ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
				Aadd(aSR5,{"X32","X32_MTADIS" 	,"23"   ,"20"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,54 ,1      ,"Sal.Ind.Diss" 	,"Inden.Disp Antes Dissidio","!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_SDOSAL" 	,"24"   ,"21"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,55 ,1      ,"Sdo.Salario"  	,"Paga Saldo de Salario"    ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_NOMSAC" 	,"25"   ,"22"   ,"C"   	,01     ,0      ,"01"   ,"RX_TXT"       ,56 ,1      ,"Imp.Sacador"  	,"Imprime Nome Sacador"     ,"!"            ,'PERTENCE("SN")'                                                     	,"X"    ,""     ,""    	,"0"   	,""    	,""     ,""})
		 		Aadd(aSR5,{"X32","X32_CODHOM" 	,"26"   ,"23"   ,"C"   	,03     ,0      ,"01"   ,"RX_TXT"       ,57 ,3      ,"Cod Homolog." 	,"Codigo do Homolognet"     ,"@!"           ,"NaoVazio() .and. ValidRCC('S019',M->X32_CODHOM,1,3)"                	,"X"    ,""     ,"S19" 	,"0"   	,""    	,""     ,""})
				Aadd(aSR5,{"X32","X32_COD1"  	,"27"   ,""     ,"C"   	,02     ,0      ,"02"   ,"RX_CODCHAVE"  ,1  ,2      ,"Tipo Resc."   	,"Tipo da Rescisao"         ,"99"           ,""                                                                   	,""		,""		,""		,"0"   	,""   	,""     ,"S"})
				Aadd(aSR5,{"X32","X32_CODI1"  	,"28"   ,""     ,"F"   	,01     ,0      ,"02"   ,"RX_COD"       ,3  ,1      ,"Fixo"       		,"Fixo"                     ,"9"            ,""                                                                   	,""		,"2"	,""     ,"0"   	,""    	,""     ,""})
				Aadd(aSR5,{"X32","X32_MOTDES" 	,"29"   ,"24"   ,"C"   	,01     ,0      ,"02"   ,"RX_TXT"       ,1  ,1      ,"Mot.eSocial" 		,"Motivo Desligamento eSoci","@!"           ,"Vazio().OR.ValidRCC('S56',M->X32_MOTDES,1,1)"                       	,"X"    ,""     ,"S56"  ,"0"   	,""   	,""     ,""})
				Aadd(aSR5,{"X32","X32_MULDET" 	,"30"   ,"25"   ,"C"   	,03     ,0      ,"02"   ,"RX_TXT"       ,2  ,3      ,"Pgt.Mul.Det."		,"Pagto.Multa Contr.Determ." ,"@!"          ,"Posicione('SRV',1,xFilial('SRV')+M->X32_MULDET,'RV_TIPOCOD')$'1*2'"	,"X"    ,""     ,"SRV"  ,"0"   	,""   	,""     ,""})
	
				For nx:=1 to Len(aSr5)
					RecLock("SR5",.T.,.T.)
				 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
					SR5->R5_CAMPO    	:= aSr5[nx,02]
					SR5->R5_ORDEM    	:= aSr5[nx,03]
					SR5->R5_POSICAO  	:= aSr5[nx,04]
					SR5->R5_TIPO     	:= aSr5[nx,05]
					SR5->R5_TAMANHO  	:= aSr5[nx,06]
					SR5->R5_DECIMAL  	:= aSr5[nx,07]
					SR5->R5_REG		  	:= aSr5[nx,08]
					SR5->R5_DEONDE	  	:= aSr5[nx,09]
					SR5->R5_DE        	:= aSr5[nx,10]
					SR5->R5_QUANTOS		:= aSr5[nx,11]
					SR5->R5_TITULO	  	:= aSr5[nx,12]
					SR5->R5_DESCRIC		:= aSr5[nx,13]
					SR5->R5_PICTURE		:= aSr5[nx,14]
					SR5->R5_VALID		:= aSr5[nx,15]
					SR5->R5_USADO		:= aSr5[nx,16]
					SR5->R5_RELACAO		:= aSr5[nx,17]
					SR5->R5_F3			:= aSr5[nx,18]
					SR5->R5_NIVEL		:= aSr5[nx,19]
					SR5->R5_RESERV  	:= aSr5[nx,20]
					SR5->R5_CHECK		:= aSr5[nx,21]
					SR5->R5_CHAVE		:= aSr5[nx,22]
				 	MsUnlock()
				Next nX
			ElseIf SR5->R5_TAMANHO == 2 .AND. !fSRXVerif()
				fX32Migra()
			Endif
		Endif
		
		If SR5->( dbSeek( RhTamFilial() +"X32"+"0126") ) .AND. (Alltrim(SR5->R5_CAMPO) == "X32_CODHOM")
			If ALLTRIM(SR5->R5_VALID) != "NaoVazio() .and. ValidRCC('S019',M->X32_CODHOM,1,3)" 
				RecLock("SR5",.F.)
 				SR5->R5_VALID		:= "NaoVazio() .and. ValidRCC('S019',M->X32_CODHOM,1,3)" 
				SR5->( MsUnlock() )
 			EndIf		
		EndIf
	
		If SR5->( dbSeek( RhTamFilial() +"X32"+"0229") ) .AND. (Alltrim(SR5->R5_CAMPO) == "X32_MOTDES")
			If ALLTRIM(SR5->R5_VALID) != "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
				RecLock("SR5",.F.)
 				SR5->R5_VALID		:= "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
				SR5->( MsUnlock() )
 			EndIf		
		EndIf

		If SR5->( dbSeek( RhTamFilial() +"X32"+"0230") ) .AND. (Alltrim(SR5->R5_CAMPO) == "X32_MULDET")
			If ALLTRIM(SR5->R5_VALID) != "Vazio() .OR. Posicione('SRV',1,xFilial('SRV')+M->X32_MULDET,'RV_TIPOCOD')$'1*2'"
				RecLock("SR5",.F.)
 				SR5->R5_VALID		:= "Vazio() .OR. Posicione('SRV',1,xFilial('SRV')+M->X32_MULDET,'RV_TIPOCOD')$'1*2'"
				SR5->( MsUnlock() )
 			EndIf
 			If Alltrim(SR5->R5_PICTURE) != "!@"
 				RecLock("SR5",.F.)
 				SR5->R5_PICTURE := "!@"
 				SR5->(MsUnlock())
 			Endif		
		EndIf
		
		If SR5->( dbSeek( RhTamFilial() + "X59" + "0107") )
			If ALLTRIM(SR5->R5_PICTURE) <> "@!"
				RecLock("SR5",.F.)
				SR5->R5_PICTURE := "@!"
				SR5->( MsUnlock() )
			EndIf
		endif
	
	Endif

	If SR5->( dbSeek(RhTamFilial(cFilial)+"X58"+"0104") )
		If AllTrim(SR5->R5_PICTURE) <> 'AX'
			RecLock("SR5",.F.)
			SR5->R5_PICTURE		:= 'AX'
			MsUnlock()
		Endif
	Endif  


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complementada a chave de indice para o parametro '22' Assist.Medica.                         ³
	//³Busca pelo campo Filial na estrutura do SIGAGPE para torna-lo parte da chave de indice.		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SR5->( dbSeek(RhTamFilial(cFilial)+"X22"+"0103") )
		IF SR5->R5_CHAVE	<> 'S'
			RecLock("SR5",.F.)
			SR5->R5_CHAVE		:= 'S'
		 	MsUnlock()
		Endif
	Endif
	
   	If !(SR5->( dbSeek(RhTamFilial(cFilial)+"X11"+"0106") ) ) .Or. (SR5->( dbSeek(RhTamFilial(cFilial)+"X11"+"0106") )  .And. (SubStr(SR5->R5_DESCRIC,1,7) == "Filial ")) 
		IF SR5->(dbSeek(RhTamFilial(cFilial)+"X11"+"0105"))
			RecLock("SR5",.F.)
			SR5->R5_POSICAO:= "04"
		    MsUnlock()
		Endif
		
		IF SR5->(dbSeek(RhTamFilial(cFilial)+"X11"+"0104"))
		 	RecLock("SR5",.F.)
			SR5->R5_POSICAO:= "03"
		    SR5->R5_DE:= FWGETTAMFILIAL + 5
		    MsUnlock()
		Endif
		
		IF SR5->(dbSeek(RhTamFilial(cFilial)+"X11"+"0103"))
			RecLock("SR5",.F.)
			SR5->R5_POSICAO:= "02"
		    SR5->R5_DE:= FWGETTAMFILIAL + 1
		    MsUnlock() 
		Endif
		
   		If !(SR5->( dbSeek(RhTamFilial(cFilial)+"X11"+"0106") ) )  
			aSR5 := {}	
	   		//		   /arq  /cpo         /ord /pos  /tp /tam/deci/reg/deonde      /de/qtos/titulo         /descricao         		/pict             / valid 					/usado /rela /f3     /niv/reserv/chek/chave
	   		aAdd( aSR5, { "X11","X11_EMPRE","06" ,"01","C" ,FWGETTAMFILIAL ,0  ,"01","RX_CODCHAVE" ,01,FWGETTAMFILIAL,"Filial" 			,".Filial"      	,"@!"  			,"" 					, "X"  ,""  ,""		,"0", ""    ,""  ,"S" } )
   		ElseIF (SR5->( dbSeek(RhTamFilial(cFilial)+"X11"+"0106") ) ) .AND. SubStr(SR5->R5_DESCRIC,1,7) == "Filial " 
			RecLock("SR5",.F.)
			SR5->R5_DESCRIC := ".Filial"
			MsUnlock()
  		Endif
	
   		
		
		For nx:=1 to Len(aSr5)
			RecLock("SR5",.T.,.T.)
		 	SR5->R5_ARQUIVO		:= aSr5[nx,01]
			SR5->R5_CAMPO    	:= aSr5[nx,02]
			SR5->R5_ORDEM    	:= aSr5[nx,03]
			SR5->R5_POSICAO  	:= aSr5[nx,04]
			SR5->R5_TIPO     	:= aSr5[nx,05]
			SR5->R5_TAMANHO  	:= aSr5[nx,06]
			SR5->R5_DECIMAL  	:= aSr5[nx,07]
			SR5->R5_REG		  	:= aSr5[nx,08]
			SR5->R5_DEONDE	  	:= aSr5[nx,09]
			SR5->R5_DE        	:= aSr5[nx,10]
			SR5->R5_QUANTOS	  	:= aSr5[nx,11]
			SR5->R5_TITULO	  	:= aSr5[nx,12]
			SR5->R5_DESCRIC		:= aSr5[nx,13]
			SR5->R5_PICTURE		:= aSr5[nx,14]
			SR5->R5_VALID		:= aSr5[nx,15]
			SR5->R5_USADO		:= aSr5[nx,16]
			SR5->R5_RELACAO		:= aSr5[nx,17]              
			SR5->R5_F3			:= aSr5[nx,18]
			SR5->R5_NIVEL		:= aSr5[nx,19]
			SR5->R5_RESERV  	:= aSr5[nx,20]
			SR5->R5_CHECK		:= aSr5[nx,21]
			SR5->R5_CHAVE		:= aSr5[nx,22]
		 	MsUnlock()
		Next nX
	
	    IF SRX->(dbSeek(xFilial('SRX')+"11"))
	       	While SRX->(!EOF()).And. SRX->RX_TIP == "11" // .And. lAtSRX
	    	   	RecLock("SRX",.F.)            
	    	   	AAdd(aAtSRX,{SRX->RX_FILIAL, SRX->RX_COD, SRX->RX_TIP, SRX->RX_TXT})	
	    	   	dbDelete()
	    	   	MsUnlock()
	    	   	SRX->(dbSkip())
	    	EndDo       
	    	For nX:=1 to Len(aAtSRX)
	    		RecLock("SRX",.T.)  
	    		SRX->RX_FILIAL	:= aAtSRX[nx][1]
	    		SRX->RX_TIP   	:= aAtSRX[nx][3]
	    		SRX->RX_TXT		:= aAtSRX[nx][4] 
	    		   
    		    If Len(AllTrim(aAtSRX[nX][2])) == 2
    				SRX->RX_COD:=cFil+Space(4)+AllTrim(aAtSRX[nX][2])
    			Else
    				SRX->RX_COD:=cFil+LTrim(aAtSRX[nX][2])
    		    Endif  
    	
	    		MsUnlock()
	    	Next nX   	 
   		Endif				
   	Endif

	If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X32"+"01"+"06") )
		If alltrim(SR5->R5_VALID) <> 'fVldHelp(M->X32_INDENI) .And. PERTENCE("SN")'
			RecLock("SR5",.F.)
			SR5->R5_VALID := 'fVldHelp(M->X32_INDENI) .And. PERTENCE("SN")'
			MsUnlock()
		Endif
	Endif 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta a tabela SIGAGPE -> R5_ARQUIVO = X59  (Tarefas).                          ³
	//³Ajuste realizado devido a integracao entre os sistemas Protheus x RM Classis Net.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaX59()
	
	
	RestArea(aArea)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fReOrdSR5 ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Reordena o Grupo de Registros do Parametro em funcao       º±±
±±º          ³ das modificacoes realizadas.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fReOrdSR5(aAliasReg)

Local cDeondeReg	:= ""   
Local cReg			:= ""
Local nProxDe		:= 0
Local nLenaAliasReg	:= len(aAliasReg)-1 
Local nPosicao		:= 0
Local nPosOrdem		:= SR5->(FieldPos("R5_ORDEM")) 
Local nPosPosicao	:= SR5->(FieldPos("R5_POSICAO")) 
Local nPosDeOnde	:= SR5->(FieldPos("R5_DEONDE"))
Local nPosDe		:= SR5->(FieldPos("R5_DE"))
Local nPosTipo		:= SR5->(FieldPos("R5_TIPO"))
Local nPosReg		:= SR5->(FieldPos("R5_REG"))  
Local nPosRelacao	:= SR5->(FieldPos("R5_RELACAO"))  
Local nPosQuantos	:= SR5->(FieldPos("R5_QUANTOS"))

Local nX

For nX:=2 To nLenaAliasReg
		    
    //-- Altera a Ordem de exibicao do campo (Estrutura do Arquivo)  
	aAliasReg[nX, 1, nPosOrdem  ] :=  STRZERO(nX -1, 2 )
	
	//-- Altera a Ordem de exibicao do campo (Instancia da Estrutura)	
	IF !EMPTY(aAliasReg[nX, 1, nPosPosicao ] )
    	aAliasReg[nX, 1, nPosPosicao ] :=  STRZERO(++nPosicao, 2 )
    Endif
        
    //-- Verifica quebra de Tipo no mesmo registro (obtem apenas as 6 primeiras posicoes pois
    //-- a sequencia para os campos _CodChave e _Cod permanece).  
    //-- Reordena o inicio e fim das informacoes
    If !Empty( aAliasReg[nX, 1, nPosDeOnde ] )
       If ( Substr( aAliasReg[nX, 1, nPosDeOnde ], 1, 6 ) + aAliasReg[nX, 1, nPosReg ] ) <> cDeondeReg   
          nProxDe	:= 1
          cDeondeReg:= Substr( aAliasReg[nX, 1, nPosDeOnde ], 1 , 6) + aAliasReg[nX, 1, nPosReg ]                
          //-- Incrementa o Reg a cada quebra de RX_COD
          cReg		:= If(UPPER(ALLTRIM(Substr(cDeOndeReg,1,6))) == "RX_COD",  StrZero( Val( cReg ) + 1, 2 ), cReg)
       Endif   
	   aAliasReg[nX, 1, nPosDe ] 	:= nProxDe  
	   nProxDE						:= nProxDe +  aAliasReg[nX, 1, nPosQuantos ] 
	   
       //-- Recria R5_RELACAO
	   If aAliasReg[nX, 1, nPosTipo ] == "F"
     	  aAliasReg[nX, 1, nPosRelacao]	:= Alltrim(Str(VAl(cReg))) 
	   Endif
   
	Else
		cDeondeReg:= Substr( aAliasReg[nX, 1, nPosDeOnde ], 1 , 6) + aAliasReg[nX, 1, nPosReg ]  
		cReg	  := "00"
	Endif
	  
    //-- Recria R5_REG
    aAliasReg[nX, 1, nPosReg ] := cReg  
 	        
Next nX	   

Return       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAltArqSR5ºAutor  ³Mauricio MR         º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava as alteracoes na estrutura do SR5 para o grupo de    º±±
±±º          ³ registros informado.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAltArqSR5( aAliasReg) 
Local lNovo
Local nLenAliasReg	:= len(aAliasReg)-1
Local nX
Local nY     

Begin Transaction
    //-- Grava de Tras para frente para evitar erro de integridade.
	For nX:=nLenAliasReg to 1 Step -1
        //-- Verifica se trata-se de um registro novo ou antigo
        If !( lNovo := Empty( aAliasReg[nX, 2] ) )
	        //-- Posiciona
	        SR5->( DbGoto(aAliasReg[nX, 2] ) )
		Endif
        //-- Bloqueia para Incluir ou Alterar
        SR5->( RecLock("SR5", lNovo) )          
        //-- Grava cada uma das colunas do registro lido anteriormente
        For nY:= 1 to Len( aAliasReg[nX, 1 ] )
        	SR5->( FieldPut( nY ,  aAliasReg[nX, 1, nY ] ) )
	    Next nY
		SR5->( MsUnlock() )          	    
	Next nX	
	   
End Transaction

Return             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fInsArq14 ºAutor  ³Renata              º Data ³  22/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Insere novo registro do Parametro "14" no SR5			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fInsArq14(cFil, aAliasReg)
Local aCposchave	:= {}
Local aNewCpos		:= {}  
Local lRet			:= .F.
Local nPosElem1		:= 0 
Local nPosElem2		:= 0 
Local nPosElem3		:= 0 
Local nPosCampo		:= SR5->(FieldPos("R5_CAMPO")) 
Local nPosDeOnde	:= SR5->(FieldPos("R5_DEONDE"))
Local nPosF3		:= SR5->(FieldPos("R5_F3")) 
Local nPosValid		:= SR5->(FieldPos("R5_VALID"))
Local nPosRelacao	:= SR5->(FieldPos("R5_RELACAO"))
Local nPosTam		:= SR5->(FieldPos("R5_TAMANHO"))
Local nPosDec		:= SR5->(FieldPos("R5_DECIMAL"))
Local nPosDe		:= SR5->(FieldPos("R5_DE"))
Local nPosQts		:= SR5->(FieldPos("R5_QUANTOS"))

//-- Verifica se a estrutura para o grupo "X14" ainda nao foi modificada
If SR5->(Dbseek(RhTamFilial(cFil)+"X140105"))
	If ALLTRIM(UPPER(SR5->(R5_CAMPO))) ==  "X14_COD1"
		//-- Troca Tamanho do campo X14_PEREMP, X14_PERTER, X14_PERACT
		fAjustaX14()

		//-- Carrega todos os Registros do SR5 para o grupo "X14"
		fLoadCpos("SR5", cFil + "X14", {||SR5->R5_ARQUIVO == "X14"} , @aAliasReg)    
	
		If Len(aAliasReg) > 0                                                                                    
		    //-- Procura pelo campo que ocupa a posicao do novo elemento
			nPosElem1:=Ascan(aAliasReg,{|x| Alltrim(Upper(X[1, nPosCampo ] )) == "X14_TIPOC1" } ) 
			nPosElem2:=Ascan(aAliasReg,{|x| Alltrim(Upper(X[1, nPosCampo ] )) == "X14_TIPOC2" } ) 
			nPosElem3:=Ascan(aAliasReg,{|x| Alltrim(Upper(X[1, nPosCampo ] )) == "X14_TIPOC3" } ) 			 
			//-- Configura as informacoes do novo elemento  
			//            /Fil     	/arq  /cpo      /ord 	/pos 	 /tp	/tam	/deci	/reg  	/deonde    		 /de	 /qtos	/titulo     /descricao   /pict    / valid   /usado	/rela	/f3	/niv 	/reserv 	/chek 	/chave
			aNewCpos:= { {cFil,	"X14","X14_AA1"	   ,"04"	,"03"	,"C"	,4		,0		,"01"	,"RX_CODCHAVE"	,3       ,4		,"Ano"		,"Ano"		 ,"9999"  ,""	    ,"X"	,""		,""	,"0"	,""		,""		,"S" },;
						 {cFil,	"X14","X14_MM1"	   ,"05"	,"02"	,"C"	,2		,0		,"01"	,"RX_CODCHAVE"	,7		 ,2		,"Mes"	    ,"Mes"	     ,"99"	  ,""		,"X"	,""		,""	,"0"	,""		,""		,"S" },;
						 {cFil,	"X14","X14_AA2"	   ,"15"	,""	    ,"C"	,4		,0		,"02"	,"RX_CODCHAVE"	,3       ,4		,"Ano"		,"Ano"		 ,"9999"  ,""	    ,""	    ,""		,""	,"0"    ,""	     	,""		,""	 },;
						 {cFil,	"X14","X14_MM2"	   ,"16"	,""	    ,"C"	,2		,0		,"02"	,"RX_CODCHAVE"	,7		 ,2		,"Mes"	    ,"Mes"	     ,"99"	  ,""		,""	    ,""		,""	,"0"	,""	     	,""		,""  },;
						 {cFil,	"X14","X14_AA3"	   ,"32"	,""	    ,"C"	,4		,0		,"03"	,"RX_CODCHAVE"	,3       ,4		,"Ano"		,"Ano"		 ,"9999"  ,""	    ,""	    ,""		,""	,"0"    ,""	     	,""		,""	 },;
						 {cFil,	"X14","X14_MM3"	   ,"33"	,""	    ,"C"	,2		,0		,"03"	,"RX_CODCHAVE"	,7		 ,2		,"Mes"	    ,"Mes"	     ,"99"	  ,""		,""	    ,""		,""	,"0"	,""	     	,""		,""  },;
					   }			
			//-- Aumenta a Dimensao do array de registros para acomodar os novos  elementos
			aSize(aAliasReg, Len(aAliasReg) + Len( aNewCpos ) )

			//-- Inclui elemento vazio na posicao reservada
			aIns(aAliasReg,nPosElem1) 
			aIns(aAliasReg,nPosElem1+1) 
			
			aIns(aAliasReg,nPosElem2+2) 
			aIns(aAliasReg,nPosElem2+3) 
			
			aIns(aAliasReg,nPosElem3+4) 
			aIns(aAliasReg,nPosElem3+5) 


			//-- Adiciona o campo chave "AA1" e "MM1" e informa registro "0" pois sera incluido  
			aAliasReg[ nPosElem1 ] := {aClone(aNewCpos[ 1 ]), 0 }  
			aAliasReg[ nPosElem1+1]:= {aClone(aNewCpos[ 2 ]), 0 }   
			
			//-- Adiciona o campo chave "AA2" e "MM2" e informa registro "0" pois sera incluido  
			aAliasReg[ nPosElem2+2] := {aClone(aNewCpos[ 3 ]), 0 }  
			aAliasReg[ nPosElem2+3] := {aClone(aNewCpos[ 4 ]), 0 }   

			//-- Adiciona o campo chave "AA3" e "MM3" e informa registro "0" pois sera incluido  
			aAliasReg[ nPosElem3+4] := {aClone(aNewCpos[ 5 ]), 0 }  
			aAliasReg[ nPosElem3+5] := {aClone(aNewCpos[ 6 ]), 0 }   
			
			//-- Copia os campos chaves para posterior inclusao de novo registro (R5_REG)
		    //	 fCopChaveSR5(@aCposChave, @aAliasReg,  {|x| ALLTRIM( UPPER( SUBSTR( x[1, nPosDeOnde ], 1, 6 ) ) ) $ "RX_COD"  })    
			//-- Adiciona os campos chaves no final do array
		    //	 Aeval(aCposChave, {|x| Aadd(aAliasReg, x )} )
	        //-- Reordena o grupo em funcao da modificacao realizada
			fReOrdSR5(@aAliasReg)
		    lRet:= .T.
		Endif	
	Endif	
Endif	
Return(lRet)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³|Convert14ºAutor  ³Mauricio MR         º Data ³  22/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte o parametro 14 gravado sem o Cpo Ano\Mes como chaveº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Convert14()

Local aSrx			:= {}
Local cAliasSRX 	:= "SRX" 
Local cConteudo
Local cNewConteudo
Local lQueryOpened  := .F. 
Local lRet			:= .T.
Local nX

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se a Execucao eh no AS/400                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
	Local cQuery 	:= ""
	Local lExInAs400 
    Local aStru 
#ENDIF

#IFDEF TOP
    //-- Para Top com excecao de AS/400 abre como Query 
   	lExInAs400 := ExeInAs400()              
    If !lExInAs400
	    aStru := (cAliasSRX)->( dbStruct() )
	
		dbSelectArea(cAliasSRX)
		dbCloseArea()               
		cQuery := "SELECT RX_FILIAL ,RX_TIP , RX_COD,  "
		cQuery += "R_E_C_N_O_ RECNO FROM "+  RetSqlName("SRX")+ " WHERE RX_TIP = '14' ORDER BY RX_FILIAL,RX_TIP,RX_COD"
		cQuery := ChangeQuery(cQuery)
	  	( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(Nil,Nil,cQuery),cAliasSRX,.T.,.T.) )
    Else
		//-- Para AS/400 abre como Codebase
		lQueryOpened  := .F.
    Endif                   
    
#ELSE
	lQueryOpened	:= .F. 
#ENDIF       

//-- se nao abriu a query ou se nao for Top abre como CodeBase
If !lQueryOpened 
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX)+"14")
Endif

While (cAliasSRX)->( !Eof() .and. RX_TIP = "14")
    cConteudo		:= (cAliasSRX)->RX_COD
    If Empty(Substr(cConteudo,10,1)) // estrutura antiga
    	cNewConteudo	:= SUBSTR(cConteudo,1,FWGETTAMFILIAL)+space(06)+ SUBSTR(cConteudo,FWGETTAMFILIAL+1,2)

	    #IFDEF TOP
			If lQueryOpened  
		    	Aadd(aSrx,{cNewConteudo, (cAliasSRX)->( RECNO ) }) 
		    Else
				Aadd(aSrx,{ cNewConteudo, (cAliasSRX)->(RECNO()) })    	
		    Endif
		#ELSE
			Aadd(aSrx,{ cNewConteudo,  (cAliasSRX)->(RECNO()) })
		#ENDIF		                               
    Endif
	(cAliasSRX)->(dbSkip())
Enddo

If ( lQueryOpened )
	dbSelectARea(cAliasSRX)
	dbCloseArea()
	dbSelectArea("SRX")
EndIf

If Len(aSrx) > 0 

	For nX:=1 to Len(aSrx)

		(cAliasSRX)->( dbGoto(aSrx[nX,2]) )
		(cAliasSRX)->(Reclock("SRX",.F.))
		(cAliasSRX)->RX_COD := aSrx[nX,1] 

	   	(cAliasSRX)->(MsUnlock())

   		cAuxTxt			:= (cAliasSRX)->RX_TXT

	   	If Substr((cAliasSRX)->RX_COD,10,1) == "1"    
        	cAllTxt := Str(Val(Substr(cAuxTxt,1,7)),8,4) 	// X14_PEREMP
        	cAllTxt += Str(Val(Substr(cAuxTxt,8,7)),8,4) 	// X14_PERTER
        	cAllTxt += Str(Val(Substr(cAuxTxt,15,7)),8,4) 	// X14_PERACT
        	cAllTxt += Str(Val(Substr(cAuxTxt,22,7)),7,3) 	// X14_FGTS  
	       	cAllTxt += Str(Val(Substr(cAuxTxt,29,7)),8,4) 	// X14_PRO13 
	       	cAllTxt += Str(Val(Substr(cAuxTxt,36,7)),8,4) 	// X14_PROFER
	       	cAllTxt += Substr(cAuxTxt,43,7)
  			(cAliasSRX)->(Reclock("SRX",.F.))
			(cAliasSRX)->RX_TXT := cAllTxt
		   	(cAliasSRX)->(MsUnlock())
                                                     

		ElseIf Substr((cAliasSRX)->RX_COD,10,1) == "3" 
			cAllTxt := Substr(cAuxTxt,1,13) 
			cAllTxt += Str(Val(Substr(cAuxTxt,14,7)),8,4) // X14_PROVRE 
			cAllTxt += Substr(cAuxTxt,21,5) 
			(cAliasSRX)->(Reclock("SRX",.F.)) 
			(cAliasSRX)->RX_TXT := cAllTxt 
			(cAliasSRX)->(MsUnlock()) 
		EndIf 
	Next nX	
Endif	                        

dbSelectArea("SRX")  
dbSetOrder(1)
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IntRMClassX59ºAutor ³Alberto Deviciente  º Data ³ 09/Jan/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta a tabela SIGAGPE - R5_ARQUIVO = X59  (Tarefas).     º±±
±±º          ³ Ajuste realizado devido a integracao entre os sistemas     º±±
±±º          ³Protheus x RM Classis Net.                                  º±±
±±º          ³                                                            º±±
±±º          ³ O parametro MV_RMCLASS = .T. indica que a integracao       º±±
±±º          ³estah ativa.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ GPEA150                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IntRMClassX59()
Local aArea 	:= GetArea()

dbSelectArea("SR5")
dbSetOrder(1)

if GetNewPar("MV_RMCLASS", .F.) //Verifica se a integracao entre os sistemas Protheus x RM Classis Net (RM) estah ativa
	//Se a Integracao for ativada, deixa os campos (X59_CODTIT, X59_TIPFAL e X59_CODATV) como USADO para aparecer na tela
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0109") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0110") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0213") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
else
	//Se a Integracao for desativada, deixa os campos (X59_CODTIT, X59_TIPFAL e X59_CODATV) como NAO USADO para nao aparecer na tela
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0109") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0110") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
	
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0213") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
endif

if GetNewPar("MV_ACATIVO", .F.) //Verifica se a integracao com o Gestao Educacional (SIGAGE) estah ativa
	//Se a Integracao SIGAGE for ativada, deixa o campo (X59_CODTIT) como USADO para aparecer na tela
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0109") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
ElseIF GetNewPar("MV_RMCLASS",.F.)
	//Se a Integracao RM for ativada, deixa o campo (X59_CODTIT) como USADO para aparecer na tela
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0109") ) .and. SR5->R5_USADO <> "X"
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= "X"
		SR5->( MsUnlock() )
	endif
Else
	//Se a Integracao com o Gestao Educacional (SIGAGE) e integraçao Protheus x Classis estiverem 
	//desativadas, deixa o campo (X59_CODTIT) como NAO USADO para nao aparecer na tela
	if SR5->( dbSeek(RhTamFilial()+"X59"+"0109") ) .and. SR5->R5_USADO <> " "
		RecLock("SR5",.F.)
		SR5->R5_USADO 	:= ""
		SR5->( MsUnlock() )
	endif
endif

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  fAjustaSR5Uru ºAutor  ³Christiane Vieira   º Data ³  24/09/10º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Insere novos registros dos Parametros "60", "61" e "64" 	  º±±
±±º          ³ no SR5                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAjustaSR5Uru()

//-- Verifica se a estrutura para o grupo "X61" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X61"+"0114") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X61"
	SR5->R5_CAMPO    	:= "X61_IPDQTD"
	SR5->R5_ORDEM    	:= "14"
	SR5->R5_POSICAO  	:= "11"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "01"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 43
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "IPD Qtde."
	SR5->R5_DESCRIC		:= "IPD - Quantidade"
	SR5->R5_PICTURE		:= "@!"
	SR5->R5_VALID		:= 'Pertence("123456789")'
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= ""
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= "S"
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()		
Endif

If SR5->( !dbSeek(RhTamFilial(cFilial)+"X61"+"0115") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X61"
	SR5->R5_CAMPO    	:= "X61_INDMAT"
	SR5->R5_ORDEM    	:= "15"
	SR5->R5_POSICAO  	:= "12"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "01"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 44
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "Ind. Matern."
	SR5->R5_DESCRIC		:= "Indemnización Maternidad"
	SR5->R5_PICTURE		:= "@!"
	SR5->R5_VALID		:= 'Pertence("N123456789")'
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= ""
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= "S"
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()		
Endif	    	

//-- Verifica se a estrutura para o grupo "X64" ainda nao foi modificada
If SR5->( dbSeek(RhTamFilial(cFilial)+"X64"+"0110") )
	If alltrim(SR5->R5_CAMPO) == 'X64_CCCOMP'
		//Alterar o X64_CCCOMP para a Ordem 11 e Posicao 09
		RecLock("SR5",.F.)
		SR5->R5_ORDEM 	:= '11'
		SR5->R5_POSICAO := '09'
		MsUnlock()
	    
		//Incluir o X60_PERCD na Ordem 10 e Posicao 08
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= "X64"
		SR5->R5_CAMPO    	:= "X64_PERSD"
		SR5->R5_ORDEM    	:= "10"
		SR5->R5_POSICAO  	:= "08"
		SR5->R5_TIPO     	:= "N"
		SR5->R5_TAMANHO  	:= 5
		SR5->R5_DECIMAL  	:= 2
		SR5->R5_REG		  	:= "01"
		SR5->R5_DEONDE	  	:= "RX_TXT"
		SR5->R5_DE        	:= 37
		SR5->R5_QUANTOS	  	:= 5
		SR5->R5_TITULO	  	:= "Aporte S.Dep"
		SR5->R5_DESCRIC		:= "Aporte Sin Dependiente"
		SR5->R5_PICTURE		:= "@E 99.99"
		SR5->R5_VALID		:= ""
		SR5->R5_USADO		:= "X"
		SR5->R5_RELACAO		:= ""
		SR5->R5_F3			:= ""
		SR5->R5_NIVEL		:= "0"
		SR5->R5_RESERV  	:= "S"
		SR5->R5_CHECK		:= ""
		SR5->R5_CHAVE		:= ""
	 	MsUnlock()					
	Endif   		
Endif	      

//-- Verifica se a estrutura para o grupo "X60" ainda nao foi modificada
If SR5->(Dbseek(RhTamFilial(cFilial)+"X600107"))
	If ALLTRIM(UPPER(SR5->(R5_CAMPO))) ==  "X60_TOPCOT"
		//Alterar o X60_TOPCOT para a Ordem 08 e Posicao 06
		RecLock("SR5",.F.)
		SR5->R5_ORDEM 	:= '08'
		SR5->R5_POSICAO := '06'
		SR5->R5_DE		:= 16
		MsUnlock()                    

		//Incluir o X60_PERCS na Ordem 07 e Posicao 05
		RecLock("SR5",.T.,.T.)
	 	SR5->R5_ARQUIVO		:= "X60"
		SR5->R5_CAMPO    	:= "X60_PERCS"
		SR5->R5_ORDEM    	:= "07"
		SR5->R5_POSICAO  	:= "05"
		SR5->R5_TIPO     	:= "N"
		SR5->R5_TAMANHO  	:= 5
		SR5->R5_DECIMAL  	:= 2
		SR5->R5_REG		  	:= "01"
		SR5->R5_DEONDE	  	:= "RX_TXT"
		SR5->R5_DE        	:= 11
		SR5->R5_QUANTOS	  	:= 5
		SR5->R5_TITULO	  	:= "Aporte.C.Civ"
		SR5->R5_DESCRIC		:= "Aporte Constr. Civil"
		SR5->R5_PICTURE		:= "@E 99.99"
		SR5->R5_VALID		:= ""
		SR5->R5_USADO		:= "X"
		SR5->R5_RELACAO		:= ""
		SR5->R5_F3			:= ""
		SR5->R5_NIVEL		:= "0"
		SR5->R5_RESERV  	:= "S"
		SR5->R5_CHECK		:= ""
		SR5->R5_CHAVE		:= ""
	 	MsUnlock()					
	 	
		ConvertSRXURU()
	Endif	
Endif	      
Return(.T.)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ConvertSRXURU ºAutor  ³Christiane Vieira  º Data ³  24/09/10º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte os parametros 60 e 61 gravados sem os novos campos º±±
±±º          ³criados no Update da relocalizção do uruguai.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ConvertSRXURU()

Local cAliasSRX 	:= "SRX" 
Local lQueryOpened  := .F. 
Local lRet			:= .T.
Local cAllTxt	 	:= ""
Local cAuxTxt		:= ""
Local nX			:= 1
Local aSrx			:= {}

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se a Execucao eh no AS/400                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
	Local cQuery 	:= ""
	Local lExInAs400 
    Local aStru 
#ENDIF

#IFDEF TOP
    //-- Para Top com excecao de AS/400 abre como Query 
   	lExInAs400 := ExeInAs400()              
    If !lExInAs400
	    aStru := (cAliasSRX)->( dbStruct() )
	
		dbSelectArea(cAliasSRX)
		dbCloseArea()               
		cQuery := "SELECT *  "
		cQuery += "FROM "+  RetSqlName("SRX")+ " WHERE RX_TIP = '60' ORDER BY RX_FILIAL,RX_TIP,RX_COD"
		cQuery := ChangeQuery(cQuery)
	  	( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(Nil,Nil,cQuery),cAliasSRX,.T.,.T.) )
    Else
		//-- Para AS/400 abre como Codebase
		lQueryOpened  := .F.
    Endif                   

#ELSE
	lQueryOpened	:= .F. 
#ENDIF       

//-- se nao abriu a query ou se nao for Top abre como CodeBase
If !lQueryOpened 
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX)+"60")
Endif                                          


While (cAliasSRX)->( !Eof() .and. RX_TIP = "60")
    #IFDEF TOP
		If lQueryOpened  
	    	Aadd(aSrx,{(cAliasSRX)->( R_E_C_N_O_ ) }) 
	    Else
			Aadd(aSrx,{ (cAliasSRX)->(R_E_C_N_O_()) })    	
	    Endif
	#ELSE
		Aadd(aSrx,{  (cAliasSRX)->(R_E_C_N_O_()) })
	#ENDIF		                               
	(cAliasSRX)->(dbSkip())
Enddo

If ( lQueryOpened )
	dbSelectARea(cAliasSRX)
	dbCloseArea()
	dbSelectArea("SRX")
EndIf

If Len(aSrx) > 0 

	For nX:=1 to Len(aSrx)

		(cAliasSRX)->( dbGoto(aSrx[nX,1]) )
		(cAliasSRX)->(Reclock("SRX",.F.))

		cAuxTxt	:= (cAliasSRX)->RX_TXT	
		
		cAllTxt := Substr(cAuxTxt,1,10)
		cAllTxt += "     "
		cAllTxt += Substr(cAuxTxt,11)	
	
		(cAliasSRX)->RX_TXT := cAllTxt
	   	(cAliasSRX)->(MsUnlock())
	Next nX	
Endif	                        

dbSelectArea("SX3")  
Return (lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AcertHLP ºAutor  ³ Leandro Drumond    º Data ³  03/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui ou atualiza o Helps dos campos no SX3               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertHLP()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .F. 

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_COD"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
 

AADD(aHelpPor,"Digite o código da tarefa.            ")
AADD(aHelpEng,"Enter a task code.                    ")
AADD(aHelpSpa," Tipee el código de la tarea.         ")   


PutHelp("P"+"X59_CODTA1",aHelpPor,aHelpEng,aHelpSpa,lUpdate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X09_REND5"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
 

AADD(aHelpPor,"Digite o valor limite da 4ª faixa        ")
AADD(aHelpPor,"da tabela de imposto de renda.           ")

AADD(aHelpEng,"Tipee el valor límite de la 4¦ banda     ")
AADD(aHelpEng,"de la tabla de impuesto a las ganancias. ")


AADD(aHelpSpa,"Enter the limit value of the 4rd level ")
AADD(aHelpSpa,"of the income tax table                ")

PutHelp("P"+"X09_REND5",aHelpPor,aHelpEng,aHelpSpa,lUpdate) 


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X32_CODHOM"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
 

AADD(aHelpPor,"Digite o código do Homolognet            ")


PutHelp("P"+"X32_CODHOM",aHelpPor,{},{},lUpdate)

If	cPaisLoc=="BRA" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_RECFAT"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informe "N" se a empresa efetua a')
	aAdd(aHelpPor,'contribuição previdenciária sobre o')
	aAdd(aHelpPor,'total da folha de pagamento;')
	aAdd(aHelpPor,'"S", se somente efetua o recolhimento')
	aAdd(aHelpPor,'sobre o valor do faturamento;')
	aAdd(aHelpPor,'"M", se efetua o recolhimento sobre o')
	aAdd(aHelpPor,'faturamento e sobre um percentual')
	aAdd(aHelpPor,'proporcional da folha de pagamento')
	aAdd(aHelpPor,'(caso, em uma situação hipotética, a')
	aAdd(aHelpPor,'receita de atividade não desonerada ')
	aAdd(aHelpPor,'seja superior a 95% do total será')
	aAdd(aHelpPor,'feito o cálculo integral da ')
	aAdd(aHelpPor,'contribuição previdenciária sobre a ')
	aAdd(aHelpPor,'folha e não haverá recolhimento sobre o')
	aAdd(aHelpPor,'faturamento);')
	aAdd(aHelpPor,'"C" se efetua o recolhimento sobre o')
	aAdd(aHelpPor,'faturamento e sobre um percentual')
	aAdd(aHelpPor,'proporcional da folha de pagamento')
	aAdd(aHelpPor,'(caso haja a mesma situação')
	aAdd(aHelpPor,'hipotética citada acima, será feito o')
	aAdd(aHelpPor,'recolhimento normalmente sobre o')
	aAdd(aHelpPor,'faturamento e sobre um percentual')
	aAdd(aHelpPor,'proporcional da folha de pagamento).')
	PutSX1Help("P"+"X14_RECFAT",aHelpPor,aHelpPor,aHelpPor,.T.)

	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_MINGPS" (Valor minimo de recolhiemnto da GPS )
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}	
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informe o valor minimo considerado para ')
	aAdd(aHelpPor,'recolhimento dos valores da GPS - ')
	aAdd(aHelpPor,'Guia De Recolhimento Previdencia ')
	aAdd(aHelpPor,'Social ')
	PutSX1Help("P"+"X14_MINGPS",aHelpPor,aHelpPor,aHelpPor,.T.)      
    
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_PERRAT" (% RAT)
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}	
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informe o percentual definido de acordo')
	aAdd(aHelpPor,'com a atividade da empresa. Devem ser')
	aAdd(aHelpPor,'seguidas as determinaçöes do INSS para')
	aAdd(aHelpPor,'seu preenchimento (GPS). O conteúdo')
	aAdd(aHelpPor,'somente será utilizado na geração da')
	aAdd(aHelpPor,'SEFIP.')
	PutSX1Help("P"+"X14_PERRAT",aHelpPor,aHelpPor,aHelpPor,.T.)

	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X32_FGTSMR"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}     
	//Atualiza Help do campo 
	AADD(aHelpPor,'Informe "S" para que o sistema calcule o') 
	AADD(aHelpPor,'pagamento do FGTS sobre os valores ')                    
	AADD(aHelpPor,'constantes na rescisão ou "N" para que ')
	AADD(aHelpPor,'este cálculo não seja efetuado. ')                   
	PutSX1Help("P"+"X32_FGTSMR",aHelpPor,{},{},.T.)
    
	
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X11_EMPRE"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}     
	//Atualiza Help do campo 
	AADD(aHelpPor,'Informe a filial para o salario minimo.') 
	AADD(aHelpPor,'Caso o campo esteja em branco, vale o')                    
	AADD(aHelpPor,'valor para os funcionarios sem filial')
	AADD(aHelpPor,'cadastrada.')          
	PutSX1Help("P"+"X11_EMPRE",aHelpPor,{},{},.T.)

	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X32_MULDET"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Selecione a verba que será utilizada')
	aAdd(aHelpPor,'para pagamento ou desconto da multa')
	aAdd(aHelpPor,'por quebra de contrato determinado')
	aAdd(aHelpPor,'Caso este campo não tenha uma verba')
	aAdd(aHelpPor,'informada, o pagamento ou o desconto')
	aAdd(aHelpPor,'da multa não será efetuado.')
	PutSX1Help("P"+"X32_MULDET",aHelpPor,{},{},.T.)

	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_SENAI5"
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Limpa o Array para ser utilizado pelo campo
	aHelpPor	:= {}
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informar o percentual que deverá ser'   	)
	aAdd(aHelpPor,'calculado sobre o valor da contribuição'	)
	aAdd(aHelpPor,'SENAI, somente deverá ser preenchido'	)
	aAdd(aHelpPor,'por empresas que possuam mais de 500'   	)
	aAdd(aHelpPor,'funcionários. O recolhimento deste'		)
	aAdd(aHelpPor,'valor é feito diretamente pelo SENAI.'  	)
	PutSX1Help("P"+"X14_SENAI5",aHelpPor,{},{},.T.)

Endif

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X09_ALIQ5"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}

AADD(aHelpPor,"Digite o percentual de alíquota       ")
AADD(aHelpPor,"correspondente ao Rendimento 4, que   ")
AADD(aHelpPor,"será aplicado sobre o salário         ")   
AADD(aHelpPor,"contribuição do funcionário para      ")  
AADD(aHelpPor,"cálculo de desconto de imposto        ") 
AADD(aHelpPor,"de renda.                             ")
PutSX1Help("P"+"X09_ALIQ5",aHelpPor,{},{},lUpDate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X09_PARC5"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}

AADD(aHelpPor,"Digite o valor da parcela a deduzir   ")
AADD(aHelpPor,"associado ao Rendimento 4 e a         ")
AADD(aHelpPor,"Alíquota 4 digitados.                 ")   
		
PutSX1Help("P"+"X09_PARC5",aHelpPor,{},{},lUpDate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_DTREAJ"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Informa a data de reajuste da tarefa.     ")
AADD(aHelpEng,"Inform the task adjustment date.          ")
AADD(aHelpSpa,"Informa la fecha de reajuste de la tarea. ") 

PutSX1Help("P"+"X59_DTREAJ",aHelpPor,aHelpEng,aHelpSpa,lUpdate)


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_HRSEXT"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Digite a verba correspondente a hora  ")
AADD(aHelpPor,"extra. Pressione [F3] para consultar   ")
AADD(aHelpEng,"Enter the allocation corresponding to")
AADD(aHelpEng,"the overtime. Press [F3] to query")
AADD(aHelpSpa,"Digite el concepto correspondiente a la hora")
AADD(aHelpSpa,"extra. Pulse [F3] para consultar")

PutSX1Help("P"+"X59_HRSEXT",aHelpPor,aHelpEng,aHelpSpa,lUpdate)


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_HRSFAL"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Digite a verba correspondente a horas  ")
AADD(aHelpPor,"de falta. Pressione [F3] para consultar")
AADD(aHelpEng,"Enter the allocation corresponding to")
AADD(aHelpEng,"the overtime. Press [F3] to query ")
AADD(aHelpSpa,"Digite el concepto correspondiente a la hora")
AADD(aHelpSpa,"extra. Pulse [F3] para consultar")

PutSX1Help("P"+"X59_HRSFAL",aHelpPor,aHelpEng,aHelpSpa,lUpdate)


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_DTBLOQ"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Informe a data do bloqueio.   ") 
AADD(aHelpEng,"Enter the blockage date.      ")
AADD(aHelpSpa,"Informe la fecha del bloqueo. ")

PutSX1Help("P"+"X59_DTBLOQ",aHelpPor,aHelpEng,aHelpSpa,lUpdate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo "X59_MOTBLQ"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Informe o motivo do bloqueio.")
AADD(aHelpPor,"Pressione [F3] para consultar")
AADD(aHelpEng,"Indicate blockage reason.    ")
AADD(aHelpEng,"Press [F3] to query 			")
AADD(aHelpSpa,"Informe el motivo del bloqueo.")
AADD(aHelpSpa,"Pulse [F3] para consultar")

PutSX1Help("P"+"X59_MOTBLQ",aHelpPor,aHelpEng,aHelpSpa,lUpdate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do "VALIDIND" Problem
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Esta opção não é válida!")  
AADD(aHelpEng,"")
AADD(aHelpSpa,"")

PutSx1Help("P"+"VALIDIND",aHelpPor,aHelpEng,aHelpSpa,lUpdate)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do "VALIDIND" Solution
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {} 

AADD(aHelpPor,"Informe S ou N para Indenização")
AADD(aHelpEng,"")
AADD(aHelpSpa,"")

PutSx1Help("S"+"VALIDIND",aHelpPor,aHelpEng,aHelpSpa,lUpdate)
RestArea(aArea)
Return Nil 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtuSR5   ºAutor  ³Mauricio MR		 º Data ³  18/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta o indicador de tamanho do campo X14_CODGPS          º±±
±±º          ³ no SR5                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAtuSR5()

//-- Procura pelo Filial+Arquivo+Reg+Ordem
If SR5->( dbSeek(RhTamFilial(xFilial('SR5'))+"X14"+"0341") ) .and. ;
	SR5->(( ALLTRIM(UPPER(R5_CAMPO)) == 'X14_CODGPS')) .and. ;
	( SR5->R5_TAMANHO  	< 4 )
	
	RecLock("SR5",.F.)
	SR5->R5_TAMANHO  	:= 4
 	SR5->(MsUnlock())		
Endif

Return(.T.)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ConvSRXAllºAutor  ³Ricardo Berti       º Data ³  16/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte o parametro para alguma mudanca de layout		  º±±
±±º          ³Obs.: Tratar as regras conf. demanda   		 			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = No. do Parametro                                   º±±
±±º          ³ ExpC2 = Cod. p/ identificacao da alteracao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEA150                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ConvSRXAll(cTip,cCodAlt)

Local aArea    		:= GetArea()
Local cAliasSRX 	:= "SRX"
Local lQueryOpened  := .F.
Local lRet			:= .F.
Local cAllTxt	 	:= ""
Local cAuxTxt		:= ""
Local nX			:= 1
Local aSrx			:= {}
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se a Execucao eh no AS/400                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
	Local cQuery 	:= ""
	Local lExInAs400
    Local aStru
#ENDIF

DEFAULT cTip	:= " "
DEFAULT cCodAlt := " "

If Empty(cTip) .Or. Empty(cCodAlt)
	Return (lRet)
EndIf


#IFDEF TOP
    //-- Para Top com excecao de AS/400 abre como Query
   	lExInAs400 := ExeInAs400()
    If !lExInAs400
	    aStru := (cAliasSRX)->( dbStruct() )

		dbSelectArea(cAliasSRX)
		dbCloseArea()
		cQuery := "SELECT * "
		cQuery += "FROM "+  RetSqlName("SRX")+ " WHERE RX_TIP = '"+cTip+"' ORDER BY RX_FILIAL,RX_TIP,RX_COD"
		cQuery := ChangeQuery(cQuery)
	  	( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(Nil,Nil,cQuery),cAliasSRX,.T.,.T.) )
    Else
		//-- Para AS/400 abre como Codebase
		lQueryOpened  := .F.
    EndIf

#ELSE
	lQueryOpened	:= .F.
#ENDIF

//-- se nao abriu a query ou se nao for Top abre como CodeBase
If !lQueryOpened
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX)+cTip)
EndIf

While (cAliasSRX)->( !Eof() .And. RX_FILIAL == xFilial('SRX') .and. RX_TIP = cTip)
    #IFDEF TOP
		If lQueryOpened
	    	Aadd(aSrx,{(cAliasSRX)->( R_E_C_N_O_ ) })
	    Else
			Aadd(aSrx,{ (cAliasSRX)->(R_E_C_N_O_()) })
	    Endif
	#ELSE
		Aadd(aSrx,{  (cAliasSRX)->(R_E_C_N_O_()) })
	#ENDIF
	(cAliasSRX)->(dbSkip())
EndDo

If ( lQueryOpened )
	dbSelectARea(cAliasSRX)
	dbCloseArea()
	dbSelectArea("SRX")
EndIf

If Len(aSrx) > 0

	For nX:=1 to Len(aSrx)

		(cAliasSRX)->( dbGoto(aSrx[nX,1]) )
		(cAliasSRX)->(Reclock("SRX",.F.))

		cAuxTxt	:= (cAliasSRX)->RX_TXT

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Tratamentos especificos - conversao do SRX				  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*/
		If cTip == "69" .And. cCodAlt == "LIMUF5" // Chile: Alteracao Param.69 - Campo Limite UF para 5

			cAllTxt := Substr(cAuxTxt,1,21)			// Parte 1 - sem alteracoes
			cAllTxt += " " + Substr(cAuxTxt,22,4)	// Campo Limite UF (aumentou de 4 para 5)
			cAllTxt += Substr(cAuxTxt,26)		    // Parte 2 - sem alteracoes

	 	EndIf

		(cAliasSRX)->RX_TXT := cAllTxt
	   	(cAliasSRX)->(MsUnlock())
	Next nX
	lRet := .T.
EndIf

RestArea(aArea)  
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fX14Dec  ºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Migra os campos para nova estrutura com 4 registros         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fX14Dec()

Local aSrx			:= {}
Local aStru 		:= {}
Local cAliasSRX 	:= "SRX" 
Local cQuery 		:= ""
Local nTamFilial	:= TamSX3("RX_COD")[1]-9
Local cTxtReg1		:= ""
Local cTxtReg2		:= ""
Local cTxtReg3		:= ""
Local cTxtReg4		:= ""
Local lExInAs400    := .F.
Local lQueryOpened  := .F. 
Local nX           	:= 0

//Verifica se esta na estrutura antiga do X14, que possui 3 linhas de registro
If fVerX14Dec()
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Verifica se a Execucao eh no AS/400                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	#IFDEF TOP
	    //-- Para Top com excecao de AS/400 abre como Query 
	   	lExInAs400 := ExeInAs400()              
	    If !lExInAs400
		    aStru := (cAliasSRX)->( dbStruct() )
		
			dbSelectArea( cAliasSRX )
			dbCloseArea()               
			cQuery := "SELECT RX_FILIAL, RX_TIP, RX_COD, RX_TXT, "
			cQuery += "R_E_C_N_O_ RECNO FROM "+  RetSqlName( "SRX" )
			cQuery += " WHERE RX_TIP = '14' "
			cQuery += " AND D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY RX_FILIAL,RX_TIP,RX_COD "
			cQuery := ChangeQuery( cQuery )
		  	lQueryOpened := MsOpenDbf( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAliasSRX, .T., .T. ) 
	    Else
			//-- Para AS/400 abre como Codebase
			lQueryOpened  := .F.
	    Endif                   
	    
	#ELSE
		lQueryOpened	:= .F. 
	#ENDIF       
	
	//-- se nao abriu a query ou se nao for Top abre como CodeBase
	If !lQueryOpened 
		dbSelectArea(cAliasSRX)
		dbSetOrder(1)
		dbSeek(xfilial(cAliasSRX)+"14")
	Endif
	
	While (cAliasSRX)->( !Eof() .and. RX_TIP = "14")
	    #IFDEF TOP
			If lQueryOpened  
		    	Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->( RECNO ), (cAliasSRX)->RX_FILIAL } ) 
		    Else
				Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )    	
		    Endif
		#ELSE
			Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )
		#ENDIF		                               

		(cAliasSRX)->( dbSkip() )
	Enddo
	
	If ( lQueryOpened )
		dbSelectARea( cAliasSRX )
		dbCloseArea()
		dbSelectArea( "SRX" )
	EndIf
	
	If !Empty( aSrx )
		For nX := 1 To Len( aSrx )
			(cAliasSRX)->( dbGoto( aSrx[nX, 3] ) )
		   	If Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "1"
	        	cTxtReg1 := Substr( aSrx[nX, 2], 1, 24 ) // X14_PEREMP + X14_PERTER + X14_PERACT
	        	cTxtReg1 += Str( Val( Substr( aSrx[nX, 2], 25, 7 ) ), 8, 4 ) 	// X14_FGTS
	        	cTxtReg1 += Substr( aSrx[nX, 2], 32, 16 ) // X14_PRO13 + X14_PROFER

	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg1
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			ElseIf Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "2" 
	        	cTxtReg2 := Str( Val( Substr( aSrx[nX, 2], 1, 5 ) ), 8, 4 ) 	// X14_SALEDU
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 6, 5 ) ), 8, 4 ) 	// X14_INCRA 
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 11, 5 ) ), 8, 4 ) 	// X14_SENAI 
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 16, 5 ) ), 8, 4 ) 	// X14_SESI  
		       	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 21, 5 ) ), 8, 4 ) 	// X14_SENAC 
		       	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 26, 5 ) ), 8, 4 ) 	// X14_SESC  
	        	cTxtReg2 += Str( Val( Substr( aSrx[nX, 2], 31, 5 ) ), 8, 4 ) 	// X14_SEBRAE

	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg2
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf

	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 36, 5 ) ), 8, 4 ) 	// X14_DPC   
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 41, 5 ) ), 8, 4 ) 	// X14_FAER  
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 46, 5 ) ), 8, 4 ) 	// X14_SENAR  
	        	cTxtReg3 += Str( Val( Substr( aSrx[nX, 2], 51, 5 ) ), 8, 4 ) 	// X14_SECONC
	        	cTxtReg3 += Substr( aSrx[nX, 2], 56, 4 ) // X14_TERCEI
			ElseIf Substr( aSrx[nX,1], nTamFilial + 8, 1 ) == "3" 
	  			cTxtReg3 += Substr( aSrx[nX, 2], 1, 21 ) // X14_CODEMP + X14_PROVRE
	  			
	  			If (cAliasSRX)->( Reclock( "SRX", .F. ) )
					(cAliasSRX)->RX_TXT := cTxtReg3
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			   	
	        	cTxtReg4 := Str( Val ( Substr( aSrx[nX, 2], 22, 5 ) ), 8, 4 ) 	// X14_SEST   
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 27, 5 ) ), 8, 4 ) 	// X14_SENAT  
				cTxtReg4 += Substr( aSrx[nX, 2], 32, 5 ) // X14_SIMPLE + X14_CODGPS
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 37, 5 ) ), 8, 4 ) 	// X14_SESCOO 
				cTxtReg4 += Substr( aSrx[nX, 2], 42, 11 ) // X14_RECFAT + X14_MINGPS
	        	cTxtReg4 += Str( Val ( Substr( aSrx[nX, 2], 53, 5 ) ), 8, 4 ) 	// X14_PERRAT

	  			If (cAliasSRX)->( Reclock( "SRX", .T. ) )
					(cAliasSRX)->RX_FILIAL 	:= aSrx[nX, 4]
					(cAliasSRX)->RX_TIP 	:= "14"
					(cAliasSRX)->RX_COD 	:= Substr( aSrx[nX,1], 1, nTamFilial + 7 ) + "4"
					(cAliasSRX)->RX_TXT 	:= cTxtReg4
				   	(cAliasSRX)->( MsUnlock() )
			   	EndIf
			EndIf 
		Next nX	
	Endif	                        
	
	dbSelectArea( "SRX" )  
	dbSetOrder( 1 )
	
	//Cria os novos campos do registro 04 e atualiza o numero de casas decimais dos campos alterados
	fAtuX14Dec()
	
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fVerX14DecºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o parametro 14 esta com tamanho de 04 regisros  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVerX14Dec()

Local aArea 	:= GetArea()
Local lConvert	:= .F.
Local nConvert	:= 0

dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	//Nova estrutura possui 4 linhas de registro
	If SR5->R5_TAMANHO == 3
		nConvert	:= 1
		//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
		If ( SR5->( dbSeek( RhTamFilial(cFilial) + "X140345" ) ) .And. SR5->R5_CAMPO == "X14_PERRAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140344" ) ) .And. SR5->R5_CAMPO == "X14_MINGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140343" ) ) .And. SR5->R5_CAMPO == "X14_RECFAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140342" ) ) .And. SR5->R5_CAMPO == "X14_SESCOO" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140341" ) ) .And. SR5->R5_CAMPO == "X14_CODGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140340" ) ) .And. SR5->R5_CAMPO == "X14_SIMPLE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140339" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SENAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140338" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SEST" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140337" ) ) .And. SR5->R5_CAMPO == "X14_PROVRE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140336" ) ) .And. SR5->R5_CAMPO == "X14_CODEMP" )
			lConvert	:= .T.
			nConvert	:= 2
		EndIf
	ElseIf SR5->R5_TAMANHO == 4
		nConvert	:= 3
	EndIf
EndIf

RestArea( aArea )

//Atualiza a variavel de controle do compatibilizador 187
If IsInCallStack( "RHUPDMOD" )
	nUpdX14 := nConvert
EndIf

Return( lConvert )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtuX14DecºAutor  ³Allyson M           º Data ³  14/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte os campos percentuais para 4 casas decimais        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fAtuX14Dec()

Local aArea := GetArea()
Local aSR5	:= {}
Local nX	:= 0

//Atualizacao do registro 04
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0345" ) )//X14_PERRAT  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "50"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 41
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0344" ) )//X14_MINGPS
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "49"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 31
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0343" ) )//X14_RECFAT
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "48"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 30
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0342" ) )//X14_SESCOO 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "47"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 22
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0341" ) )//X14_CODGPS 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "46"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 18
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0340" ) )//X14_SIMPLE
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "45"
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 17
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0339" ) )//X14_SENAT 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "44"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0338" ) )//X14_SEST
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "43"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "04"
		SR5->R5_DE		:= 1
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

aSR5 := {}
//		   /arq  /cpo         /ord /pos  /tp /tam/          deci/reg/deonde        /de                  /qtos          /titulo          /descricao          /pict     / valid   /usado/rela    /f3/niv /reserv /chek /chave
Aadd(aSR5,{"X14","X14_EMPRE4","38" ,""  ,"C",12,0  		,"04","RX_CODCHAVE"		,01                	,12				,"Filial"         ,"Filial"           ,"@!"  ,""          ,"" ,""      ,"","0" ,"","",""})
Aadd(aSR5,{"X14","X14_AA4"   ,"39" ,""  ,"C",04            ,0  ,"04","RX_CODCHAVE",13					,04            ,"Ano"            ,"Ano"     		  ,"9999",""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_MM4"   ,"40" ,""  ,"C",02            ,0  ,"04","RX_CODCHAVE",17					,02            ,"Mes"            ,"Mes"     		  ,"99"  ,""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_TIPOC4","41" ,""  ,"C",01            ,0  ,"04","RX_CODCHAVE",19					,01            ,"Mes"            ,"Tipo de Contrato"  ,"@!" ,""          ,"" ,""      ,"","0","","",""})
Aadd(aSR5,{"X14","X14_COD4  ","42" ,""  ,"F",01            ,0  ,"04","RX_COD"     ,20					,01            ,"Fixo"           ,"Numero do Registro","9"		,""    		,"" ,"4","","0","","",""})

For nX := 1 To Len( aSr5 )
	If SR5->( RecLock( "SR5", .T., .T. ) )
	 	SR5->R5_ARQUIVO		:= aSr5[nx, 01]
		SR5->R5_CAMPO    	:= aSr5[nx, 02]
		SR5->R5_ORDEM    	:= aSr5[nx, 03]
		SR5->R5_POSICAO  	:= aSr5[nx, 04]
		SR5->R5_TIPO     	:= aSr5[nx, 05]
		SR5->R5_TAMANHO  	:= aSr5[nx, 06]
		SR5->R5_DECIMAL  	:= aSr5[nx, 07]
		SR5->R5_REG		  	:= aSr5[nx, 08]
		SR5->R5_DEONDE	  	:= aSr5[nx, 09]
		SR5->R5_DE        	:= aSr5[nx, 10]
		SR5->R5_QUANTOS	  	:= aSr5[nx, 11]
		SR5->R5_TITULO	  	:= aSr5[nx, 12]
		SR5->R5_DESCRIC		:= aSr5[nx, 13]
		SR5->R5_PICTURE		:= aSr5[nx, 14]
		SR5->R5_VALID		:= aSr5[nx, 15]
		SR5->R5_USADO		:= aSr5[nx, 16]
		SR5->R5_RELACAO		:= aSr5[nx, 17]
		SR5->R5_F3			:= aSr5[nx, 18]
		SR5->R5_NIVEL		:= aSr5[nx, 19]
		SR5->R5_RESERV  	:= aSr5[nx, 20]
		SR5->R5_CHECK		:= aSr5[nx, 21]
		SR5->R5_CHAVE		:= aSr5[nx, 22]
	 	SR5->( MsUnlock() )
 	EndIf
Next nX

//Atualizacao do registro 03
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0337" ) )//X14_PROVRE
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 50
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0336" ) )//X14_CODEMP
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 37
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 99 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0335" ) )//X14_COD3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "99"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 99 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0334" ) )//X14_TIPOC3   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "98"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 98 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0333" ) )//X14_MM3       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "97"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 97 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0332" ) )//X14_AA3     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "96"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 96 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0331" ) )//X14_EMPRE3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "95"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0230" ) )//X14_TERCEI
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "35"
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 33
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0229" ) )//X14_SECONC
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "34"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0228" ) )//X14_SENAR 
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "33"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 17
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0227" ) )//X14_FAER  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "32"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0226" ) )//X14_DPC   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "31"
		SR5->R5_REG		:= "03"
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_REG		:= "03"
		SR5->R5_DE		:= 1
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0399" ) )//X14_COD3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "30"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0398" ) )//X14_TIPOC3   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "29"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0397" ) )//X14_MM3       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "28"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0396" ) )//X14_AA3     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "27"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualiza a ordem para 96 para evitar chave duplicada
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0395" ) )//X14_EMPRE3    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_ORDEM	:= "26"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 02
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0225" ) )//X14_SEBRAE   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 49
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0224" ) )//X14_SESC    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 41
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0223" ) )//X14_SENAC    
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 33
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0222" ) )//X14_SESI  
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0221" ) )//X14_SENAI      
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 17
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0220" ) )//X14_INCRA       
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 9
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0219" ) )//X14_SALEDU     
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 01
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0113" ) )//X14_PROFER   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 41
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0112" ) )//X14_PRO13   
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_DE		:= 33
		SR5->( MsUnlock() )
	EndIf
Endif

If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0111" ) )//X14_FGTS      
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 8
		SR5->R5_DECIMAL	:= 4
		SR5->R5_DE		:= 25
		SR5->R5_QUANTOS	:= 8
		SR5->R5_PICTURE	:= "@E 999.9999"
		SR5->( MsUnlock() )
	EndIf
Endif

//Atualizacao do registro 00
If SR5->( dbSeek( RhTamFilial(cFilial) + "X14" + "0000" ) )
	If SR5->( RecLock( "SR5", .F. ) )
		SR5->R5_TAMANHO	:= 4
		SR5->( MsUnlock() )
	EndIf
Endif

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcertX14  ºAutor  ³Allyson M           º Data ³  31/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige a estrutura do parametro 14 se estiver desatualizadoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertX14()

Local cAliasSR5		:= "SIGAGPE"
Local cIndChave		:= "R5_ARQUIVO+R5_REG+R5_ORDEM"	// Indice do arquivo
Local cNomArq		:= cAliasSR5 + GetDBExtension()
Local cNomeInArq	:= FileNoExt( cNomArq ) + "I"

// Apaga Indice se existir
If File( cNomeInArq + OrdBagExt() )
	FErase( cNomeInArq + OrdBagExt() )
EndIf

dbSelectArea("SR5")
dbGoTop()

//Efetua a substituicao do parametro 14 se estiver desatualizado
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) ) .And. SR5->R5_TAMANHO == 3
	//Faz a delecao da estrutura antiga
	While SR5->( !EoF() .And. SR5->R5_ARQUIVO == "X14" )
		If SR5->( RecLock("SR5", .F.) )	
			SR5->( dbDelete() )
			SR5->( MsUnlock() )			
		EndIf
	    SR5->( dbSkip() )
	End While
	//Atualiza o parametro 14 com a estrutura que esta no arquivo sigagpe.dbf
	If MsOpenDbf( .T., __LocalDriver, cNomArq, cAliasSR5, .T., .F. )
		IndRegua( cAliasSR5, cNomeInArq, cIndChave )
		(cAliasSR5)->( dbSeek( "X14" ) )
		While (cAliasSR5)->( !EoF() .And. (cAliasSR5)->R5_ARQUIVO == "X14" )
			If SR5->( RecLock("SR5", .T.) )	
			 	SR5->R5_FILIAL		:= (cAliasSR5)->R5_FILIAL
			 	SR5->R5_ARQUIVO		:= (cAliasSR5)->R5_ARQUIVO
				SR5->R5_CAMPO    	:= (cAliasSR5)->R5_CAMPO
				SR5->R5_ORDEM    	:= (cAliasSR5)->R5_ORDEM
				SR5->R5_POSICAO  	:= (cAliasSR5)->R5_POSICAO 
				SR5->R5_TIPO     	:= (cAliasSR5)->R5_TIPO 
				SR5->R5_TAMANHO  	:= (cAliasSR5)->R5_TAMANHO
				SR5->R5_DECIMAL  	:= (cAliasSR5)->R5_DECIMAL 
				SR5->R5_REG		  	:= (cAliasSR5)->R5_REG
				SR5->R5_DEONDE	  	:= (cAliasSR5)->R5_DEONDE
				SR5->R5_DE        	:= (cAliasSR5)->R5_DE 
				SR5->R5_QUANTOS	  	:= (cAliasSR5)->R5_QUANTOS
				SR5->R5_TITULO	  	:= (cAliasSR5)->R5_TITULO
				SR5->R5_DESCRIC		:= (cAliasSR5)->R5_DESCRIC	
				SR5->R5_PICTURE		:= (cAliasSR5)->R5_PICTURE	
				SR5->R5_VALID		:= (cAliasSR5)->R5_VALID
				SR5->R5_USADO		:= (cAliasSR5)->R5_USADO
				SR5->R5_RELACAO		:= (cAliasSR5)->R5_RELACAO
				SR5->R5_F3			:= (cAliasSR5)->R5_F3
				SR5->R5_NIVEL		:= (cAliasSR5)->R5_NIVEL
				SR5->R5_RESERV  	:= (cAliasSR5)->R5_RESERV 
				SR5->R5_CHECK		:= (cAliasSR5)->R5_CHECK
				SR5->R5_CHAVE		:= (cAliasSR5)->R5_CHAVE
				SR5->( MsUnlock() )			
			EndIf    
	    	(cAliasSR5)->( dbSkip() )
		End While
	EndIf
EndIf

If SR5->( dbSeek( RhTamFilial(cFilial) + "X140448" ) )//X14_RECFAT
	If AllTrim( SR5->R5_VALID ) != "Pertence('NSMC')"
		If SR5->( RecLock("SR5", .F.) )
			SR5->R5_VALID := "Pertence('NSMC')"
			SR5->( MsUnlock() )
		EndIf
	EndIf
EndIf

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150_187    ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se o compatibilizador "187- Atualização dos campos ³±±
±±³          ³ do parâmetro 14 - Encargos Empresa", foi executado	      ³±± 
±±³          ³ anteriormente           									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150_187()
Local lRet		:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	If SR5->R5_TAMANHO == 4
		If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X140443" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SEST"   ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140444" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SENAT"  ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140445" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SIMPLE" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140446" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_CODGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140447" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_SESCOO" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140448" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_RECFAT" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140449" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_MINGPS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X140450" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_PERRAT" .And.  SR5->R5_DE == 41 .And. SR5->R5_QUANTOS == 8)
			lRet := .T.
		EndIf
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150_CTR    ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X14_CONTRB, na estrutura do      ³±±
±±³          ³ "Parâmetro 14- Encargos Empresa"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150_CTR()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X140000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X140451" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X14_CONTRB"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGP150EFD     ³ Autor ³ Emerson Campos   ³ Data ³ 22/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X14_CONTRB, na estrutura do      ³±±
±±³          ³ "Parâmetro 14- Encargos Empresa"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGP150EFD()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X14_CONTRB
If !fGP150_CTR()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X61" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X140451") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X14"
	SR5->R5_CAMPO    	:= "X14_CONTRB"
	SR5->R5_ORDEM    	:= "51"
	SR5->R5_POSICAO  	:= "33"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "04"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 49
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "Id.Cntb.Sub."
	SR5->R5_DESCRIC		:= "Indic. Contrib. Substituida"
	SR5->R5_PICTURE		:= "9"
	SR5->R5_VALID		:= "Vazio() .OR. Pertence('123')"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= ""
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X14_CONTRB" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
	aAdd(aHelpPor,'Informar apenas no caso da empresa ')
	aAdd(aHelpPor,'enquadrada no regime de tributação ')
	aAdd(aHelpPor,'SIMPLES, com tributação previdenciária ')
	aAdd(aHelpPor,'substituída e não substituída, o ')
	aAdd(aHelpPor,'"Indicador de Contribuição Substituída": ')
	aAdd(aHelpPor,'1=Contribuição Substituída Integralmente; ')
	aAdd(aHelpPor,'2=Contribuição não substituída; ')
	aAdd(aHelpPor,'3=Contribuição não substituída ')
	aAdd(aHelpPor,'  concomitante com contribuição ') 
	aAdd(aHelpPor,'  substituída. ')
	
	aAdd(aHelpIng,'Enter the "Substituted Contribution Indicator" ')
	aAdd(aHelpIng,'only in case of company included in SIMPLES ') 
	aAdd(aHelpIng,'taxation regime, with substituted and ')  
	aAdd(aHelpIng,'non-substituted social security taxation: ')
	aAdd(aHelpIng,'1=Contribution entirely substituted ')  
	aAdd(aHelpIng,'2=Contribution not substituted ')
	aAdd(aHelpIng,'3=Contribution not substituted concurrent ')
	aAdd(aHelpIng,'with contribution substituted.')

	
	aAdd(aHelpEsp,'Informar el  "Indicador de contribucion ')  
	aAdd(aHelpEsp,'sustituida" solo en caso de empresa que ')  
	aAdd(aHelpEsp,'se encuadra en el regimen de tributacion ')  
	aAdd(aHelpEsp,'SIMPLE, con tributacion previdenciaria ')  
	aAdd(aHelpEsp,'sustituida y no sustituida: ') 
	aAdd(aHelpEsp,'1=Contribucion sustituida integralmente; ') 
	aAdd(aHelpEsp,'2=Contribucion no sustituida; ') 
	aAdd(aHelpEsp,'3=Contribucion no sustituida simultanea ') 
	aAdd(aHelpEsp,'  con contribucion sustituida. ') 

	
	PutSX1Help("P"+"X14_CONTRB",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aEmpresas ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para obter grupos do usuario. 						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function aEmpresas(aEmp)

//Pesquisa por usuario
//PswSeek( __cUserID, .T. )
//--Obtem os grupos do usuario
aEmp := FWSFUsrGrps(__cUserID)   

Return(aEmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAccess   ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar se possui acesso a Filial Cadastrada.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAccess(aEmp,cMyFil)
Local aGrp := {}
Local lRet := .F.                                     
Local nI    

For nI:=1 to len(aEmp)
	//Se nao for grupo administrador
	If cMyFil != "@@@@"
		//Verifica os acessos do grupo
		aGrp := FWGrpEmp(aEmp[nI])
		//Verifica se o grupo possui acesso a filial informada
        If ( lRet := ( aScan( aGrp, { |aGrp| cMyFil $ aGrp } ) > 0 ) ) .Or. ( lRet := ( aScan( aGrp, { |aGrp| aGrp =="@@@@" } ) > 0 ) )
			Exit
        EndIf
    ElseIf (lRet:= (cMyFil $ aEmp[nI]))
        Exit
    Endif
Next nI

Return (lRet) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fX32Vld       ³ Autor ³ Emerson Campos   ³ Data ³ 19/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se o parâmetro 32 - Tipos de rescisões", está      ³±± 
±±³          ³ correto para receber o próximo campo.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fX32Vld()
Local lRet := .F.

//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X320000" ) )
	If SR5->R5_TAMANHO == 2
		If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X320121" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_PGTEXP" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320122" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_DESEXP" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320123" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_MTADIS" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320124" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_SDOSAL" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320125" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_NOMSAC" ) .And.;
			( SR5->( dbSeek( RhTamFilial(cFilial) + "X320126" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_CODHOM" .And.  SR5->R5_DE == 57 .And. SR5->R5_QUANTOS == 3)
			lRet := .T.
		EndIf
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGpMotDesVld  ³ Autor ³ Emerson Campos   ³ Data ³ 18/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X32_MOTDES, na estrutura do      ³±±
±±³          ³ "Parametro 32- Tipos de Rescisão" para o eSocial    	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGpMotDesVld()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X320000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X320229" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X32_MOTDES"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInsX32MotDes ³ Autor ³ Emerson Campos   ³ Data ³ 19/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X32_MOTDES, na estrutura do      ³±±
±±³          ³ "Parâmetro 32- Tipos de Rescisão"                 	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fInsX32MotDes()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X14_CONTRB
If !fGpMotDesVld()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X32" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X320229") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X32"
	SR5->R5_CAMPO    	:= "X32_MOTDES"
	SR5->R5_ORDEM    	:= "29"
	SR5->R5_POSICAO  	:= "24"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 1
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "02"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 1
	SR5->R5_QUANTOS	  	:= 1
	SR5->R5_TITULO	  	:= "Mot.eSocial"
	SR5->R5_DESCRIC		:= "Motivo Desligamento eSocial"
	SR5->R5_PICTURE		:= "@!"
	SR5->R5_VALID		:= "Vazio() .OR. ValidRCC('S056',M->X32_MOTDES,1,1)"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= "S56"
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X32_MOTDES" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
	          //1.......10........20........30........40
	aHelpPor:={'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}
	
		      //1.......10........20........30........40
	aHelpEsp:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}

			   //1.......10........20........30........40
	aHelpIng:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}	
	PutSX1Help("P"+"X32_MOTDES",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fValdHelp ³ Autor ³Equipe RH			 	³ Data ³18/10/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valid Help item idenizacao em parametro 32       	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVldHelp(cInden)
Local aArea := GetArea()
Local cCodInd := ""
Local lRet	:= .T.

If cPaisLoc == "BRA"
	dbSelectArea("SRX")
	SRX->(dbSetOrder(2)) //RX_TIP+RX_COD
	If SRX->(dbSeek("32"))
		While SRX->(!Eof()) .And. SRX->RX_TIP == "32"
			If cInden <> "N" .And. cInden <> "S"
				Help(" ",1,"VALIDIND")
				Return (.F.)
			EndIf
		DbSkip()	
		EndDo		
	Endif
Endif

RestArea( aArea )

Return (lRet)       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fGpTipPonVld  ³ Autor ³ Antonio Carmo    ³ Data ³ 14/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X45_TIPPON, na estrutura do      ³±±
±±³          ³ "Parametro 45- Parametros RAIS"                     	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fGpTipPonVld()
Local lRet	:= .F.
//Verifica se a estrutura do SIGAGPE este atualizada na versao correta
dbSelectArea( "SR5" ) 
dbSetOrder( 1 )

//Procura pelo registro de controle do parametro 14
If SR5->( dbSeek( RhTamFilial(cFilial) + "X450000" ) )
	If 	( SR5->( dbSeek( RhTamFilial(cFilial) + "X450119" ) ) .And. AllTrim( SR5->R5_CAMPO ) == "X45_TIPPON"   )
		lRet	:= .T.
	EndIf
EndIf
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInsX45TipPon ³ Autor ³ Anotnio Carmo    ³ Data ³ 14/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar se existe o campo X45_TIPPON, na estrutura do      ³±±
±±³          ³ "Parâmetro 45- Parametros RAIS"                   	      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fInsX45TipPon()
Local lOk		:= .F.
Local aHelpPor	:= {}
Local aHelpIng	:= {}
Local aHelpEsp	:= {}
Local cExt		:= AllTrim(GetDBExtension())
Local cPath		:= ""

//Executa um backup do SIGAGPE, se ainda não foi aplicado o novo campo X45_TIPPON
If !fGpTipPonVld()
	#IFDEF TOP
		MsCopyFile("SIGAGPE", "SIGAGPEBKP")
		MsCopyFile(RetSqlName("SRX"),RetSqlName("SRX")+"BKP")	
	#ENDIF
EndIf

//-- Verifica se a estrutura para o grupo "X45" ainda nao foi modificada
If SR5->( !dbSeek(RhTamFilial(cFilial)+"X450119") )
	RecLock("SR5",.T.,.T.)
 	SR5->R5_ARQUIVO		:= "X45"
	SR5->R5_CAMPO    	:= "X45_TIPPON"
	SR5->R5_ORDEM    	:= "19"
	SR5->R5_POSICAO  	:= "16"
	SR5->R5_TIPO     	:= "C"
	SR5->R5_TAMANHO  	:= 2
	SR5->R5_DECIMAL  	:= 0
	SR5->R5_REG		  	:= "01"
	SR5->R5_DEONDE	  	:= "RX_TXT"
	SR5->R5_DE        	:= 59
	SR5->R5_QUANTOS	  	:= 2
	SR5->R5_TITULO	  	:= "Tipo Ponto"
	SR5->R5_DESCRIC		:= "Tipo Registro do Ponto"
	SR5->R5_PICTURE		:= "99"
	SR5->R5_VALID		:= "NaoVazio() .OR. Pertence('00|01|02|03|04|05|06')"
	SR5->R5_USADO		:= "X"
	SR5->R5_RELACAO		:= ""
	SR5->R5_F3			:= "PON"
	SR5->R5_NIVEL		:= "0"
	SR5->R5_RESERV  	:= ""
	SR5->R5_CHECK		:= ""
	SR5->R5_CHAVE		:= ""
 	MsUnlock()
 	lOk := .T.		
EndIf

If lOk
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//Atualiza Help do campo "X45_TIPPON" 
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	
	//Atualiza Help do campo 
				 //1.......10........20........30........40
	aAdd(aHelpPor,'Informar o Tipo do controle    ')
	aAdd(aHelpPor,'adotado para marcação do Ponto:')
	aAdd(aHelpPor,'00-Sem Informação (Somente para ') 
	aAdd(aHelpPor,'Empresas sem Vínculos); ')
	aAdd(aHelpPor,'01-Estabelecimento não adotou   ')
	aAdd(aHelpPor,'sistema de controle de ponto porque ')
	aAdd(aHelpPor,'em nenhum mês do ano-base possuía mais ')
	aAdd(aHelpPor,'de 10 trabalhadores celetistas ativos; ')
	aAdd(aHelpPor,'02-Estabelecimento adotou sistema ')
	aAdd(aHelpPor,'manual; ')
	aAdd(aHelpPor,'03-Estabelecimento adotou sistema ')
	aAdd(aHelpPor,'mecânico; ')
	aAdd(aHelpPor,'04-Estabelecimento adotou Sistema ') 
	aAdd(aHelpPor,'de Registro Eletrônico de Ponto ')
	aAdd(aHelpPor,'- SREP (Portaria 1.510/2009);  ')
	aAdd(aHelpPor,'05-Estabelecimento adotou sistema  ') 
	aAdd(aHelpPor,'não eletrônico alternativo previsto ') 
	aAdd(aHelpPor,'no art.1º da Portaria 373/2011; ')
	aAdd(aHelpPor,'06-Estabelecimento adotou sistema ') 
	aAdd(aHelpPor,'eletrônico alternativo previsto ')
	aAdd(aHelpPor,'na Portaria 373/2011; ')
	
	
	PutSX1Help("P"+"X45_TIPPON",aHelpPor,aHelpIng,aHelpEsp,.T.)
EndIf
Return lOk

/*                                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fX45TipPon ³ Autor ³ Mohanad Odeh         ³ Data ³ 08/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibir os codigos para escolher Tipo de Ponto Eletronico   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM520, GPEM530                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fX45TipPon()
Local cTitulo  		:= OemToAnsi(STR0054) // "Tipo de Ponto Eletronico"
Local MvPar    		:= &(ReadVar())
Local MvParDef 		:= "" 
Local MvStrRet		:= ""
Local lRet     		:= .T. 
Local l1Elem   		:= .F.  
Local nTipo			:= 0
Local aArea			:= GetArea()

Private aTipPon	:= {}

VAR_IXB := MvPar

aTipPon := {;                  
OemToAnsi(STR0047),; //"00 - Sem Informação (Somente para Empresas sem Vínculos)"
OemToAnsi(STR0048),; //"01 - Estabelecimento não adotou sistema de controle de ponto porque em nenhum mês do ano-base possuía mais de 10 trabalhadores celetistas ativos"
OemToAnsi(STR0049),; //"02 - Estabelecimento adotou sistema manual"
OemToAnsi(STR0050),; //"03 - Estabelecimento adotou sistema mecânico"
OemToAnsi(STR0051),; //"04 - Estabelecimento adotou Sistema de Registro Eletrônico de Ponto - SREP (Portaria 1.510/2009"
OemToAnsi(STR0052),; //"05 - Estabelecimento adotou sistema não eletrônico alternativo previsto no art.1º da Portaria 373/2011"
OemToAnsi(STR0053)} //"06 - Estabelecimento adotou sistema eletrônico alternativo previsto na Portaria 373/2011"

MvParDef := "00010203040506"

If f_Opcoes(@MvPar,cTitulo,aTipPon,MvParDef,,,l1Elem,2,1)
	For nTipo := 1 To Len(MvPar)
		If (SubStr(MvPar, nTipo, 1) # "*")
			MvStrRet += SubStr(mvpar, nTipo, 1)
		Else
			MvStrRet += Space(1)
		Endif
	Next nTipo
	VAR_IXB := AllTrim(MvStrRet)
EndIf

RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fX32Migra ºAutor  ³Claudinei Soares    º Data ³  23/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Migra os campos da SRX para nova estrutura com 2 registros  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fX32Migra()

Local aSrx			:= {}
Local aStru 		:= {}
Local cAliasSRX 	:= "SRX" 
Local cQuery 		:= ""
Local nTamFilial	:= TamSX3("RX_COD")[1]-9
Local cTxtReg1		:= ""
Local cTxtReg2		:= ""
Local lExInAs400    := .F.
Local lQueryOpened  := .F. 
Local nX           	:= 0

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se a Execucao eh no AS/400                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
    //-- Para Top com excecao de AS/400 abre como Query 
   	lExInAs400 := ExeInAs400()              
    If !lExInAs400
	    aStru := (cAliasSRX)->( dbStruct() )
	
		dbSelectArea( cAliasSRX )
		dbCloseArea()               
		cQuery := "SELECT RX_FILIAL, RX_TIP, RX_COD, RX_TXT, "
		cQuery += "R_E_C_N_O_ RECNO FROM "+  RetSqlName( "SRX" )
		cQuery += " WHERE RX_TIP = '32' "
		cQuery += " AND D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY RX_FILIAL,RX_TIP,RX_COD "
		cQuery := ChangeQuery( cQuery )
	  	lQueryOpened := MsOpenDbf( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAliasSRX, .T., .T. ) 
    Else
		//-- Para AS/400 abre como Codebase
		lQueryOpened  := .F.
    Endif                   
    
#ELSE
	lQueryOpened	:= .F. 
#ENDIF       

//-- se nao abriu a query ou se nao for Top abre como CodeBase
If !lQueryOpened 
	dbSelectArea(cAliasSRX)
	dbSetOrder(1)
	dbSeek(xfilial(cAliasSRX)+"32")
Endif

While (cAliasSRX)->( !Eof() .and. RX_TIP = "32")
    #IFDEF TOP
		If lQueryOpened  
	    	Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->( RECNO ), (cAliasSRX)->RX_FILIAL } ) 
	    Else
			Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )    	
	    Endif
	#ELSE
		Aadd( aSrx,{ (cAliasSRX)->RX_COD, (cAliasSRX)->RX_TXT, (cAliasSRX)->(RECNO()), (cAliasSRX)->RX_FILIAL } )
	#ENDIF		                               

	(cAliasSRX)->( dbSkip() )
Enddo

If ( lQueryOpened )
	dbSelectARea( cAliasSRX )
	dbCloseArea()
	dbSelectArea( "SRX" )
EndIf

If !Empty( aSrx )
	For nX := 1 To Len( aSrx )
		(cAliasSRX)->( dbGoto( aSrx[nX, 3] ) )
       	cTxtReg1 := Substr( aSrx[nX, 2], 1, 40 ) //DESCRI + INDENI + AVIPRE + 
       	//13RESC + FERPRO + FGTSMA + FGTSMR + FGTS40 + DSRMFE + DSRM13 + DSRMAP
       	cTxtReg1 += Str( Val( Substr( aSrx[nX, 2], 41, 5 ) ), 5, 2 ) 	// X14_FGTS
       	cTxtReg1 += Substr( aSrx[nX, 2], 46, 14 ) // RESCRA + AFASFG + CODAM + 
       	//ASSMED + PGTEXP + DESEXP + MTADIS + SDOSAL + NOMSAC + CODHOM

		If (cAliasSRX)->( Reclock( "SRX", .F. ) )
			(cAliasSRX)->RX_TXT := cTxtReg1
			(cAliasSRX)->RX_COD := Substr( aSrx[nX,1],1,2) + "1"
		   	(cAliasSRX)->( MsUnlock() )
   		EndIf

		cTxtReg2 := Substr( aSrx[nX, 2], 60, 1 ) // MOTDES
		If (cAliasSRX)->( Reclock( "SRX", .T. ) )
			(cAliasSRX)->RX_FILIAL 	:= aSrx[nX, 4]
			(cAliasSRX)->RX_TIP 	:= "32"
			(cAliasSRX)->RX_COD 	:= Substr( aSrx[nX,1],1,2) + "2"
			(cAliasSRX)->RX_TXT 	:= cTxtReg2
		   	(cAliasSRX)->( MsUnlock() )
   		EndIf
	Next nX	
Endif	                        

dbSelectArea( "SRX" )  
dbSetOrder( 1 )

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  fSRXVerif ºAutor  ³Renan Borges    º Data ³  23/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se houve migração dos campos da SRX para nova estruº±±
±±º          ³tura com 2 registros.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function fSRXVerif()
Local lRet := .T.
Local cAliasSRX := "SRX"
Local aArea:= GetArea()

dbSelectArea( "SRX" )
DbSetOrder(1)

lRet := If( dbSeek(xfilial(cAliasSRX)+"32") .AND. (Len(Alltrim(SRX->RX_COD)) == 2), .F. , .T. )

RestArea(aArea)
Return (lRet)

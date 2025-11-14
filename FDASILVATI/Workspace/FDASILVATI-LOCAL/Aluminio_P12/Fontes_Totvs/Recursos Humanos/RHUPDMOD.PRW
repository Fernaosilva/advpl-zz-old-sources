#include "rwmake.ch"
#include "protheus.ch"
#include "RHUPDMOD.ch"
#include "Fileio.ch"
   
/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHUPDMOD  ³Autor³Igor Franzoi             ³ Data ³23/01/09  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina para Update dos Dicionarios							³
³	       ³Este Update deve ser Executado atraves do REMOTE            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Generico                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³Data      ³FNC 	    ³Motivo da Alteracao                ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Igor Franzoi| 23/01/09 ³           ³Criacao							³
³Igor Franzoi| 06/02/09 ³           ³Inserida funcao para atu. do GPE	³
³Valdeci Lira| 28/05/09 ³013061/2009³Alteracao para chamada de atu. SX5 ³
³Tatiane V.M.| 24/08/09 ³020976/2009³Tratamento do tamanho do campo     ³
³            |          ³           ³Filial - gestao corporativa.       ³
³Marcelo     | 16/09/09 ³018061/2009³Ajuste para exibir no LOG o nome da³
³            |          ³           ³tabela atualizada no arquivo SX2.  ³
³Reginaldo   | 25/09/09 ³018061/2009³FUNÇÃO CMPAtuSX9                   |
³Alceu P.    | 06/10/09 ³024396/2009³Criada funcao que inclui registros ³
³			 ³			³			³no arquivo SXA.                    ³
³Marcelo     | 21/10/09 ³019350/2009³Ajuste para exibir no LOG do SX1   ³
³            |          ³           ³quando nao houver atualizacao.     ³
³Allyson M.  | 05/11/09 ³026634/2009³Ajustes nos dicionarios SX2 e SX3  ³
³            |          ³           ³p/ Protheus 10 Start..             ³
³Mauricio MR | 16/11/09 ³025611/2009³Por padrao assume-se o modo de aber³
³            |          ³           ³tura dos arquivos baseado no SRA.  ³
³            |          ³           ³Foi criada uma alternativa para as-³
³            |          ³           ³sumir o modo definido no aSX2.     ³
³Marcelo     | 17/11/09 ³026439/2009³Ajuste p/exibir informacao nos LOGS³
³            |          ³           ³qdo. atualizacao ja constar no dic.³
³Luciana     | 15/12/09 ³026869/2009³Tratamento para verificar a        ³
³            |          ³           ³existencia do RS_SALREAL e ajuste  ³
³            |          ³           ³na rotina para buscar o saldo do   ³
³            |          ³           ³mes anterior e atualiza-lo no      ³
³            |          ³           ³mes da atualizacao de saldo.       ³
³Renata      ³ 22/01/09 ³023337/2019³Incluido msg para atualizacao do   ³
³            ³          ³           |SIGAGPE e SRX						³
³Mauricio MR | 27/01/10 ³029370/2009³Incluida opcao de alteracao de para³
³            |          ³           ³metro no SX6.						³
³Allyson M.  | 10/02/10 ³029617/2009³Ajuste na execucao do update do    ³
³            |          ³           ³P10 Express.						³
³Allyson M.  | 11/02/10 ³000781/2010³Inserida funcao para atualizacao do³
³            |          ³           ³SIGATRM.							³
³Allyson M.  | 22/04/10 ³008699/2010³Adicionada funcoes de ajuste de SXs³
³Allyson M.  | 12/05/10 ³009670/2010³ADicionada funcao para atualizacao ³
³            |          ³           ³do SIGACSA.			            |
|Bianca CL.	 | 14/05/10 |008711/2010|Garantir que variável lGrvMod deve |
|			 |			|			|ser .T. quando o módulo a ser 		|
|			 |			|			|atualizado for o SIGAPON			³
³Allyson M.  | 30/08/10 ³018051/2010³Alteracao em CMPProc para executar ³
³            |          ³           ³funcao de atualizacao da tabela    |
³            |          ³           ³RFD se for selecionado updates da  |
³            |          ³           ³Portaria 1.510/2009.				|
|Christiane V| 01/10/10 |017741/2010|Alterada a função CMPAtuSX1 para   |
|            |          |           |permitir a alteração dos perguntes,|
|            |          |           |ao invés de apenas inclusão.       |
|Emerson Cam.| 09/11/10 |025477/2010|Ajuste para nova interface 11.     |
|            |          |           |Projeto versão 11.5                |
³Erika K.    | 13/12/10 ³022250/2010³Alteracao em CMPAtuSXB para permi- ³
³            |          ³           ³tir alteracao nas consultas padrao.|
³Erika K.    | 17/12/10 ³           ³Ajuste para rodar enchoice nas te- ³
³            |          ³           ³las de apresentacao do update.     |
³Allyson M.  | 12/01/11 ³000760/2011³Adicionada funcao para atualizacao ³
³            |          ³           ³do SIGAAPD.			            |
³Alessandro  ³ 20/01/11 ³019575/2010³Alteracao no dbseek da funcao		³
³Santos      ³          ³           ³CMPAtuSX3 para tratar o campo com	³
³            ³          ³           ³tamanho fixo de 10 car. para o nome³
³Allyson M.  | 09/02/11 ³002814/2011³Ajuste no dbSeek da tabela SX1, que³
³            |          ³           ³nao considerava os espacos vazios. |
³Eduardo M.  |24/02/11  ³004385/2011³Ajuste para considerar alteracao no|
³            |          ³           ³arquivo SXA.                       |
³Alex Fagunde| 21/03/11 ³006854/2011³Considerar o Grupo de Perguntas    |
³            |          ³           ³com seu tamanho, Rotina: CMPAtuSxb |
³Tiago Malta ³10/06/11  ³013091/2011³Ajustes de tela para a versao 11.5.³
³Andreia     ³13/07/11  ³SDEVCA/2011³Ajuste na funçao CMPAtuSX2() para  ³
³            |          ³           ³gravar "E" nos campos "X2_MODOUN", ³
³            |          ³           ³"X2_MODOEMP" quando não forem passa³
³            |          ³           ³dos os elementos 13 e 14 do array  |
³Allyson M.  | 09/08/11 ³019717/2011³Ajuste p/ atualizacao 12 do SIGAPON|
³            |          ³           ³efetuar limpeza do dicionario.     |
³Aldo Marini ³ 18/08/11 ³020300/2011³Alteracao da chamada da funcao de  ³
³            ³          ³TDMPP3     ³nome fDicAtuRFH() do item 13 para  ³
³            ³          ³           ³18 e antes das criacao dos campos  ³
³Kelly Soares³ 08/09/11 ³020964/2011³Ajuste na mensagem de atualizacao  ³
³            ³          ³TDNNJ6     ³para arrays vazios, quando usada   ³
³            ³          ³           ³apenas a funcao CMPUpdField        ³
³Glaucia M.  ³30/09/11  ³022928/2011³E remoção da função UPDP10START e  ³
³            ³          ³TDQA20     ³tratamentos da mesma.              ³
³Gustavo M.  ³24/11/11  ³029157/2011³Adicao das funcoes LoadListAt e    ³
³            ³          ³TDZHDR     ³LoadUpdAt para update do SIGAAPT   ³
³Leandro Dr. ³29/11/11  ³032390/2011|Adicao das funcoes LoadListAt e    ³
³            ³          ³TECDEL     ³LoadUpdAt para update do SIGATCF   ³
³Luis Ricardo³01/12/2011³030433/2011³Replica fonte alterado Mauricio T. ³
³Cinalli     ³			³			³Ajuste para a migracao das informa-³
³			 ³			³			³coes dos Planos de Saude.          ³
³			 ³			³			³Gravacao da data de migracao dos da³
³			 ³			³			³dos.                               ³
³			 ³			³			³									³
³Mauricio MR ³18/04/12  ³010104/2012|Ajuste para tratar compartilhamento³
³            ³          ³TEVYK9     ³de tabelas antigas.				³
³            ³          ³           ³Retiramos o uso do lGrvMod. Para   ³
³            ³          ³           ³compartilhamento de filial diferen-³
³            ³          ³           ³te do SRA, devera ser especificado ³
³            ³          ³           ³pelo elemento do aSX2 (el.8)       ³
³Mauricio MR ³24/04/12  ³010633/2012|Ajuste para tratar compartilhamento³
³            ³          ³TEWU76     ³de tabelas  antigas.				³
³            ³          ³           ³Referenciado corretamente os elemen³
³            ³          ³           ³tos.								³
³HUB-MEX	 ³21/05/12  ³TEPBR4		|Ajustes HUBMEX: Incluida nova opcao³
³(/R.Berti)  ³          ³           ³SIGAGPE-MEX (novo fonte UPDGPEMEX).³
³Allyson M.  ³ 26/06/12 ³015941/2012³Ajuste para a migracao das informa-³
³            ³          ³     TFFJH7³coes do parametro 14.          	³
³Allyson M.  ³ 31/01/13 ³TGLLT4     ³Ajuste nas mensagens da atualizacao³
³            ³          ³           ³187, do parametro 14, p/ facilitar	³
³            ³          ³           ³o entendimento.					³
³Allyson M.  ³ 10/05/13 ³     THCHF1³Ajuste na validacao de atualizacoes³
³            ³          ³           ³marcadas, p/ verificar o modulo. 	³
³Glaucia M.  ³ 19/06/13 ³012005/2013³Inclusao dos campos X9_VINFIL e    ³
³            ³          ³THFBY2     ³X9_CHVFOR no array aSX9Estr, e .   ³
³            ³          ³           ³X2_SYSOBJ,X2_USROBJ,X2_POSLGT no   ³
³            ³          ³           ³array aSX2Estr.                    ³
³Glaucia M.  ³ 01/08/13 ³012005/2013³Ajuste para nao duplicar registros ³
³            ³          ³THFBY2     ³de gatilhos.                       ³
³Emerson Camp³16/08/2013³011748/2013³Incuir novo campo do parâmetro 14  ³
³            ³          ³THFBX6     ³Encargos Empresa para contemplar o ³
³            ³          ³           ³detalhamento do regime de o        ³
³            ³          ³           ³tributaçã SIMPLES quando estefor   ³
³            ³          ³           ³adotado pela empresa.              ³
³Gustavo M.  |28/05/2013|			|Ajuste para permitir mais de um int|
|			 |		    |	  THPVQM|pre-assinalado.		 			|
³Emerson Camp³23/09/2013³024156/2013³Incuir novo campo do parâmetro 32  ³
³            ³          ³THUVSP     ³Tipos de rescisão para inserir os  ³
³            ³          ³           ³motivos de desligamento que serão  ³
³            ³          ³           ³utilizados no eSocial.             ³
³Glaucia M.  ³13/11/2013³026967/2013³eSocial-para execucao exclusiva do ³
³            ³          ³     THXVFG³item 218 do compatibilizador GPE.  ³
³Emerson Camp³13/12/2013³030986/2013³Chamada das funções para Ajuste na ³
³            ³          ³TIBOYU     ³fase 2 para inserção, remoção,     ³
³            ³          ³           ³De/Para e alteração de descrição em³
³            ³          ³           ³Rubricas, mot de desligamento e    ³ 
³            ³          ³           ³motivo de afastamento.             ³
³Emerson Camp³18/12/2013³032666/2013³Limpeza da variavel cTexto a cada  ³
³            ³          ³     TICSRH³laço do FOR e acompanhando o tama- ³
³            ³          ³           ³nho dela a cada final de laço a fim³
³            ³          ³           ³de não permitir mais que 1.000.000 ³
³            ³          ³           ³de bytes nesta variavel.           ³
³            ³          ³           ³Executado a opção de gerar o log em³
³            ³          ³           ³arquivo texto que será salvo na    ³
³            ³          ³           ³raiz do servidor e esta conterá    ³
³            ³          ³           ³o conteudo mesmo que cTexto seja   ³
³            ³          ³           ³truncada devido a limitação de     ³
³            ³          ³           ³1.000.000 de bytes.                ³
³            ³          ³           ³Alterado a chamada de função       ³
³            ³          ³           ³__SetX31Mode(.F.) na função        ³
³            ³          ³           ³CMPUpdField de fora do laço FOR p/ ³
³            ³          ³           ³dentro pois a quantidade de msg    ³
³            ³          ³           ³produzidas gerava o erro LOG por   ³
³            ³          ³           ³String Size Overflow na X31MESSAGE ³
³Emerson Camp³02/01/2014³031829/2013³Imlementacao da funcao updMotEstab ³
³            ³          ³     TIC261³para ajustar a tabela S053         ³
³Alessandro S³06/01/2014³013941/2013³Imlementacao da funcao fGPM17SRA   ³
³            ³          ³     THFBYU³para ajustar a tabela S054         ³
³Alessandro S³10/01/2014³031053/2013³Adicionado chamada da funcao       ³
³            ³          ³     TIBPSG³fUpdSRAv11 - Fase 2 eSocial.       ³
³Emerson Camp³13/01/2014³000803/2014³Criano nova categoriA S049 - Catego³
³            ³          ³     TIFBL9³ria de trabalhadores na fase 2     ³
³Alessandro S³03/02/2014³00034847/13³Alterar a tela com nova estrategia ³
³            ³          ³     TIEFTY³aplicacao de pacote esocial.       ³
³Glaucia M.  ³04/02/2014³00034847/13³eSocial - alteracao de tabelas     ³
³            ³          ³     TIEFTY³manutencao ja na fase1.            ³
³Glaucia M.  ³17/02/2014³00004960/14³eSocial - Ajustes na Fase 1.1      ³
³            ³          ³     TIIL14³quanto a conversao de dados SRA,   ³
³            ³          ³           ³Remocao fGPM17SRA                  ³
³Glaucia M.  ³06/03/2014³00006778/14³eSocial - Ajustes na Fase 1.1      ³
³            ³          ³     TIKVGU³quanto inicializacao de variavel   ³
³            ³          ³           ³qdo o Cliente nao possui os pre-re-³
³            ³          ³           ³quisitos necessários para execucao ³
³            ³          ³           ³do compatibilizador.               ³ 
³Mariana M.  ³11/03/2014³00006840/14³Ajuste na tela para nao aumentar a ³
³            ³          ³     TIKXIQ³tela na descrição do item do compa-³
³            ³          ³           ³tibilizador                        ³
³Allyson M.  |24/03/2014|	  TIHA39|Ajuste p/ tratamento do upd 243 do |
|			 |		    |           |SIGAGPE, referente tabela 37 (SX5).|   
³Mariana M.  ³16/06/14³TII100  		³Adequação eSocial para base Gestão ³
|			 |		    |           |Publica                            ³
³Claudinei S.³03/10/2014³     TPRLZ6³Ajuste na CMPProc() para que caso  ³
|			 |		    |           |seja selecionado o upd 254, execute³
|			 |		    |           |tambem os updates 206 e 222.       ³
³Claudinei S.³28/10/2014³     TQVK57³Movido da fLoadCtry() para a funcao³
|			 |		    |           |principal (RHUPDMOD) o RpcClearEnv ³
|			 |		    |           |LIB atual passou a gerar error.log ³  
³Marcia Moura³29/10/14  ³TQUXJL	    ³Compatibilizador Unico do eSocial  ³
³Mariana M.	 ³06/11/2014³     TQZNWM³Ajuste CMPProc() para que não gere ³
|			 |		    |           |error.log ao executar opçoes de ou-³
|			 |		    |           |tros modulos que não sejam SIGAGPE ³
³Marcia Moura|11/06/2015³     TRVNM7³Compatibilizado unico - esocial  2.0³
³Christiane V³27/05/2015³     TII100³Adapatacao eSocial leiaute 2.1 GSP ³
³Christiane V³23/11/2015³     TTWSFZ³Retirada a valid do campo R8_EMPPG ³
³            ³          ³           ³p/a execução do compatib.do eSocial³
³Claudinei S.³14/01/2016³     TTXJGG³Ajuste na CMPProc() para que caso  ³
|			 |		    |           |seja selecionado o upd 305, execute³
|			 |		    |           |tambem o update 300.               ³
|Mariana M.  |10/05/2016|	  TURFB4|313 - Criação de compatibilizador  ³
|			 |			|			|p/ adequar a tabela SR0 antes de   ³
|			 |			|			|migrar para o release 11.8			³   
³Marcia Moura|11/05/2016³    TUYNYQ ³Adap para carga inicial 1005 a 1080³
³Marcia Moura|24/11/2017³MRH-2369 ³Adaptacoes Audesp                     ³
±±³Marcia Moura³24/11/2016³MRH-19        ³Inclusao dos controles para  Audesp      ±±
±±³Eduardo Vicent.³03/04/2017³ MRH-8170³ Saneamento eSocial para versao 2.2		  ³±±
±±³Marcia Moura |13/06/2017| DRHESOCP-413  correcao da descricao dos afastamentos  ³±±
±±³Marcia Moura ³23/06/2017³ DRHESOCP-386  ³Correcao da tabela de desligamentos    ³±±
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Main Function RHUPDMOD()

Local cMsg := ""

Private nMod := 0

Private cPais		:= ""
Private cModulo 	:= ""
Private cTitTop 	:= OemToAnsi(STR0001)	//"Atualização de Dados"
Private cUpdField   := ""
Private aLista  	:= {}

Private aSiXCpos 	:= {}
Private aSiXEstr	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Private aSX1Cpos 	:= {}
Private aSX1Estr	:= {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
Private aSX2Cpos 	:= {}
Private aSX2Estr	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
Private aSX3Cpos 	:= {}
Private aSX3Estr	:= {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
Private aSX5Cpos 	:= {}
Private aSX5Estr	:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Private aSX6Cpos 	:= {}
Private aSX6Estr	:= {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","lAtualiza"}
//---  lAtualiza -> .T. Inclui um novo parametro (se não existir) ou Altera todas as informacoes se exisitir o parametro
//---               .F. Inclui o parametro somente se não existir (padrao)
//---               A funcao compatibilizadora procura pelo rotulo 'lAtualiza'  no array aSX6ESTR e verifica se a posicao
//---               correspondente no array aSX6Cpos possui o conteudo '__lAtualiza'. Nessas condicoes o parametro
//---               será adicionado se não existir e, se existir, todas as informacoes do mesmo serao substituidas
//---               pelas informadas em aSX6Cpos.
//---               No procedimento padrao, o parametro eh adicionado no caso de nao existir. Nao ha possibilidade de
//---               alterar as informacoes do parametro e, portanto, o elemento __lAtualiza em aSx6Cpos eh opcional.
Private aSX7Cpos 	:= {}
Private aSX7Estr	:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Private aSX9Cpos 	:= {}
Private aSX9Estr	:= {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}
Private aSXACpos 	:= {}
Private aSXAEstr	:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Private aSXBCpos 	:= {}
Private aSXBEstr	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Private aUpdDados	:= {}

Private aSX3Upds	:= {}  //Criada para exibir os campos atualizados no Log
Private lUpdSX5		:= .F. //Criada para controlar atualizacoes no SX5
Private lAtuSxa		:= .F. //Criada para controlar atualizacoes no SXA
Private cArqEmp 	:= "SigaMat.Emp"
Private aOpt	 	:= {9,.F.}
Private nPosSXG		:= Ascan(aSX3Estr,{|x| x == "X3_GRPSXG"})
Private nPosTam		:= Ascan(aSX3Estr,{|x| x == "X3_TAMANHO"}) 
nModulo	:= 09

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set DELETED On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

fLoadCtry( @cPais )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0022) )	//"Atencao !"
	Return( Nil )
Else

	If MsgYesNo(OemToAnsi(STR0004) +;	//"Deseja efetuar a atualização do Dicionario v."
				OemToAnsi(STR0005) +;					//"?  Esta rotina deve ser utilizada em Modo Exclusivo!!!  "
				OemToAnsi(STR0006), OemToAnsi(STR0022))	//"Faça backup dos Dicionários e da Base de Dados antes do processamento para eventuais falhas de atualização!"###"Atencao !"

		//Se ok, abre a tela para selecao dos updates
		If ( fComboBox(@nMod) )
			//Carrega o array para atualizacoes

			//Exemplo do aLista:
			//              Marca - Opcao - Descricao - Disponibilizado - Atualizado
			//Aadd(aLista, { .F.,   "01"  , "TESTE"   , Ctod("//"),     Ctod("//") })
			If ( fLoadList( nMod, 1 ) )
				//Carrega o Log se existir
				fLogUpdate( aLista, 2 )
				fRecUpdate()
			Else
				MsgInfo( OemToAnsi(STR0021), OemToAnsi(STR0022) ) //"Não existem atualizaçãoes disponíveis"	/"Atenção"
			EndIf
		EndIf
	EndIf

EndIf
RpcClearEnv()
Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fComboBox ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fComboBox( nChoice )

Local lRet 		:= .F.

Local cOrd 		:= "1"

Local aModulo 	:= {}

Local oDlg		:= Nil
Local oCombo	:= Nil
Local oBtnOk	:= Nil
Local oBtnCl	:= Nil
Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local cTexto
Local oDlg2
Local oMemo
nChoice 		:= 1

//Monta array com os modulos
fModulos( @aModulo )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize	:= MsAdvSize()

DEFINE MSDIALOG oDlg FROM 0,0 TO 120,440 PIXEL TITLE OemToAnsi(STR0007) //"Módulos"
bSet15 := {|| lRet := .T., oDlg:End()}
bSet24 := {|| oDlg:End()}

@ 25,5 COMBOBOX oCombo VAR cOrd ITEMS aModulo SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

oCombo:bChange := {|| nChoice := oCombo:nAt }
oDlg:lEscClose := .F.

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED

Return ( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadList ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega os Arrays conforme a Solicitacao do Usuario para 	³
³		   ³cada Módulo													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadList													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadList( nMod, nOption, cAtu )

Local lRet := .F.

DEFAULT nMod 	:= 0
DEFAULT nOption := 0
DEFAULT cAtu 	:= ""

//Atencao - As opcoes devem ser carregadas no Array aLista
//Pode ser passado por referencia ou nao, pois o Array e Private
If ( nOption == 1 )

	Do Case
		//SIGAORG
		Case( nMod == 1 )
			cModulo := "SIGAORG"
			//Carrega as atualizacoes a serem feitas
			//Todas as atualizacoes devem ser feitas usando esta funcao
			LoadListOrg()
		//SIGAAPD
		Case( nMod == 2 )
			cModulo := "SIGAAPD"
			LoadListApd()
		//SIGACSA
		Case( nMod == 3 )
			cModulo := "SIGACSA"
			LoadListCsa()
		//SIGAGPE
		Case( nMod == 4 )
			cModulo := "SIGAGPE"
			LoadListGpe()
		//SIGAPON
		Case( nMod == 5 )
			cModulo := "SIGAPON"
			LoadListPon()
		//SIGARSP
		Case( nMod == 6 )
			cModulo := "SIGARSP"
			LoadListRsp()
		//SIGATRM
		Case( nMod == 7 )
			cModulo := "SIGATRM"
			LoadListTrm()
		//SIGAAPT
		Case( nMod == 8 )
			cModulo := "SIGAAPT"
	        LoadListAt()
		//SIGATCF
		Case( nMod == 9 )
			cModulo := "SIGATCF"
			LoadListTCF()
		//HUB MEX
		Case( nMod == 10 ) .And. cPais == "MEX"
			cModulo := "SIGAGPE-MEX"
			LdLtGPEMEX()

	EndCase

	If ( !Empty(aLista) )
		lRet := .T.
	EndIf

ElseIf ( nOption == 2 )

	Do Case
		//SIGAORG
		Case( nMod == 1 )
			cModulo := "SIGAORG"
			//Carrega as atualizacoes a serem feitas
			//Todas as atualizacoes devem ser feitas usando esta funcao
			LoadUpdOrg( cAtu )
		//SIGAAPD
		Case( nMod == 2 )
			cModulo := "SIGAAPD"
			LoadUpdApd( cAtu )
		//SIGACSA
		Case( nMod == 3 )
			cModulo := "SIGACSA"
			LoadUpdCsa( cAtu )
		//SIGAGPE
		Case( nMod == 4 )
			cModulo := "SIGAGPE"
			lRet := LoadUpdGpe( cAtu )
			If !(lRet == NIL) .and. !lRet
				Return( lRet )
			EndIf
		//SIGAPON
		Case( nMod == 5 )
			cModulo := "SIGAPON"
			LoadUpdPon( cAtu )
		//SIGARSP
		Case( nMod == 6 )
			cModulo := "SIGARSP"
			LoadUpdRsp( cAtu )
		//SIGATRM
		Case( nMod == 7 )
			cModulo := "SIGATRM"
			LoadUpdTrm( cAtu )
		//SIGAAPT
		Case( nMod == 8 )
			cModulo := "SIGAAPT"
   			LoadUpdAt( cAtu )
		//SIGATCF
		Case( nMod == 9 )
			cModulo := "SIGATCF"
			LoadUpdTCF( cAtu )
		//HUB MEX
		Case( nMod == 10 ) .And. cPais == "MEX"
			cModulo := "SIGAGPE-MEX"
			LdUpGPEMEX( cAtu )

	EndCase

	lRet := .T.

EndIf

Return (lRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fModulos  ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fModulos( aMod )

aAdd( aMod, "SIGAORG - " + OemToAnsi(STR0008) )		//"Arquitetura Organizacional"
aAdd( aMod, "SIGAAPD - " + OemToAnsi(STR0009) )		//"Avaliação e Pesquisa de Desempenho"
aAdd( aMod, "SIGACSA - " + OemToAnsi(STR0010) )		//"Cargos e Salários"
aAdd( aMod, "SIGAGPE - " + OemToAnsi(STR0011) )		//"Gestão de Pessoal"
aAdd( aMod, "SIGAPON - " + OemToAnsi(STR0012) )		//"Ponto Eletrônico"
aAdd( aMod, "SIGARSP - " + OemToAnsi(STR0013) )		//"Recrutamento e Seleção de Pessoal"
aAdd( aMod, "SIGATRM - " + OemToAnsi(STR0014) )		//"Treinamento"
aAdd( aMod, "SIGAAPT - " + OemToAnsi(STR0055) )		//"Acompanhamento de Processos Trabalhistas"
aAdd( aMod, "SIGATCF - " + OemToAnsi(STR0060) )		//"Terminal de Consulta do Funcionário"
If cPais == "MEX"
	aAdd( aMod, "SIGAGPE-MEX  - " + OemToAnsi(STR0062)) //"Gestão de Pessoal - Mexico"
EndIf

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fRecUpdate   ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fRecUpdate()

Local nOpcA
Local aButtons	    := {}
Local aAdvSize      := {}
Local aObjCoords    := {}
Local aInfoAdvSize  := {}
Local aObjSize      := {}
Local bSet15
Local bSet24
Local lVolta, lOk := .F.

Private oDlg, oDlg2, oList, cVarQ
Private oOk := 	LoadBitmap( GetResources(), "LBOK")
Private oNo := 	LoadBitmap( GetResources(), "LBNO")

//-Monta o Markbrowse
Setapilha()

DEFINE WINDOW oMainWnd FROM 0,0 TO 10,10 TITLE OemToAnsi(STR0031) //Descrição

aAdvSize	:= MsAdvSize(,.T.,500)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T.,.T.} )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

Define MsDialog oDlg Title cTitTop +" - "+ cModulo From aAdvSize[7],000 To aAdvSize[6],aAdvSize[5] Style 128 Pixel OF oMainWnd PIXEL//-Style 128 -> Desabilita o X Superior Direito da Tecla
oDlg:lMaximized := .T.
oDlg:lEscClose := .F.

bOk := {|| nOpcA := 1 , {ProcGpe({|| CMPProc()}, OemToAnsi(STR0017), OemToAnsi(STR0018), .F.), oDlg:End()} }	//"Processando"###"Aguarde, processando preparação dos arquivos"
bSet15 := {|| lLoop:=lVolta,lOk:=Eval(bOk)}

bCancel := {|| nOpcA := 0 , oDlg:End() }
bSet24 := {|| lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.) }

SetKEY(15,bSet15)
SetKEY(24,bSet24)

@ aObjSize[1][1],aObjSize[1][2] ListBox oList Var cVarQ Fields ;
			Header "",OemToAnsi(STR0032),;
					  OemToAnsi(STR0031),;
					  OemToAnsi(STR0033),;
					  OemToAnsi(STR0034) ;	//"Ordem"/"Descrição"/"Disponibilizado"/"Atualizado"
			ColSizes 20,30,100,40,40 Size aObjSize[1][3],aObjSize[1][4] Of oDlg Pixel
oList:SetArray(aLista)
oList:bLDblClick := { || (aLista[oList:nAt,01] := !aLista[oList:nAt,01]) }
oList:bLine := { || {Iif(aLista[oList:nAt,01],oOk,oNo), aLista[oList:nAt,02], aLista[oList:nAt,03], aLista[oList:nAt,04], aLista[oList:nAt,05] } }

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED
Setapilha()

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChoicBar   ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao parecida com a EnchoiceBar, porem pra rodar via Remote ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChoicBar(oDlg,bOk,bCancel,nOpcX)

Local oBar,bSet15,bSet24,oBtOk,oBtCan,oBtAb
Local lOk := lVolta := .F.
Local dData   := Ctod('  /  /  ')
Local nHoras  := 0
Local cEvento := Space(03)

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
//DEFINE BUTTON RESOURCE 'S4WB005N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Recortar'
//DEFINE BUTTON RESOURCE 'S4WB006N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Copiar'
//DEFINE BUTTON RESOURCE 'S4WB007N'  OF oBar       ACTION NaoDisp() 	TOOLTIP 'Colar'
//DEFINE BUTTON RESOURCE 'S4WB016N'  OF oBar GROUP ACTION HelProg()	TOOLTIP 'Help de Programa...'
oBar:nGroups += 3
DEFINE BUTTON oBtOk RESOURCE OemToAnsi(STR0015)  OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP OemToAnsi(STR0015) + ' - <Ctrl-O>'
SetKEY(15,oBtOk:bAction)
DEFINE BUTTON oBtCan RESOURCE "CANCEL"  OF oBar ACTION ( lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP OemToAnsi(STR0016) + ' - <Ctrl-X>'
SetKEY(24,oBtCan:bAction)
oBar:bRClicked := { || AllwaysTrue() }

Return Nil

Static Function ButtonOff(bSet15,bSet24,lOk)

DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPProc  ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc()

Local aTabSal		:= {}
Local cFile    		:= ""
Local cMask    		:= STR0024	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno   		:= 0
Local cCOdEmp		:= "!!"
Local nX			:= 0
Local nY			:= 0
Local nMyAt			:= 0
Local nCnt			:= 0
Local nPos			:= 0
Local lGrvRCC		:= .F.
Local lAtuRB6		:= .F.
Local lAtuSrx		:= .F.
Local lAtuPlanSaude := .F.
Local lAtuX14		:= .F.
Local lAtuPreAs		:= .F.
Local lAtuEfdX14	:= .F.
Local lAtuTab37		:= .F.
Local lAtuX32		:= .F.
Local lAtu313		:= .F.
Local lUpdDirf		:= !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "06" } ) )
Local lUpdPort		:= !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "03" .Or. x[1] == .T. .And. x[2] == "04" } ) )
Local lUpdRFH		:= !Empty( Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "13"} ) )
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjCoords  	:= {}
Local aObjSize    	:= {}
Local lVolta, lOk 	:= .F.
Local lNaoExecut	:= .F.	//trava eSocial, execucao apenas do compatibilizador 218
Local lNaoReqSoc	:= .F.	//trava eSocial, verificacao pre-requisito eSocial - compatibilizador 218
Local aAplicSoc		:= {.F.,9}
Local aREQeSocia	:= {}	//Array que contera os campos pre-requisitos eSocial
Local lUPeSocial	:= !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. (x[2] == "218" .OR. x[2] == "263" .OR. x[2] == "287")} ) )
Local lUpdUnico	    := !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. (x[2] == "263" .OR. x[2] == "287")} ) )
Local cTitulo		:= ""
Local cMsgSRX		:= ""
Local cVrsEsoc		:= ""
Local lAudesp := .F. // gerar audesp

Local nTamArq		:= 0
Local nPos206		:= 0
Local nPos222       := 0
Local nPos254       := 0
Local cPath			:= GetPvProfString( GetEnvServer() , "RootPath" , "" , GetAdv97() )
Local cLogDir 		:= "LOG_COMPAT\"
Local cArquivo		:= "LogCompatibilizador.txt" 
Local lLim			:= .F.

Local x				:= 0
Local aEfd 			:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )	//Statics com carga devido ao acesso via outros modulos destas variaveis
Local lGestPubl 	:= If(SuperGetMv( "MV_GSPUBL",, "1" ) == "2",.T.,.F.) // Gestao Publica 1=Nao; 2=Sim
Local lMVEFD 		:= SUPERGETMV("MV_EFD",.F.,.F.)  // parametro criado para empresas de teste

Private cTexto		:= ""
Private cTxt		:= ""
Private aUPDEmp		:= {}
Private aMsgErr	 	:= {}

Private aArqUpd		:= {}
Private aIndices	:= {}

Private nUpdX14		:= 0

//--Carrega array com as Empresas do SIGAMAT
dbSelectArea("SM0")
dbGoTop()

RpcClearEnv()
OpenSm0Excl()
While ! Eof()
	If cCodEmp # SM0->M0_CODIGO
		cCodEmp := SM0->M0_CODIGO

		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			If Aviso(OemToAnsi(STR0022), ;										//"Atenção !"
					OemToAnsi(STR0025+cCodEmp+chr(13)+chr(10)+aMsgErr[1][2]), ;	//"Não foram encontrados os dicionários da Empresa : "
					{OemToAnsi(STR0015), OemToAnsi(STR0016)},3) == 2			//"OK"###"Cancelar"

				Return
			Else
				cTexto += Replicate("-",128) + CHR(13)+CHR(10)
				cTexto += OemToAnsi(STR0026) + SM0->M0_CODIGO	//"Empresa : "
				cTexto += OemToAnsi(STR0027) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "
				cTexto += OemToAnsi(STR0028) + CHR(13)+CHR(10)	//"Não Atualizado."

				SM0->(dbSkip())
				Loop
			Endif
			aMsgErr	 := {}
			aAdd(aUPDEmp,{SM0->M0_CODIGO,FWGETCODFILIAL})

			RpcSetType(3) //3=Nao consome licenca de uso
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif

		//--Verifica a Abertura dos dicionarios exclusivo
		aAdd(aUPDEmp,{SM0->M0_CODIGO,FWGETCODFILIAL,SM0->(Recno())})

	Endif
	SM0->(dbSkip())
Enddo

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aUPDEmp)

	GPIncProc(OemToAnsi(STR0029)+OemToAnsi(STR0030)+"["+StrZero(nX,3)+"]")	//"Atualizando estruturas."/"Aguarde..."

	dbSelectArea("SM0")
	dbGoTo(aUPDEmp[nX,3])

	RpcSetType(3) //3=Nao consome licenca de uso
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)

	cTexto += 	Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += 	OemToAnsi(STR0026) + SM0->M0_CODIGO + ;		//"Empresa : "
				OemToAnsi(STR0027) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "

	// Ajustar dicionarios caso seja selecionado atualizacao do fechamento da RFH p/ SIGAPON
	If ( lUpdRFH .and. cPais == "BRA" .and. nMod == 5 )
		fDicAtuRFH()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o update 258 - CNIS for marcado, executar tambem os updates 206 e 222.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nMod == 4
		If cPais == "BRA" .and. !lGestPubl
			nPos254:= Ascan( aLista, {|x| x[2] == "254" } )
			If aLista[nPos254,01]
				nPos222:= Ascan( aLista, {|x| x[2] == "222" } )	
				nPos206:= Ascan( aLista, {|x| x[2] == "206" } )
				aLista[nPos206,01] := .T.
				aLista[nPos222,01] := .T.
			Endif
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o update 305 - DIRF 2016 ano calendario 2015 for marcado, executar tambem o update 300. 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nMod == 4
		If cPais == "BRA" .and. !lGestPubl
			nPos305:= Ascan( aLista, {|x| x[2] == "305" } )
			If aLista[nPos305,01]
				nPos300:= Ascan( aLista, {|x| x[2] == "300" } )	
				aLista[nPos300,01] := .T.
			Endif
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quais Updates serao feitos                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nMyAt := 1 to Len(aLista)
		If aLista[nMyAt,01]
			fLoadList( nMod, 2, aLista[ nMyAt, 02 ] )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se outros compatibilizores foram escolhidos em conjunto 218-eSocial     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lUpdUnico
				If aLista[nMyAt,02] != "263" .And. aLista[nMyAt,02] != "287" .AND. lUPeSocial
					lNaoExecut:= .T.
					Exit
				EndIf                      
    		Else
				If aLista[nMyAt,02] != "218" .AND. lUPeSocial 
					lNaoExecut:= .T.
					Exit
				EndIf                      
			Endif				

			If ( nMod == 4 .And. aLista[nMyAt,02] == "330" )
				lAudesp := .T.
			Elseif ( nMod == 4 .And. aLista[nMyAt,02] == "32" )
				lGrvRCC := .T.
			ElseIf( nMod == 4 .And. aLista[nMyAt,02] == "63" )
				lAtuSrx := .T.
			ElseIf( nMod == 4 .And. aLista[nMyAt,02] == "159" )
				lAtuPlanSaude := .T.

				DIRF_ImpPlano() // Atualizacao das informacoes

				// Forca variavel para SIGAGPE, pois vem da migracao como GPE e nao gravava a data de atualizacao
				cModulo := "SIGAGPE"

				//Grava o log de atualizacoes
				fLogUpdate( aLista, 1 )

				Return(.T.)
			ElseIf( nMod == 3 .And. aLista[nMyAt,02] == "03" )
				lAtuRB6 := .T.
			ElseIf( nMod == 4 .And. aLista[nMyAt,02] == "187" )
				lAtuX14 := .T.
			ElseIf( nMod == 5 .And. aLista[nMyAt,02] == "33" )
				lAtuPreAs := .T.
			ElseIf( nMod == 4 .And. aLista[nMyAt,02] == "243" )
				lAtuTab37 := .T.
			ElseIf( nMod == 4 .And. aLista[nMyAt,02] == "313" )
				lAtu313 := .T.
			EndIf
		EndIf
	Next nMyAt

	if lAudesp .AND. Findfunction("rhupdaud")
		rhupdaud()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o compatibilizador eSocial podera ser executado, avaliando os pre-requisitos.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lNaoExecut .AND. lUPeSocial
		aREQeSocia:={"RA_NUMENDE","RA_PAISORI","RA_CPOSTAL","RA_TPLIVRO","RA_MUNNASC",;
					"RHH_SINDIC","RHH_ITEM","R8_OBSAFAS","RV_CODBASE","CTT_RECFAT"}
		dbSelectArea("SX3")
		dbSetOrder(2)
		For x:=1 to len(aREQeSocia)
			If !(SX3->(dbSeek( aREQeSocia[x] )))
				lNaoReqSoc	:= .T.
				Exit
			EndIf
		Next x

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se pre-requisitos eSocial OK     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lNaoReqSoc
			//Verificar se já está na versão 2.0
			DbSelectArea( "RCA" )
			RCA->( dbSetOrder( 1 ) )
			If dbSeek(xFilial("RCA") + "ESOCIALVRS")
				cVrsEsoc := AllTrim(RCA->RCA_CONTEU)
			Endif				 
			
			If lGestPubl == .F.
				if lUpdUnico // escolheu o unico (somente para piloto
					aAplicSoc := RhUpdUnico()              
				else
					aAplicSoc := RhUpdESocial()              
				Endif
			Else
				aAplicSoc := RhUpdESGsp()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compatibilizador 218-eSocial incluido nas alteracoes a executar? ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   			If aAplicSoc[1] .AND. (aAplicSoc[2] == 1 .OR. aAplicSoc[2] == 2)

				//Valida se o SIGAGPE esta atualizado no cliente
				If Findfunction("fGP150_187")
					If fGP150_187()
						lAtuEfdX14 := .T.
					Else
						//"Estrutura do SIGAGPE está desatualizada e/ou divergente. Entre em contato com o Suporte Técnico para atualização do SIGAGPE."
						cTexto += OemToAnsi(STR0064) +"[ "+STR0067+" ]"+ Chr(13) + Chr(10)
					EndIf
				EndIf

				//Valida se o SIGAGPE parametro 32 esta atualizado no cliente
				If Findfunction("fX32Vld")
					If fX32Vld()
						lAtuX32 := .T.
					Else
						//"Estrutura do SIGAGPE está desatualizada e/ou divergente. Entre em contato com o Suporte Técnico para atualização do SIGAGPE."
						cTexto += OemToAnsi(STR0064) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10)
					EndIf
				EndIf												
			EndIf
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para o SX5 é necessario tratar a atualizacao manualmente, ja que o sx5 tem diferenciacao de   ³
//³ filial                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lNaoExecut .AND. !lNaoReqSoc .AND. ( !Empty(aSiXCpos) .or.;
		 !Empty(aSX1Cpos) .or.;
		 !Empty(aSX2Cpos) .or.;
		 !Empty(aSX3Cpos) .or.;
		 !Empty(aSX6Cpos) .or.;
		 !Empty(aSX7Cpos) .or.;
		 !Empty(aSX9Cpos) .or.;
		 !Empty(aSXACpos) .or.;
		 !Empty(aSXBCpos) .or.;
		 !Empty(aSX3Upds) .or. lUpdSX5 .or. lAtuSxa .or. !Empty(cUpdField) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao dos SXs                                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CMPGrava()
		
		If lGrvRCC
			cTexto += OemToAnsi(STR0052) + ":"+"RCC"
		EndIf

		If lAtuSrx
			cTexto += OemToAnsi(STR0052) + " SIGAGPE, SRX"	+ CHR(13) + CHR(10)
		EndIf

	   	If lAtuSxa
			cTexto += OemToAnsi(STR0052) + "SXA"
		EndIf

		If !Empty(cUpdField)
			cTexto += OemToAnsi(STR0052) + ":" + cUpdField
		Endif

	Else

		If lAtuSrx
			cTexto += OemToAnsi(STR0052) + " SIGAGPE, SRX, CTT, SI3, SRA"
		ElseIf lAtuPlanSaude
			cTexto += OemToAnsi(STR0052) + OemToAnsi(STR0059) //"RHK (Planos Ativos Titular), RHL (Planos Ativos Dependentes), RHM (Planos Ativos Agregados), RHN (Historico Alteracao Planos)"
		ElseIf !lAtuX14
			If !lGrvRCC
				MsgInfo( OemToAnsi(STR0021), OemToAnsi(STR0022) ) //"Não existem atualizaçãoes disponíveis"	/"Atenção"
			Else
				cTexto += OemToAnsi(STR0052) + ":"+"RCC"
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ UPDATE RB6 p/ tabela Salarial                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtuRB6

		aTabSal := {}
		dbSelectArea("RBR")
		While RBR->( !EoF() )
			If ( nPos := Ascan( aTabSal,{|x| x[1]+x[2] == RBR->RBR_FILIAL+RBR->RBR_TABELA} ) ) == 0
			    aAdd( aTabSal, { RBR->RBR_FILIAL, RBR->RBR_TABELA, RBR->RBR_DTREF } )
			Else
				If RBR->RBR_DTREF > aTabSal[nPos,3]
					aTabSal[nPos,3] := RBR->RBR_DTREF
				EndIf
			EndIf
			RBR->( dbSkip() )
		EndDo

		dbSelectArea("RB6")
		dbSetOrder(3)
		For nY := 1 To Len(aTabSal)
			If dbSeek( aTabSal[nY, 1]+aTabSal[nY, 2]+DToS(aTabSal[nY, 3]) )
				While RB6->( !EoF() ) .And. RB6->RB6_FILIAL+RB6->RB6_TABELA+DToS(RB6->RB6_DTREF) == ;
							aTabSal[nY, 1]+aTabSal[nY, 2]+DToS(aTabSal[nY, 3])
					RB6->( RecLock("RB6", .F.) )
					RB6->RB6_ATUAL	:= "1"
					RB6->( MsUnlock() )
					RB6->( dbSkip() )
				EndDo
			EndIf
		Next nY

    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ UPDATE SRL, SR4 e RCS                                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( lUpdDirf .and. cPais == "BRA" .and. nMod == 4 )
		#IFDEF TOP
		  	If !ExeInAs400()
			   	updCamposT("SRL",1)
			   	updCamposT("SR4",1)
				updCamposT("RCS",1)
				dbSelectArea("SX3")
				dbSetOrder(2)
				If SX3->(dbSeek( "RS_SALREAL" ))
					updSRS ("SRS", "RS_SALATU", "RS_SALREAL")
				Endif
			else
			 	UpdCampos("SRL",1,""   ,"RL_ORIGEM" , "1")
			    UpdCampos("SR4",1,""   ,"R4_ORIGEM" , "1")
				UpdCampos("RCS",1,""   ,"RCS_ORIGEM", "1")
			EndIf

		#ELSE
		 	UpdCampos("SRL",1,""   ,"RL_ORIGEM" , "1")
		    UpdCampos("SR4",1,""   ,"R4_ORIGEM" , "1")
			UpdCampos("RCS",1,""   ,"RCS_ORIGEM", "1")
		 	UpdCampos("SRS",1,""   ,"RS_SALREAL", "", 0 )

		#ENDIF
	EndIf

	If ( lUpdPort .and. cPais == "BRA" .and. nMod == 5 )
		CMPAtuRFD()
	EndIf
	
	// colocar if pra rodar somente na opção 313
	If lAtu313
		GPESR0Upd()
	EndIf
	
	//"Atualização dos campos do parâmetro 14 - Encargos Empresa"
	If lAtuX14
		fX14Dec()
		If nUpdX14 == 0 .Or. nUpdX14 == 1
			cTexto += OemToAnsi(STR0063) + Chr(13) + Chr(10) + OemToAnsi(STR0064) + Chr(13) + Chr(10)//"Estrutura do SIGAGPE está desatualizada e/ou divergente. Entre em contato com o Suporte Técnico para atualização do SIGAGPE."
		ElseIf nUpdX14 == 2
			cTexto += OemToAnsi(STR0052) + " SIGAGPE, SRX" + Chr(13) + Chr(10)
		ElseIf nUpdX14 == 3
			cTexto += OemToAnsi(STR0065) + Chr(13) + Chr(10)//"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
		EndIf
	EndIf


	//Trava eSocial - o campatibilizador devera ser executado isoladamente // tratamento para o 218 e 263
	If lUPeSocial .and. !lGestPubl
		//Uso Exclusivo eSocial fase 2:
		//Verifica a existencia de parametro de upadate para Equipe SQA
		cTitulo:= OemToAnsi(STR0069)	//"eSocial"                                                      
		if !lUpdUnico // rodou o 263
			If lNaoExecut
				cTexto += OemToAnsi(STR0071)+cTitulo+" "+OemToAnsi(STR0072)+ Chr(13) + Chr(10)	//"Nenhum compatibilizador foi executado, pois o item 218-" ###"deverá ser executado isoladamente."
			ElseIf lNaoReqSoc
				cTexto += OemToAnsi(STR0073)+cTitulo+ " "+OemToAnsi(STR0074) + Chr(13) + Chr(10)	//"O compatibilizador 218-"###"não foi executado, pois os pré-requisistos não foram atendidos, por favor siga as orientações do Boletim Técnico."
			ElseIf !aAplicSoc[1] 
					cTexto += OemToAnsi(STR0073)+cTitulo+ " "+OemToAnsi(STR0075) + Chr(13) + Chr(10)		//"O compatibilizador 218-"### "não foi executado, pois foi pressionado o botão 'Fechar' na tela com as Opções do eSocial."
			ElseIf aAplicSoc[1] .AND. (aAplicSoc[2] == 1 .OR. aAplicSoc[2] == 2)
				//Altera a descrição e remove as rubricas que deixaram de existir na segunda fase do eSocial
				updRubrSRV()
				//Inclui e altera alguns tipos de rescisoes
				cMsgSRX := updDeslSRX()
				If !empty(cMsgSRX)
					cTexto += cMsgSRX
				EndIf
				//Altera a descrição e remove os Mot. de Afastamento que deixaram de existir na segunda fase do eSocial
				updMotAfast()
				//Altera o tamanho do motivo de 1 para 2 na RCB e executa um De/Para em Tipos de Estabilidade na segunda fase do eSocial
				updMotEstab()
				//Altera a tabela S049 para inserir o novo tipo 306 - SERVIDOR PUBLICO - CONTRATO TEMPORARIO
				updCatTrab()	
			
				//Verificar a existencia do campo X14_CONTRB
				If lAtuEfdX14 .AND. Findfunction("fGP150_CTR") .AND. Findfunction("fGP150EFD")
					If !fGP150_CTR()
						//Se não existir chama a função para gerar o campo
						If fGP150EFD()
							cTexto += OemToAnsi(STR0052) + " SIGAGPE [ "+STR0067+" ]"+ Chr(13) + Chr(10)
						Else
							cTexto += OemToAnsi(STR0066) +"[ "+STR0067+" ]"+ Chr(13) + Chr(10)//"Não foi possível executar a atualização do SIGAGPE! Ocorreu um erro durante a execução, necessário repetir o compatibilizador."
						EndIf
					Else
						cTexto += OemToAnsi(STR0065) +"[ "+STR0067+" ]"+ Chr(13) + Chr(10) //"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
					EndIf
				EndIf
				If lAtuX32
				  	//Verificar a existencia do campo X14_CONTRB
					If Findfunction("fGpMotDesVld") .AND. Findfunction("fInsX32MotDes")
						If !fGpMotDesVld()
							//Se não existir chama a função para gerar o campo
							If fInsX32MotDes()
								cTexto += OemToAnsi(STR0052) + " SIGAGPE  [ "+STR0068+" ]"  + Chr(13) + Chr(10) //"Tabelas atualizadas : "
							Else
								cTexto += OemToAnsi(STR0066) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10)//"Não foi possível executar a atualização do SIGAGPE! Ocorreu um erro durante a execução, necessário repetir o compatibilizador."
							EndIf
						Else
							cTexto += OemToAnsi(STR0065) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10) //"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
						EndIf
					EndIf
			    EndIf
	   			lConv:=fUpdSRAv11()
				If lConv
					cTexto += OemToAnsi("Foram realizadas conversões dos campos:"+ Chr(13) + Chr(10)+"Tipo de Logradouro(RA_LOGRTP) e Tipo de Deficiência (RA_PORTDEF)."+ Chr(13) + Chr(10))
				EndIf

			    
	    	ElseIf aAplicSoc[1] .AND. (aAplicSoc[2] == 4) //Mensagem somente se realizou conversão de correcao
	    		cTexto += OemToAnsi("O conteúdo do campo 'Tipo de Logradouro' (RA_LOGRTP) foi alterado, conforme o preenchimento do campo 'Endereço' (RA_ENDEREC)."+ Chr(13) + Chr(10))
	    	EndIf            
			cTexto += OemToAnsi(STR0087)+ Chr(13)+ Chr(10)

		Else // rodou o 263/287 - unico  
			If lNaoExecut
				cTexto += OemToAnsi(STR0088)+cTitulo+" "+OemToAnsi(STR0072)+ Chr(13) + Chr(10)	//"Nenhum compatibilizador foi executado, pois o item 263-" ###"deverá ser executado isoladamente."
			ElseIf lNaoReqSoc
				cTexto += OemToAnsi(STR0089)+cTitulo+ " "+OemToAnsi(STR0074) + Chr(13) + Chr(10)	//"O compatibilizador 263-"###"não foi executado, pois os pré-requisistos não foram atendidos, por favor siga as orientações do Boletim Técnico."
			ElseIf !aAplicSoc[1]               
			   	IF  aAplicSoc[2] == 8
					cTexto += OemToAnsi(STR0089)+cTitulo+ " "+OemToAnsi(STR0090) + Chr(13) + Chr(10)		//"O compatibilizador 218-"### "não foi executado, pois foi pressionado o botão 'Fechar' na tela com as Opções do eSocial."
				ELSE
					cTexto += OemToAnsi(STR0073)+cTitulo+ " "+OemToAnsi(STR0075) + Chr(13) + Chr(10)		//"O compatibilizador 218-"### "não foi executado, pois foi pressionado o botão 'Fechar' na tela com as Opções do eSocial."
				ENDIF
			ElseIf aAplicSoc[1] .AND. (aAplicSoc[2] == 1 .OR. aAplicSoc[2] == 2) // nao fechou a tela e converteu   
 					nLeiaute:=fVerS47()
					If nLeiaute <> 22 // 
						updRubr2_2()// Altera a tabela S047 e Tabela SRV			
						If nLeiaute == 20
							lConv := updSRV20()
						ElseIf nLeiaute == 11 
							lConv := updSRV11()
						ElseIf nLeiaute == 21
							lConv:= updSRV21() 
						Else
							lConv := updSRV10()
						Endif         
						cTexto += OemToAnsi("Foram realizadas conversões das Tabelas:"+ Chr(13) + Chr(10)+"S048 - Tipos de Afastamento."+ Chr(13) + Chr(10))
					Endif				

					lConv:=updCat2_2() //Altera a tabela S049 para incluir novos tipos de Categoria, so vai entrar uma vez na conversao de dados
					If lConv // 
						fUpdSRAv20(nLeiaute)
						if nLeiaute = 11 .or. nleiaute = 10
							fUpdSRBv20()
						endif
					EndIf      
					
					If cVrsEsoc == "2.2"
						fVS48Err()
						updDes2_2()
					Endif
					
					If cVrsEsoc <> "2.2"
						nLeiaute:=fVerS48() //Verifica a versao da S048
						If nLeiaute <> 22  // 
							if nLeiaute == 11 
								lConv:=fUSR8v11()
							elseif nLeiaute == 10
								lConv:=fUSR8v10() 
							else
								lConv:=fUSR8v20() 
							Endif         
							if lConv
								updAfa2_2()
								cTexto += OemToAnsi("Foram realizadas conversões das Tabelas:"+ Chr(13) + Chr(10)+"S048 - Tipos de Afastamento."+ Chr(13) + Chr(10))
							Endif
						Endif

	   				
					
						//Verificar a existencia do campo X14_CONTRB
						If lAtuEfdX14 .AND. Findfunction("fGP150_CTR") .AND. Findfunction("fGP150EFD")
							If !fGP150_CTR()
								//Se não existir chama a função para gerar o campo
								If fGP150EFD()
									cTexto += OemToAnsi(STR0052) + " SIGAGPE [ "+STR0067+" ]"+ Chr(13) + Chr(10)
								Else
									cTexto += OemToAnsi(STR0066) +"[ "+STR0067+" ]"+ Chr(13) + Chr(10)//"Não foi possível executar a atualização do SIGAGPE! Ocorreu um erro durante a execução, necessário repetir o compatibilizador."
								EndIf
							Else
								cTexto += OemToAnsi(STR0065) +"[ "+STR0067+" ]"+ Chr(13) + Chr(10) //"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
							EndIf
						EndIf
						If lAtuX32
						  	//Verificar a existencia do campo X14_CONTRB
							If Findfunction("fGpMotDesVld") .AND. Findfunction("fInsX32MotDes")
								If !fGpMotDesVld()
									//Se não existir chama a função para gerar o campo
									If fInsX32MotDes()
										cTexto += OemToAnsi(STR0052) + " SIGAGPE  [ "+STR0068+" ]"  + Chr(13) + Chr(10) //"Tabelas atualizadas : "
									Else
										cTexto += OemToAnsi(STR0066) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10)//"Não foi possível executar a atualização do SIGAGPE! Ocorreu um erro durante a execução, necessário repetir o compatibilizador."
									EndIf
								Else
									cTexto += OemToAnsi(STR0065) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10) //"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
								EndIf
							EndIf
					    EndIf      
					Else
						//fUpdRE0v21()
					EndIf    
						  
					fAtuS57()
	
				    //Desligamentos
					nLeiaute:=fVerS56() //Verifica a versao da S048
					If nLeiaute <> 22   // 
							updDes2_2()
					EndIf    
					//Efetua a criação/Atualização do Mnemônico com a versão do eSocial
					//cVrsEsoc := IIf(cVrsEsoc == "2.0" .or. cVrsEsoc == "2.1", "2.2", "")
					cVrsEsoc := "2.2"					
					feSocMne(cVrsEsoc)				  			    
	    	ElseIf aAplicSoc[1] .AND. (aAplicSoc[2] == 4) //Mensagem somente se realizou conversão de correcao
	    		cTexto += OemToAnsi("O conteúdo do campo 'Tipo de Logradouro' (RA_LOGRTP) foi alterado, conforme o preenchimento do campo 'Endereço' (RA_ENDEREC)."+ Chr(13) + Chr(10))
	    	EndIf            
			cTexto += OemToAnsi(STR0087)+ Chr(13)+ Chr(10)
		Endif
    EndIf
    
	If lUPeSocial .and. lGestPubl  // Gestao Publica
		//Uso Exclusivo eSocial fase 2:
		//Verifica a existencia de parametro de upadate para Equipe SQA
		cTitulo:= OemToAnsi(STR0069)	//"eSocial" 
		If lNaoExecut
			cTexto += OemToAnsi(STR0071)+cTitulo+" "+OemToAnsi(STR0072)+ Chr(13) + Chr(10)	//"Nenhum compatibilizador foi executado, pois o item 218-" ###"deverá ser executado isoladamente."
		ElseIf lNaoReqSoc
			cTexto += OemToAnsi(STR0073)+cTitulo+ " "+OemToAnsi(STR0074) + Chr(13) + Chr(10)	//"O compatibilizador 218-"###"não foi executado, pois os pré-requisistos não foram atendidos, por favor siga as orientações do Boletim Técnico."
		ElseIf !aAplicSoc[1]
			cTexto += OemToAnsi(STR0073)+cTitulo+ " "+OemToAnsi(STR0075) + Chr(13) + Chr(10)		//"O compatibilizador 218-"### "não foi executado, pois foi pressionado o botão 'Fechar' na tela com as Opções do eSocial."
		ElseIf aAplicSoc[1] 

			//Efetua a criação do Mnemônico com a versão do eSocial
			feSocMne("2.1")
						
		    If lAtuX32
		      	//Verificar a existencia do campo X32_MOTDES
				If Findfunction("fGpMotDesVld") .AND. Findfunction("fInsX32MotDes")
					If !fGpMotDesVld()
						//Se não existir chama a função para gerar o campo
						If fInsX32MotDes()
							cTexto += OemToAnsi(STR0052) + " SIGAGPE  [ "+STR0068+" ]"  + Chr(13) + Chr(10) //"Tabelas atualizadas : "
						Else
							cTexto += OemToAnsi(STR0066) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10)//"Não foi possível executar a atualização do SIGAGPE! Ocorreu um erro durante a execução, necessário repetir o compatibilizador."
						EndIf
					Else
						cTexto += OemToAnsi(STR0065) +"[ "+STR0068+" ]"+ Chr(13) + Chr(10) //"A atualização não foi executada. A estrutura do SIGAGPE já está atualizada."
					EndIf
				EndIf
		    EndIf
						
    	ElseIf aAplicSoc[1] .AND. (aAplicSoc[2] == 4) //Mensagem somente se realizou conversão de correcao
    		cTexto += OemToAnsi("O conteúdo do campo 'Tipo de Logradouro' (RA_LOGRTP) foi alterado, conforme o preenchimento do campo 'Endereço' (RA_ENDEREC)."+ Chr(13) + Chr(10))
    	EndIf  
    EndIf
       
    If lAtuPreAs
	    dbSelectArea("SPA")
		While SPA->( !EoF() )
			SPA->( RecLock("SPA", .F.) )
			IF !Empty(SPA->PA_ASSIN)
				cSPACont:= Alltrim(SPA->PA_ASSIN)
			    IF cSPACont == 'I1'
			    	SPA->PA_ASSIN := 'I1-******'
				ElseIF cSPACont == 'I2'
			     	SPA->PA_ASSIN := '***I2-***'
			    ElseIF cSPACont == 'I3'
			    	SPA->PA_ASSIN := '******I3-'
			    Endif
			 Else
			 	 SPA->PA_ASSIN := '*********'
			 EndIf
			 SPA->( MsUnlock() )
			 SPA->( dbSkip() )
		EndDo
		cTexto += OemToAnsi(STR0052) + " SPA" + Chr(13) + Chr(10)
	Endif

	If lAtuTab37//"Ajuste da tabela genérica 37"
		CMPUpdField("SX5", 1, xFilial("SX5") + "37" + "5960" ,"X5_DESCRI"	, "Cofins - Retenção Pagamentos de PJ a PJ Direito Privado")	
		CMPUpdField("SX5", 1, xFilial("SX5") + "37" + "5979" ,"X5_DESCRI"	, "PIS - Retenção Pagamentos de PJ a PJ Direito Privado")	
		CMPUpdField("SX5", 1, xFilial("SX5") + "37" + "5987" ,"X5_DESCRI"	, "CSSL - Retenção Pagamentos de PJ a PJ Direito Privado")	
	EndIf

	If (nMod == 6) //SIGARSP
		If aLista[1][1]
			GpUpdField("SQM", "QM_DCURSO")
		EndIf
	EndIf

	// Incluir informações em uma determinada tabela //
	If !Empty(aUpdDados)
		UpdDados(aUpdDados)
	EndIf

	RpcClearEnv()
	OpenSm0Excl()
    	  	
	If !lLim
		If (len(cTxt) + len(cTexto))  >= 1000000
			
			/*/
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Trocar as barras para evitar inconsistencia no Linux 				    ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cPath := StrTran(cPath, "/", "\" )
			IF ( SubStr( cPath, -1 ) <> "\" )
				cPath += "\"
			EndIF
			cPath += cLogDir
			cPath := Lower( cPath )
			
			If File( cPath + cArquivo,1 )
				If fErase(cPath+cArquivo) <> -1
					conout(STR0077) //"O arquivo 'LogCompatibilizador.txt' foi deletado com sucesso!" 
				Else
					conout(STR0078 + Str(fError())) //"Erro ao deletar o arquivo 'LogCompatibilizador.txt' - fError "
				EndIf
			EndIf
			
			cTxt	+= cTexto
			
			WriteLog(cPath, cArquivo, cTxt)
						
			cTxt 	+= CRLF + Replicate("-",128) + CHR(13) + CHR(10) 
			cTxt 	+= OemToAnsi(STR0080) + CHR(13) + CHR(10) 	//"ATENCAO: Interrupcao na visualizacao do conteudo do arquivo, pois este e maior que o permitido para visualizacao." 
			cTxt 	+= OemToAnsi(STR0081)+ " LOG_COMPAT\LogCompatibilizador.txt" + CHR(13) + CHR(10)	//"Para visualizar o log completo localize na raiz do servidor a seguinte pasta com o arquivo: LOG_COMPAT\LogCompatibilizador.txt"
			cTxt 	+= Replicate("-", 128) + CRLF 
			lLim	:= .T.
		Else		 		
   			cTxt	+= cTexto
 		EndIf
 		cTexto	:= ""
 	Else
 		If WriteLog(cPath, cArquivo, cTexto)
 			cTexto	:= ""
 		EndIf	
	EndIf	  
Next nX


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o campatibilizador for diferente de eSocial, grava o log normalmente.        ³
//³ Caso contrario verificar se o eSocial foi realmente aplicado, para gravar o log.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lUPeSocial .OR. (lUPeSocial .AND. aAplicSoc[1])
	//Grava o log de atualizacoes
	fLogUpdate( aLista, 1 )
EndIf

aAdvSize	:= MsAdvSize(,.t.,370)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T.,.T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apresenta a tela final informando o que foi atualizado                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0030) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] PIXEL	//"Atualização concluída."

bOk := {|| (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTxt)))}
bSet15 := {|| lLoop:=lVolta,lOk:=Eval(bOk)}

bCancel := {|| oDlg2:End()}
bSet24 := {|| lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.) }

SetKEY(15,bSet15)
SetKEY(24,bSet24)

@ aObjSize[1][1],aObjSize[1][2] GET oMemo  VAR cTxt MEMO SIZE aObjSize[1][3],aObjSize[1][4] OF oDlg2 PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

ACTIVATE MSDIALOG oDlg2 ON INIT EnChoiceBar( oDlg2 , bSet15 , bSet24 ) CENTERED

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CPMGrava ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPGrava()

Local nCont := 0
Local nCpos := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as perguntes de relatorios	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX1Cpos) > 0
	GPIncProc(OemToAnsi(STR0035))	//"Analisando Perguntas de Relatórios..."
	cTexto += CMPAtuSX1()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de arquivos  	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX2Cpos) > 0
	GPIncProc(OemToAnsi(STR0036))	//"Analisando Dicionário de Arquivos..."
	cTexto += CMPAtuSX2()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados     	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3Cpos) > 0
	GPIncProc(OemToAnsi(STR0037))	//"Analisando Dicionário de Dados..."
	cTexto += CMPAtuSX3()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados - Log de alteracao de campos                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3Upds) > 0
	GPIncProc(OemToAnsi(STR0037))	//"Analisando Dicionário de Dados..."
	cTexto += OemToAnsi(STR0061)+CHR(13)+CHR(10)
	For nCpos := 1 To Len(aSX3Upds)
		cTexto += aSX3Upds[nCpos][1]+CHR(13)+CHR(10)
	Next nCpos
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza tabelas padrao            	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdSx5
	GPIncProc(OemToAnsi(STR0038))	//"Analisando Tabelas..."
	cTexto += CMPAtuSX5()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os parametros             	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX6Cpos) > 0
	GPIncProc(OemToAnsi(STR0039))	//"Analisando Parâmetros..."
	cTexto += CMPAtuSX6()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os gatilhos            	                                                       	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX7Cpos) > 0
	GPIncProc(OemToAnsi(STR0040))	//"Analisando Gatilhos..."
	cTexto += CMPAtuSX7()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os relacionamentos        	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX9Cpos) > 0
	GPIncProc(OemToAnsi(STR0044))	//"Analisando Relacionamentos..."
	cTexto += CMPAtuSX9()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os folders de cadastro      	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXACpos) > 0
	GPIncProc(OemToAnsi(STR0042))	//"Analisando Folder de Cadastro..."
	cTexto +=CMPAtuSXA()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as consultas padrao         	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXBCpos) > 0
	GPIncProc(OemToAnsi(STR0043))	//"Analisando Consultas Padrões..."
	cTexto += CMPAtuSXB()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os indices                 	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSiXCpos) > 0
	GPIncProc(OemToAnsi(STR0044))	//"Analisando Índices..."
	cTexto += CMPAtuSIX()
EndIf

For nCont := 1 To Len(aArqUpd)
	//Essa função (__SetX31Mode) limpa o trace gerado por sucesso e falhas ocorridas na função X31UpdTable
   	//Em clientes com muitas empresas gera o erro log de 'string size overflow' devido ao acumulo dessas mensagens nesse trace
	__SetX31Mode(.F.)
	
	GPIncProc(OemToAnsi(STR0029)+OemToAnsi(STR0030)+"["+aArqUpd[nCont]+"]")	//"Atualizando estruturas."/"Aguarde..."
	If Select(aArqUpd[nCont])>0
		dbSelecTArea(aArqUpd[nCont])
		dbCloseArea()
	EndIf

	X31UpdTable(aArqUpd[nCont])
	If __GetX31Error()
		cTexto += OemToAnsi(STR0045)+aArqUpd[nCont] +CHR(13)+CHR(10)	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
		cTexto += __GetX31Trace()
	EndIf
Next nCont

#IFDEF TOP
	dbSelectArea("SX3")
	dbSetOrder(2)
	If SX3->(dbSeek( "RS_SALREAL" ))
		updSRS ("SRS", "RS_SALATU", "RS_SALREAL")
	Endif
#ELSE
	UpdCampos("SRS",1,""   ,"RS_SALREAL", "", 0 )
#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSIX³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSIX()

Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSiXCpos)
	If !Empty(aSiXCpos[i,1])
		If !dbSeek(aSiXCpos[i,1]+aSiXCpos[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf

		If lNew.Or.UPPER(Alltrim(aSiXCpos[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSiXCpos[i,1])
			lSIX := .T.
			If !(aSiXCpos[i,1]$cAlias)
				cAlias += aSiXCpos[i,1]+"/"
			EndIf

			RecLock("SIX",lNew)
			For j:=1 To Len(aSiXCpos[i])
				If FieldPos(aSiXEstr[j])>0
					FieldPut(FieldPos(aSiXEstr[j]),aSiXCpos[i,j])
				EndIf
			Next j
			MsUnLock("SIX")
			dbCommit()
		EndIf

		GPIncProc(OemToAnsi(STR0044))	//"Atualizando Índices..."
	EndIf
Next i

//-- Indices alterados deverao ser deletados ou dropados
For i:=1 to Len(aIndices)
	If !Empty( aIndices[ i ] )
		//Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
		fDeleteInd( aIndices[ i ] )
	Endif
Next i

If lSIX
	cTexto += OemToAnsi(STR0048)+cAlias+CHR(13)+CHR(10)	//"Índices atualizados  : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd(cAlias)

Local cOldAlias	:= Alias()
Local lRet		:= .T.
Local cIndice	:= ''
Local cTopArq	:= ''
Local cQuery	:= ''
Local nOrdem	:= 1
Local cDriver	:= __cRDD

If ( Select(cAlias) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
	If ( cAlias == cOldAlias )
		cOldAlias := ''
	EndIf
EndIf

DbSelectArea('SX2')
DbSetOrder(1)
If ( ! DbSeek(cAlias) )
	If ( ! Empty( cOldAlias ) )
		DbSelectArea(cOldAlias)
	EndIf
	Return(.F.)
EndIf

cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )

If ( cDriver == 'DBFCDX' )
	If ('CTREE' $ RealRdd() )
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	Else
		If ( File( cIndice ) )
			lRet:= MsErase( cIndice )
		Endif
	Endif
ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
	If ( File( cIndice ) )
		lRet := CTDelFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'BTVCDX' )
	If ( File( cIndice ) )
		lRet := BTVDropFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'TOPCONN' )

	cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))

	DbSelectArea('SIX')
	DbSetOrder(1)
	DbSeek( cAlias )

	While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )

		cIndice := cTopArq + AllTrim(Str(nOrdem))

		If ( TCCanOpen( cTopArq, cIndice ) )

			If ( TcSrvType() != 'AS/400' )
				If ( AllTrim( Upper( TcGetDb() ) ) == 'ORACLE' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( Upper( TcGetDb() ) ) == 'POSTGRES' )
					cQuery := 'DROP INDEX ' + cIndice
				Else
					cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
				EndIf
				TcSqlExec( cQuery )
			Else
				lRet:=MsErase( cIndice )
			Endif

		Else
			lRet := .F.
		EndIf

		nOrdem ++
		DbSkip()
	EndDo

	TcRefresh( cTopArq )

Else
	If ( File(cIndice) )
		lRet := ( FErase( cIndice ) == 0 )
	EndIf
EndIf

If (!Empty(cOldAlias))
	DbSelectArea(cOldAlias)
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX1³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX1()

Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''
Local nLenGrp:= Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1Cpos)
	If !Empty(aSX1Cpos[i][1])
		If !dbSeek( PADR(aSX1Cpos[i,1], nLenGrp)+aSX1Cpos[i,2] )
			RecLock("SX1",.T.)
		Else
			RecLock("SX1",.F.)
		Endif
		lSX1 := .T.


		For j:=1 To Len(aSX1Cpos[i])
			If !Empty(FieldName(FieldPos(aSX1Estr[j])))
				FieldPut(FieldPos(aSX1Estr[j]),aSX1Cpos[i,j])
			EndIf
		Next j
		MsUnLock("SX1")
		dbCommit()
		GPIncProc(OemToAnsi(STR0049))	//"Atualizando Perguntas de Relatórios..."
	EndIf
Next i

If lSX1
	cTexto += OemToAnsi(STR0050)+CHR(13)+CHR(10)	//"Incluídas novas perguntas no SX1."
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX2³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX2()

Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local lTabOld:= .F. 	//falg para determinar se uma tabela eh nova ou antiga
Local cModo	 := "E"
Local cModSRA:= "E"
Local cModUn := "E"   	//compartilhamento padrao de uma tabela nova: Unidade de negocio exclusiva
Local cModEmp:= "E"		//compartilhamento padrao de uma tabela nova: Empresa exclusiva


dbSelectArea("SX2")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->(dbSeek("SRA"))
cPath 	:= SX2->X2_PATH
cNome 	:= Substr(SX2->X2_ARQUIVO,4,5)
cModSRA	:= SX2->X2_MODO

For i:= 1 To Len(aSX2Cpos)
	lTabOld := .T.
	If !Empty(aSX2Cpos[i][1])
		If !dbSeek(aSX2Cpos[i,1])
			RecLock("SX2",.T.)
			//-- Tabela Nova
			lTabOld := .F.
		Else
			RecLock("SX2",.F.)
			//-- Tabela Antiga
			lTabOld := .T.
		EndIf
		If !(aSX2Cpos[i,1]$cAlias)
			cAlias += aSX2Cpos[i,1]+"/"
		EndIf

		For j:=1 To Len(aSX2Cpos[i])
			If FieldPos(aSX2Estr[j]) > 0
				If !( ValType(aSX2Cpos[i,j]) == "U" )
					FieldPut(FieldPos(aSX2Estr[j]),aSX2Cpos[i,j])
				EndIf
			EndIf
		Next j

		//-- Compartilhamento padrao para uma tabela nova
		cModUn	:= "E"
		cModEmp	:= "E"

		//-- Para tabelas antigas sem o tipo de compartilhamento especificado
		//-- para unidade de negocio e empresa assume como "E"xclusivo
		//-- senao mantem a configuração especifica
		IF  lTabOld
	    	//-- Verifica a configuracao atual
	    	cModUn	:= IF( Empty( SX2->X2_MODOUN  	), cModUn	, SX2->X2_MODOUN   	)
	        cModEmp	:= IF( Empty( SX2->X2_MODOEMP 	), cModEmp	, SX2->X2_MODOEMP 	)
			//Mantem o compartilhamento antigo da tabela
	        cModo	:= SX2->X2_MODO
   		Else
   			//Assume o compartilhamento de Filial do SRA para tabelas novas
   			cModo	:= cModSRA
   		Endif

		//- Se existir elemento de compartilhamento
		//- Verifica a configuracao informada
	    IF ( Len( aSX2Cpos[i] ) >12 ) .And. ( !Empty( aSX2Cpos[i,13] ) )
	    	cModUn :=  aSX2Cpos[i,13]
	    Endif

	    If ( Len( aSX2Cpos[i] ) > 13 )   .And. ( !Empty( aSX2Cpos[i,14] ) )
	    	cModemp:=	aSX2Cpos[i,14]
	    Endif

	    //-- Se for para alterar o modo de compartilhamento de filial
	    //-- assume o valor do elemento 8, se informado.
	    //-- Caso contrario, assume o compartilhamento exclusivo (SRA) para tabelas novas ou
	    //-- mantem o compartilhamento antigo
	    IF  ( Len( aSX2Cpos[i] ) > 7 ) .AND. !Empty(aSX2Cpos[i,8])
	    	cModo	:= aSX2Cpos[i,8]
	    Endif


		SX2->X2_PATH    := cPath
		SX2->X2_ARQUIVO := aSX2Cpos[i,1]+cNome
		SX2->X2_MODO    := cModo
		//-- Se para uma determinada tabela nova ou antiga, possuir o elemento
		//-- que especifica o tipo de compartilhamento, assume o elemento
		//-- caso contrario, assume o compartilhamento padrao tratado anteriormente
		//-- ou seja, tabela sem especificacao sera exclusiva senao sera mantido o
		//-- compartilhamento especifico ja existente
		SX2->X2_MODOUN  := cModUn
		SX2->X2_MODOEMP := cModEmp
		MsUnLock("SX2")
		dbCommit()
		GPIncProc(OemToAnsi(STR0051))	//"Atualizando Dicionário de Arquivos..."
		cAlias += aSX2Cpos[i,1]+If(Len(aSX2Cpos) > 1, "/", "")
		aAdd(aArqUpd,aSX2Cpos[i,1])
		lSX2 := .T.
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar a chave unica do SX2                                     ³
//³ Altere "ALIAS" para o ALIAS do arquivo a ser alterado                                         ³
//³ Altere "X2_CHAVE_NOVA" para a nova chave unica do SX2                                         ³
//³ Altere "X2_CHAVE_ANTIGA" para a chave atual que se quer atualizar                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//lSX3 := CMPSXField("SX2","SR4", "X2_UNICO",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_ANO+R4_MES+R4_TIPOREN",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_MES+R4_TIPOREN")

If lSX2
	cTexto += OemToAnsi(STR0052)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX3³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX3()

Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cKey		:= ""
Local aTamSXG	:= {}
/*Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.*/

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3Cpos)
	If !Empty(aSX3Cpos[i][1])
		cKey := aSX3Cpos[i][3] + Space( 10 - Len(aSX3Cpos[i][3]) )
		If !dbSeek(cKey)
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		
		//força tamanho do campo igual ao grupo de campos.
		If !Empty(aSX3Cpos[i][nPosSXG])
			aTamsxg := TamSXG(aSX3Cpos[i][nPosSXG])
			If Len(aTamSXG) > 0
				aSX3Cpos[i][nPosTam] := aTamsxg[1]
			EndIf
		EndIf
		
		For j:=1 To Len(aSX3Cpos[i])
			If FieldPos(aSX3Estr[j])>0
				FieldPut(FieldPos(aSX3Estr[j]),aSX3Cpos[i,j])
			EndIf
		Next j
		MsUnLock("SX3")
		dbCommit()

		lSX3 := .T.
		If !(aSX3Cpos[i,1]$cAlias)
			cAlias += aSX3Cpos[i,1]+"/"
			aAdd(aArqUpd,aSX3Cpos[i,1])
		EndIf
		GPIncProc(OemToAnsi(STR0037))	//"Atualizando Dicionário de Dados..."
	EndIf
Next i

If lSX3
	cTexto += OemToAnsi(STR0052)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX5³ Autor ³ Equipe RH             ³ Data ³ 28/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX5()
	Local cTexto := ""

	If lUpdSX5
		cTexto += OemToAnsi(STR0052)+" SX5 "+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
	EndIf
Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX6³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX6()

Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local lNovo	 := .F.
//-- Obtem a posicao da coluna de atualizacao na estrutura do array aSX6Est
Local nPosUpd:= Ascan(aSX6Estr,{|x| x == 'lAtualiza'} )
//-- Verifica se a estrutura contem a opcao de atualizacao de parametros
Local lUpdate:= nPosUpd > 0
Local lGrava := .F.

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6Cpos)
	If !Empty(aSX6Cpos[i][2])
		lNovo	:= !dbSeek(aSX6Cpos[i,1]+aSX6Cpos[i,2])
		lGrava	:= lNovo
		//-- Se ja existir o parametro verifica a possibilidade de existir a opcao de atualizacao de parametro
		If !lNovo .and. ( Len(aSX6Cpos[i] ) >= Len(aSX6Estr) )
			//-- Se existir a coluna de atualizacao no array aSX6Est e se no array de parametros existir
			//-- a instrucao de atualizacao do parametro forca a atualizacao
			IF( nPosUpd > 0 ) .and. aSX6Cpos[i, nPosUpd ] ==  '__lAtualiza'
			  lGrava	:= .T.
			Else
				lGrava	:= .F.
			Endif
		Endif

		IF lGrava
			lSX6	:= .T.
			If !(aSX6Cpos[i,2]$cAlias)
				cAlias += aSX6Cpos[i,2]+"/"
			EndIf
			RecLock("SX6",lNovo)

			For j:=1 To Len(aSX6Cpos[i])
				IF aSX6Estr[j] <> 'lAtualiza'
					If !Empty(FieldName(FieldPos(aSX6Estr[j])))
						FieldPut(FieldPos(aSX6Estr[j]),aSX6Cpos[i,j])
					EndIf
				Endif
			Next j
			MsUnLock("SX6")
			dbCommit()
			GPIncProc(OemToAnsi(STR0053))	//"Atualizando Parâmetros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto += OemToAnsi(STR0054)+cAlias+CHR(13)+CHR(10)	//"Incluídos novos parâmetros. Verifique as suas configurações e funcionalidades : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CMPAtuSX7 ºAutor  ³Erika Kanamori      º Data ³  11/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CMPAtuSX7()

Local i      	:= 0
Local j      	:= 0
Local lSX7	 	:= .F.
Local cTexto 	:= ''
Local lNovo		:= .F.
Local cEspaco	:= ''

ProcRegua(Len(aSX7Cpos))
dbSelectArea("SX7")
dbSetOrder(1)


For i:= 1 To Len(aSX7Cpos)
	lGravaSX7	:= .T.
	lNovo		:= .F.
	cEspaco		:= space(10-(len(aSX7Cpos[i,1])))
    If (dbSeek(aSX7Cpos[i,1]+cEspaco+aSX7Cpos[i,2]))
    	If Upper(AllTrim(SX7->X7_CDOMIN)) == Upper(AllTrim(aSX7Cpos[i,4])) .And. Upper(AllTrim(SX7->X7_REGRA)) == Upper(AllTrim(aSX7Cpos[i,3]))
    		lGravaSX7:= .F.
    	Endif
    Else
    	lNovo := .T.
    Endif

    If lGravaSX7
    	lSX7:= .T.
    	RecLock("SX7",lNovo)
    	For j:=1 To Len(aSX7Cpos[i])
			If FieldPos(aSX7Estr[j])>0
				FieldPut(FieldPos(aSX7Estr[j]),aSX7Cpos[i,j])
			EndIf
		Next j
		MsUnLock("SX7")
		dbCommit()
    Endif

	IncProc(OemToAnsi(STR0056))	//"Atualizando Dicionário de Dados..."

Next i

If lSX7
	cTexto += OemToAnsi(STR0057)+CHR(13)+CHR(10) //"Gatilhos atualizados com sucesso!"
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
Endif

Return (cTexto)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSXFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±|          ³ cField      - campo a ser atualizado                       ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                     ³±±
±±|          ³ uTestValue  - valor de teste                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet
	EndIf

	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()

		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif
		Endif

		RestArea(aArea)
		lRet := .T.
	Else

		uValueField := (cAlias)->(FieldGet(nFieldPos))

		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0

			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf

		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf
	RestArea(aArea)
Return lRet

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLogUpdate³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Grava as atualizacoes ja efetuadas							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLogUpdate													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLogUpdate													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLogUpdate( aList, nOption )

Local lRet 		:= .T.

Local cRdd		:= "DBFCDX"
Local cTexto	:= ""
Local cTxtAlias := "LOGRHUPD"

Local nPos		:= 0
Local nCont		:= 0
Local nBytes	:= 0
Local nTamArq	:= 0

Local aFields	:= {}
Local aAuxList	:= {}

Begin Sequence

	If !( MsFile( cTxtAlias + GetDbExtension() , NIL , cRdd ) )

		AADD(aFields, { "MODULO"	,"C", Len(cModulo), 0 } )
		AADD(aFields, { "DATADIS"	,"D", 8 , 0 } )
		AADD(aFields, { "ORDEM"		,"C", 4 , 0 } )
		AADD(aFields, { "DESCRI"	,"C", 100 , 0 } )
		AADD(aFields, { "DATAATU"	,"D", 8 , 0 } )

		If !( lRet := MsCreate( cTxtAlias , aFields , cRdd ) )
			Break
		EndIf

	EndIf

	If !( lRet := MsOpenDbf( .T. , cRdd , cTxtAlias , cTxtAlias , .T. , .F. , .F. , .F. ) )
		Break
	EndIf

	If !( lRet := ( Select( cTxtAlias ) > 0 ) )
		Break
	EndIf

	If ( nOption == 1 ) //Grava o Log
		(cTxtAlias)->(dbGoTop())
		If( (cTxtAlias)->(Eof()) )
			For nCont := 1 To Len(aList)
				If ( aList[ nCont, 01 ] )
					RecLock(cTxtAlias,.T.)
						(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
						(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
						(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
						(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
						(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
					(cTxtAlias)->(MsUnLock())
				EndIf
			Next
		Else
	        While (cTxtAlias)->( !Eof() )
				For nCont := 1 To Len(aList)
					If ( aList[ nCont, 01 ] )
						//Se o registro ja existe so muda a data de atualizacao
						If ( (cTxtAlias)->(MODULO) == cModulo .and. AllTrim((cTxtAlias)->(ORDEM)) == aList[ nCont, 02 ] )
							RecLock(cTxtAlias,.F.)
								(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
							(cTxtAlias)->(MsUnLock())
						Else
							RecLock(cTxtAlias,.T.)
								(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
								(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
								(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
								(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
								(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
							(cTxtAlias)->(MsUnLock())
						EndIf
					EndIf
				Next
				(cTxtAlias)->(dbSkip())
			EndDo
		EndIf

	ElseIf ( nOption == 2 )

		While (cTxtAlias)->( !Eof() )
            If ( (cTxtAlias)->(MODULO) == cModulo .and. ;
	            ( nPos := aScan( aList, { |x| x[2] == AllTrim((cTxtAlias)->(ORDEM)) } ) ) > 0 )
            	 aList[ nPos, 05 ] := (cTxtAlias)->(DATAATU)
            EndIf
            (cTxtAlias)->(dbSkip())
		EndDo

	EndIf

	(cTxtAlias)->(dbCloseArea())

End Sequence

Return (lRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadCtry ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a variavel cPais									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadCtry													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLoadCtry													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadCtry( cPais )

dbSelectArea("SM0")
dbGoTop()

RpcSetType(3) //3=Nao consome licenca de uso
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

cPais := cPaisLoc

OpenSm0Excl()

Return (Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSXB³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSXB()

Local i      := 0
Local j      := 0
Local lSXB	 := .F.
Local cTexto 	:= ''
Local cAlias 	:= "SXB"
Local cPergSxb  := Space(06)


dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXBCpos)
	If !Empty(aSXBCpos[i][1])
		cPergSxb := aSXBCpos[i,1] + Space(Len(XB_ALIAS) - Len(aSXBCpos[i,1]))

		If !dbSeek(cPergSxb+aSXBCpos[i,2]+aSXBCpos[i,3]+aSXBCpos[i,4])
			RecLock("SXB",.T.)
	    Else
	    	RecLock("SXB",.F.)
		Endif

		For j:=1 To Len(aSXBCpos[i])
			If !Empty(FieldName(FieldPos(aSXBEstr[j])))
				FieldPut(FieldPos(aSXBEstr[j]),aSXBCpos[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(OemToAnsi(STR0043))//"Atualizando Consultas Padroes..."
		lSXB := .T.
	EndIf
Next i

If lSXB
	cTexto += OemToAnsi(STR0037)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX9³ Autor ³ Equipe RH             ³ Data ³ 24/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX9()

Local i      := 0
Local j      := 0
Local lSX9	 := .F.
Local cAlias := ''
Local cTexto := ''

dbSelectArea("SX9")
dbSetOrder(2)

For i:= 1 To Len(aSX9Cpos)
	If !Empty(aSX9Cpos[i][2])
		If !dbSeek(aSX9Cpos[i,3]+aSX9Cpos[i,1])
			If !(aSX9Cpos[i,1]$cAlias)
				cAlias += aSX9Cpos[i,1]+" / "
			EndIf
			lSX9	:= .T.
			RecLock("SX9",.T.)
		Else
			RecLock("SX9",.F.)
		EndIf
			For j:=1 To Len(aSX9Cpos[i])
				If !Empty(FieldName(FieldPos(aSX9Estr[j])))
					FieldPut(FieldPos(aSX9Estr[j]),aSX9Cpos[i,j])
				EndIf
			Next j
			MsUnLock("SX9")
			dbCommit()
			GPIncProc(OemToAnsi(STR0019))	//"Atualização de Dicionários para Módulos de RH!"
	EndIf
Next i

If lSX9
	cTexto += OemToAnsi(STR0034)+ " " + cAlias + " " +CHR(13)+CHR(10)	//"Actualizado
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSXA ³ Autor ³Equipe RH              ³ Data ³ 30/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function CMPAtuSXA()

Local i      := 0
Local j      := 0
Local cAlias := ""
Local cTexto := ''

lSXA := .F.

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXACpos)
	If !Empty(aSXACpos[i][1])
		If !dbSeek(aSXACpos[i,1]+aSXACpos[i,2])
			lSXA := .T.
			If !(aSXACpos[i,2]$cAlias)
				cAlias += aSXACpos[i,1]+"/"
			EndIf
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXACpos[i])
				If !Empty(FieldName(FieldPos(aSXAEstr[j])))
					FieldPut(FieldPos(aSXAEstr[j]),aSXACpos[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(OemToAnsi(STR0036))//"Atualizando..."

		EndIf
	EndIf
Next i

If lSXA
	cTexto += OemToAnsi(STR0037)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0058)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDCAMPOS  ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdDados()
Local aArea     := GetArea()

Local cAlias	:= ""
Local cField	:= ""
Local cCpoDel
Local cRecno
Local cDel
Local cWhere
Local cUpdate

Local nX
Local nTot
Local nCont
Local nMinRec
Local nMaxRec
Local nFieldPos

Local uNewValue

Alert( "Iniciando o Update" )

For nX := 1 To Len(aUpdDados)

	cAlias 		:= aUpdDados[nX, 1]
	cField		:= aUpdDados[nX, 2]
	uNewValue	:= aUpdDados[nX, 3]

	If Empty(cAlias)
	   Loop
	Endif

	#IFDEF TOP
		cCpoDel     := If( TcSrvType() == "AS/400", "@DELETED@", "D_E_L_E_T_" )

		If TcSrvType() == "AS/400"
			cRecno       :=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
		Else
    		cRecno       := "R_E_C_N_O_"
		EndIf

		cDel    := "" + cCpoDel + " = ' '"

		cWhere  :=  " WHERE " + cDel
		MsMinMaxRec( cAlias , @nMinRec , @nMaxRec,,cWhere  )

		If nMaxrec == nMinRec .AND. nMaxRec # 0
			nTot	:= ( nMaxrec - nMinRec ) + 1
		Else
			nTot	:= ( nMaxrec - nMinRec )
		Endif

		If nTot # 0
			// controle de transacao para processar de 1024 em 1024 registros
		    nTot  := Ceiling(nTot / 1024) //Arredonda para cima em caso de numero quebrado
		    If nTot < 1
		    	nTot := 1
		    Else
		    	If (Int(nTot) - nTot) > 0
		    		nTot ++
		    	EndIf
		    EndIf

    		nCont := nMinRec + 1024

    		If ValType( uNewValue ) == "N"
    			uNewValue := Str( uNewValeu )
    		ElseIf ValType( uNewValue ) == "D"
    			uNewValue := DtoS( uNewValeu )
    		EndIf

    		For nx = 1 to nTot
       			cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
       			cUpdate += "Set " + cField + "=" +  uNewValue + CRLF
       			cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nCont)) +CRLF
       			TcSqlExec ( cUpdate )

       			nMinRec := nCont
       			nCont  := nMinRec + 1024
    		Next nx
		Endif

	#ELSE

		dbSelectArea(cAlias)
		(cAlias)->( dbGoTop() )
		While (cAlias)->(!eof())

			// verificar se o campo existe no alias
			nFieldPos := (cAlias)->(FieldPos(cField))

			If nFieldPos == 0
				Exit
			EndIf

			// se o teste nao existe altera o valor
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			(cAlias)->( dbskip() )

		EndDo
	#ENDIF
Next nX
RestArea(aArea)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updCamposT ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³  nOrder     - indice						                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function updCamposT(cAlias, nOrder)
Local lRet        := .F.
Local cWhere 	  := ""
Local cDel        := ""
Local nMinRec     := 0
Local nMaxRec     := 0
Local nTot        := 0
Local nX		  := 0
Local cUpdate     := ""
Local nCont       := 0
Local cRecno 	  := ""
Local lExInAs400  := ExeInAs400()
Local cCampo	  := If(cAlias == "SRL", "RL_ORIGEM", If(cAlias == "SR4", "R4_ORIGEM", "RCS_ORIGEM"))

Local cCpoDel     := If( TcSrvType() == "AS/400", "@DELETED@", "D_E_L_E_T_" )

If TcSrvType() == "AS/400"
	cRecno       :=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
Else
    cRecno       := "R_E_C_N_O_"
EndIf

cDel    := "" + cCpoDel + " = ' '"

cWhere  :=  " WHERE " + cDel
MsMinMaxRec( cAlias , @nMinRec , @nMaxRec,,cWhere  )

 If nMaxrec == nMinRec .AND. nMaxRec # 0
	nTot	:= ( nMaxrec - nMinRec ) + 1
Else
	nTot	:= ( nMaxrec - nMinRec )
Endif

If nTot # 0
   If nTot < 1024
     cUpdate := "Update " + RetSqlName(cAlias) +CRLF
     cUpdate += "Set " + cCampo + "='1'" +CRLF
     cUpdate += "Where " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec)) +CRLF
     TcSqlExec ( cUpdate )
	Else
    	nTot  := Ceiling(nTot / 1024) //Arredonda para cima em caso de numero quebrado
	    nCont := nMinRec + 1024

	    For nx = 1 to nTot
	       cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
		   cUpdate += "Set " + cCampo + "='1'"  +CRLF
	       cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nCont)) +CRLF
	       TcSqlExec ( cUpdate )

	       nMinRec := nCont
	       nCont  := nMinRec + 1024
	    Next nx

	    If nCont <= nMaxRec

	       cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
	       cUpdate += "Set " + cCampo + "='1'" +CRLF
	       cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nCont)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec)) +CRLF
	       TcSqlExec ( cUpdate )
	    Endif
	EndIf
Endif

Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDCAMPOS  ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdCampos(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))
(cAlias)->( dbGoTop() )

dbSelectArea("SX3")
dbSetOrder (2)

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

While(cAlias)->(!eof())

	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()

		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif
		Endif

		RestArea(aArea)
		lRet := .T.
	Else

		uValueField := (cAlias)->(FieldGet(nFieldPos))

	    If ( SX3->(dbSeek( "RS_SALREAL" )) .And. (cAlias) == "SRS" )
			uValueField := SRS->RS_SALATU
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uValueField))
			MsUnlock()
			lRet := .T.
		Endif



		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )

		If nPosFIELD >0

		// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf

		// se o teste existe, testa e altera o valor
		If ( uTestValue == uValueField  .And. !( (cAlias) == "SRS" ))
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
			lRet := .T.
		EndIf
	EndIf

	(cAlias)->( dbskip() )

	EndDo

RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updSRS     ³ Autor ³ Luciana Silveira      ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo da tabela  SRS                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³  cSalAtu    - Saldo Atualizado			                   ³±±
±±|          ³  cSalReal   - Saldo Real	    			                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function updSRS(cAlias, cSalAtu, cSalReal)
Local lRet        := .F.
Local cWhere 	  := ""
Local cDel        := ""
Local nMinRec     := 0
Local nMaxRec     := 0
Local nTot        := 0
Local nX		  := 0
Local cUpdate     := ""
Local nCont       := 0
Local cRecno 	  := ""
Local lExInAs400  := ExeInAs400()
//Local cCampo	  := If(cAlias == "SRL", "RL_ORIGEM", If(cAlias == "SR4", "R4_ORIGEM", "RCS_ORIGEM"))

Local cCpoDel     := If( TcSrvType() == "AS/400", "@DELETED@", "D_E_L_E_T_" )

If TcSrvType() == "AS/400"
	cRecno       :=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
Else
    cRecno       := "R_E_C_N_O_"
EndIf

cDel    := "" + cCpoDel + " = ' '"

cWhere  :=  " WHERE " + cDel

     cUpdate := "Update " + RetSqlName(cAlias) +CRLF
     cUpdate += "Set " + cSalReal + " = " + cSalAtu + CRLF
     cUpdate += cWhere
     TcSqlExec ( cUpdate )


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuRFD³ Autor ³ Leandro Drumond       ³ Data ³ 04/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do RFD                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuRFD()

Local aRFD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aRCB com os relacionamentos a serem criados. Utilize a mesma ordem indicada na  ³
//³ matriz aEstrut                                                             		                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (cPaisLoc == "BRA")
	aEstrut := {"RFD_FILIAL","RFD_CODIGO","RFD_APLIC","RFD_TIPO","RFD_DESC","RFD_SISTEM"}

	Aadd(aRFD,{Space(FWGETTAMFILIAL),"01","1","1","INCLUSAO MANUAL"	,"1"})
	Aadd(aRFD,{Space(FWGETTAMFILIAL),"02","1","2","EXCLUSAO MANUAL"	,"1"})
	Aadd(aRFD,{Space(FWGETTAMFILIAL),"03","1","3","REJEICAO AUTOMATICA","1"})
	Aadd(aRFD,{Space(FWGETTAMFILIAL),"04","1","4","INCLUSAO AUTOMATICA","1"})

	dbSelectArea("RFD")

	For i:= 1 To Len(aRFD)
		If !Empty(aRFD[i][2])
			If !dbSeek(aRFD[i,1]+aRFD[i,2]+aRFD[i,3]+aRFD[i,4] )
				RecLock("RFD",.T.)

				For j:=1 To Len(aRFD[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aRFD[i,j])
					EndIf
				Next j

				MsUnLock("RFD")
				dbCommit()
				GPIncProc(OemToAnsi(STR0048))	//"Atualizando Base de Dados..."
			EndIf
		EndIf
	Next i

EndIf

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GpUpdFIELD ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche o campo criado (QM_DCURSO) dos registros jah exis- ³±±
±±³          ³ tentes.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GpUpdField(cAlias, cField)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0

    DbSelectArea("SQT")
	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(1))

	//Verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	While (cAlias)->(!Eof())

	  	If QM_DCURSO <> "OUTROS"
			RecLock(cAlias, .F.)
				(cAlias)->(FieldPut(nFieldPos, Alltrim(FDesc("SQT",SQM->QM_CURSO,"QT_DESCRIC")) ))
			MsUnlock()
		Endif
		(cAlias)->(dbSkip())

	End
	RestArea(aArea)
	lRet := .T.

Return lRet 

Static Function WriteLog(cPath, cArquivo, cTexto)
Local nHandle		:= 0
Local lDirExist		:= .F. 
Local lDirOk		:= .F.
Local lRet			:= .F.
    		
	If !( lDirExist := lIsSRVDir( cPath ) )		
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	//³Foi utilizado o parametro 1 no MakeDir para criar diretorio "fora" do servidor, pois esta se passando todo ³
	   	//³o caminho do path e nao a partir dele. Com esta funcionalidade sempre sera criado no server mesmo que C:\  ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lDirOk := ( MakeDir( cPath ,1) == 0 )	
	EndIf
    
	If lDirExist .OR. lDirOk
		If File( cPath + cArquivo,1 )
			nHandle := fOpen(cPath+cArquivo, FO_READWRITE + FO_SHARED, 1)
			If nHandle <= 0  
				nHandle := fCreate(cPath+cArquivo)
			EndIf		
		Else
			// criar arquivo texto vazio a partir do root path no servidor
			nHandle := fCreate(cPath+cArquivo)
		EndIf
		
		If nHandle <= 0   
			conout(STR0079 + Str(fError())) //"Erro ao criar arquivo LogCompatibilizador.txt - fError "
		Else   // escreve a hora atual do servidor em string no arquivo 
			fSeek(nHandle, 0, FS_END)				  
			fWrite(nHandle, cTexto+CRLF)		   
			fClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf
Return lRet
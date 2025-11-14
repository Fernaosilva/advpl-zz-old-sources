#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM017.CH"

Static aLogrNum
Static aTLogr
Static aTLogr1
Static lOkFs2
Static lEFDMsg		:= SuperGetMv("MV_EFDMSG",,.F.)

/**
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM017    ³ Autor ³ Glaucia M./Mauricio M.  	                ³ Data ³ 12/06/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Funcoes especificas para eSocial                          			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM017()                                                    	  		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³12/06/2013³0000012010/2013 ³THFBY4   ³ Adicionar nova funcao, (fEFDsocial)que sera ³±±
±±³Mauricio M.	³          ³                ³         ³ responsavel por liberar para uso e validacao³±±
±±³         	³          ³                ³         ³ das implementacoes realizadas.              ³±±
±±³Glaucia M.   ³06/09/2013³00000012029/2013³THFBYI   ³ Inclusao de perguntas no compatibilizador   ³±±
±±³             ³          ³                ³         ³ 218 - eSocial fase 1.                       ³±±
±±³Glaucia M.   ³26/09/2013³00000023992/2013³THURS4   ³ Liberacao do pacote ao Cliente Final        ³±±
±±³             ³          ³                ³         ³ 218 - eSocial fase 1.                       ³±±
±±³Glaucia M.   ³26/09/2013³00000012000/2013³THFBXU   ³ Criacao Fase 2 eSocial.                     ³±±
±±³Glaucia M.   ³18/10/2013³00000012000/2013³THFBXU   ³ Fase 2 eSocial- Ajuste na dica compatibiliza³±±
±±³             ³          ³                ³         ³ dor .                                       ³±±
±±³Glaucia M.   ³21/10/2013³00000026891/2013³THXSWP   ³ Fase 1 - Quando pressionado o botao fechar, ³±±
±±³             ³          ³                ³         ³ nao executara compatibilizador.             ³±±
±±³Glaucia M.   ³06/11/2013³00000013941/2013³THFBYU   ³ Fase 2 - Tomadores e liberacao fase 2       ³±±
±±³             ³          ³                ³         ³ somente com implantacao do TAF.             ³±± 
±±³Emerson Camp.³13/12/2013³00000030986/2013³TIBOYU   ³ Fase 2 - Executado os De/Para para rubrica  ³±±
±±³             ³          ³                ³         ³ Mot. Afastamento e Mot de Desligamento      ³±±
±±³Emerson Camp.³16/12/2013³00000030986/2013³TIBOYU   ³ Removido todas validacoes relativas ao TAF. ³±±
±±³Emerson Camp.³20/12/2013³00000032666/2013³TICSRH   ³ Implementado tratamento para uso do TOP     ³±±
±±³             ³          ³                ³         ³ na tabela SR8.                              ³±±
±±³Emerson Camp.³02/01/2014³00000031829/2013³TIC261   ³ Ajuste na tabela S053 para atender a fase 2 ³±± 
±±³             ³          ³                ³         ³ do eSocial.                                 ³±±
±±³Alessandro S.³03/01/2014³00000013941/2013³THFBYU   ³ Adicionados tratamentos para nao utlizar ta-³±±
±±³             ³          ³                ³         ³ belas do TAF nas validacoes e sim tabelas   ³±±
±±³             ³          ³                ³         ³ do GPE S054 e S057.                         ³±±
±±³Emerson Camp.³07/01/2014³00000030986/2013³TIBOYU   ³ Ajustado tabela S047 par fase 2 do esocial. ³±±
±±³Alessandro S.³10/01/2014³00000031053/2013³TIBPSG   ³ Fase 2 - Rotina de conversao do campos      ³±±
±±³             ³          ³                ³         ³ RA_TPLOGR, RA_TPCTSAL e RA_PORTDEF.         ³±±
±±³Emerson Camp.³13/01/2014³00000000803/2014³TIFBL9   ³-BRA-Criano nova categoriA S049 - Catego-    ³±±
±±³             ³          ³                ³         ³ria de trabalhadores na fase 2-eSocial       ³±±
±±³Alessandro S.³23/01/2014³00000031053/2013³TIBPSG   ³Ajuste para correto tratamento na tabela S054³±±
±±³             ³          ³                ³         ³alterando informacoes conforme fase 2 eSocial³±±
±±³Glaucia M.   ³25/01/2014³00000002384/2014³TIGMLR   ³ Adicao funcao fGM17Nivel, para verificar se ³±±
±±³             ³          ³                ³         ³ usuario logado tem o nivel de acesso        ³±±
±±³             ³          ³                ³         ³ adequado para uso da rotina.                ³±±
±±³Glaucia M.   ³27/01/2014³00000002384/2014³TIGMLR   ³ Ajustes Adicao funcao fGM17Nivel.           ³±±
±±³Alessandro S.³29/01/2014³00000030986/2013³TIBOYU   ³ Ajustes na tabela S047 - Rubricas.          ³±±
±±³Glaucia M.   ³29/01/2014³00000002384/2014³TIGMLR   ³ Ajustes no campo RA_PORTDEF                 ³±±
±±³Glaucia M.   ³29/01/2014³00000002384/2014³TIGMLR   ³ Inclusao de campos fGM17Nivel.              ³±±
±±³Alessandro S.³31/01/2014³00000031821/2013³TIBZZ9   ³ eSocial - Retirada de Multiplos Vinculos ate³±±
±±³             ³          ³                ³         ³ autorizacao de funcionamento.               ³±±
±±³Glaucia M.   ³03/02/2014³00000034847/2013³TIEFTY   ³ Alterar a tela com nova estrategia aplicacao³±±
±±³             ³          ³                ³         ³ de pacote esocial.                          ³±±
±±³Glaucia M.   ³03/02/2014³00000034847/2013³TIEFTY   ³ Inclusao de validacao das tabelas de manuten³±±
±±³             ³          ³                ³         ³ cao.                                        ³±±    
±±³Marcia MOura ³05/02/2014³                ³TIHO69   ³ Para geracao do CH                          ³±±
±±³Glaucia M.   ³17/02/2014³00000004735/2014³TIISS0   ³ Alteracao fGM17Nivel, para ser executado    ³±±
±±³             ³          ³                ³         ³ TRMA100 e somente qdo eSocial executado.    ³±±
±±³Glaucia M.   ³18/02/2014³00000004960/2014³TIIL14   ³ Modificacao estrategia de aplicacao compati-³±±
±±³             ³          ³                ³         ³ bilizador eSocial. E ajuste fCargaLogr      ³±±
±±³             ³          ³                ³         ³ o qual e usado no ATUESOC.                  ³±±
±±³Glaucia M.   ³25/02/2014³00000004960/2014³TIIL14   ³ Modificacao estrategia de aplicacao compati-³±±
±±³             ³          ³                ³         ³ bilizador eSocial..                         ³±±
±±³Gustavo M.   ³11/03/2014³00000006438/2014³TIKNBC   ³Ajuste para verificar em todas empresas se   ³±±
±±³             ³          ³                ³         ³as fases forem aplicadas.                    ³±±
±±³Alessandro S.³26/03/2014³00000000808/2014³TIFBLF   ³Adicionada funcao fGP17VrTaf para validacao  ³±±
±±³             ³          ³                ³         ³de campos Taf.                               ³±±
±±³Alessandro S.³26/03/2014³00000008946/2014³TPCA16   ³Ajuste na funcao fEFDsocial para validacao da³±±
±±³             ³          ³                ³         ³fase 1.2 eSocial.. 	                    ³±±
±±³Alessandro S.³02/04/2014³00000009431/2014³TPDBFN   ³Adicionada funcao fGp17VlLotpara validar     ³±±
±±³             ³          ³                ³         ³campo CTT_TIPO2    	                    ³±±
±±³Alessandro S.³02/04/2014³00000000808/2014³TIFBLF   ³Ajuste para na funcao fGP17VrTaf para conside³±±
±±³             ³          ³                ³         ³rar o campo C9R..   	                    ³±±
±±³Glaucia M.   ³03/04/2014³00000009062/2014³TIJDY8   ³Inclusao de GetArea e RestArea nas funcoes   ³±±
±±³             ³          ³                ³         ³que nao tinham este controle, e acerto string³±±
±±³Alessandro S.³04/04/2014³00000000805/2014³TIFBLK   ³Ajuste para verificacao da fase 1.2 eSocial. ³±±
±±³Glaucia M.   ³07/04/2014³00000010642/2014³TPFRL6   ³Ajuste na funcao fEFDSocial.                 ³±±
±±³Glaucia M.   ³07/04/2014³00000009920/2014³TPEEA4   ³Ajuste Fase 3 e validacao pre-requisitos TAF.³±±
±±³Glaucia M.   ³14/04/2014³00000000820/2014³TIFBQ5   ³Ajuste Fase 3 e validacao pre-requisitos TAF.³±±
±±³Alessandro S.³06/05/2014³00000013460/2014³TPLEQK   ³Ajuste na validacao de fase eSocial 1.2, pas-³±±
±±³             ³          ³                ³         ³sou a ser utilizada a tabela RFN.            ³±±
±±³Claudinei S. ³09/09/2014³00000021067/2014³TQAHGM   ³Removidas as checagens de aEfd[1] e aEfd[2]. ³±±
±±³Wagner Mobile³22/01/2015³00000021067/2014³TQAHGM   ³Compatibilização com a versão 11 validada    ³±±
±±³Christiane V.³30/07/2015³PCDEF-52364     ³         ³Adaptação nas funções de validação para CTT. ³±±
±±³Raquel Hager ³17/05/2016³                ³TVFFHH   ³Realizado ajuste na condição do Trigger do   ³±±
±±³             ³          ³		        ³          ³RA_LOGRDSC.									³±± 
±±³Raquel Hager³24/08/2016³00000029392/2016³TVTOQD    ³Remoção do uso do parâmetro MV_INTTAF para   ³±±
±±³            ³          ³                 ³          ³release 12.1.7.							    ³±±
±±³Marcia Moura³01/09/2016³                 ³TUWITW    ³Correcoes referentes aos campos Tp Processo  ³±±
±±³            ³          ³                 ³          ³alem disso foi retirado a consitencia de horario³±±
±±³Marcos Cout ³13/04/2016³DRHESOCP-78      ³          ³Compatibilização do E-Social (2.2)          ³±±
±±³Marcos Cout ³17/04/2016³DRHESOCP-93      ³          ³Compatibilização do E-Social (2.2.01)       ³±±
±±³Marcia Moura³27/04/2017³DRHESOCP-38      ³Integracao do TAF - registro s2200                     ³±±
±±³Marcos Cout ³09/05/2017³DRHESOCP-225     ³          ³Realizar a geração do evento S-2300         ³±±
±±³            ³          ³                 ³          ³Compatibilização do eSocial p layout 2.2.01 ³±±
±±³Marcos Cout ³11/05/2017³DRHESOCP-237     ³          ³Ajuste da variavel nIdade para evitar gera- ³±±
±±³            ³          ³                 ³          ³cao de error.log                            ³±±
±±³Marcos Cout ³19/05/2017³DRHESOCP-278     ³          ³Merge de trechos importantes da P11 e P12.16³±±
±±³            ³          ³                 ³          ³Foi criado a função de auxilio do parametro ³±±
±±³            ³          ³                 ³          ³MV_EFDMSG - Exibe a mensagem de XML enviado ³±±
±±³            ³          ³                 ³          ³com sucesso para o TAF.                     ³±±
±±³Marcos Cout ³12/06/2017³DRHESOCP-384     ³          ³War Room (1a Semana) + Merge                ³±±
±±³            ³          ³                 ³          ³Ajustes para retornar os valores de memoria.³±±
±±³Marcos Cout.³13/06/2017³DRHESOCP-363     ³          ³Realizado ajuste necessário para que todos  ³±±
±±³            ³          ³                 ³          ³os campos obrigatórios para o eSocial apa-  ³±±
±±³            ³          ³                 ³          ³reçam na mensagem de confirmação. Realiza-  ³±±
±±³            ³          ³                 ³          ³do ajuste para tratar STATUS "4"            ³±±
±±³Marcos Cout.³14/06/2017³DRHESOCP-419     ³          ³Realizado ajustes para validar status da    ³±±
±±³            ³          ³                 ³          ³rescisão                                    ³±±
±±³Oswaldo L   ³19/06/2017³DRHESOCP-444     ³          ³Ajuste regra do relatorio p/ Deficientes    ³±±
±±³Oswaldo L   ³04/07/17  ³DRHESOCP-552     ³          ³Remover tratativas de campos que passaram   ³±±
±±³            ³          ³                 ³          ³a ser "nao utilizados" no SX3               ³±±
±±³Eduardo Vic ³18/07/17  ³DRHESOCP-617	    ³          ³Ajustes de array aTpAlt e melhoria da rotina³±±
±±³			   ³		  ³				    ³          ³responsavel pelo DE-PARA de erros.			³±±
±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fEFDsocial³ Autor ³ Emerson Campos        ³ Data ³ 12/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por liberar o uso e validacao das       ³±±
±±³          ³ implementacoes e-Social - Fase 1 - Cadastros               ³±±
±±³          ³ Fase 2 eSocial so sera liberada apos implantação da fase 1 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ Em diversas rotinas do modulo SIGAGPE/SIGATRM/SIGAAPT      ³±±
±±³          ³ Valid do campo CTT_TPLOT                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao se aplica.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array com 3 posicoes, de conteudo logico (.T./.F.), para   ³±±
±±³          ³ indicar em qual fase da eSocial, encontra-se o ambiente em ³±±
±±³          ³ uso.                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fEFDSocial()
Local aArea		:= GetArea()
Local aRetorno := {.F.,.F.,.F.,.F.}
Local cEfdAvis := ""
LOCAL lMVEFD := SUPERGETMV("MV_EFD",.F.,.F.)

STATIC aEfd
STATIC lFase1
STATIC lFase2
STATIC lFase3
STATIC lFase4

DEFAULT lFase1	:= (.F.)
DEFAULT lFase2	:= (.F.)
DEFAULT lFase3	:= (.F.)
DEFAULT lFase4	:= (.F.)   

if aEfd <> Nil
	lFase1	:= aEfd[1]
	lFase2	:= aEfd[2]
	lFase3	:= aEfd[3]
	lFase4	:= aEfd[4]
else                                                           
	cEfdAvis:= SuperGetMV("MV_EFDAVIS",.F.,"9")	

	dbSelectArea("SX3")
	SX3->(DbSetorder(2))       
	 
	IF SX3->(dbSeek("RA_NSOCIAL"))  
		lFase1:= lFase2:= lFase3:= lFase4:= .T.  
	ELSEIf SX3->(dbSeek("RA_CLASEST")) 
		lFase1:= lFase2:= lFase3:= .T.   
	elseif SX3->(dbSeek("CTT_TPLOT"))
		lFase1:= lFase2:= .T.         
	Elseif cEfdAvis <> "9"
		lFase1 := .T.
	Endif        

Endif	                               

aRetorno := {lFase1,lFase2,lFase3,lFase4}

RestArea(aArea)
Return (aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fEFDAviso ³ Autor ³ Mauricio MR/Glaucia M ³ Data ³ 06/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função que define o comportamento do sistema conforme a de ³±±
±±³          ³ teccao de inconsistencia para atendimento da eSocial.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Obtem conteudo do parametro MV_EFDAVIS.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ "0" - Exibe aviso, sem impedimento de prosseguimento.      ³±±
±±³          ³ "1" - Exibe aviso e impedide o prosseguimento, se as condi-³±±
±±³          ³       coes noa forem atendidas.                            ³±±
±±³          ³ "2" - Nao emite aviso e sem impedimento de prosseguimento. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fEFDAviso()
Local aArea		:= GetArea()
Local cRetorno := "0"

cRetorno := SuperGetMv( "MV_EFDAVIS" ,NIL, "0" ) //Exibe aviso sem impedimento do prosseguimento

RestArea(aArea)
Return (cRetorno)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fCargaLogr³ Autor ³ Glaucia M.		    ³ Data ³ 14/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Realiza carga das tabelas Logradouros (S54 e S55) e obtem   ³±±
±±³          ³o cod tipo logradouro, descricao tipo logradouro, logradouro³±±
±±³          ³e numero logradouro, usando o conteudo dos campos RA_ENDEREC³±±
±±³          ³e RA_NUMENDE.  eSocial                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fCargaLogr(nOpc) 									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ P11                                  					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fCargaLogr(cRA_ENDERE,cRA_NUMENDE)
Local aArea		:= GetArea()
Local x			:= 0
Local y			:= 0
Local nPos1		:= 0
Local nPos2		:= 0
Local cTipoLogr	:=""
Local cDescLogr	:=""
Local cNumLogr	:=""
Local aLogr		:={}
Local cEnd, cNum
Local aRet:= {"","",""}

If Valtype(aTLogr) != "A"
	aTLogr		:={}

	dbSelectArea("RCC")
	dbSetOrder(1)
	MsSeek(xFilial("RCC")+"S054")
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+"S054"
		aLogr:= {}
		Aadd(aLogr, {Alltrim(Substr(RCC->RCC_CONTEU,4,20))})
		nPriPos := At("|", Alltrim(Substr(RCC->RCC_CONTEU,0,len(RCC->RCC_CONTEU))) )
		cEnd	:= Substr(RCC->RCC_CONTEU,nPriPos,len(RCC->RCC_CONTEU))
		While len(cEnd)> 0
			nPos1	:=	At("|", Substr(cEnd,1,len(cEnd)) )
			nPos2	:=  At("|", Substr(cEnd,nPos1+1,len(cEnd)) )
			If nPos2 == 0
				cEnd:= ""
			Else
				Aadd(aLogr, {Substr(cEnd,nPos1+1,nPos2-1)})
				cEnd	:= Substr(cEnd,nPos1+nPos2,len(cEnd))
			Endif
		End
		Aadd (aTLogr,aLogr)
		dBSkip()
	End
EndIf

If Valtype(aLogrNum) != "A"
	aLogrNum:={}
	cNum := fDescRCC("S055","01",1,2,38,67)
	While len(cNum)> 0
		nPos1	:=	At("|", Substr(cNum,1,len(cNum)) )
		nPos2	:=  At("|", Substr(cNum,nPos1+1,len(cNum)) )
		If nPos2 == 0
			cNum:= ""
		Else
			Aadd(aLogrNum, {Substr(cNum,nPos1+1,nPos2-1)})
			cNum	:= Substr(cNum,nPos1+nPos2,len(cNum))
		Endif
	End
EndIf

If !empty(cRA_ENDERE)
	For x:=1 to len(aTLogr)
		For y:=1 to len(aTLogr[x])
			If at(UPPER(aTLogr[x,y,1]),cRA_ENDERE) == 1
				cTipoLogr:= aTLogr[x,1,1]
				cDescLogr:=ALLTRIM(SUBSTR(cRA_ENDERE,LEN(aTLogr[x,y,1])+1,LEN(cRA_ENDERE)))
				exit
			Endif
		Next y
	Next x
EndIf

If !empty(cRA_NUMENDE)
	cNumLogr :=cRA_NUMENDE
Else
	If !empty(cDescLogr)
		For x:=1 to len(aLogrNum)
			nPos1:= Rat(UPPER(aLogrNum[x,1]),cDescLogr)
			If (nPos1 > 1)
				cNumLogr:= ALLTRIM(SUBSTR(cDescLogr,nPos1+len(aLogrNum[x,1]),len(cDescLogr)))
				cDescLogr:= SUBSTR(cDescLogr,0,nPos1-1)
				Exit
			EndIf
		Next x
	Endif
EndIf

If cDescLogr == ""
	cDescLogr:= cRA_ENDERE
EndIf

aRet:={fDescRCC("S054",cTipoLogr,4,20,1,3),cDescLogr,cNumLogr}

RestArea(aArea)
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17Opt ³ Autor ³ Glaucia M 			³ Data ³ 06/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela que apresenta opcoes de gravacao da tabela  SRA com   ³±±
±±³          ³ reordenacao de campos ou os campos novos na pasta eSocial. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ So estara disponivel enquanto a Fase 2 nao for liberada aos³±±
±±³          ³ Clientes.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 			                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGPM17Opt()

Local oSay1, oSay2, oSay3, oSay4
Local aArea		:= GetArea()
Local nRadio 	:= 1
local lOpt 		:= .F.
Local oRadio, oGroup1,oDlgPerg

Local aAdv1Size			:= {}
Local aInfo1AdvSize		:= {}
Local aObj1Size			:= {}
Local aObj1Coords		:= {}

Local aAdv12Size		:= {}
Local aInfo12AdvSize	:= {}
Local aObj12Size 		:= {}
Local aObj12Coords		:= {}

Local lOk				:= .F.
Local bFecha			:= {||lOk:=.F., oDlgPerg:End()}
Local bOK				:= {||lOk:=.T., oDlgPerg:End()}

aAdv1Size	:= MsAdvSize(,.T.,380)
aInfo1AdvSize	:= { aAdv1Size[1] , aAdv1Size[2] , aAdv1Size[3] , aAdv1Size[4] , 15 , 15}
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. })
aAdd(aObj1Coords , { 000 , 020 , .T. , .F. })
aAdd(aObj1Coords , { 000 , 000 , .T. , .T. })
aAdd(aObj1Coords , { 000 , 020 , .T. , .F. })
aObj1Size	:= MsObjSize( aInfo1AdvSize , aObj1Coords )

aAdv12Size		:= aClone(aObj1Size[3])
aInfo12AdvSize	:= { aAdv12Size[2] , aAdv12Size[1] , aAdv12Size[4] , aAdv12Size[3] , 1 , 1 }
aAdd( aObj12Coords , { 005 , 000 , .F. , .T. } )			//1-Coluna 1
aAdd( aObj12Coords , { 000 , 000 , .T. , .T. } )			//2-Coluna 2
aObj12Size		:= MsObjSize( aInfo12AdvSize , aObj12Coords,,.T. )


DEFINE MSDIALOG oDlgPerg FROM aAdv1Size[7],0 TO aAdv1Size[6],aAdv1Size[5] TITLE OemToAnsi(STR0082) OF oMainWnd PIXEL //"Implantação eSocial:"		
	
	oSay1:= tSay():New(aObj1Size[2,1],aObj1Size[2,2]+5,{||OemToAnsi(STR0089)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"Sua dicionário em uso foi analisado, concluiu-se que não foram efetuadas adaptações para o eSocial,"
	oSay2:= tSay():New(aObj1Size[2,1]+10,aObj1Size[2,2]+5,{||OemToAnsi(STR0090)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"sendo assim iniciaremos a compatibilização do dicionário, para atender ao leiaute 1.1 do eSocial"
	oSay3:= tSay():New(aObj1Size[2,1]+20,aObj1Size[2,2]+5,{||OemToAnsi(STR0091)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"(Publicada através da  CIRCULAR Nº 642, de 6 de janeiro de 2014, da Caixa Econômica Federal,"
	oSay4:= tSay():New(aObj1Size[2,1]+30,aObj1Size[2,2]+5,{||OemToAnsi(STR0092)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"publicada em 7 de janeiro de 2014 no Diário Oficial da União)"

	oRadio := TRadMenu():New (aObj12Size[2,1]+20,aObj12Size[2,2],;
		{	OemToAnsi(STR0007),; 												//'Os campos ja existentes serão reordenados em conjunto com os novos, inclusive com criação de novas abas.'
			OemToAnsi(STR0008)},,oDlgPerg,,,,,,,,300,200,,,,.T.)				//'Os novos campos serão alocados em nova aba eSocial, a ordem dos campos ja existentes nao sera alterada.'

	oRadio:SetOption(1)
	oRadio:bSetGet := {|u|Iif (PCount()==0,nRadio,nRadio:=u)}

	@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup TO aObj1Size[4,3], aObj1Size[4,4]   OF oDlgPerg PIXEL

ACTIVATE MSDIALOG oDlgPerg CENTERED ON INIT EnchoiceBar( oDlgPerg , bOK , bFecha ,NIL, NIL,NIL )

lOpt:= IIf (nRadio==1,.F.,.T.)

If lOK
	aOpt := {1,lOpt}
Else
	aOpt := {9,.F.}
EndIf

RestArea(aArea)
Return aOpt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17Fas ³ Autor ³ Glaucia M 			³ Data ³ 10/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela que apresenta opcoes de gravacao da tabela  SRA com   ³±±
±±³          ³ reordenacao de campos ou os campos novos na pasta eSocial. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ So estara disponivel enquanto a Fase 2 nao for liberada aos³±±
±±³          ³ Clientes.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 			                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17Fas()

Local oSay1, oSay2, oSay3, oSay4, oSay5, oSay6, oSay7
Local aArea		:= GetArea()
local lOpt 		:= .F.
Local oGroup1,oDlgPerg 
Local aAdv1Size			:= {}
Local aInfo1AdvSize		:= {}
Local aObj1Size			:= {}
Local aObj1Coords		:= {}
Local lOk				:= .F.
Local bFecha			:= {||lOk:=.F., oDlgPerg:End()}
Local bOK				:= {||lOk:=.T., oDlgPerg:End()}

aAdv1Size	:= MsAdvSize(,.T.,380)
aInfo1AdvSize	:= { aAdv1Size[1] , aAdv1Size[2] , aAdv1Size[3] , aAdv1Size[4] , 1 , 1}
aAdd(aObj1Coords , { 000 , 000 , .T. , .T. }) //1-
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //2-Say 1
aAdd(aObj1Coords , { 000 , 020 , .T. , .F. }) //3-Say 2
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //4-Say 3
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //5-Say 4
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //6-Say 5
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //7-Say 6
aAdd(aObj1Coords , { 000 , 000 , .T. , .T. }) //8-
aObj1Size	:= MsObjSize( aInfo1AdvSize , aObj1Coords )

DEFINE MSDIALOG oDlgPerg FROM aAdv1Size[7],0 TO aAdv1Size[6],aAdv1Size[5] TITLE OemToAnsi(STR0082) OF oMainWnd PIXEL //"Implantação eSocial:"
				
	oSay1:= tSay():New(aObj1Size[2,1],aObj1Size[2,2]+10,{||OemToAnsi(STR0083)}			,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"Sua Base de Dados em uso foi analisada, concluiu-se que as adaptações para o eSocial já foram realizadas, desta forma"
	oSay2:= tSay():New(aObj1Size[3,1],aObj1Size[3,2]+10,{||OemToAnsi(STR0084)}			,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"iniciaremos agora a compatibilização do dicionário que tem os seguintes objetivos:"
	oSay3:= tSay():New(aObj1Size[4,1],aObj1Size[4,2]+10,{||OemToAnsi(STR0085)}			,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"1-Adaptação para atender ao leiaute eSocial versão 1.1 (Publicada através da  CIRCULAR Nº 642, de 6 de janeiro"
	oSay4:= tSay():New(aObj1Size[5,1],aObj1Size[5,2]+10,{||"  "+OemToAnsi(STR0086)+"."}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"de 2014, da Caixa Econômica Federal, DOU 7 de janeiro de 2014.)"
	oSay5:= tSay():New(aObj1Size[6,1],aObj1Size[6,2]+10,{||OemToAnsi(STR0087)+"."}		,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"2-Inclusão de campos a serem utilizados no eSocial  na Tabela de Centro de Custo"
	oSay6:= tSay():New(aObj1Size[7,1],aObj1Size[7,2]+10,{||OemToAnsi(STR0088)}			,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,15) //"3-Conversão dos dados nas tabelas SRV, SRA e SR8, caso os mesmos já tenham sido inseridos. Maiores informações"
	oSay7:= tSay():New(aObj1Size[8,1],aObj1Size[8,2]+10,{||"  "+OemToAnsi(STR0093)+"."}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,15) //"consulte o boletim"
		
	@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup TO aObj1Size[8,3], aObj1Size[8,4]  OF oDlgPerg PIXEL

ACTIVATE MSDIALOG oDlgPerg CENTERED ON INIT EnchoiceBar( oDlgPerg , bOK , bFecha ,NIL, NIL,NIL )

If lOK
	aOpt := {1,lOpt}
Else
	aOpt := {9,.F.}
EndIf

RestArea(aArea)

Return aOpt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17Cor ³ Autor ³ Glaucia M 			³ Data ³ 17/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela  informa que a fase 1 e 1.1 eSocial foram aplicadas   ³±±
±±³          ³ e ha disponiveis correcoes.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 			                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17Cor()

Local oSay1, oSay2, oSay3, oSay4, oSay5, oSay6, oSay7, oSay8
Local oCheck1
Local oCheck2 
Local lCheck2	:= .F.
Local lCheck1	:= .T.
Local aArea		:= GetArea()
local lOpt 		:= .F.
Local oGroup1,oDlgPerg 
Local aAdv1Size			:= {}
Local aInfo1AdvSize		:= {}
Local aObj1Size			:= {}
Local aObj1Coords		:= {}
Local lOk				:= .F.
Local bFecha			:= {||lOk:=.F., oDlgPerg:End()}
Local bOK				:= {||lOk:=.T., oDlgPerg:End()}
Local aAjustes			:= {}


aAdv1Size	:= MsAdvSize(,.T.,380)
aInfo1AdvSize	:= { aAdv1Size[1] , aAdv1Size[2] , aAdv1Size[3] , aAdv1Size[4] , 1 , 1}
aAdd(aObj1Coords , { 000 , 000 , .T. , .T. }) //1-
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //2-Say 1
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //3-Say 2
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //4-Say 3
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //5-Say 4
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //6-espaco
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //7-check
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //8-Say 5
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //9-Say 6
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //10-Say 7
aAdd(aObj1Coords , { 000 , 010 , .T. , .F. }) //11-Say 8
aAdd(aObj1Coords , { 000 , 000 , .T. , .T. }) //12-
aObj1Size	:= MsObjSize( aInfo1AdvSize , aObj1Coords )

DEFINE MSDIALOG oDlgPerg FROM aAdv1Size[7],0 TO aAdv1Size[6],aAdv1Size[5] TITLE OemToAnsi(STR0082) OF oMainWnd PIXEL //"Implantação eSocial:"
				
	oSay1:= tSay():New(aObj1Size[2,1],aObj1Size[2,2]+10,{||OemToAnsi(STR0096)}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"Sua Base de Dados em uso foi analisada, concluiu-se que as adaptações para o eSocial Fase 1.1 foram aplicadas,"
	oSay2:= tSay():New(aObj1Size[3,1],aObj1Size[3,2]+10,{||OemToAnsi(STR0097)}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10) //"desta forma, realizaremos: "
	
	oCheck1 := TcheckBox():New(aObj1Size[4,1],aObj1Size[4,2]+10,OemToAnsi(STR0098),{|| lCheck1 },oDlgPerg, 300,10,,{|| lCheck1 },,,,,,.T.,,,{||.F.})	//"Ajustes no dicionário de dados das seguintes tabelas: SRA, CTT, RCE e SR8."
	oSay4:= tSay():New(aObj1Size[5,1],aObj1Size[5,2]+25,{||OemToAnsi(STR0099)}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10)	//"Este ajuste será executado independentemente da opção abaixo, ao pressionar o botão 'CONFIRMAR'."
		
	oCheck2 := TcheckBox():New(aObj1Size[7,1],aObj1Size[7,2]+10,OemToAnsi(STR0100),{|| lCheck2  },oDlgPerg, 300,10,,{|| lCheck2:=!lCheck2 },,,,,,.T.,,,)	//"OPCIONALMENTE: Ajustes na conversão do tipo de logradouros, realizados no eSocial Fase 1.1."
	
	oSay5:= tSay():New(aObj1Size[8,1],aObj1Size[8,2]+25,{||OemToAnsi(STR0101)}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10)	//"IMPORTANTE: Só MARQUE este item se o campo Tipo de Logradouro (RA_LOGRTP) 'NÃO FOI ALTERADO' " 
	oSay6:= tSay():New(aObj1Size[9,1],aObj1Size[9,2]+25,{||OemToAnsi(STR0102)}	,oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10)	//"no cadastro de Funcionários, após a execução do compatibilizador eSocial Fase 1.1., pois " 
	oSay7:= tSay():New(aObj1Size[10,1],aObj1Size[10,2]+25,{||OemToAnsi(STR0103)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10)	//"o campo será regravado com o Tipo de Logradouro extraído do campo de Endereço (RA_ENDEREC)."
	oSay8:= tSay():New(aObj1Size[11,1],aObj1Size[11,2]+25,{||OemToAnsi(STR0104)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,300,10)	//"Esta extração de Tipo de Logradouro, utilizaremos as abreviação da tabela S054."
			
	@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup TO aObj1Size[12,3], aObj1Size[12,4]  OF oDlgPerg PIXEL

ACTIVATE MSDIALOG oDlgPerg CENTERED ON INIT EnchoiceBar( oDlgPerg , bOK , bFecha ,NIL, NIL,NIL )

If lOK
	aOpt := {1,lOpt, lCheck2 }
Else
	aOpt := {9,.F.}
EndIf

RestArea(aArea)

Return aOpt


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17FPAS³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador do campo CTT_SIT                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Cadastro Centro Custo - Tomador                  ³±±
±±³          ³ Rotina CTBA030 - Tabela 4 eSocial                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	cFPAS - Codigo FPAS e cCODTER-Codigo terceiros	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17FPAS(cFPAS,cCODTER)

Local aArea			:= GetArea()
Local cSituacao		:= ""

If !EMPTY(cFPAS) .AND. !EMPTY(cCODTER)
	dbSelectArea("C8A")
	C8A->(dbSetOrder(2))
	C8A->(DbGotop())
	While !(C8A->( EOF() ))
		If (ALLTRIM(cFPAS) == ALLTRIM(C8A->C8A_CDFPAS) .AND. ALLTRIM(cCODTER) ==  ALLTRIM(C8A->C8A_CODTER) .AND. (C8A->C8A_VALIDA>=Ddatabase .OR. EMPTY(C8A->C8A_VALIDA)))
			cSituacao:= SUBSTR(C8A->C8A_SITCTB,1,70)
			Exit
		Endif
		C8A->(DbSkip())
	End
EndIf

RestArea(aArea)
Return cSituacao


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17LOT ³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador do campo CTT_SIT                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Cadastro Centro Custo - Tomador                  ³±±
±±³          ³ Rotina CTBA030 - Tabela 10 eSocial                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	cTpLotacao - Codigo Tipo de Lotacao         	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17LOT(cTpLotacao)

Local aArea			:= GetArea()
Local cLotDescr		:= ""

If !EMPTY(cTpLotacao)
	dbSelectArea("RCC")
	dbSetOrder(1)
	MsSeek(xFilial("RCC")+"S057")
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+"S057"
		If ALLTRIM(cTpLotacao) == SUBS(RCC->RCC_CONTEU, 1, 2)
			cLotDescr	:= SUBSTR(RCC->RCC_CONTEU,3,70)
			Exit
		Endif
		RCC->(DbSkip())
	End
EndIf

RestArea(aArea)
Return cLotDescr


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17vLT ³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo CTT_TPLOT                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Cadastro Centro Custo - Tomador                  ³±±
±±³          ³ Rotina CTBA030 - Tabela 10 eSocial                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	cTpLotacao - Codigo Tipo de Lotacao         	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17vLT(cTpLotacao)

Local aArea			:= GetArea()
Local lRet			:= .F.

If !EMPTY(cTpLotacao)
	dbSelectArea("RCC")
	dbSetOrder(1)
	MsSeek(xFilial("RCC")+"S057")
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+"S057"
		If ALLTRIM(cTpLotacao) == SUBS(RCC->RCC_CONTEU, 1, 2)
			lRet:= .T.
			Exit
		Endif
		RCC->(DbSkip())
	End
EndIf

If !lRet
	Help( ,, 'HELP',,OemToAnsi(STR0026) , 1, 0 )	//"Tipo de Lotação Inválida"
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17INSC³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validador de Tipo de Incricao x Inscricao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial -  Tabela 5                                        ³±±
±±³          ³ Rotina CTBA030 -                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	cTpIns - Tipo de Inscricao 1/2/3/4                        ³±±
±±³          ³ 	cInsc -  A inscricao correspondente ao Tipo               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGPM17INSC(cTpIns,cInsc)
Local aArea		:= GetArea()
Local lRet		:=	.T.

If cTpIns =="1"
	If (cInsc =='00000000000000') .OR. (EMPTY(cInsc)) .OR. (LEN(cInsc) < 14) .OR. !(CNPJ(cInsc))
		Help( ,, 'HELP',,OemToAnsi(STR0025) , 1, 0 )		//"Inscrição inválida ou incompatível com o Tipo."
		lRet	:=  .F.
	EndIf
ElseIf cTpIns =="2"
	If empty(cInsc) .OR. !(ChkCPF(cInsc))
		lRet 	:= 	.F.
	EndIf
EndIf

RestArea(aArea)
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGPM17TAF ³ Autor ³ Glaucia Messina       ³ Data ³ 29/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por verificar se o TAF esta em uso      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao se aplica.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17TAF()
Local aArea		:= GetArea()
Local lRetorno := .F.

dbSelectArea("SX3")
DbSetorder(2)

lRetorno := SX3->(dbSeek("C8A_CDFPAS"))

RestArea(aArea)
Return (lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGP17vFPAS³ Autor ³ Glaucia M 			³ Data ³ 30/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valid do campo CTT_FPAS                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Cadastro Centro Custo - Tomador                  ³±±
±±³          ³ Rotina CTBA030 - Tabela 4 eSocial                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	cFPAS - Codigo FPAS e cCODTER-Codigo terceiros	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGP17vFPAS(cFPAS,cCODTER)

Local aArea			:= GetArea()
Local lRet			:= .F.

If !EMPTY(cFPAS) .AND. !EMPTY(cCODTER)
	dbSelectArea("C8A")
	C8A->(dbSetOrder(2))
	C8A->(DbGotop())
	While !(C8A->( EOF() ))
		If (ALLTRIM(cFPAS) == ALLTRIM(C8A->C8A_CDFPAS) .AND. ALLTRIM(cCODTER) ==  ALLTRIM(C8A->C8A_CODTER) .AND. (C8A->C8A_VALIDA>=Ddatabase .OR. EMPTY(C8A->C8A_VALIDA)))
			lRet			:= .T.
			Exit
		Endif
		C8A->(DbSkip())
	End
EndIf
RestArea(aArea)

If !lRet
	Help( ,, 'HELP',,OemToAnsi(STR0024) , 1, 0 ) //"Código FPAS inválido.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGPM17LGR ³ Autor ³ Glaucia M.		    ³ Data ³ 05/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Regra gatilho logradouros.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fGPM17LGR()											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao se aplica.				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEA010/ CTBA030  - Regra Gatilhos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fGPM17LGR(cLOGRTP,cLogrDSC,cLOGRTPD)

Local aArea		:= GetArea()
Local cLOGRabrv	:= ""
Local cReturn	:=''
DEFAULT cLOGRTP		:= ALLTRIM(M->RA_LOGRTP)
DEFAULT cLogrDSC 	:= ALLTRIM(M->RA_LOGRDSC)
DEFAULT cLOGRTPD	:= ALLTRIM(M->RA_LOGRTPD)

cLOGRabrv	:=	ALLTRIM(fDescRCC('S054',cLOGRTP,1,3,24,10))
	
nPosIni:= AT("|",cLOGRabrv)
nPosFim:= AT("|",SUBSTR(cLOGRabrv,nPosIni+1,(len(cLOGRabrv)-1)))
cLOGRabrv:= SUBSTR(cLOGRabrv,nPosIni+1,nPosFim-1)

If !EMPTY(cLOGRTP)
	If !EMPTY(cLOGRabrv)
		cReturn := SUBSTR(cLOGRabrv + " "+cLogrDSC,1,30)
	Else
		cReturn := SUBSTR(cLOGRTPD + " "+cLogrDSC,1,30)
	EndIf
EndIf

If EMPTY(cReturn)
	cReturn := SUBSTR(cLogrDSC,1,30)
EndIf

RestArea(aArea)

Return( cReturn )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGPM17LGC ³ Autor ³ Glaucia M.		    ³ Data ³ 05/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Condicao para executar gatilhos de logradouro.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fGPM17LGC()											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao aplica.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEA010/ CTBA030  - Condicao Gatilhos                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fGPM17LGC(cLogrDSC,cEnderec)

Local aArea		:=GetArea()
Local lRet 		:= .F.
Local lIsEquals := .F.

DEFAULT cLogrDSC := ALLTRIM(M->RA_LOGRDSC)
DEFAULT cEnderec := ALLTRIM(M->RA_ENDEREC)

// - Variável para ativar o gatilho caso o conteúdo dos campos RA_LOGRDSC e RA_ENDEREC sejam iguais
// - e houver alteração no RA_LOGRDSC, fazendo assim o trigger para o campo RA_ENDEREC.
lIsEquals := !( Alltrim(cLogrDSC) == Alltrim(cEnderec) )
 
If !EMPTY(cLogrDSC) .AND. (EMPTY(cEnderec) .OR. (AT(SUBSTR(cLogrDSC,1,15),cEnderec )) > 0 .Or. lIsEquals)   
	lRet := .T.
EndIf

RestArea(aArea)

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updRubrSRV ³ Autor ³ Emerson Campos        ³ Data ³04/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza campo RV_NATUREZ com a novas rubricas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function updRubrSRV()
Local aArea       	:= GetArea()
Local lRet        	:= .F.
Local lAlter		:= .F.
Local aRubr			:= {}
Local aDePara		:= {}
Local nPos			:= 0
Local nTam 			:= 0
lOkFs2				:= .F.

DbSelectArea("RCC")
DbSetOrder(1)
dbSeek(xFilial("RCC") + "S047")
While RCC->(!EOF()) .AND. xFilial('RCC') + "S047" == RCC->RCC_FILIAL+RCC->RCC_CODIGO
	If AllTrim(Substr(RCC->RCC_CONTEU,1,50)) == '1001Vencimento, soldo, subsidio' 
		lOkFs2	:= .T.
		Exit	
	EndIf 
	RCC->(DbSkip())                  
EndDo


If lOkFs2
	aAdd( aDePara, {'1213','1225'})
	
	//aAdd(aRubr,{DE,      PARA, "Em branco Exclui/com texto altera",      [.T.-Inclui][.F.-Altera/Exclui]})	
	aAdd( aRubr, {'001', '1000', 'Salário, vencimento, soldo ou subsídio'})
	aAdd( aRubr, {'002', '1002', 'Descanso semanal remunerado - DSR'})
	aAdd( aRubr, {'003', '1003', 'Horas extraordinárias'})
	aAdd( aRubr, {'004', '1004', 'Horas extraordinárias - Indenização de banco de horas'})
	aAdd( aRubr, {'005', '1005', 'Direito de arena'})
	aAdd( aRubr, {'006', '1006', 'Intervalos intra e inter jornadas não concedidos'})
	aAdd( aRubr, {'007', '1007', 'Luvas e premiações'})
	aAdd( aRubr, {'008', '1009', 'Salário-família - complemento'})
	aAdd( aRubr, {'009', '1010', 'Salário in natura - pagos em bens ou serviços'})
	aAdd( aRubr, {'010', '1011', 'Sobreaviso e prontidão'})
	aAdd( aRubr, {'011', '1020', 'Férias - gozadas'})
	aAdd( aRubr, {'012', '1021', 'Férias - abono ou gratificação de férias superior a 20 dias'})
	aAdd( aRubr, {'013', '1022', 'Férias - abono ou gratificação de férias não excedente a 20 dias'})
	aAdd( aRubr, {'014', '1023', 'Férias - abono pecuniário'})
	aAdd( aRubr, {'015', '1024', 'Férias - o dobro na vigência do contrato'})
	aAdd( aRubr, {'016', '1040', 'Licença-prêmio'})
	aAdd( aRubr, {'017', '1041', 'Licença-prêmio indenizada'})
	aAdd( aRubr, {'018', '1050', 'Remuneração de dias de afastamento'})
	aAdd( aRubr, {'019', '1080', 'Stock Option'})
	aAdd( aRubr, {'020', '1099', 'Outras verbas salariais'})
	aAdd( aRubr, {'021', '1201', 'Adicional de função / cargo confiança'})
	aAdd( aRubr, {'022', '1202', 'Adicional de insalubridade'})
	aAdd( aRubr, {'023', '1203', 'Adicional de periculosidade'})
	aAdd( aRubr, {'024', '1204', 'Adicional de transferência'})
	aAdd( aRubr, {'025', '1205', 'Adicional noturno'})
	aAdd( aRubr, {'026', '1206', 'Adicional por tempo de serviço'})
	aAdd( aRubr, {'027', '1207', 'Comissões, porcentagens, produção'})
	aAdd( aRubr, {'028', '1208', 'Gueltas ou gorjetas - repassadas por fornecedores ou clientes'})
	aAdd( aRubr, {'029', '1209', 'Gueltas ou gorjetas - repassadas pelo empregador'})
	aAdd( aRubr, {'030', '1210', 'Gratificação por acordo ou convenção coletiva'})
	aAdd( aRubr, {'031', '1211', 'Gratificações'})
	aAdd( aRubr, {'032', '1212', 'Gratificações ou outras verbas de natureza permanente'})
	aAdd( aRubr, {'033', '1213', 'Gratificações ou outras verbas de natureza transitória'})
	aAdd( aRubr, {'034', '1214', 'Adicional de penosidade'})
	aAdd( aRubr, {'035', '1215', 'Adicional de unidocência'})
	aAdd( aRubr, {'036', '1225', 'Quebra de caixa'})
	aAdd( aRubr, {'037', '1230', 'Remuneração do dirigente sindical'})
	aAdd( aRubr, {'038', '1299', 'Outros adicionais'})
	aAdd( aRubr, {'039', '1300', 'PLR - Participação em Lucros ou Resultados'})
	aAdd( aRubr, {'040', '1350', 'Bolsa de estudo - estagiário'})
	aAdd( aRubr, {'041', '1351', 'Bolsa de estudo - médico residente'})
	aAdd( aRubr, {'042', '1352', 'Bolsa de estudo ou pesquisa'})
	aAdd( aRubr, {'043', '1401', 'Abono'})
	aAdd( aRubr, {'044', '1402', 'Abono PIS / PASEP'})
	aAdd( aRubr, {'045', '1403', 'Abono legal'})
	aAdd( aRubr, {'046', '1404', 'Auxílio babá'})
	aAdd( aRubr, {'047', '1405', 'Assistência médica'})
	aAdd( aRubr, {'048', '1406', 'Auxílio-creche'})
	aAdd( aRubr, {'049', '1407', 'Auxílio-educação'})
	aAdd( aRubr, {'050', '1409', 'Salário-família'})
	aAdd( aRubr, {'051', '1410', 'Auxílio - Locais de difícil acesso'})
	aAdd( aRubr, {'052', '1601', 'Ajuda de custo - aeronauta'})
	aAdd( aRubr, {'053', '1602', 'Ajuda de custo de transferência'})
	aAdd( aRubr, {'054', '1620', 'Ressarcimento de despesas pelo uso de veículo próprio'})
	aAdd( aRubr, {'055', '1621', 'Ressarcimento de despesas de viagem, exceto despesas com veículos'})
	aAdd( aRubr, {'056', '1623', 'Ressarcimento de provisão'})
	aAdd( aRubr, {'057', '1629', 'Ressarcimento de outras despesas'})
	aAdd( aRubr, {'058', '1651', 'Diárias de viagem - até 50% do salário'})
	aAdd( aRubr, {'059', '1652', 'Diárias de viagem - acima de 50% do salário'})
	aAdd( aRubr, {'060', '1801', 'Alimentação'})
	aAdd( aRubr, {'061', '1802', 'Etapas (marítimos)'})
	aAdd( aRubr, {'062', '1805', 'Moradia'})
	aAdd( aRubr, {'063', '1810', 'Transporte'})
	aAdd( aRubr, {'064', '2501', 'Prêmios'})
	aAdd( aRubr, {'065', '2510', 'Direitos autorais e intelectuais'})
	aAdd( aRubr, {'066', '2801', 'Quarentena remunerada'})
	aAdd( aRubr, {'067', '2901', 'Empréstimos'})
	aAdd( aRubr, {'068', '2902', 'Vestuário e equipamentos'})
	aAdd( aRubr, {'069', '2920', 'Reembolsos diversos'})
	aAdd( aRubr, {'070', '2930', 'Insuficiência de saldo'})
	aAdd( aRubr, {'071', '2999', 'Arredondamentos'})
	aAdd( aRubr, {'072', '3501', 'Remuneração por prestação de serviços'})
	aAdd( aRubr, {'073', '3505', 'Retiradas (pró-labore) de diretores empregados'})
	aAdd( aRubr, {'074', '3506', 'Retiradas (pró-labore) de diretores não empregados'})
	aAdd( aRubr, {'075', '3508', 'Retiradas (pró-labore) de proprietários ou sócios'})
	aAdd( aRubr, {'076', '3509', 'Honorários a conselheiros'})
	aAdd( aRubr, {'077', '3520', 'Remuneração de cooperado'})
	aAdd( aRubr, {'078', '4010', 'Complementação salarial de auxílio-doença'})
	aAdd( aRubr, {'079', '4050', 'Salário maternidade'})
	aAdd( aRubr, {'080', '4051', 'Salário maternidade - 13° salário'})
	aAdd( aRubr, {'081', '5001', '13º salário'})
	aAdd( aRubr, {'082', '5005', '13° salário complementar'})
	aAdd( aRubr, {'083', '5501', 'Adiantamento de salário'})
	aAdd( aRubr, {'084', '5504', '13º salário - Adiantamento'})
	aAdd( aRubr, {'085', '5510', 'Adiantamento de benefícios previdenciários'})
	aAdd( aRubr, {'086', '6000', 'Saldo de salários na rescisão contratual'})
	aAdd( aRubr, {'087', '6001', '13º salário relativo ao aviso-prévio indenizado'})
	aAdd( aRubr, {'088', '6002', '13° salário proporcional na rescisão'})
	aAdd( aRubr, {'089', '6003', 'Indenização compensatória do aviso-prévio'})
	aAdd( aRubr, {'090', '6004', 'Férias - o dobro na rescisão'})
	aAdd( aRubr, {'091', '6006', 'Férias proporcionais'})
	aAdd( aRubr, {'092', '6007', 'Férias vencidas na rescisão'})
	aAdd( aRubr, {'093', '6101', 'Indenização compensatória - multa rescisória 20 ou 40% (CF/88)'})
	aAdd( aRubr, {'094', '6102', 'Indenização do art. 9º lei nº 7.238/84'})
	aAdd( aRubr, {'095', '6103', 'Indenização do art. 14 da lei nº 5.889, de 8 de junho de 1973'})
	aAdd( aRubr, {'096', '6104', 'Indenização do art. 479 da CLT'})
	aAdd( aRubr, {'097', '6105', 'Indenização recebida a título de incentivo a demissão'})
	aAdd( aRubr, {'098', '6106', 'Multa do art. 477 da CLT'})
	aAdd( aRubr, {'099', '6107', 'Indenização por quebra de estabilidade'})
	aAdd( aRubr, {'100', '6129', 'Outras Indenizações'})
	aAdd( aRubr, {'101', '6901', 'Desconto do aviso-prévio'})
	aAdd( aRubr, {'102', '6904', 'Multa prevista no art. 480 da CLT'})
	aAdd( aRubr, {'103', '7001', 'Proventos'})
	aAdd( aRubr, {'104', '7002', 'Proventos - Pensão por morte Civil'})
	aAdd( aRubr, {'105', '7003', 'Proventos - Reserva'})
	aAdd( aRubr, {'106', '7004', 'Proventos - Reforma'})
	aAdd( aRubr, {'107', '7005', 'Pensão Militar'})
	aAdd( aRubr, {'108', '9200', 'Desconto de Adiantamentos'})
	aAdd( aRubr, {'109', '9201', 'Contribuição Previdenciária'})
	aAdd( aRubr, {'110', '9203', 'Imposto de renda retido na fonte'})
	aAdd( aRubr, {'111', '9205', 'Provisão de contribuição previdenciária e IRRF'})
	aAdd( aRubr, {'112', '9208', 'Atrasos ( Descontinuado a partir do Layout 2.2 )'})
	aAdd( aRubr, {'113', '9209', 'Faltas ou atrasos'})
	aAdd( aRubr, {'114', '9210', 'DSR s/faltas e atrasos'})
	aAdd( aRubr, {'115', '9211', 'Faltas e atrasos - estagiários ( Descontinuado a partir do Layout 2.2 )'})
	aAdd( aRubr, {'116', '9213', 'Pensão alimentícia'})
	aAdd( aRubr, {'117', '9214', '13° salário - desconto de adiantamento'})
	aAdd( aRubr, {'118', '9216', 'Desconto de vale-transporte'})
	aAdd( aRubr, {'119', '9217', 'Contribuição a Outras Entidades e Fundos'})
	aAdd( aRubr, {'120', '9218', 'Retenções judiciais'})
	aAdd( aRubr, {'121', '9219', 'Desconto de assistência médica ou odontológica'})
	aAdd( aRubr, {'122', '9220', 'Alimentação - desconto'})
	aAdd( aRubr, {'123', '9221', 'Desconto de férias'})
	aAdd( aRubr, {'124', '9222', 'Desconto de outros impostos e contribuições'})
	aAdd( aRubr, {'125', '9223', 'Previdência complementar - parte do empregado'})
	aAdd( aRubr, {'126', '9224', 'FAPI - parte do empregado'})
	aAdd( aRubr, {'127', '9225', 'Previdência complementar - parte do servidor'})
	aAdd( aRubr, {'128', '9226', 'Desconto de férias - abono'})
	aAdd( aRubr, {'129', '9230', 'Contribuição Sindical - Compulsória'})
	aAdd( aRubr, {'130', '9231', 'Contribuição Sindical - Associativa'})
	aAdd( aRubr, {'131', '9232', 'Contribuição Sindical - Assistencial'})
	aAdd( aRubr, {'132', '9233', 'Contribuição sindical - Confederativa'})
	aAdd( aRubr, {'133', '9250', 'Seguro de vida - desconto'})
	aAdd( aRubr, {'134', '9254', 'Empréstimos consignados - desconto'})
	aAdd( aRubr, {'135', '9255', 'Empréstimos do empregador - desconto'})
	aAdd( aRubr, {'136', '9258', 'Convênios'})
	aAdd( aRubr, {'137', '9270', 'Danos e prejuízos causados pelo trabalhador'})
	aAdd( aRubr, {'138', '9290', 'Desconto de pagamento indevido em meses anteriores'})
	aAdd( aRubr, {'139', '9299', 'Outros descontos'})
	aAdd( aRubr, {'140', '9901', 'Base de cálculo da contribuição previdenciária'})
	aAdd( aRubr, {'141', '9902', 'Total da base de cálculo do FGTS'})
	aAdd( aRubr, {'142', '9903', 'Total da base de cálculo do IRRF'})
	aAdd( aRubr, {'143', '9904', 'Total da base de cálculo do FGTS rescisório'})
	aAdd( aRubr, {'144', '9905', 'Serviço militar'})
	aAdd( aRubr, {'145', '9906', 'Remuneração no exterior'})
	aAdd( aRubr, {'146', '9908', 'FGTS - depósito'})
	aAdd( aRubr, {'147', '9910', 'Seguros'})
	aAdd( aRubr, {'148', '9911', 'Assistência Médica'})
	aAdd( aRubr, {'149', '9930', 'Salário maternidade pago pela Previdência Social'})
	aAdd( aRubr, {'150', '9931', '13° salário maternidade pago pela Previdência Social'})
	aAdd( aRubr, {'151', '9932', 'Auxílio-doença acidentário'})
	aAdd( aRubr, {'152', '9933', 'Auxílio-doença'})
	aAdd( aRubr, {'153', '9938', 'Isenção IRRF - 65 anos'})
	aAdd( aRubr, {'154', '9939', 'Outros valores tributáveis'})
	aAdd( aRubr, {'155', '9950', 'Horas extraordinárias - Banco de horas'})
	aAdd( aRubr, {'156', '9951', 'Horas compensadas - Banco de horas'})
	aAdd( aRubr, {'157', '9989', 'Outros valores informativos'})
					  
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
	cTexto += STR0044 + Chr(13) + Chr(10)	//"Iniciando a analise das rubricas salvas na tabela SRV..." 

	DbSelectArea( "SRV" )
	DbGoTop()
	While SRV->(!Eof())
		nPos	:= 0	  
		nPos 	:= aScan(aDePara,{|x| AllTrim(x[1]) == SRV->RV_NATUREZ})
		If nPos > 0				
				lAlter	:= .T.		
				If SRV->RV_NATUREZ	$ "3502*6013"
					cTexto +=	"***************"+STR0045+"***************" +Chr(13) + Chr(10) + STR0046 +SRV->RV_FILIAL+SRV->RV_COD+ "."+Chr(13) + Chr(10) //"As naturezas 3502 e 6013 deixaram de existir na tabela de Rubricas do eSocial e não tem outra equivalente, então avalie no registro da tabela SRV (Filil+Cod.Verba): " 
					RecLock("SRV",.F.)
						SRV->RV_NATUREZ := "    "
					MsUnlock()
				Else
					cTexto +=	STR0047+SRV->RV_FILIAL+SRV->RV_COD+ STR0048 +SRV->RV_NATUREZ+STR0049+aDePara[nPos,2]+Chr(13) + Chr(10)//"O registro da tabela SRV (Filil+Cod.Verba): "### ", foi alterada a natureza de: " ###" para:"
					RecLock("SRV",.F.)
						SRV->RV_NATUREZ := aDePara[nPos,2]
					MsUnlock()
				EndIf				
		EndIf
		SRV->(DbSkip())
	EndDo

	If lAlter
		cTexto += STR0050 + Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Fim das alterações na tabela SRV..."
	Else
		cTexto += STR0051+ Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Não ocorreu alteração na tabela SRV..."
	EndIf
	
	lAlter	:= .F.
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	dbSeek(xFilial("RCC") + "S047")
	While RCC->(!EOF()) .AND. xFilial('RCC') + "S047" == RCC->RCC_FILIAL+RCC->RCC_CODIGO		
		//Deleta todas as rubricas relativas a fase 1	 
		If AllTrim(RCC->RCC_CODIGO) == "S047"
			RCC->(RecLock("RCC",.F.))
			RCC->( dbDelete() )
			RCC->( MsUnlock() )
		EndIf
		RCC->(dbSkip())
	Enddo
	
	//Recrio a novas rubricas relativas a fase 2
	nTam := Len(aRubr)
	For nPos := 1 To nTam
		lAlter	:= .T.		   	
	   	RecLock('RCC',.T.)
		RCC->RCC_FILIAL := xFilial("RCC")
		RCC->RCC_CODIGO := 'S047'
		RCC->RCC_FIL    := Replicate( " ", Len( xFilial("RCC") ) )
		RCC->RCC_CHAVE  := '      '
		RCC->RCC_SEQUEN := aRubr[nPos,1]
		RCC->RCC_CONTEU := aRubr[nPos,2]+aRubr[nPos,3]
		MsUnLock()	
	Next nI
	
	If lAlter
		cTexto += STR0052 + Chr(13) + Chr(10) //"A tabela auxiliar S047 - Natureza das rubricas foi atualizado com sucesso na tabela RCC."   
	Else
		cTexto += STR0053 + Chr(13) + Chr(10)
	EndIf
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
	RCC->(DbCloseArea())
EndIf
RestArea(aArea)
lRet := .T.
Return (lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updDeslSRV ³ Autor ³ Emerson Campos        ³ Data ³04/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atauliza a tabela de parametro X32 - Mot de desligamento    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function updDeslSRX()
Local aArea       	:= GetArea()
Local lRet        	:= .F.
Local lAlter		:= .F.
Local aDeslig		:= {}
Local cTip			:= '32'
Local nPosicao		:= 0
Local nQuantos		:= 0
Local cTexto:=""

If lOkFs2
	//aAdd( aDeslig, { "COD", "Descricao", [.T. Inclui / .F. Altera] })
	aAdd(aDeslig, {"2", "202 - Rescisão sem justa causa, por iniciativa do empregador;", .F.})
	aAdd(aDeslig, {"Z", "I18 - Aposentadoria Compulsória;", .F.})
	
	
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
		
	dbSelectArea("SR5")
	SR5->(dbSetOrder(1))
	
	dbSelectArea("SRX")
	SRX->(dbSetOrder(1))
	SRX->(dbSeek( xFilial('SRX') + cTip ))
	While SRX->(!Eof()) .And. SRX->RX_FILIAL == xFilial('SRX') .And. SRX->RX_TIP == cTip
		
		If SRX->RX_TIP == "32"	
			
			If SR5->( dbSeek( RhTamFilial(xFilial('SR5')) + "X320126" ) )
				If Alltrim(SR5->R5_CAMPO) == "X32_MOTDES"
					nPosicao := SR5->R5_DE
					nQuantos := SR5->R5_QUANTOS
				EndIf
			EndIf
			
			If SubStr(SRX->RX_TXT,nPosicao,nQuantos) == "Z"
				lAlter	:= .T.
				cTexto +=	"No parâmetro "+SRX->RX_TIP+" "+"Tipo Rescisão:"+Alltrim(SRX->RX_COD)+" "+"o campo 'Mot eSocial' alteramos o conteúdo de 'Z' para vazio, pois este código não exite mais no eSocial. Por favor reavaliar este cadastro." + Chr(13) + Chr(10) 
		
				SRX->(RecLock("SRX",.F.))
				SRX->RX_TXT	:=  SubStr(SRX->RX_TXT,1 ,(nPosicao-1))+" "
				SRX->( MsUnlock() )
			EndIf		
	    EndIf
		
		SRX->(dbSkip())
	EndDo
	
	If lAlter
		cTexto += STR0057 + Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Fim das alterações na tabela SRX."
	Else
		cTexto := ""
	EndIf
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	dbSeek(xFilial("RCC") + "S056")
	While RCC->(!EOF()) .AND. xFilial('RCC') + "S056" == RCC->RCC_FILIAL+RCC->RCC_CODIGO		
		//Deleta todos motivos de desligamento relativos a fase 1	 
		If AllTrim(RCC->RCC_CODIGO) == "S056"
			RCC->(RecLock("RCC",.F.))
			RCC->( dbDelete() )
			RCC->( MsUnlock() )
		EndIf
		RCC->(dbSkip())
	Enddo
	
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
	RCC->(DbCloseArea())	
	SRX->(DbCloseArea())
	SR5->(DbCloseArea())
EndIf
RestArea(aArea)
lRet := .T.
Return (cTexto)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updMotAfast³ Autor ³ Emerson Campos        ³ Data ³04/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza campo R8_TPEFD com os novos Mot. Afastamento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function updMotAfast() 
Local aArea       	:= GetArea()
Local lRet        	:= .F.
Local lAlter		:= .F.
Local aMotAfast		:= {}
Local nPos			:= 0
Local nTam			:= 0
Local cQuery 	 	:= ""

If lOkFs2
	//aAdd(aMotAfast, {"DE","PARA","Descrição",[.T. Inclui / .F. Altera], [.T. Exclui / .F. Não Exclui]})
	aAdd(aMotAfast, {"08","06","Aborto não criminoso;",.F.})
	aAdd(aMotAfast, {"09","06","Prestação de Serviço Militar",.F.})
	aAdd(aMotAfast, {"10","06","Exercício de mandato sindical",.F.})
	aAdd(aMotAfast, {"11","08","Licença sem Vencimentos;",.F.})
	aAdd(aMotAfast, {"12","09","Exercício de mandato eleitoral;",.F.})
	aAdd(aMotAfast, {"13","10","Participação de curso ou programa de qualificação - Art. 476A da CLT",.F.})
	aAdd(aMotAfast, {"14","11","Aposentadoria por Invalidez;",.F.})
	aAdd(aMotAfast, {"15","12","Gozo de férias;",.F.})
	aAdd(aMotAfast, {"16","13","Cessão de Trabalhador",.F.})
	aAdd(aMotAfast, {"17","14","Cárcere;",.F.})
	aAdd(aMotAfast, {"18","15","",})
	aAdd(aMotAfast, {"19","16","",})
	aAdd(aMotAfast, {"20","17","",})
	
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
	cTexto += STR0061 + Chr(13) + Chr(10)   //"Iniciando a analise dos motivos de afastamentos salvos na tabela SR8..."
   
	#IFDEF TOP
		nTam := Len(aMotAfast)
		For nPos := 1 To nTam
			cQuery := ""
			cQuery += " UPDATE " +RetSQLName( "SR8" )+ " SET R8_TPEFD = '"+ aMotAfast[nPos,2] +"'"                                             
			cQuery += " WHERE  R8_FILIAL = '" + xFilial("SR8") + "'"
			cQuery += " AND R8_TPEFD ='"+ aMotAfast[nPos,1] +"'"
			cQuery += " AND D_E_L_E_T_ = ' ' "
		
			If (TCSQLExec(cQuery) < 0)
				MsgAlert(STR0004 + TCSQLError())
			Else
				lAlter	:= .T.
				cTexto += STR0071 + " " + aMotAfast[nPos,1] + " " + STR0072 + " " + aMotAfast[nPos,2] + Chr(13) + Chr(10) // "O Motivo de Afastamento:" + aMotAfast[nPos,1] + "foi alterado para:" + aMotAfast[nPos,2]
			EndIf		
		Next nPos
		
		TcRefresh(RetSqlName("SR8")) 
	#ELSE
		DbSelectArea( "SR8" )
		DbGoTop()
		While SR8->(!Eof())
			nPos	:= 0	  
			nPos 	:= aScan(aMotAfast,{|x| AllTrim(x[1]) == SR8->R8_TPEFD})
			If nPos > 0			
				lAlter	:= .T.
				cTexto +=	STR0062 + SR8->R8_FILIAL+SR8->R8_MAT+DTOS(SR8->R8_DATAINI)+SR8->R8_TIPO + STR0063 + SR8->R8_TPEFD + STR0049 + aMotAfast[nPos][2]+Chr(13) + Chr(10) //"O registro da tabela SR8 (Filil+Mat+Dt.Ini+Tipo): " #### ", foi alterada o Mot. de Afastamento de: " ####  " para:" 
				
				RecLock("SR8",.F.)
					SR8->R8_TPEFD := aMotAfast[nPos,2]
				MsUnlock()			
			EndIf
			SR8->(DbSkip())
		EndDo
	#ENDIF
	
	If lAlter
		cTexto += STR0064 + Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Fim das alterações na tabela SR8."
	Else
		cTexto += STR0065 + Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Não ocorreu alteraçãos na tabela SR8."
	EndIf
	
	//Esse item para a tabela S047 foi adicionado aqui pois nao necessita participar do De/Para
	//da tabela SR8, necessario apenas para corrigir a descricao do afastamento.
	aAdd(aMotAfast, {"07","07","Licença maternidade - (a partir de 120 dias até 180 dias)",.F.})
	
	lAlter	:= .F.
	DbSelectArea("RCC")
	DbSetOrder(1)
	dbSeek(xFilial("RCC") + "S048")
	While RCC->(!EOF()) .AND. xFilial('RCC') + "S048" == RCC->RCC_FILIAL+RCC->RCC_CODIGO		
		//Deleta os Motivos de Afastamento que não serão utilizadas na fase 2
			
		If Substr(RCC->RCC_CONTEU,1,2) $ "18*19*20"
			lAlter	:= .T. 
			RCC->(RecLock("RCC",.F.))
			RCC->( dbDelete() )
			RCC->( MsUnlock() )
		Else
			lAlter	:= .T.	
			//Altera a descrição das rubricas na fase 2
			nPos	:= 0
			nPos 	:= aScan(aMotAfast,{|x| AllTrim(x[1]) == Substr(RCC->RCC_CONTEU,1,2)})
			If nPos > 0
				RCC->(RecLock("RCC",.F.))
				RCC->RCC_CONTEU	:=  aMotAfast[nPos,1]+aMotAfast[nPos,3]
				RCC->( MsUnlock() )
			EndIf
		EndIf
		RCC->(dbSkip())
	Enddo
	If lAlter
		cTexto += STR0066 + Chr(13) + Chr(10) //"A tabela auxiliar S048 - Motivo do Afastamento foi atualizado com sucesso na tabela RCC."
	Else
		cTexto += STR0067 + Chr(13) + Chr(10) //"Não ocorreu alteração na tabela auxiliar S048 - Motivo do Afastamento na tabela RCC"
	EndIf
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
	RCC->(DbCloseArea())
EndIf
RestArea(aArea)
lRet := .T.
Return (lRet) 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updMotEstab³ Autor ³ Emerson Campos        ³ Data ³26/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza com os novos Motivos de Estabilidade do eSocial.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function updMotEstab() 
Local aArea       	:= GetArea()
Local lRet        	:= .F.
Local lAlter		:= .F.
Local aMotEstab		:= {}
Local nPos			:= 0
Local nTam			:= 0
Local cQuery 	 	:= ""

dbSelectArea("RCB")
RCB->(dbSetOrder(3))     
RCB->(dbSeek(xFilial("RCB")+"MOTEST    "+"S053")) 

If AllTrim(RCB->RCB_CAMPOS) == "MOTEST" .AND. RCB->RCB_TAMAN == 1
	RCB->(RecLock("RCB",.F.))
	RCB->RCB_TAMAN := 2
	RCB->( MsUnlock() )
	lOk	:= .T.	
EndIf

RCB->(dbSetOrder(1)) 
	 
//aAdd(aMotEstab, {"DE","PARA")
aAdd(aMotEstab, {"1","01"})
aAdd(aMotEstab, {"2","07"})
aAdd(aMotEstab, {"3","02"})
aAdd(aMotEstab, {"4","03"})
aAdd(aMotEstab, {"5","04"})
aAdd(aMotEstab, {"6","05"})
aAdd(aMotEstab, {"7","06"})
aAdd(aMotEstab, {"9","99"})

If Type("cTexto") == "C"
	cTexto += Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += STR0076 + Chr(13) + Chr(10)   //"Iniciando a analise dos tipos de estabilidades salvos na tabela RCC..."
EndIf
   	
lAlter	:= .F.
DbSelectArea("RCC")
DbSetOrder(1)
dbSeek(xFilial("RCC") + "S053")
While RCC->(!EOF()) .AND. xFilial('RCC') + "S053" == RCC->RCC_FILIAL+RCC->RCC_CODIGO		
		
	If Len(AllTrim(RCC->RCC_CONTEU)) == 104 //Na fase 1 serão 104 posicoes na fase 2 105 posicoes
	
		lAlter	:= .T.	
		//Altera a descrição das rubricas na fase 2
		nPos	:= 0
		nPos 	:= aScan(aMotEstab,{|x| AllTrim(x[1]) == Substr(RCC->RCC_CONTEU,104,1)})
		If nPos > 0
			RCC->(RecLock("RCC",.F.))
			RCC->RCC_CONTEU	:=  Substr(RCC->RCC_CONTEU,1,103)+aMotEstab[nPos,2]
			RCC->( MsUnlock() )
			If Type("cTexto") == "C"
				cTexto += STR0075 + " " + aMotEstab[nPos,1] + " " + STR0072 + " " + aMotEstab[nPos,2] + Chr(13) + Chr(10) // "O Tipo de Estabilidade:" + aMotAfast[nPos,1] + "foi alterado para:" + aMotAfast[nPos,2]
			Endif
		EndIf
	EndIf
	RCC->(dbSkip())
Enddo
If Type("cTexto") == "C"
	If lAlter
		cTexto += STR0073 + Chr(13) + Chr(10) //"A tabela auxiliar S053 - Tipos de Estabilidades foi atualizado com sucesso na tabela RCC."
	Else
		cTexto += STR0074 + Chr(13) + Chr(10) //"Não ocorreu alteração na tabela auxiliar S053 - Tipos de Estabilidades na tabela RCC"
	EndIf
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
EndIf
RCC->(DbCloseArea())

RestArea(aArea)
lRet := .T.
Return (lRet) 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fUpdSRAv11 ³ Autor ³ Glaucia Messina       ³ Data ³13/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza os campos RA_TPLOGR, RA_TPCTSAL e RA_PORTDEF       ³±±
±±³          ³ conforme novo leiaute 1.1 eSocial.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fUpdSRAv11()

Local aArea       	:= GetArea()
Local lRet        	:= .F.
Local aTpLograd		:= {}
Local lAltLogr		:= .F.
Local lAltCta		:= .F.
Local lAltDefic		:= .F.
Local nPos			:= 0
Local cNovoDef		:= ''
Local lTpCtaNovo	:=	.F.
Local lTpCta1Fas	:=	.F.
Local lTpLOGR		:=	.F.
Local lTpDef		:=	.F.

DbSelectArea("SX3")
dbSetOrder( 2 )
lTpLOGR := dbSeek("RA_LOGRTP") .AND. TAMSX3("RA_LOGRTP")[1]==3
lTpDef	:= dbSeek("RA_PORTDEF") .AND. TAMSX3("RA_PORTDEF")[1]==6
lTpCta1Fas := dbSeek("RA_TPCTDEP")
lTpCtaNovo := dbSeek("RA_TPCTSAL")

aAdd(aTpLograd	, {"01","AER"})
aAdd(aTpLograd	, {"02","AL"})
aAdd(aTpLograd	, {"03","A"})
aAdd(aTpLograd	, {"04","AV"})
aAdd(aTpLograd	, {"05","CPO"})
aAdd(aTpLograd	, {"06","CH"})
aAdd(aTpLograd	, {"07","COL"})
aAdd(aTpLograd	, {"08","CON"})
aAdd(aTpLograd	, {"09","CJ"})
aAdd(aTpLograd	, {"10","DT"})
aAdd(aTpLograd	, {"11","ESP"})
aAdd(aTpLograd	, {"12","ETC"})
aAdd(aTpLograd	, {"13","EST"})
aAdd(aTpLograd	, {"14","FAV"})
aAdd(aTpLograd	, {"15","FAZ"})
aAdd(aTpLograd	, {"16","FRA"})
aAdd(aTpLograd	, {"17","JD"})
aAdd(aTpLograd	, {"18","LD"})
aAdd(aTpLograd	, {"19","LG"})
aAdd(aTpLograd	, {"20","LGA"})
aAdd(aTpLograd	, {"21","LRG"})
aAdd(aTpLograd	, {"22","O"})
aAdd(aTpLograd	, {"23","LOT"})
aAdd(aTpLograd	, {"24","O"})
aAdd(aTpLograd	, {"25","MRO"})
aAdd(aTpLograd	, {"26","NUC"})
aAdd(aTpLograd	, {"27","O"})
aAdd(aTpLograd	, {"28","PRQ"})
aAdd(aTpLograd	, {"29","O"})
aAdd(aTpLograd	, {"30","PSA"})
aAdd(aTpLograd	, {"31","PAT"})
aAdd(aTpLograd	, {"32","PC"})
aAdd(aTpLograd	, {"33","O"})
aAdd(aTpLograd	, {"34","Q"})
aAdd(aTpLograd	, {"35","REC"})
aAdd(aTpLograd	, {"36","RES"})
aAdd(aTpLograd	, {"37","ROD"})
aAdd(aTpLograd	, {"38","R"})
aAdd(aTpLograd	, {"39","ST"})
aAdd(aTpLograd	, {"40","SIT"})
aAdd(aTpLograd	, {"41","O"})
aAdd(aTpLograd	, {"42","TV"})
aAdd(aTpLograd	, {"43","TR"})
aAdd(aTpLograd	, {"44","TRV"})
aAdd(aTpLograd	, {"45","VLE"})
aAdd(aTpLograd	, {"46","VER"})
aAdd(aTpLograd	, {"47","V"})
aAdd(aTpLograd	, {"48","VD"})
aAdd(aTpLograd	, {"49","VLA"})
aAdd(aTpLograd	, {"50","VL"})


DbSelectArea( "SRA" )
SRA->( dbSetOrder( 1 ) )
SRA->(dbGoTop())
While SRA->(!Eof()) 
		lAltLogr	:= .F.
		lAltCta		:= .F.
		lAltDefic	:= .F.
		nPos		:= 0
		cNovoDef	:= ''
	
		If lTpLOGR  .AND. (!Empty(SRA->RA_LOGRTP))
			nPos 	:= aScan(aTpLograd,{|x| AllTrim(x[1]) == ALLTRIM(SRA->RA_LOGRTP)})
			lAltLogr	:= (nPos > 0)
		EndIf
	
		If lTpCta1Fas .AND. !Empty(SRA->RA_TPCTDEP) .AND. lTpCtaNovo .AND. !Empty(SRA->RA_TPCTSAL)
			lAltCta := .T.
		EndIf
	
		If lTpDef .AND. (!Empty(SRA->RA_PORTDEF)) .AND. (LEN(ALLTRIM(SRA->RA_PORTDEF))== 4)
			If AT('4',SRA->RA_PORTDEF) > 0
				//O codigo 4 era para definir funcionario reabilitado
				//no leiaute 28/12/13 - passa a ser 6
				cNovoDef:= SUBSTR(SRA->RA_PORTDEF,1,3) + '**6'
			Else 
				cNovoDef:= ALLTRIM(SRA->RA_PORTDEF)+'**'
			EndIf
		EndIf
	
		Begin Transaction
			If lAltLogr	.OR. lAltCta .OR. cNovoDef<>''
				RecLock("SRA",.F.)
					If lAltLogr
						SRA->RA_LOGRTP := aTpLograd[nPos,2]
					Endif
	
					If lAltCta
						SRA->RA_TPCTSAL := SRA->RA_TPCTDEP
					EndIf
	
					If (cNovoDef <>'')
						SRA->RA_PORTDEF := cNovoDef
					EndIf
				SRA->(MsUnlock())
				SRA->(dbCommit())
		
				lRet:= .T.
			EndIf
		End Transaction
	SRA->(DbSkip())
EndDo

RestArea(aArea)

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ updCatTrab³ Autor ³ Emerson Campos        ³ Data ³13/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera a tabela S049 para inserir o novo tipo 306 -         ³±±
±±³          ³ SERVIDOR PUBLICO - CONTRATO TEMPORARIO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao aplica.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ RHUPDGPE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function updCatTrab()
Local aArea 		:= GetArea()
Local aTabela		:= {}
Local lRet			:= .T.
Local cFilRCC		:=	xFilial("RCC")
Local cNomeArq		:= 'S049' 
Local cFilRCC_Us 	:= Replicate( " ", Len( xFilial("RCC") ) )
Local nI			:= 0
Local lAlter		:= .F.

If Empty(fDescRCC('S049','306',1,3,6,100))
	If Type("cTexto") == "C"
		cTexto += Replicate("-",128) + CHR(13) + CHR(10)
		cTexto += STR0077 + Chr(13) + Chr(10)   //"Iniciando a analise dos contratos temporarios salvos na tabela RCC..."
	EndIf
	    
	DbSelectArea("RCC")
	DbSetOrder(1)
	dbSeek(xFilial("RCC") + "S049")
	While RCC->(!EOF()) .AND. xFilial('RCC') + "S049" == RCC->RCC_FILIAL+RCC->RCC_CODIGO		
		//Deleta todos os registros da S049 para serem recriados
			
		If RCC->RCC_CODIGO	== 'S049'
			lAlter	:= .T.
			RCC->(RecLock("RCC",.F.))
			RCC->( dbDelete() )
			RCC->( MsUnlock() )
		EndIf
		RCC->(dbSkip())
	Enddo			
			
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10101EMPREGADO-GERAL                                                                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','102  EMPREGADO-TRABALHADOR RURAL POR PEQUENO PRAZO DA LEI 11.718/2008                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','10307EMPREGADO-APRENDIZ                                                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','10406EMPREGADO-DOMESTICO                                                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','10504EMPREGADO-CONTRATO A TERMO FIRMADO NOS TERMOS DA LEI 9601/98                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','106  EMPREGADO-CONTRATO POR PRAZO DETERMINADO NOS TERMOS DA LEI 6019/74                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','10703TRABALHADOR NAO VINCULADO AO RGPS COM DIREITO AO FGTS                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','20102TRABALHADOR AVULSO-PORTUARIO                                                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','20202TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO SINDICATO)                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','203  TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO CONTRATANTE)                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','30121SERVIDOR PUBLICO-TITULAR DE CARGO EFETIVO                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','30220SERVIDOR PUBLICO-OCUPANTE DE CARGO EXCLUSIVO EM COMISSAO                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','30319SERVIDOR PUBLICO-EXERCENTE DE MANDATO ELETIVO                                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','30412SERVIDOR PUBLICO-AGENTE PUBLICO                                                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','305  SERVIDOR PUBLICO VINC RPPS IND P/ CONS OU ORG REPRESENTATIVO, REPRES GOV, ORGAO OU ENT ADM PUB. '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','306  SERVIDOR PUBLICO - CONTRATO TEMPORARIO                                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','40126DIRIGENTE SINDICAL-EM RELACAO A REMUNERACAO RECEBIDA NO SINDICATO                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','701  CI-AUTONOMO CONTRATADO POR EMPRESAS EM GERAL                                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','70222CI-AUTONOMO CONTRAT POR CI, PF EM GERAL, OU POR M.DIPLOMATICA E REPART CONSULAR C.ESTRANGEIRAS  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','703  CI-AUTONOMO CONTRATADO POR ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','71115CI-TRANSPORTADOR AUTONOMO CONTR. POR EMPRESAS EM GERAL                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','71223CI-TRANSPORTADOR AUTONOMO CONTR. POR CI, PF GERAL, OU M.DIPLOMAT E REPAR CONSULAR C.ESTRANGEIRAS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','713  CI-TRANSPORTADOR AUTONOMO CONTR. POR ENTIDADE BENEFICENTE ASSISTENCIA SOCIAL ISENT COTA PATRONAL'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','72105CI-DIRETOR NAO EMPREGADO COM FGTS                                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','72211CI-DIRETOR NAO EMPREGADO SEM FGTS                                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','73117CI-COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','73224CI-COOPERADO QUE PRESTA SERVICOS ENT. BENEFICENTE ASSISTENCIA SOCIAL ISENTA COTA PATRONAL OU PF '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','733  CI-COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','73418CI-TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA TRABALHO '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','73525CI-TRANSPORTADOR COOPERADO PRESTA SERV. ENT BENEF. ASSISTENCIA SOC. ISENTA COTA PATRONAL OU PF  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','736  CI-TRANSPORTADOR COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','74113CI-COOPERADO FILIADO A COOPERATIVA DE PRODUCAO                                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','751  CI-MICRO EMPREENDEDOR INDIVIDUAL, QUANDO CONTRATADO POR PJ                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','901  ESTAGIARIO                                                                                      '})
	
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
EndIf	
If Type("cTexto") == "C"
	If lAlter
		cTexto += STR0078 + Chr(13) + Chr(10) //"A tabela auxiliar S049 - Contratos Temporários foi atualizado com sucesso na tabela RCC."
	Else
		cTexto += STR0079 + Chr(13) + Chr(10) //"Não ocorreu alteração na tabela auxiliar S049 - Contratos Temporários na tabela RCC"
	EndIf
	cTexto += Replicate("-",128) + CHR(13)+CHR(10)
EndIf
RestArea(aArea)	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGM17Nivel³ Autor ³ Glaucia Messina       ³ Data ³ 25/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Avaliar se o usuario logado na rotina enviada por parametro³±±
±±³          ³ possui a devida permissão de acesso, para uso da rotina com³±±
±±³          ³ as funcionalidades do eSocial.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ Em diversas rotinas do modulo SIGAGPE/SIGAPON              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nome da rotina chamado e versao do eSocial em uso.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGM17Nivel(cRotina)
Local aArea	:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())
Local nCount	:= 0
Local lReturn	:= .T.
Local aEsocial	:= {}
//"Usuário sem acesso aos campos necessários ao eSocial, não será possível incluir e alterar funcionários."
//"Contate o administrador do Sistemas."
Local cMsg :=""


	If cRotina=="GPEA080"
		aEsocial	:={"R6_TPJORN", "R6_DTPJOR"}
	ElseIf (cRotina=="GPEA010") .AND. !IsInCallStack("TRMA100")	
		aEsocial:={"RA_CODMUNN","RA_EMAIL2","RA_MUNICIP","RA_NACIONC","RA_NOMECMP","RA_NRPROC",;
					"RA_NUMENDE","RA_PAISEXT","RA_TPREINT","RA_RGUF","RA_DTEMCNH","RA_DTVCCNH",;
					"RA_OCDTEXP","RA_OCDTVAL","RA_RNEDEXP","RA_ANOCHEG","RA_NACIONA",;	
					"RA_RACACOR","RA_TPDEFFI","RA_PORTDEF","RA_CATEFD","RA_DATCHEG",;
					"RA_CASADBR","RA_FILHOBR","RA_CIC","RA_PIS","RA_NJUD14","RA_REGRA",;
					"RA_SEQTURN","RA_BCDEPSA","RA_CTDEPSA",	"RA_TPPREVI","RA_TPCONTR",;
					"RA_RESEXT", "RA_CPAISOR","RA_LOGRTP",;
					"RA_LOGRDSC","RA_ESTADO","RA_CODMUN","RA_CEP","RA_NASC","RA_ADMISSA",;
					"RA_EAPOSEN","RA_TPJORNA","RA_CARGO","RA_TPCTSAL","RA_ESTCIVI"}			
	EndIf		
	
	For nCount:=1 to len(aEsocial)
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(aEsocial[nCount])
			IF (!(X3Uso(SX3->X3_USADO)) .OR. (cNivel < SX3->X3_NIVEL))
				cMsg := IIf(cRotina == "GPEA010", OemToAnsi(STR0080)+CRLF+OemToAnsi(STR0081),OemToAnsi(STR0105)+CRLF+OemToAnsi(STR0081))	//"Usuario sem acesso aos campos necessários ao eSocial, não será possível incluir e alterar funcionaios." ## "Contate o administrador do Sistemas."
				lReturn := .F.
				Exit
			EndIf
		Else
			cMsg := IIf(cRotina == "GPEA010", OemToAnsi(STR0080)+CRLF+OemToAnsi(STR0081),OemToAnsi(STR0105)+CRLF+OemToAnsi(STR0081))
			lReturn	:= .F.
			Exit
		EndIf
	Next nCount


RestArea( aAreaSX3 )
RestArea(aArea)
Return {lReturn, cMsg}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGPM17T2  ³ Autor ³ Glaucia Messina       ³ Data ³ 29/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ when dos campos CTT_TIPO2 e CTT_CEI2                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao se aplica.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17T2(cTipo2Incr)
Local aArea		:= GetArea()
Local lRetorno := .F.

lRetorno := !(cTipo2Incr $ '01*10*21*24*90')

RestArea(aArea)
Return (lRetorno)    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGPM17Conv³ Autor ³ Glaucia Messina       ³ Data ³ 17/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao do conversor Fase1_1                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao se aplica.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGPM17Conv()
Local aArea		:= GetArea()
Local lRetorno	:= .T.
Local cTpLogr	:= ""
Local aCorreto	:= {"AER","AL","A","AV","CPO","CH","COL","CON","CJ","DT","ESP","ETC","EST","FAV","FAZ","FRA","JD","LD","LG","LGA","LRG","NUC","PRQ"}
Local aTpLograd:= {}
Local nPos		:= 0
Local n2Pos		:= 0

aAdd(aTpLograd	, {"PSA","O"})
aAdd(aTpLograd	, {"PC","O"})
aAdd(aTpLograd	, {"Q","PSA"})
aAdd(aTpLograd	, {"REC","PAT"})
aAdd(aTpLograd	, {"RES","PC"})
aAdd(aTpLograd	, {"ROD","O"})
aAdd(aTpLograd	, {"R","Q"})
aAdd(aTpLograd	, {"ST","REC"})
aAdd(aTpLograd	, {"SIT","RES"})
aAdd(aTpLograd	, {"TV","ROD"})
aAdd(aTpLograd	, {"TR","R"})
aAdd(aTpLograd	, {"TRV","ST"})

DbSelecArea("SRA")
SRA->(dbGoTop())
	
While SRA->(!Eof())
	//Garatimos que so corrigira campo RA_LOGRTP com conteudo
	If !EMPTY(SRA->RA_LOGRTP)  .AND. (n2Pos := aScan(aCorreto,{|x| x == AllTrim(SRA->RA_LOGRTP)})) == 0 
		If !EMPTY(SRA->RA_ENDEREC) 
			cTpLogr := fGP17TPLgr(SRA->RA_ENDEREC)
			If !EMPTY(cTpLogr)
				RecLock("SRA", .F.)
				SRA->RA_LOGRTP := cTpLogr
				SRA->(MsUnlock())
			EndIf
		EndIf
	EndIf
	SRA->(dbSkip())
EndDo

RestArea(aArea)
Return (lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM17Jud ³ Autor ³ Marcia Moura			³ Data ³ 17/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validador de Idade Funcionario - Replica do P10            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial -  Cada Funcionario                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	                                                          ³±±
±±³          ³ 	 Data de Nascimento, Admissao e Categoria                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.						                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGPM17Jud(dNasc,dAdm,cCat)
Local aArea		:= GetArea()
Local lRet		:=	.F.

Default dNasc	:= SRA->RA_NASC
Default dAdm	:= SRA->RA_ADMISSA 
Default cCat	:= ""

if DateDiffYear( dNasc , dAdm)<= 14
	lRet	:=  .T.
Endif

if (DateDiffYear( dNasc, dAdm)> 14 .and. DateDiffYear( dNasc , dAdm)<= 16) .and. cCAT <> "103"
	lRet	:=  .T.
Endif

RestArea(aArea)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGP17TPLgr³ Autor ³ Glaucia M.		    ³ Data ³ 19/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Recebe o campo RA_ENDEREC e retorna o codigo do tipo de     ³±±
±±³          ³logradouro conforme leiaute 1.1                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fGP17TPLgr(nOpc) 									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ RA_ENDEREC                                       	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ P11                                  					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fGP17TPLgr(cRA_ENDERE)
Local aArea		:= GetArea()
Local x			:= 0
Local y			:= 0
Local nPos1		:= 0
Local nPos2		:= 0
Local cTipoLogr	:=""
Local aLogr		:={}
Local cEnd
Local cRet		:= ""

If Valtype(aTLogr1) != "A"
	aTLogr1		:={}

	dbSelectArea("RCC")
	dbSetOrder(1)
	MsSeek(xFilial("RCC")+"S054")
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+"S054"
		aLogr:= {}
		Aadd(aLogr, {Alltrim(Substr(RCC->RCC_CONTEU,4,20))})
	
		nPriPos := At("|", Alltrim(Substr(RCC->RCC_CONTEU,0,len(RCC->RCC_CONTEU))) )
		cEnd	:= Substr(RCC->RCC_CONTEU,nPriPos,len(RCC->RCC_CONTEU))

		While len(cEnd)> 0
			nPos1	:=	At("|", Substr(cEnd,1,len(cEnd)) )
			nPos2	:=  At("|", Substr(cEnd,nPos1+1,len(cEnd)) )
			If nPos2 == 0
				cEnd:= ""
			Else
				Aadd(aLogr, {Substr(cEnd,nPos1+1,nPos2-1)})
				cEnd	:= Substr(cEnd,nPos1+nPos2,len(cEnd))
			Endif
		End
		Aadd (aTLogr1,aLogr)
		dBSkip()
	End
EndIf

If !empty(cRA_ENDERE)
	For x:=1 to len(aTLogr1)
		For y:=1 to len(aTLogr1[x])
			If at(UPPER(aTLogr1[x,y,1]),cRA_ENDERE) == 1
				cTipoLogr:= aTLogr1[x,1,1]
				exit
			Endif
		Next y
	Next x
EndIf

If !Empty(cTipoLogr)
	cRet := fDescRCC("S054",cTipoLogr,4,20,1,3)
EndIf

RestArea(aArea)
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGP17VrTaf³ Autor ³ Alessandro Santos     ³ Data ³ 26/03/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se todos os campos Taf utilizados na integracao    ³±±
±±³          ³estao presentes.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fGP17VrTaf()		 									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 				                                       	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM017                              					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fGP17VrTaf()
Local aArea	:= GetArea()
Local lRet := .F.

If AliasInDic("C90") .And. AliasInDic("C92") .And. AliasInDic("C93") .And. AliasInDic("C9A") .And. AliasInDic("C8R") .And.;
	AliasInDic("C99") .And. AliasInDic("C8W") .And. AliasInDic("C8V") .And. AliasInDic("C8X") .And. AliasInDic("CRL") .And.;
	AliasInDic("CR9") .And. AliasInDic("C9V") .And. AliasInDic("CUU") .And. AliasInDic("C9Y") .AND. AliasInDic("CUP") .And.;
	AliasInDic("CMG") .And. AliasInDic("CRQ") .And. ;
	Findfunction("FTafVldOpe") .AND. Findfunction("TAFA279") .AND. Findfunction("TAFA256")
	
	lRet := .T.
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fGp17VlLot³ Autor ³ Alessandro Santos     ³ Data ³ 02/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Validacao para o campo CTT_TIPO2.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fGp17VlLot()		 									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 				                                       	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM017                              					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function fGp17VlLot(cTpLot, cTipo2)
Local aArea	 := GetArea() 
Local lRet := .F.

If cTpLot $ "04|05|06|08|09" .And. cTipo2 == "1"	
	lRet := .T.
ElseIf cTpLot $ "03|07" .And. cTipo2 == "2"
	lRet := .T.
ElseIf cTpLot $ "02" .And. cTipo2 == "4"
	lRet := .T.
ElseIf Empty(cTpLot) .And. Empty(cTipo2)
	lRet := .T.
EndIf

If !lRet
	Help(,, 'HELP',, OemToAnsi(STR0095) , 1, 0 ) //"Tipo de Tomador eSocial Inválido"
EndIf

RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17TAF   ³ Autor ³ Glaucia M             ³ Data ³ 10/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função que define o comportamento do sistema conforme a de ³±±
±±³          ³ teccao integracao com o modulo TAF e SIGAGPE.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Obtem conteudo do parametro MV_INTTAF.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. - TAF Integrado com o SIGAGPE                          ³±±
±±³          ³ .F. - TAF Nao Integrado com o SIGAGPE                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17TAF()
Local aArea		:= GetArea()
Local lRet		:= .F.

lRet := .F. // Futuramente tratará o parâmetro MV_RHTAF

RestArea(aArea)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17TRAB  ³ Autor ³ Glaucia M             ³ Data ³ 25/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função que define o comportamento do sistema conforme a de ³±±
±±³          ³ teccao integracao com o modulo TAF e SIGAGPE.              ³±±
±±³          ³ Copia da funcao TafRetFun, mas o array de retorno com      ³±±
±±³          ³ ID do trabalhador encontrado no TAF.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCPF do trabalhador a ser avaliado.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ array com informacoe pertinentes ao Trabalhador            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17TRAB( cCPF, cFilEnv )       
Local aRet := {}
Local aAreaCUP := ("CUP")->( GetArea() )
Local aAreaCUU := ("CUU")->( GetArea() )
Local aAreaC9V := ("C9V")->( GetArea() )
Local cMatric := ""
Local cCateg := ""		
("C9V")->(DBSetOrder(3))
If ("C9V")->( MsSeek( FwxFilial("C9V", cFilEnv) + cCPF + "1"))
//Percorro toda a tabela C9V, onde são armazenadas informações sobre o funcionário com ou sem vínculo.
	While ( ("C9V")->(!Eof()) .And. AllTrim(("C9V")->C9V_CPF) == AllTrim(cCPF)) 
		IF ("C9V")->C9V_ATIVO == "1" .AND. ("C9V")->C9V_STATUS <> "E" //Só retorna algo se for ativo;
			cMatric := ""
			cCateg := ""
			("CUP")->(DBSetOrder(1)) //Filial + ID + Versao ( + Matricula )
			If ("CUP")->( MsSeek( FwxFilial("CUP", cFilEnv) + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO))
				cMatric := ("CUP")->CUP_MATRIC
				cCateg := Posicione("C87",1, FwxFilial("C87" , cFilEnv) + ("CUP")->(CUP_CODCAT),"C87_CODIGO")
			Else
				//Se não encontrou a matricula, significa que é sem vínculo. Então busca a categoria na CUU.
				("CUU")->(DBSetOrder(1)) //Filial + ID + Versao 
				If ("CUU")->( MsSeek( FwxFilial("CUU", cFilEnv) + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO))
					If !Empty(("CUU")->(CUU_CATAV))
						cCateg := Posicione("C87",1,FwxFilial("C87", cFilEnv) + ("CUU")->(CUU_CATAV),"C87_CODIGO")
					ElseIf !Empty(("CUU")->(CUU_CATCI))
						cCateg := Posicione("C87",1, FwxFilial("C87", cFilEnv) + ("CUU")->(CUU_CATCI),"C87_CODIGO")
					ElseIf !Empty(("CUU")->(CUU_CATSP))
						cCateg := Posicione("C87",1, FwxFilial("C87",cFilEnv) + ("CUU")->(CUU_CATSP),"C87_CODIGO")
					ElseIf !Empty(("CUU")->(CUU_CATDS))
						cCateg := Posicione("C87",1,FwxFilial("C87", cFilEnv) + ("CUU")->(CUU_CATDS),"C87_CODIGO")
					ElseIf !Empty(("CUU")->(CUU_CATODS))
						cCateg := Posicione("C87",1, FwxFilial("C87",cFilEnv) + ("CUU")->(CUU_CATODS),"C87_CODIGO")
					ElseIf !Empty(("CUU")->(CUU_CATES))
						cCateg := Posicione("C87",1, FwxFilial("C87",cFilEnv) + ("CUU")->(CUU_CATES),"C87_CODIGO")
					EndIf
				EndIf
			EndIf
			
			//Adiciono ao array de retorno as informações sobre o funcionário
			aAdd(aRet, {("C9V")->C9V_NOMEVE, ("C9V")->C9V_STATUS, ("C9V")->C9V_EVENTO, cCateg, cMatric,("C9V")->C9V_FILIAL + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO + ("C9V")->C9V_NOMEVE }  )		
		EndIf
		("C9V")->(DBSkip())
	EndDo
EndIf			
RestArea( aAreaC9V )
RestArea( aAreaCUU )
RestArea( aAreaCUP )
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17VSRA  ³ Autor ³ Marcia M              ³ Data ³ 16/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida dados do SRA                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias SRA                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ array com informacoe pertinentes ao Trabalhador            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17VSRA (cAliasSRA,nProg, nOpc)
Local aArea 		:= GetArea()
Local aCampos := {} 
Local lRet := .T.
Local nX := 0  

Local lRet 			:= .T.
Local cCampos		:= ""
Local nIdade		:= 0 
Local cDef			:= ""
Local cCateg		:= ""
Local aCampos		:= {}
Local aCamposT		:= {}
Local aCamLogrBR	:= {}
Local aCamLogrBT	:= {"RA_LOGRTP","RA_LOGRDSC","RA_ESTADO","RA_CODMUN","RA_CEP"}
Local aCamLogrEX	:= {}
Local aCamLogrET	:= {"RA_LOGRDSC", "RA_MUNICIP"}
Local aCpoEstran	:= {}
Local aCpoEstraT	:= {"RA_DATCHEG", "RA_CASADBR","RA_FILHOBR","RA_CLASEST"}
Local x				:= 0
Local cSConselho	:= "305" 			//Servidor Publico vinculado a RPPS indicado para conselho ou orgao representativo
Local cCI			:= "201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903" //Contribuinte Individual
Local cTrabVincu	:= "101|102|103|104|105|106|301|302|303|306|307|309" //Trabalhador com vinculo
Local aCposImp		:= {}        
Local aEstagio		:= {}
Local aInstit		:= {}
Local aAgente		:= {}
Local aCoord		:= {}
Local nContador := 0                                                                                                      
Local aAreaRBW := ""
Local aAreaRFS := ""

Default nProg := 0
 
If nProg == 2
	//Não carrega inicializador padrão 
	RegToMemory("SRA",,,.F.)
EndIf
 
nIdade := DateDiffYear( M->RA_NASC , M->RA_ADMISSA )
 
cCateg		:= M->RA_CATEFD

if M->RA_CATEFD $ cTrabVincu .or. empty(M->RA_CATEFD)     // trabalhador com vinculo ou em branco
	aCampos	:= {M->RA_CIC,M->RA_PIS,M->RA_RACACOR,M->RA_CPAISOR,M->RA_NACIONC,;
				M->RA_CATEFD,M->RA_NOME,M->RA_SEXO,M->RA_GRINRAI,M->RA_NASC,;
				M->RA_ADMISSA,M->RA_VIEMRAI,M->RA_CC,M->RA_OPCAO}              
	aCamposT:= {"RA_CIC","RA_PIS","RA_RACACOR","RA_CPAISOR","RA_NACIONC","RA_CATEFD","RA_NOME","RA_SEXO","RA_GRINRAI","RA_NASC",;
				"RA_ADMISSA","RA_VIEMRAI","RA_CC","RA_OPCAO"}
				
Endif
if M->RA_CATEFD $ cCI .or. M->RA_CATEFD $ cSConselho .and. M->RA_CATEFD <> "721"     // trabalhador com vinculo ou em branco
	aCampos	:= {M->RA_CIC,M->RA_PIS,M->RA_RACACOR,M->RA_CPAISOR,M->RA_NACIONC,;
				M->RA_NOME,M->RA_SEXO,M->RA_GRINRAI,M->RA_NASC}  
	aCamposT:= {"RA_CIC","RA_PIS","RA_RACACOR","RA_CPAISOR","RA_NACIONC","RA_NOME","RA_SEXO","RA_GRINRAI","RA_NASC"}
Endif
                                                           
if M->RA_CATEFD $ "721"
	aCampos	:= {M->RA_CIC,M->RA_PIS,M->RA_RACACOR,M->RA_CPAISOR,M->RA_NACIONC,;
				M->RA_NOME,M->RA_SEXO,M->RA_GRINRAI,M->RA_NASC,M->RA_OPCAO}  
	aCamposT:= {"RA_CIC","RA_PIS","RA_RACACOR","RA_CPAISOR","RA_NACIONC","RA_NOME","RA_SEXO","RA_GRINRAI","RA_NASC","RA_OPCAO"}
Endif
                                                                                                  
cDef		:= M->RA_PORTDEF
aCamLogrBR	:= {M->RA_LOGRTP,M->RA_LOGRDSC,M->RA_ESTADO,M->RA_CODMUN,M->RA_CEP}
aCamLogrEX	:= {M->RA_LOGRDSC, M->RA_MUNICIP}
aCpoEstran	:= {M->RA_DATCHEG,M->RA_CASADBR,M->RA_FILHOBR,M->RA_CLASEST}

dbSelectArea("SX3")
dbSetOrder(2)
dbGoTop("SX3")


For x:=1 to len(aCampos)
	If EMPTY(aCampos[x])
	   	AAdd(aCposImp,{aCamposT[x],STR0107}) //Campo não preenchido
	EndIf
Next x

If M->RA_RESEXT == "1" //UM E PORQUE RESIDE NO EXTERIOR / 2 RESIDE NO EXTERIOR
	For x:=1 to len(aCamLogrEX)
		If EMPTY(aCamLogrEX[x])
		   	AAdd(aCposImp,{aCamLogrET[x],STR0107}) //Campo não preenchido
		EndIf
	Next x
Else
	For x:=1 to len(aCamLogrBR)
		If EMPTY(aCamLogrBR[x])
		   	AAdd(aCposImp,{aCamLogrBT[x],STR0107}) //Campo não preenchido
		EndIf
	Next x
EndIf

If !EMPTY(M->RA_CPAISOR) .AND. M->RA_CPAISOR <> '01058'	//Estrangeiro (nao existe definicao para estrangeiro no leiaute)
	For x:=1 to len(aCpoEstran)
		If Empty(aCpoEstran[x])
		   	AAdd(aCposImp,{aCpoEstraT[x],STR0107}) //Campo não preenchido
		EndIf
	Next x
EndIf

If !Empty( M->RA_TPDEFFI) .AND. ( M->RA_TPDEFFI #'0' .AND.  Empty(M->RA_PORTDEF))		//Portador de deficiencia fisica
   	AAdd(aCposImp,{"RA_PORTDEF",STR0107}) //Campo não preenchido
EndIf

									
If cCateg $ cTrabVincu .OR. cCateg == ""+space(Len(M->RA_CATEFD))
		//Validacao Tp Jorn Trab
	If Empty(M->RA_TPJORNA)
	   	AAdd(aCposImp,{"RA_TPJORNA",STR0107}) //Campo não preenchido
	EndIf
				
	//A regra abaixo so valera para tipo de jornada "submetido a jornada de trabalho"
	If M->RA_TPJORNA =='1'
		//Validacao Regra de Apontamento
		If Empty(M->RA_REGRA)
		   	AAdd(aCposImp,{"RA_REGRA",STR0107}) //Campo não preenchido
		EndIf
				
		//Validacao Sequencia Inicio Turno
		If Empty(M->RA_SEQTURN)
		   	AAdd(aCposImp,{"RA_SEQTURN",STR0107}) //Campo não preenchido
		EndIf
	EndIf

	//Validacao Aposentado
	If Empty(M->RA_EAPOSEN)
	   	AAdd(aCposImp,{"RA_EAPOSEN",STR0107}) //Campo não preenchido
	EndIf
	
	If Empty(M->RA_TPPREVI)
	   	AAdd(aCposImp,{"RA_TPPREVI",STR0107}) //Campo não preenchido
	EndIf

	If Empty(M->RA_TPCONTR)                              
	   	AAdd(aCposImp,{"RA_TPCONTR",STR0107}) //Campo não preenchido
	EndIf

EndIf


If Empty(M->RA_CARGO)
   	AAdd(aCposImp,{"RA_CARGO",STR0107}) //Campo não preenchido
EndIf

// If Empty(M->RA_CODCBO)
//   	AAdd(aCposImp,{"RA_CODCBO",STR0107}) //Campo não preenchido
//EndIf



If M->RA_ESTCIVI=="O" 
   	AAdd(aCposImp,{"RA_ESTCIVI",STR0112}) //Campo não preenchido
EndIf

If (cCateg=='901') 
	aAreaRFS := RFS->(GetArea())                      
	dbselectArea("RFS")
	RFS->(dbSetOrder(1))
		If !(MsSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT))
	   		AAdd(aCposImp,{"RA_CATEFD",STR0115}) //"Conforme Categoria eSocial - Preencher Dados do Estagio - RFS"           
    	Else
    		IF empty(RFS->RFS_NATUR) .or.  empty(RFS->RFS_NIVEL) .or. empty(RFS->RFS_DTFIM)
		   		AAdd(aCposImp,{"RA_CATEFD",STR0115}) //"Conforme Categoria eSocial - Preencher Dados do Estagio - RFS"           
    		Endif
    	Endif
    			
	RestArea(aAreaRFS)
Endif

If (cCateg=='106') .and. M->RA_TPCONTR == '2'   
	aAreaRBW := RBW->(GetArea())
	dbselectArea("RBW")
	RBW->(dbSetOrder(1))
		If ! (MsSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT))
		   		AAdd(aCposImp,{"RA_CATEFD",STR0116}) //"Conforme Categoria eSocial - Preencher Dados do Temporario - RBW"           
		else
		     IF empty(RBW->RBW_MOTIVO) .or. (RBW->RBW_MOTIVO == "1" .and. (EMPTY(RBW->RBW_MATSUB) .OR. EMPTY(RBW->RBW_CPFSUB)))
		   		AAdd(aCposImp,{"RA_CATEFD",STR0116}) //"Conforme Categoria eSocial - Preencher Dados do Temporario - RBW"           
			eNDIF		     
		Endif
		
	RestArea(aAreaRBW)
EndIf
 	

SX3->(dbSetOrder(2))

If Len(aCposImp) > 0 .And.  FunName() != "GPEA010"
	lRet := .F.
	aAdd( aLogProc, OemtoAnsi(STR0113) + ": " + SRA->RA_FILIAL + " - " + OemToAnsi(STR0114) + ": " + M->RA_MAT + "-" + M->RA_NOME ) //##"Filial:" ### Matricula 
	
	for nX := 1 to len(aCposImp)
		If SX3->(MsSeek(aCposImp[nX,1]))
				aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC) + " - Mot.: "+aCposImp[nX,2])
		EndIf 
	Next nI  
	 
	aAdd(aLogProc, "")
Endif

RestArea(aArea)
Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17VSRV  ³ Autor ³ Marcia M              ³ Data ³ 16/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida dados do SRA                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias SRA                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ array com informacoe pertinentes ao Trabalhador            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17VSrv(cAliasSRV, aAuxErro)
Local aRet := {}
Local cOpc := '91#92#93#94'	
Local cCampos := {} 
Local lRet := .T.
Local nX := 0  
Local cAliasTst := cAliasSRV     
Local aArea		:= GetArea()

private aLogProc := {}
Default aAuxErro := {}

cCampos := 	{"RV_NATUREZ", "RV_TIPOCOD", "RV_INCIRF", "RV_INCSIND", "RV_INCCP","RV_INCFGTS", "RV_DSRHE","RV_MED13", "RV_MEDFER","RV_MEDAVI"}
aCposImp := {}

   

                      

If !Empty((cAliasTst)->RV_NATUREZ) 
	if Empty((cAliasTst)->RV_INCCP)
	   	AAdd(aCposImp,{"RV_INCCP",STR0107}) //Campo não preenchido
	Endif
	if Empty((cAliasTst)->RV_INCIRF)
	   	AAdd(aCposImp,{"RV_INCIRF",STR0107}) //Campo não preenchido
	Endif
	if Empty((cAliasTst)->RV_INCFGTS)
	   	AAdd(aCposImp,{"RV_INCFGTS",STR0107}) //Campo não preenchido
	Endif                                                
	if Empty((cAliasTst)->RV_INCSIND)
	   	AAdd(aCposImp,{"RV_INCSIND",STR0107}) //Campo não preenchido
	Endif
Endif

for nX := 1 to  len(cCampos)
	If empty((cAliasTst)->&(cCampos[Nx])) 
	   	AAdd(aCposImp,{cCampos[nX],STR0107}) //Campo não preenchido
	endif		   	
Next nX

SX3->(dbSetOrder(2))

if len(aCposImp)>0
	lRet := .F.
	aAdd(aLogProc, OemToAnsi(STR0108) + OemToAnsi((cAliasTst)->RV_FILIAL)+OemToAnsi((cAliasTst)->RV_COD) + " -> " + OemToAnsi((cAliasTst)->RV_DESC)) //##"Verba: "
	for nX := 1 to len(aCposImp)
		If SX3->(MsSeek(aCposImp[nX,1]))
				aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC)+" - Mot.: "+aCposImp[nX,2])
		EndIf 
	Next nI   
	aAdd(aLogProc, "")
	
Endif
aAuxErro := {}
aAuxErro := aClone(aCposImp)
RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17VRE0  ³ Autor ³ Marcia M              ³ Data ³ 18/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida dados do RE0                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias RE0                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17VRE0(cAliasRE0)
Local aRet := {}
Local cOpc := '91#92#93#94'	
Local cCampos := {} 
Local lRet := .T.
Local nX := 0  
Local cAliasTst := cAliasRE0    
Local aArea		:= GetArea()

cCampos := 	{"RE0_TPPROC"	,"RE0_PROJUD"	, "RE0_INDDEC"	,"RE0_DTDECI"	,"RE0_IDDEP"}
aCposImp := {}


If (ALLTRIM((cAliasTst)->RE0_TPPROC) == "J")
	If Empty((cAliasTst)->RE0_VARA)
	   	AAdd(aCposImp,{"RE0_VARA",STR0109}) //Codigo da vara deve estar preenchido
	endif
Endif
If (ALLTRIM((cAliasTst)->RE0_TPPROC) == "A") .And. !(ALLTRIM((cAliasTst)->RE0_INDDEC)) $ "1|3|5|9"  
	   	AAdd(aCposImp,{"RE0_INDDEC",STR0110}) //Para processos administrativos Indicativo Decisao 1,3,5 ou 9
Endif
If (ALLTRIM((cAliasTst)->RE0_TPPROC) == "J") .And. !(ALLTRIM((cAliasTst)->RE0_INDDEC)) $ "1|2|3|4|9"
	   	AAdd(aCposImp,{"RE0_INDDEC",STR0110}) //Para processos Judiciais Indicativo Decisao 1,2,3,4 ou 9
Endif

for nX := 1 to len(cCampos)
	if cCampos[nX] <> "RE0_VARA"
		If empty((cAliasTst)->&(cCampos[Nx])) 
		   	AAdd(aCposImp,{cCampos[nX],STR0107}) //Campo não preenchido
		endif		   	
	Endif
Next nX

SX3->(dbSetOrder(2))

if len(aCposImp)>0
	lRet := .F.
	aAdd(aLogProc, OemToAnsi(STR0111) + OemToAnsi((cAliasTst)->RE0_FILIAL)+OemToAnsi((cAliasTst)->RE0_NUM) + " -> " + OemToAnsi((cAliasTst)->RE0_DESCR)) //##"Processo "
	for nX := 1 to len(aCposImp)
		If SX3->(MsSeek(aCposImp[nX,1]))
				aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC)+" - Mot.: "+aCposImp[nX,2])
			   //	cMsgLog += " - " + AllTrim(SX3->X3_CAMPO)										
		EndIf 
	Next nI   
	aAdd(aLogProc, "")
Endif

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fG17VSR6  ³ Autor ³ Christiane Vieira     ³ Data ³ 11/08/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida dados do sr6                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasSR6, aHorar                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fG17VSR6(aHorar, aLogProc)
Local lRet := .T.
Local nX := 0  
Local aArea		:= GetArea()
Default aLogProc := {}

//	cXml += '					<codHorContrat>'+ aHorario[nZ,2]			+ '</codHorContrat>'

aCposImp := {}
 
If aHorar[3] == 0
	AAdd(aCposImp,{"PJ_ENTRA1",STR0139}) //O horário de entrada deve estar preenchido.
Endif  
If aHorar[4] == 0
	AAdd(aCposImp,{"PJ_SAIDA1",STR0140}) //O horário de saída deve estar preenchido.
Endif  
If aHorar[5] == 0
	AAdd(aCposImp,{"PJ_HRSTRAB",STR0141}) //A duração da jornada deve estar preenchida.
Endif  
If aHorar[8] > 0
	If aHorar[10] == 0
		AAdd(aCposImp,{"PJ_HRSINT1",STR0142}) //A duração do primeiro intervalo deve estar preenchida.
	Endif	
	If aHorar[9] == 0
		AAdd(aCposImp,{"PJ_ENTRA2",STR0143}) //O término do primeiro intervalo deve estar preenchido.
	Endif	
Endif
If aHorar[11] > 0
	If aHorar[13] == 0
		AAdd(aCposImp,{"PJ_HRSINT2",STR0144}) //A duração do segundo intervalo deve estar preenchida.
	Endif	
	If aHorar[12] == 0
		AAdd(aCposImp,{"PJ_ENTRA3",STR0145}) //O término do segundo intervalo deve estar preenchido.
	Endif	
Endif
If aHorar[14] > 0
	If aHorar[16] == 0
		AAdd(aCposImp,{"PJ_HRSINT3",STR0146}) //A duração do terceiro intervalo deve estar preenchida.
	Endif	
	If aHorar[15] == 0
		AAdd(aCposImp,{"PJ_ENTRA5",STR0147}) //O término do terceiro intervalo deve estar preenchido.
	Endif	
Endif	
	
SX3->(dbSetOrder(2))

If Len(aCposImp)>0
	lRet := .F.
	aAdd(aLogProc, OemToAnsi(STR0138) + " -> " + OemToAnsi(aHorar[17])+ " -- " + OemToAnsi(aHorar[18])) //##"Turno/Horário "
	For nX := 1 to Len(aCposImp)
		If SX3->(MsSeek(aCposImp[nX,1]))
			aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + aCposImp[nX,2])
		EndIf 
	Next nI   
	aAdd(aLogProc, "")
Endif

RestArea(aArea)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fTpIdPCD  ³ Autor ³ Marcia Moura		    ³ Data ³ 13/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Selecionar Indicador pessoa com deficiencia                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fTpIdPCD   											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ TAbela S61                                				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpIdPCD()

Local cTitulo:= OemtoAnsi(STR0148) //"Indicativo cotnratcao PCD" //
Local MvPar
Local MvParDef := "012"
Local lRet := .T.
Local lOpt := .F.
Local cAlias := Alias()

Static aCat5:={	OemtoAnsi(STR0149),;  	//0 - desobrigado
		      	OemtoAnsi(STR0150),; 	//1 - dispensado parcialmente
		      	OemtoAnsi(STR0159),;	//2 - Com exibilidade suspensa, mesmo que parcialmente em virtude de Termo de Compromisso firmado com o Ministério do Trabalho
			  	OemtoAnsi(STR0160)}  	//9 - Obrigado


	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno

// Chama funcao f_Opcoes
	lOpt := f_Opcoes(@MvPar,cTitulo,aCat5,MvParDef,12,49,.T.)

	If lOpt
		&MvRet :=  MvPar
	EndIf

	VAR_IXB := MvPar
	
Return( lRet )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fTpIdAPD  ³ Autor ³ Marcia Moura		    ³ Data ³ 13/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Selecionar Indicador Contrta. Aprendiz                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fTpIdAPD   											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ TAbela S62                                				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpIdAPD()

Local cTitulo:= OemtoAnsi(STR0152) //"Indicativo cotnratcao Menor Aprendiz 
Local MvPar
Local MvParDef := "012"
Local lRet := .T.
Local lOpt := .F.                                          
Local cAlias := Alias()

Static aCat6:={	OemtoAnsi(STR0149),;  	//0 - Desobrigado
		      	OemtoAnsi(STR0150),; 	//1 - Dispensado parcialmente
			  	OemtoAnsi(STR0151)}		//2 - Obrigado


	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno

// Chama funcao f_Opcoes
	lOpt := f_Opcoes(@MvPar,cTitulo,aCat6,MvParDef,12,49,.T.)

	If lOpt
		&MvRet :=  MvPar
	EndIf

	VAR_IXB := MvPar
	
Return( lRet )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fTpIdIE   ³ Autor ³ Marcia Moura		    ³ Data ³ 13/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Selecionar Indenficador da Instituicao Educativa            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fTpIdIE   											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ TAbela S62                                				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpIdIE()

Local cTitulo:= OemtoAnsi(STR0156) //"Indicativo cotnratcao Menor Aprendiz 
Local MvPar
Local MvParDef := "12"
Local lRet := .T.
Local lOpt := .F.
Local cAlias := Alias()

Static aCat:={OemtoAnsi(STR0157),;  //Sim
			  OemtoAnsi(STR0158)}  //Nao


	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno

// Chama funcao f_Opcoes
	lOpt := f_Opcoes(@MvPar,cTitulo,aCat,MvParDef,12,49,.T.)

	If lOpt
		&MvRet :=  MvPar
	EndIf

	VAR_IXB := MvPar
	
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fEFDMsg   ³ Autor ³ Marcos Coutinho	     ³ Data ³ 18/05/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se o usuário deseja ou não emitir msg de           ³±±
±±³          ³confirmação ao realizar a integração de um registro         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fEFDMsg   											 	  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Varias funcoes irão utilizar                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fEFDMsg()
	If lEFDMsg
		//     Atenção              Registro enviado ao TAF com sucesso
		Aviso( OemtoAnsi(STR0045) , OemtoAnsi(STR0161),	{ STR0162 } )
	EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³MsgErro   ³ Autor ³ Eduardo	     ³ Data ³ 18/05/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se o usuário deseja ou não emitir msg de           ³±±
±±³          ³com o aviso do erro gerado 						       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fEFDMsg   											 	  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Varias funcoes irão utilizar                    			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fEFDMsgErro(cMsgErro)
Default cMsgErro:= ""
	If lEFDMsg
		//     Atenção             
		Aviso( OemtoAnsi(STR0045) , cMsgErro,	{ STR0162 } )
	EndIf
Return

/*/{Protheus.doc} fStatusTAF(@aTpAlt,cStatus,cStat1)
Retorna o array aTpAlt que irá definir qual será o leiaute a ser gerado no TAF:
por exemplo (aTpAlt[3] = .T. refere-se a alteração contratual evento S-2206)

@type function
@sample	fStatusTAF(@aTpAlt,cStatus,cStat1,cFuncaoPai,aContainer)
@param		aTpAlt  - Carregada com as posições que poderão gerar os eventos do eSocial, ex: {.T.,.F.,.T.} irá gerar o evento S-2200
@param		cStatus - Retorna o Status do evento S-2200, a partir da função TAFGetStat
@param		cStat1  - Retorna o Status do evento S-2100, a partir da função TAFGetStat
@param		cFuncaoPai - Armazena o nome da função pai (Usado em validações especificas)
@param		aContainer - Armazena os valores de lRetif, lAltCad e lAltCon
@return	aTpAlt  - devolve por referência 
@author	Claudinei Ribeiro Soares
@since		12/16/2017
@version	P12

Tipos de retorno do Status:
"-1": Registro não encontrado na base do TAF
" ": Registro encontrado no TAF - não submetido ao processo de validação
"0": Registro encontrado no TAF - válido
"1": Registro encontrado no TAF - inválido
"2": Registro encontrado no TAF - transmitido e aguardando retorno do Governo
"3": Registro encontrado no TAF - transmitido e não autorizado ( retornado com erro )
"4": Registro encontrado no TAF - transmitido e autorizado
"6": Registro encontrado no TAF - pendente de exclusão no Governo ( S-3000 )
"7": Registro encontrado no TAF - exclusão validada pelo Governo ( S-3000 )

/*/
Function fStatusTAF(aTpAlt,cStatus,cStat1,cFuncaoPai,aContainer)
Local lRetif		:= {}
Local lAltCad		:= {}
Local lAltCon		:= {}

Default cStatus		:= ""
Default cStat1		:= ""
Default aTpAlt		:= {}
Default cFuncaoPai	:= "" 
Default aContainer	:= {}

//	cStatus := TAFGetStat( "S-2100", cCPF)
//	cStat1  := TAFGetStat( "S-2200", cCPF)
//	cStat2  := TAFGetStat( "S-2299", cCPF)

	//-----------------------
	//| Validação cFuncaoPai
	//| Se cFuncaoPai estiver preenchida é que possui sua 'própria' regra de validação
	//----------------------------------------------------------------------------------
	If Empty( cFuncaoPai ) 		
		If (cStatus == "-1" .and. cStat1  == "-1")
			aTpAlt := {.T.,.F.,.F.,.F.} // o evento pesquisado nao existe
		Elseif (cStatus  $ " |1|3") 
			aTpAlt := {.T.,.F.,.F.,.F.} // gerar o 2200
		Elseif (cStat1  $ " |1|3") 			
			aTpAlt := {.F.,.T.,.F.,.F.} // gerar o 2100
		Elseif ( (cStatus == "0" .or. cStat1 == "0") .OR. (cStatus == "4" .or. cStat1 == "4") )
			aTpAlt := {.F.,.F.,.T.,.F.} // gerar o 2206 ou o nao periodico que o cliente quiser enviar
		Endif
	ElseIf( cFuncaoPai == "GPEA010" )
		//---------------------------------------
		//| Função de validação vinda da GPEA010
		//---------------------------------------
		//| Registro não encontrado
		//| Se ele não encontrar o registro na tabela C9V, ele gerará um registro novo
		//| Eventos: S2200 e S2300
		//----------------------------------
		lRetif	:= aContainer[1,1]
		lAltCad	:= aContainer[1,2]
		lAltCon	:= aContainer[1,3]
		
		if  cStatus == "-1" .and.  cStat1 == "-1"
			aTpAlt := {.T.,.F.,lAltCad,lAltCon}
		else
			//----------------------------------
			//| Aguardando Retorno
			//| Se ele encontrar o registro, mas ele esta em transito, ele não realiza nenhuma alteração
			//| Eventos: Todos
			//----------------------------------
			if cStatus == "2" .or. cStat1 == "2"
				MsgAlert(OemToAnsi(STR0163)) 
				lRet := .F.
				
			//----------------------------------
			//| Alteração Retificadora
			//| Entrou pelo 2100, mas esta com erro entao sobrepoe o 2100 como retiricadora
			//| Eventos: 2100
			//----------------------------------
			elseif (cStatus == "-1" .and.  cStat1  $ " |0|1|3") // 
				aTpAlt := {.F.,.T.,.F.,.F.}

			//----------------------------------
			//| Alteração Retificadora
			//| Se não existe nem o 2100 e nem o 2200 OU Entrou pelo 2200, mas esta com erro entao sobrepoe o 2200 como retificadora
			//| Eventos: 2100, 2200
			//----------------------------------
			elseif (cStatus == "-1" .and.  cStat1 == "-1") .OR. (cStatus  $ " |0|1|3")
				aTpAlt := {.T.,.F.,lAltCad,lAltCon}
				
			//----------------------------------
			//| Alteração Cadastral ou Contratual
			//| Se 2100 com sucesso OU 2200 validado OU erro de validacao 
			//| Envia retificadora da 2100, alteracao cadastral e contratual
			//| Eventos: 2100
			//----------------------------------
			elseif cStat1 == "4" .or. (val(cStatus) >= 0 .and. val(cStatus) < 2 )
				aTpAlt := {.F.,lRetif,lAltCad,lAltCon}

			//----------------------------------
			//| Alteração Cadastral e Contratual
			//| Envia retiricadora da 2200 ou 2300 -> alteracao contratual e cadastral 
			//| Eventos: 2200, 2300
			//----------------------------------
			elseif cStatus  == "4" 
				aTpAlt := {lRetif,.F.,lAltCad,lAltCon}
			Endif	
		Endif	

	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} FeSoc2Err
Função criada para fazer o de/para dos erros criados nas funções GRV() do eSocial com os erros utilizados no gerenciador de integração.
Durante o desenvolvimento da fila de integração foi iniciado um trabalho de padronização desses códigos, visto que a relação sendo 1x1 não existe
@Param	cErro	- Erro do eSocial a ser convertido para o erro de integraçãdo - FeSoc2Err()
@Param	cErroXERP- Descrição do Erro(PASSAR POR REFERÊNCIA)
@Param	nMsg	- Tipo de Mensagem (1= Erro ou 2 = Alerta )
@Author	Eduardo
@Since	19/05/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
function FeSoc2Err( cErro, cErroXERP ,nMsg)

Local	cErroDePara	:= ""
Local	aErros		:= {}
Local 	aWarn		:= {}
Local	nPosErr		:= 0

default cErro		:= ""
default cErroXERP	:= ""
default nMsg 		:= 1 
cErroDePara	:=	''
nPosErr		:=	0

aErros 		:= { 	;
						{ 'ERRO01' , "Verificação para validação da integração 2230, Existe um registro com essa mesma chave e com data término em branco'" } ,;
						{ 'ERRO02' , "Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) correspondente ao evento de alteração do trabalhador."},;
						{ 'ERRO04' , "O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET."},;
						{ "000001" , "Erro de estrutura, favor verificar o Layout TAF."},;
						{ "000002" , "Filial não cadastrada no Cadastro de Complemento de Empresa do TAF."},;
						{ "000003" , "Erro na exclusão do registro."},;
						{ "000004" , "Erro de integridade, registro não pode ser excluído."},;
						{ "000005" , "Erro de duplicidade de registro. Clique em Depurar para mais informações!"},;
						{ "000006" , "Ambiente Desatualizado, o cadastro referente ao evento não existe no repositório de dados do ambiente."},;
						{ "000007" , "A operação solicitada no XML está em desacordo com o cenário do registro na base do TAF"},;
						{ "000008" , "Existem TAG´s do XML com informações duplicadas, a integração não será realizada"},;
						{ "000009" , "Registro não integrado. Duplo clique para mais informações!"},;
						{ "000010" , "Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) correspondente ao evento de alteração do trabalhador."},;
						{ "000011" , "Para a integração do evento de alteração S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador Sem Vínculo - Início) correspondente ao evento de alteração ou término do trabalhador sem vínculo."},;
						{ "000012" , "O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET."},;
						{ "000013" , "O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) com inconsistência ou não validado pelo RET."},;
						{ "000014" , "Existe um registro com essa mesma chave e com data término em branco"},;
						{ "000015" , "Existem campos da chave que não foram enviados na mensagem, não foi possível realizar a integração deste registro"},;                                                                                                                                                                                                                                                                                                                                                                                                 
						{ "000016" , "Ocorreu um erro interno do sistema durante a integração deste registro, tente novamente"},;
						{ "000017" , "Não é possível integrar um evento de Alteração quando houver uma Finalização ativa."},;
						{ "000018" , "Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para este Afastamento."},;
						{ "000019" , "Não é permitido a integração deste evento, enquanto houver outra alteração pendente de transmissão"},;
						{ "000020" , "Não é possível integrar um evento de retificação, referente ao Início do Afastamento, quando houver uma Alteração ou Finalização ativa"},;   
						{ "000021" , "Erro de Concorrência - Não foi possível realizar a gravação do registro pois estava reservado por outro usuário"},;   
						{ "000022" , "Erro de chave duplicada, favor verificar as informações que estão sendo integradas."},;
						{ '000023' , "O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) aguardando retorno do Governo." } ,;
						{ '000024' , "O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET." } ,;
						{ '000025' , "Verificação para validação de integração 2250, Não é permitido a integração deste evento, enquanto outro tiver pendente de transmissão." } ,; 
						{ '000026' , "Verificação para validação de integração S-3000, Exclusão direta de Evento - A chave do evento enviado no S-3000 não estava transmitida ao Governo." },;  
						{ 'ERRO15' , "Verificação para validação de EventosNão Periódicos, Existem campos da chave que não foram enviados na mensagem, não foi possível realizar a integração deste registro" } ,; 
						{ 'ERRO16' , "Verificação para validação de EventosNão Periódicos, Ocorreu um erro interno do sistema durante a integração deste registro, tente novamente" } ,; 
						{ 'ERRO17' , "Verificação para validação de EventosNão Periódicos, Não é possível integrar um evento de Alteração quando houver uma Finalização ativa.'" } ,; 
						{ 'ERRO18' , "Verificação para validação de EventosNão Periódicos, Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para este Afastamento." } ,;
						{ 'ERRO19' , "Verificação de chave duplicada, Erro de chave duplicada, favor verificar as informações que estão sendo integradas." }}  

if ( nPosErr := aScan( aErros , {|x| x[ 1 ] == allTrim( cErro ) } ) ) > 0
	cErroDePara := "000009"
	cErroXERP   := aErros[ nPosErr  , 2 ]
else 
	cErroXERP:= cErro
endif

return cErroDePara
#include "rwmake.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "ap5mail.ch"
#Define ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUEST11³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 06/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Chamada do Programa de Criacao da prenota entrada via      ³±±
±±³          ³ arquivo XML                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³02/08/10³ Tratamento PIA                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³03/03/11³ Nao permitir a inclusao de nota de entrada   ³±±
±±³               ³        ³ quando for operador logistico e o xml nao    ³±±
±±³               ³        ³ possuir etiquetas dos pallets.(Projeto PIA)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³04/03/11³ Incluida funcao alltrim no array que grava   ³±±
±±³               ³        ³ das etiquetas para evitar erro de leitrura   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³08/03/11³ Alteracao na inicializacao do array          ³±±
±±³               ³        ³ _aetiquetas para que quando seja recebido    ³±±
±±³               ³        ³ mais de um xml ao mesmo tempo o programa     ³±±
±±³               ³        ³ crie um processo para cada xml.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³14/03/11³ Criacao de parametro para informar o TES     ³±±
±±³               ³        ³ utilizado na nota fiscal de entrada.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³21/03/11³ Revisao geral referente a validacao do xml   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³23/03/11³ Incluido tratamento para conectar com o ftp  ³±±
±±³               ³        ³ para baixar os arquivos enviados pelo        ³±±
±±³               ³        ³ operador logistico.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³25/03/11³ Criacao de parametro para envio de email.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³05/04/11³ Correcao na inicializacao da variavel _lProc ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³06/04/11³ Gravar produto e qtde no email.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³06/04/11³ Gerar uma numeracao unica do processo de     ³±±
±±³               ³        ³ faturamento, independente do operador log.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³29/04/11³ Inserida funcao STRTRAM no tratamento da     ³±±
±±³               ³        ³ variavel _cetiq para evitar erro de digitacao³±±
±±³               ³        ³ da KMC.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³04/05/11³ Validar se o CNPJ destinatario do xml eh o   ³±±
±±³               ³        ³ CNPJ da Crown                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³04/05/11³ Verificar se a etiqueta já foi recebida      ³±±
±±³               ³        ³ atraves de outra nota do operador logistico  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³16/05/11³ Adicionada nova validacao para nao permitir  ³±±
±±³               ³        ³ o recebimento se a etiqeuta já foi recebida  ³±±
±±³               ³        ³ em outra nota.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³16/05/11³ Adicionada nova validacao para nao permitir  ³±±
±±³               ³        ³ o recebimento se a etiqueta esta sendo       ³±±
±±³               ³        ³ mencionada duas vezes no mesmo xml.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³16/05/11³ Correcao na verificacao da tag da etiqueta,  ³±±
±±³               ³        ³ ajustar a tag quando a KMC informar ponto e  ³±±
±±³               ³        ³ virgula em duplicidade na tag.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³19/05/11³ Correcao na verificacao se o codigo do       ³±±
±±³               ³        ³ produto de lata informado no xml eh o mesmo  ³±±
±±³               ³        ³ codigo do produto na tabela CB0 ref. a       ³±±
±±³               ³        ³ etiqueta informada no xml.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³26/07/11³ Correcao para rejeitar a nota se ela nao     ³±±
±±³               ³        ³ tiver a chave da nf-e preenchida na tag      ³±±
±±³               ³        ³ _oXml:_protNFE:_infProt                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³27/07/11³ Tratamento para validar a qtde de retorno    ³±±
±±³               ³        ³ referente ao material de embalagem.          ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³27/07/11³ Nao validar o CNPJ destinatario se o         ³±±
±±³               ³        ³ ambiente for de homologacao.                 ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³27/07/11³ Validar se o emitente do xml eh o mesmo      ³±±
±±³               ³        ³ cliente original da etiqueta.                ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³28/07/11³ Utilizar a tabela PBZ para validar a qtde    ³±±
±±³               ³        ³ do material de embalagem.                    ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³01/08/11³ Validar o valor total do item.               ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³03/08/11³ Correcao na identificacao da nf original.    ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³04/08/11³ Correcao na identificacao da material de     ³±±
±±³               ³        ³ embalagem ref.a etiquetas antigas que nao    ³±±
±±³               ³        ³ tem o material de emb.identificado na etiq.  ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³05/08/11³ Verifica se todas as notas fiscais das etiq. ³±±
±±³               ³        ³ relacionadas no xml, estao relacionadas      ³±±
±±³               ³        ³ tambem no xml na tag _REFNFE                 ³±±
±±³               ³        ³ Chamado 222.693.Projeto melhoria PIA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³10/08/11³ Retirada a mensagem de homologacao do email  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³12/08/11³ Correcao no tratamento da tag das etiquetas, ³±±
±±³               ³        ³ para retirar o ponto e virgula no fim da tag ³±±
±±³               ³        ³ se ele existir. O xml da KMC vem sempre sem  ³±±
±±³               ³        ³ ponto e virgula, porem qdo gerado manualmente³±±
±±³               ³        ³ pode ocorrer do usuario na geracao do xml,   ³±±
±±³               ³        ³ e que acaba causando a rejeicao do arquivo.   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³09/11/11³ Tratamento de arredondamento no total da NF  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³27/02/12³ Chamado 237969 - Substituicao da variavel    ³±±
±±³               ³        ³_cCOD por _cCODCF pois outro programa estava  ³±±
±±³               ³        ³substituindo o conteudo da mesma pelo codigo  ³±±
±±³               ³        ³do produto e a mesma se refere a codigo do    ³±±
±±³               ³        ³cliente ou fornecedor, e com isso nao gravava ³±±
±±³               ³        ³a chave da NFe no campo F1_CHVNFE			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³01/03/12³ Chamado 237969 - Gravacao da chave da NFe nas³±±
±±³               ³        ³tabelas fiscais (SF3 e SFT)         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³01/03/13³ Chamado 264820 - Permtirir o recebimento de  ³±±
±±³               ³        |um xml em contingencia.             		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³20/03/13³ Chamado 264820 - Tratamento para considerar  ³±±
±±³               ³        |apenas o xml da filial em processamento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³30/04/13³ Chamado 264820 - incluida validacao para nao ³±±
±±³               ³        |receber etiquetas no mesmo xml com status     ³±±
±±³               ³        |diferente.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³07/05/13³ Chamado 264820 - incluida mensagem do status ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³08/05/13³ Chamado 264820 - Alteracao no calculo da     ³±±
±±³               ³        ³ folha considerando a qtde de camadas do palet³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³23/05/13³ Chamado 264820 - Validar se as etiquetas     ³±±
±±³               ³        ³ pertencem a um mesmo processo de faturamento ³±±
±±³               ³        ³ qdo se tratar de um faturamento de emergencia³±±
±±³               ³        ³ ou contingencia.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³27/05/13³ Chamado 264820 - Alteracao do conteudo do    ³±±
±±³               ³        ³ campo PAH_A_CONT qdo for contingencia.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³27/05/13³ Chamado 264820 - Alteracao da mensagem para  ³±±
±±³               ³        ³ recebimento xml para encerrar processo em    ³±±
±±³               ³        ³ emergencia.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto(MRC)  ³03/06/13³ Chamado 264820 - Alteracao da mensagem para  ³±±
±±³               ³        ³ recebimento xml em contingencia.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³04/09/13³ Nao validar qtd de folha para PTG e vl neg.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³20/09/13³ chamado 280410 - Nao validar etiqueta nova e ³±±
±±³               ³        ³ em estoque.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³02/10/13³ chamado 280605 - Incluida condicao para gerar³±±
±±³               ³        ³ movimento de saida no almox.01 qdo do        ³±±
±±³               ³        ³ recebimento do xml que finaliza o processo de³±±
±±³               ³        ³ emergencia.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³02/10/13³ chamado 280605 - Alteracao no tratamento do  ³±±
±±³               ³        ³ xml em contingencia. O xml recebido em con-  ³±±
±±³               ³        ³ tingencia devera efetuar a inclusao da nota  ³±±
±±³               ³        ³ de entrada mesmo sem a chave da nf-e e o     ³±±
±±³               ³        ³ segundo xml recebido com a chave, deverah    ³±±
±±³               ³        ³ atualizar a chave na nota.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³02/10/13³ chamado 280605 - Correcao no almox. da nf    ³±±
±±³               ³        ³ entrada para nao verificar o almoxarifado de ³±±
±±³               ³        ³ poder terceiros.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³13/08/14³ chamado 302901 - comentado IF QTD Folhas P.G.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³08/09/14³ chamado 304512 - acetar QTD Folhas diferente ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³06/03/15³ Projeto A005/15 - CHAMADO 316822: 			  ³±±
±±³		 	      ³        ³ Grava campo F1_HORA						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³07/04/15³ Chamado 319310. Correção da TAG _DHEMI da    ³±±
±±³		 	      ³        ³ versao da nota fiscal 3.1					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/04/16³ Chamado 344798. ajuste para mais de um       ³±±
±±³		 	      ³        ³ operador logistico com operacao PIA		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³03/06/16³ Chamado 343489. ajuste na validacao da serie ³±±
±±³		 	      ³        ³ da nota fiscal                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ William Rodri ³27/12/17| #370716 - Ajustado para realizar gravacao na ³±±
±±³               ³        | tabela PAH sem IF na condicao de reclock     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³20/02/18| 362811 - Protheus 12. Adaptação do array     ³±±
±±³               ³        | do item da nota fiscal ref. doc origem       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUEST11(aParams)

	Private _nProb
	Private _nQtdTot
	Private _OpLogis := {} // {"KMC_HOMOLOG/Retorno","MASTER_CARGAS_HOMOLOG/Retorno"}  // Ricardo Lima - 07/04/16

	Public _lOpLogistico := .F.  // RICARDO LIMA - 03/06/16

	// Ricardo Lima - 07/04/16
	if Select("SX2") == 0
		prepare environment empresa aParams[01] filial aParams[02] funname "SigaEST"
	endif

	_OpLogis := CTBSplit( GetNewPar("CE_XMLFOLDER",""), ",") // Ricardo Lima - 07/04/16

	// Ricardo Lima - 07/04/16
	for op := 1 to len(_OpLogis)

		if Select("SX2") == 0
			conout("ALUEST11: Inicio JOB")
			u_IaEst11(aParams[01],aParams[02],_OpLogis[op])
			if _nProb > 0
				conout("ALUEST11: Houve problemas no processamento de alguns arquivos, favor verificar o log.")
			endif
			conout("ALUEST11: Fim JOB")
		else
			MSAGUARDE({|| u_IaEst11(NIL,NIL,_OpLogis[op]) }	, "Aguarde, Processando Arquivos XML...")
			/*Alert("Processamento Concluído!!!" + chr(13) + chr(10);
			+ iif(_nProb>0,"Verifique o arquivo de LOG para ter informações do(s) " +str(_nProb)+ " problema(s).","Nenhum problema encontrado."))*/
			If _nProb >0
				Alert("Processamento Concluído!!!" + chr(13) + chr(10);
				+ iif(_nProb>0,"Verifique o arquivo de LOG para ter informações do(s) " +str(_nProb)+ " problema(s).","Nenhum problema encontrado."))
			Else
				MsgInfo("Processamento Concluído!!!" + chr(13) + chr(10)+"Nenhum problema encontrado.","Processamento Concluído!")//Alex Borges - 20/02/18 - Chamado 362811
            EndIf
		endif
	next

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  IAEST11 ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 06/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Criacao da prenota de entrada via arquivo XML              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alexandre     ³29/04/10³Verificacao do Tipo de Nota de Entrada        ³±±
±±³ Alexandre     ³30/08/10³Verificacao de existencia de chave no xml     ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function IAEST11(_cEmp, _cFil,_OpLogis)

	Local _nX, _nY
	Local _cArqXml
	Local _aArquivos, _aDados, _aItens, _aRet
	Local _cDir, _cDirLog, _cDirProc, _cDirErro,_cDirEmp, _cTipo
	Local _cCNPJ, _cAmb, _lRet

	Private lMsErroAuto, cError, cWarning  //Variaveis padrao para execucao de rotina interna, nao pode mudar o nome
	Private _mErro

	Private _aEtiquetas := {} // Luiz Cesar - 23/08/2010 - Projeto PIA

	Private _aMe        := {}   //Alberto - 27/07/11
	Private _cNfOri		:= ""   //Alberto - 27/07/11
	Private _cSeriOri	:= ""   //Alberto - 27/07/11
	Private _lValidaME  := .t.  //Alberto - 04/08/11
	Private _nQtdEtiq   := 0    //Alberto - 04/08/11
	Private _nQtdFolTo  := 0    //Alberto - 04/08/11
	Private _aNfOri     := {}   //Alberto - 05/08/11
	Private _aNfOriErr  := {}   //Alberto - 05/08/11

	//Alberto - 10/08/11- Retirada a mensagem de homologacao
	Private _cMensAmb :=""
	//If !ALLTRIM(UPPER(GetEnvServer())) $('ENVIRONMENT','ENV_TESTES') // Se for rpo da producao
	//	_cMensAmb :="Homologacao"
	//Endif
	//Alberto - 02/10/13- Guarda o horario inicial e final do processamento
	Private _cHoraIni :=time()
	Private _cHoraFim :=time()

	//Default IIF(_cEmp==NIL,SM0->M0_CODIGO,_cEmp)//	:= '01' //SM0->M0_CODIGO //'01'
	//Default IIF(_cFil==NIL,SMO->M0_COFIL,_cFil)//	:= '02' //SM0->M0_CODFIL //'02'
	If _cEmp =NIL
		_cEmp:=SM0->M0_CODIGO
	Endif
	If _cFil =NIL
		_cFil:=SM0->M0_CODFIL
	Endif

	if Select("SX2") == 0
		prepare environment empresa _cEmp filial _cFil funname "SigaEST"
	endif

	_cTO := GetNewPar("CE_EMAILPP"	,"ricardo.lima@mrconsultoria.com.br") //Email projeto PIA  //Alberto - 25/03/11- Criacao de parametro para envio email
	_cCC := ""
	if _cCC == ";"
		_cCC := ""
	Endif
	//Alberto -23/03/11 - Tratamento para conecatar ftp
	_cFTPurl	:= GetNewPar("CE_XMLURL"	,"")	//Enderco FTP
	_cFTPPort	:= GetNewPar("CE_XMLPORT"	,"")	//Porta FTP
	_cFTPUser	:= GetNewPar("CE_XMLUSER"	,"")	//Usuario FTP
	_cFTPPsw	:= GetNewPar("CE_XMLPSW"	,"")	//Senha FTP
	_cFTPFolder	:= _OpLogis // GetNewPar("CE_XMLFOLDER"	,"")	//Pasta dentro do FTP // Ricardo Lima - 07/04/16
	_cRaizNfe	:= GetNewPar("CE_XMLDRAIZ"	,"\XMLNfeEntpia")				//Diretorio Raiz dos XML
	_cDir		:= GetNewPar("CE_XMLDREC"	,"\XMLNfeEntPia\Recebidas\")	//Diretorio dos arquivos a serem processados
	_cDirLog	:= GetNewPar("CE_XMLDLOG"	,"\XMLNfeEntpia\Log\")			//Diretorio do Log de erros
	_cDirErro	:= GetNewPar("CE_XMLDERRO"	,"\XMLNfeEntpia\XMLErro\")		//Diretorio com os arquivos que tiveram erros
	_cDirProc	:= GetNewPar("CE_XMLDPROC"	,"\XMLNfeEntpia\Processadas\")	//Diretorio dos arquivos processados pelo sistema
	_cDirEmp	:= ""
	_nArred     :=GetNewPar("CE_XMLARRE"	,0.02)	//Variacao Aceita por arredondamento
	_aDados 	:= {}
	_aItens 	:= {}
	_aRet		:= {}
	cError		:= ""
	cWarning	:= ""
	_mErro		:= ""
	_cTipo		:= ""
	_cCNPJ 		:= ""
	_nProb		:= 0
	_nQtdTot    := 0
	_lProc		:= .T.
	_cDoc   := " "
	_cSerie := " "

	ConOut("ALUEST11: Iniciando")

	if !u_xmlFtp("D",_cFTPurl,_cFTPPort,_cFTPUser,_cFTPPsw,_cFTPFolder,_cDir, "")
		_merro := " Problemas ao acessar o FTP "+ENTER
	endif

	_aArquivos	:= DIRECTORY(_cDir+ "*.xml")

	If !File( _cRaizNfe )
		MakeDir(_cRaizNfe)
	endif

	If !File( Substr( _cDir, 1, len(_cDir)-1 ))
		MakeDir(_cDir)
	endif

	if len(_aArquivos) == 0
		_merro := " (Nenhum arquivo a ser processado) "
	endif

	for _nX := 1 to len(_aArquivos)

		_lConting:= .f.//Alberto - 01/03/13- Tratamento para recepcao de xml gerado em contingencia pela KMC
		_lContFim:= .f.//Alberto - 01/03/13- Tratamento para recepcao de xml gerado em contingencia com chave pela KMC
		_lProc :=.t.  //Alberto - 05/04/11 - Correcao para nao rejeitar os demais arquivos lidos
		_lEmerg:= .f.  //Alberto - 27/05/13-Gerar mensagem especifica para xml recebido para finalizar processo gerado em emergencia
		_cArqXml := _cDir + _aArquivos[_nX][01]
		ConOut("ALUEST11: Lendo-> " + _cArqXml)

		_oXml := XmlParserFile( _cArqXml, "_", @cError, @cWarning )

		_nXmlStatus := XMLError()

		if empty(alltrim(cError))
			if type("_oXml:_NFeProc:_NFE") <> "U"
				_oNF        := _oXml:_NFeProc:_NFE
				_oChave		:= _oXml:_NFeProc:_protNFE:_infProt
				//*-------------------------------------*
				//* Incluido por Alexandre em 30/08/10  *
				//*-------------------------------------*
			elseif type("_oXml:_NFE") <> "U"
				_oNF        := _oXml:_NFE
				if type("_oXml:_protNFE:_infProt") <> "U"
					_oChave		:= _oXml:_protNFE:_infProt
				Elseif Type("_oNF:_InfNfe:_IDE:_dhCont")<>"U"  //Alberto - 01/03/13 -Tratamento para recepcao de xml gerado em contingencia
					_lConting:= .t.
				else
					If !_lConting //Alberto - 01/03/13-Permitir o recebimento de xml em contingencia.O sistema liberarah o processo de faturamento mas nao gerarah a nota de entrada
						_merro 	+= " Arquivo Inválido - Não localizada Chave no Arquivo XML. "+ENTER
						alert("Erro no XML " + _cArqXml + chr(13) +;
						" Arquivo Inválido - Não localizada Chave no Arquivo XML "	)
						_lProc		:= .F.
					Endif
				endif
			else
				_oNF	:= Nil
				_cDoc   := " "
				_cSerie := " "
				_merro 	+= " Arquivo Inválido - Não localizada Árvore XML. "+ENTER
				alert("Erro no XML " + _cArqXml + chr(13) +;
				" Arquivo Inválido - Não localizada Árvore XML "	)
				_lProc		:= .F.
			endif
		else
			_oNF	:= Nil
			//*-------------------------------------*
		endif

		if _oNF == Nil
			alert("Erro no XML " + _cArqXml)
			ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
			_merro 	+= " Arquivo Inválido "+ENTER
			_lProc		:= .F.
		Else // Alberto - 26/07/11 - Só prosseguir na validacao do xml se o objeto _oNf for valido

			//Alberto-20/03/13-Se o xml for de outra filial da Crown, nao efetua o tratamento do arquivo, pois outro schedule da filial correta irah tratar
			_oDestino   := _oNF:_InfNfe:_Dest
			_cCNPJDest :=   _oDestino:_CNPJ:TEXT
			If AllTrim(SM0->M0_CGC) <> Alltrim(_cCNPJDest)
				loop
			Endif

			// Ricardo Lima - 07/04/16
			IF substr(upper(_oNF:_InfNfe:_IDE:_NatOp:Text),1,14) <> "BENEFICIAMENTO" .or. substr(upper(_oNF:_InfNfe:_IDE:_NatOp:Text),1,7) <> "RETORNO"
				DbSelectArea("SX5")
				DbSetOrder(1)
				if DbSeek( xFilial("SX5") + "13" + alltrim(upper(_oNF:_InfNfe:_IDE:_NatOp:Text)) )
					_cTipo := SX5->X5_DESCRI
				ELSE
					_cTipo := upper(_oNF:_InfNfe:_IDE:_NatOp:Text)
				endif
			ELSE
				_cTipo := upper(_oNF:_InfNfe:_IDE:_NatOp:Text)
			ENDIF

			_aEtiquetas := {}
			_nQtdTot    := 0
			_aNfOri     := {}  //Alberto - 05/08/11
			//*---------------------------------*
			//* Incluido por Alexandre em 29/04/10  *
			//*---------------------------------*
			_oNFRef     := IIf(Type("_oNF:_InfNfe:_IDE:_NFRef")=="U",Nil,IIf(Type("_oNF:_InfNfe:_IDE:_NFRef:_nNF")=="U",Nil,_oNF:_InfNfe:_IDE:_NFRef))
			// LUIZ CESAR - 17/08/2010 - OP. LOGISTICO

			// Alberto - 27/07/11 -Projeto melhoria PIA
			//	_oNFRefe    := IIf(Type("_oNF:_InfNfe:_IDE:_NFRef")=="U",Nil,IIf(Type("_oNF:_InfNfe:_IDE:_NFRef:_REFNFE")=="U",Nil,_oNF:_InfNfe:_IDE:_NFRef))
			_oNFRefe    := IIf(Type("_oNF:_InfNfe:_IDE:_NFRef")=="U",Nil,IIf(Type("_oNF:_InfNfe:_IDE:_NFRef")=="U",Nil,_oNF:_InfNfe:_IDE:_NFRef))

			// serie - 23,3
			// doc   - 26,9

			// Alberto - 27/07/11 -Projeto melhoria PIA
			If _oNFRefe ==Nil
				_merro 	+= " Tag 'NFRef' referente a nota fiscal de origem incorreta:  "  +ENTER+ "Entrar em contato com o cliente"+ENTER
				alert("Erro no XML " + _cArqXml + chr(13) +;
				" Tag  'NFRef' referente a nota fiscal de origem incorreta: "  +ENTER+"Entrar em contato com o cliente"+ENTER)
				ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
				_nProb++
				_lProc		:= .F.
			Else
				_oNFRefe   	:= IIf(ValType(_oNFRefe)=="O",{_oNFRefe},_oNFRefe)
				For _nY := 1 to Len(_oNFRefe)
					IF type("_oNFRefe["+str(_nY)+"]:_REFNFE")<>"U"
						_cSerOri := alltrim(substr(_oNFRefe[_nY]:_REFNFE:TEXT,23,3))
						_cSerOri := alltrim(str(val(_cSerOri),3,0))
						_cNfOri := alltrim(substr(_oNFRefe[_nY]:_REFNFE:TEXT,26,9))
						aadd(_aNfOri,{alltrim(_cNfOri),alltrim(_cSerOri), NIL}) //Alberto - 05/08/11
					Endif
				Next
				//	    _cchaveret := alltrim(_oNFRefe:_REFNFE:TEXT)
				//	    _cSerOri := alltrim(substr(_cchaveret,23,3))
				//    	_cSerOri := alltrim(str(val(_cSerOri),3,0))
				//	    _cNfOri  := alltrim(substr(_cchaveret,26,9))
			Endif

			//*---------------------------------*
			_oEmitente  := _oNF:_InfNfe:_Emit
			_oIdent     := _oNF:_InfNfe:_IDE
			_oDestino   := _oNF:_InfNfe:_Dest
			_oTotal     := _oNF:_InfNfe:_Total
			_oTransp    := IIf(Type("_oNF:_InfNfe:_Transp")=="U",Nil,_oNF:_InfNfe:_Transp)
			_oDet       := _oNF:_InfNfe:_Det
			_oDet 	   	:= IIf(ValType(_oDet)=="O",{_oDet},_oDet)
			_oCompra    := IIf(Type("_oNF:_InfNfe:_Compra")=="U",Nil,IIf(Type("_oNF:_InfNfe:_Compra:_xPed")=="U",Nil,_oNF:_InfNfe:_Compra) )

			//*--------------------------------------------------------------------------------*
			//* Incluido por Alberto em 03/03/11                                                         *
			//* Nao permitir a inclusao se for operador logistico e o xml nao possuir etiqueta do pallet *
			//*--------------------------------------------------------------------------------*
			if substr(_cTipo,1,14) == "BENEFICIAMENTO" .or. substr(_ctipo,1,7)= "RETORNO"
				_cCNPJFor :=   _oEmitente:_CNPJ:TEXT
				DbSelectArea("SA1")
				DbSetOrder(3)
				DbGoTop()
				DbSeek(xFilial("SA1") + _cCNPJFor)
				If !found()
					_merro 	+= " Cliente nao cadastrado CNPJ: " +_cCNPJFor +ENTER
					alert("Erro no XML " + _cArqXml + chr(13) +;
					" Cliente nao cadastrado CNPJ:"+_cCNPJFor	)
					ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
					_nProb++
					_lProc		:= .F.
					_cDoc  := alltrim(_oIdent:_NNf:Text)    //Alberto - 27/07/11
					_cSerie:= alltrim(_oIdent:_Serie:Text) //Alberto - 27/07/11
				Else
					_cOper := A1_A_OPER
					_cAlmDep:= A1_DEPFECH
					_cCliXml :=SA1->A1_COD+"/"+SA1->A1_LOJA
					_cNomeXml:=ALLTRIM(SA1->A1_NREDUZ)

					//Alberto - 04/05/11 - Validar se o CNPJ do destinatario do xml eh da Crown
					//Alberto - 10/08/11 - Retirada a mensagem de homologacao
					//				If _cMensAmb ="Homologacao" //Alberto - 27/07/11- Nao validar o CNPJ destinatario se o ambiente for de homologacao
					//					_cCNPJDest :=   SM0->M0_CGC
					//				Else
					_cCNPJDest :=   _oDestino:_CNPJ:TEXT
					//				Endif

					If AllTrim(SM0->M0_CGC) <> Alltrim(_cCNPJDest)
						_cNomeDest :=   _oDestino:_XNOME:TEXT
						_merro 	+= " CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+"CNPJ: " +_cCNPJDest +" Destinatario: "+_cNomeDest+ENTER
						alert("Erro no XML " + _cArqXml + chr(13) +;
						"  CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+;
						" CNPJ: " +_cCNPJDest +" Destinatario:"+_cNomeDest+ENTER	)
						ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
						_nProb++
						_lProc		:= .F.
					Endif

					//Alberto - 21/03/11 - Revisao geral referente as validacoes no recebimento do xml
					//Verifica se a nota existe no sistema

					_cDoc  := alltrim(_oIdent:_NNf:Text)
					_cSerie:= alltrim(_oIdent:_Serie:Text)
					DbSelectArea("SF1")
					DbSetOrder(1)
					DbGoTop()
					DbSeek(xFilial("SF1") + Strzero(val(_cDoc),9) + padr(_cSerie,3) + SA1->A1_COD + SA1->A1_LOJA)

					if found()
						//Alberto - 02/10/13- Se o documento nao possuir a chave da nfe significa q foi recebido em contingencia
						If empty(SF1->F1_CHVNFE) .and. !_lConting
							_lContfim :=.t.
						Elseif empty(SF1->F1_CHVNFE) .and. _lConting
							_merro 	+= " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe e foi recebida em contingencia"+ENTER
							alert("Erro no XML " + _cArqXml + chr(13) +;
							" Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe  e foi recebida em contingencia"+ENTER	)
							ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
							_nProb++
							_lProc		:= .F.
						Else
							_merro 	+= " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER
							alert("Erro no XML " + _cArqXml + chr(13) +;
							" Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER	)
							ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
							_nProb++
							_lProc		:= .F.
						Endif
					Endif
					If !empty(_cOper)
						_cEtiq:=' '
						_cCodLata:=" " //Alberto - 19/05/11- Correcao na validacao do produto da etiqueta
						_aME := {}
						_lValidaME :=.t. //Alberto -  04/08/11- Validacao do mat. de embalagem

						_nQtdLata:=0
						For _nY := 1 to Len(_oDet)
							_aNfOriErr  := {}  //Alberto - 05/08/11
							_cCodProd := _oDet[_nY]:_Prod:_cProd:TEXT
							Dbselectarea("SB1")
							Dbsetorder(1)
							Dbseek(xfilial("SB1")+_cCodProd)
							IF !found()
								_merro 	+= " Codigo produto nao existe: "+_cCodProd +ENTER
								alert("Erro no XML " + _cArqXml + chr(13) +;
								"  Codigo produto nao existe: "+_cCodProd	)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Else
								//Alberto - 01/08/11- Validar o valor do item da nota
								_nQtdIt:=val(_oDet[_nY]:_Prod:_qTrib:TEXT)
								_nUnitIt:=val(_oDet[_nY]:_Prod:_vUnCom:TEXT)
								_nTotIt :=val(_oDet[_nY]:_Prod:_vProd:TEXT)
								//*--------------------------------------------------------------------------------*
								//* Incluido por Cristiane em 09/11/11  - 04/09/13                                          *
								//*--------------------------------------------------------------------------------*

								//                			If round((_nQtdIt * _nUnitIt),2) <> _nTotIt
								If round((_nQtdIt * _nUnitIt),2) <> _nTotIt .AND. ( _nTotIt - round((_nQtdIt * _nUnitIt),2) ) > _nArred

									_merro 	+= " Valor total do item invalido. Produto : "+_cCodProd +"  Qtde:"+alltrim(str(_nQtdIt))+"  Unitario:"+alltrim(str(_nUnitIt))+"  Total:"+alltrim(str(_nTotIt))+ENTER
									alert("Erro no XML " + _cArqXml + chr(13) +;
									" Valor total do item invalido: "+_cCodProd +" Qtde: "+alltrim(str(_nQtdIt))+" Unitario: "+alltrim(str(_nUnitIt))+" Total: "+alltrim(str(_nTotIt)))
									ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
									_nProb++
									_lProc		:= .F.

								ElseIf _nTotIt - round((_nQtdIt * _nUnitIt),2)  < -0.01

									_merro 	+= " Valor total do item invalido. Produto : "+_cCodProd +"  Qtde:"+alltrim(str(_nQtdIt))+"  Unitario:"+alltrim(str(_nUnitIt))+"  Total:"+alltrim(str(_nTotIt))+ENTER
									alert("Erro no XML " + _cArqXml + chr(13) +;
									" Valor total do item invalido: "+_cCodProd +" Qtde: "+alltrim(str(_nQtdIt))+" Unitario: "+alltrim(str(_nUnitIt))+" Total: "+alltrim(str(_nTotIt)))
									ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
									_nProb++
									_lProc		:= .F.

								Endif
								//*--------------------------------------------------------------------------------*
								Dbselectarea("SBM")
								Dbsetorder(1)
								Dbseek(xfilial("SBM")+SB1->B1_GRUPO)
								If found() .and. BM_A_TIPO ='L'  // Se o produto for lata
									_nQtdLata+=val(_oDet[_nY]:_Prod:_qTrib:TEXT)
									//Alberto - 27/07/11- Projeto melhoria PIA
									IF type("_oDet["+str(_nY)+"]:_infadprod")<>"U"

										_cInfAdPr := StrTran(_oDet[_nY]:_infadprod:TEXT," ","")  //Alberto - 29/04/11- Inserida STRTRAN para evitar erro de digitacao da KMC
										_cInfAdPr := Substr(_cInfAdPr,Rat("ETIQUETAS:",_cInfAdPr),len(_cInfAdPr)) // Ricardo Lima - 07/04/16
										If empty(_cInfAdPr)
											_merro 	+= " Etiquetas de retorno nao informadas "+ENTER
											alert("Erro no XML " + _cArqXml + chr(13) +;
											" Etiquetas de retorno nao informadas "	)
											ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
											_nProb++
											_lProc		:= .F.
										Else
											//Alberto - 12/08/11- Retira ponto e virgula da tag se estiver depois da ultima etiqueta
											IF (_nPos := RAT(";", _cInfAdPr)) != 0
												If _nPos = len(_cInfAdPr) //Se a posicao do ultimo ponto e virgula for do tamanho da variavel, significa que esta na ultima posicao
													_cInfAdPr:= substr(_cInfAdpr,1,len(_cInfAdpr)-1)
												Endif
											ENDIF
											//Alberto - 04/08/11- Verifica se as etiquetas da tag pertencem a mesma nota fiscal de origem
											_cEtiqNF := ValidaEtiq(_cInfAdPr)
											If !empty(_cEtiqNF)
												_merro 	+= " As seguintes etiquetas mencionadas na mesma tag nao pertecem a mesma nota fiscal de referencia: "+ENTER +_cEtiqNF
												alert("Erro no XML " + _cArqXml + chr(13) +;
												" As seguintes etiquetas mencionadas na mesma tag nao pertecem a mesma nota fiscal de referencia: "+ENTER +_cEtiqNF	)
												ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
												_nProb++
												_lProc		:= .F.
											Endif
											If len(_aNfOriErr)>0
												_cNfOriErr:=""
												For _nI := 1 to len(_aNfOriErr)
													_cNfOriErr += "Etiqueta: "+_aNfOriErr[_nI,3]+ " Nota Fiscal ref.: "+_aNfOriErr[_nI,1]+ " Serie: "+_aNfOriErr[_nI,2]+ENTER
												Next
												_cNfOriErr+=" Notas de origem da Crown referencidas no xml: "
												For _nI := 1 to len(_aNfOri)
													_cNfOriErr+=_aNfOri[_nI,1]+";"
												Next
												_merro 	+=" As seguintes etiquetas pertencem a uma nota fiscal que nao está entre as notas de origem da Crown refenciadas no xml: "  +ENTER +_cNfOriErr
												alert("Erro no XML " + _cArqXml + chr(13) +;
												"  As seguintes etiquetas pertencem a uma nota fiscal que nao está entre as notas refenciadas no xml: "+ENTER +_cNfOriErr	)
												ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
												_nProb++
												_lProc		:= .F.
											Endif

											If empty(_cEtiq)
												_cEtiq := _cInfAdPr
											Else
												IF (_nPos := RAT(":", _cInfAdPr)) != 0
													_cEtiq += ";"+SUBSTR(_cInfAdPr, _nPos+1,len(_cInfAdPr))
												ENDIF
											Endif
										Endif

										_cCodLata := _oDet[_nY]:_Prod:_cProd:TEXT
									Else
										_merro 	+= " Etiquetas de retorno nao informadas "+ENTER
										alert("Erro no XML " + _cArqXml + chr(13) +;
										" Etiquetas de retorno nao informadas "	)
										ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
										_nProb++
										_lProc		:= .F.
									Endif

									//Alberto - 27/07/11 - Tratamento para validar a qtde retornada do material de embalagem
								Elseif  found() .and. BM_A_TIPO <>'L' //Se o produto for material de embalagem
									_nQtd:=val(_oDet[_nY]:_Prod:_qTrib:TEXT)
									_nPos :=Ascan(_aMe,{|x| x[1]=ALLTRIM(_cCodProd)})
									If _nPos = 0
										aadd(_aME,{ALLTRIM(_cCodProd)  ,_nQtd,0, NIL})
									Else
										_aME[_nPos,2]+=_nQtd
									Endif
								Endif
								//Verifica se tem saldo no almoxarifado para efetuar a movimentacao de saida do armazem externo
								_nQtd:=val(_oDet[_nY]:_Prod:_qTrib:TEXT)
								Dbselectarea("SB2")
								Dbsetorder(1)
								Dbseek(xfilial("SB2")+SB1->B1_COD+_cAlmDep)
								If found() .AND. SBM->BM_A_TIPO ='L' //Alberto - 16/05/11 - Verificar o saldo apenas para as latas.Material de embalagem nao movimenta estoque
									If SB2->B2_QATU < _nQtd
										_merro 	+= " Saldo insuficiente do produto "+ALLTRIM(SB1->B1_COD)+ " no almox."+_cAlmDep+" ref.a nota fiscal:"+_cDoc+ENTER+" Saldo: "+alltrim(str(SB2->B2_QATU))+ENTER+" Qtde nota: " +alltrim(str(_nQtd))+ENTER
										alert("Erro no XML " + _cArqXml + chr(13) +;
										" Saldo insuficiente do produto "+ALLTRIM(SB1->B1_COD)+ " no almox."+_cAlmDep+" ref. a nota fiscal:"+_cDoc+ENTER+" Saldo: "+alltrim(str(SB2->B2_QATU))+ENTER+" Qtde nota: " +alltrim(str(_nQtd))+ENTER	)
										ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
										_nProb++
										_lProc		:= .F.
									Endif
								Else
									If !found() .AND. SBM->BM_A_TIPO ='L' //Alberto - 16/05/11 - Verificar o saldo apenas para as latas.Material de embalagem nao movimenta estoque
										_merro 	+= " Saldo insuficiente do produto "+ALLTRIM(SB1->B1_COD)+ " no almox."+_cAlmDep+" ref.a nota fiscal:"+_cDoc+ENTER+" Saldo: "+alltrim(str(0))+ENTER+" Qtde nota: " +alltrim(str(_nQtd))+ENTER
										alert("Erro no XML " + _cArqXml + chr(13) +;
										" Saldo insuficiente do produto "+ALLTRIM(SB1->B1_COD)+ " no almox."+_cAlmDep+" ref. a nota fiscal:"+_cDoc+ENTER+" Saldo: "+alltrim(str(0))+ENTER+" Qtde nota: " +alltrim(str(_nQtd))+ENTER	)
										ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
										_nProb++
										_lProc		:= .F.
									Endif
								Endif
							Endif
						next _nY
						If empty(_cEtiq)
							_merro 	+= " Etiquetas de retorno nao informadas "+ENTER
							alert("Erro no XML " + _cArqXml + chr(13) +;
							" Etiquetas de retorno nao informadas "	)
							ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
							_nProb++
							_lProc		:= .F.
						Else
							_nQtdEtiq :=0
							_nQtdFolTo:= 0
							_cRetEtiq := VerEtiquetas(_cEtiq) // Verifica se as etiquetas existem
							If !empty(_cRetEtiq)
								_merro 	+= " Etiquetas de retorno invalidas "+_cRetEtiq + ENTER
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" Etiquetas de retorno invalidas "+_cRetEtiq	)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif
							If _nQtdLata <> _nQtdTot
								_merro 	+= " Qtde total das etiquetas("+alltrim(str(_nQtdTot))+") nao bate com a qtde de latas informadas na nota fiscal( "+alltrim(str(_nQtdLata)+")")+ENTER
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" Qtde total das etiquetas("+alltrim(str(_nQtdTot))+") nao bate com a qtde de latas informadas na nota fiscal( "+alltrim(str(_nQtdLata))+")"	)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif
							//Alberto - 04/05/11 - Verificar se a etiqueta já foi recebida na tabela PAH
							_cEtiqPAH:= " "
							_cEtiqDupl:=" "
							_cEtiqInv :=" "
							_aEtiqDupl:={}
							_cEtiqCli :=" "  //Alberto - 27/07/11- Projeto melhoria PIA
							//Alberto - 30/04/13-Verificar se as etiquetas possuem o mesmo status.
							_cStatus:= " "
							_lErroStat:=.f.
							_cMensStat:=""
							_cNFFat   := " "
							_lErroFat :=.f.
							For _nI := 1 to len(_aEtiquetas)

								PAH->(dbsetorder(1))
								If PAH->(dbseek(xFilial("PAH")+_aEtiquetas[_nI]))
									If !empty(PAH->PAH_A_NFRT) .and. !_lContFim //Alberto - 02/10/13- Se for um xml em contingencia final, permite efetuar o recebimento
										_cEtiqPAH += "Etiqueta: "+_aEtiquetas[_nI]+ " Nota de retorno: "+PAH->PAH_A_NFRT+ENTER
									Endif
								Endif

								//Alberto-23/05/13-Verificar se as etiquetas pertencem ao mesmo processo de faturamento qdo se tratar de etiquetas faturadas em emergencia ou contingencia
								If _cNFFat = " "
									_cNFFat := PAH->PAH_A_NFFT
								Else
									If PAH->PAH_A_NFFT <> _cNFFat
										_lErroFat :=.t.
									Endif
								Endif

								//Alberto-30/04/13-Verificar se as etiquetas possuem o mesmo status.
								If _cStatus = " "
									_cStatus := PAH->PAH_A_ST
								Else
									If PAH->PAH_A_ST <> _cStatus
										// Cristiane - 20/09/13 - Tratar etiqueta em estoque e para criar a etiqueta.
										IF ((PAH->PAH_A_ST = 'E' .AND. _cStatus=' ') .OR. (PAH->PAH_A_ST = ' ' .AND. _cStatus='E'))
											_lErroStat:= _lErroStat
										ELSE
											_lErroStat:= .t.
										ENDIF
									Endif
								Endif
								//Alberto-07/05/13-Incluida mensagem status
								If PAH->PAH_A_ST='M'
									_cDescStat:="Emergencia"
								Elseif PAH->PAH_A_ST='C'
									_cDescStat:="Contingencia"
								Elseif PAH->PAH_A_ST='E'
									_cDescStat:="Estoque"
								Elseif PAH->PAH_A_ST='L'
									_cDescStat:="Liberado Faturamento"
								Elseif PAH->PAH_A_ST='F'
									_cDescStat:="Faturado"
								Elseif PAH->PAH_A_ST='G'
									_cDescStat:="Faturado Contingencia"
								Else
									_cDescStat:=" "
								Endif
								_cMensStat += "Etiqueta: "+_aEtiquetas[_nI]+ " - Status: "+PAH->PAH_A_ST+"-"+_cDescStat+ " - NF Faturamento: "+PAH->PAH_A_NFFT +ENTER

								//Alberto - 16/05/11 - Identifica se a etiqueta esta duplicada no xml
								If Ascan(_aEtiqDupl,_aEtiquetas[_nI]) == 0
									AADD(_aEtiqDupl,_aEtiquetas[_nI])
								Else
									_cEtiqDupl+=_aEtiquetas[_nI]+";"
								Endif
								//Alberto - 16/05/11 - Identifica se o codigo do produto da etiqueta eh o mesmo do xml
								CB0->(dbsetorder(1))
								If CB0->(dbseek(xFilial("CB0")+_aEtiquetas[_nI]))
									If CB0->CB0_CODPRO <> _cCodLata  //Alberto - 19/05/11- Correcao na validacao do produto da etiqueta
										_cEtiqInv += "Etiqueta: "+_aEtiquetas[_nI]+ " Cod.Produto Etiqueta: "+CB0->CB0_CODPRO+ " Cod.Produto XML: "+_cCodLata+ENTER
									Endif
									//Alberto - 27/07/11 - Identifica se o cliente da etiqueta eh o mesmo do xml
									SF2->(dbsetorder(1))
									If SF2->(dbseek(xFilial("SF2")+CB0->CB0_NFSAI+CB0->CB0_SERIES))
										If SF2->F2_CLIENTE+SF2->F2_LOJA  <> SA1->A1_COD+SA1->A1_LOJA
											_cNomeCli := GetAdvFVal("SA1","A1_NREDUZ",XFILIAL("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,1,"")
											_cEtiqCli += "Etiqueta: "+_aEtiquetas[_nI]+ " Cliente Etiqueta: "+SF2->F2_CLIENTE+"/"+SF2->F2_LOJA+"-"+ALLTRIM(_cNomeCli)+ " Cliente XML: "+_cCliXml+"-"+_cNomeXml+ENTER
										Endif
									Endif
								Endif

							Next
							//Alberto-30/04/13-Verificar se as etiquetas possuem o mesmo status.
							If  _lErroStat
								_merro 	+= " As seguintes etiquetas possuem um status diferente no PIA:"+ENTER+_cMensStat
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas possuem um status diferente no PIA:"+ENTER+_cMensStat)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif

							//Alberto-23/05/13-Verificar se as etiquetas pertencem ao mesmo processo de faturamento qdo se tratar de etiquetas faturadas em emergencia ou contingencia
							If  _lErroFat
								_merro 	+= " As seguintes etiquetas foram faturadas em contingencia ou emergencia e possuem nf faturamento diferentes:"+ENTER
								_merro 	+= " Todas as etiquetas contidas na nota fiscal de retorno devem estar relacionadas a apenas uma nota de faturamento da Crown"+ENTER+_cMensStat
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas foram faturadas em contingencia ou emergencia e possuem nf faturamento diferentes:"+ENTER+_cMensStat)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif

							//Alberto - 27/07/11 - Identifica se o cliente da etiqueta eh o mesmo do xml
							If !empty(_cEtiqCli)
								_merro 	+= " As seguintes etiquetas foram enviadas para um armazem diferente:"+ENTER+_cEtiqCli
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas foram enviadas para um armazem diferente:"+ENTER+_cEtiqCli)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif
							If !empty(_cEtiqPAH)
								_merro 	+= " As seguintes etiquetas já foram recebidas atraves das seguintes notas de retorno:"+ENTER+_cEtiqPAH
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas já foram recebidas atraves das seguintes notas de retorno:"+ENTER+_cEtiqPAH)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif
							//Alberto - 16/05/11 - Identifica se a etiqueta esta duplicada no xml
							If !empty(_cEtiqDupl)
								_merro 	+= " As seguintes etiquetas foram informadas mais de uma vez na mesma nota:"+ENTER+_cEtiqDupl
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas foram informadas mais de uma vez na mesma nota:"+ENTER+_cEtiqDupl)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif
							//Alberto - 16/05/11 - Identifica se o codigo do produto da etiqueta eh o mesmo do xml
							If !empty(_cEtiqInv)
								_merro 	+= " As seguintes etiquetas nao pertencem ao mesmo codigo produto informado no xml:"+ENTER+_cEtiqInv
								alert("Erro no XML " + _cArqXml + chr(13) +;
								" As seguintes etiquetas nao pertencem ao mesmo codigo produto informado no xml:"+ENTER+_cEtiqInv)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif

							//Alberto - 27/07/11 - Verificar se a qtde do material de embalagem retornada esta correta
							_cMeErro:=" "
							If _lValidaME //Alberto - 04/08/11 - Valida material de embalagem
								For _nI := 1 to len(_aMe)
									If _aMe[_nI,2] <> _aMe[_nI,3]
										// comentado o If da filial 0104 por Adriano  em 13/08/2014 chamado 302901
										//	*--------------------------------------------------------------------*
										//   * Incluido por Cristiane em 04/09/13                                         *
										//	*--------------------------------------------------------------------*
										If (_cEmp + _cFil) <> '0104'   // Voltei, pois há varias NF enviadas a KMC com os dados das folhas errados, sendo corrigidos na emissao chamado 304512
											_cMeErro += "Codigo: "+_aMe[_nI,1]+ " Qtde nf retorno(incorreta): "+alltrim(str(_aMe[_nI,2]))+ " Qtde nf origem Crown: "+alltrim(str(_aMe[_nI,3]))+ENTER
										Endif
										//------------------------------------------------------------------------*
									Endif
								Next
							Else
								//Alberto - 04/08/11-Valida qtde do material de embalagem em relacao as etiquetas para evitar retorno em qtde incorreta
								_nQtdPal :=0
								_nQtdFol :=0
								_nQtdQua :=0
								For _nI := 1 to len(_aMe)
									Dbselectarea("PBZ")
									Dbgotop()
									While !eof()
										If alltrim(_aMe[_nI,1]) = alltrim(PBZ->PBZ_A_PAL)
											_nQtdPal +=_aMe[_nI,2]
											Exit
										Elseif alltrim(_aMe[_nI,1]) = alltrim(PBZ->PBZ_A_FOL)
											_nQtdFol +=_aMe[_nI,2]
											Exit
										Elseif alltrim(_aMe[_nI,1]) = alltrim(PBZ->PBZ_A_QUA)
											_nQtdQua +=_aMe[_nI,2]
											Exit
										Endif
										dbskip()
									Enddo
								Next
								If _nQtdEtiq <> _nQtdPal
									_cMeErro += "Quantidade de Pallets não está proporcional a qtde de etiquetas. Qtde pallets:"+alltrim(str(_nQtdPal))+ " Qtde etiquetas: "+alltrim(str(_nQtdEtiq))+ENTER
								Endif
								//*--------------------------------------------------------------------*
								//* Incluido por Cristiane em 04/09/13                                         *
								//*--------------------------------------------------------------------*
								If (_cEmp + _cFil) <> '0104'
									If _nQtdFolTo <> _nQtdFol
										_cMeErro += "Quantidade de Folhas não está proporcional a qtde de etiquetas. Qtde folhas:"+alltrim(str(_nQtdFol))+ " Qtde etiquetas: "+alltrim(str(_nQtdEtiq))+" Qtde Folhas correta: "+alltrim(str(_nQtdFolTo)) +ENTER
									Endif
								Endif
								//*--------------------------------------------------------------------*
								If _nQtdEtiq <> _nQtdQua
									_cMeErro += "Quantidade de Quadros não está proporcional a qtde de etiquetas. Qtde quadros:"+alltrim(str(_nQtdQua))+ " Qtde etiquetas: "+alltrim(str(_nQtdEtiq))+ENTER
								Endif
							Endif
							If !empty(_cMeErro)
								_merro 	+= " Os seguintes materiais de embalagem estao com a qtde incorreta:"+ENTER+_cMeErro
								alert("Erro no XML " + _cArqXml + chr(13) +;
								"  Os seguintes materiais de embalagem estao com a qtde incorreta:"+ENTER+_cMeErro)
								ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
								_nProb++
								_lProc		:= .F.
							Endif

						Endif
					Else   //Se nao for operador logistico
						_merro 	+= " Cliente não é operador logistico "+ENTER
						alert("Erro no XML " + _cArqXml + chr(13) +;
						" Cliente nao é operador logistico "	)
						ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
						_nProb++
						_lProc		:= .F.
					Endif
				Endif
			Endif
		Endif
		//*--------------------------------------------------------------------------------*

		If !_lProc
			_cAssunto:="Erro no recebimento do xml do operador logistico ref. a nota "+_cDoc+ " Serie "+_cSerie
			E_mail(_cArqXml,_merro,_cTO,_cCC,_cAssunto )
			If !File( Substr( _cDirErro, 1, len(_cDirErro)-1 ))
				MakeDir(_cDirErro)
			endif
			_cDirEmp	:= _cEmp + _cFil + "\"

			If !File( Substr( _cDirErro+_cDirEmp, 1, len(_cDirErro+_cDirEmp)-1 ))
				MakeDir(_cDirErro+_cDirEmp)
			endif

			__COPYFILE(_cDir+_aArquivos[_nX][01], _cDirErro+_cDirEmp+_aArquivos[_nX][01])
			//CpyS2T(cDir, cDirErro, .T.)
			Delete File & _cArqXml
			_mErro		:= ""
			loop
		Endif

		aAdd ( _aDados, {	IIF(_cMensAmb="Homologacao",_cCNPJDest,_oDestino:_CNPJ:TEXT),;	//01-CNPJ-Destino
		_oEmitente:_CNPJ:TEXT,;				   							//02-CNPJ-Fornecedor
		IIF(_oTransp<>Nil,IIF(type("_oTransp:_Transporta")<>"U",IIF(type("_oTransp:_Transporta:_CNPJ")<>"U",_oTransp:_Transporta:_CNPJ:TEXT,""),""), ""),;		//03-CNPJ-Transportadora
		alltrim(_oIdent:_NNf:Text),;					  				//04-Numero NF
		alltrim(_oIdent:_Serie:Text),;				 					//05-Serie NF
		_oIdent:_DHEmi:TEXT,;				   	 						//06-Emissao // Alex Borges "_DEMI" 07/04/2015 - Chamado 319310
		_cArqXml,;														//07-Caminho+Arquivo
		_aArquivos[_nX][01],;											//08-Arquivo
		IIF(_oCompra<>Nil, _oCompra:_xPed:TEXT, ""),;		 			//09-Pedido
		IIF(_oNFRef<>Nil, alltrim(_oNFRef:_RefNF:_nNF:Text)  , _cNfOri),;		//10-Nota Origem
		IIF(_oNFRef<>Nil, alltrim(_oNFRef:_RefNF:_Serie:Text), _cSerOri),; 	//11-Serie da Nota Origem
		IIF(!_lConting, alltrim(_oChave:_CHNFE:TEXT), ""),;			//12-Chave do XML
		_lConting,;														//13-Contingencia
		_lContFim;														//14-Contingencia final  //Alberto - 02/10/13- Incluido tratamento do xml para finalizar processo contingencia
		})

		For _nY := 1 to Len(_oDet)
			//      PROCURA TAG INFADPROD para identificar as etiquetas no caso de Operador Logistico
			If type("_oDet["+str(_nY)+"]:_infadprod")<>"U"
				_cEtiq := StrTran(_oDet[_nY]:_infadprod:TEXT," ","") //Retira "enter" da variavel
				_cEtiq := Substr(_cEtiq,Rat("ETIQUETAS:",_cEtiq),len(_cEtiq)) // Ricardo Lima - 07/04/16
				//Alberto - 12/08/11- Retira ponto e virgula da tag se estiver depois da ultima etiqueta
				IF (_nPos := RAT(";", _cEtiq)) != 0
					If _nPos = len(_cEtiq) //Se a posicao do ultimo ponto e virgula for do tamanho da variavel, significa que esta na ultima posicao
						_cEtiq:= substr(_cEtiq,1,len(_cEtiq)-1)
					Endif
				ENDIF
			Else
				_cEtiq := " "
			Endif
			//		"'"+StrTran(cAprovs,"/","','")+"'"

			//Alberto - 03/08/11- Correcao na identificacao dos itens da nota
			aAdd ( _aItens, { 	_oIdent:_NNf:Text+_oIdent:_Serie:Text,;	//01-Nota+Serie
			_oDet[_nY]:_Prod:_xProd:TEXT,; 	   		//02-Nome
			_oDet[_nY]:_Prod:_qTrib:TEXT,;  		//03-Qtd
			_oDet[_nY]:_Prod:_vUnCom:TEXT,; 		//04-Vl Unitario
			_oDet[_nY]:_Prod:_vProd:TEXT,;   		//05-Total
			_oDet[_nY]:_Prod:_cProd:TEXT,;			//06-Codigo Produto
			IIF(type("_oDet["+str(_nY)+"]:_Prod:_cEAN")<>"U", _oDet[_nY]:_Prod:_cEAN:TEXT,""),;		//07-Codigo de barras
			IIF(type("_oDet["+str(_nY)+"]:_Prod:_CFOP")<>"U", _oDet[_nY]:_Prod:_CFOP:TEXT,""),;	  	//08-CFOP
			IIF(type("_oDet["+str(_nY)+"]:_Prod:_NCM")<>"U", _oDet[_nY]:_Prod:_NCM:TEXT,""),;			//09-NCM
			_cEtiq;      // 10-InfAdProd  //Alberto - 04/03/11 -Incluida funcao alltrim
			})
		next _nY

	next _nX

	_cAmb := Alltrim(upper(GetEnvServ()))

	for _nX := 1 to len(_aDados)

		If _cCNPJ <> Alltrim(_aDados[_nX][01])
			DbSelectArea("SM0")
			DbGoTop()

			While !eof()

				if AllTrim(SM0->M0_CGC) == Alltrim(_aDados[_nX][01])
					_cEmp   	:= SM0->M0_CODIGO
					_cFilial	:= SM0->M0_CODFIL
					_cDirEmp	:= _cEmp + _cFilial + "\"
					exit
				endif

				DbSelectArea("SM0")
				DbSkip()
			End
		EndIF

		_mErro	+= " Processando Arquivo: " + _aDados[_nX][07]+ENTER
		_mErro	+= Space(100-len(_aDados[_nX][07]))+ENTER
		_mErro	+= " Nfe Entrada: " + _aDados[_nX][04] + "/" + _aDados[_nX][05]+ENTER
		_mErro	+= Space(15-len(_aDados[_nX][04] + _aDados[_nX][05]))+ENTER
		_mErro	+= " Fornecedor: " + _aDados[_nX][02]+ENTER
		_mErro	+= Space(15-len(_aDados[_nX][02]))+ENTER
		_mErro	+= " Data de Processamento: " + dtoc(ddatabase)+ENTER
		_mErro	+= " Status: "

		if cEmpAnt <> _cEmp .and. cFilAnt <> _cFilial
			_aRet 	:= StartJob("u_paest11()",_cAmb,.T.,_cEmp,_cFilial,_aDados, _aItens, (_aDados[_nX][04] + _aDados[_nX][05]), _cTipo, _cDirLog,_aDados[_nx][07] )  //Usar essa linha para Execucao oficial
		Else
			_aRet 	:= u_paest11(_cEmp,_cFilial,_aDados, _aItens, (_aDados[_nX][04] + _aDados[_nX][05]), _cTipo, _cDirLog,_cDir,_aDados[_nx][07] )  //Utilizar essa linha para testes-debug
		endif

		if valtype(_aRet)== "A"
			_lRet	:= _aRet[01]
			_mErro	+= _aRet[02]+ENTER
			_nProb	:= _aRet[03]
		else
			//_lRet	:=	.T.
			_mErro	+= " ***Erro na Execução do Job*** "
		endif

		_cCNPJ 	:= Alltrim(_aDados[_nX][01])

		_mErro 	+= chr(13) + chr(10)

		if _lRet

			If !File( Substr( _cDirErro, 1, len(_cDirErro)-1 ))
				MakeDir(_cDirErro)
			endif

			If !File( Substr( _cDirErro+_cDirEmp, 1, len(_cDirErro+_cDirEmp)-1 ))
				MakeDir(_cDirErro+_cDirEmp)
			endif

			__COPYFILE(_cDir+_aDados[_nX][08], _cDirErro+_cDirEmp+_aDados[_nX][08])
			//CpyS2T(cDir, cDirErro, .T.)
			Delete File & _aDados[_nX][07]

		else

			If !File( Substr( _cDirProc, 1, len(_cDirProc)-1 ))
				MakeDir(_cDirProc)
			endif

			If !File( Substr( _cDirProc+_cDirEmp, 1, len(_cDirProc+_cDirEmp)-1 ))
				MakeDir(_cDirProc+_cDirEmp)
			endif

			__COPYFILE(_cDir+_aDados[_nX][08], _cDirProc+_cDirEmp+_aDados[_nX][08])
			//CpyS2T(cDir, cDirProc, .T.)
			Delete File & _aDados[_nX][07]

		endif

	Next nX

	ConOut("ALUEST11: Concluido")

	If !File( Substr( _cDirLog, 1, len(_cDirLog)-1 ))
		MakeDir(_cDirLog)
	endif

	If !File( Substr( _cDirLog+_cDirEmp, 1, len(_cDirLog+_cDirEmp)-1 ))
		MakeDir(_cDirLog+_cDirEmp)
	endif

	MemoWrite( (_cDirLog+_cDirEmp+"proc"+dtos(dDataBase)+"t"+substr(time(),1,2)+substr(time(),4,2))+".txt", _mErro)
	//conout(_mErro)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  pAEST11	³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 07/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Processa os dados recebidos e gera a Pre-Nota na base 	  ³±±
±±           ³	Correspondente						 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alexandre     ³29/04/10³Verificacao do Tipo de Nota de Entrada        ³±±
±±³ Alexandre     ³11/05/10³Gravacao da chave de acesso da NFE            ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function paest11(_cEmp, _cFilial, _aDados, _aItens, _cNf, _cTipo, _cDirLog,_cDir,_cArqXml)

	Local _nX, _nY, _lProc, _lRet, _lPed
	Local __aCabec, __aItens, _aItem, _aCabec, _aRet
	Local _cCodPro, _cNota, _cPedido, _mErro2, _cTpNF, _cChave
	_cNfOri		:= ""  //Alberto - 27/07/11- Projeto melhoria PIA
	_cSeriOri	:= ""//Alberto - 27/07/11- Projeto melhoria PIA

	if select("SX2") == 0
		prepare environment empresa _cEmp filial _cFilial funname "SigaEst"
		RPCSETTYPE(3)
	endif

	lMsErroAuto := .F.
	_lProc		:= .F.
	_lRet2		:= .T.
	_lPed		:= .F.
	_cCodPro	:= ""
	_cNota		:= ""
	_cPedido	:= ""
	_cItem		:= ""
	_cTpNF		:= ""
	_mErro2		:= ""
	_cCODCF		:= ""
	_cLoja		:= ""
	_cEst		:= ""
	_cChave		:= ""
	_cCNPJD		:= ""
	_cCNPJE		:= ""
	_cCamArq	:= ""
	__aCabec	:= {}
	__aItens    := {}
	_aCabec		:= {}
	_aItem		:= {}
	_aRet	  	:= {}

	// Luiz Cesar
	_lOpLogistico := .f.
	_cTesretLt    := GETMV("CE_TESOLLT")  // Alberto - 14/03/11 - Criacao de parametro para o tes de retorno lata.Antes estava fixo o TES 332

	_cTesRetEm        := GETMV("CE_TESOLEM")  // Alberto - 14/03/11 - Criacao de parametro para o tes de retorno lata.Antes estava fixo o TES 332
	_cCodoper     	:= ""
	_aEtiquetas 	:= {}
	_nQtdTot    	:= 0
	Begin Transaction

		//*---------------------------------*
		//* Incluido por Alexandre em 29/04/10  *
		//*---------------------------------*

		if substr(_cTipo,1,5) == "VENDA"
			_cTpNF	:= "N"
		endif

		if substr(_cTipo,1,9) == "DEVOLUCAO"
			_cTpNF	:= "D"
		endif

		// CESAR VERIFICAR CRITERIOS
		if substr(_cTipo,1,14) == "BENEFICIAMENTO" .or. substr(_ctipo,1,7)= "RETORNO"
			_cTpNF	:= "B"
		endif

		if empty(alltrim(_cTpNF))
			_cTpNF	:= "N"
		endif

		//*--------------------------------*

		if Select("SX2") == 0

			_mErro2 += " (Sem conexão na Empresa/Filial: " + _cEmp + "/" + _cFilial + ") "+ENTER
			ConOut(" (Sem conexão na Empresa/Filial: " + _cEmp + "/" + _cFilial + ") ")
			_nProb++

		else

			for _nX := 1 to len(_aDados)

				For _nW := _nX to Len(_aDados)
					if _cNf == _aDados[_nW][04]+_aDados[_nW][05]
						_nX := _nW
						exit
					endif
				Next _nW

				if _cNf <> _aDados[_nX][04]+_aDados[_nX][05]
					exit
				endif

				_cNota	:= Strzero(val(_aDados[_nX][04]),09) + padr(_aDados [_nX][05],03)
				_cChave	:= _aDados[_nX][12]
				_cCNPJD := _aDados[_nX][01]
				_cCNPJE := _aDados[_nX][02]
				_cCamArq:= _aDados[_nX][07]
				_lConting:=_aDados[_nX][13] //01/03/13-Alberto - Tratamento recebimento xml em contingencia
				_lContFim:=_aDados[_nX][14] //02/10/13-Alberto - Tratamento recebimento xml em contingencia final

				//*---------------------------------*
				//* Incluido por Alexandre em 29/04/10  *
				//*---------------------------------*

				if _cTpNF == "D" .or. _cTpNF == "B"
					DbSelectArea("SA1")
					DbSetOrder(3)
					DbGoTop()
					DbSeek(xFilial("SA1") + _aDados[_nX][02])

					if found()

						// LUIZ CESAR - 02/08/2010 - Tratamento PIA
						_lOpLogistico := if(ALLTRIM(SA1->A1_A_OPER) <> "" ,.T.,.F.)
						_cCODCF	:= SA1->A1_COD
						_cLoja	:= SA1->A1_LOJA
						_cEst	:= SA1->A1_EST
						_cCodOper := SA1->A1_A_OPER

						DbSelectArea("SF2")
						DbSetOrder(1)
						DbGoTop()
						DbSeek(xFilial("SF2") + Strzero(val(_aDados[_nX][10]),9) + padr(_aDados[_nX][11],3) + _cCODCF + _cLOJA)

						if !found()
							//_lproc	:=	.F.
							_mErro2	+= " (Nota de origem: " + Strzero(val(_aDados[_nX][10]),9) +"/"+ padr(_aDados[_nX][11],3) + " não localizada) "+ENTER
							ConOut(" (Nota de origem: " + Strzero(val(_aDados[_nX][10]),9) +"/"+ padr(_aDados[_nX][11],3) + " não localizada) ")
							_aDados[_nX][10] := ""
							_aDados[_nX][11] := ""
							_nProb++
							//DisarmTransaction()
						endif
						//				_cNFOri		:=	_aDados[_nX][10]
						//				_cSeriOri	:=	_aDados[_nX][11]
					else
						//_lproc	:=	.F.
						_mErro2	+= " (Cliente de Devolução não encontrado no cadastro de clientes) "+ENTER
						ConOut(" (Erro: Cliente de Devolução não encontrado no cadastro de clientes) ")
						_nProb++
						//DisarmTransaction()
					endif

					DbSelectArea("SA1")
					DbSetOrder(3)
					DbGoTop()
					DbSeek(xFilial("SA1") + _aDados[_nX][02])
				endif

				if _cTpNF == "N"
					DbSelectArea("SA2")
					DbSetOrder(3)
					DbGoTop()
					DbSeek(xFilial("SA2") + _aDados[_nX][02])
					if found()
						_cCODCF	:= SA2->A2_COD
						_cLoja	:= SA2->A2_LOJA
						_cEst	:= SA2->A2_EST
					endif
				endif
				//*---------------------------------*
				if found()
					DbSelectArea("SF1")
					DbSetOrder(1)
					DbGoTop()
					DbSeek(xFilial("SF1") + Strzero(val(_aDados[_nX][04]),9) + padr(_aDados[_nX][05],3) + _cCODCF + _cLOJA)

					if !found() .or. _lContFim //Alberto - 02/10/13 - Tratamento para xml em contingencia final

						_lproc	:=	.T.

					else
						_lproc	:=	.F.
						_mErro2	+= " (Nota já cadastrada no sistema) "+ENTER
						ConOut(" (Nota já cadastrada no sistema) ")
						_nProb++
						DisarmTransaction()
					endif
				else
					_lproc	:=	.F.
					_mErro2	+= " (Fornecedor não encontrado no cadastro de fornecedores) "+ENTER
					ConOut(" (Erro: Fornecedor não encontrado no cadastro de fornecedores) ")
					_nProb++
					DisarmTransaction()
				endif

				if _lProc

					_cNota	:= Strzero(val(_aDados[_nX][04]),09) + padr(_aDados [_nX][05],03)

					//          If !empty(_cChave) .and. !_lconting //Alberto-01/03/13-Tratamento para recebimento xml em contingencia.Se o xml foi gerado em contingencia e sem a chave da nf-e,
					//          														//deverah liberar apenas o faturamento e nao efetuar a inclusao da nota de entrada
					//Alberto - 02/10/13- chamado 280605. Permitir a geracao da nf de entrada para o xml em contingencia.
					If !empty(_cChave) .or. _lconting //Alberto-01/03/13-Tratamento para recebimento xml em contingencia.Se o xml foi gerado em contingencia e sem a chave da nf-e,
						If !_lContFim
							//deverah liberar apenas o faturamento e nao efetuar a inclusao da nota de entrada
							_aCabec := {{"F1_FILIAL"   	,xFilial("SF1")        	,Nil},;
							{"F1_TIPO" 		,_cTpNF	              				,Nil},;
							{"F1_FORMUL" 	,"N"	              				,Nil},;
							{"F1_DOC"      	,Strzero(val(_aDados[_nX][04]),9)  ,Nil},;
							{"F1_SERIE"    	,padr(_aDados[_nX][05],03)        	,Nil},;
							{"F1_EMISSAO"  	,sToD(substr(_aDados[_nX][06],1,4) + substr(_aDados[_nX][06],6,2)  + substr(_aDados[_nX][06],9,2))			,Nil},;
							{"F1_FORNECE"  	,_cCODCF 			     	 	  		,Nil},;
							{"F1_LOJA"  	,_cLOJA  				 			,Nil},;
							{"F1_ESPECIE" 	,"SPED"               				,Nil},;
							;//{"F1_COND"  	,""						           	,Nil},;
							{"F1_EST"  		,_cEST		               			,Nil},;
							{"F1_DTDIGIT" 	,dDataBase             	 			,Nil},;
							{"F1_CHVNFE" 	,_cChave             	 			,Nil},;
							{"F1_HORA"  	,Substr(Time(),1,5)    	 			,Nil};
							;//{"F1_RECBMTO" 	,dDataBase						,Nil};
							;//{"F1_FRETE" 	,0						       		,Nil},;
							}
							// Luiz Cesar - 02/08/2010 - PIA
							IF _lOpLogistico
								aadd(_aCabec,{"F1_RECBMTO" 	,dDataBase						,Nil})
							endif
						Endif
					Endif
					//Alberto - 06/04/11 - Gravar produto e qtde no email
					_cCodProdu := " "
					_nQtdProdu := 0
					For _nY := 1 to Len(_aItens)

						For _nZ := _nY to Len(_aItens)
							if _cNf == _aItens[_nZ][01]
								_nY := _nZ
								exit
							endif
						Next _nZ

						if _cNf <> _aItens[_nY][01]
							exit
						endif

						// Luiz Cesar - 03/08/2010 - PIA

						//              if _lOpLogistico .and. (substr(alltrim(_aItens[_nY][10]),1,11)="ETIQUETAS: " ;
						//                                .or.  substr(alltrim(_aItens[_nY][10]),1,10)="ETIQUETA: ")
						If substr(alltrim(_aItens[_nY][10]),1,8)="ETIQUETA" //Alberto -04/03/11 -Correcao da verificacao da variavel
							_nQtdEtiq:=0
							_cRetEtiq := VerEtiquetas(alltrim(_aItens[_nY][10])) // Monta array _aetiquetas
						Endif

						//Alberto - 09/05/11 - Verificar se as etiquetas já foram recebidas em outra nota
						_cEtiqPAH:= " "
						For _nI := 1 to len(_aEtiquetas)

							PAH->(dbsetorder(1))
							If PAH->(dbseek(xFilial("PAH")+_aEtiquetas[_nI]))
								If !empty(PAH->PAH_A_NFRT)  .and. !_lContfim  //Alberto - 02/10/13-Tratamento para xml contigencia final
									_cEtiqPAH += "Etiqueta: "+_aEtiquetas[_nI]+ " Nota de retorno: "+PAH->PAH_A_NFRT+ENTER
								Endif
							Endif
						Next
						If !empty(_cEtiqPAH)
							_merro2 	+= " As seguintes etiquetas já foram recebidas atraves das seguintes notas de retorno:"+ENTER+_cEtiqPAH
							alert("Erro no XML " + _cArqXml + chr(13) +;
							" As seguintes etiquetas já foram recebidas atraves das seguintes notas de retorno:"+ENTER+_cEtiqPAH)
							ConOut("ALUEST11: Erro no XML-> " + _cArqXml)
							_nProb++
							_lRet2		:= .T.
							_aCabec	:= {}
							_cAssunto:="Erro no recebimento do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
							E_mail(_cArqXml,_merro2,_cTO,_cCC,_cAssunto )
							exit
						Endif
						//Fim alteracao 09/05/11
						_cCodPro := _aItens[_nY][06]

						DbSelectArea("SB1")

						DbSetOrder(1)
						DbGoTop()
						DbSeek(xFilial("SB1") + _cCodPro)

						if !found()
							_mErro2	+= " (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos  "+ENTER
							conout(" (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos  ")
							_nProb++
							_lRet2		:= .T.
							DisarmTransaction()
							__aItens	:= {}
							exit
						Else

							// LUIZ CESAR - 02/08/2010 - Operador Logistico (PIA)
							if _lOpLogistico

								//Alberto - 06/04/11 - Gravar produto e qtde no email
								// apontar SBM
								_cTipoProd := GetAdvFVal("SBM","BM_A_TIPO",XFILIAL("SBM")+SB1->B1_GRUPO,1,"")
								If _cTipoProd == 'L' // Se for lata
									_cCodProdu := SB1->B1_COD
									_nQtdProdu += val(_aItens[_nY][03]) //Alberto - 28/07/11 //val(_aItens[_nY][03])
								Endif

								// apontar SF4
								SF4->(dbsetorder(1))
								SF4->(dbseek(xfilial("SF4")+IF(substr(SB1->B1_COD,1,1)='4',_ctesretLT,_ctesRetEm)))

								If SF4->F4_PODER3 ='D'
									SD2->(dbsetorder(3))
									//if SD2->(dbseek(xfilial("SD2")+Strzero(val(_aDados[_nX][10]),9)+padr(_aDados[_nX][11],03)+_cCODCF+_cLoja+SB1->B1_COD ))
									if SD2->(dbseek(xfilial("SD2")+_cNfOri+_cSeriOri+_cCODCF+_cLoja+SB1->B1_COD ))  //Alberto - 27/07/11- Utilizar as variaveis _cNfori e _cSeriOri
										//							if SD2->(dbseek(xfilial("SD2")+_aItens[_nY][11]+_aItens[_nY][12]+_cCODCF+_cLoja+SB1->B1_COD )) //Alberto - 27/07/11- Utilizar as variaveis _cNfori e _cSeriOri
										//SB6->(dbsetorder(5)) Alex Borges - 24/02/18 - Chamado 362811
										dbSelectArea("SB6")
										dbOrderNickName("SB6NFPROD")
										SB6->(dbseek(xfilial("SB6")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_COD))
									Endif
								Endif

								//Alberto - 02/10/13- chamado 280605. Permitir a geracao da nf de entrada para o xml em contingencia.
								If !empty(_cChave) .or. _lconting  //Alberto-01/03/13-Tratamento para recebimento xml em contingencia.Se o xml foi gerado em contingencia e sem a chave da nf-e,
									//deverah liberar apenas o faturamento e nao efetuar a inclusao da nota de entrada
									If !_lContfim
										//Alex Borges - 20/02/18 - Chamado 362811
										aLinha := {}
										aadd(aLinha,{"D1_ITEM",       StrZero(_nY,3),                                           NIL})
										aadd(aLinha,{"D1_FORMUL",     "N",                                                      NIL})
										aadd(aLinha,{"D1_COD",        SB1->B1_COD,                                              NIL})
										aadd(aLinha,{"D1_A_NCM",      SB1->B1_POSIPI,                                           NIL})
										aadd(aLinha,{"D1_CDESCRI",    SB1->B1_DESC,                                             NIL})
										aadd(aLinha,{"D1_TES",        IIF( Substr(SB1->B1_COD,1,1)='4',_ctesretLT,_ctesRetEm) , NIL})
										aadd(aLinha,{"D1_QUANT",      val(_aItens[_nY][03]),                                    NIL}) //{"D1_QUANT",val(_aItens[_nY][03]),NIL} //Alberto -28/07/11
										aadd(aLinha,{"D1_UM",         SB1->B1_UM,                                               NIL})
										aadd(aLinha,{"D1_VUNIT",      val(_aItens[_nY][04]),                                    NIL})
										aadd(aLinha,{"D1_TOTAL",      val(_aItens[_nY][05]),                                    NIL}) //{"D1_TOTAL",val(_aItens[_nY][05]),NIL}
										aadd(aLinha,{"D1_CF",         SF4->F4_CF,                                               NIL})
										aadd(aLinha,{"D1_CUSTO",      val(_aItens[_nY][04]),                                    NIL})
										If SF4->F4_PODER3 ='D'
											aadd(aLinha,{"D1_NFORI",    IIF(SF4->F4_PODER3 ='D',SD2->D2_DOC,""),                NIL})
											aadd(aLinha,{"D1_SERIORI",  IIF(SF4->F4_PODER3 ='D',SD2->D2_SERIE,""),              NIL})
											aadd(aLinha,{"D1_ITEMORI",  IIF(SF4->F4_PODER3 ='D',SD2->D2_ITEM,""),               NIL})
										EndIF
										aadd(aLinha,{"D1_LOCAL",       "01",                                                    NIL}) //Alberto - 10/10/13 - Utilizar sempre o almoxarifado 01 //{"D1_LOCAL",IF(SF4->F4_PODER3 ='D',SB6->B6_LOCAL,'01'),NIL},;
										aadd(aLinha,{"D1_PETVALI",     "X",                                                     NIL})
										aadd(aLinha,{"D1_CRWVANF",     "X",                                                     NIL})
										aadd(aLinha,{"D1_IDENTB6",     IIF(SF4->F4_PODER3 ='D',alltrim(SD2->D2_NUMSEQ),""),     NIL})
										aadd(aLinha,{"D1_FORNECE",     _cCODCF,                                                 NIL})
										aadd(aLinha,{"D1_LOJA",        _cLOJA,                                                  NIL})
										aadd(aLinha,{"D1_EMISSAO",     ddatabase,                                               NIL})
										aadd(aLinha,{"D1_DTDIGIT",     ddatabase,                                               NIL})
										aadd(aLinha,{"D1_TIPO",        "B",                                                     NIL})
										aadd(aLinha,{"D1_TP",          SB1->B1_TIPO,                                            NIL})
										aadd(aLinha,{"D1_CLASFIS",     (SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,                      NIL})
										aadd(aLinha,{"D1_CPESOLQ",     0,                                                       NIL})
										aadd(aLinha,{"D1_CONTA",       SB1->B1_CONTA,                                           NIL})
										aadd(aLinha,{"D1_PESO",        0,                                                       NIL})
										aadd(aLinha,{"D1_BASEICM",     0,                                                       NIL})
										aadd(aLinha,{"D1_PICM",        0,                                                       NIL})
										aadd(aLinha,{"D1_VALICM",      0,                                                       NIL})
										aadd(aLinha,{"D1_BASEIPI",     0,                                                       NIL})
										aadd(aLinha,{"D1_IPI",         0,                                                       NIL})
										aadd(aLinha,{"D1_VALIPI",      0,                                                       NIL})
										aadd(aLinha,{"D1_DOC",         Strzero(val(_aDados[_nX][04]),9),                        NIL})
										aadd(aLinha,{"D1_SERIE",       padr(_aDados[_nX][05],03),                               NIL})
										aadd(aLinha,{"D1_NUMSEQ",      ProxNum(),                                               NIL})  
									      
										/*_aItem := { {Substr("D1_FILIAL"+Space(10),1,10),xFilial("SD1"),NIL},;
										{Substr("D1_ITEM"+Space(10),1,10),StrZero(_nY,3),NIL},;
										{Substr("D1_FORMUL"+Space(10),1,10),"N",NIL},;
										{Substr("D1_COD"+Space(10),1,10),SB1->B1_COD,NIL},;
										{Substr("D1_A_NCM"+Space(10),1,10),SB1->B1_POSIPI,NIL},;
										{Substr("D1_UM"+Space(10),1,10),SB1->B1_UM,NIL},;
										{Substr("D1_CDESCRI"+Space(10),1,10),SB1->B1_DESC,NIL},;
										{Substr("D1_QUANT"+Space(10),1,10),val(_aItens[_nY][03]),NIL},; //{Substr("D1_QUANT"+Space(10),1,10),val(_aItens[_nY][03]),NIL} //Alberto -28/07/11
										{Substr("D1_CF"+Space(10),1,10),SF4->F4_CF,NIL},;
										{Substr("D1_VUNIT"+Space(10),1,10),val(_aItens[_nY][04]),NIL},;
										{Substr("D1_TOTAL"+Space(10),1,10),val(_aItens[_nY][05]),NIL},;//{Substr("D1_TOTAL"+Space(10),1,10),val(_aItens[_nY][05]),NIL}
										{Substr("D1_CUSTO"+Space(10),1,10),val(_aItens[_nY][04]),NIL},;
										{Substr("D1_TES"+Space(10),1,10),IF(substr(SB1->B1_COD,1,1)='4',_ctesretLT,_ctesRetEm),NIL},;
										{Substr("D1_LOCAL"+Space(10),1,10),"01",NIL},; //Alberto - 10/10/13 - Utilizar sempre o almoxarifado 01 //{Substr("D1_LOCAL"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',SB6->B6_LOCAL,'01'),NIL},;
										{Substr("D1_NFORI"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',SD2->D2_DOC,""),NIL},;
										{Substr("D1_SERIORI"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',SD2->D2_SERIE,""),NIL},;
										{Substr("D1_ITEMORI"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',SD2->D2_ITEM,""),NIL},;
										{Substr("D1_PETVALI"+Space(10),1,10),"X",NIL},;
										{Substr("D1_CRWVANF"+Space(10),1,10),"X",NIL},;
										{Substr("D1_IDENTB6"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',alltrim(SD2->D2_NUMSEQ),""),NIL},;
										{Substr("D1_FORNECE"+Space(10),1,10),_cCODCF,NIL},;
										{Substr("D1_LOJA"+Space(10),1,10),_cLOJA,NIL},;
										{Substr("D1_EMISSAO"+Space(10),1,10),ddatabase,NIL},;
										{Substr("D1_DTDIGIT"+Space(10),1,10),ddatabase,NIL},;
										{Substr("D1_TIPO"+Space(10),1,10),"B",NIL},;
										{Substr("D1_TP"+Space(10),1,10),SB1->B1_TIPO,NIL},;
										{Substr("D1_CLASFIS"+Space(10),1,10),(SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,NIL},;
										{Substr("D1_CPESOLQ"+Space(10),1,10),0,NIL},;
										{Substr("D1_CONTA"+Space(10),1,10),SB1->B1_CONTA,NIL},;
										{Substr("D1_PESO"+Space(10),1,10),0,NIL},;
										{Substr("D1_BASEICM"+Space(10),1,10),0,NIL},;
										{Substr("D1_PICM"+Space(10),1,10),0,NIL},;
										{Substr("D1_VALICM"+Space(10),1,10),0,NIL},;
										{Substr("D1_BASEIPI"+Space(10),1,10),0,NIL},;
										{Substr("D1_IPI"+Space(10),1,10),0,NIL},;
										{Substr("D1_VALIPI"+Space(10),1,10),0,NIL},;
										{Substr("D1_DOC"+Space(10),1,10),Strzero(val(_aDados[_nX][04]),9),NIL},;
										{Substr("D1_SERIE"+Space(10),1,10),padr(_aDados[_nX][05],03),NIL},;
										{Substr("D1_NUMSEQ"+Space(10),1,10),ProxNum(),NIL}} */ //Alex Borges - 20/02/18 - Chamado 362811
									Endif
								Endif
								//         					{Substr("D1_NFORI"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',iif(!empty(_aDados[_nX][10]),Strzero(val(_aDados[_nX][10]),9),""),""),NIL},;
								//         					{Substr("D1_SERIORI"+Space(10),1,10),IF(SF4->F4_PODER3 ='D',iif(!empty(_aDados[_nX][11]),padr(_aDados[_nX][11],03),""),""),NIL},;

								/*  aadd(_aItem,{"D1_TES"  , _ctesret , NIL})
								aadd(_aItem,{"D1_NFORI" 	 ,iif(!empty(_aDados[_nX][10]),Strzero(val(_aDados[_nX][10]),9),"")		,Nil})
								aadd(_aItem,{"D1_SERIORI" ,iif(!empty(_aDados[_nX][11]),padr(_aDados[_nX][11],03),"")			,Nil})
								aadd(_aItem,{"D1_ITEMORI" ,alltrim(SD2->D2_ITEM), NIL})
								aadd(_aItem,{"D1_IDENTB6" ,alltrim(SD2->D2_NUMSEQ), NIL})
								aadd(_aItem,{"D1_NUMSEQ"  ,ProxNum(), NIL}) */
							endif

							//aadd(__aItens,_aItem)
							aadd(__aItens,aLinha)
							_lPed	:= .F.
						Endif

					next _nY

				endif
			Next _nX

			if _aCabec <> nil
				if len(_aCabec) > 0 .and. len(__aItens) > 0
					if _lOpLogistico
						ConOut("ALUEST11: Executando MATA103")

						MATA103(_aCabec,__aitens,3)

					endif
					_lRet2	:= .F.
				endif
			endif

			if lMsErroAuto
				ConOut("ALUEST11: Erro no MATA140")
				cMotivo := "Erro" //variavel padrao para execucao do GravaLog
				//mostraerro()
				_cnomearq:="ALUEST11_MATA140"+dtos(dDataBase)+"t"+substr(time(),1,2)+substr(time(),4,2)+".log"
				__CopyFile(NomeAutoLog(),_cDirLog+_cnomearq)
				Gravalog()
				_mErro2	+= " (Verificar arquivo "+_cNomearq+" na pasta "+_cDirLog+" do sistema, erro na execução da Rotina Automática) "+ENTER
				Conout(" (Verificar arquivo "+_cNomearq+" na pasta "+_cDirLog+" do sistema, erro na execução da Rotina Automática) ")
				_lRet2	:= .T.
				_nProb++

				_cAssunto:="Erro no recebimento do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
				E_mail(_cDirLog+_cnomearq+";"+_cArqXml,_merro2,_cTO,_cCC,_cAssunto )

				DisarmTransaction()
			else
				If empty(_cChave) .and. _lconting //Alberto-01/03/13-Tratamento para recebimento xml em contingencia.Se o xml foi gerado em contingencia e sem a chave da nf-e,
					//                 deverah liberar apenas o faturamento e nao efetuar a inclusao da nota de entrada
					_cProcesso:=GravaEtiquetas(substr(_cnota,1,9),substr(_cnota,10,3),_cCodOper,_lConting,_cChave) //Alberto - 01/03/13-Trantamento recebimento xml em contingencia
					//Alberto - 03/06/13-Alteracao da mensagem em contingencia
					//			_cAssunto:="Recebimento em contingencia sem a chave eletrônica validada pelo SEFAZ do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+ ". Aguardando o retorno do XML com a chave eletrônica."
					//			E_mail(_cArqXml," ",_cTO,_cCC,_cAssunto,_cCodProdu,_nQtdProdu,_cProcesso,_lConting,_cChave)  //Alberto 04/04/11- Inclusao do arquivo no email enviado
				Endif
				if !_lRet2 .or. _lContFim
					//			_cProcesso:=GravaEtiquetas(substr(_cnota,1,9),substr(_cnota,10,3),_cCodOper)  //MUDAR DE LUGAR PARA DEPOIS DO MSERROAUTO
					_cProcesso:=GravaEtiquetas(substr(_cnota,1,9),substr(_cnota,10,3),_cCodOper,_lConting,_cChave) //Alberto - 01/03/13-Trantamento recebimento xml em contingencia

					//Felipe MRC - 01/03/12 - Gravar chave da NFe no SF3
					_aAreaSF3 := SF3->(GetArea())
					dbSelectArea("SF3")
					dbSetOrder(4)
					If dbSeek( xFilial("SF3") + _cCODCF + _cLOJA + _cNota )
						While SF3->(!Eof()) .AND. SF3->F3_FILIAL + SF3->F3_CLIEFOR + SF3->F3_LOJA + SF3->F3_NFISCAL + SF3->F3_SERIE == xFilial("SF3") + _cCODCF + _cLOJA + _cNota
							RecLock("SF3",.F.)
							SF3->F3_CHVNFE	:= _cChave
							SF3->(MsUnLock())
							SF3->(dbSkip())
						End
					EndIf
					RestArea(_aAreaSF3)

					//Felipe MRC - 01/03/12 - Gravar chave da NFe no SFT
					_aAreaSFT := SFT->(GetArea())
					dbSelectArea("SFT")
					dbSetOrder(1)
					If dbSeek( xFilial("SFT") + "E" + Substr(_cNota,10,3) + Substr(_cNota,1,9) + _cCODCF + _cLOJA )
						While SFT->(!Eof()) .AND. SFT->FT_FILIAL + SFT->FT_SERIE + SFT->FT_NFISCAL + SFT->FT_CLIEFOR + SFT->FT_LOJA  == xFilial("SFT") + Substr(_cNota,10,3) + Substr(_cNota,1,9) + _cCODCF + _cLOJA
							RecLock("SFT",.F.)
							SFT->FT_CHVNFE	:= _cChave
							SFT->(MsUnLock())
							SFT->(dbSkip())
						End
					EndIf
					RestArea(_aAreaSFT)

					//Incluido por Alexandre em 11/05/10
					DbSelectArea("SF1")
					DbSetOrder(1)
					DbGoTop()
					DbSeek(xFilial("SF1") + _cNota + _cCODCF + _cLOJA )
					if found()
						RecLock("SF1",.F.)
						SF1->F1_CHVNFE	:= _cChave
						MsUnLock()
					endif

					if !_lRet2
						//Alberto - 03/06/13- Gera movimento de saida no local 01 para zerar o saldo gerado na nota de entrada qdo se tratar de um xml final em contingencia
						//                 If _lContfim .or. _lEmerg  //Alberto - 02/10/13-Incluida condicao para gerar o movimento de saida para o xml que finaliza o processo de emergencia.Chamado 280605
						If _lEmerg  //Alberto - 02/10/13-Incluida condicao para gerar o movimento de saida para o xml que finaliza o processo de emergencia.Chamado 280605
							//Alberto - 02/10/13- Passar o numero e a serie da nota como chave para gravacao do campo D3_ORIGEM
							_cOrigem:= XFILIAL("SD1")+substr(_cnota,1,9)+substr(_cnota,10,1)+_cProcesso
							If !GeraSaida(_cCodProdu,_nQtdProdu,'01',_cOrigem)
								if lMsErroAuto
									ConOut("ALUEST11: Erro no MATA240")
									cMotivo := "Erro" //variavel padrao para execucao do GravaLog
									//mostraerro()
									_cnomearq:="ALUEST11_MATA240"+dtos(dDataBase)+"t"+substr(time(),1,2)+substr(time(),4,2)+".log"
									__CopyFile(NomeAutoLog(),_cDirLog+_cnomearq)
									Gravalog()
									_mErro2	+= " (Verificar arquivo "+_cNomearq+" na pasta "+_cDirLog+" do sistema, erro na execução da Rotina Automática) "+ENTER
									Conout(" (Verificar arquivo "+_cNomearq+" na pasta "+_cDirLog+" do sistema, erro na execução da Rotina Automática) ")
									_lRet2	:= .T.
									_nProb++

									_cAssunto:="Erro no recebimento do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
									E_mail(_cDirLog+_cnomearq+";"+_cArqXml,_merro2,_cTO,_cCC,_cAssunto,_lConting,_cChave )

									DisarmTransaction()
								Endif
							Endif
						Endif
					Endif
					if !_lRet2 .OR. _lContFim
						_mErro2	+= " (SUCESSO - Pré-Nota Incluida) "
						ConOut(" (SUCESSO - Pré-Nota Incluida) ")
						//        		E_mail(_cArqXml,_merro2,cTO,cCC )
						If _lContfim
							_cAssunto:="Finalização processo de contingencia através do recebimento com sucesso do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
						Else
							If _lEmerg
								_cAssunto:="Finalização processo de emergencia através do recebimento com sucesso do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
							Else
								If _lConting  //Alberto - 02/10/13- Enviar mensagem propria para o xml em contingencia
									_cAssunto:="Recebimento em contingencia sem a chave eletrônica validada pelo SEFAZ do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+ ". Aguardando o retorno do XML com a chave eletrônica."
								Else
									_cAssunto:="Recebimento com sucesso do xml do operador logistico ref. a nota fiscal "+substr(_cnota,1,9)+" Serie: "+substr(_cnota,10,3)
								Endif
							Endif
						Endif
						E_mail(_cArqXml," ",_cTO,_cCC,_cAssunto,_cCodProdu,_nQtdProdu,_cProcesso,_lConting,_cChave,_cHoraIni,_cHoraFim)  //Alberto 04/04/11- Inclusao do arquivo no email enviado
					endif

					//*---------------------------------*
					//* Incluido por Alexandre em 11/05/10  *
					//*---------------------------------*
					//if select("ZZB") > 0

					Conout("Gravando Log")
					DbSelectArea("ZZB")
					RecLock("ZZB",.T.)
					ZZB->ZZB_FILIAL		:= xFilial("ZZB")
					ZZB->ZZB_EMP		:= _cEmp
					ZZB->ZZB_FIL		:= _cFilial
					ZZB->ZZB_CNPJD		:= _cCNPJD
					ZZB->ZZB_DATA		:= dDataBase
					ZZB->ZZB_HORA		:= time()
					ZZB->ZZB_CNPJE		:= _cCNPJE
					ZZB->ZZB_FORNEC		:= _cCODCF + _cLoja
					ZZB->ZZB_DOC   		:= Substr(_cNota,1,9)
					ZZB->ZZB_SERIE		:= Substr(_cNota,len(_cNota)-2,3)
					ZZB->ZZB_CHAVE		:= _cChave
					//					ZZB->ZZB_STATUS		:= _mErro2
					ZZB->ZZB_MENSAG		:= _mErro2
					ZZB->ZZB_ARQUIV		:= _cCamArq
					MsUnLock()

					//endif
					//*---------------------------------*

					_lRet2	:= .F.

				endif
			endif

		endif

	End Transaction

	_aRet	:=	{_lRet2, _mErro2, _nProb}

Return(_aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VerProduto|AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 08/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao para localizar o produto de acordo com dados do     ³±±
±±³          ³ arquivo XML                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerProduto(_cCODCF, _cDesc, _cCFOP, _cNCM)  //Alberto - Retirar essa funcao da rotina, pois identifaca o produto errado
	Local _cQuery, _nCont, _cCodPro

	_nCont		:= 0
	_cCodPro	:= ""

	_cQuery	:=	""
	_cQuery	+=	" Select * from " + RetSqlName("SB1") + " "
	_cQuery	+=	" Where "
	_cQuery	+=	" D_E_L_E_T_ <> '*' "
	if !empty(_cDesc)
		_cQuery	+=	" and B1_DESC like '" + _cDesc + "%' "
	endif
	if !empty(_cCFOP)
		//_cQuery	+=	" and B1_CFOP = '" + _cCFOP + "' "
	endif
	if !empty(_cNCM)
		_cQuery	+=	" and B1_POSIPI = '" + _cNCM + "' "
	endif
	_cQuery	+=	" order by B1_COD "

	_cQuery	:= changequery(_cQuery)

	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cQuery), 'TRB', .F., .T.)

	DbSelectArea("TRB")
	DbGotop()

	While !eof()

		_cCodPro := TRB->B1_COD
		_nCont++

		DbSelectArea("TRB")
		DbSkip()
	end

	DbSelectArea("TRB")
	DbCloseArea()

Return(_cCodPro)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerEtiquetasº Autor ³Microsiga           º Data ³  03/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerEtiquetas(_cEtiquetas)

	// "ETIQUETAS: " // 11 Caracteres

	//Alberto - 16/05/11 - Retirar caracter invalido da tag de etiquetas
	While ";;" $ _cEtiquetas
		_cEtiquetas:=STRTRAN(_cEtiquetas,";;",";")
	Enddo
	_nTam1  := len(_cEtiquetas) // total da string
	_nResto := _ntam1- if( substr(_cEtiquetas,1,11)="ETIQUETAS: " ,10,9)
	_nItens := _nresto/7
	_nCont  := if( substr(_cEtiquetas,1,11)="ETIQUETAS: " ,12,11)
	_cProd  := ""
	_cEtiq  := ""
	_cNfOri		:= "" //Alberto - 27/07/11- Projeto melhoria PIA
	_cSeriOri	:= "" //Alberto - 27/07/11- Projeto melhoria PIA
	_nQtdEtiq   := _nItens //Alberto - 04/08/11- Projeto melhoria PIA
	_nQtdCam    :=0  //Alberto -08/05/13 -chamado 264820-Alteracao no calculo da qtde de folha
	For  _nI := 1 to _nItens

		AADD(_aEtiquetas,substr(_cEtiquetas,_ncont,6))
		_cEtique:=substr(_cEtiquetas,_ncont,6)
		_nCont := _nCont + 7
		CB0->(dbsetorder(1))
		//	if !CB0->(dbseek(xFilial("CB0")+_aEtiquetas[_nI]))
		if !CB0->(dbseek(xFilial("CB0")+_cEtique)) //Alberto - 27/07/11
			//       _cEtiq+=_aEtiquetas[_nI]+","
			_cEtiq+=_cEtique+","
		Else
			//Alberto -08/05/13 -chamado 264820-Alteracao no calculo da qtde de folha
			_cGrupo   := Posicione("SB1",1,xFilial("SB1")+CB0->CB0_CODPRO, "B1_GRUPO")
			_nQtdCam := Posicione("SBM",1,xFilial("SBM")+_cGrupo, "BM_A_QTDCA")
			_nQtdCam := Round(_nQtdCam/1000,3)
			_nQtdTot+=CB0->CB0_QTDE
			//       _nQtdFolTo+=Int(CB0->CB0_QTDE/0.389)+1
			_nQtdFolTo+=Int(CB0->CB0_QTDE/_nQtdCam)+1
			//Alberto - 28/07/11- Tratamento para validar a qtde de retorno do material de embalagem.Utilizar a tabela PBZ(Kit mat.embalagem)
			If !empty(CB0->CB0_NFSAI)
				If empty(_cNfOri)
					_cNfOri		:= CB0->CB0_NFSAI
					_cSeriOri	:= CB0->CB0_SERIES
				Endif

				//Alberto - 04/08/11-  Se o tipo de mat.de embalagem estiver preenchido na etiqueta utiliza a tabela PBZ para identificar o mat.embalagem,
				//                     caso contrario utiliza a nota de origem.
				If !empty(CB0->CB0_A_TPEM)
					PBZ->(dbsetorder(1))
					If PBZ->(dbseek(xFilial("PBZ")+CB0->CB0_A_TPEM))
						//Identifica qtde do material de embalagem
						//Pallet
						_nPos:=	Ascan(_aMe,{|x| x[1]=ALLTRIM(PBZ->PBZ_A_PAL)})
						If _nPos = 0
							aadd(_aME,{ALLTRIM(PBZ->PBZ_A_PAL) ,0,1, NIL})
						Else
							_aME[_nPos,3]+=1
						Endif

						//Quadro de topo
						_nPos:=	Ascan(_aMe,{|x| x[1]=ALLTRIM(PBZ->PBZ_A_QUA)})
						If _nPos = 0
							aadd(_aME,{ALLTRIM(PBZ->PBZ_A_QUA) ,0,1, NIL})
						Else
							_aME[_nPos,3]+=1
						Endif

						//Folha
						//Alberto -08/05/13 -chamado 264820-Alteracao no calculo da qtde de folha
						//					_nQtdeFolha:= Int(CB0->CB0_QTDE/0.389)+1
						_nQtdeFolha:= Int(CB0->CB0_QTDE/_nQtdCam)+1
						_nPos:=	Ascan(_aMe,{|x| x[1]=ALLTRIM(PBZ->PBZ_A_FOL)})
						If _nPos = 0
							aadd(_aME,{ALLTRIM(PBZ->PBZ_A_FOL) ,0,_nQtdeFolha, NIL})
						Else
							_aME[_nPos,3]+=_nQtdeFolha
						Endif

					Endif
				Else //Para etiquetas antigas que nao tem o campo CB0->CB0_A_TPEM preenchido nao eh possivel identificar exatamente o mat. de embalagem enviado.
					_lValidaME :=.f.
				Endif
			Endif
		endif
	Next

return(_cEtiq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaEtiquetas ºAutor  ³Microsiga           º Data ³  03/14/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                                 º±±
±±º          ³                                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GravaEtiquetas(_cnota,_cserie,_ccodOper,_lConting,_cChave)

	// CALCULA PROXIMO NUMERO PROCESSO DE FATURAMENTO
	If SELECT("TRB1PR")<>0
		TRB1PR->(dbclosearea())
	EndIf

	_cQuery := "SELECT MAX(PAH_A_PRFT) PAH_A_PRFT FROM " + RetSqlName("PAH")
	_cQuery += " WHERE PAH_FILIAL = '" + xFilial("PAH") + "'"
	//_cQuery += " AND   PAH_A_OPER  =  '"+_cCodOper+"' "   //Alberto - 06/04/11 - Gerar uma numeracao unica do processo
	_cQuery += " AND   D_E_L_E_T_ <> '*' "
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB1PR", .F., .F. )

	TRB1PR->(dbgotop())

	_cPRFT := strzero(val(TRB1PR->PAH_A_PRFT)+1,6)

	_lEmerg:= .f.  //Alberto - 27/05/13-Gerar mensagem especifica para xml recebido para finalizar processo gerado em emergencia
	For _nI := 1 to len(_aEtiquetas)

		PAH->(dbsetorder(1))
		if PAH->(dbseek(xFilial("PAH")+_aEtiquetas[_nI]))

			if Reclock("PAH",.f.)
				If PAH->PAH_A_CONT = 'EME' .AND. PAH->PAH_A_ST='M'  //Faturamento gerado em plano de emergencia.
					_lEmerg := .t.  //Alberto - 27/05/13-Gerar mensagem especifica para xml recebido para finalizar processo gerado em emergencia
					PAH->PAH_A_DTRT   := ddatabase
					PAH->PAH_A_NFRT   := _cnota
					PAH->PAH_A_SRRT   := _cserie
					PAH->PAH_A_ST     := "F"
					_cPRFT := PAH->PAH_A_PRFT
				Elseif PAH->PAH_A_ST $ 'G' .and. _lContFim //Se a etiqueta tiver sido recebida em contingencia final  e jah foi gerada nota de faturamento,
					//altera o status para "F" faturado
					PAH->PAH_A_DTRT   := ddatabase
					PAH->PAH_A_NFRT   := _cnota
					PAH->PAH_A_SRRT   := _cserie
					PAH->PAH_A_ST     := "F"
					_cPRFT := PAH->PAH_A_PRFT
					_lContFim:=.t.
				Else
					If _lConting .and. empty(_cChave) //Alberto-01/03/13-Tratamento geracao xml em contingencia
						PAH->PAH_A_ST     := "C"
						PAH->PAH_A_CONT   := "CON"  //Alberto - 27/05/13-Alteracao descricao para contingencia
						PAH->PAH_A_DTCT   := ddatabase
						PAH->PAH_A_NFCT   := _cnota
						PAH->PAH_A_SRCT   := _cserie
						PAH->PAH_A_DTRT   := ddatabase //Alberto - 02/10/13- Gravar a nota de entrada no recebimento do xml em contingencia
						PAH->PAH_A_NFRT   := _cnota   //Alberto - 02/10/13- Gravar a nota de entrada no recebimento do xml em contingencia
						PAH->PAH_A_SRRT   := _cserie  //Alberto - 02/10/13- Gravar a serie de entrada no recebimento do xml em contingencia
					Else
						PAH->PAH_A_ST     := "L"
						PAH->PAH_A_DTRT   := ddatabase
						PAH->PAH_A_NFRT   := _cnota
						PAH->PAH_A_SRRT   := _cserie
					Endif
					PAH->PAH_A_PRFT   := _cPRFT
				Endif
				PAH->(MsUnlock())
			endif
		else
			CB0->(dbsetorder(1))
			if CB0->(dbseek(xFilial("CB0")+_aEtiquetas[_nI]))
				SF2->(dbsetorder(1))
				IF SF2->(dbseek(xfilial("SF2")+CB0->CB0_NFSAI+CB0->CB0_SERIES))

					SD2->(dbsetorder(3))
					//IF SD2->(dbseek(xfilial("SD2")+CB0->CB0_NFSAI+CB0->CB0_SERIES+SF2->F2_CLIENTE+SF2->F2_LOJA+CB0->CB0_CODPRO)) .AND. ; // #370716.o
					IF SD2->(dbseek(xfilial("SD2") + CB0->CB0_NFSAI + CB0->CB0_SERIES + SF2->F2_CLIENTE + SF2->F2_LOJA + CB0->CB0_CODPRO)) // #370716.n
					
						Reclock("PAH",.T.)
						// GERA REGISTRO NA TABELA PAH
						PAH->PAH_FILIAL   := xFilial("PAH")
						PAH->PAH_A_OPER   := SA1->A1_A_OPER
						PAH->PAH_A_ETIQ   := CB0->CB0_CODETI
						PAH->PAH_A_DNFO   := SD2->D2_EMISSAO
						PAH->PAH_A_NFOR   := SD2->D2_DOC
						PAH->PAH_A_SERO   := SD2->D2_SERIE
						PAH->PAH_IDENTB   := SD2->D2_IDENTB6
						PAH->PAH_A_PROD   := CB0->CB0_CODPRO
						PAH->PAH_A_QTD    := CB0->CB0_QTDE
						PAH->PAH_A_PRFT   := _cPRFT
						PAH->PAH_A_US     := "ALUEST11"
						If _lConting .and. empty(_cChave) //Alberto-01/03/13-Tratamento geracao xml em contingencia
							PAH->PAH_A_ST     := "C"
							PAH->PAH_A_CONT   := "CON"   //Alberto - 27/05/13-Alteracao descricao para contingencia
							PAH->PAH_A_DTCT   := ddatabase
							PAH->PAH_A_NFCT   := _cnota
							PAH->PAH_A_SRCT   := _cserie
							PAH->PAH_A_DTRT   := ddatabase //Alberto - 02/10/13- Gravar a nota de entrada no recebimento do xml em contingencia
							PAH->PAH_A_NFRT   := _cnota   //Alberto - 02/10/13- Gravar a nota de entrada no recebimento do xml em contingencia
							PAH->PAH_A_SRRT   := _cserie  //Alberto - 02/10/13- Gravar a serie de entrada no recebimento do xml em contingencia
						Elseif PAH->PAH_A_ST $ 'G' .and. !_lContFim //Se a etiqueta tiver sido recebida em contingencia final  e jah foi gerada nota de faturamento,
							//altera o status para "F" faturado
							PAH->PAH_A_DTRT   := ddatabase
							PAH->PAH_A_NFRT   := _cnota
							PAH->PAH_A_SRRT   := _cserie
							PAH->PAH_A_ST     := "F"
							_cPRFT := PAH->PAH_A_PRFT
							_lContFim:=.t.
						Else
							PAH->PAH_A_ST     := "L"
							PAH->PAH_A_DTRT   := ddatabase
							PAH->PAH_A_NFRT   := _cnota
							PAH->PAH_A_SRRT   := _cserie
						Endif
						PAH->PAH_A_DTNS   := CB0->CB0_DTNASC
						PAH->PAH_A_ARM    := SA1->A1_DEPFECH
						PAH->(MsUnlock())
					endif

				endif
			endif
		endif

	next

return(_cPRFT)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³xmlFtp    ºAutor  ³Alberto             º Data ³  03/23/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function xmlFtp(cTipo,cFTPurl,cFTPPort,cFTPUser,cFTPPsw,cFTPFolder,cPATH, cNome)

	Local lRet
	Local lRetorno	:= .T.
	Local aRetDir	:= {}

	//DEFAULT cFTPPort	:= 21
	//Default cFTPUser	:= 'anonymous'
	//Default cFTPPsw		:= ''

	FTPDisconnect()
	lRet := FTPConnect(cFTPurl,cFTPPort,cFTPUser,cFTPPsw) // Retorna .T. ou .F.

	if !lRet
		conout('Erro na Conexão FTP')
		lRetorno := .F.
	endif

	//FTPSetType(1)
	if !empty(cFTPFolder)
		lRet := FTPDirChange(cFTPFolder)
	endif

	if !lRet
		conout('Não foi possível mudar o diretório')
		lRetorno := .F.
	endif

	cLocal := FTPGetCurDir ()

	if cTipo == 'U' .or. cTipo == 'u'
		lRet := FTPUpLoad (cPATH, cNome) // Retorna .T. ou .F.

		if !lRet
			conout('Erro no Upload')
			lRetorno := .F.
		endif
	endif

	if cTipo == 'D' .or. cTipo == 'd'
		//Retorna apenas os arquivos contidos no local
		aRetDir := FTPDIRECTORY( "*.xml" , )

		//Retorna os diretórios e arquivos contidos no local
		//aRetDir := FTPDIRECTORY( "*.*" , "D")

		//Verifica se o array está vazio
		If Empty( aRetDir )
			conout( "Array Vazio!!" )
			//lRetorno := .F.
		Else
			//Tenta realizar o download de um item qualquer no array
			//Armazena no local indicado pela constante PATH
			FOR _n := 1 TO LEN( aRetDir )
				_cOrigem :=ALLTRIM(aRetDir[_n][1])
				_nPos := AT("NFE.XML",UPPER(_cOrigem) )-1
				If _nPos <> 0
					_cOrigem := Alltrim(Subs(_cOrigem,1,_nPos))+"NFe.xml"
				EndIf
				_cDestino:=LOWER(alltrim(cPATH) + _cOrigem)
				if !FTPDOWNLOAD(_cDestino,_cOrigem)
					If _nPos <> 0
						_cOrigem := Alltrim(Subs(_cOrigem,1,_nPos))+"nfe.xml"
					EndIf
					_cDestino:=LOWER(alltrim(cPATH) + _cOrigem)
					if !FTPDOWNLOAD(_cDestino,_cOrigem)

						conout( "Nao foi possível realizar o download!!"+ "Destino:"+_cDestino+" Origem:"+_cOrigem )
						lRetorno := .F.
					Else
						if !FTPERASE(_cOrigem )  //apaga o arquivo baixado do FTP
							conout( "Nao foi possível apagar o arquivo no FTP!!" )
							//lRetorno := .F.
						endif
					Endif
				Else
					if !FTPERASE(_cOrigem )  //apaga o arquivo baixado do FTP
						conout( "Nao foi possível apagar o arquivo no FTP!!" )
						//lRetorno := .F.
					endif
				EndIf
			Next
		endif
	endif

	FTPDisconnect()

return(lRetorno)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ E_MAIL   ºAutor  ³ Alberto            º Data ³  24/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static function E_mail(_cArquivo,_cMotivo,_cTO,_cCC,_cAssunto,_cCodProdu,_nQtdProdu,_cProcesso,_lConting,_cChave,_cHoraIni,_cHoraFim,_lContFim)
	Local _cServer   := PadR(Trim( GetMV( 'MV_RELSERV',, '' ) ), 50 ) // smtp.ig.com.br ou 200.181.100.51
	Local _cEmail    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // fulano@ig.com.br
	Local _cPass     := PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ) // 123abc
	Local _lAuth     :=            GetMV( 'MV_RELAUTH',, .F. )        // Tem Autenticacao ?
	Local _cContAuth := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // Conta Autenticacao
	Local _cPswAuth  := PadR(Trim( GetMV( 'MV_RELAPSW',, '' ) ), 50 ) // Senha Autenticacao
	Local _lResulConn := .T.
	Local _lResulSEND := .T.
	Local _lRet       := .T.
	Local _cError     := ''
	//Local nPag      := 0
	//Local eScolha   := 0
	//Local Opcoes :=  {"Continua" , "Aborta"}
	Local _cBody  	:= '<p> Sr. Usuario <br />'
	_lContFim :=IIF(_lContFim==NIL,.f.,_lContFim )  //	Alberto - 02/10/13- Tratamento xml em contingencia final
	_cArquivo  :=IIF(_cArquivo==NIL," ",_cArquivo )  //	Alberto - 02/10/13- Tratamento xml em contingencia final

	_cServer   := AllTrim( _cServer )
	_cEmail    := AllTrim( _cEmail )
	_cPass     := AllTrim( _cPass )
	_cContAuth := AllTrim( _cContAuth )
	_cPswAuth  := AllTrim( _cPswAuth )

	CONNECT SMTP SERVER _cServer ACCOUNT _cEmail PASSWORD _cPass RESULT _lResulConn

	If !_lResulConn
		Get MAIL ERROR _cError
		ApMsgStop( 'Falha na conexão com server de e-mail ( ' + AllTrim( _cError ) + ' ) ')
		Return  .F.
	EndIf

	If _lAuth
		//
		// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
		//
		If ! ( _lRet := MailAuth( _cContAuth, _cPswAuth )	 )
			//
			// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
			// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
			//
			If !_lRet
				nA 	      := At( '@', _cContAuth )
				_cContAuth := If( nA > 0, SubStr( _cContAuth, 1, nA - 1 ), _cContAuth )

				If !( _lRet  := MailAuth( _cContAuth, _cPswAuth ) )
					ApMsgAlert( 'Não conseguiu autenticar conta ( ' + _cContAuth + ' ) ')
					DISCONNECT SMTP SERVER
					Return  .F.
				EndIf

			EndIf
		EndIf
	EndIf

	_cAttach  := _cArquivo
	If !empty(_cMotivo)
		_cBody1  := '<p> Segue anexo arquivo  que nao foi importado pelo seguinte motivo: <br />'
		_cBody2  := '<p>  ' + _cMotivo + '  <br />'
		_cBody3  := '<p>  '  +'  <br />'
		_cBody4  := '<p>  '  +'  <br />'
	Else
		//Alberto - 06/04/11- Incluido o processo, o produto e a qtde no email
		If _lContFim //Alberto -23/05/13-Projeto melhoria PIA- Mensagem para recebimento xml em contigencia da KMC
			_cBody1  := '<p> Segue anexo arquivo importado referente ao projeto PIA <br />'
			_cBody2  := '<p> XML recebido para finalização de DANFE em contingencia com validação da SEFAZ.  Não foi gerado novo processo de faturamento.'   + '  <br />'
			_cBody3  := '<p> Produto: ' + ALLTRIM(_cCodProdu) + '  <br />'
			_cBody4  := '<p> Qtde: ' + ALLTRIM(str(_nQtdProdu)) + '  <br />'
		Else
			If _lEmerg  //Alberto - 27/05/13-Gerar mensagem especifica para xml recebido para finalizar processo gerado em emergencia
				_cBody1  := '<p> Segue anexo arquivo importado referente ao projeto PIA <br />'
				_cBody2  := '<p> XML recebido para finalização de processo gerado em emergencia. Não foi gerado novo processo de faturamento. '   + '  <br />'
				_cBody3  := '<p> Produto: ' + ALLTRIM(_cCodProdu) + '  <br />'
				_cBody4  := '<p> Qtde: ' + ALLTRIM(str(_nQtdProdu)) + '  <br />'
			Else
				If empty(_cChave) .and. _lconting
					//Alberto - 03/06/13-Atualizacao da mensagem de retorno do xml em contingencia.
					_cBody1  := '<p> Segue anexo arquivo importado referente ao projeto PIA <br />'
					_cBody2  := '<p> Processo Fat.PIA: ' + ALLTRIM(_cProcesso)  + '  <br />'
					_cBody2  := '<p> XML recebido em contingencia sem a chave eletrônica validada pelo SEFAZ. Aguardando o retorno do XML com a chave eletrônica. '+ '  <br />'
					_cBody3  := '<p> Produto: ' + ALLTRIM(_cCodProdu) + '  <br />'
					_cBody4  := '<p> Qtde: ' + ALLTRIM(str(_nQtdProdu)) + '  <br />'
				Else
					_cBody1  := '<p> Segue anexo arquivo importado referente ao projeto PIA <br />'
					_cBody2  := '<p> Processo Fat.PIA: ' + ALLTRIM(_cProcesso)  + '  <br />'
					_cBody3  := '<p> Produto: ' + ALLTRIM(_cCodProdu) + '  <br />'
					_cBody4  := '<p> Qtde: ' + ALLTRIM(str(_nQtdProdu)) + '  <br />'
				Endif
			Endif
		Endif
	Endif

	//Alberto - 02/10/13- Incluir horario inicial e final no corpo do email
	If _cHoraIni <> NIL
		_cBody5  := '<p> Hora inicio: ' + _cHoraIni + ' Hora final: ' + _cHoraFim +'  <br />'
	Else
		_cBody5  := '<p>  '  +'  <br />'
	Endif
	//Alberto - 10/08/11- Inibida a mensagem de homologacao do email
	//If !empty(_cMensAmb)  //Alberto - 27/07/11- Projeto melhoria PIA
	//	_cAssunto :=_cMensAmb+"-"+_cAssunto
	//Endif

	if Empty(_cCC)
		SEND MAIL FROM _cEmail ;
		TO _cTO ;
		SUBJECT _cAssunto ;
		BODY _cBody+_cBody1+_cBody2+_cBody3+_cBody4+_cBody5 ;
		ATTACHMENT _cAttach;
		RESULT _lResulSEND
	Else
		SEND MAIL FROM _cEmail ;
		TO _cTO ;
		CC _cCC ;
		SUBJECT _cAssunto ;
		BODY _cBody+_cBody1+_cBody2+_cBody3+_cBody4+_cBody5 ;
		ATTACHMENT _cAttach;
		RESULT _lResulSEND
	Endif
	If !_lResulSEND
		Get MAIL ERROR _cError
		ApMsgStop( 'Falha no Envio do e-mail ( ' + AllTrim( _cError ) + ' ) ')
		Return  .F.
	Endif

	If _lResulSEND
		ApMsgInfo( 'E-mail enviado com sucesso' )
	Endif

	DISCONNECT SMTP SERVER

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidaEtiq  º Autor ³Microsiga           º Data ³  03/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se todas as etiquetas da tag pertencem a mesma nota    º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidaEtiq(_cEtiquetas)

	// "ETIQUETAS: " // 11 Caracteres

	While ";;" $ _cEtiquetas
		_cEtiquetas:=STRTRAN(_cEtiquetas,";;",";")
	Enddo
	_nTam1  := len(_cEtiquetas) // total da string
	_nResto := _ntam1- if( substr(_cEtiquetas,1,11)="ETIQUETAS: " ,10,9)
	_nItens := _nresto/7
	_nCont  := if( substr(_cEtiquetas,1,11)="ETIQUETAS: " ,12,11)
	_cNfOri	   := ""
	_cMensagem := " "
	_lNfIgual  := .t.
	For  _nI := 1 to _nItens

		_cEtique:=substr(_cEtiquetas,_ncont,6)
		_nCont := _nCont + 7
		CB0->(dbsetorder(1))
		if CB0->(dbseek(xFilial("CB0")+_cEtique))
			If empty(_cNfori)
				_cNfOri := CB0->CB0_NFSAI
			Else
				If _cNfOri <> CB0->CB0_NFSAI
					_lNfIgual := .f.
				Endif
			Endif
			_cMensagem += " Etiqueta: "+CB0->CB0_CODETI+ " Nf Origem: "+CB0->CB0_NFSAI +ENTER
		endif
		_nPos:=	Ascan(_aNfOri,{|x| x[1]=ALLTRIM(CB0->CB0_NFSAI) .AND. x[2]=ALLTRIM(CB0->CB0_SERIES)})
		If _nPos = 0
			aadd(_aNfOriErr,{CB0->CB0_NFSAI,CB0->CB0_SERIES,CB0->CB0_CODETI, NIL})
		Endif

	Next

return(IIF(_lNfIgual," ",_cMensagem))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraSaida ºAutor  ³Luis Alberto        º Data ³  03/06/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gerar movimento saida para zerar saldo                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³        ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GeraSaida(_cxProd,_nxQtd,_cAlmox,_cOrigem)
	_lRet:=.t.
	//_xTmren := GETMV("MV_X_TMRV")
	_xTmren := GETMV("CE_TMPIASA")
	_cUsuar  := substr(cUsuario,7,15)

	aVetor := {}
	lMsErroAuto := .F.
	_cProxDoc    := U_ProxDoc()
	_aVetor:={{"D3_CF","RE6"     ,NIL},;
	{"D3_FILIAL"     ,xFilial() ,NIL},;
	{"D3_UM"         ,SB1->B1_UM   ,NIL},;
	{"D3_LOCAL"      ,_cAlmox   ,NIL},;
	{"D3_LOCALIZ"    ,"0008           ",NIL},;
	{"D3_COD"        ,_cxProd   ,NIL},;
	{"D3_DOC"        ,_cProxDoc  ,NIL},;
	{"D3_QUANT"      ,_nxQtd    ,NIL},;
	{"D3_EMISSAO"    ,ddatabase ,NIL},;
	{"D3_TIPO"       ,SB1->B1_TIPO ,NIL},;
	{"D3_USUARIO"    ,_cUsuar   ,NIL},;
	{"D3_TM"         ,_xTmren   ,NIL},;
	{"D3_CHAVE"      ,"E0"      ,NIL},;
	{"D3_ORIGEM"     ,_cOrigem  ,NIL},; //Alberto - 02/10/13- Gravar o numero e a serie da nota no campo de origem
	{"AUTEXPLODE"    ,"S"       ,NIL}}

	SD3->(DbSetOrder(2))
	SD3->(DbSeek(xFilial("SD3")+_cProxDoc))
	MSExecAuto({|x,y| Mata240(x,y)},_aVetor,3)
	If lMsErroAuto
		_lRet:=.f.

		_cFileLog := ""
		cPath := ""

		AutoGrLog("INICIANDO O LOG")
		AutoGrLog("---------------")
		AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
		AutoGrLog("DATA...............: "+Dtoc(MsDate()))
		AutoGrLog("HORA...............: "+Time())
		AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
		AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
		AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
		AutoGrLog("VERSÃO.............: "+GetVersao())
		AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
		AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
		AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
		AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
		AutoGrLog("USUÁRIO............: "+cUsername)

		_cFileLog := NomeAutoLog()

		If _cFileLog <> ""
			MostraErro(cPath,_cFileLog)
		Endif
	EndIf
Return (_lRet)


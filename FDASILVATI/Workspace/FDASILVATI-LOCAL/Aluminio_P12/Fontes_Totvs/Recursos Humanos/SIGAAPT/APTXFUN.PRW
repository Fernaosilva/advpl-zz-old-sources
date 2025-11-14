#INCLUDE "PROTHEUS.CH"                                   
#INCLUDE "APTXFUN.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³ APTXFUN 	 	    ³ Autor  ³ Tania Bronzeri	         ³ Data ³07/07/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o   ³ Conjunto de Funcoes para uso no SIGAAPT 	 	  		 	 	 	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	   	   ³ APTA100        ³			     ³	 	 	 	 	 	 	 	 	 	 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tania	   ³ 03/03/2005   ³ Melhor.        ³ Foi acertado o inicializador padrao do cam-³±±
±±³            ³              ³                ³ po Descricao Verba Pagamento.              ³±±
±±³Tania	   ³ 04/03/2005   ³ Melhor.        ³ Foi acertado o inicializador padrao do cam-³±±
±±³            ³              ³                ³ po Desligamento do Funcionario.            ³±±
±±³Tania	   ³ 18/03/2005   ³ Ficha          ³ Criada a funcao Apt100VaraFiltro() para    ³±±
±±³            ³              ³ 000691/2005-00 ³ Validacao da Comarca na Consulta Padrao.   ³±±
±±³Tania	   ³ 18/03/2005   ³ Ficha          ³ Alterada a funcao RehDtPeriValid() para    ³±±
±±³            ³              ³ 000696/2005-00 ³ consistir corretamente a data da pericia.  ³±±
±±³Tania	   ³ 21/03/2005   ³ Ficha          ³ Criada a funcao RE0PstPrtValid() para con- ³±±
±±³            ³              ³ 000692/2005-00 ³ sistir o cod. do posto de protocolo.       ³±±
±±³Tania	   ³ 21/03/2005   ³ Melhor.        ³ Criada Funcao Re4CodAdvX7Regra() para ve-  ³±±
±±³            ³              ³ Localizacoes   ³ rificar o idioma, para completar descricao ³±±
±±³            ³              ³                ³ da Sigla do Registro de Classe.            ³±±
±±³Tania	   ³ 21/03/2005   ³ Melhor.        ³ Criada Funcao ReuSiglaX7Regra() para veri- ³±±
±±³            ³              ³ Localizacoes   ³ ficar o idioma, para colocar a descricao   ³±±
±±³            ³              ³                ³ do Registro de Classe a partir da Pessoa.  ³±±
±±³Tania	   ³ 22/03/2005   ³ Melhor.        ³ Criadas Funcoes Re8Xb4Descricao() e        ³±±
±±³            ³              ³ Localizacoes   ³ RekXb4Descricao() para verificar o idioma, ³±±
±±³            ³              ³ 			   ³ para montar as consultas padroes REK, RE8, ³±±
±±³            ³              ³                ³ e RE801.                                   ³±±
±±³Tania	   ³ 24/03/2005   ³ Melhor.        ³ Alteradas todas as funcoes que se relacio- ³±±
±±³            ³              ³ Tecnologia     ³ nam com as tabelas padroes RE8 e REK, que  ³±±
±±³            ³              ³ 			   ³ tiveram os nomes de alguns campos altera-  ³±±
±±³            ³              ³                ³ dos.                                       ³±±
±±³Tania	   ³ 28/03/2005   ³ Ficha          ³ Criadas as funcoes RehTpDescRel() ,        ³±±
±±³            ³              ³ 000695/2005-00 ³ RehPeriNoRel() e RehPeritoValid() para o   ³±±
±±³            ³              ³                ³ inicializ. padrao da Descr. Tipo de Peri-  ³±±
±±³            ³              ³                ³ cia, Codigo e Nome do Perito. 	 	 	 	³±±
±±³Tania	   ³ 30/03/2005   ³ Ficha          ³ Criadas as funcoes Re4CodAdvValid() e      ³±±
±±³            ³              ³ 000747/2005-00 ³ AptxFunRd0Vis() para validacao do Cod. do  ³±±
±±³            ³              ³                ³ Advogado, e para Visualiza-lo no Cad. de   ³±±
±±³            ³              ³                ³ Pessoas, respectivamente.     	 	 	 	³±±
±±³Tania	   ³ 31/03/2005   ³ Ficha          ³ Criada a funcao RelReclamValid() e alterada³±±
±±³            ³              ³ 000690/2005-00 ³ a Re0ReclamValid() para validacao do Cod.  ³±±
±±³            ³              ³                ³ do Reclamante, na Tela Pleitos e na de Pro-³±±
±±³            ³              ³                ³ cesso, respectivamente.     	 	 	 	³±±
±±³Tania	   ³ 12/04/2005   ³ Ficha          ³ Criada a funcao Re0PstDesRel() e alteradas ³±±
±±³            ³              ³ 000692/2005-00 ³ a Re0CodForValid(), Re0CodCliValid() e     ³±±
±±³            ³              ³                ³ Re0PstPrtValid(), para validar Cod.Fornece-³±±
±±³            ³              ³                ³ dor, Cod.Cliente e Posto de Protocolo.     ³±±
±±³Tania	   ³ 13/04/2005   ³ Ficha          ³ Criada a funcao RelParadValid() para vali- ³±±
±±³            ³              ³ 001258/2005-00 ³ dar os Codigos de Paradigmas dos Pleitos.  ³±±
±±³Tania	   ³ 14/04/2005   ³ Ficha          ³ Criada a funcao ResJulgamValid() para vali-³±±
±±³            ³              ³ 001264/2005-00 ³ dar a Data do Julgamento do Processo.      ³±±
±±³Tania	   ³ 14/04/2005   ³ Ficha          ³ Criada a funcao RehAssTecValid() para vali-³±±
±±³            ³              ³ 000695/2005-00 ³ dar o Codigo do Assistente Tecnico.        ³±±
±±³Andreia S.  ³ 15/04/2005   ³ Fichas 001366 e³ Criada a funcao APTAjustaSX3() para ajustar³±±
±±³            ³              ³ 001367/2005-00 ³ dados no SX3. Criadas as funcoes           ³±±
±±³            ³              ³ 001367/2005-00 ³ ReaPrepValidPleitos e Re4DtAfasValid para  ³±±
±±³            ³              ³                ³ validar o preposto na audiencia e a data de³±±
±±³            ³              ³                ³ afastamento no advogado do processo.       ³±±
±±³Tania	   ³ 15/04/2005   ³ Ficha          ³ Criadas as funcoes Re0FunAssRel(),         ³±±
±±³            ³              ³ 001348/2005-00 ³ Re0DesligRel(), Re0LimiteRel() e           ³±±
±±³            ³              ³                ³ Re0CCRel() Inic.Padroes tela Processo.     ³±±
±±³Tania	   ³ 15/04/2005   ³ Ficha          ³ Criada a funcao AptFaseCdValid() para vali-³±±
±±³            ³              ³ 001366/2005-00 ³ dar o Codigo da Fase do Processo.          ³±±
±±³Tania	   ³ 18/04/2005   ³ Ficha          ³ Criada a funcao ReuSiglaValid() para vali- ³±±
±±³            ³              ³ 001436/2005-00 ³ dar a Sigla do Registro de Classe.         ³±±
±±³Tania	   ³ 20/04/2005   ³ Ficha          ³ Inibida funcao Re0LimiteRel(). Sera trata- ³±±
±±³            ³              ³ 001458/2005-00 ³ da futuramente, conf. acertado c/Qualid.   ³±±
±±³Andreia S.  ³ 20/04/2005   ³ Ficha          ³ Criada a funcao Ap100F3Re4() para filtrar, ³±±
±±³            ³              ³ 001459/2005-00 ³ no F3 do advogado da audiencia, somente os ³±±
±±³            ³              ³                ³ advogados que estiverem na pasta Advogados.³±±
±±³Tania	   ³ 22/04/2005   ³ Ficha          ³ Incluida funcao Re9TesCodValid().          ³±±
±±³            ³              ³ 001527/2005-00 ³                                            ³±±
±±³Andreia S.  ³ 25/04/2005   ³ Ensaio Interno ³Criada a funcao Apt100_Adv para validar se o³±±
±±³            ³              ³                ³codigo do advogado digitado na audiencia do ³±±
±±³            ³              ³                ³processo esta cadastrado na pasta "advogados³±±
±±³            ³              ³                ³do processo".                               ³±±
±±³Tania	   ³ 26/04/2005   ³ Ficha          ³ Alteradas funcoes RelPrDescRel() e         ³±±
±±³            ³              ³ 001523/2005-00 ³ RelVPgDesRel().                            ³±±
±±³Tania	   ³ 29/04/2005   ³ Ficha          ³ Alterada funcao RegItemPatrimValid(), para ³±±
±±³            ³              ³ 001616/2005-00 ³ validar Item somente se Codigo Ok.         ³±±
±±³Tania	   ³ 29/04/2005   ³ Ficha          ³ Alterada funcao RemTipoValid(), para dar   ³±±
±±³            ³              ³ 001599/2005-00 ³ mensagem quanto invalido.                  ³±±
±±³Tania	   ³ 04/05/2005   ³ Ficha          ³ Acertadas funcoes RegContPatrimValid() e   ³±±
±±³            ³              ³ 001754/2005-00 ³ RegItemPatrimValid().                      ³±±
±±³Tania	   ³ 04/05/2005   ³ Ficha          ³ Acertada a funcao ResPeritoValid().        ³±±
±±³            ³              ³ 001599/2005-01 ³                                            ³±±
±±³Tania	   ³ 05/05/2005   ³Ensaios Internos³ Criada funcao Re4SiglaRel(), para inicia-  ³±±
±±³            ³              ³                ³ lizador padrao do RE4_SIGLA.               ³±±
±±³Tania	   ³ 09/05/2005   ³Ficha           ³ Criada funcao RelValPgtWhen(), para habili-³±±
±±³            ³              ³001666/2005-01  ³ tar o campo so qudo. nao integrou c/folha. ³±±
±±³Tania	   ³ 11/05/2005   ³ Ficha          ³ Acertada a funcao ResPeritoValid().        ³±±
±±³            ³              ³ 001599/2005-02 ³                                            ³±±
±±³Tania	   ³ 14/05/2005   ³ Ficha          ³ Criadas diversas funcoes para a nova rotina³±±
±±³            ³              ³ 001820/2005-00 ³ de integracao GPE + acertos dicionarios.   ³±±
±±³Tania	   ³ 17/05/2005   ³ Ensaios        ³ Acertado Inic.Padrao REP_PERIOD e Valid do ³±±
±±³            ³              ³ Internos       ³ RC1_FILTIT, mais F3 do RC1_FORNEC.         ³±±
±±³Tania 	   ³ 17/05/2005   ³ Ensaios        ³ Troca dos "" por spaces                    ³±±
±±³            ³              ³ Internos       ³                                            ³±±
±±³Tania	   ³ 03/06/2005   ³ Ficha          ³ Criada funcao AptSx7() para criacao de ga- ³±±
±±³            ³              ³ 001943/2005-01 ³ tilho REL_RECLAM/007.                      ³±±
±±³Tania	   ³ 06/06/2005   ³ Ficha          ³ Alteradas funcoes RepPeriodVld(), para con-³±±
±±³            ³              ³ 001942/2005-00 ³ sistencia do Periodo Pagto. + AptSix().    ³±±
±±³Tania	   ³ 06/06/2005   ³ Ficha          ³ Alterada funcao RelRecNomRel(), para veri- ³±±
±±³            ³              ³ 001944/2005-00 ³ ficacao reclam. antes de acionar gatilho.  ³±±
±±³Tania	   ³ 07/05/2005   ³ Ficha          ³ Acertada funcao AptSx3(), para alterar pic-³±±
±±³            ³              ³ 001945/2005-00 ³ ture do campo RC1_PARC.                    ³±±
±±³Tania	   ³ 15/06/2005   ³Ensaios Internos³ Criada funcao APTM10SX1PeriodValid(), para ³±±
±±³            ³              ³                ³ validar entrada do SX1 na integracao c/GPE.³±±
±±³Tania	   ³ 01/07/2005   ³BOPS 82776/2005 ³ Alteradas as segtes funcoes: RelFunAssRel  ³±±
±±³            ³              ³Ficha           ³ RelDesligRel, APTSX3, e criadas as funcoes ³±±
±±³            ³              ³002225/2005-00  ³ APTM10SX1PeriodValid e RelCodPltRel.       ³±±
±±³Tania	   ³ 05/07/2005   ³Ficha           ³ Incluida funcao AllTrim nas funcoes de     ³±±
±±³            ³              ³002225/2005-01  ³ acerto do dicionario SX3, no APTSX3.       ³±±
±±³Tania	   ³ 06/07/2005   ³ Ficha          ³ Criada funcao AptSx9() para exclusao de re-³±±
±±³            ³              ³ 002266/2005-01 ³ lacionamento REU x RD0 indevido.           ³±±
±±³Tania       ³ 15/07/2005   ³BOPS 82777/2005 ³ Acerto do Inic.Padrao do Reclamante e Cod. ³±±
±±³            ³              ³                ³ Pleito,(Funcoes RelReclamRel, RelCodPltRel,³±±
±±³            ³              ³                ³ e RelGetPltRel). Criacao dos novos indices ³±±
±±³            ³              ³                ³ da tabela REL para o Relatorio APTR040, a- ³±±
±±³            ³              ³                ³ certo do gatilho REL_CODPLT/001 no SX7.    ³±±
±±³Tania  	   ³ 18/07/2005   ³ Ficha          ³ Criada mensagem de Comarca em Branco na in-³±±
±±³            ³              ³ 002289/2005-00 ³ formacao da Vara. Acertado tambem AtuSx.   ³±±
±±³Tania	   ³ 22/08/2005   ³ Ficha          ³ Acertadas funcoes Re0ccRel(),RelGetPltRel()³±±
±±³            ³              ³ 002703/2005-00 ³ e RelccRel() e gatilhos SX7.               ³±±
±±³Tania	   ³ 31/08/2005   ³Ensaios Internos³Acertada funcao APT100VaraFiltro() para car-³±±
±±³            ³              ³                ³ga das Varas em funcao da Comarca informada,³±±
±±³     	   ³              ³                ³mais o ajuste do campo RE0_VARA no X3_VALID,³±±
±±³            ³              ³                ³e ajuste do RE0_LIMITE.                     ³±±
±±³Tania	   ³ 31/08/2005   ³Ensaios Internos³ Alterado o X3_VALID do Campo REA_ADRTEC,que³±±
±±³            ³              ³                ³ estava com um caractere estranho no final. ³±±
±±³Tania	   ³ 08/09/2005   ³BOPS 82778/2005 ³ Criacao das novas funcoes Re0CodFunRel,    ³±±
±±³            ³              ³                ³ Re0DesFunRel, RelLimiteRel, RelCodFunRel,  ³±±
±±³            ³              ³                ³ e RelDesFunRel. Alteracao das funcoes      ³±±
±±³            ³              ³                ³ Re0LimiteRel, RelGetPLtRel, RelCodPltRel,  ³±±
±±³            ³              ³                ³ Re0DesligRel, e ajustes (AptSx3 e AptSx7). ³±±
±±³Tania	   ³ 19/09/2005   ³ Ficha          ³ Criada funcao AptSxb() para criacao da Con-³±±
±±³            ³              ³ 003043/2005-00 ³ sulta Padrao RE5REL, para uso no APTR040.  ³±±
±±³Tania	   ³ 23/09/2005   ³BOPS 82775/2005 ³ Acertada funcao AptSxb(), para criacao da  ³±±
±±³            ³              ³                ³ consulta padrao RD0REL.                    ³±±
±±³Tania	   ³ 28/10/2005   ³Projeto Gestao  ³ Funcoes de consistencias foram acertadas pa³±±
±±³            ³              ³Publica         ³ ra consistir as categorias de tipos pelo ca³±±
±±³            ³              ³                ³ racter inicial "S-Microsiga"/"U-Usuario".  ³±±
±±³Tania	   ³ 12/12/2005   ³Bops 90016/2005 ³ Acertada Funcao AptSx3 - campo REA_ADRTEC. ³±±
±±³Tania	   ³ 17/03/2006   ³0095142         ³ Acertada funcao de calculo do limite do pro³±±
±±³            ³              ³                ³ cesso trabalhista. (limiterel).            ³±±
±±³Tania	   ³ 17/03/2006   ³0095140         ³Acertada funcao AptSx3 para ajustar X3_RELA-³±±
±±³            ³              ³                ³CAO de cpos virtuais. Ajuste funcao RELGETPL³±±
±±³     	   ³              ³                ³TREL() para montar tela Pleitos.            ³±±
±±³Tania	   ³ 20/03/2006   ³0095142         ³Incluida consistencia na funcao RelLimiteRel³±±
±±³            ³              ³                ³para quando demissao no SRA estiver branco. ³±±
±±³Tania	   ³ 20/03/2006   ³0095140         ³Acertada toda a rotina de montagem da GetDa-³±±
±±³            ³              ³                ³dos do Pleito.                              ³±±
±±³Tania	   ³ 21/03/2006   ³0095450         ³Acerto na Consulta Padrao RCFAPT, de busca  ³±±
±±³            ³              ³                ³do Periodo de Pagamento da MV_FOLMES.       ³±±
±±³Tania	   ³ 05/04/2006   ³0095694         ³Acertado X3_Reserv e X3_Usado do campo RE0_-³±±
±±³            ³              ³                ³VLPGCO, para permitir alteracao via Configu-³±±
±±³            ³              ³                ³rador (acompanha boletim tecnico).          ³±±
±±³Tania	   ³ 07/07/2006   ³00102303        ³Acertada funcao RE0FaseDsX3Relacao() para a-³±±
±±³            ³              ³                ³tualizar a fase na tabela corrente. Acerta- ³±±
±±³            ³              ³                ³dos tambem diversos campos no SX3.          ³±±
±±³Tania	   ³ 11/07/2006   ³00102707        ³Criada funcao ReuAdvFiltro() para filtro da ³±±
±±³            ³              ³                ³Consulta Padrao REUADV.                     ³±±
±±³Tania	   ³ 02/08/2006   ³00096508        ³Criada funcao Re8Testem() para criar novo i-³±±
±±³            ³              ³                ³dentificador profissional "TST-Testemunha", ³±±
±±³            ³              ³                ³e retirar a obrigatoriedade de informacao do³±±
±±³            ³              ³                ³CPF.                                        ³±±
±±³Tania	   ³ 17/08/2006   ³00103900        ³Alteracao dos "usado" dos campos RE0_FASE e ³±±
±±³            ³              ³                ³RE0_VLRPGT.                                 ³±±
±±³Tania	   ³ 23/10/2006   ³00109012        ³Acertado o gatilho do campo REL_PERINI.     ³±±
±±³Tania	   ³ 25/10/2006   ³00109013        ³Acertado inicializador padrao do campo nume-³±±
±±³            ³              ³                ³ro do titulo RC1_NUMTIT.                    ³±±
±±³Tania	   ³ 30/10/2006   ³00103903        ³Acertada funcao AptSx3 para nao assumir os  ³±±
±±³            ³              ³                ³campos da RE8 em Portugues como default de  ³±±
±±³     	   ³              ³                ³exibicao no browse.                         ³±±
±±³Tania	   ³ 07/11/2006   ³00104828        ³Validacao dos Tipos de Pericia e Ocorrencia.³±±
±±³            ³              ³                ³Alteracao do X3_WHEN de todos os campos cha-³±±
±±³            ³              ³                ³ve do modulo.                               ³±±
±±³Renata E.   ³ 27/03/2007   ³00119896        ³Testar oGetDespesas                         ³±±
±±³Tania	   ³ 29/01/2007   ³00104828        ³Criada a funcao RemSx3When para os campos de³±±
±±³            ³              ³                ³Data e Tipo de Recurso. Funcao Rc1Sx3When de³±±
±±³            ³              ³                ³Prefixo, Titulo e Parcela das Despesas.     ³±±
±±³Natie       ³ 23/04/2007   ³00124423        |Ajuste no SX3 - Campo rc1_parc              |±±
±±³Ricardo D.  ³ 04/05/2007   ³00125518        ³Ajuste na funcao RC1SX3WHEN p/permitir a    ³±±
±±³            ³              ³                ³edicao somente quando for um novo registro. ³±±
±±³            ³              ³                ³Recno == 0                                  ³±±
±±³Pedro Eloy  ³ 26/09/2007   ³00132405        ³Feito tratamento caso nao tenha a tabela RE5³±±
±±³Jonatas     ³ 18/12/2007   ³00138124        ³Realizado ajuste nas funcoes de compatibil. ³±±
±±³            ³              ³                ³do dicionario.                              ³±±
±±³            ³              ³                ³                                            ³±±
±±³Bruno       ³ 05/03/2008   ³00141454        ³Retirada validacao no campo REM->REM_FASECD ³±±
±±³            ³              ³                ³para que nao apareca mais o numero "0" faci ³±±
±±³            ³              ³                ³litando assim o cadastro do mesmo.          ³±±
±±³Bruno       ³ 26/05/2008   ³00140389        ³Alterada o pergunte para a validacao das    ³±±
±±³			   ³			  ³				   ³informacoes do periodo no SX1.              ³±±
±±³            ³              ³                ³                                            ³±±
±±³Bruno       ³ 27/06/2008   ³00146811	       ³Ajustada rotina para a utilizacao da        ³±±
±±³   		   ³			  ³				   ³RE0_FASECD, pois e ela que e atualizada a   ³±±
±±³   		   ³			  ³				   ³partir de cada subpasta.                    ³±±
±±³Glaucia M.  ³22/07/2011	  ³00000017656/2011³Readequacao das telas para diversas	        ³±± 
±±³			   ³              ³TDJCGH		   ³resolucoes.							        ³±± 
±±³Luis A.	   ³26/12/2012	  ³00000032101/2012³Ajuste no gatilho do campo REA_TIPO	        ³±± 
±±³			   ³              ³TGHZXK		   ³											³±±
±±³Luis A.	   ³07/01/2013	  ³00000000175/2013³Ajuste no gatilho do campo REL_TPPLT        ³±± 
±±³		  	   ³              ³TGJXFB		   ³											³±±
±±³Luis A.	   ³22/01/2013	  ³00000001325/2013³Ajuste no gatilho dos campos REA_FASECD,    ³±± 
±±³			   ³              ³TGD037		   ³RES_TIPO, REM_TIPO, REM_FASECD				³±±
±±³Fabio G.	   ³20/03/2013	  ³			 TGTPWO³Ajuste no gatilho do campo REH_TIPO.	    ³±±
±±³Gustavo M.  ³27/05/2013	  ³			 THCMT2³Ajuste no gatilho do campo REO_TIPO.        ³±± 
±±³Claudinei S.³01/07/2013	  ³00000014296/2013³Ajuste no When de REA_DATA e RES_JULGAM e   ³±± 
±±³			   ³              ³	    	 THJJQE³incluidas as funcoes ReSDtValid e Re0DtValid³±± 
±±³			   ³              ³	    		   ³para validar as datas de julgamento e de    ³±± 
±±³			   ³              ³	    		   ³recurso conforme a data do processo.        ³±± 
±±³Luis Artuso ³15/07/2013	  ³00000012899/2013³Ajuste em Apt100VaraFiltro para exibir aviso³±± 
±±³			   ³              ³	    	 THHDIO³somente uma vez, ao incluir vara sem que a  ³±± 
±±³			   ³              ³	    		   ³comarca esteja preenchida.                  ³±±
±±³Claudinei S.³19/07/2013    ³00000015436/2013³Alterada a chave do gatilho, campo RE0_PROGN³±±
±±³            ³              ³		     THKSPZ³para a correta busca na tabela RE5.         ³±± 
±±³Luis Artuso ³07/08/2013	  ³00000018147/2013³Ajuste em AptFaseCdValid para validar os cam³±± 
±±³			   ³              ³	    	 THOV27³pos: REA_FASECD, REM_FASECD. Ajustado tam-  ³±± 
±±³			   ³              ³	    		   ³bem o gatilho do campo RE0_PROGN            ³±±
±±³Fabio G.    ³23/09/2013	  ³		     THTXWK³Ajuste no Inic Padrao do campo REO_FASECD e ³±± 
±±³			   ³              ³	    	       ³ ajuste no SX3 REO_FASECD e RE0_PRDESC.     ³±± 
±±³Mariana M.  ³01/10/2013	  ³			 TGZKVR³Ajuste para que, ao informar o Reclamante,  ³±±
±±³            ³              ³		           |as informaçoes de data de demissao e data   ³±±                                                                                                 
±±³            ³              ³		           |limite apareçam corretamente                ³±± 
±±³Fabio G.    ³18/11/2013	  ³		     TIA164³Remocao da Funcao Apt100VaraFiltro p/ vali- ³±± 
±±³			   ³              ³	    	       ³dar corretamente campo Vara de acordo com o ³±± 
±±³			   ³              ³	    	       ³campo Comarca sem Gerar Error.log.          ³±± 
±±³Fabio G.    ³06/01/2014	  ³		     TIELN9³Ajuste na funcao APTSX7 para corrigir Sx7 	³±± 
±±³			   ³              ³	    	       ³do campo RC1_TPDESP							³±± 
±±³Fabio G.    ³19/02/2014	  ³		     TIGWWU³Ajuste na funcao APTSX7 para corrigir Sx7 	³±± 
±±³			   ³              ³	    	       ³do campo REH_RESULT.						³±± 
±±³Fabio G.    ³24/07/2014	  ³		     TQBIFS³Ajuste na funcao RelFunAssRel para tratar	³±± 
±±³			   ³              ³	    	       ³gatilho do campo de acordo com Matricula se-³±± 
±±³			   ³              ³	    	       ³lecionada para pasta pleitos.				³±± 
±±³Renan Borges³27/12/2016	  ³		   MRH-2966³Ajuste para ao incluir um código de fase na ³±± 
±±³			   ³              ³	    	       ³pasta recursos a descrição seja preenchida  ³±± 
±±³			   ³              ³	    	       ³corretamente.                               ³±± 
±±³Renan Borges³19/06/2017    ³    DRHPONTP-686³Ajuste para que ao preencher os campos Ti-  ³±±
±±³     	   ³			  ³          	   ³po Pericia e código Perito e MEMO para um   ³±±
±±³     	   ³			  ³         	   ³determinado processo sistema não carregue   ³±±
±±³     	   ³			  ³         	   ³esses dados para os demais processos.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static	lAviso	:=	.F.   
Static	lPropri	:=	If(FieldPos("RE5_TABELA") # 0,IIF(TamSx3("RE5_TABELA")[1]==3,.F.,.T.),.f.)	//Verifica se a Categoria tem "S-Sistema" ou "U-Usuario"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RE4OABX3Relacao    ³ Autor  ³ Tania Bronzeri	            ³ Data ³ 07/07/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Traz o Registro de Classe do Advogado 	 	  		 	 	 	            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 			            ³±±
±±³			 ³    	 	 	 	 	 	    	 	 	 	 	 	 			 		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			       ³	 	 	 	 	 	 	 	 	 	 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RE4OABX3Relacao(  )

FDesc("REU",M->RE4_CODADV+FDESC("RE8","ADV","RE8_SIGLA"),"REU_DS_REG")

Return Nil
	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RE0FaseDsX3Relacao³ Autor ³ Tania Bronzeri	  ³ Data ³ 27/07/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao	para o campo Descricao da Fase do Processo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RE0FaseDsX3Relacao(cAlias)
    
Local cFase 	:=	space(30)
Local cFaseCd 	:=	space(06)

Default cAlias	:=	Alias()

cFaseCd	:=	(cAlias)+"->"+(cAlias)->(cAlias)+"_FASECD"
	
	IF !Empty(RE0->RE0_FASECD)                       
		IF ( INCLUI ) 
	 		cFase	:= ""
	  	Else          
	  		IF val(&(cFaseCd)) == 0
				cFase	:=	""
	   		Else
	     		cFase	:=	IIF	(lPropri, ;
	    			FDESC( "RE5", "SREF" + &(cFaseCd), "RE5_DESCR" ), ;
	    	  		FDESC( "RE5",  "REF " + &(cFaseCd), "RE5_DESCR" ))
			EndIf
		EndIf    
	EndIf  
Return (cFase)
	



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehPerNreRelacao	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 21/09/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao da Sigla Reg.Classe do Perito   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehPerNreRelacao(  )
             
Local lRelacao	:=	space(15)

IF	!(	INCLUI	)	.AND.	;
	 (	!EMPTY(REH->REH_PERITO)	.AND.	;
		!EMPTY(REH->REH_PERSGL)	)
		lRelacao := FDesc("REU",(REH->REH_PERITO+REH->REH_PERSGL),"REU_NUMREG")
EndIF

Return lRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0ReclRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 11/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao do Reclamante no Processo        			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0ReclRel()
             
Local cRelacao	:=	space(06)

IF !(INCLUI)
	IF RE0->RE0_TPACAO == "1" 
		IF Empty(RE0->RE0_RECLAM)
			IF Len(oGetPleitos:aCols) > 0
				cRelacao := fDesc("REL",RE0->RE0_NUM,"REL_RECLAM",,,7)
			EndIF
		Else
			cRelacao := RE0->RE0_RECLAM
		EndIF
	Else
		cRelacao := "VARIOS"
	EndIf  
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0ReclamValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 24/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Reclamante no Processo							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0ReclamValid( )
             
Local lValid		:= .T.  
Local cTipoAcao		:= M->RE0_TPACAO    
Local cReclam		:= M->RE0_RECLAM 
Local nLenPleitos	:= Len(oGetPleitos:aCols)
Local nPosCod 		:= GdFieldPos("REL_CODPLT",oGetPleitos:aHeader)
Local nPosReclam	:= GdFieldPos("REL_RECLAM",oGetPleitos:aHeader)
Local aColsPleitos	:= oGetPleitos:aCols   
Local nx			:= 0

IF Empty(cReclam)
	Aviso( STR0002, STR0010, { "OK" } )		// "Atencao!"###"Codigo do Reclamante Invalido ou Nao Informado. Informe codigo valido."
	Return .F.
EndIF

IF ( cTipoAcao == "1" )
	IF !(RD0->(DBSEEK(xFilial("RD0")+cReclam )))
		Aviso( STR0002, STR0010, { "OK" } )		// "Atencao!"###"Codigo do Reclamante Invalido ou Nao Informado. Informe codigo valido."
		Return .F.
	EndIF
	IF ( cReclam == "VARIOS" )
		Aviso( STR0002, STR0010, { "OK" } )		// "Atencao!"###"Codigo do Reclamante Invalido ou Nao Informado. Informe codigo valido."
		lValid	:= .F.
	ElseIF nLenPleitos > 0
		For nx:=1 To nLenPleitos
			IF 	aColsPleitos[n][nPosReclam] <> cReclam .And. ; // Se existe algum Pleito com Reclamante # Processo
				!Empty(aColsPleitos[n][nPosReclam])		.And. ;	// Se o Reclamante do Pleito não está em Branco
				!Empty(aColsPleitos[n][nPosCod])				// Se o Codigo do Pleito tambem não está em branco.
				Aviso( STR0002, STR0006, { "OK" } )		// "Atencao!"###"Alteracao de Reclamante em Processo em Andamento. Coloque Processo como 2-Plurimo para acertar os Reclamantes nos Pleitos, depois retorne a ação 1-Singular."
				lValid	:= .F.
				Exit
			EndIF
			IF !aColsPleitos[n,Len(aColsPLeitos[n])]      // Se nao esta Deletado
				IF aColsPLeitos[n][nPosCod] == aColsPLeitos[nx][nPosCod] .And.;
					!aColsPleitos[nx][Len(aColsPleitos[nx])] .And.	n # nx 
						Aviso( STR0002, STR0004, { "OK" } )		// "Atencao!"###"Ha Reclamantes Plurimos Cadastrados. Acerte Reclamantes nos Pleitos."
						lValid	:= .F.
						Exit
				EndIf	
			EndIF
		Next nx		
	EndIF
EndIF
         
Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0TpAcaoValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 24/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Tipo da Acao no Processo		 	 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0TpAcaoValid( )
             
Local lValid		:= .T.  
Local cTipoAcao		:= M->RE0_TPACAO    
Local nLenPleitos	:= Len(oGetPleitos:aCols)
Local nPosReclam	:= GdFieldPos("REL_RECLAM",oGetPleitos:aHeader)
Local aColsPleitos	:= oGetPleitos:aCols   
Local nx			:= 0  
Local ny			:= 0

IF !(lValid := Pertence("123"))
	Break
EndIF

IF ( cTipoAcao == "1" ) .AND. nLenPleitos > 0
	For ny:=1 To nLenPleitos
		For nx:=1 To nLenPleitos
			IF !aColsPleitos[ny,Len(aColsPLeitos[ny])]      // Se nao esta Deletado
				IF aColsPLeitos[ny][nPosReclam] # aColsPLeitos[nx][nPosReclam] .And.;
					!aColsPleitos[nx][Len(aColsPleitos[nx])] .And.	ny # nx 
						Aviso( STR0002, STR0005, { "OK" } )		// "Atencao!"###"Ha Reclamantes Plurimos Cadastrados. Acerte Reclamantes nos Pleitos antes de Alterar Tipo da Acao."
						lValid	:= .F.   
						ny		:= nLenPleitos + 1
						Exit
				EndIf	
			EndIF
		Next nx		
	Next ny
Else
	M->RE0_RECLAM := "VARIOS"
	M->RE0_RECNOM := "VARIOS"
EndIF

Return ( lValid )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehDtPeriValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 04/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Data de Realizacao da Pericia								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehDtPeriValid(  )
             
lValid		:=	.T.
cTipo		:= GdFieldGet("REH_TIPO")
cProcesso	:= M->RE0_NUM
cPleito		:= GdFieldGet("REL_CODPLT",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
dDtPericia	:= M->REH_DTPERI
                       
IF Empty(dDtPericia)
	lValid	:= 	.F.
Else
	IF !EMPTY(cTipo)
		IF REH->(DBSeek(xFilial("REH")+cProcesso+cPleito+DTOS(dDtPericia)+cTipo))
			Aviso( STR0002, STR0007, { "OK" } )		// "Atencao!"###"Tipo de Pericia Invalida, ou Pericia ja cadastrada. Favor informar tipo correto."
			lValid	:=	.F.
		EndIF
	EndIF	
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehTipoValid		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 05/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Tipo da Pericia											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehTipoValid(  )
             
Local	lValid		:=	.T.
Local	cProcesso	:= M->RE0_NUM
Local	cPleito		:= GdFieldGet("REL_CODPLT",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
Local	dDtPericia	:= GdFieldGet("REH_DTPERI",oGetPericias:nAt,,oGetPericias:aHeader,oGetPericias:aCols)
Local	cTipo		:= GdFieldGet("REH_TIPO"  ,oGetPericias:nAt,,oGetPericias:aHeader,oGetPericias:aCols)
Local	cCateg		:= IIF	(lPropri, "SREH",	"REH ")

cTipo	:= IF(Empty(cTipo),M->REH_TIPO,cTipo)

IF Empty(cTipo)
	Aviso( STR0002, STR0007, { "OK" } )		// "Atencao!"###"Tipo de Pericia Invalida, ou Pericia ja cadastrada. Favor informar tipo correto."
	lValid	:=	.F.
ElseIF	!(RE5->(DBSeek(xFilial("RE5")+cCateg+M->REH_TIPO)))	.OR.	; 
	 	!EXISTCHAV("REH",cProcesso+cPleito+DtoS(dDtPericia)+M->REH_TIPO)
		Aviso( STR0002, STR0007, { "OK" } )		// "Atencao!"###"Tipo de Pericia Invalida, ou Pericia ja cadastrada. Favor informar tipo correto."
		lValid	:=	.F.
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RemTipoValid		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 05/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Tipo do Recurso											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RemTipoValid(  )
          
Local	lValid		:=	.T.
Local	cProcesso	:= M->RE0_NUM
Local	dDtRecurso	:= GdFieldGet("REM_DATA")
Local	cCateg		:= IIF	(lPropri, "SREM",	"REM ")
    
IF Empty(M->REM_TIPO)
	lValid	:=	.F.
ElseIF	!(RE5->(DBSeek(xFilial("RE5")+cCateg+M->REM_TIPO)))	.OR.	; 
 	!EXISTCHAV("REM",cProcesso+DtoS(dDtRecurso)+M->REM_TIPO)
	lValid	:=	.F.
EndIF
IF !lValid
	Aviso( STR0002, STR0023, { "OK" } )		// "Atencao!"###"Tipo de Recurso Invalido. Favor informar tipo correto."
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelVPgDesRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 16/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao da Descricao Verba de Pagamento do Pleito	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelVPgDesRel()

Local cVerba	:=	space(03)
Local cVerDesc	:=	space(20)

IF !(Empty(REL->REL_VERPGT))
	cVerba		:= REL->REL_VERPGT
Else
	cVerba		:= M->REL_VERPGT
EndIF

cVerDesc :=	IIf (Empty(cVerba),space(20),fDesc("SRV", cVerba, "RV_DESC"))
                     
Return cVerDesc


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelPrDescRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 16/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao da Descricao Prognostico do Pleito	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelPrDescRel()

Local 	cRelacao	:=	space(30)               
Local	cCateg		:= 	IIF	(lPropri, "SRE0","RE0")

IF !(INCLUI) .AND. !Empty(REL->REL_PROGN)
	IF (RE5->(DBSEEK(xFilial("RE5")+cCateg+REL->REL_PROGN )))
		cRelacao	:=	RE5->RE5_DESCR
	EndIF
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelResDesRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 16/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao da Descricao do Resultado do Pleito	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelResDesRel()

Local 	cRelacao	:=	space(30)
Local	cCateg		:= 	IIF	(lPropri, "SRSP","RSP")

IF !(INCLUI) .AND. !Empty(REL->REL_RESULT)
	IF (RE5->(DBSEEK(xFilial("RE5")+cCateg+REL->REL_RESULT )))
		cRelacao	:=	RE5->RE5_DESCR
	EndIF
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelPerFimValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 17/08/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Per. Final do Pleito do Processo							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelPerFimValid(  )
             
lValid	:=	.T.
dPerini	:=	GdFieldGet("REL_PERINI",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
dPerfim :=	M->REL_PERFIM

IF ( !EMPTY ( dPerini ) )
	IF EMPTY ( dPerfim ) .OR. ( dPerfim < dPerini )
		Aviso(STR0002, STR0003, { "OK" } ) // "Atencao!"###"Verifique os campos Data de Periodo do Pleito."
		lValid := .F.  
	EndIF  
Else
	IF !EMPTY ( dPerfim )    
		Aviso(STR0002, STR0003, { "OK" } ) // "Atencao!"###"Verifique os campos Data de Periodo do Pleito."
		lValid := .F.  
	EndIF  
EndIF

Return lValid



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelPerIniValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 16/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Per. Inicial do Pleito do Processo						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelPerIniValid(  )
             
lValid	:=	.T.
dPerfim	:=	GdFieldGet("REL_PERFIM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
dPerini :=	M->REL_PERINI

IF ( !EMPTY ( dPerfim ) )
	IF EMPTY ( dPerini ) .OR. ( dPerfim < dPerini )
		Aviso(STR0002, STR0003, { "OK" } ) // "Atencao!"###"Verifique os campos Data de Periodo do Pleito."
		lValid := .F.  
	EndIF     
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0CodForValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Fornecedor	 	 	 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0CodForValid(  )

Local lValid	:=	.T.
Local cCodFor	:=  M->RE0_CODFOR
Local cLojFor	:= 	M->RE0_LOJFOR
Local cChave	:=  cCodFor + cLojFor

IF ( !EMPTY ( cCodFor ) ) .AND. ( !EMPTY ( cLojFor ) )
	lValid	:=	SA2->(DBSeek(xFilial("SA2")+cChave))
ElseIF !(EMPTY(cCodFor))
	lValid	:=	SA2->(DBSeek(xFilial("SA2")+cCodFor))
EndIF                                                 
IF !lValid
	Aviso(STR0002, STR0011, { "OK" } ) // "Atencao!"###"Codigo de Fornecedor Invalido. Informe codigo valido."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0LojForValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo da Loja do Fornecedor     							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0LojForValid(  )

lValid	:=	.T.
cCodFor	:=  M->RE0_CODFOR
cLojFor	:= 	M->RE0_LOJFOR
cChave	:=  cCodFor + cLojFor

IF ( !EMPTY ( cChave ) )
	lValid	:=	SA2->(DBSeek(xFilial("SA2")+cChave))
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0CodCliValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Cliente 	 	 	 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                      @
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0CodCliValid(  )

lValid	:=	.T.
cCodCli	:=  M->RE0_CODCLI
cLojCli	:= 	M->RE0_LOJA
cChave	:=  cCodCli + cLojCli

IF ( !EMPTY ( cCodCli ) ) .AND. ( !EMPTY ( cLojCli ) )
	lValid	:=	SA1->(DBSeek(xFilial("SA1")+cChave))
ElseIF !(EMPTY(cCodCli))
	lValid	:=	SA1->(DBSeek(xFilial("SA1")+cCodCli))
EndIF                                                 
IF !lValid
	Aviso(STR0002, STR0012, { "OK" } ) // "Atencao!"###"Codigo de Cliente Invalido. Informe codigo valido."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0LojCliValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo da Loja do Cliente      							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0LojCliValid(  )

lValid	:=	.T.
cCodCli	:=  M->RE0_CODCLI
cLojCli	:= 	M->RE0_LOJA
cChave	:=  cCodCli + cLojCli

IF ( !EMPTY ( cChave ) )
	lValid	:=	SA1->(DBSeek(xFilial("SA1")+cChave))
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelReclamRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 23/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao do Reclamante no Pleito	(Acao Plurima) 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelReclamRel()

Local cRelacao	:=	space(06)

IF (M->RE0_TPACAO) == "1"
	cRelacao	:=	M->RE0_RECLAM	
ElseIF !Empty(REL->REL_RECLAM)
	cRelacao	:=	REL->REL_RECLAM
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelRecNomRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 23/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao do Nome do Reclamante no Pleito	(Acao Plurima)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelRecNomRel()

Local cRecNom	:=	space(30)
Local cReclam	:=	space(06)

IF (M->RE0_TPACAO) == "1"
	cReclam	:=	M->RE0_RECLAM	
	cRecNom	:=	fDesc("RD0",cReclam,"RD0_NOME")
elseIF !(Inclui)
	cReclam :=	REL->REL_RECLAM
	cRecNom	:=	fDesc("RD0",cReclam,"RD0_NOME")
EndIF

Return ( cRecNom )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelFunAssRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 23/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inic. Padrao da Matricula do Reclamante no Pleito(Acao Plurima)	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelFunAssRel(lGatilho)

Local cRelacao	:=	space(06)      
Local cReclam	:=	space(06)
Default lGatilho	:= .T. 
                           
IF Type("oGetPleitos") == "O"  
	IF M->RE0_TPACAO=="1" .Or. lGatilho
		cReclam		:=	GdFieldGet("REL_RECLAM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
	EndIf
EndIF
         
IF (!EMPTY(cReclam)) .And. (M->RE0_TPACAO) <> "2" .And. Type("M->RE0_FUNASS") <> "U"
	cRelacao	:=	M->RE0_FUNASS	
Else 
	cRelacao 	:= 	space(06)
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelDesligRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 23/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Data de Desligamento do Reclamante no Pleito(Acao Plurima) 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelDesligRel()

Local dRelacao	:=	CtoD("  /  /  ")      
Local cCodRecl	:=	REL->REL_RECLAM
                     
IF (!EMPTY(cCodRecl))
	dRelacao	:=	EntGetInfo("SRA","RA_DEMISSA",cCodRecl)
ElseIF (M->RE0_TPACAO) <> "2" .And. Type("M->RE0_DESLIG") <> "U"
	dRelacao	:=	M->RE0_DESLIG 
EndIF

Return dRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelLimiteRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 23/11/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Data Limite para a Reclamacao no Pleito (Acao Plurima)	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelLimiteRel(lGatilho)

Local dRelacao	:=	CtoD("  /  /  ")      
Local dDeslig	:=	CtoD("  /  /  ")      
Local cReclam	:=	space(06) 
Local lObjeto	:=	If(oGetPleitos==Nil,.F.,.T.)   
Default lGatilho := .T.
                        
If lObjeto 
	IF M->RE0_TPACAO=="1" .Or. lGatilho
		cReclam	:=	GdFieldGet("REL_RECLAM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)	
	EndIF
Else
	cReclam	:=	REL->REL_RECLAM
EndIf
    
//dRelacao		:=	IF(Inclui,CtoD("  /  /  "),REL->REL_LIMITE)
                     
IF (!EMPTY(cReclam))
	dDeslig		:=	EntGetInfo("SRA","RA_DEMISSA",cReclam)
	dRelacao	:=	If(!Empty(dDeslig),YEARSUM(dDeslig,2),dDeslig)
ElseIF (M->RE0_TPACAO) <> "2"  
	dDeslig		:=	M->RE0_DESLIG
	dRelacao	:=	If(!Empty(dDeslig),YEARSUM(dDeslig,2),dDeslig)
EndIF

Return dRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelLimiteX7Regra	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 17/08/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta data de Limite para Processo a partir da Demissao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelLimiteX7Regra(  )

Local dLimite	:=	ctod("  /  /  ")  
Local cDemissa	:=	""
                                    
cDemissa		:=	dtoc(EntGetInfo ( "SRA" , "RA_DEMISSA" , M->REL_RECLAM ))

IF !(cDemissa == "  /  /  ")
	dLimite		:=	YEARSUM ( ctod(cDemissa) , 2 )
EndIF		

Return ( dLimite)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0X7RelRecl		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 02/12/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta Reclamamante do Pleito a partir do Processo			      ³±±
±±³          ³ somente quando acao for 1-Singular Individual 	 			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gatilhos       ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0X7RelRecl(  )

//Local dLimite	:=	ctod("  /  /  ")  
//Local cDemissa	:=	""
//                                    
//cDemissa		:=	dtoc(EntGetInfo ( "SRA" , "RA_DEMISSA" , M->REL_RECLAM ))
//
//IF !(cDemissa == "  /  /  ")
//	dLimite		:=	YEARSUM ( ctod(cDemissa) , 2 )
//EndIF		
//
Return ( )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RegContPatrimValid ³ Autor ³ Tania Bronzeri	   ³ Data ³ 18/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Bem do Ativo Imobilizado                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	       ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³	     	             	 	 	   	   	   	 	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RegContPatrimValid(  )

Local lValid	:=	.T.
Local cCodBem	:=	M->REG_CODIGO
Local cItem		:= 	GdFieldGet("REG_ITEM",oGetBens:nAt,,oGetBens:aHeader,oGetBens:aCols)
Local cChave	:=  cCodBem + cItem

IF ( !EMPTY ( cCodBem ) ) .And. ( !EMPTY ( cITem ) )
	lValid	:=	SN1->(DBSeek(xFilial("SN1")+cChave))
EndIF 
IF lValid .And. !Empty(cCodBem)
	lValid	:=	SN1->(DBSeek(xFilial("SN1")+cCodBem))	
EndIF
IF !lValid
	Aviso(STR0002, STR0022, { "OK" } ) // "Atencao!"###"Codigo / Item de Ativo Invalido. Informe codigo/item validos."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RegItemPatrimValid ³ Autor ³ Tania Bronzeri	  ³ Data ³ 18/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Item do Ativo Imobilizado      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RegItemPatrimValid(  )

Local lValid	:=	.F.
Local cCodBem	:=	GdFieldGet("REG_CODIGO",oGetBens:nAt,,oGetBens:aHeader,oGetBens:aCols)
Local cItem		:= 	M->REG_ITEM
Local cChave	:=	cCodBem + cItem

IF ( !EMPTY ( cChave ) .And. !EMPTY ( cCodBem ) ) 
	lValid	:=	SN1->(DBSeek(xFilial("SN1")+cChave))  
EndIF                                                  
IF !lValid
	Aviso(STR0002, STR0022, { "OK" } ) // "Atencao!"###"Codigo / Item de Ativo Invalido. Informe codigo/item validos."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelCodigoInit	  ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa Código do Pleito por Processo      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelCodigoInit()
Local aArea			:=	GetArea()
Local cRelCodigo    :=	""  
Local nRelNextRecno	:= 	0   
Local nRelRecno		:=	0
Local nOrder		:= 	1
Local cProcesso		:=	M->RE0_NUM 
Local cPleito		:= 	"000001"	//	GdFieldGet( "REL_CODPLT" )  
Local cNewProcesso	:=	""
Local cNewPleito	:=	"000000"
Local cSeekRel		:=	xFilial( "REL" ) + cProcesso + cPleito
Local lProximo		:=	.F.

//RelGetCodigo( @cRelCodigo , .F. , .T. )
Begin Sequence

	dbSelectArea("REL")
	dbSetOrder(1)          
	REL->(DbGoTop())
	IF (REL->(DbSeek (cSeekRel)))
		cNewProcesso	:=	REL->REL_PRONUM
            
		While REL->(!Eof())            
	       
			IF cNewProcesso >	cProcesso
				cNewProcesso	:=	cProcesso
				Exit	
			EndIF                       
			lProximo	:=	GetNextRecno( "REL" , @nRelNextRecno , @nRelRecno , nOrder )
			IF !lProximo
				Exit
			EndIF
			cNewProcesso	:=	REL->REL_PRONUM
			cNewPleito		:=	IIF(cNewProcesso <= cProcesso , REL->REL_CODPLT , Soma1( cNewPleito , 6 , .T. ))
 
	 	End While
	Else
		cNewProcesso	:=	cProcesso
		cNewPleito		:=	cPleito	
	EndIF	                    
	RestArea( aArea	)

End Sequence

cRelCodigo	:=	cNewPleito

Return( cRelCodigo )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelGetCodigo		  ³ Autor ³ Tania Bronzeri	  ³ Data ³ 19/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa Código Válido para Pleito por Processo       	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelGetCodigo( cRelCodigo , lExistChav , lShowHelp )

Local	cAlias		:= "REL"
Local	cFldNumExc	:= "REL_CODPLT"    
Local	cAlsNumExc	:= ""
Local	bGetNumExc	:= { || GetSx8Num( cAlias , cFldNumExc , cAlsNumExc , 1 ) }

Return(;
			GetNrExclOk(	@cRelCodigo 		   				,;
							cAlias								,;
							cFldNumExc							,;
							"REL_FILIAL+REL_PRONUM+REL_CODPLT"	,;
							bGetNumExc							,;
							lExistChav							,;
							lShowHelp	,	,	,	.T.			 ;
						);
		)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelTpDescRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 27/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Descricao do Tipo do Pleito (X3_Relacao)					 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelTpDescRel()

Local cRelacao	:=	space(30)  
Local cTpPleito	:=	REL->REL_TPPLT   
Local cCateg	:= 	IIF	(lPropri, "SREL","REL ")

If ISINCALLSTACK("APTA100")         
	cTpPleito	:=	REL_TPPLT
Endif

IF (!EMPTY(cTpPleito))
	cRelacao	:=	fDesc("RE5",cCateg+cTpPleito,"RE5_DESCR")
EndIF

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ReoTipoOcorValid   ³ Autor ³ Tania Bronzeri	  ³ Data ³ 07/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Tipo da Ocorrencia                       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ReoTipoOcorValid( )

Local lValid	:=	.F.  
Local lAchou	:=	.F.
Local cTipo		:=	M->REO_TIPO 
Local cProc		:=	M->RE0_NUM 
Local dData		:=	GdFieldGet("REO_DATA",oGetOcorrencias:nAt,,oGetOcorrencias:aHeader,oGetOcorrencias:aCols)
Local cChave	:=	cProc+DtoC(dData)+cTipo
Local cCateg	:= 	IIF	(lPropri, "SREO","REO ")

IF ( !EMPTY ( cTipo ) )
	DbSelectArea("RE5")
	DbSetOrder(1)
	DbGotop()
	lValid	:=	RE5->(DBSeek(xFilial("RE5")+cCateg+cTipo))
	IF lValid
		IF ( !EMPTY ( cChave ) )
			lAchou	:=	REO->(DBSeek(xFilial("REO")+cChave))
		EndIF
	Else
		Aviso(STR0002, STR0032, { "OK" } ) // "Atencao!"###"Tipo de Ocorrencia Invalida. Informe tipo valido."
	EndIf
EndIf         

If lValid
	lValid	:=	IIF(lAchou,.F.,.T.)
EndIf

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelCCRel			 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 25/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador do Centro de Custo a partir do SRA	 	 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelCCRel(lGatilho)

Local cRelacao		:=	space(09)  
Local cFuncPleito	:=	IIF(!Empty(M->REL_FUNASS),M->REL_FUNASS,REL->REL_FUNASS)
Local cRelReclam	:=	space(06)
Local lObjeto		:=	If(oGetPleitos==Nil,.F.,.T.)   
Default lGatilho	:= .T.
                        
If lObjeto 
	IF M->RE0_TPACAO=="1" .Or. lGatilho
		cRelReclam	:=	GdFieldGet("REL_RECLAM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)	
	EndIF
Else
	cRelReclam	:=	REL->REL_RECLAM
EndIf
                                                    
IF (!EMPTY(cFuncPleito))
	cRelacao	:=	fDesc("SRA",cFuncPleito,"RA_CC")
EndIF
IF Empty(cRelacao) .And. (!Empty(cRelReclam))
	cRelacao	:=	fDesc("RD0",cRelReclam,"RD0_CC")
EndIF            

Return cRelacao


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelFuNomeRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 28/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Nome do Funcionario associado ao Reclamante                		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelFuNomeRel()

Local cRecNom	:=	space(30)
Local cReclam	:=	space(06)	
                     
IF (Empty(REL->REL_RECLAM))
	cReclam	:=	M->REL_RECLAM
Else
	cReclam :=	REL->REL_RECLAM
EndIF

cRecNom	:=	EntGetInfo("SRA","RA_NOME",cReclam)

Return cRecNom

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RE0PstPrtValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 21/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Posto de Protocolo do Processo	 	 	 	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RE0PstPrtValid(  )

Local lValid	:=	.F.
Local cPstPrt	:=  M->RE0_PSTPRT

IF ( !EMPTY ( cPstPrt ) )
	lValid	:=	REE->(DBSeek(xFilial("REE")+cPstPrt))
EndIF                        
IF lValid == .F.
	Aviso( STR0002, STR0013, { "OK" } )		// "Atencao!"###"Codigo do Posto de Protocolo Invalido. Informe codigo valido."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re4CodAdvX7Regra  ³ Autor ³ Tania Bronzeri	  ³ Data ³ 21/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta Descricao do Reg. Classe a partir do cod. advogado        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³	Pasta Advogados 	 	 	 	 		 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re4CodAdvX7Regra(  )

Local cDsReg	:= ""

IF __LANGUAGE == "SPANISH"
	cDsReg 	:= FDesc("RE8","ADV","RE8_DSCSPA")
ELSEIF __LANGUAGE == "ENGLISH"               
	cDsReg	:= FDesc("RE8","ADV","RE8_DSCENG")
ELSE                                          
	cDsReg	:= FDesc("RE8","ADV","RE8_DESCR")
ENDIF

Return ( cDsReg )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ReuSiglaX7Regra	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 21/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta Descricao do Reg. Classe a partir do cod. pessoa          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ReuSiglaX7Regra(  )

Local cDsReg	:= ""      
Local cSigla	:= M->REU_SIGLA
                            
IF !Empty(cSigla)
	IF __LANGUAGE == "SPANISH"
		cDsReg 	:= FDesc("RE8",cSigla,"RE8_DSCSPA",,,2)
	ELSEIF __LANGUAGE == "ENGLISH"               
		cDsReg	:= FDesc("RE8",cSigla,"RE8_DSCENG",,,2)
	ELSE                                          
		cDsReg	:= FDesc("RE8",cSigla,"RE8_DESCR",,,2)
	ENDIF
ENDIF

Return ( cDsReg )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re8Xb4Descricao   ³ Autor ³ Tania Bronzeri	  ³ Data ³ 22/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta Coluna Descricao na Consulta Padrao RE8, conf. idioma.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SXB            ³	Consultas Padroes RE8 e RE801    		 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re8Xb4Descricao(  )

Local cDescr	:= ""

IF __LANGUAGE == "SPANISH"
	cDescr 	:= RE8->RE8_DSCSPA
ELSEIF __LANGUAGE == "ENGLISH"               
	cDescr	:= RE8->RE8_DSCENG
ELSE                                          
	cDescr	:= RE8->RE8_DESCR
ENDIF

Return ( cDescr )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RekXb4Descricao   ³ Autor ³ Tania Bronzeri	  ³ Data ³ 22/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta Coluna Descricao na Consulta Padrao REK, conf. idioma.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SXB            ³	Consultas Padroes REK            		 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RekXb4Descricao(  )

Local cDescr	:= ""

IF __LANGUAGE == "SPANISH"
	cDescr 	:= REK->REK_DSCSPA
ELSEIF __LANGUAGE == "ENGLISH"               
	cDescr	:= REK->REK_DSCENG
ELSE                                          
	cDescr	:= REK->REK_DESCR
ENDIF

Return ( cDescr )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehTpDescRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 28/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrão da Descricao do Tipo de Pericia            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehTpDescRel()

Local cRehTipo		:=	REH->REH_TIPO
Local cRehTpDesc	:=	space(30)	
Local cCateg		:= 	IIF	(lPropri, "SREH","REH")
                     
IF !(Empty(cRehTipo))
	cRehTpDesc :=	fDesc("RE5",cCateg+cRehTipo,"RE5_DESCR")
EndIF

Return cRehTpDesc


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehPeriNoRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 28/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrão do Nome do Perito 	 	 	 	            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehPeriNoRel()

Local cRehPerito	:=	REH->REH_PERITO
Local cRehPeriNo	:=	space(30)	
                     
IF !(Empty(cRehPerito))
	cRehPeriNo :=	fDesc("RD0",REH->REH_PERITO,"RD0_NOME")
EndIF

Return cRehPeriNo


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehPeritoValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 28/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Perito											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehPeritoValid(  )
             
lValid		:=	.T.
cProcesso	:= M->RE0_NUM
cPleito		:= GdFieldGet("REL_CODPLT",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
cPerito		:= GdFieldGet("REH_PERITO")

IF !Empty(M->REH_PERITO)
	IF	!(RD0->(DBSeek(xFilial("RD0")+M->REH_PERITO)))	
		Aviso( STR0002, STR0008, { "OK" } )		// "Atencao!"###"Codigo de Perito Invalido. Informe codigo valido."
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re4CodAdvValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 30/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Advogado 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 	 		  ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re4CodAdvValid(  )
             
lValid		:=	.T.
cAdvogado	:= M->RE4_CODADV

IF !Empty(cAdvogado)
	IF	!(FDESC("RD0",M->RE4_CODADV,"RD0_IDENT")=="ADV")
		Aviso( STR0002, STR0009, { "OK" } )		// "Atencao!"###"Codigo do Advogado Invalido. Informe codigo valido."
		lValid	:=	.F.  
	EndIF
ELSE
	Aviso( STR0002, STR0009, { "OK" } )		// "Atencao!"###"Codigo do Advogado Invalido. Informe codigo valido."
	lValid	:= .F.
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ AptxFunRd0Vis	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 30/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona Tabela RD0 para consulta de Pessoas no Processo.	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SXB            ³	Consulta Padrao RD0APT	 	    		 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AptxFunRd0Vis(  )
Apda020Vis("RD0",Recno())
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelReclamValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 31/03/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Reclamante 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 - Valid	  ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelReclamValid(  )
             
Local lValid		:=	.T.
Local cReclamante	:= M->REL_RECLAM

IF Empty(cReclamante) .Or. !(RD0->(DBSeek(xFilial("RD0")+cReclamante)))	
	Aviso( STR0002, STR0010, { "OK" } )		// "Atencao!"###"Codigo do Reclamante Invalido. Informe codigo valido."
	lValid	:=	.F.  
EndIF

Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0PstDesRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 12/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao da Descricao do Posto de Protocolo		    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0PstDesRel()

Local cRe0PstPrt	:=	M->RE0_PSTPRT
Local cRe0PstDes	:=	""	
                     
IF !(Empty(cRe0PstPrt))
	cRe0PstDes :=	fDesc("REE",cRe0PstPrt,"REE_NOME")
EndIF

Return cRe0PstDes


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelParadValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 13/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Paradigma 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 - Valid	  ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelParadValid( cParadigma )
             
Local lValid		:=	.T.
Default cParadigma	:=	""

IF !Empty(cParadigma) .And. !(RD0->(DBSeek(xFilial("RD0")+cParadigma)))	
	Aviso( STR0002, STR0014, { "OK" } )		// "Atencao!"###"Codigo do Paradigma Invalido. Informe codigo valido."
	lValid	:=	.F.  
EndIF

Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ResJulgamValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 14/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Data do Julgamento 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 - Valid	  ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ResJulgamValid()
             
Local lValid	:=	.T.
Local dJulgam	:=	M->RES_JULGAM
Local cProc		:=	M->RE0_NUM

IF !Empty(dJulgam) .And. (RES->(DBSeek(xFilial("RES")+cProc+DtoS(dJulgam))))	
	Aviso( STR0002, STR0015, { "OK" } )		// "Atencao!"###"Sentenca ja cadastrada. Informe data correta."
	lValid	:=	.F.  
EndIF

Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehAssTecValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 14/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Assistente Tecnico								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3Valid        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehAssTecValid(  )
             
lValid		:=	.T.
cProcesso	:= M->RE0_NUM
cPleito		:= GdFieldGet("REL_CODPLT",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
cPerito		:= M->REH_PERITO
cAssTec		:= M->REH_ASSTEC

IF !Empty(cAssTec)
	IF	!(RD0->(DBSeek(xFilial("RD0")+cAssTec))) .OR. (cPerito	 == cAssTec)
		Aviso( STR0002, STR0016, { "OK" } )		// "Atencao!"###"Codigo de Assistente Tecnico Invalido. Informe codigo valido."
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³APTXFUN   ºAutor  ³Microsiga           º Data ³  04/15/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ReaPrepValid( cPreposto )
Local lRet := .T.

If RD0->( ! dbSeek(xFilial("RD0")+cPreposto ))
	Aviso( STR0002, STR0017, { "OK" } )		// "Atencao!"###"Codigo do Preposto Invalido. Informe codigo valido."
    lRet := .F.
Endif    

Return( lRet )      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTXFUN   ºAutor  ³Microsiga           º Data ³  04/15/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Re4DtAfasValid(dAfast)       
Local lRet 		:= .T.          
Local dDataIng	:= ctod("")

If M->RE4_DTINGR # NIL
	dDataIng	:= M->RE4_DTINGR
Else
	dDataIng	:= GdFieldGet("RE4_DTINGR",oGetAdvogados:nAt,,oGetAdvogados:aHeader,oGetAdvogados:aCols)
EndIf

If (M->RE4_DTAFAS < dDataIng)
	Aviso( STR0002, STR0018, { "OK" } )		// "Atencao!"###"A data de afastamento nao pode ser menor que a data de inicio."
	lRet	 :=  .F.
EndIf	

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTSX3    ºAutor  ³Tania Bronzeri      º Data ³ 15/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function APTSX3()
Local aArea		:= GetArea()
Local nTamSe2	:= TamSx3("E2_PARCELA")[1]   
Local cValid	:= ""    
Local aCpos		:= {}               
Local lUsado	:= .F.
Local lReserv	:= .F. 
Local cUsado	:= ""
Local cReserv	:= ""
Local nX		:= 0

SX3->( dbSetOrder(2)) 

If SX3->( dbSeek("RC1_PARC") )
	If  !( Alltrim(SX3->X3_PICTURE) == replicate("!",nTamSe2)) 
		Reclock( "SX3", .F.)
		X3_PICTURE	:= replicate("!",nTamSe2)
		MsUnlock()
	Endif
	If AllTrim(SX3->X3_WHEN) # "Rc1Sx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "Rc1Sx3When()"
		MsUnlock()
	EndIf
EndIf

If SX3->( dbSeek("RC1_FILTIT") )
	If SX3->X3_VALID # "EMPTY(M->RC1_FILTIT) .OR. EXISTCPO('SM0',cEmpAnt+M->RC1_FILTIT)"
		Reclock( "SX3", .F.)
		SX3->X3_VALID	:= "EMPTY(M->RC1_FILTIT) .OR. EXISTCPO('SM0',cEmpAnt+M->RC1_FILTIT)"
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("RC1_FORNEC") )
	If SX3->X3_F3 # "FOR"
		Reclock( "SX3", .F.)
		SX3->X3_F3	:= "FOR"	
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("RC1_NUMTIT") )
	If SX3->X3_RELACAO # "Rc1TitIni()"
		RecLock("SX3",.F.)
		SX3->X3_RELACAO := "Rc1TitIni()"
		MsUnlock()	
	EndIf
	If AllTrim(SX3->X3_WHEN) # "Rc1Sx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "Rc1Sx3When()"
		MsUnlock()
	EndIf
EndIf  

If SX3->( dbSeek("RC1_PREFIX") )
	If AllTrim(SX3->X3_WHEN) # "Rc1Sx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "Rc1Sx3When()"
		MsUnlock()
	EndIf
EndIf

IF SX3->( dbSeek("RE0_VARA") )
	IF AllTrim(SX3->X3_VALID) # "Re0VaraValid()"
		Reclock( "SX3", .F. )
		X3_VALID	:= "Re0VaraValid()"	
		MsUnlock()
	EndIf
EndIf

IF SX3->( dbSeek("RE0_DTPROC") )
	IF AllTrim(SX3->X3_VALID) # "Re0DtValid()"
		Reclock( "SX3", .F. )
		X3_VALID	:= "Re0DtValid()"	
		MsUnlock()
	EndIf
EndIf    

IF SX3->( dbSeek("RES_JULGAM") )
	IF AllTrim(SX3->X3_VALID) # "ReSDtValid()"
		Reclock( "SX3", .F. )
		X3_VALID	:= "ReSDtValid()"	
		MsUnlock()
	EndIf
EndIf    

IF SX3->( dbSeek("REM_DATA") )
	IF AllTrim(SX3->X3_VALID) # "ReSDtValid()"
		Reclock( "SX3", .F. )
		X3_VALID	:= "ReSDtValid()"	
		MsUnlock()
	EndIf
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera campo para permitir alteracao via Configurador.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SX3->( dbSeek("RE0_CONOME") )
	aAdd( aCpos, "RE0_VLPGCO"  )
	aAdd( aCpos, SX3->X3_USADO )
	aAdd( aCpos, SX3->X3_RESERV)
	cUsado	:= aCpos[2]
	cReserv	:= aCpos[3]

	IF SX3->( dbSeek( aCpos[1] ) )
		lUsado  := (!Empty( aCpos[2] ) .And. aCpos[2] # SX3->X3_USADO )
		lReserv := (!Empty( aCpos[3] ) .And. aCpos[3] # SX3->X3_RESERV)
		If ( lUsado .Or. lReserv ) .And. !SX3->( Eof() )
			RecLock("SX3",.F.)
			If lUsado
				SX3->X3_USADO  := aCpos[2]
			EndIf
			If lReserv
				SX3->X3_RESERV := aCpos[3]
			EndIf
			MsUnLock()
		EndIf
		IF SX3->X3_TIPO # "N"
			Aviso( OemToAnsi(STR0002), OemToAnsi(STR0030) + SX3->X3_TITULO + OemToAnsi(STR0031), { "OK" } )		
			// "Atencao!"###"Ha uma inconsistencia no campo"###V.Rsc.Pg.Cor.###"Favor proceder acerto conforme Boletim Tecnico."
		EndIf
	EndIf

	aCpos	:= {}
	aAdd( aCpos, "RE0_DESLIG" )
	aAdd( aCpos, "RE0_LIMITE" )
	aAdd( aCpos, "RE0_CC"     )
	aAdd( aCpos, "RE0_FASECD" )
	aAdd( aCpos, "RE0_FASEDS" )
	aAdd( aCpos, "RE0_N1INST" )
	aAdd( aCpos, "RE0_N2INST" )
	aAdd( aCpos, "RE0_NSUPTR" )
	aAdd( aCpos, "RE0_NCONS"  )
	aAdd( aCpos, "RE0_COMAR"  ) 
	aAdd( aCpos, "RE0_FASE"   )
	aAdd( aCpos, "RE0_VLRPGT" )
	aAdd( aCpos, "REM_FASECD" )
	aAdd( aCpos, "REM_FASEDS" )
	                
	For nX := 1 To Len( aCpos )
		IF SX3->( dbSeek( aCpos[nX] ) )
			If aCpos[nX] == "RE0_FASEDS"
				If AllTrim(SX3->X3_RELACAO) # 'RE0FaseDsX3Relacao("RE0")'
				  	RecLock("SX3",.F.)
					SX3->X3_RELACAO	:= 'RE0FaseDsX3Relacao("RE0")'
				  	MsUnlock()
			   	EndIf
				If AllTrim(SX3->X3_INIBRW) # ""
					RecLock("SX3",.F.)
					SX3->X3_INIBRW	:= ""
					MsUnlock()
				EndIf
			ElseIf aCpos[nX] == "REM_FASECD"  
				If AllTrim(SX3->X3_VALID) # 'VAZIO() .or. AptFaseCdValid("REF ","REM_FASECD")'
					Reclock( "SX3", .F.)
					X3_VALID	:= 'VAZIO() .or. AptFaseCdValid("REF ","REM_FASECD")'
					MsUnlock()
				EndIf
				If AllTrim(SX3->X3_F3) # "RE5FSE"
					Reclock( "SX3", .F.)
					X3_F3		:= "RE5FSE"
					MsUnlock()             
				EndIf
			ElseIf aCpos[nX] == "REM_FASEDS" 
				If AllTrim(SX3->X3_RELACAO) # 'RE0FaseDsX3Relacao("REM")'
					RecLock("SX3",.F.)
					SX3->X3_RELACAO	:= 'RE0FaseDsX3Relacao("REM")'
					MsUnlock()
				EndIf
			EndIf
			lUsado  := (!Empty( cUsado  ) .And. cUsado  # SX3->X3_USADO )
			lReserv := (!Empty( cReserv ) .And. cReserv # SX3->X3_RESERV)
			If ( lUsado .Or. lReserv ) .And. !SX3->( Eof() )
				RecLock("SX3",.F.)
				If lUsado
					SX3->X3_USADO  := cUsado
				EndIf
				If lReserv
					SX3->X3_RESERV := cReserv
				EndIf
				MsUnLock()
			EndIf
		EndIf
	Next nX
EndIf

IF SX3->( dbSeek("RE0_PRDESC") )
	cTabela	:=	PADR("RE0" , TamSx3("RE5_TABELA")[1])
	If AllTrim(SX3->X3_RELACAO) # 'IF(Inclui,"",fDesc("RE5","RE0 "+RE0->RE0_PROGN,"RE5_DESCR")) '
		Reclock ("SX3", .F.)
		X3_RELACAO := 'IF(Inclui,"",fDesc("RE5","RE0 "+RE0->RE0_PROGN,"RE5_DESCR")) ' 
		X3_INIBRW  := 'fDesc("RE5","'+cTabela+'"+M->RE0_PROGN,"RE5_DESCR")'   
		MsUnlock()
	EndIf
EndIf
		
If SX3->( dbSeek("RE4_DTAFAS") )
	If SX3->X3_VALID # "VAZIO() .OR. Re4DtAfasValid('M->RE4_DTAFAS')"
		Reclock( "SX3", .F.)
		X3_VALID	:= "VAZIO() .OR. Re4DtAfasValid('M->RE4_DTAFAS')"	
		MsUnlock()
	EndIf
EndIf 

If SX3->( dbSeek("RE4_CODADV") )
	If AllTrim(SX3->X3_WHEN) # "Re4Sx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "Re4Sx3When()"
		MsUnlock()
	EndIf
EndIf		
		
If SX3->( dbSeek("RE8_IDESCR") )
	If SX3->X3_BROWSE # "N"
		Reclock( "SX3", .F.)
		X3_BROWSE	:= "N"	
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("RE8_DESCR") )
	If SX3->X3_BROWSE # "N"
		Reclock( "SX3", .F.)
		X3_BROWSE	:= "N"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("RE9_TESCOD") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",RE9->RE9_TESCOD)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_WHEN) # "Empty(M->RE9_TESCOD)"
		Reclock ("SX3", .F.)
		X3_WHEN := "Empty(M->RE9_TESCOD)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("RE9_PARTE") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",RE9->RE9_PARTE)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("RE9_TESNOM") )
	IF !(AllTrim(SX3->X3_RELACAO) == 'IF(INCLUI,"",APTDESC("RD0","RE9->RE9_TESCOD","RD0_NOME"))')
		Reclock( "SX3", .F.)
		X3_RELACAO	:= 'IF(INCLUI,"",APTDESC("RD0","RE9->RE9_TESCOD","RD0_NOME"))'
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("RE9_OBS") )
	IF !(AllTrim(SX3->X3_RELACAO) == 'IF(!INCLUI,APTMEMO("RE9->RE9_COBS","RE6"),"")')
		Reclock( "SX3", .F.)
		X3_RELACAO	:= 'IF(!INCLUI,APTMEMO("RE9->RE9_COBS","RE6"),"")'
		MsUnlock()
	EndIf
EndIf	

If SX3->( dbSeek("REA_PRECOD") )
	If SX3->X3_VALID # "VAZIO() .or. ReaPrepValid( M->REA_PRECOD)"
		Reclock( "SX3", .F.)
		X3_VALID	:= "VAZIO() .or. ReaPrepValid( M->REA_PRECOD)"	
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REA_FASECD") )  
	IF lPropri
		cValid	:=	"VAZIO() .or. AptFaseCdValid('SREF','REA_FASECD')"
	Else
		cValid	:=	"VAZIO() .or. AptFaseCdValid('REF ','REA_FASECD')" 
	EndIF
	If SX3->X3_VALID # cValid
		Reclock( "SX3", .F.)
		X3_VALID	:= cValid	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REA_ADRTEC") )
	IF AllTrim(SX3->X3_VALID) # "Apt100_Adv( M->REA_ADRTEC )"
		Reclock( "SX3", .F.)
		X3_VALID	:= "Apt100_Adv( M->REA_ADRTEC )"	
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REA_FASEDS") )  
	If AllTrim(SX3->X3_RELACAO) # 'RE0FaseDsX3Relacao("REA")'
		RecLock("SX3",.F.)
		SX3->X3_RELACAO	:= 'RE0FaseDsX3Relacao("REA")'
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_INIBRW) # ""
		RecLock("SX3",.F.)
		SX3->X3_INIBRW	:= ""
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REA_DATA") )
	If AllTrim(SX3->X3_WHEN) # ""
		Reclock ("SX3", .F.)
		X3_WHEN := ""
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REG_CODIGO") )
	If AllTrim(SX3->X3_WHEN) # "RegSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "RegSx3When()"
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REG_ITEM") )
	If AllTrim(SX3->X3_WHEN) # "RegSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "RegSx3When()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_PRONUM") )
	cUsado := SX3->X3_USADO
	IF SX3->( dbSeek("REP_PRONUM") )
		IF SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			X3_USADO	:= cUsado	
			MsUnlock()
		EndIF
	EndIf
	IF SX3->( dbSeek("REP_DTSTCA") )
		IF SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			X3_USADO	:= cUsado	
			MsUnlock()
		EndIF
	EndIf
EndIf		            

IF SX3->( dbSeek("REH_TIPO") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",REH->REH_TIPO)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_WHEN) # "RehSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "RehSx3When()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_PERITO") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",REH->REH_PERITO)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_PERSGL") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",REH->REH_PERSGL)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
	IF AllTrim(SX3->X3_VALID) # "RehPerSglValid()"
		Reclock( "SX3", .F.)
		X3_VALID := "RehPerSglValid()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_ASSTEC") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",REH->REH_ASSTEC)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_RESULT") )
	IF AllTrim(SX3->X3_RELACAO) == 'IF(Inclui,"",REH->REH_RESULT)'
		Reclock( "SX3", .F.)
		X3_RELACAO	:= ""	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REH_DTPERI") )
	If AllTrim(SX3->X3_WHEN) # "RehSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "RehSx3When()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_VALPGT") )
	IF SX3->X3_WHEN # "RelValPgtWhen()"
		Reclock( "SX3", .F.)
		X3_WHEN	:= "RelValPgtWhen()"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_CODPLT") )
	IF SX3->X3_RELACAO # "RelCodPltRel()"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelCodPltRel()"	
		MsUnlock()
	EndIf
	IF SX3->X3_VISUAL # "V"
		Reclock( "SX3", .F.)
		X3_VISUAL	:= "V"	
		MsUnlock()
	EndIf
	IF SX3->X3_CONTEXT # "R"
		Reclock( "SX3", .F.)
		X3_CONTEXT	:= "R"	
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_WHEN) # "Empty(M->REL_CODPLT)"
		Reclock ("SX3", .F.)
		X3_WHEN := "Empty(M->REL_CODPLT)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_LIMITE") )
	IF AllTrim(SX3->X3_RELACAO) # "RelLimiteRel(.F.)"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelLimiteRel(.F.)"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_CODFUN") )
	IF AllTrim(SX3->X3_RELACAO) # "RelCodFunRel(.F.)"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelCodFunRel(.F.)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_DESFUN") )
	IF AllTrim(SX3->X3_RELACAO) # "RelDesFunRel(.F.)"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelDesFunRel(.F.)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_FUNASS") )
	IF AllTrim(SX3->X3_RELACAO) # "RelFunAssRel(.F.)"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelFunAssRel(.F.)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REL_CC") )
	IF AllTrim(SX3->X3_RELACAO) # "RelCcRel(.F.)"
		Reclock( "SX3", .F.)
		X3_RELACAO	:= "RelCcRel(.F.)"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REM_DATA") )
	If AllTrim(SX3->X3_WHEN) # ""
		Reclock ("SX3", .F.)
		X3_WHEN := ""
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REM_TIPO") )
	If AllTrim(SX3->X3_WHEN) # "RemSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "RemSx3When()"
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("REO_FASECD") )  
	IF lPropri
		cValid	:=	"VAZIO() .or. AptFaseCdValid('SREF','REO_FASECD')"
	Else
		cValid	:=	"VAZIO() .or. AptFaseCdValid('REF ','REO_FASECD')" 
	EndIF
	If SX3->X3_VALID # cValid
		Reclock( "SX3", .F.)
		X3_VALID	:= cValid	
		MsUnlock()
	EndIf
EndIf

If SX3->( dbSeek("REO_FASEDS") )  
	If AllTrim(SX3->X3_RELACAO) # 'RE0FaseDsX3Relacao("REO")'
		RecLock("SX3",.F.)
		SX3->X3_RELACAO	:= 'RE0FaseDsX3Relacao("REO")'
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REO_DATA") )
	If AllTrim(SX3->X3_WHEN) # "ReoSx3When()"
		Reclock ("SX3", .F.)
		X3_WHEN := "ReoSx3When()"
		MsUnlock()
	EndIf
EndIf  

IF SX3->( dbSeek("REO_TPDESC") )
	cTabela	:=	PADR("REO" , TamSx3("RE5_TABELA")[1])
	If AllTrim(SX3->X3_RELACAO) # 'IF(Inclui,"",fDesc("RE5","'+cTabela+'"+REO->REO_TIPO,"RE5_DESCR"))'
		Reclock ("SX3", .F.)
		X3_RELACAO := 'IF(Inclui,"",fDesc("RE5","'+cTabela+'"+REO->REO_TIPO,"RE5_DESCR"))' 
		X3_INIBRW  := 'fDesc("RE5","'+cTabela+'"+M->REO_TIPO,"RE5_DESCR")'   
		MsUnlock()
	EndIf
EndIf  

IF SX3->( dbSeek("REO_TIPO") )
	If AllTrim(SX3->X3_WHEN) # "ReoSx3When()"
		RecLock ("SX3", .F.)
		X3_WHEN := "ReoSx3When()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_MAT") )
	IF SX3->X3_RELACAO # "RepMatRel()"
		RecLock( "SX3", .F.)
		X3_RELACAO	:= "RepMatRel()"	
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_WHEN) # "RepSx3When()"
		RecLock ("SX3", .F.)
		X3_WHEN := "RepSx3When()"
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_CC") )
	IF SX3->X3_VALID # "EXISTCPO('CTT',M->REP_CC)"
		Reclock( "SX3", .F.)
		X3_VALID	:= "EXISTCPO('CTT',M->REP_CC)"	
		MsUnlock()
	EndIf 
	If AllTrim(SX3->X3_WHEN) # 'GdFieldGet("REP_INTEGR")<>"1"'
		Reclock ("SX3", .F.)
		X3_WHEN := 'GdFieldGet("REP_INTEGR")<>"1"'
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_DTLCTO") )
	IF SX3->X3_WHEN # "GdFieldGet('REP_INTEGR')<>'1'"
		Reclock( "SX3", .F.)
		X3_WHEN	:= "GdFieldGet('REP_INTEGR')<>'1'"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_PERIOD") )
	IF SX3->X3_WHEN # "RepSx3When()"
		Reclock( "SX3", .F.)
		X3_WHEN	:= "RepSx3When()"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_PD") )
	IF SX3->X3_WHEN # "RepSx3When()"
		Reclock( "SX3", .F.)
		X3_WHEN	:= "RepSx3When()"	
		MsUnlock()
	EndIf
EndIf		

IF SX3->( dbSeek("REP_VALOR") )
	IF SX3->X3_WHEN # "GdFieldGet('REP_INTEGR')<>'1'"
		Reclock( "SX3", .F.)
		X3_WHEN	:= "GdFieldGet('REP_INTEGR')<>'1'"	
		MsUnlock()
	EndIf
	IF SX3->X3_PICTURE # "@E 999,999,999.99"
		Reclock( "SX3",.F.)
		X3_PICTURE := "@E 999,999,999.99"
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("RES_FASEDS") )  
	If AllTrim(SX3->X3_RELACAO) # 'RE0FaseDsX3Relacao("RES")'
		RecLock("SX3",.F.)
		SX3->X3_RELACAO	:= 'RE0FaseDsX3Relacao("RES")'
		MsUnlock()
	EndIf
	If AllTrim(SX3->X3_INIBRW) # ""
		RecLock("SX3",.F.)
		SX3->X3_INIBRW	:= ""
		MsUnlock()
	EndIf
EndIf		

If SX3->( dbSeek("RES_JULGAM") )
	If AllTrim(SX3->X3_WHEN) # ""
		Reclock ("SX3", .F.)
		X3_WHEN := ""
		MsUnlock()
	EndIf
EndIf		
		
SX3->( dbSetOrder(1))
RestArea( aArea )

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0FunAssRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao da Matricula do Funcionario Associado 	    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0FunAssRel()

Local cRe0Reclam	:=	M->RE0_RECLAM
Local cRe0FunAss	:=	space(06)	
                     
IF !(Empty(cRe0Reclam))
	cRe0FunAss :=	EntGetInfo("SRA","RA_MAT",cRe0Reclam)
EndIF

Return cRe0FunAss


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0DesligRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao da Data de Desligamento do Funcionario Associado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0DesligRel()

Local cRe0Reclam	:=	M->RE0_RECLAM
Local dRe0Deslig	:=	CtoD("  /  /  ")	
                     
IF !(Empty(cRe0Reclam))
	dRe0Deslig :=	EntGetInfo("SRA","RA_DEMISSA",cRe0Reclam)
EndIF

Return dRe0Deslig


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0LimiteRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Limite para Entrada da Reclamacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0LimiteRel()

Local dDeslig	:=	Re0DesligRel()
Local dLimite	:=	CtoD("  /  /  ")

//IIF (dDeslig#dLimite,dLimite,YEARSUM(dDeslig,2))
IF (dDeslig#dLimite) .And. !Empty(dDeslig)
	dLimite	:= YEARSUM(dDeslig,2)
Else
	dLimite := dLimite
EndIf

Return dLimite


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0CCRel			 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Centro de Custo do Funcionario Associado   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0CCRel()

Local cRe0Reclam	:=	M->RE0_RECLAM
Local cRe0CC		:=	space(09)	
                     
IF !(Empty(cRe0Reclam))
	cRe0CC :=	EntGetInfo("SRA","RA_CC",cRe0Reclam)
	IF Empty(cRe0CC)
		cRe0CC := fDesc("RD0",cRe0Reclam,"RD0_CC")
	EndIF
EndIF

Return cRe0CC


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ AptFaseCdValid	  ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo da Fase	                       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCategoria = Tabela que consiste no RE5.							  ³±±
±±³			 ³ cCampo	  = Campo a ser consistido.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX_Valid       ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AptFaseCdValid(cCategoria,cCampo)

Local lValid	:=	.F.  
Local cTipo		:=	M->(&cCampo)
Local cProc		:=	M->RE0_NUM 
Local cCategoria:=	PADR(cCategoria , TamSx3("RE5_TABELA")[1])

IF ( !EMPTY ( cTipo ) )
	lValid	:=	RE5->(DBSeek(xFilial("RE5")+cCategoria+cTipo))
EndIF         
IF !(lValid)
	Aviso( STR0002, STR0019, { "OK" } )		// "Atencao!"###"Codigo da Fase Invalido. Informe codigo valido."
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ReuSiglaValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 18/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Sigla do Registro de Classe da Pessoa    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3Valid        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ReuSiglaValid(  )
             
lValid		:=	.T.
cSigla		:= M->REU_SIGLA

IF !Empty(cSIGLA)
	RE8->(DbSetOrder(2))
	IF	!(RE8->(DBSeek(xFilial("RE8")+cSigla))) 
		Aviso( STR0002, STR0020, { "OK" } )		// "Atencao!"###"Sigla do Registro de Classe Invalido. Informe Sigla Valida."
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re9TesCodValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 22/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo da Testemunha da Audiencia	 	 	 	 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3Valid        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re9TesCodValid(  )
             
lValid		:=	.T.
cTestemunha	:= M->RE9_TESCOD

IF !Empty(cTestemunha)
	IF	!(RD0->(DBSeek(xFilial("RD0")+cTestemunha)))
		Aviso( STR0002, STR0021 , { "OK" } )		// "Atencao!"###"Codigo de Testemunha Invalido. Informe codigo valido."
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    
  
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncoa    ³Ap100F3Re4ºAutor  ³Andreia Santos      º Data ³  20/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra os advogados do RD0 para que so sejam mostrados os   º±±
±±º          ³advogados que estiverem na pasta "Advogados".               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Consulta SXB- RE4                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ap100F3Re4()
         
Local cRet		:= ""        

Local nPosAdv	:= GdFieldPos("RE4_CODADV",oGetAdvogados:aHeader)
Local aColsAdv	:= oGetAdvogados:aCols   
Local cCodAdv  	:= ""
Local nY		:= 0
                        
For nY := 1 to len( aColsAdv )
	cCodAdv	+= aColsAdv[ny][nPosAdv]+"#"
Next nY

//cRet := "@#RD0->RD0_IDENT=='"+cCodAdv+"'.and.'"+(ascan(aColsAdv,{|x|x[nPosAdv]==RD0->RD0_CODIGO })#0)+"'@#"
//cRet := "@#strzero(ascan(aColsAdv,{|x|x[nPosAdv]==RD0->RD0_CODIGO }),1)#'"+cValor+"'@#"
//cRet := "@#RE5->RE5_TABELA=='"+cTipo+"'@#"

cRet := "@#RD0->RD0_CODIGO $'"+cCodAdv+"'@#"
Return (cRet)

 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Apt100_AdvºAutor  ³Microsiga           º Data ³  04/25/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o codigo do advogado digitado na audiencia do  º±±
±±º          ³processo esta cadastrado na pasta "advogados do processo"   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Apt100_Adv(cVar)
Local lRet 		:= .T.
Local nPosAdv	:= GdFieldPos("RE4_CODADV",oGetAdvogados:aHeader)
Local aColsAdv	:= oGetAdvogados:aCols   

If ascan(aColsAdv,{|x|x[nPosAdv]== cVar }) == 0
	Aviso(STR0002, STR0009, { "OK" }) //Atencao###"Codigo do Advogado Invalido. Informe codigo valido."
	lRet := .F.
EndIf
Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ResPeritoValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 04/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo do Perito											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3_VALID       ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ResPeritoValid(  )
             
lValid		:=	.T.
cPerito		:= M->RES_PERITO

IF !Empty(cPerito)
	IF	!(RD0->(DBSeek(xFilial("RD0")+cPerito)))	
		Aviso( STR0002, STR0008, { "OK" } )		// "Atencao!"###"Codigo de Perito Invalido. Informe codigo valido."
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Re4SiglaRelºAutor  ³Tania Bronzeri         º Data ³  05/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega automaticamente a Sigla do Registro de                  º±±
±±º          ³Classe do Advogado.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_Relacao                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Re4SiglaRel( )     	
Local cRet 		:= space(10)
Local cCodAdv	:= RE4->RE4_CODADV

IF !Empty(cCodAdv)
	RE8->(DbSetOrder(1))
	IF RE8->( DbSeek(xFilial("RE8")+"ADV") )
		cRet	:= RE8->RE8_SIGLA
	Endif    
EndIF
	
Return( cRet )      
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RelValPgtWhen º Autor ³ TANIA BRONZERI    º Data ³ 09/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When do Campo RelValPgt	                                    º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RelValPgtWhen()
           
Local lRet			:=	.T.
Local cIntegrado	:=	""

cIntegrado	:=	GdFieldGet("RES_INTEGR",oGetSentencas:nAt,,oGetSentencas:aHeader,oGetSentencas:aCols)

IF cIntegrado	==	"1"
	lRet	:=	.F.
EndIF

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RepMatValid		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 13/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Matricula do Funcionario para Lancamento em Folha			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3_VALID       ³	Tela de Sentenca   	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RepMatValid(  )
             
lValid		:=	.T.
cMatricula	:= M->REP_MAT

IF !Empty(cMatricula)
	IF	!(SRA->(DBSeek(xFilial("SRA")+cMatricula)))	
		Aviso( STR0002, STR0024, { "OK" } )		// "Atencao!"###"Matricula Invalida. Informe Matricula valida"
		lValid	:=	.F.  
	EndIF
EndIF
Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RepPeriodVld		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 13/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Periodo para lancamento em folha							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 - Valid	  ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RepPeriodVld()
             
Local lValid	:=	.T.
Local cAnoMes	:=	""
Local cFolMes	:=	""

cAnoMes			:=	(substr(M->REP_PERIOD,3,4)+substr(M->REP_PERIOD,1,2))	//Periodo Informado	

cFolMes			:=	GetMv( "MV_FOLMES",,Space(06) )	// Data do Periodo Atual

IF cAnoMes < cFolMes
	Aviso( STR0002, STR0026, { "OK" } )		// "Atencao!"###"Periodo de Pagamento invalido. Informe data atual ou futura."
	lValid	:=	.F.  
EndIF

Return lValid    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RepPeriodRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador Padrao do Periodo da Folha para Lancamento           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RepPeriodRel()

Local cPeriodo	:=	space(06)
                     
//IF !(Empty(cRe0Reclam))
//	dRe0Deslig :=	EntGetInfo("SRA","RA_DEMISSA",cRe0Reclam)
//EndIF

Return cPeriodo


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RepCCRel			 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 15/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Centro de Custo para lancamento na folha   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RepCCRel()

Return(M->RE0_CC)
                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RepMatRel  ºAutor  ³Tania Bronzeri         º Data ³  15/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³INicializador Padrao da matricula para lancamento na folha      º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_Relacao                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RepMatRel( )

Local cRet 		:= space(06)
Local cTipoAcao	:= M->RE0_TPACAO 

IF cTipoAcao == "1"
	cRet := EntGetInfo("SRA","RA_MAT",M->RE0_RECLAM)
EndIF
	
Return( cRet )      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTAjustaSIX ºAutor  ³Tania Bronzeri   º Data ³  14/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function APTSIX()
Local aArea := GetArea()

dbSelectArea("SIX")
SIX->( dbSetOrder(1))
If SIX->( dbSeek("REP1") )
	If SIX->CHAVE # "REP_FILIAL+REP_PRONUM+DTOS(REP_DTSTCA)+REP_MAT+REP_PERIOD+REP_PD+REP_CC"
		Reclock( "SIX", .F.)
		SIX->CHAVE		:= "REP_FILIAL+REP_PRONUM+DTOS(REP_DTSTCA)+REP_MAT+REP_PERIOD+REP_PD+REP_CC"	
		SIX->DESCRICAO	:= "PROC.NUM. + DT.SENTENCA + MATRICULA + PER.PAGTO + VERBA + C.CUSTO"
		MsUnlock() 
		dbSelectArea("REP")
		MsDelIndex( "REP",__cRDD)
		CHKFILE("REP")
		dbSelectArea("REP")
	Endif	
EndIf		

If !(SIX->( dbSeek("RELA") ) ) 
	Reclock( "SIX", .T.)
	SIX->INDICE		:= "REL"
	SIX->ORDEM		:= "A"
	SIX->CHAVE		:= "REL_FILIAL+REL_TPPLT+REL_RESULT"	
	SIX->DESCRICAO	:= "TIPO PLEITO + RESULTADO PLEITO"
	SIX->PROPRI		:= "S"
	SIX->SHOWPESQ	:=	"S"
	MsUnlock() 
	dbSelectArea("REL")
	CHKFILE("REL")
	dbSelectArea("REL")
EndIf		

If !(SIX->( dbSeek("RELB")) )
	Reclock( "SIX", .T.)
	SIX->INDICE		:= "REL"
	SIX->ORDEM		:= "B"
	SIX->CHAVE		:= "REL_FILIAL+REL_PROGN"	
	SIX->DESCRICAO	:= "PROGNOSTICO PLEITO"
	SIX->PROPRI		:= "S"
	SIX->SHOWPESQ	:=	"S"
	MsUnlock() 
	dbSelectArea("REL")
	CHKFILE("REL")
	dbSelectArea("REL")
EndIf		

If !(SIX->( dbSeek("RELC") ))
	Reclock( "SIX", .T.)
	SIX->INDICE		:= "REL"
	SIX->ORDEM		:= "C"
	SIX->CHAVE		:= "REL_FILIAL+REL_RESULT"	
	SIX->DESCRICAO	:= "RESULTADO PLEITO"
	SIX->PROPRI		:= "S"
	SIX->SHOWPESQ	:=	"S"
	MsUnlock() 
	dbSelectArea("REL")
	CHKFILE("REL")
	dbSelectArea("REL")
EndIf		

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ APTSX7   ºAutor  ³Tania Bronzeri      º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta gatilhos SX7                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function APTSX7()
Local aArea := GetArea()
Local cTabela	:=	""
Local cConteudo	:=	""

SX7->( dbSetOrder(1))
IF SX7->( dbSeek("REL_RECLAM007") )
	IF SX7->X7_PROPRI # "S"
		Aviso( STR0002, STR0025 + "REL_RECLAM/007" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho REL_RECLAM/007 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
	ElseIF	SX7->X7_REGRA 	#  "RelCcRel()" 
		Reclock( "SX7", .F. )
		SX7->X7_REGRA 		:= "RelCcRel()"
		MsUnlock()
	EndIF	
Else
	Reclock( "SX7", .T.)
	SX7->X7_CAMPO	:= "REL_RECLAM"
	SX7->X7_SEQUENC	:= "007"
	SX7->X7_REGRA	:= "RelCcRel()" 
	SX7->X7_CDOMIN	:= "REL_CC"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "SRA"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= "xFilial('SRA')+GdFieldGet('REL_RECLAM')"
	SX7->X7_PROPRI	:= "S"
	MsUnlock()
EndIf		

IF SX7->( dbSeek("RE0_RECLAM003") )
	IF SX7->X7_REGRA # "Iif (RD0->RD0_MSBLQL == '1',(EntGetInfo('SRA','RA_DEMISSA',M->RE0_RECLAM)),'')"
		RecLock( "SX7", .F.)
		SX7->X7_REGRA	:=	"Iif (RD0->RD0_MSBLQL == '1',(EntGetInfo('SRA','RA_DEMISSA',M->RE0_RECLAM)),'')"
		MSUnlock()
	EndIF	      
EndIF 

IF SX7->( dbSeek("RE0_RECLAM004") )
	IF SX7->X7_REGRA # "RE0CcRel()"
		RecLock( "SX7", .F.)
		SX7->X7_REGRA	:=	"RE0CcRel()"
		MSUnlock()
	EndIF	      
EndIF

IF SX7->( dbSeek("RE0_RECLAM005") )
	IF SX7->X7_PROPRI # "S"
		Aviso( STR0002, STR0025 + "RE0_RECLAM/005" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho RE0_RECLAM/005 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
	ElseIF	SX7->X7_REGRA 	#  "Iif (RD0->RD0_MSBLQL == '1',RE0LimiteRel(),'')" 
		Reclock( "SX7", .F. )
		SX7->X7_REGRA 		:= "Iif (RD0->RD0_MSBLQL == '1',RE0LimiteRel(),'')"
		MsUnlock()
	EndIF	
Else
	Reclock( "SX7", .T.)
	SX7->X7_CAMPO	:= "RE0_RECLAM"
	SX7->X7_SEQUENC	:= "005"
	SX7->X7_REGRA	:= "Iif (RD0->RD0_MSBLQL == '1',RE0LimiteRel(),'')"  
	SX7->X7_CDOMIN	:= "RE0_LIMITE"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "SRA"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("SRA")+M->RE0_RECLAM'
	SX7->X7_PROPRI	:= "S"                            
	SX7->X7_CONDIC	:= 'M->RE0_TPACAO == "1"'
	MsUnlock()
EndIf		

SX3->( dbSetOrder(2)) 
If SX3->( dbSeek("RE0_CODFUN") )  
	IF SX7->( dbSeek("RE0_RECLAM006") )
		IF SX7->X7_PROPRI # "S"
			Aviso( STR0002, STR0025 + "RE0_RECLAM/006" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho RE0_RECLAM/006 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
		EndIF	
	Else
		Reclock( "SX7", .T.)
		SX7->X7_CAMPO	:= "RE0_RECLAM"
		SX7->X7_SEQUENC	:= "006"
		SX7->X7_REGRA	:= "Re0CodFunRel()" 
		SX7->X7_CDOMIN	:= "RE0_CODFUN"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "SRA"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("SRA")+M->RE0_RECLAM'
		SX7->X7_PROPRI	:= "S"                            
		SX7->X7_CONDIC	:= 'M->RE0_TPACAO == "1"'
		MsUnlock()
	EndIf	

	If SX3->( dbSeek("RE0_DESFUN") )  
		IF SX7->( dbSeek("RE0_RECLAM007") )
			IF SX7->X7_PROPRI # "S"
				Aviso( STR0002, STR0025 + "RE0_RECLAM/007" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho RE0_RECLAM/007 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
			EndIF	
		Else
			Reclock( "SX7", .T.)
			SX7->X7_CAMPO	:= "RE0_RECLAM"
			SX7->X7_SEQUENC	:= "007"
			SX7->X7_REGRA	:= "Re0DesFunRel()" 
			SX7->X7_CDOMIN	:= "RE0_DESFUN"
			SX7->X7_TIPO	:= "P"
			SX7->X7_SEEK	:= "S"
			SX7->X7_ALIAS	:= "SRJ"
			SX7->X7_ORDEM	:= 1
			SX7->X7_CHAVE	:= 'xFilial("SRJ")+M->RE0_CODFUN'
			SX7->X7_PROPRI	:= "S"                            
			SX7->X7_CONDIC	:= 'M->RE0_TPACAO == "1"'
			MsUnlock()
		EndIf		
	EndIf
	
	IF SX7->( dbSeek("RE0_TPACAO007") )
		IF SX7->X7_PROPRI # "S"
			Aviso( STR0002, STR0025 + "RE0_TPACAO/007" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho RE0_TPACAO/007 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
		EndIF	
	Else
		Reclock( "SX7", .T.)
		SX7->X7_CAMPO	:= "RE0_TPACAO"
		SX7->X7_SEQUENC	:= "007"
		SX7->X7_REGRA	:= 'M->RE0_CODFUN := ""' 
		SX7->X7_CDOMIN	:= "RE0_CODFUN"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "N"
		SX7->X7_ORDEM	:= 0
		SX7->X7_PROPRI	:= "S"                            
		SX7->X7_CONDIC	:= 'M->RE0_TPACAO <> "1"'
		MsUnlock()
	EndIf		
EndIf

IF SX3->( dbSeek("REL_CODFUN") )  
	IF SX7->( dbSeek("REL_RECLAM008") )
		IF SX7->X7_PROPRI # "S"
			Aviso( STR0002, STR0025 + "REL_RECLAM/008" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho REL_RECLAM/008 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
		EndIF	
	Else
		Reclock( "SX7", .T.)
		SX7->X7_CAMPO	:= "REL_RECLAM"
		SX7->X7_SEQUENC	:= "008"
		SX7->X7_REGRA	:= "RelCodFunRel()" 
		SX7->X7_CDOMIN	:= "REL_CODFUN"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "SRA"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("SRA")+M->RE0_RECLAM'
		SX7->X7_PROPRI	:= "S"                            
		MsUnlock()
	EndIf		
	
	IF SX7->( dbSeek("REL_RECLAM009") )
		IF SX7->X7_PROPRI # "S"
			Aviso( STR0002, STR0025 + "REL_RECLAM/009" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho REL_RECLAM/009 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
		EndIF	
	Else
		Reclock( "SX7", .T.)
		SX7->X7_CAMPO	:= "REL_RECLAM"
		SX7->X7_SEQUENC	:= "009"
		SX7->X7_REGRA	:= "RelDesFunRel()" 
		SX7->X7_CDOMIN	:= "REL_DESFUN"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "SRJ"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("SRJ")+GdFieldGet("REL_CODFUN")'
		SX7->X7_PROPRI	:= "S"                            
		MsUnlock()
	EndIf		
EndIf
	
IF SX3->( dbSeek("RE0_DESFUN") )  
	IF SX7->( dbSeek("RE0_TPACAO008"))
		IF SX7->X7_PROPRI # "S"
			Aviso( STR0002, STR0025 + "RE0_TPACAO/008" + STR0029, { "OK" } )		// "Atencao!"###"Foi encontrado gatilho RE0_TPACAO/008 criado pelo usuario. Favor acertar a sequencia e executar a rotina novamente."
		EndIF	
	Else
		Reclock( "SX7", .T.)
		SX7->X7_CAMPO	:= "RE0_TPACAO"
		SX7->X7_SEQUENC	:= "008"
		SX7->X7_REGRA	:= 'M->RE0_DESFUN := ""' 
		SX7->X7_CDOMIN	:= "RE0_DESFUN"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "N"
		SX7->X7_ORDEM	:= 0
		SX7->X7_PROPRI	:= "S"                            
		SX7->X7_CONDIC	:= 'M->RE0_TPACAO <> "1"'
		MsUnlock()
	EndIf		
EndIf

IF SX7->( dbSeek("REL_CODPLT001") )
	If SX7->X7_REGRA <> "RelGetPltRel()"
		Reclock( "SX7", .F.)
		SX7->X7_REGRA	:= "RelGetPltRel()" 
		MsUnlock()
	EndIf
EndIf		

IF SX7->( dbSeek("REL_PERINI001") )
	If SX7->X7_REGRA <> 'M->REL_PERFIM := CtoD("  /  /  ")'
		Reclock( "SX7", .F.)
		SX7->X7_REGRA	:= 'M->REL_PERFIM := CtoD("  /  /  ")' 
		MsUnlock()
	EndIf
EndIf		

IF SX7->( dbSeek("RC1_TPDESP001") )
	If SX7->X7_ALIAS <> "RE5"
		Reclock( "SX7", .F.)
		SX7->X7_ALIAS	:= "RE5" 
		MsUnlock()
	EndIf
EndIf 

If ( SX7->(dbSeek("RC1_TPDESP")) )  
	cTabela	:=	PADR("RC1" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->RC1_TPDESP'
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	EndIf
EndIf  

If ( SX7->(dbSeek("REH_RESULT")) )  
	cTabela	:=	PADR("RST" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REH_RESULT'
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	EndIf
EndIf  

If ( SX7->(dbSeek("REA_TIPO")) )

	cTabela	:=	PADR("REA" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+' + '"' + cTabela + '"' + '+M->REA_TIPO '
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf	

If ( SX7->(dbSeek("REL_TPPLT")) )

	cTabela	:=	PADR("REL" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REL_TPPLT '
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("REA_FASECD")) )

	cTabela	:=	PADR("REF" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REA_FASECD'
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("RES_TIPO")) )  
	cTabela	:=	PADR("RES" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->RES_TIPO'
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("REM_TIPO")) )  
	cTabela	:=	PADR("REM" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REM_TIPO'
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("REM_FASECD")) )  
	cTabela	:=	PADR("REF" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REM_FASECD'	
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("REH_TIPO")) )
	cTabela	:=	PADR("REH" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REH_TIPO'	
	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	
	EndIf

EndIf

If ( SX7->(dbSeek("REO_FASECD")) )
	cTabela	:=	PADR("REF" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REO_FASECD'
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	EndIf
EndIf

If ( SX7->(dbSeek("REO_TIPO")) )
	cTabela	:=	PADR("REO" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->REO_TIPO'	
	If !( ALLTRIM(SX7->X7_CHAVE) == ALLTRIM(cConteudo) )
		RecLock("SX7" , .F.)
		SX7->X7_CHAVE	:=	cConteudo
		SX7->(MsUnlock())	
	EndIf
EndIf

IF ( SX7->(dbSeek("RE0_PROGN") ) )
	cTabela	:=	PADR("RE0" , TamSx3("RE5_TABELA")[1])
	cConteudo	:=	'xFilial("RE5")+ ' + '"' + cTabela + '"' + '+M->RE0_PROGN'
	Reclock( "SX7", .F.)
	SX7->X7_CHAVE	:= cConteudo
	MsUnlock()
EndIf
 
RestArea( aArea )

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ APTM10SX1PeriodValid()³ Autor ³ Tania Bronzeri	  ³ Data ³ 13/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Periodo para informacao no SX1 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	   	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	  				 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SX3 - Valid	  ³			        	 	 		 	 	  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APTM10SX1PeriodValid()
             
Local lValid	:=	.T.
Local cPeriod	:=	""
Local cFolMes	:=	""

cFolMes			:=	GetMv( "MV_FOLMES",,Space(06) )	// Data do Periodo Atual
cPeriod			:=	substr(cFolMes,5,2)+substr(cFolMes,1,4)

IF cPeriod # MV_PAR13
	Aviso( STR0002, STR0027, { "OK" } )		// "Atencao!"###""Periodo de Lancamento nao e o Atual.""
	lValid	:=	.F.  
EndIF

Return lValid    
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RelCodPltRelºAutor  ³Tania Bronzeri         º Data ³  15/06/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria numeracao sequencial automatica para o Pleito.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_Relacao                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RelCodPltRel( )     	
Local cRelPltRel		:= 	"000001"              
Local cPleito		:=	space(6)
Local nLenPleitos	:= 	0

IF Type("oGetPleitos") == "O"
	nLenPleitos := Len(oGetPleitos:aCols)
EndIF

IF nLenPleitos > 1 
	cPleito		:= 	GdFieldGet("REL_CODPLT",(nLenPleitos-1),,oGetPleitos:aHeader,oGetPleitos:aCols)
	cRelPltRel	:=	strzero(val(cPleito)+1,6)
EndIF                     

//RelGetPltRel()

Return( cRelPltRel )      
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RelGetPltRelºAutor  ³Tania Bronzeri         º Data ³ 14/07/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza linha da GetDados do Pleito.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gatilhos SX7                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RelGetPltRel( )     	

M->REL_RECLAM:=GdFieldPut( "REL_RECLAM" , RelReclamRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->REL_FUNASS:=GdFieldPut( "REL_FUNASS" , RelFunAssRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->REL_RECNOM:=GdFieldPut( "REL_RECNOM" , RelRecNomRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->REL_DESLIG:=GdFieldPut( "REL_DESLIG" , RelDesligRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->REL_LIMITE:=GdFieldPut( "REL_LIMITE" , RelLImiteRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->REL_CC    :=GdFieldPut( "REL_CC" 	 , RelCCRel() 	 	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
M->RELFUNOME :=GdFieldPut( "REL_FUNOME" , RelFuNomeRel()	, oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
IF REL->(FieldPos("REL_CODFUN"))<>0
	M->REL_CODFUN:=GdFieldPut( "REL_CODFUN",RelCodFunRel() , oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
	IF GdFieldPos("REL_DESFUN",oGetPleitos:aHeader)<>0
		M->REL_DESFUN:=GdFieldPut( "REL_DESFUN",RelDesFunRel() , oGetPleitos:nAt , oGetPleitos:aHeader , oGetPleitos:aCols )
	EndIf
EndIf
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ APTSX9   ºAutor  ³Tania Bronzeri      º Data ³ 06/07/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Relacionamentos SX9                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function APTSX9()
Local aArea := GetArea()

SX9->( dbSetOrder(1))
IF SX9->( dbSeek("REU") )
	RecLock("SX9",.F.)
	dbDelete()
	MsUnlock()    
EndIf		

RestArea( aArea )
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0VaraValid()     ³ Autor ³ Tania Bronzeri	  ³ Data ³ 18/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Vara na Tela do Processo                               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0VaraValid( )

Local lValid	:=	.F.  
Local cComarP	:=	M->RE0_COMAR 
Local cVaraP	:=	M->RE0_VARA

If lAviso .And. Empty(cComarP)
	Aviso(STR0002, STR0028, { "OK" } ) // "Atencao!"###"Comarca informada invalida. Informe Comarca valida."
EndIf

IF Empty(cVaraP)
	lValid	:=	.T.
Else
	lValid	:=	EXISTCPO("RE1",cComarP+cVaraP)
EndIF

Return lValid


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0CodFunRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 06/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Codigo da Funcao do Funcionario Associado  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0CodFunRel()

Local cRe0Reclam	:=	M->RE0_RECLAM
Local cRe0CodFun	:=	space(05)	
                     
IF !(Empty(cRe0Reclam))
	cRe0CodFun :=	EntGetInfo("SRA","RA_CODFUNC",cRe0Reclam)
EndIF

Return cRe0CodFun


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0DesFunRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 06/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao da Descricao da Funcao do Funcionario Associado  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0DesFunRel()

Local cRe0Reclam	:=	M->RE0_RECLAM
Local cRe0CodFun	:=	space(05)	
Local cRe0DesFun	:=	space(20)
                     
IF !(Empty(cRe0Reclam))
	cRe0CodFun 		:=	Re0CodFunRel()
EndIF               

IF !(Empty(cRe0CodFun))
	cRe0DesFun		:=	fDesc("SRJ",cRe0CodFun,"RJ_DESC")
EndIF

Return cRe0DesFun


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelLimiteRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 06/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Limite para Entrada da Reclamacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function RelLimiteRel()

Local dDeslig	:=	RelDesligRel()
Local dLimite	:=	CtoD("  /  /  ")

IIF (dDeslig#dLimite,dLimite,YEARSUM(dDeslig,2))

Return dLimite*/


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelCodFunRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 06/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao do Codigo da Funcao do Funcionario Associado  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelCodFunRel(lGatilho)

Local cRelReclam	:=	space(06)
Local cRelCodFun	:=	space(05)
Local lObjeto		:=	If(oGetPleitos==Nil,.F.,.T.)   
Default lGatilho	:= .T.
                        
If lObjeto 
	IF M->RE0_TPACAO=="1" .Or. lGatilho
		cRelReclam	:=	GdFieldGet("REL_RECLAM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)	
	EndIF
Else
	cRelReclam	:=	REL->REL_RECLAM
EndIf
                     
IF !(Empty(cRelReclam))
	cRelCodFun :=	EntGetInfo("SRA","RA_CODFUNC",cRelReclam)
EndIF  

Return cRelCodFun


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RelDesFunRel		 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 06/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializ. Padrao da Descricao da Funcao do Funcionario Associado  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Sx3Relacao     ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelDesFunRel(lGatilho)

Local cRelReclam	:=	space(06)
Local cRelCodFun	:=	space(05)	
Local cRelDesFun	:=	space(20)
Local lObjeto		:=	If(oGetPleitos==Nil,.F.,.T.)
Default lGatilho	:= .T.
                        
If lObjeto                         
	IF M->RE0_TPACAO=="1" .Or. lGatilho
		cRelReclam	:=	GdFieldGet("REL_RECLAM",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
	EndIf
Else
	cRelReclam	:=	REL->REL_RECLAM
EndIf
                     
IF !(Empty(cRelReclam))
	cRelCodFun 		:=	RelCodFunRel()
EndIF               

IF !(Empty(cRelCodFun))
	cRelDesFun		:=	fDesc("SRJ",cRelCodFun,"RJ_DESC")
EndIF

If (Empty(cRelDesFun)) .And. (!Empty(M->RE0_CODFUN))
	cRelDesFun		:=	fDesc("SRJ",M->RE0_CODFUN,"RJ_DESC")                
EndIf

Return cRelDesFun


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ APTSXB   ºAutor  ³Tania Bronzeri      º Data ³ 16/09/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Consulta Padrão SXB                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function APTSXB()
Local aArea := GetArea()

dbSelectArea("SXB")
SXB->( dbSetOrder(1))
IF !(SXB->( dbSeek("RE5REL101DB") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Tipos de Pleitos"
		SXB->XB_CONTEM	:= "RE5"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Tabela"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo Tipo"
		SXB->XB_CONTEM	:= "RE5_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Descricao Tipo"
		SXB->XB_CONTEM	:= "RE5_DESCR"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "RE5->RE5_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RE5REL"
		SXB->XB_TIPO	:= "6"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= IIF(lPropri,'@#AP080F3RE5("SREL")','@#AP080F3RE5("REL")')
		MsUnlock()
	End Transaction
EndIf		

IF !(SXB->( dbSeek("RD0REL101DB") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Cadastro de Pessoas"
		SXB->XB_CONTEM	:= "RD0"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Nome"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo da Pessoa"
		SXB->XB_CONTEM	:= "RD0->RD0_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Nome da Pessoa"
		SXB->XB_CONTEM	:= "RD0->RD0_NOME"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Nome da Pessoa"
		SXB->XB_CONTEM	:= "RD0->RD0_NOME"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Codigo da Pessoa"
		SXB->XB_CONTEM	:= "RD0->RD0_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RD0REL"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "RD0->RD0_CODIGO"
		MsUnlock()
	End Transaction
EndIf		

IF !(SXB->( dbSeek("RCFAPT101DB") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RCFAPT"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Periodo de Pagamento"
		SXB->XB_CONTEM	:= "RCF"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RCFAPT"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Periodo"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RCFAPT"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Periodo"
		SXB->XB_CONTEM	:= "RCF->RCF_MES+RCF->RCF_ANO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RCFAPT"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Semana"
		SXB->XB_CONTEM	:= "RCF->RCF_SEMANA"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "RCFAPT"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "RCF->RCF_MES+RCF->RCF_ANO"
		MsUnlock()
	End Transaction
EndIf		

IF (SXB->( dbSeek("REUADV601  ") )) .And. SXB->XB_CONTEM	#	"ReuAdvFiltro()"
	Begin Transaction
		Reclock( "SXB", .F.)
		SXB->XB_CONTEM	:= "ReuAdvFiltro()"
		MsUnlock()
	End Transaction
EndIf	
If SXB->(dbSeek("RE1   " + "6" + "01")) 
	If Alltrim(SXB->XB_CONTEM)	==	Alltrim("Apt100VaraFiltro()")
		Reclock( "SXB", .F.)
		SXB->(dbDelete())
		SXB->(MsUnlock())
	EndIf	
EndIf	
  
RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReuAdvFiltroºAutor  ³Tania Bronzeri      º Data ³ 11/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtro Consulta Padrao REUADV                                 º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Advogados                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ReuAdvFiltro()   
Local aArea		:=	GetArea()
Local lRet		:=	.F.
Local cCodPes	:=	REU->REU_CODPES
Local cCodAdv	:=	space(06)
Local cReuSigla	:=	REU->REU_SIGLA
Local cRe8Sigla	:=	space(10)
Local lObjeto	:=	If(oGetAdvogados==Nil,.F.,.T.)

dbSelectArea("RE8")
RE8->( dbSetOrder(1))
cRe8Sigla	:=	If (RE8->( dbSeek(xFilial("RE8")+"ADV") ),RE8->RE8_SIGLA,space(10))

If lObjeto                         
	cCodAdv	:=	GdFieldGet("RE4_CODADV",oGetAdvogados:nAt,,oGetAdvogados:aHeader,oGetAdvogados:aCols)
Else
	cCodAdv	:=	GdFieldGet("RE4_CODADV")
EndIf

IF cCodPes==cCodAdv .AND. cReuSigla==cRe8Sigla
	lRet	:=	.T.
EndIf

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Re8Testem() ºAutor  ³Tania Bronzeri      º Data ³ 28/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao do Identificador Profissional TST-Testemunha          º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Testemunhas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Re8Testem()   
Local aArea		:=	GetArea()
Local lTestem	:=	.F.

dbSelectArea("RE8")
RE8->( dbSetOrder(1) )
lTestem	:=	If (RE8->( dbSeek(xFilial("RE8")+"TST") ),.F.,.T.)
If lTestem
	Begin Transaction
		Reclock( "RE8", .T.)
		RE8->RE8_FILIAL	:=	xFilial("RE8")
		RE8->RE8_IDENT	:=	"TST"
		RE8->RE8_IDESCR	:=	"TESTEMUNHA"
		RE8->RE8_IDSCSP	:=	"TESTIGO"
		RE8->RE8_IDSCEN	:=	"WITNESS"
		RE8->RE8_SIGLA	:=	"TST"
		RE8->RE8_DESCR	:=	"TESTEMUNHA"
		RE8->RE8_DSCSPA	:=	"TESTIGO"
		RE8->RE8_DSCENG	:=	"WITNESS"
		MsUnlock()
	End Transaction
EndIf

//---> Acerta CPF da pessoa para nao ser obrigatorio para quem usa o APT.
dbSelectArea("SX3")
SX3->( dbSetOrder(2)) 
If SX3->( dbSeek("RD0_SEXO") )
	cReserv	:=	SX3->X3_RESERV
	If SX3->( dbSeek("RD0_CIC") ) .And. SX3->X3_RESERV # cReserv
		Reclock( "SX3", .F. )
		X3_RESERV	:=	cReserv
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ RehPerSglValid	 ³ Autor ³ Tania Bronzeri	  ³ Data ³ 30/10/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Sigla do Registro de Classe do Perito                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3Valid        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RehPerSglValid(  )
             
lValid		:=	.T.
cProcesso	:= M->RE0_NUM
cPleito		:= GdFieldGet("REL_CODPLT",oGetPleitos:nAt,,oGetPleitos:aHeader,oGetPleitos:aCols)
cPerito		:= GdFieldGet("REH_PERITO",oGetPericias:nAt,,oGetPericias:aHeader,oGetPericias:aCols)  
cPerSgl		:= M->REH_PERSGL

IF !Empty(cPerSgl)
	IF	!(REU->(DBSeek(xFilial("REU")+cPerito+cPerSgl))) 
		Aviso( STR0002, STR0020, { "OK" } )		// "Atencao!"###"Sigla do Registro de Classe Invalido. Informe Sigla Valida."
		lValid	:=	.F.  
	EndIF
EndIF

Return lValid    
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ RepSx3When   º Autor ³ TANIA BRONZERI    º Data ³ 31/10/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When do Campo REP_MAT	                                    º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RepSx3When()
           
Local lRet			:=	.T.
Local cIntegrado	:=	""
Local cMat			:= 	""
Local cPeriod		:=	""
Local cPd			:=	""
Local cCc			:=	""
Local cFilRep       :=  ""

cFilRep     := 	GdFieldGet("REP_FILFUN",oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)
cIntegrado	:=	GdFieldGet("REP_INTEGR",oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)
cMat		:=	GdFieldGet("REP_MAT"   ,oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)
cPeriod		:=	GdFieldGet("REP_PERIOD",oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)
cPd			:=	GdFieldGet("REP_PD"    ,oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)
cCc			:=	GdFieldGet("REP_CC"    ,oGetRescCompl:nAt,,oGetRescCompl:aHeader,oGetRescCompl:aCols)

IF cIntegrado	<>	"1"
	If !(Empty(cMat) .Or. Empty(cPeriod) .Or. Empty(cPd) .Or. Empty(cCc) .Or. Empty(cFilRep))	
		lRet	:=	.F.
	EndIf
Else
	lRet	:=	.F.
EndIF

Return lRet
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Re4Sx3When   º Autor ³ TANIA BRONZERI    º Data ³ 31/10/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When do Campo RE4_CODADV                                     º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Re4Sx3When()
           
Local lRet		:=	.T.
Local cCodAdv   :=	""

cCodAdv	:=	GdFieldGet("RE4_CODADV",oGetAdvogados:nAt,,oGetAdvogados:aHeader,oGetAdvogados:aCols)

If !(Empty(cCodAdv))
	lRet	:=	.F.
EndIf

Return lRet
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ RehSx3When   º Autor ³ TANIA BRONZERI    º Data ³ 01/11/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When dos Campos REH_DTPERI e REH_TIPO                        º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RehSx3When()
           
Local lRet		:=	.T.
Local dDtPeri	:=	CtoD("  /  /  ")
Local cTipo		:= 	""

dDtPeri	:=	GdFieldGet("REH_DTPERI",oGetPericias:nAt,,oGetPericias:aHeader,oGetPericias:aCols)
cTipo	:=	GdFieldGet("REH_TIPO"  ,oGetPericias:nAt,,oGetPericias:aHeader,oGetPericias:aCols)

If !(Empty(dDtPeri) .Or. Empty(cTipo)) 	
	lRet	:=	.F.
EndIf

Return lRet
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Rc1Sx3When   º Autor ³ TANIA BRONZERI    º Data ³ 01/11/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When dos Campos RC1_PREFIX, RC1_NUMTIT, RC1_PARC             º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Rc1Sx3When()
     
           
Local lRet		:=	.T.
//Local cPrefix   := ""
//Local cNumTit	:= ""
Local nRecno	:= 0

IF Type("oGetDespesas") == "O"  
	nRecno	:= 	GdFieldGet("RC1_REC_WT",oGetDespesas:nAt,,oGetDespesas:aHeader,oGetDespesas:aCols)
EndIF
If nRecno <> 0
	lRet	:=	.F.
EndIf

Return lRet                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ ReoSx3When   º Autor ³ TANIA BRONZERI    º Data ³ 06/11/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When dos Campos REO_DATA e REO_TIPO                          º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ReoSx3When()
           
Local lRet		:=	.T.
Local dDtOcor	:=	CtoD("  /  /  ")
Local cTipo		:= 	""

dDtOcor	:=	GdFieldGet("REO_DATA",oGetOcorrencias:nAt,,oGetOcorrencias:aHeader,oGetOCorrencias:aCols)
cTipo	:=	GdFieldGet("REO_TIPO",oGetOcorrencias:nAt,,oGetOcorrencias:aHeader,oGetOCorrencias:aCols)

If !(Empty(dDtOcor) .Or. Empty(cTipo)) 	
	lRet	:=	.F.
EndIf

Return lRet
                                   
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ RegSx3When   º Autor ³ TANIA BRONZERI    º Data ³ 07/11/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When dos Campos REG_CODIGO e REG_ITEM                        º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RegSx3When()
           
Local lRet		:=	.T.
Local cCodigo	:=	GdFieldGet("REG_CODIGO",oGetBens:nAt,,oGetBens:aHeader,oGetBens:aCols)
Local cItem		:= 	GdFieldGet("REG_ITEM"  ,oGetBens:nAt,,oGetBens:aHeader,oGetBens:aCols)

If !(Empty(cCodigo) .Or. Empty(cItem)) 	
	lRet	:=	.F.
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ RemSx3When   º Autor ³ TANIA BRONZERI    º Data ³ 29/01/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ When dos Campos REM_DATA e REM_TIPO                          º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SX3 - X3_When	                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RemSx3When()
           
Local lRet		:=	.T.
Local dDtRecur	:=	CtoD("  /  /  ")
Local cTipo		:= 	""

dDtRecur:=	GdFieldGet("REM_DATA",oGetRecursos:nAt,,oGetRecursos:aHeader,oGetRecursos:aCols)
cTipo	:=	GdFieldGet("REM_TIPO",oGetRecursos:nAt,,oGetRecursos:aHeader,oGetRecursos:aCols)

If !(Empty(dDtRecur) .Or. Empty(cTipo)) 	
	lRet	:=	.F.
EndIf

Return lRet

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ APTLoadExec	³Autor³  Igor Franzoi     ³ Data ³29/06/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Funcao executada a cada rotina (menu) chamado pelo APT		³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³APTLoadExec													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function APTLoadExec()

If FindFunction("SPFLoadExec()")
	SPFLoadExec()
EndIf

Return (Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Re0DtValid	     ³ Autor ³ Claudinei Soares	  ³ Data ³ 01/07/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Data do Processo x Data Julgamento ou x Data Recurso        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Re0DtValid()
             
lValid		:=	.T.
dJulgam		:=	GdFieldGet("RES_JULGAM",oGetSentencas:nAt,,oGetSentencas:aHeader,oGetSentencas:aCols)
dRecurso	:=	GdFieldGet("REM_DATA",oGetRecursos:nAt,,oGetRecursos:aHeader,oGetRecursos:aCols)

dProcesso	:=	IIF (EMPTY(M->RE0_DTPROC),CTOD("//"),M->RE0_DTPROC)

IF ( !EMPTY ( dJulgam )) .OR. (!EMPTY(dRecurso))
	IF (dJulgam < dProcesso) .OR. (dRecurso < dProcesso)
		Aviso(STR0002, STR0034, { "OK" } ) // "Atencao!"###""A data do Processo deve ser menor que a data do Julgamento ou do Recurso."
		lValid := .F.  
	EndIF     
EndIF

Return lValid

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ReSDtValid    	 ³ Autor ³ Claudinei Soares	  ³ Data ³ 01/07/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Data Julgamento ou Data Recurso x Data do Processo          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	  		           	 	 	  	 	 	 	 	 	 	      ³±±
±±³			 ³    	 	 	 	 	 	 	 	 	 	 	 	 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ APTA100        ³			        	 	 		 	 	 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ReSDtValid()
             
lValid		:=	.T.
dProcesso	:=	IIF (EMPTY(M->RE0_DTPROC),CTOD("//"),M->RE0_DTPROC)
dJulgam		:=	IIF (EMPTY(M->RES_JULGAM),dProcesso,M->RES_JULGAM)
dRecurso	:=	IIF (EMPTY(M->REM_DATA),dProcesso,M->REM_DATA)

IF ( !EMPTY ( dJulgam )) .OR. (!EMPTY(dRecurso))
	IF (dJulgam < dProcesso) .OR. (dRecurso < dProcesso)
		Aviso(STR0002, STR0035, { "OK" } ) // "Atencao!"###"A data do Julgamento ou do Recurso não pode ser menor que a data do Processo."
		lValid := .F.  
	EndIF     
EndIF

Return lValid

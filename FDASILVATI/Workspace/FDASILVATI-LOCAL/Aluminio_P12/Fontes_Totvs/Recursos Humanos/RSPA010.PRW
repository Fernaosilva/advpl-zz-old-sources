#Include "Protheus.ch"
#Include "Folder.ch"
#Include "font.ch"
#Include "colors.ch"   
#Include "RSPA010.CH"

Static lRs010ValPE 	:= ExistBlock( "Rs010ValPE" )
Static lRspChkCPF	:= ExistBlock( "RspChkCPF" )
Static lRspAltLeg	:= ExistBlock("RspAltLeg")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RSPA010  ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de cadastramento do curriculo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSPA010()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson G.R.³24/08/04³xxxxxx³Redimensionar tela conforme config. video.³±±
±±³Emerson G.R.³30/11/04³075815³Nao estava gravando o Grupo quanto usuario³±±
±±³			   ³		³	   ³nao mudava de Folder antes da confirmacao.³±±
±±³Emerson G.R.³18/03/05³xxxxxx³Funcao para retornar Nivel de cursos.	  ³±±
±±³Emerson G.R.³02/05/05³079680³Tratamento de campos QR_VAGA e QR_DATA,   ³±±
±±³			   ³		³	   ³Quando criados pelo usuario.			  ³±±
±±³Emerson G.R.³25/08/05³F-2773³Correcao na consulta SXB da tabela SQQ.   ³±±
±±³Eduardo Ju  ³13/01/06³091502³Correcao da funcao que aciona Legenda  e  ³±± 
±±³			   ³		³	   ³do LinOk da Qualificacao.  			      ³±±
±±³Eduardo Ju  ³16/11/06³111304³Help de campo especifico p/ PaisLoc Mexico³±± 
±±³Eduardo Ju  ³05/01/07³111222³Validacao da Exclusao do Curriculo.       ³±± 
±±³Eduardo Ju  ³14/02/07³116988³Implementacao do Banco de Conhecimento.   ³±± 
±±³Renata Elena|12/04/07³Melhor³Inclusao da funcao MenuDef() p/ versao 10 ³±±  
±±³Joeudo S.F  ³04/06/07³122715³Alteracao da validacao do folder 3	para  ³±±   
±±³			   ³		³	   ³permitir QM_CURSO ou QM_CDCURSO			  ³±±  
±±³Alexandre J.³31/11/07³134303³Alteração da criação da Chave na função   ³±±   
±±³Conselvan   ³	    ³      ³RSP010Fill(), onde retiramos o CriaVar	  ³±±  
±±³            ³	    ³      ³e passamos a alimentar com as variavies   ³±±  
±±³            ³	    ³      ³de memoria que se encontra já carregadas  ³±±  
±±³Alexandre J.³19/11/07³134303³Desenvolvimento na rotina que ajsutará o  ³±±   
±±³Conselvan   ³	    ³      ³arquivo SX3, colocando o campo QG_CURRIC  ³±±  
±±³            ³	    ³      ³para visual.                              ³±±  
±±³Marcelo     |14/02/08|139130|Alteracao do _SET_EPOCH para o ano 1920   ³±±
±±³Raphael Z.  |13/05/08|144461|Criada funcao RSPA010CPF() para validar   ³±±
±±³            |        |      |se os valores digitados no campo de CPF   ³±±
±±³            |        |      |sao compostos apenas por zeros.           ³±±
±±³Leandro Dr  |06/08/08|150612|Ajuste na funcao A010TudOk para validar   ³±±
±±³            |        |      |os valores da pasta curso apenas se for   ³±±
±±³            |        |      |digitado algo na get.                     ³±±
±±³Leandro Dr  |04/09/08|152840|Ajuste para quando utilizar a busca da    ³±±
±±³            |        |      |pasta qualificacoes trazer o campo RECNO  ³±±
±±³            |        |      |com valor ZERO evitando erro na gravacao. ³±±
±±³Leandro Dr. |21/05/09|010713|Ajuste para impedir que curriculo seja    ³±±
±±³            |        |      |cadastrado com codigo existente devido a  ³±±
±±³            |        |      |eventual falha no getsx8num.              ³±±
±±³MauricioMR  |16/06/09|14910/|Realizados ajustes no posicionamento do   ³±±
±±³            |        |2009  |dialogo para permitir acesso/visualizacao ³±±
±±³            |        |      |de todos os campos do curriculo.          ³±±
±±³MauricioMR  |08/07/09|14514/|Incluida validacao do campo QG_DTNASC.    ³±±
±±³            |        |2009  |                                          ³±±
±±³Tatiane V.M.|25/08/09|020388|Compatibilizacao dos fontes  para aumento ³±±
±±³            |        |  2009| do campo filial e gestão corporativa.    ³±±
±±³Alex        |22/10/09|025833|Adaptação da Gestão corporativa           ³±±
±±³            |        |  2009|Respeitar o grupo de campos de filiais.   ³±±
±±³Allyson M.  ³18/01/09³028791³Criado PE RspChkCPF que permite criar     |±±
±±³            ³        ³--2009³validacao do usuario para o CPF.	      ³±±
±±³Allyson M.  ³23/02/10³03175/³Adicionado a funcionalidade do Construtor |±±
±±³            ³        ³--2010³de filtro p/ a Exclusao de CVs em Grupo.  ³±±
±±³Allyson M.  ³22/03/10³06255/³Criado PE Rs010ValPE que permite validar a³±±
±±³            ³        ³--2010³inclusao do curriculo.				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alceu P.    ³22/10/10³00000022838/2010³Ajuste de descrição para o campo QG_RG de RCF para ³±±
±±³		       ³        ³                ³IMSS, para o país México.                          ³±±
±±³Emerson Camp³11/12/10³00000027944/2010³Ajuste para nova interface 11. Com a aplicação do  ³±±
±±³		       ³        ³                ³parametro MV_ECMFTPP que afirma ser a versão 11.5  ³±±
±±³		       ³        ³                ³do Protheus                                        ³±±
±±³Alceu P.    ³20/12/10³00000022863/2010³Ajuste no valid dos campos QG_ANOCHEG, QG_NACIONA e³±±
±±³		       ³        ³                ³QG_NATURAL para o preenchimento correto dos campos.³±±
±±³Alceu P.    ³27/12/10³00000022839/2010³Ajuste no valid dos campos QG_CIC, para validacao  ³±±
±±³		       ³        ³                ³do campo RFC.                                      ³±±
±±³Alex Fagunde³16/03/11³00000006503/2011³Ajuste no valid dos campos QG_CIC, para a Localiza-³±±
±±³		       ³        ³                ³cao da Bolivia.                                    ³±±
±±³Emerson Camp³18/07/11³00000017079/2011³Ajuste para nova interface 11. Com a aplicação do  ³±±
±±³		       ³        ³                ³parametro MV_ECMFTPP que afirma ser a versão 11.5  ³±±
±±³		       ³        ³                ³do Protheus                                        ³±±
±±³Emerson Camp³22/07/11³00000017996/2011³Ajuste na tela de inclusao do currículo            ³±±
±±³Emerson Camp³26/07/11³00000011041/2011³Ajuste em R010Grupo() p/ so trazer a descricao do  ³±±
±±³		       ³        ³                ³grupo quando o campo do codigo estiver preenchido. ³±± 
±±³Claudinei S.³07/12/11³00000031338/2011³Ajuste na validação do campo QG_NACIONA, e na      ³±±
±±³		       ³        ³          TEDBAI³função MsgAnoCheg(), para a Bolivia.               ³±± 
±±³R.Berti     ³14/12/11³TECRDR          ³MEX: Ajuste pictures p/ QG_ULTSAL, QG_PRETSAL      ³±± 
±±³Claudinei S.³22/12/11³00000033027/2011³Adicionada função DtNasRFC para comparar a         ³±±
±±³            ³        ³          TEFQBL³data de nascimento com o RFC para o Mexico         ³±±
±±³Gustavo M.  ³07/03/12³00000005812/2012³Ajuste p/ identificar quando o reg. esta excluido. ³±±
±±³R.Berti     ³16/04/12³TESHQJ          ³ARG: Ajuste X3_VALID de QG_CIC (=RA_CIC). 		 ³±±
±±³Gustavo M.  ³20/04/12³TEUAOM			 ³Verificacão do modo de acesso das tabelas.		 ³±±
±±³Leandro Dr. ³10/05/12³TEXHZZ			 ³Ajuste do dicionario para o Uruguai.      		 ³±±
±±³Leandro Dr. |31/08/12|TFQTJ5          |Ajuste para que o SET EPOCH ocorra no WHEN         ³±±
±±³            |        |                |e VALID dos campos do tipo DATA.                   ³±±
±±³Fabio G.    |14/11/12|TGBEML			 |Ajuste dos campos MEMO1 E MEMO2 nao gerar Error.log³±±
±±³            |        |      			 |quando os campos estiverem como "Nao Usados" na	 ³±±
±±³            |        |      	         |Inclusao de Curriculos. 				 		     ³±±
±±³Gustavo M.  |10/12/12|TGGJMT			 |Ajuste para permitir alteracao no folder 5  		 ³±±
±±³            |        |      			 |(Avaliacao).										 ³±±
±±³Fabio G.    |05/02/13|TGNCLH			 |Ajuste na funcao A010F4() para validacao de Consul-³±±
±±³            |        |      			 |tas e questionario utilizando F4.					 ³±±
±±³Luis Artuso |22/02/13|TGRRAN			 |Ajuste para permitir a gravacao de testes no folder³±±
±±³            |        |      			 |5 (avaliacao),quando os itens  forem cadastrados   ³±±
±±³            |        |      			 |fora de ordem.          							 ³±±
±±³Gustavo M.  |25/02/13|TGENO0			 |Ajuste para melhorar a perfomance ao incluir um cu-³±±
±±³            |        |      			 |rriculum.											 ³±±
±±³Luis Artuso |13/03/13|TGUW53			 |Ajuste para permitir a gravacao de testes no folder³±±
±±³            |        |      			 |5 (avaliacao),quando os itens  forem cadastrados   ³±±
±±³            |        |      			 |fora de ordem.          							 ³±±
±±³Claudinei S.|12/04/13|TGW978   		 |Ajuste no inic. padrao do campo QG_DTCAD, p/ que ao³±±
±±³            |        |      			 |visualizar um curriculo e em seguida cadastrar um  ³±±
±±³            |        |      			 |novo, nao gravar o QG_DTCAD do curric. visualizado.³±±
±±³Fabio G.	   |16/05/13|THCNUC   		 |Ajuste no campo QG_SITUAC para inserir valor como  ³±±
±±³            |        |      			 |disponpivel nas inclusoes.						 ³±±
±±³Claudinei S.|18/07/13|TGFTR3   		 |Ajustado inic. padrao do campo QG_DTNASC, p/ quando³±±
±±³            |        |      			 |visualizar um curriculo e em seguida cadastrar um  ³±±
±±³            |        |      			 |novo, nao gravar QG_DTNASC do curric. visualizado. ³±±
±±³Allyson M.  |19/07/13|THNI49			 |Ajuste p/ permitir a alteracao da senha do curricu-³±±
±±³            |        |      			 |lum atraves da opcao "Alt. senha"					 ³±±
±±³Luis Artuso |23/08/13|THPTSC			 |Ajuste p/ permitir utilizar corretamente o iniciali³±±
±±³            |        |      			 |zador padrao dos campos: QG_DTNASC e QG_DTNASC.    ³±±
±±³            |        |      			 |Foram retirados os ajustes que excluiam o conteudo ³±±
±±³            |        |      			 |do inicializador padrao dos campos acima citados,  ³±±
±±³            |        |      			 |pois o erro estava no preenchimento das variaveis  ³±±
±±³            |        |      			 |de memoria ( que eram carregadas de acordo com o   ³±±
±±³            |        |      			 |curriculum posicionado.                            ³±±
±±³Gustavo M.  |02/09/13|THOOKQ			 |PE RSP10FIL permite filtro do mBrowse.			 ³±±
±±³Luis Artuso |06/09/13|THQGGZ			 |PE RspAltLeg - Exibir legenda customizada  		 ³±±
±±³Fabio G.    |13/09/13|THTWRD			 |Ajuste p/ corrigir error.log na inclusao de novos  ³±±
±±³            |        |      			 |curriculos em Base DBF.							 ³±±
±±³Fabio G.    |30/09/13|THUCJL			 |Ajuste p/ corrigir consulta padrao do campo Vaga na³±±
±±³            |        |      			 | inclusao/alteracao de curriculo e ajuste p/ Gati- ³±±
±±³            |        |      			 | lho do campo QG_VAGA.							 ³±±
±±³Fabio G.    |02/12/13|THZVQJ			 |Ajuste p/ gravar na Aba Avaliacao nova avaliacao c/³±±
±±³            |        |      			 | Teste e Topicos repetidos com vagas diferentes.   ³±±
±±³Luis Artuso |22/01/14|TIFQN2			 |Ajuste para permitir incluir Curriculum com CPF em ³±±
±±³            |        |      			 |branco.                                            ³±±
±±³Mariana M.  |13/03/14|TIKQ62   		 |Inclusao da funçao FNOMERFC para tratamento de cam-³±±
±±³            |        |      			 |pos do México										 ³±±
±±³Claudinei S.|08/04/14|TILWRM   		 |Retornada a validacao anterior da A010F4() para    ³±±
±±³            |        |      			 |evitar erro pressionando F4 fora da aba avaliacao. ³±±
±±³Claudinei S.|29/04/14|TPHINT   		 |Ajuste em RSP010Rot() para nao validar o RCF(CPF)  ³±±
±±³            |        |      			 |na primeira tela pois nao existem dados suficientes³±±  
±±³            |        |      			 |para a validacao nesta tela MEX.                   ³±±
±±³Fabio G.    |13/05/14|TPIKW5			 |Ajuste na SX3 do campo QG_NOTA p/ inibir preenchi- ³±±
±±³            |        |      			 |mento direto do campo.							 ³±±
±±³Emerson Camp|13/06/14|TPWQVG    	     |Ajuste na SX3 do campo QG_QTDEFIL p/ corrigir inici³±±
±±³            |        |      			 |alizador padrão que esta incorreto                 ³±±
±±³Renan Borges|26/11/14|TQUSU3    	     |Criada nova chave no SXE e SXF para gerar a numera-³±±
±±³            |        |      			 |ção sequencial da tabela de curriculos corretamente³±±
±±³Henrique V. |16/04/15|TSBOZF   		 |Ajuste na função RS010Nivel para que não ocorra    ³±±
±±³            |        |      			 |errorlog no momento de realizar Pesquisa de Cursos ³±±
±±³            |        |      			 |com Nível                                          ³±±
±±³Cícero Alves|09/06/15|TSG480   		 |Adicionada a opção Aprendiz ao campo tipo de 		 ³±±
±±³            |        |      			 |Curriculo											 ³±±
±±³Matheus M   |30/06/15|TSORKI   		 |Ajuste na SX3 do campo QG_CODFUN para que seja 	 ³±±
±±³            |        |      			 |gerada a descrição do cargo.						 ³±±
±±³Henrique V. |08/07/15|TSORKI   		 |Ajuste na SX3 do campo QG_CODFUN               	 ³±±
±±³Matheus M.  |18/03/16|TUNE10   		 |Ajuste para não gerar errorLog ao clicar no Lookup ³±±
±±³            |        |      			 |sem alimentar a variável de pesquisa.				 ³±±
±±³Marcos Cout.|02/12/16|100465   		 |Ajustes para correção de Error.Log ao realizar a	 ³±±
±±³            |        |      			 |consulta <F3> na Consulta Genérica da tabela SQM	 ³±±
±±³Paulo O     |16/03/17|MRH-7644  		 |Ajustes para correção de Error.Log ao realizar 	 ³±±
±±³Inzonha     |        |      			 |alterações em outra aba após incluir avaliação	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±  
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function RSPA010( cAlias , nReg , nOpc )      
Local aCores 	:= {}
Local lExistOpc	:= ( ValType( nOpc ) == "N" )
Local cFilSQG   := "" 

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

Private cCadastro := OemToAnsi(STR0006) //"Curriculos"
Private lAtu

IF !ValidArqRsp()
	
	//Cria o tipo de curriculo "Aprendiz"
	ajustaTPCURRI() 

	AcertHlp()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³DOCRSP:                                                    	 ³
	//³ 	As cores definidas na mBrowse depende do campo QG_SITUAC.³
	//³   Foram definidas da seguinte maneira:                  	 ³
	//³   001 - VERDE         005 - LARANJA                     	 ³
	//³   002 - VERMELHO      006 - MARROM                      	 ³
	//³   003 - AMARELO       007 - PINK                        	 ³
	//³   004 - CINZA         e acima de 007 - PRETO            	 ³
	//³   					  FUN - AZUL				          	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCores  := { 	{ "SQG->QG_SITUAC=='001'",'BR_VERDE' 	},;
					{ "EMPTY(SQG->QG_SITUAC)",'BR_VERDE' 	},;
					{ "SQG->QG_SITUAC=='002'",'DISABLE' 	},;
					{ "SQG->QG_SITUAC=='003'",'BR_AMARELO' 	},;
					{ "SQG->QG_SITUAC=='004'",'BR_CINZA' 	},;
					{ "SQG->QG_SITUAC=='005'",'BR_LARANJA' 	},;
					{ "SQG->QG_SITUAC=='006'",'BR_MARROM' 	},;
					{ "SQG->QG_SITUAC=='007'",'BR_PINK' 	},;
					{ "SQG->QG_SITUAC=='FUN'",'BR_AZUL' 	},;
					{ "Val(SQG->QG_SITUAC) ==008",'BR_PRETO'} }
	If ( lRspAltLeg )
		aCores := ExecBlock("RspAltLeg" , .F. , .F. , { aCores , {}} )
	EndIf	
	
	//AjustaSx3 do campo QG_RESERV      
	If cPaisLoc == "MEX"
		AjustaSx3Mex()
		AjustaHelp()
	EndIf      
	
	//Ajuste no Valid do campo QG_CIC para a Localização Bolivia 
	If cPaisLoc == "BOL"
		AjustaSx3Bol()
	EndIf
	
	//Alteracao campos no SX3
	AcertSX3()
	AcertSX7()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para incluir outras opcoes no Menu.                                ³
	//³Variaveis que podem ser Usadas                                                      ³
	//³aRotina = Opcoes menu 															   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("RSP10ROT")
	   ExecBlock("RSP10ROT",.F.,.F.)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE 						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SQG")
	DbSetOrder(1)
	
	IF ( lExistOpc ) //Rotina chamada por outro programa (Rspa090)
		Rsp010Rot( cAlias , nReg , nOpc )
	Else
		If ExistBlock("RSP10FIL")
		   cFilSQG	:= ExecBlock("RSP10FIL",.F.,.F.)
		Endif
		mBrowse( 6, 1, 22, 75, "SQG" ,,,,,, aCores,,,,,,,,cFilSQG)
	EndIf
	
	DbSelectArea("SQG")
	DbSetOrder(1)
	
EndIF

//Retorna o SET EPOCH padrao do framework
If(FindFunction( "RetPadEpoch" ))
	RetPadEpoch()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RSP010Rot³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para controle dos dados do curriculo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSP010Rot(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo 								  ³±±
±±³ 		 ³ ExpN1 = Numero do registro								  ³±±
±±³ 	 	 ³ ExpN2 = Numero da opcao Selecionada						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSP010Rot(cAlias1,nReg,nOpcx)
Local bCampo	:= { |nCPO| Field(nCPO) }
Local aSaveArea	:= GetArea()
Local nControl	:= 0
Local aPages	:= {}
Local aTitles	:= {}
Local aVar		:= {}
Local oDlgFolder
Local oNome
Local ni		:= 0
Local oF4
Local cF4 		:= STR0007 //"<F4> Consulta Teste"
Local oSay01
Local oBtn
Local oFont
Local oGrupo
Local oDesc
Local lGetd		:= .F.
Local lVerFat	:= .T.
Local nGrava 	:= 3
Local nOpcFolder:= 0
Local nOpcLbx	:= 0
Local cParada 	:= ""
Local cCodSQG   := ""
Local cPathSQG  := ""
Local nCodSQG   := 0

//Variaveis para verificar Duplicidade de Curriculo
Local oDlg1		
Local nOpca		:= 0
Local aCpos		:= {"QG_NOME", "QG_RG", "QG_CIC"}
Local lRet		:= .T.  
Local nOp		:= 0
Local cCurr2	:= ""
Local cNome2	:= ""
Local cRg2		:= ""
Local cCic2		:= ""
Local cNomVal	:= ""
Local cNomPic	:= ""
Local cRgVal	:= ""
Local cRgPic	:= ""
Local cCicVal	:= ""
Local cCicPic	:= ""

//Variaveis consideradas apenas no Mexico
Local cDat2		:= ""
Local cSex2		:= ""
Local dDatVal	:= ""
Local dDatPic	:= ""
Local cSexVal	:= ""
Local cSexPic	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar 1ª tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdv7Size		:= {}
Local aInfo7AdvSize	:= {}
Local aObj7Size		:= {}
Local aObj7Coords	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para Dimensionar 2ª Tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aEnchCoords	:= {}
Local aGetDCoords	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize3		:= {}
Local aInfoAdvSize3	:= {}
Local aObjSize3		:= {}
Local aObjCoords3	:= {}
Local aGDCoord3		:= {}

Local lOneColumn 	:= .F.

Local aButtons		:= {}	// Armazena os Botoes a serem inclusos na Enchoice
Local aRSP010But	:= {}	// Armazena os Botoes inclusos apartir do Ponto de Entrada
Local nX					// Variavel utilizada no ForNext  

Local oPanel				// Variavel para posicionar os objetos da tela
Local oPanel2 				// Variavel para posicionar os objetos da tela
Local bSet15		:= {|| }
Local bSet24		:= {|| }
Local aAdv1Size		:= {}
Local aInfo1AdvSize	:= {}
Local aObj1Size		:= {}	
Local aObj1Coords 	:= {}
	
Local aAdv2Size		:= {}
Local aInfo2AdvSize	:= {}
Local aObj2Size		:= {}	
Local aObj2Coords 	:= {}
	
Local aAdv3Size		:= {}
Local aInfo3AdvSize	:= {}
Local aObj3Size		:= {}	
Local aObj3Coords 	:= {}
	
Local aAdv4Size		:= {}
Local aInfo4AdvSize	:= {}
Local aObj4Size		:= {}	
Local aObj4Coords 	:= {}
	
Local aAdv5Size		:= {}
Local aInfo5AdvSize	:= {}
Local aObj5Size		:= {}	
Local aObj5Coords 	:= {}
	
Local aAdv6Size		:= {}
Local aInfo6AdvSize	:= {}
Local aObj6Size		:= {}	
Local aObj6Coords 	:= {}
Local aAreaSQG		:= {}
Local nRecno		:= 0
Local cRetSqlName	:= ""
Local cDriver		:= __cRDD

Private cNome		:= ""
Private oFolder
Private aTela[0][0]
Private aGets[0]
Private aCols		:= {}
Private aHeader 	:= {}
Private oFont1
Private oGet01
Private oGet02
Private oGet03
Private oGet04
Private oLbx
Private cLbx		:= ""
Private aLbx		:= {}
Private nOpcao 		:= nOpcx
Private cVarTopico  := ""
Private cDescGrupo	:= ""
Private cGrupo		:= CriaVar("QG_GRUPO")
Private cAntGrupo	:= CriaVar("QG_GRUPO")
Private lOk			:= .F.
Private oBtnF       
Private cSXBFator	:= ""
Private aListPast	:= Array(5)

//Rotina proveniente do TCFA040 nao esta com aRotina carregado
If IsInCallStack("TCFA040")	
	Private aRotina := MenuDef()		
EndIf

//	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//	³ Matriz aListPast 					³
//	³									³
//	³- Historico Profissional			³
//	³ [2][1] aHeader GetDados 01		³
//	³ [2][2] aCols GetDados 01			³
//	³									³
//	³- Cursos / Escolaridade			³
//	³ [3][1] aHeader GetDados 02		³
//  ³ [3][2] aCols GetDados 02  	   	³
//	³									³
//	³- Qualificacoes do Curriculo		³
//	³ [4][1] aHeader GetDados 03		³
//	³ [4][2] aCols GetDados 03			³
//	³									³
//	³- Avaliacao do Curriculo			³
//	³ [6][1] aHeader GetDados 04		³
//  ³ [6][2] aCols GetDados 04  	   	³
//	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aSvGetD		:= {}

//****************************************************************************************************************
//Ponto de Entrada para adicionar Botoes na EnchoiceBar
//****************************************************************************************************************
if ExistBlock("RSP010But")
	aRSP010But := ExecBlock("RSP010But",.F.,.F.)
	for nX := 1 to len( aRSP010But )
		aAdd( aButtons, aRSP010But[nX] )
	next nX
endif

Aadd(aSvGetD,{{},{},1,{}})

// Verifica se existem todos os fatores no SQV.
If 	nOpcao == 4 
	Processa({||Rs010VerF(@lVerFat,SQG->QG_FILIAL,SQG->QG_CURRIC)},OemToAnsi(STR0040)) //"Aguarde... Verificando Fat. Avaliacao no Cad. Geral Avaliacao"         
	If !lVerFat
		MsgAlert(STR0052, STR0047)	// "Na pasta de Qualificacoes do Candidato possui Fatores que nao se encontram no Cadastro de Fatores de Avaliacao Geral. Favor verificar."###"Atencao"
	EndIf	
EndIf
	
// 1 - aHeader
// 2 - aCols
// 3 - n
// 4 - chave

DbSelectArea("SX2")
DbSeek('SQG')
cPathSQG:= SX2->X2_PATH

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura‡Æo da Enchoice  - Folder 01				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SQG")
DbSetOrder(1)

If ( INCLUI )
	// Forca EOF() para nao gravar em memoria o conteudo do curriculum posicionado.
	aAreaSQG	:=	SQG->( GetArea() )
	nRecno		:=	SQG->( LastRec() ) 
	SQG->( dbGoTo(++nRecno) )
EndIf

#IFNDEF TOP
	cRetSqlName	:= RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )
#ELSE
	cRetSqlName := (Alltrim(cPathSQG)+RetSqlName( "SQG" )+"\3")
#ENDIF

For nI := 1 To FCount()
	M->&(Eval(bCampo,nI)) := FieldGet(nI)
	lInit := .F.
	
	If ( nOpcao == 3 )		// inclusao
		If ( ExistIni(Eval(bCampo,nI)) )
			lInit := .T.
            
			If ( Eval(bCampo,nI) == "QG_CURRIC" ) 
				nCodSQG:= (Val(GetSXENum("SQG","QG_CURRIC",xFilial('SQG')+cRetSqlName)))
				cCodSQG:= STRZero(nCodSQG,6)  
				M->&(Eval(bCampo,nI)):= cCodSQG 
			Endif
				    			
			If ( ValType(M->&(Eval(bCampo,nI))) == "C" )
				M->&(Eval(bCampo,nI)) := Padr(M->&(Eval(bCampo,nI)),SX3->X3_TAMANHO)
			Else 
				If ( ValType(M->&(Eval(bCampo,nI))) == "D" )
					M->&(Eval(bCampo,nI)) := SX3->&X3_RELACAO					
				EndIf	
			Endif
			If ( M->&(Eval(bCampo,nI)) == NIL )
				lInit := .F.
			EndIf
			
		EndIf
		If ( ! lInit )
			If ( ValType(M->&(Eval(bCampo,nI))) == "C" )
				M->&(Eval(bCampo,nI)) := Space(Len(M->&(Eval(bCampo,nI))))
			ElseIf ( ValType(M->&(Eval(bCampo,nI))) == "N" )
				M->&(Eval(bCampo,nI)) := 0
			ElseIf ( ValType(M->&(Eval(bCampo,nI))) == "D" )
				M->&(Eval(bCampo,nI)) := Ctod("  /  /  ")
			ElseIf ( ValType(M->&(Eval(bCampo,nI))) == "L" )
				M->&(Eval(bCampo,nI)) := .F.
			EndIf
		EndIf
	EndIf
Next

If ( INCLUI )
	RestArea(aAreaSQG)
EndIf

If nOpcao # 3			// #Inclusao
	cGrupo	  := SQG->QG_GRUPO
	cAntGrupo := SQG->QG_GRUPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Evitar duplicidade de Curriculos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Else                      
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdv7Size		:= MsAdvSize( , .T., 50)
	aInfo7AdvSize	:= { aAdv7Size[1] , aAdv7Size[2] , aAdv7Size[3] , aAdv7Size[4] , 10 , 5 }					 
	aAdd( aObj7Coords , { 000 , 020 , .T. , .F. } )	
	aAdd( aObj7Coords , { 000 , 020 , .T. , .F. } )
	aAdd( aObj7Coords , { 000 , 020 , .T. , .F. } )
	aAdd( aObj7Coords , { 000 , 020 , .T. , .F. } )
	aAdd( aObj7Coords , { 000 , 000 , .T. , .T. } )
	aObj7Size	:= MsObjSize( aInfo7AdvSize , aObj7Coords )
	
	SETAPILHA()
	DEFINE MSDIALOG oDlg1  FROM aAdv7Size[7],0 TO aAdv7Size[6],aAdv7Size[5] TITLE OemToAnsi(STR0006)OF oMainWnd  PIXEL//"Curriculos"
		
	dbSelectArea("SX3") 
	dbSetOrder(2)

	dbSeek("QG_CURRIC") 
	cCurr2 := AllTrim(X3Titulo())                    
		
	dbSeek("QG_NOME")
	cNome2 	:= AllTrim(X3Titulo())
	cNomVal	:= X3_VALID	
	cNomPic	:= X3_PICTURE
	@ aObj7Size[2,1],aObj7Size[2,2] 	SAY cNome2 PIXEL		//"Nome"
	@ aObj7Size[2,1],aObj7Size[2,2]+35 MSGET M->QG_NOME VALID &cNomVal PICTURE cNomPic PIXEL SIZE 100,7
    
 	If cPaisLoc=="PTG"
		dbSeek("QG_CIC") 
		cCic2 	:= AllTrim(X3Titulo())
		cCicVal	:= X3_VALID	
		cCicPic	:= X3_PICTURE
		@ aObj7Size[3,1],aObj7Size[3,2] SAY cCic2 PIXEL		//"CPF"
		@ aObj7Size[3,1],aObj7Size[3,2]+35 MSGET M->QG_CIC VALID RSPA010CPF(M->QG_CIC,cCicVal) PICTURE cCicPic PIXEL SIZE 50,7   		
	Else
		dbSeek("QG_RG")
		cRg2 	:= AllTrim(X3Titulo())
		cRgVal	:= X3_VALID	
		cRgPic	:= X3_PICTURE
		@ aObj7Size[3,1],aObj7Size[3,2] SAY cRg2 PIXEL		//"R.G."
		@ aObj7Size[3,1],aObj7Size[3,2]+35 MSGET M->QG_RG VALID &cRgVal PICTURE cRgPic PIXEL SIZE 50,7
					       
		dbSeek("QG_CIC") 
		cCic2 	:= AllTrim(X3Titulo())
		cCicVal	:= If (cPaisloc == "MEX", "", X3_VALID	)
		cCicPic	:= X3_PICTURE
		@ aObj7Size[4,1],aObj7Size[4,2] SAY cCic2 PIXEL		//"CPF"
		@ aObj7Size[4,1],aObj7Size[4,2]+35 MSGET M->QG_CIC VALID RSPA010CPF(M->QG_CIC,cCicVal) PICTURE cCicPic PIXEL SIZE 50,7   	
	Endif					
	ACTIVATE MSDIALOG oDlg1 ON INIT (EnchoiceBar(oDlg1, {|| nOpca:= 1,oDlg1:End() },{||nOpca:=2,oDlg1:End()})) CENTERED
	SETAPILHA()
    
	If nOpca == 1
	
		lRet := .T.
		dbSelectArea("SQG")
		dbSetOrder(3)
		If !Empty(M->QG_CIC) .and. dbSeek(xFilial("SQG")+M->QG_CIC)
			lRet := .F.
	    EndIf

		If lRet    
			dbSetOrder(2)	
			If !Empty(M->QG_RG) .And. dbSeek(xFilial("SQG")+M->QG_RG)
				lRet := .F.
			EndIf
		EndIf
			 
		If lRet		
			dbSetOrder(5)
			If !Empty(M->QG_NOME) .And. dbSeek(xFilial("SQG")+M->QG_NOME)
				lRet := .F.
			EndIf
	    EndIf

		If !lRet        
			
			nOp := Aviso(OemToAnsi(STR0047),;	//"Atencao"
					OemToAnsi(STR0050)+"   "+;	//"Informacoes ja estao cadastradas em outro curriculo: "
					cCurr2+": "	+SQG->QG_CURRIC+"   "+;
					cNome2+": "	+SQG->QG_NOME 	+"   "+;
					cRg2+": "	+SQG->QG_RG 	+"   "+;
					cCic2+": "	+SQG->QG_CIC	,;
					{STR0049,STR0003})  //"Abandonar"###"Incluir"]
				
			If nOp == 1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Restaura Arquivos							   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If __lSX8
					RollBackSX8()
				EndIf					

				DbSelectArea("SQG")
				DbSetOrder(1)			
				RestArea(aSaveArea)
				Return
			EndIf
		EndIf

	Else	// Tecla Cancela 
		If __lSX8
			RollBackSX8()
		EndIf			
		
		Return	 
		
    EndIf               

	DbSelectArea("SQG")
	DbSetOrder(1)
	
	aTela	:= {}
	aGets	:= {}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura variaveis do Objeto Folder				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aTitles,OemtoAnsi(STR0008)) //"&Dados Curriculo"
Aadd(aPages,"HEADER")
nControl++

Aadd(aTitles,OemtoAnsi(STR0009)) //"&Hist. Profissional"
Aadd(aPages,"HEADER")
nControl++

Aadd(aTitles,OemtoAnsi(STR0010)) //"&Cursos"
Aadd(aPages,"HEADER")
nControl++

Aadd(aTitles,OemtoAnsi(STR0011)) //"&Qualificacao"
Aadd(aPages,"HEADER")
nControl++

Aadd(aTitles,OemtoAnsi(STR0012)) //"&Avaliacao"
Aadd(aPages,"HEADER")
nControl++

If nOpcao == 3			// Inclusao
	cNome 	:=""
EndIf
                 
If nOpcao # 2			// Visual
	lGetD :=.T.
EndIf


Set Key VK_F4 To A010F4()

SETAPILHA()
DEFINE FONT oFont1 NAME "Arial Negrito" SIZE 0, -11

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 010 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T., .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )		//Cabeçalho e TFolder
 
aAdv1Size		:= MsAdvSize(.F.)
aInfo1AdvSize	:= { 1 , 1 , aAdv1Size[3] , aAdv1Size[4] , 5 , 5 }
aAdd( aObj1Coords , { 000 , 000 , .T. , .T. } )
aObj1Size		:= MsObjSize( aInfo1AdvSize , aObj1Coords ) 	//MsMGet Inicial

aAdv2Size    	:= MsAdvSize(.F.)
aInfo2AdvSize   := { 0 , 0 , aAdv2Size[3] , aAdv2Size[4] , 5 , 5 }
aAdd( aObj2Coords , { 000 , 000 , .T. , .T. } )
aObj2Size 		:= MsObjSize( aInfo2AdvSize , aObj2Coords ) 	//Segunda e Terceira abas (Hist. Profissional/Cursos)


aAdv3Size    	:= MsAdvSize(.F.)
aInfo3AdvSize   := { 0 , 0 , aAdv3Size[3] , aAdv3Size[4] , 5 , 5 }
aAdd( aObj3Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj3Coords , { 000 , 000 , .T. , .T. } )
aObj3Size 		:= MsObjSize( aInfo3AdvSize , aObj3Coords ) 	//Quarta aba (Qualificacao) 

aAdv4Size    	:= MsAdvSize()
aInfo4AdvSize   := { 0 , 0 , aAdv4Size[3] , aAdv4Size[4] , 5 , 5 }
aAdd( aObj4Coords , { 050 , 000 , .T. , .T. } )
aAdd( aObj4Coords , { 005 , 000 , .F. , .T. } )
aAdd( aObj4Coords , { 050 , 000 , .T. , .T. } )
aObj4Size 		:= MsObjSize( aInfo4AdvSize , aObj4Coords, , .T. ) 	//Quinta aba (Avaliacao)

aAdv5Size    	:= aClone(aObj4Size[1])
aInfo5AdvSize   := { aAdv5Size[2] , aAdv5Size[1] , aAdv5Size[4] , aAdv5Size[3] , 5 , 5 }
aAdd( aObj5Coords , { 000 , 000 , .T. , .T., .T. } )
aAdd( aObj5Coords , { 000 , 010 , .T. , .F. } )
aObj5Size 		:= MsObjSize( aInfo5AdvSize , aObj5Coords )

aAdv6Size    	:= aClone(aObj4Size[3])
aInfo6AdvSize   := { aAdv6Size[2] , aAdv6Size[1] , aAdv6Size[4] , aAdv6Size[3] , 5 , 5 }
aAdd( aObj6Coords , { 000 , 000 , .T. , .T. } )
aAdd( aObj6Coords , { 000 , 010 , .T. , .F. } )
aObj6Size 		:= MsObjSize( aInfo6AdvSize , aObj6Coords )

DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM  aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
  
@ aObjSize[1,1],aObjSize[1,2] SAY oNome PROMPT cNome		SIZE 300	,10 OF oPanel PIXEL

oFolder := TFolder():New(aObjSize[2,1],aObjSize[2,2],aTitles, aPages,oDlgFolder,,,, .T., .T.,aObjSize[2,3] 	,aObjSize[2,4]	,)
oFolder:bSetOption:={|nAtu| A010Muda(nAtu,oFolder:nOption,oNome)}

For nI := 1 to Len(oFolder:aDialogs)
	oFolder:aDialogs[nI]:oFont := oDlgFolder:oFont
Next

oFolder:aPrompts[1] := STR0008 //"&Dados Curriculo"
oFolder:aPrompts[2] := STR0009 //"&Hist. Profissional"
oFolder:aPrompts[3] := STR0010 //"&Cursos"
oFolder:aPrompts[4] := STR0011 //"&Qualificacao"
oFolder:aPrompts[5] := STR0012 //"&Avaliacao"

PUBLIC nLastkey

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura‡Æo da GetDados - Folder 05				 ³
//³ *** Avaliacao do Curriculo               			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aHeader  := {}
aCols    := {}
  
aListPast[5]:=	RSP010Fill(5,nOpcx)
A010SQR(nOpcx)

@ aObj4Size[1,1], aObj4Size[1,2] TO aObj4Size[1,3]-55, aObj4Size[1,4] LABEL "" OF oFolder:aDialogs[5] PIXEL
 
@ aObj5Size[1,1], aObj5Size[1,2] LISTBOX oLbx VAR cLbx FIELDS HEADER;
				  	OemtoAnsi(STR0013),; 				//1 "Teste"
					OemtoAnsi(STR0014),; 				//2 "Descricao Teste"
					OemtoAnsi(STR0015),; 				//3 "Topico"
					OemtoAnsi(STR0016),; 				//4 "Descricao Topico"
					OemtoAnsi(STR0017),; 				//5 "Resultado"
					OemtoAnsi(STR0018),;  				//6 "Situacao"
					OemtoAnsi(STR0065),;			    //7 "Vaga"
					OemtoAnsi(STR0066);			        //8 "Data"
				 SIZE aObj5Size[1,3],aObj5Size[1,4]-55 OF oFolder:aDialogs[5]; 
				ON CHANGE (nPos:=oLbx:nAt,A010AtuGD(nPos,1)) PIXEL
												
oLbx:SetArray(aLbx)
oLbx:bLine := { ||  { aLbx[oLbx:nAt,1],aLbx[oLbx:nAt,2],aLbx[oLbx:nAt,3],aLbx[oLbx:nAt,4],Str(Val(aLbx[oLbx:nAt,5]),7,2),aLbx[oLbx:nAt,6],aLbx[oLbx:nAt,7],aLbx[oLbx:nAt,8]}}

If nOpcao == 3 .Or. nOpcao == 4		// Inclusao e Alteracao
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+5  TYPE  4 ENABLE OF oFolder:aDialogs[5] ACTION (aVar:=A010ListBox(oLbx:nAt,1),IIF(!Empty(aVar),A010Acres(oLbx:nAt,oLbx,aVar),)) PIXEL
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+40 TYPE 11 ENABLE OF oFolder:aDialogs[5] ACTION (aVar:=A010ListBox(oLbx:nAt,2),IIF(!Empty(aVar),A010Acres(oLbx:nAt,oLbx,aVar),)) PIXEL
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+75 TYPE 3  ENABLE OF oFolder:aDialogs[5] ACTION (aVar:=A010ListBox(oLbx:nAt,3),IIF(!Empty(aVar),A010Acres(oLbx:nAt,oLbx,aVar),)) PIXEL
Else		// Visualizacao e Exclusao
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+5  TYPE  4 OF oFolder:aDialogs[5] PIXEL
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+40 TYPE 11 OF oFolder:aDialogs[5] PIXEL
	DEFINE SBUTTON FROM aObj5Size[1,4]-40,aObj5Size[1,2]+75 TYPE  3 OF oFolder:aDialogs[5] PIXEL
EndIf
 
 
//--Botaão para poder parar na Enchoice
fBotao(oFolder)

aHeader 	:= aClone(aSvGetD[1][1])
aCols		:= aClone(aSvGetD[1][2])
n			:= aSvGetD[1][3]
@ aObj4Size[3,1], aObj4Size[3,2] TO aObj4Size[3,3]-55, aObj4Size[3,4]-15	LABEL "" OF oFolder:aDialogs[5] PIXEL
											
oGet04		:= MSGetDados():New(aObj6Size[1,1],aObj6Size[1,2],aObj6Size[1,3]-55,aObj6Size[1,4]-15,nOpcao,"A010LinOk","A010TudOk","QR_TESTE",lGetD,,1 , , , ,,,,oFolder:aDialogs[5])
oGet04:oBrowse:lDisablePaint := .T.

oGet04:oBrowse:bValid := {|| A010AtuGD(oLbx:nAt,2,oFolder:nOption) }	// funcao a ser executada qdo. o browse perder o foco.

@ aObj6Size[1,3]-45, aObj6Size[1,2] SAY oF4 PROMPT cF4 SIZE 70,7 OF oFolder:aDialogs[5] FONT oFont1 COLOR CLR_HRED	PIXEL  
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 04 								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aObj3Size[1,1], aObj3Size[1,2] SAY oSay01 PROMPT STR0019 SIZE 20,8 OF oFolder:aDialogs[4] PIXEL//"Grupo:"
@ aObj3Size[1,1], aObj3Size[1,2]+25 MSGET oGrupo;
		VAR cGrupo;
		OF oFolder:aDialogs[4];
		F3 "SQ0";
		WHEN (nOpcao==3 .Or. nOpcao==4 );
		VALID R010Grupo(oDesc,cGrupo,@cDescGrupo,oFolder:nOption);
		SIZE 20,8 PIXEL HASBUTTON

@ aObj3Size[1,1], aObj3Size[1,2]+60 MSGET oDesc VAR cDescGrupo WHEN .F. SIZE 150,8 OF oFolder:aDialogs[4] PIXEL

@ aObj3Size[1,1], aObj3Size[1,2]+220 BUTTON  STR0020 SIZE 45,11 OF oFolder:aDialogs[4]; //"Pesquisar"
		ACTION A010Pesq(oFolder:nOption);
		WHEN (nOpcao==3 .Or. nOpcao==4 ) PIXEL

If nOpcao == 2 .or. nOpcao == 5	 // Na Visualizacao nao estava parando no Folder
	@ 10,10 MSGET cParada WHEN .T.
EndIf

aHeader	:= {}
aCols   := {}
aListPast[4]:=	RSP010Fill(4,nOpcx)   
aHeader := aClone(aListPast[4][1])
aCols	:= aClone(aListPast[4][2])
n		:= 1	
oGet03  := MSGetDados():New(aObj3Size[2,1],aObj3Size[2,2],aObj3Size[2,3]-55,aObj3Size[2,4]-15,nOpcao,"A010LinOk","A010TudOk",,lGetD,,1,,,,,,,oFolder:aDialogs[4])
oGet03:oBrowse:lDisablePaint := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura‡Æo da GetDados - Folder 03				 ³
//³ *** Cursos do Curriculo                  			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader	:= {}
aCols   := {}   
aListPast[3]:=	RSP010Fill(3,nOpcx)
aHeader := aClone(aListPast[3][1])
aCols	:= aClone(aListPast[3][2])
n		:= 1	
oGet02	:= MSGetDados():New(aObj2Size[1,1],aObj2Size[1,2],aObj2Size[1,3]-55,aObj2Size[1,4]-15,nOpcao,"A010LinOk","A010TudOk",,lGetD,,1,,,,,,,oFolder:aDialogs[3])
oGet02:oBrowse:lDisablePaint := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura‡Æo da GetDados - Folder 02				 ³
//³ *** Historico Profissional               			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
aCols   := {}

aListPast[2]:=	RSP010Fill(2,nOpcx) 
aHeader := aClone(aListPast[2][1])
aCols	:= aClone(aListPast[2][2])
n		:= 1	
oGet01 	:= MSGetDados():New(aObj2Size[1,1],aObj2Size[1,2],aObj2Size[1,3]-55,aObj2Size[1,4]-15,nOpcao,"A010LinOk","A010TudOk",,lGetD,,1,,,,,,,oFolder:aDialogs[2])
oGet01:oBrowse:lDisablePaint := .T.
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Zero()                                                                                

MsMGet():New("SQG",nReg,nOpcao,,,,,{aObj1Size[1,1],aObj1Size[1,2], aObj1Size[1,3]-55,aObj1Size[1,4]-15},,,,,,oFolder:aDialogs[1],,,lOneColumn)

	bSet15 := {|| lOk:=.T.,RspA010ValPE() .And. If(oGet04:TudoOk() .And. Iif(nOpcx == 3 .Or. nOpcx == 4, Obrigatorio(aGets,aTela),.T.),(oGet04:oBrowse:lDisablePaint:=.T.,nGrava:=1,nOpcFolder:=oFolder:nOption,nOpcLbx:=oLbx:nAt,oDlgFolder:End()),.F.)}
 	bSet24 := {|| nGrava:= 0,oDlgFolder:End()}
ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar(oDlgFolder,bSet15,bSet24,, aButtons ) CENTERED
                                                                          
SETAPILHA()

// Grava os dados dos curriculos
If nGrava == 1
    
	cGrupo := M->QG_GRUPO	//Atualizar variavel cGrupo para Gravacao
	Begin Transaction
		A010Grava(nOpcFolder,nOpcLbx)
	End Transaction
	
EndIf

//****************************************************************************************************************
//Ponto de Entrada para Gravacao.
//****************************************************************************************************************
if ExistBlock("RSP010Grv")
	dbSelectArea("SQG")
	ExecBlock("RSP010Grv",.F.,.F., {nGrava, nOpcx})
endif	
	
If nOpcx == 3 .And. __lSX8
	If nGrava ==1
		ConfirmSX8()
	ElseIf nGrava == 0
		RollBackSX8()
	EndIf
EndIf

Set Key VK_F4 To

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Arquivos							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RSP010Exc³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Exclusao de curriculos em Grupo.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSP010Exc(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao Selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSP010Exc(cAlias1,nReg,nOpcx)

Local aSaveArea	:= GetArea()
Local aSays		:= {}
Local aButtons	:= {}
Local nOpca 	:= 0   

Private aFilterExp	:= {} 
Private aRetFiltro	:= {}
Private cCadastro 	:= OemToAnsi(STR0043)		//"Processo de Exclusao de Curriculos em Grupo"
Private nSavRec		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("RSP010",.F.)

/* Retorne os Filtros que contenham os Alias Abaixo */
aAdd( aFilterExp , { "FILTRO_ALS" , "SQG"     	, NIL , NIL } )
/* Que Estejam Definidos para a Função */
aAdd( aFilterExp , { "FILTRO_PRG" , FunName() 	, NIL , NIL    } )

AADD(aSays,OemToAnsi(STR0044) )             // "Este programa tem como objetivo a Exclusao de Grupos de Curriculos"
AADD(aSays,OemToAnsi(STR0045) )             // "de acordo com parametros informados pelo usuario."

AADD(aSays,"")
AADD(aSays,"* " +OemToAnsi(STR0078) +" *")  // "Atencao"
AADD(aSays,OemToAnsi(STR0079))              // "Essa funcionalidade de exclusao em grupo, elimina automaticamente todos"
AADD(aSays,OemToAnsi(STR0080))              // "os curriculos selecionados, alem de todo historico de relacionamento com"
AADD(aSays,OemToAnsi(STR0081))              // "agendas e avaliacoes ja realizadas, em qualquer processo seletivo!"

AADD(aButtons, { 17,.T.,{|| aRetFiltro := FilterBuildExpr( aFilterExp ) } } )
AADD(aButtons, { 5,.T.,{|| Pergunte("RSP010",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
	Processa({|lEnd| RSP010Proc(),STR0043}) //"Processo de Exclusao de Curriculos em Grupo"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Arquivos                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aSaveArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSP010Proc³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento de Exclusao de Curriculos em Grupo.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSP010PROC()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RSPAM010		                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Rsp010Proc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando as Perguntas 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCurDe 		:= mv_par01		// Curriculo De
Local cCurAte		:= mv_par02		// Curriculo Ate
Local cSitDe		:= mv_par03		// Situacao De
Local cSitAte		:= mv_par04		// Situacao Ate
Local dDataDe		:= mv_par05 	// Dt.Cadastro De
Local dDataAte		:= mv_par06		// Dt.Cadastro Ate
   
Local cCurric		:= ""
Local cSqgFilter	:= ""
      
dbSelectArea("SQG")
dbSetOrder(1)
dbSeek(xFilial("SQG")+cCurDe,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os Filtros                                 	 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSqgFilter	:= GpFltAlsGet( aRetFiltro , "SQG" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua Processamento	                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(SQG->(RecCount()))

While ! Eof() .And. SQG->QG_CURRIC >= cCurDe .And. SQG->QG_CURRIC <= cCurAte

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Move Regua Processamento	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0046)		//"Excluindo Curriculos"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste os Parametros 										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	SQG->QG_SITUAC 	< cSitDe	.Or. SQG->QG_SITUAC	> cSitAte	.Or.;
		SQG->QG_DTCAD 	< dDataDe	.Or. SQG->QG_DTCAD		> dDataAte 
								
		dbSelectArea("SQG")
		dbSkip()
		Loop
	Endif		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aplicacao do filtro na tabela SQG.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( cSqgFilter )
 		If !( &( cSqgFilter ) )
			dbSelectArea("SQG")
			dbSkip()
			Loop
 		EndIf
 	EndIf

    cCurric := SQG->QG_CURRIC
    
    // Cursos Candidato    
    dbSelectArea("SQM") 
    dbSetOrder(1)
    dbSeek(xFilial("SQM")+cCurric)
    While !Eof() .And. cCurric == SQM->QM_CURRIC
	    RecLock("SQM",.F.)
	    	dbDelete()
	    MsUnlock()                   
    	dbSkip()
    EndDo
                        
    // Historico Profissional
    dbSelectArea("SQL")
    dbSetOrder(1)
    dbSeek(xFilial("SQL")+cCurric)
    While !Eof() .And. cCurric == SQL->QL_CURRIC
    
   		MSMM(QL_ATIVIDA,,,,2)

   		dbSelectArea("SQL") 
	    RecLock("SQL",.F.)
	    	dbDelete()
	    MsUnlock()         
  		
    	dbSkip()
    EndDo

	// Qualificacoes (Fatores Avaliacao)
    dbSelectArea("SQI")           
    dbSetOrder(1)
    dbSeek(xFilial("SQI")+cCurric)
	While !Eof() .And. cCurric == SQI->QI_CURRIC
	    RecLock("SQI",.F.)
	    	dbDelete()
	    MsUnlock()
    	dbSkip()
    EndDo

	// Agenda de Candidatos
    dbSelectArea("SQD")           
    dbSetOrder(2)
    dbSeek(xFilial("SQD")+cCurric)
	While !Eof() .And. cCurric == SQD->QD_CURRIC
	    RecLock("SQD",.F.)
	    	dbDelete()
	    MsUnlock()
    	dbSkip()
    EndDo
                           
	// Avaliacoes 
    dbSelectArea("SQR")           
    dbSetOrder(1)
    dbSeek(xFilial("SQR")+cCurric)
	While !Eof() .And. cCurric == SQD->QD_CURRIC
	
		MSMM(QR_MRESPOS,,,,2)
		
	    RecLock("SQR",.F.)
	    	dbDelete()
	    MsUnlock()
    	dbSkip()
    EndDo
    
    //Candidatos      
   	dbSelectArea("SQG")
   	MSMM(QG_ANALISE,,,,2)
	MSMM(QG_EXPER,,,,2)
	
	dbSelectArea("SQG")
    RecLock("SQG",.F.)
    	dbDelete()
    MsUnlock()
    
	dbSkip()
EndDo                          

dbSelectArea("SQG")
dbSetOrder(1)
dbGoTop()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Muda ³ Autor ³ Cristina Ogura        ³ Data ³ 14.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa a mudanca do Folder                 	  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³	A010Muda(ExpN1,ExpN2,ExpO1)                  	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³	ExpN1 = Folder indo                     				  ³±±
±±³			 ³ ExpN2 = Folder estou                     			 	  ³±±
±±³			 ³ ExpO1 = Nome do objeto                   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010Muda(nIndo,nEstou,oNome)
Local lRetChg   := .T.
Local nx		:= 0
Local nPosEmp	:= 0  
Local nPosCurso := 0  
Local nPosCurFun:= 0
Local nPosFator	:= 0
Local nPosGrau	:= 0  

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Salva Ambiente do Folder Atual 								  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nEstou == 1 )
	If nOpcao != 2 .And. nOpcao != 5
		lRetChg 	:= Obrigatorio(aGets,aTela)
	EndIf
	cNome		:= OemtoAnsi(STR0021)+M->QG_CURRIC+"     "+OemtoAnsi(STR0022)+M->QG_NOME //"Codigo: "###"Nome: "
	cGrupo		:= M->QG_GRUPO
	oNome:Refresh()

ElseIf ( nEstou == 2 )   	//Historico Profissional
	If n > 1 .And. nOpcao # 2 .And. nOpcao # 5
		nPosEmp	:= GdFieldPos("QL_EMPRESA")  
		If 	nPosEmp > 0 .And. Empty(aCols[n][nPosEmp]) .And.;
			!aCols[n][Len(aCols[n])]
			Help(" ",1,"A010VZ2")
			Return .F.
		EndIf
	EndIf
	aListPast[2][1] := AClone(aHeader)
	aListPast[2][2] := AClone(aCols)
	aListPast[2][3] := 1
	oGet01:oBrowse:lDisablePaint := .T.

ElseIf ( nEstou == 3 ) // Cursos / Escolaridade
	If n > 1 .And. nOpcao # 2 .And. nOpcao # 5
		nPosCurso := GdFieldPos("QM_CURSO")	
		nPosCurFun 	:= GdFieldPos("QM_CDCURSO")
		If nPosCurso > 0 .And. Empty(aCols[n][nPosCurso]) .And.; 
			(Empty(aCols[n][nPosCurFun])) .And.;
			!aCols[n][Len(aCols[n])]
			Help(" ",1,"A010VZ3")
			Return .F.
		EndIf
	EndIf
	aListPast[3][1] := AClone(aHeader)
	aListPast[3][2] := AClone(aCols)
	aListPast[3][3] := 1
	oGet02:oBrowse:lDisablePaint := .T.

ElseIf ( nEstou == 4 )    //Qualificacoes do Curriculo
	If n > 1 .And. nOpcao # 2 .And. nOpcao # 5    
		nPosFator	:= GdFieldPos("QI_FATOR")
		nPosGrau	:= GdFieldPos("QI_GRAU")		
		If(	(nPosFator 	> 0 .And. Empty(aCols[n][nPosFator])) .Or.;
			(nPosGrau 	> 0 .And. Empty(aCols[n][nPosGrau])) ) .And.;
			!aCols[n][Len(aCols[n])]
			Help(" ",1,"A010VZ4")
			Return .F.
		EndIf
	EndIf
	aListPast[4][1] := AClone(aHeader)
	aListPast[4][2] := AClone(aCols)
	aListPast[4][3] := 1	
	oGet03:oBrowse:lDisablePaint := .T.

ElseIf ( nEstou == 5 ) // Avaliacao do Curriculo
	For nx := 1 To Len(aSvGetD)
		If aLbx[oLbx:nAt][1] == aSvGetD[nx][4][1][1] .And.;
			aLbx[oLbx:nAt][3] == aSvGetD[nx][4][1][2] .And.;
			aLbx[oLbx:nAt][7] == aSvGetD[nx][4][1][3] .And.;
			aLbx[oLbx:nAt][8] == aSvGetD[nx][4][1][4]
			
			aSvGetD[nx][1] := aClone(aHeader)
			aSvGetD[nx][2] := aClone(aCols)
			aSvGetD[nx][3] := 1
			Exit
		EndIf
	Next nx
	oGet04:oBrowse:lDisablePaint := .T.

EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Restaura Configuracoes do Folder Selecionado					  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nIndo == 2 ) .And. ( lRetChg )     // Historico Profissional 
	aHeader 	:= aClone(aListPast[2][1])
	aCols		:= aClone(aListPast[2][2])
	n			:= 1
	oGet01:oBrowse:lDisablePaint := .F.
	oGet01:oBrowse:Refresh(.T.)

ElseIf ( nIndo == 3 ) .And. ( lRetChg ) //Cursos / Escolaridade   
	aHeader 	:= aClone(aListPast[3][1])
	aCols		:= aClone(aListPast[3][2])
	n			:= 1
	oGet02:oBrowse:lDisablePaint := .F.
	oGet02:oBrowse:Refresh(.T.)

ElseIf ( nIndo == 4 ) .And. ( lRetChg )  // Qualificacoes do Curriculo        
	aHeader 	:= aClone(aListPast[4][1])
	aCols		:= aClone(aListPast[4][2])
	n			:= 1
	oGet03:oBrowse:lDisablePaint := .F.
	oGet03:oBrowse:Refresh(.T.)

ElseIf ( nIndo == 5 ) .And. ( lRetChg )
	aHeader	:={}
	aCols	:={}
	If Len(aSvGetD) ==1 .And. Empty(aSvGetD[1][2][1][1])
		cVarTopico	:= aLbx[1][3]
		aHeader 	:= aClone(aSvGetD[1][1])
		aCols		:= aClone(aSvGetD[1][2])
		n			:= 1	
	Else
		For nx := 1 To Len(aSvGetD)
			If aLbx[oLbx:nAt][1] == aSvGetD[nx][4][1][1] .And.;
				aLbx[oLbx:nAt][3] == aSvGetD[nx][4][1][2] .And.;                    
				aLbx[oLbx:nAt][7] == aSvGetD[nx][4][1][3].And.;
				aLbx[oLbx:nAt][8] == aSvGetD[nx][4][1][4]
			
				cVarTopico	:= aLbx[oLbx:nAt][3]
				aHeader 	:= AClone(aSvGetD[nx][1])
				aCols		:= AClone(aSvGetD[nx][2])
				n			:= 1	
				Exit
			EndIf
		Next nx
	EndIf
	oGet04:oBrowse:lDisablePaint := .F.
	oGet04:oBrowse:Refresh(.T.)
	//-- carregar a get dados conteudo correto - na 1o. aparecia conteudo da Ultima
	oGet04:oBrowse:Reset() 
	
EndIf

Return(lRetChg)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Grava³ Autor ³ Cristina Ogura        ³ Data ³ 14.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os arquivos SQG, SQL, SQM, SQR, SQI				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³	A010Grava()						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010Grava(nOpcFolder,nOpcLbx)

Local nI			:= 0
Local cCurric   	:= ""
Local aTempo		:= {}
Local nTam  		:= 0
Local nPontos		:= 0
Local cTeste		:= ""
Local nx			:= 0 
Local nPosCurso		:= 1 
Local lChkDelOk		:= .F.
Local cInicial		:= "001"

If ( nOpcao == 2 )     // Visual
	Return(.T.)
EndIf

If ( nOpcFolder == 2 )
	aListPast[2][1] := aClone(aHeader)
	aListPast[2][2] := aClone(aCols)
	aListPast[2][3] := 1
ElseIf ( nOpcFolder == 3 )
	aListPast[3][1] := aClone(aHeader)
	aListPast[3][2] := aClone(aCols)
	aListPast[3][3] := 1   
	nPosCurso		 := GdFieldPos("QM_CURSO")
ElseIf ( nOpcFolder == 4 )
	aListPast[4][1] := aClone(aHeader)
	aListPast[4][2] := aClone(aCols)
	aListPast[4][3] := 1
EndIf
/*
ElseIf ( nOpcFolder == 5 )
O folder '5' ( aSvGetD[nx][1] := aClone(aHeader) ) está sendo tratado na rotina A010AtuSQR.
O Array deve ser enviado por completo. Pode ocorrer cadastro com ordem invertida. */

aTempo:= A010Tempo()

//Atualizar dados do Curriculo - SQG
dbSelectArea("SQG")
dbSetOrder(1)
dbSeek(xFilial("SQG")+M->QG_CURRIC)
If nOpcao # 5	//# Exclusao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Nota do Teste no Curriculo. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcao == 3 .Or. nOpcao == 4
		cTeste	:= ""
		nTam	:= Len(aLbx)
		For nx := nTam To 1 Step -1
			If aLbx[nx][6] == "Ativo"
				cTeste 	:= aLbx[nx][1]			
				Exit
			EndIf
		Next nx
	
		nPontos := 0
		For nx := 1 To nTam
			If cTeste == aLbx[nx][1] .And. aLbx[nx][6] == "Ativo"
				nPontos += Val(aLbx[nx][5])
			EndIf
		Next nx
		M->QG_NOTA	:= nPontos
	EndIf
		
	RecLock("SQG",IIf(Found(), .F., .T.))
	For nI := 1 To FCount()
		If ( FieldName(nI) == "QG_FILIAL" )
			FieldPut(nI, xFilial("SQG"))
		Else
			FieldPut(nI, M->&(FieldName(nI)))
		EndIf
	Next nI
    
	If Empty(SQG->QG_SITUAC)
		SQG->QG_SITUAC := cInicial
	EndIf	
	Replace QG_GRUPO	With cGrupo
	Replace	QG_TPTRAB	With aTempo[1]
	Replace	QG_TPEXPER	With aTempo[2]
	MsUnlock()
	
	If IsMemVar("QG_MEMO1")
		MSMM(M->QG_ANALISE,,,M->QG_MEMO1,1,,,"SQG","QG_ANALISE")
	EndIf
	If IsMemVar("QG_MEMO2")
		MSMM(M->QG_EXPER  ,,,M->QG_MEMO2,1,,,"SQG","QG_EXPER")
	EndIf
	cCurric := M->QG_CURRIC
Else
	cCurric := M->QG_CURRIC
	MSMM(QG_ANALISE,,,,2)
	MSMM(QG_EXPER,,,,2)
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa o relacionamento da Tabela Pai (SQG) c/ as tabelas-filhas (SQM-SQL-SQI-SQD-SQR) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	lChkDelOk  := ChkDelRegs(	"SQG"				,;	//01 -> Alias do Arquivo Principal
								NIL					,;	//02 -> Registro do Arquivo Principal
								NIL					,;	//03 -> Opcao para a AxDeleta
								NIL					,;	//04 -> Filial do Arquivo principal para Delecao
								NIL					,;	//05 -> Chave do Arquivo Principal para Delecao
								NIL					,;	//06 -> Array contendo informacoes dos arquivos a serem pesquisados
								Nil					,;	//07 -> Mensagem para MsgYesNo
								NIL					,;	//08 -> Titulo do Log de Delecao
								NIL					,;	//09 -> Mensagem para o corpo do Log
								NIL				 	,;	//10 -> Se executa AxDeleta
								NIL					,;	//11 -> Se deve Mostrar o Log
								NIL					,;	//12 -> Array com o Log de Exclusao
								NIL		 			,;	//13 -> Array com o Titulo do Log
								NIL					,;	//14 -> Bloco para Posicionamento no Arquivo
								NIL					,;	//15 -> Bloco para a Condicao While
								NIL					,;	//16 -> Bloco para Skip/Loop no While
								.T.					,;	//17 -> Verifica os Relacionamentos no SX9
								{}				 	;	//18 -> Alias que nao deverao ser Verificados no SX9
					    	) 			    
	If !lChkDelOk
		Return Nil
	Endif 
	
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui Curriculo do Candidato ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SQG",.F.,.T.)
	DbDelete()
	WriteSx2("SQG")
EndIf

//Atualizar dados do Historico - SQL
A010Atu("SQL",cCurric,2)

//Atualizar dados do Curso - SQM
A010Atu("SQM",cCurric,3,nPosCurso)

//Atualizar dados da Qualificacao - SQI
A010Atu("SQI",cCurric,4)

//Atualizar dados da Avaliacao - SQR
A010AtuSQR(cCurric)

Return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Atu  ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os dados conforme parametros		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Atu(ExpC1,ExpC2,ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                  				  ³±±
±±³			 ³ ExpC2 = Codigo do curriculo                				  ³±±
±±³			 ³ ExpO1 = Numero do folder                   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010Atu(cAlias,cCurric,nFolder,nPosChave)

Local cVar		:= "" 
Local nPosRec	:= 0
Local lNDel		:= .F. 
Local cFiltro	:= ""
Local lFound	:= .T.
Local cNomeFil 	:= ""
Local cNomeCur	:= "" 
Local nI		:= 0
Local nx		:= 0
Local ny		:= 0    
Local nPosCod	:= 0  
Local nPosAdmSQL:= 0
Local nPosCurSQM:= 0

Default nPosChave := 1

aHeader:={}
aCols  :={}   

aHeader:= aClone(aListPast[nFolder][1])
aCols  := aClone(aListPast[nFolder][2])  
nPosCod:= If( cAlias=="SQI", GdFieldPos("QI_FATOR"),0)

cFiltro:= Substr(cAlias,2,2)+"_FILIAL + "+Substr(cAlias,2,2)+"_CURRIC"
nPosRec :=	GdfieldPos(right(cAlias,2) +"_REC_WT")
If nOpcao == 3	.or. nOpcao == 4									// Inclusao   ou Alteracao
            
	dbSelectArea(cAlias)
	For nx:=1 to Len(aCols)   
		If ( !aCols[nx][Len(aCols[nx])] .and. cAlias $ "SQM_SQL" )
			If ( cAlias == "SQM" )		
				nPosCurSQM := GdFieldPos("QM_CURSO", aHeader)				
				If Empty(aCols[nx,nPosCurSQM])
					nx := Len(aCols)
					Exit
				EndIf							
			ElseIf ( cAlias == "SQL" )
				nPosAdmSQL := GdFieldPos("QL_DTADMIS", aHeader)
				If Empty(aCols[nx,nPosAdmSql])
					nx := Len(aCols)
					Exit
				EndIf
			EndIf					
		EndIf
		Begin Transaction         
			lTravou:= .F.
			If aCols[nx][nPosRec]> 0       
				MsGoto(aCols[nx][nPosRec])
				RecLock(cAlias,.F.,.T.)
				lTravou:=.T.
			Else
				//--Verifica se Nao esta Deletado no aCols e Nao esta vazio o codigo do fator caso(para gravacao na tabela SQI)
				If !aCols[nx][Len(aCols[nx])] .And.  If(cAlias == "SQI",!Empty(aCols[nx][nPosCod]),.T.)	
					RecLock(cAlias,.T.,.T.)
					lTravou:=.T.
				EndIf
			EndIf	
			If lTravou
				//--Verifica se esta deletado
				If aCols[nx][Len(aCols[nx])] 
					If cAlias == "SQL"
						MSMM(QL_ATIVIDA,,,,2)
					EndIf
					dbDelete()
				Else
					cNomeFil := Substr(cAlias,2,2) + "_FILIAL"
					cNomeCur := Substr(cAlias,2,2) + "_CURRIC"
					Replace &cNomeFil With xFilial("SQR")
					Replace &cNomeCur With cCurric	
				EndIf   
						
				For ny := 1 To Len(aHeader)
					If aHeader[ny][10] # "V"   
						(cAlias)->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					ElseIf aHeader[ny][8] == "M"	// Campo Memo
						MsUnlock()
						If cAlias == "SQL"
							MSMM(QL_ATIVIDA,,,aCols[nx][ny],1,,,"SQL","QL_ATIVIDA")
						EndIf
						RecLock(cAlias,.F.)                    	
						
				    EndIf
				Next ny   
			
				If cAlias == "SQI"
					Replace QI_GRUPO 	With cGrupo
				EndIf			 
			    
				lTravou := .F.
				MsUnlock()		
			EndIf
		End	 Transaction
	Next nx
	
ElseIf nOpcao == 5 	// Exclusao
	dbSelectArea(cAlias)
	dbSetOrder(1)
	dbSeek(xFilial("cAlias")+cCurric)
	While !Eof() .And. cFilial+cCurric == &cFiltro
		If cAlias == "SQL"
			MSMM(QL_ATIVIDA,,,,2)
		EndIf
		RecLock(cAlias,.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	End
EndIf
   
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010AtuSQR³ Autor ³ Cristina Ogura       ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza dados do arquivo de avaliacao (SQR)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010AtuSQR(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³	ExpC1 = Codigo do curriculo               				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010AtuSQR(cCurric)
Local nPosQuestao	:= 0
Local nPosAlterna	:= 0
Local nPosResulta	:= 0
Local lFound		:= .T.
Local cVar			:= ""
Local nPosTeste 	:= 0
Local aRecnos 		:= {}
Local nRecno  		:= 0 
Local nt			:= 0
Local nx			:= 0
Local ny			:= 0  

Local nPosVaga	:= 0
Local nPosData	:= 0
Local lLocaliza	:=	.F.
Local nTemp	:=	0
Local nLen		:=	0  
Local cFilSQR	:=	xFilial("SQR")
Local cChave	:=	""
Local lEof	:=	.F.

aHeader		:= {}
aHeader		:= aClone(aSvGetD[1][1])
nPosQuestao := GdFieldPos("QR_QUESTAO")
nPosAlterna := GdFieldPos("QR_ALTERNA")
nPosResulta := GdFieldPos("QR_RESULTA")
nPosTeste 	:= GdFieldPos("QR_TESTE")
nPosVaga	:= GdFieldPos("QR_VAGA")
nPosData	:= GdFieldPos("QR_DATA")

dbSelectArea("SQR")
dbSetOrder(1)
dbSeek(cFilSQR+cCurric)
If nOpcao == 5				// exclusao
	While !Eof() .And. cFilSQR+cCurric == SQR->QR_FILIAL+SQR->QR_CURRIC
		MSMM(QR_MRESPOS,,,,2)
		RecLock("SQR",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
Else

	If	!Found()				// inclusao
		If !Empty(aLbx[1][1])

			For ny := 1 To Len(aLbx)
				aCols		:={} 				
				nLen	:=	LEN( aLbX )				
				nTemp	:=	0
				lLocaliza	:=	.F. 
				Do While !( lLocaliza ) .AND. ( ++nTemp <= nLen )  

				
					If (aLbx[nY][1] == aSvGetD[nTemp][2][1][1])
						lLocaliza	:=	.T. 
					EndIf
																
				EndDo				
				aCols		:=aClone(aSvGetD[nTemp][2])
				For nx := 1 To Len(aCols)
					//--Verifica se Nao e Deletado
					If !aCols[nx][Len(aCols[nx])]
						RecLock("SQR",.T.)    
						Replace QR_FILIAL		With xFilial("SQR")
						Replace QR_CURRIC 		With cCurric
						Replace QR_TESTE		With aLbx[ny][1]
						Replace QR_TOPICO		With aLbx[ny][3]  
						If Empty(aCols[nx][nPosQuestao])
							Replace QR_RESULTA 	With Val(aLbx[ny][5])
						Else
							Replace QR_RESULTA 	With aCols[nx][nPosResulta]
						EndIf
						For nt := 1 to Len(aHeader)
							If aHeader[nt][10] # "V"
								cVar := Trim(aHeader[nt][2])
								Replace &cVar. With aCols[nx][nt]
							EndIf
							If aHeader[nt][8] == "M"	// Campo Memo
								MsUnlock()
								MSMM(QR_MRESPOS,,,aCols[nx][nt],1,,,"SQR","QR_MRESPOS")
								RecLock("SQR",.F.)
							EndIf
						Next nt
					EndIf
				Next nx
			Next ny
		EndIf
		
	Else								// alteracao
		//-- Grava os Testes do Candidato - Para cada teste um acols
		
		For ny := 1 To Len(aLbx)
			//--Verifica se Teste+Topico esta ativo - Grava
			If aLbx[ny][6] == "Ativo"
			   
				aCols		:={}
				nTemp	:=	0
				nLen	:=	LEN( aLbX )
				lLocaliza	:=	.F.
				Do While !( lLocaliza ) .AND. ( ++nTemp <= nLen )
				
					If (aLbx[nY][1] == aSvGetD[nTemp][2][1][1] .And. aLbx[nY][7] == aSvGetD[nTemp][2][1][7])
						lLocaliza	:=	.T.
					EndIf
					
				EndDo			
				
				aCols		:= aClone(aSvGetD[nTemp][2])
				
				dbGoTop()
				cChave	:= cFilSQR + cCurric + aLbx[nY,1] + aLbX[nY,3] //QR_TESTE+QR_TOPICO
				
				SQR->( dbSeek(cChave) )				
				lEof	:=	.F.				
				Do While !( lEof )
				
					lFound	:=	( aLbx[nY,1] + aLbX[nY,3] + aLbx[nY,7] + aLbx[nY,8] == QR_TESTE+QR_TOPICO+QR_VAGA+Dtoc(QR_DATA) )
					If !(lFound)
						SQR->( dbSkip() )
					EndIf
					lEof	:=	(lFound) .OR. !(aLbx[nY,1] + aLbX[nY,3] == QR_TESTE+QR_TOPICO) .OR. (SQR->(EOF()) )
				
				EndDo
				
				If ( lFound )
					RecLock("SQR",.F.)
					SQR->( dbDelete() )
		    		SQR->( MsUnlock() )
				EndIf				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se existir o recno entao nao adciona registro, alterando conteudo do registro. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                aRecnos := {}				
				If dbSeek(cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3])					
					Do While !Eof() .And. (cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]) == ;
											(QR_FILIAL+QR_CURRIC+QR_TESTE+QR_TOPICO)
											
						If ( aLbx[ny][7] == QR_VAGA .And. aLbx[ny][8] == Dtoc(QR_DATA) )
							aAdd(aRecnos, Recno())
						EndIf
						dbSkip()
					EndDo
				EndIf
				
				dbGoTop()
				dbSeek(cFilial+cCurric)
		    	While !Eof() .And. cFilial+cCurric == QR_FILIAL+QR_CURRIC    
		    		If (nPos:= aScan(aLbx,{|x|x[1]+x[3]+x[7]+x[8] == QR_TESTE+QR_TOPICO+QR_VAGA+Dtoc(QR_DATA) })) = 0
		    			RecLock("SQR",.F.)
							dbDelete()
		    			MsUnlock() 
		    	    Endif
		    	    dbSkip()
		    	 EndDo  
				
				For nx := 1 To Len(aCols)
					lFound := .T.
					
					//--Verifica se a linha não esta deletada
					If !aCols[nx][Len(aCols[nx])]
						dbSelectArea("SQR")
						dbSetOrder(1)
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se encontrar o registro entao edita o mesmo. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  						nRecno := 0
  						If Len(aRecnos) >= nx
  							nRecno := aRecnos[nx]
  						EndIf                
  						If nRecno > 0
                  			dbGoto(nRecno)
		                  	lFound := .F.
                  	
  						ElseIf dbSeek(cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]+;
							aCols[nx][nPosQuestao]+aCols[nx][nPosAlterna])
				
							
							While !Eof() .And.;							 	
								( cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]+aCols[nx][nPosQuestao]+;
							 		aCols[nx][nPosAlterna] ) ==;
								( QR_FILIAL+QR_CURRIC+QR_TESTE+QR_TOPICO+QR_QUESTAO+QR_ALTERNA )							 

								If aCols[nx][nPosVaga]+Dtoc(aCols[nx][nPosData]) == QR_VAGA+Dtoc(QR_DATA)
									lFound := .F.
									Exit
								EndIf   
									
								dbSkip()
							EndDo

							
						EndIf   
						
						RecLock("SQR",lFound)    
						    
						    Replace QR_FILIAL	With xFilial("SQR")
							Replace QR_CURRIC 	With cCurric						
							Replace QR_TOPICO	With aLbx[ny][3]
							If Empty(aCols[nx][nPosQuestao])
								Replace QR_RESULTA 	With Val(aLbx[ny][5])
								Replace QR_TESTE	With aLbx[ny][1]
							Else
								Replace QR_RESULTA 	With aCols[nx][nPosResulta]
								Replace QR_TESTE	With acols[nx][nPosTeste]
							EndIf                            

							For nt := 1 to Len(aHeader)
								If aHeader[nt][10] # "V"
									cVar := Trim(aHeader[nt][2])
									Replace &cVar. With aCols[nx][nt]
								EndIf
								If aHeader[nt][8] == "M"	// Campo Memo
									MsUnlock()
									MSMM(QR_MRESPOS,,,aCols[nx][nt],1,,,"SQR","QR_MRESPOS")
									RecLock("SQR",.F.)
								EndIf
							Next nt

						MsUnlock()
					Else 	//--Quando a Linha esta deletada
						dbSelectArea("SQR")
						dbSetOrder(1)												
						If dbSeek(cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]+;
							aCols[nx][nPosQuestao]+aCols[nx][nPosAlterna])

							
								While !Eof() .And. (cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]+;
				  					aCols[nx][nPosQuestao]+aCols[nx][nPosAlterna]) ==;
									( QR_FILIAL+QR_CURRIC+QR_TESTE+QR_TOPICO+QR_QUESTAO+QR_ALTERNA )
								  
									If 	aCols[nx][nPosVaga]+Dtoc(aCols[nx][nPosData]) ==;
										aLbx[ny][7]+aLbx[ny][8]
										
										MSMM(QR_MRESPOS,,,,2)
										RecLock("SQR",.F.)
											dbDelete()
										MsUnlock()
								        Exit
									EndIf    
								
									dbSkip()
								EndDo
						EndIf
					EndIf
				Next nx
			Else	//--Se Teste+Topico deletado apaga do SQR
				dbSelectArea("SQR")
				dbSetOrder(1)
				dbSeek(cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3])
				While !Eof() .And. cFilSQR+cCurric+aLbx[ny][1]+aLbx[ny][3]==; 
					QR_FILIAL+QR_CURRIC+QR_TESTE+QR_TOPICO 
					
					If( aLbx[ny][7]+aLbx[ny][8] == QR_VAGA+Dtoc(QR_DATA) )
					
						MSMM(QR_MRESPOS,,,,2)
						RecLock("SQR",.F.)
							dbDelete()
						MsUnlock()
					EndIf
					dbSkip()
				EndDo
			EndIf
		Next ny
	EndIf
EndIf
  
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Valid³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o codigo do curriculo nao foi alterado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Valid(cCurric)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010Valid(cCurric)

If nOpcao == 4 						// Alteracao
	If cCurric # SQG->QG_CURRIC
		Help("",1,"A010CURRIC")
		Return .F.
	EndIf
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010LinOk³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010LinOk()
Local ny			:= 0
Local lEmpty 		:= .T.
Local nPosDtAdmis	:= 0
Local nPosArea		:= 0
Local nPosEmpresa	:= 0
Local nPosFuncao	:= 0     
Local nPosDtDemis	:= 0 
Local nPosCurso		:= 0     
Local nPosCurFun	:= 0
Local nPosFator		:= 0
Local nPosGrau		:= 0
Local nCq 			:= 0

If nOpcao == 2 .Or. nOpcao == 5		// Visual e Exclusao
	Return .T.
EndIf

// Controle da 1a. linha em branco e qdo nao verificar os campos obrigatorios
If Len(aCols) == 1 .And. lOk
	For ny := 1 To Len(aCols[1]) - 3
		If !Empty(aCols[n][ny]) 
			lEmpty := .F.
			Exit
		EndIf
	Next ny
Else
	lEmpty := .F.
EndIf

If !lEmpty
	If oFolder:nOption == 2 		// Historico Profissional
		nPosDtAdmis	:= GdFieldPos("QL_DTADMIS")
		nPosDtDemis	:= GdFieldPos("QL_DTDEMIS")
		nPosArea	:= GdFieldPos("QL_AREA")
		nPosEmpresa	:= GdFieldPos("QL_EMPRESA")
		nPosFuncao	:= GdFieldPos("QL_FUNCAO")
		If nPosDtAdmis > 0 .And. nPosArea > 0 .And. nPosEmpresa > 0 .And. nPosFuncao > 0
			If (Empty(aCols[n][nPosDtAdmis])  	.Or.;
				Empty(aCols[n][nPosArea])		.Or.;
				Empty(aCols[n][nPosEmpresa])	.Or.;
				Empty(aCols[n][nPosFuncao]))	.And.;
				!aCols[n][Len(aCols[n])]
				Help(" ",1,"A010VZ2")		// Verifique os campos de Data de Admissao,
				Return .F.					// Codigo da area, empresa e funcao nao devem
			EndIf							// estar vazios                               
		EndIf
		If 	nPosDtAdmis > 0 .And. nPosDtDemis > 0 .And.;
			!Empty(aCols[n][nPosDtDemis]) .And.;
			aCols[n][nPosDtAdmis] > aCols[n][nPosDtDemis]
			Help(" ",1,"A010DATAS")
			Return .F.
		EndIf			

	ElseIf oFolder:nOption == 3		// Curso
		nPosCurso 	:= GdFieldPos("QM_CURSO") 
		nPosCurFun 	:= GdFieldPos("QM_CDCURSO")
		If	(Empty(aCols[n][nPosCurso])) .And.;  
			(Empty(aCols[n][nPosCurFun])) .And.;
			!aCols[n][Len(aCols[n])]
			Help(" ",1,"A010VZ3")		// Verifique os campos de entidade, data,
			Return .F.					// curso e escolaridade nao devem estar
		EndIf							// vazios

	ElseIf oFolder:nOption == 4	// Qualificacao
		nPosFator 	:= GdFieldPos("QI_FATOR")
		nPosGrau	:= GdFieldPos("QI_GRAU")
		If (Empty(aCols[n][nPosFator]) 	.Or.;
			Empty(aCols[n][nPosGrau]))		.And.;
			!aCols[n][Len(aCols[n])]
			Help(" ",1,"A010VZ4")
			Return .F.
		EndIf 

		If !aCols[n,Len(aCols[n])]  
			For ny:=1 To Len(aCols)      
				If 	aCols[n][nPosFator] == aCols[ny][nPosFator] .And.;
					!aCols[ny][Len(aCols[ny])] .And.;
					n # ny
					Aviso(STR0047,STR0067, {"Ok"}) //Atenção # "Esse fator já foi cadastrado anteriormente."	
					Return .F.
					Exit
				EndIf	
			Next ny	
		EndIf	    
		
	ElseIf oFolder:nOption == 5	// Avaliacao
		If	aLbx[oLbx:nAt][6]	== "Ativo"
			//--Procura Coluna do Questao
			nCQ := GdFieldPos("QR_QUESTAO")
			//-- Verifica se o Campo Questao esta preenchido.
			If nCQ > 0 .And. Empty(aCols[n][nCQ]) .And.;
				!aCols[n][Len(aCols[n])] .And. n # 1
				Help(" ",1,"A010VZ5")
				Return .F.
			EndIf

			A010CalcPontos(oLbx:nAt)
			oLbx:Refresh()
		EndIf
	EndIf
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010TudOk³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida toda a getdados                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010TudOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A010TudOk()
Local ny			:= 0
Local nx			:= 0
Local lEmpty		:= .T.
Local nPosDtAdmis	:= 0
Local nPosArea		:= 0
Local nPosEmp 		:= 0
Local nPosFuncao	:= 0
Local nPosCurso		:= 0
Local nPosCurFun	:= 0
Local nPosFator		:= 0
Local nPosGrau		:= 0
Local nPosQuestao	:= 0     

If nOpcao == 2 .Or. nOpcao == 5		// Visual e Exclusao
	Return .T.
EndIf
  
If oFolder:nOption == 2 		// Historico Profissional
	aListPast[2][1] := aClone(aHeader)
	aListPast[2][2] := aClone(aCols)
	aListPast[2][3] := 1	
	
ElseIf oFolder:nOption == 3 	// Curso
	aListPast[3][1] := aClone(aHeader)
	aListPast[3][2] := aClone(aCols)
	aListPast[3][3] := 1	
	
ElseIf oFolder:nOption == 4 	// Qualificacao
	aListPast[4][1] := aClone(aHeader)
	aListPast[4][2] := aClone(aCols)
	aListPast[4][3] := 1	
EndIf

	// Historico Profissional
	aHeader 	:= aClone(aListPast[2][1])
	aCols		:= aClone(aListPast[2][2])
	n			:= 1	
	
	// Controle da 1a. linha em branco e qdo nao verificar os campos obrigatorios
	If Len(aCols) == 1
		For ny := 1 To Len(aCols[1]) -3 
			If !Empty(aCols[n][ny])
				lEmpty := .F.
				Exit
			EndIf
		Next ny
	Else
		lEmpty := .F.
	EndIf
	
	If !lEmpty
		nPosDtAdmis	:= GdFieldPos("QL_DTADMIS")
		nPosArea	:= GdFieldPos("QL_AREA")
		nPosEmp 	:= GdFieldPos("QL_EMPRESA")
		nPosFuncao	:= GdFieldPos("QL_FUNCAO")
		
		If nPosDtAdmis>0 .And. nPosArea>0 .And. nPosEmp>0 .And. nPosFuncao>0
			For nx := 1 To Len(aCols)
				If (Empty(aCols[nx][nPosDtAdmis]) .Or.;
					Empty(aCols[nx][nPosArea]) 	.Or.;
					Empty(aCols[nx][nPosEmp]) 		.Or.;
					Empty(aCols[nx][nPosFuncao])) .And. ;
					!aCols[nx][Len(aCols[nx])]
					Help(" ",1,"A010VZ2")	// Verifique os campos de Data de Admissao,
					A010RstPos()
					Return .F.				// Codigo da area, empresa e funcao nao devem
				EndIf						// estar vazios
			Next nx
		EndIf
	EndIf

	// Curso
	aHeader	:= aClone(aListPast[3][1])
	aCols	:= aClone(aListPast[3][2])
	n		:= 1	
	lEmpty	:= .T.
	
	// Controle da 1a. linha em branco e qdo nao verificar os campos obrigatorios
	If Len(aCols) == 1
		For ny := 1 To Len(aCols[1]) - 3
			If !Empty(aCols[n][ny])
				lEmpty := .F.
				Exit
			EndIf
		Next ny
	Else
		lEmpty := .F.
	EndIf
	
	If !lEmpty
		nPosCurso	:= GdFieldPos("QM_CURSO") 
		nPosCurFun 	:= GdFieldPos("QM_CDCURSO")
		If nPosCurso > 0 
			For ny := 1 to Len(aCols)
				If	(Empty(aCols[ny][nPosCurso])) 	.And.;  
					(Empty(aCols[ny][nPosCurFun])) .And.;
					!aCols[ny][Len(aCols[ny])]
					Help(" ",1,"A010VZ3") 
					A010RstPos()
					Return .F.
				EndIf
			Next ny
		EndIf
	EndIf

// Qualificacao
aHeader	:= aClone(aListPast[4][1])
aCols	:= aClone(aListPast[4][2])
n		:= 1
lEmpty	:= .T.

// Controle da 1a. linha em branco e qdo nao verificar os campos obrigatorios
If Len(aCols) == 1
	For ny := 1 To Len(aCols[1]) - 3
		If !Empty(aCols[n][ny])
			lEmpty := .F.
			Exit
		EndIf
	Next ny
Else
	lEmpty := .F.
EndIf

If !lEmpty
	nPosFator	:= GdFieldPos("QI_FATOR")
	nPosGrau	:= GdFieldPos("QI_GRAU") 
	If nPosFator >0 .And. nPosGrau >0 
		For ny := 1 to Len(aCols)
			If (Empty(aCols[ny][nPosFator]) 	.Or.;
				Empty(aCols[ny][nPosGrau]))	.And.;
				!aCols[ny][Len(aCols[ny])]
				Help(" ",1,"A010VZ4")
				A010RstPos()
				Return .F.
			EndIf
		Next ny
	EndIf  
		
EndIf

// Avaliacao
For nx := 1 To Len(aLbx)
	If	aLbx[nx][6] == "Ativo"
		aHeader 	:= aClone(aSvGetD[nx][1])
		aCols		:= aClone(aSvGetD[nx][2])
		n			:= 1	
		nPosQuestao	:= GdFieldPos("QR_QUESTAO")
		If nPosQuestao >0
			For ny := 1 to Len(aCols)
				If Empty(aCols[ny][nPosQuestao]) .And.;
					!aCols[ny][Len(aCols[ny])] .And.;
					n # 1
					Help(" ",1,"A010VZ5")
					A010RstPos()
					Return .F.
				EndIf
			Next ny
		EndIf
	EndIf
Next nx

A010RstPos()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A010RstPos³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 25/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Restaura acols anterior a validacao		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A010RstPos()

//--Voltar o Acols na Posicao da confirmacao

If oFolder:nOption == 2 		// Historico Profissional
	aHeader := aClone(aListPast[2][1])
	aCols	:= aClone(aListPast[2][2])
	n		:= 1	
	
ElseIf oFolder:nOption == 3 	// Curso
	aHeader := aClone(aListPast[3][1])
	aCols	:= aClone(aListPast[3][2])
	n		:= 1	
	
ElseIf oFolder:nOption == 4 	// Qualificacao
	aHeader := aClone(aListPast[4][1])
	aCols	:= aClone(aListPast[4][2])
	n		:= 1	
	
ElseIf oFolder:nOption == 5 	// Avaliacao
	nx := oLbx:nat
	aHeader 	:= aClone(aSvGetD[nx][1])
	aCols		:= aClone(aSvGetD[nx][2])
	n			:= 1
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010SQR  ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o listbox e a getdados do folder 5                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010SQR(nOpcx)
Local aAuxHeader:= {}
Local aAuxCols 	:= {}
Local aChave	:= {}
Local nPosTeste	:= 0
Local nPosQuest	:= 0
Local nPosTopico:= 0
Local nPosAltern:= 0
Local nPosResult:= 0
Local nPosDurac	:= 0
Local nPosResp	:= 0
Local cTeste	:= ""
Local cTopico	:= ""
Local nControl	:= 0
Local nx		:= 0
Local ny		:= 0 

Local cVaga		:= ""
Local dData 	:= Ctod("")
Local nPosVaga	:= 0
Local nPosData	:= 0

// Montar o ListBox
aAuxHeader	:= aClone(aListPast[5][1])
aAuxCols	:= aClone(aListPast[5][2])


aCols	:={}
aHeader	:={}  
// Retira alguns campos da GetDados              
aSvGetD	:={RSP010Fill(6,nOpcx)}      
aAdd(aSvGetD[1],{})

nPosTeste 	:= GdFieldPos("QR_TESTE"	,aAuxHeader)
nPosTopico 	:= GdFieldPos("QR_TOPICO"	,aAuxHeader)
nPosQuest	:= GdFieldPos("QR_QUESTAO"	,aAuxHeader)    
nPosAltern 	:= GdFieldPos("QR_ALTERNA"	,aAuxHeader)
nPosResult 	:= GdFieldPos("QR_RESULTA"	,aAuxHeader)
nPosResp 	:= GdFieldPos("QR_MEMO1"	,aAuxHeader)   
nPosDurac 	:= GdFieldPos("QR_DURACAO"	,aAuxHeader)
nPosVaga 	:= GdFieldPos("QR_VAGA"	,aAuxHeader)
nPosData	:= GdFieldPos("QR_DATA"	,aAuxHeader)

aAuxCols := ASort(aAuxCols,,,{ |x, y| x[nPosTeste]+x[nPosVaga]+Dtos(x[nPosData])+x[nPosTopico]+x[nPosQuest]+x[nPosAltern] < ;
y[nPosTeste]+y[nPosVaga]+Dtos(y[nPosData])+y[nPosTopico]+y[nPosQuest]+y[nPosAltern]})


aLbx :={}
If Empty(aAuxCols[1][1])
	Aadd(aLbx,{"","","","","","","",""})
	aChave:={}
	Aadd(aChave,{"   ", "   ", "      ", "        ", .F.})
	aSvGetD[1][4] := aClone(aChave)
	aCols := Array(1, Len(aHeader) + 1)
Else
	aCols	:= {}
	aHeader := aClone(aSvGetD[1][1])
	
	aColsSQR := aClone(aSvGetD[1][2]) //Novo
	For nx := 1 To Len(aColsSQR)
		Aadd(aColsSQR[nx],.F.)	
	Next nx
	
	 
	nPos2Teste	:= GdFieldPos("QR_TESTE"	,aHeader)
	nPos2Vaga   := GdFieldPos("QR_VAGA"		,aHeader)
	nPos2Data	:= GdFieldPos("QR_DATA"		,aHeader)
	nPos2Quest  := GdFieldPos("QR_QUESTAO"	,aHeader)
	nPos2Altern := GdFieldPos("QR_ALTERNA"	,aHeader)
		
	aColsSQR := ASort(aColsSQR,,,{ |x, y| x[nPos2Teste]+x[nPos2Vaga]+Dtos(x[nPos2Data])+x[nPos2Quest]+x[nPos2Altern] < ;
	y[nPos2Teste]+y[nPos2Vaga]+Dtos(y[nPos2Data])+y[nPos2Quest]+y[nPos2Altern]})
	
	
	aSvGetD := {}
	For nx := 1 To Len(aAuxCols)
		If cTeste  # aAuxCols[nx][nPosTeste] .Or.;
			cTopico # aAuxCols[nx][nPosTopico] .Or.;
			cVaga # aAuxCols[nx][nPosVaga]  .Or.;
			dData # aAuxCols[nx][nPosData] 
			
			dbSelectArea("SQQ")
			dbSetOrder(1)
			dbSeek(xFilial("SQQ")+aAuxCols[nx][nPosTeste])
			
			dbSelectArea("SX5")
			dbSetOrder(1)
			dbSeek(xFilial("SX5")+"R2"+aAuxCols[nx][nPosTopico])
			
			Aadd(aLbx,{;
			aAuxCols[nx][nPosTeste],;
			UPPER(SQQ->QQ_DESCRIC),;
			aAuxCols[nx][nPosTopico],;
			UPPER(Substr(SX5->X5_DESCRI,1,30)),; 
			Str(aAuxCols[nx][nPosResult]),;
			"Ativo",;
			aAuxCols[nx][nPosVaga] ,;
			Dtoc(aAuxCols[nx][nPosData]),;
			}) 
			
			If nControl # 0					// Verifica a 1a vez
				Aadd(aSvGetD,{{},{},1,{}})
				aChave:={}	
				Aadd(aChave,{cTeste,cTopico,cVaga,Dtoc(dData)})
				
				// Atualiza os pontos do teste no listbox
				If !Empty(aAuxCols[nx-1][nPosQuest])
					A010CalcPontos(Len(aLbx)-1)
				EndIf
				
				aSvGetD[nControl][1] 	:= aClone(aHeader)
				aSvGetD[nControl][2] 	:= aClone(aCols)
				aSvGetD[nControl][3] 	:= 1	
				aSvGetD[nControl][4] 	:= aClone(aChave)
				aCols					:= {}
			EndIf
			
			Aadd(aCols, Aclone(aColsSQR[nx]))
			
			cTeste	:= aAuxCols[nx][nPosTeste]
			cTopico	:= aAuxCols[nx][nPosTopico]
			
			
			cVaga	:= aAuxCols[nx][nPosVaga]
			dData   := aAuxCols[nx][nPosData]
			
			
			nControl++
		Else

			Aadd(aCols, Aclone(aColsSQR[nx]))
			
		EndIf
	Next nx
	
	IIF(nControl>=1,nControl,nControl++)
	Aadd(aSvGetD,{{},{},1,{}})
	aChave:={}
	Aadd(aChave,{aAuxCols[Len(aAuxCols)][nPosTeste],aAuxCols[Len(aAuxCols)][nPosTopico],aAuxCols[Len(aAuxCols)][nPosVaga],Dtoc(aAuxCols[Len(aAuxCols)][nPosData])})	
	aSvGetD[nControl][1] := aClone(aHeader)
	If Len(aCols) == 0
		aCols := A010Monta(aHeader,"")
	EndIf
	
	// Atualiza os pontos do teste no listbox
	If !Empty(aAuxCols[Len(aAuxCols)][nPosQuest])
		A010CalcPontos(Len(aLbx))
	EndIf
	
	aSvGetD[nControl][2] := aClone(aCols)
	aSvGetD[nControl][3] := Len(aCols)
	aSvGetD[nControl][4] := aClone(aChave)
EndIf

For ny := 1 To Len(aSvGetD)
	If aSvGetD[ny][3] > 1 .And. Empty(aSvGetD[ny][2][1][1])
		ADEL(aSvGetD[ny][2],1)
		ASIZE(aSvGetD[ny][2], Len(aSvGetD[ny][2])-1)
		aSvGetD[ny][3]--
	EndIf
Next ny

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010SQI  ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o get com os dados do grupo para avaliacao do curric ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010SQI()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010SQI()
Local aSaveArea := GetArea()

If nOpcao != 3			// Inclusao
	cGrupo := M->QG_GRUPO
	dbSelectArea("SQ0")
	dbSetOrder(1)
	If dbSeek(xFilial("SQ0")+M->QG_GRUPO)
		cDescGrupo := SQ0->Q0_DESCRIC
	EndIf
EndIf

RestArea(aSaveArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010ListBox³ Autor ³ Cristina Ogura      ³ Data ³ 03.12.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle dos dados do ListBox                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010ListBox(nPos,nList)	                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPos    = Posicao no ListBox                               ³±±
±±³          ³ nList   = Opcao escolhida atraves dos botoes               ³±±
±±³          ³           1 - inclusao                                     ³±±
±±³          ³           2 - alteracao                                    ³±±
±±³          ³           3 - exclusao                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010ListBox(nPos,nList)
Local oDlg, oDTeste
Local cDTeste	:= ""
Local nResulta	:= 0
Local cTopico	:= Space(3)
Local cDTopico	:= ""
Local cSit		:= ""
Local nOpc1		:= 0
Local aChave	:= {}
Local aAuxHeader:= aClone(aSvGetD[1][1])
Local ny		:= 0   
Local nCnt1		:= 0

Local cVaga		:= ""
Local dData		:= Ctod("") 
Local cDVaga	:= ""
Local bSet15
Local bSet24
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Private cTesteList	:= ""
Private oTesteList
Private cAuxTopic	:= ""

Set Key VK_F4 To A010F4()

If Len(aLbx) # 0 .And. Empty(aLbx[1][1]) .And. Empty(aLbx[1][3]) .And. nList # 1
	HELP("",1,"A010VERIF")
	Return
EndIf

If nList = 2 .Or. nList = 3
	cTesteList	:= aLbx[nPos][1]
	cDTeste		:= aLbx[nPos][2]
	nResulta	:= Val(aLbx[nPos][5])
	cSit		:= aLbx[nPos][6]
	cDescTit 	:= If(nList = 2, OemToAnsi(STR0023), OemToAnsi(STR0024)) //"Alteracao"###"Exclusao"
	cVaga   := aLbx[nPos][7]
	dData  	:= Ctod(aLbx[nPos][8])
	cTopico := aLbx[nPos][3]   
	cDTopico:= aLbx[nPos][4] 
	Rs010Vaga(cVaga, @cDVaga)
Else
	cTesteList 	:= CriaVar("QR_TESTE")
	cDTeste		:= CriaVar("QQ_DESCRIC")
	nResulta	:= 0.00
	cSit		:= "Ativo"
	cDescTit 	:= OemToAnsi(STR0025) //"Inclusao"
	cVaga 	:= Space(06)
	dData 	:= dDataBase
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize( , .T., 100)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 005 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 005 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*60), (((aObjSize[1,4])/100)*58) }	//1,3 Vertical /1,4 Horizontal

DEFINE MSDIALOG oDlg FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cDescTit PIXEL
@ aObjSize[1,1], aObjSize[1,2] TO aObjSize[6,3], aObjSize[6,4] OF oDlg  PIXEL

@ aObjSize[2,1], aObjSize[2,2]+25 SAY OemtoAnsi(STR0013) SIZE 25,10 OF oDlg PIXEL //"Teste"
@ aObjSize[2,1], aObjSize[2,2]+60 MSGET oTesteList 	VAR cTesteList F3 "SQQ";
							PICTURE "999";
							WHEN nList==1 .Or. nList==2;
							VALID A010ChkTeste(cTesteList,@cDTeste); 
							SIZE 25,10 OF oDlg PIXEL HASBUTTON
@ aObjSize[2,1], aObjSize[2,2]+100 MSGET oDTeste  VAR cDTeste;
							WHEN .F.;
							SIZE 100, 10 OF oDlg PIXEL

@ aObjSize[3,1], aObjSize[3,2]+25 SAY OemtoAnsi(STR0015) SIZE 25,10 OF oDlg PIXEL //"Topico"
@ aObjSize[3,1], aObjSize[3,2]+60 MSGET cTopico F3 "R2"	PICTURE "@!" WHEN nList==1 .Or. nList==2 VALID Rs010ChkTop(cTopico,@cDTopico) SIZE 25,10 OF oDlg PIXEL HASBUTTON
@ aObjSize[3,1], aObjSize[3,2]+100 MSGET cDTopico	WHEN .F. SIZE 100, 10 OF oDlg PIXEL

@ aObjSize[4,1], aObjSize[4,2]+25 SAY OemtoAnsi(STR0065) SIZE 25,10 OF oDlg PIXEL //"Vaga"
@ aObjSize[4,1], aObjSize[4,2]+60 MSGET cVaga  F3 "SQS"	PICTURE "999999" WHEN nList==1 .Or. nList==2 VALID Rs010Vaga(cVaga, @cDVaga) SIZE 25,10 OF oDlg PIXEL HASBUTTON
@ aObjSize[4,1], aObjSize[4,2]+100 MSGET cDVaga	WHEN .F. SIZE 100, 10 OF oDlg PIXEL 
	
@ aObjSize[5,1], aObjSize[5,2]+25 SAY OemtoAnsi(STR0066) SIZE 25,10 OF oDlg PIXEL //"Data"
@ aObjSize[5,1], aObjSize[5,2]+60 MSGET dData  PICTURE "99/99/99" WHEN nList==1 .Or. nList==2 SIZE 40,10 OF oDlg PIXEL HASBUTTON

bSet15 := {|| If(A010Chk(nList,cTesteList,cVaga,dData), ( nOpc1 := 1,oDlg:End() ), Nil)}
bSet24 := {|| nOpc1 := 0,oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, aButtons) CENTERED

If nOpc1 = 1
	If Len(aLbx) # 0
		If	Empty(aLbx[1][1]) .And. Empty(aLbx[1][3]) .And. nList # 1
			HELP("",1,"A010LISTVAZIO")
			Return
		EndIf
	EndIf
	
	If nList = 1    		// Inclusao no ListBox
		If Len(aLbx) == 1 .And. Empty(aLbx[1][1]) .And. Empty(aLbx[1][3])  // Verifica quando esta vazio
			aLbx[1][1] 	:= cTesteList
			aLbx[1][2]	:= cDTeste
			aLbx[1][3] 	:= cTopico
			aLbx[1][4] 	:= cDTopico
			aLbx[1][5] 	:= Str(nResulta,7,2)
			aLbx[1][6] 	:= "Ativo"
			aLbx[1][7]	:= cVaga
			aLbx[1][8]	:= Dtoc(dData)	
			
			aSvGetD[1][2] 	:= A010Monta(aAuxHeader,cTesteList,cVaga,dData)
			aSvGetD[1][3] 	:= 1
			aChave			:= {}
			Aadd(aChave,{cTesteList,cTopico, cVaga ,Dtoc(dData) ,.F.})
			aSvGetD[1][4] 	:= aClone(aChave)
		Else
			Aadd(aLbx,{cTesteList,cDTeste,cTopico,cDTopico,Str(nResulta,7,2),"Ativo",cVaga,Dtoc(dData)})			
			Aadd(aSvGetD,{{},{},1,{}})
			aSvGetD[Len(aLbx)][1] 	:= aClone(aSvGetD[1][1])
			aSvGetD[Len(aLbx)][2]	:= A010Monta(aAuxHeader,cTesteList,cVaga,dData)
			aSvGetD[Len(aLbx)][3] 	:= 1
			aChave					:= {}
			Aadd(aChave,{cTesteList,cTopico,cVaga,Dtoc(dData)})				
			aSvGetD[Len(aLbx)][4] := aClone(aChave)
		EndIf
	ElseIf nList = 2   	// Alteracao no ListBox
		aLbx[nPos][1] := cTesteList
		aLbx[nPos][2] := cDTeste
		aLbx[nPos][3] := cTopico
		aLbx[nPos][4] := cDTopico
		aLbx[nPos][5] := Str(nResulta,7,2)
		aLbx[nPos][6] := cSit
		aLbx[nPos][7] := cVaga
		aLbx[nPos][8] := Dtoc(dData)
	ElseIf nList = 3  	// Exclusao no ListBox
		If aLbx[nPos][6] == "Excluido"
			aLbx[nPos][6] := "Ativo"
		Else
			aLbx[nPos][6] := "Excluido"
		EndIf
		cTesteList:= aLbx[nPos][1]   
		cTopico:=aLbx[nPos][3]     
		nUsado:=Len(aHeader)
		
		If Len(aLbx) == 1 .And. Empty(aLbx[1][1])
			aLbx[1][1] 	:= ""
			aLbx[1][2] 	:= ""
			aLbx[1][3] 	:= ""
			aLbx[1][4] 	:= ""
			aLbx[1][5] 	:= ""
			aLbx[1][6] 	:= ""
			aLbx[1][7] := ""
			aLbx[1][8] := ""
			
			aSvGetD[1][2] 	:= A010Monta(aAuxHeader,"")
			aSvGetD[1][3] 	:= 1
			aChave			:= {}			
			Aadd(aChave,{aLbx[1][1],aLbx[1][3],aLbx[1][7],aLbx[1][8]})
			aSvGetD[1][4] 	:= aClone(aChave)
		EndIf
		For nCnt1:= 1 To len(aSvGetD[nPos][2])
				aSvGetD[nPos,2,nCnt1,nUsado+2] := If(aSvGetD[nPos,2,nCnt1,nUsado+2] == .F., .T., .F.)             
		Next nCnt1
	EndIf
EndIf

Return {cTesteList,cTopico}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010ChkTeste ³ Autor ³ Cristina Ogura    ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o teste selecionado no folder 5 existe         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010ChkTeste(cTeste,cDTeste)

dbSelectArea("SQQ")
dbSetOrder(1)
If dbSeek(xFilial("SQQ")+cTeste)
	cDTeste:= UPPER(SQQ->QQ_DESCRIC)
Else
	Help(" ",1,"A010NEXISTE")
	Return .F.
EndIf
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rs010ChkTop  ³ Autor ³ Emerson Grassi    ³ Data ³ 29/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o Topico selecionado no folder 5 existe        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rs010ChkTop(cTopico,cDTopico)
Local aSaveArea := GetArea()
Local lRet 		:= .T.

dbSelectArea("SX5")
dbSetOrder(1)
If dbSeek(xFilial("SX5")+"R2"+cTopico)
	cDTopico := Substr(SX5->X5_DESCRI,1,30)
Else
	Help(" ",1,"A010NPODE")
	lRet := .F.
EndIf              

RestArea(aSaveArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rs010Vaga    ³ Autor ³ Emerson Grassi    ³ Data ³ 29/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Descricao da Data									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rs010Vaga(cVaga, cDVaga)
Local aSaveArea := GetArea()
Local lRet 		:= .T.

dbSelectArea("SQS") 
dbSetOrder(1)
If dbSeek(xFilial("SQS")+cVaga)
	cDVaga := Substr(SQS->QS_DESCRIC,1,30)
EndIf              

RestArea(aSaveArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Chk  ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o teste ja foi incluido no listbox             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Chk(ExpN1,ExpC1,ExpC2)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nList   = Opcao escolhida atraves dos botoes               ³±±
±±³          ³           1 - inclusao                                     ³±±
±±³          ³           2 - alteracao                                    ³±±
±±³          ³           3 - exclusao                                     ³±±
±±³          ³ cTeste  = Codigo do Teste                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Chk(nList,cTeste,cTopico,cVaga,dData)
Local lRet 	:= .T.
Local ny	:= 0

If nList # 3
	For ny := 1 To Len(aLbx)
		If cTeste == aLbx[ny][1] .And. cTopico == aLbx[ny][3] .And.;
			cVaga == aLbx[ny][7] .And.;
			Dtoc(dData) == aLbx[ny][8]
			Help(" ",1,"A010NPODE")
			If nList == 1
				lRet := .F.
			EndIf
			Exit
		EndIf
	Next ny
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Acres³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os arrays do listbox em qual operacao efetuada    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Acres(ExpN1,ExpO1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPos = posicao no listbox                                  ³±±
±±³          ³ oLbx = objeto do listbox                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Acres(nPos,oLbx,aVar)
Local nPosAtu := 0

aVar := IIF(aVar==Nil,{"",""},aVar)
If Len(aLbx) # 0
	aLbx	:= ASort(aLbx,,,{ |x, y| x[1]+x[3]<y[1]+y[3]})
	nPosAtu	:= Ascan(aLbx,{|x| x[1]+x[3] == aVar[1]+aVar[2]})
	nPosAtu := IIF(nPosAtu==0, 1, nPosAtu)
	oLbx:SetArray(aLbx)
	oLbx:bLine 	:= { ||  { aLbx[oLbx:nAt,1],aLbx[oLbx:nAt,2],aLbx[oLbx:nAt,3],aLbx[oLbx:nAt,4],aLbx[oLbx:nAt,5],aLbx[oLbx:nAt,6],aLbx[oLbx:nAt,7],aLbx[oLbx:nAt,8]}}
	oLbx:nAt 	:= nPosAtu
	EVal(oLbx:bChange)
EndIf
oLbx:Refresh()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010AtuGD³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta os arrays da getdados qdo selecionar outro teste     ³±±
±±³          ³ no folder 5                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010AtuGd(ExpN1,ExpN2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ nPos = Posicao no listbox                                  ³±±
±±³          ³ nVar = Indica quem chamou a funcao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010AtuGD(nPos,nVar,nEstou)
Local ny 		:= 0
Local lLocaliza	:=	.F.
Local nTemp	:=	0
Local nTamSv	:=	0

nEstou := IIF(nEstou==Nil,1,nEstou)

If Len(aLbx) == 0 .And. nVar == 1
	Return .T.
EndIf

nTamSv	:=	LEN(aSvGetD)
For ny := 1 To nTamSv
	If aLbx[nPos][1] = aSvGetD[ny][4][1][1] .And.; 					//Teste
		aLbx[nPos][3] = aSvGetD[ny][4][1][2] .And.;					//Topico
		aLbx[nPos][7] = aSvGetD[ny][4][1][3] .And.; 					//Vaga
		aLbx[nPos][8] = aSvGetD[ny][4][1][4]					 		//Data
		
		If nVar == 1
			cVarTopico 	:= aLbx[nPos][3]
			aHeader		:= aClone(aSvGetD[ny][1])
			aCols  		:= aClone(aSvGetD[ny][2])
			n	 		:= 1	
		ElseIf nVar == 2			
		
			nTemp	:=	0										

			If nEstou == 5 
				// Localiza em aSvGetD o item da avaliacao
				Do While !( lLocaliza ) .AND. ( ++nTemp <= nTamSV )
					If (acols[1,1] == aSvGetD[nTemp][2][1][1])					
						lLocaliza	:=	.T.				
					EndIf
					
				EndDo
			
				aSvGetD[nTemp][1] := aClone(aHeader)
				aSvGetD[nTemp][2] := aClone(aCols)
				aSvGetD[nTemp][3]	:= 1
				
			EndIf
		EndIf
		Exit
	EndIf
Next ny
oGet04:ForceRefresh()
//-- carregar a get dados conteudo correto - na 1o. aparecia conteudo da Ultima
oGet04:oBrowse:Reset()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Monta³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array aSvGetD com o aCols zerado qdo inclusao listbox³±±
±±³          ³ do folder 5                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Monta(ExpA1,ExpC1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ aAuxHeader = aHeader da getdados							  ³±±
±±³			 ³ cTeste     = codigo do teste     						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Monta(aAuxHeader,cTeste,cVaga,dData)
Local aAuxCols	:= {}
Local ny		:= 0
Local nPosTeste	:= 0
Local nPosVaga	:= 0
Local nPosData	:= 0  
Local nPosAlias := 0
Local nPosRecno	:= 0
 
Default cVaga 	:= ""
Default dData	:= Ctod("")
       
nPosTeste 	:= GdFieldPos("QR_TESTE",aAuxHeader)
nPosVaga 	:= GdFieldPos("QR_VAGA"	,aAuxHeader)
nPosData	:= GdFieldPos("QR_DATA"	,aAuxHeader)
nPosAlias	:= GdFieldPos("QR_ALI_WT",aAuxHeader)  
nPosRecno	:= GdFieldPos("QR_REC_WT",aAuxHeader)

aAuxCols 	:= Array(1, Len(aAuxHeader) + 1)

For ny := 1 To Len(aAuxHeader) 
	If ny <> nPosAlias .and. ny <> nPosRecno  
		aAuxCols[1][ny]:= CriaVar(aAuxHeader[ny][2]) 
	EndIf
Next ny

aAuxCols[1][Len(aAuxHeader)+1] := .F.

// Forca o codigo do teste na montagem do acols
If !Empty(cTeste)
	aAuxCols[1][nPosTeste] := cTeste
		If !Empty(cVaga) .And. !Empty(dData)
			aAuxCols[1][nPosVaga] := cVaga
			aAuxCols[1][nPosData] := dData
		EndIf
	
EndIf

Return aAuxCols

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Questao³ Autor ³ Cristina Ogura      ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o dado das questoes e critica caso esteja vazio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Questao()
Local aSaveArea	:= GetArea()
Local lRet		:= .T.
Local cVar		:= &(ReadVar())
Local nPosTeste	:= GdFieldPos("QR_TESTE") 

dbSelectArea("SQO")
dbSetOrder(1)
If dbSeek(xFilial("SQO")+cVar)
	If Len(aLbx) == 1 .And. Empty(aLbx[1][1])
		Help("",1,"A010FALTA")
		lRet := .F.
	Else
		If aLbx[oLbx:nAt][6] == "Excluido"
			Help(" ",1,"A010EXCLUI")
			lRet := .F.
		EndIf
	EndIf
Else
	Help("",1,"A010NEXISTE")
	lRet:= .F.
EndIf

If lRet .And. nPosTeste > 0
	cTeste := aCols[n][nPosTeste]
	
	SQQ->( dbSeek(xFilial("SQQ")+cTeste) )
	While ! SQQ->( EOF() ) .And. cTeste == SQQ->QQ_TESTE
	    If SQQ->QQ_QUESTAO == cVar
		    RestArea(aSaveArea)
	    	Return .T.
	    EndIf
		SQQ-> (dbSkip())
	EndDo              
    Aviso(STR0047, STR0051, {"Ok"})	//"Atencao"###"Questao nao pertence ao teste."
	lRet := .F.
EndIf
RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Alterna³ Autor ³ Cristina Ogura      ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Critica o campo alternativa                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Alterna()
Local cVar			:= &(ReadVar())
Local nPosQuestao 	:= 0
Local nPosAlterna	:= 0
Local nPosResulta	:= 0
Local ny			:= 0
Local nPosTeste		:= 0
Local nResulta		:= 0
Local lTeste		:= .F.
Local lAlterna    	:= .F.

nPosQuestao := GdFieldPos("QR_QUESTAO")
nPosAlterna := GdFieldPos("QR_ALTERNA")
nPosResulta := GdFieldPos("QR_RESULTA")
nPosTeste 	:= GdFieldPos("QR_TESTE")
			
For ny := 1 To Len(aCols)
	If aCols[n][nPosQuestao] == aCols[ny][nPosQuestao] .And.;
		cVar == aCols[ny][nPosAlterna] .And.	n # ny .And.;
		!aCols[ny][Len(aCols[ny])] .And. aCols[n][nPosTeste] == aCols[ny][nPosTeste]
		Help("",1,"A010JAEXISTE")
		Return .F.
	EndIf
Next ny

//Teste
dbSelectArea("SQQ")
dbSetOrder(1)
dbGotop()
dbSeek(xFilial("SQQ")+aLbx[oLbx:nAt][1])
While !Eof() .And. xFilial("SQQ")+aLbx[oLbx:nAt][1] == ;
	QQ_FILIAL+QQ_TESTE
	If QQ_QUESTAO == aCols[n][nPosQuestao]
		lTeste:= .T.
		Exit
	EndIf
	dbSkip()
EndDo

If !lTeste
	Help("",1,"A010NTESTE")		// Nao existe a questao para o teste selecionado
	Return .F.
EndIf

// Questoes
dbSelectArea("SQO")
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SQO")+aCols[n][nPosQuestao])
	Help("",1,"A010NEXISTE")
	Return .F.
EndIf

// Alternativas  
If Empty( SQO->QO_ESCALA )	//Busca no Cadastro de Alternativas (SQP)

	dbSelectArea("SQP")
	dbSetOrder(1)
	dbGotop()
	If dbSeek(xFilial("SQP")+aCols[n][nPosQuestao])
		While !Eof() .And. xFilial("SQP")+aCols[n][nPosQuestao] ==;
			SQP->QP_FILIAL+SQP->QP_QUESTAO
			If cVar == SQP->QP_ALTERNA
				lAlterna := .T.
				nResulta := SQP->QP_PERCENT
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		If Empty(cVar)
			lAlterna := .T.
			nResulta := 100
		EndIf
	EndIf
Else

	dbSelectArea("RBL") 
	dbSetOrder(1)
	dbGoTop()		 
	If dbSeek(xFilial("RBL")+SQO->QO_ESCALA)
		While !Eof() .And. xFilial("RBL")+SQO->QO_ESCALA ==;
						 RBL->RBL_FILIAL+RBL->RBL_ESCALA 
			If cVar == RBL->RBL_ITEM
				lAlterna	:= .T. 
				nResulta	:= RBL->RBL_VALOR
			EndIf
			dbSkip()						 	
		EndDo 
	Else
		If Empty(cVar)
			lAlterna := .T.
			nResulta := 100
		EndIf
	EndIf
EndIf

If !lAlterna
	Help("",1,"A010NALTERN")	// Nao existe a alternativa selecionada. Verifique se a questao nao e descritiva
	Return .F.
EndIf

aCols[n][nPosResulta] := nResulta
oGet04:Refresh()

// Atualiza o resultado com os pontos do teste
A010CalcPontos(oLbx:nAt)
oLbx:Refresh()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010F4   ³ Autor ³ Cristina Ogura        ³ Data ³ 16.12.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a consulta das questoes e alternativas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A120F4(a,b,c,ExpC1,ExpC2,ExpC3)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ a,b,c = parametros padroes quando utiliza-se o Set Key     ³±±
±±³          ³ ExpC1 = Arquivo a pesquisar no SX3                         ³±±
±±³          ³ ExpC2 = Variavel que sera usada para o Seek                ³±±
±±³          ³ ExpC3 = Nome do campo em o cursor deve estar posicionado   ³±±
±±³          ³         para ativar esta rotina.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010F4()
Local cVar 			:= ReadVar()
Local aArrayF4		:= {}
Local cCadastro		:= OemToAnsi(STR0027) //"Consulta Questoes e Alternativas do Teste"
Local oQual, oDlg
Local cQuestao		:= ""
Local nOpca			:= 0
Local nPosQuestao	:= 0
Local nPosAlterna	:= 0
Local nPosResulta	:= 0
Local nPosTeste		:= 0
Local nPosQual		:= 1
Local ny			:= 0
Local nPosTes		:= 0  
Local bSet15
Local bSet24
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Set Key VK_F4 To
nPosTes	:= GdFieldPos("QR_TESTE")

If Empty(cVar) .Or. Trim(UPPER(ReadVar()))!= "M->QR_TESTE"
   	Set Key VK_F4 To A010F4()
   	Return .T.
EndIf
	
dbSelectArea("SQQ")
dbSetOrder(1)
If	dbSeek(xFilial("SQQ")+aLbx[oLbx:nAt][1])
	While !Eof() .And. xFilial("SQQ")+aLbx[oLbx:nAt][1] ==;
		QQ_FILIAL+QQ_TESTE
		dbSelectArea("SQO")
		dbSetOrder(1)
		dbSeek(xFilial("SQO")+SQQ->QQ_QUESTAO)
		
		cQuestao := Substr(SQO->QO_QUEST,1,30)
		dbSelectArea("SQP")
		dbSetOrder(1)
		If dbSeek(xFilial("SQP")+SQQ->QQ_QUESTAO)
			While !Eof() .And. 	xFilial("SQR")+SQQ->QQ_QUESTAO ==;
				QP_FILIAL+QP_QUESTAO
				AADD(aArrayF4,{SQQ->QQ_ITEM,SQO->QO_QUESTAO,cQuestao,SQP->QP_ALTERNA,SQP->QP_DESCRIC,STR(SQP->QP_PERCENT)})
				cQuestao:=Replicate("°",250)
				dbSkip()
			EndDo
		Else
			// Questoes descritivas
			AADD(aArrayF4,{SQQ->QQ_ITEM,SQO->QO_QUESTAO,cQuestao,Space(02),Space(250),Space(08)})
		EndIf
		
		dbSelectArea("SQQ")
		dbSetOrder(1)
		dbSkip()
	EndDo
EndIf

If Len(aArrayF4) == 0
   	Help("",1,"A010NAOHA")
   	Set Key VK_F4 To A010F4()
  	Return .T.
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize( , .T., 100)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T., .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )

nOpca:= 0
DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
@ aObjSize[1,1],aObjSize[1,2] SAY OemtoAnsi(STR0028)+aLbx[oLbx:nAt][3]+"  -  "+aLbx[oLbx:nAt][4]; //"Topico:   "
FONT oFont1	COLOR CLR_BLUE PIXEL
@ aObjSize[2,1],aObjSize[2,2] LISTBOX oQual VAR cVar FIELDS HEADER	OemToAnsi(STR0029),;            //"Item "
OemToAnsi(STR0030),;            //"Cod.Questao"
OemToAnsi(STR0031),;            //"Descricao Questao"
OemToAnsi(STR0032),;            //"Alternativa"
OemToAnsi(STR0033),;            //"Descricao Alternativa"
OemToAnsi(STR0034) SIZE aObjSize[2,3],aObjSize[2,4]; //"Resultado"
ON DBLCLICK (nOpca := 1,oDlg:End()) PIXEL
oQual:SetArray(aArrayF4)
oQual:bLine := { || {aArrayF4[oQual:nAT][1],aArrayF4[oQual:nAT][2],aArrayF4[oQual:nAT][3],aArrayF4[oQual:nAT][4],aArrayF4[oQual:nAT][5],aArrayF4[oQual:nAT][6]}}

bSet15 := {|| nOpca := 1,nPosQual:=oQual:nAt,oDlg:End()}
bSet24 := {|| oDlg:End()}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, aButtons) CENTERED

If nOpca == 1

	nPosQuestao := GdFieldPos("QR_QUESTAO")
	nPosAlterna := GdFieldPos("QR_ALTERNA")
	nPosResulta := GdFieldPos("QR_RESULTA")
	nPosTeste 	:= GdFieldPos("QR_TESTE")
			
	
	For ny := 1 To Len(aCols)
		If aArrayF4[nPosQual][2] == aCols[ny][nPosQuestao] .And.;
			aArrayF4[nPosQual][4] == aCols[ny][nPosAlterna] .And.;
			!aCols[ny][Len(aCols[ny])] .And.;
			n # ny
			Help("",1,"A010JAEXISTE")
			Set Key VK_F4 To A010F4()
			Return .F.
		EndIf
	Next ny
	
	aCols[n][nPosTeste]		:= aLbx[oLbx:nAt][1]
	aCols[n][nPosQuestao] 	:= aArrayF4[nPosQual][2]
	aCols[n][nPosAlterna] 	:= aArrayF4[nPosQual][4]
	aCols[n][nPosResulta] 	:= Val(aArrayF4[nPosQual][6])
	
	M->QR_TESTE				:= aCols[n][nPosTeste]
	M->QR_QUESTAO 			:= aCols[n][nPosQuestao]
	M->QR_ALTERN			:= aCols[n][nPosAlterna]
	M->QR_RESULTA			:= aCols[n][nPosResulta]
	
	oGet04:Refresh()
EndIf

Set Key VK_F4 To A010F4()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010Tempo³ Autor ³ Cristina Ogura        ³ Data ³ 16.12.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o tempo de experiencia e de trabalho na area do    ³±±
±±³          ³ candidato.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Tempo()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function A010Tempo()
Local nx 		:= 0
Local nPosAdmis	:= 0
Local nPosDemis	:= 0
Local nPosArea	:= 0
Local nTpTrab	:= 0
Local nTpExper	:= 0
Local nAno		:= 0
Local dAdmissao	:= dDemissao := CtoD("")
Local cArea		:= M->QG_AREA

aHeader		:= {}
aCols  		:= {}
aHeader		:= aClone(aListPast[2][1])
aCols  		:= aClone(aListPast[2][2])
nPosAdmis 	:= GdFieldPos("QL_DTADMIS")		// Data Admissao  
nPosDemis 	:= GdFieldPos("QL_DTDEMIS")		// Data Demissao   
nPosArea 	:= GdFieldPos("QL_AREA")			// Area do Historico

If nPosAdmis > 0 .And. nPosDemis > 0 .And. nPosArea > 0 // Devido algum campo esteja em desuso
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])] .And. !Empty(aCols[nx][nPosAdmis])
			dDemissao := aCols[nx][nPosDemis]
			dAdmissao := aCols[nx][nPosAdmis]
			
			If Empty(aCols[nx][nPosDemis])
				dDemissao := dDatabase
			EndIf
			
			nAno:= (dDemissao - dAdmissao) / 365
			If aCols[nx][nPosArea] == cArea
				nTpExper+= nAno
			EndIf
			nTpTrab+= nAno
		EndIf
	Next nx
EndIf


Return {nTpTrab,nTpExper}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A010CalcP.³ Autor ³ Cristina Ogura        ³ Data ³ 16.12.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula os pontos dos questoes e grava no total do teste    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A010CalcPontos(ExpC2)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nPos = posicao a ser atualizado do listbox       			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010CalcPontos(nPos)
Local nx			:= 0
Local ny            := 0
Local nPontos		:= 0
Local nPercent		:= 0
Local nPosQuestao 	:= 0
Local nPosAlterna	:= 0
Local nPosResulta	:= 0
Local cAux  		:= ""
Local aAuxCols		:= {}
Local nTam			:= 0
Local cTeste		:= ""

aAuxCols:= Aclone(aCols)
                            
nPosQuestao := GdFieldPos("QR_QUESTAO")
nPosAlterna := GdFieldPos("QR_ALTERNA")
nPosResulta := GdFieldPos("QR_RESULTA")
		
aAuxCols := ASort(aAuxCols,,,{ |x,y| x[nPosQuestao]+x[nPosAlterna] < ;
y[nPosQuestao]+y[nPosAlterna]})

cAux:= aAuxCols[1][nPosQuestao]
For ny := 1 To Len(aAuxCols)
	If !aAuxCols[ny][Len(aAuxCols[ny])]				// Deletado
		If cAux # aAuxCols[ny][nPosQuestao]
			If nPercent > 0
				dbSelectArea("SQO")
				dbSetOrder(1)
				If dbSeek(xFilial("SQO")+cAux)
					nPontos+= ((SQO->QO_PONTOS * nPercent) / 100)
				EndIf
			EndIf
			
			nPercent := 0
			cAux:= aAuxCols[ny][nPosQuestao]
		EndIf
		
		If nPercent == 100
			nPercent := 99
		Else
			nPercent += aAuxCols[ny][nPosResulta]
		EndIf
	EndIf
	
Next ny

If nPercent > 0
	dbSelectArea("SQO")
	dbSetOrder(1)
	If dbSeek(xFilial("SQO")+cAux)
		nPontos+= ((SQO->QO_PONTOS * nPercent) / 100)
	EndIf
EndIf

aLbx[nPos][5]   := Str(nPontos,7,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Nota do Teste no Curriculo. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao == 3 .Or. nOpcao == 4

	nPontos := 0           
	nTam	:= Len(aLbx)
	cTeste 	:= aLbx[nTam][1]
	For nx := 1 To nTam
		If cTeste == aLbx[nx][1] 
			nPontos += Val(aLbx[nx][5])
		EndIf
	Next nx
	
	dbSelectArea("SQG")
	dbSetOrder(1)
	dbSeek(xFilial("SQG")+M->QG_CURRIC)
	M->QG_NOTA	:= nPontos
	
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R010Grupo³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de validacao quando digitar o grupo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R010Grupo(ExpO1,ExpC1,ExpC2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto do grupo                         			  ³±±
±±³          ³ ExpC1 = Codigo do Grupo                         			  ³±±
±±³          ³ ExpC2 = Descricao do Grupo                      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R010Grupo(oGrupo,cGrupo,cDesc,nEstou)
Local aSaveArea := GetArea()
Local lFlag		:= .F.

If nEstou # 4
	Return .T.
EndIf

If !Empty(cGrupo)
	dbSelectArea("SQ0")
	dbSetOrder(1)
	If !dbSeek(xFilial("SQ0")+cGrupo)
		Help(" ",1,"A010Grupo")	// Grupo nao cadastrado.
		RestArea(aSaveArea)			// Digite um grupo valido ou selecione outro via F3
		Return .F.					
	EndIf
	cDesc 		:= SQ0->Q0_DESCRIC
	
	// Quando mudar de Grupo limpar o acols
	If nOpcao == 3			// Inclusao
		If (cGrupo # cAntGrupo) .And. !Empty(cAntGrupo)
			lFlag:= .T.
		EndIf
	EndIf
	
	If lFlag
		aCols	:= {}
		aCols 	:= Array(1, Len(aHeader) + 1)
		a010Header("SQI","QI_CURRIC\QI_GRUPO",@aCols)
		aCols[1][Len(aHeader)+1] := .F.
		n:= 1
		oGet03:oBrowse:lDisablePaint := .F.
		oGet03:oBrowse:CallRefresh(.T.)
	EndIf
	
	cDesc 		:= SQ0->Q0_DESCRIC
	cAntGrupo	:= cGrupo
	M->QG_GRUPO := cGrupo	//Atualizar campo do SQG qdo. atualizar Grupo na pasta Qualificacoes
	oGrupo:Refresh(.T.)
Else
	cDesc 		:= ""
	cAntGrupo	:= ""
	M->QG_GRUPO := "	//Atualizar campo do SQG qdo. atualizar Grupo na pasta Qualificacoes
	oGrupo:Refresh(.T.)	
Endif

RestArea(aSaveArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Header³ Autor ³ Cristina Ogura       ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o array com os dados do aHeader                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Header(ExpC1,ExpC2,ExpA1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                        			  ³±±
±±³          ³ ExpC1 = String com campos a ser omitido         			  ³±±
±±³          ³ ExpC2 = Array do acols                          			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Header(cAlias,cString,aTmpCols)
Local nUsado:= 0

dbSelectArea("SX3")
dbSeek(cAlias)
nUsado:=0
While !EOF() .And. (x3_arquivo == cAlias)
	If X3USO(x3_usado) .AND. cNivel >= x3_nivel .And.;
		( ! Trim(SX3->X3_CAMPO) $ cString )
		nUsado++
		If x3_tipo == "C"
			aTmpCols[1][nUsado] := SPACE(x3_tamanho)
		ElseIf x3_tipo == "N"
			aTmpCols[1][nUsado] := 0
		ElseIf x3_tipo == "D"
			aTmpCols[1][nUsado] := CTOD("  /  /  ")
		ElseIf x3_tipo == "M"
			aTmpCols[1][nUsado] := ""
		Else
			aTmpCols[1][nUsado] := .F.
		EndIf
		If x3_context == "V"
			aTmpCols[1][nUsado] := CriaVar(allTrim(x3_campo))
		EndIf
	EndIf
	dbSkip()
EndDo

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Pesq ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o listbox da pesquisa dos fat e grad da avaliacao    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Pesq()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Pesq(nEstou)
Local aSaveArea := GetArea()
Local aArray	:= {}
Local cCadastro	:= OemtoAnsi(STR0035) //"Selecione os Fatores da Avaliacao"
Local nPosFator	:= 0
Local nPosGrau	:= 0
Local nPosDFat 	:= 0
Local nPosRec	:= 0
Local nOpca		:= 0
Local nPos		:= 0
Local oDlg, oQual, oOk, oNo
Local ny		:= 0
Local nx		:= 0
Local cDesc		:= ""
Local cFator	:= ""
Local lExiste	:= .F.
Local lFlag		:= .F.
Local cVar		:= ""
Local bSet15
Local bSet24
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

If nEstou # 4 .Or. nOpcao == 5 .Or. nOpcao == 2
	Return .T.
EndIf

If Empty(cGrupo)
	Help(" ",1,"A010VAZIO")					// Grupo nao pode estar vazio.
	Return .F.									// Digite um grupo
EndIf

oOk := LoadBitmap( GetResources(), "Enable" )
oNo := LoadBitmap( GetResources(), "LBNO" )

// Fatores Avaliacao
dbSelectArea("SQ1")
dbSetOrder(1)
If	dbSeek(xFilial("SQ1")+cGrupo)
	While !Eof() .And. xFilial("SQ1")+cGrupo == Q1_FILIAL+Q1_GRUPO
		
		cFator		:= SQ1->Q1_FATOR
		cSXBFator	:= cFator
		cDesc		:= SQ1->Q1_DESCSUM
		// Graduacao Avaliacao
		dbSelectArea("SQ2")
		dbSetOrder(1)
		If dbSeek(xFilial("SQ2")+SQ1->Q1_GRUPO+SQ1->Q1_FATOR)
			While !Eof() .And. xFilial("SQ2")+SQ1->Q1_GRUPO+SQ1->Q1_FATOR ==;
				Q2_FILIAL+Q2_GRUPO+Q2_FATOR
				
				AADD(aArray,{.F.,cFator,cDesc,SQ2->Q2_GRAU,SQ2->Q2_DESC,SQ1->Q1_FATOR})
				dbSkip()
			EndDo
		EndIf
		
		dbSelectArea("SQ1")
		dbSetOrder(1)
		dbSkip()
	EndDo
EndIf

// Montar o listbox com ja marcados
If !Empty(aCols[1][1]) .And. !Empty(aCols[1][2])
	A010Marcados(@aArray)
EndIf

If Len(aArray) == 0
	Help("",1,"A010PESQ")		// Nao existem fatores neste grupo para ser pesquisado
	RestArea(aSaveArea)
	Return .T.
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize( , .T., 50)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T., .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )


DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	@ aObjSize[1,1],aObjSize[1,2] LISTBOX oQual VAR cVar FIELDS HEADER	" ",;
	OemToAnsi(STR0036),;	        //"Fator"
	OemToAnsi(STR0037),;           //"Descricao Fator"
	OemToAnsi(STR0038),;           //"Grau"
	OemToAnsi(STR0039) SIZE aObjSize[1,3],aObjSize[1,4] PIXEL //"Descricao Grau"
	oQual:SetArray(aArray)
	oQual:bLine := { || {If(	aArray[oQual:nAt,1],oOk,oNo),;
	aArray[oQual:nAt,2],;
	aArray[oQual:nAt,3],;
	aArray[oQual:nAt,4],;
	aArray[oQual:nAt,5]}}
	oQual:blDblClick := {|a,b,c,Self| a010Mark(a,b,oQual,@aArray) }
	
	bSet15 := {|| nOpca := 1,oDlg:End()}
	bSet24 := {|| oDlg:End()} 
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bSet15,bSet24,Nil,aButtons) CENTERED

If nOpca == 1 			// Confirma
	nPosFator 	:= GdFieldPos("QI_FATOR")
   	nPosDFat 	:= GdFieldPos("QI_DESCFAT")
   	nPosGrau 	:= GdFieldPos("QI_GRAU")
	nPosDGra 	:= GdFieldPos("QI_DESCGRA")
	nPosRec		:= GdfieldPos("QI_REC_WT")
	nPos 		:= 0
	
	// Controle da 1a vez quando acols vazio
	If Empty(aCols[1][nPosFator]) .And. Empty(aCols[1][nPosGrau])
		For ny := 1 To Len(aArray)
			If aArray[ny][1]
				If nPos # 0
					aAdd(aCols, aClone(aCols[Len(aCols)]))
				EndIf
				nPos := IIf(nPos==0,1,Len(aCols))
				aCols[nPos][nPosFator] := aArray[ny][6]
				aCols[nPos][nPosGrau]  := aArray[ny][4]
				aCols[nPos][nPosDFat]  := aArray[ny][3]
				aCols[nPos][nPosDGra]  := aArray[ny][5]
				aCols[nPos][nPosRec ]  := 0
				aCols[nPos][Len(aCols[nPos])] := .F.
			EndIf
		Next ny
	Else
		// Marcar todos como deletado
		For ny := 1 To Len(aCols)
			aCols[ny][Len(aCols[ny])] := .T.
		Next ny
		
		For ny := 1 To Len(aArray)
			If aArray[ny][1]				// Marcado
				lFlag := .F.				// Marcar para incluir um novo registro
				For nx := 1 To Len(aCols)
					If aArray[ny][6] == aCols[nx][nPosFator]
						If	aArray[ny][4] == aCols[nx][nPosGrau]
							aCols[nx][Len(aCols[nx])] := .F.
							lFlag 	:= .T.
						Else
							lFlag 	:= .F.
						EndIf
						Exit
					EndIf
				Next nx
				If !lFlag
					aAdd(aCols, aClone(aCols[Len(aCols)]))
					nPos := Len(aCols)
					aCols[nPos][nPosFator] := aArray[ny][6]
					aCols[nPos][nPosGrau]  := aArray[ny][4]
					aCols[nPos][nPosDFat]  := aArray[ny][3]
					aCols[nPos][nPosDGra]  := aArray[ny][5]
					aCols[nPos][nPosRec ]  := 0
					aCols[nPos][Len(aCols[nPos])] := .F.
					lFlag:= .F.
				EndIf
			EndIf
		Next ny
		
		If lExiste
			Help(" ",1,"A010EXISTE")	// Existe fator do cargo igual ao cargo que esta sendo copiado.
		EndIf							// Verifique pois o fator foi marcado como deletado.
	EndIf
	n		:= 1
EndIf

oGet03:ForceRefresh(.T.)

RestArea(aSaveArea)

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010Mark ³ Autor ³ Cristina Ogura        ³ Data ³12/08/96  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca o campo do SX3                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Numero referente a linha                          ³±±
±±³          ³ ExpN2 := Numero referente a coluna                         ³±±
±±³          ³ ExpO1 := Objeto em uso                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A010Mark(nRow,nCol,oUso,aArray)
Local nx	:= 0
Local lFaz	:= .T.
Local cFator:= aArray[oUso:nAt][6]

For nx := 1 To Len(aArray)
	If cFator == aArray[nx][6] .And. aArray[nx][1] .And. nx#oUso:nAt
		Help(" ",1,"A010Marca")		// Este fator ja foi selecionado.
		lFaz:= .F.
		Exit
	EndIf
Next nx

If lFaz
	aArray[oUso:nAt,1] := !aArray[oUso:nAt,1]
	oUso:Refresh()
EndIf

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Marcados  ³ Autor ³ Cristina Ogura   ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o array com os itens que ja estao marcados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Marcados(ExpA1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Array com todos os itens                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Marcados(aArray)
Local aSaveArea := GetArea()
Local nx		:= 0
Local ny		:= 0
Local nPosFator	:= 0
Local nPosGrau	:= 0
   
nPosFator := GdFieldPos("QI_FATOR")
nPosGrau  := GdFieldPos("QI_GRAU")

For ny := 1 To Len(aCols)
	For nx := 1 To Len(aArray)
		If aCols[ny][nPosFator] == aArray[nx][6] .And.;
			aCols[ny][nPosGrau]  == aArray[nx][4] .And.;
			!aCols[ny][Len(aCols[ny])]
			aArray[nx][1] := .T.
			Exit
		EndIf
	Next nx
Next ny

RestArea(aSaveArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Grau ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o grau digitado                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Grau()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Grau()
Local aSaveArea := GetArea()
Local nPosFator	:= 0
Local lRet		:= .T. 

nPosFator := GdFieldPos("QI_FATOR")

dbSelectArea("SQ2")
dbSetOrder(1)
If !dbSeek(xFilial("SQ2")+cGrupo+aCols[n][nPosFator]+&(ReadVar()))
	Help(" ",1,"A010Grau")		// Este grau nao pertence a este fator e grupo
	lRet := .F.
EndIf

RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010Fator³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o fator digitado                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010Fator()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010Fator()
Local ny 		:= 0
Local aSaveArea := GetArea()
Local nPosFator	:= 0

dbSelectArea("SQ1")
dbSetOrder(1)
If !dbSeek(xFilial("SQ1")+cGrupo+&(ReadVar()))
	Help(" ",1,"A010FAT01")						// Codigo do Fator invalido
	RestArea(aSaveArea)
	Return .F.
EndIf
                               
nPosFator := GdFieldPos("QI_FATOR")

For ny := 1 to Len(aCols)
	If	aCols[ny][nPosFator] == &(ReadVar()) .And.;
		n # ny .And. !aCols[ny][Len(aCols[ny])]
		Help(" ",1,"A010FAT02")
		RestArea(aSaveArea)
		Return .F.
	EndIf
Next ny

cSXBFator	:= aCols[n][nPosFator]

RestArea(aSaveArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Rs010Desc ³ Autor ³ Cristina Ogura        ³ Data ³ 27.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz descricao do grau e fator na Qualificacao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³RS010DESC()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA010  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Rs010Desc(cAlias,cCpoRet,cCodPesq,lRelac)
Local aSaveArea := GetArea()
Local cPesq		:= 0
Local nPosHead	:= 0
Local nPos		:= 0
Local cRet		:= ""
Local lRet	
Local cContFat 	:= ""

Private cConteudo := ""
cPesq := If (lRelac,cCodPesq,ReadVar())

If IsInGetDados( { cPesq } )
	cConteudo	:= GDFieldGet(cPesq, n)
Else  
	If ! lRelac
  		cConteudo := &(ReadVar())
    Else
  	 	cConteudo := &("SQI->"+cPesq) 
   	EndIf
EndIf

If "FATOR"$ AllTrim(cPesq)
	If lRelac .And. Empty(cConteudo)
		cConteudo:= SQI->QI_FATOR
	EndIf
	If !Empty(cConteudo)
		cRet 		:= TrmDesc(cAlias,cGrupo+cConteudo,"SQ1->Q1_DESCSUM")
		cSXBFator	:= cConteudo
	Else
		cRet := CriaVar("Q1_DESCSUM")
	EndIf
ElseIf "GRAU"$ AllTrim(cPesq)
	If lRelac .And. Empty(cConteudo)
		cConteudo := SQI->QI_GRAU
	EndIf
	If !Empty(cConteudo)
		If !lRelac
			nPosHead := GdFieldPos("QI_FATOR")
			If nPosHead > 0
			   	cContFat := aCols[n,nPosHead]
			Endif
		EndIf
		cRet := TrmDesc(cAlias,(cGrupo+If(lRelac,SQI->QI_FATOR,cContFat)+cConteudo),"SQ2->Q2_DESC")
	Else
		cRet := CriaVar("Q2_DESC")
	EndIf
EndIf

If ! lRelac
	//--Igualar no Acols o Descricao
	nPos := GdFieldPos(cCpoRet)
	If nPos > 0
		aCols[n,nPos] := cRet
		lRet := .T.
	EndIf
Else
	lRet := cRet
EndIf

RestArea(aSaveArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Rs010Grau ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o grau digitado				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Rs010Grau()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA010  													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Rs010Grau()
Local cGrau 	:= M->QI_GRAU
Local nPosFator := GdFieldPos("QI_FATOR")

If Empty(cGrau)
	cGrau := &(ReadVar())
EndIf

dbSelectArea("SQ2")
dbSetOrder(1)
If !dbSeek(xFilial("SQ2")+cGrupo+aCols[n][nPosFator]+cGrau)
	Help("",1,"TRA020GRAU")		// Grau nao cadastrado para este Grupo/Fator
	Return .F.
EndIf

Return .T.

Function fBotao(oFolder)
//--Botaão para parar na Enchoice
DEFINE SBUTTON oBtnF FROM 5000,5000  TYPE  4 ENABLE OF oFolder:aDialogs[1]
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Rs010VerF ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe todos os fatores no SQV.		   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Rs010VerF()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA010  													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rs010VerF(lRet,cAuxFil,cAuxCur)
Local aArea	:= GetArea()
Local aSQI	:= {}

cAuxFil	:= If(xFilial("SQI")=Space(FWGETTAMFILIAL),Space(FWGETTAMFILIAL),cAuxFil)

dbSelectArea("SQI")
dbSetOrder(1)
If 	dbSeek(cAuxFil+cAuxCur)
	ProcRegua(SQI->(Reccount()))
	While !Eof() .And. cAuxFil+cAuxCur == SQI->QI_FILIAL+SQI->QI_CURRIC
		IncProc()
	 	Aadd(aSQI,{SQI->QI_FILIAL,SQI->QI_FATOR,SQI->QI_GRAU})	
	 	dbSkip()
	EndDo
EndIf	

If !FVerFatG(aSQI)
	lRet := .F.
EndIf	
		
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Rs010Desc2³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 01/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Descricao de Campos virtuais			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Rs010Desc2(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA010  													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Rs010Desc2(nOpc)
Local aSaveArea := GetArea()
Local lRet		:= .T.
Local cCod  
Local cDescRet   
Local cAlias
Local nPosDesc 
Local cEscala := ""
                         
If nOpc == 1
 	cCod 	:= M->QM_CURSO
	cAlias	:= "SQT"
	cDescRet:= "SQT->QT_DESCRIC"	
	nPosDesc:= GdFieldPos("QM_DCURSO")

ElseIf nOpc == 2
	cCod := M->QM_CDCURSO
	cAlias	:= "RA1"
	cDescRet:= "RA1->RA1_DESC"	
	nPosDesc:= GdFieldPos("QM_DCURFUN")

ElseIf nOpc == 3
	cCod := M->QM_CDENTID
	cAlias	:= "RA0"
	cDescRet:= "RA0->RA0_DESC"	
	nPosDesc:= GdFieldPos("QM_DENTFUN")
	
ElseIf nOpc == 4       
	cEscala := Rs010Nivel()
	cCod := cEscala + M->QM_NIVEL
	
	cAlias	:= "RBL"
	cDescRet:= "RBL->RBL_DESCRI"	
	nPosDesc:= GdFieldPos("QM_DNIVEL")
EndIf                      

If __LANGUAGE == "SPANISH"
	cOutros := "OTROS"
Elseif __LANGUAGE == "ENGLISH"
	cOutros := "OTHERS"
Else
	cOutros:= "OUTROS"
Endif                      
            

dbSelectArea(cAlias)
dbSetOrder(1)
If dbSeek(xFilial(cAlias)+cCod)
	aRetCampo:= ExisteCampo("QM_DCURSO",.F.,.F.,.T.) 
	If cDescRet == "SQT->QT_DESCRIC" 
		If cOutros <> allTrim(&cDescRet)  //"OUTROS"
			aCols[n][nPosDesc] := &cDescRet
		ElseIf aRetCampo[2] == 0
			aCols[n][nPosDesc] := SQM->QM_DCURSO
		Else
			aCols[n][nPosDesc] := ""
		Endif
	Elseif cDescRet # "SQT->QT_DESCRIC"	
		aCols[n][nPosDesc] := &cDescRet
	Endif		
Else
	Aviso(STR0047,STR0048,{"OK"})	//"Atencao"#"Codigo nao cadastrado."
	lRet := .F.
EndIf

RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Rs010Init ³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Descricao de Campos virtuais			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Rs010Init(nOpc)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA010  	- X3_RELACAO									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Rs010Init(nOpc)
Local aSaveArea := GetArea()
Local cCod		:= "" 
Local cDesc 	:= "" 
Local cDescRet	:= ""   
Local cAlias 	:= ""
Local cEscala 	:= ""

If nOpc == 1
	cEscala := Rs010Nivel(SQM->QM_CURSO)
	cCod := cEscala + SQM->QM_NIVEL
	
	cAlias	:= "RBL"
	cDescRet:= "RBL->RBL_DESCRI"	
EndIf                      

dbSelectArea(cAlias)
dbSetOrder(1)
If dbSeek(xFilial(cAlias)+cCod)
	cDesc := &cDescRet
EndIf

RestArea(aSaveArea)

	
Return cDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rsp010Leg     ³ Autor ³Emerson Grassi    ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aciona Legenda de cores da Mbrowse.				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rsp010Leg()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rsp010Leg()
             
Local aSaveArea	:= GetArea()
Local aCores 	:= {}
Local aCor		:= {}

aCores  := { 	{ "001",'BR_VERDE' 		},;
				{ "   ",'BR_VERDE' 		},;
				{ "002",'DISABLE' 		},;
				{ "003",'BR_AMARELO'	},;
				{ "004",'BR_CINZA'		},;
				{ "005",'BR_LARANJA'	},;
				{ "006",'BR_MARROM' 	},;
				{ "007",'BR_PINK' 		},;
				{ "FUN",'BR_AZUL' 		}}

If ( lRspAltLeg )
	aCores := ExecBlock("RspAltLeg" , .F. , .F. , { {} , aCores } )
EndIf	
dbSelectArea("SX5")
dbSetOrder(1)
dbSeek(xFilial("SX5")+"R3")
While !Eof() .And. SX5->X5_TABELA == "R3"  
	nX := Ascan(aCores, {|x| x[1] == ALLTRIM(SX5->X5_CHAVE)} )
	If nX > 0
		Aadd(aCor,aCores[nX][2])
	Else
		Aadd(aCor,"BR_PRETO")
	EndIf
	dbSkip()
EndDo

TrmLegenda(0,"R3",aCor)

RestArea(aSaveArea)

Return(Nil)
                                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rsp010Vis     ³ Autor ³Emerson Grassi    ³ Data ³ 13/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza Curriculo atraves da Pesquisa.			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rsp010Vis()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rsp010Vis( cAlias , nReg )
Return( Rspa010( cAlias , nReg , 2 ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RsBoxFont     ³ Autor ³Emerson Grassi    ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna box de opcoes com as Fontes de Recrutamento.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RsBoxFont()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RsBoxFont()

Local cOpcBox

If Empty(SX3->X3_F3) //Dicionario antigo
	cOpcBox := ( "1=" + OemToAnsi(STR0054) + ";" )	//"Indicação de funcionário"
	cOpcBox += ( "2=" + OemToAnsi(STR0055) + ";" )	//"Indicaçãao de ex-funcionário" 
	cOpcBox += ( "3=" + OemToAnsi(STR0056) + ";" )	//"É ex-funcionário" 
	cOpcBox += ( "4=" + OemToAnsi(STR0057) + ";" )	//"Indicação de cliente" 		
	cOpcBox += ( "5=" + OemToAnsi(STR0058) + ";" )	//"Indicação de consultoria"
	cOpcBox += ( "6=" + OemToAnsi(STR0059) + ";" )	//"Anúncio em jornal" 		
	cOpcBox += ( "7=" + OemToAnsi(STR0060) + ";" )	//"Anúncio em revista especializada" 
	cOpcBox += ( "8=" + OemToAnsi(STR0061) + ";" )	//"Anúncio ou feira em Universidades" 
	cOpcBox += ( "9=" + OemToAnsi(STR0062) + ";" )	//"Sites de recrutamento" 
	cOpcBox += ( "A=" + OemToAnsi(STR0063) + ";" )	//"Espontâneo" 
	cOpcBox += ( "B=" + OemToAnsi(STR0064))			//"Outro"
EndIf

Return( cOpcBox )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rs010Nivel    ³ Autor ³Emerson Grassi    ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna box de opcoes de Nivel do curso.				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rs010Nivel()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010 / CSAA130  - Retorna Escala para o Campo QM_NIVEL  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rs010Nivel(cCurso)

Local cTipo		:= ""
Local cEscala	:= ""

Default cCurso	:= If(Type("aCols") == "U",GetMemVar("QM_CURSO"),GdFieldGet("QM_CURSO")) 

if !Empty(cCurso)
	dbSelectArea("SQT") 
	dbSetOrder(1)
	If dbSeek(xFilial("SQT")+cCurso)
		cTipo 	:= StrZero(Val(SQT->QT_TIPO),3)
		cEscala := Fdesc("SQX", cTipo, "QX_NIVEL ") 
	EndIf
Elseif (type("cTpCurso") != "U")
	cEscala := Fdesc("SQX", cTpCurso, "QX_NIVEL ")
EndIf
	
// Caso o retorno para a consulta padrão não tenha os dados necessários e/ou
// O curso não possua o campo QT_TIPO preenchido - Responsável por carregar os itens, 
// Evitar errorlog mandando executar uma consulta padrão vazia.	
If Empty(cEscala)
	cEscala := "!!"
EndIf	
	
Return( cEscala )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³RSP010Fill³ Autor ³ Joeudo Santana	    ³ Data ³ 12/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montagem das Getdados aHeader,aCols com adequaçã à		  ³±±
±±³		     ³ funcionalidade do Walk Trhu                     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPasta, nOpcx										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function RSP010Fill(nPasta,nOpcx)

Local nx
Local cChave	:=""        

nx:=If(Type( "n" ) == "U",NIL,n )

If nOpcx <> 3 	// Diferente de Inclusao
	cChave	:= SQG->QG_FILIAL+SQG->QG_CURRIC
Else                      
	cChave	:= M->QG_FILIAL+M->QG_CURRIC	
EndIf  

n:= Nil
    
 	Do Case             
		Case nPasta = 2  
		//	Historico Profissional
			cAlias		:="SQL"						 						//2-cAlias - area a ser utilizada;
			nOrder		:=1													//3-nOrder - ordem correspondente a chave de indice para preencher o  acols;
   			cSeekKey	:=cChave											//4-cSeekKey - chave utilizada no posicionamento da area para preencher o acols;               
			bSeekWhile	:={|| SQL->QL_FILIAL + SQL->QL_CURRIC}				//5-bSeekWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
			aNoFields	:= {"QL_CURRIC"}									//7-aNoFields - array contendo os campos que não estarão no aHeader;
	    
	    Case  nPasta = 3  
	    // Cursos / Escolaridade
		   	cAlias		:= "SQM"				 							//2-cAlias - area a ser utilizada;
			nOrder		:= 1  												//3-nOrder - ordem correspondente a chave de indice para preencher o  acols;
			cSeekKey	:= cChave							 				//4-cSeekKey - chave utilizada no posicionamento da area para preencher o acols;														
			bSeekWhile	:= {|| SQM->QM_FILIAL + SQM->QM_CURRIC}			//5-bSeekWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
			aNoFields	:= {"QM_CURRIC"}		         
        Case  nPasta = 4      
        // Qualificacoes do Curriculo
         	cAlias		:= "SQI"						 				 	//2-cAlias - area a ser utilizada;
			nOrder		:= 1  												//3-nOrder - ordem correspondente a chave de indice para preencher o  acols;
			cSeekKey	:= cChave											//4-cSeekKey - chave utilizada no posicionamento da area para preencher o acols;														
			bSeekWhile	:= {|| SQI->QI_FILIAL + SQI->QI_CURRIC}			//5-bSeekWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
			aNoFields	:= {"QI_CURRIC","QI_GRUPO"}							//7-aNoFields - array contendo os campos que não estarão no aHeader;	//aHeader	:= {} 
            bCriaVar	:= {| cField | CriaVarRh( cField ) }    
        Case  nPasta = 5 .or. nPasta = 6 
        //Avaliacao do Curriculo   
         	cAlias		:= "SQR" 				 							//2-cAlias - area a ser utilizada;
			nOrder		:= 1  												//3-nOrder - ordem correspondente a chave de indice para preencher o  acols;
			cSeekKey	:= xFilial("SQR")+SQG->QG_CURRIC					//4-cSeekKey - chave utilizada no posicionamento da area para preencher o acols;														
			bSeekWhile	:= {|| SQR->QR_FILIAL + SQR->QR_CURRIC} 			//5-bSeekWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
			aNoFields	:= If (nPasta == 5,{"QR_CURRIC","QR_MAT"},{"QR_CURRIC","QR_MAT","QR_TOPICO"})	   	     
    EndCase   
                                                            
	FillGetDados(nOpcx					,; //1-nOpcx - número correspondente à operação a ser executada, exemplo: 3 - inclusão, 4 alteração e etc;
				 cAlias					,; //2-cAlias - area a ser utilizada;
				 nOrder					,; //3-nOrder - ordem correspondente a chave de indice para preencher o  acols;
				 cSeekKey				,; //4-cSeekKey - chave utilizada no posicionamento da area para preencher o acols;
			 	 bSeekWhile				,; //5-bSeekWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
				 NIL					,; //6-uSeekFor - pode ser utilizados de duas maneiras:1- bloco-de-código, condição a ser utilizado para executar o Loop no While;2º - array bi-dimensional contendo N.. condições, em que o 1º elemento é o bloco condicional, o 2º é bloco a ser executado se verdadeiro e o 3º é bloco a ser executado se falso, exemplo {{bCondicao1, bTrue1, bFalse1}, {bCondicao2, bTrue2, bFalse2}.. bCondicaoN, bTrueN, bFalseN};
				 aNoFields				,; //7-aNoFields - array contendo os campos que não estarão no aHeader;
				 NIL					,; //8-aYesFields - array contendo somente os campos que estarão no aHeader;
				 NIL					,; //9-lOnlyYes - se verdadeiro, exibe apenas os campos de usuário;
				 NIL					,; //10-cQuery - query a ser executada para preencher o acols(Obs. Nao pode haver MEMO);
				 NIL					,;  //11-bMontCols - bloco contendo função especifica para preencher o aCols; Exmplo:{|| MontaAcols(cAlias)}
				 nOpcx==3 				,; //12-lEmpty       - Caso True ( default é false ), inicializa o aCols com somente uma linha em branco ( como exemplo na inclusão).
				 NIL					,; //13-aHeaderAux   - Caso necessite tratar o aheader e acols como variáveis locais ( várias getdados por exemplo; uso da MSNewgetdados )
				 NIL					,; //14-aColsAux     - Caso necessite tratar o aheader e acols como variáveis locais ( várias getdados por exemplo; uso da MSNewgetdados )
				 NIL					,; //15-bAfterAcols  - Bloco de código a ser executado após a inclusão de uma linha no Acols
				 NIL					,; //16-bBeforeCols  - bloco de código contendo expressão para sair do While, é executado antes de inserir nova linha no aCols
				 NIL					,; //17-bAfterHeader - bloco de código a ser executado após o preenchimento do aheader com os campos padrão e antes de incluir os campos reservados para o WalkThru. Ex: {|aHeader| AlterHeader(aHeader) }
				 NIL					,; //18-cAliasQry    - Informe o nome do alias a ser usado na área aberta por cQuery, opcionalmente.
				 NIL					)  //19-bCriaVar     - Bloco que será utilizado na hora de recuperar o valor do campo no loop de preenchimento do aCols. Formato: {| cField | CriaVarRh( cField ) }
	    
     

// Posiciona no final do arquivo para que o Inicialiazador padrao apresente os campos em branco  
dbSelectArea(cAlias)
dbGoBottom()
dbSkip()
n:= nx
Return  {aClone(aHeader), aClone(aCols), 1}

Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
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
 Local aRotina :={   	{ STR0001,"AxPesqui" , 0 , 1,,.F.},; 	//"Pesquisa"
						{ STR0002,"RSP010Rot", 0 , 2},;		//"Visual"
						{ STR0003,"RSP010Rot", 0 , 3},;		//"Inclui"
						{ STR0004,"RSP010Rot", 0 , 4},;		//"Altera"
						{ STR0005,"RSP010Rot", 0 , 5},; 	//"Exclui"
						{ STR0042,"RSP010Exc", 0 , 5},; 	//"Excl.&Grupo"
						{ STR0082,"RSP010Sen", 0 , 4},; //"Alt. senha"
					 	{ STR0041,"RSP010Leg",	0 , 2,,.F.},; 	//"Legenda"    
					   	{ STR0068,"MsDocument", 0, 4} }		//"Conhecimento"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ChkDtNa	³ Autor ³ Mauricio MR        	³ Data ³ 08.07.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data Nascimento  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION SQGVLDDtNa(dDtBas, dDtNas)
Local lRet  := .T.

If (dDtNas >= dDtBas)
	Help(" ",1,"DATINVALID")
	lRet:= .F.
 
Endif
	
		
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção   QM_CURSOWHENº Autor:| Érika              º Data ³  04/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para controle do "WHEN" no SX3, campo QM_DCURSO.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QM_CURSOWHEN()
           
Local lRet:= .F.
Local nPos:= GdFieldPos("QM_CURSO")

If nPos > 0
	If allTrim(fDesc("SQT", aCols[n][nPos], "QT_DESCRIC")) == STR0069  //outros
		lRet:= .T.
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³RSPA010CPFº Autor: Raphael Zampieri    º Data ³  12/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para verificar se o CPF digitado so possui caracteresº±±
±±º          ³de valor zero.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function RSPA010CPF(cCicChk,cCicVal)         
Local lRet:= .T.
Local nSomaCic := 0
Local nI 

If ( !Empty(AllTrim(cCicChk)) )
	For nI := 1 To Len(cCicChk)
		nSomaCic :=	nSomaCic + Val(SubStr(cCicChk,nI,01))
	Next nI
	
	//--- Verifica se o CPF so possui caracteres de valor zero
	If cPaisLoc == "BRA" .And. nSomaCic == 0
		Help(" ",1,"CPFINVALID")
		lRet := .F.
	//--- Se existir o ponto de entrada, realiza a validacao do usuario para o CPF
	ElseIf lRspChkCPF
		lRet := ExecBlock( "RspChkCPF" , .F., .F., { cCicChk } )
	EndIf
	
	//--- Realiza a validacao do sistema para o CPF
	If ( lRet, 	lRet := &cCicVal, )
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RspA010ValPE³ Autor ³ Allyson Mesashi       ³ Data ³ 22/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao ponto entrada de Inclusao/Alteracao de Curriculos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Rspa010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function RspA010ValPE()

Local lRet	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para checar os dados de inclusao/alteracao  |
//³ de curiculos. O retorno deve ser logico (.T. ou .F.)         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRs010ValPE
	lRet := ExecBlock( "Rs010ValPE", .F., .F. )
Endif

Return(lRet)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fNomeRFC    ³ Autor ³ Marcelo Silveira      ³ Data ³ 24/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenchimento automatico do campo Nome.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Rspa010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fNomeRFC()

If Alltrim(ReadVar() ) $ "M->QG_PRINOME#M->QG_SECNOME#M->QG_PRISOBR#M->QG_SECSOBR"

	M->QG_NOME := ALLTRIM(M->QG_PRINOME)+" "+ALLTRIM(M->QG_SECNOME)+" "+ALLTRIM(M->QG_PRISOBR)+ " "+ALLTRIM(M->QG_SECSOBR)

EndIf

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx3M ³ Autor ³ Equipe RH            ³ Data ³ 04.10.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajuste no SX3 p/ MEX     									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx3Mex()

Local aSaveArea   := GetArea()

dbSelectArea("SX3")
dbSetOrder(2)

If dbSeek("QG_DTNASC") 
	cX3_Valid 	:= "DtNasRFC(M->QG_CIC, M->QG_DTNASC)"	
	If Alltrim(SX3->X3_VALID) <> cX3_Valid
		RecLock("SX3",.F.)              	
		SX3->X3_VALID		:= cX3_Valid
		MsUnlock()  						
	EndIf  
EndIf  

If SX3->(dbSeek("QG_RESERV") )
	If Alltrim(SX3->X3_TITSPA) <> "Mat.Serv.Mil"
		RecLock("SX3",.F.)
		SX3->X3_TITSPA		:= "Mat.Serv.Mil"
		SX3->X3_DESCSPA		:= "Matricula Servicio Militar"		
		MsUnlock()
	EndIf
EndIf

If SX3->(dbSeek("QG_RG") )
	If Alltrim(SX3->X3_TITSPA) <> "IMSS"
		RecLock("SX3",.F.)
		SX3->X3_TITSPA		:= "IMSS"
		SX3->X3_DESCSPA		:= "IMSS"		
		MsUnlock()
	EndIf
EndIf
     
If SX3->(dbSeek("QG_ANOCHEG") )
	RecLock("SX3",.F.)
	SX3->X3_VALID   := ''
	SX3->X3_WHEN    := 'MsgAnoCheg()'
	SX3->X3_RELACAO := ''
	MsUnlock()
EndIf        

If SX3->(dbSeek("QG_NACIONA") )
	RecLock("SX3",.F.)
	SX3->X3_VALID   := 'If(M->QG_NATURAL="EX".And.M->QG_NACIONA!="10",MsgAnoCheg(), ExistCpo("SX5","34"+M->QG_NACIONA).AND.MsgAnoCheg())' 
	SX3->X3_WHEN    := ''
	MsUnlock()
EndIf    

If SX3->(dbSeek("QG_NATURAL") )
	RecLock("SX3",.F.)
	SX3->X3_VALID   := 'If(M->QG_NATURAL="EX" ,MsgAnoCheg(),ExistCpo("SX5","12"+M->QG_NATURAL).AND. MsgAnoCheg()) '
	SX3->X3_WHEN    := ''
	MsUnlock()
EndIf    

If SX3->(dbSeek("QG_CIC") )
	If Trim(SX3->X3_VALID) <> 'If(Empty(M->QG_CIC),.T.,CHKRFC(M->QG_CIC)) .AND. FHIST()'
		RecLock("SX3",.F.)
		SX3->X3_VALID   := 'If(Empty(M->QG_CIC),.T.,CHKRFC(M->QG_CIC)) .AND. FHIST()'
		MsUnlock()
	EndIf
Endif

If dbSeek("QG_ULTSAL") .And. SubsTr(X3_PICTURE,1,2) == "@E"
	RecLock("SX3",.F.)
	SX3->X3_PICTURE := "@R 999,999,999.99"
	MsUnlock()
EndIf
If dbSeek("QG_PRETSAL") .And. SubsTr(X3_PICTURE,1,2) == "@E"
	RecLock("SX3",.F.)
	SX3->X3_PICTURE := "@R 999,999,999.99"
	MsUnlock()
EndIf

dbSelectArea("SX3")                                              
dbSetOrder(1)

RestArea(aSaveArea)

Return (Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaHelp ³ Autor ³ Equipe RH        	³ Data ³ 20.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajuste no Help de campo 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()

Local aHelpPor	:= {}   
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  
Local lUpdate	:= .F.

AADD(aHelpPor,'Nacionalidade com código diferente de' )
AADD(aHelpPor,'10 digite o ano de chegada.')

AADD(aHelpSpa,'Nacionalidad con codigo diferente de')
AADD(aHelpSpa,'10 entrar con en el año de llegada.')

AADD(aHelpEng,'Nationality code different from 10')
AADD(aHelpEng,' enter the year of arrival.')

PutSX1Help("P"+"QG_ANOCHEG",aHelpPor,aHelpEng,aHelpSpa,lUpDate)
PutSX1Help("S"+"QG_ANOCHEG",aHelpPor,aHelpEng,aHelpSpa,lUpDate)	

Return (Nil)     


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MsgAnoCheg	 ³ Autor ³ Alceu Pereira    ³ Data ³ 20.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagens de validacao             						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±              
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MsgAnoCheg()
                   
Local cDescNatu := ''  
Local cDescNaci := ''
Local lRet 	    := .T. 
Local cNaciona  :="10"

If cPaisLoc == "BOL"
	cNaciona := "22"
EndIf

IF ( ReadVar() == "M->QG_NATURAL" ) .OR. ( ReadVar() == "M->QG_NACIONA" ) .OR. ( ReadVar() == "M->QG_ANOCHEG" )
	If AllTrim(M->QG_NATURAL) == "EX" .AND. AllTrim(M->QG_NACIONA) != cNaciona .AND.  AllTrim(M->QG_NACIONA) != ''       
		MsgAlert(STR0074, STR0047)
	ElseIf AllTrim(M->QG_NATURAL) == "EX" .AND. AllTrim(M->QG_NACIONA) == cNaciona
		cDescNatu := fDesc("SX5"  ,"12"+"EX"   ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		cDescNaci := fDesc("SX5"  ,"34"+cNaciona   ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		MsgAlert( STR0070 +cDescNatu+ STR0071 +cDescNaci ,STR0047) //Para naturalidade +____+ não e coerente ter a nacionalidade + _____ + , Atencao. 
	ElseIf AllTrim(M->QG_NATURAL) != "EX" .AND. AllTrim(M->QG_NACIONA) != cNaciona  .AND. Alltrim(M->QG_NATURAL) != '' .AND. AllTrim(M->QG_NACIONA) != ''
		cDescNatu := fDesc("SX5"  ,"12"+"EX"   ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		cDescNaci := fDesc("SX5"  ,"34"+cNaciona   ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		MsgAlert(STR0072 +cDescNatu+ STR0073 +cDescNaci ,STR0047) 	// Para a naturalidade diferente de +_____+ seria mais coerente ter no campo nacionalidade a nacionalidade +______+, Atencao. 
	Elseif AllTrim(M->QG_NATURAL) != "EX" .AND. AllTrim(M->QG_NACIONA) == cNaciona .AND. AllTrim( M->QG_ANOCHEG) != ''
		cDescNatu := fDesc("SX5"  ,"12"+"EX"   ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		cDescNaci := fDesc("SX5"  ,"34"+cNaciona ,"X5DESCRI()" ,13     ,SRA->RA_FILIAL)	           
		MsgAlert( STR0070 +cDescNatu+ STR0075 +cDescNaci+ STR0076 , STR0047)	
	Endif	
ENDIF	

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx3Bol³ Autor³ Equipe RH            ³ Data ³ 16.03.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajuste no SX3.        									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx3Bol()

	Local aSaveArea   := GetArea()
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	//Ajuste no Valid do campo QG_CIC para a Localização Bolivia 
	If SX3->(dbSeek("QG_CIC"))  
		cX3_Valid 	:= "FHIST()"	
		If Alltrim(SX3->X3_VALID) <> cX3_Valid
			RecLock("SX3",.F.)              	
			SX3->X3_VALID		:= cX3_Valid
			MsUnlock()  						
		EndIf  
	EndIf   
	
	If SX3->(dbSeek("QG_ANOCHEG") )
		RecLock("SX3",.F.)
		SX3->X3_VALID   := ''
		SX3->X3_WHEN    := 'MsgAnoCheg()'
		SX3->X3_RELACAO := ''
		MsUnlock()
	EndIf        
   
	If SX3->(dbSeek("QG_NACIONA"))
		cX3_Valid 	:= 'M->QG_NATURAL="EX".And.M->QG_NACIONA!="22",MsgAnoCheg(), ExistCpo("SX5","34"+M->QG_NACIONA).AND.MsgAnoCheg()'
		If Alltrim(SX3->X3_VALID) <> cX3_Valid
			RecLock("SX3",.F.)              	
			SX3->X3_VALID		:= cX3_Valid
			MsUnlock()  						
		EndIf  
	EndIf
	
	If SX3->(dbSeek("QG_NATURAL") )
		cX3_Valid 	:= 'If(M->QG_NATURAL="EX" ,MsgAnoCheg(),ExistCpo("SX5","12"+M->QG_NATURAL).AND. MsgAnoCheg()) '
		If Alltrim(SX3->X3_VALID) <> cX3_Valid
			RecLock("SX3",.F.)
			SX3->X3_VALID 		:= cX3_Valid
			MsUnlock()
		EndIf   
	EndIf	
	dbSelectArea("SX3")                                              
	dbSetOrder(1)
	
	RestArea(aSaveArea)

Return (Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³DtNasRFC  ³ Autor ³ Claudinei Soares    	³ Data ³ 22.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data Nascimento conforme o CFP para o Mexico	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION DtNasRFC(dDtRfc, dDtNas)
Local lRet  := .T.
Local dRFC
Local cAno
Local cMes
Local cDia

cAno := Substr(dDtRfc, 5,2)
cMes := Substr(dDtRfc, 7,2)
cDIA := Substr(dDtRfc, 9,2)

dRFC := ctod(cDia+"/"+cMes+"/"+cAno)   

If (dRFC <> dDtNas)
	If !(MsgYesNo(OemToAnsi(STR0077), OemToAnsi(STR0078)))
		Return(.F.)
		lRet:= .F.
	Else
		Return
	Endif 

Endif	
		
Return (lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSX3	 ³ Autor ³ Ricardo Berti        ³ Data ³ 16/04/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta dic. SX3 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSX3()

Local aSaveArea := GetArea()
Local cX3_Valid	:= ""
Local cX3_When  := "QM_NIVWHEN()"

dbSelectArea("SX3")
dbSetOrder(2)

If cPaisLoc=="ARG"

	cX3_Valid 	:= "If(Empty(M->QG_CIC),.T.,CUIT() .AND. CHKCUIL(M->QG_CIC)) .AND. FHIST()"
	If SX3->(dbSeek("QG_CIC")) .And. Alltrim(SX3->X3_VALID) <> cX3_Valid
		RecLock("SX3",.F.)
		SX3->X3_VALID := cX3_Valid
		MsUnlock()
	EndIf

EndIf

//Ajuste no Valid e descricao do campo QG_CIC/QG_RG para a Localização Bolivia 
If cPaisLoc=="URU"
	If SX3->(dbSeek("QG_CIC"))  
		cX3_Valid 	:= "FHIST()"	
		If Alltrim(SX3->X3_VALID) <> cX3_Valid
			RecLock("SX3",.F.)              	
			SX3->X3_VALID		:= cX3_Valid
			MsUnlock()  						
		EndIf  
	EndIf   
	If SX3->(dbSeek("QG_RG"))           
		If Alltrim(SX3->X3_TITSPA) <> "Cedula"
			RecLock("SX3",.F.)              	
			SX3->X3_TITSPA	:= "Cedula"
			MsUnlock()  						
		EndIf  
	EndIf  	  
EndIf

If SX3->( dbSeek("QG_VAGA"))
	If (Alltrim(SX3->X3_F3) != 'SQS   ')
		RecLock("SX3",.F.) 
			SX3->X3_F3 := 'SQS   ' 
		MsUnlock()                
	EndIf
EndIf       
If SX3->( dbSeek("QG_DESCRIC"))
	If AllTrim(SX3->X3_PICTURE) <> '@!'
		RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
		SX3->( MsUnlock() )
	EndIf
	cX3_IniBrw	:= AllTrim('FDESC("SQS",SQG->QG_VAGA,"SQS->QS_DESCRIC")')
	If Alltrim(SX3->X3_INIBRW) <> cX3_IniBrw 
		RecLock("SX3",.F.)
			SX3->X3_INIBRW := cX3_IniBrw
		MsUnlock()
	EndIf
EndIf   

If SX3->( dbSeek("QG_NOTA"))
	If (Alltrim(SX3->X3_VISUAL) != 'V')
		RecLock("SX3",.F.) 
		SX3->X3_VISUAL	:= 'V' 
		MsUnlock()                
	EndIf
EndIf 

If SX3->( dbSeek("QG_QTDEFIL"))
	If (!Empty(SX3->X3_RELACAO))
		RecLock("SX3",.F.) 
		SX3->X3_RELACAO	:= '' 
		MsUnlock()                
	EndIf
EndIf    

If SX3->( dbSeek("QG_CODFUN") .And. Alltrim(SX3->X3_F3) != 'SQ3_01' )
	RecLock("SX3",.F.) 
	SX3->X3_F3 := 'SQ3_01' 
	MsUnlock()                
EndIf   

If SX3->( dbSeek("QM_NIVEL") ) 
	If Alltrim(SX3->X3_WHEN) != cX3_When
		SX3->( RecLock("SX3",.F.) )              	
			SX3->X3_WHEN	:= cX3_When
		SX3->( MsUnlock() )
	EndIf
EndIf

dbSelectArea("SX3")
dbSetOrder(1)

RestArea(aSaveArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcertHlp      ³ Autor ³Leandro Dr.       ³ Data ³ 05/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Implementacao do Help de Campo especifico para o Mexico.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 					                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertHlp()

Local aArea 	:= GetArea()    
Local aHelpPor	:= {} 
Local aHelpSpa 	:= {} 
Local aHelpEng	:= {}

If cPaisLoc == "URU"	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Help do campo QG_CIC para Ambiente Mexico ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:=	{} 
	AADD(aHelpPor,'Neste  campo deve ser digitado o' 		  	)
	AADD(aHelpPor,'Código único de identificao do funcionario.' )
	aHelpSpa	:=	{}
	AADD(aHelpSpa,'En  este campo debe ser tipeado el '	)
 	AADD(aHelpSpa,'Codigo unico de identificacion laboral')
 	AADD(aHelpSpa,'del empleado.') 	
	aHelpEng	:=	{}
	AADD(aHelpEng,'In  this field type in:'						)
	AADD(aHelpEng,'RUC.'		)

	PutHelp("PRA_CIC",aHelpPor,aHelpEng,aHelpSpa,.T.)
	PutHelp("PQG_CIC",aHelpPor,aHelpEng,aHelpSpa,.T.)
                                              
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Help de campo QG_RG para Ambiente Mexico  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aHelpPor	:=	{}
	AADD(aHelpPor,'Neste  campo deve ser digitado:'		)
	AADD(aHelpPor,'DI - Doc. de Identificao do Funcionário.'	)
	aHelpSpa	:=	{}
 	AADD(aHelpSpa,'En  este campo debe ser tipeado: '	)
 	AADD(aHelpSpa,'DI - Doc. Identidad del empleado.'	)
	aHelpEng	:=	{}
	AADD(aHelpEng,'In  this field type in:  '			)
	AADD(aHelpEng,'DI - Identification Document'	 	)   
			
	PutHelp("PRA_RG",aHelpPor,aHelpEng,aHelpSpa,.T.)	 
	PutHelp("PQG_RG",aHelpPor,aHelpEng,aHelpSpa,.T.)	 
EndIf


RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  RSP010Sen     ºAutor  ³Allyson M        º Data ³ 19/07/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Opcao para troca de senha.					              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSP010Sen( cAlias , nRec , nOpc )

Local aSvKeys		:= GetKeys()
Local aArea 		:= GetArea()
Local aAreaSQG		:= SQG->( GetArea() )
Local cSvcCadastro  := cCadastro
Local nOpca			:= 0
Local aRetcoords	:= {}

Local cSenhaAtu		:= SQG->QG_SENHA
Local cSenhaNova	:= Space(6)
Local cSenhaConf	:= Space(6)

aRetcoords := RetCoords(4,3,50,15,1)
DEFINE MSDIALOG oDlg1  FROM 0,0 TO 150,430 TITLE OemToAnsi( STR0006 ) PIXEL //"Curriculos" 10,20 TO 26,80 

@ aRetcoords[02][1], aRetcoords[02][2] SAY STR0083 PIXEL		//"Senha Antiga: "
@ aRetcoords[03][1], aRetcoords[03][2] SAY cSenhaAtu PIXEL SIZE 50,7

@ aRetcoords[06][1], aRetcoords[06][2] SAY STR0084 PIXEL		//"Senha Atual: "
@ aRetcoords[07][1], aRetcoords[07][2] MSGET cSenhaNova PASSWORD PIXEL SIZE 50,7
			       
@ aRetcoords[10][1], aRetcoords[10][2] SAY STR0085 PIXEL		//"Confirma Senha: "
@ aRetcoords[11][1], aRetcoords[11][2] MSGET cSenhaConf PASSWORD PIXEL SIZE 50,7
					
ACTIVATE MSDIALOG oDlg1 CENTERED ON INIT (EnchoiceBar(oDlg1, {|| nOpca:= 1, If( SQGVldSenha(cSenhaNova,cSenhaConf),oDlg1:End(),Nil ) },{||nOpca:=2,oDlg1:End()})) 

If nOpca == 1
	cSenha := cSenhaNova 
	SQG->( RecLock("SQG",.F.) )
		SQG->QG_SENHA := cSenha
	MsUnlock()
	
EndIf

cCadastro := cSvcCadastro
RestArea( aAreaSQG )
RestArea( aArea )

RestKeys( aSvKeys , .T. )

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  SQGVldSenha   ºAutor  ³Allyson M        º Data ³ 19/07/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da troca de senha.					              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SQGVldSenha(cSenha1, cSenha2)
Local lOk	:= .F.  

If(cSenha1 == cSenha2) .And. !Empty(cSenha1)
	lOk := .T.	
Else
	Aviso(STR0086,STR0087,{"Ok"}) //"Aviso"###"Senha em branco ou Confirmacao diferente da Senha."
EndIf

Return lOk   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSX7	 ³ Autor ³ Equipe Rh            ³ Data ³ 01/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta dic. SX7 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RSPA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSX7()

	Local aArea := getArea()
    Local lFound:= .F.
    
	dbSelectArea("SX7")

	SX7->(dbSetOrder(1))    
	
	If SX7->(dbSeek("QG_VAGA"))
		//Procura pelo gatilho no SX7
		While !(lFound) .AND. AllTrim(SX7->X7_CAMPO) == AllTrim("QG_VAGA")
			If AllTrim(SX7->X7_REGRA) == Alltrim("M->QG_DESCRIC := SQS->QS_DESCRIC")
				If AllTrim(SX7->X7_CHAVE) == Alltrim("xFilial('SQS')+M->QG_VAGA")				
					lFound := .T.
				EndIf
			EndIf
			SX7->( dbSkip() )
		EndDo                	
	EndIf	
	If !lFound  
		//Se nao tiver o gatilho no SX7 insere o
		SX7->( recLock("SX7", .T.) )
		SX7->X7_CAMPO 	:= Alltrim("QG_VAGA")                
		SX7->X7_SEQUENC := '001'
		SX7->X7_REGRA 	:= AllTrim("M->QG_DESCRIC := SQS->QS_DESCRIC")
		SX7->X7_CDOMIN 	:= "QG_DESCRIC"
		SX7->X7_TIPO 	:= "P"
		SX7->X7_SEEK 	:= "N"
		SX7->X7_ALIAS 	:= "SQS"
		SX7->X7_ORDEM 	:= 0
		SX7->X7_CHAVE 	:= Alltrim("xFilial('SQS')+M->QG_VAGA")
		SX7->X7_CONDIC 	:= ""
		SX7->X7_PROPRI 	:= "S"			
		SX7->( msUnlock() ) 
	EndIf
	              	
RestArea( aArea )

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ValidCargo³Autor³Gabriel de Souza Almeida³ Data ³ 23/03/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valid do campo QG_CODFUN                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidCargo(cCodCar)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodCar = Codigo do cargo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ValidCargo(cCodCar)
Local lRet := .T.
Local aArea := SQ3->(GetArea())

dbSelectArea("SQ3")
dbSetOrder(1)

If SQ3->(DbSeek(xFilial("SQG")+cCodCar))
	M->QG_DESCFUN := SQ3->Q3_DESCSUM
ElseIf Empty(M->QG_CODFUN) .AND. SQG->(DbSeek(xFilial("SQG")+M->QG_CURRIC))
	M->QG_DESCFUN := SQG->QG_DESCFUN
Else
	lRet := .F.
	Help(" ",1,"REGNOIS")
EndIf

RestArea(aArea)

Return lRet


/*/{Protheus.doc}ajustaTPCURRI
cria um novo tipo de curriculo "Aprendiz"
@Author 	Cícero Alves
@Since  	09/06/2015
@Version 	P11.8
/*/
Static function ajustaTPCURRI()
	Local aArea := getArea()
	aHelpPor	:=	{}
	aHelpSpa	:=	{}
	aHelpEng	:=	{}
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	
	if SX3->(dbSeek("QG_TPCURRI"))
		if X3_VALID != "Pertence('12345')"
			RECLOCK( "SX3", .F. )
			X3_VALID 	:= "Pertence('12345')"
			X3_CBOX 	:= "1=Estagiario;2=CLT;3=Concursado;4=PJ;5=Aprendiz"
			X3_CBOXSPA 	:= "1=Pasante;2=CLT;3=Concursado;4=PJ;5=Aprendiz"
			X3_CBOXENG	:= "1=Trainee;2=Consolid. of Labor Laws;3=Civil Servant;4=LE;5=Learner"
			MSUNLOCK()
		EndIf
	EndIf
	
	SX3->(dbCloseArea())
	RestArea(aArea)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Help de campo QG_TPCURRI 				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	AADD(aHelpPor,'Selecione o tipo de currículo conforme')
	AADD(aHelpPor,'as opções abaixo:')
	AADD(aHelpPor,'1=Estagiário;')
	AADD(aHelpPor,'2=CLT;')
	AADD(aHelpPor,'3=Concursado;')
	AADD(aHelpPor,'4=PJ;')
	AADD(aHelpPor,'5=Aprendiz.')

 	AADD(aHelpSpa,'Seleccione el tipo de currículo'	)
 	AADD(aHelpSpa,'como las siguientes opciones:'	)
 	AADD(aHelpSpa,'1=Pasante;'	)
 	AADD(aHelpSpa,'2=CLT;'	)
 	AADD(aHelpSpa,'3=Concursado;'	)
 	AADD(aHelpSpa,'4=PJ;'	)
 	AADD(aHelpSpa,'5=Aprendiz'	)

	AADD(aHelpEng,'Select the type of curriculum')
	AADD(aHelpEng,'as the options below:')
	AADD(aHelpEng,'1=Trainee;')
	AADD(aHelpEng,'2=Consolid. of Labor Laws;')
	AADD(aHelpEng,'3=Civil Servant;')
	AADD(aHelpEng,'4=LE;')
	AADD(aHelpEng,'5=Learner.')   
			
	PutHelp("PQG_TPCURRI",aHelpPor,aHelpEng,aHelpSpa,.T.)	 
	
	
return

/*{Protheus.doc}
- Permite a edição do campo Nível somente se o curso estiver preenchido.
@author: Matheus Bizutti
@since:  31/03/2016
*/
Function QM_NIVWHEN()

Local lRet := .F.

If ( Type("aCols[1][3]") != "U" ) .And. ( !Empty(aCols[1][3]) )
	lRet := .T.
EndIf

Return ( lRet )
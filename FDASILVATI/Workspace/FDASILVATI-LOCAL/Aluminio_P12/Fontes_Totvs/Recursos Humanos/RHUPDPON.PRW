#include "rwmake.ch"
#include "protheus.ch"
#include "rhupdpon.ch"

//?-Data da ultima atualizacao realizada
//?-====================================
//#define CMP_LAST_UPDATED "13/10/2009"	//	01-"Ajuste na tabela de Relacionamento."
//#define CMP_LAST_UPDATED "05/11/2009"	//	02-"Ajuste do dicionario para o Protheus 10 Express.
//#define CMP_LAST_UPDATED "10/11/2009"	//  03-"Portaria 1510."
//#define CMP_LAST_UPDATED "01/01/2010"	//  04-"Magneticos SREP"  
//#define CMP_LAST_UPDATED "21/05/2010"	//  05-"Ajuste do campo PL_HORAS"
//#define CMP_LAST_UPDATED "06/08/2010"	//  06-"Importacao AFD"
//#define CMP_LAST_UPDATED "02/09/2010"	//  07-"Habilitação MV_SUBABAP"
//#define CMP_LAST_UPDATED "01/08/2011"	//  08-"Integração SIGAPON x TSREP"  
//#define CMP_LAST_UPDATED "10/02/2011"	//  09-"Atualização campo RFA_CRACHA"  
//#define CMP_LAST_UPDATED "17/02/2011"	//  10-"Atualizacao TABELA SP2"
//#define CMP_LAST_UPDATED "21/02/2011"	//  11-"Ajuste na ordem das pastas da tabela SP2"
//#define CMP_LAST_UPDATED "28/12/2011"	//  12-"Ajuste no tamanho do campo RFA_RELOGI" "30/05/2011" (28/12/11 conserto de erros)
//#define CMP_LAST_UPDATED "06/06/2011"	//  13-"Fechamento da tabela RFE"
//#define CMP_LAST_UPDATED "30/06/2011"	//  14-"Ajuste do campo PL_HORAS no SX3"
//#define CMP_LAST_UPDATED "04/07/2011"	//  15-"Visitantes - Ajuste RFC""
//#define CMP_LAST_UPDATED "20/07/2011"	//  16-"Atualização do campo PE_MATPROV"
//#define CMP_LAST_UPDATED "11/08/2011"	//  17-"Ajuste no campo PW_CPF"
//#define CMP_LAST_UPDATED "12/08/2011"	//  18-"Atualização Unificada Portaria 1.510"
//#define CMP_LAST_UPDATED "30/09/2011"	//	02-"Ajuste do dicionario para o Protheus 11 - Serie 3.
//#define CMP_LAST_UPDATED "18/10/2011"	//  19-Melhorias Integracao Ponto Eletronico X Aplicativo TSA"
//#define CMP_LAST_UPDATED "21/10/2011"	//  20-"Divisão de Apontamentos"
//#define CMP_LAST_UPDATED "21/10/2011"	//  21-"Parametro MV_LIMSUP"
//#define CMP_LAST_UPDATED "21/10/2011"	//  22-"Importação de eventos do ponto para rescisão"
//#define CMP_LAST_UPDATED "23/11/2011"	//  23-Melhoria de performance no fechamento do ponto"
//#define CMP_LAST_UPDATED "12/12/2011"	//  24-Ajuste no tamanho dos campos RELOGIO   
//#define CMP_LAST_UPDATED "09/01/2011"	//  25-"Criacao do parametro MV_PERCVAL
//#define CMP_LAST_UPDATED "17/01/2012"	//  26-"Criacao do parametro MV_P340ATU
//#define CMP_LAST_UPDATED "03/05/2012"	//  27-"Criação do parâmetro MV_PONMULT"
//#define CMP_LAST_UPDATED "08/05/2012"	//  28-"Ajuste do campo de controle de relogio REP"
//#define CMP_LAST_UPDATED "11/05/2012"	//  29-Criação do campo PA_TOLHRNR"
//#define CMP_LAST_UPDATED "10/08/2012"	//  30-Atualização da integração com GPE
//#define CMP_LAST_UPDATED "20/08/2012"	//  31-"Criacao do parametro MV_HRTBBCO"
//#define CMP_LAST_UPDATED "10/05/2013"	//  32-Parametro MV_DSRHORI
//#define CMP_LAST_UPDATED "22/08/2013"	//  33-"Atualização do campo PA_ASSIN"
//#define CMP_LAST_UPDATED "17/09/2013"	//  33-"Criacao do campo MV_DSRTAB"
//#define CMP_LAST_UPDATED "23/12/2013"	//  35-"Criação de parâmetros usado no cálculo da Hr Extra do Sábado após as 13 hrs - Argentina"                                                                                                                                                                                                                                                                                                                                                                                                                           
//#define CMP_LAST_UPDATED "09/05/2014"	//  36-"Criação de indice na tabela RFE"
//#define CMP_LAST_UPDATED "09/04/2015"	//  37-"Criação do campo PA_ADNTPRO"
//#define CMP_LAST_UPDATED "16/06/2015"	//  38-"Criacao do parametro MV_TSAIURB"
//#define CMP_LAST_UPDATED "15/09/2015"	//  39-"Criacao de indice por NSR na tabela RFE"
//#define CMP_LAST_UPDATED "21/09/2015"	//  40-"Criação do campo PA_TPAPONT"
//#define CMP_LAST_UPDATED "14/03/2016"	//  41-"Criação do parâmetro MV_PONDIV"

//#define CMP_LAST_UPDATED "26/08/2016"	//  42-"Criação do campo PA_TOLHEME"
//#define CMP_LAST_UPDATED "08/02/2017"	//  43-"Criação dos campos de bloqueio do ponto"
                                        //  44-"Criação de campo para informar o codigo do motivo de abono inter jornadas: R6_ABINTJ"
//#define CMP_LAST_UPDATED "29/05/2017"	//  45-"Criação do parametro MV_TSADEP."
//#define CMP_LAST_UPDATED "06/06/2017"	//  46-"Criação do campo PA_PERPADN"
#define CMP_LAST_UPDATED "06/06/2017"	//  47-"Criação do campo PA_MOTAUT"




//Static lPort1510 := Port1510() 	// Verifica se Portaria 1510/2009 esta em vigor.

/*/                                                                  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RHUPDPON ³ Autor ³ Leandro Drumond       ³ Data ³ 02/10/09     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina padrao do PONTO de Atualizacao dos SXs                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDPON - Para execucao a partir do Remote                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPON                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNCS       ³  Motivo da Alteracao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Mauricio MR |05/01/10³00000029370/2009³Incluida opcao de alteracao de parametro³±±
±±³            |        ³                ³no SX6. 						          ³±±
±±³            |        ³                ³Incluidas as tabelas RFF/RFG e help.    ³±±
±±³Allyson M.  ³10/02/10³00000029617/2009³Troca da palavra Start para Express do  ³±±
±±³            ³        ³                |Upd02 (P10 Express. 			  		  ³±±
±±³Bianca C.   ³12/02/10³00000029370/2009³Inclusão no help de campo das tabelas   ³±±
±±³            ³        ³                |SPA, SP0, RFD, SPJ e SP9.		  		  ³±±
±±³Bianca C.   ³15/03/10³00000003072/2010³Correção do tamanho do campo PH_TIPOHE  ³±±
±±³            ³        ³                |para 1.						  		  ³±±
±±³Bianca C.   ³21/05/10³00000010434/2010³Correções efetuadas no campo PL_HORAS   ³±±
±±³            ³        ³                |								  		  ³±±
±±³Allyson M.  ³30/08/10³00000018051/2010³Criacao do Update 06 para importacao do ³±±
±±³            ³        ³                |txt de marcacoes no layout AFD.  		  ³±±
±±³Allyson M.  ³22/09/10³00000021533/2010³Criacao do Update 08 para integracao do ³±±
±±³            ³        ³                |SIGAPON x TSREP.  		  			  ³±±
±±³Allyson M.  ³10/02/11³00000003217/2011³Criacao do Update 09 para alteracao do  ³±±
±±³            ³        ³                |campo RFA_CRACHA para Mexico.  		  ³±±
±±³Eduardo M.  ³17/02/11³00000003267/2011|Ajuste na tabela SP2 nos campos:     	  ³±±
±±³            ³        ³                |P2_POSTO1,P2_POSTO2,P2_POSTO3,P2_POSTO4 ³±±
±±³            ³        ³                |Tamanho de 6 para 9 posicoes        	  ³±±
±±³Eduardo M.  ³21/02/11³000003451/2011  |Ajuste na ordem das pastas da tabela SP2³±±
±±³L.Trombini  ³30/05/11³00000012927/2011|Ajuste no tamanho do campo RFA_RELOGI de³±±
±±³            ³        ³                |Tamanho de 2 para 3 posicoes        	  ³±±
±±³Allyson M.  ³03/06/11³00000010641/2011³Criacao do Update 12 para fechamento da ³±±
±±³            ³        ³                |tabela RFE.  		  			  		  ³±±
±±³Allyson M.  ³20/07/11³00000017835/2011³Criacao do Update 16 para atualizar o   ³±±
±±³            ³        ³                |campo PE_MATPROV.	  			  		  ³±±
±±³Marcelo     ³01/08/11³00000018185/2011³Alteracao do Update 08 para atualizar o ³±±
±±³Faria       ³        ³                |processo de integracao SIGAPON x TSREP. ³±±
±±³Allyson M.  ³09/08/11³00000019717/2011³Criacao da funcao fDicAtuRFH() acionada ³±±
±±³            ³        ³                |ao executar a atualizacao 12 p/ limpar  ³±±
±±³            ³        ³                |registros criados no antigo update 08.  ³±±
±±³Alceu P.    ³11/08/11³00000016468/2011|Adequacao do campo PW_CPF para digitar  ³±±
±±³            ³        ³                |o RFC - MEXICO.                         ³±±
±±³Aldo Marini ³28/09/11³00000020300/2011|Adequacao dos helps dos novos campos sob³±±
±±³            ³        ³TDMPP3/TDTBK5   |a portaria No. 1.510.                   ³±±
±±³Glaucia M.  ³30/09/11³00000022928/2011|Inserção da função UPDP10START para ade-³±± 
±±³            ³        ³TDQA20          |quar dicionario P11 Serie 3             ³±± 
±±³Aldo Marini ³18/10/11³TDVJZX/TDW484   |Inclsao item 19 - Melhorias Pon X TSA   ³±±
±±³Leandro DR  ³21/10/11³TDQ807	    	 ³Item 20 - Divisao de apontamentos.      ³±±
±±³Leandro DR  ³21/10/11³TDVP72	    	 ³Item 21 - Parametro MV_LIMSUP.          ³±±
±±³Leandro DR  ³21/10/11³TDUANF	    	 ³Item 22 - Criacao de campo PB_INTEGRA.  ³±±
±±³Leandro DR  ³09/12/11³TEDT41	    	 ³Alteracao p/ div. apont. ser utilizado  ³±±
±±³            ³        ³      	    	 ³em todos os paises da fase 4.           ³±±
±±³Emerson Camp³29/12/11³SDPRX4	    	 ³Padronização de titulo e descrição do   ³±±
±±³            ³        ³      	    	 ³campo relogio para o EQU.               ³±±
±±³Gustavo M.  ³09/01/12³TEFIH2	    	 ³Criacao do parametro MV_PERCVAL.	      ³±±
±±³Leandro Dr. ³17/01/12³TEIBI1	    	 ³Criacao do parametro MV_P340ATU.	      ³±±
±±³Aldo Marini ³27/02/12³TDW484	    	 ³Padronizacao de descricoes entre Atusx, ³±±
±±³            ³        ³           	 ³Fonte e Boletim.                        ³±±
±±³Leandro Dr. ³02/05/12³TEXUIK	    	 ³Criacao do parametro MV_PONMULT.	      ³±±
±±³Aldo Marini ³08/05/12³TEWOTF	    	 ³Ajuste do campo P0_NOVO			      ³±±
±±³Leandro Dr. ³11/05/12³TEYXT6      	 ³Item 29 - Criacao do campo PA_TOLHRNR.  ³±±
±±³Allyson M.  ³23/07/12³TFL460		     ³Item 03 - Correcao do campo PH_USUARIO. ³±±
±±³Aldo Marini ³07/08/12³TEWOTF-1	   	 ³Ajuste do campo P0_NOVO			      ³±±
±±³Allyson M.  ³10/08/12³TFNKAZ			 ³Item 30 - Atualizacao integracao GPE    ³±±
±±³Gustavo M.  ³20/08/12³TFMYAW			 ³Item 31 -Criacao do parametro MV_HRTBBCO³±±
±±³Allyson M.  ³10/05/13³THCHF1			 ³Item 32 - Parametro MV_DSRHORI		  ³±±
±±³Gustavo M.  ³22/08/13³TGJLMR		 	 ³Item 33 - Atualização do campo PA_ASSIN ³±±
±±³Gustavo M.  ³17/09/13³THCHF1			 ³Item 33 - Parametro MV_DSRTAB		  	  ³±±
±±³A.Shibao    ³23/12/13³THWPKA			 ³Item 35 - Criacao dos parametros para   ³±±
±±³			   ³		³				 ³calc. da Hr Extra do Sabado apos  13 hrs³±±
±±³			   ³		³				 ³- Argentina 							  ³±±
±±³Allyson M.  ³09/05/14³TPMX41			 ³Item 36 - Indice na RFE				  ³±±
±±³Allyson M.  ³16/06/15³TSQDND			 ³Item 38 - Criacao MV_TSAIURB			  ³±±
±±³Renan Borges³25/11/15³TTPDCW			 ³Ajuste para corrigir atualização dos    ³±±
±±³            ³        ³      			 ³campos da tabela SX3 corretamente.      ³±±
±±³            ³        ³      			 ³Voltada formatação do changeset 226542. ³±±
±±³Matheus M.  ³14/03/16³TUQURF		     ³Item 41 - Criação do parâmetro MV_PONDIV³±±
±±³Matheus M.  ³26/08/16³TVPRRH		     ³Item 42 - Criação do Campo    PA_TOLHEME³±±
±±³Oswaldo Leit³17/02/17³        MRH-6879³Item 44 Tratamento de abono de intervalo          ³±±
±±³            ³        ³                ³inter jornada                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Main Function RHUPDPON()

Local cMsg := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualização de Dados"

cArqEmp := "SigaMat.Emp"
nModulo	:= 09

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0011) )	//"Atencao !"
	Return( NIL )
EndIF

//#ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//#³ - Devido o modo de atualizacao RHUPDPON ter mudado para ser executado via RHUPDMOD, estaremos ³
//#³   descontinuando esta funcao CMPProc() , apresentando uma mensagem de alerta e forcando o uso ³
//#³   da funcao RHUPDMOD.                                                                         ³
//#ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
cLanguage := GetSrvProfString("RpoLanguage","")
If Upper(cLanguage) == "PORTUGUESE"
	MsgAlert("Por favor, use a função RHUPDMOD !")
ElseIf Upper(cLanguage) == "SPANISH"
	MsgAlert("Por favor, use la función RHUPDMOD !")
ElseIf Upper(cLanguage) == "ENGLISH"
	MsgAlert("Please, use the function RHUPDMOD !")
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadListPon³ Autor ³ Leandro Drumond       ³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega a lista de atualizacoes do SIGAPON                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RHUPDMOD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LoadListPon()

Local lPort1510 := Port1510() 	// Verifica se Portaria 1510/2009 esta em vigor.
Local lPyme := If( Type( "__lPyme" ) <> "U", __lPyme, .F. )

If lPyme
	Aadd(aLista, { .F., "02", OemToAnsi(STR0074), Ctod("29/09/2011"), Ctod("//") }) //Ajuste SX2 e SX3 para  P11 - Serie 3
Endif

Aadd(aLista, { .F., "16", OemToAnsi(STR0068), Ctod("20/07/2011"), Ctod("//") }) //"Atualização do campo PE_MATPROV"
Aadd(aLista, { .F., "27", OemToAnsi(STR0080), Ctod("03/05/2012"), Ctod("//") }) //"Criacao do parametro MV_PONMULT"
Aadd(aLista, { .F., "28", OemToAnsi(STR0082), Ctod("08/05/2012"), Ctod("//") }) //"Ajuste do campo de controle de relogio REP"

If !( cPaisLoc == "BRA" )
	aAdd(aLista, { .F., "01", OemToAnsi(STR0052), Ctod("09/10/2009"), Ctod("//") }) //"Ajuste tabela de Relacionamento"
	aAdd(aLista, { .F., "09", OemToAnsi(STR0060), Ctod("10/02/2011"), Ctod("//") }) //"Atualização campo RFA_CRACHA" 
EndIf

If ( cPaisLoc == "BRA" )
	Aadd(aLista, { .F., "05", OemToAnsi(STR0056), Ctod("21/05/2010"), Ctod("//") }) //Ajuste do campo PL_HORAS no SX3	
	Aadd(aLista, { .F., "07", OemToAnsi(STR0058), Ctod("02/09/2010"), Ctod("//") }) //"Habilitação MV_SUBABAP"
	Aadd(aLista, { .F., "18", OemToAnsi(STR0071), Ctod("12/08/2011"), Ctod("//") }) //"Atualização Unificada Portaria 1.510"
	Aadd(aLista, { .F., "19", OemToAnsi(STR0075), Ctod("18/10/2011"), Ctod("//") }) // "Melhorias Integração Ponto Eletrônico X Aplicativo TSA"
	Aadd(aLista, { .F., "25", OemToAnsi(STR0078), Ctod("09/01/2012"), Ctod("//") }) // "Criacao do parametro MV_PERCVAL"
	Aadd(aLista, { .F., "26", OemToAnsi(STR0079), Ctod("17/01/2012"), Ctod("//") }) // "Criacao do parametro MV_P340ATU"
	Aadd(aLista, { .F., "30", OemToAnsi(STR0084), Ctod("10/08/2012"), Ctod("//") }) // Atualização da integração com GPE
	Aadd(aLista, { .F., "31", OemToAnsi(STR0083), Ctod("20/08/2012"), Ctod("//") }) // Criacao do parametro MV_HRTBBCO
	Aadd(aLista, { .F., "32", OemToAnsi(STR0085), Ctod("10/05/2013"), Ctod("//") }) // Parametro MV_DSRHORI
	Aadd(aLista, { .F., "34", OemToAnsi(STR0087), Ctod("16/09/2013"), Ctod("//") }) // Parametro MV_DSRTAB
	Aadd(aLista, { .F., "36", OemToAnsi(STR0089), Ctod("08/05/2014"), Ctod("//") }) // Criacao de indice na tabela RFE
	Aadd(aLista, { .F., "37", OemToAnsi(STR0090), Ctod("09/04/2015"), Ctod("//") }) // Cria??o do campo PA_ADNTPRO
	Aadd(aLista, { .F., "38", OemToAnsi(STR0091), Ctod("16/06/2015"), Ctod("//") }) // Criacao do parametro MV_TSAIURB
	Aadd(aLista, { .F., "39", OemToAnsi(STR0093), Ctod("08/09/2015"), Ctod("//") }) // Criacao de indice por NSR na tabela RFE
	Aadd(aLista, { .F., "40", OemToAnsi(STR0092), Ctod("21/09/2015"), Ctod("//") }) // Criação do campo PA_TPAPONT
	Aadd(aLista, { .F., "41", OemToAnsi(STR0095), Ctod("14/03/2016"), Ctod("//") }) // Criação do parâmetro MV_PONDIV
	Aadd(aLista, { .F., "42", OemToAnsi(STR0096), Ctod("26/08/2016"), Ctod("//") }) // Criação do campo PA_TOLHEME
	Aadd(aLista, { .F., "43", OemToAnsi(STR0097), Ctod("08/02/2017"), Ctod("//") }) // Criação dos campos de bloqueio do ponto
	Aadd(aLista, { .F., "44", OemToAnsi(STR0098), Ctod("08/02/2017"), Ctod("//") }) // Criação do campo R6_ABINTJ 
	Aadd(aLista, { .F., "45", OemToAnsi(STR0099), Ctod("29/05/2017"), Ctod("//") }) // Criação do parametro MV_TSADEP
	Aadd(aLista, { .F., "46", OemToAnsi(STR0100), Ctod("05/06/2017"), Ctod("//") }) // Criação do campo PA_PERPADN
	Aadd(aLista, { .F., "47", OemToAnsi(STR0101), Ctod("06/06/2017"), Ctod("//") }) // Criação do campo MV_MOTAUT
	
	
	If lPort1510
		Aadd(aLista, { .F., "23", OemToAnsi(STR0076), Ctod("23/11/2011"), Ctod("//") }) // "Melhoria na Performance do Fechamento do Ponto"
		Aadd(aLista, { .F., "33", OemToAnsi(STR0086), Ctod("22/08/2013"), Ctod("//") }) // "Atualização do campo PA_ASSIN" 
	EndIf	
EndIf
If ( cPaisLoc == "MEX" )
	Aadd(aLista, { .F., "15", OemToAnsi(STR0067), Ctod("21/02/2011"), Ctod("//") }) //Visitantes - Ajuste RFC	
	Aadd(aLista, { .F., "17", OemToAnsi(STR0069), Ctod("11/08/2011"), Ctod("//") }) //Ajuste no campo PW_CPF
	Aadd(aLista, { .F., "21", OemToAnsi(STR0072), Ctod("15/09/2011"), Ctod("//") }) //"Parametro MV_LIMSUP"
EndIf
If ( cPaisLoc == "PAR" )
	Aadd(aLista, { .F., "14", OemToAnsi(STR0056), Ctod("21/05/2010"), Ctod("//") }) //Ajuste do campo PL_HORAS no SX3
EndIf
If ( cPaisLoc $ "ANG/ARG/BOL/MEX/EQU/PER/POR" )	
	Aadd(aLista, { .F., "10", OemToAnsi(STR0061), Ctod("17/02/2011"), Ctod("//") }) //Atualizacao TABELA SP2
	Aadd(aLista, { .F., "11", OemToAnsi(STR0062), Ctod("21/02/2011"), Ctod("//") }) //Atualizacao TABELA SP2
	Aadd(aLista, { .F., "20", OemToAnsi(STR0070), Ctod("18/08/2011"), Ctod("//") }) //"Divisão de Apontamentos"
	Aadd(aLista, { .F., "22", OemToAnsi(STR0073), Ctod("23/09/2011"), Ctod("//") }) //"Importação de eventos do ponto para rescisão"	
	Aadd(aLista, { .F., "24", OemToAnsi(STR0077), Ctod("12/12/2011"), Ctod("//") }) //Ajuste no tamanho dos campos RELOGIO  
	If cPaisLoc == "ARG"
		Aadd(aLista, { .F., "35", OemToAnsi(STR0088), Ctod("23/12/13"), Ctod("//") }) //"Criação de parâmetros usado no cálculo da Hr Extra do Sábado após as 13 hrs - Argentina"                                                                                                                                                                                                                                                                                                                                                                                                                            	
	Endif		
EndIf
If ( cPaisLoc == "EQU" )
	Aadd(aLista, { .F., "12", OemToAnsi(STR0066), Ctod("27/12/2011"), Ctod("//") }) //Ajuste no tamanho do campo RFA_RELOGI
Endif

Aadd(aLista, { .F., "29", OemToAnsi(STR0081), Ctod("11/05/2012"), Ctod("//") }) // "Criação do campo PA_TOLHRNR"

aSort( aLista, , , { | x, y | x[2] < y[2] } )

Return (Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadUpdPon ³ Autor ³ Leandro Drumond       ³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega as atualizacoes do SIGAPON                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RHUPDMOD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LoadUpdPon( cAtu )
Local aArea

DEFAULT cAtu := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSiXCpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu $ "03.04"	//?-"Ajusta campos para a Portaria 1510/2009"##04-"Magneticos SREP" 
	If cPaisLoc == "BRA"
		//RFE - Pre-Leitura
		aAdd(aSiXCpos,{"RFE","1","RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Crachá + Data + Horário","Crachá + Data + Horário","Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","2","RFE_FILIAL+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","3","RFE_ORIG+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","4","RFE_FILIAL+RFE_RELOGI+RFE_NUMREP+RFE_DTHRLI+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","5","RFE_FILIAL+RFE_RELOGI+RFE_NUMREP+RFE_DTHRG+RFE_IDORG","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFE","6","RFE_FILIAL+RFE_EMPORG+RFE_FILORG+RFE_MATORG+RFE_DHORG+RFE_IDORG","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","S","","","S"})
		aAdd(aSiXCpos,{"RFE","7","RFE_FILIAL+RFE_EMPORG+RFE_FILORG+RFE_MATORG+DTOS(RFE_DATAAP)+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","8","RFE_FILIAL+RFE_RELSP0+RFE_NUMREP+RFE_DTHRG+RFE_IDORG","Filial+Relógio SP0+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFE","9","RFE_EMPORG+RFE_FILORG+RFE_MATORG+DTOS(RFE_DATAAP)+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","A","RFE_FILIAL+RFE_MATORG+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})

		//RFF - Pre-ACJEF
		aAdd(aSiXCpos,{"RFF","1","RFF_FILIAL+RFF_MAT+DTOS(RFF_DATA)+RFF_PD+RFF_CC","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFF","2","RFF_FILIAL+RFF_MAT+RFF_PD+DTOS(RFF_DATA)+RFF_CC","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","S","","","S"})										
		aAdd(aSiXCpos,{"RFF","3","RFF_FILIAL+RFF_PAPONT+RFF_MAT+RFF_PD+DTOS(RFF_DATA)+RFF_CC","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","S","","","S"})										
			
		//RFG - Acumulado Pre-ACJEF
		aAdd(aSiXCpos,{"RFG","1","RFG_FILIAL+RFG_MAT+DTOS(RFG_DATA)+RFG_PD+RFG_CC","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFG","2","RFG_FILIAL+RFG_MAT+RFG_PD+DTOS(RFG_DATA)+RFG_CC","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","S","","","S"})										
		aAdd(aSiXCpos,{"RFG","3","RFG_FILIAL+RFG_PAPONT+RFG_MAT+RFG_PD+DTOS(RFG_DATA)+RFG_CC","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","S","","","S"})										
		
		//RFB - Cabecalho da Tabela de Pre-Leitura
		aAdd(aSiXCpos,{"RFB","1","RFB_FILIAL+RFB_RELOGI+RFB_NUMREP+RFB_DTHRLI","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","S","","","S"})
		aAdd(aSiXCpos,{"RFB","2","RFB_FILIAL+RFB_ARQ+RFB_DTHRG+RFB_DTHRLI"    ,"Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","S","","","S"})
		
		//RFD - Motivo de Manutencao
		aAdd(aSiXCpos,{"RFD","1","RFD_FILIAL+RFD_CODIGO+RFD_APLIC+RFD_TIPO","Filial+Código+Aplicação+Tipo","Filial+Código+Aplicação+Tipo","Filial+Código+Aplicação+Tipo","S","","","S"})
		aAdd(aSiXCpos,{"RFD","2","RFD_FILIAL+RFD_APLIC+RFD_TIPO"           ,"Filial+Aplicação+Tipo"       ,"Filial+Aplicação+Tipo"       ,"Filial+Aplicação+Tipo"       ,"S","","","S"})
		
		//SP8 - Marcacoes
		aAdd(aSiXCpos,{"SP8","3","P8_FILIAL+P8_MAT+DTOS(P8_DATAAPO)+DTOS(P8_DATA)+STR(P8_HORA,5,2)","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","S","","","S"})
		//SPG - Acumulado Marcacoes
		aAdd(aSiXCpos,{"SPG","3","PG_FILIAL+PG_MAT+DTOS(PG_DATAAPO)+DTOS(PG_DATA)+STR(PG_HORA,5,2)","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","S","","","S"})
	EndIf
EndIf

If cAtu == "06"	//?-"Importacao AFD" 
	aAdd(aSiXCpos,{"SRA","T","RA_PIS+RA_FILIAL"    ,"PIS+Filial","PIS+Sucursal","PIS+Branch","S","","","S"})
EndIf

If cAtu == "08"	//?-"Integração SIGAPON x TSREP"		 
	// Tabela RFH
	aAdd(aSiXCpos,{ 'RFH', '1', 'RFH_FILIAL+Str(RFH_PIS)+dToS(RFH_DTADM)', 'Filial+P.I.S.+Data Admis.', 'Filial+P.I.S.+Fch Admision', 'Filial+P.I.S.+Fch Admision', 'S', '', '', 'S'}) 
EndIf

If cAtu == "13"	//?-"Fechamento da tabela RFE"
	//RFH - Acumulado Pre-Leitura
	aAdd(aSiXCpos,{"RFH","1","RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Crachá + Data + Horário","Crachá + Data + Horário","Crachá + Data + Horário","S","","","S"})
	aAdd(aSiXCpos,{"RFH","2","RFH_FILIAL+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","S","","","S"})
	aAdd(aSiXCpos,{"RFH","3","RFH_ORIG+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","S","","","S"})
	aAdd(aSiXCpos,{"RFH","4","RFH_FILIAL+RFH_RELOGI+RFH_NUMREP+RFH_DTHRLI+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","S","","","S"})
	aAdd(aSiXCpos,{"RFH","5","RFH_FILIAL+RFH_RELOGI+RFH_NUMREP+RFH_DTHRG+RFH_IDORG","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
	aAdd(aSiXCpos,{"RFH","6","RFH_FILIAL+RFH_EMPORG+RFH_FILORG+RFH_MATORG+RFH_DHORG+RFH_IDORG","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","S","","","S"})
	aAdd(aSiXCpos,{"RFH","7","RFH_FILIAL+RFH_EMPORG+RFH_FILORG+RFH_MATORG+DTOS(RFH_DATAAP)+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
	aAdd(aSiXCpos,{"RFH","8","RFH_FILIAL+RFH_RELSP0+RFH_NUMREP+RFH_DTHRG+RFH_IDORG","Filial+Relógio SP0+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
	aAdd(aSiXCpos,{"RFH","9","RFH_EMPORG+RFH_FILORG+RFH_MATORG+DTOS(RFH_DATAAP)+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
	aAdd(aSiXCpos,{"RFH","A","RFH_FILIAL+RFH_MATORG+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})
EndIf	

If cAtu $ "18"	//?-"Atualização Unificada Portaria 1.510"
	If cPaisLoc == "BRA"
		//RFB - Cabecalho da Tabela de Pre-Leitura
		aAdd(aSiXCpos,{"RFB","1","RFB_FILIAL+RFB_RELOGI+RFB_NUMREP+RFB_DTHRLI","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","Filial+Relógio+Número REP+Data/Hora Ini. Leit.","S","","","S"})
		aAdd(aSiXCpos,{"RFB","2","RFB_FILIAL+RFB_ARQ+RFB_DTHRG+RFB_DTHRLI"    ,"Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","Filial+Arquivo+Data/Hora Geração+Data/Hora Ini. Leit.","S","","","S"})
		
		//RFD - Motivo de Manutencao
		aAdd(aSiXCpos,{"RFD","1","RFD_FILIAL+RFD_CODIGO+RFD_APLIC+RFD_TIPO","Filial+Código+Aplicação+Tipo","Filial+Código+Aplicação+Tipo","Filial+Código+Aplicação+Tipo","S","","","S"})
		aAdd(aSiXCpos,{"RFD","2","RFD_FILIAL+RFD_APLIC+RFD_TIPO"           ,"Filial+Aplicação+Tipo"       ,"Filial+Aplicação+Tipo"       ,"Filial+Aplicação+Tipo"       ,"S","","","S"})

		//RFE - Pre-Leitura
		aAdd(aSiXCpos,{"RFE","1","RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Crachá + Data + Horário","Crachá + Data + Horário","Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","2","RFE_FILIAL+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","3","RFE_ORIG+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFE","4","RFE_FILIAL+RFE_RELOGI+RFE_NUMREP+RFE_DTHRLI+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","5","RFE_FILIAL+RFE_RELOGI+RFE_NUMREP+RFE_DTHRG+RFE_IDORG","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFE","6","RFE_FILIAL+RFE_EMPORG+RFE_FILORG+RFE_MATORG+RFE_DHORG+RFE_IDORG","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","S","","","S"})
		aAdd(aSiXCpos,{"RFE","7","RFE_FILIAL+RFE_EMPORG+RFE_FILORG+RFE_MATORG+DTOS(RFE_DATAAP)+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","8","RFE_FILIAL+RFE_RELSP0+RFE_NUMREP+RFE_DTHRG+RFE_IDORG","Filial+Relógio SP0+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFE","9","RFE_EMPORG+RFE_FILORG+RFE_MATORG+DTOS(RFE_DATAAP)+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFE","A","RFE_FILIAL+RFE_MATORG+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})
		
		//RFF - Pre-ACJEF
		aAdd(aSiXCpos,{"RFF","1","RFF_FILIAL+RFF_MAT+DTOS(RFF_DATA)+RFF_PD+RFF_CC","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFF","2","RFF_FILIAL+RFF_MAT+RFF_PD+DTOS(RFF_DATA)+RFF_CC","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFF","3","RFF_FILIAL+RFF_PAPONT+RFF_MAT+RFF_PD+DTOS(RFF_DATA)+RFF_CC","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","S","","","S"})
		
		//RFG - Acumulado Pre-ACJEF
		aAdd(aSiXCpos,{"RFG","1","RFG_FILIAL+RFG_MAT+DTOS(RFG_DATA)+RFG_PD+RFG_CC","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","Filial+Matrícula+Data+Evento+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFG","2","RFG_FILIAL+RFG_MAT+RFG_PD+DTOS(RFG_DATA)+RFG_CC","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","Filial+Matrícula+Evento+Data+Centro de Custo","S","","","S"})
		aAdd(aSiXCpos,{"RFG","3","RFG_FILIAL+RFG_PAPONT+RFG_MAT+RFG_PD+DTOS(RFG_DATA)+RFG_CC","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","Filial+Periodo de Apontamento+Matrícula+Evento+Data+Centro de Custo","S","","","S"})

		//RFH - Acumulado Pre-Leitura
		aAdd(aSiXCpos,{"RFH","1","RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Crachá + Data + Horário","Crachá + Data + Horário","Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFH","2","RFH_FILIAL+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","Filial + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFH","3","RFH_ORIG+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","Filial Orig. + Crachá + Data + Horário","S","","","S"})
		aAdd(aSiXCpos,{"RFH","4","RFH_FILIAL+RFH_RELOGI+RFH_NUMREP+RFH_DTHRLI+RFH_CRACHA+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","Filial+Relógio+Número REP+Data/Hora Ini. Leit.+Crachá+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFH","5","RFH_FILIAL+RFH_RELOGI+RFH_NUMREP+RFH_DTHRG+RFH_IDORG","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFH","6","RFH_FILIAL+RFH_EMPORG+RFH_FILORG+RFH_MATORG+RFH_DHORG+RFH_IDORG","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data/Hora Origem+Id Origem","S","","","S"})
		aAdd(aSiXCpos,{"RFH","7","RFH_FILIAL+RFH_EMPORG+RFH_FILORG+RFH_MATORG+DTOS(RFH_DATAAP)+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Filial+Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFH","8","RFH_FILIAL+RFH_RELSP0+RFH_NUMREP+RFH_DTHRG+RFH_IDORG","Filial+Relógio SP0+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","Filial+Relógio+Número REP+Data/Hora Geração+Id. Org.","S","","","S"})
		aAdd(aSiXCpos,{"RFH","9","RFH_EMPORG+RFH_FILORG+RFH_MATORG+DTOS(RFH_DATAAP)+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","Emp. Origem+Fil. Origem+Mat. Origem+Data Apontamento+Data+Hora","S","","","S"})
		aAdd(aSiXCpos,{"RFH","A","RFH_FILIAL+RFH_MATORG+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})
	
		//SP8 - Marcacoes
		aAdd(aSiXCpos,{"SP8","3","P8_FILIAL+P8_MAT+DTOS(P8_DATAAPO)+DTOS(P8_DATA)+STR(P8_HORA,5,2)","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","S","","","S"})

		//SPG - Acumulado Marcacoes
		aAdd(aSiXCpos,{"SPG","3","PG_FILIAL+PG_MAT+DTOS(PG_DATAAPO)+DTOS(PG_DATA)+STR(PG_HORA,5,2)","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","Filial+Matrícula+Data de Apontamento+Data+Hora","S","","","S"})

		//SRA - Cadastro de Funcionarios
		aAdd(aSiXCpos,{"SRA","T","RA_PIS+RA_FILIAL"    ,"PIS+Filial","PIS+Sucursal","PIS+Branch","S","","","S"})
	EndIf
EndIf

If cAtu == "20"	//?-"Atualização Divisao de Apontamentos"
	//RFK - Apontamentos Informados / Divisão de Apontamentos
	
	aAdd(aSiXCpos,{"RFK","1","RFK_FILIAL+RFK_MAT+DTOS(RFK_DATA)+RFK_PD+RFK_PROCES+RFK_PERIOD+RFK_ROTEIR+RFK_NUMPAG+RFK_PDI+STR(RFK_HRINI,5,2)+STR(RFK_HRFIM,5,2)","Filial + Matrícula + Data + Evento + Processo + Periodo + Roteiro + Num. Pagto + Evento Informado + Hora Inicial + Hora Final","Matrícula + Fecha + Evento + Proceso + Periodo + Procedimiento + Num. Pago + Evento Informado + Hora Inicial + Hora Final","Filial + Matrícula + Data + Evento + Processo + Periodo + Roteiro + Num. Pagto + Evento Informado + Hora Inicial + Hora Final","S","","","S"})	
EndIf

If cAtu == "23" //?-"Atualização de indice RFE"
	aAdd(aSiXCpos,{"RFE","A","RFE_FILIAL+RFE_MATORG+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})
	aAdd(aSiXCpos,{"RFH","A","RFH_FILIAL+RFH_MATORG+DTOS(RFH_DATA)+STR(RFH_HORA,5,2)","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","Filial+Mat. Origem+Data+Hora","S","","","S"})
EndIf		

If cAtu == "36" //?-"Criação de indice na tabela RFE"
	aAdd(aSiXCpos,{"RFE","B","RFE_PIS+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)","P.I.S.+Data+Horário","P.I.S.+Data+Horário","P.I.S.+Data+Horário","S","","","S"})
EndIf

If cAtu == "37" //?-"Criação de indice na tabela RFE"
	aAdd(aSX3Cpos,{"SPA","64","PA_ADNTPRO","C",1 ,0,"Pror. Ad.Not","Pror. Ad.Not","Pror. Ad.Not","Prorroga Adc. Noturno   ","Prorroga Adc. Noturno   ","Prorroga Adc. Noturno   ","@!","","€€€€€€€€€€€€€€ ",'"2"'  	      ,"",1,"†€","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","0","S","",""})
	AjustHlp("37")
EndIf

If cAtu == "39" //?-"Criacao de indice por NSR na tabela RFE"
	aAdd(aSiXCpos,{"RFE","C","RFE_FILIAL+RFE_RELSP0+RFE_NUMREP+RFE_IDORG","Filial + Relogio SP0 + Numero REP +  ID. Org","Filial + Relogio SP0 + Numero REP +  ID. Org","Filial + Relogio SP0 + Numero REP +  ID. Org","S","","","S"})
EndIf

If cAtu == "40" //?-"Criacao do campo PA_TPAPONT""
	aAdd(aSX3Cpos,{"SPA","65","PA_TPAPONT","C",1 ,0,"Consid. Marc","Consid. Marc","Consid. Marc","Considerar Marcação","Considerar Marcação","Considerar Marcação","@!","","€€€€€€€€€€€€€€ ",'"1"'  	      ,"",1,"†€","","","","S","A","R","","","1=Entrada;2=Saída","1=Entrada;2=Saída","1=Entrada;2=Saída","","","","","0","S","",""})
	AjustHlp(cAtu)
EndIf

If cAtu == "44" //?-"Criacao do campo R6_ABINTJ ""
	aAdd(aSX3Cpos,{"SR6","41","R6_ABINTJ","C",3 ,0,"Mot.Abon.Int","Mot.Abon.Int","Mot.Abon.Int","Mot.Abon.Int","Mot.Abon.Int","Mot.Abon.Int","@!","","€€€€€€€€€€€€€€ ",''  	      ,"SP6",0,"†€","","","","S","A","R","","Vazio() .or. ExistCpo('SP6')","","","","","","","","0","S","",""})
	AjustHlp(cAtu)
EndIf

If cAtu == "45"	//?-"Integração SIGAPON x TSREP" 
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSADEP','L','Habilita o envio de departamento para Unidade',	'Habilita o envio de departamento para Unidade',	'Habilita o envio de departamento para Unidade', 'Lotação ao invés da Filial',  'Lotação ao invés da Filial', 'Lotação ao invés da Filial', '', '', '', '.F.', '.F.', '.F.', 'S', 'S',"__lAtualiza" } )
EndIf

If cAtu == "46" //?-"Criação de campo PA_PERPADN"
	aAdd(aSX3Cpos,{"SPA","66","PA_PERPADN","C",1 ,0,"Per. Pro. Ad","Per. Pro. Ad","Per. Pro. Ad","Per. Prorrog. Adic. Notur","Per. Prorrog. Adic. Notur","Per. Prorrog. Adic. Notur","@!","","€€€€€€€€€€€€€€ ",'"2"'  	      ,"",1,"†€","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","",'M->PA_ADNTPRO=="1"',"","","0","S","",""})
	AjustHlp(cAtu)
EndIf

If cAtu == "47"	//?-"Criação campo MV_MOTAUT" 
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_MOTAUT','C','Preenchimento automático de mot. manutenção',	'Preenchimento automático de mot. manutenção',	'Preenchimento automático de mot. manutenção', 'na manutenção do Ponto Eletrônico.',  'na manutenção do Ponto Eletrônico.', 'na manutenção do Ponto Eletrônico.', '', '', '', '', '', '', 'S', 'S',"__lAtualiza" } )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX1Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu == "18"	//?-"Atualização Unificada Portaria 1.510"
	If cPaisLoc == "BRA"
		AjustHlp("18", "BRA")
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX1Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu == "28"	//?-"Ajuste do Campo P0_NOVO"
	If cPaisLoc == "BRA"
		AjustHlp("28", "BRA")
	Endif
Endif

If cAtu == "30"	//?-"Atualização Unificada Portaria 1.510"
	aAdd(aSX1Cpos,{"PNM040","22","Verificar Afastamentos ?"	,"Verificar Afastamentos ?","Verificar Afastamentos ?","MV_CHM","N",1,0,2,"C","","MV_PAR22","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","","","S","",".PNM04022."})
	aAdd(aSX1Cpos,{"PNM040","23","Data de Vencimento ?"	,"Data de Vencimento ?","Data de Vencimento ?","MV_CHN","D",8,0,0,"G","","MV_PAR23","","","","","","","","","","","","","","","","","","","","","","","","","","S","",".PNM04023."})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX2Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu $ "03.04"	//?-"Ajusta campos para a Portaria 1510/2009"##04-"Magneticos SREP" 
	If cPaisLoc == "BRA"
		//RFE - Pre-Leitura
		aAdd(aSX2Cpos,{"RFE","\DATA\","RFE990","Pré-Leitura","Pré-Leitura","Pré-Leitura","","E",0,"","","S","E","E"})
		
		//RFF - Tabela ACJEF
		aAdd(aSX2Cpos,{"RFF","\DATA\","RFF990","PRE-ACJEF","PRE-ACJEF","PRE-ACJEF","","E",0,"","","S","E","E"})
		                                                                                     
		//RFG - Tabela ACJEF
		aAdd(aSX2Cpos,{"RFG","\DATA\","RFG990","Acumulado de PRE-ACJEF","Acumulado de PRE-ACJEF","Acumulado de PRE-ACJEF","","E",0,"","","S","E","E"})
	   
		//RFB - Cabecalho da Tabela de Pre-Leitura
		aAdd(aSX2Cpos,{"RFB","\DATA\","RFB990","Cabeçalho de Pré-Leitura","Cabecalho de Pre-Leitura","Cabecalho de Pre-Leitura","","E",0,"","","S","E","E"})
		
		//RFD - Motivo de Manutencao
		aAdd(aSX2Cpos,{"RFD","\DATA\","RFD990","Motivo de Manutenção","Motivo de Manutenção","Motivo de Mnutenção","","C",0,"","RFD_FILIAL+RFD_CODIGO+RFD_APLIC+RFD_TIPO","S","E","E"})
	EndIf
EndIf

If cAtu == "08"	//?-"Integração SIGAPON x TSREP" 
	// Tabela RFH
	aAdd(aSX2Cpos, { 'RFH', "\DATA\", 'RFH990', 'FUNCIONARIO ACESSO', 'FUNCIONARIO ACESSO', 'FUNCIONARIO ACESSO', "", "C", 0, "", 'RFH_FILIAL+RFH_PIS+RFH_DTADM', "S", "C", "C"})
EndIf
If cAtu == "13"	//?-"Fechamento da tabela RFE"
	//RFH - Acumulado Pre-Leitura
	aAdd(aSX2Cpos,{"RFH","\DATA\","RFH990","Acumulado de Pré-Leitura","Acumulado de Pré-Leitura","Acumulado de Pré-Leitura","","E",0,"","","S","E","E"})
EndIf

If cAtu == "18"	//?-"Fechamento da tabela RFE"

	//RFB - Cabecalho da Tabela de Pre-Leitura
	aAdd(aSX2Cpos,{"RFB","\DATA\","RFB990","Cabeçalho de Pré-Leitura","Cabecalho de Pre-Leitura","Cabecalho de Pre-Leitura","","E",0,"","","S"})
	
	//RFD - Motivo de Manutencao
	aAdd(aSX2Cpos,{"RFD","\DATA\","RFD990","Motivo de Manutenção","Motivo de Manutenção","Motivo de Mnutenção","","C",0,"","RFD_FILIAL+RFD_CODIGO+RFD_APLIC+RFD_TIPO","S"})

	//RFE - Pre-Leitura
	aAdd(aSX2Cpos,{"RFE","\DATA\","RFE990","Pré-Leitura","Pré-Leitura","Pré-Leitura","","E",0,"","","S"})
	
	//RFF - Tabela ACJEF
	aAdd(aSX2Cpos,{"RFF","\DATA\","RFF990","PRE-ACJEF","PRE-ACJEF","PRE-ACJEF","","E",0,"","","S"})
	
	//RFG - Tabela ACJEF
	aAdd(aSX2Cpos,{"RFG","\DATA\","RFG990","Acumulado de PRE-ACJEF","Acumulado de PRE-ACJEF","Acumulado de PRE-ACJEF","","E",0,"","","S"})
	
	//RFH - Acumulado Pre-Leitura
	aAdd(aSX2Cpos,{"RFH","\DATA\","RFH990","Acumulado de Pré-Leitura","Acumulado de Pré-Leitura","Acumulado de Pré-Leitura","","E",0,"","","S"})

Endif

If cAtu == "20"	//?-"Atualização Divisao de Apontamentos"
	//RFK - Apontamentos Informados / Divisão de Apontamentos
	aAdd(aSX2Cpos,{"RFK","\DATA\","RFK990","Apontamentos Informados","Apuntes Informados","Apontamentos Informados","","E",0,"","","S"})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX3Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu $ "03.04"	//?-"Ajusta campos para a Portaria 1510/2009"##04-"Magneticos SREP" 
	If cPaisLoc == "BRA"
		//Pre-Leitura - RFE
		aAdd(aSX3Cpos,{"RFE","01","RFE_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","02","RFE_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Marc."  ,"Fil. Marc."  ,"Fil. Marc."  ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","03","RFE_CRACHA" ,"C",10            ,0,"Crachá"      ,"Crachá"      ,"Crachá"      ,"Numero do Crachá"        ,"Numero do Crachá"        ,"Numero do Crachá"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","04","RFE_DATA"   ,"D",8             ,0,"Data"        ,"Data"        ,"Data"        ,"Data da Marcação"        ,"Data da Marcação"        ,"Data da Marcação"        ,""  ,""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","05","RFE_HORA"   ,"N",5             ,2,"Horário"     ,"Horário"     ,"Horário"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"@E 99.99",""       ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","06","RFE_CC"     ,"C",9             ,0,"Centro Custo","Centro Custo","Centro Custo","Código Centro de Custo"  ,"Código Centro de Custo"  ,"Código Centro de Custo"  ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","07","RFE_RELOGI" ,"C",2             ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","08","RFE_FUNCAO" ,"C",2             ,0,"Função"      ,"Função"      ,"Função"      ,"Função do Relógio"       ,"Função do Relógio"       ,"Função do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","09","RFE_GIRO"   ,"C",1             ,0,"Sentido Giro","Sentido Giro","Sentido Giro","Sentido do Relógio"      ,"Sentido do Relógio"      ,"Sentido do Relógio"      ,"@!",""             ,"€€€€€€€€€€€€€€ ",""		   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","10","RFE_FLAG"   ,"C",1             ,0,"Flag"        ,"Flag"        ,"Flag"        ,"Flag"                    ,"Flag"                    ,"Flag"                    ,"9" ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","11","RFE_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","12","RFE_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","13","RFE_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","14","RFE_DATAAP" ,"D",8             ,0,"Data Apont." ,"Data Apont." ,"Data Apont." ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","15","RFE_EMPORG" ,"C",2             ,0,"Emp. Origem" ,"Emp. Origem" ,"Emp. Origem" ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","16","RFE_FILORG" ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","17","RFE_MATORG" ,"C",6             ,0,"Mat. Origem" ,"Mat. Origem" ,"Mat. Origem" ,"Matrícula Origem"        ,"Matrícula Origem"        ,"Matrícula Origem"        ,"@!",""	     	 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","18","RFE_DHORG"  ,"C",12            ,0,"Data Hora"   ,"Data Hora"   ,"Data Hora"   ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!",""             ,"€€€€€€€€€€€€€€ ",""  	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","19","RFE_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","20","RFE_NATU"   ,"C",1             ,0,"Natureza"    ,"Natureza"    ,"Natureza"    ,"Natureza"                ,"Natureza"                ,"Natureza"                ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","21","RFE_PERAPO" ,"C",16            ,0,"Período Apon","Período Apon","Período Apon","Período de Apontamento"  ,"Período de Apontamento"  ,"Período de Apontamento"  ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","22","RFE_LINHA"  ,"C",254           ,0,"Linha"       ,"Linha"       ,"Linha"       ,"Linha Lida"              ,"Linha Lida"              ,"Linha Lida"              ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","23","RFE_RELSP0" ,"C",2             ,0,"Relógio SP0" ,"Relógio SP0" ,"Relógio SP0" ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"99",""			     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})

  	 	//Cabecalho da Tabela de Pre-ACJEF
	 //Cabecalho da Tabela de Pre-ACJEF
		aAdd(aSX3Cpos,{"RFF","01","RFF_FILIAL"	,"C",FWGETTAMFILIAL	,0,"Filial"			,"Sucursal"		 ,"Branch"		  ,"Filial"					  ,"Sucursal"				 ,"System Branch"			,"@!"				,""										,"€€€€€€€€€€€€€€€"	,""					,""		,1	,"€€"	,""	,""	,""	,"N"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"033"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","02","RFF_MAT"		,"C",6				,0,"Matricula"		,"Matricula"	 ,"Registration"  ,"Numero da Matricula"	  ,"Nro. de la Matricula"	 ,"Registration Number"		,"999999"			,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","03","RFF_DATA"	,"D",8				,0,"Data"			,"Fecha"		 ,"Date"		  ,"Data do Apontamento"	  ,"Data do Apontamento"	 ,"Data do Apontamento"		,""					,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","04","RFF_PD"		,"C",3				,0,"Cod.Evento"		,"Evento"		 ,"Event Code"	  ,"Código do Evento"		  ,"Codigo del Evento"		 ,"Event Code"				,"@!"				,"ExistCpo('SP9')"						,"€ €€€€€€€€€€€€"	,""					,"SP9"	,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","05","RFF_TIPO"	,"N",1				,0,"Destino"		,"Destino"	 	 ,"Destino"       ,"Destino"			  	  ,"Destino"			 	 ,"Destino"				    ,"9"				,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,"1=Folha de Pagamento;2=Banco de Horas"		,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","06","RFF_QUANTC"	,"N",6				,2,"Qtde.calcul."	,"Ctd. Calcul."	 ,"Qty.Calcul."	  ,"Quant. calcul. sistema"	  ,"Ctd. Calculada Sistema"	 ,"Quantity Calcul.System"	,"@E 999.99"		,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","07","RFF_CC"		,"C",10				,0,"Centro Custo"	,"Centro Costo"	 ,"Cost Center"	  ,"Codigo do Centro de Custo","Codigo de Centro de Costo","Cost Center Code"		,"@!"				,"Vazio() .Or. CTB105CC()"				,"€€€€€€€€€€€€€€ "	,"SRA->RA_CC"		,"CTT"	,1	,"ÆÇ"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"004"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","08","RFF_FLAG"	,"C",1				,0,"Flag"			,"Indicador"	 ,"Flag"		  ,"Flag da Geracao"		  ,"Flag de Generacion"		 ,"Generation Flag"			,"!"				,""										,"€€€€€€€€€€€€€€ "	,'"I"'				,""		,1	,"€"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","09","RFF_PAPONT"	,"C",16				,0,"Periodo Apon."	,"Periodo Apun." ,"Annot.Period"  ,"Periodo de Apontamento"	  ,"Periodo de Apuntamiento" ,"Annotation Period"		,"9999999999999999"	,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","10","RFF_SINAL"	,"C",1				,0,"Sinal."			,"Sinal" 		 ,"Sinal"  		  ,"Sinal"	 				  ,"Sinal" 					 ,"Sinal"					,"!"			    ,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","11","RFF_PERCEN" 	,"N",6  			,2,"Adicional"  	,"Adicional"  	 ,"Adicional"     ,"% Adicional"              ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		,"POSITIVO()" 							,"€€€€€€€€€€€€€€ "	,""			 		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,""											 	,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})					
		aAdd(aSX3Cpos,{"RFF","12","RFF_TIPOHE"	,"C",1 				,0,"Tipo"       	,"Tipo"       	 ,"Tipo"          ,"Código Tipo de H.Extra"   ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				,""			 							,"€€€€€€€€€€€€€€ "	,""		    		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,"" 											,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})					
							
		//Cabecalho da Tabela de Acumulado de Pre-ACJEF
		aAdd(aSX3Cpos,{"RFG","01","RFG_FILIAL"	,"C",FWGETTAMFILIAL	,0,"Filial"			,"Sucursal"		 ,"Branch"		  ,"Filial"					  ,"Sucursal"				 ,"System Branch"			,"@!"				,""										,"€€€€€€€€€€€€€€€"	,""					,""		,1	,"€€"	,""	,""	,""	,"N"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"033"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","02","RFG_MAT"		,"C",6				,0,"Matricula"		,"Matricula"	 ,"Registration"  ,"Numero da Matricula"	  ,"Nro. de la Matricula"	 ,"Registration Number"		,"999999"			,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","03","RFG_DATA"	,"D",8				,0,"Data"			,"Fecha"		 ,"Date"		  ,"Data da Marcação"		  ,"Fecha de la Marcaci¾n"	 ,"Marking Date"			,""					,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","04","RFG_PD"		,"C",3				,0,"Cod.Evento"		,"Evento"		 ,"Event Code"	  ,"Código do Evento"		  ,"Codigo del Evento"		 ,"Event Code"				,"@!"				,"ExistCpo('SP9')"						,"€ €€€€€€€€€€€€"	,""					,"SP9"	,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","05","RFG_TIPO"	,"N",1				,0,"Destino"		,"Destino"	 	 ,"Destino"       ,"Destino"			  	  ,"Destino"			 	 ,"Destino"				    ,"9"				,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,"1=Folha de Pagamento;2=Banco de Horas"		,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","06","RFG_QUANTC"	,"N",6				,2,"Qtde.calcul."	,"Ctd. Calcul."	 ,"Qty.Calcul."	  ,"Quant. calcul. sistema"	  ,"Ctd. Calculada Sistema"	 ,"Quantity Calcul.System"	,"@E 999.99"		,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","07","RFG_CC"		,"C",10				,0,"Centro Custo"	,"Centro Costo"	 ,"Cost Center"	  ,"Codigo do Centro de Custo","Codigo de Centro de Costo","Cost Center Code"		,"@!"				,"Vazio() .Or. CTB105CC()"				,"€€€€€€€€€€€€€€ "	,"SRA->RA_CC"		,"CTT"	,1	,"ÆÇ"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"004"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","08","RFG_FLAG"	,"C",1				,0,"Flag"			,"Indicador"	 ,"Flag"		  ,"Flag da Geracao"		  ,"Flag de Generacion"		 ,"Generation Flag"			,"!"				,""										,"€€€€€€€€€€€€€€ "	,'"I"'				,""		,1	,"€"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","09","RFG_PAPONT"	,"C",16				,0,"Periodo Apon."	,"Periodo Apun." ,"Annot.Period"  ,"Periodo de Apontamento"	  ,"Periodo de Apuntamiento" ,"Annotation Period"		,"9999999999999999"	,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","10","RFG_SINAL"	,"C",1				,0,"Sinal."			,"Sinal" 		 ,"Sinal"  		  ,"Sinal"	 				  ,"Sinal" 					 ,"Sinal"					,"!"			    ,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","11","RFG_PERCEN" 	,"N",6  			,2,"Adicional"  	,"Adicional"  	 ,"Adicional"     ,"% Adicional"              ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		,"POSITIVO()" 							,"€€€€€€€€€€€€€€ "	,""			 		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,""											 	,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})					
		aAdd(aSX3Cpos,{"RFG","12","RFG_TIPOHE"	,"C",1 				,0,"Tipo"       	,"Tipo"       	 ,"Tipo"          ,"Código Tipo de H.Extra"   ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				,""			 							,"€€€€€€€€€€€€€€ "	,""		    		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,"" 											,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})					
		
		//Cabecalho da Tabela de Pre-Leitura - RFB
   		aAdd(aSX3Cpos,{"RFB","01","RFB_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!",""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","02","RFB_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial de Origem"        ,"Filial de Origem"        ,"Filial de Origem"        ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","03","RFB_RELOGI" ,"C",2             ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","04","RFB_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","05","RFB_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","06","RFB_DTHRLF" ,"C",10            ,0,"Dt.Hr. Fim"  ,"Dt.Hr. Fim"  ,"Dt.Hr. Fim"  ,"Dt.Hr.Final Leitura"     ,"Dt.Hr.Final Leitura"     ,"Dt.Hr.Final Leitura"     ,""  ,""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","07","RFB_ARQ"    ,"C",60            ,0,"Arquivo"     ,"Arquivo"     ,"Arquivo"     ,"Nome do Arquivo"         ,"Nome do Arquivo"         ,"Nome do Arquivo"         ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","08","RFB_TIPARQ" ,"C",1             ,0,"Tipo Arquivo","Tipo Arquivo","Tipo Arquivo","Tipo do Arquivo"         ,"Tipo do Arquivo"         ,"Tipo do Arquivo"         ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","1=TXT;2=DBF","1=TXT;2=DBF","1=TXT;2=DBF","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","09","RFB_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","10","RFB_ORIGEM" ,"C",1             ,0,"Origem"      ,"Origem"      ,"Origem"      ,"Origem do Processo"      ,"Origem do Processo"      ,"Origem do Processo"      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","1=Leitura;2=Agendamento","1=Leitura;2=Agendamento","1=Leitura;2=Agendamento","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","11","RFB_USUARIO","C",10            ,0,"Usuário"     ,"Usuário"     ,"Usuário"     ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""  ,""             ,"€€€€€€€€€€€€€€ ","__cUserId","",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","12","RFB_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})

		//Motivo de Manutencao - RFD
   		aAdd(aSX3Cpos,{"RFD","01","RFD_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"     ,"Filial"     ,"Filial"     ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   ,"",1,"€€","","","","N","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","02","RFD_CODIGO" ,"C",2             ,0,"Motivo"     ,"Motivo"     ,"Motivo"     ,"Código do Motivo"        ,"Código do Motivo"        ,"Código do Motivo"        ,"@!",'NaoVazio() .and. ExistChav("RFD") .and. FreeForUse("RFD",xFilial("RFD")+M->RFD_CODIGO)',"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","03","RFD_APLIC"  ,"C",1             ,0,"Aplicação"  ,"Aplicação"  ,"Aplicação"  ,"Aplicação do Motivo"     ,"Aplicação do Motivo"     ,"Aplicação do Motivo"     ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Marcações","1=Marcações","1=Marcações","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","04","RFD_TIPO"   ,"C",1             ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","05","RFD_DESC"   ,"C",100           ,0,"Descricao"  ,"Descricao"  ,"Descricao"  ,"Descricao do Motivo"     ,"Descricao do Motivo"     ,"Descricao do Motivo"     ,"@!","NaoVazio()"	 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÿÇ","","","","S","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","06","RFD_SISTEM" ,"C",1             ,0,"Uso"        ,"Uso"        ,"Uso"        ,"Uso do Motivo"           ,"Uso do Motivo"           ,"Uso do Motivo"           ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","","","","","","S","",""})
							
		//Marcacoes - SP8
		aAdd(aSX3Cpos,{"SP8","22","P8_DATAAPO" ,"D",8  				 ,0,"Data Apont."   ,"Data Apont."   ,"Data Apont."   ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""				    ,""			   ,"€€€€€€€€€€€€€€ ","P8DataApoInit()"	  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","23","P8_SEMANA"  ,"C",2  				 ,0,"Sequencia"     ,"Sequencia"     ,"Sequencia"     ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				    ,""			   ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","24","P8_NUMREP"  ,"C",17 				 ,0,"Número REP"  	,"Número REP"    ,"Número REP"    ,"Número REP"              ,"Número REP"              ,"Número REP"              ,"99999999999999999","P8VNumRep()" ,"€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","25","P8_TPMCREP" ,"C",1  				 ,0,"Tp.Marc.REP"	,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"@!"               ,"" 			   ,"€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","26","P8_TIPOREG" ,"C",1  				 ,0,"Tipo Reg."  	,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Registro."          ,"Tipo Registro."          ,"Tipo Registro."          ,"@!"               ,""            ,"€€€€€€€€€€€€€€ ","'I'"		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","27","P8_MOTIVRG" ,"C",100				 ,0,"Motivo Reg."	,"Motivo Reg."   ,"Motivo Reg."   ,"Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"P8VMotivRg()","€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","A","R","","","","","","","P8WMotivRg()","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","28","P8_EMPORG"  ,"C",2  				 ,0,"Empresa Orig." ,"Empresa Orig." ,"Empresa Orig." ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!"               ,"" 		   ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","29","P8_FILORG"  ,"C",FWGETTAMFILIAL  ,0,"Filial Orig."  ,"Filial Orig."  ,"Filial Orig."  ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!"               ,"" 		       ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","30","P8_MATORG"  ,"C",6  				 ,0,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Origem"             ,"Mat. Origem"             ,"Mat. Origem"             ,"@!"               ,""            ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","31","P8_DHORG"   ,"C",12 				 ,0,"Data Hora"     ,"Data Hora"     ,"Data Hora"     ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!"               ,""            ,"€€€€€€€€€€€€€€€",""  		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","32","P8_IDORG"   ,"C",9 				 ,0,"ID. Org"       ,"ID. Org"       ,"ID. Org"       ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!"               ,""			   ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","33","P8_DATAALT" ,"D",8  				 ,0,"Dt.Log"     	,"Dt.Log"        ,"Dt.Log"        ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""                 ,"" 			   ,"€€€€€€€€€€€€€€ ",""  		  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","34","P8_HORAALT" ,"C",6  				 ,0,"Hora Log"   	,"Hora Log"      ,"Hora Log"      ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""                 ,""			   ,"€€€€€€€€€€€€€€ ",""  		  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","35","P8_USUARIO" ,"C",10 				 ,0,"Usuário Log"	,"Usuário Log"   ,"Usuário Log"   ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""                 ,""			   ,"€€€€€€€€€€€€€€ ","__cUserId" ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})

		//Acumulado de marcacoes - SPG
		aAdd(aSX3Cpos,{"SPG","22","PG_DATAAPO" ,"D",8  				 ,0,"Data Apont."   ,"Data Apont."   ,"Data Apont."   ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""				    ,""			 ,"€€€€€€€€€€€€€€ ","PGDataApoInit()"	,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","23","PG_SEMANA"  ,"C",2  				 ,0,"Sequencia"     ,"Sequencia"     ,"Sequencia"     ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				    ,""		     ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","24","PG_NUMREP"  ,"C",17 				 ,0,"Número REP"    ,"Número REP"    ,"Número REP"    ,"Número REP"              ,"Número REP"              ,"Número REP"              ,"99999999999999999",""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","25","PG_TPMCREP" ,"C",1  				 ,0,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","26","PG_TIPOREG" ,"C",1  				 ,0,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Registro."          ,"Tipo Registro."          ,"Tipo Registro."          ,"@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","27","PG_MOTIVRG" ,"C",100				 ,0,"Motivo Reg."   ,"Motivo Reg."   ,"Motivo Reg."   ,"Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","28","PG_EMPORG"  ,"C",2  				 ,0,"Empresa Orig." ,"Empresa Orig." ,"Empresa Orig." ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!"               ,"" 		 ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","29","PG_FILORG"  ,"C",FWGETTAMFILIAL  ,0,"Filial Orig."  ,"Filial Orig."  ,"Filial Orig."  ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!"               ,"" 		     ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","30","PG_MATORG"  ,"C",6  				 ,0,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Origem"             ,"Mat. Origem"             ,"Mat. Origem"             ,"@!"               ,""          ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","31","PG_DHORG"   ,"C",12 				 ,0,"Data Hora"     ,"Data Hora"     ,"Data Hora"     ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!"               ,""          ,"€€€€€€€€€€€€€€€",""  		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","32","PG_IDORG"   ,"C",9 				 ,0,"ID. Org"       ,"ID. Org"       ,"ID. Org"       ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!"               ,""			 ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","33","PG_DATAALT" ,"D",8  				 ,0,"Dt.Log"        ,"Dt.Log"        ,"Dt.Log"        ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				    ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","34","PG_HORAALT" ,"C",6  				 ,0,"Hora Log"      ,"Hora Log"      ,"Hora Log"      ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				    ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","35","PG_USUARIO" ,"C",10 				 ,0,"Usuário Log"   ,"Usuário Log"   ,"Usuário Log"   ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""                 ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})

		//Apontamentos - SPC
		aAdd(aSX3Cpos,{"SPC","21","PC_TURNO"   ,"C",3  ,0,"Turno"      ,"Turno"      ,"Turno"      ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","22","PC_SEMANA"  ,"C",2  ,0,"Sequencia"  ,"Sequencia"  ,"Sequencia"  ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","23","PC_PERCENT" ,"N",6  ,2,"Adicional"  ,"Adicional"  ,"Adicional"  ,"% Adicional"             ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","24","PC_TIPOHE"  ,"C",1 ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				  ,""			 ,"€€€€€€€€€€€€€€ ",""		      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","25","PC_DATAALT" ,"D",8  ,0,"Dt.Log"     ,"Dt.Log"     ,"Dt.Log"     ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","26","PC_HORAALT" ,"C",6  ,0,"Hora Log"   ,"Hora Log"   ,"Hora Log"   ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","27","PC_USUARIO" ,"C",10 ,0,"Usuário Log","Usuário Log","Usuário Log","USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""				  ,""			 ,"€€€€€€€€€€€€€€ ","__cUserId"   ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		//aAdd(aSX3Cpos,{"SPC","24","PC_MOTIVRG" ,"C",100,0,"Motivo Reg.","Motivo Reg.","Motivo Reg.","Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"PCVMOTIVRG()","€€€€€€€€€€€€€€ ","PCWMOTIVRG()" ,"",1,"ÉÇ","","","","S","","A","","","","","","","","","","","S","",""})

		//Acumulado de apontamentos - SPH
		aAdd(aSX3Cpos,{"SPH","21","PH_TURNO"   ,"C",3  ,0,"Turno"      ,"Turno"      ,"Turno"      ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","22","PH_SEMANA"  ,"C",2  ,0,"Sequencia"  ,"Sequencia"  ,"Sequencia"  ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","23","PH_PERCENT" ,"N",6  ,2,"Adicional"  ,"Adicional"  ,"Adicional"  ,"% Adicional"             ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","24","PH_TIPOHE"  ,"C",1  ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				  ,""			 ,"€€€€€€€€€€€€€€ ",""		      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","25","PH_DATAALT" ,"D",8  ,0,"Dt.Log"     ,"Dt.Log"     ,"Dt.Log"     ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","26","PH_HORAALT" ,"C",6  ,0,"Hora Log"   ,"Hora Log"   ,"Hora Log"   ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","27","PH_USUARIO" ,"C",10 ,0,"Usuário Log","Usuário Log","Usuário Log","USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		//aAdd(aSX3Cpos,{"SPH","24","PH_MOTIVRG" ,"C",100,0,"Motivo Reg.","Motivo Reg.","Motivo Reg.","Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"","€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","A","","","","","","","","","","","S","",""})
		
		//Regras de Apontamento - SPA
		aAdd(aSX3Cpos,{"SPA","60","PA_ASSIN"   ,"C",2             ,0,"Pré-assin." ,"Pré-assin." ,"Pré-assin." ,"Intervalo Pré-assinalado","Intervalo Pré-assinalado","Intervalo Pré-assinalado","@!","","€€€€€€€€€€€€€€ ",""  	      ,"",1,"Æ+","","","","S","A","R","","","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","","","","","4","S","",""})
		aAdd(aSX3Cpos,{"SPA","61","PA_NORMFOL","C",1 ,0," Hr.Norm.Fol","Hr.Norm.Fol","Hr.Norm.Fol","Envia Hrs. Normais Folha","Envia Hrs. Normais Folha","Envia Hrs. Normais Folha","@!","","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÿÇ","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","0","S","",""})

		//Relogio - SP0
		aAdd(aSX3Cpos,{"SP0","42","P0_REP"   ,"C",17             ,0,"REP" ,"REP" ,"REP" ,"Registrador Eletrônico de Ponto","Registrador Eletrônico de Ponto","Registrador Eletrônico de Ponto","99999999999999999","P0RepVld()","€€€€€€€€€€€€€€ ",""  	      ,"",1,"Æ+","","","","S","A","R","","","","","","","","","","0","S","",""})
		aAdd(aSX3Cpos,{"SP0","43","P0_INC"   ,"C",1  			  ,0,"Incremental","Incremental","Incremental","Arquivo Incremental","Arquivo Incremental","Incremental",""				  ,"","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","0","S","",""})

		//Tipo de Hora Extra - SP4
		aAdd(aSX3Cpos,{"SP4","07","P4_CODNAUT","C",3,0,"Cod.Nao Aut.","Ev.No Autor.","Non Auth.Cd.","Código do Evento Não Aut.","Cod. de Evento No Autoriz","Code of Non Author.Occurr","999","NaoVazio() .and. ExistCpo('SP9') .and. P4EventVld()","€€€€€€€€€€€€€€ ","","SP9",1,"•€","","","","S","","","","","","","","","","","","","S","","#P4_CODNAUT<>'   '"})
		aAdd(aSX3Cpos,{"SP4","08","P4_CODAUT" ,"C",3,0,"Cod.Autoriz.","Autorizacion","Author.Code" ,"Código do Evento Autoriz.","Cod. de Evento Autorizado","Authorized Event Code"    ,"999","NaoVazio() .and. ExistCpo('SP9') .and. P4EventVld()","€€€€€€€€€€€€€€ ","","SP9",1,"•€","","","","S","","","","","","","","","","","","","S","","#P4_CODAUT <>'   '"})

		//Eventos - SP9
		aAdd(aSX3Cpos,{"SP9","19","P9_CLASEV"  ,"C",2  ,0,"Classific.","Classific.","Classific.","Classificação do Evento","Classificação do Evento","Classificação do Evento",""				  ,""			,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","","","","","1","S","",""})
		
		//Eventos - SPJ
		aAdd(aSX3Cpos,{"SPJ","35","PJ_INTSREP"  ,"C",2  ,0,"Interv.SREP","Interv.SREP","Interv.SREP","Intervalo para ACJEF","Intervalo para ACJEF","Intervalo para ACJEF",""				  ,"","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","#PonRetOpcBox(07)","#PonRetOpcBox(07)","#PonRetOpcBox(07)","","","","","1","S","",""})
	EndIf
EndIf		                             

If cAtu == "05"	//?-"Ajusta PL_HORAS" 
	//Calculo Mensal - SPL
	aAdd(aSX3Cpos,{"SPL","06","PL_HORAS" ,"N",8  ,2,"Horas Lanc. ","Hora Registr","Entry Hours","Numero de Horas Lancadas","Numero de Horas Registr.","Total Hours Entered","@R 99,999.99","PN170VHORAS()" ,"€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","","","","","","","","","","","","S","",""})
EndIf

If cAtu == "06"	//?-"Importacao AFD" 
	//Cabecalho da Tabela de Pre-Leitura - RFB
	aAdd(aSX3Cpos,{"RFB","03","RFB_RELOGI" ,"C",3 ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})

	//Pre-Leitura - RFE
	aAdd(aSX3Cpos,{"RFE","07","RFE_RELOGI" ,"C",3 ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFE","23","RFE_RELSP0" ,"C",3 ,0,"Relógio SP0" ,"Relógio SP0" ,"Relógio SP0" ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"99",""			     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFE","24","RFE_PIS" ,"C",12 ,0,"P.I.S."      ,"P.I.S."      ,"PIS"      ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})

	//Relogios - SP0
	aAdd(aSX3Cpos,{"SP0","02","P0_RELOGIO" ,"C", 3 ,0,"Relogio"      ,"Reloj"      ,"Clock"      ,"Numero do Relogio"        ,"Numero del Reloj","Clock Number","@!",'NaoVazio() .And. ExistChav("SP0") .and. FreeForUse("SP0",xFilial("SP0")+M->P0_RELOGIO)' ,"€€€€€€€€€€€€€€","" ,"",1,"‘€","",	"","","S","","","",	"",	"",	"",	"","","","","",	"0","S","","#P0_RELOGIO<>'  '"})
	aAdd(aSX3Cpos,{"SP0","44","P0_NOVO" ,"C", 1 ,0,"Novo Rel."      ,"Novo Rel."   ,"Novo Rel."      ,"Novo Relogio"        ,"Novo Relogio","Novo Relogio","",'' ,"€€€€€€€€€€€€€€€","" ,"",1,"şA","",	"","U","N","A","R","",	"",	"",	"",	"","","","","",	"0","S","",""})

	//Refeicoes - SP1
	aAdd(aSX3Cpos,{'SP1','02','P1_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','PN250VREL()', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'N','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Movimento Refeitorio - SP5
	aAdd(aSX3Cpos,{'SP5','16','P5_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','Vazio() .or. ExistCpo("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Movimento de Marcacoes - SP8
	aAdd(aSX3Cpos,{'SP8','10','P8_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Historico de Marcacoes - SPG
	aAdd(aSX3Cpos,{'SPG','10','PG_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'N','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Historico Movimento Refeitorio - SPN
	aAdd(aSX3Cpos,{'SPN','16','PN_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','Vazio() .or. ExistCpo("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Acessos Visitantes - SPZ
	aAdd(aSX3Cpos,{'SPZ','07','PZ_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0",M->PZ_RELOGIO)', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

	//Funcionarios - SRA
	aAdd(aSX3Cpos,{"SRA","07","RA_PIS" ,"C",12 ,0,"P.I.S." ,"P.I.S." ,"PIS" ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        ,"99999999999",'If(Empty(M->RA_PIS),.T.,ChkPIS(M->RA_PIS)) .AND. FHIST()'  ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"–A","","","","S","","","","","","","","","","","","3","S","",""})
EndIf

If cAtu == "08"	//?-"Integração SIGAPON x TSREP" 

	// Tabela RFH
	aAdd(aSX3Cpos,{'RFH','01','RFH_FILIAL','C',FWGETTAMFILIAL  ,0,'Filial'      ,'Sucursal'    ,'Branch'      ,'Filial do Sistema'    ,'Sucursal'              ,'Branch of the System' ,'@!'             ,'',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A','R','','','','','','','','','033','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','02','RFH_PIS'   ,'N',12 ,0,'P.I.S.'      ,'P.I.S.'      ,'P.I.S.'      ,'PIS do Funcionario'   ,'PIS del Empleado'      ,'Employee PIS'         ,'@R 999999999999','',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A',	'R','','','','','','','','','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','03','RFH_DTADM' ,'D',8  ,0,'Data Admis.' ,'Fch Admision','Admis.Date'  ,'Data de Admissao'     ,'Fecha de Admision'     ,'Date of Admission'    ,''               ,'',"€€€€€€€€€€€€€€ ",'CTOD("//")','',1,"€€",'','','U','N','A','R',	'','','','','',	'','','','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','04','RFH_CODEMP','C',	26 ,0,'Cod Empresa' ,'Cod Empresa' ,'Cod Empresa' ,'Codigo Empresa'       ,'Codigo Empresa'        ,'Codigo Empresa'       ,'@!'             ,'',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A','R','','','','','','','',	'','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','05','RFH_NOME'  ,'C',52 ,0,'Nome'        ,'Nombre'      ,'Name'        ,'Nome do Funcionario'  ,'Nombre del Empleado'   ,'Employee Name'        ,'@!'             ,'',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A','R','','','','','','','','','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','06','RFH_DTDEM' ,'D',8  ,0,'Dt. Demissao','Fch. Despido','Dismissal Dt','Data de Demissao'     ,'Fecha de Despido'      ,'Dismissal Date'       ,''               ,'',"€€€€€€€€€€€€€€ ",'CTOD("//")','',1,"€€",'','','U','N','A','R','','','','','','','','','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','07','RFH_HASH'  ,'C',255,0,'Validacao'   ,'Validacao'   ,'Validacao'   ,'Validacao do registro','Validacao do registro' ,'Validacao do registro','@!'             ,'',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A','R','','','','','','','','','','','S',"",""} )
	aAdd(aSX3Cpos,{'RFH','08','RFH_MAT'   ,'N',6  ,0,'Matricula'   ,'Matricula'   ,'Registration','Numero da Matricula'  ,'Numero de la Matricula','Registration Number'  ,'@R 999999'      ,'',"€€€€€€€€€€€€€€ ",'','',1,"€€",'','','U','N','A','R','','','','','','','','','','','S',"",""} )
    //             "ARQ","ORD","CAMPO,	"TIPO","TAM","DEC","TITULO",   "TITSPA",      "TITENG"      	,"DESCRIC"           	  ,"DESCSPA"                   ,"DESCENG"              ,"PICTURE"	,"VALID"                                                                                           ,"USADO"		  ,"RELACAO"                                               	,"F3","NIVEL","RESERV","CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                                       ,"CBOXSPA"                                                                                                            ,"CBOXENG"                                                                                     						  ,"PICTVAR","WHEN","INIBRW"                                ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
    aAdd(aSX3Cpos,{"CTT","61","CTT_RHEXP","C" ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"RCE","71","RCE_RHEXP","C" ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SP2","64","P2_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SP3","08","P3_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SPA","62","PA_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SPE","64","PE_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SPF","10","PF_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SPJ","36","PJ_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SR6","40","R6_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SR8","29","R8_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SRA","G6","RA_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SRG","27","RG_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SRJ","14","RJ_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
    aAdd(aSX3Cpos,{"SRH","32","RH_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
EndIf

If cAtu == "09"	//"Atualização campo RFA_CRACHA"  
	aAdd(aSX3Cpos,{"RFA","03","RFA_CRACHA" ,"C",10            ,0,"Nr. Cracha"      ,"Nr. Credenc."      ,"Badge Number"      ,"Nro. do cracha do empreg."        ,"Num. Credencial Empleado"        ,"Employee's Badge Number"        ,"9999999999",""	         ,"ÿÿu €‹nA€€€€€ƒ€",""   	   ,"",1,"–A","","","","S","A","R","","","","","","","","","","","S","",""})
EndIf

If cAtu == "13"	//?-"Fechamento da tabela RFE"
	//Acumulado Pre-Leitura - RFH
	aAdd(aSX3Cpos,{"RFH","01","RFH_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","02","RFH_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Marc."  ,"Fil. Marc."  ,"Fil. Marc."  ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","03","RFH_CRACHA" ,"C",10            ,0,"Crachá"      ,"Crachá"      ,"Crachá"      ,"Numero do Crachá"        ,"Numero do Crachá"        ,"Numero do Crachá"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","04","RFH_DATA"   ,"D",8             ,0,"Data"        ,"Data"        ,"Data"        ,"Data da Marcação"        ,"Data da Marcação"        ,"Data da Marcação"        ,""  ,""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","05","RFH_HORA"   ,"N",5             ,2,"Horário"     ,"Horário"     ,"Horário"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"@E 99.99",""       ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","06","RFH_CC"     ,"C",9             ,0,"Centro Custo","Centro Custo","Centro Custo","Código Centro de Custo"  ,"Código Centro de Custo"  ,"Código Centro de Custo"  ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","07","RFH_RELOGI" ,"C",3 			   ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","08","RFH_FUNCAO" ,"C",2             ,0,"Função"      ,"Função"      ,"Função"      ,"Função do Relógio"       ,"Função do Relógio"       ,"Função do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","09","RFH_GIRO"   ,"C",1             ,0,"Sentido Giro","Sentido Giro","Sentido Giro","Sentido do Relógio"      ,"Sentido do Relógio"      ,"Sentido do Relógio"      ,"@!",""             ,"€€€€€€€€€€€€€€ ",""		   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","10","RFH_FLAG"   ,"C",1             ,0,"Flag"        ,"Flag"        ,"Flag"        ,"Flag"                    ,"Flag"                    ,"Flag"                    ,"9" ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","11","RFH_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","12","RFH_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","13","RFH_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","14","RFH_DATAAP" ,"D",8             ,0,"Data Apont." ,"Data Apont." ,"Data Apont." ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","15","RFH_EMPORG" ,"C",2             ,0,"Emp. Origem" ,"Emp. Origem" ,"Emp. Origem" ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","16","RFH_FILORG" ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","17","RFH_MATORG" ,"C",6             ,0,"Mat. Origem" ,"Mat. Origem" ,"Mat. Origem" ,"Matrícula Origem"        ,"Matrícula Origem"        ,"Matrícula Origem"        ,"@!",""	     	 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","18","RFH_DHORG"  ,"C",12            ,0,"Data Hora"   ,"Data Hora"   ,"Data Hora"   ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!",""             ,"€€€€€€€€€€€€€€ ",""  	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","19","RFH_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","20","RFH_NATU"   ,"C",1             ,0,"Natureza"    ,"Natureza"    ,"Natureza"    ,"Natureza"                ,"Natureza"                ,"Natureza"                ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","21","RFH_PERAPO" ,"C",16            ,0,"Período Apon","Período Apon","Período Apon","Período de Apontamento"  ,"Período de Apontamento"  ,"Período de Apontamento"  ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","22","RFH_LINHA"  ,"C",254           ,0,"Linha"       ,"Linha"       ,"Linha"       ,"Linha Lida"              ,"Linha Lida"              ,"Linha Lida"              ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","23","RFH_RELSP0" ,"C",3 			   ,0,"Relógio SP0" ,"Relógio SP0" ,"Relógio SP0" ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFH","24","RFH_PIS"    ,"C",12 			   ,0,"P.I.S."      ,"P.I.S."      ,"PIS"      ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        	  ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
EndIf	

If cAtu == "16"	//?-"Atualização do campo PE_MATPROV"
	//Crachas Provisorios - SPE
	aAdd(aSX3Cpos,{"SPE","02","PE_MATPROV" ,"C",10,0,"Provisorio"      ,"Provisional"      ,"Temporary"      ,"Nro. do Cracha Provisorio"                  ,"Nro.Credencial Provision."                  ,"Temporary Badge Number"                  ,"9999999999" ,'NaoVazio() .and. FreeForUse("SPE",xFilial("SPE")+M->PE_MATPROV)'			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"–A","","","","S","A","R","€","","","","","","","","","","S","",""})
EndIf

If cAtu == "17"	//?-"Atualização do campo PW_CPF"
	//Cadastro de Visitantes - SPW
	aAdd(aSX3Cpos, {"SPW","10" ,"PW_CPF"  ,"C"    ,13     ,0       ,"RFC"	  ,"RFC"	,"RFC"	    ,"RFC"    ,"RFC"    ,"RFC"          ,"@!"	  ,'If(Empty(M->PW_CPF),.T.,CHKRFC(PW_CPF))'	 ,"€€€€€€€€€€€€€€ "  ,""		,""		,1		 ,"–A"     ,""		,""        ,""       ,"N"      ,""       ,"R"       ,""        ,""			,""	   ,""	     ,""	   ,""       ,""	,""      ,""      ,"1"	   ,"S"    ,""		  ,""      ,"N","N","N"} )
EndIf

If cAtu == "18"	//?-"Atualização Unificada da Portaria 1.510"

	If cPaisLoc == "BRA"

		//Cabecalho da Tabela de Pre-Leitura - RFB
		aAdd(aSX3Cpos,{"RFB","01","RFB_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!",""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","02","RFB_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial de Origem"        ,"Filial de Origem"        ,"Filial de Origem"        ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","03","RFB_RELOGI" ,"C",3             ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","04","RFB_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","05","RFB_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","06","RFB_DTHRLF" ,"C",10            ,0,"Dt.Hr. Fim"  ,"Dt.Hr. Fim"  ,"Dt.Hr. Fim"  ,"Dt.Hr.Final Leitura"     ,"Dt.Hr.Final Leitura"     ,"Dt.Hr.Final Leitura"     ,""  ,""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","07","RFB_ARQ"    ,"C",60            ,0,"Arquivo"     ,"Arquivo"     ,"Arquivo"     ,"Nome do Arquivo"         ,"Nome do Arquivo"         ,"Nome do Arquivo"         ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","08","RFB_TIPARQ" ,"C",1             ,0,"Tipo Arquivo","Tipo Arquivo","Tipo Arquivo","Tipo do Arquivo"         ,"Tipo do Arquivo"         ,"Tipo do Arquivo"         ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","1=TXT;2=DBF","1=TXT;2=DBF","1=TXT;2=DBF","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","09","RFB_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","10","RFB_ORIGEM" ,"C",1             ,0,"Origem"      ,"Origem"      ,"Origem"      ,"Origem do Processo"      ,"Origem do Processo"      ,"Origem do Processo"      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","1=Leitura;2=Agendamento","1=Leitura;2=Agendamento","1=Leitura;2=Agendamento","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","11","RFB_USUARIO","C",10            ,0,"Usuário"     ,"Usuário"     ,"Usuário"     ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""  ,""             ,"€€€€€€€€€€€€€€ ","__cUserId","",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFB","12","RFB_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})

		//Motivo de Manutencao - RFD
		aAdd(aSX3Cpos,{"RFD","01","RFD_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"     ,"Filial"     ,"Filial"     ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   ,"",1,"€€","","","","N","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","02","RFD_CODIGO" ,"C",2             ,0,"Motivo"     ,"Motivo"     ,"Motivo"     ,"Código do Motivo"        ,"Código do Motivo"        ,"Código do Motivo"        ,"@!",'NaoVazio() .and. ExistChav("RFD") .and. FreeForUse("RFD",xFilial("RFD")+M->RFD_CODIGO)',"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","03","RFD_APLIC"  ,"C",1             ,0,"Aplicação"  ,"Aplicação"  ,"Aplicação"  ,"Aplicação do Motivo"     ,"Aplicação do Motivo"     ,"Aplicação do Motivo"     ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Marcações","1=Marcações","1=Marcações","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","04","RFD_TIPO"   ,"C",1             ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","1=Inclusão;2=Rejeição;3=Rejeção automática;4=Inclusão automática","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","05","RFD_DESC"   ,"C",100           ,0,"Descricao"  ,"Descricao"  ,"Descricao"  ,"Descricao do Motivo"     ,"Descricao do Motivo"     ,"Descricao do Motivo"     ,"@!","NaoVazio()"	 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÿÇ","","","","S","A","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFD","06","RFD_SISTEM" ,"C",1             ,0,"Uso"        ,"Uso"        ,"Uso"        ,"Uso do Motivo"           ,"Uso do Motivo"           ,"Uso do Motivo"           ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   ,"",1,"ÉÇ","","","","S","A","R","","","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","","","","","","S","",""})

		//Pre-Leitura - RFE
		aAdd(aSX3Cpos,{"RFE","01","RFE_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","02","RFE_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Marc."  ,"Fil. Marc."  ,"Fil. Marc."  ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","03","RFE_CRACHA" ,"C",10            ,0,"Crachá"      ,"Crachá"      ,"Crachá"      ,"Numero do Crachá"        ,"Numero do Crachá"        ,"Numero do Crachá"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","04","RFE_DATA"   ,"D",8             ,0,"Data"        ,"Data"        ,"Data"        ,"Data da Marcação"        ,"Data da Marcação"        ,"Data da Marcação"        ,""  ,""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","05","RFE_HORA"   ,"N",5             ,2,"Horário"     ,"Horário"     ,"Horário"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"@E 99.99",""       ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","06","RFE_CC"     ,"C",9             ,0,"Centro Custo","Centro Custo","Centro Custo","Código Centro de Custo"  ,"Código Centro de Custo"  ,"Código Centro de Custo"  ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","07","RFE_RELOGI" ,"C",3             ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","08","RFE_FUNCAO" ,"C",2             ,0,"Função"      ,"Função"      ,"Função"      ,"Função do Relógio"       ,"Função do Relógio"       ,"Função do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","09","RFE_GIRO"   ,"C",1             ,0,"Sentido Giro","Sentido Giro","Sentido Giro","Sentido do Relógio"      ,"Sentido do Relógio"      ,"Sentido do Relógio"      ,"@!",""             ,"€€€€€€€€€€€€€€ ",""		   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","10","RFE_FLAG"   ,"C",1             ,0,"Flag"        ,"Flag"        ,"Flag"        ,"Flag"                    ,"Flag"                    ,"Flag"                    ,"9" ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","11","RFE_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","12","RFE_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","13","RFE_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","14","RFE_DATAAP" ,"D",8             ,0,"Data Apont." ,"Data Apont." ,"Data Apont." ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","15","RFE_EMPORG" ,"C",2             ,0,"Emp. Origem" ,"Emp. Origem" ,"Emp. Origem" ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","16","RFE_FILORG" ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","17","RFE_MATORG" ,"C",6             ,0,"Mat. Origem" ,"Mat. Origem" ,"Mat. Origem" ,"Matrícula Origem"        ,"Matrícula Origem"        ,"Matrícula Origem"        ,"@!",""	     	 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","18","RFE_DHORG"  ,"C",12            ,0,"Data Hora"   ,"Data Hora"   ,"Data Hora"   ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!",""             ,"€€€€€€€€€€€€€€ ",""  	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","19","RFE_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","20","RFE_NATU"   ,"C",1             ,0,"Natureza"    ,"Natureza"    ,"Natureza"    ,"Natureza"                ,"Natureza"                ,"Natureza"                ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","21","RFE_PERAPO" ,"C",16            ,0,"Período Apon","Período Apon","Período Apon","Período de Apontamento"  ,"Período de Apontamento"  ,"Período de Apontamento"  ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","22","RFE_LINHA"  ,"C",254           ,0,"Linha"       ,"Linha"       ,"Linha"       ,"Linha Lida"              ,"Linha Lida"              ,"Linha Lida"              ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","23","RFE_RELSP0" ,"C",3             ,0,"Relógio SP0" ,"Relógio SP0" ,"Relógio SP0" ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"99",""			     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFE","24","RFE_PIS"    ,"C",12            ,0,"P.I.S."      ,"P.I.S."      ,"PIS"      ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})

		//Cabecalho da Tabela de Pre-ACJEF
		aAdd(aSX3Cpos,{"RFF","01","RFF_FILIAL"	,"C",FWGETTAMFILIAL	,0,"Filial"			,"Sucursal"		 ,"Branch"		  ,"Filial"					  ,"Sucursal"				 ,"System Branch"			,"@!"				,""										,"€€€€€€€€€€€€€€€"	,""					,""		,1	,"€€"	,""	,""	,""	,"N"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"033"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","02","RFF_MAT"		,"C",6				,0,"Matricula"		,"Matricula"	 ,"Registration"  ,"Numero da Matricula"	  ,"Nro. de la Matricula"	 ,"Registration Number"		,"999999"			,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","03","RFF_DATA"	,"D",8				,0,"Data"			,"Fecha"		 ,"Date"		  ,"Data do Apontamento"	  ,"Data do Apontamento"	 ,"Data do Apontamento"		,""					,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","04","RFF_PD"		,"C",3				,0,"Cod.Evento"		,"Evento"		 ,"Event Code"	  ,"Código do Evento"		  ,"Codigo del Evento"		 ,"Event Code"				,"@!"				,"ExistCpo('SP9')"						,"€ €€€€€€€€€€€€"	,""					,"SP9"	,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","05","RFF_TIPO"	,"N",1				,0,"Destino"		,"Destino"	 	 ,"Destino"       ,"Destino"			  	  ,"Destino"			 	 ,"Destino"				    ,"9"				,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,"1=Folha de Pagamento;2=Banco de Horas"		,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","06","RFF_QUANTC"	,"N",6				,2,"Qtde.calcul."	,"Ctd. Calcul."	 ,"Qty.Calcul."	  ,"Quant. calcul. sistema"	  ,"Ctd. Calculada Sistema"	 ,"Quantity Calcul.System"	,"@E 999.99"		,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","07","RFF_CC"		,"C",10				,0,"Centro Custo"	,"Centro Costo"	 ,"Cost Center"	  ,"Codigo do Centro de Custo","Codigo de Centro de Costo","Cost Center Code"		,"@!"				,"Vazio() .Or. CTB105CC()"				,"€€€€€€€€€€€€€€ "	,"SRA->RA_CC"		,"CTT"	,1	,"ÆÇ"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"004"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","08","RFF_FLAG"	,"C",1				,0,"Flag"			,"Indicador"	 ,"Flag"		  ,"Flag da Geracao"		  ,"Flag de Generacion"		 ,"Generation Flag"			,"!"				,""										,"€€€€€€€€€€€€€€ "	,'"I"'				,""		,1	,"€"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","09","RFF_PAPONT"	,"C",16				,0,"Periodo Apon."	,"Periodo Apun." ,"Annot.Period"  ,"Periodo de Apontamento"	  ,"Periodo de Apuntamiento" ,"Annotation Period"		,"9999999999999999"	,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","10","RFF_SINAL"	,"C",1				,0,"Sinal."			,"Sinal" 		 ,"Sinal"  		  ,"Sinal"	 				  ,"Sinal" 					 ,"Sinal"					,"!"			    ,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFF","11","RFF_PERCEN" 	,"N",6  			,2,"Adicional"  	,"Adicional"  	 ,"Adicional"     ,"% Adicional"              ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		,"POSITIVO()" 							,"€€€€€€€€€€€€€€ "	,""			 		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,""											 	,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})
		aAdd(aSX3Cpos,{"RFF","12","RFF_TIPOHE"	,"C",1 				,0,"Tipo"       	,"Tipo"       	 ,"Tipo"          ,"Código Tipo de H.Extra"   ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				,""			 							,"€€€€€€€€€€€€€€ "	,""		    		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,"" 											,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})
		
		//Cabecalho da Tabela de Acumulado de Pre-ACJEF
		aAdd(aSX3Cpos,{"RFG","01","RFG_FILIAL"	,"C",FWGETTAMFILIAL	,0,"Filial"			,"Sucursal"		 ,"Branch"		  ,"Filial"					  ,"Sucursal"				 ,"System Branch"			,"@!"				,""										,"€€€€€€€€€€€€€€€"	,""					,""		,1	,"€€"	,""	,""	,""	,"N"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"033"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","02","RFG_MAT"		,"C",6				,0,"Matricula"		,"Matricula"	 ,"Registration"  ,"Numero da Matricula"	  ,"Nro. de la Matricula"	 ,"Registration Number"		,"999999"			,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","03","RFG_DATA"	,"D",8				,0,"Data"			,"Fecha"		 ,"Date"		  ,"Data da Marcação"		  ,"Fecha de la Marcaci¾n"	 ,"Marking Date"			,""					,""										,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","04","RFG_PD"		,"C",3				,0,"Cod.Evento"		,"Evento"		 ,"Event Code"	  ,"Código do Evento"		  ,"Codigo del Evento"		 ,"Event Code"				,"@!"				,"ExistCpo('SP9')"						,"€ €€€€€€€€€€€€"	,""					,"SP9"	,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","05","RFG_TIPO"	,"N",1				,0,"Destino"		,"Destino"	 	 ,"Destino"       ,"Destino"			  	  ,"Destino"			 	 ,"Destino"				    ,"9"				,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,"1=Folha de Pagamento;2=Banco de Horas"		,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","06","RFG_QUANTC"	,"N",6				,2,"Qtde.calcul."	,"Ctd. Calcul."	 ,"Qty.Calcul."	  ,"Quant. calcul. sistema"	  ,"Ctd. Calculada Sistema"	 ,"Quantity Calcul.System"	,"@E 999.99"		,"POSITIVO()"							,"€ €€€€€€€€€€€€"	,""					,""		,1	,"‚€"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","07","RFG_CC"		,"C",10				,0,"Centro Custo"	,"Centro Costo"	 ,"Cost Center"	  ,"Codigo do Centro de Custo","Codigo de Centro de Costo","Cost Center Code"		,"@!"				,"Vazio() .Or. CTB105CC()"				,"€€€€€€€€€€€€€€ "	,"SRA->RA_CC"		,"CTT"	,1	,"ÆÇ"	,""	,""	,""	,"S"	,""		,"R",""	,""	,""												,""							,""							,""	,""	,""	,"004"	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","08","RFG_FLAG"	,"C",1				,0,"Flag"			,"Indicador"	 ,"Flag"		  ,"Flag da Geracao"		  ,"Flag de Generacion"		 ,"Generation Flag"			,"!"				,""										,"€€€€€€€€€€€€€€ "	,'"I"'				,""		,1	,"€"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","09","RFG_PAPONT"	,"C",16				,0,"Periodo Apon."	,"Periodo Apun." ,"Annot.Period"  ,"Periodo de Apontamento"	  ,"Periodo de Apuntamiento" ,"Annotation Period"		,"9999999999999999"	,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","10","RFG_SINAL"	,"C",1				,0,"Sinal."			,"Sinal" 		 ,"Sinal"  		  ,"Sinal"	 				  ,"Sinal" 					 ,"Sinal"					,"!"			    ,""										,"€€€€€€€€€€€€€€ "	,""   	   			,""		,1	,"ÉÇ"	,""	,""	,""	,"S"	,"V"	,"R",""	,""	,""												,""							,""							,""	,""	,""	,""	,""	,"S"	,""	,""	})
		aAdd(aSX3Cpos,{"RFG","11","RFG_PERCEN" 	,"N",6  			,2,"Adicional"  	,"Adicional"  	 ,"Adicional"     ,"% Adicional"              ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		,"POSITIVO()" 							,"€€€€€€€€€€€€€€ "	,""			 		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,""											 	,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})
		aAdd(aSX3Cpos,{"RFG","12","RFG_TIPOHE"	,"C",1 				,0,"Tipo"       	,"Tipo"       	 ,"Tipo"          ,"Código Tipo de H.Extra"   ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				,""			 							,"€€€€€€€€€€€€€€ "	,""		    		,""		,1	,"ÉÇ"	,"" ,"" ,""	,"N"	,"V"	,"R","" ,"" ,"" 											,""							,""							,""	,"" ,"" ,"" ,"" ,"S"	,"" ,"" ,"N","N","N"})
		
		//Acumulado Pre-Leitura - RFH
		aAdd(aSX3Cpos,{"RFH","01","RFH_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!" ,""			 ,"€€€€€€€€€€€€€€€",""   	   ,"",1,"€€","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","02","RFH_ORIG"   ,"C",FWGETTAMFILIAL,0,"Fil. Marc."  ,"Fil. Marc."  ,"Fil. Marc."  ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"Filial Org. da Marcação" ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","03","RFH_CRACHA" ,"C",10            ,0,"Crachá"      ,"Crachá"      ,"Crachá"      ,"Numero do Crachá"        ,"Numero do Crachá"        ,"Numero do Crachá"        ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","04","RFH_DATA"   ,"D",8             ,0,"Data"        ,"Data"        ,"Data"        ,"Data da Marcação"        ,"Data da Marcação"        ,"Data da Marcação"        ,""  ,""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","05","RFH_HORA"   ,"N",5             ,2,"Horário"     ,"Horário"     ,"Horário"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"Horário da Marcação"     ,"@E 99.99",""       ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","06","RFH_CC"     ,"C",9             ,0,"Centro Custo","Centro Custo","Centro Custo","Código Centro de Custo"  ,"Código Centro de Custo"  ,"Código Centro de Custo"  ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","07","RFH_RELOGI" ,"C",3 			   ,0,"No.Relógio"  ,"No.Relógio"  ,"No.Relógio"  ,"Número do Relógio"       ,"Número do Relógio"       ,"Número do Relógio"       ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","08","RFH_FUNCAO" ,"C",2             ,0,"Função"      ,"Função"      ,"Função"      ,"Função do Relógio"       ,"Função do Relógio"       ,"Função do Relógio"       ,"99",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","09","RFH_GIRO"   ,"C",1             ,0,"Sentido Giro","Sentido Giro","Sentido Giro","Sentido do Relógio"      ,"Sentido do Relógio"      ,"Sentido do Relógio"      ,"@!",""             ,"€€€€€€€€€€€€€€ ",""		   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","10","RFH_FLAG"   ,"C",1             ,0,"Flag"        ,"Flag"        ,"Flag"        ,"Flag"                    ,"Flag"                    ,"Flag"                    ,"9" ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","11","RFH_NUMREP" ,"C",17            ,0,"Numero REP"  ,"Numero REP"  ,"Numero REP"  ,"Numero REP"              ,"Numero REP"              ,"Numero REP"              ,"99999999999999999","","€€€€€€€€€€€€€€ ",""       ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","12","RFH_DTHRLI" ,"C",10            ,0,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr.Ini."  ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,"Dt.Hr Inicial Leitura"   ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","13","RFH_DTHRG"  ,"C",10            ,0,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Arq"   ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,"Dt.Hr.Geração Arq."      ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","14","RFH_DATAAP" ,"D",8             ,0,"Data Apont." ,"Data Apont." ,"Data Apont." ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","15","RFH_EMPORG" ,"C",2             ,0,"Emp. Origem" ,"Emp. Origem" ,"Emp. Origem" ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","16","RFH_FILORG" ,"C",FWGETTAMFILIAL,0,"Fil. Origem" ,"Fil. Origem" ,"Fil. Origem" ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!",""		     ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","17","RFH_MATORG" ,"C",6             ,0,"Mat. Origem" ,"Mat. Origem" ,"Mat. Origem" ,"Matrícula Origem"        ,"Matrícula Origem"        ,"Matrícula Origem"        ,"@!",""	     	 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","18","RFH_DHORG"  ,"C",12            ,0,"Data Hora"   ,"Data Hora"   ,"Data Hora"   ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!",""             ,"€€€€€€€€€€€€€€ ",""  	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","19","RFH_IDORG"  ,"C",9             ,0,"ID. Org"     ,"ID. Org"     ,"ID. Org"     ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","20","RFH_NATU"   ,"C",1             ,0,"Natureza"    ,"Natureza"    ,"Natureza"    ,"Natureza"                ,"Natureza"                ,"Natureza"                ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","21","RFH_PERAPO" ,"C",16            ,0,"Período Apon","Período Apon","Período Apon","Período de Apontamento"  ,"Período de Apontamento"  ,"Período de Apontamento"  ,""  ,""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","22","RFH_LINHA"  ,"C",254           ,0,"Linha"       ,"Linha"       ,"Linha"       ,"Linha Lida"              ,"Linha Lida"              ,"Linha Lida"              ,"@!",""			 ,"€€€€€€€€€€€€€€ ",""         ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","23","RFH_RELSP0" ,"C",3 			   ,0,"Relógio SP0" ,"Relógio SP0" ,"Relógio SP0" ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"Número do Relógio SP0"   ,"999",""			 ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"RFH","24","RFH_PIS"    ,"C",12 			   ,0,"P.I.S."      ,"P.I.S."      ,"PIS"      ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        	  ,"@!",""	         ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"ÿÇ","","","","S","V","R","","","","","","","","","","","S","",""})

		//Relogios - SP0
		aAdd(aSX3Cpos,{"SP0","02","P0_RELOGIO" ,"C",3             ,0,"Relogio"      ,"Reloj"      ,"Clock"      ,"Numero do Relogio"        ,"Numero del Reloj","Clock Number","@!",'NaoVazio() .And. ExistChav("SP0") .and. FreeForUse("SP0",xFilial("SP0")+M->P0_RELOGIO)' ,"€€€€€€€€€€€€€€","" ,"",1,"‘€","",	"","","S","","","",	"",	"",	"",	"","","","","",	"0","S","","#P0_RELOGIO<>'  '"})
		aAdd(aSX3Cpos,{"SP0","42","P0_REP"     ,"C",17            ,0,"REP" ,"REP" ,"REP" ,"Registrador Eletrônico de Ponto","Registrador Eletrônico de Ponto","Registrador Eletrônico de Ponto","99999999999999999","P0RepVld()","€€€€€€€€€€€€€€ ",""  	      ,"",1,"Æ+","","","","S","A","R","","","","","","","","","","0","S","",""})
		aAdd(aSX3Cpos,{"SP0","43","P0_INC"     ,"C",1  			   ,0,"Incremental","Incremental","Incremental","Arquivo Incremental","Arquivo Incremental","Incremental",""				  ,"","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","0","S","",""})
		aAdd(aSX3Cpos,{"SP0","44","P0_NOVO"    ,"C",1             ,0,"Novo Rel."      ,"Novo Rel."   ,"Novo Rel."      ,"Novo Relogio"        ,"Novo Relogio","Novo Relogio","",'' ,"€€€€€€€€€€€€€€€","" ,"",1,"şA","",	"","U","N","A","R","",	"",	"",	"",	"","","","","",	"0","S","",""})
		
		//Refeicoes - SP1
		aAdd(aSX3Cpos,{'SP1','02','P1_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','PN250VREL()', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'N','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )

		//Tipo de Hora Extra - SP4
		aAdd(aSX3Cpos,{"SP4","07","P4_CODNAUT","C",3,0,"Cod.Nao Aut.","Ev.No Autor.","Non Auth.Cd.","Código do Evento Não Aut.","Cod. de Evento No Autoriz","Code of Non Author.Occurr","999","NaoVazio() .and. ExistCpo('SP9') .and. P4EventVld()","€€€€€€€€€€€€€€ ","","SP9",1,"•€","","","","S","","","","","","","","","","","","","S","","#P4_CODNAUT<>'   '"})
		aAdd(aSX3Cpos,{"SP4","08","P4_CODAUT" ,"C",3,0,"Cod.Autoriz.","Autorizacion","Author.Code" ,"Código do Evento Autoriz.","Cod. de Evento Autorizado","Authorized Event Code"    ,"999","NaoVazio() .and. ExistCpo('SP9') .and. P4EventVld()","€€€€€€€€€€€€€€ ","","SP9",1,"•€","","","","S","","","","","","","","","","","","","S","","#P4_CODAUT <>'   '"})

		//Movimento Refeitorio - SP5
		aAdd(aSX3Cpos,{'SP5','16','P5_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','Vazio() .or. ExistCpo("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )
		
		//Marcacoes - SP8
		aAdd(aSX3Cpos,{'SP8','10','P8_RELOGIO',	'C' ,3               ,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )
		aAdd(aSX3Cpos,{"SP8","22","P8_DATAAPO" ,"D",8  				 ,0,"Data Apont."   ,"Data Apont."   ,"Data Apont."   ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""				    ,""			   ,"€€€€€€€€€€€€€€ ","P8DataApoInit()"	  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","23","P8_SEMANA"  ,"C",2  				 ,0,"Sequencia"     ,"Sequencia"     ,"Sequencia"     ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				    ,""			   ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","24","P8_NUMREP"  ,"C",17 				 ,0,"Número REP"  	,"Número REP"    ,"Número REP"    ,"Número REP"              ,"Número REP"              ,"Número REP"              ,"99999999999999999","P8VNumRep()" ,"€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","25","P8_TPMCREP" ,"C",1  				 ,0,"Tp.Marc.REP"	,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"@!"               ,"" 			   ,"€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","26","P8_TIPOREG" ,"C",1  				 ,0,"Tipo Reg."  	,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Registro."          ,"Tipo Registro."          ,"Tipo Registro."          ,"@!"               ,""            ,"€€€€€€€€€€€€€€ ","'I'"		  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","27","P8_MOTIVRG" ,"C",100				 ,0,"Motivo Reg."	,"Motivo Reg."   ,"Motivo Reg."   ,"Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"P8VMotivRg()","€€€€€€€€€€€€€€ ",""		  ,"",1,"ÉÇ","","","","S","A","R","","","","","","","P8WMotivRg()","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","28","P8_EMPORG"  ,"C",2  				 ,0,"Empresa Orig." ,"Empresa Orig." ,"Empresa Orig." ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!"               ,"" 		   ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","29","P8_FILORG"  ,"C",FWGETTAMFILIAL  ,0,"Filial Orig."  ,"Filial Orig."  ,"Filial Orig."  ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!"               ,"" 		       ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","30","P8_MATORG"  ,"C",6  				 ,0,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Origem"             ,"Mat. Origem"             ,"Mat. Origem"             ,"@!"               ,""            ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","31","P8_DHORG"   ,"C",12 				 ,0,"Data Hora"     ,"Data Hora"     ,"Data Hora"     ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!"               ,""            ,"€€€€€€€€€€€€€€€",""  		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","32","P8_IDORG"   ,"C",9 				 ,0,"ID. Org"       ,"ID. Org"       ,"ID. Org"       ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!"               ,""			   ,"€€€€€€€€€€€€€€€",""		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","33","P8_DATAALT" ,"D",8  				 ,0,"Dt.Log"     	,"Dt.Log"        ,"Dt.Log"        ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""                 ,"" 			   ,"€€€€€€€€€€€€€€ ",""  		  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","34","P8_HORAALT" ,"C",6  				 ,0,"Hora Log"   	,"Hora Log"      ,"Hora Log"      ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""                 ,""			   ,"€€€€€€€€€€€€€€ ",""  		  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SP8","35","P8_USUARIO" ,"C",10 				 ,0,"Usuário Log"	,"Usuário Log"   ,"Usuário Log"   ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""                 ,""			   ,"€€€€€€€€€€€€€€ ","__cUserId" ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})

		//Eventos - SP9
		aAdd(aSX3Cpos,{"SP9","19","P9_CLASEV"  ,"C",2  ,0,"Classific.","Classific.","Classific.","Classificação do Evento","Classificação do Evento","Classificação do Evento",""				  ,""			,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","01=Hora Extra;02=Falta;03=Atraso;04=Saída no Expediente;05=Saída Antecipada;ZZ=Outros","","","","","1","S","",""})

		//Regras de Apontamento - SPA
		aAdd(aSX3Cpos,{"SPA","60","PA_ASSIN"   ,"C",2             ,0,"Pré-assin." ,"Pré-assin." ,"Pré-assin." ,"Intervalo Pré-assinalado","Intervalo Pré-assinalado","Intervalo Pré-assinalado","@!","","€€€€€€€€€€€€€€ ",""  	      ,"",1,"Æ+","","","","S","A","R","","","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","I1=Primeiro Intervalo;I2=Segundo Intervalo;I3=Terceiro Intervalo","","","","","4","S","",""})
		aAdd(aSX3Cpos,{"SPA","61","PA_NORMFOL","C",1 ,0," Hr.Norm.Fol","Hr.Norm.Fol","Hr.Norm.Fol","Envia Hrs. Normais Folha","Envia Hrs. Normais Folha","Envia Hrs. Normais Folha","@!","","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÿÇ","","","","S","A","R","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","0","S","",""})

		//Apontamentos - SPC
		aAdd(aSX3Cpos,{"SPC","21","PC_TURNO"   ,"C",3  ,0,"Turno"      ,"Turno"      ,"Turno"      ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","22","PC_SEMANA"  ,"C",2  ,0,"Sequencia"  ,"Sequencia"  ,"Sequencia"  ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","23","PC_PERCENT" ,"N",6  ,2,"Adicional"  ,"Adicional"  ,"Adicional"  ,"% Adicional"             ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","24","PC_TIPOHE"  ,"C",1 ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				  ,""			 ,"€€€€€€€€€€€€€€ ",""		      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","25","PC_DATAALT" ,"D",8  ,0,"Dt.Log"     ,"Dt.Log"     ,"Dt.Log"     ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","26","PC_HORAALT" ,"C",6  ,0,"Hora Log"   ,"Hora Log"   ,"Hora Log"   ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPC","27","PC_USUARIO" ,"C",10 ,0,"Usuário Log","Usuário Log","Usuário Log","USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""				  ,""			 ,"€€€€€€€€€€€€€€ ","__cUserId"   ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		//aAdd(aSX3Cpos,{"SPC","24","PC_MOTIVRG" ,"C",100,0,"Motivo Reg.","Motivo Reg.","Motivo Reg.","Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"PCVMOTIVRG()","€€€€€€€€€€€€€€ ","PCWMOTIVRG()" ,"",1,"ÉÇ","","","","S","","A","","","","","","","","","","","S","",""})

		//Acumulado de marcacoes - SPG
		aAdd(aSX3Cpos,{'SPG','10','PG_RELOGIO',	'C' ,3               ,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'N','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )
		aAdd(aSX3Cpos,{"SPG","22","PG_DATAAPO" ,"D",8  				 ,0,"Data Apont."   ,"Data Apont."   ,"Data Apont."   ,"Data de Apontamento"     ,"Data de Apontamento"     ,"Data de Apontamento"     ,""				    ,""			 ,"€€€€€€€€€€€€€€ ","PGDataApoInit()"	,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","23","PG_SEMANA"  ,"C",2  				 ,0,"Sequencia"     ,"Sequencia"     ,"Sequencia"     ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				    ,""		     ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","24","PG_NUMREP"  ,"C",17 				 ,0,"Número REP"    ,"Número REP"    ,"Número REP"    ,"Número REP"              ,"Número REP"              ,"Número REP"              ,"99999999999999999",""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","25","PG_TPMCREP" ,"C",1  				 ,0,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tp.Marc.REP"   ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"Tipo Marcacao do REP"    ,"@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","26","PG_TIPOREG" ,"C",1  				 ,0,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Reg."     ,"Tipo Registro."          ,"Tipo Registro."          ,"Tipo Registro."          ,"@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","27","PG_MOTIVRG" ,"C",100				 ,0,"Motivo Reg."   ,"Motivo Reg."   ,"Motivo Reg."   ,"Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","S","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","28","PG_EMPORG"  ,"C",2  				 ,0,"Empresa Orig." ,"Empresa Orig." ,"Empresa Orig." ,"Empresa Origem"          ,"Empresa Origem"          ,"Empresa Origem"          ,"@!"               ,"" 		 ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","29","PG_FILORG"  ,"C",FWGETTAMFILIAL  ,0,"Filial Orig."  ,"Filial Orig."  ,"Filial Orig."  ,"Filial Origem"           ,"Filial Origem"           ,"Filial Origem"           ,"@!"               ,"" 		     ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","30","PG_MATORG"  ,"C",6  				 ,0,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Orig."    ,"Mat. Origem"             ,"Mat. Origem"             ,"Mat. Origem"             ,"@!"               ,""          ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","31","PG_DHORG"   ,"C",12 				 ,0,"Data Hora"     ,"Data Hora"     ,"Data Hora"     ,"Data Hora Origem"        ,"Data Hora Origem"        ,"Data Hora Origem"        ,"@!"               ,""          ,"€€€€€€€€€€€€€€€",""  		  ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","32","PG_IDORG"   ,"C",9 				 ,0,"ID. Org"       ,"ID. Org"       ,"ID. Org"       ,"ID. Org"                 ,"ID. Org"                 ,"ID. Org"                 ,"@!"               ,""			 ,"€€€€€€€€€€€€€€€",""		      ,"",1,"ÇÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","33","PG_DATAALT" ,"D",8  				 ,0,"Dt.Log"        ,"Dt.Log"        ,"Dt.Log"        ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				    ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","34","PG_HORAALT" ,"C",6  				 ,0,"Hora Log"      ,"Hora Log"      ,"Hora Log"      ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				    ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPG","35","PG_USUARIO" ,"C",10 				 ,0,"Usuário Log"   ,"Usuário Log"   ,"Usuário Log"   ,"USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""                 ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		
		//Acumulado de apontamentos - SPH
		aAdd(aSX3Cpos,{"SPH","21","PH_TURNO"   ,"C",3  ,0,"Turno"      ,"Turno"      ,"Turno"      ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,"Turno de Trabalho"       ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","22","PH_SEMANA"  ,"C",2  ,0,"Sequencia"  ,"Sequencia"  ,"Sequencia"  ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,"Sequencia de Turno"      ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","23","PH_PERCENT" ,"N",6  ,2,"Adicional"  ,"Adicional"  ,"Adicional"  ,"% Adicional"             ,"% Adicional"             ,"% Adicional"             ,"@E 999.99"		  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","24","PH_TIPOHE"  ,"C",1  ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"Código Tipo de H.Extra"  ,"@!"				  ,""			 ,"€€€€€€€€€€€€€€ ",""		      ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","25","PH_DATAALT" ,"D",8  ,0,"Dt.Log"     ,"Dt.Log"     ,"Dt.Log"     ,"Data Log"                ,"Data Log"                ,"Data Log"                ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","26","PH_HORAALT" ,"C",6  ,0,"Hora Log"   ,"Hora Log"   ,"Hora Log"   ,"Hora do Log"             ,"Hora do Log"             ,"Hora do Log"             ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		aAdd(aSX3Cpos,{"SPH","27","PH_USUARIO" ,"C",10 ,0,"Usuário Log","Usuário Log","Usuário Log","USUARIO"                 ,"USUARIO"                 ,"USUARIO"                 ,""				  ,""			 ,"€€€€€€€€€€€€€€ ",""			  ,"",1,"ÉÇ","","","","N","V","R","","","","","","","","","","","S","",""})
		//aAdd(aSX3Cpos,{"SPH","24","PH_MOTIVRG" ,"C",100,0,"Motivo Reg.","Motivo Reg.","Motivo Reg.","Mot.Modificação Registro","Mot.Modificação Registro","Mot.Modificação Registro","@!"               ,"","€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","A","","","","","","","","","","","S","",""})

		//Eventos - SPJ
		aAdd(aSX3Cpos,{"SPJ","35","PJ_INTSREP"  ,"C",2  ,0,"Interv.SREP","Interv.SREP","Interv.SREP","Intervalo para ACJEF","Intervalo para ACJEF","Intervalo para ACJEF",""				  ,"","€€€€€€€€€€€€€€ ",""  	      ,"",1,"ÉÇ","","","","S","A","R","","","#PonRetOpcBox(07)","#PonRetOpcBox(07)","#PonRetOpcBox(07)","","","","","1","S","",""})

		//Historico Movimento Refeitorio - SPN
		aAdd(aSX3Cpos,{'SPN','16','PN_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','Vazio() .or. ExistCpo("SP0")', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )
		
		//Acessos Visitantes - SPZ
		aAdd(aSX3Cpos,{'SPZ','07','PZ_RELOGIO',	'C',3,0,'Relogio','Reloj','Clock','Relogio','Reloj','Clock','','EXISTCPO("SP0",M->PZ_RELOGIO)', "€€€€€€€€€€€€€€ ",	'',	'SP0',	1,	"–A",'',	'',	'',	'S','',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'S'	} )
		
		//Funcionarios - SRA
		aAdd(aSX3Cpos,{"SRA","07","RA_PIS" ,"C",12 ,0,"P.I.S." ,"P.I.S." ,"PIS" ,"PIS do Funcionario"        ,"PIS del Empleado"        ,"Employee PIS"        ,"99999999999",'If(Empty(M->RA_PIS),.T.,ChkPIS(M->RA_PIS)) .AND. FHIST()'  ,"€€€€€€€€€€€€€€ ",""   	   ,"",1,"–A","","","","S","","","","","","","","","","","","3","S","",""})
	

	    //             "ARQ","ORD","CAMPO,	"TIPO","TAM","DEC","TITULO",   "TITSPA",      "TITENG"      	,"DESCRIC"           	  ,"DESCSPA"                   ,"DESCENG"              ,"PICTURE"	,"VALID"                                                                                           ,"USADO"		  ,"RELACAO"                                               	,"F3","NIVEL","RESERV","CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                                       ,"CBOXSPA"                                                                                                            ,"CBOXENG"                                                                                     						  ,"PICTVAR","WHEN","INIBRW"                                ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	    aAdd(aSX3Cpos,{"CTT","61","CTT_RHEXP","C" ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"RCE","71","RCE_RHEXP","C" ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SP2","64","P2_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SP3","08","P3_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SPA","62","PA_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SPE","64","PE_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SPF","10","PF_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SPJ","36","PJ_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SR6","40","R6_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SR8","29","R8_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SRA","G6","RA_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SRG","27","RG_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SRJ","14","RJ_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	    aAdd(aSX3Cpos,{"SRH","32","RH_RHEXP","C"  ,6    ,0,"Contr.Exp.RH" ,"Contr.Exp.RH" ,"HR Exp Ctrl" ,"Controle de Exportacao RH" ,"Control Exportacion RRHH"  ,"HR Export Control"  ,""           ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                          ,""      ,1,"„€","","" ,"" ,"","","","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
	
		CMPUpdField("SX3",2,"P0_TIPOARQ","X3_VALID"   , 'Pertence("DxTxR")') //Alteracao do pertence("DxT")
	EndIf

Endif

If cAtu == "20"	//?-"Atualização Divisao de Apontamentos"
	//RFK - Apontamentos Informados / Divisão de Apontamentos

	aAdd(aSX3Cpos,{"RFK","01","RFK_FILIAL","C",FWGETTAMFILIAL,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"			,"Sucursal del Sistema"			,"Branch of the System"		,"@!"			,""				,"€€€€€€€€€€€€€€€",""				,""	  ,1,"şÀ","","","","N","V","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","02","RFK_MAT"   ,"C",06			  ,0,"Matricula"   ,"Matricula"   ,"Registration","Matricula"					,"Matricula"					,"Matricula"				,"999999"		,""				,"€€€€€€€€€€€€€€ ","SRA->RA_MAT"	,""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","03","RFK_DATA"  ,"D",08			  ,0,"Data"        ,"Fecha"       ,"Date"        ,"Data do Apontamento"			,"Fecha del Apunte"				,"Annotation Date"			,""				,""				,"€€€€€€€€€€€€€€ ","RFKDATAINIT()"	,""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","04","RFK_PD"    ,"C",03			  ,0,"Evento"      ,"Evento"      ,"Event"       ,"Código do Evento"			,"Codigo del Evento"			,"Event Code"				,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKPDINIT()"	,""	  ,1,"şÀ","","","","N","A","R","","EXISTCPO('SP9')"                   	,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","05","RFK_PROCES","C",05			  ,0,"Processo"    ,"Proceso"     ,"Process"     ,"Codigo Processo"				,"Codigo Proceso"				,"Process Code"				,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKPROCESINIT()",""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","06","RFK_PERIOD","C",06			  ,0,"Periodo"     ,"Periodo"     ,"Period"      ,"Codigo Periodo"				,"Codigo Periodo"				,"Period Code"				,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKPERIODINIT()",""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","07","RFK_ROTEIR","C",03			  ,0,"Roteiro"     ,"Procedimient","Procedure"   ,"Roteiro Calculo"				,"Proced. Calculo"				,"Calculation Procedure"	,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKROTEIRINIT()",""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","08","RFK_NUMPAG","C",02			  ,0,"Num. Pagto"  ,"Nº Pago"   ,"Paym. Number","Numero Pagamento"			,"Numero Pago"					,"Payment Number"			,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKNUMPAGINIT()",""	  ,1,"şÀ","","","","N","A","R","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","09","RFK_PDI"   ,"C",03			  ,0,"Evento Inf." ,"Evento Inf." ,"Event Infor.","Evento Informado"			,"Evento Informado"				,"Event Informed"			,"@!"			,"NaoVazio()"	,"€€€€€€€€€€€€€€ ",""				,"SP9",1,"şÀ","","","","N","A","R","","ExistCpo('SP9') .and. RFKPDIWhen()"	,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","10","RFK_DESC"  ,"C",20			  ,0,"Descricao"   ,"Descripcion" ,"Descricao"   ,"Descrição do Evento"			,"Descripcion del Evento"		,"Description of Event"		,""				,""				,"€€€€€€€€€€€€€€ ","RFKDESCPDINIT()",""	  ,1,"şÀ","","","","N","V","V","",""									,"","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"RFK","11","RFK_HRSINF","N",06			  ,2,"Hrs. Inf."   ,"Hrs. Inf."   ,"Hrs. Inf."   ,"Horas Informadas"			,"Horas Informada"				,"Time Informed"			,"@E 999.99"	,""				,"€€€€€€€€€€€€€€ ",""				,""	  ,1,"şÀ","","","","N","A","R","","POSITIVO()"                         ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","12","RFK_HRINI" ,"N",06			  ,2,"Hora Inicial","Hora Inicial","Hora Inicial","Hora Inicial"				,"Hora Inicial"					,"Time Begin"				,"@E 999.99"	,"NaoVazio()"	,"€€€€€€€€€€€€€€ ",""				,""	  ,1,"şÀ","","","","N","A","R","","POSITIVO() .and. RFKHRWHEN()"       ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","13","RFK_HRFIM" ,"N",06			  ,2,"Hora Final"  ,"Hora Final"  ,"Hora Final"  ,"Hora Final"					,"Hora Final"					,"Time Finish"				,"@E 999.99"	,"NaoVazio()"	,"€€€€€€€€€€€€€€ ",""				,""	  ,1,"şÀ","","","","N","A","R","","POSITIVO() .and. RFKHRWHEN()"       ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","14","RFK_CC"	   ,"C",09			  ,0,"Centro Custo","Centro Costo","Cost Center" ,"Codigo do Centro de Custo"	,"Codigo de Centro de Costo"	,"Cost Center Code"			,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKCCINIT()"	,"CTT",1,"şÀ","","","","N","A","R","","Vazio() .Or. CTB105CC()"            ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","15","RFK_DEPTO" ,"C",09			  ,0,"Cod. Depto"  ,"Cod. Depto"  ,"Dep. Code"   ,"Codigo Departamento"			,"Codigo Departamento"			,"Department Code"			,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKDEPTOINIT()"	,"SQB",1,"şÀ","","","","N","A","R","","EXISTCPO('SQB')"                    ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","16","RFK_POSTO" ,"C",09			  ,0,"Cod. Posto"  ,"Cod. Puesto" ,"Pos. Code"   ,"Codigo do Posto"				,"Codigo del Puesto"			,"Position Code"			,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKPOSTOINIT()"	,"RCL",1,"şÀ","","","","N","A","R","","EXISTCPO('RCL')"                    ,"","","","","","","","","S","",""})                                                                                            
	aAdd(aSX3Cpos,{"RFK","17","RFK_CODFUN","C",05			  ,0,"Cod. Func."  ,"Cod.Funcion" ,"Role Code"   ,"Codigo da Função"			,"Codigo de la Funcion"			,"Role Code"				,"@!"			,""				,"€€€€€€€€€€€€€€ ","RFKCODFUNINIT()","SRJ",1,"şÀ","","","","N","A","R","","EXISTCPO('SRJ')"                    ,"","","","","","","","","S","",""})
	
	AjustHlp("20")
EndIf

If cAtu == "22"	//?-"Importação de eventos do ponto para rescisão"
	//SPB - Resultados do Período

	aAdd(aSX3Cpos,{"SPB","26","PB_INTEGRA","C",1,0,"Integrado"      ,"Integrado"    ,"Integrado"      ,"Integrado"			,"Integrado"						,"Integrado"		,"@!"			,""									,"€€€€€€€€€€€€€€€","0"				,""	  ,1,"şÀ","","","","N","V","R","",""									,"","","","","","","","","S","",""})
	
	AjustHlp("22")
EndIf

If cAtu == "28"
	aAdd(aSX3Cpos,{"SP0","44","P0_NOVO" ,"C", 1 ,0,"Novo Rel."      ,"Novo Rel."   ,"Novo Rel."      ,"Novo Relogio"        ,"Novo Relogio","Novo Relogio","9","Pertence('12')" ,"€€€€€€€€€€€€€€ ","" ,"",1,"Æ+","",	"","","N","A","R","","","1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao","","","","",	"1","S","",""})
Endif

If cAtu == "29" //Criação do campo PA_TOLHRNR
	aAdd(aSX3Cpos,{"SPA","63","PA_TOLHRNR","N",06,2,"Tol.Hr.NReal","Tol.Hr.NReal","Tol.Hr.NReal","Tol. Hr. Nao Realizada","Tol. Hr. Nao Realizada"	,"Tol. Hr. Nao Realizada"	,"@E 999.99"	,"CposInitWhen() .AND. POSITIVO()","€€€€€€€€€€€€€€ ","","",1,"şÀ","","","","N","A","R","","","","","","","","","","2","S","","#PA_TOLHRNR >= 0"})
	AjustHlp("29")
EndIf	

If cAtu == "30" //Atualização da integração com GPE
	aAdd(aSX3Cpos,{"SRK","39","RK_TIPO","C",01,0,"Origem","Origen","Origin","Origem da Verba","Origen del Concepto"	,"Allowance Origin"	,"@!"	,"","€€€€€€€€€€€€€€ ","","",1,"şÀ","","","","N","V","R","","","","","","","","","","","S","",""})
	aAdd(aSX3Cpos,{"SRK","40","RK_HORAS","N",06,2,"Horas Lanc.","Horas Reg.","Hours Entere","Numero de Horas Lancadas","Nº de Horas Registradas"	,"No.of Hours Entered"	,"@E 999.99"	,"POSITIVO()","€€€€€€€€€€€€€€ ","","",1,"şÀ","","","","N","A","R","","","","","","","","","","","S","",""})
	AjustHlp("30")
EndIf

If cAtu == "33"
	CMPUpdField("SX3",2,"PA_ASSIN","X3_TAMANHO"   , 9) //Atualização do campo PA_ASSIN
	CMPUpdField("SX3",2,"PA_ASSIN","X3_CBOX"      , '') 
	CMPUpdField("SX3",2,"PA_ASSIN","X3_CBOXSPA"   , '') 
	CMPUpdField("SX3",2,"PA_ASSIN","X3_CBOXENG"   , '') 
	CMPUpdField("SX3",2,"PA_ASSIN","X3_WHEN"      , 'SpaWhen()')
	CMPUpdField("SX3",2,"PA_ASSIN","X3_DESCRIC"   , 'Intervalo(s) Pre-assin.')
	CMPUpdField("SX3",2,"PA_ASSIN","X3_DESCSPA"   , 'Intervalo(s) Pre-assin.')
	CMPUpdField("SX3",2,"PA_ASSIN","X3_DESCENG"   , 'Intervalo(s) Pre-assin.')
	AjustHlp("33") 
Endif          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX5Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX6Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu $ "03.04"	//?-"Ajusta campos para a Portaria 1510/2009"##04-"Magneticos SREP" 
	If cPaisLoc == "BRA"
					Aadd(aSX6Cpos,{xFilial("SX6"),"MV_DEDABBH","C"			,"As horas abonadas de um evento que vai para o ban-"	,"Las horas abonadas de un evento que van al"			,"Hours granted as bonus of an event meant for"			,"co de horas serao deduzidas das horas apontadas."		,"banco de horas se deduciran de las horas apuntadas"	,"overtime credit control will be deducted from"		,"S - deduz (padrao), N - nao deduz."					,"S - deduce (estandar), N - no deduce."				,"hours annotated. S-deduct(default), N-dont deduct."	,"S"				,"S"			,"S"			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo 
					Aadd(aSX6Cpos,{xFilial("SX6"),"MV_FOLVBH","C"			,"Quando os destinos das horas apontadas e abonadas"	,"Cuando los destinos de horas apuntadas y abonadas"	,"If targets of hours annotated and granted as bonus"	,"forem distintos, as horas abonadas serao deduzidas"	,"fueran distintas, las horas abonadas se deduciran"	,"are different,the bonus hours will be deducted frm"	,"das apontadas. 'S' (padrao),deduz. 'N', não deduz."	,"de las apuntadas.'S',deduce(estand).'N', no deduce"	,"the annotated.'S',deduct(default).'N',dont deduct."	,"S"				,"S"			,"S"			,"S"	   		,"S"	   	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo 
	Endif
Endif
	
If cAtu $ "07"
	Aadd(aSX6Cpos,{xFilial("SX6"), "MV_SUBABAP", "C", "Gerar Hrs de Abono no Evento Relacionado subtrain-", "Gener.hrs de abono en evento relacionado sustrayen", "Generate Allowance Hrs on Associated Event sub-", "do-as das Horas Calculadas quando Motivo Nao Abona", "dolas de las horas calculadas cdo motivo no abona", "tracting them from the Calculated Hrs when Reason", "Horas e possui Evento. S=Sim ; N=Nao", "horas y tiene Evento. S=Si ; N=No", "Non Allowance has Event. Y=Yes; N=No", "S"				,"S"			,"S"			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
Endif

If cAtu $ "08"	//?-"Integração SIGAPON x TSREP" 
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSREP','L','Habilita a integração do SIGAPON com o TSREP.',	'Habilita a integração do SIGAPON com o TSREP.',	'Habilita a integração do SIGAPON com o TSREP.', '', '', '', '', '', '', '.F.', '.F.', '.F.', 'S', 'S',"__lAtualiza" } )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSASERV','C','Endereco do Webservice de integracao com TSREP.',	'Endereco do Webservice de integracao com TSREP.',	'Endereco do Webservice de integracao com TSREP.', '', '', '', '', '', '', '', '', '', 'S', 'S',"__lAtualiza" } )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSAMAIL','C','Endereco de email para recebimento de mensagens de log do TSREP.',	'Endereco de email para recebimento de mensagens de log do TSREP.',	'Endereco de email para recebimento de mensagens de log do TSREP.', '', '', '', '', '', '', '', '', '', 'S', 'S',"__lAtualiza" } )
Endif	

If cAtu $ "18"	//?-"Atualização Unificada Portaria 1.510"
	If cPaisLoc == "BRA"
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_DEDABBH","C"	,"As horas abonadas de um evento que vai para o ban-"	,"Las horas abonadas de un evento que van al"			,"Hours granted as bonus of an event meant for"			,"co de horas serao deduzidas das horas apontadas."		,"banco de horas se deduciran de las horas apuntadas"	,"overtime credit control will be deducted from"		,"S - deduz (padrao), N - nao deduz."					,"S - deduce (estandar), N - no deduce."				,"hours annotated. S-deduct(default), N-dont deduct."	,"S"				,"S"			,"S"			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_FOLVBH" ,"C"	,"Quando os destinos das horas apontadas e abonadas"	,"Cuando los destinos de horas apuntadas y abonadas"	,"If targets of hours annotated and granted as bonus"	,"forem distintos, as horas abonadas serao deduzidas"	,"fueran distintas, las horas abonadas se deduciran"	,"are different,the bonus hours will be deducted frm"	,"das apontadas. 'S' (padrao),deduz. 'N', não deduz."	,"de las apuntadas.'S',deduce(estand).'N', no deduce"	,"the annotated.'S',deduct(default).'N',dont deduct."	,"S"				,"S"			,"S"			,"S"	   		,"S"	   	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
		aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSREP'  ,'L' ,'Habilita a integração do SIGAPON com o TSREP.',	'Habilita a integração do SIGAPON com o TSREP.',	'Habilita a integração do SIGAPON com o TSREP.', '', '', '', '', '', '', '.F.', '.F.', '.F.', 'S', 'S',"__lAtualiza" } )
		aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSASERV','C','Endereco do Webservice de integracao com TSREP.',	'Endereco do Webservice de integracao com TSREP.',	'Endereco do Webservice de integracao com TSREP.', '', '', '', '', '', '', '', '', '', 'S', 'S',"__lAtualiza" } )
		aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSAMAIL','C','Endereco de email para recebimento de mensagens de log do TSREP.',	'Endereco de email para recebimento de mensagens de log do TSREP.',	'Endereco de email para recebimento de mensagens de log do TSREP.', '', '', '', '', '', '', '', '', '', 'S', 'S',"__lAtualiza" } )
	Endif
Endif

If cAtu $ "19"	//?-"Melhorias Portaria No. 1.510"
	If cPaisLoc == "BRA"
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TSADARQ","C"	,"Define o nome do diretório onde serão gravados os" 	,"Define o nome do diretório onde serão gravados os"	,"Define o nome do diretório onde serão gravados os"	,	"arquivos de Log de erros gerados da integração do ", "arquivos de Log de erros gerados da integração do ",	"arquivos de Log de erros gerados da integração do ","módulo Ponto Eletrônico X Aplicativo TSA.         ","módulo Ponto Eletrônico X Aplicativo TSA.         ","módulo Ponto Eletrônico X Aplicativo TSA.         ","\logwsrhtsa\"	,"\logwsrhtsa\"	,"\logwsrhtsa\"	,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TSATLOG","N"	,"Define qual será o tipo de envio do Log de erros "	,"Define qual será o tipo de envio do Log de erros "	,"Define qual será o tipo de envio do Log de erros "	,"da integração do módulo Ponto Eletronico X Aplic."	, "da integração do módulo Ponto Eletronico X Aplic.","da integração do módulo Ponto Eletronico X Aplic."	,"TSA (0=Nao Gera,1=E-mail,2=Arquivo,3=Ambos).    " ,"TSA (0=Nao Gera,1=E-mail,2=Arquivo,3=Ambos).    ","TSA (0=Nao Gera,1=E-mail,2=Arquivo,3=Ambos).    "	,"3"	,"3"				,"3"	,"S"	   		,"S"	   	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
	Endif
Endif

If cAtu == "21" //?="Parametro MV_LIMSUP"
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_LIMSUP","C"	,"Determina se deve utilizar os limites superiores  "	,"Determina se debe utilizar los limites superiores"			,"Determine wheter to use the upper limits reported"			,"informados na manutenção de jornadas do SIGAPON."		,"informados en Jornadas em SIGAPON. 0 - No utiliza"	,"in days in SIGAPON. 0 - No to be used, 1 - To be"		,"0 - Não utiliza, 1 - Utiliza(padrão)."					,"1 - Si utiliza (estandar)."				,"used (standard)"	,"1"				,"1"			,"1"			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
EndIf
        
If cAtu == "25"         
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_PERCVAL","N"	,"Informe o percentual de valorização para "	,"Informe o percentual de valorização para "			,"Informe o percentual de valorização para "			,"eventos com identificadores de ponto.             "		,"eventos com identificadores de ponto.             "	,"eventos com identificadores de ponto.             "		,""					,""				,""	,"50"				,"50"			,"50"			,"S"			,"S"	  	,""	})
EndIf


If cAtu == "26"         
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_P340ATU","N"	,"Informe a quantidade de milisegundos que "	,"Informe a quantidade de milisegundos que "			,"Informe a quantidade de miliesegundos que"			," sera utilizado para atualizacao automatica do    "		," sera utilizado para atualizacao automatica do     "	," sera utilizado para atualizacao automatica do     "		," cadastro de vistias. "					," cadastro de vistias. "				," cadastro de vistias. "	,"5000"				,"5000"			,"5000"			,"S"			,"S"	  	,""	})
EndIf

If cAtu == "27"         
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_PONMULT","N"	,"Quantidade de Threads que devem ser utilizadas nas"	,"Quantidade de Threads que devem ser utilizadas nas"			,"Quantidade de Threads que devem ser utilizadas nas"			," rotinas que possuam Multi-Thread do SIGAPON. Se   "		," rotinas que possuam Multi-Thread do SIGAPON. Se   "	," rotinas que possuam Multi-Thread do SIGAPON. Se   "		,"menor ou igual a 1, não utiliza multi-threads.    "					,"menor ou igual a 1, não utiliza multi-threads.    "				,"menor ou igual a 1, não utiliza multi-threads.    "	,"0"				,"0"			,"0"			,"S"			,"S"	  	,""	})
EndIf

If cAtu == "31"         
		Aadd(aSX6Cpos,{xFilial("SX6"),"MV_HRTBBCO","L"	,"Preencher o horario limite do ultimo/primeiro dia"	,"Preencher o horario limite do ultimo/primeiro dia"			,"Preencher o horario limite do ultimo/primeiro dia"			,"do periodo conforme dia do outro periodo, mesmo"	,"do periodo conforme dia do outro periodo, mesmo"	,"do periodo conforme dia do outro periodo, mesmo"		,"que esse tenha horario em branco na tabela."					,"que esse tenha horario em branco na tabela."				,"que esse tenha horario em branco na tabela."	,".F."				,".F."			,".F."			,"S"			,"S"	  	,""	})
Endif

If cAtu == "32"         
	aAdd(aSX6Cpos,{xFilial("SX6"),"MV_DSRHORI","L"	,"Efetua a apuração do DSR para horista com base na"	,"Efetua a apuração do DSR para horista com base na"			,"Efetua a apuração do DSR para horista com base na"			,"jornada prevista/trabalhada no SIGAPON."		,"jornada prevista/trabalhada no SIGAPON."	,"jornada prevista/trabalhada no SIGAPON."		,""					,""				,""	,".F."				,".F."			,".F."			,"S"			,"S"	  	,""	})
EndIf

If cAtu == "34"         
	aAdd(aSX6Cpos,{xFilial("SX6"),"MV_DSRTAB","L"	,"Efetua a apuração do DSR de feriado com base na "	,"Efetua a apuração do DSR de feriado com base na "			,"Efetua a apuração do DSR de feriado com base na "			,"quantidade de horas da tabela."		,"quantidade de horas da tabela."	,"quantidade de horas da tabela."		,""					,""				,""	,".F."				,".F."			,".F."			,"S"			,"S"	  	,""	})
EndIf   

If cAtu == "35" //"Criação de parâmetros usado no cálculo da Hr Extra do Sábado após as 13 hrs - Argentina"                                                                                                                                                                                                                                                                                                                                                                                                                            	
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_POHEFIN","C"	,"Informe o cÓdigo do evento de Falta Integral  " ,"Informe el codigo del evento de Falta Integral"			,"Enter code of the event Full-time Absence"		,""			 ,""			,""				,""					,""				,""	,""				,""			,""			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_POHEFNO","C"	,"Informe o cÓdigo do evento de Falta Noturna   " ,"Informe el codigo del evento de Falta Nocturna "		,"Enter code of the event Night Absence"			,""			 ,""			,""				,""					,""				,""	,""				,""			,""			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_POHE50" ,"C"	,"Informe o cÓdigo do evento de Hora Extra 50 % " ,"Informe el codigo del evento de Hora Extra 50%"			,"Enter code of the event 50% Overtime"			    ,"autorizada","autorizada"	,"authorized."	,""					,""				,""	,""				,""			,""			,"S"			,"S"	  	,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_POHE100","C"	,"Informe o cÓdigo do evento de Hora Extra 100 %" ,"Informe el codigo del evento de Hora Extra 100%"		,"Enter code of the event 100% Overtime"			,"autorizada","autorizada"	,"authorized."	,""					,""				,""	,""				,""			,""			,"S"			,"S"		,"__lAtualiza"	}) // Ultima posicao forca a alteracao do conteudo
EndIf

If cAtu == "38"	//?-"Criacao do parametro MV_TSAIURB" 
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TSAIURB','L','Habilita a integração do crachá do funcionário',	'Habilita a integração do crachá do funcionário',	'Habilita a integração do crachá do funcionário', 'com o TSA.', 'com o TSA.', 'com o TSA.', '', '', '', '.T.', '.T.', '.T.', 'S', 'S',"" } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX7Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX9Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If( cAtu == "02" )//Ajuste SX2 e SX3 para P11 - Serie 3
	UPDP10START()
EndIf

If !( cPaisLoc == "BRA" ) .and. ( cAtu == "01" ) //Ajuste de tabela de Relacionamento
	aAdd( aSX9cPos ,{"RF3","001","RF4","RF3_JORN","RF4_JORN","S","1","N","#RF4_JORN<>''","S","S"})
EndIf

If cAtu $ "03.04.18"	//?-"Ajusta campos para a Portaria 1510/2009"##04-"Magneticos SREP" 
	If cPaisLoc == "BRA"
		//Eventos - SP9
		Aadd( aSXBCpos,{"SP9   ","6","01","  ","                    ","                    ","                    ","@#P9FiltraEvento()"})
	EndIf
EndIf        
If( cAtu == "08" )//Integracao TSREP
	CMPUpdField("SX3",2,"P0_TIPOARQ","X3_VALID"   , 'Pertence("DxTxR")') //Alteracao do pertence("DxT")
EndIf
If( cAtu == "10" )//Atualizacao TABELA SP2
	CMPUpdField("SX3",2,"P2_POSTO1","X3_TAMANHO"  , 9) //Alteracao do tamanho de 6 para 9
	CMPUpdField("SX3",2,"P2_POSTO2","X3_TAMANHO"  , 9) //Alteracao do tamanho de 6 para 9
	CMPUpdField("SX3",2,"P2_POSTO3","X3_TAMANHO"  , 9) //Alteracao do tamanho de 6 para 9
	CMPUpdField("SX3",2,"P2_POSTO4","X3_TAMANHO"  , 9) //Alteracao do tamanho de 6 para 9
EndIf
       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSXACpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If(cAtu =="11") //Ajuste na ordem das pastas
	
	/////////
	aArea := getArea()
	//Atualiza os campos SXA
	dbSelectArea("SXA")
	SXA->(dbSetOrder(RetOrder("XA_ALIAS+XA_ORDEM")))
	SXA->(dbGoTop())
	
	While ! Eof()
		IF Upper(AllTrim(SXA->XA_DESCRIC)) == Upper("Departamento") .and. AllTrim(SXA->XA_ALIAS) == "SP2" //.AND. AllTrim(SXA->XA_ORDEM) != "7"
			SXA->(RecLock("SXA", .F.))
			SXA->XA_ORDEM := "7"
			SXA->(msUnlock())
			lAtuSxa :=  .T.
		EndIf
		IF AllTrim(SXA->XA_DESCRIC) == "Posto" .and. AllTrim(SXA->XA_ALIAS) == "SP2" //.AND. AllTrim(SXA->XA_ORDEM) != "6"
			SXA->(RecLock("SXA", .F.))
			SXA->XA_ORDEM := "6"
			SXA->(msUnlock())
			lAtuSxa :=  .T.
		EndIf
		SXA->(dbSkip())
		Loop
	EndDo
	restArea(aArea)
	
EndIf

If (cAtu == "24") //Ajuste no tamanho dos campos de RELOGIO  *****COMPLETA
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_TAMANHO"  , 3) //Alteracao do tamanho de 2 para 3   
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_PICTURE"  ,"999")
	
	aRegs		:= {}
	FDelSX1("PONM010   " ,"Relogio De ?                  ","11","11",.T.)
   	FDelSX1("PONM010   " ,"Relogio Ate ?                 ","12","12",.T.)

//             "X1_GRUPO","X1_ORDEM","X1_PERGUNT" ,"X1_PERSPA",   "X1_PERENG",      "X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC"  ,"X1_VALID" ,"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
 	Aadd(aRegs,{"PONM010","11","Relogio De ?   "  ,"¿De Reloj ?   ","From Clock ?   ","mv_chb",   "C",       3,          0,           0,         "G",      "",          "mv_par11",   "",       "",         "","   ",       ""       ,""        ,""          ,""          ,""        ,""          ,""         ,""          ,""        ,""        ,""       ,""         ,""          ,""          ,""         ,""        ,""          ,""         ,""         ,""       ,"SP0"      ,"S"      ,""       ,"" ,"" })
	Aadd(aRegs,{"PONM010","12","Relogio Ate ?  "  ,"¿A  Reloj ?   ","To Clock ?     ","mv_chc",   "C",       3,          0,           0,         "G",      "",          "mv_par12",   "",       "",         "","999",       ""       ,""        ,""          ,""          ,""        ,""          ,""         ,""          ,""        ,""        ,""       ,""         ,""          ,""          ,""         ,""        ,""          ,""         ,""         ,""       ,"SP0"      ,"S"      ,""       ,"" ,"" })
	
	ValidPerg(aRegs,"PONM010",.F.) 	
EndIf

If( cAtu == "12" )//Ajuste no tamanho do campo RFA_RELOGI - TABELA RFA
	//Alteracao do tamanho de 2 para 3
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_TAMANHO"  , 3) 
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_TAMANHO"  , 3)
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_TAMANHO"  , 3)
	   
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_PICTURE"  ,"999")
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_PICTURE"  ,"999")
	
	aRegs		:= {}
	FDelSX1("PONM010   " ,"Relogio De ?                  ","11","11",.T.)
   	FDelSX1("PONM010   " ,"Relogio Ate ?                 ","12","12",.T.)

//             "X1_GRUPO","X1_ORDEM","X1_PERGUNT" ,"X1_PERSPA",   "X1_PERENG",      "X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC"  ,"X1_VALID" ,"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP"     ,"X1_PICTURE"
 	Aadd(aRegs,{"PONM010","11","Relogio De ?   "  ,"¿De Reloj ?   ","From Clock ?   ","mv_chb",   "C",       3,          0,           0,         "G",      "",          "mv_par11",   "",       "",         "","   ",       ""       ,""        ,""          ,""          ,""        ,""          ,""         ,""          ,""        ,""        ,""       ,""         ,""          ,""          ,""         ,""        ,""          ,""         ,""         ,""       ,"SP0"      ,"S"      ,""       ,"" ,"" })//.PONM01011.
	Aadd(aRegs,{"PONM010","12","Relogio Ate ?  "  ,"¿A  Reloj ?   ","To Clock ?     ","mv_chc",   "C",       3,          0,           0,         "G",      "",          "mv_par12",   "",       "",         "","999",       ""       ,""        ,""          ,""          ,""        ,""          ,""         ,""          ,""        ,""        ,""       ,""         ,""          ,""          ,""         ,""        ,""          ,""         ,""         ,""       ,"SP0"      ,"S"      ,""       ,"" ,"" })//.PONM01012.
	
	ValidPerg(aRegs,"PONM010",.F.) 
	
	//Padronização do título e descrição dos campos relógio para o EQU
	//Portugues
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")	
		
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
		
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
		
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_TITULO"  ,"Nro. Relógio")
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_DESCRIC" ,"Número do Relógio")
	
	//Espanhol
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")	
		
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
		
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
		
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_TITSPA"  ,"No. Reloj")
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_DESCSPA" ,"Numero de Reloj")
	
	//Ingles	
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "RFA_RELOGI"   ,"X3_DESCENG" ,"Clock Number")
	
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "RFB_RELOGI"   ,"X3_DESCENG" ,"Clock Number")
	
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "P0_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")	
		
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "P1_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
	
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "P5_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
	
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "P8_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
	
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "PG_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
		
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "PN_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
		
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_TITENG"  ,"Clock No.")
	CMPUpdField("SX3" ,2, "PZ_RELOGIO"   ,"X3_DESCENG" ,"Clock Number")
Endif

If ( cAtu == "15" )
	If ( cPaisLoc == "MEX" )
		aAdd( aSX3Cpos, { "SPW","10","PW_CPF","C"   ,13    ,0    ,"RFC","RFC","RFC"    ,"RFC do Visitante"  ,"RFC del Empleado"    ,"Employee RFC"         ,"@!"      ,"Pn330VCPF(M->PW_CPF)","€€€€€€€€€€€€€€ "  ,""       ,"" ,1       ,"–À"    ,""    ,""       ,""      ,"S"     ,""     ,""       ,""       ,""      ,""    ,""       ,""       ,""       ,""    ,""     ,""      ,"1"      ,"N"  ,""       ,""       ,"S"     ,"N"      ,"N"     ,""   })	
	EndIf
EndIf

If cAtu == "14"	//?-"Ajusta PL_HORAS"
	//Calculo Mensal - SPL
	aAdd(aSX3Cpos,{"SPL","06","PL_HORAS" ,"N",8  ,2,"Horas Lanc. ","Hora Registr","Entry Hours","Numero de Horas Lancadas","Numero de Horas Registr.","Total Hours Entered","@R 99,999.99","PN170VHORAS()" ,"€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","","","","","","","","","","","","S","",""})
EndIf

If cAtu == "41"  
	If cPaisLoc == "BRA"       
		// "X6_FIL"				,"X6_VAR"    		,"X6_TIPO" 	,"X6_DESCRIC"                                   		,"X6_DSCSPA"                                       	  ,"X6_DSCENG"                           	      		   ,"X6_DESC1"               							,"X6_DSCSPA1"    										 ,"X6_DSCENG1"   									       ,"X6_DESC2"				,"X6_DSCSPA2"  				,"X6_DSCENG2"  				,"X6_CONTEUD"	,"X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}
		aAdd(aSX6Cpos,{xFilial("SX6") 	,"MV_PONDIV" 	,'C'       	,"Exibe o log da leitura/apontamento completo.", "Muestra el registro de lectura / nota completa.","Displays the log reading / full note.","0=Não Exibe ;10=Exibe 10 linhas", ""	,"","", "",""			,"10"			,"10"			,"10"			, "S"} )
	EndIf
EndIf 

If cAtu == "42"
	//			    X3_ARQUIVO,X3_ORDEM, X3_CAMPO , X3_TIPO ,X3_TAMANHO, X3_DECIMAL , X3_TITULO      	, X3_TITSPA 		   , X3_TITENG		, X3_DESCRIC                , X3_DESCSPA					, X3_DESCENG					, X3_PICTURE						, X3_VALID                                       			, X3_USADO        	, X3_RELACAO																				, X3_F3    , X3_NIVEL 	, X3_RESERV , X3_CHECK , X3_TRIGGER 	, X3_PROPRI , X3_BROWSE , X3_VISUAL	,X3_CONTEXT	, X3_OBRIGAT 	, X3_VLDUSER 	, X3_CBOX       																											, X3_CBOXSPA																										, X3_CBOXENG 																						, X3_PICTVAR 	, X3_WHEN 				, X3_INIBRW 	, X3_GRPSXG	,X3_FOLDER	,X3_PYME})
	aAdd(aSX3Cpos,{"SPA"	,"66","PA_TOLHEME"	, "N"     	,6         ,2       		, "Tol.H.E.D." 	, "Tol.H.E.D."    	,	"Tol.H.E.D."  , "Tolerância H.E Mensal" 	, "Tolerância H.E Mensal"     	, "Tolerância H.E Mensal"       , "@E 999.99"     		, ""				                   							,"€€€€€€€€€€€€€€ "	,	"" 																						, ""    	,1        	, "Æ€"      , ""       , ""    			, "S"       , "S"       , "A"      	,"R"       	,"N"         	,""          	,""  																											,""																										,""																						,""          	,""			      	 	,""         	, ""      	,"2"		,"S"} )
	AjustHlp(cAtu)
EndIf

If cAtu == "43"
	//			    X3_ARQUIVO,X3_ORDEM, X3_CAMPO , X3_TIPO ,X3_TAMANHO, X3_DECIMAL , X3_TITULO      	, X3_TITSPA 		   , X3_TITENG		, X3_DESCRIC                , X3_DESCSPA					, X3_DESCENG					, X3_PICTURE						, X3_VALID                                       			, X3_USADO        	, X3_RELACAO																				, X3_F3    , X3_NIVEL 	, X3_RESERV , X3_CHECK , X3_TRIGGER 	, X3_PROPRI , X3_BROWSE , X3_VISUAL	,X3_CONTEXT	, X3_OBRIGAT 	, X3_VLDUSER 	, X3_CBOX    , X3_CBOXSPA		, X3_CBOXENG 		, X3_PICTVAR 	, X3_WHEN 				, X3_INIBRW 	, X3_GRPSXG	,X3_FOLDER	,X3_PYME})
	aAdd(aSX3Cpos,{"RG3"	,"23","RG3_USER5"	, "C"     	,6         ,0       		, "Usua Lib 03" 	, "Usua Lib 03"    	,	"Usua Lib 03"  , "Usuario Liberado 03" 	, "Usuario Liberado 03"     	, "Usuario Liberado 03"       , "999999"     		, "Vazio() .Or. UsrExist(M->RG3_USER5) .And. GP710PNome(Nil,.F.,'5')"       ,"€ €€€€€€€€€€€€"	,	"" 																						, "USR"    	,1        	, "şA"      , ""       , ""    			, "S"       , "S"       , "A"      	,"R"       	,"N"         	,""          	,""  		,""					,""				   ,""          	,""			      	 	,""         	, ""      	,""		,"S"} )
	aAdd(aSX3Cpos,{"RG3"	,"24","RG3_NUSER5"	, "C"     	,25         ,0       		, "Nome Usua 03" 	, "Nome Usua 03"    ,	"Nome Usua 03"  , "Nome do Usuario 03" 	, "Nome do Usuario 03"     		, "Nome do Usuario 03"        , ""          		, ""       																   ,"€ €€€€€€€€€€€€"	,	"" 																						, ""    	,1        	, "şA"      , ""       , ""    			, "S"       , "S"       , "V"      	,"V"       	,"N"         	,""          	,""  		,""					,""				   ,""          	,""			      	 	,""         	, ""      	,""		,"S"} )
	aAdd(aSX3Cpos,{"RG3"	,"25","RG3_USER6"	, "C"     	,6         ,0       		, "Usua Lib 04" 	, "Usua Lib 04"    	,	"Usua Lib 04"  , "Usuario Liberado 04" 	, "Usuario Liberado 04"     	, "Usuario Liberado 04"       , "999999"     		, "Vazio() .Or. UsrExist(M->RG3_USER6) .And. GP710PNome(Nil,.F.,'6')"       ,"€ €€€€€€€€€€€€"	,	"" 																						, "USR"    	,1        	, "şA"      , ""       , ""    			, "S"       , "S"       , "A"      	,"R"       	,"N"         	,""          	,""  		,""					,""				   ,""          	,""			      	 	,""         	, ""      	,""		,"S"} )
	aAdd(aSX3Cpos,{"RG3"	,"26","RG3_NUSER6"	, "C"     	,25         ,0       		, "Nome Usua 04" 	, "Nome Usua 04"    ,	"Nome Usua 04"  , "Nome do Usuario 04" 	, "Nome do Usuario 04"     		, "Nome do Usuario 04"        , ""          		, ""       																   ,"€ €€€€€€€€€€€€"	,	"" 																						, ""    	,1        	, "şA"      , ""       , ""    			, "S"       , "S"       , "V"      	,"V"       	,"N"         	,""          	,""  		,""					,""				   ,""          	,""			      	 	,""         	, ""      	,""		,"S"} )
	AjustHlp(cAtu)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSXBCpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustHlp ³ Autor ³ Mauricio MR/ Bianca C.³ Data ³ 12/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Help de Campos									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustHlp(cStrOPC, cSTRPaisLoc)
Local	aHelpPor	:= {}
Local	aHelpEng	:= {}
Local	aHelpSpa	:= {}

IF ( cSTROPC == '18')  .and. ( cSTRPaisLoc=='BRA' )
	// Essa opção (18) foi unificada para as opcoes 3/4/6/8/13

	// Help RFB (Tabela de Pre-Leitura)
	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao Código da Filial.')
	PutSX1Help("P"+"RFB_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Representa a filial da marcação lida. ')
	AADD(aHelpPor,'Por exemplo, se a tabela de relógios ')
	AADD(aHelpPor,'(SP0) for exclusiva, esse campo conterá')
	AADD(aHelpPor,'filial inicial informada nos parâmetros')
	AADD(aHelpPor,'da rotina de Leitura/Apontamento.')
	PutSX1Help("P"+"RFB_ORI"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Código do Relógio do arquivo da marcação')
	PutSX1Help("P"+"RFB_RELOGI"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o número de fabricação do REP')
	AADD(aHelpPor,'onde foi feito o registro. O REP - ')
	AADD(aHelpPor,'Registrador Eletrônico de Ponto é o ')
	AADD(aHelpPor,'equipamento de automação utilizado')
	AADD(aHelpPor,'exclusivamente para o registro de')
	AADD(aHelpPor,'jornada de trabalho e com capacidade ')
	AADD(aHelpPor,'para emitir documentos fiscais e')
	AADD(aHelpPor,'realizar controles de natureza fiscal,')
	AADD(aHelpPor,'referentes à entrada e à saída de')
	AADD(aHelpPor,'empregados nos locais de trabalho. ')
	PutSX1Help("P"+"RFB_NUMREP"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Data e Hora incial da Leitura.')
	PutSX1Help("P"+"RFB_DTHRLI"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Data e Hora final da Leitura.')
	PutSX1Help("P"+"RFB_DTHRLF"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao caminho e nome do arquivo')
	AADD(aHelpPor,' de marcações. Ex: c:\relogio\marc.txt')
	PutSX1Help("P"+"RFB_ARQ"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao tipo do arquivo de')
	AADD(aHelpPor,'marcações: 1=TXT 2=DBF 3=REP (Tab')
	AADD(aHelpPor,'ela de marcações gravadas pelo')
	AADD(aHelpPor,'aplicativo TSA)')
	PutSX1Help("P"+"RFB_TIPARQ"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à data e hora da geração do') 
	AADD(aHelpPor,'arquivo de marcações no formato')
	AADD(aHelpPor,'AAMMDDHHmm onde: ')
	AADD(aHelpPor,'AA - Ano ')
	AADD(aHelpPor,'MM - Mês ')
	AADD(aHelpPor,'DD - Dia ')
	AADD(aHelpPor,'HH - Hora ')
	AADD(aHelpPor,'mm - Minuto ')
	PutSX1Help("P"+"RFB_DTHRG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica a origem do processo. Se ele foi')
	AADD(aHelpPor,'executado a partir de uma leitura ou do')
	AADD(aHelpPor,'agendamento (scheduler): 1=Leitura ')
	AADD(aHelpPor,'2=Agendamento ')
	PutSX1Help("P"+"RFB_ORIGEM"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o usuário que acionou a')
	AADD(aHelpPor,'realização da leitura do arquivo de')
	AADD(aHelpPor,'marcações.')
	PutSX1Help("P"+"RFB_USUARIO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a sequência do ultimo')
	AADD(aHelpPor,'registro da marcação gravado na tabela')
	AADD(aHelpPor,'de Pré-leitura.')
	PutSX1Help("P"+"RFB_IDORG"	,aHelpPor,aHelpEng,aHelpSpa)


	// Help RFD (Motivo de Manutencao)
	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao Código da Filial.')
	PutSX1Help("P"+"RFD_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Identifica o código do motivo de')
	AADD(aHelpPor,'manutenção.')
	PutSX1Help("P"+"RFD_CODIGO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Identifica a que se aplica o motivo de')
	AADD(aHelpPor,'manutenção. Exemplo:1-Marcações')
	PutSX1Help("P"+"RFD_APLIC"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica em que situação de manutenção o')
	AADD(aHelpPor,'motivo será usado. Exemplo:')
	AADD(aHelpPor,'1 = Inclusão manual')
	AADD(aHelpPor,'2 = Rejeição manual')
	AADD(aHelpPor,'3 = Rejeição automática')
	AADD(aHelpPor,'4 = Inclusão automática')
	PutSX1Help("P"+"RFD_TIPO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a descrição de um motivo de')
	AADD(aHelpPor,'manutenção conforme o seu tipo. Por')
	AADD(aHelpPor,'exemplo, se o tipo informado refere-se a')
	AADD(aHelpPor,'um motivo de rejeição de marcação, a ')
	AADD(aHelpPor,'mensagem poderia ser !Marcação Indevida')
	AADD(aHelpPor,'devido a ...! Posteriormente, o usuário')
	AADD(aHelpPor,'complementaria a mensagem na manutenção')
	AADD(aHelpPor,'de marcações.')
	PutSX1Help("P"+"RFD_DESC"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica qual é uso do motivo de')
	AADD(aHelpPor,'manutenção. Ex: 1 = Uso pelo Sistema')
	AADD(aHelpPor,'2 = Uso Livre')
	PutSX1Help("P"+"RFD_SISTEM"	,aHelpPor,aHelpEng,aHelpSpa)


	// Helps RFE (Pre-Leitura) & RFH (Acumulado Pre-Leitura)
	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao Código da Filial.')
	PutSX1Help("P"+"RFE_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Representa a filial da marcação lida.')
	AADD(aHelpPor,'Por exemplo, se a tabela de relógios')
	AADD(aHelpPor,'(SP0) for exclusiva, esse campo conterá')
	AADD(aHelpPor,'filial inicial informada nos parâmetros')
	AADD(aHelpPor,'da rotina de Leitura/Apontamento.')
	PutSX1Help("P"+"RFE_ORIG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_ORIG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao número do crachá')
	AADD(aHelpPor,'do funcionário.')
	PutSX1Help("P"+"RFE_CRACHA"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_CRACHA"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à data da marcação')
	AADD(aHelpPor,'do funcionário.')
	PutSX1Help("P"+"RFE_DATA"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_DATA"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à hora da marcação')
	AADD(aHelpPor,'do funcionário.')
	PutSX1Help("P"+"RFE_HORA"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_HORA"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao centro de custo da')
	AADD(aHelpPor,'marcação do funcionário.')
	PutSX1Help("P"+"RFE_CC"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_CC"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Código do Relógio do arquivo da marcação')
	PutSX1Help("P"+"RFE_RELOGI"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_RELOGI"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Código da Função do Relógio de')
	AADD(aHelpPor,'Ponto Eletrônico.')
	PutSX1Help("P"+"RFE_FUNCAO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_FUNCAO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Sentido de giro do Relógio de Ponto')
	AADD(aHelpPor,'Eletrônico.')
	PutSX1Help("P"+"RFE_GIRO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_GIRO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Flag da marcação de Ponto Eletrônico.')
	PutSX1Help("P"+"RFE_FLAG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_FLAG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o número de fabricação do REP')
	AADD(aHelpPor,'onde foi feito o registro. O REP - ')
	AADD(aHelpPor,'Registrador Eletrônico de Ponto - é o ')
	AADD(aHelpPor,'equipamento de automação utilizado')
	AADD(aHelpPor,'exclusivamente para o registro de ')
	AADD(aHelpPor,'jornada de trabalho e com capacidade ')
	AADD(aHelpPor,'para emitir documentos fiscais e ')
	AADD(aHelpPor,'realizar controles de natureza fiscal,')
	AADD(aHelpPor,'referentes à entrada e à saída de')
	AADD(aHelpPor,'empregados nos locais de trabalho.')
	PutSX1Help("P"+"RFE_NUMREP"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_NUMREP"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à data e hora inicial da')
	AADD(aHelpPor,'leitura do arquivo de marcações no')
	AADD(aHelpPor,'formato AAMMDDHHmm onde: ')
	AADD(aHelpPor,'AA - Ano ')
	AADD(aHelpPor,'MM- Mês ')
	AADD(aHelpPor,'DD - Dia ')
	AADD(aHelpPor,'HH - Hora ')
	AADD(aHelpPor,'mm - Minuto ')
	PutSX1Help("P"+"RFE_DTHRLI"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_DTHRLI"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à data e hora inicial da')
	AADD(aHelpPor,'geração do arquivo de marcações no')
	AADD(aHelpPor,'formato AAMMDDHHmm onde: ')
	AADD(aHelpPor,'AA - Ano ')
	AADD(aHelpPor,'MM- Mês ')
	AADD(aHelpPor,'DD - Dia ')
	AADD(aHelpPor,'HH - Hora ')
	AADD(aHelpPor,'mm - Minuto ')
	PutSX1Help("P"+"RFE_DTHRG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_DTHRG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde à data de apontamento da')
	AADD(aHelpPor,'marcação. Normalmente a data da marcação')
	AADD(aHelpPor,'é igual à data de apontamento. Entanto,')
	AADD(aHelpPor,'um trabalhador pode realizar uma jornada')
	AADD(aHelpPor,'que começa em um dia e termina no dia')
	AADD(aHelpPor,'seguinte. Nessa situação, as marcações')
	AADD(aHelpPor,'registradas no dia seguinte possuirão a')
	AADD(aHelpPor,'data de apontamento correspondente ao')
	AADD(aHelpPor,'dia anterior. Por exemplo, um turno pode')
	AADD(aHelpPor,'ter a seguinte jornada: 22:00 01:00')
	AADD(aHelpPor,'02:00 05:00. Supondo que a jornada')
	AADD(aHelpPor,'iniciou no dia 03/12/2007 às 22:00, a')
	AADD(aHelpPor,'marcação das 05:00, realizada no dia')
	AADD(aHelpPor,'04/12/2007, possuirá a data de')
	AADD(aHelpPor,'apontamento de 03/12/2007.')
	PutSX1Help("P"+"RFE_DATAAP"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_DATAAP"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da empresa onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"RFE_EMPORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_EMPORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da filial onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"RFE_FILORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_FILORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da matrícula onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"RFE_MATORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_MATORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a combinação Data e Hora')
	AADD(aHelpPor,'(AAMMDDHHmm) de quando a marcação foi')
	AADD(aHelpPor,'registrada. Onde: ')
	AADD(aHelpPor,'AA - Ano ')
	AADD(aHelpPor,'MM- Mês ')
	AADD(aHelpPor,'DD - Dia ')
	AADD(aHelpPor,'HH - Hora ')
	AADD(aHelpPor,'mm - Minuto ')
	PutSX1Help("P"+"RFE_DHORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_DHORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a sequência do registro da')
	AADD(aHelpPor,'marcação. Por exemplo, se a leitura for')
	AADD(aHelpPor,'por filtro cada arquivo TXT receberá uma')
	AADD(aHelpPor,'identificação exclusiva iniciando 01.')
	PutSX1Help("P"+"RFE_IDORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_IDORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a natureza da marcação: ')
	AADD(aHelpPor,'0 - empregado caso encontre o crachá')
	AADD(aHelpPor,'    ou crachá provisório ')
	AADD(aHelpPor,'1 - visitante, dentro dos parâmetros')
	AADD(aHelpPor,'    de visitantes')
	AADD(aHelpPor,'2 - acesso ')
	AADD(aHelpPor,'3 - desconhecido ')
	PutSX1Help("P"+"RFE_NATU"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_NATU"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Define o Período de Apontamento ao qual')
	AADD(aHelpPor,'a marcação pertence.')
	PutSX1Help("P"+"RFE_PERAPO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_PERAPO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a linha original do arquivo')
	AADD(aHelpPor,'de marcações lido.')
	PutSX1Help("P"+"RFE_LINHA"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_LINHA"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Código do Relógio do arquivo da marcação')
	PutSX1Help("P"+"RFE_RELSP0"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_RELSP0"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Número do PIS do Funcionário.')
	PutSX1Help("P"+"RFE_PIS"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"RFH_PIS"	,aHelpPor,aHelpEng,aHelpSpa)


	// Help SP0 (Relogios)
	aHelpPor	:= {}
	AADD(aHelpPor,'Informar o número do Registrador')
	AADD(aHelpPor,'eletrônico de ponto, encontrado')
	AADD(aHelpPor,'no próprio equipamento.')
	PutSX1Help("P"+"P0_REP"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	AADD(aHelpPor,'Determina se a cada geração pelo relógio')
	AADD(aHelpPor,', o arquivo de marcações é complementado')
	AADD(aHelpPor,'com informações adicionais, ou seja, se')
	AADD(aHelpPor,'é incremental ou não. Caso esse campo')
	AADD(aHelpPor,'tenha sido configurado para considerar o')
	AADD(aHelpPor,'arquivo de marcações associado ao')
	AADD(aHelpPor,'relógio como sendo um arquivo não')
	AADD(aHelpPor,'incremental e, no entanto, um arquivo')
	AADD(aHelpPor,'incrementado for submetido à leitura, as')
	AADD(aHelpPor,'marcações pré-existentes poderão ser')
	AADD(aHelpPor,'consideradas como inconsistências')
	AADD(aHelpPor,'conforme o parâmetro MV_DESPMIN e')
	AADD(aHelpPor,'classificadas como desprezadas ("D" no ')
	AADD(aHelpPor,'campo P8_TpMcRep). O motivo de descarte')
	AADD(aHelpPor,'será aquele definido na tabela RFD - ')
	AADD(aHelpPor,'Motivo Manutenção - como sendo uma')
	AADD(aHelpPor,'uma rejeição automática. Se o arquivo de')
	AADD(aHelpPor,'marcações gerado pelo relógio foi')
	AADD(aHelpPor,'configurado como não incremental e, se')
	AADD(aHelpPor,'de fato for incremental, o arquivo')
	AADD(aHelpPor,'será considerado corrompido.')
	PutSX1Help("P"+"P0_INC"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	AADD(aHelpPor,'Indica se o relógio é novo.')
	PutSX1Help("P"+"P0_NOVO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Neste campo deve ser digitado: ')
	AADD(aHelpPor,'D - para arquivos padrão xBase. ')
	AADD(aHelpPor,'T - para arquivos padrão ASCII. ')
	AADD(aHelpPor,'R - para integração com TSA.')	
	PutSX1Help("P"+"P0_TIPOARQ"	,aHelpPor,aHelpPor,aHelpPor)

	
	// Help SP8(Marcacoes) & SPG(Acumulado de Marcacoes)
	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a data de apontamento da')
	AADD(aHelpPor,'marcação. Normalmente a data da marcação')	
	AADD(aHelpPor,'é igual à data de apontamento. Entanto,')	
	AADD(aHelpPor,'um trabalhador pode realizar uma jornada')	
	AADD(aHelpPor,'que começa em um dia e termina no dia')
	AADD(aHelpPor,'seguinte. Nessa situação, as marcações')
	AADD(aHelpPor,'registradas no dia seguinte possuirão a')
	AADD(aHelpPor,'data de apontamento correspondente ao')
	AADD(aHelpPor,'dia anterior. Por exemplo, um turno pode')
	AADD(aHelpPor,'ter a seguinte jornada: 22:00 01:00')
	AADD(aHelpPor,'02:00 05:00. Supondo que a jornada')
	AADD(aHelpPor,'iniciou no dia 03/12/2007 às 22:00, a ')
	AADD(aHelpPor,'marcação das 05:00, realizada no dia')
	AADD(aHelpPor,'04/12/2007, possuirá a data de')
	AADD(aHelpPor,'apontamento de 03/12/2007.')
	PutSX1Help("P"+"P8_DATAAPO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_DATAAPO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a sequência/semana do turno')
	AADD(aHelpPor,'de trabalho. Por exemplo, um turno')
	AADD(aHelpPor,'poderá apresentar 7 seqüências(semanas)')
	AADD(aHelpPor,'para atender uma escala de trabalho ond')	
	AADD(aHelpPor,'e a cada semana a folga ocorre em um')
	AADD(aHelpPor,'dia diferente. Nesse caso, a primeira')
	AADD(aHelpPor,'semana poderia ter o domingo como o dia')
	AADD(aHelpPor,'de folga. A segunda semana poderia ter')
	AADD(aHelpPor,'a segunda-feira como o dia de folga.')
	AADD(aHelpPor,'A terceira semana poderia ter a terça')
	AADD(aHelpPor,'feira como o dia de folga até a sétima')
	AADD(aHelpPor,'semana finalizando com o sábado como')
	AADD(aHelpPor,' o dia de folga.')
	PutSX1Help("P"+"P8_SEMANA"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_SEMANA"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o número de fabricação do REP')
	AADD(aHelpPor,'onde foi feito o registro. O REP -')
	AADD(aHelpPor,'Registrador Eletrônico de Ponto - é o ')
	AADD(aHelpPor,'equipamento de automação utilizado')	
	AADD(aHelpPor,'exclusivamente para o registro de')	
	AADD(aHelpPor,'jornada de trabalho e com capacidade')	
	AADD(aHelpPor,'para emitir documentos fiscais e')	
	AADD(aHelpPor,'realizar controles de natureza fiscal,')	
	AADD(aHelpPor,'referentes à entrada e à saída de')	
	AADD(aHelpPor,'empregados nos locais de trabalho.')	
	PutSX1Help("P"+"P8_NUMREP"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_NUMREP"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Quando apresentar o conteúdo "D" signi')
	AADD(aHelpPor,'fica que o registro foi DESCONSIDERADO.')
	PutSX1Help("P"+"P8_TPMCREP"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_TPMCREP"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o tipo de registro: "O" para')
	AADD(aHelpPor,'registro eletrônico ORIGINAL, "I" para')
	AADD(aHelpPor,'registro INCLUÍDO por digitação, "P"')
	AADD(aHelpPor,'para intervalo PRÉ-ASSINALADO.')
	PutSX1Help("P"+"P8_TIPOREG"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_TIPOREG"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o motivo da inclusão ou')
	AADD(aHelpPor,'desconsideração da marcação.')
	PutSX1Help("P"+"P8_MOTIVRG"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_MOTIVRG"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da empresa onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"P8_EMPORG"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_EMPORG"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da filial onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"P8_FILORG"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_FILORG"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao código da matrícula onde')
	AADD(aHelpPor,'a marcação foi registrada.')
	PutSX1Help("P"+"P8_MATORG"	,aHelpPor,aHelpPor,aHelpPor)
	PutSX1Help("P"+"PG_MATORG"	,aHelpPor,aHelpPor,aHelpPor)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a combinação Data e Hora')
	AADD(aHelpPor,'(AAMMDDHHmm) de quando a marcação foi')
	AADD(aHelpPor,'registrada. Onde: ')
	AADD(aHelpPor,'AA - Ano ')
	AADD(aHelpPor,'MM- Mês ')
	AADD(aHelpPor,'DD - Dia ')
	AADD(aHelpPor,'HH - Hora ')
	AADD(aHelpPor,'mm - Minuto ')
	PutSX1Help("P"+"P8_DHORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_DHORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a sequência do registro da')
	AADD(aHelpPor,'marcação. Por exemplo,se a leitura for')
	AADD(aHelpPor,'por filtro, cada arquivo TXT receberá')
	AADD(aHelpPor,'uma identificação exclusiva iniciando 01')
	PutSX1Help("P"+"P8_IDORG"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_IDORG"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica a data da ocorrência.')
	PutSX1Help("P"+"P8_DATAALT"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_DATAALT"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica a hora da ocorrência no')
	AADD(aHelpPor,'formato HHMMSS.')
	PutSX1Help("P"+"P8_HORAALT"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_HORAALT"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o usuário autor da inclusão')
	AADD(aHelpPor,'ou modificação do registro.')
	PutSX1Help("P"+"P8_USUARIO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PG_USUARIO"	,aHelpPor,aHelpEng,aHelpSpa)


	// Help SPA (Regras de Apontamento)
	aHelpPor	:= {}
	AADD(aHelpPor,'Identifica o intervalo pré-assinalado.')
	PutSX1Help("P"+"PA_ASSIN"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Determina se as horas não')
	AADD(aHelpPor,'extraordinárias devam ser ou não')
	AADD(aHelpPor,'consideradas no Cálculo Mensal e')
	AADD(aHelpPor,'enviadas para a folha de pagamento.')
	AADD(aHelpPor,'Estão compreendidos nesse caso os')
	AADD(aHelpPor,'eventos associados aos identificadores')
	AADD(aHelpPor,'do Ponto: ')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'001A - Horas Normais ')
	AADD(aHelpPor,'005A - Horas Normais Não Realizadas ')
	AADD(aHelpPor,'006A - Horas Noturnas Não Realizadas ')
	AADD(aHelpPor,'026A - Horas Normais Noturnas ')
	AADD(aHelpPor,'030A - Horas Trabalhadas Intervalo ')
	AADD(aHelpPor,'031A - Intervalo Normal Noturno ')					
	PutSX1Help("P"+"PA_NORMFOL"	,aHelpPor,aHelpEng,aHelpSpa)


	// Help SPC (Apontamentos) & SPH (Acumulado de Apontamentos)
	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao turno de trabalho.')
	PutSX1Help("P"+"PC_TURNO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_TURNO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde a sequência/semana do turno')
	AADD(aHelpPor,'de trabalho. Por exemplo,um turno poderá')
	AADD(aHelpPor,'apresentar 7 sequências para atender uma')
	AADD(aHelpPor,'escala de trabalho onde a cada semana um')
	AADD(aHelpPor,'dia diferente é o dia da folga. Nesse')
	AADD(aHelpPor,'caso, a primeira semana teria o domingo')
	AADD(aHelpPor,'como o dia de folga, a segunda semana a')
	AADD(aHelpPor,'segunda-feira seria o dia de folga e')
	AADD(aHelpPor,'assim por diante.')
	PutSX1Help("P"+"PC_SEMANA"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_SEMANA"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao percentual de valorização')
	AADD(aHelpPor,'do evento.')
	PutSX1Help("P"+"PC_PERCENT"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_PERCENT"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Corresponde ao tipo de horas extras.')
	PutSX1Help("P"+"PC_TIPOHE"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_TIPOHE"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica a data da ocorrência.')
	PutSX1Help("P"+"PC_DATAALT"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_DATAALT"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica a hora da ocorrência no formato')
	AADD(aHelpPor,'HHMMSS.')
	PutSX1Help("P"+"PC_HORAALT"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_HORAALT"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	AADD(aHelpPor,'Indica o usuário autor da inclusão ou')
	AADD(aHelpPor,'modificação do registro.')
	PutSX1Help("P"+"PC_USUARIO"	,aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P"+"PH_USUARIO"	,aHelpPor,aHelpEng,aHelpSpa)

	// Help SP9(Eventos)
	aHelpPor	:= {}
	AADD(aHelpPor,'Classifica o evento do ponto quanto a')
	AADD(aHelpPor,'sua origem. 01= Hora Extra; 02= Falta;')
	AADD(aHelpPor,'03= Atraso; 04= Saída no Expediente;')
	AADD(aHelpPor,'05= Saída Antecipada; ZZ= Outros')
	PutSX1Help("P"+"P9_CLASEV"	,aHelpPor,aHelpEng,aHelpSpa)

	// Help SPJ(Horario Padrao)
	aHelpPor	:= {}
                 //1234567890123456789012345678901234567890
	AADD(aHelpPor,'Indica o intervalo do horário contratual')
	AADD(aHelpPor,'a ser considerado na geração do arquivo')
	AADD(aHelpPor,'de controle de jornada para efeitos')
	AADD(aHelpPor,'fiscais - ACJEF.')
	PutSX1Help("P"+"PJ_INTSREP"	,aHelpPor,aHelpEng,aHelpSpa)
EndIf

If cStrOPC = "20"
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Filial do Sistema')
	AADD(aHelpSpa,'Sucursal del Sistema')
	PutSX1Help("P"+"RFK_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Matrícula do Funcionário')
	AADD(aHelpSpa,'Matricula del empleado')
	PutSX1Help("P"+"RFK_MAT"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Data do Apontamento')
	AADD(aHelpSpa,'Fecha del apunte')
	PutSX1Help("P"+"RFK_DATA"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Evento original')
	AADD(aHelpSpa,'Evento original')
	PutSX1Help("P"+"RFK_PD"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do processo')
	AADD(aHelpSpa,'Codigo del processo')
	PutSX1Help("P"+"RFK_PROCES"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do Período')
	AADD(aHelpSpa,'Codigo del periodo')
	PutSX1Help("P"+"RFK_PERIOD"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Roteiro de Cálculo')
	AADD(aHelpSpa,'Procedimiento calculo')
	PutSX1Help("P"+"RFK_ROTEIR"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Número de Pagamento')
	AADD(aHelpSpa,'Numero de pago')
	PutSX1Help("P"+"RFK_NUMPAG"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do evento informado')
	AADD(aHelpSpa,'Codigo del evento informado')
	PutSX1Help("P"+"RFK_PDI"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Descrição do evento informado')
	AADD(aHelpSpa,'Descripción del Evento Informa')
	AADD(aHelpSpa,'do')
	PutSX1Help("P"+"RFK_DESC"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Total de horas informadas')
	AADD(aHelpSpa,'Total de horas informadas')
	PutSX1Help("P"+"RFK_HRSINF"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Hora inicial do evento informado')
	AADD(aHelpSpa,'Hora inicial del evento inform')
	AADD(aHelpSpa,'ado')
	PutSX1Help("P"+"RFK_HRINI"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Hora final do evento informado')
	AADD(aHelpSpa,'Hora final del evento informad')
	AADD(aHelpSpa,'o')
	PutSX1Help("P"+"RFK_HRFIM"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do centro de custo')
	AADD(aHelpSpa,'Codigo del centro de costo')
	PutSX1Help("P"+"RFK_CC"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do departamento')
	AADD(aHelpSpa,'Codigo del departamento')
	PutSX1Help("P"+"RFK_DEPTO"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do posto')
	AADD(aHelpSpa,'Codigo del puesto')
	PutSX1Help("P"+"RFK_POSTO"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código da Função')
	AADD(aHelpSpa,'Codigo de la funcion')
	PutSX1Help("P"+"RFK_CODFUN"	,aHelpPor,aHelpEng,aHelpSpa)
	
EndIf

If cStrOPC = "22"
	aHelpPor	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Evento Integrado')
	AADD(aHelpEng,'Integrated Event')
	AADD(aHelpSpa,'Evento Integrado')
	PutSX1Help("P"+"PB_INTEGRA"	,aHelpPor,aHelpEng,aHelpSpa)
EndIf

If ( cSTROPC == '29')
	aHelpPor	:= {}
	aHelpSpa	:= {}
	aHelpEng	:= {}
	AADD(aHelpPor,'Informe as Horas de Tolerância para o')
	AADD(aHelpPor,'Cálculo da Saída Antecipada e atraso')
	AADD(aHelpPor,'no expediente.')
	AADD(aHelpEng,'Tell the Time Tolerance for Calculating')
	AADD(aHelpEng,'Output Early and late in the record.')
	AADD(aHelpSpa,'Dile a la tolerancia de tiempo para el ')
	AADD(aHelpSpa,'cálculo de Salida temprana y tardía en ')
	AADD(aHelpSpa,'el registro.')
	PutSX1Help("P"+"PA_TOLHRNR"	,aHelpPor,aHelpEng,aHelpSpa)
EndIf

IF ( cSTROPC == '28')  .and. ( cSTRPaisLoc=='BRA' )
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}	
	AADD(aHelpPor,'Indica se o relogio sera definido como')
	AADD(aHelpPor,' REP (Registrador Eletronico de Ponto')
	AADD(aHelpPor,' conforme Portaria No.1.510). Caso')
	AADD(aHelpPor,'seja selecionado "Sim" o controle ')
	AADD(aHelpPor,'de Leitura e Marcações será feita pelo')
	AADD(aHelpPor,' numero do REP, caso seja selecionado ')
	AADD(aHelpPor,'"Não" o controle continua pelos ')
	AADD(aHelpPor,'relógios/dispositivos alternativos')
	AADD(aHelpPor,'de controle de jornada de ')
	AADD(aHelpPor,'trabalho conforme Portaria No.373.')	
	PutSX1Help("P"+"P0_NOVO"	,aHelpPor,aHelpEng,aHelpSpa)
Endif

If ( cSTROPC == '30' )
	aHelpPor	:= {}
	AADD(aHelpPor,'Neste campo deve ser digitado:')
	AADD(aHelpPor,'Origem da Verba ')
	PutSX1Help("P"+"RK_TIPO",aHelpPor,aHelpPor,aHelpPor)
    
	aHelpPor	:= {}
	AADD(aHelpPor,'Informe o número de horas ou de dias a')
	AADD(aHelpPor,'serem lançadas para o funcionário.')
	PutSX1Help("P"+"RK_HORAS",aHelpPor,aHelpPor,aHelpPor)

	aHelpPor:= {'Selecione "Sim" ou "Não" para verificar',;
				"os afastamentos do funcionário no mês",;
				"de cálculo da folha na Integração com",;
				"a Folha de Pagamento. Caso a opção",;
				'"Sim" seja selecionada e o funcionário ',;
				"estiver de férias e não possuir dias",;
				"trabalhados no mês, os lançamentos",;
				"serão gerados em Lançamentos Futuros.",;
				"Caso contrário, os lançamentos serão ",;
				"gerados em Lançamentos Mensais." }
	PutSX1Help("P"+".PNM04022.",aHelpPor,aHelpPor,aHelpPor)	

	aHelpPor:= {'Informe a data de vencimento do',;
				"lançamento, caso seja efetuado",;
				"geração do evento em Lançamentos",;
				"Futuros." }
	PutSX1Help("P"+".PNM04023.",aHelpPor,aHelpPor,aHelpPor)	

EndIf

If ( cSTROPC == '33' )
	aHelpPor	:= {}
	AADD(aHelpPor,'Identifica o(s) intervalo(s) pré-')
	AADD(aHelpPor,'assinalado(s).')
	PutSX1Help("P"+"PA_ASSIN",aHelpPor,aHelpPor,aHelpPor)
Endif

If ( cSTROPC == '37')
	aHelpPor	:= {}
	AADD(aHelpPor,'Informe se deve considerar as horas  ')
	AADD(aHelpPor,'noturnas prorrogadas de acordo com a')
	AADD(aHelpPor,'Súmula 60 da TRT e artigo 73 da CLT.')
	PutSX1Help("P"+"PA_ADNTPRO"	,aHelpPor,aHelpPor,aHelpPor)
EndIf

If ( cSTROPC == '40')
	aHelpPor	:= {}
	AADD(aHelpPor,'Informe se o apontamento das marcações' )
	AADD(aHelpPor,'deverá ser baseado na data de entrada')
	AADD(aHelpPor,' ou de saida.')
	PutSX1Help("P"+"PA_TPAPONT"	,aHelpPor,aHelpPor,aHelpPor)  
EndIf

If ( cSTROPC == '42')
	aHelpPor	:= {}
	AADD(aHelpPor,'Tolerância de H.E diária para uso Mensal.' )
	AADD(aHelpPor,' Este campo deverá ser preenchido')
	AADD(aHelpPor,'quando a apuração de H.E não for diária')
	AADD(aHelpPor,' e houver a necessidade de computa-lás ')
	AADD(aHelpPor,'diariamente.')
	PutSX1Help("P"+"PA_TOLHEME"	,aHelpPor,aHelpPor,aHelpPor)  
EndIf

If ( cSTROPC == '43')
	aHelpPor	:= {}
	AADD(aHelpPor,'Selecione o primeiro usuário do sistema' )
	AADD(aHelpPor,' que terá acesso livres as rotinas de ')
	AADD(aHelpPor,'lançamentos do ponto. ')
	PutSX1Help("P"+"RG3_USER5"	,aHelpPor,aHelpPor,aHelpPor)  
	
	aHelpPor	:= {}
	AADD(aHelpPor,'Selecione o primeiro usuário do sistema' )
	AADD(aHelpPor,' que terá acesso livres as rotinas de ')
	AADD(aHelpPor,'lançamentos do ponto. ')
	PutSX1Help("P"+"RG3_USER6"	,aHelpPor,aHelpPor,aHelpPor)  
EndIf

If ( cSTROPC == '44')
	aHelpPor	:= {}
	AADD(aHelpPor,'Informe o motivo de abono intervalo InterJornada' )
	PutSX1Help("P"+"R6_ABINTJ"	,aHelpPor,aHelpPor,aHelpPor)  
EndIf

If ( cSTROPC == '46')
	aHelpPor	:= {}
	AADD(aHelpPor,'Informe se deve considerar as horas  ')
	AADD(aHelpPor,'noturnas prorrogadas mesmo que o     ')
	AADD(aHelpPor,'funcionário tenha iniciado após o    ')
	AADD(aHelpPor,'horário noturno.                     ')
	PutSX1Help("P"+"PA_PERPADN"	,aHelpPor,aHelpPor,aHelpPor)
EndIf

Return (Nil)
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

// Guarda as informacoes dos campos que foram alterados para exibicao no Log de processamento
If Type("aSX3Upds") # "U" .And. cAlias == "SX3"
	If aScan( aSX3Upds, {|x| x[1] == cIndexKey}) == 0
		aAdd( aSX3Upds, {cIndexKey} )
	EndIf
EndIf

RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDicAtuRFH ³ Autor ³ Equipe RH             ³ Data ³04/08/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua limpeza de registros invalidos nos SXs               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fDicAtuRFH()

Local aArea 	:= GetArea() 
Local aCposSX3	:= {"RFH_FILIAL", "RFH_PIS", "RFH_DTADM", "RFH_CODEMP", "RFH_NOME", "RFH_DTDEM", "RFH_HASH", "RFH_MAT",;
                    "RFI_FILIAL", "RFI_CRACHA", "RFI_DTINI", "RFI_HORINI", "RFI_DTADM", "RFI_PIS", "RFI_DTFIM", "RFI_HORFIM",;
                    "RFI_HASH", "RFI_CODDIG", "RFJ_FILIAL", "RFJ_NSR", "RFJ_REP", "RFJ_DTADM", "RFJ_PIS", "RFJ_DTMARC",;
                    "RFJ_HRMARC", "RFJ_IMPORT", "RFJ_HASH", "RFJ_LOTE", "RFK_CODEMP", "RFK_NOME", "RFK_TIPO",;
                    "RFK_CPF", "RFK_CEI", "RFK_ENDERE", "RFK_HASH", "RFK_RACNPJ", "RFK_SUCNPJ", "RFK_DVCNPJ", "RFL_FILIAL",;
                    "RFL_REP", "RFL_CODEMP", "RFL_ENDIP", "RFL_PORTA", "RFL_HASH", "RFM_FILIAL", "RFM_CODIGO", "RFM_REP",;
                    "RFM_DTSOL", "RFM_HRSOL", "RFM_DTEXEC", "RFM_HREXEC", "RFM_COMAND", "RFM_DESCER", "RFM_IDCOMA", "RFM_IDSTAT",;
                    "RFM_PARAM", "RFM_HASH", "RFM_DTREAL", "RFM_HRREAL"	}
Local cMsgErr 	:= ""
Local nCont		:= 0

//Limpeza dos indices	
dbSelectArea("SIX")

If dbSeek("RFH1")
	If AllTrim(SIX->CHAVE) == 'RFH_FILIAL+Str(RFH_PIS)+dToS(RFH_DTADM)'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFI1")
	If AllTrim(SIX->CHAVE) == 'RFI_FILIAL+RFI_CRACHA+Dtos(RFI_DTINI)+STR(RFI_HORINI,5,2)+Dtos(RFI_DTADM)+Str(RFI_PIS)'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFJ1")
	If AllTrim(SIX->CHAVE) == 'RFJ_FILIAL+RFJ_NSR+RFJ_REP+dToS(RFJ_DTADM)+Str(RFJ_PIS,12,0)+dToS(RFJ_DTMARC)+Str(RFJ_HRMARC,5,2)'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFK1")
	If AllTrim(SIX->CHAVE) == 'RFK_FILIAL+RFK_CODEMP'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFL1")
	If AllTrim(SIX->CHAVE) == 'RFL_FILIAL+Str(RFL_REP)'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFM1")
	If AllTrim(SIX->CHAVE) == 'RFM_FILIAL+Str(RFM_CODIGO)'
		IF RecLock( 'SIX', .F. )
			IF !SIX->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SIX->( MsUnLock() )
		EndIF	
	EndIf
EndIf

//Limpeza das tabelas	
dbSelectArea("SX2")

If dbSeek("RFH")
	If AllTrim(SX2->X2_NOME) == 'FUNCIONARIO ACESSO'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFI")
	If AllTrim(SX2->X2_NOME) == 'CRACHA ACESSO FUNC'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFJ")
	If AllTrim(SX2->X2_NOME) == 'CONTROLE MARCACOES'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFK")
	If AllTrim(SX2->X2_NOME) == 'EMPRESA ACESSO'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFL")
	If AllTrim(SX2->X2_NOME) == 'RELOGIO ACESSO'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

If dbSeek("RFM")
	If AllTrim(SX2->X2_NOME) == 'COMANDOS EXECUCAO'
		IF RecLock( 'SX2', .F. )
			IF !SX2->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX2->( MsUnLock() )
		EndIF	
	EndIf
EndIf

//Limpeza dos campos	
dbSelectArea("SX3")
dbSetOrder(2)

For nCont := 1 To Len(aCposSX3)
	If dbSeek( Padr( aCposSX3[nCont], 10, " " ) )
		IF RecLock( 'SX3', .F. )
			IF !SX3->( FkDelete( @cMsgErr ) )
				RollBackDelTran( cMsgErr )
			EndIF
			SX3->( MsUnLock() )
		EndIF	
	EndIf
Next nCont

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³UPDP10START³ Autor ³Allyson M.            ³ Data ³ 05/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Atualiza os dicionarios SX2 e SX3 para o Protheus Express  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function UPDP10START()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array SX2 com tabelas que terão o campo PYME alterados para SIM	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd(aSX2Cpos,{"RF0",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF2",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF3",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF4",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF5",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF6",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF7",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF8",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RF9",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RFA",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP0",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP1",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP2",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP3",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP4",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP5",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP6",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP8",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SP9",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPA",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPB",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPC",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPD",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPE",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPF",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPG",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPH",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPI",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPJ",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPK",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPL",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPM",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPN",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPO",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPP",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPQ",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPR",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPS",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPT",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPU",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPV",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPW",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPX",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPY",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"SPZ",,,,,,,,,,,"S"})
	aAdd(aSX2Cpos,{"RD0",,,,,,,,,,,"S"})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array SX3 com os campos que terão o campo PYME alterados para SIM	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//			 TAB,IND, NOME CAMPO,ITEM X3 ,VALOR
	
	CMPUpdField("SX3",2,"P2_POSTO1"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_POSTO2"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_POSTO3"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_POSTO4"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_DEPTO1"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_DEPTO2"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_DEPTO3"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P2_DEPTO4"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P8_PAPONTA"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P8_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"P8_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PA_PGADNIN"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PA_PGANIDN"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PA_AJUSTEJ"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PA_COMPMAR"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PB_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PB_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PC_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PC_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PG_PAPONTA"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PH_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PH_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PI_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PI_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PK_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PK_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PK_PERIODO"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PL_D6"			,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PL_DEPTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PL_POSTO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_BITMAP"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_EMAIL"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_DCARGO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_DTCAD"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_ULTVIS"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_CODHIST"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"PW_SITVIST"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RC2_RECOMP"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RC4_TIPRET"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RC5_MEMO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_STATUS"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_MODULO"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_PDPERI"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_DIAUTI"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_COND1"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_COND2"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_CRITER"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCH_SEQUE"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RCU_ANO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HORMENO"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HORMAIS"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_REFEINI"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_REFEFIM"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_ASFOLGA"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_NONAHOR"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_TPEXT"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_TPEXTN"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_APODFER"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_TPEXFER"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_TPEXFEN"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_INIHNOT"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_FIMHNOT"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_MINHNOT"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_ACRENOT"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_EXTNOT"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HNOTFAL"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HNOTSAI"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HNOTATR"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_APTPMAR"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_AUTOSAI"	,"X3_PYME", "S")     
	CMPUpdField("SX3",2,"R6_HNOTTAB"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HNOTTBI"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HRINTER"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_HEINTER"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R6_INTERNT"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"R8_DTBLEG"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RA_TIPAMED"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RA_REGRA"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RA_SEQTURN"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RA_BHFOL"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RA_ACUMBH"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RB_TPDEPAM"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RB_TIPAMED"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RB_CODAMED"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RC_PLNUCO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RC_CODB1T"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD_VALINFO"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD_PLNUCO"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD_CODB1T"		,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RV_CUSTEMP"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD0_CODCOM"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD0_CODQUA"	,"X3_PYME", "S") 
	CMPUpdField("SX3",2,"RD0_DTADEM"	,"X3_PYME", "S") 

Return()


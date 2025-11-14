#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM028.CH"

Static aLogrNum
Static aTLogr
Static aTLogr1
Static lOkFs2

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM027    ³ Autor ³ Glaucia M./Mauricio M.  	                ³ Data ³ 12/06/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Funcoes especificas para eSocial                          			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM027()                                                    	  		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia M.   ³12/06/2013³0000012010/2013 ³THFBY4   ³ Adicionar nova funcao, (fEFDsocial)que sera ³±±
±±³Mauricio M.	³		   ³				³	      ³ responsavel por liberar para uso e validacao³±±
±±³         	³		   ³				³	      ³ das implementacoes realizadas.              ³±±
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
±±³Christiane V³27/05/2015 ³		        ³TII100   ³Adapatacao eSocial leiaute 2.1               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
Function fEFDSocGsp()
Local aArea		:= GetArea()
Local aRetorno := {.F.,.F.,.F.}

STATIC lFase1
STATIC lFase2
STATIC lFase3

DEFAULT lFase1	:= (.F.)
DEFAULT lFase2	:= (.F.)
DEFAULT lFase3	:= (.F.)

dbSelectArea("SX3")
SX3->(DbSetorder(2))

If (SX3->(dbSeek("RAZ_VALOR")) .AND. TAMSX3("RA_PORTDEF")[1]== 6 .AND. TAMSX3("RA_LOGRTP")[1]==3 .AND. SX3->(dbSeek("CTT_TPLOT")))
	lFase1 := .T.
Else
	lFase1 := .F.
EndIf

aRetorno:= {lFase1,lFase2,lFase3}

RestArea(aArea)
Return (aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM28Opt ³ Autor ³ Glaucia M 			³ Data ³ 06/08/13 ³±±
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

Function fGPM28Opt()

Local oSay1, oSay2, oSay3, oSay4, oSay5
Local aArea		:= GetArea()
local lOpt 		:= .F.
Local oGroup1,oDlgPerg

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
	
	oSay1:= tSay():New(aObj1Size[2,1],aObj1Size[2,2]+5,{||OemToAnsi(STR0089)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"Seu dicionário em uso foi analisado, concluiu-se que não foram efetuadas adaptações para o eSocial,"
	oSay2:= tSay():New(aObj1Size[2,1]+10,aObj1Size[2,2]+5,{||OemToAnsi(STR0090)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"sendo assim iniciaremos a compatibilização do dicionário, para atender ao leiaute 2.1 do eSocial"
	oSay3:= tSay():New(aObj1Size[2,1]+20,aObj1Size[2,2]+5,{||OemToAnsi(STR0091)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"(Publicada através da  CIRCULAR Nº 642, de 6 de janeiro de 2014, da Caixa Econômica Federal,"
	oSay4:= tSay():New(aObj1Size[2,1]+30,aObj1Size[2,2]+5,{||OemToAnsi(STR0092)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) //"publicada em 7 de janeiro de 2014 no Diário Oficial da União)"
	oSay5:= tSay():New(aObj1Size[2,1]+40,aObj1Size[2,2]+5,{||OemToAnsi(STR0008)},oDlgPerg,,,,,,.T.,CLR_BLACK,CLR_WHITE,270,10) ////'Os novos campos serão alocados em nova aba eSocial, a ordem dos campos ja existentes nao sera alterada.'

	@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup TO aObj1Size[4,3], aObj1Size[4,4]   OF oDlgPerg PIXEL

ACTIVATE MSDIALOG oDlgPerg CENTERED ON INIT EnchoiceBar( oDlgPerg , bOK , bFecha ,NIL, NIL,NIL )

RestArea(aArea) 

aOpt:= {1,.F.}

Return aOpt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM28FPAS³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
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
Function fGPM28FPAS(cFPAS,cCODTER)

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
±±³Fun‡„o    ³fGPM28LOT ³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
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
Function fGPM28LOT(cTpLotacao)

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
±±³Fun‡„o    ³fGPM28vLT ³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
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
Function fGPM28vLT(cTpLotacao)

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
±±³Fun‡„o    ³fGPM28INSC³ Autor ³ Glaucia M 			³ Data ³ 28/10/13 ³±±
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

Function fGPM28INSC(cTpIns,cInsc)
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

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGPM28TAF ³ Autor ³ Glaucia Messina       ³ Data ³ 29/10/13 ³±±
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
Function fGPM28TAF()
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
Function fGP18vFPAS(cFPAS,cCODTER)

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
±±³Funcao	 ³fGPM28LGR ³ Autor ³ Glaucia M.		    ³ Data ³ 05/09/13 ³±±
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
Function fGPM28LGR(cLOGRTP,cLogrDSC,cLOGRTPD)

Local aArea		:=GetArea()
Local cLOGRabrv	:= ""
Local cReturn:=''
Local aEfd 			:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )	//Statics com carga devido ao acesso via outros modulos destas variaveis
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
±±³Funcao	 ³fGPM28LGC ³ Autor ³ Glaucia M.		    ³ Data ³ 05/09/13 ³±±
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
Function fGPM28LGC(cLogrDSC,cEnderec)

Local aArea		:=GetArea()
Local lRet 		:= .F.

DEFAULT cLogrDSC := ALLTRIM(M->RA_LOGRDSC)
DEFAULT cEnderec := ALLTRIM(M->RA_ENDEREC)

If !EMPTY(cLogrDSC) .AND. (EMPTY(cEnderec) .OR. (AT(SUBSTR(cLogrDSC,1,15),cEnderec )) > 0 )
	lRet := .T.
EndIf

RestArea(aArea)

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGM28Nivel³ Autor ³ Glaucia Messina       ³ Data ³ 25/01/14 ³±±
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

Function fGM28Nivel(cRotina)
Local nCount	:= 0
Local lReturn	:= .T.
Local aEsocial	:= {}
Local aEfd 		:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )	//Statics com carga devido ao acesso via outros modulos destas variaveis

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
						"RA_CODCBO","RA_RESEXT", "RA_CPAISOR","RA_DATCHEGA","RA_LOGRTP",;
						"RA_LOGRDSC","RA_ESTADO","RA_CODMUN","RA_CEP","RA_NASC","RA_ADMISSA",;
						"RA_EAPOSEN","RA_TPJORNA","RA_CARGO","RA_TPCTSAL","RA_ESTCIVI"}
					
	EndIf		
	
	For nCount:=1 to len(aEsocial)
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(aEsocial[nCount])
			IF (!(X3Uso(SX3->X3_USADO)) .OR. (cNivel < SX3->X3_NIVEL))
				cMsg :=OemToAnsi(STR0080)+CRLF+OemToAnsi(STR0081)
				lReturn := .F.
				Exit
			EndIf
		Else
			cMsg :=OemToAnsi(STR0080)+CRLF+OemToAnsi(STR0081)
			lReturn	:= .F.
			Exit
		EndIf
	Next nCount

Return {lReturn, cMsg}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGPM28T2  ³ Autor ³ Glaucia Messina       ³ Data ³ 29/10/13 ³±±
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
Function fGPM28T2(cTipo2Incr)
Local aArea		:= GetArea()
Local lRetorno := .F.

lRetorno:= !(cTipo2Incr $ '01*02*07*10*22*24*90')

RestArea(aArea)
Return (lRetorno)    

/*                                           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGPM28Jud ³ Autor ³ Marcia Moura			³ Data ³ 17/02/14 ³±±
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

Function fGPM28Jud(dNasc,dAdm,cCat)
Local lRet		:=	.F.
                                   
if DateDiffYear( M->RA_NASC , M->RA_ADMISSA)<= 14
	lRet	:=  .T.
Endif

if (DateDiffYear( M->RA_NASC , M->RA_ADMISSA)> 14 .and. DateDiffYear( M->RA_NASC , M->RA_ADMISSA)<= 16) .and. cCAT <> "103"
	lRet	:=  .T.
Endif

Return lRet


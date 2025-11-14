#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "CNTAUPD19.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CNTAUPD19 ³ Autor ³Microsiga S/A          ³ Data ³ 09/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Habilita nos dicionarios SX1, SX2, SX3 e SX6 as            ³±±
±±³ 		 ³ Funcionalidades de Rastreabilidade, OPs Previstas e        ³±±
±±³			 ³ Contrato de Parceria/AE para Protheus Express (PYME)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function CNTAUPD19()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpr	   	:= {}

Private cTitulo    	:= STR0001	//"Update CNTAUPD19"
Private cAcao      	:= STR0002	//"Ajuste do Produto Protheus Start"
Private cItemAju   	:= STR0003	//"Andamento do ajuste de cada tabela:"
Private cEscEmp    	:= STR0004	//"Atenção: Para que o Ajuste possa ser efetuado NENHUM usuario pode estar utilizando o sistema!"
Private cArqEmp    	:= 'SIGAMAT.EMP'
Private cApresenta 	:= ''
Private cTerAceite 	:= ''
Private cLogUpdate 	:= ''
Private cEmpAtu    	:= ''

Private lConcordo  	:= .F.

Private nTela      	:= 0
Private nAtuTotal  	:= 0
Private nAtuParci  	:= 0

Private oTitulo
Private oAcao

Private oEmpAtu
Private oSelEmp

Private oMemo1
Private oMemo2
Private oMemo3
Private oMemo4

Private oDlgUpd

Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4
Private oPanel5

Private oMtTotal
Private oMtParci
Private oItemAju

Private oAtuTotal

Private oAtuParc1
Private oAtuParc2
Private oAtuParc3

Private oApresenta

Private oTerAceite
Private oChkAceite

Private oBtnAvanca
Private oBtnCancelar

cApresenta := STR0005+PULALINHA	//"A rotina de atualização irá ajustar o dicionário de dados habilitar as tabelas necessárias para utilização do modulo Gestao de Contratos do produto para Protheus Start"
cApresenta += PULALINHA

cTerAceite := STR0006+PULALINHA	//"Antes que sua atualização inicie, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA	//"ATENÇÃO: LEIA COM ATENÇÃO ANTES DE PROSSEGUIR COM A ATUALIZAÇÃO"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA	//"ACORDO DE LICENÇA DE SOFTWARE PARA USUÁRIO FINAL ('ACORDO')"
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA	//"TERMOS E CONDIÇÕES"
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA	//"ADVERTÊNCIAS LEGAIS: AO CLICAR NA OPÇÃO 'SIM, LI E ACEITO O TERMO ACIMA' NO FINAL DESTA JANELA, VOCÊ INDICA QUE LEU E CONCORDOU COM TODOS OS TERMOS DESTE ACORDO E QUE CONSENTE EM SER REGIDO POR ESTE ACORDO E TORNAR-SE PARTE DELE.  A MICROSIGA ESTÁ DISPOSTA A DISPONIBILIZAR ESTE AJUSTE PARA VOCÊ APENAS SOB A CONDIÇÃO DE QUE VOCÊ CONCORDE COM TODOS OS TERMOS CONTIDOS NESTE ACORDO.  SE VOCÊ NÃO CONCORDA COM TODOS OS TERMOS DESTE ACORDO, CLIQUE NO BOTÃO 'CANCELAR' E NÃO PROSSIGA COM O AJUSTE."
cTerAceite += PULALINHA
cTerAceite += STR0011+PULALINHA	//"O ACORDO A SEGUIR É UM ACORDO LEGAL ENTRE VOCÊ (O USUÁRIO FINAL, SEJA UM INDIVÍDUO OU ENTIDADE), E A MICROSIGA S/A. (PROPRIAMENTE DITA OU SUAS LICENCIADAS). "
cTerAceite += PULALINHA
cTerAceite += STR0012+PULALINHA	//"ESTE SOFTWARE É LICENCIADO PELA MICROSIGA PARA VOCÊ, E QUALQUER RECEPTOR SUBSEQÜENTE DO SOFTWARE, SOMENTE PARA USO SEGUNDO OS TERMOS ESTABELECIDOS NESTE DOCUMENTO. "
cTerAceite += PULALINHA
cTerAceite += STR0013			//"PREMISSAS DE UTILIZAÇÃO: Antes de executar esta rotina é obrigatória a realização de uma cópia de segurança geral do sistema Protheus (binário, RPO, dicionários SXs e banco de dados). Faça testes de performance e planeje-se antes de executar esta atualização, pois ela requer acesso exclusivo às tabelas do sistema (ou seja: nenhum usuário poderá acessar o sistema) "
cTerAceite += STR0014+PULALINHA	//"durante toda a sua execução, que pode demorar várias horas para ser finalizada! Depois de iniciada esta rotina não poderá ser interrompida! Qualquer tipo de interrupção (ex.: falta de energia, problemas de hardware, problemas de rede, etc.) poderá danificar todo o sistema! Neste caso deve-se realizar a restauração da cópia de segurança feita imediatamente antes do inicio da atualização antes de executá-la novamente."
cTerAceite += PULALINHA
cTerAceite += STR0015+PULALINHA	//"CONCESSÃO DE LICENÇA: A Microsiga lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da Atualização do módulo de gestão de contratos denominada GCTUPD19, eximindo-se de qualquer dado resultante da utilização deste."
cTerAceite += PULALINHA
cTerAceite += STR0016+PULALINHA	//"DIREITOS AUTORAIS: O Software é propriedade da Microsiga e está protegido por leis de direitos autorais do Brasil e disposições de tratados internacionais.  Você reconhece que não lhe será transferido qualquer direito a qualquer propriedade intelectual do Software. "
cTerAceite += PULALINHA
cTerAceite += STR0017			//"LIMITAÇÕES: Exceto se explicitamente disposto em contrário neste Acordo, você não pode: a) modificar o Software ou criar trabalhos derivados do mesmo; b) descompilar, desmontar, fazer engenharia reversa, ou de outras maneiras tentar alterar o código-fonte do Software; c) copiar (exceto para fazer uma cópia de backup), redistribuir, impedir, vender, alugar, arrendar, sublicenciar, atribuir ou de outras maneiras transferir seus direitos ao Software; ou "
cTerAceite += STR0018+PULALINHA	//"d) remover ou alterar qualquer marca registrada, logotipo, registro ou outras advertências proprietárias no Software.  Você pode transferir todos os seus direitos ao Software regidos por este Acordo para outra pessoa transferindo-lhe, permanentemente, o computador pessoal no qual o Software está instalado, contanto que você não retenha nenhuma cópia do Software e que o receptor concorde com todos os termos deste Acordo. "
cTerAceite += PULALINHA
cTerAceite += STR0019			//"ATIVIDADES DE ALTO RISCO: O Software não é tolerante a falhas e não foi projetado, fabricado ou desenvolvido para uso em ambientes perigosos que requerem desempenho à prova de falhas, como na operação de instalações nucleares, navegação de aeronaves ou sistemas de comunicação, controle de tráfego aéreo, dispositivos médicos implantados em seres humanos, máquinas externas de suporte à vida humana, "
cTerAceite += STR0020+PULALINHA	//"dispositivos de controle de explosivos, submarinos, sistemas de armas ou controle de operação de veículos motorizados nos quais a falha do Software poderia levar diretamente à morte, danos pessoais ou danos físicos ou ambientais graves ('Atividades de Alto Risco'). Você concorda em não usar o Software em Atividades de Alto Risco. "
cTerAceite += PULALINHA
cTerAceite += STR0021+PULALINHA	//"RENÚNCIA ÀS GARANTIAS: A Microsiga não garante que o Software satisfará suas exigências, que a operação do mesmo será ininterrupta ou livre de erros, ou que todos os erros de Software serão corrigidos.  Todo o risco no que se refere à qualidade e ao desempenho do Software decorre por sua conta. "
cTerAceite += PULALINHA
cTerAceite += STR0022+PULALINHA	//"O SOFTWARE É FORNECIDO 'COMO ESTÁ' E SEM GARANTIAS DE QUALQUER TIPO, EXPRESSAS OU IMPLÍCITAS, INCLUINDO, MAS NÃO SE LIMITANDO A, GARANTIAS DE TÍTULOS, NÃO-VIOLAÇÃO, COMERCIALIZAÇÃO E ADEQUAÇÃO PARA UMA FINALIDADE EM PARTICULAR.  NENHUMA INFORMAÇÃO OU CONSELHO VERBAL OU POR ESCRITO, FORNECIDOS PELA MICROSIGA, SEUS FUNCIONÁRIOS, DISTRIBUIDORES, REVENDEDORES OU AGENTES AUMENTARÃO O ESCOPO DAS GARANTIAS ACIMA OU CRIARÃO QUALQUER GARANTIA NOVA. "
cTerAceite += PULALINHA
cTerAceite += STR0023+PULALINHA	//"LIMITAÇÃO DE RESPONSABILIDADE: MESMO QUE QUALQUER SOLUÇÃO FORNECIDA NA GARANTIA FALHE EM SEU PROPÓSITO ESSENCIAL, EM NENHUM EVENTO A MICROSIGA TERÁ OBRIGAÇÕES POR QUALQUER DANO ESPECIAL, CONSEQÜENTE, INDIRETO OU SEMELHANTE, INCLUINDO PERDA DE LUCROS OU DADOS, DERIVADOS DO USO OU INABILIDADE DE USAR O SOFTWARE, OU QUAISQUER DADOS FORNECIDOS, MESMO QUE A MICROSIGA OU OUTRA PARTE TENHA SIDO AVISADA DA POSSIBILIDADE DE TAL DANO, OU EM QUALQUER REIVINDICAÇÃO DE QUALQUER OUTRA PARTE. "
cTerAceite += PULALINHA
cTerAceite += STR0024+PULALINHA	//"ALGUMAS JURISDIÇÕES NÃO PERMITEM A LIMITAÇÃO OU EXCLUSÃO DE RESPONSABILIDADE POR DANOS INCIDENTAIS OU CONSEQÜENTES; PORTANTO, A LIMITAÇÃO OU EXCLUSÃO ACIMA PODE NÃO SE APLICAR AO SEU CASO. "
cTerAceite += PULALINHA
cTerAceite += STR0025+PULALINHA	//"TERMO: Este Acordo é válido até ser terminado.  Este Acordo terminará, e a licença concedida a você por este Acordo será revogada, imediatamente, sem qualquer advertência da Microsiga, se você não obedecer a qualquer disposição deste Acordo.  Ao término do mesmo, você deverá destruir o Software. "
cTerAceite += PULALINHA
cTerAceite += STR0026+PULALINHA	//"ACORDO INTEGRAL: Este Acordo constitui o acordo integral entre você e a Microsiga, no que se refere ao Software licenciado, e substitui todas as comunicações, as representações, as compreensões e os acordos anteriores, verbais ou por escrito, entre você e a Microsiga relativos a este Software.  Este Acordo não pode ser modificado ou renunciado, exceto por escrito e assinado por uma autoridade ou outro representante autorizado de cada parte."
cTerAceite += PULALINHA
cTerAceite += STR0027+PULALINHA	//"Se qualquer disposição for considerada inválida, todas as outras permanecerão válidas, a menos que impeça o propósito de nosso Acordo.  A falha de qualquer parte em reforçar qualquer direito concedido neste documento, ou em entrar em ação contra a outra parte no caso de qualquer violação, não será considerada uma desistência à subseqüente execução dos direitos ou à subseqüente ação no caso de futuras violações."

SET DELETED ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final(STR0028)//"SIGAMAT.EMP com problemas!" 
EndIf
SM0->(DbGotop())
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {.F.,SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DIALOG PRINCIPAL                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE DIALOG oDlgUpd TITLE STR0029 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAEST - Update"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 120, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0030  SIZE 60, 14 ACTION If(oBtnCancelar:cCaption==STR0030  , oDlgUpd:End(), GravaLog(.T., cLogUpdate, @lGravouLog))                      	OF oDlgUpd PIXEL	//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0031  SIZE 60, 14 ACTION If(oBtnAvanca:cCaption  =='&Finalizar' , (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End()), SelePanel(@nTela)) OF oDlgUpd PIXEL		//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 1                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0032 	OF oPanel1                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 180,100	FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 2                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite 		VAR STR0033 	OF oPanel2                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     		VAR cTerAceite  OF oPanel2 MEMO PIXEL 	SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite 	VAR lConcordo PROMPT STR0034 			SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 3                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oList := TWBrowse():New( 15, 10, 170, 65,,{ "", STR0080, STR0081 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 

@ 080,005 GET oMemo3 VAR cEscEmp          OF oPanel3 MEMO PIXEL SIZE 180,80 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 4                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0036  	                        OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:" 
@ 050,000 SAY oItemAju   VAR cItemAju   	                    OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)      	                OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)          	            OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)              	        OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                  	    OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15	OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15	OF oPanel4 UPDATE PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 5                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0037 	OF oPanel5        	              FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate	OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³Microsiga S/A          ³ Data ³ 09/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para selecao atraves de painel            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelePanel(nTela)
Local lRet := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis da janela principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTitulo:nLeft           := 120; oTitulo:Refresh()
oAcao:nLeft             := 120; oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.

Do Case
	Case nTela == 0 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 //-- Termo de aceite
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 2 //-- Selecao da empresa
		oPanel3:lVisibleControl := .T.
	Case nTela == 3 //-- Execucao do ajuste
	   If (aScan(aEmpr,{|x| x[1]}) > 0)
			cAcao                   := STR0038; oAcao:Refresh()//"Execucao do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := STR0039; oItemAju:Refresh()	//"Andamento do ajuste de cada tabela:" 
			oAtuTotal:cCaption      := STR0040; oAtuTotal:Refresh()	//"Ajuste finalizado!"
			oAtuParc1:cCaption      := STR0041; oAtuParc1:Refresh()	//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0082)//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   := STR0040; oAcao:Refresh()	//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0042	//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0043	//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³Microsiga S/A          ³ Data ³09/12/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento do ajuste das tabelas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaTabs()

Local aFilSB8    := {}
Local aFilSD5    := {}
Local aFilSBJ    := {}
Local aRecnoSM0  := {}
Local aRecnoSX7  := {}
Local cTexto     := ''
Local lRet       := .T.
Local lIncluiSX7 := .F.
Local lFirst     := .T.
Local nX         := 0
Local nEmp       := 0

Private cModulo    := 'GCT'
Private lMsFinalAut:= .F.
Private nModulo    := 69 //-- SIGAGCT
Private oMemoLog

For nEmp:=1 to len(aEmpr)
	If aEmpr[nEmp,1]	//Verifica se a empresa deve ser atualizada
		cEmpAtu := aEmpr[nEmp,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza variaveis da janela principal ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAtuTotal       := 0
		oMtTotal:nTotal := 3
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
			Final(STR0044)//"SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)
			oAtuParc3:cCaption := STR0078+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)//"Executando compatibilizador para a empresa: "  
		
			MsgRun(STR0045+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0046,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0047+DtoC(Date())+STR0048+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0049+PULALINHA//"LOG do update CNTAUPD19" 
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX1              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0051
			cTexto += UpdAtuSX1()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX2              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0051
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX3              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0052
			cTexto += UpdAtuSX3()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX6              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0053
			cTexto += UpdAtuSX6()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0058+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL)+':'+PULALINHA	//"*Ajuste feito nas tabelas da filial"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0059+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+STR0060+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL); oAtuTotal:Refresh()//"Empresa: "##" / Filial: "
			
			MsgRun(STR0079+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0046,{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
		EndIf
		
		cTexto += PULALINHA
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o LOG do ajuste ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUpdate := cTexto

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OpenSM0    ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OpenSM0(lCompart)

Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	dbCloseArea()
EndIf

For nLoop := 1 To 20
	dbUseArea(.T.,, 'SIGAMAT.EMP', 'SM0', lCompart, lCompart )
	If Select('SM0') > 0
		lOpen := .T.
		dbSetIndex('SIGAMAT.IND')
		Exit
	EndIf
	Sleep(500)
Next nLoop

Return lOpen

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AbreEmpre  ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura da Empresa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

//-- Nao consome licensas
RpcSetType(3) 
//-- Inicializa as variaveis genericas e abre a empresa/filial
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) 

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Concordo   ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Termo de Aceite                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive    := .T.
Else
	oBtnAvanca:lActive    := .F.
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaLog   ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para gravacao do Log                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet) 

Local cFile := ''
Local cMask      := STR0061	//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr     := 0

If !lRet

	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	
	If Empty(cFile)
		cFile := 'UPE8'+Right(CriaTrab(, .F.), 4)+'.LOG'
		Do While File(cFile)
			cFile := 'UPE8'+Right(CriaTrab(, .F.), 4)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 4))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Alert(STR0062+cFile+STR0063)	//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Alert(STR0064+cFile+').')		//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
	
EndIf	

Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX1  |Autor ³ Eduardo Dias         ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizar o grupo do GCT no SX1							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD19                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX1()

Local aAreaSX1	:= SX1->(GetArea())
Local cTexto 	:= ""  
Local nX		:= 0  
Local aCposPyme := {}


aAdd(aCposPyme, "TMME05")
aAdd(aCposPyme, "CNC010")
aAdd(aCposPyme, "CNC020")
aAdd(aCposPyme, "CNR010")
aAdd(aCposPyme, "CNR011")
aAdd(aCposPyme, "CNR020")
aAdd(aCposPyme, "CNR021")
aAdd(aCposPyme, "CNT090")
aAdd(aCposPyme, "CNT100")

dbSelectArea("SX1")
dbSetOrder(1)
For nX := 1 To Len(aCposPyme)
	dbSeek(aCposPyme[nX])
	While !EOF() .And. ALLTRIM(X1_GRUPO) == aCposPyme[nX]
		RecLock("SX1",.F.)
		X1_PYME := "S"
		MsUnLock()
		
		dbSkip()
	End
Next nX

RestArea(aAreaSX1)
Return cTexto
       

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX2  |Autor ³ Eduardo Dias         ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilitar tabelas para Protheus Express (PYME)		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD19                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX2()

Local aAreaSX2	:= SX2->(GetArea())
Local cTexto 	:= ""

dbSelectArea("SX2")
dbsetOrder(1)
If dbSeek("CN0")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN0" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN0"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN1")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN1" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN1"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN2")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN2" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN2"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN3")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN3" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN3"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN4")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN4" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN4"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf          
If dbSeek("CN5")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN5" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN5"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN6")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN6" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN6"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CN7")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN7" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN7"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CN8")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN8" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN8"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CN9")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN9" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN9"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNA")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNA" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNA"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf           
If dbSeek("CNB")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNB" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNB"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNC")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNC" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNC"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CND")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CND" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CND"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNE")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNE" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNE"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNF")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNF" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNF"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf   
If dbSeek("CNG")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNG" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNG"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CNH")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNH" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNH"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                 
If dbSeek("CNI")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNI" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNI"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNJ")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNJ" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNJ"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 
If dbSeek("CNK")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNK" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNK"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNL")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNL" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNL"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNM")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNM" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNM"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf       
If dbSeek("CNN")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNN" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNN"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNO")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNO" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNO"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNP")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNP" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNP"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNQ")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNQ" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNQ"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNR")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNR" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNR"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNS")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNS" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNS"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNT")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNT" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNT"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNU")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CN4" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CN4"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf     
If dbSeek("CNV")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNV" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNV"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNW")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNW" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNW"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNX")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNX" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNX"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf                                           
If dbSeek("CNY")
	If ! "S" $ Upper(SX2->X2_PYME)
	  	Reclock("SX2",.F.)
	          SX2->X2_PYME := "S"
	  	MsUnlock()
			cTexto += STR0069 + "CNY" + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + "CNY"	//"Atualizando estrutura do arquivo "
	EndIf
EndIf 


RestArea(aAreaSX2)

Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX3  |Autor ³  Eduardo Dias        ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilitar campos  para Protheus Start (PYME)	    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD19                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX3()
Local nX := 0
Local aCposPyme := {}
Local aAreaSX3	:= SX3->(GetArea())
Local cTexto 	:= ""

aAdd(aCposPyme, "CN0_FILIAL")
aAdd(aCposPyme, "CN0_CODIGO")
aAdd(aCposPyme, "CN0_DESCRI")
aAdd(aCposPyme, "CN0_TIPO")
aAdd(aCposPyme, "CN0_MODO")
aAdd(aCposPyme, "CN0_ESPEC") 
aAdd(aCposPyme, "CN1_FILIAL")
aAdd(aCposPyme, "CN1_CODIGO")
aAdd(aCposPyme, "CN1_DESCRI")
aAdd(aCposPyme, "CN1_MEDEVE")
aAdd(aCposPyme, "CN1_MEDAUT")
aAdd(aCposPyme, "CN1_LMTMED")
aAdd(aCposPyme, "CN1_PRDALT")
aAdd(aCposPyme, "CN1_TPMULT")
aAdd(aCposPyme, "CN1_CROFIS")
aAdd(aCposPyme, "CN1_MULMAN")
aAdd(aCposPyme, "CN1_TPLMT")
aAdd(aCposPyme, "CN1_ESPCTR")
aAdd(aCposPyme, "CN1_CROCTB")
aAdd(aCposPyme, "CN1_CTRFIX")
aAdd(aCposPyme, "CN1_VLRPRV")
aAdd(aCposPyme, "CN1_ALINSS")
aAdd(aCposPyme, "CN1_ALQTIR")
aAdd(aCposPyme, "CN1_ALQPIS")
aAdd(aCposPyme, "CN1_ALCOFI")
aAdd(aCposPyme, "CN1_ALCSLL")
aAdd(aCposPyme, "CN1_GRPAPR")
aAdd(aCposPyme, "CN1_DESCAP")
aAdd(aCposPyme, "CN2_FILIAL")
aAdd(aCposPyme, "CN2_CODIGO")
aAdd(aCposPyme, "CN2_DESCRI")
aAdd(aCposPyme, "CN3_FILIAL")		
aAdd(aCposPyme, "CN3_CODIGO")		
aAdd(aCposPyme, "CN3_DESCRI")		
aAdd(aCposPyme, "CN3_LIGFIN")		
aAdd(aCposPyme, "CN3_ABATI")
aAdd(aCposPyme, "CN4_FILIAL")		
aAdd(aCposPyme, "CN4_CODIGO")		
aAdd(aCposPyme, "CN4_DESCRI")		
aAdd(aCposPyme, "CN4_VALID")		
aAdd(aCposPyme, "CN4_DESVAL")		
aAdd(aCposPyme, "CN4_VLDALT")		
aAdd(aCposPyme, "CN4_FORMUL")		
aAdd(aCposPyme, "CN4_DESFOR")		
aAdd(aCposPyme, "CN4_VLRALT")		
aAdd(aCposPyme, "CN4_TIPO")		
aAdd(aCposPyme, "CN4_FLGPED")
aAdd(aCposPyme, "CN5_FILIAL")		
aAdd(aCposPyme, "CN5_CODIGO")		
aAdd(aCposPyme, "CN5_DESCRI")
aAdd(aCposPyme, "CN6_FILIAL")
aAdd(aCposPyme, "CN6_CODIGO")
aAdd(aCposPyme, "CN6_DESCRI")
aAdd(aCposPyme, "CN6_TIPO")
aAdd(aCposPyme, "CN6_ATUCAU")
aAdd(aCposPyme, "CN6_FONTE")
aAdd(aCposPyme, "CN7_FILIAL")
aAdd(aCposPyme, "CN7_CODIGO")
aAdd(aCposPyme, "CN7_DESCRI")
aAdd(aCposPyme, "CN7_DATA")
aAdd(aCposPyme, "CN7_COMPET")
aAdd(aCposPyme, "CN7_VLREAL")
aAdd(aCposPyme, "CN7_VLPROJ")
aAdd(aCposPyme, "CN7_TPPROJ")
aAdd(aCposPyme, "CN8_FILIAL")
aAdd(aCposPyme, "CN8_CODIGO")
aAdd(aCposPyme, "CN8_TPCAUC")
aAdd(aCposPyme, "CN8_DESCAU")
aAdd(aCposPyme, "CN8_CONTRA")
aAdd(aCposPyme, "CN8_REVISA")
aAdd(aCposPyme, "CN8_FORNEC")
aAdd(aCposPyme, "CN8_LOJA")
aAdd(aCposPyme, "CN8_NOME")
aAdd(aCposPyme, "CN8_CLIENT")
aAdd(aCposPyme, "CN8_LOJACL")
aAdd(aCposPyme, "CN8_NOMCLI")
aAdd(aCposPyme, "CN8_NUMDOC")
aAdd(aCposPyme, "CN8_DTENT")
aAdd(aCposPyme, "CN8_DTINVI")
aAdd(aCposPyme, "CN8_DTFIVI")
aAdd(aCposPyme, "CN8_BANCO")
aAdd(aCposPyme, "CN8_AGENCI")
aAdd(aCposPyme, "CN8_CONTA")
aAdd(aCposPyme, "CN8_DTBX")
aAdd(aCposPyme, "CN8_VLBX")
aAdd(aCposPyme, "CN8_CORREC")
aAdd(aCposPyme, "CN8_INDREJ")
aAdd(aCposPyme, "CN8_OBSERV")
aAdd(aCposPyme, "CN8_VLEFET")
aAdd(aCposPyme, "CN8_EMITEN")
aAdd(aCposPyme, "CN8_SALDO")
aAdd(aCposPyme, "CN8_TPABAT")
aAdd(aCposPyme, "CN8_PERCAB")
aAdd(aCposPyme, "CN8_VLRRET")
aAdd(aCposPyme, "CN8_TROCAD")
aAdd(aCposPyme, "CN8_TROCAO")
aAdd(aCposPyme, "CN8_MOEDA")
aAdd(aCposPyme, "CN8_DESCMO")
aAdd(aCposPyme, "CN8_DIACTB")
aAdd(aCposPyme, "CN8_NODIA")
aAdd(aCposPyme, "CN9_FILIAL")
aAdd(aCposPyme, "CN9_NUMERO")
aAdd(aCposPyme, "CN9_DTINIC")
aAdd(aCposPyme, "CN9_DTASSI")
aAdd(aCposPyme, "CN9_UNVIGE")
aAdd(aCposPyme, "CN9_VIGE")
aAdd(aCposPyme, "CN9_DTFIM")
aAdd(aCposPyme, "CN9_CLIENT")
aAdd(aCposPyme, "CN9_LOJACL")
aAdd(aCposPyme, "CN9_MOEDA")
aAdd(aCposPyme, "CN9_CONDPG")
aAdd(aCposPyme, "CN9_DESCPG")
aAdd(aCposPyme, "CN9_CODOBJ")
aAdd(aCposPyme, "CN9_TPCTO")
aAdd(aCposPyme, "CN9_VLINI")
aAdd(aCposPyme, "CN9_VLATU")
aAdd(aCposPyme, "CN9_INDICE")
aAdd(aCposPyme, "CN9_INDDES")
aAdd(aCposPyme, "CN9_FLGREJ")
aAdd(aCposPyme, "CN9_REVISA")
aAdd(aCposPyme, "CN9_FLGCAU")
aAdd(aCposPyme, "CN9_TPCAUC")
aAdd(aCposPyme, "CN9_MINCAU")
aAdd(aCposPyme, "CN9_DTENCE")
aAdd(aCposPyme, "CN9_TIPREV")
aAdd(aCposPyme, "CN9_REVATU")
aAdd(aCposPyme, "CN9_SALDO")
aAdd(aCposPyme, "CN9_MOTPAR")
aAdd(aCposPyme, "CN9_DTFIMP")
aAdd(aCposPyme, "CN9_DTREIN")
aAdd(aCposPyme, "CN9_CODJUS")
aAdd(aCposPyme, "CN9_CODCLA")
aAdd(aCposPyme, "CN9_OBJCTO")
aAdd(aCposPyme, "CN9_DTREV")
aAdd(aCposPyme, "CN9_DTREAJ")
aAdd(aCposPyme, "CN9_VLREAJ")
aAdd(aCposPyme, "CN9_VLADIT")
aAdd(aCposPyme, "CN9_NUMTIT")
aAdd(aCposPyme, "CN9_ALTCLA")
aAdd(aCposPyme, "CN9_JUSTIF")
aAdd(aCposPyme, "CN9_VLMEAC")
aAdd(aCposPyme, "CN9_TXADM")
aAdd(aCposPyme, "CN9_FORMA")
aAdd(aCposPyme, "CN9_DTENTR")
aAdd(aCposPyme, "CN9_LOCENT")
aAdd(aCposPyme, "CN9_CODENT")
aAdd(aCposPyme, "CN9_DESLOC")
aAdd(aCposPyme, "CN9_DESFIN")
aAdd(aCposPyme, "CN9_CONTFI")
aAdd(aCposPyme, "CN9_DTINPR")
aAdd(aCposPyme, "CN9_PERPRO")
aAdd(aCposPyme, "CN9_UNIPRO")
aAdd(aCposPyme, "CN9_VLRPRO")
aAdd(aCposPyme, "CN9_DTPROP")
aAdd(aCposPyme, "CN9_DTULST")
aAdd(aCposPyme, "CN9_DTINCP")
aAdd(aCposPyme, "CN9_SITUAC")
aAdd(aCposPyme, "CN9_DESCRI")
aAdd(aCposPyme, "CN9_END")
aAdd(aCposPyme, "CN9_MUN")
aAdd(aCposPyme, "CN9_BAIRRO")
aAdd(aCposPyme, "CN9_EST")
aAdd(aCposPyme, "CN9_ESTADO")
aAdd(aCposPyme, "CN9_ALCISS")
aAdd(aCposPyme, "CN9_INSSMO")
aAdd(aCposPyme, "CN9_INSSME")
aAdd(aCposPyme, "CN9_DIACTB")
aAdd(aCposPyme, "CN9_NODIA")
aAdd(aCposPyme, "CNA_FILIAL")
aAdd(aCposPyme, "CNA_CONTRA")
aAdd(aCposPyme, "CNA_NUMERO")
aAdd(aCposPyme, "CNA_REVISA")
aAdd(aCposPyme, "CNA_FORNEC")
aAdd(aCposPyme, "CNA_LJFORN")
aAdd(aCposPyme, "CNA_CLIENT")
aAdd(aCposPyme, "CNA_LOJACL")
aAdd(aCposPyme, "CNA_DTINI")
aAdd(aCposPyme, "CNA_VLTOT")
aAdd(aCposPyme, "CNA_SALDO")
aAdd(aCposPyme, "CNA_TIPPLA")
aAdd(aCposPyme, "CNA_DTFIM")
aAdd(aCposPyme, "CNA_CRONOG")
aAdd(aCposPyme, "CNA_ESPEL")
aAdd(aCposPyme, "CNA_FLREAJ")
aAdd(aCposPyme, "CNA_DTMXMD")
aAdd(aCposPyme, "CNA_CRONCT")
aAdd(aCposPyme, "CNA_VLCOMS")
aAdd(aCposPyme, "CNB_FILIAL")
aAdd(aCposPyme, "CNB_NUMERO")
aAdd(aCposPyme, "CNB_REVISA")
aAdd(aCposPyme, "CNB_ITEM")
aAdd(aCposPyme, "CNB_PRODUT")
aAdd(aCposPyme, "CNB_DESCRI")
aAdd(aCposPyme, "CNB_UM")
aAdd(aCposPyme, "CNB_QUANT")
aAdd(aCposPyme, "CNB_REALI")
aAdd(aCposPyme, "CNB_DTREAL")
aAdd(aCposPyme, "CNB_VLTOTR")
aAdd(aCposPyme, "CNB_VLUNIT")
aAdd(aCposPyme, "CNB_VLTOT")
aAdd(aCposPyme, "CNB_DESC")
aAdd(aCposPyme, "CNB_VLDESC")
aAdd(aCposPyme, "CNB_CODMEN")
aAdd(aCposPyme, "CNB_DTANIV")
aAdd(aCposPyme, "CNB_CONORC")
aAdd(aCposPyme, "CNB_CONTRA")
aAdd(aCposPyme, "CNB_DTCAD")
aAdd(aCposPyme, "CNB_DTPREV")
aAdd(aCposPyme, "CNB_QTDMED")
aAdd(aCposPyme, "CNB_CONTA")
aAdd(aCposPyme, "CNB_PERC")
aAdd(aCposPyme, "CNB_RATEIO")
aAdd(aCposPyme, "CNB_TIPO")
aAdd(aCposPyme, "CNB_ITSOMA")
aAdd(aCposPyme, "CNB_PRCORI")
aAdd(aCposPyme, "CNB_QTDORI")
aAdd(aCposPyme, "CNB_QTRDAC")
aAdd(aCposPyme, "CNB_QTRDRZ")
aAdd(aCposPyme, "CNB_QTREAD")
aAdd(aCposPyme, "CNB_VLREAD")
aAdd(aCposPyme, "CNB_VLRDGL")
aAdd(aCposPyme, "CNB_PERCAL")
aAdd(aCposPyme, "CNB_FILHO")
aAdd(aCposPyme, "CNB_SLDMED")
aAdd(aCposPyme, "CNB_NUMSC")
aAdd(aCposPyme, "CNB_ITEMSC")
aAdd(aCposPyme, "CNB_QTDSOL")
aAdd(aCposPyme, "CNB_SLDREC")
aAdd(aCposPyme, "CNB_FLGCMS")
aAdd(aCposPyme, "CNC_FILIAL")
aAdd(aCposPyme, "CNC_NUMERO")
aAdd(aCposPyme, "CNC_CODIGO")
aAdd(aCposPyme, "CNC_LOJA")
aAdd(aCposPyme, "CNC_NOME")
aAdd(aCposPyme, "CND_FILIAL")
aAdd(aCposPyme, "CND_NUMMED")
aAdd(aCposPyme, "CND_CONTRA")
aAdd(aCposPyme, "CND_REVISA")
aAdd(aCposPyme, "CND_FORNEC")
aAdd(aCposPyme, "CND_LJFORN")
aAdd(aCposPyme, "CND_CLIENT")
aAdd(aCposPyme, "CND_LOJACL")
aAdd(aCposPyme, "CND_VLTOT")
aAdd(aCposPyme, "CND_TOTADT")
aAdd(aCposPyme, "CND_RETCAC")
aAdd(aCposPyme, "CND_MOEDA")
aAdd(aCposPyme, "CND_DTINIC")
aAdd(aCposPyme, "CND_DTFIM")
aAdd(aCposPyme, "CND_VLMEAC")
aAdd(aCposPyme, "CND_VLSALD")
aAdd(aCposPyme, "CND_OBS")
aAdd(aCposPyme, "CND_DTVENC")
aAdd(aCposPyme, "CND_DATAIN")
aAdd(aCposPyme, "CND_DATAFI")
aAdd(aCposPyme, "CND_ZERO")
aAdd(aCposPyme, "CND_CODOBS")
aAdd(aCposPyme, "CND_COMPET")
aAdd(aCposPyme, "CND_CONDPG")
aAdd(aCposPyme, "CND_DESCCP")
aAdd(aCposPyme, "CND_VLCONT")
aAdd(aCposPyme, "CND_VLADIT")
aAdd(aCposPyme, "CND_VLREAJ")
aAdd(aCposPyme, "CND_VLGER")
aAdd(aCposPyme, "CND_NUMERO")
aAdd(aCposPyme, "CND_TIPPLA")
aAdd(aCposPyme, "CND_DESCTP")
aAdd(aCposPyme, "CND_MEDRET")
aAdd(aCposPyme, "CND_RETIFI")
aAdd(aCposPyme, "CND_FLREAJ")
aAdd(aCposPyme, "CND_VLPREV")
aAdd(aCposPyme, "CND_DESCME")
aAdd(aCposPyme, "CND_ALCAPR")
aAdd(aCposPyme, "CND_APROV")
aAdd(aCposPyme, "CND_PARCEL")
aAdd(aCposPyme, "CND_AUTFRN")
aAdd(aCposPyme, "CNE_FILIAL")
aAdd(aCposPyme, "CNE_TIPO")
aAdd(aCposPyme, "CNE_ITEM")
aAdd(aCposPyme, "CNE_PRODUT")
aAdd(aCposPyme, "CNE_DESCRI")
aAdd(aCposPyme, "CNE_QTDSOL")
aAdd(aCposPyme, "CNE_QTAMED")
aAdd(aCposPyme, "CNE_QUANT")
aAdd(aCposPyme, "CNE_PERC")
aAdd(aCposPyme, "CNE_VLUNIT")
aAdd(aCposPyme, "CNE_VLTOT")
aAdd(aCposPyme, "CNE_PDESC")
aAdd(aCposPyme, "CNE_VLDESC")
aAdd(aCposPyme, "CNE_DTANIV")
aAdd(aCposPyme, "CNE_CONTRA")
aAdd(aCposPyme, "CNE_DTENT")
aAdd(aCposPyme, "CNE_REVISA")
aAdd(aCposPyme, "CNE_NUMERO")
aAdd(aCposPyme, "CNE_NUMMED")
aAdd(aCposPyme, "CNE_ITSOMA")
aAdd(aCposPyme, "CNE_QTRETI")
aAdd(aCposPyme, "CNE_PEDIDO")
aAdd(aCposPyme, "CNE_FLGCMS")
aAdd(aCposPyme, "CNF_FILIAL")
aAdd(aCposPyme, "CNF_NUMERO")
aAdd(aCposPyme, "CNF_CONTRA")
aAdd(aCposPyme, "CNF_PARCEL")
aAdd(aCposPyme, "CNF_COMPET")
aAdd(aCposPyme, "CNF_VLPREV")
aAdd(aCposPyme, "CNF_VLREAL")
aAdd(aCposPyme, "CNF_SALDO")
aAdd(aCposPyme, "CNF_DTVENC")
aAdd(aCposPyme, "CNF_PRUMED")
aAdd(aCposPyme, "CNF_MAXPAR")
aAdd(aCposPyme, "CNF_REVISA")
aAdd(aCposPyme, "CNF_PERANT")
aAdd(aCposPyme, "CNF_DTREAL")
aAdd(aCposPyme, "CNF_TXMOED")
aAdd(aCposPyme, "CNF_PERIOD")
aAdd(aCposPyme, "CNF_DIAPAR")
aAdd(aCposPyme, "CNG_FILIAL")
aAdd(aCposPyme, "CNG_CONTRA")
aAdd(aCposPyme, "CNG_DATA")
aAdd(aCposPyme, "CNG_HORA")
aAdd(aCposPyme, "CNG_DESCRI")
aAdd(aCposPyme, "CNG_VALOR")
aAdd(aCposPyme, "CNG_DOC")
aAdd(aCposPyme, "CNG_SERIE")
aAdd(aCposPyme, "CNG_FORNEC")
aAdd(aCposPyme, "CNG_LOJA")
aAdd(aCposPyme, "CNG_TIPO")
aAdd(aCposPyme, "CNG_NUMMED")
aAdd(aCposPyme, "CNH_FILIAL")
aAdd(aCposPyme, "CNH_NUMERO")
aAdd(aCposPyme, "CNH_CODIGO")
aAdd(aCposPyme, "CNH_DESCRI")
aAdd(aCposPyme, "CNI_FILIAL")
aAdd(aCposPyme, "CNI_CODIGO")
aAdd(aCposPyme, "CNI_ITEM")
aAdd(aCposPyme, "CNI_DATA")
aAdd(aCposPyme, "CNI_NOTA")
aAdd(aCposPyme, "CNI_SERIE")
aAdd(aCposPyme, "CNI_VLRNF")
aAdd(aCposPyme, "CNI_VLRCAU")
aAdd(aCposPyme, "CNJ_FILIAL")
aAdd(aCposPyme, "CNJ_SITUAC")
aAdd(aCposPyme, "CNJ_TPDOC")
aAdd(aCposPyme, "CNJ_DESCTD")
aAdd(aCposPyme, "CNJ_TPCTO")
aAdd(aCposPyme, "CNJ_DESCTC")
aAdd(aCposPyme, "CNK_FILIAL")
aAdd(aCposPyme, "CNK_CODIGO")
aAdd(aCposPyme, "CNK_DESCRI")
aAdd(aCposPyme, "CNK_CONTRA")
aAdd(aCposPyme, "CNK_TPDOC")
aAdd(aCposPyme, "CNK_DTEMIS")
aAdd(aCposPyme, "CNK_DTVALI")
aAdd(aCposPyme, "CNK_OBS")
aAdd(aCposPyme, "CNL_CODIGO")
aAdd(aCposPyme, "CNL_FILIAL")
aAdd(aCposPyme, "CNL_DESCRI")
aAdd(aCposPyme, "CNL_LMTAVS")
aAdd(aCposPyme, "CNM_FILIAL")
aAdd(aCposPyme, "CNM_CONTRA")
aAdd(aCposPyme, "CNM_FORNEC")
aAdd(aCposPyme, "CNM_LOJA")
aAdd(aCposPyme, "CNM_NOME")
aAdd(aCposPyme, "CNM_AVALIA")
aAdd(aCposPyme, "CNM_CDAVAL")
aAdd(aCposPyme, "CNM_NOTA")
aAdd(aCposPyme, "CNM_DTAVAL")
aAdd(aCposPyme, "CNM_SITUAC")
aAdd(aCposPyme, "CNN_FILIAL")
aAdd(aCposPyme, "CNN_CONTRA")
aAdd(aCposPyme, "CNN_USRCOD")
aAdd(aCposPyme, "CNN_GRPCOD")
aAdd(aCposPyme, "CNN_TRACOD")
aAdd(aCposPyme, "CNO_FILIAL")
aAdd(aCposPyme, "CNO_CODTRA")
aAdd(aCposPyme, "CNO_DESCRI")
aAdd(aCposPyme, "CNO_DSCSPA")
aAdd(aCposPyme, "CNO_DSCENG")
aAdd(aCposPyme, "CNO_CODPAI")
aAdd(aCposPyme, "CNP_FILIAL")
aAdd(aCposPyme, "CNP_CODIGO")
aAdd(aCposPyme, "CNP_DESCRI")
aAdd(aCposPyme, "CNP_FLGPED")
aAdd(aCposPyme, "CNQ_FILIAL")
aAdd(aCposPyme, "CNQ_TPDESC")
aAdd(aCposPyme, "CNQ_DESCRI")
aAdd(aCposPyme, "CNQ_CONTRA")
aAdd(aCposPyme, "CNQ_NUMMED")
aAdd(aCposPyme, "CNQ_VALOR")
aAdd(aCposPyme, "CNR_FILIAL")
aAdd(aCposPyme, "CNR_NUMMED")
aAdd(aCposPyme, "CNR_TIPO")
aAdd(aCposPyme, "CNR_DESCRI")
aAdd(aCposPyme, "CNR_VALOR")
aAdd(aCposPyme, "CNR_MODO")
aAdd(aCposPyme, "CNR_FLGPED")
aAdd(aCposPyme, "CNS_FILIAL")
aAdd(aCposPyme, "CNS_CONTRA")
aAdd(aCposPyme, "CNS_REVISA")
aAdd(aCposPyme, "CNS_CRONOG")
aAdd(aCposPyme, "CNS_PARCEL")
aAdd(aCposPyme, "CNS_PLANI")
aAdd(aCposPyme, "CNS_ITEM")
aAdd(aCposPyme, "CNS_PRODUT")
aAdd(aCposPyme, "CNS_DESCRI")
aAdd(aCposPyme, "CNS_PRVQTD")
aAdd(aCposPyme, "CNS_RLZQTD")
aAdd(aCposPyme, "CNS_SLDQTD")
aAdd(aCposPyme, "CNS_DISTSL")
aAdd(aCposPyme, "CNS_TOTQTD")
aAdd(aCposPyme, "CNT_FILIAL")
aAdd(aCposPyme, "CNT_CONTRA")
aAdd(aCposPyme, "CNT_NUMMED")
aAdd(aCposPyme, "CNT_FORNEC")
aAdd(aCposPyme, "CNT_LJFORN")
aAdd(aCposPyme, "CNT_CLIENT")
aAdd(aCposPyme, "CNT_LOJACL")
aAdd(aCposPyme, "CNT_DTMED")
aAdd(aCposPyme, "CNT_VLRET")
aAdd(aCposPyme, "CNT_VLBX")
aAdd(aCposPyme, "CNT_DTBX")
aAdd(aCposPyme, "CNT_HIST")
aAdd(aCposPyme, "CNU_FILIAL")
aAdd(aCposPyme, "CNU_CONTRA")
aAdd(aCposPyme, "CNU_CODVD")
aAdd(aCposPyme, "CNU_PERCCM")
aAdd(aCposPyme, "CNV_FILIAL")
aAdd(aCposPyme, "CNV_NUMERO")
aAdd(aCposPyme, "CNV_CONTRA")
aAdd(aCposPyme, "CNV_REVISA")
aAdd(aCposPyme, "CNV_PLANIL")
aAdd(aCposPyme, "CNV_TXMOED")
aAdd(aCposPyme, "CNV_VRCAMB")
aAdd(aCposPyme, "CNV_CONTA")
aAdd(aCposPyme, "CNV_PERIOD")
aAdd(aCposPyme, "CNV_DIAPAR")		
aAdd(aCposPyme, "CNW_FILIAL")
aAdd(aCposPyme, "CNW_CONTRA")
aAdd(aCposPyme, "CNW_REVISA")
aAdd(aCposPyme, "CNW_NUMERO")
aAdd(aCposPyme, "CNW_PARCEL")
aAdd(aCposPyme, "CNW_COMPET")
aAdd(aCposPyme, "CNW_DTPREV")
aAdd(aCposPyme, "CNW_VLPREV")
aAdd(aCposPyme, "CNW_HIST")
aAdd(aCposPyme, "CNW_CC")
aAdd(aCposPyme, "CNW_DTLANC")
aAdd(aCposPyme, "CNW_ITEMCT")
aAdd(aCposPyme, "CNW_CLVL")
aAdd(aCposPyme, "CNW_FLGAPR")
aAdd(aCposPyme, "CNX_FILIAL")
aAdd(aCposPyme, "CNX_NUMERO")
aAdd(aCposPyme, "CNX_CONTRA")
aAdd(aCposPyme, "CNX_NUMMED")
aAdd(aCposPyme, "CNX_FORNEC")
aAdd(aCposPyme, "CNX_LJFORN")
aAdd(aCposPyme, "CNX_CLIENT")
aAdd(aCposPyme, "CNX_LOJACL")
aAdd(aCposPyme, "CNX_VLADT")
aAdd(aCposPyme, "CNX_DTADT")
aAdd(aCposPyme, "CNX_PREFIX")
aAdd(aCposPyme, "CNX_NUMTIT")
aAdd(aCposPyme, "CNY_FILIAL")
aAdd(aCposPyme, "CNY_CONTRA")
aAdd(aCposPyme, "CNY_REVISA")
aAdd(aCposPyme, "CNY_NUMMED")
aAdd(aCposPyme, "CNY_VLBAIX")
aAdd(aCposPyme, "CNY_NUMTIT")
aAdd(aCposPyme, "CNY_PREFIX")
aAdd(aCposPyme, "CNY_PARCEL")
aAdd(aCposPyme, "CNY_TIPO")
aAdd(aCposPyme, "CNY_FORNEC")
aAdd(aCposPyme, "CNY_LOJA")
aAdd(aCposPyme, "CNY_CLIENT")
aAdd(aCposPyme, "CNY_LOJACL")

dbSelectArea("SX3")
dbSetOrder(2)
For nX := 1 To Len(aCposPyme)
	dbSeek(aCposPyme[nX])
	RecLock("SX3",.F.)
	X3_PYME := "S"
	MsUnLock()
Next nX

RestArea(aAreaSX3)
Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX6  |Autor ³  Eduardo Dias        ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilitar Parametros para Protheus Start (PYME) 	    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD19                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX6()

Local aAreaSX6	:= SX6->(GetArea())
Local nX := 0
Local aParPyme := {}
Local cTexto 	:= ""

           
aAdd(aParPyme,"MV_2DUPREF")
aAdd(aParPyme,"MV_ATUGCT")
aAdd(aParPyme,"MV_CAUCHEJ")
aAdd(aParPyme,"MV_CAUCHES")
aAdd(aParPyme,"MV_CAUCHIJ")
aAdd(aParPyme,"MV_CAUCHIS")
aAdd(aParPyme,"MV_CAUCNAT")
aAdd(aParPyme,"MV_CAUCPRF")
aAdd(aParPyme,"MV_CNADIA")
aAdd(aParPyme,"MV_CNDOCBC")
aAdd(aParPyme,"MV_CNEXPMS")
aAdd(aParPyme,"MV_CNFVIGE")
aAdd(aParPyme,"MV_CNMDALC")
aAdd(aParPyme,"MV_CNMOEDA")
aAdd(aParPyme,"MV_CNNAT")
aAdd(aParPyme,"MV_CNNATAD")
aAdd(aParPyme,"MV_CNNATCL")
aAdd(aParPyme,"MV_CNPREAD")
aAdd(aParPyme,"MV_CNPRECL")
aAdd(aParPyme,"MV_CNPRECO")
aAdd(aParPyme,"MV_CNPREF")
aAdd(aParPyme,"MV_CNPROVI")
aAdd(aParPyme,"MV_CNRATE")
aAdd(aParPyme,"MV_CNREAJM")
aAdd(aParPyme,"MV_CNREALM")
aAdd(aParPyme,"MV_CNREDUP")
aAdd(aParPyme,"MV_CNRETNA")
aAdd(aParPyme,"MV_CNRETNF")
aAdd(aParPyme,"MV_CNRETPR")
aAdd(aParPyme,"MV_CNSITAL")
aAdd(aParPyme,"MV_CNSUGME")
aAdd(aParPyme,"MV_CNTDTIN")
aAdd(aParPyme,"MV_CNTTEMP")
aAdd(aParPyme,"MV_CNTVFOR")
aAdd(aParPyme,"MV_CNVLAMR")
aAdd(aParPyme,"MV_MEDDIAS")
aAdd(aParPyme,"MV_MEDPEND")
aAdd(aParPyme,"MV_PCOINTE")
aAdd(aParPyme,"MV_RESTCOM")

dbSelectArea("SX6")
dbSetOrder(1)
For nX := 1 To Len(aParPyme)
	IF dbSeek(xFilial("SX6")+aParPyme[nX])
		RecLock("SX6",.F.)
		X6_PYME := "S"
		MsUnLock()
	ENDIF
Next nX                   

RestArea(aAreaSX6)
Return cTexto
                 

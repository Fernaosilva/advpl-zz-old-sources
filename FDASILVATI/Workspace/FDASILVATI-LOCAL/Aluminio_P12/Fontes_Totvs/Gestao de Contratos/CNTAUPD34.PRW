#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "CNTAUPD34.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CNTAUPD34 ³ Autor ³Microsiga S/A          ³ Data ³ 02/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Habilita nos dicionarios SX2 e SX3 as Funcionalidades      ³±±
±±³	 		 ³ avaliacao de execucao de contratos.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
MAIN Function CNTAUPD34()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpr	   	:= {}

Private cTitulo    	:= STR0001	//"Update CNTAUPD34"
Private cAcao      	:= STR0002	//"Ajuste do módulo de Gestão de Contratos"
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

cApresenta := STR0005+PULALINHA	//" A rotina de atualização irá ajustar o dicionário de dados para permitir avaliação da execução do contrato."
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
cTerAceite += STR0015+PULALINHA	//"CONCESSÃO DE LICENÇA: A Microsiga lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da Atualização do módulo de gestão de contratos denominada GCTUPD30, eximindo-se de qualquer dado resultante da utilização deste."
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
				cTexto += STR0049+PULALINHA//"LOG do update CNTAUPD34" 
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX1              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := OemToAnsi("Atualizando SX1")
			GCTUP34Help()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX2              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0051
			GCTUP34SX2()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX3              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ               
			oAtuTotal:cCaption := STR0052
			GCTUP34SX3()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX6              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0053
			GCTUP34SX6()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX7              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0083
			GCTUP34SX7()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SXB              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Consultas Padroes..."
			GCT34SXB()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando os indices (SIX)            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0051
			GCTUP34SIX()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			oAtuTotal:cCaption := STR0050//"Atualizando estrutura do banco de dados"
		
			If len(aArqUpd) > 0
				nAtuParci       := 1
				oMtParci:nTotal := Len(aArqUpd)+1
			EndIf

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					If !lUpdAuto
						Alert(__GetX31Trace())
						Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					Endif
					cTexto += STR0030+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX
			
		  	oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SIX³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SIX(lUnico)

Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''    

Default lUnico  := .F.

//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSIX com os indices a serem criados. Utilize a mesma ordem indicada na      ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut	 := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{"COA","1","COA_FILIAL+COA_AVALIA+COA_CONTRA+COA_REVISA","Cod.Avaliac + Contrato + Revisao","Cod. Evaluac. + Contracto + Revision","Assessm. Cod. + Contract + Review","S","","","S"})
aAdd(aSIX,{"COA","2","COA_FILIAL+COA_CONTRA+COA_REVISA+COA_AVALIA","Contrato + Revisao + Cod.Avaliac","Contracto + Revision + Cod. Evaluac.","Contract + Review + Assessm. Cod.","S","","","S"})
aAdd(aSIX,{"COA","3","COA_FILIAL+COA_CONTRA+COA_REVISA+COA_PRODUT","Contrato + Revisao + Produto","Contrato + Revisao + Produto","Contrato + Revisao + Produto","S","","","S"})
aAdd(aSIX,{"COA","4","COA_FILIAL+COA_CONTRA+COA_REVISA+COA_CONCEI+COA_OCORRE+COA_PRODUT","Contrato + Revisao + Conceito + Ocorrencia + Produto","Contrato + Revisao + Conceito + Ocorrencia + Produto","Contrato + Revisao + Conceito + Ocorrencia + Produto","S","","","S"})
aAdd(aSIX,{"COA","5","COA_FILIAL+COA_CONTRA+COA_REVISA+COA_OCORRE+COA_CONCEI+COA_PRODUT","Contrato + Revisao + Ocorrencia + Conceito + Produto","Contrato + Revisao + Ocorrencia + Conceito + Produto","Contrato + Revisao + Ocorrencia + Conceito + Produto","S","","","S"})
aAdd(aSIX,{"COA","6","COA_FILIAL+COA_CONTRA+COA_REVISA+COA_PLANIL+COA_ITEM+COA_PRODUT","Nr. Contrato + Revisao + Nr. Planilha + Nro do Item + Cod. Produto","Nr. Contrato + Revision + Nº Planilla + No.del Item + Cod. Product","Contract No. + Review + Spreadsh. Nr + Item + Product Code","S","","","N"})
aAdd(aSIX,{"COB","1","COB_FILIAL+COB_OCORRE+COB_DESCRI","Ocorrencia + Descricao","Ocurrencia + Descripcion","Occurence + Description","S","","","S"})
aAdd(aSIX,{"COB","2","COB_FILIAL+COB_DESCRI","Descricao","Descripcion","Description","S","","","S"})
	
 
If !lUnico
	dbSelectArea("SIX")
	dbSetOrder(1)
	
	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If !dbSeek(aSIX[i,1]+aSIX[i,2])
				lNew:= .T.
			Else
				lNew:= .F.
			EndIf
			
			If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
				aAdd(aArqUpd,aSIX[i,1])		
				lSIX := .T.
				If !(aSIX[i,1]$cAlias)
					cAlias += aSIX[i,1]+"/"
				EndIf
		
				RecLock("SIX",lNew)
				For j:=1 To Len(aSIX[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					EndIf
				Next j
				dbCommit()        
				MsUnLock()
			EndIf
			
			IncProc(OemToAnsi(STR0027))
		EndIf
	Next i
	
	If lSIX
		cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
	EndIf     
EndIf

Return aSIX


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34Hel³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34Help()

Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''                                                                                                                                                                                                                              
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX1 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
			"X1_GSC","X1_VALID","X1_VAR01","","","","","","","","","","","","","","","","","","","","","","","","","X1_F3"}

Aadd(aSX1,{"CNTA180   ","01","Contrato de ?"   ,"¿De Contrato ?"  ,"Contract from ?"  ,"MV_CH1","C",15,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","CN9001"})
Aadd(aSX1,{"CNTA180   ","02","Contrato ate ?"  ,"¿A Contrato ?"   ,"Contract to ?"    ,"MV_CH2","C",15,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","CN9001"})
Aadd(aSX1,{"CNTA180   ","03","Ocorrencia de ?" ,"¿De Ocurrencia ?","Occurrence from ?","MV_CH3","C",06,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","COB"})
Aadd(aSX1,{"CNTA180   ","04","Ocorrencia ate ?","¿A Ocurrencia ?" ,"Occurrence to ?"  ,"MV_CH4","C",06,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","COB"})

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !dbSeek(aSX1[i,1]+aSX1[i,2])
		lSX1	:= .T.
		RecLock("SX1",.T.)
		For j:=1 To Len(aSX1[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
			EndIf
		Next j
  
		dbCommit()        
		MsUnLock()
		IncProc(OemToAnsi("Bem-Vindo!"))
	EndIf
Next i

If lSX1
	cTexto := "Perguntas Atualizados... "+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SX2³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SX2(lUnico)

Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome               

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXS com os arquivos a serem criadas. Utilize a mesma ordem indicada na     ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria tabela do cronograma fisico     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx2,{"COA","\DATA\","COA990","Avaliacao de Contratos","","","","E",0,"","","N"})
aAdd(aSx2,{"COB","\DATA\","COB990","Tipos de Ocorrencia"   ,"","","","E",0,"","","N"})

dbSelectArea("SX2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->( dbSeek("CN9"))
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO 

If !lUnico
	For i:= 1 To Len(aSX2)
		If !Empty(aSX2[i][1])
			If !dbSeek(aSX2[i,1])
				lSX2	:= .T.
				If !(aSX2[i,1]$cAlias)
					cAlias += aSX2[i,1]+"/"
				EndIf
				RecLock("SX2",.T.)
				For j:=1 To Len(aSX2[i])
					If FieldPos(aEstrut[j]) > 0
						FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
					EndIf
				Next j
				SX2->X2_PATH    := cPath
				SX2->X2_ARQUIVO := aSX2[i,1]+cNome
				SX2->X2_MODO    := cModo
				dbCommit()
				MsUnLock()
				IncProc(OemToAnsi(STR0029))
			EndIf
		EndIf
	Next i      
EndIf

Return aSx2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SX3³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SX3(lUnico)

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cOrdem	:= ''  
Local cAlias 	:= ''   
Local aHelpPor	:= {}
Local lRet     := .F.
Local nTamFilial:= TamSX3("E2_FILIAL")[1]
Local nTamProd := TamSX3("B1_COD")[1]
Local aSX3Copia := {}      

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

lRet := .F.


// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
// 1-campo filial
// 2-campo obrigatorio
// 3-campo nao usado
// 4-campo usado nao obrigatorio
aSX3Copia := {	{"CN9_FILIAL"}, {"CN9_NUMERO"}, {"E2_VRETPIS"},{"CN9_ESTADO"},{"B1_LOCPAD"},{"CN9_CODOBJ"}}

SX3->( DbSetOrder(2) )
For i := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[i,1]) )
	Aadd( aSX3Copia[i], SX3->X3_USADO )
	Aadd( aSX3Copia[i], SX3->X3_RESERV )
Next

//Controle de Avaliacao de andamento de contratos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ COA - Cadastro de Avbaliacao de Contratos         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                                                                                                                                                                                        				                                                      23        24        25        ,26                                                                    ,33       ,34
//	  X3_ARQUIVO,X3_ORDEM,X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA,X3_TITENG	  ,X3_DESCRIC				 ,X3_DESCSPA					 ,X3_DESCENG		   ,X3_PICTURE ,X3_VALID			 ,X3_USADO		   ,X3_RELACAO																		,X3_F3,X3_NIVEL	,X3_RESERV,X3_CHECK	,X3_TRIGGER,X3_PROPRI,X3_BROWSE,X3_VISUAL,X3_CONTEXT,X3_OBRIGAT,X3_VLDUSER,X3_CBOX,X3_CBOXSPA,X3_CBOXENG,X3_PICTVAR,X3_WHEN,X3_INIBRW,X3_GRPSXG,X3_FOLDER,X3_PYME,X3_CONDSQL,X3_CHKSQL
//		   1	,2	 ,3			  ,4  ,5		  ,6,7			   ,8			  ,9			  ,10						 ,11							 ,12				   ,13		   ,14					 ,15               ,16                                    											,17    18       ,19       ,20       ,21 ,22,23 ,24 ,25 ,26                  ,33,34
AAdd(aSx3,{"COA","01","COA_FILIAL","C", nTamFilial,0,"Filial"	   ,"Sucursal"    ,"Branch"       ,"Filial do Sistema"		 ,"Sucursal"			 		 ,"Branch"			   ,""	   	   ,""					 ,"€€€€€€€€€€€€€€€",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","" ,"R","","","","","","","","","033","","S","",""})
AAdd(aSx3,{"COA","02","COA_AVALIA","C",	   		10,0,"Cod.Avaliac.","Cod.Evaluac.","Assessm. Cod.","Codigo da Avaliacao" 	 ,"Codigo de Evaluacion" 		 ,"Assessment Conde"   ,"@!"	   ,"ExistChav('COA',,1)","€€€€€€€€€€€€€€ ",""																				,""	  ,1		,"…€"	  ,""		,"" ,"","S","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","03","COA_CONTRA","C",			15,0,"Nr. Contrato","Nr. Contrato","Contract Nr." ,"Numero do Contrato"  	 ,"Numero del Contrato"  		 ,"Contract Number"	   ,"@!"	   ,"ExistChav('CN9',,1) .And. FreeForUse('CTG',M->CTG_CALEND)","€€€€€€€€€€€€€€€",""										,""	  ,1		,"†€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","04","COA_REVISA","C",			 3,0,"Revisao"	   ,"Revision"    ,"Review"		  ,"Seq. Revisao do Contrato","Secuencia de Revision"		 ,"Sequence Review"	   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€€",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","S","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","05","COA_CONDPG","C",			 3,0,"Cond. Pagto.","Cond.Pago"   ,"Payt.Cond."	  ,"Condicao de Pagamento"   ,"Condicion de Pago"    		 ,"Payment Term"	   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","06","COA_DTINI" ,"D",			 8,0,"Dt. Inicial" ,"Fch. Inicial","Start Date"	  ,"Data Inicial do Contrato","Fecha de inicio del Contracto","Term Start Date"	   ,""  	   ,""					 ,"€€€€€€€€€€€€€€ ",""						 														,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","07","COA_DTFIM" ,"D",			 8,0,"Dt. Final"   ,"Fch. Final"  ,"End Date"	  ,"Data Final do Contrato"  ,"Fecha final del Contracto"	 ,"Term End Date"	   ,""  	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","08","COA_VIGENC","N",			 6,0,"Vigencia"	   ,"Validez"     ,"Validity"	  ,"Vigencia do Contrato"	 ,"Validez del Contracto"		 ,"Term Validity"	   ,"@E 999999",""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","09","COA_UNDVIG","C",			 1,0,"Und.Vigencia","unid.Validez","Validity Unit","Unidade de Vigencia"	 ,"Unidade de Validez"			 ,"Validity Unit"      ,"@!"	   ,"Pertence('1234')"   ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","1=Dias;2=Meses;3=Anos;4=Indeterminada","1=Dias;2=Meses;3=Años;4=Indeterminada","1=Days;2=Monthly;3=Years;4=Indeterminate","","","","","","S","",""})
AAdd(aSx3,{"COA","10","COA_TPPLAN","C",			 3,0,"Tipo Plan."  ,"Tipo"        ,"Type" 		  ,"Tipo de Planilha"		 ,"Tipo de Planilla"			 ,"Worksheet Type"	   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","11","COA_PLANIL","C",			 6,0,"Nr. Planilha","Nr.Planilla" ,"Works Nr."	  ,"Numero da Planilha"	     ,"Numero de la Planilla"		 ,"Worksheet Number"   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"…€"	  ,""		,"" ,"","S","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","12","COA_ITEM"  ,"C",			 3,0,"Nro do Item" ,"No.del Item" ,"Item Nr."	  ,"Numero do Item"			 ,"Numero del item"				 ,"Item Number"		   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€€",""																				,""	  ,1		,"†€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""	 ,"","S","",""})
AAdd(aSx3,{"COA","13","COA_PRODUT","C",	nTamProd,0,"Cod. Produto","Producto"    ,"Product"	  ,"Codigo do Produto"		 ,"Codigo del Producto"			 ,"Product Code"	   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"„€"	  ,""		,"" ,"","S","V","R","","","","","","","","","030","","S","",""})
AAdd(aSx3,{"COA","14","COA_DESPRO","C",			30,0,"Desc.Produto","Desc Prod"   ,"Prod Desc"	  ,"Descricao do Produto"	 ,"Descripcion del Producto"	 ,"Product Description","@!"	   ,""					 ,"€€€€€€€€€€€€€€ ","Posicione('SB1',1,xFilial('SB1')+COA->COA_PRODUT,'B1_DESC')" 					,""	  ,1		,"„€"	  ,""		,"" ,"","S","V","V","","","","","","","","Posicione('SB1',1,xFilial('SB1')+COA->COA_PRODUT,'B1_DESC')","","","S","",""})
AAdd(aSx3,{"COA","15","COA_USUARI","C",			 6,0,"Usuario Avl.","Usuario"     ,"User"	      ,"Usuario Avaliador"		 ,"Usuario"						 ,"User"			   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""	  ,1		,"‡€"	  ,""		,"" ,"","S","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","16","COA_CONCEI","C",			 1,0,"Conceito"	   ,"Concepto"    ,"Concept"	  ,"Conceito da Avaliacao"	 ,"Concepto"					 ,"Concept"			   ,"@!"	   ,"Pertence('1234')"	 ,"€€€€€€€€€€€€€€ ",""						 	 													,""	  ,1		,"…€"	  ,""		,"" ,"","N","A","R","","","1=Otimo;2=Bom;3=Regular;4=Pessimo","1=Optimo;2=Bueno;3=Regular;4=Terrible","1=Optimum;2=Good;3=Regular;4=Terrible","","","","","","S","",""})
AAdd(aSx3,{"COA","17","COA_OCORRE","C",			 6,0,"Cod.Ocorrenc","Ocurrencia"  ,"Occurrence"	  ,"Codigo da Ocorrencia"	 ,"Ocurrencia"					 ,"Occurrence"		   ,"@!"	   ,"ExistCpo('COB')"	 ,"€€€€€€€€€€€€€€ ",""							 													,"COB",1		,"…€"	  ,""		,"S","","N","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","18","COA_DESOCO","C",			40,0,"Desc.Ocorren","Descripcion" ,"Description"  ,"Descricao da Ocorrencia" ,"Descripcion"					 ,"Description"		   ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ","IF(INCLUI,'',Posicione('COB',1,xFilial('COB')+COA->COA_OCORRE,'COB_DESCRI'))"	,""   ,1		,"—€"	  ,""		,"" ,"","N","V","V","","","","","","","","",""	 ,"","S","",""})
AAdd(aSx3,{"COA","19","COA_DTAVAL","D",			 8,0,"Dt.Avaliacao","Fch. Evaluac","Assessm.Dt"	  ,"Data da Avaliacao"		 ,"Fecha de Evaluation"			 ,"Assessment Date"	   ,""		   ,""				     ,"€€€€€€€€€€€€€€ ","DDATABASE"					 													,""	  ,1		,"…€"	  ,""		,"" ,"","N","V","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","20","COA_CODOBS","C",			 6,0,"Cod.Observac","Cod.Observac","Cod.Observac" ,"Codigo da Observacao"    ,"Codigo Observacao"			 ,"Codigo Observacao"  ,"@!"	   ,""					 ,"€€€€€€€€€€€€€€ ",""							 													,""   ,1		,"…€"	  ,""		,"" ,"","N","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COA","21","COA_OBSERV","M",			40,0,"Desc.Observ" ,"Observacion" , "Observation" ,"Observacao" 			 ,"Observacion"					 ,"Observation"		   ,""		   ,""					 ,"€€€€€€€€€€€€€€ ","IF(!INCLUI, MSMM(COA->COA_CODOBS), '')"										,""   ,1		,"…€"	  ,""		,"" ,"","N","A","R","","","","","","","","",""   ,"","S","",""})

aHelpPor := {"Código da Avaliação"}
aHelpEng := {"Evaluation Code"}
aHelpSpa := {"Codigo de Evaluacion"}
PutHelp("PCOA_AVALIA",aHelpPor,aHelpEng,aHelpSpa,.T.)
                                                     
aHelpPor := {"Codigo de Observacao da Avaliacao do ","Contrato"}
aHelpEng := {"Observation Code of Contract ","Evaluation"}
aHelpSpa := {"Codigo de Observacion de Evaluacion del ","Contrato"}
PutHelp("PCOA_CODOBS",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Conceito da Avaliacao","1=Otimo","2=Bom","3=Regular","4=Pessimo"}
aHelpEng := {"Evaluation Concept","1=Great","2=Good","3=Mediocre","4=Terrible"}
aHelpSpa := {"Concepto de Evaluacion","1=Optimo","2=Bueno","3=Regular","4=Pesimo"}
PutHelp("PCOA_CONCEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Condicao de Pagamento do Contrato"}
aHelpEng := {"Contract Payment Condition"}
aHelpSpa := {"Condicion de pago de contrato"}
PutHelp("PCOA_CONDPG",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Numero do Contrato"}
aHelpEng := {"Contract Number"}
aHelpSpa := {"Numero del Contrato"}
PutHelp("PCOA_CONTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Descricao da Ocorrencia"}
aHelpEng := {"Event Description"}
aHelpSpa := {"Descripcion de la Ocurrencia"}
PutHelp("PCOA_DESOCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Descricao do Produto"}
aHelpEng := {"Product description"}
aHelpSpa := {"Descripcion del Producto"}
PutHelp("PCOA_DESPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data da Avaliacao do Contrato"}
aHelpEng := {"Contract Evaluation Date"}
aHelpSpa := {"Fecha de evaluacion del contrato"}
PutHelp("PCOA_DTAVAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data Final do Contrato"}
aHelpEng := {"Contract Final Date"}
aHelpSpa := {"Fecha final del contrato"}
PutHelp("PCOA_DTFIM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data Inicial do Contrato"}
aHelpEng := {"Contract Initial Date"}
aHelpSpa := {"Fecha de inicio del contrato"}
PutHelp("PCOA_DTINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Filial do Sistema"}
aHelpEng := {"System Branch"}
aHelpSpa := {"Sucursal del Sistema"}
PutHelp("PCOA_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Número do item da planilha"}
aHelpEng := {"Worksheet Item Number"}
aHelpSpa := {"Numero del item de la planilla"}
PutHelp("PCOA_ITEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Observacao da Avaliacao"}
aHelpEng := {"Evaluation Note"}
aHelpSpa := {"Observacion de Evaluacion"}
PutHelp("PCOA_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo da Ocorrencia de Avaliacao do ","Contrato"}
aHelpEng := {"Evaluation Event Code of ","Worksheet Number"}
aHelpSpa := {"Codigo da Ocorrencia de Avaliacao do ", "contrato"}
PutHelp("PCOA_OCORRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Numero da Planilha"}
aHelpEng := {"Worksheet Number"}
aHelpSpa := {"Numero de la Planilla"}
PutHelp("PCOA_PLANIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo do Produto"}
aHelpEng := {"Product Code"}
aHelpSpa := {"Codigo del Producto"}
PutHelp("PCOA_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Sequencia de Revisao do Contrato"}
aHelpEng := {"Contract Revision Sequence"}
aHelpSpa := {"Secuencia de Revision de Contrato"}
PutHelp("PCOA_REVISA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Planilha"}
aHelpEng := {"Worksheet Type"}
aHelpSpa := {"Tipo de Planilla"}
PutHelp("PCOA_TPPLAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Unidade de Vigencia do Contrato","1=Dias","2=Meses","3=Anos","4=Indeterminada"}
aHelpEng := {"Contract Validity Unit","1=Days","2=Months","3=Years","4=Undetermined"}
aHelpSpa := {"Unidad de Vigencia del Contrato","1=Dias","2=Meses","3=Años","4=Indeterminada"}
PutHelp("PCOA_UNDVIG",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Usuario Avaliador do Contrato"}
aHelpEng := {"Contract Evaluator User"}
aHelpSpa := {"Usuario Evaluador del Contrato"}
PutHelp("PCOA_USUARI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Vigencia do Contrato"}
aHelpEng := {"Contract Validity"}
aHelpSpa := {"Vigencia del Contrato"}
PutHelp("PCOA_VIGENC",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ COB - Cadastro de tipos de Ocorrencias            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																											 			  X3_USADO                                         						BRW VIS CON OBR
AAdd(aSx3,{"COB","01","COB_FILIAL","C",nTamFilial,0,"Filial"	,"Sucursal"	  ,"Branch"		,"Filial do Sistema"      ,"Sucursal"   ,"Branch"	  ,""  ,""					 ,"€€€€€€€€€€€€€€€",""							 	,"",1,"†€","","","","" ,"" ,"" ,"","","","","","","","","033","","S","",""})
AAdd(aSx3,{"COB","02","COB_OCORRE","C",		    6,0,"Ocorrencia","Ocurrencia" ,"Occurrence" ,"Codigo da Ocorrencia"   ,"Ocurrencia" ,"Occurrence" ,"@!","ExistChav('COB',,1)","€€€€€€€€€€€€€€°","GetSXEnum('COB','COB_OCORRE')"	,"",1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"COB","03","COB_DESCRI","C",		   40,0,"Descricao" ,"Descripcion","Description","Descricao da Ocorrencia","Descripcion","Description","@!",""					 ,"€€€€€€€€€€€€€€ ",""							 	,"",1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})

aHelpPor := {"Filial do Sistema"}
aHelpEng := {"System Branch"}
aHelpSpa := {"Sucursal del Sistema"}
PutHelp("PCOB_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo da Ocorrencia"}
aHelpEng := {"Event Code"}
aHelpSpa := {"Event Description"}
PutHelp("PCOB_OCORRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Descricao da Ocorrencia"}
aHelpEng := {"Event Description"}
aHelpSpa := {"Descripcion de la Ocurrencia"}
PutHelp("PCOB_DESOCO",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CN9 - Contrato                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																																																	   		  BRW VIS CON OB
AAdd(aSx3,{"CN9","ZZ","CN9_PROGRA","C",01,0,"Prog. Aval.","Prog. Eva.","Prog. Ass." ,"Programacao da Avaliacao" ,"Programacion Evaluation"	    ,"Assessment Programming" ,"@!","Pertence('123456')"	 	,aSX3Copia[04,2],"",""	 ,1,aSX3Copia[04,3],"S","","","S","A","R","","","1=Quinzenal;2=Mensal;3=Bimestral;4=Trimestral;5=Semestral;6=Anual","1=Quincenal;2=Mensual;3=Bimestral;4=Trimestral;5=Semestral;6=Anual","1=Fortnightly;2=Monthly;3=Bimonthly;4=Quarterly;5=Semiannual;6=Annual","","GetNewPar('MV_USAAEC','2') == '1'","","","","S","",""})
AAdd(aSx3,{"CN9","ZZ","CN9_USUAVA","C",06,0,"Usr.Avalia","Usr.Evalua","Asses. Usr.","Usuario Avaliador"		   ,"Usuario de Evaluation"			,"Assessment User"		  ,"@!","UsrExist(M->CN9_USUAVA)"	,aSX3Copia[04,2],"","USR",1,aSX3Copia[04,3],"S","","","S","A","R","","","","","","","GetNewPar('MV_USAAEC', '2') == '1'","","","","S","",""})
AAdd(aSx3,{"CN9","ZZ","CN9_ULTAVA","D",08,0,"Ult.Aval." ,"Ult.Eval." ,"Last Asses.","Data da ultima avaliacao" ,"Fecha de la ultima evaluacion" ,"Date of last evaluation",""  ,""						 	,aSX3Copia[04,2],"",""	 ,1,aSX3Copia[04,3],"S","","","S","V","R","","","","","","",""									,"","","","S","",""})
AAdd(aSx3,{"CN9","ZZ","CN9_PROXAV","D",08,0,"Prox.Aval.","Prox.Eval.","Next Asses.","Data da proxima avaliacao","Fecha de la proxima evaluacion","Date of next assessment",""  ,""							,aSX3Copia[04,2],"",""	 ,1,aSX3Copia[04,3],"S","","","S","V","R","","","","","","",""									,"","","","S","",""})

aHelpPor := {"Programacao periodica da avaliacao ","do contrato"}
aHelpEng := {"Contract Evaluation Periodical Program "}
aHelpSpa := {"Programacion periodica de evaluacion ", "del contrato"}
PutHelp("PCN9_PROGRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Usuario avaliador do contrato"}
aHelpEng := {"Contract Evaluator User"}
aHelpSpa := {"Usuario Evaluador del Contrato"}
PutHelp("PCN9_USUAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data da ultima avaliacao do contrato"}
aHelpEng := {"Latest contract evaluation date"}
aHelpSpa := {"Fecha de ultima evaluacion del contrato"}
PutHelp("PCN9_ULTAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data da proxima avaliacao do contrato"}
aHelpEng := {"Next contract evaluation date"}
aHelpSpa := {"Fecha de la proxima evaluacion del contrato"}
PutHelp("PCN9_PROXAV",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNB - Item do Contrato                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("CNB"+"Z",.T.)
dbSkip(-1)
If !Eof() .And. SX3->X3_ARQUIVO == "CNB"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

AAdd(aSx3,{"CNB",cOrdem,"CNB_ULTAVA","D",8,0,"Ult.Aval." ,"Ult.Eval." ,"Last Asses.","Data da ultima avaliacao" ,"Fecha de la ultima evaluacion" ,"Date of last evaluation","","",aSX3Copia[04,2],"STOD('')","",1,aSX3Copia[04,3],"","","","S","V","R","","","","","","","","","","","S","",""})
cOrdem := Soma1(cOrdem)
AAdd(aSx3,{"CNB",cOrdem,"CNB_PROXAV","D",8,0,"Prox.Aval.","Prox.Eval.","Next Asses.","Data da proxima avaliacao","Fecha de la proxima evaluacion","Date of next assessment","","",aSX3Copia[04,2],"STOD('')","",1,aSX3Copia[04,3],"","","","S","V","R","","","","","","","","","","","S","",""})

aHelpPor := {"Data da ultima avaliacao do item"}
aHelpEng := {"Latest item evaluation date"}
aHelpSpa := {"Fecha de ultima evaluacion del item"}
PutHelp("PCNB_ULTAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data da proxima avaliacao do item"}
aHelpEng := {"Next item evaluation date"}
aHelpSpa := {"Fecha de ultima evaluacion del item"}
PutHelp("PCNB_PROXAV",aHelpPor,aHelpEng,aHelpSpa,.T.)

If !lUnico
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	For i:= 1 To Len(aSX3)
		If !Empty(aSX3[i][1])
			SX3->(dbSetOrder(2))
			If !dbSeek(aSX3[i,3])
				cAliasAtu := ""
				lSX3	:= .T.
				If !(aSX3[i,1]$cAlias)
					cAlias += aSX3[i,1]+"/"
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
				//Busco ultima ocorrencia do alias
				cSeqAtu := ProxSX3(aSX3[i][1],aSX3[i][3])
	
				RecLock("SX3",.T.)
				For j:=1 To Len(aSX3[i])
					If j == 2	//Ordem
						FieldPut(FieldPos(aEstrut[j]),cSeqAtu)				
					ElseIf FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				IncProc(OemToAnsi(STR0030))
			EndIf
		EndIf
	Next i
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	
	If lSX3
		cTexto := "Tabelas atualizadas : "+cAlias+CHR(13)+CHR(10)
	EndIf 
EndIf

Return aSX3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SX6³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SX6(lUnico)

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''                                                                                                                                                                                                                              
Local cAlias := ''  

Default lUnico := .F.
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX6 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

Aadd(aSX6,{"  ","MV_USRREL","C","Define os usuarios que poderao emitir o relatorio","Define que los usuarios pueden emitir el informe ","Defines which users can issue the assessment ","de avaliacao de contratos.","de evaluación de los contratos.","report of contracts.","","","","","","","S"})
Aadd(aSX6,{"  ","MV_USAAEC","C","Define o uso da Avaliacao de Execucao de Contratos","Define el uso de la evaluación del desempeño de los contratos ","Defines the use of performance assessment of Contracts ","(SIGAGCT). 1=SIM ou 2=Nao","(SIGAGCT). 1=Si ou 2=No","(SIGAGCT). 1=Yes ou 2=No","","","","1","1","1","S"})

If !lUnico
	dbSelectArea("SX6")
	dbSetOrder(1)
	For i:= 1 To Len(aSX6)
		If !Empty(aSX6[i][2])
			If !dbSeek(aSX6[i,1]+aSX6[i,2])
				lSX6	:= .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
				RecLock("SX6",.T.)
				For j:=1 To Len(aSX6[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
					EndIf
				Next j
		  
				dbCommit()        
				MsUnLock()
				IncProc(OemToAnsi(STR0032))
			EndIf
		EndIf
	Next i
	
	If lSX6
		cTexto := "Parametros Atualizados... "+cAlias+CHR(13)+CHR(10)
	EndIf   
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SX7³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SX7(lUnico)

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSX7	 := .F.  
  
Default lUnico := .F.

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

Aadd(aSX7,{"COA_OCORRE","001","COB->COB_DESCRI","COA_DESOCO","P","S","COB",1,"xFilial('COB')+M->(COA_OCORRE)","S",""})

If !lUnico
	ProcRegua(Len(aSX7))
	
	dbSelectArea("SX7")
	dbSetOrder(1)
	For i:= 1 To Len(aSX7)
		If !Empty(aSX7[i][1])
			If !dbSeek(aSX7[i,1]+aSX7[i,2])
				lSX7 := .T.
				If !(aSX7[i,1]$cAlias)
					cAlias += aSX7[i,1]+"/"
				EndIf
				RecLock("SX7",.T.)
				
				For j:=1 To Len(aSX7[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
					EndIf
				Next j
				
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Gatilhos...")
			EndIf
		EndIf
	Next i
	
	If lSX7
		cTexto := 'Gatilhos atualizados : '+cAlias+CRLF 
	EndIf        
EndIf

Return aSX7



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP34SXB³ Autor ³Mauricio Pequim Jr     ³ Data ³ 05/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP34SXB(lUnico)
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F. 

Default lUnico := .F.

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf
/*EXEMPLO AJUSTE SXB
Aadd(aSXB,{"AJ8","1","01","DB","Consulta Gerencial","Consulta Gerencial","Consulta Gerencial","AJ8"})
Aadd(aSXB,{"AJ8","2","01","03","Codigo+Entidade Superior","Codigo+Entidade Superior","Codigo+Entidade Superior",""})
Aadd(aSXB,{"AJ8","4","01","01","Codigo","Codigo","Codigo","AJ8_CODPLA"})
Aadd(aSXB,{"AJ8","4","01","02","Codigo da Entidade","Codigo da Entidade","Codigo da Entidade","AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","5","","","","","","AJ8->AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","6","01","01","","","","PmsAJ8F3()"})
*/
/*
ou assim quando for para ajustar somente um campo
aAdd(aAjSXB, {"AL1","4","01","03",{"XB_CONTEM", "AL1_DESCRI"}})
*/

//Incluo a consulta corrigida	
aAdd(aSXB,{"COB","1","01","DB","Tipos de Ocorrencia" ,"Tipos de Ocurrencia" ,"Occur.Types"	,"COB"		 })
aAdd(aSXB,{"COB","2","01","01","Ocorrencia+Descricao","Ocurrencia+Descrip." ,"Occur+Desc."	,"" 		 })
aAdd(aSXB,{"COB","2","02","02","Descricao"			 ,"Descripcion"			,"Description"	,"" 		 })
aAdd(aSXB,{"COB","3","01","01","Cadastra Novo"		 ,"Incluye Nuevo"		,"Add New"		,"01"		 })
aAdd(aSXB,{"COB","4","01","01","Ocorrencia"			 ,"Ocurrencia"			,"Occurrence"	,"COB_OCORRE"})
aAdd(aSXB,{"COB","4","01","02","Descricao"			 ,"Descripcion"			,"Description"	,"COB_DESCRI"})
aAdd(aSXB,{"COB","4","02","03","Ocorrencia"			 ,"Ocurrencia"			,"Occurrence"	,"COB_OCORRE"})
aAdd(aSXB,{"COB","4","02","04","Descricao"			 ,"Descripcion"			,"Description"	,"COB_DESCRI"})
aAdd(aSXB,{"COB","5","01",""  ,""					 ,""					,""				,"COB_OCORRE"})

aAdd(aSXB,{"CNBAVL","1","01","DB","Itens Plan x CtrAvl.","Items Plan vs.CtrEvl"	,"","CNB"})
aAdd(aSXB,{"CNBAVL","2","01","01","Nr Contrato + Revisa","No.Contrato + Revis."	,"",""})
aAdd(aSXB,{"CNBAVL","4","01","01","Nr Planilha"			,"No.Planilla"			,"","CNB_NUMERO"})
aAdd(aSXB,{"CNBAVL","4","01","02","Nr do item"			,"No.del item"			,"","CNB_ITEM"})
aAdd(aSXB,{"CNBAVL","4","01","03","Produto"				,"Producto"				,"","CNB_PRODUT"})
aAdd(aSXB,{"CNBAVL","4","01","04","Descricao"			,"Descripcion"			,"","CNB_DESCRI"})
aAdd(aSXB,{"CNBAVL","5","01",""  ,""					,""						,"","CNB->(CNB_NUMERO+CNB_ITEM+CNB_PRODUT)"})
aAdd(aSXB,{"CNBAVL","6","01",""  ,""					,""						,"","CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA)==xFilial('CNB')+CN9->(CN9_NUMERO+CN9_REVISA)"})

ProcRegua(Len(aSXB))  
If !lUnico
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				lSXB := .T.
				If !(aSXB[i,1]$cAlias)
					cAlias += aSXB[i,1]+"/"
				EndIf
				
				RecLock("SXB",.T.)
				
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				
				dbCommit()
				MsUnLock()
	
			EndIf
		EndIf
	Next i
	
	If lSXB
		cTexto := 'Consultas Padroes Atualizadas : '+cAlias+CRLF
	EndIf    
EndIf


Return aSXB

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
	
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GCTUPD034D ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna informacoes sobre o Update                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD034D()
Local aRet      := {}    
Local lExecuta  := CN9->(FieldPos('CN9_PROGRA')>0) .And. CN9->(FieldPos('CN9_USUAVA')>0) .And.CN9->(FieldPos('CN9_ULTAVA')>0);
				   .And. CN9->(FieldPos("CN9_PROXAV")>0) .And.  AliasInDic("COA")  .And.  AliasInDic("COB") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, OemToAnsi(STR0128))
AAdd( aRet, OemToAnsi(STR0129))
AAdd( aRet, lExecuta)
AAdd( aRet, OemToAnsi(STR0129))

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³GCTUPD034 ³Autor  ³ TOTVS S.A.            ³Data  ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Retorna informacoes para utilizacao do Update Unico SIGAGCT ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGCT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD034()
Local aRet      := {{},{},{},{},{},{},{},{},{},{,}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                               ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                      ³
//³ aRet[02] - Array com os dados SX3                                      ³
//³ aRet[03] - Array com os dados SX5                                      ³
//³ aRet[04] - Array com os dados SX6                                      ³
//³ aRet[05] - Array com os dados SX7                                      ³
//³ aRet[06] - Array com os dados SIX                                      ³
//³ aRet[07] - Array com os dados SXA                                      ³
//³ aRet[08] - Array com os dados SXB                                      ³
//³ aRet[09] - Array com os dados SX9 (Integridade Referencial)            ³
//³ aRet[10.1] - Array com o nome da funcao de ajuste de Help e Perguntas  ³
//³ aRet[10.2] - Array com o nome da funcao de Carga de Dados              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[01] := GCTUP34SX2(.T.)
aRet[02] := GCTUP34SX3(.T.)
aRet[03] := {}
aRet[04] := GCTUP34SX6(.T.)
aRet[05] := GCTUP34SX7(.T.)
aRet[06] := GCTUP34SIX(.T.)
aRet[07] := {}
aRet[08] := GCTUP34SXB(.T.)
aRet[09] := {}
aRet[10,1] := "GCTUP34Help"
aRet[10,2] := ""

Return(aRet)

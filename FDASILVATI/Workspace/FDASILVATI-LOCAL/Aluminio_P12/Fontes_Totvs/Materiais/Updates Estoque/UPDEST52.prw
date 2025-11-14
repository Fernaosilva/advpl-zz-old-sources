#include "UPDEST52.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ"
#DEFINE X3_RESER "šA"
#DEFINE PULALINHA CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDEST52 ³ Autor ³TOTVS S.A.  	      	³ Data ³ 09/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update responsavel pela criacao da tabela SO0 de Saldos    ³±±
±±³          ³ Iniciais por Ordem de Producao, habilitando o processo de  ³±±
±±³          ³ Reabertura de Estoque.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDEST52()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpr	   	:= {}

Private cTitulo    	:= STR0001//"Update UPDEST52"
Private cAcao      	:= STR0002//"Ajuste do módulo de Estoque e Custos"
Private cItemAju   	:= STR0003//"Andamento do ajuste de cada tabela:"
Private cEscEmp    	:= STR0004//"Atenção: Para que o Ajuste possa ser efetuado NENHUM usuario pode estar utilizando o sistema!"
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
                                             
cApresenta := STR0005+PULALINHA//"O procedimento de atualização ajustará o dicionário de dados para inclusão da tabela SO0 (Saldos Iniciais por Ordem de Produção), para que seja disponibilizada a funcionalidade de Reabertura de Estoque no sistema."
cApresenta += PULALINHA

cTerAceite := STR0006+PULALINHA//"Antes que sua atualização inicie, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA//"ATENÇÃO: LEIA COM ATENÇÃO ANTES DE PROSSEGUIR COM A ATUALIZAÇÃO"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA//"ACORDO DE LICENÇA DE SOFTWARE PARA USUÁRIO FINAL ('ACORDO')"
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA//"TERMOS E CONDIÇÕES"
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA//"ADVERTÊNCIAS LEGAIS: AO CLICAR NA OPÇÃO 'SIM, LI E ACEITO O TERMO ACIMA' NO FINAL DESTA JANELA, VOCÊ INDICA QUE LEU E CONCORDOU COM TODOS OS TERMOS DESTE ACORDO E QUE CONSENTE EM SER REGIDO POR ESTE ACORDO E TORNAR-SE PARTE DELE.  A TOTVS ESTÁ DISPOSTA A DISPONIBILIZAR ESTE AJUSTE PARA VOCÊ APENAS SOB A CONDIÇÃO DE QUE VOCÊ CONCORDE COM TODOS OS TERMOS CONTIDOS NESTE ACORDO.  SE VOCÊ NÃO CONCORDA COM TODOS OS TERMOS DESTE ACORDO, CLIQUE NO BOTÃO 'CANCELAR' E NÃO PROSSIGA COM O AJUSTE."
cTerAceite += PULALINHA
cTerAceite += STR0011+PULALINHA//"O ACORDO A SEGUIR É UM ACORDO LEGAL ENTRE VOCÊ (O USUÁRIO FINAL, SEJA UM INDIVÍDUO OU ENTIDADE), E A TOTVS S/A. (PROPRIAMENTE DITA OU SUAS LICENCIADAS). "
cTerAceite += PULALINHA
cTerAceite += STR0012+PULALINHA//"ESTE SOFTWARE É LICENCIADO PELA TOTVS PARA VOCÊ, E QUALQUER RECEPTOR SUBSEQÜENTE DO SOFTWARE, SOMENTE PARA USO SEGUNDO OS TERMOS ESTABELECIDOS NESTE DOCUMENTO. "
cTerAceite += PULALINHA
cTerAceite += STR0013//"PREMISSAS DE UTILIZAÇÃO: Antes de executar esta rotina é obrigatória a realização de uma cópia de segurança geral do sistema Protheus (binário, RPO, dicionários SXs e banco de dados). Faça testes de performance e planeje-se antes de executar esta atualização, pois ela requer acesso exclusivo às tabelas do sistema (ou seja: nenhum usuário poderá acessar o sistema) "
cTerAceite += STR0014+PULALINHA//"durante toda a sua execução, que pode demorar várias horas para ser finalizada! Depois de iniciada esta rotina não poderá ser interrompida! Qualquer tipo de interrupção (ex.: falta de energia, problemas de hardware, problemas de rede, etc.) poderá danificar todo o sistema! Neste caso deve-se realizar a restauração da cópia de segurança feita imediatamente antes do inicio da atualização antes de executá-la novamente."
cTerAceite += PULALINHA
cTerAceite += STR0015+PULALINHA//"CONCESSÃO DE LICENÇA: A TOTVS lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da Atualização do módulo de gestão de contratos denominada UPDEST52, eximindo-se de qualquer dado resultante da utilização deste."
cTerAceite += PULALINHA
cTerAceite += STR0016+PULALINHA//"DIREITOS AUTORAIS: O Software é propriedade da TOTVS e está protegido por leis de direitos autorais do Brasil e disposições de tratados internacionais.  Você reconhece que não lhe será transferido qualquer direito a qualquer propriedade intelectual do Software. "
cTerAceite += PULALINHA
cTerAceite += STR0017//"LIMITAÇÕES: Exceto se explicitamente disposto em contrário neste Acordo, você não pode: a) modificar o Software ou criar trabalhos derivados do mesmo; b) descompilar, desmontar, fazer engenharia reversa, ou de outras maneiras tentar alterar o código-fonte do Software; c) copiar (exceto para fazer uma cópia de backup), redistribuir, impedir, vender, alugar, arrendar, sublicenciar, atribuir ou de outras maneiras transferir seus direitos ao Software; ou "
cTerAceite += STR0018+PULALINHA//"d) remover ou alterar qualquer marca registrada, logotipo, registro ou outras advertências proprietárias no Software.  Você pode transferir todos os seus direitos ao Software regidos por este Acordo para outra pessoa transferindo-lhe, permanentemente, o computador pessoal no qual o Software está instalado, contanto que você não retenha nenhuma cópia do Software e que o receptor concorde com todos os termos deste Acordo. "
cTerAceite += PULALINHA
cTerAceite += STR0019//"ATIVIDADES DE ALTO RISCO: O Software não é tolerante a falhas e não foi projetado, fabricado ou desenvolvido para uso em ambientes perigosos que requerem desempenho à prova de falhas, como na operação de instalações nucleares, navegação de aeronaves ou sistemas de comunicação, controle de tráfego aéreo, dispositivos médicos implantados em seres humanos, máquinas externas de suporte à vida humana, "
cTerAceite += STR0020+PULALINHA//"dispositivos de controle de explosivos, submarinos, sistemas de armas ou controle de operação de veículos motorizados nos quais a falha do Software poderia levar diretamente à morte, danos pessoais ou danos físicos ou ambientais graves ('Atividades de Alto Risco'). Você concorda em não usar o Software em Atividades de Alto Risco. "
cTerAceite += PULALINHA
cTerAceite += STR0021+PULALINHA//"RENÚNCIA ÀS GARANTIAS: A TOTVS não garante que o Software satisfará suas exigências, que a operação do mesmo será ininterrupta ou livre de erros, ou que todos os erros de Software serão corrigidos.  Todo o risco no que se refere à qualidade e ao desempenho do Software decorre por sua conta. "
cTerAceite += PULALINHA
cTerAceite += STR0022+PULALINHA//"O SOFTWARE É FORNECIDO 'COMO ESTÁ' E SEM GARANTIAS DE QUALQUER TIPO, EXPRESSAS OU IMPLÍCITAS, INCLUINDO, MAS NÃO SE LIMITANDO A, GARANTIAS DE TÍTULOS, NÃO-VIOLAÇÃO, COMERCIALIZAÇÃO E ADEQUAÇÃO PARA UMA FINALIDADE EM PARTICULAR.  NENHUMA INFORMAÇÃO OU CONSELHO VERBAL OU POR ESCRITO, FORNECIDOS PELA TOTVS, SEUS FUNCIONÁRIOS, DISTRIBUIDORES, REVENDEDORES OU AGENTES AUMENTARÃO O ESCOPO DAS GARANTIAS ACIMA OU CRIARÃO QUALQUER GARANTIA NOVA. "
cTerAceite += PULALINHA
cTerAceite += STR0023+PULALINHA//"LIMITAÇÃO DE RESPONSABILIDADE: MESMO QUE QUALQUER SOLUÇÃO FORNECIDA NA GARANTIA FALHE EM SEU PROPÓSITO ESSENCIAL, EM NENHUM EVENTO A TOTVS TERÁ OBRIGAÇÕES POR QUALQUER DANO ESPECIAL, CONSEQÜENTE, INDIRETO OU SEMELHANTE, INCLUINDO PERDA DE LUCROS OU DADOS, DERIVADOS DO USO OU INABILIDADE DE USAR O SOFTWARE, OU QUAISQUER DADOS FORNECIDOS, MESMO QUE A TOTVS OU OUTRA PARTE TENHA SIDO AVISADA DA POSSIBILIDADE DE TAL DANO, OU EM QUALQUER REIVINDICAÇÃO DE QUALQUER OUTRA PARTE. "
cTerAceite += PULALINHA
cTerAceite += STR0024+PULALINHA//"ALGUMAS JURISDIÇÕES NÃO PERMITEM A LIMITAÇÃO OU EXCLUSÃO DE RESPONSABILIDADE POR DANOS INCIDENTAIS OU CONSEQÜENTES; PORTANTO, A LIMITAÇÃO OU EXCLUSÃO ACIMA PODE NÃO SE APLICAR AO SEU CASO. "
cTerAceite += PULALINHA
cTerAceite += STR0025+PULALINHA//"TERMO: Este Acordo é válido até ser terminado.  Este Acordo terminará, e a licença concedida a você por este Acordo será revogada, imediatamente, sem qualquer advertência da TOTVS, se você não obedecer a qualquer disposição deste Acordo.  Ao término do mesmo, você deverá destruir o Software. "
cTerAceite += PULALINHA
cTerAceite += STR0026+PULALINHA//"ACORDO INTEGRAL: Este Acordo constitui o acordo integral entre você e a TOTVS, no que se refere ao Software licenciado, e substitui todas as comunicações, as representações, as compreensões e os acordos anteriores, verbais ou por escrito, entre você e a TOTVS relativos a este Software.  Este Acordo não pode ser modificado ou renunciado, exceto por escrito e assinado por uma autoridade ou outro representante autorizado de cada parte."
cTerAceite += PULALINHA
cTerAceite += STR0027+PULALINHA//"Se qualquer disposição for considerada inválida, todas as outras permanecerão válidas, a menos que impeça o propósito de nosso Acordo.  A falha de qualquer parte em reforçar qualquer direito concedido neste documento, ou em entrar em ação contra a outra parte no caso de qualquer violação, não será considerada uma desistência à subseqüente execução dos direitos ou à subseqüente ação no caso de futuras violações."

SET DELETED ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final(STR0028) //"SIGAMAT.EMP com problemas!"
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
@ 155,140 BUTTON oBtnCancelar PROMPT STR0030  SIZE 60, 14 ACTION If(oBtnCancelar:cCaption==STR0030  , oDlgUpd:End(), GravaLog(.T., cLogUpdate, @lGravouLog))                      	OF oDlgUpd PIXEL//STR0031//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0032  SIZE 60, 14 ACTION If(oBtnAvanca:cCaption  =='&Finalizar' , (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End()), SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 1                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0033 	OF oPanel1                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 180,100	FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 2                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite 		VAR STR0034 	OF oPanel2                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     		VAR cTerAceite  OF oPanel2 MEMO PIXEL 	SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite 	VAR lConcordo PROMPT STR0035 SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 3                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oList := TWBrowse():New( 15, 10, 170, 65,,{ "", STR0037, STR0036 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Empresa"//"Código"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 

@ 080,005 GET oMemo3 VAR cEscEmp          OF oPanel3 MEMO PIXEL SIZE 180,80 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 4                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0038  	                        OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.)) //"Atualizações Realizadas:"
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
@ 002,005 SAY oLogUpdate VAR STR0039 OF oPanel5 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate	OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³   Microsiga S/A       ³ Data ³ 09/04/15 ³±±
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
			cAcao                   := STR0040; oAcao:Refresh()//"Execucao do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := STR0041; oItemAju:Refresh() //"Andamento do ajuste de cada tabela:"
			oAtuTotal:cCaption      := STR0042; oAtuTotal:Refresh()//"Ajuste finalizado!"
			oAtuParc1:cCaption      := STR0043; oAtuParc1:Refresh()//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0044)//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   := STR0045; oAcao:Refresh()//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0046//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0047//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³     Microsiga S/A     ³ Data ³ 09/04/15 ³±±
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

Private cModulo    := 'EST'
Private lMsFinalAut:= .F.
Private nModulo    := 4 //-- SIGAEST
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
			Final(STR0048)//"SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)
			oAtuParc3:cCaption := STR0049+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)  //"Executando compatibilizador para a empresa: "
		
			MsgRun(STR0051+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0050,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	//"Aguarde..."//"Aguarde... Iniciando Empresa "
		   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0053+DtoC(Date())+STR0052+SubStr(Time(), 1, 5)+PULALINHA//", as "//">> Ajuste Iniciado em "
				cTexto += PULALINHA
				cTexto += STR0054+PULALINHA//"LOG DO UPDATE UPDEST52"
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SIX               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0055//"Atualizando SIX"
			cTexto += UpdAtuSIX()
			oMtTotal:Set(++nAtuTotal)
			SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX2               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0056//"Atualizando SX2"
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal)
			SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX3               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0057//"Atualizando SX3"
			cTexto += UpdAtuSX3()
			oMtTotal:Set(++nAtuTotal)
			SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Estrutura do banco de dados  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0058//"Atualizando estrutura do banco de dados"
			If Len(aArqUpd) > 0
				nAtuParci       := 1
				oMtParci:nTotal := Len(aArqUpd)+1
			Else
				oMtParci:nTotal := 2
				oMtParci:Set(++nAtuParci); SysRefresh()
			EndIf
			__SetX31Mode(.F.)
			cTexto += PULALINHA + PULALINHA + STR0059 + PULALINHA//"Atualizado estrutura física dos arquivos:"
			For nX := 1 To Len(aArqUpd)
				oMtParci:Set(++nAtuParci)
				oAtuParc1:cCaption := STR0060+aArqUpd[nX]  //"Atualizando estrutura física do arquivo "
				cTexto += aArqUpd[nX]+PULALINHA
				If Select(aArqUpd[nX])>0
					dbSelecTArea(aArqUpd[nX])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nX])
				If __GetX31Error()
					Alert(__GetX31Trace())
					cTexto += STR0061+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
				EndIf
			Next nY
			
			lMsHelpAuto := .F. 			//-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL 	//-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao referente a filial  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += PULALINHA + PULALINHA + STR0062+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL)+':'+PULALINHA//"*Ajuste feito nas tabelas da filial: "
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0064+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+STR0063+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL); oAtuTotal:Refresh()//" / Filial: "//"Empresa: "
			
			MsgRun(STR0066+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0065,{|| RpcClearEnv()})//"Aguarde..."//"Aguarde... Finalizando Ambiente da Empresa "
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
±±³Fun‡…o    ³OpenSM0    ³ Autor ³     Microsiga S/A    ³ Data ³ 09/04/15 ³±±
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
±±³Fun‡…o    ³AbreEmpre  ³ Autor ³    Microsiga S/A     ³ Data ³ 09/04/15 ³±±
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
±±³Fun‡ao    ³Concordo   ³ Autor ³     Microsiga S/A    ³ Data ³ 09/04/15 ³±±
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
±±³Fun‡…o    ³GravaLog   ³ Autor ³     Microsiga S/A    ³ Data ³ 09/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para gravacao do Log                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)

Local cFile := ''
Local cMask      := STR0067//"Arquivos de Log (*.LOG) |*.log|"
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
		Alert(STR0069+cFile+STR0068)//" no diretorio dos SXs."//"Este LOG foi salvo automaticamente como "
	ElseIf nOcorr == 2
		Alert(STR0070+cFile+').')//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
	
EndIf	

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSX3 ³ Autor ³TOTVS S.A.      		³ Data ³ 09/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAEST                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
  			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
  			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
  			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}


Dbselectarea("SX3")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Dicionario SX3 com a tabela SO0 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{"SO0","01","O0_FILIAL" ,"C", 8,0,      "Filial",    "Sucursal",      "Branch",        "Filial do Sistema",     "Sucursal del Sistema",          "System Branch",  "","",X3_USADO_NAOUSADO,"","",1,  X3_RESER,"","","","N","","","","","","","","","","","033","","S"}) 
Aadd(aSX3,{"SO0","02","O0_NUM"    ,"C", 6,0,"Numero da OP","Nro.Ord.Prod",    "P.O. No.", "Numero ordem de producao", "Nro. Orden de Produccion","Production Order Number","@N","",   X3_USADO_EMUSO,"","",1,X3_OBRIGAT,"","","","S","A","R","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","03","O0_ITEM"   ,"C", 2,0,        "Item",        "Item",        "Item","Item da Ordem de producao", "Item Orden de produccion",  "Production Order Item","@9","",   X3_USADO_EMUSO,"","",1,X3_OBRIGAT,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","04","O0_SEQUEN" ,"C", 3,0,   "Sequencia",   "Secuencia",    "Sequence",                "Sequencia",                "Secuencia",               "Sequence","@9","",   X3_USADO_EMUSO,"","",1,X3_OBRIGAT,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","05","O0_ITEMGRD","C", 2,0,  "Item Grade", "Item Grilla",   "Grid Item",            "Item da Grade",        "Item de la Grilla",              "Grid Item","@!","",   X3_USADO_EMUSO,"","",1,  X3_RESER,"","","","N","V","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","06","O0_PRODUTO","C",15,0,     "Produto",    "Producto",     "Product",        "Codigo do Produto",      "Codigo del Producto",        "Code of Product","@!","",   X3_USADO_EMUSO,"","",1,  X3_RESER,"","","","S","","","","","","","","","","","030","","S"})
Aadd(aSX3,{"SO0","07","O0_DATA"   ,"D", 8,0,  "Data Saldo", "Fecha Saldo","Balance Date",       "Data Saldo inicial",      "Fecha Saldo Inicial", "Beginning Balance Date",  "","",   X3_USADO_EMUSO,"","",1,  X3_RESER,"","","","S","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","08","O0_VINI1","N",14,2,  "Vlr.Inicial" ,"Vlr. Inicial", "Init. Value",            "Valor inicial",            "Valor Inicial",            "Initial Value","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","09","O0_VINI2","N",14,2,  "Vlr.Ini.2a M","Vlr.Ini.2a.M","Init.Value 2","Valor inicial na 2a moeda","Valor Inicial en 2a.Moned","Initial Value in 2nd Curr","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","10","O0_VINI3","N",14,2,  "Vlr.Ini.3a M","Vlr.Ini.3a M","Init.Value 3","Valor inicial na 3a moeda","Valor Inicial en 3a.Moned","Initial Value in 3rd Curr","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","11","O0_VINI4","N",14,2,  "Vlr.Ini.4a M","Vlr.Ini.4a.M","Init.Value 4","Valor inicial na 4a moeda","Valor Inicial en 4a.Moned","Initial Value in 4th Curr","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","12","O0_VINI5","N",14,2,  "Vlr.Ini.5a M","Vlr.Ini.5a.M","In.Val.5thCr","Valor inicial na 5a moeda","Valor Inicial en 5a.Moned","Initial Val. 5th Currency","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","13","O0_APRINI1","N",14,2,"Vlr.Inic.Apr","Vlr.Inic.Apr","App.In.Value","Valor inicial apropriado",  "Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","14","O0_APRINI2","N",14,2,"Vlr.I.Apr.2a","Vlr.I.Atr.2M","Ap.In.Vl.2nd","Valor inic.apr.ao est.2a","Vlr.Inic.Atrib.Stock 2a M", "Begin. Approp.Val.Curr2","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","15","O0_APRINI3","N",14,2,"Vlr.I.Apr.3a","Vlr.I.Atr.3M","Beg Appr.Vl3","Valor inic.apr.ao est.3a","Vlr.Inic.Atrib.Stock 3a.M","Begin. Approp.Val. Curr3","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","16","O0_APRINI4","N",14,2,"Vlr.I.Apr.4a","Vlr.I.Atr.4M","Beg Appr.Vl4","Valor inic.apr.ao est.4a","Vlr Inic.Atrib.Stock 4a M","Begin. Approp.Val.Curr.4","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","17","O0_APRINI5","N",14,2,"Vlr.I.Apr.5a","Vlr.I.Atr.5M","Beg Appr.Vl5","Valor inic.apr.ao est.5a","Vlr Inic.Atrib.Stock 5a M", "Beg.Appropriate Vl Cur5","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","18","O0_VINIRP1","N",14,2,"Rep. Inicial","Rep. Inicial","Ini. Replac.","Vlr. Inicial de Reposicao",   "Val. Inicial de Repos.", "Ini. Vl. of Replacement","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","19","O0_VINIRP2","N",14,2,"Rep.Ini.2a M","Rep.Ini.2a M","Ini.Rep.2ndM","Vlr.Ini de Reposicao 2a M","Val.Ini de Repos. 2a Mon.","Ini. Vl. Replacem. 2nd M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","20","O0_VINIRP3","N",14,2,"Rep.Ini.3a M","Rep.Ini.3a M","Ini.Rep.3rdM","Vlr.Ini de Reposicao 3a M","Val.Ini de Repos. 3a Mon.","Ini. Vl. Replacem. 3rd M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","21","O0_VINIRP4","N",14,2,"Rep.Ini.4a M","Rep.Ini.4a M","Ini.Rep.4thM","Vlr.Ini de Reposicao 4a M","Val.Ini de Repos. 4a Mon.","Ini. Vl. Replacem. 4th M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","22","O0_VINIRP5","N",14,2,"Rep.Ini.5a M","Rep.Ini.5a M","Ini.Rep.5thM","Vlr.Ini de Reposicao 5a M","Val.Ini de Repos. 5a Mon.","Ini. Vl. Replacem. 5th M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","23","O0_APRIRP1","N",14,2,"Rep.Inic.Apr","Rep.Inic.Apr","Apr Ini. Rep","Rep. Inicial Apropriado","Rep. Inicial Apropiada","Appr. Initial Replacem.","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","24","O0_APRIRP2","N",14,2,"Rep.I.Apr 2a","Rep.I.Apr 2a","Rep I Apr2nd","Rep. Inic. Apropr. 2a M","Rep. Inic. Aprop. 2a M",  "Appr. Ini. Rep. 2nd M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","25","O0_APRIRP3","N",14,2,"Rep.I.Apr 3a","Rep.I.Apr 3a","Rep I Apr3rd","Rep. Inic. Apropr. 3a M","Rep. Inic. Aprop. 3a M",  "Appr. Ini. Rep. 3rd M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","26","O0_APRIRP4","N",14,2,"Rep.I.Apr 4a","Rep.I.Apr 4a","Rep I Apr4th","Rep. Inic. Apropr. 4a M","Rep. Inic. Aprop. 4a M",  "Appr. Ini. Rep. 4th M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","27","O0_APRIRP5","N",14,2,"Rep.I.Apr 5a","Rep.I.Apr 5a","Rep I Apr5th","Rep. Inic. Apropr. 5a M","Rep. Inic. Aprop. 5a M",  "Appr. Ini. Rep. 5th M","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","28","O0_VINIFF1","N",14,2,"Vl.Ini.FF.M1","Vlr. Inicial","Initi. Value","Vlr. Inicial FIFO Moeda 1","Valor Inicial","Initial Value","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","29","O0_VINIFF2","N",14,2,"Vl.Ini.FF.M2","Vlr. Inicial","Initi. Value","Vlr. Inicial FIFO Moeda 2","Valor Inicial","Initial Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","30","O0_VINIFF3","N",14,2,"Vl.Ini.FF.M3","Vlr. Inicial","Initi. Value","Vlr. Inicial FIFO Moeda 3","Valor Inicial","Initial Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","31","O0_VINIFF4","N",14,2,"Vl.Ini.FF.M4","Vlr. Inicial","Initi. Value","Vlr. Inicial FIFO Moeda 4","Valor Inicial","Initial Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","32","O0_VINIFF5","N",14,2,"Vl.Ini.FF.M5","Vlr. Inicial","Initi. Value","Vlr. Inicial FIFO Moeda 5","Valor Inicial","Initial Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

Aadd(aSX3,{"SO0","33","O0_APINFF1","N",14,2,"Vl.Ini.Ap.M1","Vlr Ini.Apr.", "App.In.Val.","Vl. In. FIFO Aprop. M. 1","Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",   X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","34","O0_APINFF2","N",14,2,"Vl.Ini.Ap.M2","Vlr Ini.Apr.","App.In.Value","Vl. In. FIFO Aprop. M. 2","Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","35","O0_APINFF3","N",14,2,"Vl.Ini.Ap.M3","Vlr Ini.Apr.", "App.In.Val.","Vl. In. FIFO Aprop. M. 3","Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","36","O0_APINFF4","N",14,2,"Vl.Ini.Ap.M4","Vlr Ini.Apr.","Ap.Init.Val.","Vl. In. FIFO Aprop. M. 4","Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3,{"SO0","37","O0_APINFF5","N",14,2,"Vl.Ini.Ap.M5","Vlr Ini.Apr.", "App.In.Val.","Vl. In. FIFO Aprop. M. 5","Valor Inicial Apropiado","Appropriated Init. Value","@E 99,999,999,999.99","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","","","","","","","","","","","","","S"})

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(Padr(aSX3[i,3],10)))
			lSX3	:= .T.
			If !(aSX3[i,1] $ cTexto)
				cTexto += aSX3[i,3]+" /"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0077)//"Atualizando Dicionário de Dados..."
		Endif
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os Helps de Campo da tabela SO0   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
UpdAtuHlp()

If lSX3
	cTexto := STR0078 + cTexto + PULALINHA //"Foram incluídos os seguintes campos : "
	cTexto := PULALINHA + STR0079 + PULALINHA + Replicate("-",22) + PULALINHA + PULALINHA + cTexto //"Atualização do SX3"
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuHlp ³ Autor ³TOTVS S.A.      		³ Data ³ 13/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizacao dos Helps de Campo da tabela SO0               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SIGAEST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuHlp()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelp		:= {}
Local nX

aHelpPor	:=	{"Código que identifica a filial da"	,"empresa usuária do sistema."}
aHelpEng	:=	{"Code identifying the branch of the"	," system's user company."} 
aHelpSpa	:=	{"Código que identifica la sucursal"	,"de la empresa usuaria del sistema."}
Aadd(aHelp,{"O0_FILIAL",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Número da ordem de produção."			,""}
aHelpEng	:=	{"Number of Order of production."		,""}
aHelpSpa	:=	{"Número de la Orden de Producción."	,""}
Aadd(aHelp,{"O0_NUM",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Item da ordem de produção"			,""}
aHelpEng	:=	{"Item from the order of production"	,""}
aHelpSpa	:=	{"Ötem de la orden de producción"		,""}
Aadd(aHelp,{"O0_ITEM",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Numeração sequencial de movimentos"	,"de estoque dada pelo sistema, para"	,"efeitos de recálculo de custo médio."}
aHelpEng	:=	{"Sequential number of inventory"		,"transactions given by the system, for","thepurpsose of recalculation of average cost."}
aHelpSpa	:=	{"Numeración secuencial de movimientos"	,"de stock dada por el sistema, para"	,"efectos de recálculo de costo promedio."}
Aadd(aHelp,{"O0_SEQUEN",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Item de grade caso a OP seja gerada"	,"por pedido de venda e o produto"		,"utilize grade."}
aHelpEng	:=	{"Range item in case the OP is"			,"generated by way of sale order and"	,"the product uses ranges"}
aHelpSpa	:=	{"Ötem de la cuadrícula si la OP es"	,"por pedido de venta y el producto"	,"usa cuadrícula."}
Aadd(aHelp,{"O0_ITEMGRD",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Código identificador do produto a "	,"ser produzido."}
aHelpEng	:=	{"Product identification code to be"	,"produced."}
aHelpSpa	:=	{"Código de identificación del"			,"producto que será producido."}
Aadd(aHelp,{"O0_PRODUTO",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Data da geraçáo do saldo inicial."	,""}
aHelpEng	:=	{"Date of generation of beginning"		,"balance."}
aHelpSpa	:=	{"Fecha de generación del saldo inicial",""}
Aadd(aHelp,{"O0_DATA",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_VINI*
aHelpPor	:=	{"Valor na primeira moeda requisitado"	,"para esta OP, utilizado para"			,"reprocessamento(recálculo)."}
aHelpEng	:=	{"Value in the first currency requested","for this OP, used for reprocessing"	,"(recalcualtion)"}
aHelpSpa	:=	{"Valor en la primera moneda solicitado","para esta OP, usado para"				,"reprocesamiento(recálculo)."}
Aadd(aHelp,{"O0_VINI1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na segunda moeda requisitado"	,"para esta OP, utilizado para"			,"reprocessamento(recálculo)."}
aHelpEng	:=	{"Value in the second currency requested","for this OP, used for reprocessing"	,"(recalcualtion)"}
aHelpSpa	:=	{"Valor en la segunda moneda solicitado","para esta OP, usado para"				,"reprocesamiento(recálculo)."}
Aadd(aHelp,{"O0_VINI2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na terceira moeda requisitado"	,"para esta OP, utilizado para"			,"reprocessamento(recálculo)."}
aHelpEng	:=	{"Value in the third currency requested","for this OP, used for reprocessing"	,"(recalcualtion)"}
aHelpSpa	:=	{"Valor en la tercera moneda solicitado","para esta OP, usado para"				,"reprocesamiento(recálculo)."}
Aadd(aHelp,{"O0_VINI3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na quarta moeda requisitado"	,"para esta OP, utilizado para"			,"reprocessamento(recálculo)."}
aHelpEng	:=	{"Value in the fourth currency requested","for this OP, used for reprocessing"	,"(recalcualtion)"}
aHelpSpa	:=	{"Valor en la cuarta moneda solicitado"	,"para esta OP, usado para"				,"reprocesamiento(recálculo)."}
Aadd(aHelp,{"O0_VINI4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na quinta moeda requisitado"	,"para esta OP, utilizado para"			,"reprocessamento(recálculo)."}
aHelpEng	:=	{"Value in the fifth currency requested","for this OP, used for reprocessing"	,"(recalcualtion)"}
aHelpSpa	:=	{"Valor en la quinta moneda solicitado"	,"para esta OP, usado para"				,"reprocesamiento(recálculo)."}
Aadd(aHelp,{"O0_VINI5",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_APRINI*
aHelpPor	:=	{"Valor na primeira moeda apropriado"		,"desta OP no início do mês para fins"			,"de recálculo."}
aHelpEng	:=	{"Value in the first currency appropriated"	,"to this order of production at the beginning"	,"of the month for recalculation purposes."}
aHelpSpa	:=	{"Valor en la primera moneda incorporado a"	,"esta  OP al inicio del mes para fines"		,"de recálculo. "}
Aadd(aHelp,{"O0_APRINI1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na segunda moeda apropriado"		,"desta OP no início do mês para fins"			,"de recálculo."}
aHelpEng	:=	{"Value in the second currency appropriated","to this order of production at the beginning"	,"of the month for recalculation purposes."}
aHelpSpa	:=	{"Valor en la segunda moneda incorporado a"	,"esta  OP al inicio del mes para fines"		,"de recálculo. "}
Aadd(aHelp,{"O0_APRINI2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na terceira moeda apropriado"		,"desta OP no início do mês para fins"			,"de recálculo."}
aHelpEng	:=	{"Value in the third currency appropriated"	,"to this order of production at the beginning"	,"of the month for recalculation purposes."}
aHelpSpa	:=	{"Valor en la tercera moneda incorporado a"	,"esta  OP al inicio del mes para fines"		,"de recálculo. "}
Aadd(aHelp,{"O0_APRINI3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na quarta moeda apropriado"			,"desta OP no início do mês para fins"			,"de recálculo."}
aHelpEng	:=	{"Value in the fourth currency appropriated","to this order of production at the beginning"	,"of the month for recalculation purposes."}
aHelpSpa	:=	{"Valor en la cuarta moneda incorporado a"	,"esta  OP al inicio del mes para fines"		,"de recálculo. "}
Aadd(aHelp,{"O0_APRINI4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor na quinta moeda apropriado"			,"desta OP no início do mês para fins"			,"de recálculo."}
aHelpEng	:=	{"Value in the fifth currency appropriated"	,"to this order of production at the beginning"	,"of the month for recalculation purposes."}
aHelpSpa	:=	{"Valor en la quinta moneda incorporado a"	,"esta  OP al inicio del mes para fines"		,"de recálculo. "}
Aadd(aHelp,{"O0_APRINI5",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_VINIRP*
aHelpPor	:=	{"Custo de Reposicao Inicial na Moeda 1."		}
aHelpEng	:=	{"Initial Replacement Cost in Currency 1."		}
aHelpSpa	:=	{"Costo de Reposicion Inicial en la Moneda 1."	}
Aadd(aHelp,{"O0_VINIRP1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Custo de Reposicao Inicial na Moeda 2."		}
aHelpEng	:=	{"Initial Replacement Cost in Currency 2."		}
aHelpSpa	:=	{"Costo de Reposicion Inicial en la Moneda 2."	}
Aadd(aHelp,{"O0_VINIRP2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Custo de Reposicao Inicial na Moeda 3."		}
aHelpEng	:=	{"Initial Replacement Cost in Currency 3."		}
aHelpSpa	:=	{"Costo de Reposicion Inicial en la Moneda 3."	}
Aadd(aHelp,{"O0_VINIRP3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Custo de Reposicao Inicial na Moeda 4."		}
aHelpEng	:=	{"Initial Replacement Cost in Currency 4."		}
aHelpSpa	:=	{"Costo de Reposicion Inicial en la Moneda 4."	}
Aadd(aHelp,{"O0_VINIRP4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Custo de Reposicao Inicial na Moeda 5."		}
aHelpEng	:=	{"Initial Replacement Cost in Currency 5."		}
aHelpSpa	:=	{"Costo de Reposicion Inicial en la Moneda 5."	}
Aadd(aHelp,{"O0_VINIRP5",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_APRIRP*
aHelpPor	:=	{"Apropriacao Inicial do Custo de"	,"Reposição na Moeda 1."		}
aHelpEng	:=	{"Initial Replacement Cost"			,"Appropriation in Currency 1."	}
aHelpSpa	:=	{"Apropiacion Inicial del Costo"	,"de Reposicion en la Moneda 1."}
Aadd(aHelp,{"O0_APRIRP1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Apropriacao Inicial do Custo de"	,"Reposição na Moeda 2."		}
aHelpEng	:=	{"Initial Replacement Cost"			,"Appropriation in Currency 2."	}
aHelpSpa	:=	{"Apropiacion Inicial del Costo"	,"de Reposicion en la Moneda 2."}
Aadd(aHelp,{"O0_APRIRP2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Apropriacao Inicial do Custo de"	,"Reposição na Moeda 3."		}
aHelpEng	:=	{"Initial Replacement Cost"			,"Appropriation in Currency 3."	}
aHelpSpa	:=	{"Apropiacion Inicial del Costo"	,"de Reposicion en la Moneda 3."}
Aadd(aHelp,{"O0_APRIRP3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Apropriacao Inicial do Custo de"	,"Reposição na Moeda 4."		}
aHelpEng	:=	{"Initial Replacement Cost"			,"Appropriation in Currency 4."	}
aHelpSpa	:=	{"Apropiacion Inicial del Costo"	,"de Reposicion en la Moneda 4."}
Aadd(aHelp,{"O0_APRIRP4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Apropriacao Inicial do Custo de"	,"Reposição na Moeda 5."		}
aHelpEng	:=	{"Initial Replacement Cost"			,"Appropriation in Currency 5."	}
aHelpSpa	:=	{"Apropiacion Inicial del Costo"	,"de Reposicion en la Moneda 5."}
Aadd(aHelp,{"O0_APRIRP5",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_VINIFF*
aHelpPor	:=	{"Valor inicial do custo FIFO."		,""}
aHelpEng	:=	{"FIFO cost initial value. "		,""}
aHelpSpa	:=	{"Valor inicial del costo FIFO. "	,""}
Aadd(aHelp,{"O0_VINIFF1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor inicial do custo FIFO na"	,"2a. moeda"		}
aHelpEng	:=	{"Initial value of FIFO cost in the","2nd currency."	}
aHelpSpa	:=	{"Valor inicial del costo FIFO en"	,"la 2¦. moneda."	}
Aadd(aHelp,{"O0_VINIFF2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor inicial do custo FIFO na"	,"3a. moeda"		}
aHelpEng	:=	{"Initial value of FIFO cost in the","3rd currency."	}
aHelpSpa	:=	{"Valor inicial del costo FIFO en"	,"la 3¦. moneda."	}
Aadd(aHelp,{"O0_VINIFF3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor inicial do custo FIFO na"	,"4a. moeda"		}
aHelpEng	:=	{"Initial value of FIFO cost in the","4th currency."	}
aHelpSpa	:=	{"Valor inicial del costo FIFO en"	,"la 4¦. moneda."	}
Aadd(aHelp,{"O0_VINIFF4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor inicial do custo FIFO na"	,"5a. moeda"		}
aHelpEng	:=	{"Initial value of FIFO cost in the","5th currency."	}
aHelpSpa	:=	{"Valor inicial del costo FIFO en"	,"la 5¦. moneda."	}
Aadd(aHelp,{"O0_VINIFF5",aHelpPor,aHelpEng,aHelpSpa})

// --- Campos O0_APINFF*
aHelpPor	:=	{"Valor Inicial FIFO Apropriado Moeda 1",""}
aHelpEng	:=	{"Proper initial value."			,""}
aHelpSpa	:=	{"Valor Inicial Atribuido."			,""}
Aadd(aHelp,{"O0_APINFF1",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor Inicial FIFO Apropriado Moeda 2",""}
aHelpEng	:=	{"Proper initial value in the"		,"2nd currency",""}
aHelpSpa	:=	{"Valor Inicial Atribuido de la"	,"2¦. moneda",""}
Aadd(aHelp,{"O0_APINFF2",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor Inicial FIFO Apropriado Moeda 3",""}
aHelpEng	:=	{"Proper initial value in the"		,"3rd currency",""}
aHelpSpa	:=	{"Valor Inicial Atribuido de la"	,"3¦. moneda",""}
Aadd(aHelp,{"O0_APINFF3",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor Inicial FIFO Apropriado Moeda 4",""}
aHelpEng	:=	{"Proper initial value in the"		,"4th currency",""}
aHelpSpa	:=	{"Valor Inicial Atribuido de la"	,"4¦. moneda",""}
Aadd(aHelp,{"O0_APINFF4",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:=	{"Valor Inicial FIFO Apropriado Moeda 5",""}
aHelpEng	:=	{"Proper initial value in the"		,"5th currency",""}
aHelpSpa	:=	{"Valor Inicial Atribuido de la"	,"5¦. moneda",""}
Aadd(aHelp,{"O0_APINFF5",aHelpPor,aHelpEng,aHelpSpa})

// --- Atualiza todos os Helps
For nX := 1 to Len(aHelp)
	PutHelp("P"+aHelp[nx][1],aHelp[nx][2],aHelp[nx][3],aHelp[nx][4],.T.)
Next nX

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSX2 ³ Autor ³TOTVS S.A.      		³ Data ³ 09/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabela        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SIGAEST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local n1Cnt  := 0
Local n2Cnt  := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cPath
Local cNome

aEstrut	:=	{"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO",;
			"X2_MODOUN","X2_MODOEMP","X2_TTS","X2_UNICO","X2_ROTINA","X2_PYME","X2_MODULO","X2_DISPLAY",;
			"X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}

ProcRegua(Len(aSX2))

DbSelectArea("SX2")
DbSetOrder(1)
MsSeek("SC2")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

AAdd(aSX2,	{	"SO0",;														//Chave
				cPath,;														//Path
				"SO0"+cNome,;												//Nome do Arquivo
				"Saldos Iniciais por OP",;									//Nome Port
				"Saldos Inicialies por OP",;								//Nome Esp
				"Opening Balances by PO",;									//Nome Ing
				0,;															//Delete
				"E",;														//Modo     - (C)Compartilhado ou (E)Exclusivo
				"E",;														//Modo UN  - (C)Compartilhado ou (E)Exclusivo
				"E",;														//Modo EMP - (C)Compartilhado ou (E)Exclusivo
				"",;														//TTS
				"O0_FILIAL+O0_NUM+O0_ITEM+O0_SEQUEN+O0_ITEMGRD+DTOS(O0_DATA)",;	//Chave Unica
				"",;														//Rotina
				"S",;														//Pyme
				4,;															//Modulo
				"O0_NUM+O0_ITEM+O0_SEQUEN+O0_ITEMGRD+O0_PRODUTO",;			//Display
				"",;														//SysObj
				"",;														//UsrObj
				"1" })														//PosLgt

For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		If !MsSeek(aSX2[n1Cnt,1])
			lSX2	:= .T.
			If !(aSX2[n1Cnt,1] $ cTexto)
				cTexto += aSX2[n1Cnt,1]+'/'
			EndIf
			RecLock('SX2',.T.)
			For n2Cnt := 1 To Len(aSX2[n1Cnt])
				If FieldPos(aEstrut[n2Cnt]) > 0
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
				EndIf
			Next
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
			DbCommit()
			MsUnLock()
			IncProc(STR0071)//'Atualizando Dicionario de Arquivos...'
		EndIf
	EndIf
Next

If lSX2
	cTexto := STR0072 + cTexto + PULALINHA//"Foram incluídas as seguintes tabelas: "
	cTexto := PULALINHA + STR0073 + PULALINHA + Replicate("-",22) + PULALINHA + PULALINHA + cTexto//"Atualização do SX2"
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSIX ³ Autor ³TOTVS S.A.      		³ Data ³ 09/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabela        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SIGAEST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSIX()

Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local lSIX		:= .F.
Local nI        := 0
Local nJ        := 0
Local cTexto	:= "" 

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

aAdd( aSIX, { ;
	'SO0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'O0_FILIAL+O0_NUM+O0_ITEM+O0_SEQUEN+O0_ITEMGRD+DTOS(O0_DATA)'			, ; //CHAVE
	'Numero da OP + Item + Sequencia + Item Grade + Data'					, ; //DESCRICAO
	'Nro.Ord.Prod + Item + Secuencia + Item Grilla + Data'					, ; //DESCSPA
	'P.O. No. + Item + Sequence + Grid Item + Date'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SO0'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'O0_FILIAL+O0_NUM+O0_ITEM+O0_SEQUEN+O0_ITEMGRD+O0_PRODUTO'			, ; //CHAVE
	'Numero da OP + Item + Sequencia + Item Grade + Produto'					, ; //DESCRICAO
	'Nro.Ord.Prod + Item + Secuencia + Item Grilla + Producto'					, ; //DESCSPA
	'P.O. No. + Item + Sequence + Grid Item + Product'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
// Atualizando dicionário
ProcRegua(Len(aSIX))

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )
	lAlt := .F.
	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		lSIX := .T.
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += STR0074 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + PULALINHA//"Índice criado "
	Else
		lAlt := .F.
		RecLock( 'SIX', .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )
		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += STR0075 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + PULALINHA//"Índice criado "
		EndIf
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + '|' + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf
	EndIf
	dbCommit()
	MsUnLock()
	IncProc(STR0080)//"Atualizando Dicionário de Dados..."
Next nI

If lSIX
	cTexto := PULALINHA + STR0076 + PULALINHA + Replicate("-",22) + PULALINHA + PULALINHA + cTexto//"Atualização do SIX"
EndIf

Return cTexto

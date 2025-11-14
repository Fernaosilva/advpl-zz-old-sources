#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "UPDEST43.CH"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ"
#DEFINE X3_RESER "šA"

#DEFINE PULALINHA CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDEST43 ³ Autor ³Bruno Schmidt       	³ Data ³ 03/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update utilizado para criar campo que perimite a           ³±±
±±³          ³ classificação do grupo de produtos.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDEST43()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpr	   	:= {}

Private cTitulo    	:= STR0001	//"Update UPDEST43"
Private cAcao      	:= STR0002	//"Ajuste do módulo de Estoque e Custos"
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
                                             
cApresenta := STR0005+PULALINHA	//"A rotina de atualização irá ajustar o dicionário de dados para inclusão do campo de classificação do grupo de produtos e tornará obrigatorio os campos envolvidos na integração Protheus X PimsGraos."
cApresenta += PULALINHA

cTerAceite := STR0006+PULALINHA	//"Antes que sua atualização inicie, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA	//"ATENÇÃO: LEIA COM ATENÇÃO ANTES DE PROSSEGUIR COM A ATUALIZAÇÃO"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA	//"ACORDO DE LICENÇA DE SOFTWARE PARA USUÁRIO FINAL ('ACORDO')"
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA	//"TERMOS E CONDIÇÕES"
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA	//"ADVERTÊNCIAS LEGAIS: AO CLICAR NA OPÇÃO 'SIM, LI E ACEITO O TERMO ACIMA' NO FINAL DESTA JANELA, VOCÊ INDICA QUE LEU E CONCORDOU COM TODOS OS TERMOS DESTE ACORDO E QUE CONSENTE EM SER REGIDO POR ESTE ACORDO E TORNAR-SE PARTE DELE.  A TOTVS ESTÁ DISPOSTA A DISPONIBILIZAR ESTE AJUSTE PARA VOCÊ APENAS SOB A CONDIÇÃO DE QUE VOCÊ CONCORDE COM TODOS OS TERMOS CONTIDOS NESTE ACORDO.  SE VOCÊ NÃO CONCORDA COM TODOS OS TERMOS DESTE ACORDO, CLIQUE NO BOTÃO 'CANCELAR' E NÃO PROSSIGA COM O AJUSTE."
cTerAceite += PULALINHA
cTerAceite += STR0011+PULALINHA	//"O ACORDO A SEGUIR É UM ACORDO LEGAL ENTRE VOCÊ (O USUÁRIO FINAL, SEJA UM INDIVÍDUO OU ENTIDADE), E A TOTVS S/A. (PROPRIAMENTE DITA OU SUAS LICENCIADAS). "
cTerAceite += PULALINHA
cTerAceite += STR0012+PULALINHA	//"ESTE SOFTWARE É LICENCIADO PELA TOTVS PARA VOCÊ, E QUALQUER RECEPTOR SUBSEQÜENTE DO SOFTWARE, SOMENTE PARA USO SEGUNDO OS TERMOS ESTABELECIDOS NESTE DOCUMENTO. "
cTerAceite += PULALINHA
cTerAceite += STR0013			//"PREMISSAS DE UTILIZAÇÃO: Antes de executar esta rotina é obrigatória a realização de uma cópia de segurança geral do sistema Protheus (binário, RPO, dicionários SXs e banco de dados). Faça testes de performance e planeje-se antes de executar esta atualização, pois ela requer acesso exclusivo às tabelas do sistema (ou seja: nenhum usuário poderá acessar o sistema) "
cTerAceite += STR0014+PULALINHA	//"durante toda a sua execução, que pode demorar várias horas para ser finalizada! Depois de iniciada esta rotina não poderá ser interrompida! Qualquer tipo de interrupção (ex.: falta de energia, problemas de hardware, problemas de rede, etc.) poderá danificar todo o sistema! Neste caso deve-se realizar a restauração da cópia de segurança feita imediatamente antes do inicio da atualização antes de executá-la novamente."
cTerAceite += PULALINHA
cTerAceite += STR0015+PULALINHA	//"CONCESSÃO DE LICENÇA: A TOTVS lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da Atualização do módulo de gestão de contratos denominada UPDEST43, eximindo-se de qualquer dado resultante da utilização deste."
cTerAceite += PULALINHA
cTerAceite += STR0016+PULALINHA	//"DIREITOS AUTORAIS: O Software é propriedade da TOTVS e está protegido por leis de direitos autorais do Brasil e disposições de tratados internacionais.  Você reconhece que não lhe será transferido qualquer direito a qualquer propriedade intelectual do Software. "
cTerAceite += PULALINHA
cTerAceite += STR0017			//"LIMITAÇÕES: Exceto se explicitamente disposto em contrário neste Acordo, você não pode: a) modificar o Software ou criar trabalhos derivados do mesmo; b) descompilar, desmontar, fazer engenharia reversa, ou de outras maneiras tentar alterar o código-fonte do Software; c) copiar (exceto para fazer uma cópia de backup), redistribuir, impedir, vender, alugar, arrendar, sublicenciar, atribuir ou de outras maneiras transferir seus direitos ao Software; ou "
cTerAceite += STR0018+PULALINHA	//"d) remover ou alterar qualquer marca registrada, logotipo, registro ou outras advertências proprietárias no Software.  Você pode transferir todos os seus direitos ao Software regidos por este Acordo para outra pessoa transferindo-lhe, permanentemente, o computador pessoal no qual o Software está instalado, contanto que você não retenha nenhuma cópia do Software e que o receptor concorde com todos os termos deste Acordo. "
cTerAceite += PULALINHA
cTerAceite += STR0019			//"ATIVIDADES DE ALTO RISCO: O Software não é tolerante a falhas e não foi projetado, fabricado ou desenvolvido para uso em ambientes perigosos que requerem desempenho à prova de falhas, como na operação de instalações nucleares, navegação de aeronaves ou sistemas de comunicação, controle de tráfego aéreo, dispositivos médicos implantados em seres humanos, máquinas externas de suporte à vida humana, "
cTerAceite += STR0020+PULALINHA	//"dispositivos de controle de explosivos, submarinos, sistemas de armas ou controle de operação de veículos motorizados nos quais a falha do Software poderia levar diretamente à morte, danos pessoais ou danos físicos ou ambientais graves ('Atividades de Alto Risco'). Você concorda em não usar o Software em Atividades de Alto Risco. "
cTerAceite += PULALINHA
cTerAceite += STR0021+PULALINHA	//"RENÚNCIA ÀS GARANTIAS: A TOTVS não garante que o Software satisfará suas exigências, que a operação do mesmo será ininterrupta ou livre de erros, ou que todos os erros de Software serão corrigidos.  Todo o risco no que se refere à qualidade e ao desempenho do Software decorre por sua conta. "
cTerAceite += PULALINHA
cTerAceite += STR0022+PULALINHA	//"O SOFTWARE É FORNECIDO 'COMO ESTÁ' E SEM GARANTIAS DE QUALQUER TIPO, EXPRESSAS OU IMPLÍCITAS, INCLUINDO, MAS NÃO SE LIMITANDO A, GARANTIAS DE TÍTULOS, NÃO-VIOLAÇÃO, COMERCIALIZAÇÃO E ADEQUAÇÃO PARA UMA FINALIDADE EM PARTICULAR.  NENHUMA INFORMAÇÃO OU CONSELHO VERBAL OU POR ESCRITO, FORNECIDOS PELA TOTVS, SEUS FUNCIONÁRIOS, DISTRIBUIDORES, REVENDEDORES OU AGENTES AUMENTARÃO O ESCOPO DAS GARANTIAS ACIMA OU CRIARÃO QUALQUER GARANTIA NOVA. "
cTerAceite += PULALINHA
cTerAceite += STR0023+PULALINHA	//"LIMITAÇÃO DE RESPONSABILIDADE: MESMO QUE QUALQUER SOLUÇÃO FORNECIDA NA GARANTIA FALHE EM SEU PROPÓSITO ESSENCIAL, EM NENHUM EVENTO A TOTVS TERÁ OBRIGAÇÕES POR QUALQUER DANO ESPECIAL, CONSEQÜENTE, INDIRETO OU SEMELHANTE, INCLUINDO PERDA DE LUCROS OU DADOS, DERIVADOS DO USO OU INABILIDADE DE USAR O SOFTWARE, OU QUAISQUER DADOS FORNECIDOS, MESMO QUE A TOTVS OU OUTRA PARTE TENHA SIDO AVISADA DA POSSIBILIDADE DE TAL DANO, OU EM QUALQUER REIVINDICAÇÃO DE QUALQUER OUTRA PARTE. "
cTerAceite += PULALINHA
cTerAceite += STR0024+PULALINHA	//"ALGUMAS JURISDIÇÕES NÃO PERMITEM A LIMITAÇÃO OU EXCLUSÃO DE RESPONSABILIDADE POR DANOS INCIDENTAIS OU CONSEQÜENTES; PORTANTO, A LIMITAÇÃO OU EXCLUSÃO ACIMA PODE NÃO SE APLICAR AO SEU CASO. "
cTerAceite += PULALINHA
cTerAceite += STR0025+PULALINHA	//"TERMO: Este Acordo é válido até ser terminado.  Este Acordo terminará, e a licença concedida a você por este Acordo será revogada, imediatamente, sem qualquer advertência da TOTVS, se você não obedecer a qualquer disposição deste Acordo.  Ao término do mesmo, você deverá destruir o Software. "
cTerAceite += PULALINHA
cTerAceite += STR0026+PULALINHA	//"ACORDO INTEGRAL: Este Acordo constitui o acordo integral entre você e a TOTVS, no que se refere ao Software licenciado, e substitui todas as comunicações, as representações, as compreensões e os acordos anteriores, verbais ou por escrito, entre você e a TOTVS relativos a este Software.  Este Acordo não pode ser modificado ou renunciado, exceto por escrito e assinado por uma autoridade ou outro representante autorizado de cada parte."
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
±±³Funcao    ³SelePanel ³ Autor ³   Microsiga S/A       ³ Data ³ 03/03/09 ³±±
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
±±³Funcao    ³AjustaTabs³ Autor ³     Microsiga S/A     ³ Data ³ 03/03/09 ³±±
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
		   	
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Validacao do ambiente Peru		                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	If cPaisLoc != "PER"
		   		Final(STR0088)
		 	EndIf           

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0047+DtoC(Date())+STR0048+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0049+PULALINHA//"LOG do update UPDEST43" 
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX3              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0052
			cTexto += EstAtuSX5()
			cTexto += UpdAtuSX3()
			AjustSx1()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Estrutura do banco de dados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0054
			If Len(aArqUpd) > 0
				nAtuParci       := 1
				oMtParci:nTotal := Len(aArqUpd)+1
			Else
				oMtParci:nTotal := 2
				oMtParci:Set(++nAtuParci); SysRefresh()
			EndIf
			__SetX31Mode(.F.)
			cTexto += STR0055+PULALINHA//"Atualizado estrutura física dos arquivos:"
			For nX := 1 To Len(aArqUpd)
				oMtParci:Set(++nAtuParci)
				oAtuParc1:cCaption := STR0056+aArqUpd[nX]//"Atualizando estrutura física do arquivo "  
				cTexto += aArqUpd[nX]+PULALINHA
				If Select(aArqUpd[nX])>0
					dbSelecTArea(aArqUpd[nX])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nX])
				If __GetX31Error()
					Alert(__GetX31Trace())
					cTexto += STR0057+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
				EndIf
			Next nY
			
			lMsHelpAuto := .F. 			//-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL 	//-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
		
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
±±³Fun‡…o    ³OpenSM0    ³ Autor ³     Microsiga S/A    ³ Data ³03/03/2009³±±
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
±±³Fun‡…o    ³AbreEmpre  ³ Autor ³    Microsiga S/A     ³ Data ³09/12/2008³±±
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
±±³Fun‡ao    ³Concordo   ³ Autor ³     Microsiga S/A    ³ Data ³03/03/2009³±±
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
±±³Fun‡…o    ³GravaLog   ³ Autor ³     Microsiga S/A    ³ Data ³03/03/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para gravacao do Log                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EstAtuSX5 ³ Autor ³Bruno Schmidt	        ³ Data ³ 03/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5    		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function EstAtuSX5()

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
Local cTexto := ""
Local cFilial:= xFilial("SX5")

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

// Tabela 12 Sunat "Tipo de Operacao" 
aAdd(asx5,{cFilial,"P2","01","VENDA"						,"VENTA"						,"SALES"					})
aAdd(asx5,{cFilial,"P2","02","COMPRA"						,"COMPRA"						,"PURCHASE"					})
aAdd(asx5,{cFilial,"P2","03","CONSIGNAÇÃO RECEBIDA"		,"CONSIGNACIÓN RECIBIDA"		,"CONSIGNMENT RECEIVED"		})
aAdd(asx5,{cFilial,"P2","04","CONSIGNAÇÃO ENTREGUE"		,"CONSIGNACIÓN ENTREGADA"		,"CONSIGNMENT DELIVERED"	})
aAdd(asx5,{cFilial,"P2","05","DEVOLUÇÃO RECEBIDA"			,"DEVOLUCIÓN RECIBIDA"			,"RETURN RECEIVED"			})
aAdd(asx5,{cFilial,"P2","06","DEVOLUÇÃO ENTREGUE"			,"DEVOLUCIÓN ENTREGADA"			,"RETURN DELIVERED"			})
aAdd(asx5,{cFilial,"P2","07","PROMOÇÃO"					,"PROMOCIÓN"					,"PROMOTION"				})
aAdd(asx5,{cFilial,"P2","08","PRÊMIO"						,"PREMIO"						,"PREMIUM"					})
aAdd(asx5,{cFilial,"P2","09","DOAÇÃO"						,"DONACIÓN"						,"DONATION"					})
aAdd(asx5,{cFilial,"P2","10","SAÍDA DE PRODUÇÃO"			,"SALIDA A PRODUCCIÓN"			,"PRODUCTION OUTPUT"		})
aAdd(asx5,{cFilial,"P2","11","TRANSFERÊNCIA ENTRE ARMAZÉNS","TRANSFERENCIA ENTRE ALMACENES","TRANSFER AMONG WAREHOUSES"})
aAdd(asx5,{cFilial,"P2","12","RETIRADA"					,"RETIRO"						,"WITHDRAWAL"				})
aAdd(asx5,{cFilial,"P2","13","PERDAS"						,"MERMAS"						,"LOSS"						})
aAdd(asx5,{cFilial,"P2","14","DETERIORAÇÃO"				,"DESMEDROS"					,"DETERIORATION"			})
aAdd(asx5,{cFilial,"P2","15","DESTRUIÇÃO"					,"DESTRUCCIÓN"					,"DESTRUCTION"				})
aAdd(asx5,{cFilial,"P2","16","SALDO INICIAL"				,"SALDO INICIAL"				,"BEGINNING BALANCE"		})
aAdd(asx5,{cFilial,"P2","99","OUTROS"						,"OTROS"						,"OTHER"					})  

// Tabela 14 Sunat "Metodo de Avaliacao" 
aAdd(asx5,{cFilial,"P6","01","MÉDIA PONDERADA"					   ,"PROMEDIO PONDERADO"				,"WEIGHTED AVERAGE"				})
aAdd(asx5,{cFilial,"P6","02","PRIMEIRAS ENTRADAS,PRIMEIRAS SAIDAS","PRIMERAS ENTRADAS,PRIMERAS SALIDAS","FIRST INFLOWS, FIRST OUTFLOWS"})
aAdd(asx5,{cFilial,"P6","03","EXISTÊNCIAS BASICAS"				   ,"EXISTENCIAS BASICAS"				,"BASIC STOCKS"	   				})
aAdd(asx5,{cFilial,"P6","04","CONSIGNAÇÃO ENTREGUE"			   ,"DETALLISTA"						,"DETAILED"						})
aAdd(asx5,{cFilial,"P6","05","INDENTIFICAÇÃO ESPECÍFICA"		   ,"INDENTIFICACIÓN ESPECÍFICA"		,"SPECIFIC IDENTIFICATION"		})
aAdd(asx5,{cFilial,"P6","09","OUTROS"					 		   ,"OTROS"		   						,"OTHERS"		  				})
 
// Tabela 5 Sunat "Tipo de Existencia" 
aAdd(asx5,{cFilial,"P7","01","MERCADORIA"								,"MERCADERÍA"								,"GOODS"								  })
aAdd(asx5,{cFilial,"P7","02","PRODUTO TERMINADO"						,"PRODUCTO TERMINADO"						,"FINISHED PRODUCT"			  		      })
aAdd(asx5,{cFilial,"P7","03","MATÉRIAS PRIMAS E AUXILIARES - MATERIAIS","MATERIAS PRIMAS Y AUXILIARES - MATERIALES","RAW AND AUXILIARY MATERIALS - MATERIALS"})
aAdd(asx5,{cFilial,"P7","04","EMBALAGENS"								,"ENVASES Y EMBALAJES"						,"PACKAGING"							  })
aAdd(asx5,{cFilial,"P7","05","MATERIAIS DIVERSOS"						,"SUMINISTROS DIVERSOS"						,"MISCELLANEOUS MATERIALS"	   			  })
aAdd(asx5,{cFilial,"P7","99","OUTROS(ESPECIFICAR)"						,"OTROS(ESPECIFICAR)"						,"OTHER (SPECIFY)"	  					  })

// Tabela 6 Sunat "Codigo de unidade de medida"
aAdd(asx5,{cFilial,"P8","01","QUILOGRAMA"			,"KILOGRAMOS"		 	,"KILOGRAMS"	  })
aAdd(asx5,{cFilial,"P8","02","LIBRAS"				,"LIBRAS"			 	,"POUNDS"		  })
aAdd(asx5,{cFilial,"P8","03","TONELADAS LARGAS"	,"TONELADAS LARGAS"	 	,"LONG TONS "     })
aAdd(asx5,{cFilial,"P8","04","TONELADAS METRICAS"	,"TONELADAS MÉTRICAS"	,"METRIC TONS"	  })
aAdd(asx5,{cFilial,"P8","05","TONELADAS CORTADAS"	,"TONELADAS CORTAS"	 	,"SHORT TONS"	  })
aAdd(asx5,{cFilial,"P8","06","GRAMAS"				,"GRAMOS"		   		,"GRAMS"	 	  })
aAdd(asx5,{cFilial,"P8","07","UNIDADES"			,"UNIDADES"		   		,"UNITS"	  	  })
aAdd(asx5,{cFilial,"P8","08","LITROS"				,"LITROS"		   		,"LITRES"	  	  })
aAdd(asx5,{cFilial,"P8","09","GALÕES"				,"GALONES"		   		,"GALLONS"	  	  })
aAdd(asx5,{cFilial,"P8","10","BARRIS"				,"BARRILES"		   		,"BARRELS"	  	  })
aAdd(asx5,{cFilial,"P8","11","LATAS" 				,"LATAS"				,"CANS"	  		  })
aAdd(asx5,{cFilial,"P8","12","CAIXAS"				,"CAJAS"				,"BOXES"	  	  })
aAdd(asx5,{cFilial,"P8","13","MILHARES"			,"MILLARES"				,"THOUSANDS"	  })
aAdd(asx5,{cFilial,"P8","14","METROS CÚBICOS"		,"METROS CÚBICOS"		,"CUBIC METERS"	  })
aAdd(asx5,{cFilial,"P8","15","METROS"				,"METROS"				,"METERS"	  	  })
aAdd(asx5,{cFilial,"P8","99","OUTROS(ESPECIFICAR)"	,"OTROS (ESPECIFICAR)"	,"OTHER (SPECIFY)"})



ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
	
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			lSX5	:= .T.
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			cTexto += "Incluída Tabela " +aSX5[i,2] + " - " + aSX5[i,3] + Chr(13) + Chr(10)
			
			IncProc("Atualizando Parâmetros...")
		Else
			cTexto += "A Tabela " +aSX5[i,2] + " - " + aSX5[i,3] +  Space(19 - (Len(aSX5[i,2] + " - " + aSX5[i,3]))) + " já existe e não foi alterado." + Chr(13) + Chr(10)		
		EndIf
		
	EndIf
Next i
cTexto := 'Tabelas Atualizadas : ' + Chr(13) + Chr(10) + cTexto
Return(cTexto) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSX3 ³ Autor ³Bruno Schmidt  		³ Data ³ 03/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAEST                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local aHelpPor	     :=	{}
Local aHelpEng	     :=	{}
Local aHelpSpa		 :=	{}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
  			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
  			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
  			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}


Dbselectarea("SX3")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizar a Tabela de Tipo de Entrada/Saida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{	"SF4",;							//Arquivo
	 		cOrdem,;						//Ordem
			"F4_TPOP",;	    				//Campo
			"C",;							//Tipo
			2,;								//Tamanho
			0,;								//Decimal
			"Tp Operação",;			   		//Titulo
			"Tp Operacion",;				//Titulo SPA
			"Operation Tp",;			   	//Titulo ENG
			"Tipo Operação",;  				//Descricao
			"Tipo Operacion",; 				//Descricao SPA
			"Tipo Operação",;  				//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			X3_USADO_EMUSO,;				//USADO
			"",;							//RELACAO
			"P2",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME 	
aHelpPor:={ "Tipo de Operação vinculado a TES" }				  
aHelpEng:={ "Tipo de operacion vinculada a TES"}				  
aHelpSpa:={ "Type of Operation associated with TIO"}				  
PutSX1Help("P"+"F4_TPOP",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizar a Tabela de Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{	"SB1",;							//Arquivo
	 		cOrdem,;						//Ordem
			"B1_TIPOEX",;    				//Campo
			"C",;							//Tipo
			4,;								//Tamanho
			0,;								//Decimal
			"Tp Existen",;			   		//Titulo
			"Tp Existen",;			  		//Titulo SPA
			"Existence Tp",;			   	//Titulo ENG
			"Tipo Existencia",;  			//Descricao
			"Tipo Existencia",; 			//Descricao SPA
			"Existence Type ",;  			//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			X3_USADO_EMUSO,;				//USADO
			"",;							//RELACAO
			"P7",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME 	
aHelpPor:={ "Informar o Tipo de Exitencia" }				  
aHelpSpa:={ "Informar el Tipo de Existencia"}				  
aHelpEng:={ "Enter type of use"}				  
PutSX1Help("P"+"B1_TIPOEX",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{	"SB5",;							//Arquivo
	 		cOrdem,;						//Ordem
			"B5_UNSUNAT",;    				//Campo
			"C",;							//Tipo
			4,;								//Tamanho
			0,;								//Decimal
			"Un SUNAT",;			   		//Titulo
			"Un SUNAT",;			  		//Titulo SPA
			"SUNAT Unit",;			   		//Titulo ENG
			"Unidade de Medida SUNAT",; 	//Descricao
			"Unidad de Medida SUNAT",; 		//Descricao SPA
			"SUNAT Unit of Measure",;  		//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			X3_USADO_EMUSO,;				//USADO
			"",;							//RELACAO
			"P8",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME 	
aHelpPor:={ "Informar a Unidade de Medida SUNAT" }				  
aHelpSpa:={ "Informar la Unidad de Medida SUNAT"}				  
aHelpEng:={ "Enter SUNAT Unit Measure"}				  
PutSX1Help("P"+"B5_UNSUNAT",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{	"SB5",;							//Arquivo
	 		cOrdem,;						//Ordem
			"B5_CODEXIS",;    				//Campo
			"C",;							//Tipo
			16,;								//Tamanho
			0,;								//Decimal
			"Cod. Existen",;			   		//Titulo
			"Cód. Existen",;			  		//Titulo SPA
			"Cod. Existen",;			   		//Titulo ENG
			"Código Existencia(OSCE)",; 	//Descricao  	//Descricao			
			"Código Existencia(OSCE).",; 		//Descricao SPA		
			"Código Existencia(OSCE).",;  		//Descricao ENG
			"@9",;							//Picture
			"Len(M->B5_CODEXIS) > 7",;							//VALID
			X3_USADO_EMUSO,;				//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME 	
aHelpPor:={ "Código. Existencia(OSCE).",;
			 "Bens, Serviços e Obras"}				  
aHelpSpa:={ "Código de la existencia(OSCE).",;
			 "Bienes, Servicios y Obras"}				  
aHelpEng:={ "Código. Existencia(OSCE).",;
			 "Bens, Serviços e Obras"}				  
PutSX1Help("P"+"B5_CODEXIS",aHelpPor,aHelpEng,aHelpSpa,.T.)


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(Padr(aSX3[i,3],10)))
			If Empty(aSX3[i,2])
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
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
			IncProc("Atualizando Dicionário de Dados...") //
		Endif
	EndIf
Next i

  dbSelectArea("SX3")
  SX3->(dbSetOrder(2))
  
  If dbSeek("B5_UNSUNAT")       
     RecLock("SX3",.F.)   
     	SX3->X3_RESERV	:= "þÀ"
		SX3->X3_USADO 	:= "€€€€€€€€€€€€€€ "
		SX3->X3_F3       := "P8"
     MsUnLock()
  EndIf

  dbSelectArea("SX3")
  SX3->(dbSetOrder(2))
  
  If dbSeek("B1_TIPOEX")       
     RecLock("SX3",.F.)   
     	SX3->X3_RESERV	:= "þÀ"
		SX3->X3_USADO 	:= "€€€€€€€€€€€€€€ "
     MsUnLock()
  EndIf
  
If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustSx1   ³ Autor ³ Bruno Schmidt	    ³ Data ³ 04.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Insere novas perguntas ao SX1                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR263/MATR264/MATR266/MATR267                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustSx1(cPerg)  
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor2	:= {}
Local aHelpEng2	:= {}
Local aHelpSpa2	:= {}   


//ÚÄÄÄÄÄÄÄÄÄ¿
//³ MATR263 ³
//ÀÄÄÄÄÄÄÄÄÄÙ 
aHelpPor :={"Informe o codigo Inicial dos produtos","a serem processados"         }
aHelpEng :={"Enter the product initial code to be" ,"processed"                   }
aHelpSpa :={"Digite el codigo inicial de los"      ,"productos que se procesaran" }
aHelpPor2:={"Informe o codigo Final dos produtos"  ,"a serem processados"         }
aHelpEng2:={"Enter the product final code to be"   ,"processed"                   }
aHelpSpa2:={"Digite el codigo final de los"        ,"productos que se procesaran" }

PutSX1("MTR263"	,"01","Do Produto?"   ,"¿De producto?","From Product?","mv_ch1","C",15,0,0,"G"," ","SB1"," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor ,aHelpEng ,aHelpSpa) 
PutSX1("MTR263"	,"02","Ate o Produto?","¿A producto?" ,"To Product?"  ,"mv_ch2","C",15,0,0,"G"," ","SB1"," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2) 



aHelpPor :={"Tipo inicial a ser considerado no"   ,"filtro"}
aHelpEng :={"Type initial to be processed in the" ,"filter"}
aHelpSpa :={"Tipo inicial a ser considerado en el","filtro"}
aHelpPor2:={"Tipo final a ser considerado no"     ,"filtro"}
aHelpEng2:={"Type final to be processed in the "  ,"filter"}
aHelpSpa2:={"Tipo final a ser considerado en el"  ,"filtro"}

PutSx1("MTR263","03","De Tipo" ,"¿Tipo de?","From Type","mv_ch3","C",2,0,0,"G","","02","","","mv_par03","","",""," " ,"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1("MTR263","04","Ate Tipo","¿Tipo a?","To Type" ,"mv_ch4","C",2,0,0,"G","","02","","","mv_par04","","","","ZZ","","","","","","","","","","","","",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor :={"Informe o periodo inicial a ser" ,"processado"}
aHelpSpa :={"Digite el periodo inicial que se","procesara" }
aHelpEng :={"Enter the initial period to be"  ,"processed" }
aHelpPor2:={"Informe o periodo final a ser "  ,"processado"}
aHelpEng2:={"Enter the final period to be"    ,"processed" }
aHelpSpa2:={"Digite el periodo final que se"  ,"procesara" } 

PutSX1("MTR263"	,"05","Do Periodo?","¿De periodo?" ,"From Period?","mv_ch5","D",8,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR263"	,"06","Ate Periodo?","¿A periodo?" ,"To Period?"  ,"mv_ch6","D",8,0,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor :={"Armazen que será considerado na"   ,"impressão do relatorio"}
aHelpSpa :={"Almacen que sera considerado en la","impresion del informe" }
aHelpEng :={"Warehouse to be considered in"     ,"Report print"          }
PutSX1("MTR263"	,"07","Que Armazen?","¿Que Almacen?","What Warehouse?","mv_ch7","C",6,0,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa)



aHelpPor :={"Informe o grupo inical a"     ,"ser processado"}
aHelpEng :={"Enter the bgin group to"      ,"be processed"  }
aHelpSpa :={"Digite el Grupo inicial que"  ,"se procesara"  }
aHelpPor2:={"Informe o grupo final a ser " ,"processado"    }
aHelpEng2:={"Enter the final group to be"  ,"processed"     }
aHelpSpa2:={"Digite el ´grupo final que se","procesara" 	} 

PutSX1("MTR263"	,"08","Do Grupo?"   ,"¿De grupo?" ,"From Group?","mv_ch8","C",4 ,0,0,"G"," ","SBM"," "," ","mv_par08"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR263" ,"09","Ate Grupo ?" ,"¿A Grupo ? ","To Group ?" ,"mv_ch9","C",04,0,0,"G"," ","SBM"," ","S","mv_par09"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor:={"Moeda a ser considerada na impressão","do relatório"}
aHelpSpa:={"Moneda a ser considerada en la" ," impresion del informe."}
aHelpEng:={"Currency to be considered in report","print "}

PutSx1("MTR263","10","Qual Moeda ?", "¿Qué Moneda imprimir?", "What Coin Print?",'mv_cha','N', 1, 0, 1,'C','','','','','mv_par10','1ª Moeda','1ª Moneda','1ª Coin','','2ª Moeda','2ª Moneda','2ª Coin','3ª Moeda','3ª Moneda','3ª Coin','4ª Moeda', '4ª Moneda', '4ª Coin', '5ª Moeda', '5ª Moneda','5ª Coin',aHelpPor,aHelpEng,aHelpSpa)



aHelpPor:= {'Selecione o tipo de custo a ser','impresso no relatorio.'		  ,'- Custo Medio' ,'- Custo de Reposição (Somente Argentina)'}
aHelpSpa:= {'Seleccione el tipo de costo que','se imprimira en el informe '   ,' Costo Medio'  ,'- Costo de Reposicion (Solo Argentina)'  }
aHelpEng:= {'Select the type of expense that','will be printed in the report.','- Average cost','- Replacement cost (Only Argentina)'     }

PutSx1("MTR263",'11','Qual Custo Imprimir?', '¿Qué Costo imprimir?', 'What Cost Print?','mv_chb','N', 1, 0, 1,'C','','','','','mv_par11','Medio','Medio','Average','','Reposição','Reposicion','Replacement','','','','', '', '', '', '','',aHelpPor,aHelpEng,aHelpSpa)


//ÚÄÄÄÄÄÄÄÄÄ¿
//³ MATR264 ³
//ÀÄÄÄÄÄÄÄÄÄÙ 


aHelpPor :={"Informe o codigo Inicial dos produtos","a serem processados"         }
aHelpEng :={"Enter the product initial code to be" ,"processed"                   }
aHelpSpa :={"Digite el codigo inicial de los"      ,"productos que se procesaran" }
aHelpPor2:={"Informe o codigo Final dos produtos"  ,"a serem processados"         }
aHelpEng2:={"Enter the product final code to be"   ,"processed"                   }
aHelpSpa2 :={"Digite el codigo final de los"        ,"productos que se procesaran" }

PutSX1("MTR264"	,"01","Do Produto?"   ,"¿De producto?","From Product?","mv_ch1","C",15,0,0,"G"," ","SB1"," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor ,aHelpEng ,aHelpSpa) 
PutSX1("MTR264"	,"02","Ate o Produto?","¿A producto?" ,"To Product?"  ,"mv_ch2","C",15,0,0,"G"," ","SB1"," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2) 



aHelpPor :={"Tipo inicial a ser considerado no"   ,"filtro"}
aHelpEng :={"Type initial to be processed in the" ,"filter"}
aHelpSpa :={"Tipo inicial a ser considerado en el","filtro"}
aHelpPor2:={"Tipo final a ser considerado no"     ,"filtro"}
aHelpEng2:={"Type final to be processed in the "  ,"filter"}
aHelpSpa2 :={"Tipo final a ser considerado en el"  ,"filtro"}

PutSx1("MTR264","03","De Tipo" ,"¿Tipo de?","From Type","mv_ch3","C",2,0,0,"G","","02","","","mv_par03","","",""," " ,"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1("MTR264","04","Ate Tipo","¿Tipo a ?","To Type" ,"mv_ch4","C",2,0,0,"G","","02","","","mv_par04","","","","ZZ","","","","","","","","","","","","",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor :={"Informe o periodo inicial a ser" ,"processado"}
aHelpSpa :={"Digite el periodo inicial que se","procesara" }
aHelpEng :={"Enter the initial period to be"  ,"processed" }
aHelpPor2:={"Informe o periodo final a ser "  ,"processado"}
aHelpEng2:={"Enter the final period to be"    ,"processed" }
aHelpSpa2:={"Digite el periodo final que se"  ,"procesara" } 

PutSX1("MTR264"	,"05","Do Periodo?" ,"¿De periodo?" ,"From Period?","mv_ch5","D",8,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR264"	,"06","Ate Periodo?","¿A periodo?" ,"To Period?"  ,"mv_ch6","D",8,0,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor :={"Armazen que será considerado na"   ,"impressão do relatorio"}
aHelpSpa :={"Almacen que sera considerado en la","impresion del informe" }
aHelpEng :={"Warehouse to be considered in"     ,"Report print"          }

PutSX1("MTR264"	,"07","Que Armazen?","¿Que Almacen?","What Warehouse?","mv_ch7","C",6,0,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa)



aHelpPor :={"Informe o grupo inical a"     ,"ser processado"}
aHelpEng :={"Enter the bgin group to"      ,"be processed"  }
aHelpSpa :={"Digite el Grupo inicial que"  ,"se procesara"  }
aHelpPor2:={"Informe o grupo final a ser " ,"processado"    }
aHelpEng2:={"Enter the final group to be"  ,"processed"     }
aHelpSpa2:={"Digite el ´grupo final que se","procesara" 	} 

PutSX1("MTR264"	,"08","Do Grupo?"   ,"¿De grupo?" ,"From Group?","mv_ch8","C",4 ,0,0,"G"," ","SBM"," "," ","mv_par08"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR264" ,"09","Ate Grupo ?" ,"¿A Grupo ? ","To Group ?" ,"mv_ch9","C",04,0,0,"G"," ","SBM"," ","S","mv_par09"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)


//ÚÄÄÄÄÄÄÄÄÄ¿
//³ MATR266 ³
//ÀÄÄÄÄÄÄÄÄÄÙ 

aHelpPor := {"Cliente inicial a ser considerado no"   ,"filtro de Saldos em poder"			  ,"de Terceros (SB6)."      }
aHelpEng := {"Enter the customer initial code to be"  ,"Filter the Sald In 3rd Party (SB6)."                             }
aHelpSpa := {"Cliente inicial a ser considerado en el","filtro del archivo de Saldos en poder","deTerceros (SB6)."       }
aHelpPor2:= {"Cliente final a ser considerado no"     ,"filtro de Saldos em poder"			  ,"de Terceros (SB6)."      }
aHelpEng2:= {"Enter the customer initial code to be"  ,"Filter the Sald In 3rd Party (SB6)."                             }
aHelpSpa2:= {"Cliente Final a ser considerado en el"  ,"filtro del archivo de Saldos en poder","deTerceros (SB6)."       }

PutSx1("MTR266", "01","Do Cliente ?"   ,"¿De Cliente ?" ,"From Customer ?","MV_CH1","C",6,0,0,"G",,"CLI","","","mv_par01","","","","","","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSx1("MTR266", "02","Ate o Cliente ?","¿A Cliente ?","To Customer ?"    ,"MV_CH2","C",6,0,0,"G",,"CLI","","","mv_par02","","","","","","","","","","","","","","",""," ",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor := {"Fornecedor inicial a ser considerado no","filtro de Saldos em poder"			  ,"de Terceros (SB6)."      }
aHelpEng := {"Enter the supplier initial code to be"  ,"Filter the Sald In 3rd Party (SB6)."                             }
aHelpSpa := {"Proveedor inicial a ser considerado en" ,"el filtro del archivo de Saldos en "  ,"poder de Terceros (SB6)."}
aHelpPor2:= {"Fornecedor Final a ser considerado no"  ,"filtro de Saldos em poder"			  ,"deTerceros (SB6)."       }
aHelpEng2:= {"Enter the supplier Final code to be"    ,"Filter the Sald In 3rd Party (SB6)."                             }
aHelpSpa2:= {"Proveedor Final a ser considerado en"   ,"el filtro del archivo de Saldos en "  ,"poder de Terceros (SB6)."}

PutSx1("MTR266","03","Do Fornecedor?" ,"¿De proveedor?","From supplier?","mv_ch3","C",6,0,0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSx1("MTR266","04","Até Fornecedor?","¿A proveedor?" ,"To supplier?"  ,"mv_ch4","C",6,0,0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","",""," ",aHelpPor2,aHelpEng2,aHelpSpa2) 



aHelpPor :={"Informe o codigo Inicial dos produtos","a serem processados"         }
aHelpEng :={"Enter the product initial code to be" ,"processed"                   }
aHelpSpa :={"Digite el codigo inicial de los"      ,"productos que se procesaran" }
aHelpPor2:={"Informe o codigo Final dos produtos"  ,"a serem processados"         }
aHelpEng2:={"Enter the product final code to be"   ,"processed"                   }
aHelpSpa2:={"Digite el codigo final de los"        ,"productos que se procesaran" }

PutSX1("MTR266","05","Do Produto?"   ,"¿De producto?","From Product?","mv_ch5","C",15,0,0,"G"," ","SB1"," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor ,aHelpEng ,aHelpSpa) 
PutSX1("MTR266","06","Ate o Produto?","¿A producto?" ,"To Product?"  ,"mv_ch6","C",15,0,0,"G"," ","SB1"," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2) 



aHelpPor :={"Informe a Data Inicial a ser"  ,"processada(Digitação)SB6" }
aHelpSpa :={"Digite el Fecha Inicial que se","procesara (Digitacion)SB6"}
aHelpEng :={"Enter the Start date to be"    ,"processed (Digitation)SB6"}
aHelpPor2:={"Informe a Data Final a ser "   ,"processada(Digitação)SB6" }
aHelpEng2:={"Enter the End Data to be"      ,"processed (Digitation)SB6"}
aHelpSpa2:={"Digite el Fecha Final que se"  ,"procesara (Digitacion)SB6"} 

PutSX1("MTR266","07","Data Inicial?","¿Fecha Inicial?" ,"Start date?","mv_ch7","D",8,0,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR266","08","Data Final?"  ,"¿Fecha Final?"   ,"End Data?"  ,"mv_ch8","D",8,0,0,"G"," "," "," "," ","mv_par08"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)



aHelpPor:= {'Opção da impressão do relatorio' ,'- Fat   DE Terceiros'  ,'- Fat EM Terceiros'  }
aHelpSpa:= {'Opcion de impresion del informe:','- Fact. DE Terceros '  ,'- Fact. EN Terceros' }
aHelpEng:= {'Printer option the report'       ,'- Voice From 3rd Party','- Voice In 3rd Party'}
  
PutSx1("MTR266",'09','Tipo?', '¿Tipo?', 'Type?','mv_chb','N', 1, 0, 1,'C','','','','','mv_par09','DE Terceiros','DE Terceros','From 3rd Party','','EM Terceiros','EN Terceiros','In 3rd Party','','','','', '', '', '', '','',aHelpPor,aHelpEng,aHelpSpa)



aHelpPor :={"Informe a Data Inicial a ser"  ,"processada(Devolução)SB6" }
aHelpSpa :={"Digite el Fecha Inicial que se","procesara (Devolucion)SB6"}
aHelpEng :={"Enter the Start date to be"    ,"processed (Devolution)SB6"}
aHelpPor2:={"Informe a Data Final a ser "   ,"processada(Devolução)SB6" }
aHelpEng2:={"Enter the End Data to be"      ,"processed (Devolution)SB6"}
aHelpSpa2:={"Digite el Fecha Final que se"  ,"procesara (Devolucion)SB6"} 

PutSX1("MTR266","10","Da Dt.Devolução"   ,"¿De Fch Devolucion?" ,"From Dt Devolution?","mv_cha","D",8,0,0,"G"," "," "," "," ","mv_par10"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 
PutSX1("MTR266","11","A Dt. Devolução?"  ,"¿A Fch Devolucion?"  ,"To Dt Devolution?"  ,"mv_chb","D",8,0,0,"G"," "," "," "," ","mv_par11"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2)


//ÚÄÄÄÄÄÄÄÄÄ¿
//³ MATR267 ³
//ÀÄÄÄÄÄÄÄÄÄÙ 

aHelpPor :={"Informe o codigo Inicial dos produtos","a serem processados"         }
aHelpEng :={"Enter the product initial code to be" ,"processed"                   }
aHelpSpa :={"Digite el codigo inicial de los"      ,"productos que se procesaran" }
aHelpPor2:={"Informe o codigo Final dos produtos"  ,"a serem processados"         }
aHelpEng2:={"Enter the product final code to be"   ,"processed"                   }
aHelpSpa2:={"Digite el codigo final de los"        ,"productos que se procesaran" }
PutSX1("MTR267","01","Do Produto?"   ,"¿De producto?","From Product?","mv_ch1","C",15,0,0,"G"," ","SB1"," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor ,aHelpEng ,aHelpSpa) 
PutSX1("MTR267","02","Ate o Produto?","¿A producto?" ,"To Product?"  ,"mv_ch2","C",15,0,0,"G"," ","SB1"," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor2,aHelpEng2,aHelpSpa2) 


aHelpPor :={"Informe a Data a ser"    ,"processada(Digitação)SB6" }
aHelpSpa :={"Digite el Fecha que se"  ,"procesara (Digitacion)SB6"}
aHelpEng :={"Enter the date to be"    ,"processed (Digitation)SB6"}
PutSX1("MTR267","03","Data ?","¿Fecha ?" ,"Date?","mv_ch3","D",8,0,0,"G"," "," "," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 


aHelpPor :={"Armazen que será considerado na"   ,"impressão do relatorio"}
aHelpSpa :={"Almacen que sera considerado en la","impresion del informe" }
aHelpEng :={"Warehouse to be considered in"     ,"Report print"          }   
PutSX1("MTR267"	,"04","Que Armazen?","¿Que Almacen?","What Warehouse?","mv_ch4","C",6,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor:={"Custo a ser considerada na impressão","do relatório"}
aHelpSpa:={"Costo a ser considerada en la" ," impresion del informe."}
aHelpEng:={"Cost to be considered in report","print "}
PutSx1("MTR267","05","Qual Custo Imprimir?", "¿Que Costo imprimir?", "What Cust Print?",'mv_ch5','N', 1, 0, 1,'C','','','','','mv_par05','1ª Custo','1ª Costo','1ª Cost','','2ª Custo','2ª Costo','2ª Cost','3ª Custo','3ª Costo','3ª Cost','4ª Custo', '4ª Costo', '4ª Cost', '5ª Custo', '5ª Costo','5ª Cost',aHelpPor,aHelpEng,aHelpSpa)


aHelpPor:={"Informe o Método de Avaliação" }
aHelpEng:={"Enter the Evaluation Method" }
aHelpSpa:={"Informe el Método de Evaluación" }

PutSX1("MTR267","06","Método de Avaliação","Método de Evaluación" ,"Evaluation Method","mv_ch06",;
"C",4 ,0,0,"G"," ","P6"," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 


Return NIL  
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Bruno Schmidt 	     º Data ³  03/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))

Return cProxOrdem





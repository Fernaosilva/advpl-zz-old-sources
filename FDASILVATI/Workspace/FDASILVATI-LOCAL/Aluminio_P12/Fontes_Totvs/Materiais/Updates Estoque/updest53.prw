#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "UPDEST53.CH"
#INCLUDE "FILEIO.CH"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ"
#DEFINE X3_RESER "šA"

#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDEST53  ³ Autor ³Microsiga S/A          ³ Data ³ 03/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update de Estoque utilizado no Protheus Start              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDEST53()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpr	   	:= {}

Private cTitulo    	:= STR0001	//"UPDEST53"
Private cAcao      	:= STR0002	//"Ajuste para criação da tabela DH0"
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

If Type("__LPYME") == "U"
	PUBLIC __LPYME:= .F.
EndIf

cApresenta := STR0005+PULALINHA	//" A rotina de atualização irá ajustar o dicionário de dados com as ultimas atualizações do modulo de estoque e custos para a rotina de Ativo de Fixo"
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
cTerAceite += STR0013	//"PREMISSAS DE UTILIZAÇÃO: Antes de executar esta rotina é obrigatória a realização de uma cópia de segurança geral do sistema Protheus (binário, RPO, dicionários SXs e banco de dados). Faça testes de performance e planeje-se antes de executar esta atualização, pois ela requer acesso exclusivo às tabelas do sistema (ou seja: nenhum usuário poderá acessar o sistema) "
cTerAceite += STR0014+PULALINHA	//"durante toda a sua execução, que pode demorar várias horas para ser finalizada! Depois de iniciada esta rotina não poderá ser interrompida! Qualquer tipo de interrupção (ex.: falta de energia, problemas de hardware, problemas de rede, etc.) poderá danificar todo o sistema! Neste caso deve-se realizar a restauração da cópia de segurança feita imediatamente antes do inicio da atualização antes de executá-la novamente."
cTerAceite += PULALINHA
cTerAceite += STR0015+PULALINHA	//"DIREITOS AUTORAIS: O Software é propriedade da Microsiga e está protegido por leis de direitos autorais do Brasil e disposições de tratados internacionais.  Você reconhece que não lhe será transferido qualquer direito a qualquer propriedade intelectual do Software. "
cTerAceite += PULALINHA
cTerAceite += STR0016	//"LIMITAÇÕES: Exceto se explicitamente disposto em contrário neste Acordo, você não pode: a) modificar o Software ou criar trabalhos derivados do mesmo; b) descompilar, desmontar, fazer engenharia reversa, ou de outras maneiras tentar alterar o código-fonte do Software; c) copiar (exceto para fazer uma cópia de backup), redistribuir, impedir, vender, alugar, arrendar, sublicenciar, atribuir ou de outras maneiras transferir seus direitos ao Software; ou "
cTerAceite += STR0017+PULALINHA	//"d) remover ou alterar qualquer marca registrada, logotipo, registro ou outras advertências proprietárias no Software.  Você pode transferir todos os seus direitos ao Software regidos por este Acordo para outra pessoa transferindo-lhe, permanentemente, o computador pessoal no qual o Software está instalado, contanto que você não retenha nenhuma cópia do Software e que o receptor concorde com todos os termos deste Acordo. "
cTerAceite += PULALINHA
cTerAceite += STR0018	//"ATIVIDADES DE ALTO RISCO: O Software não é tolerante a falhas e não foi projetado, fabricado ou desenvolvido para uso em ambientes perigosos que requerem desempenho à prova de falhas, como na operação de instalações nucleares, navegação de aeronaves ou sistemas de comunicação, controle de tráfego aéreo, dispositivos médicos implantados em seres humanos, máquinas externas de suporte à vida humana, "
cTerAceite += STR0019+PULALINHA	//"dispositivos de controle de explosivos, submarinos, sistemas de armas ou controle de operação de veículos motorizados nos quais a falha do Software poderia levar diretamente à morte, danos pessoais ou danos físicos ou ambientais graves ('Atividades de Alto Risco'). Você concorda em não usar o Software em Atividades de Alto Risco. "
cTerAceite += PULALINHA
cTerAceite += STR0020+PULALINHA	//"RENÚNCIA ÀS GARANTIAS: A Microsiga não garante que o Software satisfará suas exigências, que a operação do mesmo será ininterrupta ou livre de erros, ou que todos os erros de Software serão corrigidos.  Todo o risco no que se refere à qualidade e ao desempenho do Software decorre por sua conta. "
cTerAceite += PULALINHA
cTerAceite += STR0021+PULALINHA	//"O SOFTWARE É FORNECIDO 'COMO ESTÁ' E SEM GARANTIAS DE QUALQUER TIPO, EXPRESSAS OU IMPLÍCITAS, INCLUINDO, MAS NÃO SE LIMITANDO A, GARANTIAS DE TÍTULOS, NÃO-VIOLAÇÃO, COMERCIALIZAÇÃO E ADEQUAÇÃO PARA UMA FINALIDADE EM PARTICULAR.  NENHUMA INFORMAÇÃO OU CONSELHO VERBAL OU POR ESCRITO, FORNECIDOS PELA MICROSIGA, SEUS FUNCIONÁRIOS, DISTRIBUIDORES, REVENDEDORES OU AGENTES AUMENTARÃO O ESCOPO DAS GARANTIAS ACIMA OU CRIARÃO QUALQUER GARANTIA NOVA. "
cTerAceite += PULALINHA
cTerAceite += STR0022+PULALINHA	//"LIMITAÇÃO DE RESPONSABILIDADE: MESMO QUE QUALQUER SOLUÇÃO FORNECIDA NA GARANTIA FALHE EM SEU PROPÓSITO ESSENCIAL, EM NENHUM EVENTO A MICROSIGA TERÁ OBRIGAÇÕES POR QUALQUER DANO ESPECIAL, CONSEQÜENTE, INDIRETO OU SEMELHANTE, INCLUINDO PERDA DE LUCROS OU DADOS, DERIVADOS DO USO OU INABILIDADE DE USAR O SOFTWARE, OU QUAISQUER DADOS FORNECIDOS, MESMO QUE A MICROSIGA OU OUTRA PARTE TENHA SIDO AVISADA DA POSSIBILIDADE DE TAL DANO, OU EM QUALQUER REIVINDICAÇÃO DE QUALQUER OUTRA PARTE. "
cTerAceite += PULALINHA
cTerAceite += STR0023+PULALINHA	//"ALGUMAS JURISDIÇÕES NÃO PERMITEM A LIMITAÇÃO OU EXCLUSÃO DE RESPONSABILIDADE POR DANOS INCIDENTAIS OU CONSEQÜENTES; PORTANTO, A LIMITAÇÃO OU EXCLUSÃO ACIMA PODE NÃO SE APLICAR AO SEU CASO. "
cTerAceite += PULALINHA
cTerAceite += STR0024+PULALINHA	//"TERMO: Este Acordo é válido até ser terminado.  Este Acordo terminará, e a licença concedida a você por este Acordo será revogada, imediatamente, sem qualquer advertência da Microsiga, se você não obedecer a qualquer disposição deste Acordo.  Ao término do mesmo, você deverá destruir o Software. "
cTerAceite += PULALINHA
cTerAceite += STR0025+PULALINHA	//"ACORDO INTEGRAL: Este Acordo constitui o acordo integral entre você e a Microsiga, no que se refere ao Software licenciado, e substitui todas as comunicações, as representações, as compreensões e os acordos anteriores, verbais ou por escrito, entre você e a Microsiga relativos a este Software.  Este Acordo não pode ser modificado ou renunciado, exceto por escrito e assinado por uma autoridade ou outro representante autorizado de cada parte."
cTerAceite += PULALINHA
cTerAceite += STR0026+PULALINHA	//"Se qualquer disposição for considerada inválida, todas as outras permanecerão válidas, a menos que impeça o propósito de nosso Acordo.  A falha de qualquer parte em reforçar qualquer direito concedido neste documento, ou em entrar em ação contra a outra parte no caso de qualquer violação, não será considerada uma desistência à subseqüente execução dos direitos ou à subseqüente ação no caso de futuras violações."

SET DELETED ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final("SIGAMAT.EMP com problemas!")//"SIGAMAT.EMP com problemas!" 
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
DEFINE DIALOG oDlgUpd TITLE "SIGAEST - Update" FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAEST - Update"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 120, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT "Cancelar"  SIZE 60, 14 ACTION If(oBtnCancelar:cCaption=="Cancelar"  , oDlgUpd:End(), GravaLog(.T., cLogUpdate, @lGravouLog))                      	OF oDlgUpd PIXEL	//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT "Avancar"  SIZE 60, 14 ACTION If(oBtnAvanca:cCaption  =='&Finalizar' , (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End()), SelePanel(@nTela)) OF oDlgUpd PIXEL		//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 1                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR "Bem-Vindo!" 	OF oPanel1                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 180,100	FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 2                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite 		VAR "Leia com atencao!" 	OF oPanel2 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     		VAR cTerAceite  OF oPanel2 MEMO PIXEL 	SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite 	VAR lConcordo PROMPT "Sim, li e aceito o termo acima." SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 3                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oList := TWBrowse():New( 15, 10, 170, 65,,{ "", "Código", "Empresa" },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 

@ 080,005 GET oMemo3 VAR cEscEmp          OF oPanel3 MEMO PIXEL SIZE 180,80 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 4                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR "Atualizações Realizadas:" OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:" 
@ 050,000 SAY oItemAju   VAR cItemAju   	              OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)      	         	OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)          	       OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)              	   	OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                  OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15	OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15	OF oPanel4 UPDATE PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PAINEL 5                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR "Atualizações realizadas:" 	OF oPanel5 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate	OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
			cAcao                   := "Execucao do ajuste"; oAcao:Refresh()//"Execucao do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := "Andamento do ajuste de cada tabela:"; oItemAju:Refresh()	//"Andamento do ajuste de cada tabela:" 
			oAtuTotal:cCaption      := "Ajuste finalizado!"; oAtuTotal:Refresh()	//"Ajuste finalizado!"
			oAtuParc1:cCaption      := "Ajuste das tabelas finalizado!"; oAtuParc1:Refresh()	//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert("Selecione a empresa")//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   := "Ajuste finalizado!"; oAcao:Refresh()	//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := "&Salvar Log"	//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := "&Finalizar"	//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
			Final("SIGAMAT.EMP em uso!" )//"SIGAMAT.EMP em uso!" 
			Return
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)
			oAtuParc3:cCaption := "Executando compatibilizador para a empresa: "+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)//"Executando compatibilizador para a empresa: "  
		
			MsgRun("Aguarde... Iniciando Empresa " +AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',"Aguarde..." ,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, FWGETCODFILIAL, cModulo) ,CursorArrow()})	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += ">> Ajuste Iniciado em " +DtoC(Date())+", as " +SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += "LOG do update de estoque e custos - Integração Ativo Fixo"  +PULALINHA//"LOG do update de estoque e custos - Integração Ativo Fixo"
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX3              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Dicionario SX3"
			cTexto += UpdAtuSX3()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Help de Campo               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Help de Campo"
			cTexto += UpdAtuHlp()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SIX              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Dicionario SIX"
			cTexto += UpdAtuSIX()
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX2              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Dicionario SX2"
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Dicionario SX1              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Dicionario SX1"+"SX1"
			cTexto += UpdAtuSX1()
			oMtTotal:Set(++nAtuTotal); SysRefresh()	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Dicionario SX7"+"SX7"
			cTexto += UpdAtuSX7()
			oMtTotal:Set(++nAtuTotal); SysRefresh()	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizando Estrutura do banco de dados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Atualizando Estrutura do banco de dados"
			If Len(aArqUpd) > 0
				nAtuParci       := 1
				oMtParci:nTotal := Len(aArqUpd)+1
			Else
				oMtParci:nTotal := 2
				oMtParci:Set(++nAtuParci); SysRefresh()
			EndIf
			__SetX31Mode(.F.)
			cTexto += "Atualizado estrutura física dos arquivos:"+PULALINHA//"Atualizado estrutura física dos arquivos:"
			For nX := 1 To Len(aArqUpd)
				oMtParci:Set(++nAtuParci)
				oAtuParc1:cCaption := "Atualizando estrutura física do arquivo "+aArqUpd[nX]//"Atualizando estrutura física do arquivo "  
				cTexto += aArqUpd[nX]+PULALINHA
				If Select(aArqUpd[nX])>0
					dbSelecTArea(aArqUpd[nX])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nX])
				If __GetX31Error()
					Alert(__GetX31Trace())
					cTexto += "Falha ao atualizar estrutura física do arquivo "+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
				EndIf
			Next nY
			
			lMsHelpAuto := .F. 			//-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL 	//-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += "*Ajuste feito nas tabelas da filial"+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL)+':'+PULALINHA	//"*Ajuste feito nas tabelas da filial"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := "Empresa: "+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+" / Filial: "+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL); oAtuTotal:Refresh()//"Empresa: "##" / Filial: "
			
			MsgRun("Empresa: "+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),"Aguarde... Finalizando Ambiente da Empresa " ,{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
		EndIf
		
		cTexto += PULALINHA
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o LOG do ajuste ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUpdate := cTexto

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
Local cMask      := "Arquivos de Log (*.LOG) |*.log|"	//"Arquivos de Log (*.LOG) |*.log|"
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
		Alert("Este LOG foi salvo automaticamente como "+cFile+" no diretorio dos SXs.")	//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Alert("A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("+cFile+').')		//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
	
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UpdAtuSX3  ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao utilizada realizar a atualizacao do dicionario SX3  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX3()
Local aAreaSX3	:= SX3->(GetArea())
Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local nPosGrupo := 0
Local nPosSize  := 0
Local lSX3	 	:= .F.
Local lInc      := .T.
Local cAlias 	:= ''   
Local cOrdem    := '01'
Local cTexto    := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. | 
//| Utilize a mesma ordem indicada na matriz aEstrut      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA"	,"X3_TITENG" ,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  ,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER",;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	,"X3_PYME"}

SX3->(dbSetOrder(2))   

If !SX3->(MsSeek("DH0_FILIAL"))
	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_FILIAL",;	    				//Campo
				"C",;									//Tipo
				FWGETTAMFILIAL,;						//Tamanho
				0,;										//Decimal
				"Filial",;		 						//Titulo
				"Filial",; 	 						//Titulo SPA
				"Filial",;	   							//Titulo ENG
				"Filial do sistema",;  	 			//Descricao
				"Filial do sistema",;  	 	   		//Descricao SPA
				"Filial do sistema",;      		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;								//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"033",;								//SXG
				"",;									//FOLDER
				"S"})									//PYME 	   	

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_DOC",;	    					//Campo
				"C",;									//Tipo
				TamSx3("D1_DOC")[1],;				//Tamanho
				0,;										//Decimal
				"Nro. de Doc ",;		 				//Titulo
				"Nro. de Doc ",; 	 					//Titulo SPA
				"Nro. de Doc ",;	   					//Titulo ENG
				"Numero do documento",; 	 		 	//Descricao
				"Numero do documento",; 	 	    	//Descricao SPA
				"Numero do documento",;    		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;								//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"018",;								//SXG
				"",;									//FOLDER
				"S"})									//PYME 	

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_SERIE",;	    					//Campo
				"C",;									//Tipo
				TamSx3("D1_SERIE")[1],;				//Tamanho
				0,;										//Decimal
				"Serie        ",;		 				//Titulo
				"Serie       ",; 	 					//Titulo SPA
				"Serie        ",;	   					//Titulo ENG
				"Serie do Documento",; 	 		 	//Descricao
				"Serie do Documento",; 	 	    	//Descricao SPA
				"Serie do Documento",;    		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 	
	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_ITEM",;	    					//Campo
				"C",;									//Tipo
				TamSx3("D1_ITEM")[1],;				//Tamanho
				0,;										//Decimal
				"Item NF     ",;		 				//Titulo
				"Item NF     ",; 	 					//Titulo SPA
				"Item NF     ",;	   					//Titulo ENG
				"Item da Nota Fiscal",; 	 		 	//Descricao
				"Item da Nota Fiscal",; 	 	    	//Descricao SPA
				"Item da Nota Fiscal",;    		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 	

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_ITATF",;	    					//Campo
				"C",;									//Tipo
				TamSx3("N1_ITEM")[1],;				//Tamanho
				0,;										//Decimal
				"Item Ativo ",;		 				//Titulo
				"Item Ativo ",; 	 					//Titulo SPA
				"Item Ativo ",;	   					//Titulo ENG
				"Item do Ativo Fixo",; 	 		 	//Descricao
				"Item do Ativo Fixo",; 	 	    	//Descricao SPA
				"Item do Ativo Fixo",;    		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
				
	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_FORNEC",;    					//Campo
				"C",;									//Tipo
				TamSx3("D1_FORNECE")[1],;			//Tamanho
				0,;										//Decimal
				"Fornecedor",;		 				//Titulo
				"Fornecedor",; 	 					//Titulo SPA
				"Fornecedor",;	   					//Titulo ENG
				"Codigo do fornecedor",; 		 	//Descricao
				"Codigo do fornecedor",; 	    	//Descricao SPA
				"Codigo do fornecedor",;   		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"001",;								//SXG
				"",;									//FOLDER
				"S"})									//PYME 	

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_LOJA",;    						//Campo
				"C",;									//Tipo
				TamSx3("D1_LOJA")[1],;				//Tamanho
				0,;										//Decimal
				"Loja",;				 				//Titulo
				"Loja",; 	 							//Titulo SPA
				"Loja",;	   							//Titulo ENG
				"Loja do fornecedor",; 		 		//Descricao
				"Loja do fornecedor",; 	    		//Descricao SPA
				"Loja do fornecedor",;   		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"002",;								//SXG
				"",;									//FOLDER
				"S"})									//PYME 	

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_NUMSEQ",;   						//Campo
				"C",;									//Tipo
				TamSx3("D3_NUMSEQ")[1],;				//Tamanho
				0,;										//Decimal
				"Sequencial  ",;						//Titulo
				"Sequencial  ",; 	 					//Titulo SPA
				"Sequencial  ",;	   					//Titulo ENG
				"Numeracao sequencial",; 			//Descricao
				"Numeracao sequencial",; 	   		//Descricao SPA
				"Numeracao sequencial",;   		    //Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_DATA",;  						//Campo
				"D",;									//Tipo
				8,;										//Tamanho
				0,;										//Decimal
				"Dt Emissão  ",;						//Titulo
				"Dt Emissão  ",; 	 					//Titulo SPA
				"Dt Emissão  ",;	   					//Titulo ENG
				"Data de Emissão",; 					//Descricao
				"Data de Emissão",; 	   				//Descricao SPA
				"Data de Emissão",;   			    //Descricao ENG
				"@D",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_CUSTO",;  						//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;										//Decimal
				"Custo",;								//Titulo
				"Custo",; 	 							//Titulo SPA
				"Custo ",;	   							//Titulo ENG
				"Custo de Entrada",; 				//Descricao
				"Custo de Entrada",; 	   			//Descricao SPA
				"Custo de Entrada",;   		 	   //Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_QUANT",;  						//Campo
				"N",;									//Tipo
				11,;									//Tamanho
				2,;										//Decimal
				"Quantidade",;						//Titulo
				"Quantidade",; 	 					//Titulo SPA
				"Quantidade ",;	   					//Titulo ENG
				"Quantidade de Produto",; 			//Descricao
				"Quantidade de Produto",; 	   		//Descricao SPA
				"Quantidade de Produto",;   		//Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_VALICM",;  						//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;										//Decimal
				"Vlr.ICMS ",;							//Titulo
				"Vlr.ICMS ",; 	 					//Titulo SPA
				"Vlr.ICMS ",;	   						//Titulo ENG
				"Valor do ICM do Item",; 			//Descricao
				"Valor do ICM do Item",; 	   		//Descricao SPA
				"Valor do ICM do Item",;   		    //Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
						
	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_VALIPI",;  						//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;										//Decimal
				"Vlr.IPI  ",;							//Titulo
				"Vlr.IPI  ",; 	 					//Titulo SPA
				"Vlr.IPI  ",;	   						//Titulo ENG
				"Valor do IPI do Item ",; 			//Descricao
				"Valor do IPI do Item ",; 	   		//Descricao SPA
				"Valor do IPI do Item ",; 		    //Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_VALPIS",;  						//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;										//Decimal
				"Vlr.PIS ",;							//Titulo
				"Vlr.PIS ",; 	 					//Titulo SPA
				"Vlr.PIS ",;	   						//Titulo ENG
				"Valor do PIS do Item",; 			//Descricao
				"Valor do PIS do Item",; 	   		//Descricao SPA
				"Valor do PIS do Item",;   		    //Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;								//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DH0",;							//Arquivo
		 		cOrdem,;								//Ordem
				"DH0_VALCOF",;  						//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;										//Decimal
				"Vlr.Cofins ",;						//Titulo
				"Vlr.Cofins ",; 	 					//Titulo SPA
				"Vlr.Cofins ",;	   					//Titulo ENG
				"Valor do Cofins do Item",; 		//Descricao
				"Valor do Cofins do Item",; 	 	//Descricao SPA
				"Valor do Cofins do Item",;   		//Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;						//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
EndIf

If !SX3->(MsSeek("D3_TEATF"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("SD3"+"Z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SD3"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	Aadd(aSX3,{	"SD3",;							//Arquivo
		 		cOrdem,;								//Ordem
				"D3_TEATF",;	    					//Campo
				"C",;									//Tipo
				3,;										//Tamanho
				0,;										//Decimal
				"Tipo Entrada",;						//Titulo
				"Tipo Entrada",;						//Titulo SPA
				"Tipo Entrada",;			   			//Titulo ENG
				"Tipo de Entrada da Nota",;			//Descricao
				"Tipo de Entrada da Nota",;			//Descricao SPA
				"Tipo de Entrada da Nota",;  		//Descricao ENG
				"@9",;									//Picture
				"Vazio() .Or. ExistCpo('SF4')",;	//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"SF4",;								//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;						//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
EndIf

If !SX3->(MsSeek("F5_GERAATF"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("SF5"+"Z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF5"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	Aadd(aSX3,{	"SF5",;							//Arquivo
		 		cOrdem,;								//Ordem
				"F5_GERAATF",;	    				//Campo
				"C",;									//Tipo
				1,;										//Tamanho
				0,;										//Decimal
				"Gera Ativo?",;						//Titulo
				"Gera Ativo?",;						//Titulo SPA
				"Gera Ativo?",;			   			//Titulo ENG
				"Gera Ativo?",;						//Descricao
				"Gera Ativo?",;						//Descricao SPA
				"Gera Ativo?",;  						//Descricao ENG
				"",;									//Picture
				"Pertence('12')",;					//VALID
				X3_USADO_EMUSO,;						//USADO
				"'2'",;								//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;						//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"1=Sim;2=Nao",;						//CBOX
				"1=Sim;2=Nao",;						//CBOX SPA
				"1=Sim;2=Nao",;						//CBOX ENG
				"",;									//PICTVAR
				"M->F5_VAL=='N'",;					//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 

	cOrdem  := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem  := RetAsc(Str(cOrdem),2,.T.)
	
	Aadd(aSX3,{	"SF5",;							//Arquivo
		 		cOrdem,;								//Ordem
				"F5_TEATF",;	    					//Campo
				"C",;									//Tipo
				3,;										//Tamanho
				0,;										//Decimal
				"Tipo Entrada",;						//Titulo
				"Tipo Entrada",;						//Titulo SPA
				"Tipo Entrada",;			   			//Titulo ENG
				"Tipo de Entrada da Nota",;			//Descricao
				"Tipo de Entrada da Nota",;			//Descricao SPA
				"Tipo de Entrada da Nota",;  		//Descricao ENG
				"@9",;									//Picture
				"ExistCpo('SF4') .And.MaAvalTes('E',M->F5_TEATF) .And. A230VldTES()",;		//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"SF4",;								//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;						//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
EndIf

If !SX3->(MsSeek("N1_NUMSEQ"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("SN1"+"Z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SN1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	Aadd(aSX3,{	"SN1",;							//Arquivo
		 		cOrdem,;								//Ordem
				"N1_NUMSEQ",;	    					//Campo
				"C",;									//Tipo
				6,;										//Tamanho
				0,;										//Decimal
				"Num. Movimen",;						//Titulo
				"Num. Movimen",;						//Titulo SPA
				"Num. Movimen",;			   			//Titulo ENG
				"Numero Movimentacao",;				//Descricao
				"Numero Movimentacao",;				//Descricao SPA
				"Numero Movimentacao",;				//Descricao ENG
				"@!",;									//Picture
				"",;									//VALID
				X3_USADO_EMUSO,;						//USADO
				"",;									//RELACAO
				"",;									//F3
				1,;										//NIVEL
				X3_NAOOBRIGAT,;						//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME 
EndIf
If SX3->(MsSeek("F5_VAL"))
	If Empty(SX3->X3_WHEN)
		Reclock("SX3",.F.)
		SX3->X3_WHEN		:= "M->F5_GERAATF == '2'"
		SX3->X3_RELACAO	:= "'N'"
		MsUnlock()
	EndIf
EndIf   

nAtuParci 		:= 0
oMtParci:nTotal := Len(aSX3)

For i:= 1 To Len(aSX3)
	oMtParci:Set(++nAtuParci); SysRefresh()
	If !Empty(aSX3[i][1])

		If nPosGrupo > 0 .And. nPosSize > 0
			//Verifica se o campo esta relacionado a algum grupo
			If !Empty(aSx3[i,nPosGrupo])
				dbSelectArea("SXG")
				dbSetOrder(1)
				//Verifica a existencia do grupo
				If dbSeek(aSx3[i,nPosGrupo])
					//Atualiza tamanho do campo
					aSx3[i,nPosSize] := SXG->XG_SIZE 
				Else
					//Limpa o grupo de campo
					aSx3[i,nPosGrupo]:= ""
				EndIf
			EndIf
		EndIf
		
		dbSelectArea("SX3")
		dbSetOrder(2)
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			lInc := .T.
		Else	
			RecLock("SX3",.F.)
			lInc := .F.
		Endif
		For j:=1 To Len(aSX3[i])		
			If FieldPos(aEstrut[j])>0
				If lInc .Or. aEstrut[j] != "X3_ORDEM"
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			EndIf
		Next j
		dbCommit()        
		MsUnLock()
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
			cTexto += "Atualizada estrutura do arquivo: " + aSX3[i,1] + PULALINHA	//"Atualizada estrutura do arquivo: "
			oAtuParc1:cCaption := "Atualizando estrutura do arquivo " + aSX3[i,1]	//"Atualizando estrutura do arquivo "
		EndIf
	EndIf
Next i

RestArea(aAreaSX3)
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    | UpdAtuHlp ³ Autor ³Microsiga S/A         ³ Data ³09/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao utilizada para atualizar os helps de campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuHlp()
Local cTexto   := ''
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//DH0_FILIAL
Aadd( aHelpPor, "Filial do Sistema"						)
Aadd( aHelpEng, "System Branch"								)
Aadd( aHelpSpa, "Sucursal del Sistema"						)
PutSX1Help("P"+"DH0_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_DOC
Aadd( aHelpPor, "Número da nota fiscal do fornecedor. "	)	  
Aadd( aHelpEng, "Number of tax vendor note." 				)
Aadd( aHelpSpa, ""											)
PutSX1Help("P"+"DH0_DOC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_SERIE
Aadd( aHelpPor, "Serie da Nota Fiscal   "	)	  
Aadd( aHelpEng, "Serie Invoice"  			)
Aadd( aHelpSpa, ""							)
PutSX1Help("P"+"DH0_SERIE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_ITEM
Aadd( aHelpPor, "Item da Nota Fiscal."	)	  
Aadd( aHelpEng, "Item Invoice"  		)
Aadd( aHelpSpa, ""							)
PutSX1Help("P"+"DH0_ITEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_FORNEC
Aadd( aHelpPor, "Código identificador do fornecedor no sistema."	)	  
Aadd( aHelpEng, "Supplier of the identifier in the system."  		)
Aadd( aHelpSpa, ""							)
PutSX1Help("P"+"DH0_FORNEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_LOJA
Aadd( aHelpPor, "Loja do fornecedor"	)	  
Aadd( aHelpEng, "Vendor Store"  		)
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_LOJA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_NUMSEQ
Aadd( aHelpPor, "Sequencial do SD3 que originou"	)	  
Aadd( aHelpEng, "Sequential of SD3 that originated" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_NUMSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_DATA
Aadd( aHelpPor, "Data de emissão do movimento"	)	  
Aadd( aHelpEng, "Date of issue of the movement" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_DATA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_CUSTO
Aadd( aHelpPor, "Custo de Entrada do Material"	)	  
Aadd( aHelpEng, "Material Input Cost" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_CUSTO",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_QUANT
Aadd( aHelpPor, "Quantidade de Material"	)	  
Aadd( aHelpEng, "Material Quantity" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_QUANT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_VALICM
Aadd( aHelpPor, "Valor do ICMS"	)	  
Aadd( aHelpEng, "ICMS value" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_VALICM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_VALIPI
Aadd( aHelpPor, "Valor do IPI"	)	  
Aadd( aHelpEng, "IPI value" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_VALIPI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//DH0_VALPIS
Aadd( aHelpPor, "Valor do PIS"	)	  
Aadd( aHelpEng, "PIS value" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_VALPIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
//DH0_VALCOF
Aadd( aHelpPor, "Valor do COFINS"	)	  
Aadd( aHelpEng, "COFINS value" )
Aadd( aHelpSpa, ""						)
PutSX1Help("P"+"DH0_VALCOF",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//F5_TEATF
Aadd( aHelpPor, "Tipo de TES para transaçöes"				)	  
Aadd( aHelpPor, "de transposição de estoque para"		)
Aadd( aHelpPor, "ativo, sendo: Códigos <= que 500"		)	
Aadd( aHelpPor, "e que o campo F4_ATUATF igual S=SIM"	)	
Aadd( aHelpEng, "Type of TES for transactions"			)	  
Aadd( aHelpEng, "stock transposition to"					)
Aadd( aHelpEng, "assets, of which:"						)	
Aadd( aHelpEng, "Codes <= 500"								)	
Aadd( aHelpSpa, ""											)
PutSX1Help("P"+"F5_TEATF",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

//A240TESSD3
Aadd( aHelpPor, "O tipo de movimentação selecionada"		)	  
Aadd( aHelpPor, "requer uma TES de entrada para "		)
Aadd( aHelpPor, "transposição de ativo"					)	
Aadd( aHelpEng, "The type selected drive"					)	  
Aadd( aHelpEng, "requires an input for TES"				)
Aadd( aHelpEng, "active transposition"						)	
Aadd( aHelpSpa, ""											)
PutSX1Help("P"+"A240TESSD3",aHelpPor,aHelpEng,aHelpSpa,.T.)

cTexto += "Atualizado help dos campos."+PULALINHA//"Atualizado help dos campos."

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    | UpdAtuSX2 ³ Autor ³Microsiga S/A         ³ Data ³20/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao utilizada para atualizar o dicionario SX2           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX2()
Local cTexto 	:= ""
Local cPath		:= ""

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SB1")
cPath := SX2->X2_PATH
If !dbSeek("DH0")
	RecLock("SX2",.T.)
	Replace X2_CHAVE With "DH0"
	Replace X2_PATH  With cPath
	Replace X2_ARQUIVO With "DH0"+SM0->M0_CODIGO+"0"
	Replace X2_NOME With "Notas Fiscais X Movim. Internos"
	Replace X2_NOMESPA With "Notas Fiscais X Movim. Internos"
	Replace X2_NOMEENG With "Notas Fiscais X Movim. Internos"
	Replace X2_MODO With "E"
	Replace X2_MODOUN With "E"
	Replace X2_MODOEMP With "E"		
	Replace X2_UNICO With "DH0_FILIAL+DH0_DOC+DH0_SERIE+DH0_ITEM+DH0_ITATF+DH0_FORNEC+DH0_LOJA+DH0_NUMSEQ+DTOS(DH0_DATA)"
	Replace X2_PYME With "S"
	Replace X2_MODULO With 4
	Replace X2_DISPLAY With "DH0_DOC+DH0_SERIE+DH0_ITEM+DH0_ITATF+DH0_FORNEC+DH0_LOJA+DH0_NUMSEQ+DTOS(DH0_DATA)"
	MsUnLock()
	cTexto += "Atualizando estrutura física do arquivo "   +"DH0" +PULALINHA  //"Atualizando estrutura física do arquivo "   
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSIX ³ Autor ³Microsiga S/A          ³ Data ³20/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria indices da tabela SCO						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAEST                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSIX()
Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal 	:= 1

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("DH0")
	
	RecLock("SIX",.T.)
	Replace INDICE With "DH0"
	Replace ORDEM With "1"
	Replace CHAVE With "DH0_FILIAL+DH0_DOC+DH0_SERIE+DH0_ITEM+DH0_ITATF+DH0_FORNEC+DH0_LOJA+DH0_NUMSEQ+DTOS(DH0_DATA)"
	Replace DESCRICAO With "Documento+Serie+Item+Item do Ativo+Fornecedor+Loja+Numero de Sequencia+Data de Emissao"
	Replace DESCSPA With "Documento+Serie+Item+Item do Ativo+Fornecedor+Loja+Numero de Sequencia+Data de Emissao"
	Replace DESCENG With "Documento+Serie+Item+Item do Ativo+Fornecedor+Loja+Numero de Sequencia+Data de Emissao"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	
	cTexto += "Atualizando indices da tabela " +" DH0/1" +PULALINHA
	
	RecLock("SIX",.T.)
	Replace INDICE With "DH0"
	Replace ORDEM With "2"
	Replace CHAVE With "DH0_FILIAL+DH0_NUMSEQ"
	Replace DESCRICAO With "Numero de Sequencia"
	Replace DESCSPA With "Numero de Sequencia"
	Replace DESCENG With "Numero de Sequencia"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += "Atualizando indices da tabela " +" DH0/2" +PULALINHA
	
	RecLock("SIX",.T.)
	Replace INDICE With "SD1"
	Replace ORDEM With "D"
	Replace CHAVE With "D1_FILIAL+D1_COD+DTOS(D1_DTDIGIT)"
	Replace DESCRICAO With "Produto+DT Digitacao"
	Replace DESCSPA With "Produto+DT Digitacao"
	Replace DESCENG With "Produto+DT Digitacao"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += "Atualizando indices da tabela " +" SD1/D" +PULALINHA
	
EndIf

oMtParci:Set(++nAtuParci)

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    | UpdAtuSX1 ³ Autor ³Microsiga S/A         ³ Data ³20/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao utilizada para atualizar o dicionario SX1           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX1()
Local aSX1   		:= {}
Local aEstrut		:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX1	 		:= .F.                              
Local cTexto 		:= ""
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}
Local nTamSx1Grp	:= Len(SX1->X1_GRUPO)

nAtuParci     	:= 0
oMtParci:nTotal 	:= 1

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data inicio de emissao dos dados     " )
AADD(aHelpSpa,"Fecha inicial de emision de datos    " )
AADD(aHelpEng,"Data inicio de emissao dos dados     " )

aAdd (aSx1, {PadR("MTR324",nTamSx1Grp), "01", "Data de ? ", "¿De Fecha?", "Data de ? ",;	 
	        "mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTR32401.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data final de emissao dos dados  " )
AADD(aHelpSpa,"Fecha final de emision de datos  " )
AADD(aHelpEng,"Data final de emissao dos dados  " )

aAdd (aSx1, {PadR("MTR324",nTamSx1Grp), "02", "Data Ate ? ", "¿A Fecha? ", "Data Ate ? ",;	 
	        "mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTR32402.",aHelpPor,aHelpEng,aHelpSpa)

oMtParci:Set(++nAtuParci)

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1	:= .T.
			RecLock("SX1",.T.)

			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Perguntas ...")
		EndIf
	EndIf
Next nI

If lSX1
	cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10)
EndIf
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX7 ³ Autor ³Microsiga S/A          ³ Data ³04/02/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX7                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX7()
Local cTexto	:= ""

nAtuParci     	:= 0
oMtParci:nTotal 	:= 1

cTexto  +=  "Inicio da Atualização do SX7" + CRLF + CRLF //'Inicio da Atualização do SX7'
	
dbSelectArea("SX7")
dbSetOrder(1)
If !dbSeek(Padr("D3_TM",10)+"004")
	RecLock("SX7",.T.)   
	Replace X7_CAMPO		With "D3_COD"
	Replace X7_SEQUENC	With "004"
	Replace X7_REGRA 		With "SF5->F5_TEATF"
	Replace X7_CDOMIN 	With "D3_TEATF"
	Replace X7_TIPO 		With "P"
	Replace X7_SEEK   	With "S"
	Replace X7_ALIAS   	With "SF5"	
	Replace X7_ORDEM 		With 1
	Replace X7_CHAVE 		With "xFilial('SF5')+IIf (l241 ,cTM,M->D3_TM )"
	Replace X7_PROPRI 	With "S"
	Replace X7_CONDIC 	With ""
	MsUnLock()
	
	cTexto += "Criado o gatilho" + ' D3_TEATF Seq: 004' + CRLF  //'Criado o gatilho'
EndIf

cTexto += CRLF + "Final da Atualizacao do SX7" + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX7'

oMtParci:Set(++nAtuParci)

Return cTexto
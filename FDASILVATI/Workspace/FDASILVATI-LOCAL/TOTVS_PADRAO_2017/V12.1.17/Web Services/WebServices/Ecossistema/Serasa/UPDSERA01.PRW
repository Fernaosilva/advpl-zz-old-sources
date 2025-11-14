#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDSERA01.CH" 
#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSERA01 ³ Autor ³Microsiga S/A          ³ Data ³ 08/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria campo E1_RELATO para informar se o titulo foi enviado ³±±
±±³          ³ para o Serasa RELATO                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ECOSSISTEMA                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Main Function UPDSERA01()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet:= Nil
Private aArqUpd    := {}
Private aEmpr  := {}

Private cTitulo    := STR0001//"Update GCTUPD12"
Private cAcao      := STR0002//"Ajuste do módulo de Gestão de Contratos"
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cItemAju   := STR0003//"Andamento do ajuste de cada tabela:"
Private cTerAceite := ''
Private cLogUpdate := ''
Private cEscEmp    := STR0004//"Atenção: Para que o Ajuste possa ser efetuado NENHUM usuario pode estar utilizando o sistema!"
Private cEmpAtu    := ''

Private lConcordo  := .F.

Private nTela      := 0
Private nAtuTotal  := 0
Private nAtuParci  := 0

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

cApresenta := STR0005+PULALINHA//" A rotina de atualização irá ajustar o dicionário de dados para permitir o controle dos contratos de venda"

cTerAceite := STR0006+PULALINHA//"Antes que sua atualização inicie, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA

cTerAceite += STR0083+PULALINHA //"ATENÇÃO: LEIA COM ATENÇÃO ANTES DE PROSSEGUIR COM A ATUALIZAÇÃO"
cTerAceite += PULALINHA
cTerAceite += STR0084+PULALINHA //"ACORDO DE LICENÇA DE SOFTWARE PARA USUÁRIO FINAL (ACORDO)"
cTerAceite += PULALINHA
cTerAceite += STR0085+PULALINHA //"TERMOS E CONDIÇÕES"
cTerAceite += PULALINHA
cTerAceite += STR0086+PULALINHA //"ADVERTÊNCIAS LEGAIS: AO CLICAR NA OPÇÃO [SIM, LI E ACEITO O TERMO ACIMA] NO FINAL DESTA JANELA, VOCÊ INDICA QUE LEU E CONCORDOU COM TODOS OS TERMOS DESTE ACORDO E QUE CONSENTE EM SER REGIDO POR ESTE ACORDO E TORNAR-SE PARTE DELE.  A TOTVS ESTÁ DISPOSTA A DISPONIBILIZAR ESTE AJUSTE PARA VOCÊ APENAS SOB A CONDIÇÃO DE QUE VOCÊ CONCORDE COM TODOS OS TERMOS CONTIDOS NESTE ACORDO."
cTerAceite += STR0087 //"  SE VOCÊ NÃO CONCORDA COM TODOS OS TERMOS DESTE ACORDO, CLIQUE NO BOTÃO [CANCELAR] E NÃO PROSSIGA COM O AJUSTE. "
cTerAceite += PULALINHA
cTerAceite += STR0088+PULALINHA //"O ACORDO A SEGUIR É UM ACORDO LEGAL ENTRE VOCÊ (O USUÁRIO FINAL, SEJA UM INDIVÍDUO OU ENTIDADE), E A TOTVS S/A. (PROPRIAMENTE DITA OU SUAS LICENCIADAS). "
cTerAceite += PULALINHA
cTerAceite += STR0089+PULALINHA //"ESTE SOFTWARE É LICENCIADO PELA TOTVS PARA VOCÊ, E QUALQUER RECEPTOR SUBSEQÜENTE DO SOFTWARE, SOMENTE PARA USO SEGUNDO OS TERMOS ESTABELECIDOS NESTE DOCUMENTO. "
cTerAceite += PULALINHA
cTerAceite += STR0090+PULALINHA //"PREMISSAS DE UTILIZAÇÃO: Antes de executar esta rotina é obrigatória a realização de uma cópia de segurança geral do sistema Protheus (binário, RPO, dicionários SXs e banco de dados). Faça testes de performance e planeje-se antes de executar esta atualização, pois ela requer acesso exclusivo às tabelas do sistema (ou seja: nenhum usuário poderá acessar o sistema) durante toda a sua execução, que pode demorar várias horas para ser finalizada!"
cTerAceite += STR0091+PULALINHA //" Depois de iniciada esta rotina não poderá ser interrompida! Qualquer tipo de interrupção (ex.: falta de energia, problemas de hardware, problemas de rede, etc.) poderá danificar todo o sistema! Neste caso deve-se realizar a restauração da cópia de segurança feita imediatamente antes do inicio da atualização antes de executá-la novamente."
cTerAceite += PULALINHA
cTerAceite += STR0092+PULALINHA //"CONCESSÃO DE LICENÇA: A TOTVS lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da atualização denominada UPDSERA01, eximindo-se de qualquer dado resultante da utilização deste. "
cTerAceite += PULALINHA
cTerAceite += STR0093+PULALINHA //"DIREITOS AUTORAIS: O Software é propriedade da TOTVS e está protegido por leis de direitos autorais do Brasil e disposições de tratados internacionais.  Você reconhece que não lhe será transferido qualquer direito a qualquer propriedade intelectual do Software. "
cTerAceite += PULALINHA
cTerAceite += STR0094 //"LIMITAÇÕES: Exceto se explicitamente disposto em contrário neste Acordo, você não pode: a) modificar o Software ou criar trabalhos derivados do mesmo; b) descompilar, desmontar, fazer engenharia reversa, ou de outras maneiras tentar alterar o código-fonte do Software; c) copiar (exceto para fazer uma cópia de backup), redistribuir, impedir, vender, alugar, arrendar, sublicenciar, atribuir ou de outras maneiras transferir seus direitos ao Software; ou"
cTerAceite += STR0095+PULALINHA //" d) remover ou alterar qualquer marca registrada, logotipo, registro ou outras advertências proprietárias no Software.  Você pode transferir todos os seus direitos ao Software regidos por este Acordo para outra pessoa transferindo-lhe, permanentemente, o computador pessoal no qual o Software está instalado, contanto que você não retenha nenhuma cópia do Software e que o receptor concorde com todos os termos deste Acordo. "
cTerAceite += PULALINHA
cTerAceite += STR0096 //"ATIVIDADES DE ALTO RISCO: O Software não é tolerante a falhas e não foi projetado, fabricado ou desenvolvido para uso em ambientes perigosos que requerem desempenho à prova de falhas, como na operação de instalações nucleares, navegação de aeronaves ou sistemas de comunicação, controle de tráfego aéreo, dispositivos médicos implantados em seres humanos, máquinas externas de suporte à vida humana, dispositivos de controle de explosivos, submarinos,"
cTerAceite += STR0097+PULALINHA //" sistemas de armas ou controle de operação de veículos motorizados nos quais a falha do Software poderia levar diretamente à morte, danos pessoais ou danos físicos ou ambientais graves (Atividades de Alto Risco). Você concorda em não usar o Software em Atividades de Alto Risco. "
cTerAceite += PULALINHA
cTerAceite += STR0098+PULALINHA //"RENÚNCIA ÀS GARANTIAS: A TOTVS não garante que o Software satisfará suas exigências, que a operação do mesmo será ininterrupta ou livre de erros, ou que todos os erros de Software serão corrigidos.  Todo o risco no que se refere à qualidade e ao desempenho do Software decorre por sua conta. "
cTerAceite += PULALINHA
cTerAceite += STR0099+PULALINHA //"O SOFTWARE É FORNECIDO [COMO ESTÁ] E SEM GARANTIAS DE QUALQUER TIPO, EXPRESSAS OU IMPLÍCITAS, INCLUINDO, MAS NÃO SE LIMITANDO A, GARANTIAS DE TÍTULOS, NÃO-VIOLAÇÃO, COMERCIALIZAÇÃO E ADEQUAÇÃO PARA UMA FINALIDADE EM PARTICULAR.  NENHUMA INFORMAÇÃO OU CONSELHO VERBAL OU POR ESCRITO, FORNECIDOS PELA TOTVS, SEUS FUNCIONÁRIOS, DISTRIBUIDORES, REVENDEDORES OU AGENTES AUMENTARÃO O ESCOPO DAS GARANTIAS ACIMA OU CRIARÃO QUALQUER GARANTIA NOVA. "
cTerAceite += PULALINHA
cTerAceite += STR0100+PULALINHA //"LIMITAÇÃO DE RESPONSABILIDADE: MESMO QUE QUALQUER SOLUÇÃO FORNECIDA NA GARANTIA FALHE EM SEU PROPÓSITO ESSENCIAL, EM NENHUM EVENTO A TOTVS TERÁ OBRIGAÇÕES POR QUALQUER DANO ESPECIAL, CONSEQÜENTE, INDIRETO OU SEMELHANTE, INCLUINDO PERDA DE LUCROS OU DADOS, DERIVADOS DO USO OU INABILIDADE DE USAR O SOFTWARE, OU QUAISQUER DADOS FORNECIDOS, MESMO QUE A TOTVS OU OUTRA PARTE TENHA SIDO AVISADA DA POSSIBILIDADE DE TAL DANO, OU EM QUALQUER"
cTerAceite += STR0101+PULALINHA //" REIVINDICAÇÃO DE QUALQUER OUTRA PARTE.  ALGUMAS JURISDIÇÕES NÃO PERMITEM A LIMITAÇÃO OU EXCLUSÃO DE RESPONSABILIDADE POR DANOS INCIDENTAIS OU CONSEQÜENTES; PORTANTO, A LIMITAÇÃO OU EXCLUSÃO ACIMA PODE NÃO SE APLICAR AO SEU CASO. "
cTerAceite += PULALINHA
cTerAceite += STR0102+PULALINHA //"TERMO: Este Acordo é válido até ser terminado.  Este Acordo terminará, e a licença concedida a você por este Acordo será revogada, imediatamente, sem qualquer advertência da TOTVS, se você não obedecer a qualquer disposição deste Acordo.  Ao término do mesmo, você deverá destruir o Software. "
cTerAceite += PULALINHA
cTerAceite += STR0103 //"ACORDO INTEGRAL: Este Acordo constitui o acordo integral entre você e a TOTVS, no que se refere ao Software licenciado, e substitui todas as comunicações, as representações, as compreensões e os acordos anteriores, verbais ou por escrito, entre você e a TOTVS relativos a este Software.  Este Acordo não pode ser modificado ou renunciado, exceto por escrito e assinado por uma autoridade ou outro representante autorizado de cada parte."
cTerAceite += STR0104 //"  Se qualquer disposição for considerada inválida, todas as outras permanecerão válidas, a menos que impeça o propósito de nosso Acordo.  A falha de qualquer parte em reforçar qualquer direito concedido neste documento, ou em entrar em ação contra a outra parte no caso de qualquer violação, não será considerada uma desistência à subseqüente execução dos direitos ou à subseqüente ação no caso de futuras violações."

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

DEFINE DIALOG oDlgUpd TITLE STR0029 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAGCT - Update"
@ 000,000 BITMAP oBmp RESNAME 'ProjetoAP' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0030    SIZE 60, 14 ACTION If(oBtnCancelar:cCaption==STR0030  , oDlgUpd:End(), GravaLog(.T., cLogUpdate, @lGravouLog))                      OF oDlgUpd PIXEL//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0031  SIZE 60, 14 ACTION If(oBtnAvanca:cCaption  =='&Finalizar' , (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End()), SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0032 OF oPanel1                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0033 OF oPanel2                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite VAR lConcordo PROMPT STR0034 SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )

oList := TWBrowse():New( 15, 10, 150, 65,,{ "", STR0080, STR0081 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 

@ 080,005 GET oMemo3 VAR cEscEmp          OF oPanel3 MEMO PIXEL SIZE 180,80 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0036                            OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:" 
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0037 OF oPanel5                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate  OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSERA01 ³ Autor ³Microsiga S/A          ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Selecao de painel                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTela - Numeracao da Tela                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Serasa - Relato                                            ³±±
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
			cItemAju                := STR0039; oItemAju:Refresh()//"Andamento do ajuste de cada tabela:" 
			oAtuTotal:cCaption      := STR0040; oAtuTotal:Refresh()//"Ajuste finalizado!"
			oAtuParc1:cCaption      := STR0041; oAtuParc1:Refresh()//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0082)//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   := STR0040; oAcao:Refresh()//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0042//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0043//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³Microsiga S/A          ³ Data ³03/07/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento do ajuste das tabelas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Serasa - Relato                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
Local nX         := 0
Local nEmp       := 0
Local lFirst     := .T.

Private cModulo    := 'FIN'
Private lMsFinalAut:= .F.
Private nModulo    := 06 //-- SIGAGCT
Private oMemoLog

For nEmp:=1 to len(aEmpr)
	If aEmpr[nEmp,1]//Verifica se a empresa deve ser atualizada
		cEmpAtu := aEmpr[nEmp,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza variaveis da janela principal ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAtuTotal       := 0
		oMtTotal:nTotal := 2
		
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
				cTexto += STR0049+PULALINHA//"LOG do update GCTUPD09" 
				cTexto += '======================'+PULALINHA
				lFirst := .F.
			EndIf
			cTexto += PULALINHA
			cTexto += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA
			
			oAtuTotal:cCaption := STR0052//"Atualizando SX3"
			cTexto += CNUPAtuSX3()
			oMtTotal:Set(++nAtuTotal); SysRefresh()
				
			oAtuTotal:cCaption := STR0054//"Atualizando estrutura do banco de dados"
		
			If len(aArqUpd) > 0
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
		   
		   oMtTotal:Set(++nAtuTotal); SysRefresh()
			
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0058+AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL)+':'+PULALINHA//"*Ajuste feito nas tabelas da filial"
			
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OpenSM0    ³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSERA01 ³ Autor ³Microsiga S/A          ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Selecao de painel                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodEmp - Codigo da Empresa                                ³±±
±±³          ³ cCodFil - Codigo da Filial                                 ³±±
±±³          ³ cModulo - Numero do Modulo                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Serasa - Relato                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSERA01 ³ Autor ³Microsiga S/A          ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Termo de acordo                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lConcordo - Aceita ou nao os termos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGCT                                                    ³±±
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSERA01 ³ Autor ³Microsiga S/A          ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravacao de log de processamento                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lSalvaUsu - Salva usuario                                  ³±±
±±³          ³ cTexto    - Descricao do log                               ³±±
±±³          ³ lRet      - Retorno                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGCT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)

Local cFile := ''
Local cMask      := STR0061//"Arquivos de Log (*.LOG) |*.log|"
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
		Aviso('GCTUPD12', STR0062+cFile+STR0063, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('GCTUPD12',STR0064+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
	
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CNUPAtuSX3³ Autor ³Microsiga S/A          ³ Data ³ 22/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza estrutura do dicionario de dados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Serasa - Relato                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CNUPAtuSX3()

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local lSX3	 	:= .F.
Local cAlias 	:= ''   
Local cOrdem   := ""
Local lInc     := .T.
Local cTexto   := ""
Local nPosGrupo:= 0
Local nPosSize := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica ordem do arquivo CN1       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SE1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf

If lRet
	AAdd(aSx3,{"SE1",cOrdem,"E1_RELATO","C",1,0,"Env. Relato","Env. Relato","Relato","Enviado no Relato","Relato","Relato","@!","Pertence('12')","€€€€€€€€€€€€€€ ","'2'","",1,"†€","","","S","N","V","R","","","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","","","","","N","",""})
EndIf

nAtuParci := 0
oMtParci:nTotal := len(aSX3)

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
			cTexto += STR0069 + aSX3[i,1] + PULALINHA//"Atualizado estrutura do arquivo: "
			oAtuParc1:cCaption := STR0070 + aSX3[i,1]//"Atualizando estrutura do arquivo "
		EndIf
	EndIf
Next i

dbSelectArea("SX3")
dbSetOrder(2)

Return cTexto
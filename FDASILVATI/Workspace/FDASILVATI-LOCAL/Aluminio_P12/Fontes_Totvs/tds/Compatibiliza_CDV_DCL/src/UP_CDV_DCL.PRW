#Include "PROTHEUS.CH"
#Include "TBICONN.CH"
#Include "FILEIO.CH"
#Include "UPDCDVDCL.CH"
#Define CHAVECDV "LJ8_DIAS"
#Define CHAVEDCL "LJ8_CODINST"
#Define PULALINHA CHR(13)+CHR(10)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPCVDCL  ³ Autor ³TOTVS S.A				³ Data ³ 06/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update utilizado para solucionar conflito dos templates    ³±±
±±³          ³ CDV ( Controle de Despesas de Viagens ) e DCL ( Distribui- ³±±
±±³          ³ dores de Combustíveis e Lubrificantes ) onde usam a mesma  ³±±
±±³          ³ tabela LJ8. Este Update, ira criar a tabela LJN e copiar   ³±±
±±³          ³ as informacoes do teplate DCL para a nova tabela quando o  ³±±
±±³          ³ template DCL estiver instalado.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPCDVDCL()

Local lGravouLog 	:= .F.
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aEmpr	   	:= {}
Private cTitulo    	:= STR0001	//"Update UPDCDVDCL"
Private cAcao      	:= STR0002	//"Compatibilizador dos templates CDV e DCL."
Private cEscEmp    	:= STR0004	//"Atenção: Para que o Ajuste possa ser efetuado NENHUM usuario pode estar utilizando o sistema!"
Private cTexto       := ''
Private cTextoIni    := ''
Private cApresenta 	:= ''
Private cTerAceite 	:= ''
Private cLogUpdate 	:= ''
Private cEmpAtu    	:= ''
Private cPasso       := ''
Private lConcordo  	:= .F.
Private nTela      	:= 0
Private nAtuTotal  	:= 0
Private nAtuParci  	:= 0
Private nRetornoLJ8 := 0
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
Private oPasso 
Private oApresenta
Private oTerAceite
Private oChkAceite
Private oBtnAvanca                                   
Private oBtnCancelar
                                             
cApresenta := STR0005+PULALINHA	//"Este Update resolve o conflito dos templates CDV ( Controle de Despesas de Viagens ) e DCL ( Distribuidores de Combustíveis e Lubrificantes ) onde compartilham a mesma tabela ( LJ8 ). Para o template DCL, a tabela ( LJN ) será criada e suas informações migradas para esta nova tabela."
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
cTerAceite += STR0015+PULALINHA	//"CONCESSÃO DE LICENÇA: A TOTVS lhe concede uma licença limitada, não-exclusiva e revogável para usar a versão de código executável da Atualização do módulo de gestão de contratos denominada UPDEST51, eximindo-se de qualquer dado resultante da utilização deste."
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de diálogo principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE DIALOG oDlgUpd TITLE STR0029 FROM 0, 0 TO 22, 75 SIZE 550, 400 PIXEL//"SIGAEST - Update"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 120, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 185,145 BUTTON oBtnCancelar PROMPT STR0030  SIZE 60, 14 ACTION If(oBtnCancelar:cCaption==STR0030  , oDlgUpd:End(), GravaLog(.T., cLogUpdate, @lGravouLog))                      	OF oDlgUpd PIXEL	//"Cancelar"
@ 185,212 BUTTON oBtnAvanca   PROMPT STR0031  SIZE 60, 14 ACTION If(oBtnAvanca:cCaption  =='&Finalizar' , (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End()), SelePanel(@nTela)) OF oDlgUpd PIXEL		//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de Bem-Vindo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0032 	OF oPanel1                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 180,100	FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termo de aceite ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite 		VAR STR0033 	OF oPanel2                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     		VAR cTerAceite  OF oPanel2 MEMO PIXEL 	SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite 	VAR lConcordo PROMPT STR0034 			SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela mensagem de acesso exclusivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela processamento com progressbar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oFont := TFont():New('Verdana',,-12,.T.)
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 100 SIZE 190, 15 OF oPanel4 UPDATE PIXEL
oPasso := TSay():Create(oPanel4,{||cPasso},35,00,,oFont,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela exibicao do Log ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0037 	 OF oPanel5        	              FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³   Microsiga S/A       ³ Data ³ 06/01/14 ³±±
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
		cAcao                   := STR0038; oAcao:Refresh()//"Execucao do ajuste"
		oPanel4:lVisibleControl	:= .T.
		oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
		oBtnAvanca:lActive      := .F.
		AjustaTabs()
		oBtnAvanca:lActive      := .T.
		oPanel3:lVisibleControl := .F.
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


Local cFile        := ""
Local cMask        := STR0009 //"Arquivos Texto (*.TXT) |*.txt|"
Local cEmpAtu      := ''
Local nRecno       := 0
Local nX           := 0
Local nRecAtu
Local nCFil        := 0
Local lFirst       := .T.
Local lAbriu
Local aSM0	       := {}
Local nEmp		   := 0
Local aAreaSM0
Private cPaisLoc   := ""
Private cMvConsold := ""

Private aArqUpd := {'LJN'}

// Percorre todas as filiais desta empresa
OpenSm0Excl()
aSM0 := AdmAbreSM0()

For nEmp := 1 to len(aSM0)

	RpcSetType(3)
	RpcSetEnv(aSM0[nEmp][SM0_GRPEMP], aSM0[nEmp][SM0_CODFIL] )
	cEmpAtu := aSM0[nEmp,1]
	__cInternet := Nil

	If !OpenSM0(.F.)
		Final(STR0044)//"SIGAMAT.EMP em uso!"
	EndIf

	dbSelectArea('SM0')
	SM0->(dbGotop())
	Do While !SM0->(Eof())
		If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
			Exit
		EndIf
		SM0->(dbSkip())
	EndDo

	If !Empty(SM0->M0_CODIGO)
		
		If lFirst
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTextoIni := STR0047+DtoC(Date())+STR0048+SubStr(Time(), 1, 5) + PULALINHA
			cTextoIni += PULALINHA
			cTextoIni += STR0049+PULALINHA//"LOG da compatibilização dos templates CDV e DCL" 
			cTextoIni += '===============================================' + PULALINHA
			cTextoIni += PULALINHA
			lFirst := .F.
		Else
			cTextoIni := ''	
		Endif
		
		cTextoIni += AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME) + PULALINHA
	
		nRetornoLJ8 = VerificaLJ8() // Analisa a tabela LJ8 para identificar quais os templates foram aplicados

		Do Case

			Case nRetornoLJ8 == 0 // Nenhum dos templates CDV ou DCL foram aplicados 
				
  				 MsgChkTemp('Nenhum dos templates CDV ou DCL foram aplicados.')
				
			Case nRetornoLJ8 == 1 // Só tem o template DCL compatibilizado aplicado

				 MsgChkTemp('Template DCL compatibilizado aplicado e CDV não aplicado.')

			Case nRetornoLJ8 == 2 // CDV e DCL aplicados e atualizados
			 
			 	 MsgChkTemp('Templates CDV e DCL compatibilizados já aplicados.')

			Case nRetornoLJ8 == 3 // Somente o template CDV foi aplicado
			
				 MsgChkTemp('Somente o template CDV foi aplicado.')

			Case nRetornoLJ8 == 4   // Somente o template DCL foi aplicado - Executar o Compatibilizador
			
				 CriaBKP('1/7',20)   // Cria tabela backup de LJ8
				 UpdateSX2('2/7',25) // Atualiza SX2 - Cria tabela LJN   
				 UpdateSX3('3/7',45) // Atualiza SX3 - Cria estrutura de LJN 
				 UpdateSIX('4/7',65) // Atualiza SIX - Cria indice padrao de LJN. 
				 UpdateSXB('5/7',80) // Atualiza SXB - Cria consulta padrao para LJN.
				 UpdateLJN('6/7',95) // Atualiza a nova tabela LJN com as informacoes da LJ8
				 DropLJ8('7/7',100)  // Exclui LJ8 fisicamente e em SX2, SX3, SIX e SXB 
				 Finalizado() 		 // Mostra Progressbar em 100% exibindo Finalizado 

			Case nRetornoLJ8 == 5    // Ambos templates CDV e DCL foram aplicados - Executar o Compatibilizador

				 CriaBKP('1/7',20)    // Cria tabela backup de LJ8 
				 SplitSX2('2/7',40)   // Corrige o SX2 com o nome das tabelas de LJ8 e LJN		
				 SplitSX3('3/7',60)   // Corrige o SX3 com os campos inclusive customizados 
				 SplitSIX('4/7',80)   // Cria os indices padroes de LJ8 e LJN
				 UpdateSXB('5/7',90)  // Atualiza SXB - Cria consulta padrao para LJN
				 DropLJ82('6/7',95)   // Exclui somente a tabela LJ8 fisicamente e referecia em SXB 
				 UpdLJ8LJN('7/7',100) // Cria as tabelas LJ8 e LJN fisicamente e copia conteuno de LJ8 para LJN
				 Finalizado() 		  // Mostra Progressbar em 100% exibindo Finalizado

		EndCase

		cTextoIni += PULALINHA
		cTexto    := cTextoIni + cTexto + PULALINHA
		cTexto    += '==============================================='
	
	EndIf
	
	cTexto += PULALINHA

Next
cLogUpdate := cTexto // Exibe Log

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MsgChkTemp ³ Autor ³     Microsiga S/A    ³ Data ³11/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica em que template a tabela LJ8 pertence             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MsgChkTemp(cMsg)
	cTexto := cMsg + PULALINHA
	cTexto += 'Não existe a necessidade de executar o compatibilizador.' 
	oPasso:SetText('( Passo: 1/1 ) Checando Templates...')
	SysRefresh()
	Sleep(1000)
	oMtTotal:Set(100)
	oPasso:SetText('( Passo: 1/1 ) Checando Templates... ( Finalizado! )')
	SysRefresh()
	Sleep(1000)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerificaLJ8³ Autor ³     Microsiga S/A    ³ Data ³11/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica em que template a tabela LJ8 pertence             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerificaLJ8()

	Local nCodRetorno := 0
	Local aEstLJ8 := {}
	Local lExisteLJN := .F.
	
	dbSelectArea('SX2')
	dbSetOrder(1)

	// Verifica quais templates estao instalados atraves da analise da tabela LJ8
	
	Do Case
	
		Case !SX2->(DBSeek('LJ8')) .AND. !SX2->(DBSeek('LJN'))
			 nCodRetorno := 0 // Nem CDV e nem DCL foram aplicados
			
		Case !SX2->(DBSeek('LJ8')) .AND. SX2->(DBSeek('LJN'))
			 nCodRetorno := 1 // DCL atualizado aplicado e CDV não aplicado
			 
		Case SX2->(DBSeek('LJ8')) .AND. SX2->(DBSeek('LJN'))
		     nCodRetorno := 2 // CDV e DCL aplicados e atualizados
		
		Case SX2->(DBSeek('LJ8')) .AND. !SX2->(DBSeek('LJN'))
			 // Verifica a estrutura da tabela para saber se o template foi 
			 // corretamente instalado
			 
			 dbSelectArea('LJ8')
			 aEstLJ8 := LJ8->(dbStruct())
		
			 Do Case
			
				Case UaScan(aEstLJ8,"LJ8_DIAS") .AND. !UaScan(aEstLJ8,"LJ8_CDINST")
					nCodRetorno := 3 // Somente o template CDV foi aplicado
					
				Case UaScan(aEstLJ8,"LJ8_CDINST") .AND. !UaScan(aEstLJ8,"LJ8_DIAS")
					nCodRetorno := 4 // Somente o template DCL foi aplicado - Executar o Compatibilizador
					
				Case UaScan(aEstLJ8,"LJ8_DIAS") .AND. UaScan(aEstLJ8,"LJ8_CDINST")
					nCodRetorno := 5 // Os dois templates foram aplicados - Executar o Compatibilizador
					 
			 EndCase
		 
	EndCase
	
Return (nCodRetorno) 	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CriaBKP   ³ Autor ³ TOTVS                   ³ Data ³ 18/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao do backup da tabela LJ8                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaBKP(cPasso,nTotal)
Local aSX3      := {}
Local aSIX      := {}
Local aEstrut   := {}
Local lErro     := .F.
Local nLinha    := 0
Local nJ        := 0
Local nI		:= 0

oPasso:SetText('( Passo: ' + cPasso + ' ) Criando cópia da tabela LJ8...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()

// Verifica informacoes da LJ8 em SX2 e faz uma copia para a ZBK com a mesma estrutura.  
dbSelectArea('SX2')
dbSetOrder(1)
If SX2->(MsSeek('LJ8'))
	
	// Pega as Informacoes do LJ8 para serem copiadas para o novo registro em LJN 
 	cX2_CHAVE 	:= 'ZBK'
	cX2_ARQUIVO	:= StrTran(X2_ARQUIVO, "LJ8", "ZBK")
	cX2_NOME	:= X2_NOME 
	cX2_NOMESPA	:= X2_NOMESPA
	cX2_NOMEENG	:= X2_NOMEENG
	cX2_MODO	:= X2_MODO
	cX2_DELET	:= X2_DELET
	cX2_TTS		:= X2_TTS
	cX2_MODULO	:= X2_MODULO
	
	// Cria registro em SX2 com a nova tabela ZBK 
	If RecLock("SX2",.T.)
	 	SX2->X2_CHAVE 	:= cX2_CHAVE
		SX2->X2_ARQUIVO	:= cX2_ARQUIVO
		SX2->X2_NOME	:= cX2_NOME 
		SX2->X2_NOMESPA	:= cX2_NOMESPA
		SX2->X2_NOMEENG	:= cX2_NOMEENG
		SX2->X2_MODO	:= cX2_MODO
		SX2->X2_DELET	:= cX2_DELET
		SX2->X2_TTS		:= cX2_TTS
		SX2->X2_MODULO	:= cX2_MODULO	
		dbCommit()
		MsUnlock()
	EndIf

EndIf

// Verifica informacoes da LJ8 em SX3 e faz uma copia para a BKP com a mesma estrutura.  
dbSelectArea('SX3')
dbSetOrder(1)
If SX3->(DBSeek('LJ8'))

	Do While X3_ARQUIVO == 'LJ8' 
	
		AAdd(aSX3,{X3_ORDEM,X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA,X3_TITENG,;
					 X3_DESCRIC,X3_DESCSPA,X3_DESCENG,X3_PICTURE,X3_VALID,X3_USADO,X3_RELACAO,X3_F3,X3_NIVEL,;
					 X3_RESERV,X3_CHECK,X3_TRIGGER,X3_PROPRI,X3_BROWSE,X3_VISUAL,X3_CONTEXT,X3_OBRIGAT,X3_VLDUSER,;
					 X3_CBOX,X3_CBOXSPA,X3_CBOXENG,X3_PICTVAR,X3_WHEN,X3_INIBRW,X3_GRPSXG,X3_FOLDER,X3_PYME})
		dbSkip()

	EndDo
	
	For nLinha = 1 to Len(aSX3)
		If RecLock("SX3",.T.)
			X3_ARQUIVO 	:= 'ZBK'  
			X3_ORDEM	:= aSX3[nLinha,1] 
			X3_CAMPO	:= StrTran(aSX3[nLinha,2], "LJ8", "ZBK")
			X3_TIPO		:= aSX3[nLinha,3]
			X3_TAMANHO	:= aSX3[nLinha,4]
			X3_DECIMAL	:= aSX3[nLinha,5]
			X3_TITULO	:= aSX3[nLinha,6]
			X3_TITSPA	:= aSX3[nLinha,7]
			X3_TITENG	:= aSX3[nLinha,8]
			X3_DESCRIC	:= aSX3[nLinha,9]
			X3_DESCSPA	:= aSX3[nLinha,10]
			X3_DESCENG	:= aSX3[nLinha,11]
			X3_PICTURE	:= aSX3[nLinha,12]
			X3_VALID	:= StrTran(aSX3[nLinha,13], "LJ8", "ZBK")
			X3_USADO	:= aSX3[nLinha,14]
			X3_RELACAO	:= aSX3[nLinha,15]
			X3_F3		:= aSX3[nLinha,16]
			X3_NIVEL	:= aSX3[nLinha,17]
			X3_RESERV	:= aSX3[nLinha,18]
			X3_CHECK	:= aSX3[nLinha,19]
			X3_TRIGGER	:= aSX3[nLinha,20]
			X3_PROPRI	:= aSX3[nLinha,21]
			X3_BROWSE	:= aSX3[nLinha,22]
			X3_VISUAL	:= aSX3[nLinha,23]
			X3_CONTEXT	:= aSX3[nLinha,24]
			X3_OBRIGAT	:= aSX3[nLinha,25]
			X3_VLDUSER	:= StrTran(aSX3[nLinha,26], "LJ8", "ZBK")
	    	X3_CBOX		:= aSX3[nLinha,27]
	    	X3_CBOXSPA	:= aSX3[nLinha,28]
	    	X3_CBOXENG	:= aSX3[nLinha,29]
	    	X3_PICTVAR	:= aSX3[nLinha,30]
	    	X3_WHEN		:= aSX3[nLinha,31]
	    	X3_INIBRW	:= aSX3[nLinha,32]
	    	X3_GRPSXG	:= aSX3[nLinha,33]
	    	X3_FOLDER	:= aSX3[nLinha,34]
	    	X3_PYME		:= aSX3[nLinha,35]
	    	dbCommit()
			MsUnlock()	
		Else
			lErro := .T.
		EndIf	
	Next nLinha	

	// Criacao de indice apenas com a Filial na tabela ZBK
	
	aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}
	aAdd(aSIX,{'ZBK','1','ZBK_FILIAL','Indice para Copia','','','T','','',''})
	
	dbSelectArea('SIX')
	dbSetOrder(1)
	
	For nI := 1 To Len( aSIX )
		RecLock( 'SIX', .T. )
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	Next nI


	// Criacao da tabela fisica
	If Select('ZBK')>0
		dbSelecTArea('ZBK')
		dbCloseArea()
	EndIf
	ChkFile('ZBK')

	//Copia as informacoes de LJ8 para ZBK
	dbSelectArea('SX3')
	dbSetOrder(1)
	If SX3->(DBSeek('LJ8'))
		aSX3 := {} 
		Do While X3_ARQUIVO == 'LJ8' 
			AAdd(aSX3,X3_CAMPO)
			dbSkip()
		EndDo
	
		dbSelectArea('LJ8')
		dbSetOrder(1)
		Do While !LJ8->(Eof()) 
		
			dbSelectArea('ZBK')
			If RecLock("ZBK",.T.)
				For nI:= 1 To Len(aSX3)
					cCampoLJ8 := 'LJ8->' + aSX3[nI]
					FieldPut(nI,&cCampoLJ8)
				Next nI
				dbCommit()
				MsUnLock()
			Else
				lErro := .T.
			EndIf
			dbSelectArea('LJ8')
			dbSkip()
		EndDo
	
	EndIf
		
	cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na geração do BackUp da tabela LJ8.' + PULALINHA

EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UpdateSX2 ³ Autor ³ TOTVS                   ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de atualizacao da tabela SX2                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdateSX2(cPasso, nTotal)
Local aSX2  := {}
Local lErro := .F.
Local cX2_CHAVE,cX2_ARQUIVO,cX2_NOME,cX2_NOMESPA,cX2_NOMEENG,cX2_MODO,cX2_DELET,cX2_TTS,cX2_MODULO

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SX2...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

// Verifica informacoes da LJ8 em SX2 e faz uma copia para a LJN com a mesma estrutura.  
dbSelectArea('SX2')
dbSetOrder(1)
If SX2->(MsSeek('LJ8'))
	
	// Pega as Informacoes do LJ8 para serem copiadas para o novo registro em LJN 
 	cX2_CHAVE 	:= 'LJN'
	cX2_ARQUIVO	:= StrTran(X2_ARQUIVO, "LJ8", "LJN")
	cX2_NOME	:= X2_NOME 
	cX2_NOMESPA	:= X2_NOMESPA
	cX2_NOMEENG	:= X2_NOMEENG
	cX2_MODO	:= X2_MODO
	cX2_DELET	:= X2_DELET
	cX2_TTS		:= X2_TTS
	cX2_MODULO	:= X2_MODULO
	
	// Cria registro em SX2 com a nova tabela LJN 
	If RecLock("SX2",.T.)
	 	SX2->X2_CHAVE 	:= cX2_CHAVE
		SX2->X2_ARQUIVO	:= cX2_ARQUIVO
		SX2->X2_NOME	:= cX2_NOME 
		SX2->X2_NOMESPA	:= cX2_NOMESPA
		SX2->X2_NOMEENG	:= cX2_NOMEENG
		SX2->X2_MODO	:= cX2_MODO
		SX2->X2_DELET	:= cX2_DELET
		SX2->X2_TTS		:= cX2_TTS
		SX2->X2_MODULO	:= cX2_MODULO	
		dbCommit()
		MsUnlock()
	Else
		lErro := .T.
	EndIf
	
	cTexto += IIf(lErro,'- Erro ','- Sucesso ') + ' na atualização da tabela SX2.' + PULALINHA

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UpdateSX3 ³ Autor ³ TOTVS                   ³ Data ³ 13/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de atualizacao da tabela SX3                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdateSX3(cPasso, nTotal)
Local aSX3   := {}
Local lErro  := .F.
Local nLinha := 0

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SX3...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

// Verifica informacoes da LJ8 em SX3 e faz uma copia para a LJN com a mesma estrutura.  
dbSelectArea('SX3')
dbSetOrder(1)
If SX3->(MsSeek('LJ8'))

	Do While X3_ARQUIVO == 'LJ8' 
	
		AAdd(aSX3,{X3_ORDEM,X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA,X3_TITENG,;
					 X3_DESCRIC,X3_DESCSPA,X3_DESCENG,X3_PICTURE,X3_VALID,X3_USADO,X3_RELACAO,X3_F3,X3_NIVEL,;
					 X3_RESERV,X3_CHECK,X3_TRIGGER,X3_PROPRI,X3_BROWSE,X3_VISUAL,X3_CONTEXT,X3_OBRIGAT,X3_VLDUSER,;
					 X3_CBOX,X3_CBOXSPA,X3_CBOXENG,X3_PICTVAR,X3_WHEN,X3_INIBRW,X3_GRPSXG,X3_FOLDER,X3_PYME})
		dbSkip()

	EndDo
	
	For nLinha = 1 to Len(aSX3)
		If RecLock("SX3",.T.)
			X3_ARQUIVO 	:= 'LJN'  
			X3_ORDEM	:= aSX3[nLinha,1] 
			X3_CAMPO	:= StrTran(aSX3[nLinha,2], "LJ8", "LJN")
			X3_TIPO		:= aSX3[nLinha,3]
			X3_TAMANHO	:= aSX3[nLinha,4]
			X3_DECIMAL	:= aSX3[nLinha,5]
			X3_TITULO	:= aSX3[nLinha,6]
			X3_TITSPA	:= aSX3[nLinha,7]
			X3_TITENG	:= aSX3[nLinha,8]
			X3_DESCRIC	:= aSX3[nLinha,9]
			X3_DESCSPA	:= aSX3[nLinha,10]
			X3_DESCENG	:= aSX3[nLinha,11]
			X3_PICTURE	:= aSX3[nLinha,12]
			X3_VALID	:= StrTran(aSX3[nLinha,13], "LJ8", "LJN")
			X3_USADO	:= aSX3[nLinha,14]
			X3_RELACAO	:= aSX3[nLinha,15]
			X3_F3		:= aSX3[nLinha,16]
			X3_NIVEL	:= aSX3[nLinha,17]
			X3_RESERV	:= aSX3[nLinha,18]
			X3_CHECK	:= aSX3[nLinha,19]
			X3_TRIGGER	:= aSX3[nLinha,20]
			X3_PROPRI	:= aSX3[nLinha,21]
			X3_BROWSE	:= aSX3[nLinha,22]
			X3_VISUAL	:= aSX3[nLinha,23]
			X3_CONTEXT	:= aSX3[nLinha,24]
			X3_OBRIGAT	:= aSX3[nLinha,25]
			X3_VLDUSER	:= StrTran(aSX3[nLinha,26], "LJ8", "LJN")
	    	X3_CBOX		:= aSX3[nLinha,27]
	    	X3_CBOXSPA	:= aSX3[nLinha,28]
	    	X3_CBOXENG	:= aSX3[nLinha,29]
	    	X3_PICTVAR	:= aSX3[nLinha,30]
	    	X3_WHEN		:= aSX3[nLinha,31]
	    	X3_INIBRW	:= aSX3[nLinha,32]
	    	X3_GRPSXG	:= aSX3[nLinha,33]
	    	X3_FOLDER	:= aSX3[nLinha,34]
	    	X3_PYME		:= aSX3[nLinha,35]
	    	dbCommit()
			MsUnlock()	
		Else
			lErro := .T.
		EndIf	
	Next nLinha
	
EndIf

If SX3->(MsSeek('SA1'))

	Do While X3_ARQUIVO == 'SA1' 
		If Alltrim(X3_CAMPO) == 'A1_T_INST'
			If RecLock("SX3",.F.)
				X3_F3		:= StrTran(X3_F3, "LJ8", "LJN")
				X3_VLDUSER	:= StrTran(X3_VLDUSER, "LJ8", "LJN")
		    	dbCommit()
				MsUnlock()	
			Else
				lErro := .T.
			EndIf
		EndIf
		dbSkip()
	EndDo

EndIf

If SX3->(MsSeek('SA2'))

	Do While X3_ARQUIVO == 'SA2' 
		If Alltrim(X3_CAMPO) == 'A2_T_INST'
			If RecLock("SX3",.F.)
				X3_F3		:= StrTran(X3_F3, "LJ8", "LJN")
				X3_VLDUSER	:= StrTran(X3_VLDUSER, "LJ8", "LJN")
		    	dbCommit()
				MsUnlock()	
			Else
				lErro := .T.
			EndIf
		EndIf
		dbSkip()
	EndDo

EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na atualização da tabela SX3.' + PULALINHA

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³UpdateSIX º Autor ³ TOTVS Protheus     º Data ³  14/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdateSIX( cPasso, nTotal )
Local aEstrut := {}
Local aSIX    := {}
Local lAlt    := .F.
Local lDelInd := .F.
Local nI      := 0
Local nJ      := 0
Local lErro   := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SIX...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}

dbSelectArea('SIX')
dbSetOrder(1)
If SIX->(MsSeek('LJ8'))
	Do While SIX->INDICE == 'LJ8' .AND. !SIX->(EOF()) 
		aAdd(aSIX,{'LJN',ORDEM,StrTran(CHAVE, "LJ8", "LJN"),DESCRICAO,DESCSPA,DESCENG,PROPRI,F3,NICKNAME,SHOWPESQ})
		dbSkip()
	EndDo
EndIf

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		If !RecLock( 'SIX', .T. )
			lErro := .T.
		EndIf
		lDelInd := .F.
	Else
		lAlt := .F.
		If !RecLock( 'SIX', .F. )
			lErro := .T.
		EndIf
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
	    aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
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
	
Next nI

// Cria tabela fisica LJN
If Select('LJN') > 0 
	dbSelecTArea('LJN')
	dbCloseArea()
EndIf
ChkFile( 'LJN' )

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na atualização da tabela SIX.' + PULALINHA

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³UpdateSXB º Autor ³ TOTVS Protheus     º Data ³  14/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Cons. Padrao  ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdateSXB( cPasso, nTotal )
Local aEstrut := {}
Local aSXB    := {}
Local nI      := 0
Local nJ      := 0
Local lErro   := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SXB...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

dbSelectArea('SXB')
dbSetOrder(1)

If SXB->(DBSeek('LJ8   '))

	Do While SXB->XB_ALIAS == 'LJ8   ' .AND. !SXB->(EOF()) 
		aAdd(aSXB,{'LJN', XB_TIPO, XB_SEQ, XB_COLUNA, XB_DESCRI, XB_DESCSPA, XB_DESCENG, StrTran(XB_CONTEM, "LJ8", "LJN"),StrTran(XB_WCONTEM, "LJ8", "LJN")})
		dbSkip()
	EndDo

	For nI := 1 To Len( aSXB )
		If !RecLock( 'SXB', .T. )
			lErro := .T.
		EndIf
	
		For nJ := 1 To Len( aSXB[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
			EndIf
		Next nJ
	
		dbCommit()
		MsUnLock()
		
	Next nI

EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na atualização da tabela SXB.' + PULALINHA

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³UpdateLJN º Autor ³ TOTVS Protheus     º Data ³  14/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao que copia o conteudo da tabela LJ8 par a tabela LJN º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdateLJN( cPasso, nTotal )

Local aSX3  := {}
Local lErro := .F.
Local nI    := 0

oPasso:SetText('( Passo: ' + cPasso + ' ) Copiando conteúdo de LJ8 para LJN...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()

//Carrega vetor com os campos do SX3, pois, o cliente pode ter customizado 
dbSelectArea('SX3')
dbSetOrder(1)
If SX3->(DBSeek('LJ8'))

	Do While X3_ARQUIVO == 'LJ8' 
		AAdd(aSX3,X3_CAMPO)
		dbSkip()
	EndDo

	dbSelectArea('LJ8')
	dbSetOrder(1)
	LJ8->(dbGoTop())
	Do While !LJ8->(Eof()) 
	
		dbSelectArea('LJN')
		If RecLock("LJN",.T.)
			For nI:= 1 To Len(aSX3)
				cCampoLJ8 := 'LJ8->' + aSX3[nI]
				FieldPut(nI,&cCampoLJ8)
			Next nI
			dbCommit()
			MsUnLock()
		Else
			lErro := .T.
		EndIf
		dbSelectArea('LJ8')
		dbSkip()
		
	EndDo
	
	cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na cópia do conteúdo de LJ8 para LJN.' + PULALINHA

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DropLJ8    ³ Autor ³     TOTVS            ³ Data ³19/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui LJ8 fisicamente e em SX2, SX3, SIX e SXB            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DropLJ8(cPasso, nTotal)
Local cQruery := ''
Local lErro   := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Exclindo tabela LJ8...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

//Exclui tabela LJ8 (da empresa aberta) fisicamente
cQuery := 'DROP TABLE ' + RetSqlName("LJ8")

If Select('LJ8')>0
	dbSelecTArea('LJ8')
	dbCloseArea()
EndIf

If (TcSqlExec(cQuery) < 0 )
	lErro := .T.
Else
	TCRefresh('LJ8')
EndIf 

//Exclui a tabela LJ8 em SX2
dbSelecTArea('SX2')
dbSetOrder(1)
If SX2->(DBSeek('LJ8'))
	If RecLock("SX2",.F.)
		dbDelete()
		MsUnLock()
	EndIf
EndIf

//Exclui a estrutura de LJ8 em SX3
dbSelecTArea('SX3')
dbSetOrder(1)
If SX3->(DBSeek('LJ8'))
	Do While SX3->X3_ARQUIVO == 'LJ8' .AND. !SX3->(EOF()) 
		If RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf

//Exclui a estrutura de LJ8 em SX3
dbSelecTArea('SIX')
dbSetOrder(1)
If SIX->(DBSeek('LJ8'))
	Do While SIX->INDICE == 'LJ8' .AND. !SIX->(EOF()) 
		If RecLock("SIX",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf

// Exclui a lista de consulta padrao de LJ8 em SXB
dbSelecTArea('SXB')
dbSetOrder(1)
If SXB->(DBSeek('LJ8   '))
	Do While SXB->XB_ALIAS == 'LJ8   ' .AND. !SXB->(EOF()) 
		If RecLock("SXB",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na exclusão da tabela LJ8.' + PULALINHA

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ SplitSX2 ³ Autor ³ TOTVS                    ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de compatibilizacao da tabela SX2                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SplitSX2(cPasso, nTotal)
Local cX2_ARQUIVO := ''
Local lErro       := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SX2...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

// Apaga tabela LJ8 em SX2 e cria  LJ8 e LJN compatibilizados.  
dbSelectArea('SX2')
dbSetOrder(1)
If SX2->(MsSeek('LJ8'))
	
	cX2_ARQUIVO := X2_ARQUIVO // Armazena a empresa instalada 
	
	// Deleta LJ8 em SX2
	If RecLock("SX2",.F.)
		dbDelete()
		MsUnLock()
	Else
		lErro := .T.
	EndIf

	// Inclui LJ8 compatibilizado com o CDV
	If RecLock("SX2",.T.)
	 	SX2->X2_CHAVE 	:= 'LJ8'
		SX2->X2_ARQUIVO	:= cX2_ARQUIVO
		SX2->X2_NOME	:= 'ANTEC. DE SOLIC. DE VIAGEM' 
		SX2->X2_NOMESPA	:= 'ANTIC. DE SOLIC. DE VIAJE'
		SX2->X2_NOMEENG	:= 'ADV. OF TRAVEL REQUEST'
		SX2->X2_MODO	:= 'C'
		SX2->X2_DELET	:= 0
		SX2->X2_TTS		:= 'N'
		SX2->X2_MODULO	:= 0	
		dbCommit()
		MsUnlock()
	Else
		lErro := .T.
	EndIf

	//Inclui LJ8 compatibilizado com o DCL
	If RecLock("SX2",.T.)
	 	SX2->X2_CHAVE 	:= 'LJN'
		SX2->X2_ARQUIVO	:= StrTran(cX2_ARQUIVO, "LJ8", "LJN")
		SX2->X2_NOME	:= 'TABELA DE INSTALACOES SIMP.' 
		SX2->X2_NOMESPA	:= 'TABELA DE INSTALACOES SIMP.'
		SX2->X2_NOMEENG	:= 'TABELA DE INSTALACOES SIMP.'
		SX2->X2_MODO	:= 'C'
		SX2->X2_DELET	:= 0
		SX2->X2_TTS		:= ''
		SX2->X2_MODULO	:= 0
		dbCommit()
		MsUnlock()
	Else
		lErro := .T. 
	EndIf
	
	cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na compatibilização da tabela SX2.' + PULALINHA

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³SplitSX3  º Autor ³ TOTVS              º Data ³  17/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao que desmembra a tabela LJ8 quando os dois templates ³±±
±±º          ³ foram instalados                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SplitSX3(cPasso, nTotal)

Local aLJ8   := {} // Armazenara os campos do CDV
Local aLJN   := {} // Armazenara os campos do DCL
Local cAlias := ''
Local lErro  := .F.
Local nLinha := 0

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SX3...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()

dbSelectArea('SX3')
dbSetOrder(1)
Sleep(4)

If SX3->(dbSeek('LJ8'))

	Do While SX3->X3_ARQUIVO == 'LJ8' .AND. !SX3->(EOF())
	
		If SX3->X3_CAMPO == 'LJ8_DIAS  '
			cAlias := 'LJ8'
		ElseIf SX3->X3_CAMPO == 'LJ8_CDINST'
			cAlias := 'LJN'
		EndIf
		
		If ( cAlias == 'LJ8' .OR. cAlias == '' ) 

			AAdd(aLJ8,{X3_ORDEM,X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA,X3_TITENG,;
				 X3_DESCRIC,X3_DESCSPA,X3_DESCENG,X3_PICTURE,X3_VALID,X3_USADO,X3_RELACAO,X3_F3,X3_NIVEL,;
				 X3_RESERV,X3_CHECK,X3_TRIGGER,X3_PROPRI,X3_BROWSE,X3_VISUAL,X3_CONTEXT,X3_OBRIGAT,X3_VLDUSER,;
				 X3_CBOX,X3_CBOXSPA,X3_CBOXENG,X3_PICTVAR,X3_WHEN,X3_INIBRW,X3_GRPSXG,X3_FOLDER,X3_PYME})
		EndIf

		If ( cAlias == 'LJN' .OR. cAlias == '' )
		 
			AAdd(aLJN,{X3_ORDEM,StrTran(X3_CAMPO,"LJ8","LJN"),X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA,X3_TITENG,;
				 X3_DESCRIC,X3_DESCSPA,X3_DESCENG,X3_PICTURE,StrTran(X3_VALID,"LJ8","LJN"),X3_USADO,X3_RELACAO,X3_F3,X3_NIVEL,;
				 X3_RESERV,X3_CHECK,X3_TRIGGER,X3_PROPRI,X3_BROWSE,X3_VISUAL,X3_CONTEXT,X3_OBRIGAT,StrTran(X3_VLDUSER,"LJ8","LJN"),;
				 X3_CBOX,X3_CBOXSPA,X3_CBOXENG,X3_PICTVAR,X3_WHEN,X3_INIBRW,X3_GRPSXG,X3_FOLDER,X3_PYME})
		
		EndIf
				
		dbSkip()
		
	EndDo
	
	// Apaga os registros de LJ8 em SX3
	SX3->(MsSeek('LJ8'))
	Do While SX3->X3_ARQUIVO == 'LJ8' .AND. !SX3->(EOF()) 
		If RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
		Else
			lErro := .T.
		EndIf
		dbSkip()
	EndDo
	
	// Atualiza SX3 com os campos referentes aos templates CDV e DCL
	For nLinha = 1 to Len(aLJ8)
		If RecLock("SX3",.T.)
			X3_ARQUIVO 	:= 'LJ8'  
			X3_ORDEM	:= Strzero(nLinha,2) 
			X3_CAMPO	:= aLJ8[nLinha,2]
			X3_TIPO		:= aLJ8[nLinha,3]
			X3_TAMANHO	:= aLJ8[nLinha,4]
			X3_DECIMAL	:= aLJ8[nLinha,5]
			X3_TITULO	:= aLJ8[nLinha,6]
			X3_TITSPA	:= aLJ8[nLinha,7]
			X3_TITENG	:= aLJ8[nLinha,8]
			X3_DESCRIC	:= aLJ8[nLinha,9]
			X3_DESCSPA	:= aLJ8[nLinha,10]
			X3_DESCENG	:= aLJ8[nLinha,11]
			X3_PICTURE	:= aLJ8[nLinha,12]
			X3_VALID	:= aLJ8[nLinha,13]
			X3_USADO	:= aLJ8[nLinha,14]
			X3_RELACAO	:= aLJ8[nLinha,15]
			X3_F3		:= aLJ8[nLinha,16]
			X3_NIVEL	:= aLJ8[nLinha,17]
			X3_RESERV	:= aLJ8[nLinha,18]
			X3_CHECK	:= aLJ8[nLinha,19]
			X3_TRIGGER	:= aLJ8[nLinha,20]
			X3_PROPRI	:= aLJ8[nLinha,21]
			X3_BROWSE	:= aLJ8[nLinha,22]
			X3_VISUAL	:= aLJ8[nLinha,23]
			X3_CONTEXT	:= aLJ8[nLinha,24]
			X3_OBRIGAT	:= aLJ8[nLinha,25]
			X3_VLDUSER	:= aLJ8[nLinha,26]
	    	X3_CBOX		:= aLJ8[nLinha,27]
	    	X3_CBOXSPA	:= aLJ8[nLinha,28]
	    	X3_CBOXENG	:= aLJ8[nLinha,29]
	    	X3_PICTVAR	:= aLJ8[nLinha,30]
	    	X3_WHEN		:= aLJ8[nLinha,31]
	    	X3_INIBRW	:= aLJ8[nLinha,32]
	    	X3_GRPSXG	:= aLJ8[nLinha,33]
	    	X3_FOLDER	:= aLJ8[nLinha,34]
	    	X3_PYME		:= aLJ8[nLinha,35]
	    	dbCommit()
			MsUnlock()	
		Else
			lErro := .T.
		EndIf	
	Next nLinha
	
	For nLinha = 1 to Len(aLJN)
		If RecLock("SX3",.T.)
			X3_ARQUIVO 	:= 'LJN'  
			X3_ORDEM	:= Strzero(nLinha,2) 
			X3_CAMPO	:= aLJN[nLinha,2]
			X3_TIPO		:= aLJN[nLinha,3]
			X3_TAMANHO	:= aLJN[nLinha,4]
			X3_DECIMAL	:= aLJN[nLinha,5]
			X3_TITULO	:= aLJN[nLinha,6]
			X3_TITSPA	:= aLJN[nLinha,7]
			X3_TITENG	:= aLJN[nLinha,8]
			X3_DESCRIC	:= aLJN[nLinha,9]
			X3_DESCSPA	:= aLJN[nLinha,10]
			X3_DESCENG	:= aLJN[nLinha,11]
			X3_PICTURE	:= aLJN[nLinha,12]
			X3_VALID	:= aLJN[nLinha,13]
			X3_USADO	:= aLJN[nLinha,14]
			X3_RELACAO	:= aLJN[nLinha,15]
			X3_F3		:= aLJN[nLinha,16]
			X3_NIVEL	:= aLJN[nLinha,17]
			X3_RESERV	:= aLJN[nLinha,18]
			X3_CHECK	:= aLJN[nLinha,19]
			X3_TRIGGER	:= aLJN[nLinha,20]
			X3_PROPRI	:= aLJN[nLinha,21]
			X3_BROWSE	:= aLJN[nLinha,22]
			X3_VISUAL	:= aLJN[nLinha,23]
			X3_CONTEXT	:= aLJN[nLinha,24]
			X3_OBRIGAT	:= aLJN[nLinha,25]
			X3_VLDUSER	:= aLJN[nLinha,26]
	    	X3_CBOX		:= aLJN[nLinha,27]
	    	X3_CBOXSPA	:= aLJN[nLinha,28]
	    	X3_CBOXENG	:= aLJN[nLinha,29]
	    	X3_PICTVAR	:= aLJN[nLinha,30]
	    	X3_WHEN		:= aLJN[nLinha,31]
	    	X3_INIBRW	:= aLJN[nLinha,32]
	    	X3_GRPSXG	:= aLJN[nLinha,33]
	    	X3_FOLDER	:= aLJN[nLinha,34]
	    	X3_PYME		:= aLJN[nLinha,35]
	    	dbCommit()
			MsUnlock()	
		Else
			lErro := .T.
		EndIf	
	Next nLinha	
EndIf

If SX3->(MsSeek('SA1'))

	Do While X3_ARQUIVO == 'SA1' 
		If Alltrim(X3_CAMPO) == 'A1_T_INST'
			If RecLock("SX3",.F.)
				X3_F3		:= StrTran(X3_F3, "LJ8", "LJN")
				X3_VLDUSER	:= StrTran(X3_VLDUSER, "LJ8", "LJN")
		    	dbCommit()
				MsUnlock()	
			Else
				lErro := .T.
			EndIf
		EndIf
		dbSkip()
	EndDo

EndIf

If SX3->(MsSeek('SA2'))

	Do While X3_ARQUIVO == 'SA2' 
		If Alltrim(X3_CAMPO) == 'A2_T_INST'
			If RecLock("SX3",.F.)
				X3_F3		:= StrTran(X3_F3, "LJ8", "LJN")
				X3_VLDUSER	:= StrTran(X3_VLDUSER, "LJ8", "LJN")
		    	dbCommit()
				MsUnlock()	
			Else
				lErro := .T.
			EndIf
		EndIf
		dbSkip()
	EndDo

EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na compatibilização da tabela SX3.' + PULALINHA

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³SplitSIX  º Autor ³ TOTVS Protheus     º Data ³  14/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao que separa os indices de LJ8 e LJN - SIX Indices    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SplitSIX( cPasso, nTotal )
Local aEstrut := {}
Local aSIX    := {}
Local lAlt    := .F.
Local lDelInd := .F.
Local nI      := 0
Local nJ      := 0
Local lErro   := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabela SIX...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}

aAdd(aSIX,{'LJ8','1','LJ8_FILIAL+LJ8_DIAS','Dias Antec.','Dias Antic.','Adv. Days','T','','',''})
aAdd(aSIX,{'LJN','1','LJN_FILIAL+LJN_CDINST','Cod Instalac','Cod Instalac','Cod Instalac','T','','',''})
aAdd(aSIX,{'LJN','2','LJN_FILIAL+LJN_RAZSOC','Razao Social','Razao Social','Razao Social','T','','',''})

// Exclui todos os indices de LJ8
dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

If SIX->(MsSeek('LJ8'))

	Do While SIX->INDICE == 'LJ8' .AND. !SIX->(EOF()) 
		If RecLock("SIX",.F.)
			dbDelete()
			MsUnLock()
		Else
			lErro := .T.
		EndIf	
		dbSkip()
	EndDo
EndIf

// Cria Indices padroes de LJ8 e LJN	
For nI := 1 To Len( aSIX )
	If RecLock( 'SIX', .T. )
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	Else
		lErro := .T.
	EndIf			
Next nI 

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na compatibilização da tabela SIX.' + PULALINHA
 
Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DropLJ82    ³ Autor ³     TOTVS           ³ Data ³19/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui somente a tabela LJ8 fisicamente e referecia em SXB ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DropLJ82(cPasso, nTotal)
Local cQruery := ''
Local lErro   := .F.

oPasso:SetText('( Passo: ' + cPasso + ' ) Exclindo tabela LJ8 ( Antiga )...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()
Sleep(4)

//Exclui tabela LJ8 (da empresa aberta) fisicamente
cQuery := 'DROP TABLE ' + RetSqlName("LJ8")

If Select('LJ8')>0
	dbSelecTArea('LJ8')
	dbCloseArea()
EndIf

If (TcSqlExec(cQuery) < 0 )
	lErro := .T.
Else
	TCRefresh('LJ8')
EndIf 

// Exclui a lista de consulta padrao de LJ8 em SXB
dbSelecTArea('SXB')
dbSetOrder(1)
If SXB->(DBSeek('LJ8   '))
	Do While SXB->XB_ALIAS == 'LJ8   ' .AND. !SXB->(EOF()) 
		If RecLock("SXB",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na exclusão da tabela LJ8 ( Antiga ).' + PULALINHA

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³UpdLJ8LJN º Autor ³ TOTVS Protheus     º Data ³  18/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao que separa o conteudo da tabela LJ8 para as novas   º±±
±±º          ³ tabelas LJ8 e LJN                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdLJ8LJN( cPasso, nTotal )
Local aSX3	:= {}
Local lErro := .F.	
Local nI    := 0

oPasso:SetText('( Passo: ' + cPasso + ' ) Compatibilizando Tabelas LJ8 e LJN...')
SysRefresh()
oMtTotal:Set(nTotal)
SysRefresh()

// Cria tabela fisica LJ8
If Select('LJ8') > 0
	dbSelecTArea('LJ8')
	dbCloseArea()
EndIf
ChkFile( 'LJ8' )

// Cria tabela fisica LJN
If Select('LJN') > 0 
	dbSelecTArea('LJN')
	dbCloseArea()
EndIf
ChkFile( 'LJN' )

// Copia o conteudo de ZBK para LJ8

dbSelectArea('SX3')
dbSetOrder(1)

If SX3->(MsSeek('LJ8'))

	Do While X3_ARQUIVO == 'LJ8' 
		AAdd(aSX3,X3_CAMPO)
		dbSkip()
	EndDo

	dbSelectArea('ZBK')
	dbSetOrder(1)
	dbGotop()
	Do While !ZBK->(Eof()) 
	
		If ( !Empty(ZBK->ZBK_DIAS) )
			dbSelectArea('LJ8')
			If RecLock("LJ8",.T.)
				For nI:= 1 To Len(aSX3)
					cCampoLJ8 := 'ZBK->' + StrTran(aSX3[nI], "LJ8", "ZBK")
					FieldPut(nI,&cCampoLJ8)
				Next nI
				dbCommit()
				MsUnLock()
			Else
				lErro := .T.
			EndIf
		EndIf	
		dbSelectArea('ZBK')
		dbSkip()
		
	EndDo

EndIf

// Copia o conteudo de ZBK para LJN

aSX3 := {} // Zera array de campos
dbSelectArea('SX3')
dbSetOrder(1)

If SX3->(MsSeek('LJN'))

	Do While X3_ARQUIVO == 'LJN' 
		AAdd(aSX3,X3_CAMPO)
		dbSkip()
	EndDo

	dbSelectArea('ZBK')
	dbSetOrder(1)
	dbGotop()
	Do While !ZBK->(Eof()) 
	
		If ( !Empty(ZBK->ZBK_CDINST) )
			dbSelectArea('LJN')
			If RecLock("LJN",.T.)
				For nI:= 1 To Len(aSX3)
					cCampoLJ8 := 'ZBK->' + StrTran(aSX3[nI], "LJN", "ZBK")
					FieldPut(nI,&cCampoLJ8)
				Next nI
				dbCommit()
				MsUnLock()
			Else
				lErro := .T.
			EndIf
		EndIf	
		dbSelectArea('ZBK')
		dbSkip()
		
	EndDo

EndIf

cTexto += IIf(lErro,'- Erro ','- Sucesso ') + 'na compatibilização das tabelas LJ8 e LJN.' + PULALINHA

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³Finalizado º Autor ³ TOTVS Protheus     º Data ³  24/03/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao que exibe o status de finalizado e pede para avancarº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDATE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Finalizado()

oPasso:SetText('Finalizado! Clique em Avançar para ver o Log de Execução ...')
SysRefresh()
oMtTotal:Set(100)
SysRefresh()
Sleep(4)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UaScan     ³ Autor ³     Microsiga S/A    ³ Data ³12/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Procura Valor em uma especifica coluna de um Array Multidim³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UaScan(aArrayLJ8,cCampo)
Local lAchou := .F.
Local nX     := 0
For nX := 1 to Len(aArrayLJ8)
	If aArrayLJ8[nX,1] == cCampo
		lAchou :=.T.
		Exit
	EndIf
Next 

Return (lAchou)	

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

Local cFile  := ''
Local cMask  := STR0061	//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet

	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	
	If Empty(cFile)
		cFile := 'UPCD'+Right(CriaTrab(, .F.), 4)+'.LOG'
		Do While File(cFile)
			cFile := 'UPCD'+Right(CriaTrab(, .F.), 4)+'.LOG'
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
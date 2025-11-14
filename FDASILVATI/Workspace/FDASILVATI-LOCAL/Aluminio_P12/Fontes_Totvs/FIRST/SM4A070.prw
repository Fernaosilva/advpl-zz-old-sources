#Include "SM4A070.ch"
#include "shell.ch"

//-------------------------------------------------------------------
/*/ SM4A070
*
*	Verifica de onde a funcao esta sendo chamada
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------
Function SM4A070(lIndGest)
Local aRotina    := {}

If lIndGest
	M4A070Imp(lIndGest)
Else
	aRotina := {{STR0001,"AxPesqui"    ,0,1,0,.F.},; //"Pesquisar"
				{STR0002,"M4A070Imp(.F.)"    ,0,1,0 ,.F.}}  //"Visualizar"
	
	mBrowse("SZ3",STR0006,aRotina,,,,,)
EndIf

Return


//-------------------------------------------------------------------
/*/ SM4A070
*
*	Exibe a tela com as atualizações do sistema
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------
Function M4A070Imp(lIndGest)
Local cTexto     := ""
Local nX         := 0
Local nOpc       := 0
Local nOpc		 := 0
Local lSelect    := .F.
Local lHtml      := .T.
Local aRelease   := {}
Local aArea      := GetArea()
Local oScr1

If lIndGest
	DbSelectArea("SZ3")
	DbSetOrder(3)
	DbGoTop()
	
	While !EOF() .And. SZ3->Z3_LIDO != "2"
		cTexto   += SZ3->Z3_ATUAL + chr(13)+chr(10) + chr(13)+chr(10)
		Aadd(aRelease,SZ3->Z3_RELEASE)
		DbSkip()
	EndDo
Else
	cTexto := SZ3->Z3_ATUAL
EndIf

If !Empty(cTexto)
	DEFINE MSDIALOG oDlg TITLE STR0003 FROM 100,100 TO 700,800 PIXEL //Atualizações Versão
	oScr1 := TScrollBox():New(oDlg,01,01,260,350,.T.,.T.,.T.)
	TSay():New(10,10,{||cTexto},oScr1,,,,,,.T.,,,320,2000,,,,,,lHtml)
	If lIndGest
		TCheckBox():New(280,10,STR0004,{|u|Iif( PCount()==0,lSelect,lSelect:=u)},oDlg,100,20,,,,,,,,.T.,,,)//"Não exibir novamente"
	EndIf
	TButton():New( 280, 305, STR0005,oDlg,{||nOpc := 1, oDlg:End(0)},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )//"Confirmar"
	TButton():New( 280, 200, STR0007,oDlg,{||nOpc := 2, oDlg:End(0)},80,10,,,.F.,.T.,.F.,,.F.,,,.F. )//"Boltins Tecnicos TDN"
	ACTIVATE MSDIALOG oDlg CENTERED

	DbSetOrder(4)
	DbGoTop()
	
	If lSelect 
		For nX := 1 To Len(aRelease)
			If DbSeek(xFilial("SZ3")+aRelease[nX])
				RecLock("SZ3",.F.)
					SZ3->Z3_LIDO := "2"
				MsUnlock()
			EndIf
		Next nX
	EndIf
	If nOpc == 2
		ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=4815063","","",SW_SHOW)
	EndIf
EndIf

RestArea(aArea)

Return

//------------------------------------------------------------------------------
/*/ M4A070Str
*
*	Texto do Release Notes que sera exibido na tela de atualizacao
*	Esse texto deve ser incluido da seguinte forma:
*	1 - O primeiro campo do array deve conter a versao
*   2 - Inclua a funcao M4A070Verf
*   3 - No array coloque o nome da inovacao e a descricao da inovacao (cada linha pode ter no máximo 120 caracteres)
*   5 - Repita o passo 3 para cada inovacao do Release Notes
*   6 - Inclua a funcao M4A070Inc, altere a variavel lRetorno para .T. e em seguida limpe o array 'aAtualiza'
*	
*  author Guilherme Spadaccia
*  since  11/10/2012
/*/
//-------------------------------------------------------------------------------
Function M4A070Str(lIndGest)
Local aAtualiza  := {}
Local lRetorno   := .F.

Aadd(aAtualiza,"11.5")
If M4A070Verf(aAtualiza)
	Atu11_5(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.5.1")
If M4A070Verf(aAtualiza)
	Atu11_5_1(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.5.2")
If M4A070Verf(aAtualiza)
	Atu11_5_2(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.5.3")
If M4A070Verf(aAtualiza)
	Atu11_5_3(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.5.4")
If M4A070Verf(aAtualiza)
	Atu11_5_4(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.5.5")
If M4A070Verf(aAtualiza)
	Atu11_5_5(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"11.90")
If M4A070Verf(aAtualiza)
	Atu11_90(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"12.01")
If M4A070Verf(aAtualiza)
	Atu12_01(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"12.01.01")
If M4A070Verf(aAtualiza)
	Atu12_01_01(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"12.02")
If M4A070Verf(aAtualiza)
	Atu12_02(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

Aadd(aAtualiza,"12.03")
If M4A070Verf(aAtualiza)
	Atu12_03(@aAtualiza)
	M4A070Inc(aAtualiza)
	lRetorno := .T.
EndIf
aAtualiza := {}

//Verifica se existem atualizacoes antigas para serem exibidas (deixar a execução dessa funcao por ultimo)
DbSelectArea("SZ3")
DbSetOrder(3)
DbGoTop()

If SZ3->Z3_LIDO == "1"
	lRetorno := .T.
EndIf

SM4A070(lIndGest)

Return lRetorno

//------------------------------------------------------------------------------
/*/ M4A070Verf(Param1)
*	Param1 - Array com o numero do Release. 
*
*	Verifica se o Release informado no array ja existe na tabela SZ3
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function M4A070Verf(aAtualiza)
Local nPosRel    := 0
Local lRet       := .T. 

DbSelectArea("SZ3")
DbSetOrder(4)

If DbSeek(xFilial("SZ3")+aAtualiza[1])
	lRet := .F.
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/ M4A070Inc(Param1)
*	Param1 - Array com Release, nome da inovacao e descricao da inovacao 
*
*	Inclui na tabela SZ3 as informacoes do release
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function M4A070Inc(aAtualiza)
Local nX         := 0
Local cCod       := ""
local cTexto     := ""

SZ3->( DbSetOrder(1) )
SZ3->( DbGoTop() )

If SZ3->( EOF() )
	cCod := "999999"
Else
	cCod := SZ3->Z3_COD
	cCod := cValToChar(Val(cCod)-1)	
EndIf

For nX := 2 To Len(aAtualiza)
	cTexto += aAtualiza[nX] + chr(13)+chr(10)
Next nX

RecLock("SZ3",.T.)
SZ3->Z3_FILIAL   := xFilial("SZ3")
If aAtualiza[1] == "11.5" .Or. aAtualiza[1] == "11.5.1" .Or. aAtualiza[1] == "11.5.2" //verifica se faz a inclusão retroativa dos releases
	SZ3->Z3_LIDO     := "2"//caso seja a inclusão de algum dos releases anteriores a liberacao desta inovacao incluiremos como lido
Else
	SZ3->Z3_LIDO     := "1"
EndIf
SZ3->Z3_DATA     := dDataBase()
SZ3->Z3_RELEASE  := aAtualiza[1]
SZ3->Z3_COD      := cCod
SZ3->Z3_ATUAL    := cTexto
MsUnlock()

Return

//------------------------------------------------------------------------------
/*/ Atu11_5()
*
*	Atualização do release 11.5
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

//Nos textos podemos utilizar Tags HTML para formatação
//Tags utilizadas na inclusão da versao 11.5
//<p>  - novo paragrafo
//<h2> - aumenta o tamanho da letra para dar destaque ao titulo
//<br> - pula uma linha para formatar corretamente o texto
//<hr> - linha horizontal 

Aadd(aAtualiza,"<p><h1> Versão 11.5</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Framework</h2></p> ")
Aadd(aAtualiza,"<p>   As soluções de Framework promovem:<br>")
Aadd(aAtualiza,"      - Infraestrutura para desenvolvimentos de soluções que utilizam a plataforma TOTVS de desenvolvimento próprio chamada ByYou.<br>")
Aadd(aAtualiza,"      - Ferramentas para a manutenção do ambiente sistêmico.<br>")
Aadd(aAtualiza,"      - Soluções que auxiliam o trabalho do usuário.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatórios Consolidados</h2></p> ")
Aadd(aAtualiza,"<p>   Esta inovação foi feita para que os relatórios atendam ao novo conceito de multi-empresas.<br>")
Aadd(aAtualiza,"   Com os relatórios consolidados pode-se acessar uma determinada empresa e emitir um relatório que englobe outras empresas ou<br>")
Aadd(aAtualiza,"   filiais, poupando tempo na consulta dos dados e nas emissões dos relatórios.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Escolha Múltipla de Produtos no Documento de Origem</h2></p> ")
Aadd(aAtualiza,"<p>   Desenvolvido recurso que permite selecionar vários produtos do documento de origem de uma vez, otimizando o processo.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Numeração da Nota Fiscal com 9 dígitos</h2></p> ")
Aadd(aAtualiza,"<p>   Alterada a numeração das Notas Fiscais para atender a mesma quantidade de dígitos que a Secretaria da Fazenda - SEFAZ<br>")
Aadd(aAtualiza,"   disponibiliza para utilização no DANFE - Documento Auxiliar da Nota Fiscal Eletrônica.<br>")
Aadd(aAtualiza,"   Essa melhoria abrange tanto Documentos de Saída quanto Documentos de Entrada.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Considerar a quantidade empenhada no Pedido de Venda</h2></p> ")
Aadd(aAtualiza,"<p>   O campo Saldo em Estoque apresentado na tela do Pedido de Venda foi parametrizado para considerar o saldo empenhado do<br>")
Aadd(aAtualiza,"    produto, assim não correrá risco de vender um produto que não possua em estoque. Para isso basta configurar o parâmetro <br>")
Aadd(aAtualiza,"    MV_PVSALDO com o conteúdo 2. Assim o campo Saldo em Estoque obedecerá à equação:<br><p>")
Aadd(aAtualiza,"<p>   Saldo = Saldo em Estoque - Saldo Empenhado.<p><br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Geração de Ordem de Serviço a partir do Pedido de Venda</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilidade de gerar Ordens de Serviço direto do Pedido de Venda, poupando tempo na criação da mesma.<br>")
Aadd(aAtualiza,"   Para executar é necessário cadastrar um tipo de serviço e indicá-lo no parâmetro MV_CODSERV e também cadastrar um<br>")
Aadd(aAtualiza,"   TES (Tipo de Entrada e Saída) com o campo Gera OS com o conteúdo igual a Sim.<br>")
Aadd(aAtualiza,"   Após as configurações , basta acessar a rotina Pedido de Venda, criar um Pedido e executar a rotina Gerar Ordem de Serviço.<br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Rateio na Movimentação Bancária</h2></p> ")
Aadd(aAtualiza,"<p>   Foi incrementado nesta rotina a possibilidade de ratear os Centros de Custo dando ao cliente um melhor controle sobre<br>")
Aadd(aAtualiza,"   suas movimentações bancárias. Não é necessária nenhuma configuração especifica, basta o cliente  incluir um título<br>")
Aadd(aAtualiza,"   bancário  e em seguida selecionar a opção Rateio. Será exibida uma tela onde o cliente selecionará um Centro de Custo e <br>")
Aadd(aAtualiza,"   atribuirá a ele uma porcentagem referente ao total do título.</p><br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Markbrowse na geração de comissões</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilita a seleção dos documentos a serem pagos aos vendedores, não tendo que obrigatoriamente gerar todas de uma<br>") 
Aadd(aAtualiza,"   só vez, a fim de oferecer maior flexibilidade no pagamento das comissões.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Geração de ordem de Produção Automática</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilita gerar Ordens de Produção para todos os produtos que estejam com o Saldo em Estoque menor que o Ponto de Pedido,<br>") 
Aadd(aAtualiza,"   definido no cadastro de Produtos.<br>")
Aadd(aAtualiza,"   Esse recurso permite solicitar a produção para todo o estoque de uma única vez. Assim o Sistema verificará quais peças estão <br>")
Aadd(aAtualiza,"   com o estoque critico e gerará a Ordem de Produção apenas para estes produtos.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Conferência de Inventário</h2></p> ")
Aadd(aAtualiza,"<p>   Desenvolvido novo relatório da movimentação efetuada no Inventário, melhorando a conferência dos lançamentos.</p><br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Ordem de Produção com grade</h2></p> ")
Aadd(aAtualiza,"<p>   Esta inovação disponibilizada para criar uma ordem de produção para os produtos que possuam grade, sem ter que possuam grade,<br>")
Aadd(aAtualiza,"    sem ter que necessariamente incluir uma de cada vez. Para isso deve-se inserir os 11 primeiros dígitos do cadastro do produto,<br>")
Aadd(aAtualiza,"    em seguida será exibida uma tela com a grade, onde deverão ser informadas as quantidades a serem produzidas de cada item.<br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Conhecimento de Frete</h2></p> ")
Aadd(aAtualiza,"<p>   Inclusão de Documentos de Entrada informando o transportador. Em seguida na criação da Nota de Conhecimento informe o filtro<br>")
Aadd(aAtualiza,"   e os dados para criação da nova nota. A nota gerada poderá ser consultada no relatório<br>")
Aadd(aAtualiza,"   NFs Originais X NFs Frete.</p><br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Permissão de acesso ao botão Faturar</h2></p> ")
Aadd(aAtualiza,"<p>   Limita o acesso de determinados usuários à rotina Faturamento, permitindo incluir, alterar e visualizar Pedidos de Venda <br>")
Aadd(aAtualiza,"   e Orçamentos, porém não permite faturá-los. Essa funcionalidade dá ao cliente maior controle sobre quais usuários poderão<br>")
Aadd(aAtualiza,"   faturar Pedidos de Venda e maior versatilidade, já que um usuário pode ter acesso à rotina de Pedido com exceção ao botão Faturar.<br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Nova Identidade Visual</h2></p> ")
Aadd(aAtualiza,"<p>   Para oferecer um software mais intuitivo e usual, sem deixar de ser bonito, desenvolveu-se a nova interface do Fly01 <br>")
Aadd(aAtualiza,"   Manufatura e Serviço - First 11 <br>")
Aadd(aAtualiza,"   Por meio de um comitê, realizaram-se diversos estudos de usabilidade para receber a nova identidade que apresenta:<br>")
Aadd(aAtualiza,"    -  Novas cores;<br>")
Aadd(aAtualiza,"    -  Nova disposição das informações;<br>")
Aadd(aAtualiza,"    -  Painel Agrupador;<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Novo Browse</h2></p> ")
Aadd(aAtualiza,"<p>   Esta inovação, por ser mais amigável e intuitiva, foi desenvolvida para permitir maior ganho de performance no acesso às<br> ") 
Aadd(aAtualiza,"   informações cadastradas no Sistema.<br>")
Aadd(aAtualiza,"   Os recursos do Browse são:<br></p>")
Aadd(aAtualiza,"    -  Pesquisar;<br>")
Aadd(aAtualiza,"    -  Localizar;<br>")
Aadd(aAtualiza,"    -  Filtrar;<br>")
Aadd(aAtualiza,"    -  Imprimir;<br>")
Aadd(aAtualiza,"    -  Configurar;<br>")
Aadd(aAtualiza,"    -  Detalhes;<br>")
Aadd(aAtualiza,"    -  Botões de ação;<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Mais informações</h2></p> ")
Aadd(aAtualiza,"<p>   Para mais informações selecione a opção Boletins Técnicos TDN.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_5_1()
*
*	Atualização do release 11.5.1
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5_1(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.5.1</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhorias na Ordem de Serviço</h2></p> ")
Aadd(aAtualiza,"<p>   Para melhorar o acesso às informações das Ordens de Serviços foram implementadas diversas melhorias na rotina como:<br>")
Aadd(aAtualiza,"    -  Mudanças na Impressão da Ordem de Serviço<br>")
Aadd(aAtualiza,"    -  Inclusão de novos Status para Ordem de Serviço como: Aguardando Manutenção, Aguardando Valores, Enviar Orçamento, <br>")
Aadd(aAtualiza,"       Sem Conserto, Aguardando Aprovação e Faturar.<br>")
Aadd(aAtualiza,"    -  Impressão de Relatório de Ordem de Serviço<br>")
Aadd(aAtualiza,"    -  Impressão da Ordem de Serviço em arquivo .DOT (Configurável pelo usuário)<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Integração com o sistema Vitrine SPED</h2></p> ")
Aadd(aAtualiza,"<p>   Esta rotina possibilita uma integração com o sistema Vitrine SPED. Utiliza-se o arquivo SINTEGRA para exportar para<br>")
Aadd(aAtualiza,"   o novo sistema os dados Financeiros, de Clientes, Fornecedores entre outros.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Cadastro de Substituição Tributária</h2></p> ")
Aadd(aAtualiza,"<p>   Para facilitar a manutenção do cadastro de Substituição Tributária foi criada uma rotina para alterar o valor do<br>")
Aadd(aAtualiza,"   MVA de um grupo de cadastros. Visando melhoria na velocidade de cadastro, foi criada uma nova rotina para copiar um <br>")
Aadd(aAtualiza,"   grupo de cadastros mudando apenas a UF, possibilita cadastrar as tributações para apenas um Estado e pode replicar<br>")
Aadd(aAtualiza,"   esse cadastro para os demais estados.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Etiqueta de Expedição</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilita a partir de um layout configurável, imprimir etiquetas de expedição para etiquetagem de carga,<br>")
Aadd(aAtualiza,"   facilitando a identificação das mercadorias embaladas.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Roteiro de Entrega</h2></p> ")
Aadd(aAtualiza,"<p>   Essa rotina foi criada para possibilitar impressão de um documento que o auxilie com o embarque correto<br>")
Aadd(aAtualiza,"   da mercadoria dependendo de onde essa mercadoria deva ser entregue.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Minuta de Despacho</h2></p> ")
Aadd(aAtualiza,"<p>   É um documento que reúne informações sobre: o remetente, o destinatário, a carga e as características<br>")
Aadd(aAtualiza,"   do transporte a ser executado da Nota Fiscal de Saída.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhoria na NF-e</h2></p> ")
Aadd(aAtualiza,"<p>   A rotina de NF-e teve as seguintes melhorias:<br>")
Aadd(aAtualiza,"    -  Ampliação da fonte para facilitar a leitura do documento.<br>")
Aadd(aAtualiza,"    -  Mudança do nome do arquivo XML de NF-e para importação em sistema contábil externo.<br>")
Aadd(aAtualiza,"    -  Gravação do número do protocolo de autorização da NF-e no Documento de Entrada e Saída.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Armazém</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilita bloquear o uso de um armazém, sem necessidade de apagar do sistema.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de NF Saída</h2></p> ")
Aadd(aAtualiza,"<p>   Foi criado um novo parâmetro para permitir emitir o relatório listando apenas as Notas Fiscais que <br>")
Aadd(aAtualiza,"   estejam canceladas.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório Títulos-Borderô</h2></p> ")
Aadd(aAtualiza,"<p>   Efetuada melhoria permitindo emitir o relatório de Títulos-Borderô agrupado por Bancos.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Regra de Comissão</h2></p> ")
Aadd(aAtualiza,"<p>   Criada rotina permitindo cadastrar uma regra de comissão especifica para um produto e uma condição de pagamento.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Exportação para o Série 3</h2></p> ")
Aadd(aAtualiza,"<p>   Criada rotina de exportação permitindo migração da base de dados do Fly01 para   o Série 3.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Criação do Borderô a partir da rotina Manutenção CNAB</h2></p> ")
Aadd(aAtualiza,"<p>   Possibilita gerar um borderô com os títulos selecionados na rotina de Manutenção CNAB, reduzindo tempo de trabalho.<br></p>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Mais informações</h2></p> ")
Aadd(aAtualiza,"<p>   Para mais informações selecione a opção Boletins Técnicos TDN.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_5_2()
*
*	Atualização do release 11.5.2
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5_2(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.5.2</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhoria no Cadastro de Endereço Alternativo</h2></p> ")
Aadd(aAtualiza,"<p>   Facilita a inclusão de Endereço Alternativo, permitindo incluir vários para o mesmo cadastro de pessoa e que serão<br>")
Aadd(aAtualiza,"   posteriormente utilizados para a entrega.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhoria no Cadastro de Condição de Pagamento</h2></p> ")
Aadd(aAtualiza,"<p>   Permite cadastrar condições de pagamento aglutinando os impostos (IPI e Substituição Tributária) na primeira parcela.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Tabela Variável</h2></p> ")
Aadd(aAtualiza,"<p>   Facilita o controle interno, podendo incluir até quatro campos genéricos com a descrição desejada, no Cadastro de<br>")
Aadd(aAtualiza,"   Pessoa, Cadastro de Produto e Ordem de Serviço.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhoria na Renegociação de Título</h2></p> ")
Aadd(aAtualiza,"<p>   Desenvolvida no Contas a Pagar e a Receber para melhor controle na renegociação de um título.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Fluxo de Caixa Realizado</h2></p> ")
Aadd(aAtualiza,"<p>   Benefícia a quem utiliza a análise do fluxo financeiro realizado.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Fluxo de Caixa</h2></p> ")
Aadd(aAtualiza,"<p>   Permite filtrar o relatório por Banco, Agência e Conta.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Títulos Baixados</h2></p> ")
Aadd(aAtualiza,"<p>   Permite filtrar o relatório por Agência e Conta.<br></p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhorias no TReport</h2></p> ")
Aadd(aAtualiza,"<p>   Gera a impressão personalizada nos módulos Compras, Faturamento e Financeiro com (TReport) e com isso obtêm-se<br>")
Aadd(aAtualiza,"   melhor versatilidade.<br>")
Aadd(aAtualiza,"   Com esta pode-se:<br>")
Aadd(aAtualiza,"    -  Imprimir Local e Servidor;<br>")
Aadd(aAtualiza,"    -  Imprimir em Arquivo ou Spool;<br>")
Aadd(aAtualiza,"    -  Exportar para planilha (Excel ou BrOffice), HTML, PDF ou ODF;<br>")
Aadd(aAtualiza,"    -  Definir o tipo de papel e orientação do relatório (Retrato ou Paisagem);<br>")
Aadd(aAtualiza,"    -  E enviar por E-mail.<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Mais informações</h2></p> ")
Aadd(aAtualiza,"<p>   Para mais informações selecione a opção Boletins Técnicos TDN.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_5_3()
*
*	Atualização do release 11.5.3
*	
*  author Guilherme Spadaccia
*  since 11/10/2012
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5_3(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.5.3</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Importação do DANFE no documento de entrada</h2></p> ')
Aadd(aAtualiza,"<p>   Para aumentar a produtividade e evitar erros de digitação, foi desenvolvida a funcionalidade de importar<br>")
Aadd(aAtualiza,"   o arquivo XML do DANFE para o documento de entrada.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Fluxo de Caixa Real por Categoria Financeira</h2></p>")
Aadd(aAtualiza,"<p>   Agora é possível visualizar todo fluxo de caixa por categoria financeira, onde exibe o mapeamento<br>")
Aadd(aAtualiza,"   das receitas e despesas da empresa.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Relatório de Faturamento Anual cliente x produto</p></h2>")
Aadd(aAtualiza,"<p>   Para facilitar o controle das vendas por cliente, criamos este relatório que exibe o faturamento dos <br>")
Aadd(aAtualiza,"   clientes por produto. Com este novo relatório identificamos o faturamento dos clientes mensal <br>")
Aadd(aAtualiza,"   por produto considerando o período de até 1 ano.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Impressão da foto do produto no orçamento</p></h2>")
Aadd(aAtualiza,"<p>   Para os produtos que tem a foto no cadastro, é possível exibir a foto do produto na impressão do orçamento.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Melhorias no TReport</p></h2>")
Aadd(aAtualiza,"<p>   Gera a impressão personalizada nos módulos Compras e Estoque com (TReport) e com isso obtêm-se melhor versatilidade.<br>")
Aadd(aAtualiza,"   Com esta pode-se:<br>")
Aadd(aAtualiza,"      - Imprimir Local e Servidor;<br>")
Aadd(aAtualiza,"      - Imprimir em Arquivo ou Spool;<br>")
Aadd(aAtualiza,"      - Exportar para planilha (Excel ou BrOffice), HTML, PDF ou ODF;<br>")
Aadd(aAtualiza,"      - Definir o tipo de papel e orientação do relatório (Retrato ou Paisagem);<br>")
Aadd(aAtualiza,"      - E enviar por E-mail.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Ordem de Produção e seleção de lote</p></h2>")
Aadd(aAtualiza,"<p>   Agora é possível configurar a Ordem de Produção para utilizar um lote único de matéria prima que atenda <br>")
Aadd(aAtualiza,"   todo consumo da ordem de produção.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Ordem de Serviço com técnico e data de entrega</p></h2>")
Aadd(aAtualiza,"<p>   Na Ordem de Serviço podemos identificar qual o técnico que executa o serviço e a data de entrega do item.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Desconto calculado</p></h2>")
Aadd(aAtualiza,"<p>   DNo Pedido de Venda é possível informar até quatro percentuais de desconto calculado para que seja abatido do preço<br>")
Aadd(aAtualiza,"   unitário do produto no faturamento do pedido.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Limite de desconto por usuário</p></h2>")
Aadd(aAtualiza,"<p>   Para cada usuário do Sistema podemos configurar um limite de desconto.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Menu por Processo</p></h2>")
Aadd(aAtualiza,"<p>   Para agilizar a usabilidade do Sistema, criamos o menu por processo onde os cadastros, rotinas e relatórios<br>")
Aadd(aAtualiza,"   estão agrupados por processos de Compras, Comercial, Manufatura, Contas a Receber / Contas a Pagar e Tesouraria,<br>")
Aadd(aAtualiza,"   para que tenha um acesso rápido e intuitivo na mesma tela.</p>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Mais informações</h2></p> ")
Aadd(aAtualiza,"<p>   Para mais informações selecione a opção Boletins Técnicos TDN.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_5_4()
*
*	Atualização do release 11.5.4
*	
*  author Guilherme Spadaccia
*  since 24/01/2013
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5_4(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.5.4</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Integração Contábil Prosoft</h2></p> ')
Aadd(aAtualiza,"<p>   Realiza a exportação dos Lançamentos Contábeis no layout da Prosoft, permitindo a digitação e correção manual de<br>")
Aadd(aAtualiza,"   Lançamentos Contábeis no Sistema e a definição de contas contábeis default para os cadastros de Banco e Categoria<br>")
Aadd(aAtualiza,"   Financeira, visando uma maior automatização do processo de controle contábil do Sistema.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Resumo Fiscal do Faturamento</h2></p>")
Aadd(aAtualiza,"<p>   Emite um relatório que apresenta um resumo fiscal das notas fiscais de saída emitidas em um determinado período.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Explosão de Necessidade</h2></p>")
Aadd(aAtualiza,"<p>   Permite o cadastro de necessidade de produção dos produtos acabados, facilitando a visualização de quais produtos<br>")
Aadd(aAtualiza,"   precisam fabricar ou comprar para produzir uma determinada quantidade de Produto Acabado.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Apontamento de OP</h2></p>")
Aadd(aAtualiza,"<p>   Efetua apontamentos de produção diretamente da tela de Ordem de Produção, proporcionando uma maior agilidade para<br>")
Aadd(aAtualiza,"   o processo de controle da produção, adicionalmente, é possível informar um técnico para o apontamento da produção <br>")
Aadd(aAtualiza,"   e emitir um relatório de análise dos apontamentos, permitindo um maior controle sobre as etapas de produção.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Individuação do Cadastro de Pessoa e Numeração Automática</h2></p>")
Aadd(aAtualiza,"<p>   Realiza o cadastro de pessoas, separado por Cliente, Fornecedor, Vendedor e Transportadora. Facilitando a<br>") 
Aadd(aAtualiza,"   visualização de quais campos são pertinentes a cada tipo de cadastro e a utilização da numeração automática do código<br>")
Aadd(aAtualiza,"   no cadastro de pessoas.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Novo Modelo CNAB</h2></p>")
Aadd(aAtualiza,"<p>   Permite realizar a configuração CNAB de modo mais intuitivo e fácil, possibilitando a configuração do arquivo<br>") 
Aadd(aAtualiza,"   CNAB por meio de fórmulas pré-cadastradas.</p>")
Aadd(aAtualiza,"<p>   Possibilita emitir um relatório que analise um arquivo de retorno CNAB e imprima as informações presentes no<br>")
Aadd(aAtualiza,"   arquivo, permitindo a análise de um retorno CNAB sem a necessidade de processá-lo.</p>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2> Mais informações</h2></p> ")
Aadd(aAtualiza,"<p>   Para mais informações selecione a opção Boletins Técnicos TDN.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_5_4()
*
*	Atualização do release 11.5.4
*	
*  author Guilherme Spadaccia
*  since 24/01/2013
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_5_5(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.5.5</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Feed de notícias</h2></p>")
Aadd(aAtualiza,"<p>   Agora o Sistema exibe na tela inicial as novidades do nosso blog com dicas de uso, melhorias e atualizações fiscais.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Formação de Preço de Venda</h2></p> ')
Aadd(aAtualiza,"<p>   A rotina foi otimizada para permitir várias simulações com estimativas de impostos automáticas</p>")
Aadd(aAtualiza,"<p>   e o cálculo de preço para vários produtos.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Faturamento Simultâneo</h2></p>")
Aadd(aAtualiza,"<p>   Além das opções de faturar o pedido selecionado ou faturar múltiplos pedidos em uma nota, agora o Sistema oferece</p>")
Aadd(aAtualiza,"<p>   a opção de faturar vários pedidos de uma vez, gerando uma nota para cada pedido</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Rateio de Movimento Interno</h2></p>")
Aadd(aAtualiza,"<p>   Foi disponibilizado a opção de rateio por centro de custo para o movimento interno.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu11_90()
*
*	Atualização do release 11.90
*	
*  author Guilherme Spadaccia
*  since 14/03/2014
/*/
//-------------------------------------------------------------------------------
Static Function Atu11_90(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 11.90</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>CNAB e Boletos Padrões</h2></p>")
Aadd(aAtualiza,"<p>   Agora o sistema possui, pré-cadastrados e configurados, layouts de CNAB e BOLETO dos principais bancos, </br>")
Aadd(aAtualiza,"   visando otimizar o uso desses recursos e acelerar os processos de configuração.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Rota de Entrega</h2></p> ')
Aadd(aAtualiza,"<p>   A rotina de Rota de Entrega agora auxilia você a entregar seus produtos com a nova integração com o Google Maps.</br>")
Aadd(aAtualiza,"   Nessa integração o sistema abrirá um mapa do Google Maps com o percurso otimizado entre todos os endereços contidos</br>")
Aadd(aAtualiza,"   na sua rota de entrega. A Rota de Entrega conta também com melhorias na sua impressão e na impressão de seus Pedidos.</p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Explosão</h2></p>")
Aadd(aAtualiza,"<p>   As melhorias na rotina de explosão incluem: Análise de vários produtos nos relatório de Explosões e a possibilidade de</br>")
Aadd(aAtualiza,"   geração da Ordem de Produção e Solicitação de Compras de várias explosões de uma só vez, visando melhorar a </br>")
Aadd(aAtualiza,"   agilidade e utilização dese recurso.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Cadastro de Produto</h2></p>")
Aadd(aAtualiza,"<p>   Para melhorar nosso cadastro de produto o sistema conta agora com numeração automática de produtos e com a possibilidade</br>")
Aadd(aAtualiza,"   de atualizar e incluir esse produto em qualquer tabela de preço ja cadastradas no sistema.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Cadastro de Tabela de Preço</h2></p>")
Aadd(aAtualiza,"<p>   O cadastro de Tabela de Preço conta com uma busca de produtos otimizada por código ou descrição do produto e também a </br>")
Aadd(aAtualiza,"   possibilidade de imprimir um relatório comparando o preço de até seis tabelas diferentes.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Gestão de Venda</h2></p>")
Aadd(aAtualiza,"<p>   A nova rotina de Gestão de Venda tem o objetivo de melhorar a experiência do usuário na consulta e na inclusão de </br>")
Aadd(aAtualiza,"   suas vendas, com um diferencial para os vendedores, que contam com um filtro nas telas trazendo apeas informações </br>")
Aadd(aAtualiza,"   de seus clientes e suas vendas. Dentre as novas informações disponíveis nessa tela destacam-se: Curva ABC, Clientes</br>")
Aadd(aAtualiza,"   que menos e mais compraram, produtos que menos vendemm, faturamento Mês x Mês.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Melhorias no Faturamento</h2></p>")
Aadd(aAtualiza,"<p>   A rotina de faturamento foi otimizada com o objetivo de acelerar todo seu processos, assim logo após o faturamento do </br>")
Aadd(aAtualiza,"   Pedido de Venda um processo é iniciado pra: fazer a Transmissão da nota gerada, fazer a impressão do DANFE e fazer </p>")
Aadd(aAtualiza,"   a impressão do Boleto. </p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Melhorias Gerais</h2></p>")
Aadd(aAtualiza,"<p>   Dentre outras melhorias gerais feitas no sistema podemos destacar: </p>")
Aadd(aAtualiza,"<p>   Acesso aos vídeos treinamentos diretamente pelas rotinas do sistema. </p>")
Aadd(aAtualiza,"<p>   Execução automática dos acelerados, visando otimizar a configuração inicial do sistema. </p>")
Aadd(aAtualiza,"<p>   Reformulação do Cadastro de Banco para na mesma tela: Cadastrar o banco, invluir as informações de CNAB, incluir </br>")
Aadd(aAtualiza,"   convênio Banco Empresa e incluir os parâmetros do banco. </p>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return


//------------------------------------------------------------------------------
/*/ Atu12_01()
*
*	Atualização do release 12.01
*	
*  author Guilherme Spadaccia
*  since 22/07/2014
/*/
//-------------------------------------------------------------------------------
Static Function Atu12_01(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 12.01</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Mobilidade</h2></p>")
Aadd(aAtualiza,"<p>   Agora o Fly01 Manufatura tem uma APP para smartphone e tablet para agendamento de visitas a clientes </br>")
Aadd(aAtualiza,"   e lançamento de orçamento, com este novo recurso será possível agilizar a digitação dos seus orçamentos no sistema.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Novo licenciamento</h2></p>")
Aadd(aAtualiza,"<p>   Agora o sistema possui um novo sistema de licenciamento com renovação automática. </br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2> Meu Fly01</h2></p> ')
Aadd(aAtualiza,"<p>   Criamos a opção de menu Meu Fly01, para consultar os boletos e notas fiscais emitidas pela TOTVS. </br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Etiqueta de Expedição para impressora ARGOX</h2></p>")
Aadd(aAtualiza,"<p>   Agora o sistema emite etiquetas de expedição para a impressora térmica ARGOX.</br>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Produto x Fornecedor - Compras</h2></p>")
Aadd(aAtualiza,"<p>   Criamos a opção para armazenar o último preço e o último TES utilizado para o produto e fornecedor, </br>")
Aadd(aAtualiza,"   assim nos próximos lançamentos de cotação de compras, pedido de compras e documento de entrada os dados </br>")
Aadd(aAtualiza,"   serão atualizados na digitação agilizando o preenchimento do documento.   </br>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return

//------------------------------------------------------------------------------
/*/ Atu12_01_01()
*
*	Atualização do release 12.01.01
*	
*  author Rafael Santos Machado
*  since 12/09/2014
/*/
//-------------------------------------------------------------------------------
Static Function Atu12_01_01(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 12.01.01</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Série e Numeração da Nota Fiscal de Saída</h2></p>")
Aadd(aAtualiza,"<p>   Olá, clientes! </p>")
Aadd(aAtualiza,"<p>   A fim de otimizar o desempenho do Fly01 Manufatura ao faturar os seus pedidos de venda e/ou incluir documentos de saída,</br>")
Aadd(aAtualiza,"   implementamos na rotina de Documento de Saída o mesmo comportamento existente no Documento de Entrada, onde as informações </br>")
Aadd(aAtualiza,"   de série e numeração da nota não são preenchidas durante a inclusão do documento. Para informar esses dados, você deverá: </p>")
Aadd(aAtualiza,"<p>   1 - Incluir o documento de saída, preenchendo todos os dados, com exceção da série e numeração da nota. </p>")
Aadd(aAtualiza,"<p>   2 - Finalizar a inclusão e selecionar a série e numeração da nota.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return


//------------------------------------------------------------------------------
/*/ Atu12_02()
*
*	Atualização do release 12.02
*	
*  author Wilson Jorge Tedokon
*  since 02/10/2014
/*/
//-------------------------------------------------------------------------------
Static Function Atu12_02(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 12.02</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Curva ABC de Vendedor</h2></p>")
Aadd(aAtualiza,"<p>   Agora o sistema possui um relatório de Curva ABC por Vendedor. </p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Suporte remoto</h2></p> ')
Aadd(aAtualiza,"<p>   Criamos a opção de assistência remota no menu <b>Meu Fly01</b>.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<br>")
Aadd(aAtualiza,"<br>")

Return



//------------------------------------------------------------------------------
/*/ Atu12_03()
*
*	Atualização do release 12.03
*	
*  author Wilson Jorge Tedokon
*  since 02/10/2014
/*/
//-------------------------------------------------------------------------------
Static Function Atu12_03(aAtualiza)

// Tamanho maximo por linha
//Aadd(aAtualiza,"************************************************************************************************************************")

Aadd(aAtualiza,"<p><h1> Versão 12.03</h1></p> ")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,"<p><h2>Curva ABC por produto mensal</h2></p>")
Aadd(aAtualiza,"<p>   Agora o sistema possui um relatório de Curva ABC produto mensal. </p>")
Aadd(aAtualiza,"")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Impressão de Pedido de Venda/Orçamento Customizável</h2></p> ')
Aadd(aAtualiza,"<p>   Criamos uma nova opção onde é possível customizar a impressão do pedido de venda em html.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Novo layout de Impressão de Pedido de Compra</h2></p> ')
Aadd(aAtualiza,"<p>   Criamos um novo layout de impressão de pedido de venda compra gráfico.</p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>Integração com Fluig</h2></p> ')
Aadd(aAtualiza,"<p>   O Fly01 pode utilizar a tecnologia fluída utilizando com recursos de login unificado,</p>")
Aadd(aAtualiza,"<p>   acesso centralizado do menu, consultas rápidas e a criação de comunidades que centralizam  </p>")
Aadd(aAtualiza,"<p>   todos os recursos </p>")
Aadd(aAtualiza,"<hr>")
Aadd(aAtualiza,'<p><h2>PDV</h2></p> ')
Aadd(aAtualiza,"<p>   Agora integramos com o PDV do Fly01 Varejo.</p>")
Aadd(aAtualiza,"<br>")

Return

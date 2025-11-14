#INCLUDE "protheus.ch"
#INCLUDE "HEADERGD.CH"
#INCLUDE "GPEWF020.CH"

#DEFINE Confirma 1
#DEFINE Redigita 2
#DEFINE Abandona 3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEWF020  บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ -Cadatro de Usuarios RH pra enviar email                   บฑฑ
ฑฑบ          ณ -Chamado SDA800                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Microsiga Protheus - P11                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GPEWF020()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aIndexSRA	 := {}
Local cFiltraRh  := ""
Local cFiltraSRA := ""
Local bFiltraBrw := ""

Private cCadastro := STR0001	//"Cadastro de Usuarios pra Email"
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private aRotina := MenuDef()
Private lFirst := .T.

dbSelectArea("SRA")
dbSetOrder(1)	//-RA_FILIAL+RA_MAT

/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Inicializa o filtro utilizando a funcao FilBrowse                      ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
cFiltraRh := ChkRh("GPEA010","SRA","1")
//??cFiltraRh += IF(!Empty(cFiltraRh),'.and. RA_CATFUNC # "A"','RA_CATFUNC # "A"')
bFiltraBrw := { || FilBrowse("SRA",@aIndexSRA,@cFiltraRH) }
Eval( bFiltraBrw )

SRA->( dbGoTop() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa a funcao MBROWSE. Sintaxe:                                  ณ
//ณ                                                                     ณ
//ณ mBrowse(<nLin1,nCol1,nLin2,nCol2,Alias,aCampos,cCampo)              ณ
//ณ Onde: nLin1,...nCol2 - Coordenadas dos cantos aonde o browse sera   ณ
//ณ                        exibido. Para seguir o padrao da AXCADASTRO  ณ
//ณ                        use sempre 6,1,22,75 (o que nao impede de    ณ
//ณ                        criar o browse no lugar desejado da tela).   ณ
//ณ                        Obs.: Na versao Windows, o browse sera exibi-ณ
//ณ                        do sempre na janela ativa. Caso nenhuma este-ณ
//ณ                        ja ativa no momento, o browse sera exibido naณ
//ณ                        janela do proprio SIGAADV.                   ณ
//ณ Alias                - Alias do arquivo a ser "Browseado".          ณ
//ณ aCampos              - Array multidimensional com os campos a serem ณ
//ณ                        exibidos no browse. Se nao informado, os cam-ณ
//ณ                        pos serao obtidos do dicionario de dados.    ณ
//ณ                        E util para o uso com arquivos de trabalho.  ณ
//ณ                        Segue o padrao:                              ณ
//ณ                        aCampos := { {<CAMPO>,<DESCRICAO>},;         ณ
//ณ                                     {<CAMPO>,<DESCRICAO>},;         ณ
//ณ                                     . . .                           ณ
//ณ                                     {<CAMPO>,<DESCRICAO>} }         ณ
//ณ                        Como por exemplo:                            ณ
//ณ                        aCampos := { {"TRB_DATA","Data  "},;         ณ
//ณ                                     {"TRB_COD" ,"Codigo"} }         ณ
//ณ cCampo               - Nome de um campo (entre aspas) que sera usadoณ
//ณ                        como "flag". Se o campo estiver vazio, o re- ณ
//ณ                        gistro ficara de uma cor no browse, senao fi-ณ
//ณ                        cara de outra cor.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
mBrowse( 06, 01, 22, 75, "SRA", NIL, NIL, NIL, NIL, NIL, fCriaCor() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Deleta o filtro utilizando a funcao FilBrowse                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
EndFilBrw( "SRA", aIndexSra )

Return

/*                                	
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณ MenuDef		ณAutorณ  Luiz Gustavo     ณ Data ณ10/01/2007ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณIsola opcoes de menu para que as opcoes da rotina possam    ณ
ณ          ณser lidas pelas bibliotecas Framework da Versao 9.12 .      ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ< Vide Parametros Formais >									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Uso      ณGPEA540                                                     ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Retorno  ณaRotina														ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ< Vide Parametros Formais >									ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/   
Static Function MenuDef()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Inclui registros no Bancos de Dados                   ณ
//ณ    4 - Altera o registro corrente                            ณ
//ณ    5 - Remove o registro corrente do Banco de Dados          ณ
//ณ    6 - Gera lancamento para varios funcionarios              ณ
//ณ    7 - Gera novo lancamento a partir de um ja existente      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aRotina	:=	{	{	STR0004 , "PesqBrw"		, 0 , 1 , ,.F.}	,;		//"Pesquisar"
						{	STR0005 , "GpWf020Mnt"	, 0 , 2 }	,;			//"Visualizar"
						{	STR0006 , "GpWf020Mnt"	, 0 , 3 }	,;			//"Incluir"
						{	STR0007 , "GpWf020Mnt"	, 0 , 4 }	,;			//"Alterar"
						{	STR0008 , "GpWf020Mnt"	, 0 , 5 }   ,;			//"Excluir"
						{ 	STR0009 , "GpLegend"	, 0 , 8 , ,.F.};	    //"Legenda"
						}
Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGpWf020MntบAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa de Vis.,Inc.,Alt.,Exc.,                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GpWf020Mnt(cAlias,nReg,nOpc)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis locais         					     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local nCnt								//Armazena a quantidade de registros de um determinado funcionario. Utilizada para verificar se usuario podera "Incluir" ou "Alterar".
Local aArea 	 	:= GetArea()
Local aAdvSize		:= {}				// Variavel para controle de coordenadas da janela.
Local aInfoAdvSize	:= {}				// Variavel para controle de coordenadas da janela.
Local aObjCoords	:= {}				// Variavel para controle de coordenadas da janela.
Local aObjSize		:= {}				// Variavel para controle de coordenadas da janela.
Local oDlg								// Variavel do tipo objetos
Local oFont								// Variavel do tipo objetos
Local oGroup							// Variavel do tipo objetos
Local cKeySRA		:= ""				// variavel com os valores das chaves. (variavel para getdados da tabela RHA)
Local bKeyRHA		:= { || NIL } 
Local aRHANotFields	:= {}				// vetor com os campos que nao seria visualizados. (variavel para getdados da tabela RHA)
Local aRHAVirtGd	:= {}				// vetor com os campos virtuais. (variavel para getdados da tabela RHA)
Local aRHAVisualGD	:= {} 				// vetor com os campos visuais. (variavel para getdados da tabela RHA)
Local aRHACols		:= {}				// vetor com as colunas da GetDados RHA. (variavel para getdados da tabela RHA)
Local bSet15		:= { || NIL }		// Bloco com as validacoes do botao OK. (variavel da janela)
Local bSet24		:= { || NIL }		// Bloco com as validacoes do botao Cancelar. (variavel da janela)
Local nPosDtIni		:= 0
Local nPosTipoAfa 	:= 0
Local nPosDiasEmp	:= 0
Local nPosStatus	:= 0
Local nPosDesc		:= 0
Local nLinha		:= 0
Local cQuery		:= ""
Local nPosPeriodo   := 0
Local nPosDiasPagar	:= 0
Local nPosSDDiasPg 	:= 0
Local nT:=0
Local nY:=0
Local nPosOrd:=0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis privadas       					     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cFil	:= ""  	//Armazena a filial. Utilizada como chave de pesquisa.
Private cFilSRA	:= ""  	//Armazena a filial. Utilizada como chave de pesquisa.
Private cMatric	:= ""   //Armazena a matricula. Utilizada como chave de pesquisa.

Private aRHAColsRec	:= {}		// vetor que contem os Recnos da tabela. (variavel para getdados da tabela RHA)
Private aHeader		:= {}		// vetor com o cabecalho da GetDados RHA. (variavel para getdados da tabela RHA)
Private aCols		:= {}
Private aOrderCols	:= {}
Private nRHAUsado	:= 0 		// variavel que retorna a quantidade de campos da tabela. (variavel para getdados da tabela RHA)
Private cProcesso   := ""		// Armazena o processo do funcionario. Utilizada para o periodo e o numero de pagamento atual (SX3).
Private cCategoria  := ""		// Armazena a categoria do funcionario. Utilizada para a validacao do numero de pagamento.
Private oGet					// Variavel do tipo objetos
Private cCpo		:= ""
Private lExec 		:= .T.

//Seleciona Roteiro Ordinario. Eh utilizado no filtro do periodo e numero de pagamento
Private cRot := ""

cFil    := xFilial("RHA")
cFilSRA := SRA->RA_FILIAL
cMatric := SRA->RA_MAT

dbSelectArea("SX3")
dbSetOrder(2)

_SetOwnerPrvt( "nOpcNewGd", Iif( nOpc == 2 .or. nOpc == 5 , 0 , GD_INSERT + GD_UPDATE + GD_DELETE))

DbSelectArea("RHA")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta as Dimensoes dos Objetos         					     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 1 , 1 }
aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 100 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

cAlias := "RHA"

While .T.

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se existe algum dado no arquivo                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT COUNT(*) TOTAL "
	cQuery += " FROM "+	RetSqlName("RHA")
	cQuery += " WHERE RHA_FILIAL = '" + cFil + "' AND "
	cQuery += "       RHA_MAT    = '" + cMatric + "' AND "
	If TcSrvType() != "AS/400"
		cQuery += " D_E_L_E_T_ = ' ' "		
	Else
		cQuery += " @DELETED@ = ' ' "		
	EndIf		
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QRHA', .F., .T.)
	dbSelectArea("QRHA")
	nCnt := QRHA->TOTAL
	dbCloseArea()
	DbSelectArea("RHA")
	
	If !lFirst
		lFirst := .T.
		Exit
	ElseIf lFirst .And. nCnt > 0  .And. nOpc = 3    //--Quando Inclusao e existir Registro
        MsgAlert(STR0013,STR0015)	//"Ja existem informa็๕es para esse registro !"
		Exit
    Elseif nCnt = 0 .And. nOpc # 3  //--Quando Nao for Inclusao e nao existir Registro
        MsgAlert(STR0014,STR0015)	//"Nใo existem informa็๕es para esse registro !"
		Exit
	Endif

	nOpcA := 0
	
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL	//"Cadastro de Usuarios pra Email"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta os Dados para a GetDados do RHA						 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// campos que nao serao visualizados na getdados
	aAdd( aRHANotFields , "RHA_FILIAL" )
	aAdd( aRHANotFields , "RHA_MAT"    )
       
	cQuery := "  RHA_FILIAL = '" + cFil + "'"
	cQuery += " AND "
	cQuery += "  RHA_MAT = '" + cMatric + "'"
	cQuery += " AND "
	If TcSrvType() != "AS/400"
		cQuery += " D_E_L_E_T_ = ' ' "		
	Else
		cQuery += " @DELETED@ = ' ' "		
	EndIf
	
	cKeySRA		:= ( cFilSRA + cMatric )
	bKeyRHA		:= { || RHA->( RHA_FILIAL + RHA_MAT ) }
	//??bSkipRHA	:= { || SRD->RD_PD != cPd .OR. SRD->RD_DATPGT > dDatapgt .OR. SRD->RD_DATPGT <= dDataMovi }
	
	aRHACols := RHA->( GdMontaCols(@aHeader,;  //01 -> Array com os Campos do Cabecalho da GetDados
							  @nRHAUsado	,;	//02 -> Numero de Campos em Uso
							  @aRHAVirtGd	,;	//03 -> [@]Array com os Campos Virtuais
							  @aRHAVisualGd	,;	//04 -> [@]Array com os Campos Visuais
	                          "RHA"			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
							  aRHANotFields	,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
							  @aRHAColsRec	,;	//07 -> [@]Array unidimensional contendo os Recnos
							  "SRA"			,;	//08 -> Alias do Arquivo Pai
							  cKeySRA		,;	//09 -> Chave para o Posicionamento no Alias Filho
							  bKeyRHA		,;	//10 -> Bloco para condicao de Loop While
							  NIL			,;	//11 -> Bloco para Skip no Loop While
	  						  NIL			,;	//12 -> Se Havera o Elemento de Delecao no aCols 
			  				  NIL			,;	//13 -> Se cria variaveis Publicas
					  		  NIL			,;	//14 -> Se Sera considerado o Inicializador Padrao
	  						  NIL			,;	//15 -> Lado para o inicializador padrao
			  				  NIL			,;	//16 -> Opcional, Carregar Todos os Campos
					  		  NIL 			,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
	  						  cQuery		,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
			  				  .F.			,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
					  		  .F.			,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
							  .T.			,;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
							  NIL			,;	//22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
							  NIL			,;	//23 -> Verifica se Deve Checar se o campo eh usado
							  NIL			,;	//24 -> Verifica se Deve Checar o nivel do usuario
							  NIL			,;	//25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
							  NIL			,;	//26 -> [@]Array que contera as chaves conforme recnos
							  NIL			,;	//27 -> [@]Se devera efetuar o Lock dos Registros
							  NIL			,;	//28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
							  NIL			,;	//29 -> Numero maximo de Locks a ser efetuado
							  .T.			,;	//30 -> Utiliza Numeracao na GhostCol
							  NIL			,;	//31 -> Carrega os Campos de Usuario
							  nOpc			,;	//32 -> Numero correspondente a opera็ใo a ser executada, exemplo: 3 - inclusao, 4 alteracaใo e etc;
							  NIL			;	//33 -> 
	 						  ))

	// O inicializador padrao da GHOSTCOL e retirado para verificar quais linhas 
	// foram incluidas e quais ja foram gravadas. Registros ja gravados nao poderam
	// ser alterados.                               
	aHeader[ GdFieldPos( "GHOSTCOL" , aHeader ) , __AHEADER_INITPAD__ ] := ""

	//# Tratamento de Sequencia
	nPosSeq	:=	GdFieldPos("RHA_SEQ",aHeader)
	
	If nPosSeq > 0 .And. Empty( aRHACols[ 01, nPosSeq ] )
		aRHACols[ 01, nPosSeq ] := "001"
	EndIf

	aSort( aRHACols ,,, { |x,y| x[nPosSeq] < y[nPosSeq] })
	
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] - 3 ),( ( aObjSize[1,4]/100*10 - 2 ) )				LABEL OemToAnsi(STR0010) OF oDlg PIXEL	// "Matricula:"
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ( ( aObjSize[1,4]/100*10 ) ) GROUP oGroup TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*80 - 2 )	LABEL OemToAnsi(STR0011) OF oDlg PIXEL	// "Nome:"
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ( aObjSize[1,4]/100*80 ) GROUP oGroup TO ( aObjSize[1,3] - 3 ),aObjSize[1,4]						LABEL OemToAnsi(STR0012) OF oDlg PIXEL	// "Admisso:"
	oGroup:oFont:= oFont
	@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 1 ) - aObjSize[1,2] ) / 2 ) ) , ( aObjSize[1,2] + 5 )				SAY OemToAnsi(SRA->RA_MAT)		SIZE 050,10 OF oDlg PIXEL FONT oFont
	@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 1 ) - aObjSize[1,2] ) / 2 ) ) , ( ( aObjSize[1,4]/100*10 ) + 5 )	SAY OemToAnsi(SRA->RA_NOME) 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 1 ) - aObjSize[1,2] ) / 2 ) ) , ( ( aObjSize[1,4]/100*80 ) + 5 )	SAY Dtoc(SRA->RA_ADMISSA)		SIZE 050,10 OF oDlg PIXEL FONT oFont
	
	oGet := MsNewGetDados():New(aObjSize[2,1],;		// nTop
								 aObjSize[2,2],;   	// nLelft
								 aObjSize[2,3],;	// nBottom
	                             aObjSize[2,4],;	// nRright
								 nOpcNewGd,;		// controle do que podera ser realizado na GetDado - nstyle
								 "gpwf020LinOk",;	// funcao para validar a edicao da linha - ulinhaOK
								 "gpwf020TudOk",;	// funcao para validar todas os registros da GetDados - uTudoOK
  								 "+RHA_SEQ",;		// cIniCPOS
								 NIL,;				// aAlter
								 0,; 				// nfreeze
								 99999,;  			// nMax
								 NIL,;		 		// cFieldOK
								 NIL,;				// usuperdel
								 If(nOpc=2.Or.nOpc=5,Nil,.T.),;		// udelOK
								 @oDlg,;        	// objeto de dialogo - oWnd
								 @aHeader,;			// Vetor com Colunas - AparHeader
								 @aRHACols;			// Vetor com Header - AparCols
								)
	
	bSet15	:= {|| lExec := .F., nOpcA := (IF(nOpc=5,2,1)), IF(oGet:TudoOk(),oDlg:End(),nOpcA:=0)}
	bSet24	:= {|| lExec := .F., oDlg:End()} 
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 )
	
    If nOpc # 3
		aRHACols 	:= (oGet:aCols)
		aSort( aRHACols ,,, { |x,y| x[nPosSeq] < y[nPosSeq] })
	EndIf

    //--Se nao for Exclusao
    If nOpc # 5
        IF nOpcA == Redigita
            LOOP
            
        ELSEIF nOpcA == Confirma .And. nOpc # 2
            Begin Transaction
                //--Processa Gatilhos
    	        EvalTrigger()
	            
	            //--Gravacao
                gpwf020Grv(cAlias, nOpc)
                
                lFirst := .F.
            End Transaction

        Endif
        
    //--Se for Exclusao
    Elseif nOpcA = 2 .And. nOpc = 5
        Begin Transaction
			gpwf020Del()
        End Transaction

    Endif

	Exit
EndDo
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restaura a integridade da janela                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RestArea( aArea )

Return Nil	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgpwf020GrvบAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function gpwf020Grv(cAlias, nOpc)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis locais         					     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local ny := 0
Local nx := 0
Local nPosGhost	:= GdFieldPos("GHOSTCOL"	, aHeader)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis private para uso no ponto de entrada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aColsRHA  := {}
Private nMaxArray := Len( aHeader  )	// Quantidade de colunas da RHA.
Private nAcols	  := 0					// Quantidade de linhas da RHA.
Private nAcolsRec := Len( aRHAColsRec )

aColsRHA  := (oGet:aCols)
nAcols	  := Len( aColsRHA )

aSort( aColsRHA ,,, { |x,y| x[nPosGhost] < y[nPosGhost] })

dbSelectArea(cAlias)
For nx:=1 TO nAcols

	If nx <= nAcolsRec
		dbGoto(aRHAColsRec[nx])
		RecLock(cAlias,.F.,.T.)
		//--Verifica se esta deletado
		If aColsRHA[nx,nRHAUsado+1]  # .F.
			(cAlias)->( dbDelete() )
			Loop
		Endif
	Else
		//--Verifica se Nao esta Deletado no aCols
		If aColsRHA[nx,nRHAUsado+1]  = .F.
			RecLock(cAlias,.T.,.T.)
			RHA->RHA_FILIAL	:= cFil
			RHA->RHA_MAT	:= SRA->RA_MAT
		Else
			Loop
		Endif
	Endif
	
	For ny := 1 To nMaxArray
		cCampo    := Trim(aHeader[ny][2])
		xConteudo := aColsRHA[nx,ny]
		
		(cAlias)->(&cCampo) := xConteudo
	Next ny
	
	( cAlias )->( MsUnlock() )
Next nx

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgpwf020DelบAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function gpwf020Del()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis locais         					     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cAlias	:= "RHA"
Local nX		:= 0			//Quantidade de linhas da RHA.
Local aRHACols 	:= {}

aRHACols := (oGet:aCols)

dbSelectArea(cAlias)
For nx := 1 to Len(aRHACols)
	dbSeek(cFil + cMatric, .F.)
	
	RecLock(cAlias,.F.,.T.)
	dbDelete()
	MsUnlock(cAlias)
Next nx

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgpwf020LinOkบAutorณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function gpwf020LinOk()      
Local lRet := .T.
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgpwf020TudOkบAutorณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function gpwf020TudOk(o)
Local lRet := .T.
Return( lRet )


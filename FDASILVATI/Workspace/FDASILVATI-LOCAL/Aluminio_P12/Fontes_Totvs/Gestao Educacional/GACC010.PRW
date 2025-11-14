#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "GACC010.CH"

#DEFINE FOLDERS 3 //Quantidade de Folder

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GACC010   º Autor ³ Fernando Salvatori º Data ³ 21/05/20043 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Pesquisa e Consulta de Acervo                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º              ³        ³      ³                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACC010()
Local oDlgPesq                   //Objeto da tela principal
Local oPanel                     //Painel da tela principal
Local aSize       := MsAdvSize() //Size da tela.
Local aObjects    := {}          //Objetos da tela
Local aPosObj     := {}          //Posicoes do objeto
Local aInfo       := {}          //Posicoes do objeto
Local oFolder                    //Objeto Folder
Local oListBox                   //Objeto ListBox
Local aListBox    := {}          //Array do ListBox
Local aItPesqEx   := {}          //Itens do Combobox Pesquisa Exata
Local aItAssunto  := {}          //Itens do Combobox Assunto       
Local aTudAssunto := {}          //Todos os assuntos
Local cResult     := ""          //Variavel que imprime o resultado
Local oResult                    //Variavel Objeto do Resultado
Local oFont                      //Fonte da mensagem de resultado da pesquisa

Local oTitulo  := Array(FOLDERS) //Objeto do Titulo
Local aTitulo  := Array(FOLDERS) //Campo de Titulo

Local oSubTit  := Array(FOLDERS) //Objeto do Sub-Titulo
Local aSubTit  := Array(FOLDERS) //Campo de Sub-Titulo

Local oTitOrig := Array(FOLDERS) //Objeto do Titulo Original
Local aTitOrig := Array(FOLDERS) //Campo de Titulo Original

Local oAutor   := Array(FOLDERS) //Objeto do Autor
Local aAutor   := Array(FOLDERS) //Campo de Autor

Local oAssunto := Array(FOLDERS) //Objeto do Assunto
Local aAssunto := Array(FOLDERS) //Campo de Assunto

Local oEditora := Array(FOLDERS) //Objeto da Editora
Local aEditora := Array(FOLDERS) //Campo de Editora

Local oAno     := Array(FOLDERS) //Objeto do Ano
Local aAno     := Array(FOLDERS) //Campo de Ano

Local oISBN    := Array(FOLDERS) //Objeto do ISBN
Local aISBN    := Array(FOLDERS) //Campo de ISBN

Local oISSN    := Array(FOLDERS) //Objeto do ISSN
Local aISSN    := Array(FOLDERS) //Campo de ISSN

Local oPesqEx  := Array(FOLDERS) //Objeto da Pesquisa Exata
Local aPesqEx  := Array(FOLDERS) //Campo de Pesquisa Exata

Local oNumRes  := Array(FOLDERS) //Objeto do Numero de Respostas
Local aNumRes  := Array(FOLDERS) //Campo de Numero de Respostas

Local oOrient  := Array(FOLDERS) //Objeto do Orientador
Local aOrient  := Array(FOLDERS) //Campo de Orientador

//Verifica se existe ou nao tabela nova na base
Private lExistJMU := TCCanOpen(RetSqlName("JMU"))

Private bPesq  := {|| }       //Pesquisa dos dados selecionados
Private bDet   := {|| }       //Detalhe do item selecionado

If lExistJMU //Se existir a tabela JMU na base
	If GACSearchNew() //Verifica se executa a nova pesquisa ou a antiga
		GACC010_04()
		Return Nil
	EndIf
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a limpeza das variaveis de coleta de dados para pesquisa.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AFill(aTitulo  ,Space(100))
AFill(aSubTit  ,Space(100))
AFill(aTitOrig ,Space(100))
AFill(aAutor   ,Space(100))
AFill(aAssunto ,Space(100))
AFill(aEditora ,Space(100))
AFill(aAno     ,Space(100))
AFill(aISBN    ,Space(100))
AFill(aISSN    ,Space(100))
AFill(aPesqEx  ,"2")
AFill(aNumRes  ,10)
AFill(aOrient  ,Space(100))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preparando os Itens do Combobox                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aItPesqEx,STR0001)//"1=Sim"
AAdd(aItPesqEx,STR0002)//"2=Não"
aTudAssunto := aClone( GACC010_02() )
aEval( aTudAssunto, {|ExpA1| AAdd( aItAssunto, ExpA1[2]) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da GetDados e Paineis.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, {  080, 080, .T., .F., .T. } ) //Painel Cabecalho
AAdd( aObjects, {  015, 015, .T., .F. } )      //Panel com os botoes
AAdd( aObjects, {  070, 070, .T., .T. } )      //ListBox
aInfo 	 := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj  := MsObjSize( aInfo, aObjects, .T. , .F. )

aListBox := {{Space(10),Space(60),Space(60),Space(12),0}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis CodeBlock utilizadas no SBUTTON e no SetKeys                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bPesq := {|| GACC010_01( oFolder, aTitulo, aSubTit, aTitOrig, aAutor, aAssunto,;
                         aEditora, aAno, aISBN, aISSN, aPesqEx, aNumRes, aOrient,;
                         oListBox, @aListBox, @cResult, oResult, oAssunto, aTudAssunto ) }

bDet  := {|| GACC010_03( aListBox[oListBox:nAt][1] ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa SetKeys das pesquisas.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(16, bPesq)
SetKey(04, bDet)

DEFINE MSDIALOG oDlgPesq TITLE STR0003 From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL//"Pesquisa de Acervos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fonte                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Times New Roman" SIZE 10,20      //Valor Porcentagem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aPosObj[1,1],aPosObj[1,2] FOLDER oFolder SIZE aPosObj[1,3],aPosObj[1,4] OF oDlgPesq PROMPTS STR0004,STR0005,STR0006 PIXEL//"Livros"//"Periódicos"//"Teses"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gets para a tela                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//--------------------------------------------------------------------------\\

@ 05,005 SAY STR0007 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Titulo"
@ 05,042 GET oTitulo[1] VAR aTitulo[1] SIZE 95,9  OF oFolder:aDialogs[1] PIXEL
  oTitulo[1]:cSx1Hlp:="JM0_TITULO"

@ 05,005 SAY STR0007 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Titulo"
@ 05,042 GET oTitulo[2] VAR aTitulo[2] SIZE 95,9  OF oFolder:aDialogs[2] PIXEL
  oTitulo[2]:cSx1Hlp:="JM0_TITULO"

@ 05,005 SAY STR0007 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Titulo"
@ 05,042 GET oTitulo[3] VAR aTitulo[3] SIZE 95,9  OF oFolder:aDialogs[3] PIXEL
  oTitulo[3]:cSx1Hlp:="JM0_TITULO"

//--------------------------------------------------------------------------\\

@ 05,150 SAY STR0008 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Sub-Titulo"
@ 05,187 GET oSubTit[1] VAR aSubTit[1]  SIZE 95,9  OF oFolder:aDialogs[1] PIXEL
  oSubTit[1]:cSx1Hlp:="JM0_SUBTIT"

@ 05,150 SAY STR0008 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Sub-Titulo"
@ 05,187 GET oSubTit[2] VAR aSubTit[2]  SIZE 95,9  OF oFolder:aDialogs[2] PIXEL
  oSubTit[2]:cSx1Hlp:="JM0_SUBTIT"

@ 05,150 SAY STR0008 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Sub-Titulo"
@ 05,187 GET oSubTit[3] VAR aSubTit[3]  SIZE 95,9  OF oFolder:aDialogs[3] PIXEL
  oSubTit[3]:cSx1Hlp:="JM0_SUBTIT"

//--------------------------------------------------------------------------\\

@ 17,005 SAY STR0009  SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Titulo Original"
@ 17,042 GET oTitOrig[1] VAR aTitOrig[1] SIZE 95,9  OF oFolder:aDialogs[1] PIXEL
  oTitOrig[1]:cSx1Hlp:="JM0_TITORI"

@ 17,005 SAY STR0009  SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Titulo Original"
@ 17,042 GET oTitOrig[2] VAR aTitOrig[2] SIZE 95,9  OF oFolder:aDialogs[2] PIXEL
  oTitOrig[2]:cSx1Hlp:="JM0_TITORI"

@ 17,005 SAY STR0009  SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Titulo Original"
@ 17,042 GET oTitOrig[3] VAR aTitOrig[3] SIZE 95,9  OF oFolder:aDialogs[3] PIXEL
  oTitOrig[3]:cSx1Hlp:="JM0_TITORI"

//--------------------------------------------------------------------------\\

@ 17,150 SAY STR0010 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Autor"
@ 17,187 GET oAutor[1] VAR aAutor[1] SIZE 55,9  OF oFolder:aDialogs[1] PIXEL
  oAutor[1]:cSx1Hlp:="JMF_NOME"

@ 17,150 SAY STR0011 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Assunto"
@ 17,187 MSCOMBOBOX oAssunto[2] VAR aAssunto[2] ITEMS aItAssunto SIZE 080,10 OF oFolder:aDialogs[2] PIXEL
  oAssunto[2]:cSx1Hlp:="JMH_DESCRI"

@ 17,150 SAY STR0012 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Orientador"
@ 17,187 GET oOrient[3] VAR aOrient[3] SIZE 200,9  OF oFolder:aDialogs[3] PIXEL
  oOrient[3]:cSx1Hlp:="JM5_ORIENT"

//--------------------------------------------------------------------------\\

@ 29,005 SAY STR0011 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Assunto"
@ 29,042 MSCOMBOBOX oAssunto[1] VAR aAssunto[1] ITEMS aItAssunto SIZE 080,10 OF oFolder:aDialogs[1] PIXEL
  oAssunto[1]:cSx1Hlp:="JMH_DESCRI"

@ 29,005 SAY STR0013 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Editora"
@ 29,042 GET oEditora[2] VAR aEditora[2] SIZE 45,9  OF oFolder:aDialogs[2] PIXEL
  oEditora[2]:cSx1Hlp:="A2_NOME"

@ 29,005 SAY STR0010 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Autor"
@ 29,042 GET oAutor[3] VAR aAutor[3] SIZE 55,9  OF oFolder:aDialogs[3] PIXEL
  oAutor[3]:cSx1Hlp:="JMF_NOME"

//--------------------------------------------------------------------------\\

@ 29,150 SAY STR0013 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Editora"
@ 29,187 GET oEditora[1] VAR aEditora[1] SIZE 45,9  OF oFolder:aDialogs[1] PIXEL
  oEditora[1]:cSx1Hlp:="A2_NOME"

@ 29,150 SAY STR0014 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Ano"
@ 29,187 GET oAno[2] VAR aAno[2] SIZE 25,9  OF oFolder:aDialogs[2] PIXEL
  oAno[2]:cSx1Hlp:="JM0_ANO"

@ 29,150 SAY STR0014 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Ano"
@ 29,187 GET oAno[3] VAR aAno[3] SIZE 25,9  OF oFolder:aDialogs[3] PIXEL
  oAno[3]:cSx1Hlp:="JM0_ANO"

//--------------------------------------------------------------------------\\

@ 41,005 SAY STR0014 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Ano"
@ 41,042 GET oAno[1] VAR aAno[1] SIZE 25,9  OF oFolder:aDialogs[1] PIXEL
  oAno[1]:cSx1Hlp:="JM0_ANO"

@ 41,005 SAY STR0015 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"ISSN"
@ 41,042 GET oISSN[2] VAR aISSN[2] SIZE 45,9  OF oFolder:aDialogs[2] PIXEL
  oISSN[2]:cSx1Hlp:="JM4_ISSN"

@ 41,005 SAY STR0016 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Pesq. Exata?"
@ 41,042 MSCOMBOBOX oPesqEx[3] VAR aPesqEx[3] ITEMS aItPesqEx SIZE 050,10 OF oFolder:aDialogs[3] PIXEL
  oPesqEx[3]:cSx1Hlp:="GACC010_01"

//--------------------------------------------------------------------------\\

@ 41,150 SAY STR0017 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"ISBN"
@ 41,187 GET oISBN[1] VAR aISBN[1] SIZE 45,9  OF oFolder:aDialogs[1] PIXEL
  oISBN[1]:cSx1Hlp:="JM3_ISBN"

@ 41,150 SAY STR0016 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Pesq. Exata?"
@ 41,187 MSCOMBOBOX oPesqEx[2] VAR aPesqEx[2] ITEMS aItPesqEx SIZE 050,10 OF oFolder:aDialogs[2] PIXEL
  oPesqEx[2]:cSx1Hlp:="GACC010_01"

@ 41,150 SAY STR0018 SIZE 40,9  OF oFolder:aDialogs[3] PIXEL//"Num. Resp."
@ 41,187 GET oNumRes[3] VAR aNumRes[3] PICTURE "9999" VALID aNumRes[3] > 0 SIZE 25,9  OF oFolder:aDialogs[3] PIXEL
  oNumRes[3]:cSx1Hlp:="GACC010_02"

//--------------------------------------------------------------------------\\

@ 53,005 SAY STR0016 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Pesq. Exata?"
@ 53,042 MSCOMBOBOX oPesqEx[1] VAR aPesqEx[1] ITEMS aItPesqEx SIZE 050,10 OF oFolder:aDialogs[1] PIXEL
  oPesqEx[1]:cSx1Hlp:="GACC010_01"

@ 53,005 SAY STR0018 SIZE 40,9  OF oFolder:aDialogs[2] PIXEL//"Num. Resp."
@ 53,042 GET oNumRes[2] VAR aNumRes[2] PICTURE "9999"  VALID aNumRes[2] > 0 SIZE 25,9  OF oFolder:aDialogs[2] PIXEL
  oNumRes[2]:cSx1Hlp:="GACC010_02"

//--------------------------------------------------------------------------\\

@ 53,150 SAY STR0018 SIZE 40,9  OF oFolder:aDialogs[1] PIXEL//"Num. Resp."
@ 53,187 GET oNumRes[1] VAR aNumRes[1] PICTURE "9999"  VALID aNumRes[1] > 0 SIZE 25,9  OF oFolder:aDialogs[1] PIXEL
  oNumRes[1]:cSx1Hlp:="GACC010_02"

//--------------------------------------------------------------------------\\

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Painel                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",oDlgPesq,NIL,.T.,.F.,NIL,NIL,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],.T.,.F. )
@ 02,120 SAY oResult VAR cResult SIZE 500,9 PIXEL OF oPanel FONT oFont COLOR CLR_MAGENTA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ListBox.                                                 				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aPosObj[3,1], aPosObj[3,2] LISTBOX oListBox Fields HEADER STR0019,STR0007,STR0010,STR0013,STR0020 SIZE aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1] OF oDlgPesq PIXEL//"Publicação"//"Título"//"Autor"//"Editora"//"Qtd."
oListBox:SetArray(aListBox)
oListBox:bLine := {|| {aListBox[oListBox:nAt,1],aListBox[oListBox:nAt,2],aListBox[oListBox:nAt,3],aListBox[oListBox:nAt,4],aListBox[oListBox:nAt,5]} }
oListBox:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 02,05 TYPE 01 ENABLE OF oPanel ACTION Eval(bPesq)    ONSTOP STR0021//"Pesquisar...(CTRL + P)"
DEFINE SBUTTON FROM 02,45 TYPE 11 ENABLE OF oPanel ACTION Eval(bDet)     ONSTOP STR0022//"Visualizar detalhes da publicacäo...(CTRL + D)"
DEFINE SBUTTON FROM 02,85 TYPE 02 ENABLE OF oPanel ACTION oDlgPesq:End() ONSTOP STR0023//"Sair...(CTRL + X)"

ACTIVATE MSDIALOG oDlgPesq CENTERED ON INIT EnchoiceBar( oDlgPesq,{|| oDlgPesq:End()},{|| oDlgPesq:End()} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa SetKeys das telas.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(04, Nil)
SetKey(16, Nil)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACC010_01ºAutor  ³Fernando Salvatori  º Data ³ 21/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a pesquisa das informacoes digitadas               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACC010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GACC010_01( oFolder, aTitulo, aSubTit, aTitOrig, aAutor, aAssunto, ; 
                            aEditora, aAno, aISBN, aISSN, aPesqEx, aNumRes, aOrient,;
                            oListBox, aListBox, cResult,oResult, oAssunto, aTudAssunto )
Local aRet      := {}        //Variavel de Retorno
Local nX, nY                 //Contadores
Local cAutor    := ""        //Concatenacao de Autores
Local aAutores  := {}        //Todos os autores da array de retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa o Cursor.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida a Folder selecionada para pesquisar os dados digitados.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case

	Case oFolder:nOption == 1
		aRet := GACSintJM3(aTitulo[1], aTitOrig[1], aSubTit[1], aAutor[1], aEditora[1], aAno[1], aISBN[1], aTudAssunto[oAssunto[1]:nAt][1], (aPesqEx[1] == "1"), aNumRes[1])
		
	Case oFolder:nOption == 2
		aRet := GACSintJM4(aTitulo[2], aTitOrig[2], aSubTit[2], aEditora[2], aAno[2], aISSN[2], aTudAssunto[oAssunto[2]:nAt][1], (aPesqEx[2] == "1"), aNumRes[2])
		
	Case oFolder:nOption == 3
		aRet := GACSintJM5(aTitulo[3], aTitOrig[3], aSubTit[3], aAutor[3], aOrient[3], aAno[3], (aPesqEx[3] == "1"), aNumRes[3])
		
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualizacao do ListBox com os dados de retorno da pesquisa.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aListBox := {}  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a posição 1 da array for 0 significa que a mesma foi executada com sucesso     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRet[1] == 0
	For nX := 1 To Len( aRet[4] )
		cAutor := ""
		aAutores := aClone( aRet[4][nX][2] )
		aEval( aAutores, {|ExpA1| cAutor += AllTrim(ExpA1[1])+ "; "  } )
		cAutor := SubStr( cAutor,1,Len(cAutor)-2)
		
		AAdd( aListBox, {aRet[4][nX][4], aRet[4][nX][1], cAutor, aRet[4][nX][3], aRet[4][nX][5]} )
	Next nX
	If Empty( aListBox ) 
		cResult  := STR0024												//"Não foram encontrados registros com estas condicöes."
	ElseIf Len(aListBox) == 1
		cResult  := STR0034 + StrZero(Len( aListBox ),9,0) + STR0035	//"Foi encontrado "//" registro no banco."
	Else
		cResult  := STR0025 + StrZero(Len( aListBox ),9,0) + STR0026	//"Foram encontrados "//" registros no banco."
	EndIf
ElseIf aRet[1] == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a posição 1 da array for 1 significa que a mesma não foi executada com sucesso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cResult  := aRet[3]
Else
	cResult  := STR0024													//"Não foram encontrados registros com estas condicöes."
EndIf

If Empty( aListBox ) 
	aListBox := {{Space(10),Space(60),Space(60),Space(12),0}}
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refresh da mensagem de tela anunciando a qtde. de registros encontrados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oResult:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao do ListBox.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oListBox:SetArray(aListBox)
oListBox:bLine := {|| {aListBox[oListBox:nAt,1],aListBox[oListBox:nAt,2],aListBox[oListBox:nAt,3],aListBox[oListBox:nAt,4],aListBox[oListBox:nAt,5]} }
oListBox:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reativa o Cursor.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACC010_02ºAutor  ³Fernando Salvatori  º Data ³ 21/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna os assuntos disponiveis                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACC010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GACC010_02()
Local aRet := {}                        //Retorno desta funcao
Local aArea := GetArea()                //Area do sistema
Local aAreaJMH := JMH->(GetArea())      //Area do arquivo JMH

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciono a ordem de pesquisa por nome e insiro os dados no Array       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JMH")
dbSetOrder(2)
dbSeek(xFilial("JMH"))

AAdd( aRet,{Space(TamSX3("JMH_ASSUNT")[1]),STR0027,""})//"Todos os Assuntos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciono os dados para combobox.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !Eof()
	AAdd( aRet,{JMH->JMH_ASSUNT, AllTrim(JMH->JMH_DESCRI),AllTrim(JMH->JMH_CLASS) })
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restauro a area do sistema.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaJMH )
RestArea( aArea )
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACC010_03ºAutor  ³Fernando Salvatori  º Data ³  05/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exibe o Detalhe da Publicacao                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACC010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GACC010_03(cPublicacao) 
Private Inclui := .F.                                   //Variavel utilizada no GACA010
Private aRotina := {{ STR0028 ,"AxPesqui"  ,	0 , 1},;//"Pesquisar"
					{ STR0029 ,"GACA010_01",	0 , 2},;//"Visualizar"
					{ STR0030 ,"GACA010_01",	0 , 3},;//"Incluir"
					{ STR0031 ,"GACA010_01",	0 , 4},;//"Alterar"
					{ STR0032 ,"GACA010_01",	0 , 5}}//"Excluir"
					
Private cCadastro := STR0033//"Cadastro de Acervos"
Default cPublicacao := ""    //Parametro com o codigo de publicacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa o cursor para carregar os dados.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpo os SetKeys afim de evitar confronto com a tela de detalhe.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(04, Nil)
SetKey(16, Nil)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consistir o parametro e chamar a tela de detalhe.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cPublicacao )
	dbSelectArea( "JM0" )
	dbSetOrder( 1 )
	dbSeek( xFilial( "JM0" ) + cPublicacao )
	
	Gaca010_05( Recno() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restauro os SetKeys                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(16, bPesq)
SetKey(04, bDet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reabilito o Cursor.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_04³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Pesquisa e Consulta de Acervo                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_04()
Local aTpPublic	 := GACTpPubl() //Retorna os tipos de publicacoes - Tabela + Descricao Ex. aTpPublic[1][1] == "JM3" e aTpPublic[1][2] == "Livros" 
Local aCpCampos	 := GACCpCampo("SEL") //Retorna os campos configurados para serem utilizados na pesquisa. Quando "SEL", retorna todos os campos

//Variaveis para criacao das caixas combos
Local aCboTpPubl := {"Todos"}
Local aCboCampo	 := {"Selecione..."}
Local cCboTpPubl
Local cCboCampo1
Local cCboCampo2
Local cCboCampo3
Local oCboTpPubl
Local oCboCampo1
Local oCboCampo2
Local oCboCampo3 

//Variaveis para criacao dos campos que devem ser preenchidos para pesquisa
Local cEdtCampo1	 := Space(25)
Local cEdtCampo2	 := Space(25)
Local cEdtCampo3	 := Space(25)
Local oEdtCampo1
Local oEdtCampo2
Local oEdtCampo3

//Variaveis para criacao dos CheckBox's
Local oChkSim1 
Local lChkSim1 := .F.
Local oChkNao1
Local lChkNao1 := .T.
Local oChkSim2 
Local lChkSim2 := .F.
Local oChkNao2
Local lChkNao2 := .T.
Local oChkSim3 
Local lChkSim3 := .F.
Local oChkNao3
Local lChkNao3 := .T.

//Variaveis para criacao da ListBox de Resultado
Local aListBox := {}
Local oListBox

//Variaveis utilizadas para demonstrar o resultado da pesquisa
Local cMens := Space(100)
Local oMens

//Variavel para ser contador em loop For - Next
Local nCont := 0 

// Dialog Principal
Local _oDlg				

//Fonte utilizada na mensagem de retorno
Define Font _oFont Name 'Arial' Size 0, -13 Bold

//Adiciona na matriz a descricao dos Tipos de Publicacoes. Utilizado na Caixa Combo "Tipo de Publicacao"
For nCont := 1 To Len(aTpPublic)
	AaDd(aCboTpPubl, aTpPublic[nCont][2])
Next 

DEFINE MSDIALOG _oDlg TITLE STR0038 FROM C(177),C(186) TO C(570),C(972) PIXEL //"Consulta de Acervo"
	// Cria as Groups da Dialog
	@ C(003),C(003) TO C(029),C(392) LABEL "" PIXEL OF _oDlg
	@ C(031),C(003) TO C(081),C(392) LABEL "" PIXEL OF _oDlg  
	
	// Cria Componentes Padroes da Dialog
	@ C(008),C(008) Say STR0039 Size C(048),C(007) COLOR CLR_BLUE PIXEL OF _oDlg //"Tipo de Publicação"
	@ C(015),C(008) ComboBox oCboTpPubl Var cCboTpPubl Items aCboTpPubl Size C(119),C(010) On Change Gacc010_09(Gacc010_07(cCboTpPubl, aTpPublic), @aCboCampo, @oCboCampo1, @oCboCampo2, @oCboCampo3) PIXEL OF _oDlg
	@ C(037),C(008) Say STR0040 Size C(056),C(007) COLOR CLR_BLUE PIXEL OF _oDlg //"Campos para Pesquisa"
	@ C(037),C(095) Say STR0041 Size C(054),C(007) COLOR CLR_BLUE PIXEL OF _oDlg //"Valores para Pesquisa"
	@ C(037),C(249) Say STR0042 Size C(041),C(007) COLOR CLR_BLUE PIXEL OF _oDlg //"Pesquisa Exata?"

	@ C(045),C(008) ComboBox oCboCampo1 Var cCboCampo1 Items aCboCampo Size C(075),C(010) PIXEL OF _oDlg
	@ C(045),C(094) MsGet oEdtCampo1 Var cEdtCampo1 Size C(139),C(007) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(045),C(248) CheckBox oChkSim1 Var lChkSim1 Prompt STR0043 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkNao1, @lChkNao1) Size C(025),C(008) PIXEL OF _oDlg //"Sim"
	@ C(045),C(267) CheckBox oChkNao1 Var lChkNao1 Prompt STR0044 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkSim1, @lChkSim1) Size C(024),C(008) PIXEL OF _oDlg //"Não"
	
	@ C(056),C(008) ComboBox oCboCampo2 Var cCboCampo2 Items aCboCampo Size C(075),C(010) PIXEL OF _oDlg
	@ C(056),C(094) MsGet oEdtCampo2 Var cEdtCampo2 Size C(139),C(007) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(056),C(248) CheckBox oChkSim2 Var lChkSim2 Prompt STR0043 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkNao2, @lChkNao2) Size C(025),C(008) PIXEL OF _oDlg //"Sim"
	@ C(056),C(267) CheckBox oChkNao2 Var lChkNao2 Prompt STR0044 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkSim2, @lChkSim2) Size C(024),C(008) PIXEL OF _oDlg //"Não"

	@ C(067),C(008) ComboBox oCboCampo3 Var cCboCampo3 Items aCboCampo Size C(075),C(010) PIXEL OF _oDlg
	@ C(067),C(094) MsGet oEdtCampo3 Var cEdtCampo3 Size C(139),C(007) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(067),C(248) CheckBox oChkSim3 Var lChkSim3 Prompt STR0043 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkNao3, @lChkNao3) Size C(025),C(008) PIXEL OF _oDlg //"Sim"
	@ C(067),C(267) CheckBox oChkNao3 Var lChkNao3 Prompt STR0044 COLOR CLR_BLUE ON CHANGE Gacc010_06(@oChkSim3, @lChkSim3) Size C(024),C(008) PIXEL OF _oDlg //"Não"

	//Mensagem de retorno da consulta
	@ C(088),C(130) Say oMens Var cMens Size C(100),C(007) Font _oFont COLOR CLR_RED PIXEL OF _oDlg

	//Botoes de acao 
	@ C(085),C(004) Button STR0045 Size C(037),C(012) Action ; //"Consulta"
			Gacc010_05( ;
						@oListBox, ;
						@aListBox, ;
						Gacc010_07(cCboTpPubl, aTpPublic), ;
						aTpPublic, ;
						Gacc010_08(cCboCampo1, aCpCampos, cCboTpPubl), ;
						Gacc010_08(cCboCampo2, aCpCampos, cCboTpPubl), ;
						Gacc010_08(cCboCampo3, aCpCampos, cCboTpPubl),;
						cEdtCampo1, ;
						cEdtCampo2, ;
						cEdtCampo3, ;
						lChkSim1, ;
						lChkSim2, ;
						lChkSim3, ;
						@cMens, ;
						oMens, ;
					 )  PIXEL OF _oDlg
	
	@ C(085),C(045) Button STR0036 Size C(037),C(012) Action GACC010_03(aListBox[oListBox:nAt][2]) PIXEL OF _oDlg   //"Detalhes"
	@ C(085),C(086) Button STR0046 Size C(037),C(012) Action _oDlg:End() PIXEL OF _oDlg //"Sair"

	//Preenche as combos de Campos
	Gacc010_09("SEL", @aCboCampo, @oCboCampo1, @oCboCampo2, @oCboCampo3)

	//ListBox
	@ C(100),C(004) LISTBOX oListBox Fields HEADER 	STR0047, STR0048, STR0049, STR0010, STR0014, STR0050 SIZE C(388),C(096) OF _oDlg PIXEL //"Tipo Publ."###"Publicação"###"Título"###"Autor"###"Ano"###"Localização (Total / Disponível)"
	aListBox := {{Space(10),Space(08),Space(35),Space(35),Space(4), Space(60)}}
	oListBox:SetArray(aListBox)
	oListBox:bLine := {|| {aListBox[oListBox:nAt,1],aListBox[oListBox:nAt,2],aListBox[oListBox:nAt,3],aListBox[oListBox:nAt,4],aListBox[oListBox:nAt,5],aListBox[oListBox:nAt,6]} }
	oListBox:Refresh()

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Detalhes  ³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Chama rotina de cadastro de acervos para visualizacao dos   ³±±
±±³          ³detalhes da publicacao selecionada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//Static Function Detalhes(cPublicacao)
/*Private Inclui := .F.                                   //Variavel utilizada no GACA010
Private aRotina := {{ "Pesquisar" ,"AxPesqui"  ,	0 , 1},;//"Pesquisar"
					{ "Visualizar" ,"GACA010_01",	0 , 2},;//"Visualizar"
					{ "Incluir" ,"GACA010_01",	0 , 3},;//"Incluir"
					{ "Alterar" ,"GACA010_01",	0 , 4},;//"Alterar"
					{ "Excluir" ,"GACA010_01",	0 , 5}}//"Excluir"
					
Private cCadastro := "Cadastro de Acervos"*/

  //	GACC010_03(cPublicacao)

	/*If Trim(cPublicacao) != ""
		dbSelectArea( "JM0" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "JM0" ) + cPublicacao )
		
		Gaca010_05( Recno() )
	EndIf*/
	
//Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_05³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Realiza a pesquisa atraves do Web Service                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_05(oListBox, aListBox, cTpPubl, aTpPubl, cCboCampo1, cCboCampo2, cCboCampo3, cEdtCampo1, cEdtCampo2, cEdtCampo3, lChkSim1, lChkSim2, lChkSim3, cMens, oMens)
Local nCont := 0
Local aPesq := {}
Local nX := 0 
Local j := 0
Local cAutor := ""
Local aLocal := {}
Local cLocal := ""  
Local lContinua := .F.
Local nCampo := 0
Local cCodEdit := ''
Local cData := ''
Local stSearch

//Validacao
If cCboCampo1 != "Selecione..."
	If AllTrim(cEdtCampo1) != ""
	   If (alltrim(cCboCampo1) == 'A2_NOME')   
			//Posiciona na SA2
		    dbSelectArea('SA2')
		    dbSetOrder(1)
		    dbGoTop()     
		    While SA2->(!EOF()) 
		    	if  (ALLTRIM(cEdtCampo1) $ ALLTRIM(SA2->A2_NOME))
		    		cCboCampo1 := 'JM3_EDITOR' 
		    		cEdtCampo1 := A2_COD
		    		AaDd(aPesq, {cCboCampo1, cEdtCampo1, lChkSim1})
					nCampo++
		    	endif
		    	SA2->(dbSkip())	
		    endDo
		    if len(aPesq)=0
		    	AaDd(aPesq, {cCboCampo1, cEdtCampo1, lChkSim1})
				nCampo++
		    endif   	    
		elseif (alltrim(cCboCampo1) == 'JM1_DTAQUI') .and. (alltrim(DTOS(CtoD(cEdtCampo1))) != '')
		    cData := DTOS(CtoD(cEdtCampo1))
		    cEdtCampo1 := substr(cData,3,2)
		    cEdtCampo1 += substr(cData,5,2)
		    cEdtCampo1 += substr(cData,7,2)                               
			AaDd(aPesq, {cCboCampo1, cEdtCampo1, lChkSim1})
			nCampo++
		else
			AaDd(aPesq, {cCboCampo1, cEdtCampo1, lChkSim1})
			nCampo++
        endif    
	EndIf
EndIf 

If cCboCampo2 != "Selecione..."
	If AllTrim(cEdtCampo2) != ""
		If (alltrim(cCboCampo2) == 'A2_NOME')   
			//Posiciona na SA2
		    dbSelectArea('SA2')
		    dbSetOrder(1)
		    dbGoTop()
		    While SA2->(!EOF()) 
		    	if  (ALLTRIM(cEdtCampo2) $ ALLTRIM(SA2->A2_NOME))
			    	cCboCampo2 := 'JM3_EDITOR' 
		    		cEdtCampo2 := A2_COD
		    		AaDd(aPesq, {cCboCampo2, cEdtCampo2, lChkSim1})
		    		nCampo++
		    	endif
		    	SA2->(dbSkip())	
		    endDo
		    if len(aPesq)=0
		    	AaDd(aPesq, {cCboCampo2, cEdtCampo2, lChkSim1})
				nCampo++
		    endif    
		elseif (alltrim(cCboCampo2) == 'JM1_DTAQUI').and. (alltrim(DTOS(CtoD(cEdtCampo2))) != '')
		    cData := DTOS(CtoD(cEdtCampo2))
		    cEdtCampo2 := substr(cData,3,2)
		    cEdtCampo2 += substr(cData,5,2)
		    cEdtCampo2 += substr(cData,7,2)                               
			AaDd(aPesq, {cCboCampo2, cEdtCampo2, lChkSim1})
			nCampo++	
		else
			AaDd(aPesq, {cCboCampo2, cEdtCampo2, lChkSim1})
			nCampo++
        endif
	EndIf
EndIf

If cCboCampo3 != "Selecione..."
	If AllTrim(cEdtCampo3) != ""
		If (alltrim(cCboCampo3) == 'A2_NOME')   
			//Posiciona na SA2
		    dbSelectArea('SA2')
		    dbSetOrder(1)
		    dbGoTop()       
		    While SA2->(!EOF()) 
		    	if  (ALLTRIM(cEdtCampo3) $ ALLTRIM(SA2->A2_NOME))
		    		cCboCampo3 := 'JM3_EDITOR' 
		    		cEdtCampo3 := A2_COD
		    		AaDd(aPesq, {cCboCampo3, cEdtCampo3, lChkSim1}) 
		    		nCampo++
		    	endif
		    	SA2->(dbSkip())	
		    endDo
		    if len(aPesq)=0
		    	AaDd(aPesq, {cCboCampo3, cEdtCampo3, lChkSim1})
				nCampo++
		    endif   	    
		elseif (alltrim(cCboCampo3) == 'JM1_DTAQUI') .and. (alltrim(DTOS(CtoD(cEdtCampo3))) != '')
		    cData := DTOS(CtoD(cEdtCampo3))
		    cEdtCampo3 := substr(cData,3,2)
		    cEdtCampo3 += substr(cData,5,2)
		    cEdtCampo3 += substr(cData,7,2)                               
			AaDd(aPesq, {cCboCampo3, cEdtCampo3, lChkSim1})
			nCampo++ 	
		else
			AaDd(aPesq, {cCboCampo3, cEdtCampo3, lChkSim1})
			nCampo++
        endif
	EndIf
EndIf

cData := ''
If Len(aPesq) > 0 .And. nCampo > 0
	//Monta string contendo as tabelas que deverao ser pesquisadas quando selecionado TODOS os Tipos de Publicacoes
	//Exemplo do formato: "JM3;JM4;JM5;"
	If cTpPubl == "SEL"
		cTpPubl := ""
		For nCont := 1 To Len(aTpPubl)
			cTpPubl	+= aTpPubl[nCont][1] + ";"
		Next
	EndIf
	
    stSearch := WSClassNew("WSValuesSearch")
    stSearch:UserCode   := __cUserID 
    stSearch:TOPSEARCH	:= "99999"
    stSearch:TYPESEARCH	:= cTpPubl
    stSearch:aValues    := {}
	
	For nCont := 1 To Len(aPesq)
    	aadd(stSearch:aValues,WSClassNew("aValuesSearch"))
		stSearch:aValues[nCont]:Field       := AllTrim(aPesq[nCont][1])
		stSearch:aValues[nCont]:Value 		:= AllTrim(aPesq[nCont][2])
		stSearch:aValues[nCont]:SEARCHEXAC	:= aPesq[nCont][3]
	Next nCont
	
    aRet := GACSint(stSearch)   

	If aRet[1] == 0
		If Len(aRet[4]) > 1
			cMens := STR0025 //"Foram encontrados "
			cMens += AllTrim(Str(Len(aRet[4])))
			cMens += STR0052 //" Registros."
		Else
			cMens := STR0034 //"Foi encontrado "
			cMens += AllTrim(Str(Len(aRet[4])))
			cMens += STR0053 //" Registro."
		EndIf
        oMens:Refresh()
        aListBox := {}
		For nX := 1 To Len(aRet[4])
			cAutor := ""
			If Len(aRet[4][nX][4]) > 0
				cAutor := AllTrim(aRet[4][nX][4][1][1])
			EndIf
			
			cLocal := ""
			For j := 1 To Len(aRet[4][nX][6])
				cLocal += AllTrim(aRet[4][nX][6][j][2]) + " (" + AllTrim(Str(aRet[4][nX][7][j][1])) + "/" + AllTrim(Str(aRet[4][nX][8][j][1])) + ")" + " || "
			Next j
			cLocal := Left(cLocal, (Len(cLocal) - 3))
			
			AADD(aListBox, ;
				{ ;
					aRet[4][nX][1],;
					AllTrim(aRet[4][nX][2]),;
					AllTrim(aRet[4][nX][3]),;
					cAutor,;
					aRet[4][nX][5],;
					cLocal,;
				})
		Next nX
	Else
		cMens := ""
		oMens:Refresh()
		aListBox := {}
		MsgInfo(STR0054) //"Não foi encontrado nenhum resultado para a pesquisa realizada."
		CursorArrow()
	EndIf

	If Len(aListBox) = 0
		aListBox := {{Space(10),Space(08),Space(35),Space(35),Space(4), Space(60)}}
	EndIf
	
	oListBox:SetArray(aListBox)
	oListBox:bLine := {|| {aListBox[oListBox:nAt,1],aListBox[oListBox:nAt,2],aListBox[oListBox:nAt,3],aListBox[oListBox:nAt,4],aListBox[oListBox:nAt,5],aListBox[oListBox:nAt,6]} }
	oListBox:Refresh()
Else
	MsgInfo(STR0055) //"Preencha os dados para que a pesquisa seja realizada."
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_06³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Troca a opcao do checkbox selecionado                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_06(oChkNao, lChkNao)
	lChkNao := !lChkNao
	oChkNao:Refresh()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_07³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna a tabela do Tipo de Publicacao selecionado na combo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_07(cDesc, aArray)
Local cTpPubl
Local nPosTp
     
 	if upper(cDesc) == upper('livros')
		aadd(aArray,{'SA2','Editoras'})		
	endif 

	nPosTp := Ascan(aArray, {|x| x[2] = cDesc})
	If nPosTp > 0 
		cTpPubl := aArray[nPosTp][1]
	Else
		cTpPubl := "SEL"
	EndIf
		
Return cTpPubl

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_08³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna o nome do campo selecionado nas Combos de Campo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_08(cDesc, aArray, cTpPubl)
Local cNomeCampo
Local nPosTp 

	if (upper(cTpPubl) = upper('Livros')) .OR. (upper(cTpPubl) = upper('Periodicos'))
		aAdd(aArray,{'A2_NOME','Razao Social'})
	endif 

	If cDesc == "Selecione..."
		cNomeCampo := cDesc
	Else
		nPosTp := Ascan(aArray, {|x| x[2] = cDesc})
		If nPosTp > 0 
			cNomeCampo := aArray[nPosTp][1]
		EndIf
	EndIf
			
Return cNomeCampo

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACC010_09³ Autor ³ Itamar Oliveira       ³ Data ³01/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza campos conforme Tipo de Publicacao selecionado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACC010_09(cTipo, aCboCampo, oCboCampo1, oCboCampo2, oCboCampo3)
Local nCont := 0
Local aRet

	aRet := GACCpCampo(cTipo) 
	
	aCboCampo := {"Selecione..."}	
	
	For nCont := 1 To Len(aRet)
		AaDd(aCboCampo, aRet[nCont][2])
	Next 
	
	oCboCampo1:aItems := aCboCampo
	oCboCampo1:Refresh()
	
	oCboCampo2:aItems := aCboCampo
	oCboCampo2:Refresh()
	
	oCboCampo3:aItems := aCboCampo
	oCboCampo3:Refresh()

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)

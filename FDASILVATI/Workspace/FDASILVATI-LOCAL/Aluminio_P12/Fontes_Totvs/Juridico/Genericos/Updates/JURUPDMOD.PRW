#include "rwmake.ch
#include "protheus.ch"
#include "JURUPDMOD.ch"
#include "Fileio.ch"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURUPDMOD
Rotina para Update dos Dicionários. Baseada na RHUPDMOD.

@author Cristina Cintra
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Main Function JURUPDMOD()

Local cMsg        := ""

Private nMod      := 0

Private cPais		  := ""
Private cModulo 	:= ""
Private cTitTop 	:= OemToAnsi(STR0001)	//"Atualização de Dados"
Private cUpdField := ""
Private aLista  	:= {}

Private aSiX     	:= {}
Private aSiXEstr	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Private aSX1     	:= {}
Private aSX1Estr	:= {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
Private aSX2     	:= {}
Private aSX2Estr	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
Private aSX3     	:= {}
Private aSX3Estr	:= {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
Private aSX5     	:= {}
Private aSX5Estr	:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Private aSX6    	:= {}
Private aSX6Estr	:= {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","lAtualiza"}
//---  lAtualiza -> .T. Inclui um novo parametro (se não existir) ou Altera todas as informacoes se exisitir o parametro
//---               .F. Inclui o parametro somente se não existir (padrao)
//---               A funcao compatibilizadora procura pelo rotulo 'lAtualiza'  no array aSX6ESTR e verifica se a posicao
//---               correspondente no array aSX6 possui o conteudo '__lAtualiza'. Nessas condicoes o parametro
//---               será adicionado se não existir e, se existir, todas as informacoes do mesmo serao substituidas
//---               pelas informadas em aSX6.
//---               No procedimento padrao, o parametro eh adicionado no caso de nao existir. Nao ha possibilidade de
//---               alterar as informacoes do parametro e, portanto, o elemento __lAtualiza em aSx6 eh opcional.
Private aSX7 	    := {}
Private aSX7Estr	:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI", "lApaga" }
//--- lApaga   -> 	A funcao compatibilizadora procura pelo rotulo 'lApaga'  no array aSX7ESTR e verifica se a posição
//---               correspondente no array aSX7 possui o conteudo '__lApaga'. Nessas condicoes o gatilho
//---               será apagado se existir, e se não existir ou for diferente, todas as informacoes do mesmo serao incluidas/substituidas
//---               pelas informadas em aSX7.
//---               No procedimento padrao, o gatilho é adicionado/alterado no caso de não existir.

Private aSX9    	:= {}
Private aSX9Estr	:= {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR", "lApaga" }
//--- lApaga   -> 	A funcao compatibilizadora procura pelo rotulo 'lApaga'  no array aSX9ESTR e verifica se a posição
//---               correspondente no array aSX9 possui o conteudo '__lApaga'. Nessas condicoes o relacionamento
//---               será apagado se o conteudo existir, e se não existir ou for diferente, todas as informacoes do mesmo serao substituidas
//---               pelas informadas em aSX9.
//---               No procedimento padrao, o relacionamento é adicionado no caso de não existir.
Private aSXA    	:= {}
Private aSXAEstr	:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI","XA_AGRUP","XA_TIPO"}
Private aSXB    	:= {}
Private aSXBEstr	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Private aUpdDados	:= {}

Private aSX3Upds	:= {}  //Criada para exibir os campos atualizados no Log
Private lUpdSX5		:= .F. //Criada para controlar atualizacoes no SX5
Private lAtuSxa		:= .F. //Criada para controlar atualizacoes no SXA
Private cArqEmp 	:= "SigaMat.Emp"
Private aOpt	    	:= {9,.F.}
Private aMarKEmp := {}

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set DELETED On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

fLoadCtry( @cPais )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0014) )	//"Atencao !"
	Return( Nil )
Else

	If MsgYesNo(OemToAnsi(STR0004) +;	//"Deseja efetuar a atualização do Dicionario v."
				OemToAnsi(STR0005) +;					//"?  Esta rotina deve ser utilizada em Modo Exclusivo!!!  "
				OemToAnsi(STR0006), OemToAnsi(STR0014))	//"Faça backup dos Dicionários e da Base de Dados antes do processamento para eventuais falhas de atualização!"###"Atencao !"

		//Se ok, abre a tela para selecao dos updates
		If ( fComboBox(@nMod) )
			//Carrega o array para atualizacoes
          aMarKEmp := EscEmpresa()
          If Empty(aMarKEmp)
             MsgInfo(STR0056,STR0014)  //  "Rotina cancelada pelo usuário." ### Atenção
             Return(.F.)
          EndIf

			If ( fLoadList( nMod, 1 ) )
				//Carrega o Log se existir
				fLogUpdate( aLista, 2 )
				fRecUpdate()
			Else
				MsgInfo( OemToAnsi(STR0013), OemToAnsi(STR0014) ) //"Não existem atualizaçãoes disponíveis"	/"Atenção"
			EndIf
		EndIf
	EndIf

EndIf

Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fComboBox ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fComboBox( nChoice )
Local lRet 		:= .F.
Local cOrd 		:= "1"
Local aModulo := {}
Local oDlg		  := Nil
Local oCombo	  := Nil
Local oBtnOk	  := Nil
Local oBtnCl	  := Nil
Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize := {}
Local cTexto
Local oDlg2
Local oMemo
nChoice 		    := 1

//Monta array com os modulos
fModulos( @aModulo )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize	:= MsAdvSize()

DEFINE MSDIALOG oDlg FROM 0,0 TO 120,440 PIXEL TITLE OemToAnsi(STR0007) //"Módulos"
bSet15 := {|| lRet := .T., oDlg:End()}
bSet24 := {|| oDlg:End()}

@ 25,5 COMBOBOX oCombo VAR cOrd ITEMS aModulo SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

oCombo:bChange := {|| nChoice := oCombo:nAt }
oDlg:lEscClose := .F.

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED

Return ( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadList ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega os Arrays conforme a Solicitacao do Usuario para 	³
³		   ³cada Módulo													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadList													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadList( nMod, nOption, cAtu )
Local lRet      := .F.

DEFAULT nMod 	  := 0
DEFAULT nOption := 0
DEFAULT cAtu 	  := ""

//Atencao - As opcoes devem ser carregadas no Array aLista
//Pode ser passado por referencia ou nao, pois o Array e Private
If ( nOption == 1 )

	Do Case
		Case( nMod == 1 )
			cModulo := "SIGAPFS"
			LoadListPFS()   //Carrega a lista de updates do módulo SIGAPFS
		Case( nMod == 2 )
			cModulo := "SIGAJURI"
			LoadListJUR()  //Carrega a lista de updates do módulo SIGAJURI
	EndCase

	If ( !Empty(aLista) )
		lRet := .T.
	EndIf

ElseIf ( nOption == 2 )

	Do Case
		Case( nMod == 1 )
			cModulo := "SIGAPFS"
			LoadUpdPFS( cAtu )
		Case( nMod == 2 )
			cModulo := "SIGAJURI"
			LoadUpdJUR( cAtu )
	EndCase

	lRet := .T.

EndIf

Return (lRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fModulos  ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fModulos( aMod )

aAdd( aMod, "SIGAPFS  - " + OemToAnsi(STR0053) )		//"Pré-faturamento de Serviços"
aAdd( aMod, "SIGAJURI - " + OemToAnsi(STR0054) )		//"Gestão Jurídica"

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fRecUpdate   ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fRecUpdate()

Local nOpcA
Local aButtons	    := {}
Local aAdvSize      := {}
Local aObjCoords    := {}
Local aInfoAdvSize  := {}
Local aObjSize      := {}
Local bSet15
Local bSet24
Local lVolta, lOk := .F.

Private oDlg, oDlg2, oList, cVarQ
Private oOk := 	LoadBitmap( GetResources(), "LBOK")
Private oNo := 	LoadBitmap( GetResources(), "LBNO")

//-Monta o Markbrowse
Setapilha()

DEFINE WINDOW oMainWnd FROM 0,0 TO 10,10 TITLE OemToAnsi(STR0022) //Descrição

aAdvSize	:= MsAdvSize(,.T.,500)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T.,.T.} )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

Define MsDialog oDlg Title cTitTop +" - "+ cModulo From aAdvSize[7],000 To aAdvSize[6],aAdvSize[5] Style 128 Pixel OF oMainWnd PIXEL//-Style 128 -> Desabilita o X Superior Direito da Tecla
oDlg:lMaximized := .T.
oDlg:lEscClose := .F.

bOk := {|| nOpcA := 1 , {ProcGpe({|| CMPProc()}, OemToAnsi(STR0010), OemToAnsi(STR0011), .F.), oDlg:End()} }	//"Processando"###"Aguarde, processando preparação dos arquivos"
bSet15 := {|| lLoop:=lVolta,lOk:=Eval(bOk)}

bCancel := {|| nOpcA := 0 , oDlg:End() }
bSet24 := {|| lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.) }

SetKEY(15,bSet15)
SetKEY(24,bSet24)

@ aObjSize[1][1],aObjSize[1][2] ListBox oList Var cVarQ Fields ;
			Header "",OemToAnsi(STR0023),;
					  OemToAnsi(STR0022),;
					  OemToAnsi(STR0024),;
					  OemToAnsi(STR0025) ;	//"Ordem"/"Descrição"/"Disponibilizado"/"Atualizado"
			ColSizes 20,30,100,40,40 Size aObjSize[1][3],aObjSize[1][4] Of oDlg Pixel
oList:SetArray(aLista)
oList:bLDblClick := { || (aLista[oList:nAt,01] := !aLista[oList:nAt,01]) }
oList:bLine := { || {Iif(aLista[oList:nAt,01],oOk,oNo), aLista[oList:nAt,02], aLista[oList:nAt,03], aLista[oList:nAt,04], aLista[oList:nAt,05] } }

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED
Setapilha()

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChoicBar   ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao parecida com a EnchoiceBar, porem pra rodar via Remote ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChoicBar(oDlg,bOk,bCancel,nOpcX)

Local oBar,bSet15,bSet24,oBtOk,oBtCan,oBtAb
Local lOk := lVolta := .F.
Local dData   := Ctod('  /  /  ')
Local nHoras  := 0
Local cEvento := Space(03)

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
oBar:nGroups += 3
DEFINE BUTTON oBtOk RESOURCE OemToAnsi(STR0008)  OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP OemToAnsi(STR0008) + ' - <Ctrl-O>'
SetKEY(15,oBtOk:bAction)
DEFINE BUTTON oBtCan RESOURCE "CANCEL"  OF oBar ACTION ( lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP OemToAnsi(STR0009) + ' - <Ctrl-X>'
SetKEY(24,oBtCan:bAction)
oBar:bRClicked := { || AllwaysTrue() }

Return Nil

Static Function ButtonOff(bSet15,bSet24,lOk)

DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPProc  ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc()

Local cFile    		 := ""
Local cMask    		 := STR0015	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno   		 := 0
Local nX			      := 0
Local nY           := 0
Local nMyAt			   := 0
Local nCnt			     := 0
Local nPos			     := 0
Local aAdvSize		  := {}
Local aInfoAdvSize	:= {}
Local aObjCoords  	:= {}
Local aObjSize    	:= {}
Local lVolta, lOk 	:= .F.
Local cTitulo		   := ""
Local cMsgSRX		   := ""

Local nTamArq		   := 0
Local cPath			   := GetPvProfString( GetEnvServer() , "RootPath" , "" , GetAdv97() )
Local cLogDir 		 := "LOG_COMPAT\"
Local cArquivo		 := "LogCompatibilizador.txt"
Local lLim			     := .F.

Local x				     := 0
Local nI

Private cTexto		:= ""
Private cTxt		   := ""
Private aUPDEmp		:= {}
Private aMsgErr	 	:= {}

Private aArqUpd		:= {}
Private aIndices	:= {}

dbSelectArea("SM0")
dbGoTop()

RpcClearEnv()
OpenSm0Excl()
While ! Eof()
   If Ascan(aMarkEmp,SM0->(Recno())) == 0
      SM0->(DbSkip())
      Loop
   EndIf

		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			If Aviso(OemToAnsi(STR0014), ;										//"Atenção !"
					OemToAnsi(STR0016+SM0->M0_CODIGO+chr(13)+chr(10)+aMsgErr[1][2]), ;	//"Não foram encontrados os dicionários da Empresa : "
					{OemToAnsi(STR0008), OemToAnsi(STR0009)},3) == 2			//"OK"###"Cancelar"

				Return
			Else
				cTexto += Replicate("-",128) + CHR(13)+CHR(10)
				cTexto += OemToAnsi(STR0017) + SM0->M0_CODIGO	//"Empresa : "
				cTexto += OemToAnsi(STR0018) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "
				cTexto += OemToAnsi(STR0019) + CHR(13)+CHR(10)	//"Não Atualizado."

				SM0->(dbSkip())
				Loop
			Endif
			aMsgErr	 := {}
			aAdd(aUPDEmp,{SM0->M0_CODIGO,FWGETCODFILIAL})

			RpcSetType(3) //3=Nao consome licenca de uso
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif

		//--Verifica a Abertura dos dicionarios exclusivo
		aAdd(aUPDEmp,{SM0->M0_CODIGO,FWGETCODFILIAL,SM0->(Recno())})

	SM0->(dbSkip())
Enddo

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aUPDEmp)

	GPIncProc(OemToAnsi(STR0020)+OemToAnsi(STR0021)+"["+StrZero(nX,3)+"]")	//"Atualizando estruturas."/"Aguarde..."

	dbSelectArea("SM0")
	dbGoTo(aUPDEmp[nX,3])

	RpcSetType(3) //3=Nao consome licenca de uso
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)

	cTexto += 	Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += 	OemToAnsi(STR0017) + SM0->M0_CODIGO + ;		//"Empresa : "
	OemToAnsi(STR0018) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "

	//Zerando os arrays antes de carregar pois a implementação de multiplas empresas estava duplicando as informações de atulização
	aSiX := {}
	aSX1 := {}
	aSX2 := {}
	aSX3 := {}
	aSX5 := {}
	aSX6 := {}
	aSX7 := {}
	aSX9 := {}
	aSXA := {}
	aSXB := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quais Updates serao feitos                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nMyAt := 1 to Len(aLista)
		If aLista[nMyAt,01]
			fLoadList( nMod, 2, aLista[ nMyAt, 02 ] )
		EndIf
	Next nMyAt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para o SX5 é necessario tratar a atualizacao manualmente, ja que o sx5 tem diferenciacao de   ³
//³ filial                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If   !Empty(aSiX) .or.;
		 !Empty(aSX1) .or.;
		 !Empty(aSX2) .or.;
		 !Empty(aSX3) .or.;
		 !Empty(aSX6) .or.;
		 !Empty(aSX7) .or.;
		 !Empty(aSX9) .or.;
		 !Empty(aSXA) .or.;
		 !Empty(aSXB) .or.;
		 !Empty(aSX3Upds) .or. lUpdSX5 .or. lAtuSxa .or. !Empty(cUpdField)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao dos SXs                                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CMPGrava()

	 	If lAtuSxa
			cTexto += OemToAnsi(STR0052) + "SXA"
		EndIf

		If !Empty(cUpdField)
			cTexto += OemToAnsi(STR0052) + ":" + cUpdField
		Endif

	EndIf
	// Incluir informações em uma determinada tabela
	If !Empty(aUpdDados)
		UpdDados(aUpdDados)
	EndIf

	RpcClearEnv()
	OpenSm0Excl()

	If !lLim
		If (len(cTxt) + len(cTexto))  >= 1000000

			/*/
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Trocar as barras para evitar inconsistencia no Linux 				    ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cPath := StrTran(cPath, "/", "\" )
			IF ( SubStr( cPath, -1 ) <> "\" )
				cPath += "\"
			EndIF
			cPath += cLogDir
			cPath := Lower( cPath )

			If File( cPath + cArquivo,1 )
				If fErase(cPath+cArquivo) <> -1
					conout(STR0048) //"O arquivo 'LogCompatibilizador.txt' foi deletado com sucesso!"
				Else
					conout(STR0049 + Str(fError())) //"Erro ao deletar o arquivo 'LogCompatibilizador.txt' - fError "
				EndIf
			EndIf

			cTxt	+= cTexto

			WriteLog(cPath, cArquivo, cTxt)

			cTxt 	+= CRLF + Replicate("-",128) + CHR(13) + CHR(10)
			cTxt 	+= OemToAnsi(STR0051) + CHR(13) + CHR(10) 	//"ATENCAO: Interrupcao na visualizacao do conteudo do arquivo, pois este e maior que o permitido para visualizacao."
			cTxt 	+= OemToAnsi(STR0052)+ " LOG_COMPAT\LogCompatibilizador.txt" + CHR(13) + CHR(10)	//"Para visualizar o log completo localize na raiz do servidor a seguinte pasta com o arquivo: LOG_COMPAT\LogCompatibilizador.txt"
			cTxt 	+= Replicate("-", 128) + CRLF
			lLim	:= .T.
		Else
   			cTxt	+= cTexto
 		EndIf
 		cTexto	:= ""
 	Else
 		If WriteLog(cPath, cArquivo, cTexto)
 			cTexto	:= ""
 		EndIf
	EndIf
Next nX


fLogUpdate( aLista, 1 )

aAdvSize	:= MsAdvSize(,.t.,370)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T.,.T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apresenta a tela final informando o que foi atualizado                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Mono AS" SIZE 6,15  //5,12
DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0021) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] PIXEL	//"Atualização concluída."

bOk := {|| (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTxt)))}
bSet15 := {|| lLoop:=lVolta,lOk:=Eval(bOk)}

bCancel := {|| oDlg2:End()}
bSet24 := {|| lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.) }

SetKEY(15,bSet15)
SetKEY(24,bSet24)

@ aObjSize[1][1],aObjSize[1][2] GET oMemo  VAR cTxt MEMO SIZE aObjSize[1][3],aObjSize[1][4] OF oDlg2 PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

ACTIVATE MSDIALOG oDlg2 ON INIT EnChoiceBar( oDlg2 , bSet15 , bSet24 ) CENTERED

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CPMGrava ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPGrava()

Local nCont := 0
Local n := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as perguntes de relatorios	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX1) > 0
	GPIncProc(OemToAnsi(STR0026))	//"Analisando Perguntas de Relatórios..."
	cTexto += CMPAtuSX1()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de arquivos  	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX2) > 0
	GPIncProc(OemToAnsi(STR0027))	//"Analisando Dicionário de Arquivos..."
	cTexto += CMPAtuSX2()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados     	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3) > 0
	GPIncProc(OemToAnsi(STR0028))	//"Analisando Dicionário de Dados..."
	cTexto += CMPAtuSX3()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados - Log de alteracao de campos                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3Upds) > 0
	GPIncProc(OemToAnsi(STR0028))	//"Analisando Dicionário de Dados..."
	cTexto += OemToAnsi(STR0047)+CHR(13)+CHR(10)
	For n := 1 To Len(aSX3Upds)
		cTexto += aSX3Upds[n][1]+CHR(13)+CHR(10)
	Next n
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza tabelas padrao            	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdSx5
	GPIncProc(OemToAnsi(STR0029))	//"Analisando Tabelas..."
	cTexto += CMPAtuSX5()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os parametros             	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX6) > 0
	GPIncProc(OemToAnsi(STR0030))	//"Analisando Parâmetros..."
	cTexto += CMPAtuSX6()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os gatilhos            	                                                       	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX7) > 0
	GPIncProc(OemToAnsi(STR0031))	//"Analisando Gatilhos..."
	cTexto += CMPAtuSX7()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os relacionamentos        	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX9) > 0
	GPIncProc(OemToAnsi(STR0032))	//"Analisando Relacionamentos..."
	cTexto += CMPAtuSX9()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os folders de cadastro      	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXA) > 0
	GPIncProc(OemToAnsi(STR0033))	//"Analisando Folder de Cadastro..."
	cTexto +=CMPAtuSXA()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as consultas padrao         	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXB) > 0
	GPIncProc(OemToAnsi(STR0034))	//"Analisando Consultas Padrões..."
	cTexto += CMPAtuSXB()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os indices                 	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSiX) > 0
	GPIncProc(OemToAnsi(STR0035))	//"Analisando Índices..."
	cTexto += CMPAtuSIX()
EndIf

If cModulo == "SIGAJURI"
	If FWAliasInDic("NYJ") .And. ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] == '84'} ) > 0 )
		JUPDNUQNYJ()
	EndIf
EndIf

For nCont := 1 To Len(aArqUpd)
	//Essa função (__SetX31Mode) limpa o trace gerado por sucesso e falhas ocorridas na função X31UpdTable
   	//Em clientes com muitas empresas gera o erro log de 'string size overflow' devido ao acumulo dessas mensagens nesse trace
	__SetX31Mode(.F.)

	GPIncProc(OemToAnsi(STR0020)+OemToAnsi(STR0021)+"["+aArqUpd[nCont]+"]")	//"Atualizando estruturas."/"Aguarde..."
	If Select(aArqUpd[nCont])>0
		dbSelecTArea(aArqUpd[nCont])
		dbCloseArea()
	EndIf

	X31UpdTable(aArqUpd[nCont])
	If __GetX31Error()
		cTexto += OemToAnsi(STR0036)+aArqUpd[nCont] +CHR(13)+CHR(10)	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
		cTexto += __GetX31Trace()
	EndIf
Next nCont

If cModulo == "SIGAJURI"
	If ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] $ '101/103'} ) > 0 )
		JUPDNQ9NQY()
	EndIf

	//Ajuste de dados
	If ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] == '103'} ) > 0 )
		JUUPD103()
	EndIf

EndIf

If cModulo == "SIGAPFS"

	If ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] == '68'} ) > 0 )
		cTexto := UPDPFS068()
	EndIf

	If ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] == '89'} ) > 0 )
		cTexto += TWANB7()
	EndIf

EndIf
If cModulo == "SIGAJURI"
	//Ajuste de dados
	If ( aScan( aLista, { |x| x[1] == .T. .AND. x[2] == '132'} ) > 0 )
		cTexto := TSTEQJ()
	EndIf

EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSIX³ Autor ³ Marcelo A. Dente      ³ Data ³ 19/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSIX()
Local aEstrut   := {}
Local lInclui   := .T.
Local nI        := 0
Local nJ        := 0
Local cTexto    := ''
Local cAliasIX  := ''
Local lSIX      := .F.

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lInclui := .T.

	If SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		lInclui := .F.
		If !StrTran( Upper( AllTrim(SIX->CHAVE) ), " ", "" ) == ;
			StrTran( Upper( AllTrim(aSIX[nI][3]) ), " ", "" )
			lSIX := .T.
		EndIf
	EndIf

	RecLock("SIX", lInclui)
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	SIX->(MsUnLock())
	SIX->(dbCommit())

	If !lInclui //Se o índice já existe, precisa ser apagado do banco para ser atualizado
		TcInternal( 60, RetSqlName(aSIX[nI][1]) + "|" + RetSqlName(aSIX[nI][1])+aSIX[nI][2] )
	EndIf

	cAliasIX += RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] +', '

Next nI

cAliasIX := Substr(cAliasIX,1,len(cAliasIX)-2)

If lSIX
	cTexto += OemToAnsi(STR0037)+cAliasIX+CHR(13)+CHR(10)	//"Índices atualizados  : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10) //"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return (cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd(cAlias)

Local cOldAlias	:= Alias()
Local lRet		:= .T.
Local cIndice	:= ''
Local cTopArq	:= ''
Local cQuery	:= ''
Local nOrdem	:= 1
Local cDriver	:= __cRDD

If ( Select(cAlias) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
	If ( cAlias == cOldAlias )
		cOldAlias := ''
	EndIf
EndIf

DbSelectArea('SX2')
DbSetOrder(1)
If ( ! DbSeek(cAlias) )
	If ( ! Empty( cOldAlias ) )
		DbSelectArea(cOldAlias)
	EndIf
	Return(.F.)
EndIf

cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )

If ( cDriver == 'DBFCDX' )
	If ('CTREE' $ RealRdd() )
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	Else
		If ( File( cIndice ) )
			lRet:= MsErase( cIndice )
		Endif
	Endif
ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
	If ( File( cIndice ) )
		lRet := CTDelFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'BTVCDX' )
	If ( File( cIndice ) )
		lRet := BTVDropFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'TOPCONN' )

	cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))

	DbSelectArea('SIX')
	DbSetOrder(1)
	DbSeek( cAlias )

	While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )

		cIndice := cTopArq + AllTrim(Str(nOrdem))

		If ( TCCanOpen( cTopArq, cIndice ) )

			If ( TcSrvType() != 'AS/400' )
				If ( AllTrim( Upper( TcGetDb() ) ) == 'ORACLE' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( Upper( TcGetDb() ) ) == 'POSTGRES' )
					cQuery := 'DROP INDEX ' + cIndice
				Else
					cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
				EndIf
				TcSqlExec( cQuery )
			Else
				lRet:=MsErase( cIndice )
			Endif

		Else
			lRet := .F.
		EndIf

		nOrdem ++
		DbSkip()
	EndDo

	TcRefresh( cTopArq )

Else
	If ( File(cIndice) )
		lRet := ( FErase( cIndice ) == 0 )
	EndIf
EndIf

If (!Empty(cOldAlias))
	DbSelectArea(cOldAlias)
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX1³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX1()

Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''
Local nLenGrp:= Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek( PADR(aSX1[i,1], nLenGrp)+aSX1[i,2] )
			RecLock("SX1",.T.)
		Else
			RecLock("SX1",.F.)
		Endif
		lSX1 := .T.


		For j:=1 To Len(aSX1[i])
			If !Empty(FieldName(FieldPos(aSX1Estr[j])))
				FieldPut(FieldPos(aSX1Estr[j]),aSX1[i,j])
			EndIf
		Next j
		SX1->(MsUnLock())
		SX1->(dbCommit())
		GPIncProc(OemToAnsi(STR0038))	//"Atualizando Perguntas de Relatórios..."
	EndIf
Next i

If lSX1
	cTexto += OemToAnsi(STR0039)+CHR(13)+CHR(10)	//"Incluídas novas perguntas no SX1."
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX2³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX2()

Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	   := .F.
Local cAlias := ''
Local cPath
Local cNome
Local lTabOld:= .F. 	//falg para determinar se uma tabela eh nova ou antiga
Local cModo	 := "E"
Local cModSRA:= "E"
Local cModUn := "E"   	//compartilhamento padrao de uma tabela nova: Unidade de negocio exclusiva
Local cModEmp:= "E"		//compartilhamento padrao de uma tabela nova: Empresa exclusiva

dbSelectArea("SX2")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->(dbSeek("SRA"))
cPath 	:= SX2->X2_PATH
cNome 	:= Substr(SX2->X2_ARQUIVO,4,5)
cModSRA	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	lTabOld := .T.
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			RecLock("SX2",.T.)
			//-- Tabela Nova
			lTabOld := .F.
		Else
			RecLock("SX2",.F.)
			//-- Tabela Antiga
			lTabOld := .T.
		EndIf
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
		EndIf

		For j:=1 To Len(aSX2[i])
			If FieldPos(aSX2Estr[j]) > 0
				If !( ValType(aSX2[i,j]) == "U" )

					If aSX2Estr[j] == "X2_UNICO" .And.; //Atualiza o X2_UNICO se for diferente
						!(StrTran(Upper(AllTrim(SX2->X2_UNICO)), " ", "") == StrTran(Upper(AllTrim(aSX2[i,j])), " ", "" ))

						If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + "_UNQ"  )
							TcInternal( 60, RetSqlName( aSX2[i,1] ) + "|" + RetSqlName( aSX2[i,1] ) + "_UNQ" )
						EndIf
					EndIf

					FieldPut(FieldPos(aSX2Estr[j]),aSX2[i,j])
				EndIf
			EndIf

		Next j

		//-- Compartilhamento padrao para uma tabela nova
		cModUn	:= "E"
		cModEmp	:= "E"

		//-- Para tabelas antigas sem o tipo de compartilhamento especificado
		//-- para unidade de negocio e empresa assume como "E"xclusivo
		//-- senao mantem a configuração especifica
		IF  lTabOld
	    	//-- Verifica a configuracao atual
	    	cModUn	:= IF( Empty( SX2->X2_MODOUN  	), cModUn	, SX2->X2_MODOUN   	)
	        cModEmp	:= IF( Empty( SX2->X2_MODOEMP 	), cModEmp	, SX2->X2_MODOEMP 	)
			//Mantem o compartilhamento antigo da tabela
	        cModo	:= SX2->X2_MODO
   		Else
   			//Assume o compartilhamento de Filial do SRA para tabelas novas
   			cModo	:= cModSRA
   		Endif

		//- Se existir elemento de compartilhamento
		//- Verifica a configuracao informada
	    IF ( Len( aSX2[i] ) >12 ) .And. ( !Empty( aSX2[i,13] ) )
	    	cModUn :=  aSX2[i,13]
	    Endif

	    If ( Len( aSX2[i] ) > 13 )   .And. ( !Empty( aSX2[i,14] ) )
	    	cModemp:=	aSX2[i,14]
	    Endif

	    //-- Se for para alterar o modo de compartilhamento de filial
	    //-- assume o valor do elemento 8, se informado.
	    //-- Caso contrario, assume o compartilhamento exclusivo (SRA) para tabelas novas ou
	    //-- mantem o compartilhamento antigo
	    IF  ( Len( aSX2[i] ) > 7 ) .AND. !Empty(aSX2[i,8])
	    	cModo	:= aSX2[i,8]
	    Endif


		SX2->X2_PATH    := cPath
		SX2->X2_ARQUIVO := aSX2[i,1]+cNome
		SX2->X2_MODO    := cModo
		//-- Se para uma determinada tabela nova ou antiga, possuir o elemento
		//-- que especifica o tipo de compartilhamento, assume o elemento
		//-- caso contrario, assume o compartilhamento padrao tratado anteriormente
		//-- ou seja, tabela sem especificacao sera exclusiva senao sera mantido o
		//-- compartilhamento especifico ja existente
		SX2->X2_MODOUN  := cModUn
		SX2->X2_MODOEMP := cModEmp
		SX2->(MsUnLock())
		SX2->(dbCommit())
		GPIncProc(OemToAnsi(STR0040))	//"Atualizando Dicionário de Arquivos..."
		cAlias += aSX2[i,1]+If(Len(aSX2) > 1, "/", "")
		aAdd(aArqUpd,aSX2[i,1])
		lSX2 := .T.
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar a chave unica do SX2                                     ³
//³ Altere "ALIAS" para o ALIAS do arquivo a ser alterado                                         ³
//³ Altere "X2_CHAVE_NOVA" para a nova chave unica do SX2                                         ³
//³ Altere "X2_CHAVE_ANTIGA" para a chave atual que se quer atualizar                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//lSX3 := CMPSXField("SX2","SR4", "X2_UNICO",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_ANO+R4_MES+R4_TIPOREN",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_MES+R4_TIPOREN")

If lSX2
	cTexto += OemToAnsi(STR0041)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX3³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX3()
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cKey		:= ""
Local nPosSXG   := 0

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		cKey := aSX3[i][3] + Space( 10 - Len(aSX3[i][3]) )
		If !dbSeek(cKey)
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		For j:=1 To Len(aSX3[i])
			If FieldPos(aSX3Estr[j])>0
			    // Verifica se o campo faz parte de um grupo e ajusta tamanho
				If (aSX3Estr[j] = "X3_TAMANHO") .And. !Empty( aSX3[i][nPosSXG] )
					SXG->( dbSetOrder( 1 ) )
					If SXG->( MSSeek( aSX3[i][nPosSXG] ) )
						FieldPut(FieldPos(aSX3Estr[j]),SXG->XG_SIZE)
					EndIf
				Else
					FieldPut(FieldPos(aSX3Estr[j]),aSX3[i,j])
				EndIf
			EndIf
		Next j
		SX3->(MsUnLock())
		SX3->(dbCommit())

		lSX3 := .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		GPIncProc(OemToAnsi(STR0028))	//"Atualizando Dicionário de Dados..."
	EndIf
Next i

If lSX3
	cTexto += OemToAnsi(STR0041)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX5³ Autor ³ Equipe RH             ³ Data ³ 28/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX5()
	Local cTexto := ""

	If lUpdSX5
		cTexto += OemToAnsi(STR0041)+" SX5 "+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
	EndIf
Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX6³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX6()
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local lNovo	 := .F.
//-- Obtem a posicao da coluna de atualizacao na estrutura do array aSX6Est
Local nPosUpd:= Ascan(aSX6Estr,{|x| x == 'lAtualiza'} )
//-- Verifica se a estrutura contem a opcao de atualizacao de parametros
Local lUpdate:= nPosUpd > 0
Local lGrava := .F.

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lNovo	:= !dbSeek(aSX6[i,1]+aSX6[i,2])
		lGrava	:= lNovo
		//-- Se ja existir o parametro verifica a possibilidade de existir a opcao de atualizacao de parametro
		If !lNovo .and. ( Len(aSX6[i] ) >= Len(aSX6Estr) )
			//-- Se existir a coluna de atualizacao no array aSX6Est e se no array de parametros existir
			//-- a instrucao de atualizacao do parametro forca a atualizacao
			IF( nPosUpd > 0 ) .and. Upper( aSX6[i, nPosUpd ] ) ==  '.T.'
				lGrava	:= .T.
			Else
				lGrava	:= .F.
			Endif
		Endif

		IF lGrava

			If lNovo
				lSX6	:= .T.
			Else
				lSX6	:= .F.
			EndIf

			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",lNovo)

			For j:=1 To Len(aSX6[i])
				IF aSX6Estr[j] <> 'lAtualiza'
					If !Empty(FieldName(FieldPos(aSX6Estr[j])))
						FieldPut(FieldPos(aSX6Estr[j]),aSX6[i,j])
					EndIf
				Endif
			Next j
			SX6->(MsUnLock())
			SX6->(dbCommit())
			GPIncProc(OemToAnsi(STR0042))	//"Atualizando Parâmetros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto += OemToAnsi(STR0043)+cAlias+CHR(13)+CHR(10)	//"Incluídos novos parâmetros. Verifique as suas configurações e funcionalidades : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	// "Parametro(s) alterado(s) com sucesso no Dicinário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CMPAtuSX7 ºAutor  ³Erika Kanamori      º Data ³  11/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX7()

Local i       := 0
Local j       := 0
Local lSX7    := .F.
Local cTexto  := ''
Local lNovo   := .F.
Local cEspaco := ''
Local nPosUpd := Ascan(aSX7Estr,{|x| x == "lApaga"} )
Local lApaga  := .F.

ProcRegua(Len(aSX7))
dbSelectArea("SX7")
dbSetOrder(1)

For i:= 1 To Len(aSX7)
	lGravaSX7	:= .T.
	lNovo		:= .F.
	lApaga  := .F.
	cEspaco		:= space(10-(len(aSX7[i,1])))
	If (dbSeek(aSX7[i,1]+cEspaco+aSX7[i,2]))
		If Upper(AllTrim(SX7->X7_CDOMIN)) == Upper(AllTrim(aSX7[i,4])) .And. ;
				Upper(AllTrim(SX7->X7_REGRA)) == Upper(AllTrim(aSX7[i,3])) .And. ;
				Upper(AllTrim(SX7->X7_ALIAS)) == Upper(AllTrim(aSX7[i,7])) .And. ;
				Upper((AllTrim(AllToChar(SX7->X7_ORDEM)))) == Upper(AllTrim(AllToChar(aSX7[i,8]))).And. ;
				Upper(AllTrim(SX7->X7_CHAVE)) == Upper(AllTrim(aSX7[i,9])) .And. ;
				Upper(AllTrim(SX7->X7_CONDIC)) == Upper(AllTrim(aSX7[i,10]))

			lGravaSX7:= .F.
		Endif

		If ( Len(aSX7[i] ) >= Len(aSX7Estr) )
			//-- Se existir a coluna de atualizacao no array aSX9Est e se no array de parametros existir
			//-- a instrucao de exclusão do parametro força a exclusão do registro.
			IF( nPosUpd > 0 ) .and. aSX7[i, nPosUpd ] ==  "__lApaga"
				lApaga    := .T.
				lGravaSX7 := .T.
			Else
				lApaga := .F.
			Endif
		Endif

	Else
		lNovo := .T.
	Endif

	If lGravaSX7
		lSX7:= .T.
		RecLock("SX7",lNovo)
		If !lApaga
			For j:=1 To Len(aSX7[i])
				If FieldPos(aSX7Estr[j])>0
					FieldPut(FieldPos(aSX7Estr[j]),aSX7[i,j])
				EndIf
			Next j
		Else
			SX7->(DbDelete())
		EndIf

		SX7->(MsUnLock())
		SX7->(dbCommit())
	Endif

	IncProc(OemToAnsi(STR0044))	//"Atualizando Dicionário de Dados..."

Next i

If lSX7
	cTexto += OemToAnsi(STR0045)+CHR(13)+CHR(10) //"Gatilhos atualizados com sucesso!"
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
Endif

Return (cTexto)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSXFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±|          ³ cField      - campo a ser atualizado                       ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                     ³±±
±±|          ³ uTestValue  - valor de teste                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet
	EndIf

	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()

		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif
		Endif

		RestArea(aArea)
		lRet := .T.
	Else

		uValueField := (cAlias)->(FieldGet(nFieldPos))

		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0

			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf

		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			(cAlias)->(MsUnlock())

			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf

	// Guarda as informacoes dos campos que foram alterados para exibicao no Log de processamento
	If Type("aSX3Upds") # "U" .And. cAlias == "SX3"
		If aScan( aSX3Upds, {|x| x[1] == cIndexKey}) == 0
			aAdd( aSX3Upds, {cIndexKey} )
		EndIf
	EndIf

	RestArea(aArea)
Return lRet

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLogUpdate³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Grava as atualizacoes ja efetuadas							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLogUpdate													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLogUpdate													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLogUpdate( aList, nOption )

Local lRet 		  := .T.

Local cRdd		    := "DBFCDX"
Local cTexto	    := ""
Local cTxtAlias := "LOGJURUPD"

Local nPos		    := 0
Local nCont		  := 0
Local nBytes	    := 0
Local nTamArq	  := 0

Local aFields	  := {}
Local aAuxList	:= {}

Begin Sequence

	If !( MsFile( cTxtAlias + GetDbExtension() , NIL , cRdd ) )

		AADD(aFields, { "MODULO"	,"C", 8, 0 } )
		AADD(aFields, { "DATADIS"	,"D", 8 , 0 } )
		AADD(aFields, { "ORDEM"		,"C", 4 , 0 } )
		AADD(aFields, { "DESCRI"	,"C", 100 , 0 } )
		AADD(aFields, { "DATAATU"	,"D", 8 , 0 } )

		If !( lRet := MsCreate( cTxtAlias , aFields , cRdd ) )
			Break
		EndIf

	EndIf

	If !( lRet := MsOpenDbf( .T. , cRdd , cTxtAlias , cTxtAlias , .T. , .F. , .F. , .F. ) )
		Break
	EndIf

	If !( lRet := ( Select( cTxtAlias ) > 0 ) )
		Break
	EndIf

	If ( nOption == 1 ) //Grava o Log
		(cTxtAlias)->(dbGoTop())
		If( (cTxtAlias)->(Eof()) )
			For nCont := 1 To Len(aList)
				If ( aList[ nCont, 01 ] )
					RecLock(cTxtAlias,.T.)
						(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
						(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
						(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
						(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
						(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
					(cTxtAlias)->(MsUnLock())
				EndIf
			Next
		Else
	        While (cTxtAlias)->( !Eof() )
				For nCont := 1 To Len(aList)
					If ( aList[ nCont, 01 ] )
						//Se o registro ja existe so muda a data de atualizacao
						If ( Alltrim((cTxtAlias)->(MODULO)) == cModulo .and. AllTrim((cTxtAlias)->(ORDEM)) == aList[ nCont, 02 ] )
							RecLock(cTxtAlias,.F.)
								(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
							(cTxtAlias)->(MsUnLock())
						Else
							RecLock(cTxtAlias,.T.)
								(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
								(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
								(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
								(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
								(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
							(cTxtAlias)->(MsUnLock())
						EndIf
					EndIf
				Next
				(cTxtAlias)->(dbSkip())
			EndDo
		EndIf

	ElseIf ( nOption == 2 )

		While (cTxtAlias)->( !Eof() )
            If ( Alltrim((cTxtAlias)->(MODULO)) == cModulo .and. ;
	            ( nPos := aScan( aList, { |x| x[2] == AllTrim((cTxtAlias)->(ORDEM)) } ) ) > 0 )
            	 aList[ nPos, 05 ] := (cTxtAlias)->(DATAATU)
            EndIf
            (cTxtAlias)->(dbSkip())
		EndDo

	EndIf

	(cTxtAlias)->(dbCloseArea())

End Sequence

Return (lRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadCtry ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a variavel cPais									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadCtry													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLoadCtry													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadCtry( cPais )

dbSelectArea("SM0")
dbGoTop()

RpcSetType(3) //3=Nao consome licenca de uso
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

cPais := cPaisLoc

RpcClearEnv()
OpenSm0Excl()

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSXB³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSXB()

Local i         := 0
Local j         := 0
Local lSXB      := .F.
Local cTexto 	  := ''
Local cAlias 	  := "SXB"
Local cPergSxb  := Space(06)


dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		cPergSxb := aSXB[i,1] + Space(Len(XB_ALIAS) - Len(aSXB[i,1]))

		If !dbSeek(cPergSxb+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.T.)
	  Else
	   	RecLock("SXB",.F.)
		Endif

		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aSXBEstr[j])))
				FieldPut(FieldPos(aSXBEstr[j]),aSXB[i,j])
			EndIf
		Next j
		SXB->(dbCommit())
		SXB->(MsUnLock())
		IncProc(OemToAnsi(STR0034))//"Atualizando Consultas Padroes..."
		lSXB := .T.
	EndIf
Next i

If lSXB
	cTexto += OemToAnsi(STR0028)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX9³ Autor ³ Equipe RH             ³ Data ³ 24/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX9()

Local i       := 0
Local j       := 0
Local lSX9	  := .F.
Local cAlias  := ''
Local cTexto  := ''
Local nPosUpd := Ascan(aSX9Estr,{|x| x == "lApaga"} )
Local lApaga  := .F.

dbSelectArea("SX9")
dbSetOrder(2)

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i][2])
		If !dbSeek(aSX9[i,3]+aSX9[i,1])
			If !(aSX9[i,1]$cAlias)
				cAlias += aSX9[i,1]+" / "
			EndIf
			lSX9	:= .T.
			RecLock("SX9",.T.)
		Else
			RecLock("SX9",.F.)

			If ( Len(aSX9[i] ) >= Len(aSX9Estr) )
				//-- Se existir a coluna de atualizacao no array aSX9Est e se no array de parametros existir
				//-- a instrucao de exclusão do parametro força a exclusão do registro.
				IF( nPosUpd > 0 ) .and. aSX9[i, nPosUpd ] ==  "__lApaga"
					lApaga	:= .T.
				Else
					lApaga	:= .F.
				Endif
			Endif
		EndIf

		If !lApaga
			For j:=1 To Len(aSX9[i])
				If !Empty(FieldName(FieldPos(aSX9Estr[j])))
					FieldPut(FieldPos(aSX9Estr[j]),aSX9[i,j])
				EndIf
			Next j
		Else
			SX9->(DbDelete())
		EndIf

		SX9->(MsUnLock())
		SX9->(dbCommit())
		GPIncProc(OemToAnsi(STR0012))	//"Atualização de Dicionários para Módulos do Jurídico!"

	EndIf
Next i

If lSX9
	cTexto += OemToAnsi(STR0025)+ " " + cAlias + " " +CHR(13)+CHR(10)	//"Actualizado
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSXA ³ Autor ³Equipe RH              ³ Data ³ 30/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function CMPAtuSXA()

Local i      := 0
Local j      := 0
Local cAlias := ""
Local cTexto := ''

lSXA := .F.

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			lSXA := .T.
			If !(aSXA[i,2]$cAlias)
				cAlias += aSXA[i,1]+"/"
			EndIf
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])
				If !Empty(FieldName(FieldPos(aSXAEstr[j])))
					FieldPut(FieldPos(aSXAEstr[j]),aSXA[i,j])
				EndIf
			Next j

			SXA->(dbCommit())
			SXA->(MsUnLock())
			IncProc(OemToAnsi(STR0027))//"Atualizando..."

		EndIf
	EndIf
Next i

If lSXA
	cTexto += OemToAnsi(STR0028)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
Else
	cTexto += OemToAnsi(STR0046)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
EndIf

Return(cTexto)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDDADOS ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdDados()
Local aArea     := GetArea()

Local cAlias	:= ""
Local cField	:= ""
Local cCpoDel
Local cRecno
Local cDel
Local cWhere
Local cUpdate

Local nX
Local nTot
Local nCont
Local nMinRec
Local nMaxRec
Local nFieldPos

Local uNewValue

Alert( "Iniciando o Update" )

For nX := 1 To Len(aUpdDados)

	cAlias 		:= aUpdDados[nX, 1]
	cField		:= aUpdDados[nX, 2]
	uNewValue	:= aUpdDados[nX, 3]

	If Empty(cAlias)
	   Loop
	Endif

	#IFDEF TOP
		cCpoDel     := If( TcSrvType() == "AS/400", "@DELETED@", "D_E_L_E_T_" )

		If TcSrvType() == "AS/400"
			cRecno       :=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
		Else
    		cRecno       := "R_E_C_N_O_"
		EndIf

		cDel    := "" + cCpoDel + " = ' '"

		cWhere  :=  " WHERE " + cDel
		MsMinMaxRec( cAlias , @nMinRec , @nMaxRec,,cWhere  )

		If nMaxrec == nMinRec .AND. nMaxRec # 0
			nTot	:= ( nMaxrec - nMinRec ) + 1
		Else
			nTot	:= ( nMaxrec - nMinRec )
		Endif

		If nTot # 0
			// controle de transacao para processar de 1024 em 1024 registros
		    nTot  := Ceiling(nTot / 1024) //Arredonda para cima em caso de numero quebrado
		    If nTot < 1
		    	nTot := 1
		    Else
		    	If (Int(nTot) - nTot) > 0
		    		nTot ++
		    	EndIf
		    EndIf

    		nCont := nMinRec + 1024

    		If ValType( uNewValue ) == "N"
    			uNewValue := Str( uNewValeu )
    		ElseIf ValType( uNewValue ) == "D"
    			uNewValue := DtoS( uNewValeu )
    		EndIf

    		For nx = 1 to nTot
       			cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
       			cUpdate += "Set " + cField + "=" +  uNewValue + CRLF
       			cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nCont)) +CRLF
       			TcSqlExec ( cUpdate )

       			nMinRec := nCont
       			nCont  := nMinRec + 1024
    		Next nx
		Endif

	#ELSE

		dbSelectArea(cAlias)
		(cAlias)->( dbGoTop() )
		While (cAlias)->(!eof())

			// verificar se o campo existe no alias
			nFieldPos := (cAlias)->(FieldPos(cField))

			If nFieldPos == 0
				Exit
			EndIf

			// se o teste nao existe altera o valor
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			(cAlias)->( dbskip() )

		EndDo
	#ENDIF
Next nX
RestArea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³updCamposT ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³  nOrder     - indice						                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function updCamposT(cAlias, nOrder)
Local lRet        := .F.
Local cWhere 	  := ""
Local cDel        := ""
Local nMinRec     := 0
Local nMaxRec     := 0
Local nTot        := 0
Local nX		  := 0
Local cUpdate     := ""
Local nCont       := 0
Local cRecno 	  := ""
Local lExInAs400  := ExeInAs400()
Local cCampo	  := If(cAlias == "SRL", "RL_ORIGEM", If(cAlias == "SR4", "R4_ORIGEM", "RCS_ORIGEM"))

Local cCpoDel     := If( TcSrvType() == "AS/400", "@DELETED@", "D_E_L_E_T_" )

If TcSrvType() == "AS/400"
	cRecno       :=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
Else
    cRecno       := "R_E_C_N_O_"
EndIf

cDel    := "" + cCpoDel + " = ' '"

cWhere  :=  " WHERE " + cDel
MsMinMaxRec( cAlias , @nMinRec , @nMaxRec,,cWhere  )

 If nMaxrec == nMinRec .AND. nMaxRec # 0
	nTot	:= ( nMaxrec - nMinRec ) + 1
Else
	nTot	:= ( nMaxrec - nMinRec )
Endif

If nTot # 0
   If nTot < 1024
     cUpdate := "Update " + RetSqlName(cAlias) +CRLF
     cUpdate += "Set " + cCampo + "='1'" +CRLF
     cUpdate += "Where " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec)) +CRLF
     TcSqlExec ( cUpdate )
	Else
    	nTot  := Ceiling(nTot / 1024) //Arredonda para cima em caso de numero quebrado
	    nCont := nMinRec + 1024

	    For nx = 1 to nTot
	       cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
		   cUpdate += "Set " + cCampo + "='1'"  +CRLF
	       cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nCont)) +CRLF
	       TcSqlExec ( cUpdate )

	       nMinRec := nCont
	       nCont  := nMinRec + 1024
	    Next nx

	    If nCont <= nMaxRec

	       cUpdate := " UPDATE " + RetSqlName(cAlias) +CRLF
	       cUpdate += "Set " + cCampo + "='1'" +CRLF
	       cUpdate += " WHERE  " + cRecno + ">=" + allTrim(str(nCont)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec)) +CRLF
	       TcSqlExec ( cUpdate )
	    Endif
	EndIf
Endif

Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDCAMPOS  ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdCampos(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))
(cAlias)->( dbGoTop() )

dbSelectArea("SX3")
dbSetOrder (2)

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

While(cAlias)->(!eof())

	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()

		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif
		Endif

		RestArea(aArea)
		lRet := .T.
	Else

		uValueField := (cAlias)->(FieldGet(nFieldPos))

		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )

		If nPosFIELD >0

		// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf

		// se o teste existe, testa e altera o valor
		If ( uTestValue == uValueField  .And. !( (cAlias) == "SRS" ))
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
			lRet := .T.
		EndIf
	EndIf

	(cAlias)->( dbskip() )

	EndDo

RestArea(aArea)

Return lRet

Static Function WriteLog(cPath, cArquivo, cTexto)
Local nHandle		:= 0
Local lDirExist		:= .F.
Local lDirOk		:= .F.
Local lRet			:= .F.

	If !( lDirExist := lIsSRVDir( cPath ) )
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	//³Foi utilizado o parametro 1 no MakeDir para criar diretorio "fora" do servidor, pois esta se passando todo ³
	   	//³o caminho do path e nao a partir dele. Com esta funcionalidade sempre sera criado no server mesmo que C:\  ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lDirOk := ( MakeDir( cPath ,1) == 0 )
	EndIf

	If lDirExist .OR. lDirOk
		If File( cPath + cArquivo,1 )
			nHandle := fOpen(cPath+cArquivo, FO_READWRITE + FO_SHARED, 1)
			If nHandle <= 0
				nHandle := fCreate(cPath+cArquivo)
			EndIf
		Else
			// criar arquivo texto vazio a partir do root path no servidor
			nHandle := fCreate(cPath+cArquivo)
		EndIf

		If nHandle <= 0
			conout(STR0050 + Str(fError())) //"Erro ao criar arquivo LogCompatibilizador.txt - fError "
		Else   // escreve a hora atual do servidor em string no arquivo
			fSeek(nHandle, 0, FS_END)
			fWrite(nHandle, cTexto+CRLF)
			fClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³JUPDNUQNYJ ³ Autor ³ Jorge Martins         ³ Data ³ 30/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Importa dados da tabela de instancia que guardava dados      ³±±
±±|          ³de unidades para a tabela de unidades.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function JUPDNUQNYJ()
Local lErro     := .F.
Local cQuery    := ""
Local cTipoAj   := ""
Local cCajurAtu := ""
Local cUnid     := ""
Local nI        := 0
Local aCods     := {}
Local aArea     := GetArea()
Local aAreaNUQ  := NUQ->( GetArea() )
Local aAreaNYJ  := NYJ->( GetArea() )
Local cAliasQry
Local lAtualiza := .F.

	cQuery := " SELECT NYB_COD CODIGO " + CRLF
	cQuery +=   " FROM " + RetSqlName('NYB') + " NYB " + CRLF
	cQuery +=     " WHERE " + CRLF
	cQuery +=         " ( NYB.NYB_COD = '008' OR NYB.NYB_CORIG = '008' ) " + CRLF
	cQuery +=       " AND NYB.NYB_FILIAL = '" + xFilial('NYB') + "' " + CRLF
	cQuery +=       " AND NYB.D_E_L_E_T_ = ' ' " + CRLF

	cQuery := ChangeQuery(cQuery)
	cAliasQry	:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	(cAliasQry)->( dbGoTop() )

	If !(cAliasQry)->( EOF())
		lAtualiza := .T.
		While !(cAliasQry)->( EOF())
			If nI == 0
				cTipoAj := "'"+(cAliasQry)->CODIGO+"'"
				nI := 1
			Else
				cTipoAj += ",'"+(cAliasQry)->CODIGO+"'"
			EndIf
			aAdd(aCods,(cAliasQry)->CODIGO)
			(cAliasQry)->( dbSkip() )
		End
	EndIf

	(cAliasQry)->( dbCloseArea())

	If lAtualiza //Valida se existem dados na NYB, para avaliar se a correção deve ou não ser feita.

		cQuery := " SELECT NUQ.R_E_C_N_O_ NUQRECNO " + CRLF
		cQuery +=   " FROM " + RetSqlName('NUQ') + " NUQ " + CRLF
		cQuery +=     " INNER JOIN " + RetSqlName('NSZ') + " NSZ ON " + CRLF
		cQuery +=           " (NUQ.NUQ_CAJURI = NSZ.NSZ_COD " + CRLF
		cQuery +=        " AND NSZ.D_E_L_E_T_ = ' ' " + CRLF
		cQuery +=        " AND NSZ.NSZ_TIPOAS IN (" + cTipoAj + ") " + CRLF
		cQuery +=        " AND NSZ.NSZ_FILIAL = '" + xFilial('NSZ') + "') " + CRLF
		cQuery +=    " WHERE NUQ.NUQ_FILIAL = '" + xFilial('NUQ') + "' " + CRLF
		cQuery +=      " AND NUQ.D_E_L_E_T_ = ' ' " + CRLF
		cQuery +=          " ORDER BY NUQ.NUQ_CAJURI " + CRLF

		BEGIN TRANSACTION

			cQuery := ChangeQuery(cQuery)
			cAliasQry	:= GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
			(cAliasQry)->( dbGoTop() )

			If !(cAliasQry)->( EOF())
				While !(cAliasQry)->( EOF())
					NUQ->(dbGoTo((cAliasQry)->NUQRECNO))
					If cCajurAtu == NUQ->NUQ_CAJURI
						cUnid := '2'
					Else
						cCajurAtu := NUQ->NUQ_CAJURI
						cUnid := '1'
					EndIf

					RecLock( 'NYJ', .T. )
						NYJ->NYJ_FILIAL := xFilial('NYJ')
						NYJ->NYJ_COD    := GetSXENUM( 'NYJ', 'NYJ_COD' )
						NYJ->NYJ_UNIDAD := cUnid
						NYJ->NYJ_CAJURI := NUQ->NUQ_CAJURI
						NYJ->NYJ_ALVARA := NUQ->NUQ_ALVARA
						NYJ->NYJ_BAIRRO := NUQ->NUQ_BAIRRO
						NYJ->NYJ_CCLIEN := NUQ->NUQ_CCLIEN
						NYJ->NYJ_LCLIEN := NUQ->NUQ_LCLIEN
						NYJ->NYJ_CEP    := NUQ->NUQ_CEP
						NYJ->NYJ_CMUNIC := NUQ->NUQ_CMUNIC
						NYJ->NYJ_CNAE   := NUQ->NUQ_CNAE
						NYJ->NYJ_COMPLE := NUQ->NUQ_COMPLE
						NYJ->NYJ_CTPSOC := NUQ->NUQ_CTPSOC
						NYJ->NYJ_DENOM  := NUQ->NUQ_DENOM
						NYJ->NYJ_DTCONS := NUQ->NUQ_DTCONS
						NYJ->NYJ_ESTADO := NUQ->NUQ_ESTADO
						NYJ->NYJ_INSEST := NUQ->NUQ_INSEST
						NYJ->NYJ_INSMUN := NUQ->NUQ_INSMUN
						NYJ->NYJ_LOGNUM := NUQ->NUQ_LOGNUM
						NYJ->NYJ_LOGRAD := NUQ->NUQ_LOGRAD
						NYJ->NYJ_NIRE   := NUQ->NUQ_NIRE
						NYJ->NYJ_NOMEFT := NUQ->NUQ_NOMEFT
					MsUnlock()

					If __lSX8
						ConfirmSX8()
					Else
						RollBackSX8()
						lErro := .T.
						DisarmTransaction()
						Exit
					EndIf

					If !lErro
						RecLock('NUQ', .F.)
							dbDelete()
						MsUnlock()
					EndIf
					(cAliasQry)->( dbSkip() )
				End
			EndIf

			(cAliasQry)->( dbCloseArea())

			If Len(aCods) > 0 .And. !lErro

				For nI := 1 to Len(aCods)
					If NYC->(dbSeek(xFilial('NYC') + aCods[nI] + 'NUQ'))
					  RecLock('NYC', .F.)
					  	dbDelete()
					  MsUnlock()
					EndIf

					If !(NYC->(dbSeek(xFilial('NYC') + aCods[nI] + 'NYJ')))
						RecLock('NYC', .T.)
							NYC->NYC_FILIAL := xFilial('NYC')
							NYC->NYC_CTPASJ := aCods[nI]
							NYC->NYC_TABELA := 'NYJ'
							NYC->NYC_DTABEL := AllTrim( INFOSX2( 'NYJ', 'X2_NOME' ) )
						MsUnlock()
					EndIf

				Next
			EndIf

			If !lErro

				cQuery := " SELECT NUZ.R_E_C_N_O_ NUZRECNO " + CRLF
				cQuery +=   " FROM " + RetSqlName('NUZ') + " NUZ " + CRLF
				cQuery +=     " WHERE NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "' " + CRLF
				cQuery +=   " AND NUZ.D_E_L_E_T_ = '" + xFilial('NUZ') + "' " + CRLF
				cQuery +=   " AND NUZ.NUZ_CTAJUR IN (" + cTipoAj + ") " + CRLF
				cQuery +=   " AND SUBSTRING(NUZ.NUZ_CAMPO,1,3) = 'NUQ' " + CRLF

				cQuery := ChangeQuery(cQuery)
				cAliasQry	:= GetNextAlias()
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
				(cAliasQry)->( dbGoTop() )

				If !(cAliasQry)->( EOF())
					While !(cAliasQry)->( EOF())
						NUZ->(dbGoTo((cAliasQry)->NUZRECNO))
						RecLock('NUZ', .F.)
							dbDelete()
						MsUnlock()
						(cAliasQry)->( dbSkip() )
					End
				EndIf

				(cAliasQry)->( dbCloseArea())

				cQuery := " SELECT NYD.R_E_C_N_O_ NYDRECNO " + CRLF
				cQuery +=   " FROM " + RetSqlName('NYD') + " NYD " + CRLF
				cQuery +=     " WHERE NYD.NYD_FILIAL = '" + xFilial('NYD') + "' " + CRLF
				cQuery +=   " AND NYD.D_E_L_E_T_ = '" + xFilial('NYD') + "' " + CRLF
				cQuery +=   " AND NYD.NYD_CTPASJ IN (" + cTipoAj + ") " + CRLF
				cQuery +=   " AND SUBSTRING(NYD.NYD_CAMPO,1,3) = 'NUQ' " + CRLF

				cQuery := ChangeQuery(cQuery)
				cAliasQry	:= GetNextAlias()
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
				(cAliasQry)->( dbGoTop() )

				If !(cAliasQry)->( EOF())
					While !(cAliasQry)->( EOF())
						NYD->(dbGoTo((cAliasQry)->NYDRECNO))
						RecLock('NYD', .F.)
							dbDelete()
						MsUnlock()
						(cAliasQry)->( dbSkip() )
					End
				EndIf

				(cAliasQry)->( dbCloseArea())

				lErro := JurLoadAsJ()

			EndIf

		END TRANSACTION

	Endif

RestArea(aAreaNYJ)
RestArea(aAreaNUQ)
RestArea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³JUPDNQ9NQY ³ Autor ³ Jorge Martins         ³ Data ³ 12/12/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava conteúdo dos novos campos criados                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function JUPDNQ9NQY()
Local cQuery    := ""
Local cRelat    := ""
Local aCampos   := {}
Local aArea     := GetArea()
Local aAreaNQ9  := NQ9->( GetArea() )
Local aAreaNQY  := NQY->( GetArea() )
Local nI        := 0
Local lRet      := .F.
Local cAliasQry

	If ChkFile('NQ9') .And. ChkFile('NQY')
		lRet := NQ9->(FieldPos('NQ9_CCAMPO')) > 0 .And. NQY->(FieldPos('NQY_CFGJUR')) > 0
	EndIf

	cRelat := Alltrim(JurGetDados("NQR", 2, xFilial("NQR")+ 'JUR095', "NQR_COD")) //Relatorio de Assuntos Jurídicos
	If !Empty(cRelat) .and. lRet

		cQuery := "SELECT NQY.R_E_C_N_O_ NQYRECNO FROM "+ RetSqlName("NQY")+" NQY"
		cQuery += " WHERE NQY.NQY_FILIAL = '"+xFilial("NQY")+"'"
		cQuery += " AND NQY.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery(cQuery)
		cAliasQry	:= GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
		(cAliasQry)->( dbGoTop() )

		If !(cAliasQry)->( EOF())
			While !(cAliasQry)->( EOF())
				NQY->(dbGoTo((cAliasQry)->NQYRECNO))
				RecLock('NQY', .F.)
					If NQY->NQY_CRPT == cRelat
						NQY->NQY_CFGJUR := "1"
					Else
						NQY->NQY_CFGJUR := "2"
					EndIf
					NQY->(MsUnlock())
				(cAliasQry)->( dbSkip() )
			End
		EndIf

		(cAliasQry)->( dbCloseArea())

		cQuery := "SELECT NQ9.R_E_C_N_O_ NQ9RECNO FROM "+ RetSqlName("NQ9")+" NQ9"
		cQuery += " WHERE NQ9.NQ9_FILIAL = '"+xFilial("NQ9")+"'"
		cQuery += " AND NQ9.D_E_L_E_T_ = ' '"
		cQuery += " AND NQ9.NQ9_CODRPT = '"+cRelat+"'"

		cQuery := ChangeQuery(cQuery)
		cAliasQry	:= GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
		(cAliasQry)->( dbGoTop() )

		If !(cAliasQry)->( EOF())

			MsgAlert(STR0055) //Serão excluidos os parâmetros do relatório de assuntos jurídicos para que sejam gerados os novos parâmetros.

			While !(cAliasQry)->( EOF())
				NQ9->(dbGoTo((cAliasQry)->NQ9RECNO))
				RecLock('NQ9', .F.)
					dbDelete()
					NQ9->(MsUnlock())
				(cAliasQry)->( dbSkip() )
			End
		EndIf

		(cAliasQry)->( dbCloseArea())

		//Relatorio de Assuntos Jurídicos
		aAdd( aCampos, { "Cliente"                          , "00001", cRelat, "NSZ_CCLIEN" } )
		aAdd( aCampos, { "Loja"                             , "00002", cRelat, "NSZ_LCLIEN" } )
		aAdd( aCampos, { "Caso"                             , "00003", cRelat, "NSZ_NUMCAS" } )
		aAdd( aCampos, { "Grupo"                            , "00004", cRelat, "NSZ_DGRCLI" } )
		aAdd( aCampos, { "Escritorio"                       , "00005", cRelat, "NSZ_DESCRI" } )
		aAdd( aCampos, { "Centro de Custo"                  , "00006", cRelat, "NSZ_DCCUST" } )
		aAdd( aCampos, { "Polo Ativo"                       , "00007", cRelat, "" } )
		aAdd( aCampos, { "Polo Passivo"                     , "00008", cRelat, "" } )
		aAdd( aCampos, { "Terceiro Interessado"             , "00009", cRelat, ""           } )
		aAdd( aCampos, { "Area"                             , "00010", cRelat, "NSZ_DAREAJ" } )
		aAdd( aCampos, { "Subárea"                          , "00011", cRelat, "NSZ_DSUBAR" } )
		aAdd( aCampos, { "Coordenador"                      , "00012", cRelat, "NSZ_DPART1" } )
		aAdd( aCampos, { "Advogado"                         , "00013", cRelat, "NSZ_DPART2" } )
		aAdd( aCampos, { "Estagiario"                       , "00014", cRelat, "NSZ_DPART3" } )
		aAdd( aCampos, { "Num. Processo"                    , "00015", cRelat, "NUQ_NUMPRO" } )
		aAdd( aCampos, { "Situacao"                         , "00016", cRelat, "NSZ_SITUAC" } )
		aAdd( aCampos, { "Instancia"                        , "00017", cRelat, "NUQ_INSTAN" } )
		aAdd( aCampos, { "Proc Origem"                      , "00018", cRelat, "NSZ_CPRORI" } )
		aAdd( aCampos, { "Data de Entrada"                  , "00019", cRelat, "NSZ_DTENTR" } )
		aAdd( aCampos, { "Data Distribuicao"                , "00020", cRelat, "NUQ_DTDIST" } )
		aAdd( aCampos, { "Comarca"                          , "00021", cRelat, "NUQ_DCOMAR" } )
		aAdd( aCampos, { "Natureza"                         , "00022", cRelat, "NUQ_DNATUR" } )
		aAdd( aCampos, { "2º Nivel"                         , "00023", cRelat, "NUQ_DLOC2N" } )
		aAdd( aCampos, { "Rito"                             , "00024", cRelat, "NSZ_DRITO"  } )
		aAdd( aCampos, { "3º Nivel"                         , "00025", cRelat, "NUQ_DLOC3N" } )
		aAdd( aCampos, { "Tipo Acao"                        , "00026", cRelat, "NUQ_DTIPAC" } )
		aAdd( aCampos, { "Objeto"                           , "00027", cRelat, "NSZ_DOBJET" } )
		aAdd( aCampos, { "Assunto"                          , "00028", cRelat, "NSZ_TIPOAS" } )
		aAdd( aCampos, { "Tombo"                            , "00029", cRelat, "NSZ_TOMBO " } )
		aAdd( aCampos, { "Data Inclusao"                    , "00030", cRelat, "NSZ_DTINCL" } )
		aAdd( aCampos, { "Usuario Inclusao"                 , "00031", cRelat, "NSZ_USUINC" } )
		aAdd( aCampos, { "List Consorcio Principal"         , "00032", cRelat, "" } )
		aAdd( aCampos, { "Caso Lits Consorcio"              , "00033", cRelat, "" } )
		aAdd( aCampos, { "Detalhe Objeto"                   , "00034", cRelat, "NSZ_DETALH" } )
		aAdd( aCampos, { "Prognostico"                      , "00035", cRelat, "NSZ_DPROGN" } )
		aAdd( aCampos, { "Inestimavel"                      , "00036", cRelat, "NSZ_VLINES" } )
		aAdd( aCampos, { "Data Causa"                       , "00037", cRelat, "NSZ_DTCAUS" } )
		aAdd( aCampos, { "Data Envolvido"                   , "00038", cRelat, "NSZ_DTENVO" } )
		aAdd( aCampos, { "Moeda Causa"                      , "00039", cRelat, "NSZ_DMOCAU" } )
		aAdd( aCampos, { "Moeda Envolvido"                  , "00040", cRelat, "NSZ_DMOENV" } )
		aAdd( aCampos, { "Valor da Causa"                   , "00041", cRelat, "NSZ_VLCAUS" } )
		aAdd( aCampos, { "Valor Envolvido"                  , "00042", cRelat, "NSZ_VLENVO" } )
		aAdd( aCampos, { "Justificativa do Valor Envolvido" , "00043", cRelat, "NSZ_JUSTIF" } )
		aAdd( aCampos, { "Data Valor Historico"             , "00044", cRelat, "NSZ_DTHIST" } )
		aAdd( aCampos, { "Moeda Valor Historico"            , "00045", cRelat, "NSZ_DMOHIS" } )
		aAdd( aCampos, { "Valor Historico"                  , "00046", cRelat, "NSZ_VLHIST" } )
		aAdd( aCampos, { "Data de Encerramento"             , "00047", cRelat, "NSZ_DTENCE" } )
		aAdd( aCampos, { "Percentual de Encerramento"       , "00048", cRelat, "NSZ_PERENC" } )
		aAdd( aCampos, { "Cancelado"                        , "00049", cRelat, "NSZ_CANCEL" } )
		aAdd( aCampos, { "Usuario Encerramento"             , "00050", cRelat, "NSZ_USUENC" } )
		aAdd( aCampos, { "Moeda Encerramento"               , "00051", cRelat, "NSZ_DMOFIN" } )
		aAdd( aCampos, { "Previsao Termino"                 , "00052", cRelat, "NSZ_PRETER" } )
		aAdd( aCampos, { "Valor Final"                      , "00053", cRelat, "NSZ_VLFINA" } )
		aAdd( aCampos, { "Estimativa de Termino"            , "00054", cRelat, "NSZ_ESTTER" } )
		aAdd( aCampos, { "Motivo Encerramento"              , "00055", cRelat, "NSZ_DMOENC" } )
		aAdd( aCampos, { "Contagem de Meses"                , "00056", cRelat, "" } )
		aAdd( aCampos, { "Detalhamento Encerramento"        , "00057", cRelat, "NSZ_DETENC" } )
		aAdd( aCampos, { "Pedidos "                         , "00058", cRelat, "" } )
		aAdd( aCampos, { "Pedido Prognostico"               , "00059", cRelat, "NSY_DPROG"  } )
		aAdd( aCampos, { "Pedido Decisao"                   , "00060", cRelat, "NSY_DDECPE" } )
		aAdd( aCampos, { "Pedido Envolvido"                 , "00061", cRelat, "NSY_DENVOL" } )
		aAdd( aCampos, { "Pedido Contingencia"              , "00062", cRelat, "" } )
		aAdd( aCampos, { "Pedido Instancia"                 , "00063", cRelat, "" } )
		aAdd( aCampos, { "Pedido 2ª  Instancia"             , "00064", cRelat, "" } )
		aAdd( aCampos, { "Pedido Tribunal Superior"         , "00065", cRelat, "" } )
		aAdd( aCampos, { "Pedido Data"                      , "00066", cRelat, "NSY_PEDATA" } )
		aAdd( aCampos, { "Pedido Moeda"                     , "00067", cRelat, "NSY_DMOPED" } )
		aAdd( aCampos, { "Pedido Valor"                     , "00068", cRelat, "NSY_PEVLR"  } )
		aAdd( aCampos, { "Pedido Somar"                     , "00069", cRelat, "NSY_PESOMA" } )
		aAdd( aCampos, { "Pedido Inestimar"                 , "00070", cRelat, "NSY_PEINVL" } )
		aAdd( aCampos, { "Garantia Tipo"                    , "00071", cRelat, "NT2_DTPGAR" } )
		aAdd( aCampos, { "Garantia Data"                    , "00072", cRelat, "NT2_DATA"   } )
		aAdd( aCampos, { "Garantia Moeda"                   , "00073", cRelat, "NT2_DMOEDA" } )
		aAdd( aCampos, { "Garantia Valor"                   , "00074", cRelat, "NT2_VALOR " } )
		aAdd( aCampos, { "Garantia Valor Atual"             , "00075", cRelat, "NT2_VLRATU" } )
		aAdd( aCampos, { "Despesa Tipo"                     , "00076", cRelat, "NT3_DTPDES" } )
		aAdd( aCampos, { "Despesa Data"                     , "00077", cRelat, "NT3_DATA"   } )
		aAdd( aCampos, { "Despesa Moeda"                    , "00078", cRelat, "NT3_DMOEDA" } )
		aAdd( aCampos, { "Despesa Valor"                    , "00079", cRelat, "NT3_VALOR"  } )
		aAdd( aCampos, { "Despesa Valor Atual"              , "00080", cRelat, "NT3_VALOR"  } )
		aAdd( aCampos, { "Andamento Data"                   , "00081", cRelat, "NT4_DTANDA" } )
		aAdd( aCampos, { "Andamento Ato"                    , "00082", cRelat, "NT4_DATO"   } )
		aAdd( aCampos, { "Andamento"                        , "00083", cRelat, "NT4_COD"    } )
		aAdd( aCampos, { "Andamento Fase"                   , "00084", cRelat, "NT4_DFASE"  } )
		aAdd( aCampos, { "Valor da Causa Atualizado"        , "00085", cRelat, "NSZ_VACAUS" } )
		aAdd( aCampos, { "Valor da Envol Atualizado"        , "00086", cRelat, "NSZ_VAENVO" } )
		aAdd( aCampos, { "Forma de Correção"                , "00087", cRelat, "NSZ_DFCORR" } )
		aAdd( aCampos, { "Tipo de Envolvimento"             , "00088", cRelat, "NT9_TIPOEN" } )
		aAdd( aCampos, { "Aditivo"                          , "00089", cRelat, "NXY_ADITIV" } )
		aAdd( aCampos, { "Data Assinatura"                  , "00090", cRelat, "NXY_DTASSI" } )
		aAdd( aCampos, { "Objeto"                           , "00091", cRelat, "NXY_OBJETO" } )
		aAdd( aCampos, { "Tipo"                             , "00092", cRelat, "NXY_DTIPO"  } )
		aAdd( aCampos, { "Número Contrato"                  , "00093", cRelat, "NXY_NUMCON" } )
		aAdd( aCampos, { "Data Acordo"                      , "00094", cRelat, "NYP_DATA"   } )
		aAdd( aCampos, { "Moeda"                            , "00095", cRelat, "NYP_DMOEDA" } )
		aAdd( aCampos, { "Valor"                            , "00096", cRelat, "NYP_VALOR"  } )
		aAdd( aCampos, { "Cond. Pagamento"                  , "00097", cRelat, "NYP_CONDPG" } )
		aAdd( aCampos, { "Data Limite"                      , "00098", cRelat, "NYP_DATALI" } )
		aAdd( aCampos, { "Tipo Acordo"                      , "00099", cRelat, "NYP_TIPO"   } )
		aAdd( aCampos, { "Realizado?"                       , "00100", cRelat, "NYP_REALIZ" } )
		aAdd( aCampos, { "Observação"                       , "00101", cRelat, "NYP_OBSERV" } )
		aAdd( aCampos, { "Descrição"                        , "00102", cRelat, "NSY_DESC"   } )
		aAdd( aCampos, { "F. Correção"                      , "00103", cRelat, "NSY_DCOMON" } )
		aAdd( aCampos, { "Data Juros"                       , "00104", cRelat, "NSY_DTJURO" } )
		aAdd( aCampos, { "Data Multa"                       , "00105", cRelat, "NSY_DTMULT" } )
		aAdd( aCampos, { "% Multa"                          , "00106", cRelat, "NSY_PERMUL" } )
		aAdd( aCampos, { "Correção"                         , "00107", cRelat, "NSY_CCORPE" } )
		aAdd( aCampos, { "Juros"                            , "00108", cRelat, "NSY_CJURPE" } )
		aAdd( aCampos, { "Multa Atual"                      , "00109", cRelat, "NSY_MULATU" } )
		aAdd( aCampos, { "Valor Atual"                      , "00110", cRelat, "NSY_PEVLRA" } )
		aAdd( aCampos, { "F. Correção"                      , "00111", cRelat, "NSY_DFCMUL" } )
		aAdd( aCampos, { "Data Multa"                       , "00112", cRelat, "NSY_DTAMUL" } )
		aAdd( aCampos, { "Data Incidente"                   , "00113", cRelat, "NSY_DTINCM" } )
		aAdd( aCampos, { "Valor"                            , "00114", cRelat, "NSY_VLRMUL" } )
		aAdd( aCampos, { "Correção"                         , "00115", cRelat, "NSY_CCORMP" } )
		aAdd( aCampos, { "Juros"                            , "00116", cRelat, "NSY_CJURMP" } )
		aAdd( aCampos, { "Valor Atual"                      , "00117", cRelat, "NSY_MUATUA" } )
		aAdd( aCampos, { "F. Correção"                      , "00118", cRelat, "NSY_DFCJUR" } )
		aAdd( aCampos, { "Data Juros"                       , "00119", cRelat, "NSY_DTJURJ" } )
		aAdd( aCampos, { "Data Incidente"                   , "00120", cRelat, "NSY_DTINJU" } )
		aAdd( aCampos, { "Valor"                            , "00121", cRelat, "NSY_VLRJUR" } )
		aAdd( aCampos, { "Correção"                         , "00122", cRelat, "NSY_CCORJP" } )
		aAdd( aCampos, { "Juros"                            , "00123", cRelat, "NSY_CJURJP" } )
		aAdd( aCampos, { "Valor Atual"                      , "00124", cRelat, "NSY_JURATU" } )
		aAdd( aCampos, { "F. Correção"                      , "00125", cRelat, "NSY_DFCOR1" } )
		aAdd( aCampos, { "Data"                             , "00126", cRelat, "NSY_V1DATA" } )
		aAdd( aCampos, { "Data Juros"                       , "00127", cRelat, "NSY_DTJUR1" } )
		aAdd( aCampos, { "Data Multa"                       , "00128", cRelat, "NSY_DTMUL1" } )
		aAdd( aCampos, { "% Multa"                          , "00129", cRelat, "NSY_PERMU1" } )
		aAdd( aCampos, { "Inestimar?"                       , "00130", cRelat, "NSY_V1INVL" } )
		aAdd( aCampos, { "Valor"                            , "00131", cRelat, "NSY_V1VLR"  } )
		aAdd( aCampos, { "Correção"                         , "00132", cRelat, "NSY_CCORP1" } )
		aAdd( aCampos, { "Juros"                            , "00133", cRelat, "NSY_CJURP1" } )
		aAdd( aCampos, { "Multa Atual"                      , "00134", cRelat, "NSY_MULAT1" } )
		aAdd( aCampos, { "Valor Atual"                      , "00135", cRelat, "NSY_V1VLRA" } )
		aAdd( aCampos, { "F. Correção"                      , "00136", cRelat, "NSY_DFCMU1" } )
		aAdd( aCampos, { "Data Multa"                       , "00137", cRelat, "NSY_DTMUT1" } )
		aAdd( aCampos, { "Data Incidente"                   , "00138", cRelat, "NSY_DTINC1" } )
		aAdd( aCampos, { "Valor"                            , "00139", cRelat, "NSY_VLRMU1" } )
		aAdd( aCampos, { "Correção"                         , "00140", cRelat, "NSY_CCORM1" } )
		aAdd( aCampos, { "Juros"                            , "00141", cRelat, "NSY_CJURM1" } )
		aAdd( aCampos, { "Valor Atual"                      , "00142", cRelat, "NSY_MUATU1" } )
		aAdd( aCampos, { "F. Correção"                      , "00143", cRelat, "NSY_DFCJU1" } )
		aAdd( aCampos, { "Data Juros"                       , "00144", cRelat, "NSY_DTJU1"  } )
		aAdd( aCampos, { "Data Incidente"                   , "00145", cRelat, "NSY_DTINJ1" } )
		aAdd( aCampos, { "Valor"                            , "00146", cRelat, "NSY_VLRJU1" } )
		aAdd( aCampos, { "Correção"                         , "00147", cRelat, "NSY_CCORJ1" } )
		aAdd( aCampos, { "Juros"                            , "00148", cRelat, "NSY_CJURJ1" } )
		aAdd( aCampos, { "Valor Atual"                      , "00149", cRelat, "NSY_JUATU1" } )
		aAdd( aCampos, { "F. Correção"                      , "00150", cRelat, "NSY_DFCOR2" } )
		aAdd( aCampos, { "Data"                             , "00151", cRelat, "NSY_V2DATA" } )
		aAdd( aCampos, { "Data Juros"                       , "00152", cRelat, "NSY_DTJUR2" } )
		aAdd( aCampos, { "Data Multa"                       , "00153", cRelat, "NSY_DTMUL2" } )
		aAdd( aCampos, { "% Multa"                          , "00154", cRelat, "NSY_PERMU2" } )
		aAdd( aCampos, { "Inestimar?"                       , "00155", cRelat, "NSY_V2INVL" } )
		aAdd( aCampos, { "Valor"                            , "00156", cRelat, "NSY_V2VLR"  } )
		aAdd( aCampos, { "Correção"                         , "00157", cRelat, "NSY_CCORP2" } )
		aAdd( aCampos, { "Juros"                            , "00158", cRelat, "NSY_CJURP2" } )
		aAdd( aCampos, { "Multa Atual"                      , "00159", cRelat, "NSY_MULAT2" } )
		aAdd( aCampos, { "Valor Atual"                      , "00160", cRelat, "NSY_V2VLRA" } )
		aAdd( aCampos, { "F. Correção"                      , "00161", cRelat, "NSY_DFCMU2" } )
		aAdd( aCampos, { "Data Multa"                       , "00162", cRelat, "NSY_DTMUT2" } )
		aAdd( aCampos, { "Data Incidente"                   , "00163", cRelat, "NSY_DTINC2" } )
		aAdd( aCampos, { "Valor"                            , "00164", cRelat, "NSY_VLRMU2" } )
		aAdd( aCampos, { "Correção"                         , "00165", cRelat, "NSY_CCORM2" } )
		aAdd( aCampos, { "Juros"                            , "00166", cRelat, "NSY_CJURM2" } )
		aAdd( aCampos, { "Valor Atual"                      , "00167", cRelat, "NSY_MUATU2" } )
		aAdd( aCampos, { "F. Correção"                      , "00168", cRelat, "NSY_DFCJU2" } )
		aAdd( aCampos, { "Data Juros"                       , "00169", cRelat, "NSY_DTJU2"  } )
		aAdd( aCampos, { "Data Incidente"                   , "00170", cRelat, "NSY_DTINJ2" } )
		aAdd( aCampos, { "Valor"                            , "00171", cRelat, "NSY_VLRJU2" } )
		aAdd( aCampos, { "Correção"                         , "00172", cRelat, "NSY_CCORJ2" } )
		aAdd( aCampos, { "Juros"                            , "00173", cRelat, "NSY_CJURJ2" } )
		aAdd( aCampos, { "Valor Atual"                      , "00174", cRelat, "NSY_JUATU2" } )
		aAdd( aCampos, { "F. Correção"                      , "00175", cRelat, "NSY_DFCORT" } )
		aAdd( aCampos, { "Data"                             , "00176", cRelat, "NSY_TRDATA" } )
		aAdd( aCampos, { "Data Juros"                       , "00177", cRelat, "NSY_DTJURT" } )
		aAdd( aCampos, { "Data Multa"                       , "00178", cRelat, "NSY_DTMUTR" } )
		aAdd( aCampos, { "% Multa"                          , "00179", cRelat, "NSY_PERMUT" } )
		aAdd( aCampos, { "Inestimar?"                       , "00180", cRelat, "NSY_TRINVL" } )
		aAdd( aCampos, { "Valor"                            , "00181", cRelat, "NSY_TRVLR"  } )
		aAdd( aCampos, { "Correção"                         , "00182", cRelat, "NSY_CCORPT" } )
		aAdd( aCampos, { "Juros"                            , "00183", cRelat, "NSY_CJURPT" } )
		aAdd( aCampos, { "Multa Atual"                      , "00184", cRelat, "NSY_VLRMUT" } )
		aAdd( aCampos, { "Valor Atual"                      , "00185", cRelat, "NSY_TRVLRA" } )
		aAdd( aCampos, { "F. Correção"                      , "00186", cRelat, "NSY_DFCMUT" } )
		aAdd( aCampos, { "Data Multa"                       , "00187", cRelat, "NSY_DTMUTT" } )
		aAdd( aCampos, { "Data Incidente"                   , "00188", cRelat, "NSY_DTINCT" } )
		aAdd( aCampos, { "Valor"                            , "00189", cRelat, "NSY_VLRMT"  } )
		aAdd( aCampos, { "Correção"                         , "00190", cRelat, "NSY_CCORMT" } )
		aAdd( aCampos, { "Juros"                            , "00191", cRelat, "NSY_CJURMT" } )
		aAdd( aCampos, { "Valor Atual"                      , "00192", cRelat, "NSY_MUATT"  } )
		aAdd( aCampos, { "F. Correção"                      , "00193", cRelat, "NSY_DFCJUT" } )
		aAdd( aCampos, { "Data Juros"                       , "00194", cRelat, "NSY_DTJUT"  } )
		aAdd( aCampos, { "Data Incidente"                   , "00195", cRelat, "NSY_DTINJT" } )
		aAdd( aCampos, { "Valor"                            , "00196", cRelat, "NSY_VLRJUT" } )
		aAdd( aCampos, { "Correção"                         , "00197", cRelat, "NSY_CCORJT" } )
		aAdd( aCampos, { "Juros"                            , "00198", cRelat, "NSY_CJURJT" } )
		aAdd( aCampos, { "Valor Atual"                      , "00199", cRelat, "NSY_JUATUT" } )
		aAdd( aCampos, { "F. Correção"                      , "00200", cRelat, "NSY_DFCORC" } )
		aAdd( aCampos, { "Data"                             , "00201", cRelat, "NSY_DTCONT" } )
		aAdd( aCampos, { "Data Juros"                       , "00202", cRelat, "NSY_DTJURC" } )
		aAdd( aCampos, { "Data Multa"                       , "00203", cRelat, "NSY_DTMULC" } )
		aAdd( aCampos, { "% Multa"                          , "00204", cRelat, "NSY_PERMUC" } )
		aAdd( aCampos, { "Inestimar?"                       , "00205", cRelat, "NSY_INECON" } )
		aAdd( aCampos, { "Valor"                            , "00206", cRelat, "NSY_VLCONT" } )
		aAdd( aCampos, { "Correção"                         , "00207", cRelat, "NSY_CCORPC" } )
		aAdd( aCampos, { "Juros"                            , "00208", cRelat, "NSY_CJURPC" } )
		aAdd( aCampos, { "Multa Atual"                      , "00209", cRelat, "NSY_MULATC" } )
		aAdd( aCampos, { "Valor Atual"                      , "00210", cRelat, "NSY_VLCONA" } )
		aAdd( aCampos, { "F. Correção"                      , "00211", cRelat, "NSY_DFCMUC" } )
		aAdd( aCampos, { "Data Multa"                       , "00212", cRelat, "NSY_DTMUTC" } )
		aAdd( aCampos, { "Data Incidente"                   , "00213", cRelat, "NSY_DTINCC" } )
		aAdd( aCampos, { "Valor"                            , "00214", cRelat, "NSY_VLRMUC" } )
		aAdd( aCampos, { "Correção"                         , "00215", cRelat, "NSY_CCORMC" } )
		aAdd( aCampos, { "Juros"                            , "00216", cRelat, "NSY_CJURMC" } )
		aAdd( aCampos, { "Valor Atual"                      , "00217", cRelat, "NSY_MUATC"  } )
		aAdd( aCampos, { "F. Correção"                      , "00218", cRelat, "NSY_DFCJUC" } )
		aAdd( aCampos, { "Data Juros"                       , "00219", cRelat, "NSY_DTJUC"  } )
		aAdd( aCampos, { "Data Incidente"                   , "00220", cRelat, "NSY_DTINJC" } )
		aAdd( aCampos, { "Valor"                            , "00221", cRelat, "NSY_CLRJUC" } )
		aAdd( aCampos, { "Correção"                         , "00222", cRelat, "NSY_CCORJC" } )
		aAdd( aCampos, { "Juros"                            , "00223", cRelat, "NSY_CJURJC" } )
		aAdd( aCampos, { "Valor Atual"                      , "00224", cRelat, "NSY_JUATUC" } )
		aAdd( aCampos, { "Valor Correção"                   , "00225", cRelat, "NT2_VCPROV" } )
		aAdd( aCampos, { "Valor Juros"                      , "00226", cRelat, "NT2_VJPROV" } )
		aAdd( aCampos, { "Cód. Garantia"                    , "00227", cRelat, "NT2_CGARAN" } )
		aAdd( aCampos, { "F. Correção"                      , "00228", cRelat, "NT2_DCOMON" } )
		aAdd( aCampos, { "Nome Envolvido"                   , "00229", cRelat, "NT9_NOME"   } )
		aAdd( aCampos, { "Início da Vigência"               , "00230", cRelat, "NSZ_DTINVI" } )
		aAdd( aCampos, { "Término da Vigência"              , "00231", cRelat, "NSZ_DTTMVI" } )
		aAdd( aCampos, { "Regular?"                         , "00232", cRelat, "NSZ_REGULA" } )
		aAdd( aCampos, { "Renovação automática?"            , "00233", cRelat, "NSZ_RENOVA" } )
		aAdd( aCampos, { "Aditivo"                          , "00234", cRelat, "NSZ_ADITIV" } )
		aAdd( aCampos, { "Data assinatura aditivo"          , "00235", cRelat, "NSZ_DTADIT" } )
		aAdd( aCampos, { "Objeto do Aditivo"                , "00236", cRelat, "NSZ_OBJADI" } )
		aAdd( aCampos, { "Classe"                           , "00237", cRelat, "NSZ_DCLASS" } )
		aAdd( aCampos, { "Subclasse"                        , "00238", cRelat, "NSZ_DSUBCL" } )
		aAdd( aCampos, { "Dt Capital Social e Ações"        , "00239", cRelat, "NSZ_DTCAPI" } )
		aAdd( aCampos, { "Valor Capital"                    , "00240", cRelat, "NSZ_VLCAPI" } )
		aAdd( aCampos, { "Valor de Ações/Quotas"            , "00241", cRelat, "NSZ_VLACAO" } )
		aAdd( aCampos, { "Data Constituição"                , "00242", cRelat, "NSZ_DTCONS" } )
		aAdd( aCampos, { "Responsável Contrato"             , "00243", cRelat, "NSZ_DRESCO" } )
		aAdd( aCampos, { "Tipo Contrato"                    , "00244", cRelat, "NSZ_DESCON" } )
		aAdd( aCampos, { "Multa"                            , "00245", cRelat, "NSZ_MULTA"  } )
		aAdd( aCampos, { "Observação Multa"                 , "00246", cRelat, "NSZ_OBSMUL" } )
		aAdd( aCampos, { "Rescisão Contrato"                , "00247", cRelat, "NSZ_RESCIS" } )
		aAdd( aCampos, { "F. Pagamento Contrato"            , "00248", cRelat, "NSZ_FPGTO"  } )
		aAdd( aCampos, { "Data Lançamento"                  , "00249", cRelat, "NSZ_DTLANC" } )
		aAdd( aCampos, { "Tipo Procuração"                  , "00250", cRelat, "NSZ_TPPROC" } )
		aAdd( aCampos, { "Data Assinatura"                  , "00251", cRelat, "NSZ_DTASSI" } )
		aAdd( aCampos, { "Substabelecimento"                , "00252", cRelat, "NSZ_SUBEST" } )
		aAdd( aCampos, { "Status Liminar"                   , "00253", cRelat, "NSZ_CSTATL" } )
		aAdd( aCampos, { "Situação da Liminar"              , "00254", cRelat, "NSZ_CSITUL" } )
		aAdd( aCampos, { "Início da Liminar"                , "00255", cRelat, "NSZ_DTINLI" } )
		aAdd( aCampos, { "Término da Liminar"               , "00256", cRelat, "NSZ_DTFILI" } )
		aAdd( aCampos, { "Observação Liminar Vigor"         , "00257", cRelat, "NSZ_OBSLIV" } )
		aAdd( aCampos, { "Observac Liminar Revogada"        , "00258", cRelat, "NSZ_OBSLIR" } )
		aAdd( aCampos, { "Responsável"                      , "00259", cRelat, "NSZ_NOMRES" } )
		aAdd( aCampos, { "Data Emissão"                     , "00260", cRelat, "NSZ_DTEMIS" } )
		aAdd( aCampos, { "Data de Certame"                  , "00261", cRelat, "NSZ_DTCERT" } )
		aAdd( aCampos, { "Número Licitação"                 , "00262", cRelat, "NSZ_NUMLIC" } )
		aAdd( aCampos, { "Número do Contrato"               , "00263", cRelat, "NSZ_NUMCON" } )
		aAdd( aCampos, { "Data Licitação"                   , "00264", cRelat, "NSZ_DTLICI" } )
		aAdd( aCampos, { "Dotação Orçam. Contrato"          , "00265", cRelat, "NSZ_VLDOTA" } )
		aAdd( aCampos, { "Modalidade"                       , "00266", cRelat, "NSZ_DMODLI" } )
		aAdd( aCampos, { "Critério"                         , "00267", cRelat, "NSZ_DCRIJU" } )
		aAdd( aCampos, { "Data Conclusão"                   , "00268", cRelat, "NSZ_DTCONC" } )
		aAdd( aCampos, { "Identificador"                    , "00269", cRelat, "NSZ_IDENTI" } )
		aAdd( aCampos, { "Número do Registro"               , "00270", cRelat, "NSZ_NUMREG" } )
		aAdd( aCampos, { "Última Atualização"               , "00271", cRelat, "NSZ_DTULAT" } )
		aAdd( aCampos, { "Data do Valor da Provisão"        , "00272", cRelat, "NSZ_DTPROV" } )
		aAdd( aCampos, { "Valor Provisão"                   , "00273", cRelat, "NSZ_VLPROV" } )
		aAdd( aCampos, { "Valor Provisão Atualizado"        , "00274", cRelat, "NSZ_VAPROV" } )
		aAdd( aCampos, { "Correção da Provisão"             , "00275", cRelat, "NSZ_VCPROV" } )
		aAdd( aCampos, { "Juros da Provisão"                , "00276", cRelat, "NSZ_VJPROV" } )
		aAdd( aCampos, { "Saldo Pedido Atualizado"          , "00277", cRelat, "NSZ_SAPE"   } )
		aAdd( aCampos, { "Saldo Juízo Atualizado"           , "00278", cRelat, "NSZ_SJUIZA" } )
		aAdd( aCampos, { "Últ. Atual. Saldo Juizo"          , "00279", cRelat, "NSZ_DTUASJ" } )
		aAdd( aCampos, { "Últ. Atual. Saldo Ped."           , "00280", cRelat, "NSZ_DTUASP" } )
		aAdd( aCampos, { "Município"                        , "00281", cRelat, "NSZ_DMUNIC" } )
		aAdd( aCampos, { "Solicitante"                      , "00282", cRelat, "NSZ_SOLICI" } )
		aAdd( aCampos, { "Loja Correspondente"              , "00283", cRelat, "NSZ_LCORRE" } )
		aAdd( aCampos, { "Nome Correspondente"              , "00284", cRelat, "NSZ_DCORRE" } )
		aAdd( aCampos, { "Valor"                            , "00285", cRelat, "NSZ_VALOR"  } )
		aAdd( aCampos, { "Correcao Envolvido"               , "00286", cRelat, "NSZ_VCENVO" } )
		aAdd( aCampos, { "Juros Envolvido"                  , "00287", cRelat, "NSZ_VJENVO" } )
		aAdd( aCampos, { "Valor Histórico Atual"            , "00288", cRelat, "NSZ_VAHIST" } )
		aAdd( aCampos, { "Moeda Valor Provisão"             , "00289", cRelat, "NSZ_DMOPRO" } )
		aAdd( aCampos, { "Moeda Valor"                      , "00290", cRelat, "NSZ_DMOEDA" } )
		aAdd( aCampos, { "4º Nível"                         , "00291", cRelat, "NUQ_DLOC4N" } )
		aAdd( aCampos, { "Tipo Pessoa Envolvido"            , "00292", cRelat, "NT9_TIPOP"  } )
		aAdd( aCampos, { "CNPJ/CPF Envolvido"               , "00293", cRelat, "NT9_CGC"    } )
		aAdd( aCampos, { "RG Envolvido"                     , "00294", cRelat, "NT9_RG"     } )
		aAdd( aCampos, { "Cidade Envolvido"                 , "00295", cRelat, "NT9_DMUNIC" } )
		aAdd( aCampos, { "Endereço Envolvido"               , "00296", cRelat, "NT9_ENDECL" } )
		aAdd( aCampos, { "CEP Envolvido"                    , "00297", cRelat, "NT9_CEP"    } )
		aAdd( aCampos, { "Inscrição Estadual Envolvido"     , "00298", cRelat, "NT9_INSCR"  } )
		aAdd( aCampos, { "Inscrição Municipal Envolvido"    , "00299", cRelat, "NT9_INSCRM" } )
		aAdd( aCampos, { "Data Admissão Envolvido"          , "00300", cRelat, "NT9_DTADM"  } )
		aAdd( aCampos, { "Data Demissão Envolvido"          , "00301", cRelat, "NT9_DTDEMI" } )
		aAdd( aCampos, { "CTPS Envolvido"                   , "00302", cRelat, "NT9_CTPS"   } )
		aAdd( aCampos, { "Série CTPS Envolvido"             , "00303", cRelat, "NT9_SERIE"  } )
		aAdd( aCampos, { "E-mail Envolvido"                 , "00304", cRelat, "NT9_EMAIL"  } )
		aAdd( aCampos, { "Telefone Envolvido"               , "00305", cRelat, "NT9_TELEFO" } )
		aAdd( aCampos, { "Cargo Envolvido"                  , "00306", cRelat, "NT9_CCRGDP" } )
		aAdd( aCampos, { "Função Envolvido"                 , "00307", cRelat, "NT9_CFUNDP" } )

		Begin TransAction

			For nI := 1 to Len(aCampos)
				RecLock('NQ9', .T.)
					NQ9->NQ9_FILIAL := xFilial('NQ9')
					NQ9->NQ9_COD    := GetSXENUM( 'NQ9', 'NQ9_COD' )
					NQ9->NQ9_DESC   := aCampos[nI][1]
					NQ9->NQ9_PARAM  := aCampos[nI][2]
					NQ9->NQ9_CODRPT := aCampos[nI][3]
					NQ9->NQ9_CCAMPO := aCampos[nI][4]
				MsUnlock()

				If __lSX8
					ConfirmSX8()
				Else
					RollBackSX8()
					DisarmTransaction()
					Exit
				EndIf
			Next

		End TransAction

	EndIf

RestArea(aAreaNQY)
RestArea(aAreaNQ9)
RestArea(aArea)

Return

//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}

dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL , SM0->(Recno())} )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

oDlg:cToolTip := STR0057  // "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0058  // "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0059 Size 178, 095 Of oDlg Pixel // "Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0060 Message STR0061 + CRLF + STR0060 Size 40, 007 Pixel Of oDlg;   // "Todos" ### "Marca / Desmarca" ### "Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0059 Size  40, 08 Of oDlg Pixel  // "Empresa"
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0062 Of oDlg // "Máscara Empresa ( ?? )"
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0063  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Inverter"
Message STR0064 Of oDlg  // "Inverter Seleção"
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0065    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Marcar"
Message STR0066 + CRLF + STR0067 Of oDlg  // "Marcar usando" ### "máscara ( ?? )"
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0068 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Desmarcar"
Message STR0069 + CRLF + STR0067 Of oDlg // "Desmarcar usando" ###  "máscara ( ?? )
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0070  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ; // "Processar"
Message STR0071 + CRLF + STR0072 Of oDlg // "Confirma a seleção e efetua" "o processamento"
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0073  Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; // "Cancelar"
Message STR0074 + CRLF + STR0075 Of oDlg  // "Cancela o processamento" ### "e abandona a aplicação"
oButCanc:SetCss( CSSBOTAO )

Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )

Return  aRet

//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
	   aAdd( aRet, aVetor[nI][6] )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JurcOrdem
Libera a ordem dos campos das tabelas passadas como parametro

@Return cRet			Máscara para o campo de CNPJ/CPF

@author André Spirigoni Pinto
@since 22/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurcOrdem(cTabela, nOrdem, cCampo)
Local aArea		:= GetArea()
Local aSX3Area	:= Sx3->(GetArea())
Local nSX3Ord	:= 0
Local nCampos	:= 0
Local aOrdem	:= {}
Local nOrd		:= 0
Local cOrd		:= ''

nOrd	:= nOrdem
cOrd	:= ''
aOrdem	:= {}

nSX3Ord	:= SX3->(DbSetOrder(1))

SX3->( dbSeek( cTabela ) )

//-- Obtem as novas ordens sem risco de perder a sequencia de alteracao
Do While SX3->( ! EoF() ) .And. SX3->X3_ARQUIVO == cTabela
    //Só faz alterações quando a ordadmin	bcsem for igual ou superior a ordem que deve ser liberada.
    If SX3->X3_ORDEM >= RetAsc(Str(nOrdem),2,.T.)
	    //Se o número atual for igual a ordem que deve ser liberada e o campo não é o informado, força a movimentação para frente.
	    If nOrd == nOrdem .And. SX3->X3_CAMPO != cCampo
	    	nOrd ++
	    Endif

		cOrd := RetAsc(Str(nOrd),2,.T.)

		If SX3->X3_ORDEM <> cOrd
			AAdd(aOrdem, {"SX3",2,SX3->X3_CAMPO,"X3_ORDEM", cOrd} )
		EndIf

		nOrd ++

		SX3->(DbSetOrder(nSX3Ord))
	Endif

	SX3->( dbSkip() )

EndDo

//-- Realiza a alteracao efetiva da ordem
For nCampos:=1 To Len(aOrdem)
	CMPUpdField(;
				aOrdem[nCampos][1],; //01 - Alias
				aOrdem[nCampos][2],; //02 - Ordem
				aOrdem[nCampos][3],; //03 - Campo
				aOrdem[nCampos][4],; //04 - Coluna do campo
				aOrdem[nCampos][5];  //05 - Conteudo
	 )
Next nCampos

RestArea(aSX3Area)
RestArea(aArea)

Return(Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} JUUPD103
Função que faz a atualização dos itens que são de clientes e fornecedores
para entidades.

@Return lRet			Retorna se a operação foi concluída com sucesso.

@author André Spirigoni Pinto
@since 24/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUUPD103()
Local aArea     := GetArea()
Local aAreaEnt :=  NT9->(GetArea())
Local lRet      := .T.
Local cAliasQry
Local cQuery
Local cEntFil

If ApMsgYesNo(STR0076) //"Esta atualização vai preencher o campo de entidade origem nos envolvidos cadastrados como clientes ou fornecedores para o cadastro tabelado de envolvidos. Deseja continuar? (Se não pretende utilizar este recurso, a atualização não é obrigatória)"

	cAliasQry := GetNextAlias()

	//Configura a filial da entidade de destino.
	cEntFil := FwxFilial("SA1",cFilAnt,FWModeAccess("SA1",1),FWModeAccess("SA1",2),FWModeAccess("SA1",3))

	cQuery := "SELECT NT9.R_E_C_N_O_ NT9RECNO FROM " + RetSqlName("SA1") + " SA1 , " + RetSqlName("NT9") + " NT9, "
	cQuery += RetSqlName("NSZ") + " NSZ " + CRLF
	cQuery += "WHERE NT9_ENTIDA = ' ' " + CRLF
	cQuery += "AND NT9.NT9_FILIAL = NSZ.NSZ_FILIAL " + CRLF
	cQuery += "AND NT9.NT9_CAJURI = NSZ.NSZ_COD " + CRLF
	cQuery += "AND NSZ.NSZ_SITUAC='1' " + CRLF
	cQuery += "AND SA1.A1_COD = NT9.NT9_CEMPCL " + CRLF
	cQuery += "AND SA1.A1_LOJA = NT9.NT9_LOJACL " + CRLF
	cQuery += "AND SA1.A1_FILIAL = '" + cEntFil + "'" + CRLF
	cQuery += "AND NT9.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND SA1.D_E_L_E_T_ = ' '" + CRLF

	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQry, .T., .F. )

	//Monta lista de formas que usam o índice
	While !(cAliasQry)->(EOF())
		NT9->( dbSetOrder(1) )
		NT9->( dbGoTo( (cAliasQry)->NT9RECNO ) )
		If !NT9->(EOF())
			RecLock( "NT9", .F. )
			NT9->NT9_ENTIDA :=  "SA1"
			NT9->NT9_CODENT :=  NT9->NT9_CEMPCL + NT9->NT9_LOJACL
			MsUnLock()
		Endif

		(cAliasQry)->( dbSkip() )
	End

	(cAliasQry)->(dbCloseArea())

	//FORNECEDORES

	//Configura a filial da entidade de destino.
	cEntFil := FwxFilial("SA2",cFilAnt,FWModeAccess("SA2",1),FWModeAccess("SA2",2),FWModeAccess("SA2",3))

	cQuery := "SELECT NT9.R_E_C_N_O_ NT9RECNO FROM " + RetSqlName("SA2") + " SA2 , " + RetSqlName("NT9") + " NT9, "
	cQuery += RetSqlName("NSZ") + " NSZ " + CRLF
	cQuery += "WHERE NT9_ENTIDA = ' ' " + CRLF
	cQuery += "AND NT9.NT9_FILIAL = NSZ.NSZ_FILIAL " + CRLF
	cQuery += "AND NT9.NT9_CAJURI = NSZ.NSZ_COD " + CRLF
	cQuery += "AND NSZ.NSZ_SITUAC='1' " + CRLF
	cQuery += "AND SA2.A2_COD = NT9.NT9_CFORNE " + CRLF
	cQuery += "AND SA2.A2_LOJA = NT9.NT9_LFORNE " + CRLF
	cQuery += "AND SA2.A2_FILIAL = '" + cEntFil + "'" + CRLF
	cQuery += "AND NT9.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND SA2.D_E_L_E_T_ = ' '" + CRLF

	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQry, .T., .F. )

	//Monta lista de formas que usam o índice
	While !(cAliasQry)->(EOF())
		NT9->( dbSetOrder(1) )
		NT9->( dbGoTo( (cAliasQry)->NT9RECNO ) )
		If !NT9->(EOF())
			RecLock( "NT9", .F. )
			NT9->NT9_ENTIDA :=  "SA2"
			NT9->NT9_CODENT :=  NT9->NT9_CFORNE + NT9->NT9_LFORNE
			MsUnLock()
		Endif

		(cAliasQry)->( dbSkip() )
	End

	(cAliasQry)->(dbCloseArea())

Endif

RestArea(aAreaEnt)
RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPFS068
Update para fazer ajuste na base de dados, verificando lançamentos
pendentes vinculados em faturas ativas.

@Return Nil

@author Luciano Pereira dos Santos
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function UPDPFS068()
Local aArea     := GetArea()
Local nTipo     := 0
Local lAtualiza := .F.
Local cMsgLog   := ""


nTipo := UpdTipo68()

If nTipo > 0

	If nTipo == 2
		lAtualiza := .T.
	Else
		lAtualiza := .F.
	EndIf

	oProcess := MsNewProcess():New( { | lEnd | lOk := AjustPend(lAtualiza, @cMsgLog) }, STR0001, STR0011 , .F. ) //#"Atualização de Dados"  ##"Aguarde, processando preparação dos arquivos"
	oProcess:Activate()
Else
	MsgStop( STR0056, "UPDPFS068" ) //#"Rotina cancelada pelo usuário."
EndIf

RestArea( aArea )

Return cMsgLog

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdTipo68()
Rotina para solicitar ao usário a verificação ou atualização do sistema.

@Return nRet	0 - Cancelar operação
				1 - Verificar base
				2 - Atualizar base

@author Luciano Pereira dos Santos
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function UpdTipo68()
Local oDlg    := Nil
Local oRadio  := Nil
Local nRet    := 0

Define MSDialog  oDlg Title STR0077 From 0, 0 To 170, 400 Pixel //"Ajuste de lançamentos pendentes em faturas ativas."

oRadio := TradMenu():New(10,05,{STR0078, STR0079 },,oDlg,,,,,,,,180,180,,,,.T.) //"Gerar somente log do ajuste nos lançamentos." ## "Aplicar ajuste nos lançamentos identificados."
oRadio:bSetGet := {|u| Iif(Pcount() == 0, nRet, nRet:= u )}

Define SButton From 065, 135 Type 1 Action ( oDlg:End() ) OnStop STR0008  Enable Of oDlg //"Ok"
Define SButton From 065, 168 Type 2 Action ( nRet := 0, oDlg:End() ) OnStop STR0009 Enable Of oDlg //"Cancelar"

Activate MSDialog  oDlg Center


Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustPend()
Rotina para solicitar ao usário a verificação ou atualização do sistema.

@Param	lAtualiza	Se .T. atuliza a base de dados, .F. processa loga das atuaizações

@Return cMsglog

@author Luciano Pereira dos Santos
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AjustPend(lAtualiza, cMsgLog)
Local lRet     := .T.
Local aArea    := GetArea()
Local cQuery   := ""
Local cQuery1  := ""
Local cQryRes  := ""
Local cQryRes1 := ""
Local aDesVinc := {"",""}
Local nCt      := 0
Local nCt1     := 0
Local aPrefat  := {}
Local nI       := 0
Local lDesVin  := .T.

//-- Verifica as faturas ativas com lançamentos pendentes
cQuery	:= " SELECT NXA.NXA_COD, NXA.NXA_CESCR "+CRLF
cQuery	+=  " FROM " + RetSqlName("NXA") + " NXA "+CRLF
cQuery	+=  " WHERE NXA.NXA_FILIAL = '"+ xFilial("NXA") +"' "+CRLF
cQuery	+=    " AND ( EXISTS (SELECT NUE.R_E_C_N_O_ "+CRLF
cQuery	+=                   "  FROM " + RetSqlName("NUE") + " NUE, "+CRLF
cQuery	+=                         " " + RetSqlName("NW0") + " NW0 "+CRLF
cQuery	+=                            " WHERE NUE.NUE_FILIAL = '"+ xFilial("NUE") +"' "+CRLF
cQuery	+=                              " AND NW0.NW0_FILIAL = '"+ xFilial("NW0") +"' "+CRLF
cQuery	+=                              " AND NW0.NW0_CTS = NUE.NUE_COD "+CRLF
cQuery	+=                              " AND NW0.NW0_CESCR = NXA.NXA_CESCR "+CRLF
cQuery	+=                              " AND NW0.NW0_CFATUR = NXA.NXA_COD "+CRLF
cQuery	+=                              " AND NW0.NW0_CANC = '2' "+CRLF // 1- Cancelada; 2- Não cancelada
cQuery	+=                              " AND NUE.NUE_SITUAC = '1' "+CRLF // 1- Pendendente; 2 - Concluido
cQuery	+=                              " AND NW0.D_E_L_E_T_ = ' '  "+CRLF
cQuery	+=                              " AND NUE.D_E_L_E_T_ = ' ')  "+CRLF
cQuery	+=          " OR EXISTS (SELECT NVY.R_E_C_N_O_ "+CRLF
cQuery	+=                      "  FROM " + RetSqlName("NVY") + " NVY, "+CRLF
cQuery	+=                            " " + RetSqlName("NVZ") + " NVZ "+CRLF
cQuery	+=                             " WHERE NVY.NVY_FILIAL = '"+ xFilial("NVY") +"' "+CRLF
cQuery	+=                               " AND NVZ.NVZ_FILIAL = '"+ xFilial("NVZ") +"' "+CRLF
cQuery	+=                               " AND NVZ.NVZ_CDESP = NVY.NVY_COD  "+CRLF
cQuery	+=                               " AND NVZ.NVZ_CESCR = NXA.NXA_CESCR  "+CRLF
cQuery	+=                               " AND NVZ.NVZ_CFATUR = NXA.NXA_COD  "+CRLF
cQuery	+=                               " AND NVZ.NVZ_CANC = '2'  "+CRLF  // 1- Cancelada; 2- Não cancelada
cQuery	+=                               " AND NVY.NVY_SITUAC = '1'  "+CRLF  // 1- Pendendente; 2 - Concluido
cQuery	+=                               " AND NVZ.D_E_L_E_T_ = ' '  "+CRLF
cQuery	+=                               " AND NVY.D_E_L_E_T_ = ' ')  "+CRLF
cQuery	+=          " OR EXISTS (SELECT NV4.R_E_C_N_O_  "+CRLF
cQuery	+=                      " FROM " + RetSqlName("NV4") + " NV4, "+CRLF
cQuery	+=                           " " + RetSqlName("NW4") + " NW4 "+CRLF
cQuery	+=                              " WHERE NV4.NV4_FILIAL = '"+ xFilial("NV4") +"' "+CRLF
cQuery	+=                                " AND NW4.NW4_FILIAL = '"+ xFilial("NW4") +"' "+CRLF
cQuery	+=                                " AND NW4.NW4_CLTAB = NV4.NV4_COD  "+CRLF
cQuery	+=                                " AND NW4.NW4_CESCR = NXA.NXA_CESCR  "+CRLF
cQuery	+=                                " AND NW4.NW4_CFATUR = NXA.NXA_COD  "+CRLF
cQuery	+=                                " AND NW4.NW4_CANC = '2' "+CRLF  //-- 1- Cancelada; 2- Não cancelada
cQuery	+=                                " AND NV4.NV4_SITUAC = '1' "+CRLF //-- 1- Pendendente; 2 - Concluido
cQuery	+=                                " AND NW4.D_E_L_E_T_ = ' ' "+CRLF
cQuery	+=                                " AND NV4.D_E_L_E_T_ = ' ') "+CRLF
cQuery	+=         " ) "+CRLF
cQuery	+=    " AND NXA.NXA_SITUAC = '1' "+CRLF //  -- 1- Válida; 2-Cancelada
cQuery	+=    " AND NXA.D_E_L_E_T_ = ' ' "+CRLF
cQuery	+=    " AND NXA.NXA_TIPO = 'FT' "+CRLF
cQuery	+=    " ORDER BY NXA.NXA_COD, NXA.NXA_CESCR "+CRLF

cQuery  := ChangeQuery(cQuery, .F.)
cQryRes := GetNextAlias()
DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )


(cQryRes)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
(cQryRes)->( dbGoTop() )

If nCt > 0
	oProcess:SetRegua1( nCt )
	cMsglog := STR0080 + CRLF //"Lançamentos pendentes em faturas ativas: "
	cMsglog += Replicate( '-', 78 )+CRLF
Else
	cMsglog += STR0081 + CRLF //"Não foram localizados lançamentos pendentes em faturas ativas."
EndIf

WHILE !(cQryRes)->(EOF())

	oProcess:IncRegua1( STR0082 + (cQryRes)->NXA_COD + '/' + (cQryRes)->NXA_CESCR ) //"Fatura: "

	BEGIN TRANSACTION

		cMsglog += ''+CRLF
		cMsglog += STR0082 + (cQryRes)->NXA_COD + '/' + (cQryRes)->NXA_CESCR +" "+CRLF //"Fatura: "

		//	  -- Verifica os TS pendentes das faturas ativas
		cQuery1 :=  " SELECT NUE.R_E_C_N_O_ AS RECNO "+CRLF
		cQuery1 +=       " FROM " + RetSqlName("NUE") + " NUE, "+CRLF
		cQuery1 +=            " " + RetSqlName("NW0") + " NW0 "+CRLF
		cQuery1 +=       " WHERE NUE.NUE_FILIAL = '"+ xFilial("NUE") +"' "+CRLF
		cQuery1 +=         " AND NW0.NW0_FILIAL = '"+ xFilial("NW0") +"' "+CRLF
		cQuery1 +=         " AND NW0.NW0_CTS = NUE.NUE_COD "+CRLF
		cQuery1 +=         " AND NW0.NW0_CESCR = '" + (cQryRes)->NXA_CESCR +"' "+CRLF
		cQuery1 +=         " AND NW0.NW0_CFATUR = '" + (cQryRes)->NXA_COD +"' "+CRLF
		cQuery1 +=         " AND NW0.NW0_CANC = '2' "+CRLF  //-- 1- Cancelada; 2- Não cancelada
		cQuery1 +=         " AND NUE.NUE_SITUAC = '1' "+CRLF // -- 1- Pendendente; 2 - Concluido
		cQuery1 +=         " AND NW0.D_E_L_E_T_ = ' ' "+CRLF
		cQuery1 +=         " AND NUE.D_E_L_E_T_ = ' ' "+CRLF
		cQuery1 +=         " ORDER BY NUE.NUE_COD "+CRLF

		cQuery1  := ChangeQuery(cQuery1, .F.)
		cQryRes1 := GetNextAlias()
		DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery1 ), cQryRes1, .T., .F. )

		(cQryRes1)->( dbEVal( { || nCt1++ } ,, { || !EOF() } ) )
		(cQryRes1)->( dbGoTop() )

		If nCt1 > 0
			oProcess:SetRegua2( nCt1 )
			cMsglog += ''
			cMsglog += Replicate( '-', 78 )+CRLF
			cMsglog += STR0083 + CRLF //"Time Sheets: "
			cMsglog += Replicate( '-', 78 )+CRLF
		EndIf

		While !(cQryRes1)->(EOF())
			NUE->(DbGoto((cQryRes1)->RECNO ))
			oProcess:IncRegua2( STR0083 + NUE->NUE_COD ) //"Time Sheets: "

			cMsglog += NUE->NUE_COD+CRLF

			If !Empty(NUE->NUE_CPREFT)
				If aScan( aPrefat, { |aX| aX == NUE->NUE_CPREFT } ) == 0
					aAdd(aPrefat, NUE->NUE_CPREFT )
				EndIf

				aDesVinc := DesvinPre(NUE->NUE_CPREFT, NUE->(RECNO()), "TS", lAtualiza )
			Else
				aDesVinc := {.T., ""}
			EndIf

			If (lRet := aDesVinc[1])
				If lAtualiza
					RecLock("NUE",.F.)
					NUE->NUE_SITUAC := '2'
					NUE->(MsUnlock())
					NUE->(DbCommit())
				Endif
			EndIf

			cMsglog += aDesVinc[2]

			If !lRet
				Exit
			EndIf

			(cQryRes1)->(DbSkip())

		EndDo

		(cQryRes1)->(dbCloseArea())

		If lRet

			nCt1 := 0
			cQuery1 :=  " SELECT NVY.R_E_C_N_O_ AS RECNO  "+CRLF
			cQuery1 +=       " FROM " + RetSqlName("NVY") + " NVY, "+CRLF
			cQuery1 +=            " " + RetSqlName("NVZ") + " NVZ "+CRLF
			cQuery1 +=       " WHERE NVY.NVY_FILIAL = '"+ xFilial("NVY") +"' "+CRLF
			cQuery1 +=         " AND NVZ.NVZ_FILIAL = '"+ xFilial("NVZ") +"' "+CRLF
			cQuery1 +=         " AND NVZ.NVZ_CDESP = NVY.NVY_COD "+CRLF
			cQuery1 +=         " AND NVZ.NVZ_CESCR = '" + (cQryRes)->NXA_CESCR +"' "+CRLF
			cQuery1 +=         " AND NVZ.NVZ_CFATUR = '" + (cQryRes)->NXA_COD +"' "+CRLF
			cQuery1 +=         " AND NVZ.NVZ_CANC = '2' "+CRLF  //-- 1- Cancelada; 2- Não cancelada
			cQuery1 +=         " AND NVY.NVY_SITUAC = '1'  "+CRLF // -- 1- Pendendente; 2 - Concluido
			cQuery1 +=         " AND NVZ.D_E_L_E_T_ = ' ' "+CRLF
			cQuery1 +=         " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
			cQuery1 +=         " ORDER BY NVY.NVY_COD "+CRLF

			cQuery1  := ChangeQuery(cQuery1, .F.)
			cQryRes1 := GetNextAlias()
			DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery1 ), cQryRes1, .T., .F. )

			(cQryRes1)->( dbEVal( { || nCt1++ } ,, { || !EOF() } ) )
			(cQryRes1)->( dbGoTop() )

			If nCt1 > 0
				oProcess:SetRegua2( nCt1 )
				cMsglog += ''
				cMsglog += Replicate( '-', 78 )+CRLF
				cMsglog += STR0084 +CRLF //"Despesas: "
				cMsglog += Replicate( '-', 78 )+CRLF
			EndIf

			While !(cQryRes1)->(EOF())

				NVY->(DbGoto((cQryRes1)->RECNO ))
				oProcess:IncRegua2( STR0084 + NVY->NVY_COD ) ////"Despesas: "

				cMsglog += NVY->NVY_COD+CRLF

				If !Empty(NVY->NVY_CPREFT)
					If aScan( aPrefat, { |aX| aX == NVY->NVY_CPREFT } ) == 0
						aAdd(aPrefat, NVY->NVY_CPREFT )
					EndIf

					aDesVinc := DesvinPre(NVY->NVY_CPREFT, NVY->(RECNO()), "DP", lAtualiza )
				Else
					aDesVinc := {.T., ""}
				EndIf

				If (lRet := aDesVinc[1])
					If lAtualiza
						RecLock("NVY",.F.)
						NVY->NVY_SITUAC := '2'
						NVY->(MsUnlock())
						NVY->(DbCommit())
					EndIf
				EndIf

				cMsglog += aDesVinc[2]

				If !lRet
					Exit
				EndIf

				(cQryRes1)->(DbSkip())

			EndDo

			(cQryRes1)->(dbCloseArea())

		EndIf

		If lRet

			nCt1 := 0
			cQuery1 :=  " SELECT NV4.R_E_C_N_O_ AS RECNO  "+CRLF
			cQuery1 +=       " FROM " + RetSqlName("NV4") + " NV4, "+CRLF
			cQuery1 +=            " " + RetSqlName("NW4") + " NW4 "+CRLF
			cQuery1 +=       " WHERE NV4.NV4_FILIAL = '"+ xFilial("NV4") +"' "+CRLF
			cQuery1 +=         " AND NW4.NW4_FILIAL = '"+ xFilial("NW4") +"' "+CRLF
			cQuery1 +=         " AND NW4.NW4_CLTAB = NV4.NV4_COD "+CRLF
			cQuery1 +=         " AND NW4.NW4_CESCR = '" + (cQryRes)->NXA_CESCR +"' "+CRLF
			cQuery1 +=         " AND NW4.NW4_CFATUR = '" + (cQryRes)->NXA_COD +"' "+CRLF
			cQuery1 +=         " AND NW4.NW4_CANC = '2' "+CRLF  //-- 1- Cancelada; 2- Não cancelada
			cQuery1 +=         " AND NV4.NV4_SITUAC = '1'  "+CRLF // -- 1- Pendendente; 2 - Concluido
			cQuery1 +=         " AND NW4.D_E_L_E_T_ = ' ' "+CRLF
			cQuery1 +=         " AND NV4.D_E_L_E_T_ = ' ' "+CRLF
			cQuery1 +=         " ORDER BY NV4.NV4_COD "+CRLF

			cQuery1  := ChangeQuery(cQuery1, .F.)
			cQryRes1 := GetNextAlias()
			DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery1 ), cQryRes1, .T., .F. )

			(cQryRes1)->( dbEVal( { || nCt1++ } ,, { || !EOF() } ) )
			(cQryRes1)->( dbGoTop() )

			If nCt1 > 0
				oProcess:SetRegua2( nCt1 )
				cMsglog += ''
				cMsglog += Replicate( '-', 78 )+CRLF
				cMsglog += STR0085 + CRLF //"Lançamentos Tabelados: "
				cMsglog += Replicate( '-', 78 )+CRLF
			EndIf

			While !(cQryRes1)->(EOF())

				NV4->(DbGoto((cQryRes1)->RECNO ))
				oProcess:IncRegua2( STR0085 +  NV4->NV4_COD ) //"Lançamentos Tabelados: "

				cMsglog += NV4->NV4_COD+CRLF

				If !Empty(NV4->NV4_CPREFT)
					If aScan( aPrefat, { |aX| aX == NV4->NV4_CPREFT } ) == 0
						aAdd(aPrefat, NV4->NV4_CPREFT )
					EndIf

			   		aDesVinc := DesvinPre(NV4->NV4_CPREFT, NV4->(RECNO()), "LT", lAtualiza )
				Else
			  		aDesVinc := {.T., ""}
		   		EndIf

				If (lRet := aDesVinc[1])
					If lAtualiza
						RecLock("NV4",.F.)
						NV4->NV4_SITUAC := '2'
						NV4->(MsUnlock())
						NV4->(DbCommit())
					EndIf
				EndIf

				cMsglog += aDesVinc[2]

				If !lRet
					Exit
				EndIf

				(cQryRes1)->(DbSkip())

			EndDo

			(cQryRes1)->(dbCloseArea())

		EndIf

		If !lRet
			cMsglog += ''+CRLF
			cMsglog += STR0086 + (cQryRes)->NXA_COD + '/' + (cQryRes)->NXA_CESCR+CRLF //"Não foi possível ajustar os lançamentos da fatura "
			cMsglog += Replicate( '-', 78 )+CRLF
		Else
			For nI := 1 to Len( aPrefat)
				If JA144Quant(aPrefat[nI]) == 0
					JA202CANPF( aPrefat[nI] )
					J202HIST('99', aPrefat[nI], JurUsuario(__CUSERID), STR0092 + " - UPDPFS068" )
					cMsglog += I18N(STR0092 , {aPrefat[nI]}) +CRLF //"- A pré-fatura '#1' foi cancelada por não ter mais lançamentos."
				EndIf
			Next nI
		EndIf

	END TRANSACTION

	(cQryRes)->(DbSkip())

EndDo

(cQryRes)->(dbCloseArea())

RestArea( aArea )

Return cMsglog



//-------------------------------------------------------------------
/*/{Protheus.doc} DesvinPre()
Rotina para verificar se o lançamento pendente esta indevidamente vinculado a uma pré-fatura

@Param	cPreft		Código da pre-fatura do lançamento
@Param	RecLanc	Recno do lançamento a ser verificado
@Param	cTipo		"TS" TimeSheet; "DP" Depesa; "LT" Lançamento tabelado
@Param	lAtualiza	Se .T. atuliza a base de dados, .F. processa loga das atuaizações

@Return

@author Luciano Pereira dos Santos
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DesvinPre(cPreft, RecLanc, cTipo, lAtualiza )
Local lRet     := .T.
Local aRet     := {.T., ""}
Local aArea    := GetArea()
Local aAreaNX0 := NX0->(GetArea())
Local aAreaLAN := {}
Local aAreaVIN := {}
Local cQuery   := ""
Local cQryRes  := ""
Local cMsglog  := ""

//-- Verifica se o lançamento pendente esta indevidamente vinculado a uma pré-fatura
NX0->(DbSetOrder(1))  //NX0_FILIAL+NX0_COD+NX0_SITUAC
If  NX0->(Dbseek(xFilial("NX0")+cPreft ))

	JurSitLoad() //Carrega a tabela de situações

	If lAtualiza
		If NX0->NX0_SITUAC $ ('2|3')

			Do Case
			Case cTipo == "TS"
				aAreaLAN := NUE->(GetArea())
				aAreaVIN := NW0->(GetArea())
				NUE->(DbGoto(RecLanc))

				RecLock("NUE",.F.)
				NUE->NUE_CPREFT := ' '
				NUE->(MsUnlock())
				NUE->(DbCommit())

				cQuery := " SELECT NW0.R_E_C_N_O_ AS RECNO "+CRLF
				cQuery +=   " FROM " + RetSqlName("NW0") + " NW0 "+CRLF
				cQuery += " WHERE NW0.NW0_FILIAL = '"+ xFilial("NW0") +"' "+CRLF
				cQuery += " AND NW0.NW0_CTS = '" + NUE->NUE_COD + "' "+CRLF
				cQuery += " AND NW0.NW0_PRECNF = '" + cPreft + "' "+CRLF
				cQuery += " AND NW0.D_E_L_E_T_ = ' ' "+CRLF

				cQuery  := ChangeQuery(cQuery, .F.)
				cQryRes  := GetNextAlias()
				DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				If !(cQryRes)->(EOF())
					NW0->(DbGoto((cQryRes)->RECNO ))
					RecLock("NW0",.F.)
					NW0->(Dbdelete())
					NW0->(MsUnlock())
					NW0->(DbCommit())
				EndIf

				(cQryRes)->(dbCloseArea())

				RestArea( aAreaLAN )
				RestArea( aAreaVIN )

			Case cTipo == "DP"
				aAreaLAN := NVY->(GetArea())
				aAreaVIN := NVZ->(GetArea())
				NVY->(DbGoto(RecLanc))

				RecLock("NVY",.F.)
				NVY->NVY_CPREFT := ' '
				NVY->(MsUnlock())
				NVY->(DbCommit())

				cQuery := " SELECT NVZ.R_E_C_N_O_ AS RECNO "+CRLF
				cQuery +=   " FROM " + RetSqlName("NVZ") + " NVZ "+CRLF
				cQuery += " WHERE NVZ.NVZ_FILIAL = '"+ xFilial("NVZ") +"' "+CRLF
				cQuery += " AND NVZ.NVZ_CDESP = '" + NVY->NVY_COD + "' "+CRLF
				cQuery += " AND NVZ.NVZ_PRECNF = '" + cPreft + "' "+CRLF
				cQuery += " AND NVZ.D_E_L_E_T_ = ' ' "+CRLF

				cQuery  := ChangeQuery(cQuery, .F.)
				cQryRes  := GetNextAlias()
				DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				If !(cQryRes)->(EOF())
					NVZ->(DbGoto((cQryRes)->RECNO ))
					RecLock("NVZ",.F.)
					NVZ->(Dbdelete())
					NVZ->(MsUnlock())
					NVZ->(DbCommit())
				EndIf

				(cQryRes)->(dbCloseArea())

				RestArea( aAreaLAN )
				RestArea( aAreaVIN )

			Case cTipo == "LT"
				aAreaLAN := NV4->(GetArea())
				aAreaVIN := NW4->(GetArea())
				NV4->(DbGoto(RecLanc))

				RecLock("NV4",.F.)
				NV4->NV4_CPREFT := ' '
				NV4->(MsUnlock())
				NV4->(DbCommit())

				cQuery := " SELECT NW4.R_E_C_N_O_ AS RECNO "+CRLF
				cQuery +=   " FROM " + RetSqlName("NW4") + " NW4 "+CRLF
				cQuery += " WHERE NW4.NW4_FILIAL = '"+ xFilial("NW4") +"' "+CRLF
				cQuery += " AND NW4.NW4_CLTAB = '" + NV4->NV4_COD + "' "+CRLF
				cQuery += " AND NW4.NW4_PRECNF = '" + cPreft + "' "+CRLF
				cQuery += " AND NW4.D_E_L_E_T_ = ' ' "+CRLF

				cQuery  := ChangeQuery(cQuery, .F.)
				cQryRes  := GetNextAlias()
				DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				If !(cQryRes)->(EOF())
					NW4->(DbGoto((cQryRes)->RECNO ))
					RecLock("NW4",.F.)
					NW4->(Dbdelete())
					NW4->(MsUnlock())
					NW4->(DbCommit())
				EndIf

				(cQryRes)->(dbCloseArea())

				RestArea( aAreaLAN )
				RestArea( aAreaVIN )

			EndCase

			cMsglog += STR0087 + NX0->NX0_COD + '.'+CRLF //"- Lançamento desvinculado da pré-fatura "
			If NX0->NX0_SITUAC == '2'
				RecLock("NX0",.F.)
				NX0->NX0_SITUAC  := '3'
				NX0->NX0_USRALT  := JurUsuario(__CUSERID)
				NX0->NX0_DTALT   := date()
				NX0->(MsUnlock())
				NX0->(DbCommit())
				cMsglog +=  I18N(STR0088 , {cPreft}) + "'"+JurSitGet(NX0->NX0_SITUAC)+"'"+CRLF
			EndIf

		Else
			cMsglog += I18N(STR0089 , {cPreft}) + "'"+JurSitGet(NX0->NX0_SITUAC)+"'"+CRLF //"- O lançamento esta vinculado na pré-fatura '#1' com situação "
			cMsglog += STR0090 +CRLF //"  e não pode ser devinculado automaticamente pelo update. "
			cMsglog += STR0091 + CRLF //"  Altere a situação da pré-fatura e execute novamente o update. "
			lRet := .F.
		EndIf

	Else
		cMsglog += I18N(STR0089 , {cPreft}) + "'"+JurSitGet(NX0->NX0_SITUAC)+"'"+CRLF //"- O lançamento esta vinculado na pré-fatura '#1' com situação "
		If !(NX0->NX0_SITUAC $ ('2|3'))
			cMsglog += STR0090 +CRLF //"  e não pode ser devinculado automaticamente pelo update. "
			cMsglog += STR0091 + CRLF //"  Altere a situação da pré-fatura e execute novamente o update. "
		EndIf
	EndIf

	aRet := {lRet, cMsglog}

EndIf

RestArea( aAreaNX0 )
RestArea( aArea )

Return aRet






//-------------------------------------------------------------------
/*/{Protheus.doc} TSTEQJ
Atualização do campo substituto ao campo NYP_DATAAL, campo NYP_DATALT
@author Marcelo Dente
@since 29/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TSTEQJ()
Local aSX3Area	:= Sx3->(GetArea())
Local aNUZEstr	:={}
Local aNUZDados	:={}
Local cTxtRet		:=""
dbSelectArea("SX3")
dbSetOrder(2)
If (SX3->(dbSeek("NYP_DATALT")))

	DbSelectArea("NYP")
	NYP->(dbGoTop())

	While NYP->(!Eof())
		If !(Empty(NYP->NYP_DATAAL))
			RecLock('NYP',.F.)
			SX3->(dbSeek("NYP_DATAAL"))
			If (SX3->X3_TIPO == 'C')
				If CToD(NYP->NYP_DATAAL+Right(Year2Str(NYP->NYP_DATAIN),2)) > NYP->NYP_DATAIN
					NYP->NYP_DATALT := IIF( CToD(LEFT(NYP->NYP_DATAAL,6) + Year2Str(NYP->NYP_DATAIN)) > Date(), Date(), CToD( LEFT(NYP->NYP_DATAAL,6) + Year2Str(NYP->NYP_DATAIN)))
					cTxtRet :=("NYP_DATALT "+STR0025+CRLF)
				Else
				NYP->NYP_DATALT := CToD(NYP->NYP_DATAAL+Right(Year2Str(NYP->NYP_DATAIN),2))
			Endif
		ElseIf SX3->X3_TIPO == 'D'
				NYP->NYP_DATALT := NYP->NYP_DATAAL
				cTxtRet +=("NYP_DATALT "+STR0025+CRLF)
		EndIf
			MsUnlock()
			DbSkip()
		Else
			DbSkip()
		EndIf
	End

	DbCloseArea()

	DelNUZ('NYP_DATAAL','001')
	cTxtRet +=("NYP_DATAAL " +STR0093+" "+STR0094+" 001"+CRLF)
	DelNUZ('NYP_DATAAL','003')
	cTxtRet +=("NYP_DATAAL " +STR0093+" "+STR0094+" 003"+CRLF)
	DelNUZ('NYP_DATAAL','004')
	cTxtRet +=("NYP_DATAAL " +STR0093+" "+STR0094+" 004"+CRLF)

//-----------------------------------------------------
//Adiciona NYP_DATALT nos assuntos que utilizam a NYP
//-----------------------------------------------------
	aNUZEstr	:= {"NUZ_FILIAL","NUZ_CAMPO","NUZ_DESCPO","NUZ_CTAJUR"}
	aNUZDados	:={}

	aAdd( aNUZDados, { xFilial("NYP"), 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '001' } )
	cTxtRet +=("NYP_DATAAL " +STR0095+" "+STR0094+" 001"+CRLF)
	aAdd( aNUZDados, { xFilial("NYP"), 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '003' } )
	cTxtRet +=("NYP_DATAAL " +STR0095+" "+STR0094+" 003"+CRLF)
	aAdd( aNUZDados, { xFilial("NYP"), 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '004' } )
	cTxtRet +=("NYP_DATAAL " +STR0095+" "+STR0094+" 004"+CRLF)

	AtuNUZ(aNUZEstr, aNUZDados)

	DbSelectArea("NQV")	//CAMPOS EXPORTACAO PERSONALIZAD
	NQV->(dbGoTop())

	While NQV->(!Eof())
		If ALLTRIM(NQV->NQV_CAMPO)=="NYP_DATAAL"
			RecLock('NQV',.F.)
			NQV->NQV_CAMPO := "NYP_DATALT"
			MsUnlock()
			DbSkip()
		Else
			DbSkip()
		EndIf
	End

	DbCloseArea()
	cTxtRet +=(STR0096+CRLF)
EndIf
RestArea(aSX3Area)


Return(cTxtRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DelNUZ(cCampo,cAssunto)
Apaga registro da NUZ
RUP_JURI

@param	cCampo 		- Campo a que será deletado
@param	cAssunto	- Assunto Jurídico do campo a ser deletado

@author Marcelo Araujo Dente
@since 17/06/15
@version 1.0
/*/
//-------------------------------------------------------------------

Function DelNUZ(cCampo,cAssunto)

DbSelectArea("NUZ")
DbSetOrder(1)

If DbSeek(xFilial('NUZ')+cAssunto+cCampo)
	RecLock('NUZ', .F.)
	dbDelete()
	MsUnlock()
EndIf

dbCommit()

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} AtuNUZ( aStruct, aDadosNUZ)
Atualiza NUZ
RUP_JURI

@param	aStruct 	- Estrutura dos campos que seram atualizados
@param	aDadosNUZ	- Conteudo dos campos que seram atualizados

@author Rafael Tenorio da Costa
@since 08/04/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function AtuNUZ( aStruct, aDadosNUZ)

	Local aArea		:= GetArea()
	Local aChave   	:= {}
	Local cChave   	:= ""
	Local cAlias   	:= "NUZ"
	Local nReg		:= 0
	Local nI		:= 0


	DbSelectArea("SX2")
	SX2->( DbSetOrder(1) )		//X2_CHAVE
	SX2->( dbSeek( cAlias ) )
	aChave := StrToArray( SX2->X2_UNICO, "+" )

	DbSelectArea( cAlias )
	( cAlias )->( dbSetOrder( 1 ) )

	For nReg := 1 To Len( aDadosNUZ )

		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNUZ[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next nI

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNUZ[nReg][nI] ) )
			Next nI
			MsUnLock()
		EndIf
	Next nReg

	RestArea( aArea )

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} TWANB7
Barra de processo para atualizar o conteudo do campo NX0_FATURA

@Return Nil

@author Luciano Pereira dos Santos
@since 19/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TWANB7()
Local aArea     := GetArea()
Local cMsgLog   := ""

oProcess := MsNewProcess():New( { || TWANB7a(@cMsgLog) }, STR0001, STR0021 , .F. ) //#"Atualização de Dados"  ##"Aguarde..."
oProcess:Activate()


RestArea( aArea )

Return cMsgLog


//-------------------------------------------------------------------
/*/{Protheus.doc} TWANB7
Update para atualizar o conteudo do campo NX0_FATURA

@Return cMsglog

@author Luciano Pereira dos Santos
@since 19/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TWANB7a(cMsgLog)

If NX0->(FieldPos('NX0_FATURA')) > 0
	oProcess:SetRegua1(NX0->(RecCount()))
	oProcess:SetRegua2(0)
	NX0->(DbSetOrder(1)) //NX0_FILIAL+NX0_COD+NX0_SITUAC
	Do While NX0->(!EOF())
		oProcess:IncRegua1( STR0097 + NX0->NX0_COD ) //"Pré-fatura: "
		If Empty(NX0->NX0_FATURA)
			RecLock("NX0",.F.)
			If NX0->NX0_SITUAC != "8"
				NX0->NX0_FATURA := "2"
			Else
				NX0->NX0_FATURA := Iif(J203IsFat(NX0->NX0_COD),"1","2")
			EndIf
			NX0->(MsUnlock())
		EndIf
		NX0->(DbSkip())
	EndDo
	NX0->(DbCommit())
Else
	cMsglog :=  I18N(STR0098 , {alltrim(Rettitle('NX0_FATURA'))})    //O campo #1 não foi pode ser criado, verifique se a atualização foi executada em modo exclusivo.
EndIf

Return cMsglog


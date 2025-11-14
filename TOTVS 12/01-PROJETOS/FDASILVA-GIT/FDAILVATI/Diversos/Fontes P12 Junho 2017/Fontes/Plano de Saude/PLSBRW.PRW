#INCLUDE "plsbrw.ch"
#INCLUDE "protheus.ch"

#define GD_INSERT	1
#define GD_UPDATE	2
#define GD_DELETE	4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Classe    ³ TBRWPLS    ³Autores³ Tulio Cesar-Microsiga VITORIA  ³ Data ³ 16.07.01 ³±±±
±±³          ³            ³       ³ Eduardo Motta-Microsiga MATRIZ ³      ³          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Classe desenvolvida com o objetivo de se utilizar varias GETDADOS     ³±±±
±±³          ³ no mesmo dialog, permanecendo a sintaxe e o modo de se utilizar       ³±±±
±±³          ³ semelhante..                                                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


um exemplo de uso desta classe podera ser encontrado no fonte PLSA360.PRW


PENDENCIA: Quanto edicao da GETDADOS por linha, se o campo tem F3 e tem um segundo retorno
           o campo nao esta recebendo o valor.

*/

STATIC lEnchoice := .F.
STATIC oObjBRG
                	
#include "TcBrowse.ch"
#include "MSObject.ch"
#include "plsmger.ch"
#include "colors.ch"
CLASS TBRWPLS
   DATA oBrowse
   DATA nQtdLin
   DATA aCpoObri
   DATA aCols
   DATA aHeader
   DATA aCampos
   DATA cTitBrw
   DATA aSemaf    
   DATA cFunIni
   DATA cAlias      
   DATA nOpc
   DATA cTitulo
   DATA aVetTrab
   DATA aVetNoFil
   DATA lAddLine
   DATA lInAddLine
   DATA lDelLine
   DATA cVldLIne
   DATA cVldDel
   DATA bGotFocus
   DATA bLostFocus
   DATA Cargo      // nesta propriedade se pode gravar qualquer tipo de dado que o desenvolvedor necessite (Caracter, Numerico, Data, Array, Objeto, etc)
   DATA bFilter
   DATA lFilter
   DATA aColsNoFil
   DATA aItColDel
   DATA oWnd
   DATA oPai
   DATA aOrigem
   DATA aRelac
   DATA bChange    
   DATA lAltered 
   DATA nOpcx                                                           
   DATA bAfterEdit
   DATA bBeforeEdit
   DATA bBeforeDialog
   DATA bLostFoPad
   DATA aButEsp
   DATA bBeforeAdd
   DATA bAfterAdd 
   DATA bMultaCols
   DATA bAftCancel
   DATA lAtuSVCOL 
   DATA lOrdColED
   DATA lConsFold
   DATA aFieldRO
   DATA bBeforAddC

   /*propriedade utilizada para informar quais campos de um item negado devem ser desconsiderados para permitir 
   inserir uma nova linha no grid de procedimento.
   Os campos devem ser separados por virgula.*/
   DATA cDescCmpo 
   
   /*propriedade utilizada para informar qual o nome do campo de status, que informa se o procedimento está aprovado ou negado, 
   esta variável será utilizada para verificar dentro do aHeader a posição desse campo que será utilizado em conjunto com o parâmetro cDeCampos*/
   DATA cCmpStat 
   
   METHOD New(nRow,nCol,nWidth,nHeigth,bLine,oWnd,bChange,bLDblClick,bRClick,oFont,cMsg,lUpdate,bWhen,lDesign,bValid,aHeaderBrw,aColsBrw,lSemafaro,cAlias,nOpc,cTitulo,aExpSem,cFunIni,bAdd,aVetTrab,cVldLine,cVldDel,bFilter,bAfterEdit,aButEsp,bMultaCols,bAftCancel,bBeforeDialog,lOrdColED,lConsFold,aFieldRO,lSx3User,aDifSize) CONSTRUCTOR
   METHOD VerExiData() CONSTRUCTOR
   METHOD EditRecord(cAlias,nOpc,cTitulo,nLinha,aColsEd,aHeaderEd,bAfterEdit,bMultaCols,bAftCancel,bBeforeDialog,aFieldRO,aRotinaNew,lOrdColED,lConsFold,aDifSize) CONSTRUCTOR
   METHOD AddLine() 											CONSTRUCTOR
   METHOD Linha() 												CONSTRUCTOR
   METHOD Atualiza() 											CONSTRUCTOR
   METHOD AddBlank() 											CONSTRUCTOR
   METHOD Refresh() 											CONSTRUCTOR
   METHOD ColDel() 												CONSTRUCTOR
   METHOD NotDel() 												CONSTRUCTOR
   METHOD RetCol(cColuna,aHeader) 								CONSTRUCTOR
   METHOD PLBlock(aColsEd,aHeaderEd,nLinha,aExpSem)				CONSTRUCTOR
   METHOD LinhaOK(lHelp)										CONSTRUCTOR
   METHOD TudoOK()												CONSTRUCTOR
   METHOD SEMOK()												CONSTRUCTOR
   METHOD Coluna(cNameCol)										CONSTRUCTOR
   METHOD PLRETPOS(cCampo,lHelp,aHead)							CONSTRUCTOR
   METHOD Grava(aChave,lForce)	   								CONSTRUCTOR
   METHOD SetArray(aArray)										CONSTRUCTOR
   METHOD Filtra(bFilter)										CONSTRUCTOR
   METHOD EndFilter(lInterface)									CONSTRUCTOR
   METHOD ForceRefresh()										CONSTRUCTOR
   METHOD ForceAtualiza() 											CONSTRUCTOR
   METHOD FieldGet(cCampo,nLine,aObsoleto)						CONSTRUCTOR
   METHOD FieldPut(cCampo,uValor,nLine,aObsoleto)				CONSTRUCTOR
   METHOD FieldPos(cCampo,aObsoleto)             				CONSTRUCTOR
   METHOD Consiste(oGet,aCamp1,aCamp2)							CONSTRUCTOR
   METHOD IsDeleted(nLine)										CONSTRUCTOR
   METHOD ChkDel()          									CONSTRUCTOR
   METHOD RetAcols()          									CONSTRUCTOR
   METHOD BrwSeek(nOrdem,cChave)          						CONSTRUCTOR
   METHOD SetPos(nPos)          								CONSTRUCTOR
   METHOD Recno()
                   
ENDCLASS

METHOD New(nRow,nCol,nWidth,nHeigth,bLine,oWnd,bChange,bLDblClick,bRClick,oFont,cMsg,lUpdate,bWhen,lDesign,;
           bValid,aHeaderBrw,aColsBrw,lSemafaro,cAlias,nOpc,cTitulo,aExpSem,cFunIni,bAdd,aVetTrab,cVldLine,;
           cVldDel,bFilter,bAfterEdit,aButEsp,bMultaCols,bAftCancel,bBeforeDialog,lOrdColED,lConsFold,aFieldRO,lSx3User,aDifSize) CLASS TBRWPLS
           
LOCAL nInd		:= 0
LOCAL nTamanho	:= 0
LOCAL nI		:= 0
LOCAL nOpcGD    := K_Visualizar
LOCAL nSize		:= 0
LOCAL cExp		:= ""
LOCAL cType     := ""
LOCAL cTitle	:= ""
LOCAL cPict		:= ""
LOCAL aColsSave := {}
LOCAL aHeadSave := {}
LOCAL oColCor   := NIL
LOCAL oBrowse   := NIL
LOCAL bLineAdd  := NIL
LOCAL bBakDelete:= NIL

PRIVATE aRotina :=      { 	{ "",'AxPesqui' , 0 ,K_Pesquisar },; // Pesquisar
							{ "",'AxPesqui' , 0 ,K_Visualizar},;
							{ "",'AxInclui' , 0 ,K_Incluir   },;
							{ "",'AxAltera' , 0 ,K_Alterar   },;
							{ "",'AxDeleta' , 0 ,K_Excluir   }}

If Type("N") # "N"
   PUBLIC  n := 1
EndIf   

DEFAULT cTitulo    		:= ""
DEFAULT cAlias     		:= Alias()
DEFAULT lSemafaro  		:= .F.
DEFAULT bLine      		:= nil
DEFAULT bChange    		:= {||.t.}
DEFAULT bRClick    		:= nil
DEFAULT oFont      		:= AdvFont
DEFAULT cMsg       		:= nil
DEFAULT bWhen      		:= nil
DEFAULT bValid     		:= nil
DEFAULT aExpSem    		:= {}
DEFAULT cVldLine   		:= "AllWaysTrue()"
DEFAULT cVldDel    		:= "AllWaysTrue()"
DEFAULT bAfterEdit 		:= {|| }
DEFAULT bMultaCols 		:= {|| }
DEFAULT bAftCancel 		:= {|| }
DEFAULT bBeforeDialog	:= {|| }
DEFAULT ::lAtuSVCOL		:= .T.
DEFAULT lOrdColED		:= .F.
DEFAULT lConsFold		:= .T.
DEFAULT aFieldRO		:= {}
DEFAULT lSx3User		:= .T.
DEFAULT aDifSize		:= {}

If !("(" $ cVldLine)
   cVldLine := AllTrim(cVldLine)+"()"
EndIf

cVldLine := AllTrim(cVldLine)   
If !("(" $ cVldDel)
   cVldDel := AllTrim(cVldDel)+"()"
EndIf

cVldDel := AllTrim(cVldDel)

n := 1

DEFAULT bLDblClick := {|| ::EditRecord(cAlias, If( ::oBrowse:oBrowse:nAt>::nQtdLin .And. nOpc <> K_Incluir, K_Incluir, nOpc ), cTitulo, ::Linha(), ::oBrowse:aCols, ::oBrowse:aHeader, bAfterEdit, bMultaCols, bAftCancel, bBeforeDialog, ::aFieldRO,,lOrdColED,lConsFold,lSx3User,aDifSize) } 
DEFAULT cFunIni    := "AllWaysTrue()"

::aButEsp  		:= If(ValType(aButEsp)=="A",aClone(aButEsp),{})
::aCols    		:= aClone(aColsBrw)
::aHeader  		:= aClone(aHeaderBrw)
::aVetTrab 		:= aClone(aVetTrab)
::cAlias   		:= cAlias
::nOpc     		:= nOpc
::cTitulo  		:= cTitulo
::cVldLine 		:= cVldLine
::cVldDel  		:= cVldDel
::bGotFocus  	:= {||.T.}   
::bLostFocus 	:= {||.T.}
::lFilter    	:= .F.
::bFilter    	:= bFilter
::aColsNoFil 	:= {}
::aItColDel  	:= {}
::oWnd       	:= oWnd
::bChange    	:= bChange
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Geraldo Felix, para o :grava() entender a exclusao!						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
::lAltered   	:= Iif( nOpc <> K_Excluir, .F., .T. )
::bAfterEdit 	:= bAfterEdit
::bMultaCols 	:= bMultaCols
::bAftCancel 	:= bAftCancel
::lOrdColED		:= lOrdColED
::lConsFold		:= lConsFold
::aFieldRO		:= aFieldRO
::bBeforeDialog := bBeforeDialog
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ preenche aVetTrab com o mesmo tamanho do aCols.							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(::aVetTrab) # "A" 
   ::aVetTrab := {}
EndIf

::aVetTrab := aSize(::aVetTrab,Len(::aCols))
For nInd := 1 to Len(::aCols)
   If ::aVetTrab[nInd] == NIL
      ::aVetTrab[nInd] := 0
   EndIf
Next

If nOpc == K_Incluir .or. nOpc == K_Alterar   .or. nOpc == 6   //Item nOpc == 6 foi adicionado para os itens de copiar sem esse tartamento nao podemos adicionar itens nas guias
   ::lAddLine := .T.
   ::lDelLine := .T.
Else
   ::lAddLine := .F.
   ::lDelLine := .F.
   ::cVldDel  := "!AllWaysTrue()"
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Help(" ",1,"MLIBDADOS",,"Alias : "+cAlias,4,1)						³
//³ foi retirado porque vai ter caso que o analista vai desabilitar 	³
//³ a exibicao de um folder pelo cNivel x3_nivel e realmente			³
//³ nao vai ter aHeader para um browse...								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(::aCols) == 0 .Or. Len(::aHeader) == 0
   Return
Endif

If ValType(::aCols[1,Len(::aHeader)+1]) <> "L"
   Help(" ",1,"MLIBDADDL")
   Return
Endif   

If lSemafaro .And. Len(aExpSem) == 0
   Help(" ",1,"MLIBSEMAF")
   Return
Endif   

::aCpoObri := {}
SX3->(DbSetOrder(2))
For nInd := 1 To Len(::aHeader)
    If SX3->(DbSeek(AllTrim(::aHeader[nInd,2]))) 
       If SX3->X3_CONTEXT <> "V" 
          If FindFunction("PlsObrig") .and. PLSObrig(SX3->X3_OBRIGAT,SX3->X3_RESERV)
             aadd(::aCpoObri,AllTrim(::aHeader[nInd,2]))
          Endif
       Endif   
    Endif      
Next    

::cFunIni := cFunIni
::Filtra(::bFilter,.t.,aColsBrw)

If nOpc = K_Visualizar
   ::oBrowse := MsNewGetDados():New(nRow,nCol,nHeigth,nWidth,nOpcGD,,/*TudoOk*/,,,/*freeze*/,120,/*fieldok*/,/*superdel*/,/*delok*/,oWnd,aHeaderBrw,aColsBrw)
Else
   ::oBrowse := MsNewGetDados():New(nRow,nCol,nHeigth,nWidth,GD_INSERT+GD_DELETE,,/*TudoOk*/,,,/*freeze*/,120,/*fieldok*/,/*superdel*/,/*delok*/,oWnd,aHeaderBrw,aColsBrw)
EndIf   

::oBrowse:oBrowse:bGotFocus  	:= {||::Filtra(::bFilter),/*::oBrowse:aHeader:=::aHeader,*/::oBrowse:aCols:=aClone(::aCols),n:=::Linha(), ::oBrowse:oBrowse:lDisablePaint := .F.,  Eval(::bGotFocus,::oBrowse:oBrowse)} //Acerto juan
::oBrowse:oBrowse:bLostFocus 	:= {||::oBrowse:oBrowse:lDisablePaint := .F., /*::aHeader:=aClone(aHeader),*/::aCols:=aClone(::oBrowse:aCols),Eval(::bLostFocus,SELF),::EndFilter()}
::oBrowse:oBrowse:Default()
::oBrowse:oBrowse:bLDblClick 	:= {|| If( ValType(::bBeforeEdit)=="B", Eval(::bBeforeEdit) ,.T. ), Eval(bLDblClick), If( ValType(::bAfterAdd)=="B", Eval(::bAfterAdd) ,.T. ) }
::oBrowse:oBrowse:bAdd       	:= {||::AddLine()}
::oBrowse:oBrowse:bChange    	:= {||Eval(::bChange)}
::oBrowse:nMax               	:= Len(::aCols)+5
bBakDelete 						:= ::oBrowse:oBrowse:bDelete
::oBrowse:oBrowse:bDelete 		:= {||::lAltered:=.T.,,Eval(bBakDelete),::ChkDel(),::aCols := aClone(::oBrowse:aCols)}
::EndFilter()

oBrowse				:=::oBrowse
::oBrowse:bDelOk 	:= {||&cVldDel}
::nQtdLin 			:= If(nOpc==K_Incluir .Or. Len(::aVetTrab)==0,0,Len(::aCols))
::cTitBrw 			:= cTitulo
::aSemaf  			:= aExpSem                   

For nInd := 1 To Len(::oBrowse:aHeader)
   ::oBrowse:aHeader[nInd,9] := ""
Next

Return Self
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ EditRecord ³ Autor ³ Tulio Cesar/Eduardo ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Method de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD EditRecord(cAlias,nOpc,cTitulo,nLinha,aColsEd,aHeaderEd,bAfterEdit,bMultaCols,bAftCancel,bBeforeDialog,aFieldRO,aRotinaNew,lOrdColED,lConsFold,lSx3User,aDifSize) CLASS TBRWPLS
LOCAL aOldArea 			:= GetArea()
LOCAL nI,nJ				:= 0
LOCAL nInd     			:= 0 
LOCAL nFor				:= 0
LOCAL nOpca				:= 0
LOCAL nPosicao			:= 0
LOCAL nOpcao   			:= nOpc
LOCAL cCampo			:= ""
LOCAL lReturn 			:= .F.
LOCAL lFlag     		:= .F.
LOCAL lBakInclui 		:= If(Type("INCLUI")=="L",INCLUI,NIL)
LOCAL aCampos2  		:= {}                                                     
LOCAL aCamposOrd		:= NIL
LOCAL aFolder			:= NIL
LOCAL aButtons  		:= aClone(::aButEsp)                                     
LOCAL aCposMemo 		:= {}
LOCAL aSvCols   		:= aClone(::oBrowse:aCols)  
LOCAL aRetAux			:= {}
LOCAL nA                := 0
LOCAL nB                := 0
LOCAL nC                := 0
LOCAL nD                := 0
LOCAL nE                := 0
LOCAL nF                := 0
LOCAL nG                := 0
LOCAL nH                := 0

DEFAULT bMultaCols 		:= {|| }
DEFAULT bAftCancel 		:= {|| }
DEFAULT bBeforeDialog 	:= {|| }
DEFAULT aFieldRO 		:= {}
DEFAULT aRotinaNew 		:= {}
DEFAULT aDifSize        := {}
DEFAULT lOrdColED		:= .F.
DEFAULT lConsFold		:= .T.
DEFAULT lSx3User		:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PRIVATE...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oEncPLS
PRIVATE aGets[0]
PRIVATE aTela[0][0]
PRIVATE oDlg        
PRIVATE aRotina 	:= {	{	STR0001 , '' , 0 ,K_Pesquisar  },;  //"Pesquisar"
                        	{  	STR0002 , '' , 0 ,K_Visualizar },;  //"Visualizar"
         					{ 	STR0003 , '' , 0 ,K_Incluir    },;  //"Incluir"
							{ 	STR0004	, '' , 0 ,K_Alterar    },;  //"Alterar"
							{ 	STR0005	, '' , 0 ,K_Excluir    },;  //"Excluir"
							{ 	STR0015, '' , 0 ,K_Incluir     }}   //"Copiar"

PRIVATE aCols 	:= ::aCols
PRIVATE aHeader := aClone(::aHeader)
								

If Len(aRotinaNew) == 0
   aRotinaNew := aClone(aRotina)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Titulo da Enchoice...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo 	+= " - " + aRotinaNew[nOpc,1]
lRefresh 	:= .T.
lEnchoice 	:= .T.

If  ::lInAddLine = Nil
	::lInAddLine := .F.
Endif

If ! ::lInAddLine
	N := ::oBrowse:oBrowse:nAt
Endif

If ValType(::bBeforeEdit) == "B"
	Eval(::bBeforeEdit)
EndIf

// Layout Protheus V12
If Val(GetVersao(.F.)) == 12	
	If len(aDifSize) > 0
		Iif(!Empty(aDifSize[1]),nA := aDifSize[1],nA := 008.2)
		Iif(!Empty(aDifSize[2]),nB := aDifSize[2],nB := 010.3)
		Iif(!Empty(aDifSize[3]),nC := aDifSize[3],nC := 042)
		Iif(!Empty(aDifSize[4]),nD := aDifSize[4],nD := 110)
		Iif(!Empty(aDifSize[5]),nE := aDifSize[5],nE := 030)
		Iif(!Empty(aDifSize[6]),nF := aDifSize[6],nF := 000)
		Iif(!Empty(aDifSize[7]),nG := aDifSize[7],nG := 255.5)
		Iif(!Empty(aDifSize[8]),nH := aDifSize[8],nH := 395.7)
	Else
		nA := 008.2
		nB := 010.3 
		nC := 042 
		nD := 110  
		nE := 030//Linha
		nF := 000 //Coluna
		nG := 255.5//altura
		nH := 395.7//largura
	EndIf
EndIf

If Val(GetVersao(.F.)) <= 11	
	If len(aDifSize) > 0
		Iif(!Empty(aDifSize[1]),nA := aDifSize[1],nA := 008.2)
		Iif(!Empty(aDifSize[2]),nB := aDifSize[2],nB := 010.3)
		Iif(!Empty(aDifSize[3]),nC := aDifSize[3],nC := 036 )
		Iif(!Empty(aDifSize[4]),nD := aDifSize[4],nD := 100.3)
		Iif(!Empty(aDifSize[5]),nE := aDifSize[5],nE := 014)
		Iif(!Empty(aDifSize[6]),nF := aDifSize[6],nF := 001)
		Iif(!Empty(aDifSize[7]),nG := aDifSize[7],nG := 197)
		Iif(!Empty(aDifSize[8]),nH := aDifSize[8],nH := 355)
	Else
		nA := 008.2
		nB := 010.3 
		nC := 036 
		nD := 100.3  
		nE := 014
		nF := 001
		nG := 197 
		nH := 355 
	EndIf
EndIf	

DEFINE MSDIALOG oDlg TITLE cTitulo FROM nA,nB TO nC,nD OF GetWndDefault()    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona area browseada....                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
aCampos := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ antes se verifica se todos os campos obrigatorios estao preenchidos ³
//³ caso nao esteja e tenha sido passado como alteracao sera' mudado 	³
//³ para INCLUSAO														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 // 4=Alteracao
   For nInd := 1 To Len(aHeaderEd)
       If CpoObri(aHeaderEd[nInd,2]) .and. Empty(aColsEd[nLinha,nInd])
          nOpc := 3
          INCLUI := .T.
          Exit
       EndIf
   Next
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera dados para a memoria...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aHeaderEd)
	If Subs(aHeaderEd[nInd,3],1,4) <> "@BMP" .And. Len(aColsEd) >= nLinha
		
		If nOpc == K_Visualizar .And. aHeaderEd[nInd,8] == "M"
			aadd(aCposMemo,AllTrim(aHeaderEd[nInd,2]))
		Endif
		
		aadd(aCampos,AllTrim(aHeaderEd[nInd,2]))
		If nOpc == 3
			If ( aHeaderEd[nInd,10] == "V" ) .Or. ( CpoObri(aHeaderEd[nInd,2]) .and. Empty(aColsEd[nLinha,nInd]) )
				M->&(aHeaderEd[nInd,2]) := CriaVar(aHeaderEd[nInd,2])
			Else
				M->&(aHeaderEd[nInd,2]) := aColsEd[nLinha,nInd]
			EndIf
		Else
			If ( aHeaderEd[nInd,10] == "V" ) .Or. ( CpoObri(aHeaderEd[nInd,2]) .and. Empty(aColsEd[nLinha,nInd]) )
				M->&(aHeaderEd[nInd,2]) := CriaVar(aHeaderEd[nInd,2])
			Else
				M->&(aHeaderEd[nInd,2]) := aColsEd[nLinha,nInd]
			EndIf
		EndIf
	Endif
Next

If  ::aCampos # Nil
	aCampos := aClone(::aCampos)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                   ³
//³ Caso todos os campos obrigatorios nao esteja preenchido exibo o     ³
//³ msmget como inclusao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao <> K_Visualizar
   lFlag := .F.
   For nInd := 1 To Len(::aCpoObri)
       cCampo   := AllTrim(::aCpoObri[nInd])
       nPosicao := ::PLRETPOS(cCampo,.F.,aHeaderEd)

       If Empty(aColsEd[nLinha,nPosicao])
          lFlag := .T.                                                                                
          Exit
       Endif
   Next   

   If lFlag
      nOpcao := K_Incluir    
   Endif
Endif                    

If nOpcao == K_Visualizar
   If Len(aCposMemo) == 0
      aCampos2 := {}
   Else
      aCampos2 := aClone(aCposMemo)
   Endif   
Else
   aCampos2 := aClone(aCampos)
Endif

nOpcao := ( if(nOpcao==K_Visualizar,K_Alterar,nOpcao) )

::nOpcx := nOpcao

If Len(aCampos) == 0
   MsgInfo(STR0008) //"Nao-conformidade method EditRecord"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando for exclusão e utilizado o recno mais na maioria das vezes a tabela nao esta posicionada ³
//³ como para todos os casos os M-> ja estao carregados vai ser mostrado na exclusao igual a uma    ³
//³ visualização																				    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao == K_Excluir
   nOpcao :=  K_Visualizar
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos somente leitura podem ser passados                                                    	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aFieldRO) > 0 .And. Len(aCampos2) > 0
   For nInd := 1 To Len(aFieldRO)
       nFor := Ascan(aCampos2,{|x| alltrim(x) == AllTrim(aFieldRO[nInd])})
       If nFor > 0
          aCampos2[nFor] := ""
       Endif
   Next
Endif            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se vai considerar a ordem enviada no aHeader ou ordem do SX3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lOrdColED
   aRetAux 		:= PLSORDFIE(cAlias,aCampos,aCampos2,lConsFold,If(Funname()="PLSA094B",If(lCopyGui,.T.,.F.),.F.))
   aCamposOrd 	:= aRetAux[1]
   aFolder	  	:= aRetAux[2]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve desconsiderar os campos de usuario			 									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSx3User
	aAdd(aCampos,"NOUSER")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MsMGet																							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEncPLS := MSMGet():New(cAlias,Recno(),nOpcao,,,,aCampos,{nE,nF,nG,nH},aCampos2,,,,,oDlg,,,.F.,,,,aCamposOrd, aFolder, .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Remonta dados para os campos virtuais...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aHeaderEd)
    If aHeaderEd[nInd,10] == "V" .And. Subs(aHeaderEd[nInd,3],1,4) <> "@BMP"
       M->&(aHeaderEd[nInd,2]) := If(nOpc==2 .And. Empty(aColsEd[nLinha,nInd]),CriaVar(aHeaderEd[nInd,2]),aColsEd[nLinha,nInd])
    Endif   
Next                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para ajustar o caso quando tiver somente 1 campo e ser executado    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsBut(oDlg)

Eval(bBeforeDialog,nLinha,aHeaderEd,aColsEd,Self,oEncPLS)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,{|| nOpca := 1,If((Obrigatorio(aGets,aTela) .and. &(::cVldLine) ),oDlg:End(),(nOpca:=3,.F.))},{|| nOpca := 3,oDlg:End()},.F.,aButtons)

If lBakInclui # NIL
   INCLUI := lBakInclui
EndIf   

lEnchoice := .F.
For nI := 1 to Len(::aCols)
	For nJ := 1 to Len(::aHeader)
    	If !(::aCols[nI,nJ] == aColsEd[nI,nJ])
        	aColsEd[nI,nJ] := ::aCols[nI,nJ] 
        EndIf
    Next
Next                          

If 	nOpca == K_OK
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza dados no TBRWPLS quando for inclusao ou alteracao...       ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Eval(bAfterEdit,nLinha,aHeaderEd,aColsEd,Self)
    
    If nOpcao == K_Incluir .Or. nOpcao == K_Alterar
       For nInd := 1 To Len(aHeaderEd)
           If ( ::lAltered == .F.  ) .And. ;
              ( Subs(aHeaderEd[nInd,3],1,4) <> "@BMP" ) .And. ;            
              !( aColsEd[nLinha,nInd] == M->&(aHeaderEd[nInd,2]) )
              ::lAltered := .T.
           Endif                      
           If Subs(aHeaderEd[nInd,3],1,4) <> "@BMP"
              aColsEd[nLinha,nInd] := M->&(aHeaderEd[nInd,2])
           Endif   
       Next
       ::aCols   := aColsEd
       ::oBrowse:nMax := Len(::aCols)+5
    Endif   
    
    Eval(bMultaCols,nLinha,aHeaderEd,aColsEd,Self)
    
    lReturn := .T.
Else
    aColsEd 		:= aClone(aSvCols)
	::aCols 		:= aClone(aSvCols)
	::oBrowse:aCols	:= aClone(aSvCols)
	::oBrowse:SetArray(aSvCols)
	     
	If n <= Len(aSvCols) // Restaura a linha que estava posicionada, se for possível.
		::oBrowse:oBrowse:nAt := n	
		
	Elseif Len(aSvCols) > 0 // Se não for possivel, verifica se a matriz ainda é valida e se for válida, posiciona na primeira linha.
		::oBrowse:oBrowse:nAt := 1
		
	Endif
	::oBrowse:Refresh()

	Eval(bAftCancel,nLinha,aHeaderEd,aColsEd,Self)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area antiga...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aOldArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do metodo editrecord...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lReturn)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ AddLine    ³ Autor ³ Tulio Cesar/Eduardo ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Method de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD AddLine() CLASS TBRWPLS
LOCAL nI, nJ 		:= 0
LOCAL nTotCol   	:= 0
LOCAL nInd			:= 0
LOCAL nLinhas 		:= Len(::oBrowse:aCols)
LOCAL lFlag   		:= .T.                 
LOCAL cFuncao 		:= ::cFunIni
LOCAL lOK           := .T.
LOCAL aSvColAdd 	:= {}
LOCAL aSvCols       := {}
PRIVATE nLinSetPos	:= 1
PRIVATE aRotina 	:=  { 	{ "",'AxPesqui' , 0 ,K_Pesquisar },; // Pesquisar
							{ "",'AxPesqui' , 0 ,K_Visualizar},;
							{ "",'AxInclui' , 0 ,K_Incluir   },;
							{ "",'AxAltera' , 0 ,K_Alterar   },;
							{ "",'AxDeleta' , 0 ,K_Excluir   } }
							
PRIVATE Inclui 		:= .T.
PRIVATE aCols 		:= ::aCols
PRIVATE aHeader 	:= aClone(::aHeader)								

DEFAULT ::lAtuSVCOL 	:= .T.

If !::lAddLine
   Return(.F.)
Endif 
  
If ! ::LinhaOK()
   Return(.F.)
Endif   

While .T.
   ::lInAddLine := .T.
   aSvCols   	:= aClone(::oBrowse:aCols)
   
   aadd(::oBrowse:aCols,{})
   
   n := Len(::oBrowse:aCols)

   If ValType(::bBeforeAdd) == "B"
      Eval(::bBeforeAdd)
   EndIf
      
   For nInd :=  1 To Len(::aHeader)+1
       If nInd <= Len(::aHeader) 
          If     ::aHeader[nInd,8] == "C"
                 aadd(::oBrowse:aCols[Len(::oBrowse:aCols)],Space(::aHeader[nInd,4]))
          ElseIf ::aHeader[nInd,8] == "D"                        
                 aadd(::oBrowse:aCols[Len(::oBrowse:aCols)],ctod(""))
          ElseIf ::aHeader[nInd,8] == "N"                        
                 aadd(::oBrowse:aCols[Len(::oBrowse:aCols)],0)                       
          Else
                 aadd(::oBrowse:aCols[Len(::oBrowse:aCols)],nInd)                                        
          Endif       
       Else
          aadd(::oBrowse:aCols[Len(::oBrowse:aCols)],.F.)                                               
       Endif   
   Next
   
   For nInd :=  1 To Len(::aHeader)+1      
      If nInd <= Len(::aHeader)
         ::oBrowse:aCols[Len(::oBrowse:aCols),nInd] := CriaVar(::aHeader[nInd,2],.T.)
      Else
         ::oBrowse:aCols[Len(::oBrowse:aCols),nInd] := .F.
      Endif   
   Next                  
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ deixar assim mesmo - EDUARDO MOTTA 16/10/2001					   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   &(cFuncao)(,,,)

   If ValType(::bBeforAddC) == "B"
      Eval(::bBeforAddC)
   EndIf
   
   lOK := ::EditRecord(::cAlias, 3 ,::cTitulo,Len(::oBrowse:aCols),Aclone(::oBrowse:aCols),::aHeader,::bAfterEdit,::bMultaCols,::bAftCancel,::bBeforeDialog,::aFieldRO,,::lOrdColED,::lConsFold)

   If ! lOK
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Por Eduardo Motta - No Protheus 8, quando cancela o EDITRECORD 			  ³
	  //³ o tratamento que era feito para versoes anteriores (ap7/ap6) nao funcionava ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If FindFunction("PlsGetVersao") .And. PlsGetVersao() >= 8
         n:=Len(aSvCols)
         For nI := 1 to n
         	For nJ := 1 to Len(::aHeader)
         		If ::aCols[nI,nJ] <> aSvCols[nI,nJ]
         			aSvCols[nI,nJ] := ::aCols[nI,nJ] 
         		EndIf
         	Next
      	 Next
         ::aCols 				:= aClone(aSvCols)   
         ::oBrowse:aCols 		:= aClone(aSvCols)   
         ::oBrowse:SetArray(aSvCols)   
         ::oBrowse:oBrowse:nAt := Len(::oBrowse:aCols)
         ::oBrowse:Refresh()
         exit
      Else
         ::oBrowse:aCols 	:= aClone(aSvCols)
         n       		  	:= Len(::oBrowse:aCols)       
         ::aCols			:= ::oBrowse:aCols
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 //³ Geraldo Felix Junior														 ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	 If ValType(::bFilter) == "B"
			::Filtra(::bFilter)
			::SetPos(nLinSetPos)			
		 Endif
		 
         Exit
      EndIf   
   Else

      oobj 		:= SELF
      aSvColAdd := {}
      nTotCol 	:= Len(::aCols)
      
      For nI := 1 to Len(::aCols[nTotCol])
         AaDd(aSvColAdd,::aCols[nTotCol,nI])
      Next  
      
      ::oBrowse:aCols 	:= aClone(aSvCols)
      ::oBrowse:AddLine()
      ::lAltered 		:= .T.

      For nI := 1 to Len(::oBrowse:aCols[nTotcol])
         ::oBrowse:aCols[nTotCol,nI] := aSvColAdd[nI]
      Next
      ::oBrowse:Refresh()
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ inclui 0 no vettrab indicando que e' um registro novo						  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aadd(::aVetTrab,0)
      
      If ValType(::bAfterAdd) == "B"
         Eval(::bAfterAdd)
      EndIf

   EndIf

EndDo                 
::lInAddLine := .F.
Return(lFlag)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ AddBlank   ³ Autor ³ Tulio Cesar         ³ Data ³ 06.03.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Method de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD AddBlank() CLASS TBRWPLS
LOCAL nInd	:= 0

aadd(::aCols,{})

For nInd :=  1 To Len(::aHeader)+1
    If nInd <= Len(::aHeader)
       If     ::aHeader[nInd,8] == "C"  
              aadd(::aCols[Len(::aCols)],Space(::aHeader[nInd,4]))  
       ElseIf ::aHeader[nInd,8] == "D"                          
              aadd(::aCols[Len(::aCols)],ctod(""))  
       ElseIf ::aHeader[nInd,8] == "N"                         
              aadd(::aCols[Len(::aCols)],0)                        
       Else                                        
              aadd(::aCols[Len(::aCols)],nInd)                                         
       Endif                                         
    Else                                              
       aadd(::aCols[Len(::aCols)],.F.)                                                
    Endif                                               
Next                                                    

For nInd :=  1 To Len(::aHeader)+1
    If nInd <= Len(::aHeader)
       ::aCols[Len(::aCols),nInd] := CriaVar(::aHeader[nInd,2],.T.)
    Else
       ::aCols[Len(::aCols),nInd] := .F.
    Endif   
Next                  

::oBrowse:aCols := aClone(::aCols)
aadd(::aVetTrab,0)
n := Len(::aCols)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Linha      ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Atualizacao: Eduardo Motta 27/08/2003
Motivo: Testar antes se o dialog da getdados ainda esta ativo, caso ja tenha sido fechada linha retornada e' 1
/*/

METHOD Linha() CLASS TBRWPLS
LOCAL nLine := 1        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tulio 27-11-2003 esse novo Valtype evita a NC que dava variavel nao e objeto..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(::oBrowse) == "O"
   If ValType(::oBrowse:oBrowse) == "O"
      nLine := ::oBrowse:oBrowse:nAt
   EndIf
Endif   
Return(nLine)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Atualiza   ³ Autor ³ Tulio Cesar/Eduardo ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD Atualiza(lFocusBrow) CLASS TBRWPLS
LOCAL lFilter 		:= ::lFilter
DEFAULT lFocusBrow  := .T. //ESTE PARAMETRO DEFINE SE APOS A EXECUCAO DO ATUALIZA O SISTEMA VAI LEVAR O FOCO PARA O BROWSE QUE ESTA SENDO REFRESCADO
If !lFilter
   ::Filtra()
EndIf
::oBrowse:SetArray(::aCols)
If ::oBrowse:oBrowse:nAt > Len(::aCols)
   ::oBrowse:oBrowse:nAt := 1
EndIf
::oBrowse:Refresh()
If !lFilter
   ::EndFilter()
EndIf
::lAltered := .T.

//getdados																	  
If !IsInCallStack("ForceAtualiza") .and. lFocusBrow
	::oBrowse:oBrowse:SetFocus()
Endif

Return


METHOD SetPos(nPos) CLASS TBRWPLS

	If nPos <= Len(::oBrowse:aCols)
		
		if valType(::oBrowse:oBrowse) == 'O'	
	   		::oBrowse:oBrowse:nAt := nPos
			::oBrowse:Refresh()
		else
			ConOut("SetPos - Error")
	   	endIf
	   		
	EndIf

Return

METHOD Recno() CLASS TBRWPLS
Return(::aVetTrab[::Linha()])
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Refresh    ³ Autor ³ Eduardo Motta       ³ Data ³ 16.08.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD Refresh() CLASS TBRWPLS
::Atualiza()
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ColDel     ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD ColDel() CLASS TBRWPLS
Return(Len(::aHeader)+1)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ NotDel     ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD NotDel() CLASS TBRWPLS
lFlag := !::aCols[::oBrowse:oBrowse:nAt,Len(::aHeader)+1]
Return(lFlag)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ RetCol     ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD RetCol(cColuna,aObsoleto) CLASS TBRWPLS
LOCAL nColuna := ::PLRETPOS(cColuna,.F.,::aHeader)
Return(nColuna)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLBLOCK    ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD PLBlock(aColsEd,aHeaderEd,nLinha,aExpSem) CLASS TBRWPLS
LOCAL nColuna	:= 0
LOCAL nInd      := 0
LOCAL cExp 		:= ""
LOCAL bBlock   	:= ""
LOCAL cValue    := ""
LOCAL lFlag		:= .F.

For nInd := 1 To Len(aExpSem)
    nColuna := ::RetCol(::aHeader[::RetCol(aExpSem[nInd,1]),2],aHeaderEd)
    cExp    := cExp +  "aCols["+AllTrim(Str(nLinha))+","+AllTrim(Str(nColuna))+"] "+aExpSem[nInd,2]
    cValue  := aExpSem[nInd,3]
    If     ValType(cValue) == "C"
       cExp += cValue
    ElseIf ValType(cValue) == "N"
       cExp += AllTrim(Str(cValue))
    ElseIf ValType(cValue) == "D"
       cExp += 'ctod("'+dtoc(cValue)+'")'
    Endif   
    cExp    := cExp + " .And. "
Next                  

cExp := Subs(cExp,1,Len(cExp)-6)

bblock := &("{ || "+cExp+"}")

lFlag := !Eval(bBlock)

Return(lFlag)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ LinhaOK    ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD LinhaOK(lHelp,nLinha,aColRea) CLASS TBRWPLS
LOCAL nInd		:= 0
LOCAL nAscan  	:= 0
LOCAL lFlag 	:= .T.  
LOCAL aCampos 	:= {}
DEFAULT lHelp 	:= .T.  
DEFAULT nLinha  := ::oBrowse:oBrowse:nAt
DEFAULT aColRea := ::aCols

If aColRea[nLinha,Len(::aHeader)+1]
   Return(.T.)
Endif                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Otimizacao - Daher															  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(::aCpoObri)
	If (nAscan := Ascan(::aHeader,{|a| a[2] $ AllTrim(::aCpoObri[nInd]) })) > 0
    	
      /*propriedade utilizada para informar quais campos de um item negado devem ser desconsiderados para permitir 
   		inserir uma nova linha no grid de procedimento.
   		Os campos devem ser separados por virgula.*/
        If !EMPTY(::cDescCmpo) .AND. !AllTrim(::aCpoObri[nInd]) $ ::cDescCmpo   	
    	
    	If Empty(aColRea[nLinha,nAscan])
          lFlag := .F.
          aadd(aCampos,{AllTrim(::aHeader[nAscan,2]),AllTrim(::aHeader[nAscan,1])})
       Endif                                                
        EndIf 
    Endif   
Next                

If ! lFlag .And. lHelp
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Implementacao Tulio Cesar em 06.01.2004... exibir os campos obrigatorios que  ³
	//³ ainda nao foram digitados													  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	PLSCRIGEN(aCampos,{ {STR0009,"@C",50},{STR0010,"@C",100} },STR0011+"   "+STR0012+" [ "+::cTitulo+" ]") //"Campo"###"Descricao"###"Existem campos obrigatorios que nao foram informados."###"Verifique no Browse"
Endif   

Return(lFlag)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ TudoOK     ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD TudoOK(lMsg,cDeCampos) CLASS TBRWPLS 
LOCAL nInd		:= 0
LOCAL nCont		:= 0
LOCAL nAscan  	:= 0
LOCAL lFlag   	:= .T.
LOCAL aCampos 	:= {}
DEFAULT lMsg  	:= .T.
DEFAULT cDeCampos := "" 

For nCont := 1 To Len(::aCols)
    If ::aCols[nCont,::ColDel()]
       Loop
    EndIf   
    
    If ! ::aCols[::oBrowse:oBrowse:nAt,::ColDel()]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Otimizacao - Daher															  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd := 1 To Len(::aCpoObri)
			If (nAscan := Ascan(::aHeader,{|a| a[2] $ AllTrim(::aCpoObri[nInd]) })) > 0
		       
		       /*cDeCampos - variável utilizada para informar quais campos de um item negado devem ser desconsiderados para permitir 
   			   inserir uma nova linha no grid de procedimento.
   			   Os campos devem ser separados por virgula.
		       
		       cCmpStat - parâmetro utilizada para informar qual o nome do campo de status, que informa se o procedimento está aprovado ou negado, 
   			   esta variável será utilizada para verificar dentro do aHeader a posição desse campo que será utilizado em conjunto com 
   			   a variável cDeCampos.*/
   			   
		       If !EMPTY(cDeCampos) .AND. !EMPTY(::cCmpStat)
			       If !AllTrim(::aCpoObri[nInd]) $ cDeCampos .OR. ::aCols[nCont][GdFieldPos(::cCmpStat,::aHeader)] == "ENABLE"  
			       
		    	If Empty(::aCols[nCont,nAscan])
		          lFlag := .F.
		          aadd(aCampos,{AllTrim(::aHeader[nAscan,2]),AllTrim(::aHeader[nAscan,1])})
		       Endif                                                
			       EndIf 
		       EndIf 
		    Endif   
		Next
    Endif
Next                

If ! lFlag .And. lMsg
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Implementacao Tulio Cesar em 18.11.2003... exibir os campos obrigatorios 	  ³
	//³ que ainda nao foram digitados												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	PLSCRIGEN(aCampos,{ {STR0009,"@C",50},{STR0010,"@C",100} },STR0011+"   "+STR0012+" [ "+::cTitulo+" ]") //"Campo"###"Descricao"###"Existem campos obrigatorios que nao foram informados."###"Verifique no Browse"
Endif   

Return(lFlag)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ SEMOK      ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD SEMOK() CLASS TBRWPLS
LOCAL lReturn	:= .F.

lReturn := ::PLBlock(::aCols,::aHeader,::Linha(),::aSemaf)

Return(lReturn)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Coluna     ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD Coluna(cNameCol) CLASS TBRWPLS
LOCAL nCol	:= 0

nCol := Ascan(::aHeader,{|a| AllTrim(a[2]) $ AllTrim(cNameCol)})
If nCol == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Nao-conformidade Method Coluna(cNameCol) "									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	MsgStop(STR0007+cCampo)
Endif   
Return(nCol)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLRETPOS   ³ Autor ³ Tulio Cesar         ³ Data ³ 03.11.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Adiciona uma nova linha em branco...                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method PLRETPOS(cCampo,lHelp,aHead) CLASS TBRWPLS
LOCAL nCol	:= 0
LOCAL oobj 	:= SELF
DEFAULT lHelp := .T.
DEFAULT aHead := {}

nCol := Ascan(::aHeader,{|a| AllTrim(a[2]) == AllTrim(cCampo)})
If nCol == 0          
   	nCol := Ascan(aHead,{|a| AllTrim(a[2]) == AllTrim(cCampo)})   

	If nCol == 0 .And. lHelp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ "Nao-conformidade Method PLRETPOS de BRWPLS campo "							  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgStop(STR0013+cCampo)
	Endif   
Endif   
Return(nCol)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Grava      ³ Autor ³ Eduardo Motta       ³ Data ³ 22.05.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Grava no banco de dados                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method Grava(aChave,lForce,lObrig) CLASS TBRWPLS
DEFAULT lForce := PlsSetForce()
DEFAULT lObrig := .T.

If ! ( ::nOpc == K_Incluir .Or. ::nOpc == K_Alterar .Or. ::nOpc == K_Excluir )
   Return(.T.)
Endif   

If ValType(::oPai)== "O"
   If ::oPai:lAltered 
      lForce := .T.
   Endif
Endif      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ um folder que nao teve inclusao, alteracao etc nao precisa ser atualizado...  ³
//³ tulio e geraldo 22-01-2004													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ::lAltered .Or. lForce
   ::Consiste()         
   PLUPTCOLS(::cAlias,::RetaCols(),::aHeader,::aVetTrab,::nOpc,aChave,lObrig)
Endif   
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ FieldGet   ³ Autor ³ Eduardo Motta       ³ Data ³ 18.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna o conteudo do campo na linha  determinada          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method FieldGet(cCampo,nLine,aObsoleto) CLASS TBRWPLS

LOCAL uValor := ""
LOCAL uPlRetPos := ::PlRetPos(cCampo,.F.,::aHeader)

DEFAULT nLine 	:= ::Linha()

If uPlRetPos > 0 .AND. LEN(::aCols) > 0
	uValor := ::aCols[nLine,uPlRetPos]
endif

Return uValor
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ FieldPut   ³ Autor ³ Eduardo Motta       ³ Data ³ 19.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Grava o conteudo passado no campo especificado no aCols    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method FieldPut(cCampo,uValor,nLine,aObsoleto) CLASS TBRWPLS
DEFAULT nLine := ::Linha()

nPos := ::PlRetPos(cCampo,.F.,::aHeader)
If nPos > 0
	::aCols[nLine,nPos] := uValor
	::lAltered := .T.
EndIf
	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ FieldPos   ³ Autor ³ Eduardo Motta       ³ Data ³ 19.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna posicao do campo no aHeader                        ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method FieldPos(cCampo,aObsoleto) CLASS TBRWPLS
Return ::PlRetPos(cCampo,.F.,::aHeader)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ SetArray   ³ Autor ³ Eduardo Motta       ³ Data ³ 10.08.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Atualiza o aCols na GETDADOS                               ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method SetArray(aArray) CLASS TBRWPLS
::aCols 		:= aClone(aArray)
::oBrowse:aCols	:= ::aCols
::oBrowse:SetArray(::aCols)
::lAltered 		:= .T.
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Filtra     ³ Autor ³ Eduardo/Tulio       ³ Data ³ 13.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo para filtrar o aCols na getdados                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method Filtra(bFilter,lInic,aColsAux) CLASS TBRWPLS
LOCAL nInd		:= 0
LOCAL nI 		:= 0
LOCAL nPos 		:= 0
LOCAL nLin 		:= 0     
LOCAL aDadosSav := {}
LOCAL nLinAnt 	:= ::Linha()
DEFAULT lInic 	:= .F.
DEFAULT bFilter := ::bFilter

If bFilter == NIL .Or. ::lFilter
   nLinSetPos := Len(::aCols)
   Return
EndIf              

oObjBRG := SELF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ acontecia que quando colocamos oObj:aVetTrab := aTrb ele nao fazia o tratamento      ³
//³ que o new() da classe faz, colocando zero ate a qtd do acols.. vou fazer isso aqui...³
//³ tulio 24-01-2004																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(::aVetTrab) == 0
   ::aVetTrab := aSize(::aVetTrab,Len(::aCols))   
   For nInd := 1 to Len(::aCols)
      If ::aVetTrab[nInd] == NIL
         ::aVetTrab[nInd] := 0
      EndIf
   Next
Endif

::aColsNoFil := aClone(::aCols)
::aVetNoFil  := aClone(::aVetTrab)
::lFilter    := .T.
::aCols      := {}
::aVetTrab   := {}
::aItColDel  := {}

For nI := 1 to Len(::aColsNoFil)
   If !Eval(bFilter,nI,::aColsNoFil,::aHeader)
      Loop
   EndIf   
   aadd(::aItColDel,nI)
   aadd(::aCols,aClone(::aColsNoFil[nI]))
   aadd(::aVetTrab,::aVetNoFil[nI])
Next   

If Len(::aCols) == 0
   n := 1  
   
   Store COLS Blank ::cAlias TO ::aCols FROM ::aHeader
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se no registro novo (blank) tem campo virtual e limpa o conteudo³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While ( (nPos := Ascan(::aHeader,{|x| x[10] == 'V'} )) > 0  )
		If !Empty(::aCols[Len(::aCols),nPos])
			::aCols[Len(::aCols),nPos] := ""			
		EndIf
		Exit
   EndDo

   If aColsAux == NIL
      aadd(::aColsNoFil,aClone(::oBrowse:aCols[1]))
   Else                         
      aadd(::aColsNoFil,aClone(aColsAux))
   EndIf   
   aadd(::aItColDel,Len(::aColsNoFil))
   aadd(::aVetTrab,0)
   aadd(::aVetNoFil,0)
EndIf                 

If !lInic
   n := 1
   If Type("nLinSetPos") <> "U"
      nLinSetPos := Len(::aCols)
   Endif
   
   ::Refresh()
   
   For nI := 1 to Len(::aCols[::Linha()])
	   aadd(aDadosSav,::aCols[::Linha(),nI])
	Next

   nLin := PosACols(::aCols,aDadosSav)
   
   If nLin == 1
      ::oBrowse:aCols := ::aCols
      ::oBrowse:SetArray(::aCols)
      ::oBrowse:oBrowse:nAt := nLin
      ::oBrowse:ForceRefresh()
      Eval(::oBrowse:oBrowse:bChange)
   EndIf   
EndIf
Return .T.

Static Function PosACols(aCols,aDados)
LOCAL nPos 	:= 1
LOCAL nI 	:= 0
LOCAL nJ 	:= 0
LOCAL lIgual:= .F.

For nI := 1 to Len(aCols)
   lIgual := .T.
   For nJ := 1 to Len(aDados)
      If aCols[nI,nJ] # aDados[nJ]
         lIgual := .F.
         Exit
      EndIf   
   Next
   If lIgual
      nPos := nI
      Exit
   EndIf
Next

Return nPos
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ EndFilter  ³ Autor ³ Eduardo/Tulio       ³ Data ³ 13.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo para voltar o aCols no filtro                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method EndFilter(lInterface) CLASS TBRWPLS
LOCAL nI	:= 0
LOCAL nLine := 0
DEFAULT lInterface := .T.

If !::lFilter
   Return
EndIf

If ValType(::oBrowse:oBrowse) # "O"
   lInterface := .F.
EndIf

lColsNoFil:=.F.  //se houve alteração no  array aColsNoFil
lVetNotFil:=.F. // se houve alteração no  array aVetNoFil

For nI := 1 to Len(::aItColDel)
   If Valtype(::aColsNoFil)<>"U"  // tratamento realizado para os casos em que o aColsNoFil esteja zerado 
   		If Len((::aColsNoFil)) > 0	.And. Len((::aColsNoFil)) >= (::aItColDel[nI]-nI+1)
	   		aDel(::aColsNoFil,::aItColDel[nI]-nI+1)  
	   		lColsNoFil:=.T.
   		Endif		   
   Endif	
   
   If Valtype(::aVetNoFil)<>"U"// tratamento realizado para os casos em que o aVetNoFil esteja zerado 
   		If LEN(::aVetNoFil)>0	.And. Len((::aVetNoFil)) >= (::aItColDel[nI]-nI+1)
	   		aDel(::aVetNoFil,::aItColDel[nI]-nI+1)
	   		lVetNotFil:=.T.
  		Endif		   
   Endif	

Next

If 	lVetNotFil
	aSize(::aVetNoFil,Len(::aVetNoFil)-Len(::aItColDel))
Endif

If lColsNoFil	
	aSize(::aColsNoFil,Len(::aColsNoFil)-Len(::aItColDel))
Endif	

nLine := Len(::aColsNoFil)
For nI := 1 to Len(::aCols)
   	aadd(::aColsNoFil,aClone(::aCols[nI]))
	If Len(::aVetTrab) >= nI 
   		aadd(::aVetNoFil,::aVetTrab[nI])
	Endif
Next

If lInterface
	nLine += ::Linha()
	::oBrowse:aCols   := aClone(::aColsNoFil)
Endif

::aCols := aClone(::aColsNoFil)
::aVetTrab := aClone(::aVetNoFil)
If lInterface
   ::oBrowse:oBrowse:nAt := nLine
   n := nLine
   ::oBrowse:oBrowse:Refresh()
Endif
::lFilter    := .F.
::aColsNoFil := {}
::aVetNoFil  := {}
::aItColDel  := {}

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ RetACols   ³ Autor ³ Wagner Mobile Costa ³ Data ³ 02.07.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo para retornar o aCols sem filtro                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method RetACols() CLASS TBRWPLS
If ::lFilter
	::EndFilter(.F.)
Endif

Return ::aCols
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Refresh    ³ Autor ³ Eduardo Motta       ³ Data ³ 03.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo refresh                                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method ForceRefresh(oObj) CLASS TBRWPLS

LOCAL nNPosAnt := N
LOCAL oObjBRGOld := oObjBRG

IF VALTYPE(::oBrowse) <> "U"
	::oBrowse:oBrowse:lDisablePaint	:= .F.
	::oBrowse:aCols   				:= ::aCols
	If ValType(::bFilter) == "B"
   		::Filtra(::bFilter,.t.)
	EndIf   
	n := 1
	::oBrowse:ForceRefresh()
	::EndFilter()
	oObjBRG := oObjBRGOld
	N := nNPosAnt                         
	::oBrowse:oBrowse:lDisablePaint := .T.
ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Atualiza   ³ Autor ³ Thiago Paris Salviato ³ Data ³ 30.06.16 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Metodo de TBRWPLS                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD ForceAtualiza(lFocusBrow) CLASS TBRWPLS
	LOCAL lFilter 		:= ::lFilter
	DEFAULT lFocusBrow  := .T. //ESTE PARAMETRO DEFINE SE APOS A EXECUCAO DO ATUALIZA O SISTEMA VAI LEVAR O FOCO PARA O BROWSE QUE ESTA SENDO REFRESCADO

	If lFilter
		::EndFilter()
	EndIf

	::Filtra()

	::oBrowse:SetArray(::aCols)
	If ::oBrowse:oBrowse:nAt > Len(::aCols)
		::oBrowse:oBrowse:nAt := 1
	EndIf

	::oBrowse:Refresh()

	::lAltered := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ getdados																	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFocusBrow
		::oBrowse:oBrowse:SetFocus()
	Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Consiste   ³ Autor ³ Eduardo Motta       ³ Data ³ 15.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Efetua a consistencia de linhas deletadas                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method Consiste() CLASS TBRWPLS

If ValType(::oPai) == "O"
   PlsConsiste(::oPai:aCols,::oPai:aHeader,::aOrigem,::aCols,::aHeader,::aRelac)
EndIf 

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ IsDeleted  ³ Autor ³ Eduardo Motta       ³ Data ³ 15.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se a linha esta deletada                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD IsDeleted(nLine)	CLASS TBRWPLS
DEFAULT nLine := ::Linha()

Return ::aCols[nLine,::ColDel()]
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ChkDel     ³ Autor ³ Eduardo Motta       ³ Data ³ 21.05.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Rotina para colocar a linha cinza quando se deleta e tem   ³±±±
±±³          ³ apenas uma linha na getdados.                              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD ChkDel()	CLASS TBRWPLS
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Seek       ³ Autor ³ Tulio Cesar         ³ Data ³ 26.09.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ identico ao dbseek retorna .t. se achou a chave e posiciona³±±±
±±³          ³ e .f. se nao achou...                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
METHOD BrwSeek(nOrdem,cChave) CLASS TPLSBRW
LOCAL nFor    	:= 0
LOCAL nCont     := 0
LOCAL cFieldKey	:= ""
LOCAL cCampoAux	:= ""
LOCAL lFound    := .T.
LOCAL aCampos   := {}
LOCAL aKeys     := {}                      

SIX->( DbSetOrder(1) )
If SIX->( DbSeek(cAlias+Str(nOrdem)) )
   cFieldKey := AllTrim(SIX->INDICE)
   cFieldKey := StrTran(cFieldKey," ","")
   cFieldKey := StrTran(cFieldKey,"(","")
   cFieldKey := StrTran(cFieldKey,")","")
   cFieldKey := StrTran(Upper(cFieldKey),"STR","")
   cFieldKey := StrTran(Upper(cFieldKey),"DTOS","")
   cCampoAux := ""
   nInicio   := 0
   For nFor  := 1 To Len(cFieldKey)
       If Subs(cFieldKey,nFor,1) <> "+"
          If nCont == 0
             nCont := nFor
          Endif   
             cCampoAux += Subs(cFieldKey,nFor,1)     
          Else
          If ::PLRETPOS(cCampoAux,.F.) > 0
             aadd(aCampos,cCampoAux)
             aadd(aKeys,Subs(cChave,nCont,nFor))
          Endif  
          cCampoAux := ""             
          nCont     := 0
       Endif
   Next
Endif
       
Return(lFound)

// ESTE FUNCTION E' NECESSARIO PARA O SEU APARECIMENTO NA GERACAO DE PATCH
Function _BRWPLS()   
Return .T.


METHOD VerExiData() CLASS TBRWPLS
LOCAL _nAux
LOCAL _lOK := .F.

For _nAux := 1 To Len(::aCols)
    If ! ::IsDeleted() .And. ::LinhaOK(.F.,_nAux)
       _lOK := .T.
    Endif   
Next
RETURN(_lOK)

If      nInd == 1
        bRet := { || IF(n <= Len(::oBrowse:aCols) .And. Len(::oBrowse:aHeader) <= 1,TRANSFORM(::oBrowse:ACOLS[n][1],TRIM(AHEADER[1][3])),nil) }
ElseIf  nInd == 2  
        bRet := { || IF(n <= Len(::oBrowse:aCols) .And. Len(::oBrowse:aHeader) <= 2,TRANSFORM(::oBrowse:ACOLS[n][2],TRIM(AHEADER[2][3])),nil) }
ElseIf  nInd == 3
        bRet := { || IF(n <= Len(::oBrowse:aCols) .And. Len(aHeader) <= 3,TRANSFORM(ACOLS[n][3],TRIM(AHEADER[3][3])),nil) }
ElseIf  nInd == 4
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 4,TRANSFORM(ACOLS[n][4],TRIM(AHEADER[4][3])),nil) }
ElseIf  nInd == 5
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 5,TRANSFORM(ACOLS[n][5],TRIM(AHEADER[5][3])),nil) }
ElseIf  nInd == 6
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 6,TRANSFORM(ACOLS[n][6],TRIM(AHEADER[6][3])),nil) }
ElseIf  nInd == 7
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 7,TRANSFORM(ACOLS[n][7],TRIM(AHEADER[7][3])),nil) }
ElseIf  nInd == 8
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 8,TRANSFORM(ACOLS[n][8],TRIM(AHEADER[8][3])),nil) }
ElseIf  nInd == 9
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 9,TRANSFORM(ACOLS[n][9],TRIM(AHEADER[9][3])),nil) }
ElseIf  nInd == 10
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 10,TRANSFORM(ACOLS[n][10],TRIM(AHEADER[10][3])),nil) }
ElseIf  nInd == 11
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 11,TRANSFORM(ACOLS[n][11],TRIM(AHEADER[11][3])),nil) }
ElseIf  nInd == 12
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 12,TRANSFORM(ACOLS[n][12],TRIM(AHEADER[12][3])),nil) }
ElseIf  nInd == 13
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 13,TRANSFORM(ACOLS[n][13],TRIM(AHEADER[13][3])),nil) }
ElseIf  nInd == 14
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 14,TRANSFORM(ACOLS[n][14],TRIM(AHEADER[14][3])),nil) }
ElseIf  nInd == 15
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 15,TRANSFORM(ACOLS[n][15],TRIM(AHEADER[15][3])),nil) }
ElseIf  nInd == 16
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 16,TRANSFORM(ACOLS[n][16],TRIM(AHEADER[16][3])),nil) }
ElseIf  nInd == 17
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 17,TRANSFORM(ACOLS[n][17],TRIM(AHEADER[17][3])),nil) }
ElseIf  nInd == 18
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 18,TRANSFORM(ACOLS[n][18],TRIM(AHEADER[18][3])),nil) }
ElseIf  nInd == 19
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 19,TRANSFORM(ACOLS[n][19],TRIM(AHEADER[19][3])),nil) }
ElseIf  nInd == 20
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 20,TRANSFORM(ACOLS[n][20],TRIM(AHEADER[20][3])),nil) }
ElseIf  nInd == 21
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 21,TRANSFORM(ACOLS[n][21],TRIM(AHEADER[21][3])),nil) }
ElseIf  nInd == 22
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 22,TRANSFORM(ACOLS[n][22],TRIM(AHEADER[22][3])),nil) }
ElseIf  nInd == 23 
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 23,TRANSFORM(ACOLS[n][23],TRIM(AHEADER[23][3])),nil) }
ElseIf  nInd == 24
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 24,TRANSFORM(ACOLS[n][24],TRIM(AHEADER[24][3])),nil) }
ElseIf  nInd == 25
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 25,TRANSFORM(ACOLS[n][25],TRIM(AHEADER[25][3])),nil) }
ElseIf  nInd == 26
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 26,TRANSFORM(ACOLS[n][26],TRIM(AHEADER[26][3])),nil) }
ElseIf  nInd == 27
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 27,TRANSFORM(ACOLS[n][27],TRIM(AHEADER[27][3])),nil) }
ElseIf  nInd == 28
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 28,TRANSFORM(ACOLS[n][28],TRIM(AHEADER[28][3])),nil) }
ElseIf  nInd == 29
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 29,TRANSFORM(ACOLS[n][29],TRIM(AHEADER[29][3])),nil) }
ElseIf  nInd == 30
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 30,TRANSFORM(ACOLS[n][30],TRIM(AHEADER[30][3])),nil) }
ElseIf  nInd == 31
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 31,TRANSFORM(ACOLS[n][31],TRIM(AHEADER[31][3])),nil) }
ElseIf  nInd == 32
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 32,TRANSFORM(ACOLS[n][32],TRIM(AHEADER[32][3])),nil) }
ElseIf  nInd == 33
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 33,TRANSFORM(ACOLS[n][33],TRIM(AHEADER[33][3])),nil) }
ElseIf  nInd == 34 
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 34,TRANSFORM(ACOLS[n][34],TRIM(AHEADER[34][3])),nil) }
ElseIf  nInd == 35
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 35,TRANSFORM(ACOLS[n][35],TRIM(AHEADER[35][3])),nil) }
ElseIf  nInd == 36
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 36,TRANSFORM(ACOLS[n][36],TRIM(AHEADER[36][3])),nil) }
ElseIf  nInd == 37
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 37,TRANSFORM(ACOLS[n][37],TRIM(AHEADER[37][3])),nil) }
ElseIf  nInd == 38
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 38,TRANSFORM(ACOLS[n][38],TRIM(AHEADER[38][3])),nil) }
ElseIf  nInd == 39
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 39,TRANSFORM(ACOLS[n][39],TRIM(AHEADER[39][3])),nil) }
ElseIf  nInd == 40
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 40,TRANSFORM(ACOLS[n][40],TRIM(AHEADER[40][3])),nil) }
ElseIf  nInd == 41
        bRet := { || IF(n <= Len(aCols) .And. Len(aHeader) <= 41,TRANSFORM(ACOLS[n][41],TRIM(AHEADER[41][3])),nil) }
Endif      

Return(bRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ BRWPLSEnc  ³ Autor ³ Eduardo Motta       ³ Data ³ 18.09.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao para retornar se esta em uma enchoice ou getdados   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function BRWPLSEnc()
Return lEnchoice
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ BRWPLSEnd  ³ Autor ³ Eduardo Motta       ³ Data ³ 08.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao para finalizar FILTRO pendente                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsEndBrw()
	If ValType(oObjBRG)=="O"
	   oObjBRG:EndFilter()
	EndIf   
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ProcCols   ³ Autor ³ Eduardo Motta         ³ Data ³ 08.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Procura linhas repetidas no aCols para considerar no consiste³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcCols(aLine,aHeader,aCamp1,aLineAtu)
LOCAL nI	:= 0
LOCAL nPos  := 0
LOCAL lRet 	:= .T.

If aLine[Len(aHeader)+1]
   Return .F.
EndIf

For nI := 1 to Len(aCamp1)
   nPos := GdFieldPos(aCamp1[nI],aHeader)
   If aLine[nPos] # aLineAtu[nPos]
      lRet := .F.
   EndIf
Next
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsConsiste³ Autor ³ Eduardo Motta       ³ Data ³ 15.10.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Efetua a consistencia de linhas deletadas                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
OBS:Foi desenvolvida funcao para que possa ser feita a consistencia de aCols genericos e nao
    somente pela classe. (EDUARDO MOTTA-16.10.2001)
/*/
Function PlsConsiste(aPaiCols,aPaiHeader,aPaiCpo,aFilCols,aFilHeader,aFilCpo)
LOCAL nI,nJ,nK	:= 0
LOCAL lDif		:= .F.
LOCAL aVal1		:= {}

For nI := 1 to Len(aPaiCols)
   If ! aPaiCols[nI,Len(aPaiHeader)+1]
      Loop
   EndIf
   If aScan(aPaiCols,{|x|ProcCols(x,aPaiHeader,aPaiCpo,aPaiCols[nI])},nI+1) # 0
      Loop
   EndIf
   lDif  := .F.
   aVal1 := {}
   For nJ := 1 to Len(aPaiCpo)   
      nPos := GdFieldPos(aPaiCpo[nJ],aPaiHeader)
      If nPos == 0
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	//³ "Erro no plsconsiste. Campo nao encontrado "							 ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        MsgStop(STR0014+aPaiCpo[nJ])
      Else
         aadd(aVal1,aPaiCols[nI,nPos])
      Endif
      
   Next
   For nK := 1 to Len(aFilCols)
      If aFilCols[nK,Len(aFilHeader)+1]
         Loop
      EndIf
      lDif := .F.
      For nJ := 1 to Len(aFilCpo)
         If aFilCols[nK,GdFieldPos(aFilCpo[nJ],aFilHeader)] # aVal1[nJ]
            lDif := .T.
         EndIf
      Next
      If !lDif
         aFilCols[nK,Len(aFilHeader)+1] := .T.
      EndIf
   Next
Next

Return


Function FunTeste(oBrowse)
x := 1
oBrowse:AddLine()
Return


Static Function CpoObri(cCampo)
LOCAL aArea 	:= sGetArea()
LOCAL lObrig	:= .F.

sGetArea(aArea,"SX3")
SX3->(DbSetOrder(2))
SX3->(DbSeek(cCampo))
lObrig := PLSObrig(SX3->X3_OBRIGAT,SX3->X3_RESERV)
sRestArea(aArea)

Return lObrig


Function PlsSetForce(lForce)
LOCAL lForceAnt	 := .F.
STATIC lSetForce := .F.

lForceAnt := lSetForce
If lForce # NIL
   lSetForce := lForce
EndIf
Return lForceAnt



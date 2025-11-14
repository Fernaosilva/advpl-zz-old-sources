#INCLUDE "protheus.ch" 
#INCLUDE "RWMAKE.CH"
#INCLUDE "FATA530.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicoes utilizadas pelos modelosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE TAR_INSTALADO	"PMSTASK4"
#DEFINE TAR_NAOINSTAL	"PMSTASK1"
#DEFINE TAR_PREINSTAL	"PMSTASK3"
#DEFINE EDT_INSTALADO	"BPMSEDT3"
#DEFINE EDT_NAOINSTAL	"BPMSEDT1"
#DEFINE EDT_PREINSTAL	"BPMSEDT4"
#DEFINE BMP_OK			"OK"
#DEFINE BMP_CANCELA		"CANCEL"   

// Modo de visualiza็ใo do projeto
#DEFINE PMS_VIEW_TREE  1       

// TAREFA E EDT
#DEFINE PMS_TASK 	1
#DEFINE PMS_WBS		2   

//CONSTANTE PARA CONTROLE DE ATALHOS
#DEFINE ATA_PROJ_ESTRUTURA "0600."

//CONSTANTE DA TELA F3 ESPECIFICA
#DEFINE NMAXPAGE	40

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariaveis estaticas de controleณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static _lAlterou	:= .F.
Static _nRecAF2		:= 0
Static _aAdic		:= {}     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530A  บAutor  ณVendas CRM          บ Data ณ  20/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma de manutecao de modelos de projetos.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1: Opcao da operacao (2-Visual,3-Inclui,4-Altera,etc.)  บฑฑ
ฑฑบ          ณExpA2: Lista de campos a serem exibidos na enchoice         บฑฑ
ฑฑบ          ณExpC3: Nivel da tarefa                                      บฑฑ
ฑฑบ          ณExpL4: Indica se executa refresh ou nao                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FATA530A(nCallOpcx,aGetCpos,cNivTrf,lRefresh)

Local cFilter		:= 'AF1->AF1_TIPO == "1"'
Local lRet			:= .T.
Local lAG6FAL		:= (AG6->(FieldPos("AG6_PROORI")) == 0 .Or. ADX->(FieldPos("ADX_PROORI")) == 0)

SaveInter()

PRIVATE cCadastro	:= STR0089	//"Modelos de Projetos"
PRIVATE aMemos  	:={{"AF1_OBS","AF1_CODMEM"},{"AF2_OBS","AF2_CODMEM"},{"AF5_OBS","AF5_CODMEM"}}
Private aRotina		:= MenuDef()
PRIVATE aBAtalhos	:=	{}
PRIVATE bBlocoAtalho:=	{}
Private lEmAtalho	:=	.F.
Private lFt530Mod	:=	.T.

AjustaSX3()

If !SX2->(DbSeek("ADR")) .Or. lAG6FAL
	MsgStop(STR0072) //"Execute o update U_TKUPDADM antes de acessar esta rotina"
	Return Nil
EndIf

#IFNDEF TOP
	MsgStop(STR0073)//"Rotina nใo suportada em ambiente CodeBase"
	Return .F.
#ENDIF

dbSelectArea("AF1")
dbSetOrder(1)

If AMIIn(44)
	If nCallOpcx == Nil
		dbClearFilter()
		dbSetFilter({||&cFilter},cFilter)
		mBrowse(6,1,22,75,"AF1")
	Else
		lRet := FTA530Dlg("AF5",AF5->(RecNo()),nCallOpcx,,,aGetCpos,cNivTrf,@lRefresh,, AF1->AF1_TIPO)
	EndIf
EndIf

RestInter()

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530B  บAutor  ณVendas CRM          บ Data ณ  20/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma de manutecao de simulacoes de horas de projeto.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FATA530B(nCallOpcx,cCodOrc,aGetCpos,cNivTrf,lRefresh)

Local cTipo			:= "2" // Proposta de Servicos
Local cFilter		:= 'AF1->AF1_TIPO == "2"'      
Local lRet			:= .T.
Local lAG6FAL		:= (AG6->(FieldPos("AG6_PROORI")) == 0 .Or. ADX->(FieldPos("ADX_PROORI")) == 0)

SaveInter()

PRIVATE cCadastro	:= STR0002 //"Proposta de servicos"
PRIVATE aMemos  	:={{"AF1_OBS","AF1_CODMEM"},{"AF2_OBS","AF2_CODMEM"},{"AF5_OBS","AF5_CODMEM"}}

PRIVATE aRotina := MenuDef()
PRIVATE aBAtalhos	:=	{}
PRIVATE bBlocoAtalho:=	{}
Private lEmAtalho	:=	.F. 
Private lFt530Mod	:=	.F.

AjustaSX3()

If !SX2->(DbSeek("ADR")) .Or. lAG6FAL
	MsgStop(STR0072) //"Execute o update U_TKUPDADM antes de acessar esta rotina"
	Return Nil
EndIf

#IFNDEF TOP
	MsgStop(STR0073)//"Rotina nใo suportada em ambiente CodeBase"
	Return .F.
#ENDIF

dbSelectArea("AF1")
dbSetOrder(1)

If AMIIn(44)
	If nCallOpcx == Nil
		dbClearFilter()
		dbSetFilter({||&cFilter},cFilter)
		mBrowse(6,1,22,75,"AF1")
	Else
		lRet := FTA530Dlg("AF1",AF1->(RecNo()),nCallOpcx,,,aGetCpos,cNivTrf,@lRefresh,cCodOrc,cTipo)
	EndIf
EndIf

RestInter()

Return( {lRet} )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530C  บAutor  ณVendas CRM          บ Data ณ  20/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma de manutecao de simulacoes de horas de projeto,    บฑฑ
ฑฑบ          ณvistoria tecnica.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FATA530C(nCallOpcx,cCodOrc,aGetCpos,cNivTrf,lRefresh)

Local cTipo 		:= "3"
Local cFilter		:= 'AF1->AF1_TIPO == "3"'      
Local lRet			:= .T.
Local lAG6FAL		:= (AG6->(FieldPos("AG6_PROORI")) == 0 .Or. ADX->(FieldPos("ADX_PROORI")) == 0)


SaveInter()

PRIVATE cCadastro	:= STR0088	// "Vistoria T้cnica"
PRIVATE aMemos  	:={{"AF1_OBS","AF1_CODMEM"},{"AF2_OBS","AF2_CODMEM"},{"AF5_OBS","AF5_CODMEM"}}

PRIVATE aRotina := MenuDef()
PRIVATE aBAtalhos	:=	{}
PRIVATE bBlocoAtalho:=	{}
Private lEmAtalho	:=	.F. 
Private lFt530Mod	:=	.F.

AjustaSX3()

If !SX2->(DbSeek("ADR")) .Or. lAG6FAL
	MsgStop(STR0072) //"Execute o update U_TKUPDADM antes de acessar esta rotina"
	Return Nil
EndIf

#IFNDEF TOP
	MsgStop(STR0073)//"Rotina nใo suportada em ambiente CodeBase"
	Return .F.
#ENDIF

dbSelectArea("AF1")
dbSetOrder(1)

If AMIIn(44)
	If nCallOpcx == Nil
		dbClearFilter()
		dbSetFilter({||&cFilter},cFilter)
		mBrowse(6,1,22,75,"AF1")
	Else
		lRet := FTA530Dlg("AF1",AF1->(RecNo()),nCallOpcx,,,aGetCpos,cNivTrf,@lRefresh,cCodOrc,cTipo)
	EndIf
EndIf

RestInter()

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTA530Dlgณ Autor ณ Vendas Clientes        ณ Data ณ 20/12/2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de Inclusao,Alteracao,Visualizacao e Exclusao       ณฑฑ
ฑฑณ          ณ de Pre-Projetos.                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTA530Dlg(cAlias,nReg,nOpcx,xReserv,yReserv,aGetCpos,cNivTrf,lRefresh,cCodOrc,cTipo)

Local aTree	  		:= {}
Local aAreaAF1		:= {}
Local oTree	  		:= Nil
Local nz
Local lOk
Local oDlg
Local nX 
Local lRet			:= .T.
Local lXInclui		:= .F.
Local lXVisual		:= .F.
Local lXAltera		:= .F.
Local lXExclui 		:= .F.
Local lContinua 	:= .T.
Local lExistAF1		:= .F.
Local cArquivo		:= CriaTrab(,.F.)
Local cModCopia		:= ""
Local cSearch		:= Space(TamSX3("AF5_DESCRI")[1])
Local aMenuAt  		:= {}
Local aMenu	   		:= {}
Local lChgCols 		:= .F.  
Local cFilter 		:= AF1->(DbFilter())
Local lFat530A		:= FunName() == "FATA530A"
Local nRecAF1		:= 0
Local cTpOrc		:= SuperGetMv("MV_FATTPOR",,"0001")		//Tipo de orcamento do projeto
Local nTentativas	:= 1 

Default aGetCpos	:= {}
Default lRefresh	:= .T.

Private aObj		:= {}
Private oGd			:= {Nil,Nil,Nil}

AF1->(DbClearFilter())

_aAdic	:= {}

// define a funcao utilizada ( Incl.,Alt.,Visual.,Exclu.)
If cAlias <> "AF1"
	Do Case
		Case nOpcx == 2
			lXVisual 	:= .T.
		Case nOpcx == 3
			Inclui		:= .T.
			lXInclui	:= .T.
		Case nOpcx == 4
			Altera		:= .T.
			lXAltera	:= .T.
		Case nOpcx == 5
			lOk			:= .F.
			lXExclui	:= .T.
			lXVisual	:= .T.
	EndCase
Else
	Do Case
		Case aRotina[nOpcx,4] == 2
			lXVisual 	:= .T.
		Case aRotina[nOpcx,4] == 3
			Inclui		:= .T.
			lXInclui	:= .T.
		Case aRotina[nOpcx,4] == 4
			Altera		:= .T.
			lXAltera	:= .T.
			_nRecAF2	:= 0
		Case aRotina[nOpcx,4] == 5
			lOk			:= .F.
			lXExclui	:= .T.
			lXVisual	:= .T.
	EndCase
EndIF

If lXInclui
	RegToMemory( cAlias, Inclui )
	
	If lFat530A
		M->AF1_TIPO	:= "1"	//Modelo
	Else
		M->AF1_TIPO	:= cTipo // Proposta de Servicos ou Vistoria Tecnica
	EndIf
	
	If !Empty( aGetCpos )
		aGetEnch	:= {}
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("AF5")
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "AF5"
			IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
				nPosCpo	:= aScan(aGetCpos,{|x| x[1]==Alltrim(X3_CAMPO)})
				If nPosCpo > 0
					If aGetCpos[nPosCpo][3]
						aAdd(aGetEnch,AllTrim(X3_CAMPO))
					EndIf
				Else
					aAdd(aGetEnch,AllTrim(X3_CAMPO))
				EndIf
			EndIf
			dbSkip()
		End
		For nx := 1 to Len(aGetCpos)
			cCpo	:= "M->"+Trim(aGetCpos[nx][1])
			&cCpo	:= aGetCpos[nx][2]
		Next nx
	EndIf
	
	If Empty(cCodOrc)
		lContinua := FTA530Inc(cAlias,nReg,nOpcx,Ft530Field(cAlias,.T.),,,"FTA530OK()") == 1
	Else
		aAreaAF1	:= AF1->(GetArea())
		AF1->(DbSetOrder(4)) //AF1_FILIAL+AF1_CODORC+AF1_TIPO
		If AF1->(DbSeek(xFilial("AF1")+cCodOrc+cTipo))

			nRecAF1	:= AF1->(Recno())
			RestArea(aAreaAF1)
			
			AF1->(DbGoTo(nRecAF1))

			M->AF1_ORCAME	:= AF1->AF1_ORCAME
			M->AF1_DESCRI	:= AF1->AF1_DESCRI
			M->AF1_TIPO		:= AF1->AF1_TIPO
			M->AF1_CODORC	:= AF1->AF1_CODORC
			lContinua 		:= .T.    
			lExistAF1		:= .T.

		Else		
			RestArea(aAreaAF1)
			M->AF1_ORCAME	:= Ft530Num("AF1","AF1_ORCAME")
			M->AF1_DESCRI	:= Upper(If(cTipo=="2",STR0002,STR0088)) //"Proposta de servicos" ou "Vistoria T้cnica"
			M->AF1_TIPO		:= If(lFat530A,"1",cTipo)
			M->AF1_CODORC	:= AllTrim(cCodOrc)
			M->AF1_DATA		:= dDataBase
			M->AF1_TPORC	:= cTpOrc
			If lContinua := (AxIncluiAuto("AF1",,,3) == 1)
				ConfirmSX8()
			EndIf
		EndIf
	EndIf
	
	If lContinua
	
		lRefresh	:= .T.
	
		If cAlias == "AF1"
			
			If !lExistAF1

				// Cria um registro na lista de EDTs 			
				AF1->(DbSetOrder(1))
				AF1->(DbSeek(xFilial("AF1")+M->AF1_ORCAME)) 
				
				DbSelectArea("AF5")
				
				RecLock("AF5",.T.)
				AF5->AF5_FILIAL	:= xFilial("AF5")
				AF5->AF5_ORCAME	:= AF1->AF1_ORCAME
				AF5->AF5_EDT	:= AF1->AF1_ORCAME
				AF5->AF5_DESCRI	:= AF1->AF1_DESCRI
				AF5->AF5_NIVEL	:= "001"
				AF5->AF5_STATUS	:= "1"
				MsUnlock()			
				dbSelectArea("AF1")
				
				RecLock("AJF",.T.)
				AJF->AJF_FILIAL := xFilial("AJF")
				AJF->AJF_ORCAME := AF1->AF1_ORCAME
				AJF->AJF_EDT	:= AF5->AF5_EDT
				AJF->AJF_USER	:= __cUserID
				AJF->AJF_ESTRUT	:= "3"
				AJF->AJF_DOCUME	:= "4"
				AJF->AJF_PROJET	:= "2"  
				MsUnlock()
				
			EndIf

		Else
			lContinua	:= .F.
		Endif
	Else
		lRefresh	:= .F.
	EndIf
ElseIf cAlias <> "AF1"

	If Type("aMemos") == "A"
		aMemoBk	:= aClone(aMemos)
		aMemos	:= {}
	EndIf

	If lxAltera
		AxAltera(cAlias,nReg,4)
	ElseIf lXVisual .AND. !lxExclui
		AxVisual(cAlias,nReg,2)
		lRefresh := .F.
	Else
		If lxExclui .AND. AxVisual(cAlias,nReg,2) == 1 
			lRefresh	:= .T.
			If cAlias == "AF5"
		 		MsgRun(STR0003,cCadastro,{||FTAExcAF5(,,nReg)})	//"Excluindo registros, aguarde..."
			ElseIf cAlias == "AF2"
		 		MsgRun(STR0003,cCadastro,{||FTAExcAF2(,,nReg)})	//"Excluindo registros, aguarde..."
			EndIf
		Else
			lRefresh	:= .F.
		EndIf
	EndIf
	
	If Type ("aMemos") == "A"
		aMemos	:= aClone(aMemoBk)
	EndIf
	
	lContinua := .F.

EndIf

If lContinua
	//Tratamento para uso exclusivo na alteracao
	If !lXVisual                               
		While !LockByName("FATA530LOCKPROC"+AF1->AF1_ORCAME+cEmpAnt,.T.,.T.,.T.)
			MsAguarde({|| Sleep(1000) }, STR0004+ALLTRIM(STR(nTentativas)), STR0005)//"Semaforo de processamento... tentativa "##"Aguarde, arquivo sendo alterado por outro usuแrio."
			nTentativas++
			
			If nTentativas > 5
				If MsgYesNo(STR0006) //"Nใo foi possํvel acesso exclusivo para edi็ใo do Pr้-Projeto da proposta. Deseja tentar novamente ?"
					nTentativas := 0
					Loop            
				Else
					Return(.F.)
				EndIf
			EndIf
		EndDo
	EndIf

	If !lXVisual

		MENU oMenu POPUP 

			MENUITEM STR0007 ACTION (MngItem(3,@oTree,@aTree,"1",cArquivo,@lRefresh),RestArea(aAreaAF1), Nil)) //"Incluir EDT"
			MENUITEM STR0008 ACTION (MngItem(3,@oTree,@aTree,"2",cArquivo,@lRefresh),RestArea(aAreaAF1), Nil)) //"Incluir Tarefa"
			MENUITEM STR0009 ACTION (MngItem(4,@oTree,@aTree,,cArquivo,@lRefresh),If(lRefresh,Eval(oTree:bChange),.F.),RestArea(aAreaAF1), Nil)) //"Alterar"
			MENUITEM STR0010 ACTION MngItem(2,@oTree,@aTree,,cArquivo)//"Visualizar"
			MENUITEM STR0011 ACTION (MngItem(5,@oTree,@aTree,,cArquivo,@lRefresh),RestArea(aAreaAF1))) //"Excluir"
			MENUITEM STR0012 ACTION (lRefresh := ChangeEDT(@oTree,@aTree,cArquivo),If(lRefresh, (RestArea(aAreaAF1),Eval(bRefresh)),Nil))//"Trocar EDT Pai"
			MENUITEM STR0013 ACTION (If(FT531CMP(AF1->(RecNo()),@oTree,cArquivo),(RestArea(aAreaAF1)),Nil)) //"Importar Composicao"
			MENUITEM STR0014 ACTION Procurar(@oTree, @cSearch, cArquivo) //"Procurar..."
			MENUITEM STR0015 ACTION ProcurarP(@oTree, @cSearch, cArquivo) //"Procurar proxima"

		ENDMENU
		
		For nZ	:=	1	To Len(oMenu:aItems)
			aAdd(aMenuAt,{ATA_PROJ_ESTRUTURA+"A"+STRZERO(nZ,2),1,oMenu:aItems[nZ]:cCaption,oMenu:aItems[nZ]:bAction,oMenu,Nil})
		Next
		
	Else
		MENU oMenu POPUP
			MENUITEM STR0010 ACTION MngItem(2,@oTree,@aTree,,cArquivo)	//"Visualizar"
			MENUITEM STR0014 ACTION Procurar(oTree, @cSearch, cArquivo)	//"Procurar..."
			MENUITEM STR0015 ACTION ProcurarP(oTree, @cSearch, cArquivo) //"Procurar proxima"
		ENDMENU
		
		For nZ	:=	1	To Len(oMenu:aItems)
			aAdd(aMenuAt,{ATA_PROJ_ESTRUTURA+"A"+STRZERO(nZ,2),1,oMenu:aItems[nZ]:cCaption,oMenu:aItems[nZ]:bAction,oMenu,Nil})
		Next
		
	EndIf

	aAdd(aMenu,	{STR0016 , {||AXCtrMenu(@oMenu,oTree,lXVisual,cArquivo),oMenu:Activate(75,45,oDlg) }, "SDUSTRUCT", STR0017}) //"Detalhes da Estrutura"###"Estrut."

	If lFat530A
		aAdd(aMenu, {STR0018,{||Ft530RpPr2(@oTree,nOpcx)},"NCO",STR0019}) //"Relacionar perguntas (Simulador de horas)"###"Perguntas"
		If AliasInDic("AG0")
			aAdd(aMenu, {STR0079,{||FtA530T3(AF1->AF1_ORCAME)}," ",STR0079}) //"Segmentos de Negocios"
	    EndIf
	Else
		aAdd(aMenu, {STR0020,{|| Ft530SelMd(@oTree,@aTree,nOpcX) }, "SduCount",STR0021 })	//"Selecionar Modelos"###"Sel.Modelo"
		aAdd(aMenu,	{STR0023,{|| Ft531Def() }, "PARAMETROS", STR0022 }) //"Define traslado, turno e fator de multiplica็ใo para os produtos/servi็os"###"Defini็๕es"
		aAdd(aMenu, {STR0024,{||Ft530RpPr2(@oTree,nOpcx)},"NCO",STR0019}) //"Responder perguntas"###"Perguntas"
	EndIf
	
	aAdd(aMenu, {STR0025,  {|| SetAtalho(aMenuAt,aMenu,.T.)}, "ATALHO", STR0025}) //"Atalhos"
	
	// le os atalhos desde o profile
	CarregaAtalhos(aMenu,aMenuAt,Iif(lXVisual,"V","A")	)
	
	// configura as teclas de atalho
	SetAtalho(aMenuAt,aMenu,.F.)	
	
	aAreaAF1 := AF1->(GetArea())
	
	lRet := FTADlgAF1(cCadastro,@oMenu,@oTree,@aTree,,{||AXCtrMenu(@oMenu,oTree,lXVisual,cArquivo)},@lOk,aMenu,@oDlg,nOpcx)
	
	// grava os atalhos no profile.
	GravaAtalhos(aMenuAt,Iif(lXVisual,"V","A")	)
	
	If lChgCols
		FTA530Dlg(cAlias, nReg, nOpcx)
	Else
		If lXExclui .And. lOk
			Begin Transaction  
			MsgRun(STR0003,cCadastro,{||FTAExcAF1(,AF1->(RECNO()))}) //"Excluindo registros, aguarde..."
			End Transaction
		EndIf
	EndIf
	

	//Desbloqueia o projeto caso 
	If !lXVisual
		UnLockByName("FATA530LOCKPROC"+AF1->AF1_ORCAME+cEmpAnt,.T.,.T.,.T.)	
	EndIf
EndIf

FreeUsedCode(.T.)

If !Empty(cFilter)
	AF1->(DbSetFilter({||&cFilter},cFilter))
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMngItem    ณ Autor ณ Vendas Clientes      บ Data ณ 20/12/2007 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de controle de chamada da mBrowse.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MngItem(nOpc,oTree,aTree,cEDT,cArquivo,lRefresh)

Local aArea		:= GetArea()
Local cPrePro	:= ""
Local cNivAtu	:= ""
Local cTrfAtu	:= ""
Local cNivel	:= ""
Local nRec		:= 0
Local nQtdAnt	:= 0 
Local aGetCpos	:= {}    
Local cPrompt	:= ""   
Local cCargo	:= ""
Local cBmp		:= ""
Local nTamEDT	:= TAMSX3("AF5_EDT")[1]
Local nTamDEL	:= TAMSX3("AF1_DELIM")[1]
Local cNovEDT	:= ""
If oTree!= Nil
	cAlias	:= SubStr(oTree:GetCargo(),1,3)
	nRecAlias	:= Val(SubStr(oTree:GetCargo(),4,12))
Else
	cAlias := (cArquivo)->ALIAS
	nRecAlias := (cArquivo)->RECNO
	If nOpc == 3
		If cAlias == "AF2"
			Aviso(STR0026, STR0027, {"Ok"}, 2)//"Opcao invalida."###"A tarefa e o ultimo elemento na estrutura do projeto. Novos niveis e tarefas so poderao ser adicionados a uma EDT."
			Return
		EndIf
	EndIf
Endif

dbSelectArea(cAlias)
dbGoto(nRecAlias)
Do Case
	Case nOpc == 3
		If cEDT == "1"
			cNivel := If(cAlias=="AF5",AF5->AF5_NIVEL,"000")
			If cNivel <> "000"
				cPrePro	:= AF5->AF5_ORCAME
				cNivAtu	:= AF5->AF5_NIVEL
				cTrfAtu	:= AF5->AF5_EDT
			EndIf
			
			aGetCpos := {	{"AF5_ORCAME", AF5->AF5_ORCAME,.F.},;
							{"AF5_NIVEL" , Soma1(cNivel),.F.},;
							{"AF5_EDTPAI", cTrfAtu,.F.}}
			
			aAdd(aGetCpos,{"AF5_EDT",FTAGetNum("1",AF5->AF5_ORCAME,cNivel,cTrfAtu,,.F.),.F.})

			nRec	:= FATA530A(3,aGetCpos,cNivel,@lRefresh)
			
			If lRefresh
				cBmp	:= Ft530Bmp("AF5") 
				cCargo	:= "AF5"+StrZero(AF5->(RecNo()),12)
				oTree:AddItem(AllTrim(Substr(AF5->AF5_DESCRI,1,50)),cCargo,cBmp,cBmp,2) 
			EndIf
		Else
			cNivel := If(cAlias=="AF5",AF5->AF5_NIVEL,"000")
			If cNivel <> "000"
				cPrePro	:= AF5->AF5_ORCAME
				cNivAtu	:= AF5->AF5_NIVEL
				cTrfAtu	:= AF5->AF5_EDT
			EndIf
			
			aGetCpos := {	{"AF2_ORCAME", AF5->AF5_ORCAME,.F.},;
							{"AF2_NIVEL" , Soma1(cNivel),.F.},;
							{"AF2_EDTPAI", cTrfAtu,.F.}}
			
			If Substr(cTrfAtu,1,3) <> "ERR"

				cNovEDT := FTAGetNum("2",AF5->AF5_ORCAME,cNivel,cTrfAtu,,.F.)
			
				If (Len(AllTrim(cNovEDT)) + nTamDEL) < nTamEDT
					
					aAdd(aGetCpos,{"AF2_TAREFA",cNovEDT,.F.})
			
					nRec	:= FATA531(3,aGetCpos,cNivel,@lRefresh)
					
					If nRec <> Nil
					 
						If lRefresh 
							AF2->(DbGoTo(nRec))
							cBmp	:= Ft530Bmp("AF2") 
							cCargo	:= "AF2"+StrZero(AF2->(RecNo()),12)
							oTree:AddItem(AllTrim(Substr(AF2->AF2_DESCRI,1,50)),cCargo,cBmp,cBmp,2) 
						EndIf
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณTotaliza as quantidades do projetoณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						
						aTreeIn(@oTree,@aTree,oTree:GetCargo(),"AF2"+Strzero(nRec,12))
						
					EndIf
				Else
					Aviso(STR0026, STR0074, {"Ok"}, 2)
				EndIf
			Else
				Aviso(STR0026, STR0075, {"Ok"}, 2)
			EndIf
		EndIf
	Case nOpc == 2 .And. cAlias == "AF5"
		FATA530A(2,,"000",@lRefresh)
	Case nOpc == 2 .And. cAlias == "AF2"
		FATA531(2,,"000",@lRefresh)
	Case nOpc == 4
	
		If cAlias == "AF5"		
		
			FATA530A(4,,"000",@lRefresh)		
			M->AF5_DESCRI	:= AF5->AF5_DESCRI
			cPrompt	:= AllTrim(Substr(AF5->AF5_DESCRI,1,50))
			
		ElseIf cAlias == "AF2"
		
			nQtdAnt	:= AF2->AF2_QUANT
		
			nRec := FATA531(4,,"000",@lRefresh)
		
			//Atualiza quantidades do projeto
			If lRefresh
				aTreeIn(@oTree,@aTree,oTree:GetCargo(),"AF2"+Strzero(nRec,12))
			EndIf
			
			M->AF2_DESCRI := AF2->AF2_DESCRI
			cPrompt	:= AllTrim(Substr(AF2->AF2_DESCRI,1,50))
			
		EndIf
		
		oTree:ChangePrompt(cPrompt,oTree:GetCargo())
	
	Case nOpc == 5 .AND. (cAlias == "AF2" .OR. cAlias == "AF5")
	
		If Ft530VlPre(cAlias,nRecAlias,@aTree)     
		
			oTree:Disable() 
			 
			If cAlias == "AF5"
				FATA530A(5,,"000",@lRefresh)
			ElseIf cAlias == "AF2"
				FATA531(5,,"000",@lRefresh)  
			EndIf
			
			If lRefresh
				oTree:DelItem()				
			EndIf              
			
			oTree:Enable()   
			
		Else
			lRefresh := .F.
		EndIf

EndCase

FreeUsedCode(.T.)

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTA530Altณ Autor ณ Vendas Clientes        บ Data ณ 20/12/2007 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de alteracao no cadastro do Pre-Projeto.               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTA530Alt(cAlias,nReg,nOpcx)

Local nOpc
Local aCposAlt	:= {}
Local aOldVal	:= {}
Local nx
Local aMemoBk	:= If(Type("aMemos")=="A",aClone(aMemos),{})

Do case
	Case cAlias == "AF1"
		aMemos  	:={{"AF1_OBS","AF1_CODMEM"}}
	Case cAlias == "AF2"
		aMemos  	:={{"AF2_OBS","AF2_CODMEM"}}
	Case cAlias == "AF5"
		aMemos  	:={{"AF5_OBS","AF5_CODMEM"}}
EndCase

For nx := 1 to Len(aCposAlt)
	If AF1->(FieldPos(aCposAlt[nx])) > 0
		aAdd(aOldVal,{aCposAlt[nx],AF1->(FieldGet(AF1->(FieldPos(aCposAlt[nx]))))})
	EndIf
Next

nOpc := AxAltera(cAlias,nReg,nOpcx,,,,,"FTA530OK()")

aMemos	:= aClone(aMemoBk)

Return nOpc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTA530Ok ณ Autor ณ Vendas Clientes       บ Data ณ 20/12/2007  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณValidacao TudoOk do cadastro de Pre-Projetos.                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTA530Ok()

Local lRet	:= .T.

If !MayIUseCode("AF1" + xFilial("AF1") + M->AF1_ORCAME)
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAXCtrMenu  ณ Autor ณ Vendas Clientes     บ Data ณ 20/12/2007  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que controla as propriedades do Menu PopUp.            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AXCtrMenu(oMenu,oTree,lVisual,cArquivo)

Local aArea		:= GetArea()
Local cAlias
Local nRecView

If oTree == Nil
	cAlias	:= (cArquivo)->ALIAS
	nRecView	:= (cArquivo)->RECNO
Else
	cAlias	:= SubStr(oTree:GetCargo(),1,3)
	nRecView	:= Val(SubStr(oTree:GetCargo(),4,12))
	oTree:TreeSeek(oTree:GetCargo())
EndIf

dbSelectArea(cAlias)
dbGoto(nRecView)

If !lVisual

	Do Case
		Case cAlias == "AF5" .And. AF5->AF5_NIVEL=="001"
			oMenu:aItems[1]:Enable()
			oMenu:aItems[2]:Enable()
			oMenu:aItems[3]:Enable()
			oMenu:aItems[4]:Enable()
			oMenu:aItems[5]:Enable()
			oMenu:aItems[6]:Disable()
			oMenu:aItems[7]:Enable()
			oMenu:aItems[8]:Enable()

		Case cAlias == "AF5" .And. AF5->AF5_NIVEL!="001"
			oMenu:aItems[1]:Enable()
			oMenu:aItems[2]:Enable()
			oMenu:aItems[3]:Enable()
			oMenu:aItems[4]:Enable()
			oMenu:aItems[5]:Enable()
			oMenu:aItems[6]:Enable()
			oMenu:aItems[7]:Enable()
			oMenu:aItems[8]:Enable()

		Case cAlias == "AF2"
			oMenu:aItems[1]:Disable()
			oMenu:aItems[2]:Disable()
			oMenu:aItems[3]:Enable()
			oMenu:aItems[4]:Enable()
			oMenu:aItems[5]:Enable()
			oMenu:aItems[6]:Enable()
			oMenu:aItems[7]:Disable()
			oMenu:aItems[8]:Enable()

		Otherwise
			oMenu:aItems[1]:Disable()
			oMenu:aItems[2]:Disable()
			oMenu:aItems[3]:Disable()
			oMenu:aItems[4]:Disable()
			oMenu:aItems[5]:Disable()
			oMenu:aItems[6]:Disable()
			oMenu:aItems[7]:Disable()
			oMenu:aItems[8]:Disable()
			
	EndCase
	
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChangeEDT บAutor  ณVendas Clientes     บ Data ณ  20/12/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a troca da EDTPai da EDT/Tarefa selecionada.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChangeEDT(oTree,aTree,cArquivo)

Local cAlias	:= ""
Local cNivel	:= ""
Local cEDTPai	:= ""
Local cEDTAnt	:= ""
Local nRecno	:= 0
Local aEDT		:= {}
Local aArea		:= GetArea()
Local lRet		:= .F.
Local cOldCode	:= ""
Local cValor	:= ""
Local cEDTOrig	:= ""
Local cEDTDest	:= ""
Local cPrePro	:= ""
Local aAlter	:= {}
Local nX		:= 0
Local nY		:= 0
Local aRelac	:= {"AF3","AF7","ADX"}


// verifica o alias e recno do item selecionado
If oTree != Nil
	cAlias:= SubStr(oTree:GetCargo(),1,3)
	nRecno:= Val(SubStr(oTree:GetCargo(),4,12))
Else
	cAlias := (cArquivo)->ALIAS
	nRecNo := (cArquivo)->RECNO
EndIf

// somente permite a alteracao da EDT Pai de EDT's e Tarefas
If !(cAlias $ "AF2/AF5")
	Return(.F.)
EndIf

// valida o nivel e a data de inicializacao real da EDT/Tarefa selecionada.
// nao permite a troca da EDT principal e tambem de itens que ja foram
// iniciados.
dbSelectArea(cAlias)
dbGoTo(nRecNo)
If &(cAlias + "->"+cAlias+"_NIVEL") == "001"
	Return(.F.)
EndIf

If cAlias == "AF5"
	cPrePro    := AF5->AF5_ORCAME
	cEDTOrig   := AF5->AF5_EDT
Else
	cPrePro    := AF2->AF2_ORCAME
	cEDTOrig   := AF2->AF2_EDTPAI
EndIf

// exibe uma tela de selecao dos projetos para importacao
aEDT := SelEDT("AF5")

If (Len(aEDT) > 0)
	lRet:= .T.
	
	AF5->(dbGoTo(aEDT[2]))
	cEDTPai:= AF5->AF5_EDT
	cNivel := StrZero(Val(AF5->AF5_NIVEL) + 1, TamSX3("AF5_NIVEL")[1])
	
	Do Case
		Case cAlias == "AF2"

			dbSelectArea("AF2")
			dbGoTo(nRecNo)
			
			Ft530AltTT("AF2",nRecno,.F.)
			
			cValor	:= FTAGetNum("2",AF2->AF2_ORCAME,GetNivel(AF2->AF2_ORCAME,cEDTPai),cEDTPai)

			RecLock("AF2",.F.)
			
			cEDTAnt:= AF2->AF2_EDTPAI
			cOldCode := AF2->AF2_TAREFA
			Replace AF2->AF2_TAREFA With cValor
			Replace AF2->AF2_EDTPAI With cEDTPai
			Replace AF2->AF2_NIVEL  With cNivel
			MsUnLock()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza tabelas relacionadasณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nY := 1 to Len(aRelac)            
				aAlter := {}
				DbSelectArea(aRelac[nY])
				DbSetOrder(1)
				DbSeek(xFilial(aRelac[nY])+cPrePro+cOldCode)  
				
				While !(aRelac[nY])->(Eof())	.AND.;
					(aRelac[nY])->&(aRelac[nY]+"_FILIAL")	== xFilial(aRelac[nY])	.AND.;
					(aRelac[nY])->&(aRelac[nY]+"_ORCAME")	== cPrePro 				.AND.;
					(aRelac[nY])->&(aRelac[nY]+"_TAREFA")	== cOldCode
					AAdd(aAlter,(aRelac[nY])->(Recno()))
					(aRelac[nY])->(DbSkip())
				End
				
				For nX := 1 To Len(aAlter)
					(aRelac[nY])->(DbGoTo(aAlter[nX]))
					RecLock(aRelac[nY],.F.)
					Replace (aRelac[nY])->&(aRelac[nY]+"_TAREFA")	With cValor
					MsUnLock()
				Next nX
			Next nY
			
			Ft530AltTT("AF2",nRecno,.T.)
			
		Case cAlias == "AF5"
			// Verifica se a opera็ใo de troca de EDT
			// nใo causa uma refer๊ncia circular
			If !CheckRef(cPrePro, cEDTOrig, cEDTPai)

				dbSelectArea("AF5")
				dbGoTo(nRecNo)

				Ft530AltTT("AF5",nRecno,.F.)

				cValor	:= FTAGetNum("1",AF5->AF5_ORCAME,GetNivel(AF5->AF5_ORCAME, cEDTPai),cEDTPai)
				
				RecLock("AF5",.F.)
				cEDTAnt:= AF5->AF5_EDT
				
				// altera o codigo da EDT se o modo de codigo for automatico
				cOldCode := AF5->AF5_EDT
				AF5->AF5_EDT := cValor
				Replace AF5->AF5_EDTPAI With cEDTPai
				Replace AF5->AF5_NIVEL  With cNivel
				MsUnLock()
				
				// recalcular os niveis abaixo dela
				AF5Nivel(AF5->AF5_ORCAME, cEdtAnt, AF5->AF5_NIVEL,cValor)
				
				Ft530AltTT("AF5",nRecno,.T.)
				
			Else
				Aviso(STR0028,STR0029,{STR0030}, 2)//"Troca nao efetuada"###"Esta operacao de troca de EDT pai nao pode ser realizada pois causa uma referencia circular."###"Ok"
				
				lRet := .F.
			EndIf
	EndCase
	
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณVendas Clientes     บ Data ณ 20/12/2007  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ		1 - Pesquisa e Posiciona em um Banco de Dados     ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MenuDef()
Local aRotina 	:= {}

aRotina := {{	STR0031,"AxPesqui"  , 0 , 1,,.F.}	,; //"Pesquisar"
			{	STR0010,"FTA530Dlg" , 0 , 2}		,; //"Visualizar"
			{ 	STR0032,"FTA530Dlg" , 0 , 3}		,; //"Incluir"
			{ 	STR0033,"FTA530Alt" , 0 , 4}		,; //"Alt.Cadastro"
			{ 	STR0034,"FTA530Dlg" , 0 , 4}		,; //"Alt.Estrutura"
			{ 	STR0011,"FTA530Dlg" , 0 , 5			}} //"Excluir"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTAGetNumณ Autor ณ Vendas Cliente         ณ Data ณ 09-02-2001 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRetorna proximo numero da EDT do PreProjeto                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTAGetNum(cTipo, cPrePro, cNivelTrf, cEDTPai, cEDTAtual, lLiberaCod)
Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF1	:= AF1->(GetArea())
Local aAreaAF2	:= AF2->(GetArea())
Local cEDT      := ""
Local lZZ		:= .F.
Local cLastEDT  := ""
Local cLastEDT2 := ""
Local cEDTAux   := ""
Local cDelim    := ""
Local cMascara  := ""
Local aEDTAux   := {}
Local nI        := 0
Local nPos      := 0
Local nEDT      := 0
Local nDigitos  := 0
Local cOldNivelTrf := cNivelTrf
Local cEDTIni	:= ''

DEFAULT lLiberaCod	:= .T.
DEFAULT cEDTAtual := ""

//
// Busca no pre-projeto a mascara e delimitador.
//
AF1->(dbSetOrder(1))
AF1->(DbSeek(xFilial("AF1")+cPrePro))

cDelim    := If(AF1->(FieldPos("AF1_DELIM")) > 0,AllTrim(AF1->AF1_DELIM),"")
cMascara  := If(AF1->(FieldPos("AF1_MASCAR")) > 0,AllTrim(AF1->AF1_MASCAR),"")

//
// caso nao tenha informado a mascara.
//
If Empty(cMascara)
	cMascara := "111111111111111111"
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a codificacao e normal ou estruturada.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do Case
	Case Substr(cEDTAtual,1,3)=="ERR"
		AF5->(dbSetOrder(1))
		AF2->(dbSetOrder(1))
		cEDT	:=	Soma1(cEDTAtual)
		While AF5->(DbSeek(xFilial("AF5")+cPrePro+cEDT)).Or.AF2->(DbSeek(xFilial("AF2")+cPrePro+cEDT))
			cEDT	:=	Soma1(cEDT)
		Enddo
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCodificacao Estruturada.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case cTipo == "1"
		cNivelTrf := Soma1(cNivelTrf)
		
		nDigitos:= Val(SubStr(cMascara,Val(cNivelTrf)-1,1))
		
		If (nDigitos > 0)
			cEDTIni := IIf(cNivelTrf == "002",StrZero(1,nDigitos),AllTrim(cEDTPai)+ cDelim + StrZero(1,nDigitos))
		Else
			cEDTIni := IIf(cNivelTrf == "002","1",AllTrim(cEDTPai)+ cDelim + "1")
		EndIf
		
		
		If Empty(cEDTAtual)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPesquisa todas as EDT's filhas.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("AF5")
			dbSetOrder(2)
			DbSeek(xFilial("AF5")+cPrePro+cEDTPai)
			While !AF5->(Eof()) .And. xFilial("AF5")+cPrePro+cEDTPai==;
				AF5->AF5_FILIAL+AF5->AF5_ORCAME+AF5->AF5_EDTPAI
				
				If Substr(AF5->AF5_EDT,1,2) == "ER"
					dbSkip()
					Loop
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณArmazena o codigo da ultima tarefa da edt.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If Len(AllTrim(AF5->AF5_EDT))== Len(AllTrim(cEDTIni)) .And. cLastEDT < AF5->AF5_EDT //(AllTrim(cEDTPai) == Substr(AF5->AF5_EDTPAI,1,Len(AllTrim(cEDTPai))))
					cLastEDT := AllTrim(AF5->AF5_EDT)
				EndIf
				dbSkip()
			End
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPesquisa todas as tarefas filhas.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("AF2")
			dbSetOrder(2)
			DbSeek(xFilial("AF2")+cPrePro+cEDTPai)
			While !AF2->(Eof()) .And. xFilial("AF2")+cPrePro+cEDTPai==;
				AF2->AF2_FILIAL+AF2->AF2_ORCAME+AF2->AF2_EDTPAI
				
				If Substr(AF2->AF2_TAREFA,1,2) == "ER"
					dbSkip()
					Loop
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณArmazena o codigo da ultima tarefa da edt.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If Len(AllTrim(AF2->AF2_TAREFA))== Len(AllTrim(cEDTIni)) .And. cLastEDT < AF2->AF2_TAREFA //(AllTrim(cEDTPai) == Substr(AF2->AF2_EDTPAI,1,Len(AllTrim(cEDTPai))))
					cLastEDT := AllTrim(AF2->AF2_TAREFA)
				EndIf
				dbSkip()
			End
		Else
			cLastEDT := alltrim(cEDTAtual)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDesmembra o codigo da ultima EDT para facilitar a manipulcao dos dados.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nPos:= 0
		cLastEDT2 := cLastEDT
		For nI:= 1 To Len(cLastEDT)
			If !Empty(cDelim)
				nPos   := AT(cDelim,cLastEDT)
				nPos   := IIf(nPos > 0,nPos,Len(cLastEDT)+1)
				cEDTAux:= SubStr(cLastEDT,1,IIf(nPos > 1,nPos-1,1))
			Else
				nPos    := Val(SubStr(cMascara,nI,1))
				cEDTAux := SubStr(cLastEDT,1,IIf(nPos > 1,nPos,1))
			EndIf
			
			If !Empty(cEDTAux)
				aAdd(aEDTAux,cEDTAux)
			EndIf
			
			cLastEDT:= SubStr(cLastEDT,nPos+1,Len(cLastEDT))
		Next nI
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณRealiza a analise dos niveis e compoe a numeracao da nova EDT.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nEDT:= Val(cNivelTrf) - 1
		
		If Len(aEDTAux) == 0 .Or. (Len(aEDTAux) < Val(cNivelTrf) - 1)
			If (nDigitos > 0)
				cEDT := IIf(cNivelTrf == "002",StrZero(1,nDigitos),AllTrim(cEDTPai)+ cDelim + StrZero(1,nDigitos))
			Else
				cEDT := IIf(cNivelTrf == "002","1",AllTrim(cEDTPai)+ cDelim + "1")
			EndIf
		Else
			If aEDTAux[Val(cNivelTrf)-1] == replicate("Z",Len(aEDTAux[Val(cNivelTrf)-1]))
				cEDT := cLastEDT2
			Else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se os ultimos caracteres sao numeros ou letrasณ
				//ณpara realizar a adicao correta.                        ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				aEDTAux[nEDT]:= Soma1(aEDTAux[nEDT])
				
				If aEDTAux[nEDT] == Replicate("0",Len(aEDTAux[nEDT]))
					lZZ	:= .T.
				EndIf
				
				For nI:= 1 To Len(aEDTAux)
					cEDT += aEDTAux[nI]
					
					If nI <> Len(aEDTAux)
						cEDT+= cDelim
					EndIf
					
				Next nI
			EndIf
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se a numeracao ja existe ou se existe inconsistencia ณ
		//ณcom relacao ao tamanho da nova numeracao e o tamanho do campo.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("AF5")
		AF5->(dbSetOrder(1))
		dbSelectArea("AF2")
		AF2->(dbSetOrder(1))
		
		//Se coicide com o codigo do Pre-Projeto incrementar um
		If AF5->(DbSeek(xFilial("AF5") + cPrePro + cEDT + Space(Len(AF5->AF5_EDT)-Len(cEDT)))) .And. AF5->AF5_NIVEL == "001"
			cEDT := Soma1(cEDT)
		Endif
		
		If (Len(cEDT) > Len(AF5->AF5_EDT)) .OR. ( AllTrim(cEDTAtual) == AllTrim(cEDT) ) .Or. lZZ
			dbSelectArea("AF2")
			dbSetOrder(1)
			DbSeek(xFilial("AF2") + cPrePro + "ERR" + Replicate("Z",Len(AF2->AF2_TAREFA)-3),.T.)
			dbSkip(-1)
			If (xFilial("AF2") + cPrePro == AF2->AF2_FILIAL + AF2->AF2_ORCAME) .And. (AF2->AF2_NIVEL <> "001") .And. (SubStr(AF2->AF2_TAREFA,1,3) == "ERR")
				cEDT := Soma1(AF2->AF2_TAREFA)
			Else
				cEDT := "ERR" + StrZero(1,Len(AF2->AF2_TAREFA)-3)
			EndIf
			
			dbSelectArea("AF5")
			dbSetOrder(1)
			DbSeek(xFilial("AF5") + cPrePro + "ERR" + Replicate("Z",Len(AF5->AF5_EDT)-3),.T.)
			dbSkip(-2) // Pula o Nivel 002
			If (xFilial("AF5") + cPrePro == AF5->AF5_FILIAL + AF5->AF5_ORCAME) .And. (AF5->AF5_NIVEL <> "001") .And. (SubStr(AF5->AF5_EDT,1,3) == "ERR")
				cEDT := If(Soma1(AF5->AF5_EDT)>cEDT,Soma1(AF5->AF5_EDT),cEDT)
			Else
				cEDT := If("ERR" + StrZero(1,Len(AF5->AF5_EDT)-3)>cEDT,"ERR"+StrZero(1,Len(AF5->AF5_EDT)-3),cEDT)
			EndIf
			
			While AF5->(DbSeek(xFilial("AF5")+cPrePro+cEDT)) .Or. AF2->(DbSeek(xFilial("AF2")+cPrePro+cEDT))
				If AF5->(!Eof())
					cEDT := Soma1(AF5->AF5_EDT)
				Else
					cEDT := Soma1(AF2->AF2_TAREFA)
				EndIf
			End
		EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCodificacao Sequencial Nao Estruturada.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case cTipo == "2"

		nDigitos:= Val(SubStr(cMascara,Val(cNivelTrf)-1,1))
		
		AF2->( dbSetOrder(1) )
		AF2->( dbSeek( xFilial("AF2")+cPrePro+Replicate("Z",Len(AF2->AF2_TAREFA)),.T.) )
		AF2->( dbSkip(-1) )  
		
		If AF2->( xFilial("AF2")+cPrePro == AF2->(AF2_FILIAL+AF2_ORCAME) .AND. AF2->AF2_NIVEL <> "001" .AND. AllTrim(AF2->AF2_EDTPAI) == AllTrim(cEDTPai) )
			cEDT := AllTrim(AF2->AF2_TAREFA)
			If !Empty(cDelim)
				nPos := Rat(cDelim,cEDT) 
				cEDT := SubStr(cEDT,1,nPos-1) + cDelim + Soma1(SubStr(cEDT,nPos+1,Len(cEDT)))
			Else
				cEDT := Soma1(cEDT)
			EndIf
		Else
			If (nDigitos > 0)
				cEDT := AllTrim(cEDTPai)+ cDelim + StrZero(1,nDigitos)
			Else
				cEDT := AllTrim(cEDTPai)+ cDelim + "1"
			EndIf
		EndIf
		
		While AF5->( dbSeek( xFilial("AF5")+cPrePro+cEDT ) ) .OR. AF2->( dbSeek( xFilial("AF2")+cPrePro+cEDT ) )
			If AF5->(!Eof())
				cEDT := AllTrim(AF5->AF5_EDT)
			Else
				cEDT := AllTrim(AF2->AF2_TAREFA)
			EndIf
			If !Empty(cDelim)
				nPos := Rat(cDelim,cEDT) 
				cEDT := SubStr(cEDT,1,nPos-1) + cDelim + Soma1(SubStr(cEDT,nPos+1,Len(cEDT)))
			Else
				cEDT := Soma1(cEDT)
			EndIf
		End
EndCase


//
// Verifica se o codigo gerado da tarefa esta sendo utilizado,
// em caso positivo gera um novo codigo.
// obs.: deve ser utiliza a string "AF5" pra chave. Pois para gerar o codigo da edt
//       ou tarefa depende sempre das tabelas AF5 e AF2. Evitando a duplicidade de chave.
//
dbSelectArea("AF2")
dbSetOrder(1)
dbSelectArea("AF5")
dbSetOrder(1)
While (AF5->(DbSeek(xFilial("AF5")+cPrePro+PadR(cEDT,Len(AF5->AF5_EDT)))) .Or. AF2->(DbSeek(xFilial("AF2")+cPrePro+PadR(cEDT,Len(AF2->AF2_TAREFA)))) .Or. !MayIUseCode("AF5"+xFilial("AF5")+cPrePro+PadR(cEDT,Len(AF5->AF5_EDT)))) .And. Len(cEDT) <= Len(AF5->AF5_EDT)
	cEDT := FTAGetNum(cTipo,cPrePro,cOldNivelTrf,cEDTPai,cEDT,lLiberaCod)
EndDo

If lLiberaCod
	FreeUsedCode(.T.)
Endif

RestArea(aAreaAF2)
RestArea(aAreaAF1)
RestArea(aAreaAF5)
RestArea(aArea)
Return cEDT

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTADlgAF1ณ Autor ณ Vendas Cliente         ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta a Dialog de visualizacao do Pre-Projeto                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGenerico                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function FTADlgAF1(cTitle,oMenu,oTree,aTree,cFilhos,bChange,lConfirma,aMenu,oDlg,nOpcx)

Local oPanel
Local aSVAlias	:= {}
Local aHeadGD	:= {} 
Local aColsGD	:= {}
Local nTop      := oMainWnd:nTop+35
Local nLeft     := oMainWnd:nLeft+10
Local nBottom   := oMainWnd:nBottom-12
Local nRight    := oMainWnd:nRight-10
Local nBottomEn	:= 0
Local nOldEnch	:= 3
Local oFont
Local aButtons  := {}
Local nX        := 0
Local lMemory	:= .F.
Local oGetProd	:= Nil  
Local lModelo	:= IsInCallStack("FATA530A")
Local aTitles	:= {STR0035,STR0036}	//"Total de produtos"###"Produtos adicionais"
Local nGdOpc	:= IIf(INCLUI .OR. ALTERA,GD_INSERT+GD_UPDATE+GD_DELETE,0)
Local lRet		:= .T.
Local lAltBkp	:= ALTERA
Local lIncBkp	:= INCLUI
Local aCampos	:= {}
Local aFolder	:= {}  
Local oPanelTree
Local oPanelMsmGet
Local oPanelGD 
Local oLayer := FWLayer():new()


PRIVATE bRefresh	:= {|| FTA530Tree(@oTree,@aTree,cFilhos,.T.,,,.T.),Eval(oTree:bChange)}
Private aTELA[0][0]
Private aGETS[0]

DEFAULT bChange := {|| Nil }
DEFAULT cFilhos := "AF1,AF5,AF2,AF3"// Alias que sao amarrados ao TREE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega as variaveis de memoria do AF1.              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory("AF1",.F.)
RegToMemory("AF5",.T.)
RegToMemory("AF2",.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera as variaveis de controle de inclusao/alteracao paraณ
//ณnao gerar erros nos inicializadores padrao da tabela AF3  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
INCLUI	:= .T.
ALTERA	:= .F.
RegToMemory("AF3",.T.)
ALTERA	:= lAltBkp
INCLUI	:= lIncBkp


DEFINE FONT oFont NAME "Arial" SIZE 0, -10
DEFINE MSDIALOG oDlg TITLE cTitle OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight
oDlg:lMaximized := .T.
       
	For nx := 1 to Len(aMenu)
     Aadd(aButtons,{aMenu[nx][3],aMenu[nx][2],aMenu[nx][1],aMenu[nx][1],{|| .T.}})
    Next 
  
//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botใo de fechar
oLayer:init(oDlg,.F.)

//Cria as colunas do Layer
oLayer:addCollumn('Col01',30,.F.)
oLayer:addCollumn('Col02',70,.F.)  

//Adiciona Janelas as colunas
oLayer:addWindow('Col01','C1_Win01',,100,.F.,.F.,)

oLayer:addWindow('Col02','C2_Win01',,50,.F.,.T.,)
oLayer:addWindow('Col02','C2_Win02',,50,.F.,.F.,)

oPanelTree := oLayer:getWinPanel('Col01','C1_Win01')
oPanelMsmGet := oLayer:getWinPanel('Col02','C2_Win01')
oPanelGD := oLayer:getWinPanel('Col02','C2_Win02')


aAdd(aSVAlias,"AF2")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"AF5") 
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"AF1")
aCampos := Ft530Field("AF1",Nil,@aFolder)
aAdd(aObj,{MsMGet():New("AF1",AF1->(RecNo()),nOpcx,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet,,lMemory,,,,,aCampos,aFolder),aClone(aGets),aClone(aTela),Nil,Nil,Nil})
aObj[3][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTotaliza os produtos utilizados no pre-projetoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aObj[3][4] := TFolder():New(1,1,aTitles,{},oPanelGD,,,,.T.,.T.,1000,1000)
aObj[3][4]:bSetOption:={|nFolder| A530PrdSet(nFolder,aObj[3][4]:nOption) }
aObj[3][4]:Align := CONTROL_ALIGN_ALLCLIENT

Ft530Prod(@aHeadGD,@aColsGD)
aObj[3][5] := MsNewGetDados():New(0,0,oPanelGD:NHEIGHT,oPanelGD:NWIDTH,0,,,,,,512,,,,aObj[3][4]:aDialogs[1],aHeadGD,aColsGD)
aObj[3][5]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
ALTERA := .T.
INCLUI := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProdutos adicionaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeadGD := {}      
aColsGD := {}
FillGetDados(4,"AF3",1,xFilial("AF3")+M->AF1_ORCAME,{||AF3->AF3_FILIAL+AF3->AF3_ORCAME},;
	{||Empty(AF3->AF3_TAREFA)},{"AF3_FATOR","AF3_COMPOS","AF3_CALCTR","AF3_TURNO"},,,,,,@aHeadGD,@aColsGD)

//Inicializa o AF3_ITEM (sequencial da linha)
nX	:=  aScan(aHeadGD,{|x|AllTrim(x[2]) == "AF3_ITEM"})
If (nX > 0) .AND. (Len(aColsGD) == 1) .AND. Empty(aColsGD[1][nX])
	aColsGD[1][nX]	:= "01"
EndIf

aObj[3][6] := MsNewGetDados():New(0,0,oPanelGD:NHEIGHT,oPanelGD:NWIDTH,nGdOpc,"A530PrLok","A530PrTok","+AF3_ITEM",,,512,,oPanelGD,,aObj[3][4]:aDialogs[2],aHeadGD,aColsGD)
aObj[3][6]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

//Prepara a funcao FTA531Prod para acessar dados desta getdados
nX := aScan(aObj[3][6]:aHeader,{|x|AllTrim(x[2])=="AF3_PRODUT"})
aObj[3][6]:aHeader[nX][6] := "FTA531Prod(.T.)"

//Torna o campo AF3_QUANT alteravel
nX := aScan(aObj[3][6]:aHeader,{|x|AllTrim(x[2])=="AF3_QUANT"}) 
aObj[3][6]:aInfo[nX][5] 	:= "A"
aObj[3][6]:aHeader[nX][14]	:= "A"

Ft530PutVl(@aObj[3][1])

oTree := xTree():New(14, 2,((oDLg:nBottom-oDLg:nTop)/2)-25, 150, oPanelTree)
oTree:SetFont(oFont)
oTree:Align 	:= CONTROL_ALIGN_ALLCLIENT
oTree:bChange 	:= {|| FTAView(@oPanelMsmGet,@oLayer,@oPanelGD,@oTree,@aSVAlias,{0,0,nBottomEn,(nRight-nLeft)/2-145},@nOldEnch,@oPanel,nOpcx),Eval(bChange)}
oTree:lShowHint	:= .F.
oTree:bValid	:= {|| GrvItem(@oTree,@aTree,nOpcX)}
oTree:bRClicked:=  {|oObj,nX,nY| oMenu:Activate( nX-30, nY-100, oObj )}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPermite selecionar item como marcado/desmarcado somenteณ
//ณna montagem do projeto                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lModelo
	oTree:bLDblClick:= {|| If(SubStr(oTree:GetCargo(),1,3)=="AF2",Ft530ChgIt(@oTree,@aTree),Nil)}
EndIf

FTA530Tree(@oTree,@aTree,cFilhos,.T.)

If !Empty(oTree:GetCargo())
	AtuMemory(SubStr(oTree:GetCargo(),1,3),Val(SubStr(oTree:GetCargo(),4,12)))
EndIf

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,if(lConfirma<>nil,{||lConfirma:=.T.,oDlg:End()},{|| If(GrvItem(@oTree,@aTree,nOpcX).AND.Ft530GrPrA(),oDlg:End(),.F.)}),If (lConfirma<>nil, {||lConfirma :=.F.,oDlg:End()},{|| lRet:=.F.,oDlg:End()}),,aButtons))


ALTERA := lAltBkp
INCLUI := lIncBkp
                                                                                                             
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTAView   ณ Autor ณ Vendas Cliente        ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que monta a Tarefa no Tree do Pre-Projeto              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FTAView(oPanelMsmGet,oLayer,oPanelGD,oTree,aSVAlias,aPos,nOldEnch,oPanel,nOpcx)

Local cAlias	:= SubStr(oTree:GetCargo(),1,3)
Local nRecView	:= Val(SubStr(oTree:GetCargo(),4,12))
Local nPosAlias	:= aScan(aSVAlias,cAlias)
Local aCampos	:= {}
Local aFolder	:= {}
Local aColsNew	:= {}
Local aHeadNew	:= {}

If Val(oTree:CurrentNodeID) == 1
	cAlias 		:= "AF1"
	AF1->(DbSetOrder(1))
	AF1->(DbSeek(xFilial("AF1")+M->AF1_ORCAME))
	nRecView	:= AF1->(Recno())
EndIf

If nRecView <> 0

	//Oculta Enchoice
	If ( Len(aObj) >= nOldEnch ) .AND. (aObj[nOldEnch][1] <> Nil)
		aObj[nOldEnch][1]:Hide()
	EndIf 
	
	//Oculta Folder
	If ( Len(aObj) >= nOldEnch ) .AND. (aObj[nOldEnch][4] <> Nil)
		aObj[nOldEnch][4]:Hide()
	EndIf
	
	If (aObj[nOldEnch][2] <> Nil) .AND. (aObj[nOldEnch][3] <> Nil)
		aObj[nOldEnch][2]	:= aClone(aGets)
		aObj[nOldEnch][3]	:= aClone(aTela) 
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOculta Folderณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOldEnch == 3 .AND. (aObj[nOldEnch][4] <> Nil)
		aObj[nOldEnch][4]:Hide()
	EndIf

	Do Case
		Case cAlias == "AF1"
			aGets	:= aClone(aObj[3][2])
			aTela	:= aClone(aObj[3][3])
		Case cAlias == "AF5"
			aGets	:= aClone(aObj[2][2])
			aTela	:= aClone(aObj[2][3])
		Case cAlias == "AF2"
			aGets	:= aClone(aObj[1][2])
			aTela	:= aClone(aObj[1][3])
	EndCase

	dbSelectArea(cAlias)
	MsGoto(nRecView)
	
	If cAlias == "AF5"
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCalcula total da EDTณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		Ft530TtAF5(AF5->AF5_ORCAME,AF5->AF5_EDT)
	EndIf

	AtuMemory(cAlias)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza dadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Do Case
		Case cAlias == "AF3"
			SB1->(dbSetOrder(1))
			SB1->(DbSeek(xFilial()+AF3->AF3_PRODUT))
			M->AF3_TIPO	:= SB1->B1_TIPO
			M->AF3_UM	:= SB1->B1_UM
			M->AF3_SEGUM := SB1->B1_SEGUM
			M->AF3_DESCRI:= SB1->B1_DESC
		Case cAlias == "AF7"
			AF2->(dbSetOrder(1))
			AF2->(DbSeek(xFilial()+AF7->AF7_ORCAME+AF7->AF7_PREDEC)) // Verificar
			M->AF7_DESCRI := AF2->AF2_DESCRI
		Case cAlias == "AF1" 
			aColsNew	:= {}
			aHeadNew	:= {}
			Ft530Prod(@aHeadNew,@aColsNew)
			aObj[3][5]:SetArray(aColsNew,.T.)
			aObj[3][5]:Refresh()
	EndCase	      

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza interfaceณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPosAlias > 0
		Do Case
			Case cAlias == "AF2" 
				If aObj[1][1] == Nil
					aCampos	:= Ft530Field("AF2",Nil,@aFolder)
				   	aObj[1][1] := MsMGet():New("AF2",AF2->(RecNo()),nOpcx,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet,,.F.,,,,,aCampos,aFolder) //tela tarefa
					aObj[1][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
					Ft530PutVl(aObj[1][1])
				EndIf
				Ft530Fold(@oPanelGD,,nOpcx)
				aObj[1][1]:Show()
				aObj[1][1]:Refresh()    
				aObj[1][4]:Show()
				aObj[1][4]:Refresh()
				nOldEnch:=1
			Case cAlias == "AF5"
				If aObj[2][1] == Nil 
					aCampos	:= Ft530Field("AF5",Nil,@aFolder) 
					aObj[2][1] := MsMGet():New("AF5",AF5->(RecNo()),nOpcx,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet,,.F.,,,,,aCampos,aFolder) //tela EDT 
					aObj[2][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
					Ft530PutVl(aObj[2][1])
				EndIf
				aObj[2][1]:Show()
				aObj[2][1]:Refresh() 
				noldEnch:=2	
			Case cAlias == "AF1"  
				aObj[3][4]:Show()
				aObj[3][1]:Show()
				aObj[3][1]:Refresh() 
				noldEnch:=3				
		EndCase
	EndIf
	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTA530Treeณ Autor ณ Vendas Cliente        ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que realiza a montagem do Tree da Estrutura do         ณฑฑ
ฑฑณ          ณPre-Projeto atual                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function FTA530Tree(oTree,aTree,cFilhos,lReset,lInsTask,cModelo,lDisplay)

Local lRet                      

lRet := Processa({||AuxTree(oTree,aTree,cFilhos,lReset,lInsTask,cModelo,lDisplay)},STR0040) //"Carregando Estrutura..."

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAuxTree   ณ Autor ณ Vendas Cliente        ณ Data ณ 08.01.2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que monta o Tree do Pre-Projeto por EDT                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGenerico                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AuxTree(oTree,aTree,cFilhos,lReset,lInsTask,cModelo,lDisplay)

Local aArea		:= GetArea()

Local cChaveAnt := oTree:GetCargo()
Local lCopia	:= cModelo <> Nil

DEFAULT cFilhos 	:= "AF1,AF5,AF2,AF3,AF7"// Alias que sao amarrados ao TREE
DEFAULT lReset 		:= .T.                                                    
DEFAULT	lInsTask	:= .T.
DEFAULT	cModelo		:= M->AF1_ORCAME 
DEFAULT lDisplay := .F.

cModelo	:= cModelo + Space(Tamsx3("AF5_ORCAME")[1]-Len(cModelo))

If lReset  
	aTree := {}
	oTree:BeginUpdate()
	oTree:Reset()

	oTree:EndUpdate()
EndIf

oTree:Disable()
oTree:BeginUpdate()

If lCopia	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona a Tree --------------------------------------  ณ
	//ณSomente o comando TreeSeek deveria funcionar, mas por    ณ
	//ณalgum motivo o arquivo de trabalho paralelo da arvore naoณ
	//ณfica posicionado apos insercoes seguidas.                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oTree:TreeSeek(aTree[1][1])	//Posiciona a arvore na raiz principal
	
	AF5->(DbGoTo(Val(SubStr(aTree[1][1],4,12)))) //Posiciona AF5 na raiz 
	AF7->(DbSetOrder(1)) //AF7_FILIAL+AF7_ORCAME+AF7_TAREFA+AF7_ITEM
	AF3->(DbSetOrder(1)) //AF3_FILIAL+AF3_ORCAME+AF3_TAREFA+AF3_ITEM
	AF2->(DbSetOrder(2)) //AF2_FILIAL+AF2_ORCAME+AF2_EDTPAI+AF2_ORDEM
	AF5->(DbSetOrder(2)) //AF5_FILIAL+AF5_ORCAME+AF5_EDTPAI+AF5_ORDEM

	cNextEDT	:= Ft530NwEdt()

	Begin Transaction
	nRec := Ft530Copia(cModelo,M->AF1_ORCAME,cNextEDT,,,AF5->AF5_EDT)
	End Transaction

	If nRec > 0   

		AF5->(DbGoTo(nRec))    
	
		ProcRegua(Ft530Count("AF2",AF5->AF5_FILIAL+cModelo,1,"AF2->AF2_FILIAL+AF2->AF2_ORCAME"))
	
		AddEDT(@oTree,@aTree,AF5->AF5_ORCAME+AF5->AF5_EDT,cFilhos, 2,"AF5"+StrZero(AF5->(RecNo()),12),lInsTask)
		
	EndIf
	
Else    

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณConta quantos itens tem o modeloณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If _nRecAF2 == 0
		_nRecAF2	:= Ft530Count("AF2",xFilial("AF2")+AF1->AF1_ORCAME,1,"AF2->AF2_FILIAL+AF2->AF2_ORCAME")
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria elementos da arvoreณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcRegua(_nRecAF2)
	AF5->( dbSetOrder(3) )
	AF5->( dbSeek( xFilial("AF5")+AF1->AF1_ORCAME+"001") )
	cChaveAnt := "AF5"+StrZero(AF5->(RecNo()),12)
	While AF5->( !Eof() .AND. AF5_FILIAL+AF5_ORCAME+AF5_NIVEL == xFilial("AF5")+AF1->AF1_ORCAME+"001" )
		AddEDT(@oTree,@aTree,AF5->AF5_ORCAME+AF5->AF5_EDT,cFilhos,  2,"AF5"+StrZero(AF5->(RecNo()),12),lInsTask)
		AF5->(dbSkip())
	End	

EndIf

oTree:EndUpdate()
oTree:TreeSeek(cChaveAnt)
oTree:Enable()

If lDisplay
	oTree:Display()
	oTree:TreeSeek(cChaveAnt)
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAddEDT   ณ Autor ณ Vendas Cliente         ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que monta o a Tarefa no Tree do Pre-Projeto.           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AddEDT(oTree,aTree,cChave,cFilhos,nNivel,cSeekAdd,lInsTask,lCriacao)

Local nx		:= 0
Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF2	:= AF2->(GetArea())
Local aAuxArea  := {}
Local aDocAF5	:= {}
Local cCargo	:= "AF5"+StrZero(AF5->(RecNo()),12)
Local cBmp		:= ""


Local aNodes := {}
Local nNode  := 0   

Default lCriacao	:= .F.

cBmp := Ft530Bmp("AF5")
aTreeIn(@oTree,@aTree,cSeekAdd,cCargo)
oTree:TreeSeek(cSeekAdd)  

If Empty(oTree:aNodes) .OR. lCriacao   
	lCriacao	:= .T.     
	oTree:AddTree(AF5->AF5_DESCRI,cBmp,cBmp,cCargo)
Else
	oTree:AddItem(AF5->AF5_DESCRI,cCargo,cBmp,cBmp,2 ) 
EndIf       

cSeekAdd := cCargo
oTree:TreeSeek(cSeekAdd)

If lInsTask
	AF2->( dbSetOrder(2) )
	AF2->( dbSeek( xFilial("AF2")+cChave) )
	While AF2->( !Eof() .AND. AF2_FILIAL+AF2_ORCAME+AF2_EDTPAI == xFilial("AF2")+cChave )
		aAdd(aNodes, {PMS_TASK,;
		              AF2->(Recno()),;
		              If(Empty(AF2->AF2_ORDEM), "000", AF2->AF2_ORDEM),;
		              AF2->AF2_TAREFA})
		AF2->( dbSkip() )
	End
EndIf

AF5->( dbSetOrder(2) )
AF5->( dbSeek(xFilial()+cChave) )
While AF5->( !Eof() .And. AF5_FILIAL+AF5_ORCAME+AF5_EDTPAI == xFilial("AF5")+cChave )
	aAdd(aNodes, {PMS_WBS,;
	              AF5->(Recno()),;
	              If(Empty(AF5->AF5_ORDEM), "000", AF5->AF5_ORDEM),;
	              AF5->AF5_EDT})
	AF5->( dbSkip() )
EndDo

aSort(aNodes, , , {|x, y| x[3]+x[4] < y[3]+y[4]})

For nNode := 1 To Len(aNodes)
	If aNodes[nNode][1] = PMS_TASK
	
		IncProc(STR0041) //"Carregando itens da proposta"

		AF2->(dbGoto(aNodes[nNode][2]))
		
		cCargo := "AF2"+StrZero(AF2->(RecNo()),12)
		cBmp	:= Ft530Bmp("AF2")
		aTreeIn(@oTree,@aTree,cSeekAdd,cCargo) 

		oTree:TreeSeek(cSeekAdd)  
		
		If lCriacao
			oTree:AddTree(AllTrim(Substr(AF2->AF2_DESCRI,1,50)),cBmp,cBmp,cCargo)
			oTree:EndTree()
		Else
			oTree:AddItem(AllTrim(Substr(AF2->AF2_DESCRI,1,50)),cCargo,cBmp,cBmp,2) 
		EndIf
		
		oTree:TreeSeek(cCargo) 

	Else
		AF5->(dbGoto(aNodes[nNode][2]))

		AddEDT( @oTree,@aTree, AF5->AF5_ORCAME+AF5->AF5_EDT   ,cFilhos,nNivel,cSeekAdd,lInsTask,lCriacao)
	EndIf
Next

If lCriacao
	oTree:EndTree()
EndIf

RestArea(aAreaAF2)
RestArea(aAreaAF5)
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ   GetNivel ณ Autor ณ Vendas Cliente       ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna o codigo de nivel de uma EDT                          ณฑฑ
ฑฑณ          ณ                                                               ณฑฑ
ฑฑณ          ณ Esta funcao retorna o codigo de nivel de uma EDT.             ณฑฑ
ฑฑณ          ณ                                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetNivel(cPrePro, cEDT)

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local cNivel	:= "000"  

AF5->(dbSetOrder(1))  //AF5_FILIAL+AF5_ORCAME+AF5_EDT+AF5_ORDEM

If AF5->( dbSeek(xFilial("AF5")+cPrePro+cEDT) )
	cNivel := AF5->AF5_NIVEL
EndIf

RestArea(aAreaAF5)
RestArea(aArea)

Return cNivel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณCheckRef ณ Autor ณ Vendas Cliente         ณ Data ณ 08/01/2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Verifica se ้ a partir da EDT destino ้ possํvel             ณฑฑ
ฑฑณ          ณ chegar a EDT de origem, ou seja, ela percorre a              ณฑฑ
ฑฑณ          ณ a แrvore na ordem inversa, at้ chegar na EDT                 ณฑฑ
ฑฑณ          ณ principal ou encontrar a EDT origem.                         ณฑฑ
ฑฑณ          ณ                                                              ณฑฑ
ฑฑณ          ณ Assume que a EDT origem e a EDT destino pertencem ao mesmo   ณฑฑ
ฑฑณ          ณ pre-projeto.                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CheckRef(cPrePro, cEDTOrig, cEDTDest)
Local aArea    := GetArea()
Local aAreaAF5 := AF5->(GetArea())
Local cEDTProx := ""
Local lRet     := .T.   

// a EDT origem e EDT destino nใo podem
// ser a mesma
If cEDTOrig  == cEDTDest
	lRet := .T.	
Else
	// se a EDT destino for igual o or็amento
	// a EDT origem nใo foi encontrada
	If AllTrim(cEDTDest) == AllTrim(cPrePro)
		lRet := .F.
	Else
		AF5->(dbSetOrder(1)) 	//AF5_FILIAL+AF5_ORCAME+AF5_EDT
		If AF5->(DbSeek(xFilial("AF5") + cPrePro + cEDTDest))
			cEDTProx := AF5->AF5_EDTPAI
			lRet := CheckRef(cPrePro, cEDTOrig, cEDTProx)
		EndIf
	
	EndIf
EndIf  

RestArea(aAreaAF5)
RestArea(aArea)   

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTAExcAF1  ณ Autor ณ Vendas Cliente       ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExecuta a exclusao de um Pre-Projeto                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 : Codigo do Orcamento                                   ณฑฑ
ฑฑณ          ณExpN2 : RecNo do Orcam. ( Opcional )                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGenerico                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTAExcAF1(cPrePro,nRecAF1)

Local aArea	:= GetArea()
Local aAreaAF3	:= AF3->(GetArea())
Local aAreaAF2	:= AF2->(GetArea())
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF7	:= AF7->(GetArea())
Local aRecnos	:= {}
Local nX		:= 0
Local lContinua	:= .T.
Local cTpPerg	:= If(IsInCallStack("FATA530A"),"2","3")

If nRecAF1 <> Nil
	dbSelectArea("AF1")
	dbGoto(nRecAF1)
	cPrePro	:= AF1->AF1_ORCAME
Else
	dbSelectArea("AF1")
	dbSetOrder(1)
	lContinua	:= DbSeek(xFilial()+cPrePro)
	nRecAF1		:= RecNo()
EndIf

If lContinua

	Begin Transaction

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros nas EDTs                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF5")
	dbSetOrder(1)
	DbSeek(xFilial()+cPrePro)
	While !AF5->(Eof()) .And. xFilial("AF5")+cPrePro==AF5->AF5_FILIAL+AF5->AF5_ORCAME
		FTAExcAF5(,,AF5->(RecNo()))
		dbSkip()
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui registros de produtos adicionais (sem tarefa)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF3")
	dbSetOrder(1)
	DbSeek(xFilial()+cPrePro)
	While !AF3->(Eof()) .And. xFilial("AF3")+cPrePro==AF3->AF3_FILIAL+AF3->AF3_ORCAME
		RecLock("AF3",.F.)
		dbDelete()
		MsUnLock()
		AF3->(DbSkip())
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui perguntas relacionadas ao AF1ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AG6")
	dbSetOrder(1) //"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_LOCAL+AG6_CODPER"
	dbSeek(xFilial("AG6")+cTpPerg+cPrePro)
	aRecnos	:= {}
	
	While !AG6->(Eof()) 					.AND.;
		AG6->AG6_FILIAL	== xFilial("AG6")	.AND.;
		AG6->AG6_TIPO	== cTpPerg			.AND.;
		AG6->AG6_CODPRO	== cPrePro
		
		AAdd(aRecnos,AG6->(Recno()))
		
		AG6->(DbSkip())
	End
	
	For nX := 1 to Len(aRecnos)

		AG6->(DbGoTo(aRecnos[nX]))
		RecLock("AG6",.F.)
		DbDelete()
		MsUnLock()

	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclui o refistro do AF1                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF1")
	dbGoto(nRecAF1)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui o memo, se houverณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Type("aMemos") == "A"
		For nX := 1 to Len(aMemos)
			cVar := aMemos[nX][1]
			If (PrefixoCpo("AF1") $ cVar) .AND. !Empty(AF1->&(aMemos[nX][2]))
				MSMM( AF1->&(aMemos[nX][2]),,,,2)
			EndIf
		Next nX
	EndIf
	
	RecLock("AF1",.F.,.T.)
	dbDelete()
	MsUnlock()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclui os segmentos de negocios relacionados ao Modelo. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If AliasInDic("AG0")
		DbSelectArea("AG0")
		DbSetOrder(1)
		If DbSeek(xFilial("AG0")+cPrePro)
			While !AG0->(Eof()) .AND. AG0->AG0_MODELO == cPrePro
				RecLock("AG0",.F.)
				dbDelete()
				MsUnLock()
				AG0->(DbSkip())
			End
		EndIf
	EndIf
	
	End Transaction
EndIf

RestArea(aAreaAF2)
RestArea(aAreaAF3)
RestArea(aAreaAF5)
RestArea(aAreaAF7)
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTAExcAF2  ณ Autor ณ Vendas Cliente       ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExecuta a exclusao de uma Tarefa.                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 : Codigo do Pre-Projeto                                 ณฑฑ
ฑฑณ          ณExpC3 : Codigo da Tarefa                                      ณฑฑ
ฑฑณ          ณExpN4 : RecNo da Tarefa ( Opcional )                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGenerico                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTAExcAF2(cPrePro,cTarefa,nRecAF2)

Local aArea	:= GetArea()
Local aAreaAF2	:= AF2->(GetArea())
Local aAreaAF3	:= AF3->(GetArea())
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF7	:= AF7->(GetArea())
Local lContinua	:= .T.
Local cEdtPai   := ""
Local nX		:= 0
Local nQuant	:= 0 
Local aRecnos	:= {}  
Local cTpPerg	:= If(IsInCallStack("FATA530A"),"2","3")

If nRecAF2<>Nil
	dbSelectArea("AF2")
	dbGoto(nRecAF2)
	cPrePro	:= AF2->AF2_ORCAME
	cNivelTrf	:= AF2->AF2_NIVEL
	cTarefa		:= AF2->AF2_TAREFA
	cEdtPai     := AF2->AF2_EDTPAI
Else
	dbSelectArea("AF2")
	dbSetOrder(1)
	lContinua	:= DbSeek(xFilial()+cPrePro+cTarefa)
	nRecAF2		:= RecNo()
	cEdtPai     := AF2->AF2_EDTPAI
EndIf

If lContinua  
	
	Begin Transaction

	nQuant		:= AF2->AF2_QUANT
	
	DbSelectArea("AF5")
	DbSetOrder(1) //AF5_FILIAL+AF5_ORCAME+AF5_EDT
	If DbSeek(xFilial("AF5")+cPrePro+cEdtPai)
		RecLock("AF5",.F.)
		AF5->AF5_QUANT	-= nQuant
		MsUnLock()
		While !Empty(AF5->AF5_EDTPAI)
			cEdtPai := AF5->AF5_EDTPAI
			If AF5->(DbSeek(xFilial("AF5")+cPrePro+cEdtPai))
				RecLock("AF5",.F.)
				AF5->AF5_QUANT	-= nQuant
				MsUnLock() 
			EndIf
		End
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF3 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF3")
	dbSetOrder(1)
	DbSeek(xFilial()+cPrePro+cTarefa)
	While !AF3->(Eof()) .And. xFilial("AF3")+cPrePro+cTarefa == AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA
		RecLock("AF3",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF7 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF7")
	dbSetOrder(1)
	DbSeek(xFilial()+cPrePro+cTarefa)
	While !AF7->(Eof()) .And. xFilial("AF7")+cPrePro+cTarefa == AF7->AF7_FILIAL+AF7->AF7_ORCAME+AF7->AF7_TAREFA
		RecLock("AF7",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF7 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF7")
	dbSetOrder(2)
	DbSeek(xFilial()+cPrePro+cTarefa)
	While !AF7->(Eof()) .And. xFilial("AF7")+cPrePro+cTarefa == AF7->AF7_FILIAL+AF7->AF7_ORCAME+AF7->AF7_PREDEC
		RecLock("AF7",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF3 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("ADX")
	dbSetOrder(1)
	DbSeek(xFilial("ADX")+cPrePro+cTarefa)
	While !ADX->(Eof()) .And. xFilial("ADX")+cPrePro+cTarefa == ADX->ADX_FILIAL+ADX->ADX_ORCAME+ADX->ADX_TAREFA
		
		If !Empty(ADX->ADX_CODMEM)
			MSMM( ADX->ADX_CODMEM,,,,2)		
		EndIf      
		
		RecLock("ADX",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
		
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui perguntas relacionadas ao AF2ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AG6")
	dbSetOrder(1) //"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_LOCAL+AG6_CODPER"
	dbSeek(xFilial("AG6")+cTpPerg+cPrePro+cTarefa)
	aRecnos	:= {}
	
	While !AG6->(Eof()) 					.AND.;
		AG6->AG6_FILIAL	== xFilial("AG6")	.AND.;
		AG6->AG6_TIPO	== cTpPerg			.AND.;
		AG6->AG6_CODPRO	== cPrePro			.AND.;
		AG6->AG6_LOCAL	== cTarefa
		
		AAdd(aRecnos,AG6->(Recno()))
		
		AG6->(DbSkip())
	End
	
	For nX := 1 to Len(aRecnos)

		AG6->(DbGoTo(aRecnos[nX]))
		RecLock("AG6",.F.)
		DbDelete()
		MsUnLock()

	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclui o refistro do AF2                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF2")
	dbGoto(nRecAF2)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui o memo, se houverณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Type("aMemos") == "A"
		For nX := 1 to Len(aMemos)
			cVar := aMemos[nX][1]
			If (PrefixoCpo("AF2") $ cVar) .AND. !Empty(AF2->&(aMemos[nX][2]))
				MSMM( AF2->&(aMemos[nX][2]),,,,2)
			EndIf
		Next nX
	EndIf
	
	RecLock("AF2",.F.,.T.)
	dbDelete()
	MsUnlock()
	
	End Transaction
	
EndIf	
	
RestArea(aAreaAF2)
RestArea(aAreaAF3)
RestArea(aAreaAF5)
RestArea(aAreaAF7)
RestArea(aArea) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFTAExcAF5  ณ Autor ณ Edson Maricate       ณ Data ณ 09-02-2001 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExecuta a exclusao de uma EDT.                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 : Codigo do Orcamento                                   ณฑฑ
ฑฑณ          ณExpC3 : Codigo da EDT                                         ณฑฑ
ฑฑณ          ณExpN4 : RecNo da EDT    ( Opcional )                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGenerico                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTAExcAF5(cPrePro,cEDT,nRecAF5)

Local aArea	:= GetArea()
Local aAreaAF2	:= AF2->(GetArea())
Local aAreaAF3	:= AF3->(GetArea())
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF7	:= AF7->(GetArea())
Local lContinua	:= .T.
Local nX		:= 0

If nRecAF5<>Nil
	dbSelectArea("AF5")
	dbGoto(nRecAF5)
	cPrePro	:= AF5->AF5_ORCAME
	cEDT		:= AF5->AF5_EDT
Else
	dbSelectArea("AF5")
	dbSetOrder(1)
	lContinua	:= DbSeek(xFilial()+cPrePro+cEDT)
	nRecAF5		:= RecNo()
EndIf

If lContinua

	Begin Transaction

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF2 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF5->( dbSetOrder(2) )
	AF5->( dbSeek( xFilial("AF5")+cPrePro+cEDT ) )
	While AF5->( !Eof() .And. xFilial("AF5")+cPrePro+cEDT == AF5_FILIAL+AF5_ORCAME+AF5_EDTPAI )
		FTAExcAF5(,,AF5->(RecNo()))
		AF5->( dbSkip() )
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica a existencia de registros no AF2 e efetua a exclusao   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF2->( dbSetOrder(2) )
	AF2->( dbSeek( xFilial("AF2")+cPrePro+cEDT ) )
	While AF2->( !Eof() .And. xFilial("AF2")+cPrePro+cEDT == AF2_FILIAL+AF2_ORCAME+AF2_EDTPAI )
		FTAExcAF2(,,AF2->(RecNo()))
		AF2->( dbSkip() )
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclui o registro do AF5                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF5->( dbGoto(nRecAF5) )
	RecLock("AF5",.F.,.T.) 
	
	If Type("aMemos") == "A"
		For nX := 1 to Len(aMemos)
			cVar := aMemos[nX][1]
			If (PrefixoCpo("AF5") $ cVar) .AND. !Empty(AF5->&(aMemos[nX][2]))
				MSMM( AF5->&(aMemos[nX][2]),,,,2)
			EndIf
		Next nX
	EndIf
	
	AF5->( dbDelete() )
	AF5->( MsUnlock() )
	
	End Transaction
	
EndIf	
	
RestArea(aAreaAF2)
RestArea(aAreaAF3)
RestArea(aAreaAF5)
RestArea(aAreaAF7)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTA530Inc บAutor  ณMicrosiga           บ Data ณ  01/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSubstitui a funcao axInclui para que seja possivel nao usar บฑฑ
ฑฑบ          ณo RegToMemory.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTA530Inc(cAlias,nReg,nOpc,aAcho,cFunc,aCpos,cTudoOk,lF3,cTransact,aButtons,aParam,aAuto,lVirtual,lMaximized)
Local aArea		:= GetArea()
Local nTop		:= 0
Local nLeft		:= 0
Local nBottom	:= 0
Local nRight	:= 0
Local oDlg
Local aSvRot   := Nil   
Local aObjects  := {} 
Local aPosObj   := {} 
Local aSizeAut  := MsAdvSize()
Local cMemo    := ""
Local nX       := 0
Local nOpcA    := 0
Local nLenSX8  := GetSX8Len()
Local bCampo   := {|nCPO| Field(nCPO) }
Local bOk      := Nil
Local bOk2     := {|| .T.}
Local cAliasMemo
Local bEndDlg := {|lOk| lOk:=oDlg:End(), nOpcA:=1, lOk}
Local oEnc01

Private aTELA[0][0]
Private aGETS[0]

Default cTudoOk := ".T."
Default bOk     := &("{|| "+cTudoOk+"}")
Default lF3     := .F.
Default lVirtual:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento de codeblock de validacao de confirmacao            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(aParam)
	bOk2 := aParam[2]
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a entrada de dados do arquivo							 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == Nil
	nOpc := 3
	If Type("aRotina") == "A"
		aSvRot := aClone(aRotina)
	EndIf
	Private aRotina := { { " "," ",0,1 } ,{ " "," ",0,2 },{ " "," ",0,3 } }
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para campos Memos Virtuais (GILSON)			 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Type("aMemos")=="A"
	For nX :=1 To Len(aMemos)
		cMemo := aMemos[nX][1]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nX
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Funcoes executadas antes da chamada da Enchoice      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cFunc != NIL
	&cFunc.()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento de codeblock de antes da interface                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(aParam)
	Eval(aParam[1],nOpc)
EndIf

// Build com corre็ใo no tratamento dos controles pendentes na dialog ao executar o m้todo End()
If GetBuild() >= "7.00.060302P" 
	bEndDlg := {|lOk| If(lOk:=oDlg:End(),nOpcA:=1,nOpcA:=3), lOk}
EndIf

If SetMDIChild()
	oMainWnd:ReadClientCoors()
	nTop := 40
	nLeft := 30 
	nBottom := oMainWnd:nBottom-80
	nRight := oMainWnd:nRight-70		
Else
	nTop := 135
	nLeft := 0
	nBottom := TranslateBottom(.T.,28)
	nRight := 632
EndIf

aObjects := {}
AAdd( aObjects, {100,100, .T., .T. } )  
aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects, .T. ) 

DEFINE MSDIALOG oDlg TITLE cCadastro From aSizeAut[7],0 To aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL 
EnChoice( cAlias, nReg, nOpc,,,,aAcho, aPosObj[1], aCpos,,,, cTudoOk,,lF3,lVirtual)   

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela).And.Eval(bOk).And.Eval(bOk2,nOpc),Eval(bEndDlg),(nOpcA:=3,.f.))},{|| nOpcA := 3,oDlg:End()},,aButtons)

If nOpcA == 1
	If nOpc == 3 .OR. nOpc == 4 .OR. nOpc == 5
		Begin Transaction
			RecLock(cAlias, nOpc == 3)
			If nOpc == 5
				If Type("aMemos") == "A"
					For nX := 1 to Len(aMemos)
						cVar := aMemos[nX][1]
						If (PrefixoCpo(cAlias) $ cVar)
							MSMM( &(aMemos[nX][2]),TamSx3(aMemos[nX][1])[1],,&cVar,2,,,cAlias,aMemos[nX][2])
						EndIf
					Next nX
				EndIf
	
				(cAlias)->( dbDelete() )
			ElseIf nOpc == 3 .OR. nOpc == 4
				For nX := 1 TO FCount()
					If "_FILIAL"$FieldName(nX)
						FieldPut(nX,xFilial(cAlias))
					Else
						FieldPut(nX,M->&(EVAL(bCampo,nX)))
					EndIf
				Next nX
	
				If Type("aMemos") == "A"
					For nX := 1 to Len(aMemos)
						cVar := aMemos[nX][1] 
						If (PrefixoCpo(cAlias) $ cVar)
							MSMM((cAlias)->&(aMemos[nX][2]),TamSx3(aMemos[nX][1])[1],,&cVar,1,,,cAlias,aMemos[nX][2])
						EndIf
					Next nX
				EndIf
				
				While ( GetSX8Len() > nLenSX8 )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณConfirma a numeracao com a verificacao do numero gravado ativado  ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					ConfirmSx8()
				EndDo
			Endif
			
			If cTransact != Nil
				If !("("$cTransact)
					cTransact+="()"
				EndIf
				&cTransact
			EndIf
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Processamento de codeblock dentro da transacao                    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If !Empty(aParam)
				Eval(aParam[3],nOpc)
			EndIf
			
			msUnlock()
		End Transaction
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processamento de codeblock fora da transacao                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(aParam)
		Eval(aParam[4],nOpc)
	EndIf
Else
	While ( GetSX8Len() > nLenSX8 )
		RollBackSX8()
	EndDo
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restaura a integridade dos dados                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aSvRot != Nil
	aRotina := aClone(aSvRot)
EndIf
RestArea(aArea)
lRefresh := .T.

Return nOpcA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/14/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelEDT()

Local aArea		:= GetArea()
Local oTreeSel	:= Nil
Local oDlg		:= Nil 
Local aRet		:= {} 
Local lOk		:= .F.

DEFINE MSDIALOG oDlg TITLE STR0042 FROM 0,0 TO 400,440 PIXEL //"Sele็ใo de EDT"

@ 01,05 TO 180,214 LABEL STR0043 PIXEL OF oDlg //"Selecione a EDT desejada:"

oTreeSel := xTree():New(14, 10,170,205, oDlg)
oTreeSel:lShowHint:= .F. 

FTA530Tree(@oTreeSel,,,,.F.)

DEFINE SBUTTON FROM 184,006 TYPE 1 ENABLE OF oDlg;
	Action(	aRet:={	SubStr(oTreeSel:GetCargo(),1,3),;
					Val(SubStr(oTreeSel:GetCargo(),4,12))},;
			oDlg:End())
			
DEFINE SBUTTON FROM 184,040 TYPE 2 ENABLE OF oDlg Action(oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPMSAF5Nivณ Autor ณ  Adriano Ueda          ณ Data ณ 24-03-2004 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para recalculo de nivel (orcamento)                   ณฑฑ
ฑฑณ          ณ                                                              ณฑฑ
ฑฑณ          ณ Esta funcao recursiva recalcula o nivel das tarefas e EDTs   ณฑฑ
ฑฑณ          ณ a partir de uma EDT.                                         ณฑฑ
ฑฑณ          ณ                                                              ณฑฑ
ฑฑณ          ณ EDTs abaixo da EDT atual sao calculadas atraves de uma       ณฑฑ
ฑฑณ          ณ chamada recursiva                                            ณฑฑ
ฑฑณ          ณ                                                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cOrcamento - codigo do orcamento                             ณฑฑ
ฑฑณ          ณ cEdtAnt    - codigo da EDT                                   ณฑฑ
ฑฑณ          ณ cNivel     - nivel da EDT                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Nenhum                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ PMSA100, SIGAPMS                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AF5Nivel(cPreProj, cEdtAnt, cNivel, cNewEdt)    

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF2	:= AF2->(GetArea())
Local aRecnos	:= {}
Local nX		:= 0
Local nAF2Nivel	:= TamSX3("AF2_NIVEL")[1]
Local nAF5Nivel	:= TamSX3("AF5_NIVEL")[1] 

// recalcula o nivel das tarefas abaixo
// da EDT atual (cEDT)	
dbSelectArea("AF2")
AF2->(dbSetOrder(2)) // AF2_FILIAL + AF2_ORCAME + AF2_EDTPAI + AF2_ORDEM

If AF2->(DbSeek(xFilial("AF2") + cPreProj + cEdtAnt))
	While	!AF2->(EoF())					.AND.;
		AF2->AF2_FILIAL == xFilial("AF2")	.And.;
	    AF2->AF2_ORCAME == cPreProj			.And.;
	    AF2->AF2_EDTPAI == cEdtAnt

	    AAdd(aRecnos,AF2->(Recno()))
		
		AF2->(dbSkip())
	End
	
	For nX := 1 to Len(aRecnos)
		AF2->(DbGoTo(aRecnos[nX]))
		RecLock("AF2", .F.)
		AF2->AF2_NIVEL	:= StrZero(Val(cNivel) + 1, nAF2Nivel)
		AF2->AF2_EDTPAI	:= cNewEDT
		MsUnlock()
	Next nX
	
EndIf

aRecnos	:= {}

// recalcula o nivel das EDTs abaixo
// da EDT atual (cEDT)
dbSelectArea("AF5")
AF5->(dbSetOrder(2))  // AF5_FILIAL + AF5_ORCAME + AF5_EDTPAI + AF5_ORDEM

If DbSeek(xFilial("AF5") + cPreProj + cEdtAnt)
	While !AF5->(EoF())				   		.AND.;
		AF5->AF5_FILIAL == xFilial("AF5")	.And.;
		AF5->AF5_ORCAME == cPreProj			.And.;
		AF5->AF5_EDTPAI == cEdtAnt

		AAdd(aRecnos,AF5->(Recno()))
		
		AF5->(dbSkip())
	End
	
	For nX := 1 To len(aRecnos)
		AF5->(DbGoTo(aRecnos[nX]))
		RecLock("AF5", .F.)
		AF5->AF5_NIVEL 	:= StrZero(Val(cNivel) + 1, nAF5Nivel)
		AF5->AF5_EDTPAI	:= cNewEDT
	  	MsUnlock()

		// recalcula o nivel da EDT abaixo da atual
		AF5Nivel(AF5->AF5_ORCAME, AF5->AF5_EDT, AF5->AF5_NIVEL)

	Next nX
EndIf

RestArea(aAreaAF2)	
RestArea(aAreaAF5)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530SXB     บAutor  ณVendas Clientes  บ Data ณ  15/01/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria pesquisa no SXB                                        บฑฑ
ฑฑบ          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCall Center                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530SXB()

Local aSXB   	:= {}                                       
Local aEstrut	:= {}
Local aSX3Atu	:= {}
Local i      	:= 0
Local j      	:= 0
Local cF3		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCampos do SX3 que deve utilizar a consulta F3 do CNAEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSX3Atu	:= {"AF7_PREDEC"}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTipo de pesquisa utlizado:ณ
//ณComum    - Codebase       ณ
//ณAvancado - TopConnect     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF TOP
	cF3	:= "AF2001"
#ELSE
	cF3	:= "AF2"
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjusta o nome da pesquisa para os campos que a utilizamณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX3")
DbSetOrder(2)

For i := 1 to Len(aSX3Atu)
	If DbSeek(aSX3Atu[i]) .AND. (SX3->X3_F3 <> cF3)
		RecLock("SX3",.F.)
		Replace SX3->X3_F3	With cF3
		MsUnLock()
	EndIf
Next i

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ณ
//ณ matriz aEstrut                                                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

#IFDEF TOP
	Aadd(aSXB,{"AF2001","1","01","RE",STR0044	,STR0044	,STR0044	,"AF2"})//"Tarefas do projeto"
	Aadd(aSXB,{"AF2001","2","01","01",""		,""			,""			,'Ft530Psq("AF2")'})
	Aadd(aSXB,{"AF2001","5","01",""  ,""		,""			,""			,"AF2->AF2_TAREFA"})
#ELSE
	Aadd(aSXB,{"AF2","1","01","DB",STR0044 		,STR0044  	,STR0044  	,"AF2"})		//"Tarefas do projeto"
	Aadd(aSXB,{"AF2","2","01","01",STR0045		,STR0045	,STR0045	,""}) 			//"Pre-projeto+codigo"
	Aadd(aSXB,{"AF2","4","01","01",STR0046		,STR0046	,STR0046	,"AF2_TAREFA"})	//"Tarefa"
	Aadd(aSXB,{"AF2","4","01","02",STR0047		,STR0047	,STR0047	,"AF2_DESCRI"})	//"Descricao"
	Aadd(aSXB,{"AF2","5","01",""  ,""			,""			,""			,"AF2->AF2_TAREFA"})
	Aadd(aSXB,{"AF2","6","01",""  ,""		 	,""			,""			,"AF2->AF2_ORCAME == M->AF2_ORCAME"})	
#ENDIF

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/15/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530Psq(cAlias)

Local cWhere	:= "" 
Local cPreProj	:= ""
Local cJoin		:= ""   
Local aCposLst	:= {}
Local nOrder	:= 1  
Local cCpoPesq	:= ""
Local cRetCpo	:= ""
Local cRetorno	:= ""  
Local lRet		:= .F.
Local cTable	:=""
                 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNao eh necessario utilizar o pre-projeto na pesquisa do mesmoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do Case
	Case cAlias == "AF1"
		aCposLst	:= {"AF1_ORCAME","AF1_DESCRI"}
		cWhere		:= "AF1_TIPO = '1'"
		nOrder		:= 2  
		cCpoPesq	:= "AF1_DESCRI" 
		cRetCpo		:= "AF1_ORCAME"
	Case cAlias == "AF2"
		cWhere		:= "AF2_ORCAME = '" + M->AF1_ORCAME + "'"
		aCposLst	:= {"AF2_TAREFA","AF2_DESCRI"}
		nOrder		:= 1
		cCpoPesq	:= "AF2_DESCRI"
		cRetCpo		:= "AF2_TAREFA" 
		cPreProj	:= M->AF1_ORCAME
	Case cAlias == "SA1"
		aCposLst	:= {"A1_COD","A1_LOJA","A1_NOME"}
		nOrder		:= 1
		cCpoPesq	:= "A1_NOME"
		cRetCpo		:= "A1_COD"  
		cTable		:= "SA1001"
	Case cAlias == "SUS"
		aCposLst	:= {"US_COD","US_LOJA","US_NOME"}
		nOrder		:= 1
		cCpoPesq	:= "US_NOME"
		cRetCpo		:= "US_COD"  
		cTable		:= "SUS001"
EndCase

cRetorno := Ft530F3(cAlias		, cWhere	, aCposLst	, nOrder	,;
					cCpoPesq	, cRetCpo	, cJoin		, cTable	)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona alias para que a pesquisa do SXB recupere oณ
//ณregistro localizado pelo usuario                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cRetorno)
	(cAlias)->(DbSetOrder(1))
	If (cAlias)->(DbSeek(xFilial(cAlias)+cPreProj+cRetorno))
		lRet := .T.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/31/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530F3(	cAlias	, cWhere	, aCposLst	, nOrder	,;
					cCpoPesq, cRetCpo 	, cJoin		, cTable	)

Local aArea			:= GetArea()
Local oDlgPsq		:= Nil
Local oOcorr		:= Nil
Local aDados		:= {}
Local nTask			:= 1
Local nPos			:= 0
Local lRet			:= .F.
Local nOcorrencia   := 0
Local cPrefx		:= PrefixoCpo(cAlias)
Local cPesquisa		:= Space(TamSX3(cCpoPesq)[1])
Local cRetorno		:= ""
Local cIteAtu		:= &(ReadVar())
Local cTitle		:= ""  
Local cCposList		:= ""
Local nX			:= 0              
Local nTotReg		:= 0
Local cSep			:= ""  
Local cOrder		:= "" 
Local cTmp			:= ""
Local cTmp2			:= ""
Local cTabName		:= "TMP"
Local bBlockAdd		:= Nil
Local bBlockLine	:= Nil
Local bRet			:= Nil 
Local bNextReg		:= Nil
Local nPRet			:= 0
Local aHeaders		:= {}
Local oLstBx  		:= Nil

Default cWhere		:= ""
Default nOrder		:= 1  
Default cCpoPesq	:= "" 
Default cJoin		:= "" 
Default cTable		:= ""

If !Empty(cTable)
	cTabName	:= cTable
EndIf

SX3->(DbSetOrder(2))  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta lista de camposณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cTmp	:= "{||AAdd(aDados,{"
cTmp2	:= "{||oLstBx:bLine :={|| {"
For nX := 1 to Len(aCposLst)
	SX3->(DbSeek(aCposLst[nX]))
	
	#IFDEF SPANISH
		AAdd(aHeaders,AllTrim(Capital(SX3->X3_TITSPA)))
	#ELSE
		#IFDEF ENGLISH
			AAdd(aHeaders,AllTrim(Capital(SX3->X3_TITENG)))
		#ELSE
			AAdd(aHeaders,AllTrim(Capital(SX3->X3_TITULO)))
		#ENDIF
	#ENDIF

	cCposList	+= cSep+aCposLst[nX] 
	cTmp	+= cSep + cTabName+"->"+aCposLst[nX]
	cTmp2	+= cSep + "oLstBx:aArray[oLstBx:nAt]["+AllTrim(Str(nX))+"]"
	cSep	:= ","
Next nX 

cTmp	+= cSep+cTabName+"->"+"RECNUM})}"
cTmp2	+= "}}}" 

bBlockAdd	:= &(cTmp)
bBlockLine	:= &(cTmp2)

If !Empty(cTable)
	cCposList+= cSep+"RECNUM"
	aAdd(aCposLst,"RECNUM")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOrdem utilizada no SQLณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
(cAlias)->(DbSetOrder(nOrder))

#IFDEF TOP
	cOrder	:= SqlOrder((cAlias)->(IndexKey()))
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConta registros da tabelaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea(cAlias)
DbGoTop()
While !Eof() .AND. nTotReg <= NMAXPAGE
	nTotReg++
	DbSkip()
End

DbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPesquisa inicialณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Ft530Pesq(	cPesquisa	, @nOcorrencia	, @aDados	, @oLstBx	,;
				@oOcorr		, cAlias		, cPrefx	, cCposList	,;
				cWhere		, cOrder		, cCpoPesq	, bBlockAdd	,;
				bBlockLine	, cJoin			, cTable	)
	RestArea(aArea)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLocaliza a posicao do campo de retornoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPRet := aScan(aCposLst,{|x|AllTrim(x) == AllTrim(cRetCpo)})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNome da pesquisaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX2->(DbSetOrder(1))
SX2->(DbSeek(cAlias))

#IFDEF SPANISH
	cTitle		:= ALLTRIM(SX2->X2_NOMESPA)
#ELSE
	#IFDEF ENGLISH
		cTitle		:= ALLTRIM(SX2->X2_NOMEENG)
	#ELSE
		cTitle		:= ALLTRIM(SX2->X2_NOME)
	#ENDIF
#ENDIF

DEFINE MSDIALOG oDlgPsq TITLE cTitle From 0,0 TO 310,500 OF oMainWnd PIXEL 

bRet	:= {||cRetorno:=oLstBx:aArray[oLstBx:nAt][nPRet],(oDlgPsq:End())}

oLstBx := TWBrowse():New(30,5,240,100,Nil,aHeaders,,oDlgPsq,,,,,,,,,,,,,,.T.)
oLstBx:bLDblClick := bRet
oLstBx:SetArray(aDados) 
Eval(bBlockLine)

oLstBx:GoTop()
oLstBx:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConfigura o Listbox para acionar a rotina de carga no array para paginar os resultadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (nTotReg > NMAXPAGE)
	CfgPagLbx(@oLstBx,cTabName,aCposLst,cAlias)
EndIf
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o codigo  ja esta preenchidoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (cIteAtu <> Nil) .AND. !Empty(cIteAtu) .AND. ((nPos := aScan(aDados,{|x| AllTrim(x[nPRet])==AllTrim(cIteAtu)}))>0)
	oLstBx:nAt	:= nPos   
	oLstBx:Refresh()
EndIf

@ 140,150 Say "" OBJECT oOcorr //Ocorrencias

@ 140,005 Button STR0048 Size 40,10 Action Eval(bRet)						//"&Confirmar"
@ 140,050 Button STR0049 Size 40,10 Action (Close(oDlgPsq),DbCloseArea())	//"&Retonar"
@ 140,095 Button STR0050 Size 40,10 Action Ft530Visua(@oLstBx,cAlias)		//"&Visual."

If !Empty(cCpoPesq)
	@ 003,005 Say STR0051 //"Pesquisa pela descri็ใo:" 
	@ 012,005 Get cPesquisa Picture "@!" Size 160,10 Of oDlgPsq Pixel 
	@ 012,190 Button STR0052 Size 50,10 Action (oLstBx:nAt := 1,; //"&Filtrar"
		Ft530Pesq(	cPesquisa	, @nOcorrencia	, @aDados		, @oLstBx	,;
					@oOcorr		, cAlias		, cPrefx		, cCposList	,;
					cWhere		, cOrder		, cCpoPesq		, bBlockAdd	,;
					bBlockLine	, cJoin			, cTable		),;
		Iif( (nTotReg > NMAXPAGE), CfgPagLbx(@oLstBx,cTabName,aCposLst,cAlias), .F. ))
EndIf

Activate Dialog oDlgPsq Centered     

If Select(cTabela) > 0
	(cTabela)->(DbCloseArea())
EndIf

RestArea(aArea)

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530Pesq บAutor  ณVendas Clientes     บ Data ณ  22/11/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria query para que seja feita a pesquisa com a palavra    บฑฑ
ฑฑบ          ณ informada e caso retorno seja verdadeiro mostra as         บฑฑ
ฑฑบ          ณ ocorrencias encontrdas.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCall Center                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/            
Static Function Ft530Pesq(	cPesquisa	, nOcorrencia	, aDados	, oLstBx	,;
							oOcorr		, cAlias		, cPrefx	, cCposList	,;
							cWhere		, cOrder		, cCpoPesq	, bBlockAdd	,;
							bBlockLine	, cJoin			, cTable	)

Local aArea		:= GetArea() 
Local aCposInd	:= {}
Local cTabela	:= "TMP" 
Local cFiltro	:= ""
Local nRecAdic	:= 0
Local nX		:= 0
Local lPaginar	:= (cTable <> Nil) .AND. (cTable <> "")

If lPaginar

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a pesquisa, se estiver preenchidaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCpoPesq) .AND. !Empty(cPesquisa)
		If !("DB2" $ TCGetDB())
			cFiltro += " AND LOWER("+cCpoPesq+") LIKE '%"+AllTrim(RetSqlAce(cPesquisa))+"%' "
		Else 
			cFiltro += " AND UPPER("+cCpoPesq+") LIKE '%"+AllTrim(Upper(cPesquisa))+"%' "
		EndIf
	EndIf
	
	cTabela := cTable 
	
	Ft320FilTb(Nil,cAlias,cFiltro,cTabela)  

	DbSelectArea(cTabela)
	DbGoTop()
	
	If (cTabela)->(Eof())
	    MsgAlert(STR0053,STR0054) //"Nenhuma Ocorr๊ncia encontrada com a palavra digitada."###"Aten็ใo"
	    Return(.F.)
	Endif 
	
	//Limpa listbox
	If oLstBx <> Nil
		oLstBx:aArray := {}
	EndIf

	//Carrega a listbox
	aDados := Ft530Pag(@oLstBx,cTabela,StrToKArr(cCposList,","),NMAXPAGE)	
	
Else

	aCposInd := StrToKArr((cAlias)->(IndexKey()),"+")
	
	For nX := 1 to Len(aCposInd)
		If !(AllTrim(aCposInd[nX]) $ cCposList)
			cCposList += "," + aCposInd[nX]
		EndIf
	Next nX
	
	If Select(cTabela) > 0
		(cTabela)->(DbCloseArea())
	EndIf
	
	cQuery := "SELECT " + cCposList + " ,"+cAlias+".R_E_C_N_O_ as RECNUM "
	cQuery += " FROM " + RetSqlName(cAlias) + " " + cAlias
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPermite relacionar tabelasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cJoin)
		cQuery	+= cJoin
	EndIf
	
	cQuery += " WHERE "
	cQuery += cPrefx+"_FILIAL = '" + xFilial(cAlias)	+ "'"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFiltra pelo projeto (modelo)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cWhere)
		cQuery += " AND " + cWhere
	EndIf
	     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRemove deletadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If TcSrvType() != "AS/400"
		cQuery	+= " AND " + cAlias + ".D_E_L_E_T_ = '' "
	Else
		cQuery	+= " AND " + cAlias + ".@DELETED@ = '' "
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a pesquisa, se estiver preenchidaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCpoPesq) .AND. !Empty(cPesquisa)
		If !("DB2" $ TCGetDB())
			cQuery += " AND LOWER("+cCpoPesq+") LIKE '%"+AllTrim(RetSqlAce(cPesquisa))+"%'"
		Else 
			cQuery += " AND UPPER("+cCpoPesq+") LIKE '%"+AllTrim(Upper(cPesquisa))+"%'"
		EndIf
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdena e executa queryณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery	+= " ORDER BY " + cOrder
	
	cQuery := ChangeQuery( cQuery )
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTabela,.T.,.T.)

	DbSelectArea(cTabela)
	DbGoTop()
	
	If (cTabela)->(Eof())
		MsgAlert(STR0053,STR0054) //"Nenhuma Ocorr๊ncia encontrada com a palavra digitada."###"Aten็ใo"
		DbCloseArea()    
	    Return(.F.)
	Endif 
	
	aDados		:= {}
	nOcorrencia	:= 0
	
	While !(cTabela)->(Eof()) .AND. (nRecAdic <= NMAXPAGE)
		Eval(bBlockAdd)
		nOcorrencia++
		nRecAdic++
		(cTabela)->(DbSkip())
	Enddo
	
EndIf

If oLstBx <> Nil
	oLstBx:nAt	:= 1
	oLstBx:SetArray(aDados)
	Eval(bBlockLine)
   	oLstBx:Refresh()
   	If lPaginar                                                                 
   		oOcorr:cTitle := ""
   	Else
	  	oOcorr:cTitle := Strzero(nOcorrencia,6) + STR0055 //" ocorr๊ncia(s) encontrada(s)"
	EndIf
   	oOcorr:Refresh()
EndIf

RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/17/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrvItem(oTree,aTree,nOpcX)

Local lRet		:= .T.
Local aArea		:= GetArea()
Local aAreaAF5	:= {}
Local aTrack	:= {}
Local cCargo	:= ""
Local cAlias	:= ""
Local cAliasMemo:= ""
Local nRecno	:= 0
Local nX		:= 0
Local bCampo   	:= {|nCPO| Field(nCPO) }
Local nValAnt	:= 0  
Local cPrefX	:= ""
Local nOpc		:= aRotina[nOpcX][4] 
Local lAltBkp	:= ALTERA
Local lIncBkp	:= INCLUI
Local lAltStatus:= .F.

If !Empty(oTree:GetCargo())
	cCargo	:= oTree:GetCargo()
	cAlias	:= SubStr(cCargo,1,3)
	nRecno	:= Val(SubStr(cCargo,4,12))
	cPrefX	:= PrefixoCpo(cAlias)
EndIf


If (nOpc <> 5) .AND. (nOpc <> 2)
	
	If (oGd[1] <> Nil) .AND. (oGd[2] <> Nil) .AND. (oGd[3] <> Nil)
		lRet := oGd[1]:TudoOk() .AND. oGd[2]:TudoOk() .AND. oGd[3]:TudoOk()
	EndIf
	
	If lRet
	
		ALTERA 	:= .T.
		INCLUI	:= .F.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a raiz da tree foi selecionada, a tabela associada sera ณ
		//ณa raiz do projeto, AF1                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Val(oTree:CurrentNodeID) == 1
			cAlias	:= "AF1"
			nRecno	:= AF1->(Recno())
		EndIf
		
		DbSelectArea(cAlias)
		DbGoTo(nRecno)
				
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se o status do registro foi alteradoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cAlias == "AF5"
			lAltStatus	:= (M->AF5_STATUS <> AF5->AF5_STATUS)
		ElseIf cAlias == "AF2"
			lAltStatus	:= (M->AF2_STATUS <> AF2->AF2_STATUS)
		EndIf
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe houve alguma alteracao no registroณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cAlias == "AF2"
			
			If M->AF2_STATUS == "2" .AND. !Ft530VlPre(cAlias,nRecno,@aTree)
				ALTERA 	:= lAltBkp
				INCLUI	:= lIncBkp
				RestArea(aArea)
				Return .F.
			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSe for uma tarefa e esta estiver marcada como 'Utilizada',  ณ
			//ณarmazena o valor anterior da tarefa, para recalculo do totalณ
			//ณdo projeto                                                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			If AF2->AF2_STATUS == "1"
				nValAnt	:= AF2->AF2_QUANT
			EndIf
	
			FTA531Grava(.F.,nRecno)
			
		ElseIf _lAlterou 
	
			If M->AF5_STATUS == "2" .AND. !Ft530VlPre(cAlias,nRecno,@aTree)
				ALTERA 	:= lAltBkp
				INCLUI	:= lIncBkp
				RestArea(aArea)
				Return .F.
			EndIf
		
			Begin Transaction
	
			RecLock(cAlias,.F.)
			
			For nX := 1 TO FCount()
				If "_FILIAL" $ FieldName(nX)
					FieldPut(nX,xFilial(cAlias))
				Else
					FieldPut(nX,M->&(Eval(bCampo,nX)))
				EndIf
			Next nX
			
			If Type("aMemos") == "A"
				For nX := 1 to Len(aMemos)
					cVar := aMemos[nX][1]
					If cPrefX $ cVar
						MSMM((cAlias)->&(aMemos[nX][2]),TamSx3(aMemos[nX][1])[1],,&cVar,1,,,cAlias,aMemos[nX][2])
					EndIf
				Next nX
			EndIf
			
			MsUnLock()
	
			End Transaction
	
		End  
	
		If (cAlias == "AF2") .OR. _lAlterou
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza descricao da treeณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oTree:ChangePrompt(AllTrim(Substr((cAlias)->&(PrefixoCpo(cAlias)+"_DESCRI"),1,50)), cCargo)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณTotaliza as quantidades do projetoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If aTreeSk(@aTree,cCargo,@aTrack)
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe o status da EDT foi alterado, todos os filhos devem receberณ
				//ณo mesmo status                                                ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If (cAlias == "AF5") .AND. lAltStatus
					//Desmarca os filhos se o pai for desmarcado
			   		Ft530SetIt(@aTree,aTrack,@oTree,AF5->AF5_STATUS)
			 	ElseIf (cAlias == "AF2") .AND. AF2->AF2_STATUS == "1" .AND. lAltStatus
				 	//Seleciona o pai se nao estiver marcado
					Ft530StPai(@oTree)
				EndIf
				
			EndIf
			
			If cAlias $ "AF5/AF2"
				Ft530ChgIt(@oTree,@aTree,.T.)
			EndIf
		
		EndIf 
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe for a tela principal, salva os produtos adicionaisณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias == "AF5") .AND. (AllTrim(AF5->AF5_EDT) == AllTrim(M->AF1_ORCAME))
			lRet := Ft530GrPrA()
		EndIf
		
		_lAlterou := .F.
	
		ALTERA 	:= lAltBkp
		INCLUI	:= lIncBkp
		
		RestArea(aArea)
		
    EndIf
    
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/17/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AtuMemory(cAlias,nRecno)

Local aArea	:= GetArea()
Local nX	:= 0

DbSelectArea(cAlias)

If nRecno <> NIL
	DbGoTo(nRecno)
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek(cAlias))
While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == cAlias
	
	If SX3->X3_CONTEXT <> "V"
		cCpo := (cAlias+"->"+Trim(SX3->X3_CAMPO))
		M->&(SX3->X3_CAMPO) := &cCpo
	EndIf

	SX3->(DbSkip())

EndDo

If Type("aMemos") == "A"
	For nX := 1 to Len(aMemos)
		cVar := aMemos[nX][1]
		If (PrefixoCpo(cAlias) $ cVar) .AND. !Empty((cAlias)->&(aMemos[nX][2]))
			M->&(aMemos[nX][1]) := MSMM((cAlias)->&(aMemos[nX][2]),TamSx3(aMemos[nX][1])[1])
		Else
			M->&(aMemos[nX][1]) := ""
		EndIf
	Next nX
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/17/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530PutVl(oGet)

oGet:oBox:bWhen	:= {|| _lAlterou := .T.}

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/18/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function aTreeIn(oTree,aTree,cSeekAdd,cCargo)

Local aTrack	:= {}

If aTree <> NIL
	aTreeSk(@aTree,cSeekAdd,@aTrack)
	AddTree(@aTree,cCargo,aTrack,Len(aTrack))
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/18/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AddTree(aTree,cCargo,aTrack,nLenTrack,nPos)

Local nX		:= 0
Default nPos	:= 1

If Len(aTrack) > 0
	For nX := nPos to nLenTrack
		If nX == nLenTrack
			AAdd(aTree[aTrack[nX]][2], {cCargo,{}})
			Exit
		Else
			AddTree(@aTree[aTrack[nX]][2],cCargo,aTrack,nLenTrack,nPos+1)
			Exit
		EndIf
	Next nX
Else
	AAdd(aTree,{cCargo,{}})
EndIf    

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/18/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function aTreeSk(aTree,cSeek,aTrack)

Local nX := 0

Default	aTrack	:= {}

For nX := 1 to Len(aTree)
	If aTree[nX][1] == cSeek
		AAdd(aTrack,nX)
		Return .T.
	Else
		If Len(aTree[nX][2]) > 0
			AAdd(aTrack,nX)
			If aTreeSk(@aTree[nX][2],cSeek,@aTrack)
				Return .T.
			Else
				aDel(aTrack,Len(aTrack))
				aSize(aTrack,Len(aTrack)-1)
			EndIf
		EndIf
	EndIf
Next nX

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/21/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530AltTT(cAlias,nRecno,lSoma)

Local aArea		:= GetArea()
Local aAreaTmp	:= (cAlias)->(GetArea())
Local aAreaAF5	:= AF5->(GetArea())
Local cFilAF5	:= xFilial("AF5")
Local cPreProj	:= ""
Local cEdtPai	:= ""
Local nQuant	:= 0

DbSelectArea(cAlias)
DbGoTo(nRecno)

cPreProj	:= (cAlias)->&(PrefixoCpo(cAlias)+"_ORCAME")
cEdtPai		:= (cAlias)->&(PrefixoCpo(cAlias)+"_EDTPAI")
nQuant		:= (cAlias)->&(PrefixoCpo(cAlias)+"_QUANT")

DbSelectArea("AF5")
DbSetOrder(1) //AF5_FILIAL+AF5_ORCAME+AF5_EDT

While !Empty(cEdtPai)
	If DbSeek(cFilAF5+cPreProj+cEdtPai)	
		RecLock("AF5",.F.)
		If lSoma
			AF5->AF5_QUANT	+= nQuant
		Else
			AF5->AF5_QUANT	-= nQuant
		EndIf
		MsUnLock()
		cEDTPai	:= AF5->AF5_EDTPAI
	EndIf
End

RestArea(aAreaTmp)
RestArea(aAreaAF5)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530Prod บAutor  ณVendas Clientes     บ Data ณ  23/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTotaliza os produtos consumidos no projeto, calculando tras-บฑฑ
ฑฑบ          ณlado quando tais campos estiverem preenchidos.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFata530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530Prod(aHead,aCols,cProjet,lSomaAdic,cVerPms)

Local aArea		:= GetArea()
Local aAreaAF2	:= AF2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cSeek		:= ""
Local bWhile	:= Nil 
Local bCond		:= Nil
Local aYesFields:= {"AF3_PRODUT","AF3_DESCRI","AF3_UM","AF3_QUANT"}
Local nX		:= 0
Local aColsTmp	:= {}
Local nPosProd	:= 0
Local nPosQtd	:= 0
Local nPosDesc	:= 0
Local nPosUm	:= 0
Local nPos		:= 0
Local aProds	:= {} 
Local nUsado	:= 0  
Local cFilSB1	:= xFilial("SB1")
Local cQuery	:= ""

Default aHead		:= {}
Default aCols		:= {}
Default cProjet		:= M->AF1_ORCAME
Default	lSomaAdic	:= .T. 
// Esta variavel sera utilizada nas melhorias que o TDI fez no simulador de horas.
Default cVerPms 	:= ""     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona a tabela de produtos do pre-projetoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AF3->(DbSetOrder(1))
AF3->(DbSeek(xFilial("AF3")+cProjet))

AF2->(DbSetOrder(1)) //AF2_FILIAL+AF2_ORCAME+AF2_TAREFA

#IFDEF TOP
	
	cQuery	:= "SELECT AF3_PRODUT,SUM(AF3_QUANT) AF3_QUANT FROM " + RetSqlName("AF3") + " AF3 "
	cQuery	+= "INNER JOIN " + RetSqlName("AF2") + " AF2 ON "
	cQuery	+= "AF3.AF3_FILIAL = AF2.AF2_FILIAL AND AF3.AF3_ORCAME = AF2.AF2_ORCAME AND AF3.AF3_TAREFA = AF2.AF2_TAREFA "
	cQuery	+= "WHERE AF3.AF3_FILIAL = '" + xFilial("AF3") + "' AND AF3.AF3_ORCAME = '" + cProjet + "' "
	cQuery	+= "AND AF2.AF2_STATUS = '1' "
	
	If TcSrvType() != "AS/400"
		cQuery	+= "AND AF3.D_E_L_E_T_ = '' AND AF2.D_E_L_E_T_ = '' "
	Else
		cQuery	+= "AND AF3.@DELETED@ = '' AND AF2.@DELETED@ = '' "
	EndIf
	
	cQuery	+= "GROUP BY AF3_PRODUT "  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSoma os itens avulsosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSomaAdic
		cQuery	+= "UNION ALL "
		cQuery	+= "SELECT AF3_PRODUT,SUM(AF3_QUANT) AF3_QUANT "
		cQuery	+= "FROM " + RetSqlName("AF3") + " AF3 WHERE AF3.AF3_ORCAME = '" + cProjet + "' "
		cQuery	+= "AND AF3.D_E_L_E_T_ = '' AND AF3_TAREFA = '' AND AF3_FILIAL = '" + xFilial("AF3") + "' "
		cQuery	+= "GROUP BY AF3_PRODUT "
	EndIf
	
#ELSE

	cSeek	:= xFilial("AF3")+cProjet   
	bWhile	:= {||AF3->AF3_FILIAL + AF3->AF3_ORCAME}   
	bCond	:= {||AF2->(DbSeek(AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA)) .AND. AF2->AF2_STATUS <> "1"}

#ENDIF	

If (aHead == NIL) .OR. (Len(aHead) == 0) 
	aHead	:= Ft530Head("AF3",aYesFields)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega dados da tabela e agrupa quantidadesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aProds	:= Ft530Cols(1,cSeek,bWhile,bCond,cQuery)

nPosProd	:= aScan(aHead,{|x|AllTrim(x[2]) == "AF3_PRODUT"	})
nPosQtd		:= aScan(aHead,{|x|AllTrim(x[2]) == "AF3_QUANT"	}) 
nPosDesc	:= aScan(aHead,{|x|AllTrim(x[2]) == "AF3_DESCRI"	}) 
nPosUm		:= aScan(aHead,{|x|AllTrim(x[2]) == "AF3_UM"		}) 
nUsado		:= Len(aHead)

DbSelectArea("SB1")
DbSetOrder(1)

For nX := 1 to Len(aProds)
	
	SB1->(DbSeek(cFilSB1+aProds[nX][1]))
	
	Aadd( aColsTmp, Array(nUsado+1) )
	aColsTmp[nX][nPosProd]	:= aProds[nX][1]
	aColsTmp[nX][nPosQtd]	:= aProds[nX][2]
	aColsTmp[nX][nPosDesc]	:= SB1->B1_DESC
	aColsTmp[nX][nPosUm]	:= SB1->B1_UM
	aColsTmp[nX][nUsado+1]	:= .F.
	
Next nX                   

aCols	:= aClone(aColsTmp)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza objetoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RestArea(aAreaAF2)
RestArea(aAreaSB1)
RestArea(aArea) 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530Head บAutor  ณVendas Clientes     บ Data ณ  23/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria aHeader para o alias indicado no parametro             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Head(cAlias,aCampos)

Local aArea		:= GetArea()
Local aHeader	:= {}
Local lCpoEsp	:= 	aCampos <> Nil

SX3->(dbSetOrder(1))
SX3->(dbSeek(cAlias))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
	
	If ( lCpoEsp .And. Ascan( aCampos,{|x| x==Rtrim(SX3->X3_CAMPO)} ) == 0 )
		SX3->(dbSkip())
		Loop
	EndIf
		
	Aadd( aHeader, {	Rtrim( SX3->(X3Titulo())), ;
						SX3->X3_CAMPO,; 
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID, 	;
						SX3->X3_USADO,	;
						SX3->X3_TIPO, 	;
						SX3->X3_F3,;
						SX3->X3_CONTEXT ;
						} )
	
	SX3->(dbSkip())
End

RestArea(aArea)

Return aClone(aHeader)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณVendas Clientes     บ Data ณ  23/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o acols contendo os produtos do modelo/proposta       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Cols(nOrder,cSeek,bWhile,bCond,cQuery)

Local cAlias	:= "AF3"
Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())
Local nPos		:= 0
Local aProds	:= {}

#IFDEF TOP 

    If !Empty(cQuery)
    
    	cAlias	:= "TMP"
		cQuery 	:= ChangeQuery( cQuery )
		
		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf
		
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias,.T.,.T.)
		DbGoTop()
		
		While !(cAlias)->(Eof())
			If (nPos := aScan(aProds,{|x|x[1]== (cAlias)->AF3_PRODUT })) == 0
				Aadd( aProds, {(cAlias)->AF3_PRODUT,(cAlias)->AF3_QUANT})
			Else
				aProds[nPos][2] += (cAlias)->AF3_QUANT
			EndIf
			
			(cAlias)->(DbSkip())			
		End
		
		(cAlias)->(DbCloseArea())
		
	Else  
	
#ENDIF
  	
	(cAlias)->(DbSetOrder(nOrder))
	(cAlias)->(DbSeek(cSeek)) 
	
	While (cAlias)->(!Eof()) .AND. ( (cAlias)->(Eval( bWhile )) == cSeek )
		
		If (bCond <> Nil) .AND. (Eval(bCond))
			(cAlias)->(dbSkip())
			Loop
		EndIf
		
		If (nPos := aScan(aProds,{|x| x[1] == AF3->AF3_PRODUT})) == 0
			Aadd( aProds, {AF3->AF3_PRODUT,AF3->AF3_QUANT})
		Else
			aProds[nPos][2] += AF3->AF3_QUANT
		EndIF
		
		(cAlias)->(dbSkip())
	End

#IFDEF TOP	
	EndIf
#ENDIF 

RestArea(aAreaSX3)
RestArea(aArea)

Return aClone(aProds)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/23/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530ChgIt(oTree,aTree,lJaGrav)

Local aArea		:= GetArea()
Local aTrack	:= {}
Local cCargo	:= oTree:GetCargo()
Local cAlias	:= SubStr(cCargo,1,3)
Local nRecno	:= Val(SubStr(cCargo,4,12))
Local nValAnt	:= 0
Local cPrefx	:= PrefixoCpo(cAlias)
Local cStatus	:= ""
Local cBmp		:= ""

Default	lJaGrav	:= .F.

If !lJaGrav
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSomente o duplo clique utiliza a rotina a seguirณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	(cAlias)->(DbGoTo(nRecno))
	cStatus	:= (cAlias)->&(cPrefX+"_STATUS")
	
	RecLock(cAlias,.F.)
	
	Do Case
		Case cStatus == "1" .AND. Ft530VlPre(cAlias,nRecno,@aTree)	
			(cAlias)->&(cPrefX+"_STATUS")	:= "2"
			M->&(cPrefX+"_STATUS")	:= "2"
		Case cStatus == "2"  
			(cAlias)->&(cPrefX+"_STATUS")	:= "3"
			M->&(cPrefX+"_STATUS")	:= "3"
		Case cStatus == "3"
			(cAlias)->&(cPrefX+"_STATUS")	:= "1"
			M->&(cPrefX+"_STATUS")	:= "1"
	EndCase   
	MsUnLock()  
	
	If cAlias == "AF2".AND. AF2->AF2_STATUS == "1"		
		//Seleciona o pai se nao estiver marcado
		Ft530StPai(@oTree)
 	EndIf
		
EndIf

cBmp		:= Ft530Bmp(cAlias)
oTree:ChangeBmp(cBmp,cBmp,oTree:GetCargo())

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/23/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Bmp(cAlias)

Local cPrefx	:= PrefixoCpo(cAlias)
Local cRet		:= ""
Local lModelo	:= IsInCallStack("FATA530A")

If cAlias == "AF5"
	If lModelo
		cRet	:= EDT_INSTALADO
	Else
		Do Case
			Case (cAlias)->&(cPrefX+"_STATUS") == "1"
				cRet	:= EDT_INSTALADO
			Case (cAlias)->&(cPrefX+"_STATUS") == "2"
				cRet	:= EDT_NAOINSTAL
			Case (cAlias)->&(cPrefX+"_STATUS") == "3"
				cRet	:= EDT_PREINSTAL		
		EndCase
	EndIf
Else
	If lModelo
		cRet	:= TAR_INSTALADO
	Else
		Do Case
			Case (cAlias)->&(cPrefX+"_STATUS") == "1"
				cRet	:= TAR_INSTALADO
			Case (cAlias)->&(cPrefX+"_STATUS") == "2"
				cRet	:= TAR_NAOINSTAL
			Case (cAlias)->&(cPrefX+"_STATUS") == "3"
				cRet	:= TAR_PREINSTAL		
		EndCase
	EndIf
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/24/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Copia(cModelo,cProposta,cNextEdt,cEdtPai,nNivel,cEdtDest)

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local aAreaAF2	:= AF2->(GetArea())
Local aAreaAF3	:= AF3->(GetArea())
Local aAreaAF7	:= AF7->(GetArea())
Local nRecAF5	:= 0
Local nRecRet	:= 0
Local nRecBkp	:= 0   
Local cFilADX	:= xFilial("ADX")
Local cFilAF5	:= xFilial("AF5")
Local cFilAF3	:= xFilial("AF3")
Local cEdtAtu	:= "" 
Local cEdtDstTar:= ""
Local cSufixo	:= ""
Local cTarBco	:= Space(TamSx3("AF3_TAREFA")[1])
Local cTarOri	:= ""
Local aValores	:= {}
Local nX		:= 0
Local nCont		:= 0
Local nFields	:= 0 
Local cDelim	:= AllTrim(AF1->AF1_DELIM)
Local aTarDP	:= {}
Local cMemoTxt	:= "" 
Local lExistCpOr:= AF5->(FieldPos("AF5_MODORI")) > 0
Local cValMod := "OK"

Default	cEdtPai	:= "" 
Default cEdtDest:= ""
Default nNivel	:= 2

cValMod := ValModel(cFilAF5,cModelo,cNextEdt)

If cValMod == "E"
	Aviso(STR0026, STR0076, {"Ok"}, 2)
ElseIf cValMod == "T"
	Aviso(STR0026, STR0077 + cModelo + STR0078, {"Ok"}, 2)// "Opcao invalida."##"O Tamanho do modelo "##" ้ maior do que o suportado pelo grupo de campos EDT/Tarefa"
EndIf
If cValMod <> "OK"
	Return nRecRet
EndIf

//AF5_FILIAL+AF5_ORCAME+AF5_EDTPAI+AF5_ORDEM
AF5->(DbSeek(cFilAF5+cModelo+cEdtPai))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPercorre EDTsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !AF5->(Eof()) .AND.;
	AF5->AF5_FILIAL	== cFilAF5	.AND.;
	AF5->AF5_ORCAME	== cModelo	.AND.;
	AllTrim(AF5->AF5_EDTPAI) == cEdtPai 

	nCont++
	     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCopia da EDTณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤู
	nRecBkp		:= AF5->(Recno())
	aValores	:= {}
	nFields		:= AF5->(FCount())
	
	For nX := 1 to nFields
		AAdd(aValores,{AF5->(FieldName(nX)),AF5->(FieldGet(nX))})
	Next nX      
                                                 
	RecLock("AF5",.T.)                          
	
		//Copia campos do registro original
		For nX := 1 to nFields
			Replace AF5->&(aValores[nX][1]) With(aValores[nX][2])
		Next nX	                           
		
		//Altera campos de amarracao da estrutura
		Replace AF5->AF5_ORCAME	With M->AF5_ORCAME
		Replace AF5->AF5_EDT	With cNextEdt
		Replace AF5->AF5_EDTPAI	With cEdtDest
		Replace AF5->AF5_NIVEL	With StrZero(nNivel,TamSX3("AF5_NIVEL")[1])

		//Grava codigo do modelo original
		If (nNivel == 2) .AND. lExistCpOr
			Replace AF5->AF5_MODORI	With cModelo
		EndIf
	
	MsUnLock()
	
	nRecRet	:= AF5->(Recno())
	AF5->(DbGoTo(nRecBkp))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCopia EDT's filhas, se encontrarณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cEdtAtu	:= AF5->AF5_EDT
	nRecAF5	:= AF5->(Recno())
	cSufixo	:= cDelim + StrZero(nCont,Val(SubStr(AF1->AF1_MASCAR,nNivel-1,1)))
	If AF5->(DbSeek(cFilAF5+cModelo+cEdtAtu))		
		Ft530Copia(cModelo,cProposta,cNextEdt+cSufixo,AllTrim(cEdtAtu),nNivel+1,cNextEdt)
	EndIf

	//Retorna ao registro original para leitura
	AF5->(DbGoTo(nRecAF5))
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPercorre tarefasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF2->(DbSeek(cFilAF5+cModelo+AF5->AF5_EDT))
	
	//Zera o sufixo para utilizacao nas tarefas
	cSufixo	:= cDelim + StrZero(1,Val(SubStr(AF1->AF1_MASCAR,nNivel-1,1)))

	While !AF2->(Eof()) .AND.;
		AF2->AF2_FILIAL	== cFilAF5	.AND.;
		AF2->AF2_ORCAME	== cModelo	.AND.;
		AF2->AF2_EDTPAI	== AF5->AF5_EDT

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCopia da tarefaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nRecBkp		:= AF2->(Recno())
		aValores	:= {}
		nFields		:= AF2->(FCount())
		cTarOri		:= AF2->AF2_TAREFA

		//Armazena codigo novo e antigo da tarefa, para atualizar a tabela de predecessoras
		AAdd(aTarDP,{cTarOri,cNextEdt+cSufixo})
		
		For nX := 1 to nFields
			AAdd(aValores,{AF2->(FieldName(nX)),AF2->(FieldGet(nX))})
		Next nX       
		
		Ft530VlTar(@aValores,M->AF5_ORCAME)
		
		RecLock("AF2",.T.)
			For nX := 1 to nFields
				Replace AF2->&(aValores[nX][1]) With(aValores[nX][2])
			Next nX	
			Replace AF2->AF2_ORCAME	With M->AF5_ORCAME
			Replace AF2->AF2_TAREFA	With cNextEdt+cSufixo
			Replace AF2->AF2_EDTPAI	With cNextEdt 
			Replace AF2->AF2_NIVEL	With StrZero(nNivel,TamSX3("AF2_NIVEL")[1])
		MsUnLock() 
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncorpora perguntas do modeloณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Ft530CpPrg("2",cModelo,"3",M->AF5_ORCAME,cTarOri,AF2->AF2_TAREFA)

		AF2->(DbGoTo(nRecBkp))
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCopia produtosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AF3->(DbSetOrder(1))//AF3_FILIAL+AF3_ORCAME+AF3_TAREFA+AF3_ITEM
		AF3->(DbSeek(cFilAF5+cModelo+AF2->AF2_TAREFA))
		
		While !AF3->(Eof()) .AND.;
			AF3->AF3_FILIAL	== cFilAF5	.AND.;
			AF3->AF3_ORCAME	== cModelo	.AND.;
			AF3->AF3_TAREFA	== AF2->AF2_TAREFA
			
			nRecBkp		:= AF3->(Recno())
			aValores	:= {}
			nFields		:= AF3->(FCount())

			For nX := 1 to nFields
				AAdd(aValores,{AF3->(FieldName(nX)),AF3->(FieldGet(nX))})
			Next nX  
		
			RecLock("AF3",.T.)
				For nX := 1 to nFields
					Replace AF3->&(aValores[nX][1]) With(aValores[nX][2])
				Next nX	
				Replace AF3->AF3_ORCAME	With M->AF5_ORCAME
				Replace AF3->AF3_TAREFA	With cNextEdt+cSufixo
			MsUnLock() 
	
			AF3->(DbGoTo(nRecBkp))   			
			AF3->(DbSkip())
			
		End
		                  
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCopia predecessorasณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		//AF7_FILIAL+AF7_ORCAME+AF7_TAREFA+AF7_ITEM
		AF7->(DbSeek(cFilAF5+cModelo+AF2->AF2_TAREFA))
		
		While !AF7->(Eof()) .AND.;
			AF7->AF7_FILIAL	== cFilAF5	.AND.;
			AF7->AF7_ORCAME	== cModelo	.AND.;
			AF7->AF7_TAREFA	== AF2->AF2_TAREFA
			
			nRecBkp		:= AF7->(Recno())
			aValores	:= {}
			nFields		:= AF7->(FCount())

			For nX := 1 to nFields
				AAdd(aValores,{AF7->(FieldName(nX)),AF7->(FieldGet(nX))})
			Next nX  
		
			RecLock("AF7",.T.)
				For nX := 1 to nFields
					Replace AF7->&(aValores[nX][1]) With(aValores[nX][2])
				Next nX	
				Replace AF7->AF7_ORCAME	With M->AF5_ORCAME
				Replace AF7->AF7_TAREFA	With cNextEdt+cSufixo 

				//Substitui a tarefa predecessora antiga com o valor correto
				If (nX := aScan(aTarDP,{|x|x[1] == AF7->AF7_PREDEC})) <> 0
					Replace AF7->AF7_PREDEC With aTarDP[nX][2]
				EndIf       
				
			MsUnLock() 
	
			AF7->(DbGoTo(nRecBkp))   			
			AF7->(DbSkip())
			
		End
		        
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCopia componentesณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		//ADX_FILIAL+ADX_ORCAME+ADX_TAREFA+ADX_ITEM
		ADX->(DbSetOrder(1))
		ADX->(DbSeek(cFilADX+cModelo+AF2->AF2_TAREFA))
		
		While !ADX->(Eof()) .AND.;
			ADX->ADX_FILIAL	== cFilADX	.AND.;
			ADX->ADX_ORCAME	== cModelo	.AND.;
			ADX->ADX_TAREFA	== AF2->AF2_TAREFA
			
			nRecBkp		:= ADX->(Recno())
			aValores	:= {}
			nFields		:= ADX->(FCount())
			
			//Le o memo, se existir
			cMemoTxt	:= If(Empty(ADX->ADX_CODMEM),"",Msmm(ADX->ADX_CODMEM))

			For nX := 1 to nFields
				AAdd(aValores,{ADX->(FieldName(nX)),ADX->(FieldGet(nX))})
			Next nX  
		
			RecLock("ADX",.T.)
				For nX := 1 to nFields
					Replace ADX->&(aValores[nX][1]) With(aValores[nX][2])
				Next nX
				Replace ADX->ADX_QTDORI	With ADX->ADX_QUANT
				Replace ADX->ADX_ORCAME	With M->AF5_ORCAME
				Replace ADX->ADX_TAREFA	With cNextEdt+cSufixo
				Replace ADX->ADX_CODMEM	With ""
				Replace ADX->ADX_PROORI	With cModelo
			MsUnLock()
			
			//Importa o memo  
			If !Empty(cMemoTxt)
				MSMM(ADX->ADX_CODMEM,,,cMemoTxt,1,,,"ADX","ADX_CODMEM")
			EndIf
	
			ADX->(DbGoTo(nRecBkp))   			
			ADX->(DbSkip())
			
		End

		nPos := Rat(cDelim,cSufixo) 
		cSufixo	:= If(nPos>0,cDelim,"")+Soma1(SubStr(cSufixo,If(nPos>0,nPos+1,1),Len(cSufixo)))

		AF2->(DbSkip())

	End
	         
	nPos := Rat(cDelim,cNextEdt) 
	cNextEdt := Iif(nPos>0,(SubStr(cNextEdt,1,nPos-1) + cDelim),"") + Soma1(SubStr(cNextEdt,nPos+1,Len(cNextEdt)))
	
	AF5->(DbSkip())

End

If nNivel == 2 //So executa 1 vez
	
	//Le quantos produtos adicionais ja existem
	nProdAtu := Ft530CntPA(M->AF5_ORCAME)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCopia produtos comuns ao projeto, sem vinculo com tarefasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF3->(DbSetOrder(1))//AF3_FILIAL+AF3_ORCAME+AF3_TAREFA+AF3_ITEM
	AF3->(DbSeek(cFilAF5+cModelo))
	
	While !AF3->(Eof()) .AND.;
		AF3->AF3_FILIAL	== cFilAF5	.AND.;
		AF3->AF3_ORCAME	== cModelo	.AND.;
		Empty(AF3->AF3_TAREFA)
		
		aValores	:= {}
		nRecBkp		:= AF3->(Recno())
		nFields		:= AF3->(FCount())
		
		For nX := 1 to nFields
			AAdd(aValores,{AF3->(FieldName(nX)),AF3->(FieldGet(nX))})
		Next nX  
		
		AF3->(DbSetOrder(2)) //AF3_FILIAL+AF3_ORCAME+AF3_PRODUT+AF3_TAREFA
		If !AF3->(DbSeek(cFilAF3+M->AF5_ORCAME+AF3->AF3_PRODUT+cTarBco))		
			RecLock("AF3",.T.)
				For nX := 1 to nFields
					Replace AF3->&(aValores[nX][1]) With(aValores[nX][2])
				Next nX	
				Replace AF3->AF3_ORCAME	With M->AF5_ORCAME
				Replace AF3->AF3_TAREFA	With ""
				Replace AF3->AF3_ITEM	With StrZero(++nProdAtu,2)
			MsUnLock() 
		Else
			RecLock("AF3",.F.)
				Replace AF3->AF3_QUANT	With AF3->AF3_QUANT + aValores[aScan(aValores,{|x|AllTrim(x[1])=="AF3_QUANT"})][2]
			MsUnLock()
		EndIf
		
		AF3->(DbSetOrder(1))
		AF3->(DbGoTo(nRecBkp))   			
		AF3->(DbSkip())
	
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncorpora perguntas do modeloณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Ft530CpPrg("2",cModelo,"3",M->AF5_ORCAME)
	
EndIf

RestArea(aAreaAF2)
RestArea(aAreaAF7)
RestArea(aAreaAF3)
RestArea(aAreaAF5) 
RestArea(aArea)

Return nRecRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  12/18/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValModel(cFilAF5,cModelo,cNextEdt)
Local aArea		:= GetArea()
Local cQuery	:= ""
Local cExisERR	:= "OK"
Local nTamEDT	:= TAMSX3("AF5_EDT")[1]
Local nTamDEL	:= TAMSX3("AF1_DELIM")[1]


	cQuery := "SELECT COUNT(*) QTDE "
	cQuery += "FROM "+RetSQLName("AF5")+" AF5 "
	cQuery += "WHERE AF5.AF5_FILIAL = '" + cFilAF5 + "'"
	cQuery += "  AND SUBSTRING(AF5.AF5_EDT,1,3) = 'ERR'"
	cQuery += "  AND AF5.AF5_ORCAME = '" + cModelo + "'"
	cQuery += "  AND AF5.D_E_L_E_T_ = ' '"

	cQuery	:= ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRBAF5', .F., .T.)

	cExisERR := IIf(TRBAF5->QTDE > 0,"E",cExisERR)
	
	TRBAF5->(dbCloseArea())

	If cExisERR == "OK"
		cQuery := " SELECT AF5_EDT "
		cQuery += "	  FROM "+RetSQLName("AF5")+" AF51 "
		cQuery += " WHERE AF51.D_E_L_E_T_ = '' "
		cQuery += "   AND AF5_FILIAL = '" + cFilAF5 + "' "
		cQuery += "   AND AF5_ORCAME = '" + cModelo + "'"
		cQuery += "   AND AF5_NIVEL = (SELECT MAX(AF5_NIVEL) FROM " + RetSQLName("AF5") + " AF52 "
		cQuery += "                     WHERE AF52.D_E_L_E_T_ = '' "
		cQuery += "                       AND AF51.AF5_FILIAL = AF52.AF5_FILIAL "
		cQuery += "                       AND AF51.AF5_ORCAME = AF52.AF5_ORCAME) "
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRBAF5', .F., .T.)
		
		cExisERR := IIF(Len( AllTrim(TRBAF5->AF5_EDT) ) + nTamDEL > nTamEDT,"T",cExisERR)
		
		TRBAF5->(dbCloseArea())
		
	EndIf

RestArea(aArea)
 
Return cExisERR


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/24/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530NwEdt()

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local cFilAF5	:= xFilial("AF5")
Local cEDT		:= "" 

AF5->(DbSetOrder(2))	//AF5_FILIAL+AF5_ORCAME+AF5_EDTPAI+AF5_ORDEM
AF5->(DbSeek(cFilAF5+M->AF1_ORCAME+M->AF1_ORCAME))

While !AF5->(Eof())	 					.AND.;
	AF5->AF5_FILIAL == cFilAF5 			.AND.;
	AF5->AF5_ORCAME == M->AF1_ORCAME	.AND.;
	(AllTrim(AF5->AF5_EDTPAI) == AllTrim(M->AF1_ORCAME))
	
	If AF5->AF5_EDT > cEDT
		cEDT	:= AllTrim(AF5->AF5_EDT)
	EndIf
	AF5->(DbSkip())
End

If Empty(cEdt)
	cEdt	:= Replicate("0",Val(SubStr(AF1->AF1_MASCAR,0,1)))
EndIf

cEDT := Soma1(cEdt)

RestArea(aAreaAF5)
RestArea(aArea)           

Return cEdt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/25/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530ImpMd(oTree,aTree,nOpcX,aLBox)

Local lRet		:= .T.
Local aArea		:= GetArea()
Local aAreaAF1	:= AF1->(GetArea())
Local aDummy	:= {}
Local aCols		:= {}
Local lIncBkp	:= INCLUI
Local lAltBkp	:= ALTERA
Local nX		:= 0 
Local nImportar	:= 0

For nX := 1 to Len(aLBox)
	If aLBox[nX][1]
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se o modelo ja foi importado, nao permite duplicar ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oTree:TreeSeek(aTree[1][1])		//Posiciona a arvore na raiz principal
		If aScan(oTree:aNodes,{|x|AllTrim(Upper(x[4])) == AllTrim(Upper(aLBox[nX][3]))}) <> 0
			MsgAlert(STR0056 + aLBox[nX][3]+ STR0057,STR0054)	//"O Modelo "###" jแ foi importado"###"Aten็ใo"
			lRet := .F.
			Exit
		Else
			nImportar++ 
		EndIf
	EndIf
Next nX

If lRet .AND. (nImportar > 0)

	For nX := 1 To Len(aLbox)
		//Realiza a copia   
		If aLBox[nX][1]
			FTA530Tree(@oTree,@aTree,,.F.,,aLBox[nX][2])
		EndIf
	Next nX
             
	//Ajusta Traslado e fatores para os modelos importados
	Ft531Def(.T.)
	
	//Altera as variaveis de tipo de operacao	
	INCLUI	:= .F.
	ALTERA	:= .T. 	
	
	//Atualiza objeto com produtos adicionais
	FillGetDados(4,"AF3",1,xFilial("AF3")+M->AF1_ORCAME,{||AF3->AF3_FILIAL+AF3->AF3_ORCAME},;
		{||Empty(AF3->AF3_TAREFA)},{"AF3_FATOR","AF3_COMPOS","AF3_CALCTR","AF3_TURNO"},,,,,,@aDummy,@aCols)	
		
	//Inicializa o campo AF3_ITEM se estiver em branco
	nX	:=  aScan(aDummy,{|x|AllTrim(x[2]) == "AF3_ITEM"})
	If (nX > 0) .AND. (Len(aCols) == 1) .AND. Empty(aCols[1][nX])
		aCols[1][nX]	:= "01"
	EndIf
	
	//Atualiza o objeto
	aObj[3][6]:SetArray(aCols,.T.)
	aObj[3][6]:Refresh()
	
	//Atualiza total de produtos
	aDummy	:= {}  
	aCols	:= {}
	Ft530Prod(aDummy,@aCols)
	aObj[3][5]:SetArray(aCols,.T.)
	aObj[3][5]:Refresh()
	
	//Restaura valores anteriores
	INCLUI	:= lIncBkp
	ALTERA	:= lAltBkp  
                   
EndIf

RestArea(aAreaAF1)
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณVendas clientes     บ Data ณ  28/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os campos a serem exibidos na enchoice de acordo comบฑฑ
ฑฑบ          ณo alias                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530Field(cAlias,lEnchoice,aFolders)

Local aArea		:= GetArea()					// Armazena o posicionamendo do alias atual
Local aAreaSX3	:= SX3->(GetArea())			// Armazena o posicionamento do SX3
Local aCampos	:= {}							// Lista de campos de retorno
Local cCposNao	:= "_STATUS"					// Sufixo dos campos que nao devem ser exibidos
Local cSufixo	:= ""							// Sufixo do campo
Local lChave	:= .F.							// Campo chave
Local lNAltera	:= .F.							// Campo nao alteravel
Local lObrigat	:= .F.							// Campo obrigatorio
Local lCondicao	:= .T.							// Indica se o campo pode ser incluido na lista de campos
Local lRemove	:= .F.							// Indica se o campo sera removido da lista de campos
Local aCpVisual	:= {}							// Campos que nao podem ser alterados
Local cX3Campo	:= ""							// Campo do X3_TITULO em Port / Esp / Ing

Default lEnchoice	:= .F.
Default aFolders	:= Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelacao de campos somente visuaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd(aCpVisual,"AF5_QUANT")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLista das pastas para o alias atualณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SXA")
DbSetOrder(1)
If DbSeek(cAlias)
	aFolders := {}
	While (!Eof()) .AND. (SXA->XA_ALIAS == cAlias)
		AAdd(aFolders,Capital(SXA->XA_DESCRIC))
		DbSkip()
	End
Else
	aFolders := Nil
EndIf

DbSelectArea("SX3")
DbSetOrder(4)//X3_ARQUIVO+X3_FOLDER+X3_ORDEM
DbSeek(cAlias)

While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == cAlias
	
	cSufixo		:= SubStr(SX3->X3_CAMPO,At("_",SX3->X3_CAMPO),10)
	lObrigat	:= VerByte(X3_RESERV,7) .OR. (Subs(Bin2Str(X3_OBRIGAT),1,1) == "x")
	lCondicao	:= (cNivel >= X3_NIVEL) .OR. lObrigat
	lRemove		:= IsInCallStack("FATA530A") .AND. (cSufixo $ cCposNao)
	
	If !X3Uso(SX3->X3_USADO) .OR. !lCondicao  .OR. lRemove
		SX3->(DbSkip())
		Loop
	EndIf 
	
	lChave	:= Subs(FirstBitOff(Bin2Str(SX3->X3_USADO)),101,1) == "x"
	lNAltera:= Subs(FirstBitOff(Bin2Str(SX3->X3_USADO)),102,1) == "x"
	
	If lEnchoice
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณUtilizado para criacao da Enchoiceณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AAdd(aCampos,SX3->X3_CAMPO)

	Else
		#IFDEF SPANISH
			cX3Campo := SX3->X3_TITSPA
		#ELSE
			#IFDEF ENGLISH
				cX3Campo := SX3->X3_TITENG
			#ELSE
				cX3Campo := SX3->X3_TITULO
			#ENDIF
		#ENDIF
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณUtilizado para criacao da MsmGetณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AAdd(aCampos,{;
			cX3Campo				,;
			SX3->X3_CAMPO 			,;
			SX3->X3_TIPO   			,;
			SX3->X3_TAMANHO			,;
			SX3->X3_DECIMAL			,;
			SX3->X3_PICTURE			,;
			If(!Empty(SX3->X3_VALID),&("{||"+SX3->X3_VALID+"}"),""),;
			lObrigat	   			,;
			SX3->X3_NIVEL 			,;
			SX3->X3_RELACAO			,;
			SX3->X3_F3	   			,;
			If(!Empty(SX3->X3_WHEN),&("{||"+SX3->X3_WHEN+"}"),""),;
			If(aScan(aCpVisual,AllTrim(SX3->X3_CAMPO))>0,.T.,SX3->X3_VISUAL == "V"),;
			lChave		   			,;
			SX3->X3_CBOX  			,;
			Val(SX3->X3_FOLDER)		,;
			lNAltera	   			,;
			SX3->X3_PICTVAR			})
	
	EndIf
	
	SX3->(DbSkip())   
	
End

If Len(aCampos) == 0
	aCampos	:= NIL
EndIf

RestArea(aAreaSX3)
RestArea(aArea)

Return aCampos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530CountบAutor  ณVendas Clientes     บ Data ณ  28/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Count(cAlias,cChave,nIndex,cWhile)

Local nCont		:= 0
Local aArea		:= GetArea()
Local aAreaAlias:= (cAlias)->(GetArea())
Local nLenChave	:= 0
Local bWhile	:= Nil
Local cQuery	:= ""
Local aCampos	:= Nil  

cChave		:= RTrim(cChave)
nLenChave	:= Len(cChave)

DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbSeek(cChave)

#IFDEF TOP

	aCampos	:= StrTokArr(cWhile,"+")

	cQuery	:= " SELECT COUNT(*) AS TOTREC FROM " + RetSqlName(cAlias)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRemove deletadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If TcSrvType() != "AS/400"
		cQuery	+= " WHERE D_E_L_E_T_ = '' "
	Else
		cQuery	+= " WHERE @DELETED@ = '' "
	EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFiltro dos camposณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nCont	:= 1 to Len(aCampos)
		aCampos[nCont]	:= SubStr(aCAmpos[nCont],At("->",aCAmpos[nCont])+2,15)
		cQuery	+= " AND " + aCampos[nCont] + " = '" + (cAlias)->&(aCampos[nCont]) + "' "
	Next nCont

	nCont	:= 0

	cQuery := ChangeQuery( cQuery )
	
	If Select("TMPCNT") > 0
		TMPCNT->(DbCloseArea())
	EndIf

	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMPCNT",.F.,.T.)

	nCont	:= 	TMPCNT->TOTREC
	
	TMPCNT->(DbCloseArea())	

#ELSE       

	bWhile	:= &("{||"+cWhile+"}")
	DbSelectArea(cAlias)
	DbSetOrder(nIndex)
	DbSeek(cChave)
	
	While !(cAlias)->(Eof()) .AND. ((cAlias)->(Eval(bWhile)) == cChave)
		nCont++
		(cAlias)->(DbSkip())
	End

#ENDIF

RestArea(aAreaAlias)
RestArea(aArea)
            
Return nCont

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/29/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530SetIt(aTree,aTrack,oTree,cStatus,nNivel,aTmp)

Local aArea		:= {}
Local aAreaAF5	:= {}
Local cCargoBk	:= ""
Local cTrk		:= ""
Local nX   		:= 0
Local nLenTrk	:= 0 
Local cAlias	:= ""
Local cBmp		:= ""
Local aTrk		:= {}
Local nTotal	:= 0

Default nNivel	:= 1
Default	aTmp	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAcessa o local alterado da arvoreณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nNivel == 1
	aArea		:= GetArea()
	aAreaAF5	:= AF5->(GetArea())
	nLenTrk		:= Len(aTrack)
	cCargoBk	:= oTree:GetCargo()
	nTotal		:= AF5->AF5_QUANT
	
	For nX := 1 to nLenTrk
		cTrk	:= "["+AllTrim(Str(aTrack[nX]))+"][2]"
		If nX == 1
			Eval(&("{|| aTmp := aTree"+cTrk+"}"))
		Else
			Eval(&("{|| aTmp := aTmp"+cTrk+"}"))
		EndIf
	Next nX  
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera os status e bmps dos itens filhos, recursivamenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aTmp)  
	
	cAlias	:= SubStr(aTmp[nX][1],1,3)
	oTree:TreeSeek(aTmp[nX][1])

	DbSelectArea(cAlias)
	DbGoTo(Val(SubStr(aTmp[nX][1],4,12)))
	RecLock(cAlias,.F.)
	(cAlias)->&(PrefixoCpo(cAlias)+"_STATUS") := cStatus
	MsUnLock()

	cBmp := Ft530Bmp(cAlias)
	oTree:ChangeBmp(cBmp,cBmp,oTree:GetCargo())
		
	If Len(aTmp[nX][2]) > 0	
		Ft530SetIt(aTree,aTrack,oTree,cStatus,nNivel+1,@aTmp[nX][2])
	EndIf
	
Next nX

If nNivel == 1  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTotaliza projetoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AF5->(DbSetOrder(1))	//AF5_FILIAL+AF5_ORCAME+AF5_EDT
	AF5->(DbGoTo(Val(SubStr(cCargoBk,4,12))))
	nQuant		:= AF5->AF5_QUANT

	RecLock("AF5",.F.)
	AF5->AF5_QUANT	:= 0
	MsUnLock()
	
	While !Empty(AF5->AF5_EDTPAI)
		cEdtPai := AF5->AF5_EDTPAI
		If AF5->(DbSeek(xFilial("AF5")+M->AF1_ORCAME+cEdtPai))
			RecLock("AF5",.F.)
			AF5->AF5_QUANT	-= nQuant
			MsUnLock() 
		EndIf
	End

	oTree:TreeSeek(cCargoBk)
	RestArea(aAreaAF5)
	RestArea(aArea)
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  01/30/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530StPai(oTree)

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea()) 
Local cEdtPai	:= ""
Local cCargo	:= oTree:GetCargo()
Local lRestaura	:= .F.

DbSelectArea("AF5")
DbSetOrder(1)
DbSeek(xFilial("AF5")+M->AF1_ORCAME+AF2->AF2_EDTPAI)

While !Empty(AF5->AF5_EDTPAI) .AND. AF5->AF5_STATUS <> "1" 

	RecLock("AF5",.F.)
	AF5->AF5_STATUS := "1"
	MsUnLock()      
	oTree:TreeSeek("AF5"+StrZero(AF5->(Recno()),12))
	cBmp := Ft530Bmp("AF5")
	oTree:ChangeBmp(cBmp,cBmp,oTree:GetCargo())
	cEdtPai := AF5->AF5_EDTPAI
	lRestaura	:= .T.

	AF5->(DbSeek(xFilial("AF5")+M->AF1_ORCAME+cEdtPai))

End	 

If lRestaura
	oTree:TreeSeek(cCargo)
EndIf
RestArea(aAreaAF5)		
RestArea(aArea)
                   
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  02/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Fold(oPanelGD,oDlg,nOpcx)

Local aArea		:= GetArea()
Local aTitles	:= {STR0058,STR0059,STR0060}//"Produtos"###"Predecessoras"###"Componentes"
Local aHeadTmp	:= {}
Local aColsTmp	:= {}
Local nOpc		:= aRotina[nOpcX][4]
Local nGdOpc	:= 0
Local lCria		:= aObj[1][4] == Nil
Local nX		:= 0
Local lIncBk	:= INCLUI
Local lAltBk	:= ALTERA
Local lModelo	:= IsInCallStack("FATA530A")

If lCria
	aObj[1][4] := TFolder():New(1,1,aTitles,{},oPanelGD,,,,.T.,.T.,1000,1000)   //Folder da Tela de Tarefas
	aObj[1][4]:bSetOption:={|nFolder| A530SetOption(nFolder,aObj[1][4]:nOption) }
	aObj[1][4]:Align := CONTROL_ALIGN_ALLCLIENT
EndIf

nGdOpc 		:= IIf(INCLUI .OR. ALTERA,GD_INSERT+GD_UPDATE+GD_DELETE,0)

ALTERA	:= .T.
INCLUI	:= .F. 
nOpc	:= 4

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta GetDados dos produtosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cSeek 	:= 	xFilial("AF3")+M->AF2_ORCAME+M->AF2_TAREFA
bWhile	:=	{||AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA} 
FillGetDados(nOpc,"AF3",1,cSeek,bWhile,,,,,,,,@aHeadTmp,@aColsTmp)

//Inicializa o AF3_ITEM (sequencial da linha)
nX		:=  aScan(aHeadTmp,{|x|AllTrim(x[2]) == "AF3_ITEM"})
If (nX > 0) .AND. (Len(aColsTmp) == 1) .AND. Empty(aColsTmp[1][nX])
	aColsTmp[1][nX]	:= "01"
EndIf

If lCria
	oGd[1] := MsNewGetDados():New(0,0,oPanelGD:NHEIGHT,oPanelGD:NWIDTH,nGdOpc,"A531GD1LinOk","A531GD1TudOk","+AF3_ITEM",,,300,,,,aObj[1][4]:aDialogs[1],aHeadTmp,aColsTmp)
	oGd[1] :oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	//Torna o campo AF3_QUANT nao-alteravel
	nX := aScan(oGd[1]:aHeader,{|x|AllTrim(x[2])=="AF3_QUANT"}) 
	oGd[1]:aInfo[nX][5] 	:= "V"
	oGd[1]:aHeader[nX][14]	:= "V"	
Else
	oGd[1]:aCols	:= aClone(aColsTmp)
EndIf

oGd[1]:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta Getdados das predecessorasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeadTmp	:= {}
aColsTmp	:= {}
cSeek 	:= 	xFilial("AF7")+M->AF2_ORCAME+M->AF2_TAREFA
bWhile	:=	{||AF7->AF7_FILIAL+AF7->AF7_ORCAME+AF7->AF7_TAREFA} 
FillGetDados(nOpc,"AF7",1,cSeek,bWhile,,,,,,,,@aHeadTmp,@aColsTmp,{|a,b|FT531AfCo2(a,b)})
nX		:=  aScan(aHeadTmp,{|x|AllTrim(x[2]) == "AF7_ITEM"})
If (nX > 0) .AND. (Len(aColsTmp) == 1) .AND. Empty(aColsTmp[1][nX])
	aColsTmp[1][nX]	:= "01"
EndIf

If lCria
	oGd[2] := MsNewGetDados():New(0,0,oPanelGD:NHEIGHT,oPanelGD:NWIDTH,If(lModelo,nGdOpc,0),"A531GD2LinOk","A531GD2TudOK","+AF7_ITEM",,,300,,,,aObj[1][4]:aDialogs[2],aHeadTmp,aColsTmp)
	oGd[2] :oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
Else
	oGd[2]:aCols	:= aClone(aColsTmp)
EndIf

oGd[2]:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta GetDados dos componentesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeadTmp	:= {}
aColsTmp	:= {}
cSeek 	:= 	xFilial("ADX")+M->AF2_ORCAME+M->AF2_TAREFA
bWhile	:=	{||ADX->ADX_FILIAL+ADX->ADX_ORCAME+ADX->ADX_TAREFA} 
FillGetDados(nOpc,"ADX",1,cSeek,bWhile,,,,,,,,@aHeadTmp,@aColsTmp,{|a,b|FT531AfCo1(a,b)})

//Inicializa o contador de itens
nX		:=  aScan(aHeadTmp,{|x|AllTrim(x[2]) == "ADX_ITEM"})
If (nX > 0) .AND. (Len(aColsTmp) == 1) .AND. Empty(aColsTmp[1][nX])
	aColsTmp[1][nX]	:= "01"
EndIf

If lCria
	oGd[3] := MsNewGetDados():New(0,0,oPanelGD:NHEIGHT,oPanelGD:NWIDTH,nGdOpc,"A531GD3LinOk","A531GD3TudOK","+ADX_ITEM",,,300,"F531GDFOk",,,aObj[1][4]:aDialogs[3],aHeadTmp,aColsTmp)
	oGd[3] :oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
Else
	oGd[3]:aCols	:= aClone(aColsTmp)
EndIf    

oGd[3]:Refresh()

INCLUI	:= lIncBk
ALTERA	:= lAltBk	
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณA530SetOptionณ Autor ณ Vendas Cliente     ณ Data ณ 08-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao que controla a GetDados ativa na visualizacao do      ณฑฑ
ฑฑณ          ณ Folder.                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FATA531                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A530SetOption(nFolder,nOldFolder)
                           
Local lRet	:= .T.

lRet := oGd[nOldFolder]:TudoOk()

If nOldFolder == 3
	M->AF2_QUANT := Ft531Soma()
	oGd[1]:Refresh()
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530VlPreบAutor  ณVendas Clientes     บ Data ณ  07/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao das predecessoras antes de executar a exclusao ou บฑฑ
ฑฑบ          ณremocao da tarefa/edt do projeto.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530VlPre(cAlias,nRecAlias,aTree,nNivel,aTreeRef,lRecursivo)

Local aArea		:= GetArea()
Local aAreaTmp	:= (cAlias)->(GetArea())
Local lRet		:= .T.
Local aTrack	:= {}
Local nLen		:= 0 
Local nX		:= 0 
Local cTrk		:= ""
Local cAliasIt	:= ""
Local nRecnoIt	:= 0
Local aTreeTmp	:= {}

Default aTreeRef	:= {}
Default nNivel 		:= 1   
Default lRecursivo	:= .F.
     
//Caso exclusao do 1o. Nivel
If nNivel == Nil
	Return(.F.)
EndIf  

//Testa se nao eh o 1o. nivel do tree
If ValType(aTree[1][1]) <> "U" .And. AllTrim(aTree[1][1]) == cAlias+StrZero(nRecAlias,12) .And. !lRecursivo
	Return(.F.)
EndIf

DbSelectArea(cAlias)
DbGoTo(nRecAlias)

DbSelectArea("AF7")
DbSetOrder(2) //AF7_FILIAL+AF7_ORCAME+AF7_PREDEC

If cAlias == "AF2"
	
	If AF7->(DbSeek(xFilial("AF7")+M->AF1_ORCAME+AF2->AF2_TAREFA)) 

		AF2->(DbSetOrder(1)) //AF2_FILIAL+AF2_ORCAME+AF2_TAREFA
		AF2->(DbSeek(xFilial("AF2")+M->AF1_ORCAME+AF7->AF7_TAREFA))
		
    	If nNivel <> 1 //Exclusao de um grupo todo
			If !aTreeSk(@aTreeRef,"AF2"+Strzero(AF2->(Recno()),12)) 
				lRet := .F.
			EndIf
		Else
		   	lRet := .F.
		EndIf
		
		If !lRet			
			//"A tarefa nใo pode ser removida neste momento pois a tarefa '"###" ้ dependente deste processo."
			MsgInfo(STR0061 + AllTrim(Capital(AF2->AF2_DESCRI)) + "' ("+AllTrim(AF2->AF2_TAREFA)+")"+STR0062)
		EndIf		
	
	EndIf
	
ElseIf cAlias == "AF5"
	
	If aTreeSk(@aTree,"AF5"+Strzero(nRecAlias,12),@aTrack)

		nLen := Len(aTrack)    			
		For nX := 1 to nLen
			cTrk	:= "["+AllTrim(Str(aTrack[nX]))+"][2]"
			If nX == 1
				Eval(&("{|| aTreeTmp := aTree"+cTrk+"}"))
			Else
				Eval(&("{|| aTreeTmp := aTreeTmp"+cTrk+"}"))
			EndIf
 		Next nX 

		If nNivel == 1
			aTreeRef := aClone(aTreeTmp)
		EndIf
		
 		nLen	:= Len(aTreeTmp)
 		nX		:= 1
 		
 		While (nX <= nLen) .AND. lRet   
 		
 			cAliasIt	:= SubStr(aTreeTmp[nX][1],1,3)
 			nRecnoIt	:= Val(SubStr(aTreeTmp[nX][1],4,12))
			
			lRet := Ft530VlPre(cAliasIt,nRecnoIt,@aTreeTmp,nNivel+1,aTreeRef,.T.)

 			nX++ 
 			
 		End
		
	Else
		lRet := .F.
	EndIf

EndIf

RestArea(aAreaTmp)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณA530PrLok   ณ Autor ณ Vendas Clientes     ณ Data ณ 30-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de validacao dos produtos adicionais da proposta       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณFata530                                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A530PrLok()
Local lRet 	:= F531ChkCol(@aObj[3][6],{"AF3_QUANT"})
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณA530PrLok   ณ Autor ณ Vendas Clientes     ณ Data ณ 30-01-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de validacao dos produtos adicionais da proposta       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณFata530                                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A530PrTok()
Local lRet 	:= A530PrLok()
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFT530GrPrAบAutor  ณVendas Clientes     บ Data ณ  08/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao dos produtos adicionais do projeto                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530GrPrA()

Local aArea		:= GetArea()
Local lRet		:= .T.
Local nPosRecNo	:= 0
Local nPosProd	:= 0
Local aCols		:= {}
Local aHeader	:= {}
Local nCntFor	:= 0
Local nCntFor2	:= 0  
Local cFilAF3	:= xFilial("AF3")

If ( aObj[3][6] == Nil )
	RestArea(aArea)
	Return .T.
EndIf                    

//Valida a getdados
If ( aObj[3][6]:TudoOk() )

	aCols	:= aObj[3][6]:aCols
	aHeader	:= aObj[3][6]:aHeader

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava arquivo AF3 (Produtos)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("AF3")
	
	nPosRecNo	:= aScan(aHeader,{|x|AllTrim(x[2])=="AF3_REC_WT"})
	nPosProd	:= aScan(aHeader,{|x|AllTrim(x[2])=="AF3_PRODUT"})
	
	Begin Transaction
	
	For nCntFor := 1 to Len(aCols)
		If !aTail(aCols[nCntFor])
			If !Empty(aCols[nCntFor][nPosProd])
				If aCols[nCntFor][nPosRecNo] > 0
					dbGoto(aCols[nCntFor][nPosRecNo])
					RecLock("AF3",.F.)
				Else
					RecLock("AF3",.T.)
				EndIf
				For nCntFor2 := 1 To Len(aHeader)
					If (aHeader[nCntFor2][10] != "V" )
						AF3->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2
				AF3->AF3_FILIAL	:= cFilAF3
				AF3->AF3_ORCAME	:= M->AF1_ORCAME
				AF3->AF3_TAREFA	:= ""
				MsUnlock()

				//Atualiza o aCols para as proximas gravacoes
				aCols[nCntFor][nPosRecNo] := AF3->(Recno())

			EndIf
		Else
			If aCols[nCntFor][nPosRecNo] > 0
			
				dbGoto(aCols[nCntFor][nPosRecNo])
				RecLock("AF3",.F.,.T.)
				dbDelete()
				MsUnlock()        
				
				//Atualiza o aCols para as proximas gravacoes
				aCols[nCntFor][nPosRecNo] := 0
				
			EndIf
		EndIf
	
	Next nCntFor
	
	End Transaction
	
Else
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  02/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณFata530                                                       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A530PrdSet(nFolder,nOldFolder)

Local lRet 		:= .T.
Local aCols		:= {}
Local aHeader	:= {}
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcula total da tarefaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOldFolder == 2 
	If aObj[3][6]:TudoOk()
		Ft530GrPrA()
	   	Ft530Prod(@aHeader,@aCols)
	   	if !Empty(aCols)
	   		aObj[3][5]:SetArray(aCols,.T.)
	   	End if
		aObj[3][5]:Refresh()
	Else
		lRet := .F.
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530CntPAบAutor  ณVendas Clientes     บ Data ณ  19/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConta quantos produtos adicionais existem para o projeto    บฑฑ
ฑฑบ          ณrecebido via parametro                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530CntPA(cProjeto)

Local aArea		:= GetArea()
Local aAreaAF3	:= AF3->(GetArea())
Local cTarBco	:= Space(TamSx3("AF3_TAREFA")[1])
Local cFilAF3	:= xFilial("AF3")
Local nCont		:= 0

DbSelectArea("AF3")
DbSetOrder(1) //AF3_FILIAL+AF3_ORCAME+AF3_TAREFA
DbSeek(cFilAF3+cProjeto+cTarBco)

While !Eof() .AND.;
	AF3->AF3_FILIAL	== cFilAF3	.AND.;
	AF3->AF3_ORCAME	== cProjeto	.AND.;
	AF3->AF3_TAREFA	== cTarBco
	nCont++
	DbSkip()
End

RestArea(aAreaAF3)
RestArea(aArea)

Return nCont

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530Num  บAutor  ณVendas Clientes     บ Data ณ  19/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFornece um numero sequencial valido para cadastros          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Num(cAlias, cCampo, nQualndex)

Local aArea		:= GetArea()
Local aAreaTmp	:= (cAlias)->(GetArea())
Local cProxNum
Local cFilter 	:= (cAlias)->(DbFilter())

Default nQualndex := 1

(cAlias)->(dbClearFilter())
         
cProxNum 	:= GetSxeNum(cAlias, cCampo,, nQualndex)

dbSelectArea(cAlias)
dbSetOrder(nQualndex)
		
While dbSeek( xFilial( cAlias ) + cProxNum )
	ConfirmSX8()
	cProxNum := GetSx8Num(cAlias, cCampo,, nQualndex)
End

If !Empty(cFilter)
	(cAlias)->(DbSetFilter({||&cFilter},cFilter))
Endif

RestArea(aAreaTmp)
RestArea(aArea)

Return(cProxNum)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530TtAF5บAutor  ณVendas Clientes     บ Data ณ  04/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza o total de horas para a EDT passada no parametro   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530TtAF5(cOrcam,cEdt)  

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local nTotal	:= Ft530SumHr(cOrcam,cEdt) 

DbSelectArea("AF5")
DbSetOrder(1) //AF5_FILIAL+AF5_ORCAME+AF5_EDT+AF5_ORDEM

If DbSeek(xFilial("AF5")+cOrcam+cEdt)
	RecLock("AF5",.F.)
	AF5->AF5_QUANT	:= nTotal
	MsUnLock()
EndIf

RestArea(aAreaAF5)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530SumHrบAutor  ณVendas Clientes     บ Data ณ  04/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalculo do total de horas da EDT corrente, somando os totaisบฑฑ
ฑฑบ          ณdas filhas                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530SumHr(cOrcam,cEdt,nNivel,nTotal)

Local aArea		:= GetArea()
Local aAreaAF5	:= AF5->(GetArea())
Local cQuery	:= ""
Local cFuncNull	:= "" 
Local cDbType	:= TCGetDB()
Local cAliasTrb	:= ""

Default nNivel	:= 1
Default nTotal	:= 0

DbSelectArea("AF5")
DbSetOrder(1) //AF5_FILIAL+AF5_ORCAME+AF5_EDT+AF5_ORDEM
DbSeek(xFilial("AF5")+cOrcam+cEdt)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNome da funcao do banco de dados que substitui NULL por 0ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do Case
	Case cDbType $ "DB2/POSTGRES"
		cFuncNull	:= "COALESCE"
	Case "ORACLE" $ cDbType  
  		cFuncNull	:= "NVL"
 	Otherwise
 		cFuncNull	:= "ISNULL"
EndCase

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSoma o total de horas para as tarefas da EDT correnteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery	:= "SELECT " + cFuncNull + "(SUM(AF2_QUANT),0) QUANT FROM " + RetSqlName("AF2")
cQuery	+= " WHERE AF2_FILIAL = '" + xFilial("AF2") + "' AND AF2_ORCAME = '" + cOrcam + "' "
cQuery	+= " AND AF2_EDTPAI = '" + cEdt + "' AND AF2_STATUS = '1' "   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRemove deletadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If TcSrvType() != "AS/400"
	cQuery	+= " AND D_E_L_E_T_ = '' "
Else
	cQuery	+= " AND @DELETED@ = '' "
EndIf

If Select("TMP2") > 0
	TMP2->(DbCloseArea())
EndIf

cQuery := ChangeQuery( cQuery )
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMP2",.T.,.T.)
DbGoTop()

nTotal	+=	TMP2->QUANT

TMP2->(DbCloseArea())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine nome da area temporariaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cAliasTrb	:= "TMPX"+AllTrim(Str(nNivel))

If Select(cAliasTrb) > 0
	(cAliasTrb)->(DbCloseArea())
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSoma tambem as EDTs filhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery	:= "SELECT AF5_ORCAME,AF5_EDT"
cQuery	+= " FROM " + RetSqlName("AF5")
cQuery	+= " WHERE AF5_FILIAL = '"+xFilial("AF5")+"' AND AF5_ORCAME = '" + cOrcam + "' " 
cQuery	+= " AND AF5_EDTPAI = '" + cEdt + "' AND D_E_L_E_T_ = '' " 

cQuery := ChangeQuery( cQuery )

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb ,.T.,.T.)
DbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAnalisa recursivamente as EDTs filhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !(cAliasTrb)->(Eof())
	Ft530SumHr((cAliasTrb)->AF5_ORCAME,(cAliasTrb)->AF5_EDT,nNivel+1,@nTotal)
	(cAliasTrb)->(DbSkip())
End

(cAliasTrb)->(DbCloseArea())

RestArea(aAreaAF5)
RestArea(aArea)

Return nTotal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530SelMdบAutor  ณVendas Clientes     บ Data ณ  14/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de selecao de modelos, permitindo selecao multipla de  บฑฑ
ฑฑบ          ณmodelos                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530SelMd(oTree,aTree,nOpcX)

Local lRet	:= Ft530GrPrA()
Local oDlg
Local oPesq
Local cPesq	:= ""
Local aLBox := {}
Local oLBox	:= Nil  
Local oOk	:= LoadBitmap( GetResources(), "LBOK" )
Local oNo	:= LoadBitmap( GetResources(), "LBNO" )
Local oBtnB	:= Nil
Local oBtnP	:= Nil
Local lFiltro := .F. //Se o filtro foi utilizado e nao encontrou modelos relacionados ao cliente ou prospect.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a validacao dos produtos adicionais interrompeu a rotina,ณ
//ณaborta                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lRet
	Return .F.
EndIf

cPesq := Space(TamSx3("AF1_DESCRI")[1])

Ft530AbreMd(@aLBox,@lFiltro)

If Len(aLBox) > 0

	DEFINE MSDIALOG oDlg TITLE STR0063 FROM 178,181 TO 600,915 PIXEL //"Sele็ใo de modelos"
	
		// Cria as Groups do Sistema
		@ 002,003 TO 160,315 LABEL STR0064 PIXEL OF oDlg //"Selecione o(s) modelo(s) desejados para inclusใo:"
		@ 165,003 TO 200,315 LABEL STR0065 PIXEL OF oDlg //"Pesquisa pelo nome:"
	
		@ 012,008 ListBox oLBox Fields HEADER "",STR0066,STR0047; //"Codigo"###"Codigo"
			Size 300,140 Of oDlg Pixel ON DblClick(aLbox[oLbox:nAt,1] := !aLbox[oLbox:nAt,1])
			
		oLBox:SetArray(aLBox)
	
		oLBox:bLine := {||{	Iif(aLBox[oLBox:nAt,1],oOk,oNo),;
						 		aLBox[oLBox:nAT,02],;
								aLBox[oLBox:nAT,03]}}   
	
		@ 178,008 MsGet oPesq Var cPesq Size 200,009 COLOR CLR_BLACK PIXEL OF oDlg Valid Ft530SkLbx(aLBox,@oLBox,cPesq)
	
		DEFINE SBUTTON FROM 005,330 TYPE 1 ENABLE OF oDlg Action (If(Ft530ImpMd(@oTree,@aTree,nOpcX,@aLBox),oDlg:End(),.F.))
		DEFINE SBUTTON FROM 022,330 TYPE 2 ENABLE OF oDlg Action oDlg:End() 
	
		@ 178,215 Button oBtnB Prompt STR0031 Size 40,10 Pixel Action Ft530SkLbx(aLBox,@oLBox,cPesq) Message STR0067 Of oDlg	 //"Pesquisar"###"Pesquisa o texto digitado"
		@ 178,260 Button oBtnB Prompt STR0068 Size 40,10 Pixel Action Ft530SkLbx(aLBox,@oLBox,cPesq,@oLBox:nAt) Message STR0067 Of oDlg //"Pr๓ximo"###"Pesquisa o texto digitado"
	
	
	ACTIVATE MSDIALOG oDlg CENTERED 
	
Else
	If lFiltro
		MsgStop(STR0087)//Nใo hแ modelos relacionados aos segmentos.
	Else
		MsgStop(STR0069)//"Nใo hแ modelos cadastrados para importa็ใo"
	EndIf
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530SkLbxบAutor  ณVendas Clientes     บ Data ณ  14/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza um elemento no array do listbox e posiciona o obje-บฑฑ
ฑฑบ          ณto                                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530SkLbx(aLBox,oLBox,cPesq,nStart)

Local nPos		:= 0  

If nStart <> Nil
	nStart++
EndIf

cPesq := AllTrim(Upper(cPesq))

If (nPos := aScan(aLBox,{|x|cPesq $ Upper(AllTrim(x[3]))},nStart) )  > 0
	oLBox:nAt := nPos
	oLBox:Refresh()
EndIf

If nPos == 0 .AND. nStart <> Nil
	nStart--
	oLBox:nAt := nStart
	oLBox:Refresh()
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530AbreMdบAutor ณMicrosiga           บ Data ณ  04/17/08   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณListagem dos modelos para importacao                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530AbreMd(aLista,lFiltro)

Local aArea		:= GetArea()
Local aAreaAF1	:= AF1->(GetArea())
Local cFilAF1	:= xFilial("AF1")
Local cAlias	:= ""
Local lFt530Qry	:= ExistBlock("Ft530Qry")
Local cRetPE	:= ""
Local aSegment  :={}  		// Array com os segmentos de negocios
Local nX        := 0  		// Contador temporario
Local cEntidade	:= ""       // Entidade Cliente ou Prospect
Local cCodEnt	:= ""		// Codigo da Entidade
Local cCodLoj	:= ""      	// Loja da Entidade

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os registros mostrados como modelosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF TOP

	Local cQuery	:= "" 	
	
	cAlias 	:= "AF1T"
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	cQuery	:= "SELECT AF1_FILIAL,AF1_ORCAME, AF1_DESCRI, AF1_TIPO"
	cQuery	+= " FROM " + RetSqlName("AF1")
	cQuery	+= " WHERE AF1_TIPO = '1' "
	cQuery	+= " AND AF1_FILIAL = '" + cFilAF1 + "' "
	cQuery	+= " AND D_E_L_E_T_ = '' " 
	
	If lFt530Qry 
		cRetPE := ExecBlock("FT530QRY",.F.,.F.)
		If ValType(cRetPE) == "C"
			cQuery += cRetPE
		EndIf
	EndIf
	
	cQuery	+= " ORDER BY AF1_DESCRI "
	
	cQuery := ChangeQuery( cQuery )
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias,.T.,.T.)
	         
	DbSelectArea(cAlias)
	DbGoTop()
	

#ELSE

	Local cArqTmp	:= CriaTrab( Nil, .F. )
	           
	cAlias 	:= "AF1"
	
	DbSelectArea(cAlias)
	IndRegua(cAlias,cArqTmp,"AF1_FILIAL+AF1_TIPO+AF1_DESCRI")
	DbSeek(cFilAF1+"1")
	
#ENDIF
             
If (Type("M->ADY_ENTIDA") == "C" ) 
	cEntidade := M->ADY_ENTIDA
	cCodEnt	  := M->ADY_CODIGO
	cCodLoj	  := M->ADY_LOJA
Else
	cEntidade := M->AAT_ENTIDA
	cCodEnt	  := M->AAT_CODENT
	cCodLoj	  := M->AAT_LOJENT
EndIf



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Filtro na importacao do modelo.     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If cEntidade == '1'
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Entidade - Cliente   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+cCodEnt+cCodLoj)
		
		
		If !Empty(SA1->A1_SATIV1)
			aAdd(aSegment,SA1->A1_SATIV1)
		EndIf
		If !Empty(SA1->A1_SATIV2)
			aAdd(aSegment,SA1->A1_SATIV2)
		EndIf
		If !Empty(SA1->A1_SATIV3)
			aAdd(aSegment,SA1->A1_SATIV3)
		EndIf
		If !Empty(SA1->A1_SATIV4)
			aAdd(aSegment,SA1->A1_SATIV4)
		EndIf
		If !Empty(SA1->A1_SATIV5)
			aAdd(aSegment,SA1->A1_SATIV5)
		EndIf
		If !Empty(SA1->A1_SATIV6)
			aAdd(aSegment,SA1->A1_SATIV6)
		EndIf
		If !Empty(SA1->A1_SATIV7)
			aAdd(aSegment,SA1->A1_SATIV7)
		EndIf
		If !Empty(SA1->A1_SATIV8)
			aAdd(aSegment,SA1->A1_SATIV8)
		EndIf
	EndIf
	DbCloseArea()
Else
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Entidade - Prospect  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("SUS")
	DbSetOrder(1)
	If DbSeek(xFilial("SUS")+cCodEnt+cCodLoj)
		
		If !Empty(SUS->US_SATIV)
			aAdd(aSegment,SUS->US_SATIV)
		EndIf
		If !Empty(SUS->US_SATIV2)
			aAdd(aSegment,SUS->US_SATIV2)
		EndIf
		If !Empty(SUS->US_SATIV3)
			aAdd(aSegment,SUS->US_SATIV3)
		EndIf
		If !Empty(SUS->US_SATIV4)
			aAdd(aSegment,SUS->US_SATIV4)
		EndIf
		If !Empty(SUS->US_SATIV5)
			aAdd(aSegment,SUS->US_SATIV5)
		EndIf
		If !Empty(SUS->US_SATIV6)
			aAdd(aSegment,SUS->US_SATIV6)
		EndIf
		If !Empty(SUS->US_SATIV7)
			aAdd(aSegment,SUS->US_SATIV7)
		EndIf
		If !Empty(SUS->US_SATIV8)
			aAdd(aSegment,SUS->US_SATIV8)
		EndIf
	EndIf
	DbCloseArea()
EndIf


If Len(aSegment) > 0
	If MSGYESNO(STR0086,STR0079) // Deseja filtrar os segmentos de negocios?
		DbSelectArea("AG0")
		DbSetOrder(2)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta Array filtradoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While !(cAlias)->(Eof()) .AND. (cAlias)->AF1_FILIAL == cFilAF1 .AND. (cAlias)->AF1_TIPO == "1"
			For nX := 1 To Len(aSegment)
				If AG0->(DbSeek(xFilial("AG0")+aSegment[nX] + (cAlias)->AF1_ORCAME ))
					Aadd(aLista,{.F.,AllTrim((cAlias)->AF1_ORCAME),AllTrim(Capital(NoAcento((cAlias)->AF1_DESCRI)))})
					Exit
				EndIf
			Next nX
			(cAlias)->(DbSkip())
		End
		
		If Len(aLista) == 0
			lFiltro := .T.
		EndIf
		
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta Arrayณ
		//ภฤฤฤฤฤฤฤฤฤฤฤู
		While !(cAlias)->(Eof()) .AND. (cAlias)->AF1_FILIAL == cFilAF1 .AND. (cAlias)->AF1_TIPO == "1"
			Aadd(aLista,{.F.,AllTrim((cAlias)->AF1_ORCAME),AllTrim(Capital(NoAcento((cAlias)->AF1_DESCRI)))})
			(cAlias)->(DbSkip())
		End
	EndIf
Else
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta Arrayณ
	//ภฤฤฤฤฤฤฤฤฤฤฤู
	While !(cAlias)->(Eof()) .AND. (cAlias)->AF1_FILIAL == cFilAF1 .AND. (cAlias)->AF1_TIPO == "1"
		Aadd(aLista,{.F.,AllTrim((cAlias)->AF1_ORCAME),AllTrim(Capital(NoAcento((cAlias)->AF1_DESCRI)))})
		(cAlias)->(DbSkip())
	End
	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDesfaz indice temporarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF TOP
	(cAlias)->(DbCloseArea())
#ELSE
	DbSelectArea(cAlias)
	RetIndex(cAlias)
	cArqTmp += OrdBagExt()
	FErase( cArqTmp )
#ENDIF

RestArea(aAreaAF1)
RestArea(aArea)

Return Nil	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530VlTarบAutor  ณVendas Clientes     บ Data ณ  25/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se a tarefa a ser incluida ja existe no projeto, tra-บฑฑ
ฑฑบ          ณtando o seu status.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530VlTar(aValores,cOrcamento)

Local aAreaAF2	:= AF2->(GetArea())
Local nPComp	:= aScan(aValores,{|x| AllTrim(x[1]) == "AF2_COMPOS" })
Local nPStat	:= aScan(aValores,{|x| AllTrim(x[1]) == "AF2_STATUS" })

DbSelectArea("AF2")
DbSetOrder(3)//AF2_FILIAL+AF2_ORCAME+AF2_COMPOS

If 	((nPComp) > 0 .AND. (nPStat) > 0) .AND. !Empty(aValores[nPComp][2]) .AND.;
	DbSeek(xFilial("AF2")+cOrcamento+aValores[nPComp][2])
	
	aValores[nPStat][2] := "3"
	
EndIf

RestArea(aAreaAF2)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcurar  บAutor  ณVendas Clientes     บ Data ณ  10/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Procurar(oTree, cSearchText, cArquivo)

Local nPos		:= 0
Local cCargo	:= ""

If oTree <> Nil .AND. PMSFindDlg(@cSearchText)
	
	cSearchText := AllTrim(Upper(cSearchText))
	nPos		:= aScan(oTree:aNodes,{|x| cSearchText $ AllTrim(Upper(x[4])) })
	
	If nPos > 0
		cCargo	:= oTree:GetCargo(oTree:aNodes[nPos][2])
		oTree:TreeSeek(cCargo)
	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcurarP บAutor  ณVendas Clientes     บ Data ณ  10/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcurarP(oTree, cSearch, cArquivo)

Local nPos	:= 0
Local nStart:= 0

If oTree <> Nil 
	
	nStart		:= aScan(oTree:aNodes,{|x| cSearch $ AllTrim(Upper(x[4])) })
	nPos		:= aScan(oTree:aNodes,{|x| cSearch $ AllTrim(Upper(x[4])) }, nStart+1 )
	
	If nPos > 0
		cCargo	:= oTree:GetCargo(oTree:aNodes[nPos][2])
		oTree:TreeSeek(cCargo)
	EndIf  
	
EndIf  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530RpPr2บAutor  ณMicrosiga           บ Data ณ  07/25/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAciona a rotina de vinculo de perguntas, verificando antes  บฑฑ
ฑฑบ          ณqual elemento da Tree se relacionara a pergunta             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530RpPr2(oTree,nOpcx)

Local aArea		:= GetArea()
Local aAreaTmp	:= {}
Local cCargo	:= oTree:GetCargo()
Local cAlias	:= Left(cCargo,3)
Local nRecno	:= Val(Right(cCargo,12))
Local lFat530A	:= IsInCallStack("FATA530A")

SaveInter()
aAreaTmp	:= (cAlias)->(GetArea())

If lFat530A
	
	If cAlias == "AF1" .OR. Val(oTree:CurrentNodeId) == 1	//Raiz
	
		Ft530RlPer(nOpcx,"2",M->AF1_ORCAME)
		
	
	ElseIf cAlias == "AF2" //Tarefa
	
		DbSelectArea(cAlias)
		DbGoTo(nRecno)
	
		Ft530RlPer(nOpcx,"2",M->AF1_ORCAME,AF2->AF2_TAREFA)
	
	Else
		
		MsgInfo(STR0070+STR0071,STR0054)//"As perguntas devem ser associadas somente เ raiz do projeto ou เs tarefas. "###"EDT's nใo cont้m perguntas."###Aten็ใo
		
	EndIf 
	
Else 
	
	If Ft530RlPer(2, "3", M->AF1_ORCAME, Nil, .T.)

		Ft530GrRsp(M->AF1_ORCAME)

	EndIf
	
EndIf

_aAdic := {}

RestArea(aAreaTmp)
RestArea(aArea)
RestInter()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530GrRspบAutor  ณVendas CRM          บ Data ณ  29/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava as respostas das perguntas associadas ao projeto      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530GrRsp(cProjeto)

Local aArea		:= GetArea()
Local aAreaADX	:= ADX->(GetArea())
Local aAreaAF3	:= AF3->(GetArea())
Local cFilAG6	:= xFilial("AG6")
Local cFilADX	:= xFilial("ADX") 
Local cFilAF3	:= xFilial("AF3") 
Local nDecs		:= TamSx3("ADX_QUANT")[2]
Local nDecsAF3	:= TamSX3("AF3_QUANT")[2] 
Local aFatores	:= Ft530Fator(cProjeto)
Local nX		:= 0
Local nPos		:= 0
Local nValTot	:= 0 
Local nQtdTot	:= 0
Local nItens	:= 0
Local nPesoPrg	:= 0 
Local nPAcProd	:= 0
Local nPAcQtd	:= 0 
Local nPPerg	:= 0
Local nPQuant	:= 0
Local nQuant	:= 0
Local nPosRecno	:= 0
Local aHeadPro	:= {}
Local aColPro	:= {}
Local aColNew	:= {}
Local aDummy	:= {}
Local aItensADX	:= {}
Local cAliasSql	:= "TMP3"
Local cItem		:= Ft531MaxIt(cProjeto)
Local lAtuProd	:= .F.
Local lNewRec	:= .T.
Local lSoma		:= .F.
Local cProOrig := ""
Local lExecSk := .F.

DbSelectArea("ADX")
DbSetOrder(1) //ADX_FILIAL+ADX_ORCAME+ADX_TAREFA+ADX_ITEM

DbSelectArea("AF3")
DbSetOrder(1) //AF3_FILIAL+AF3_ORCAME+AF3_TAREFA+AF3_ITEM

DbSelectArea("AG6")
DbSetOrder(3) //"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_PROORI+AG6_LOCAL+AG6_CODPER"
DbSeek(cFilAG6+"3"+cProjeto)

While	!AG6->(Eof()) .And.;
		 AG6->AG6_FILIAL == cFilAG6 .And.;
		  AG6->AG6_TIPO == "3" .And.;
		   AG6->AG6_CODPRO == cProjeto
	cProOrig := AG6->AG6_PROORI
	While	!AG6->(Eof()) .And.;
			 AG6->AG6_CODPRO == cProjeto .And.;
			  AG6->AG6_PROORI == cProOrig
		
		If Empty(AG6->AG6_LOCAL) .And. !Empty(AG6->AG6_RESP)
			
			//Soma valor da resposta
			nValRsp	:= Ft530ExFor(AG6->AG6_CODPER,AG6->AG6_RESP,cProjeto,,,cProOrig)			
			
			lAtuProd	:= .T.
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณInclui produtos adicionaisณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//Carrega os totais para o projeto (sem produtos adicionais)
			Ft530Prod(@aHeadPro,@aColPro,cProjeto,.F.)
			nPAcProd	:= aScan(aHeadPro,{|x|AllTrim(x[2]) == "AF3_PRODUT"})
			nPAcQtd		:= aScan(aHeadPro,{|x|AllTrim(x[2]) == "AF3_QUANT" })

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAntes de incluir o registro de adicional verifica se existe umณ
			//ณregistro para cada produto na aba de produtos adicionais      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nX := 1 to Len(aColPro)
				
				//Verifica se ha produtos adicionais cadastrados
				cQuery	:= "SELECT R_E_C_N_O_ AS RECNUM FROM " + RetSqlName("AF3")
				cQuery	+= " WHERE AF3_FILIAL = '" + cFilAF3 + "' AND AF3_ORCAME = '" + cProjeto + "' "
				cQuery	+= " AND AF3_PRODUT = '" + aColPro[nX][nPAcProd] + "' AND AF3_TAREFA = '' "
				cQuery	+= " AND D_E_L_E_T_ = '' "
			
				cQuery	:= ChangeQuery(cQuery)
				
				If Select(cAliasSql) > 0
					(cAliasSql)->(DbCloseArea())
				EndIf
				
				DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasSql,.T.,.T.)
				DbGoTop()
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe for um registro ja gravado, armazena o recnoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If !(cAliasSql)->(Eof())
					lNewRec	:= .F.
					nRecAF3 := (cAliasSql)->RECNUM
				Else
					lNewRec := .T.
				EndIf
				
				(cAliasSql)->(DbCloseArea())
				
				DbSelectArea("AF3")
				
				If !lNewRec
					DbGoTo(nRecAF3)
				EndIf   
						
				//Tratamento do item
				If lNewRec
					cItem := Soma1(cItem)
				EndIf
				
				//Verifica qual o fator do produto
				nPos := aScan(aFatores,{|x|AllTrim(x[1])==AllTrim(aColPro[nX][nPAcProd])})
				If nPos > 0
					nFator	:= aFatores[nPos][2]
				Else
					nFator	:= 1
				EndIf
				
				RecLock("AF3",lNewRec)
				AF3->AF3_FILIAL	:= cFilAF3
				AF3->AF3_ITEM	:= If(lNewRec,cItem,AF3->AF3_ITEM)
				AF3->AF3_ORCAME	:= cProjeto
				AF3->AF3_TAREFA	:= ""
				AF3->AF3_PRODUT	:= aColPro[nX][nPAcProd]
				AF3->AF3_QUANT	:= (nValRsp*nFator) + Ft530RetAd("T",aColPro[nX][nPAcProd]) + IIF(lNewRec,0,Ft530RetAd("P",aColPro[nX][nPAcProd]))
				AF3->AF3_MOEDA	:= 1
				MsUnLock()
				
				//Adiciona o valor adicional da pergunta ao array de controle 
				Ft530SomAd("P",aColPro[nX][nPAcProd],(nValRsp*nFator))
			        
			Next nX
			
		ElseIf !Empty(AG6->AG6_LOCAL) .And. !Empty(AG6->AG6_RESP)
			
			nValRsp	:= Ft530ExFor(AG6->AG6_CODPER,AG6->AG6_RESP,cProjeto,AG6->AG6_LOCAL,@lSoma)
				
			//Altera os itens de complexidade			
			If ADX->(DbSeek(cFilADX+cProjeto+AG6->AG6_LOCAL)) //ADX_FILIAL+ADX_ORCAME+ADX_TAREFA+ADX_ITEM
				
				aItensADX 	:= {}
				nQtdTot		:= 0
				
				While !ADX->(Eof()) 				.AND.;
					ADX->ADX_FILIAL == cFilADX 		.AND.;
					ADX->ADX_ORCAME	== cProjeto 	.AND.;
					ADX->ADX_TAREFA	== AG6->AG6_LOCAL
					
					AAdd(aItensADX,{ADX->(Recno()),ADX->ADX_QTDORI})
					nQtdTot += ADX->ADX_QTDORI
					
					ADX->(DbSkip())
					
				End
				
				nItens	:= Len(aItensADX)
				nValTot	:= 0
				
				For nX := 1 to nItens 
				
					ADX->(DbGoTo(aItensADX[nX][1]))

					nPesoPrg	:= Round(nValRsp * (aItensADX[nX][2]/nQtdTot),nDecs)
					nValTot		+= nPesoPrg
					
					//Soma diferencas de decimais
					If nX == nItens
						nPesoPrg += (nValRsp - nValTot)
					EndIf
					
					RecLock("ADX",.F.)
					ADX->ADX_VALPER	:= nPesoPrg
					If lSoma
						ADX->ADX_QUANT	:= ADX->ADX_QTDORI  + ADX->ADX_VALPER
					Else
						ADX->ADX_QUANT	:= ADX->ADX_VALPER
					EndIf
					MsUnLock()  
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAtualiza o item alterado no aColsณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If oGd[3] <> Nil
						nPosRecno := aScan(oGd[3]:aHeader,{|x|AllTrim(x[2])=="ADX_REC_WT"	})
						nPQuant	  := aScan(oGd[3]:aHeader,{|x|AllTrim(x[2])=="ADX_QUANT"	})
						nPPerg	  := aScan(oGd[3]:aHeader,{|x|AllTrim(x[2])=="ADX_VALPER"	})
						nPos	  := aScan(oGd[3]:aCols,{|x| x[nPosRecno] == aItensADX[nX][1]})
						If nPos > 0
							oGd[3]:aCols[nPos][nPPerg]  := ADX->ADX_VALPER
							oGd[3]:aCols[nPos][nPQuant] := ADX->ADX_QUANT
						EndIf						
					EndIf 
					
				Next nX
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza registros dos produtosณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				AF3->(DbSeek(cFilAF3+cProjeto+AG6->AG6_LOCAL))
				                                               
				While !AF3->(Eof()) 				.AND.;
					AF3->AF3_FILIAL == cFilAF3 		.AND.;
					AF3->AF3_ORCAME	== cProjeto 	.AND.;
					AF3->AF3_TAREFA	== AG6->AG6_LOCAL

					nQuant	:= Ft531Qtd(AF3->AF3_ORCAME,AF3->AF3_TAREFA)
					
					RecLock("AF3",.F.)
					AF3->AF3_QUANT	:= Round(nQuant * AF3->AF3_FATOR,nDecsAF3)
					MsUnLock()					
							
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAtualiza o item alterado no aColsณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If oGd[1] <> Nil
						nPosRecno := aScan(oGd[1]:aHeader,{|x|AllTrim(x[2])=="AF3_REC_WT"	})
						nPQuant	  := aScan(oGd[1]:aHeader,{|x|AllTrim(x[2])=="AF3_QUANT"	})
						nPos	  := aScan(oGd[1]:aCols,{|x| x[nPosRecno] == AF3->(Recno()) })
						If nPos > 0
							oGd[1]:aCols[nPos][nPQuant] := ADX->ADX_QUANT						
						EndIf
					EndIf 
					AF3->(DbSkip())
					
				End

				If (oGd[1]<> Nil) .AND. (oGd[3] <> Nil)
					oGd[1]:Refresh()
					oGd[3]:Refresh()
			   		Ft531Soma()
			 	EndIf
				
			EndIf

		EndIf
		
		AG6->(DbSkip())
		lExecSk := .T.
	EndDo

	If lExecSk // Se ja executou dbSkip
		lExecSk := .F.
	Else
		AG6->(DbSkip())
	EndIf
End

If lAtuProd   

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza a relacao de produtos adicionaisณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aColNew	:= {}
	FillGetDados(4,"AF3",1,xFilial("AF3")+cProjeto,{||AF3->AF3_FILIAL+AF3->AF3_ORCAME},;
		{||Empty(AF3->AF3_TAREFA)},{"AF3_FATOR","AF3_COMPOS","AF3_CALCTR","AF3_TURNO"};
		,,,,,,aDummy,@aColNew)
                  
	aObj[3][6]:SetArray(aColNew,.T.)
	aObj[3][6]:Refresh()	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o total de produtosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aColNew	:= {}
	aDummy 	:= {}
	Ft530Prod(@aDummy,@aColNew)
	aObj[3][5]:SetArray(aColNew,.T.)
	aObj[3][5]:Refresh()
	
EndIf

RestArea(aAreaAF3)
RestArea(aAreaADX)
RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530Pag  บAutor  ณVendas CRM          บ Data ณ  18/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPaginacao de registros no RecordSet da tela de consulta     บฑฑ
ฑฑบ          ณcustomizada.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530Pag(oLstBx,cAlias,aCampos,nLimite,cAliasOri)

Local aLinha	:= {}
Local nX		:= 0
Local nRegs		:= 0 
Local aDados	:= {}  
Local cChaveInd	:= ""
Local cSep		:= "" 
Local cChave	:= ""

(cAliasOri)->(DbSetOrder(1))

For nX := 1 to (cAlias)->(FCount())
	If Type((cAlias)->(FieldName(nX))) == "C"
		cChaveInd	+= cSep + (cAlias)->(FieldName(nX))
		cSep	:= "+"
	EndIf
Next nX

While !(cAlias)->(Eof()) .AND. nRegs <= nLimite
	
	aLinha := {}
	cChave	:= (cAlias)->&(cChaveInd)

	(cAliasOri)->(DbSeek(xFilial(cAliasOri)+cChave))

	For nX := 1 to Len(aCampos)
		AAdd(aLinha,(cAliasOri)->&(aCampos[nX]))
	Next nX
	AAdd(aLinha,(cAliasOri)->(Recno()))
	
	If oLstBx <> Nil
		AAdd(oLstBx:aArray,aClone(aLinha))
	Else
		Aadd(aDados,aClone(aLinha))
	EndIf

	nRegs++ 
	
	(cAlias)->(DbSkip())
	
End

If oLstBx <> Nil
	Return aClone(oLstBx:aArray)
Else             
	Return aDados
EndIf

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530VisuaบAutor  ณMicrosiga           บ Data ณ  09/23/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ft530Visua(oLstBx,cAlias)
          
Local aArea	:= GetArea()
Local nReg	:= aTail(oLstBx:aArray[oLstBx:nAt])
                     
SaveInter()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um aRotina basico para evitar quaisquer problemasณ
//ณcom a rotina diferente deste padrao                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRotina := {{STR0031,"AxPesqui",0,1} ,;	//"Pesquisar"
			{STR0010,"AxVisual",0,2}}		//"Visualizar"
   
DbSelectArea(cAlias)
DbGoTo(nReg)

AxVisual(cAlias,nReg,2)

RestInter()

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530SomAdบAutor  ณVendas CRM          บ Data ณ  02/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSoma detalhes de produtos adicionais ao array de controle   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Define a origem (P-Pergunta,T-Traslado)             บฑฑ
ฑฑบ          ณExpC2 - Codigo do produto                                   บฑฑ
ฑฑบ          ณExpN3 - Valor a adicionar                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530SomAd(cOrigem,cProd,nValor)

Local nPos	:= 0

nPos := aScan(_aAdic,{|x|x[1] == cOrigem .AND. x[2] == cProd})

If nPos == 0
	AAdd(_aAdic,{cOrigem,cProd,nValor})
Else 
	_aAdic[nPos][3] := nValor
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFt530RetAdบAutor  ณVendas CRM          บ Data ณ  02/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna total de um item, para pergunta ou traslado         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Define a origem (P-Pergunta,T-Traslado)             บฑฑ
ฑฑบ          ณExpC2 - Codigo do produto                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ft530RetAd(cOrigem,cProd)

Local nPos	:= 0
Local nValor:= 0

nPos := aScan(_aAdic,{|x|x[1] == cOrigem .AND. x[2] == cProd})

If nPos > 0
	nValor	:= _aAdic[nPos][3]
EndIf

Return nValor


 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtA530T3  บAutor  ณVendas CRM          บ Data ณ  16/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSegmentos de Negocios                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FtA530T3(cModelo)

Local oGetT             		 //Objeto Get superior
Local cGetT		:= Space(60)    //Texto da procura
Local oSayT1	                //Objeto com say procura
Local oGroupT           		//Objeto GroupBox superior
Local oGroupC            		//Objeto GroupBox central
Local oSBtnT         	  		//Objeto button superior procurar
Local oSBtnT2                   //Objeto button superior localizar
Local oSBtnB1          			//Objeto button inferior gravar
Local oSBtnB2                   //Objeto button inferior fechar
Local oPanelT           		//Painel superior que contem objetos GroupBox e TWBrowse
Local oTFontT                   //Objeto fonte Arial
Local oTFontT1                  //Objeto fonte Verdana
Local uPar4 	:= .F.          //Compatibilidade do objeto TFont
Local lBold		:= .T.          //Estilo negrito
Local oPanelC           		//Painel central que contem o objeto button
Local oPanelB          			//Painel inferior que contem o objeto button
Local oBrowse    		    	//Objeto oBrowse com conteudo
Static oDlg                     //Objeto oDlg tela principal

DEFINE MSDIALOG oDlg TITLE STR0079 FROM 000, 000  TO 450, 402 PIXEL


oPanelT := TPanel():New(00,00,/*cText*/,oDlg,/*oFont*/,/*lCentered*/,;
/*uParam7*/,/*nClrText*/,/*nClrBack*/,;
205,025,/*lLowered*/,/*lRaised*/)

oPanelC := TPanel():New(00,00,/*cText*/,oDlg,/*oFont*/,/*lCentered*/,;
/*uParam7*/,/*nClrText*/,/*nClrBack*/,;
205,200,/*lLowered*/,/*lRaised*/)

oPanelB := TPanel():New(400,00,/*cText*/,oDlg,/*oFont*/,/*lCentered*/,;
/*uParam7*/,/*nClrText*/,/*nClrBack*/,;
205,015,/*lLowered*/,/*lRaised*/)

oTFontT := TFont():New('Arial',/*uPar2*/,14,uPar4,lBold)
oTFontT1 := TFont():New('Verdana',/*uPar2*/,13,.T.,.T.)

oPanelT:Align := CONTROL_ALIGN_TOP
oPanelC:Align := CONTROL_ALIGN_ALLCLIENT
oPanelB:Align := CONTROL_ALIGN_BOTTOM

oBrowse := FtAT3Brw(oPanelC,cModelo)

@ 001,001 GROUP oGroupT TO 023, 200 PROMPT STR0080 OF oPanelT  PIXEL
@ 010,005 SAY oSayT1 PROMPT STR0081 SIZE 025, 007 OF oPanelT FONT oTFontT PIXEL
@ 009,032 MSGET oGetT VAR cGetT SIZE 93, 008 OF oPanelT PIXEL
@ 009,131 BUTTON oBtnT1 PROMPT STR0082 SIZE 030, 010 OF oPanelT FONT oTFontT1 PIXEL ACTION  If(FtALocSeg(oBrowse,cGetT, .T. ),oGetT:SetColor(CLR_BLACK,CLR_WHITE),oGetT:SetColor(CLR_WHITE,CLR_HRED))
@ 009,167 BUTTON oBtnT2 PROMPT STR0083 SIZE 030, 010 OF oPanelT FONT oTFontT1 PIXEL ACTION 	If(FtALocSeg(oBrowse,cGetT, .F. ),oGetT:SetColor(CLR_BLACK,CLR_WHITE),oGetT:SetColor(CLR_WHITE,CLR_HRED))
@ 002,002 GROUP oGroupC TO 185, 200 PROMPT STR0084 OF oPanelC PIXEL

DEFINE SBUTTON oSBtnB1 FROM 002, 139 TYPE 01 OF oPanelB ENABLE ACTION(If(FtAGrvAG0(cModelo,oBrowse:aArray),oDlg:End(),Nil))
DEFINE SBUTTON oSBtnB2 FROM 002, 171 TYPE 02 OF oPanelB ENABLE ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtAT3Brw  บAutor  ณVendas CRM          บ Data ณ  16/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBrowse para marcacao dos Segmentos de Negocios.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFtA530T3                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FtAT3Brw(oPanelC,cModelo)

Local oBrowse   							//Objeto Browse
Local aBrowse  		:= FtAMntT3(cModelo) //Retorna um array com todos os segmentos de negocios e quais deles pertence ao modelo.
Local oOk 	   		:= LoadBitmap( GetResources(), "LBOK")   //Desenho do Checked
Local oNo 	   		:= LoadBitmap( GetResources(), "LBNO")   //Desenho do Not Checked
Local nRow 			:= 10	   		   		//coordenada vertical.
Local nCol      	:= 05 	   		   		//coordenada horizontal.
Local nWidth    	:= 192 	   				//largura em pixels do objeto.
Local nHeight   	:= 170 		  	    	 //altura em pixels do objeto.
Local aHeaders  	:={'',STR0084}  //tํtulo dos campos no cabe็alho.
Local aColSizes 	:={1,30}           // largura das colunas.
Local bLDblClick 	:= {||}				//bloco de c๓digo que serแ executado quando clicar duas vezes no objeto.
Local uParam20 		:= .F.    //Compatibilidade.
Local lPixel    	:=.T.    //considera as coordenadas passadas em pixels.
Local uParam24  	:=.F.    //Compatibilidade.

oBrowse := TWBrowse():New(nRow,nCol,nWidth,nHeight,/*bLine*/,aHeaders,aColSizes,;
oPanelC,/*cField*/,/*uValue1*/,/*uValue2*/,/*bChange*/,bLDblClick,;
/*bRClick*/,/*oFont*/,/*oCursor*/,/*nClrFore*/,/*nClrBack*/,/*cMsg*/,;
uParam20,/*cAlias*/,lPixel,/*bWhen*/,uParam24,/*bValid*/,/*lHScroll*/,/*lVScroll*/)

oBrowse:SetArray(aBrowse)
oBrowse:bLine := {||{If(aBrowse[oBrowse:nAt,01],oOK,oNO),;
aBrowse[oBrowse:nAt,03]}}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Troca a imagem no duplo click do mouse.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBrowse:bLDblClick := {|| aBrowse[oBrowse:nAt][1] := !aBrowse[oBrowse:nAt][1],;
oBrowse:DrawSelect()}

Return(oBrowse)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtAMntT3  บAutor  ณVendas CRM          บ Data ณ  16/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem do array que contem todos os segmentos de negocios บฑฑ
ฑฑบ          ณe quais deles pertencem ao modelo.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFtA530T3							                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FtAMntT3(cModelo)

Local aTblT3    := {} 		 			// Array que contem chave e segmento.
Local cTabela   := "T3"	    			// Tabela T3 Segmentos
Local cSegment  := " "     				// Segmento
Local bOrdem    := {|x,y| x[3]<y[3]}  // Bloco de codigo que ordena por ordem alfabetica crescente

DbSelectArea("SX5")
DbSetOrder(1)
If DbSeek(xFilial("SX5")+cTabela)
	
	While SX5->(!EOF()) .AND. SX5->X5_TABELA == cTabela
		
		#IFDEF SPANISH
			cSegment          	  := ALLTRIM(SX5->X5_DESCSPA)
		#ELSE
			#IFDEF ENGLISH
				cSegment          := ALLTRIM(SX5->X5_DESCENG)
			#ELSE
				cSegment          := ALLTRIM(SX5->X5_DESCRI)
			#ENDIF
		#ENDIF
		
		aAdd(aTblT3,{If(FtALocAG0(cModelo,SX5->X5_CHAVE),.T.,.F.),;
		ALLTRIM(SX5->X5_CHAVE),;
		cSegment})
		SX5->(DbSkip())
	End
EndIf

DbCloseArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ordenacao por ordem alfabetica crescente.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ASort (aTblT3,/*nInicio*/,/*nCont*/,bOrdem)

Return(aTblT3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtAGrvAG0 บAutor  ณVendas CRM          บ Data ณ  16/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava os segmentos de negocios selecionados pelo usuario.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFtA530T3							                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FtAGrvAG0(cModelo,aSegment)

Local nX := 0 		   //Contador
Local lSelect := .F.  //Variavel logica que indica se o item foi selecionado

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se existe pelo menos um ณ
//ณ segmento de negocio selecionado. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

AEval(aSegment,{|x|,If(x[1] == .T.,lSelect:=.T.,"")})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se ha segmento de negocio selecionadoณ
//ณ entra e faz a operacao de gravacao.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lSelect
	
	DbSelectArea("AG0")
	DbSetOrder(1)
	
	For nX := 1 To Len(aSegment)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se o segmento de negocio foi selecionado e nao foi ณ
		//ณ localizado na tabela AG0. Faz a gravacao.          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If aSegment[nX][1]
			If !FtALocAG0(cModelo,aSegment[nX][2])
				RecLock("AG0",.T.)
				AG0_FILIAL := xFilial("AG0")
				AG0_MODELO := cModelo
				AG0_TABELA := aSegment[nX][2]
				MsUnLock()
			EndIf
		Else
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Se nao verifica se o segmento desmarcado existe ณ
			//ณ na tabela AG0 para exclusao.                    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			If DbSeek(xFilial("AG0")+cModelo+aSegment[nX][2])
				RecLock("AG0",.F.)
				DbDelete()
				MsUnLock()
			EndIf
		EndIf
	Next nX
	
Else
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se nenhum segmento de negocio foi marcado, ณ
	//ณ exclui todos segmentos para este modelo.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("AG0")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AG0")+cModelo)
		While AG0->(!Eof()) .AND. AG0->AG0_FILIAL == xFilial("AG0") .AND. AG0->AG0_MODELO == cModelo
			RecLock("AG0",.F.)
			DbDelete()
			MsUnLock()
			AG0->(DbSkip())
		End
	EndIf
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtALocAG0 บAutor  ณVendas CRM          บ Data ณ  16/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza os segmentos de negocios do modelo na tabela AG0.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFtA530T3							                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FtALocAG0(cModelo,cSegment)

Local lAchou := .F.         //Variavel logica indica se localizou o segmento.

DbSelectArea("AG0")
DbSetOrder(1)

If DbSeek(xFilial("AG0")+cModelo+cSegment)
	lAchou := .T.
EndIf

Return(lAchou)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFtALocSeg บAutor  ณVendas CRM          บ Data ณ  21/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza os segmentos de negocios no objeto browse          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFtA530T3                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function FtALocSeg(oBrowse,cString,lInicio)

Static nStartLine		// Controle de pr๓xima procura
Static nStartCol		// Coluna inicial
Local nCount 	:= 0	// Contador temporแrio
Local nCount2	:= 0	// Contador temporแrio
Local lAchou	:= .F.	// Se encontrou a informa็ใo desejada

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa a variแvel da linha inicial de procura.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(nStartLine) <> "N"
	nStartLine := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa a variแvel da coluna inicial de procura.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(nStartCol) <> "N"
	nStartCol := 3
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe ้ para procurar desde o inํcio.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lInicio
	nStartLine	:= 1
	nStartCol	:= 3
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcura em todas as linhas e colunas pelo conte๚do solicitado.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nCount := nStartLine To Len(oBrowse:aArray)
	For nCount2 := nStartCol To Len(oBrowse:aArray[nCount])
		If ValType(oBrowse:aArray[nCount][nCount2]) == "C"
			If Upper(AllTrim(cString)) $ Upper(AllTrim(oBrowse:aArray[nCount][nCount2]))
				oBrowse:nAt := nCount
				oBrowse:Refresh()
				nStartLine	:= nCount
				nStartCol	:= nCount2 + 1
				lAchou := .T.
				Exit
			EndIf
		EndIf
	Next
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe jแ encontrou um resultado, saia.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAchou
		Exit
	Else
		nStartCol := 3
	EndIf
Next
Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX3 บAutor  ณVendas CRM          บ Data ณ  12/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA530                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX3()
Local aAreaSX3 	:= SX3->(GetArea())
Local cX3_USADO	:= CHR(132)+CHR(130)+CHR(128)+CHR(129)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(144)+CHR(128)+CHR(128)+CHR(128)+CHR(128) // Habilita o campo para ser visualizado/editado nos modulos SIGAFAT, SIGATMK, SIGATEC e SIGACRM

DbSelectArea("SX3")
DbSetOrder(2)

If MsSeek("ADX_TAREFA") .And. Empty(X3_GRPSXG)
	RecLock("SX3")
	Replace X3_GRPSXG With "014"
	MsUnlock()
Endif
If MsSeek("AG6_LOCAL") .And. Empty(X3_GRPSXG)
	RecLock("SX3")
	Replace X3_GRPSXG With "014"
	MsUnlock()
Endif

If dbSeek("AF5_QUANT") .And. X3_VISUAL != "V"
	RecLock("SX3")
	Replace X3_VISUAL With "V"
	MsUnlock()
EndIf

If dbSeek("AF3_FATOR")  .AND. SX3->X3_USADO <> cX3_USADO
	RecLock("SX3",.F.) 
	SX3->X3_USADO:= cX3_USADO
	MsUnlock()
EndIf
If dbSeek("AF3_CALCTR") .AND. SX3->X3_USADO <> cX3_USADO 
	RecLock("SX3",.F.)
	SX3->X3_USADO := cX3_USADO
	MsUnlock()
EndIf
If dbSeek("AF3_TURNO") .AND. SX3->X3_USADO <> cX3_USADO
	RecLock("SX3",.F.)
	SX3->X3_USADO := cX3_USADO
	MsUnlock()
EndIf

restArea(aAreaSX3)	
Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA530   บAutor  ณMicrosiga           บ Data ณ  07/15/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para setar os valores do listbox para pagina็ใo.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CfgPagLbx(oLstBx,cTabName,aCposLst,cAlias)

Local bNextReg	:= Nil

bNextReg			:= {|a,b,c,d,e|Ft530Pag(@a,b,c,d,e)}
oLstBx:bGoBottom	:= {||Eval(bNextReg,oLstBx,cTabName,aCposLst,NMAXPAGE),oLstBx:NAT := EVAL( oLstBx:BLOGICLEN ) }    
oLstBx:bSkip		:= {|NSKIP, NOLD, nMax|nMax:=EVAL( oLstBx:BLOGICLEN ),NOLD := oLstBx:NAT, oLstBx:NAT += NSKIP,;
						oLstBx:NAT := MIN( MAX( oLstBx:NAT, 1 ), nMax ),If(oLstBx:nAt==nMax,Eval(bNextReg,oLstBx,cTabName,aCposLst,NMAXPAGE,cAlias),.F.),;
						oLstBx:NAT - NOLD}
Return Nil
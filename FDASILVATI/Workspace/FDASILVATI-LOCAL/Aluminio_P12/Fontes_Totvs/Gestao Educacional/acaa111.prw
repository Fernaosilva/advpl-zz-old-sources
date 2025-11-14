#INCLUDE "acaa111.ch"
//#INCLUDE "acaa111.ch"
#Include "PROTHEUS.ch"
#Include "FILEIO.ch" 

Static cFileName 	:= Alltrim(Subs(cUsuario,7,15))+".vig" 
//Montagem das Legendas utilizadas durante prévia de manutenções
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao do aHeader utilizado nas GetDados da rotina de Matriz Curricular.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define COMPONENTE  1                                                                               
#define DISCIPLINA  2
#define ATIVIDADE   3     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os niveis por Componente no vetor aCurricular		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
#define _COM 1  //Componente
#define _PER 2  //Periodos Letivos
#define _DIS 3  //Disciplinas    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posiçoes do TWBROWSE de Periodo Letivo    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
#define _OK     1  //Seleção do Periodo Letivo
#define _PERLET 2  //Codigo do Periodo Letivo
#define _DPERLE 3  //Descrição  do Periodo Letivo
#define _HABILI 4  //Codigo da Habilidade
#define _DHABIL 5  //Descrição da Habilidade                                                                                               

//Static lOutCur 		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0

//Static lMvLiber     := GetNewPar("MV_ACLIBC",.F.) //Libera Curso para cadastro com Carga Horária inferior a total do Curso
//Static lAltGra      := GetNewPar("MV_ACALGR",.F.) //Libera ou não alterações relativas a Carga Horária na GRade do Curso Vigente
//Montagem das Legendas utilizadas durante prévia de manutenções
Static oGreen    	:= LoadBitmap( GetResources(), "BR_VERDE" )    //Em Aberto
Static oRed     	:= LoadBitmap( GetResources(), "BR_VERMELHO" ) //Encerrado
Static oBlue     	:= LoadBitmap( GetResources(), "BR_AZUL" )     //Sem Grade
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA111   ºAutor  ³Denis D. Almeida    º Data ³  20/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela para Manutenção e Visualização de Curso Vigente		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA111()

Local aDeptos	:= {}
Local aBrowse	:= {}
Local aCores  := 	{{	"JAH->JAH_STATUS == '1'", "BR_VERDE"		},;		// Em Andamento
					{	"JAH->JAH_STATUS == '2'", "BR_VERMELHO" 	},;		// Encerrado
					{	"JAH->JAH_STATUS == '3'", "BR_AZUL" 	}}          // Sem Grade
Local i
Local aStatus		:= {STR0001,STR0002} //"Ativo"###"Inativo"
Local oCodFil,oNomeFil,oDtIniFil,oDtFimFil
Local oBtnFil,oBtnVis,oBtnMan,oBtnAlt,oBtnSair,oBtnExc,oBtnDic,oBtnDup,oBtnAva  
Local oStatus1,oStatus2
Local nHeigth       := 0
Local lPeRet        := .F.
              
Private lExistJI1 	:= TCCanOpen(RetSqlName("JI1"))
Private Inclui		:= .F.
Private Altera		:= .F.
Private oDlgVig
Private oGrid
Private aOrder		:= {}
Private cCodFil		:= Space(TamSx3("JAH_CODIGO")[1])
Private cNomeFil	:= Space(TamSx3("JAH_DESC")[1]) 
Private dDtIniFil	:= CriaVar("JAR_DATA1" ,.F.)
Private dDtFimFil	:= CriaVar("JAR_DATA2" ,.F.)
Private lStatus1	:= .T.
Private lStatus2	:= .F.
Private aDados 		:= {}
Private aCampos		:= {}
Private aSizes		:= {}
Private aSX3		:= {}
Private cCadastro	:= STR0003  //"Atendimento / Curso Vigente"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aRotina para não existir conflitos no momento das chamadas ³
//³da rotina de Curso Vigente.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
Private aMemos 	  := 	{	{ "JAH_MEMO1", "JAH_ESCOPO" },;
							{ "JAH_MEMO2", "JAH_PREREQ" },;
							{ "JAH_MEMO3", "JAH_DECRET" }	}
Private aMemosDis  := 	{	{ "JAS_MEMO1", "JAS_CONTEU" },;
							{ "JAS_MEMO2", "JAS_BIBLIO" }	}   
							
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    := {}
Private aRotina 	:= 	MenuDef()

If lExistJI1
	aAdd( aRotina,{ STR0008, "AC110MatC" , 0, 4} )	//"Matriz Curricular" //"Matriz Curricular"
Else
	aAdd( aRotina,{ STR0009, "ACA110Dic",  0, 4} )	//"Disciplinas" //"Disciplinas"
	aAdd( aRotina, { STR0010, "ACA110Dup", 0, 3} )	//"Duplicar" //"Duplicar"
EndIf
aAdd( aRotina, { STR0011, "ACA110Ava", 0, 4} )	//"Avaliacoes" //"Avaliacoes"
aAdd( aRotina, { STR0012, "ACA110Leg", 0, 2} )	//"Legenda" //"Legenda"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia o Array para montagem de Legenda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aCampos, "" )
aAdd( aSX3, { STR0013, "", "S", "", "C" } ) //"Legend"

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

// Verifica quais campos exibir no browse
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JAH") )
while SX3->( !eof() .and. X3_ARQUIVO == "JAH" )
	if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S" .and. Alltrim(SX3->X3_CAMPO) $ "JAH_CURSO/JAH_DCURSO/JAH_VERSAO/JAH_CODIGO/JAH_DESC/JAH_TURNO/JAH_DTURNO/JAH_UNIDAD/JAH_DUNID/JAH_PRCSEL"
		aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
		aAdd( aSX3, { SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO } )
		aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )
	endif
	SX3->( dbSkip() )
end
// Le filtros e ordenacao do usuario
ReadIni()
// Gera query com os dados para exibicao
MsgRun(STR0014 ,STR0015 , { || LoadData() } ) //"Processando seleção de Cursos"###"Aguarde"

oDlgVig := MSDIALOG():Create()
oDlgVig:cName := "oDlgVig"
oDlgVig:cCaption := STR0003  //"Atendimento / Curso Vigente"
oDlgVig:nLeft := 0
oDlgVig:nTop := 0
oDlgVig:nWidth := aSize[5]
oDlgVig:nHeight := aSize[6]+40
oDlgVig:lShowHint := .F.
oDlgVig:lCentered := .T.
oDlgVig:bInit  := {|| SaveIni() }
oDlgVig:bValid := {|| SaveIni() }

oGrp1 := TGROUP():Create(oDlgVig)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0016  //"Filtros"
oGrp1:nLeft := 4
oGrp1:nTop := 4
oGrp1:nWidth := oDlgVig:nClientWidth - 10
oGrp1:nHeight := 110
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

TSay():New( 10/*<nRow>*/, 007/*<nCol>*/, {|| STR0017 }/*<{cText}>*/, oDlgVig/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )  //"Cod.Curso"
TSay():New( 10/*<nRow>*/, 075/*<nCol>*/, {|| STR0018 }/*<{cText}>*/, oDlgVig/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )  //"Descrição"
TSay():New( 10/*<nRow>*/, 218/*<nCol>*/, {|| STR0019}/*<{cText}>*/, oDlgVig/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )  //"Data Inicio"
TSay():New( 10/*<nRow>*/, 275/*<nCol>*/, {|| STR0020 }/*<{cText}>*/, oDlgVig/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )  //"Data Fim"

//Filtra por Codigo de Curso                                             
oRAFil := TGET():Create(oDlgVig)
oRAFil:cF3 := "JAH"
oRAFil:cName := "oCodFil"
oRAFil:nLeft := 14
oRAFil:nTop := 36
oRAFil:nWidth := 120
oRAFil:nHeight := 20
oRAFil:lShowHint := .F.
oRAFil:lReadOnly := .F.
oRAFil:Align := 0
oRAFil:cVariable := "cCodFil"
oRAFil:bSetGet := {|u| If(PCount()>0,cCodFil:=u,cCodFil) }
oRAFil:lVisibleControl := .T.
oRAFil:lPassword := .F.
oRAFil:Picture := PesqPict("JAH","JAH_CODIGO")
oRAFil:lHasButton := .F.

//Filtra por Descricao
oNomeFil := TGET():Create(oDlgVig)
oNomeFil:cName := "oNomeFil"
oNomeFil:nLeft := 150
oNomeFil:nTop := 36
oNomeFil:nWidth := 270
oNomeFil:nHeight := 20
oNomeFil:lShowHint := .F.
oNomeFil:lReadOnly := .F.
oNomeFil:Align := 0
oNomeFil:cVariable := "cNomeFil"
oNomeFil:bSetGet := {|u| If(PCount()>0,cNomeFil:=u,cNomeFil) }
oNomeFil:lVisibleControl := .T.
oNomeFil:lPassword := .F.
oNomeFil:Picture := PesqPict("JAH","JAH_DESC")  
oNomeFil:lHasButton := .F.                      

//Filtra por Data Inicio
oDtIniFil := TGET():Create(oDlgVig)
oDtIniFil:cName := "oDtIniFil"
oDtIniFil:nLeft := 435
oDtIniFil:nTop := 36
oDtIniFil:nWidth := 100
oDtIniFil:nHeight := 20
oDtIniFil:lShowHint := .F.
oDtIniFil:lReadOnly := .F.
oDtIniFil:Align := 0
oDtIniFil:cVariable := "dDtIniFil"
oDtIniFil:bSetGet := {|u| If(PCount()>0,dDtIniFil:=u,dDtIniFil) }
oDtIniFil:lVisibleControl := .T.
oDtIniFil:lPassword := .F.
oDtIniFil:Picture := PesqPict("JAR","JAR_DATA1")  
oDtIniFil:lHasButton := .F.  

//Filtra por Data Inicio
oDtFimFil := TGET():Create(oDlgVig)
oDtFimFil:cName := "oDtFimFil"
oDtFimFil:nLeft := 550
oDtFimFil:nTop := 36
oDtFimFil:nWidth := 100
oDtFimFil:nHeight := 20
oDtFimFil:lShowHint := .F.
oDtFimFil:lReadOnly := .F.
oDtFimFil:Align := 0
oDtFimFil:cVariable := "dDtFimFil"
oDtFimFil:bSetGet := {|u| If(PCount()>0,dDtFimFil:=u,dDtFimFil) }
oDtFimFil:lVisibleControl := .T.
oDtFimFil:lPassword := .F.
oDtFimFil:Picture := PesqPict("JAR","JAR_DATA2")  
oDtFimFil:lHasButton := .F. 


oStatus1 := TCHECKBOX():Create(oDlgVig)
oStatus1:cName := "oStatus1"
oStatus1:cCaption := STR0021  //"Ativos"
oStatus1:nLeft := 14
oStatus1:nTop := 70
oStatus1:nWidth := 100
oStatus1:nHeight := 17
oStatus1:lShowHint := .F.
oStatus1:lReadOnly := .F.
oStatus1:Align := 0
oStatus1:cVariable := "lStatus1"
oStatus1:bSetGet := {|u| If(PCount()>0,lStatus1:=u,lStatus1) }
oStatus1:lVisibleControl := .T.

oStatus2 := TCHECKBOX():Create(oDlgVig)
oStatus2:cName := "oStatus2"
oStatus2:cCaption := STR0022  //"Inativos"
oStatus2:nLeft := 14
oStatus2:nTop := 90
oStatus2:nWidth := 100
oStatus2:nHeight := 17
oStatus2:lShowHint := .F.
oStatus2:lReadOnly := .F.
oStatus2:Align := 0
oStatus2:cVariable := "lStatus2"
oStatus2:bSetGet := {|u| If(PCount()>0,lStatus2:=u,lStatus2) }
oStatus2:lVisibleControl := .T.

oBtnFil := TButton():Create(oDlgVig)
oBtnFil:cName := "oBtnFil"
oBtnFil:cCaption := STR0023 //"Atualiza dados" //"Atualiza dados"
oBtnFil:nLeft := 680
oBtnFil:nTop := 36
oBtnFil:nHeight := 20
oBtnFil:nWidth := 90
oBtnFil:lShowHint := .F.
oBtnFil:lReadOnly := .F.
oBtnFil:Align := 0
oBtnFil:bAction := {|| MsgRun(STR0014 ,STR0015 , { || LoadData() } ), AC111Sort() } //"Processando seleção de Cursos"###"Aguarde"

oGrid := TWBrowse():New( 60/*<nRow>*/, 2/*<nCol>*/, (oDlgVig:nClientWidth/2)-6/*<nWidth>*/, (oDlgVig:nClientHeight/2)-90/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCampos/*[\{<aHeaders>\}]*/, aSizes/*[\{<aColSizes>\}]*/, oDlgVig/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGrid:bHeaderClick := {|x,y| AC1111rd(y) }
SetGrid()

oBtnVis := TButton():Create(oDlgVig)
oBtnVis:cName := "oBtnVis"
oBtnVis:cCaption := "&Visualizar"
oBtnVis:nLeft := 4
oBtnVis:nTop := oDlgVig:nClientHeight-52
oBtnVis:nHeight := 20
oBtnVis:nWidth := 90
oBtnVis:lShowHint := .F.
oBtnVis:lReadOnly := .F.
oBtnVis:Align := 0
oBtnVis:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Man("JAH",JAH->(Recno()),2,{}) }

//Botão Legenda
oBtnLeg := TButton():Create(oDlgVig)
oBtnLeg:cName := "oBtnLeg"
oBtnLeg:cCaption := "&Legenda"
oBtnLeg:nLeft := 100
oBtnLeg:nTop := oDlgVig:nClientHeight-52
oBtnLeg:nHeight := 20
oBtnLeg:nWidth := 90
oBtnLeg:lShowHint := .F.
oBtnLeg:lReadOnly := .F.
oBtnLeg:Align := 0
oBtnLeg:bAction := {|| ACA111Leg() } 

oBtnAlt := TButton():Create(oDlgVig)
oBtnAlt:cName := "oBtnMan"
oBtnAlt:cCaption := "&Alterar"
oBtnAlt:nLeft := 196
oBtnAlt:nTop := oDlgVig:nClientHeight-52
oBtnAlt:nHeight := 20
oBtnAlt:nWidth := 90
oBtnAlt:lShowHint := .F.
oBtnAlt:lReadOnly := .F.
oBtnAlt:Align := 0
oBtnAlt:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Man("JAH",JAH->(Recno()),4,{}) } 

oBtnExc := TButton():Create(oDlgVig)
oBtnExc:cName := "oBtnMan"
oBtnExc:cCaption := "&Excluir"
oBtnExc:nLeft := 292
oBtnExc:nTop := oDlgVig:nClientHeight-52
oBtnExc:nHeight := 20
oBtnExc:nWidth := 90
oBtnExc:lShowHint := .F.
oBtnExc:lReadOnly := .F.
oBtnExc:Align := 0
oBtnExc:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Man("JAH",JAH->(Recno()),5,{}) }        

oBtnDic := TButton():Create(oDlgVig)
oBtnDic:cName := "oBtnMan"
oBtnDic:cCaption := "&Disciplinas"
oBtnDic:nLeft := 388
oBtnDic:nTop := oDlgVig:nClientHeight-52
oBtnDic:nHeight := 20
oBtnDic:nWidth := 90
oBtnDic:lShowHint := .F.
oBtnDic:lReadOnly := .F.
oBtnDic:Align := 0
oBtnDic:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Dic("JAH",JAH->(Recno()),4,{}) }     

oBtnDup := TButton():Create(oDlgVig)
oBtnDup:cName := "oBtnMan"
oBtnDup:cCaption := "&Duplicar"
oBtnDup:nLeft := 484
oBtnDup:nTop := oDlgVig:nClientHeight-52
oBtnDup:nHeight := 20
oBtnDup:nWidth := 90
oBtnDup:lShowHint := .F.
oBtnDup:lReadOnly := .F.
oBtnDup:Align := 0
oBtnDup:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Dup("JAH",JAH->(Recno()),3,{}) }

oBtnAva := TButton():Create(oDlgVig)
oBtnAva:cName := "oBtnMan"
oBtnAva:cCaption := "&Avaliações"
oBtnAva:nLeft := 580
oBtnAva:nTop := oDlgVig:nClientHeight-52
oBtnAva:nHeight := 20
oBtnAva:nWidth := 90
oBtnAva:lShowHint := .F.
oBtnAva:lReadOnly := .F.
oBtnAva:Align := 0
oBtnAva:bAction := {|| JAH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA110Ava("JAH",JAH->(Recno()),4,{}) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que retorna botões definidos pelo usuário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("Ac111But")//                     nTop                      nleft
	nHeigth := ExecBlock( "Ac111But",.F.,.F., { oDlgVig:nClientHeight-52, 192 })	
	lPeRet  := .T.
endif
//Botão Sair
oBtnSair := TButton():Create(oDlgVig)
oBtnSair:cName := "oBtnSair"
oBtnSair:cCaption := "&Sair e Salvar Filtros" 
if lPeRet
	oBtnSair:nLeft := (nHeigth+10)
else
	oBtnSair:nLeft := 676
endif
oBtnSair:nTop := oDlgVig:nClientHeight-52
oBtnSair:nHeight := 20
oBtnSair:nWidth := 130
oBtnSair:lShowHint := .F.
oBtnSair:lReadOnly := .F.
oBtnSair:Align := 0
oBtnSair:bAction := {|| SaveIni(),oDlgVig:End() }   

oDlgVig:Activate()

Return .T.    



Static Function SaveIni()

if File( cFileName )
	FErase( cFileName )
endif

AcaLog( cFileName, "cCodFil		:= '"+cCodFil+"'" )
AcaLog( cFileName, "cNomeFil	:= '"+cNomeFil+"'" )   

AcaLog( cFileName, "lStatus1	:= "+if(lStatus1, ".T.", ".F.") )
AcaLog( cFileName, "lStatus2	:= "+if(lStatus2, ".T.", ".F.") )

Return .T.



Static Function ReadIni()
Local nHdl
Local cBuff	:= ""

if File( cFileName )
	nHdl := FOpen( cFileName, FO_READ )
	if nHdl > -1
		while LeLinha( nHdl, @cBuff ) > 0
			&(cBuff)
		end
		FClose( nHdl )
	endif
endif

Return    


//
//
//
Static Function LeLinha( nHdl, cRet )
Local cBuff := " "
cRet  := ""

while FRead( nHdl, @cBuff, 1 ) > 0 .and. cBuff <> Chr(13)
	cRet += cBuff
end

// O chr(13) ja foi ignorado. agora ignora o Chr(10)
FRead( nHdl, @cBuff, 1 )

Return len(cRet)

//
//
//
Static Function LoadData()
Local cQuery := ""
Local i, nPos
Local aCBox
Local cCodFil	:= Subs( if(cCodFil == Nil,Space(Tamsx3("JAH_CODIGO")[1]),cCodFil),1, Tamsx3("JAH_CODIGO")[1]) 
Local cNome     := Subs( cNomeFil,1, Tamsx3("JAH_DESC")[1])
Local dDtIni    := dDtIniFil
Local dDtFim    := dDtFimFil
Local cIn		:= if(lStatus1, "'1',","")+if(lStatus2, "'2',","")
Local nRECNOAT  := 0

cIn := Left( cIn, Len(cIn)-1 )  

cQuery := "select distinct JAH.R_E_C_N_O_ REC,JAH.JAH_TURNO,JAH.JAH_UNIDAD,JAH.JAH_CODIGO NUM"
cQuery += "  from "
cQuery += RetSQLName("JAH")+" JAH " 
if !Empty(dDtIni) .and. !Empty(dDtFim) 
	cQuery += " ,"+RetSQLName("JAR")+" JAR "
endif
cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' ' "
if !Empty(dDtIni) .and. !Empty(dDtFim)
	cQuery += " and jah.jah_codigo = jar.jar_codcur "
	cQuery += " and jar.jar_data1 >= "+DtoS(dDtIni)+" and jar.jar_data2 <= "+DtoS(dDtFim)+" "
	cQuery += " and jar.jar_filial = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' ' "
endif
if lStatus1 .or. lStatus2 
	cQuery += "   and JAH_STATUS in ("+cIn+") "
endif
if !Empty( cCodFil )
	cQuery += "   and JAH_CODIGO = '"+cCodFil+"' "
endif
if !Empty( cNome )
	cQuery += "   and JAH_DESC LIKE '"+Upper(Alltrim(cNome))+"%' "
endif  
cQuery := ChangeQuery( cQuery )
if Select("QRY111") > 0
	QRY111->( dbCloseArea() )
endif
dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"QRY111",.F.,.F.)

aDados := {}

while QRY111->( !eof() )
	if nRECNOAT <> QRY111->REC+Val(QRY111->NUM)
		JAH->( dbGoTo( QRY111->REC ) )
		aAdd( aDados, Array(len(aSX3)+1) )
		for i := 1 to len( aSX3 )
			if aSX3[i,2] == "V"
				aDados[len(aDados),i] := &(aSX3[i,3]) 		
			elseif Alltrim(aSX3[i,1]) == STR0013 //"Legend"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Montagem de Legenda³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   	Do Case
					Case JAH->JAH_STATUS == "1"
						aDados[len(aDados),i] := oGreen		// Em Aberto
					Case JAH->JAH_STATUS == "2"
						aDados[len(aDados),i] := oRed		// Encerrado
					Case JAH->JAH_STATUS == "3"
						aDados[len(aDados),i] := oBlue		// Sem Grade
				EndCase 
			else
				aDados[len(aDados),i] := JAH->( FieldGet(FieldPos(aSX3[i,1])) )
			endif
			
			// Trata combobox
			if !Empty(aSX3[i,4])
				aCBox := RetSx3Box(aSX3[i,4],,,1)
				if ( nPos := aScan( aCBox, {|x| x[2] == aDados[len(aDados),i] } ) ) > 0
					aDados[len(aDados),i] := aCBox[nPos,3]
				endif
			endif
		next i
		aDados[len(aDados),len(aSX3)+1] := QRY111->REC
		nRECNOAT := QRY111->REC+Val(QRY111->NUM)
	endif
	QRY111->( dbSkip() )
end

if Empty( aDados )
	aAdd( aDados, Array(len(aSX3)+1) )
	for i := 1 to len( aSX3 )
		if aSX3[i,5] == "D"
			aDados[len(aDados),i] := ctod(space(8))
		elseif aSX3[i,5] == "N"
			aDados[len(aDados),i] := 0
		elseif aSX3[i,5] == "L"
			aDados[len(aDados),i] := .F.
		else
			aDados[len(aDados),i] := " "
		endif
	next i
	aDados[len(aDados),len(aSX3)+1] := 0
endif

QRY111->( dbCloseArea() )
dbSelectArea("JAH")

Return


//
//
Static Function AC1111rd(nCol)
Local nPos

nPos := aScan( aOrder, {|x| x[1] == nCol } )
if nPos == 1
	aOrder[nPos,2] := !aOrder[nPos,2]
else
	if nPos > 0
		aOrder := aDel(aOrder,nPos)
		aOrder := aSize(aOrder,Len(aOrder)-1)
	endif
	
	aOrder := aSize(aOrder,Len(aOrder)+1)
	aOrder := aIns(aOrder,1)
	aOrder[1] := {nCol, .T.}
endif

// Limita em 3 ordenacoes encadeadas para nao prejudicar performance
aOrder := aSize(aOrder,Min(Len(aOrder),3))

AC111Sort()
Return

//
//
//
Static Function AC111Sort()
Local i
Local cOrder := ""

for i := 1 to len(aOrder)
	cOrder += "x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " < ", " > ")+"y["+Alltrim(Str(aOrder[i,1]))+"] .or. ( x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " == ", " == ")+"y["+Alltrim(Str(aOrder[i,1]))+"]"
	if i < len(aOrder)
		cOrder += " .and. ( "
	endif
next i
cOrder += Repl( ")", (len(aOrder)*2)-1 )

aDados := aSort( aDados,,,&("{|x,y| "+cOrder+"}") )
SetGrid()

Return

//
//
//
Static Function SetGrid()
Local i
Local cLine
oGrid:SetArray(aDados)

// Monta dinamicamente o bLine do listbox
cLine := "{|| { "
for i := 1 to len(aCampos)
	cLine += "aDados[oGrid:nAt,"+Alltrim(Str(i))+"], "
next i
cLine := Left(cLine, Len(cLine)-2)+" } }"
oGrid:bLine := &cLine
oGrid:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca411Leg ºAutor  ³Denis D. Almeida    º Data ³  08/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Legenda para apresentação na tela de Manutenção º±±
±±º          ³de Requerimentos                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca111Leg 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aLegenda	:= { {"BR_VERDE"	, STR0024 },; //Em Aberto	 //"Em Aberto"
					 {"BR_VERMELHO"	, STR0025 },; //Encerrado //"Encerrado"
					 {"BR_AZUL"		, STR0026 }} //Sem Grade //"Sem Grade"
//Efetua montagem de Legenda
BrwLegenda(STR0027,STR0003,aLegenda)  //"Curso Vigente"###"Atendimento / Curso Vigente"
Return .T.
                                                                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local  aRotina 	:= 	{}
aAdd( aRotina, { "Pesquisar", "AxPesqui" , 0, 1} )	//"Pesquisar"
aAdd( aRotina, { STR0004, "ACA110Man", 0, 2} )	//"Visualizar" //"Visualizar"
aAdd( aRotina, { STR0005, "ACA110Man", 0, 3} )	//"Incluir" //"Incluir"
aAdd( aRotina, { STR0006, "ACA110Man", 0, 4} )	//"Alterar" //"Alterar"
aAdd( aRotina, { STR0007, "ACA110Man", 0, 5} )	//"Excluir" //"Excluir"

Return aRotina
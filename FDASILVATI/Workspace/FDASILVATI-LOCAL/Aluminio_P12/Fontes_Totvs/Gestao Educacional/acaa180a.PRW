#INCLUDE "Protheus.ch" 
#INCLUDE "TbiConn.ch"
#INCLUDE "FileIO.ch"                                                                                
#INCLUDE "APWEBEX.CH"                                                                                   
#INCLUDE "ACAA180A.CH"                                 



Static lMSSQL    := "MSSQL"$Upper(TCGetDB())
Static lMYSQL    := "MYSQL"$Upper(TCGetDB())
Static nTamChave := 0

Static __180F3 := ""



Static oGreen    := LoadBitmap( GetResources(), "BR_VERDE" )
Static oYellow   := LoadBitmap( GetResources(), "BR_AMARELO" )

//Essa variavel existe para corrigir uma nao-conformidade que ocorre na chamada da funcao de
//delecao, pois ela e chamada 2 vezes
Static lDel := .F. 
Static aDiaSem   := { STR0015, STR0016, STR0017, STR0018, STR0019, STR0020, STR0021 }	//"Domingo"###"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"
Static CR := Chr(13)+Chr(10)
Static aAulas	:= {}
Static aDiscExc	:= {}
Static aDisGrdB	:= {}     



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC180AGrDiaณ Autorณ Fernando Salvatori    ณ Data ณ 15/07/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Manutencao na rotina de Grade de Aulas(Visualizar,Incluir, ณฑฑ
ฑฑณ          ณAlterar,Excluir) por Tipo de Grade Diaria.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACA180AGrSem(eXPc1,eXPn1,eXPn2,Expl1)                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑณ          ณ ExpL1 = replica informacoes                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
 /*/
Function AC180AGrDia(cAlias, nReg, nOpcao,lDup)
Local cCadastro	  	:= STR0001		//"Grade de Aulas Diแria"
Local aSize		  	:= MsAdvSize()
Local aObjects	  	:= {}
Local aInfo		  	:= {}
Local aPosObj	  	:= {}
Local aGraRet	  	:= {}  			//Retorno da grade de aulas
Local oDlg
Local nOpca      	:= 0
Local aTmpCols   	:= {}
Local aButtons   	:= {}
Local nX         	:= 0
Local nY         	:= 0
Local cMemo      	:= ""
Local cSeekWhile 	:= ""   
Local nCount     	:= 0
Local lAchou		:= .F.			//Verifica se foram encontrados os dados relacionados a materiais
Local lRet          := .F.
             
Private nPosDia   := TamSX3("JC7_CODCUR")[1] + TamSX3("JC7_PERLET")[1] + TamSX3("JC7_HABILI")[1] + TamSX3("JC7_TURMA" )[1] + 1
Private nDecCarga := TamSX3("JAS_CARGA")[2]
Private lOutCur		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JBO->( FieldPos("JBO_OUTCUR") ) > 0
Private lJARVer		:= JAR->( FieldPos( "JAR_VERSAO" ) ) > 0
Private lJCGItem		:= JCG->( FieldPos( "JCG_ITEM" ) > 0 )
Private lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) > 0 )
Private lSubTur	:= JD2->( FieldPos("JD2_SUBTUR") ) > 0
Private lSTuJAU  := JAU->( FieldPos("JAU_SUBTUR") ) > 0
              

Private oGet
Private aHeader  	:= {}
Private N        	:= 1
Private aCols    	:= {}
Private aRegs    	:= {}
Private aTela[0][0],aGets[0]
Private nOpc     	:= nOpcao
//Private aAlter		:= {"JD2_AULA" , "JD2_DATA", "JD2_CODHOR", "JD2_CODDIS", "JD2_CODLOC", "JD2_CODPRE", "JD2_ANDAR", "JD2_CODSAL", "JD2_MATPRF", "JD2_MATPR2", "JD2_MATPR3", "JD2_MATPR4", "JD2_MATPR5", "JD2_MATPR6", "JD2_MATPR7", "JD2_MATPR8", "JD2_SUBTUR" }
Private lConsultaF3 := .f.
Private lEdita      := .t. 			//Determina se os campos chaves devem ser editados, isto deve ocorrer
Private lAltLin     := .F.
Private aMatReal    := {}
Private aCposJEG    := APBuildHeader( "JEG" )
Private aMemos      := { { "JD2_MEMO1", "JD2_CONTEU" }}
Private aEscDia     := {}
Private aDiscFalta  := {}
Private cProfAnt    := ""     
Private aColsAnt    := {}

Default lDup 		:= If(ValType(lDup)=="L",lDup,.f.) 		// Parametro recebido pela funcao

DbSelectarea("JD2")
AjustaSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray aMatReal                                                   ณ
//ณ                                                                 ณ
//ณEsta array tem por objetivo, adicionar os registros utilizados   ณ
//ณpara gravacao dos dados de Conteudos x Materiais realizados (JEG)ณ
//ณ                                                                 ณ
//ณAfim de efetivar a gravacao de seus dados em arquivo no momento  ณ
//ณ                                                                 ณ
//ณaMatReal[x][1]- Codigo do Curso                                  ณ
//ณaMatReal[x][2]- Periodo Letivo                                   ณ
//ณaMatReal[x][3]- Habilitacao                                      ณ
//ณaMatReal[x][4]- Turma                                            ณ
//ณaMatReal[x][5]- Codigo da Disciplina                             ณ
//ณaMatReal[x][6]- Aula                                             ณ
//ณaMatReal[x][7]- Contem uma Array com os dados para gravacao      ณ
//ณ                da tabela JEG ( Conteudo x Materiais Realizados) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู



//Exclusao
If nOpc == 5
	lRet := AC180VlExc()	
	If !lRet
	    Return
	Endif 
Endif

aAdd( aButtons, { "EDIT" , {|| AC180AMat(nOpcao) }, STR0002, STR0003 } )	//"Conteudo x Materiais Realizados"//"Materiais"

If ExistBlock( "AC180ABut" )
	aButtons := aClone( ExecBlock( "AC180ABut",.F., .F., {aButtons,nOpc} ) )
EndIf

aadd(aButtons,{"CONTAINR"   ,{|| Ac180AASS()},"Assistente"})

aHeader   := a610CriaHeader( "JD2", "JD2_HABILI/JD2_DIASEM/JD2_ITEM  /" )

If nOpcao == 3 .and. !lDup 														//inserido !lDup para replicar
	aTmpCols  := aClone( a610CriaCols( "JD2", aHeader ) )
Else
	JD2->( dbSetOrder(3) )
	If JD2->(dbSeek( xFilial("JD2") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JBK->JBK_TURMA ) )
   		aTmpCols  := aClone( a610CriaCols( "JD2", aHeader, xFilial( "JD2" )+JBK->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA ), {|| JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA ) == xFilial( "JD2" )+JBK->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA )}, Nil ) )
 	Else
   		aTmpCols  := aClone( a610CriaCols( "JD2", aHeader ) )
   	Endif		
EndIf
					
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para campos Memos Virtuais                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Type("aMemos")=="A"
	For nX :=1 To Len(aMemos)
		cMemo := aMemos[nX][2]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nX
EndIf
					
aCols := aClone( aTmpCols[1] )
aRegs := aClone( aTmpCols[2] )
aSort(aCols,,,{|x,y| DtoS(x[GdFieldPos("JD2_DATA")])+x[GdFieldPos("JD2_HORA1")]+x[GdFieldPos("JD2_AULA")] < DtoS(y[GdFieldPos("JD2_DATA")])+y[GdFieldPos("JD2_HORA1")]+y[GdFieldPos("JD2_AULA")]})

RegToMemory( "JBK" , (nOpc == 3) )

if nOpc == 3
	M->JBK_CODCUR  := MV_PAR01
	M->JBK_DESC    := Posicione("JAH",1,xFilial("JAH") + MV_PAR01, "JAH_DESC")
	M->JBK_PERLET  := MV_PAR02
	M->JBK_HABILI  := MV_PAR03
	M->JBK_DHABIL  := Posicione("JDK",1,xFilial("JDK") + MV_PAR03, "JDK_DESC")
	M->JBK_TURMA   := MV_PAR04
	M->JBK_TURNO   := JAH->JAH_TURNO
	M->JBK_DTURNO  := Tabela("F5",M->JBK_TURNO)
	M->JBK_DTINI   := Posicione("JAR",1,xFilial("JAR")+mv_par01+mv_par02+mv_par03,"JAR->JAR_DATA1")
	M->JBK_DTFIM   := Posicione("JAR",1,xFilial("JAR")+mv_par01+mv_par02+mv_par03,"JAR->JAR_DATA2")	
endif
  
If Empty( GDFieldGet( "JD2_AULA", 1 ) )
	GDFieldPut( "JD2_AULA", StrZero( 1, TamSX3("JD2_AULA")[1] ), 1 )
	If nOpc == 3 .and. !AC180VldCh()
		Return
	EndIf
Else
	aMatReal := {}
	dbSelectArea( "JEG" )
	dbSetOrder( 1 )

	For nX := 1 to Len( aCols )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤPฟ
		//ณSe for replica็ใo pegar o curso utilizado como espelho na replicacaoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤPู
		If lDup
			lAchou := dbSeek( cSeekWhile := xFilial( "JEG" )+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+GdFieldGet("JD2_CODDIS",nX)+GdFieldGet("JD2_AULA",nX) )
		Else
			lAchou := dbSeek( cSeekWhile := xFilial( "JEG" )+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+GdFieldGet("JD2_CODDIS",nX)+GdFieldGet("JD2_AULA",nX) )
		EndIf
		
		If lAchou
			aAdd( aMatReal, Array(7) )
			aMatReal[Len(aMatReal)][1] := M->JBK_CODCUR
			aMatReal[Len(aMatReal)][2] := M->JBK_PERLET
			aMatReal[Len(aMatReal)][3] := M->JBK_HABILI
			aMatReal[Len(aMatReal)][4] := M->JBK_TURMA
			aMatReal[Len(aMatReal)][5] := GdFieldGet("JD2_CODDIS",nX)
			aMatReal[Len(aMatReal)][6] := GdFieldGet("JD2_AULA",nX)
			aMatReal[Len(aMatReal)][7] := {}
			
			While !Eof() .And. cSeekWhile == JEG_FILIAL+JEG_CODCUR+JEG_PERLET+JEG_HABILI+JEG_TURMA+JEG_CODDIS+JEG_AULA
				AAdd(aMatReal[Len(aMatReal),7],Array(Len(aCposJEG)+1))
				For nY := 1 to Len( aCposJEG )
					aMatReal[Len(aMatReal),7,Len(aMatReal[Len(aMatReal),7]),nY] := FieldGet(FieldPos(aCposJEG[nY][2]))
				Next nY
				aMatReal[Len(aMatReal),7,Len(aMatReal[Len(aMatReal),7]),Len(aCposJEG)+1] := .F.
				
				dbSkip()
			End
		EndIf		
		
	Next nX
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณChamada para atualiza็ใo dos campos virtuais no aColsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lDup     
	AC180CarVt()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as dimensoes dos objetos.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aObjects, { 100, 60,.T.,.T. } )
aAdd( aObjects, { 100,100,.T.,.T. } )
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a Enchoice.                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oEnch := MsMGet():New(cAlias,nReg,2,,,,, aPosObj[1], , 2, , , , , , .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณComo a enchoice esta apenas visualizacao alteramos a variavel Inclui como .T.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 3
	Inclui := .T.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados das folders ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//oGet:=MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],if(nOpc==2 .or. nOpc==5, Nil,GD_INSERT+GD_DELETE+GD_UPDATE),"AllwaysTrue","AC180ATOK()","+JD2_AULA",,000,000,"AllwaysTrue","","AllwaysTrue",oDlg,aHeader,aCols)    
oGet:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpc,/*"AC180ALOK()"*/,"AC180ATOK(lDup)","+JD2_AULA", .T., , , ,Val(Replicate("9", TamSX3("JD2_AULA")[1])) , , , ,"AC180ADelGD()", oDlg )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Trata o acols para a opcao Replicarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lDup
	JAS->( dbSetOrder(2) )
	For nCount := 1 to Len(aCols)          
	    // para as disciplinas que nao forem do perlet e se o turno nao for o mesmo inicia a linha deletada				

		if JAS->(!dbSeek(xFilial("JAS")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+GdFieldGet("JD2_CODDIS",nCount))) 
			aCols[nCount,Len(aHeader)+1]:=.T.
		endif 
		      
		JBD->( dbSetOrder(1) )
		JBD->(dbSeek(xFilial("JBD")+aCols[nCount,GDFieldPos("JD2_CODHOR")]))
		If JBD->JBD_TURNO <> M->JBK_TURNO
			aCols[nCount,Len(aHeader)+1]:=.T.
		Endif	
		
		JAR->( dbSetOrder(1) )
	    JAR->(dbSeek(xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI)) 
	    If aCols[nCount, GdFieldPos("JD2_DATA")] < JAR->JAR_DATA1 .OR. aCols[nCount, GdFieldPos("JD2_DATA")] > JAR->JAR_DATA2 
			aCols[nCount,Len(aHeader)+1]:=.T.
		Endif
						
	Next nCount          
	oGet:Refresh()
	
	// Verifica se a grade deve sicar ativa
	JAH->( dbSetOrder(1) )
	JAH->( dbSeek(xFilial("JAH")+M->JBK_CODCUR))
	// Matricula Sequencial = Nao ou Grade Livre ou periodo letivo = 01
	if JAH->JAH_MATSEQ == "2" .or. JAH->JAH_TIPO == "005" .or. M->JBK_PERLET == "01" 		
		M->JBK_ATIVO := "1"  // 1=Sim;2=Nao //quando branco o sistema assume 2
	endif
endif

if nOpc == 4 .or. nOpc == 5
//Carrega o array com as aulas ja cadastradas
	For nCount := 1 To Len(aCols)  
		if lSubTur
			If !Empty(aCols[nCount, GdFieldPos("JD2_DATA")]) .And. !Empty(aCols[nCount, GdFieldPos("JD2_SUBTUR")])
				aAdd(aAulas, aCols[nCount, GdFieldPos("JD2_AULA")] )
			Endif     
		else                                                                                                      
			If !Empty(aCols[nCount, GdFieldPos("JD2_DATA")])
				aAdd(aAulas, aCols[nCount, GdFieldPos("JD2_AULA")] )
			Endif     
		endif 
		
		JAR->( dbSetOrder(1) )
	    JAR->(dbSeek(xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI)) 
	    If !Empty(aCols[nCount, GdFieldPos("JD2_DATA")]) .And. aCols[nCount, GdFieldPos("JD2_DATA")] < JAR->JAR_DATA1 .OR. aCols[nCount, GdFieldPos("JD2_DATA")] > JAR->JAR_DATA2 
			aCols[nCount,Len(aHeader)+1]:=.T.
		Endif
		
	Next nCount

endif

aColsAnt := aClone(aCols)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBlocos de codigo para a EnchoiceBarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
bOk := {|| IIf( Obrigatorio( aGets, aTela ) .and. AC180ATOk(lDup) , (nOpca := 1, oDlg:End() ), nOpca := 0 )}

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar( oDlg, bOK, {|| oDlg:End() },, aButtons ),AC180ATrigger(),oGet:oBrowse:SetFocus()) CENTER

If nOpca == 1 .And. Str(nOpc,1) $ "3/4/5"
	AC180AGrv(aColsAnt)   
	aAulas	 := {}
	aDiscExc := {}
	aDisGrdB := {}
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada executado antes de finalizar a tela da ณ
//ณgrade de aulas. O nOpcA ้ passado como parametro        ณ
//ณinformando se houve confirmacao ou cancelamento da tela.ณ
//ณPode-se utilizar a variavel nOpc para verificar qual    ณ
//ณrotina foi executada. Inclusao, Alteracao, Exclusao, etcณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("AC180End")
	ExecBlock("AC180End", .F., .F., { nOpcA } )
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAC180AGRV บAutor  ณFernando Salvatori  บ Data ณ 19/07/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava as informacoes digitadas em arquivo                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180AGrv(aColsAnt)
Local nItem, nItem2, nItem3, nItem4
Local nPData		:= GDFieldPos("JD2_DATA")
Local nPCodDis		:= GDFieldPos("JD2_CODDIS")
Local nPAula		:= GDFieldPos("JD2_AULA")
Local cItem
Local cSeek			:= ""
Local aMaxItem		:= {0,0,0,0,0,0,0}	// Maior item existente na grade para cada dia da semana
Local cQuery
Local cQryTrb		:= CriaTrab(,.F.)
Local lFound		:=.F.
Local nRECJBL		:= 0  // Retorna o R_E_C_N_O_ do registro se ele estiver gravado na tabela JBL, caso contrario permanece com 0.
Local cItemAtu  	:= ""
Local nItemJBL  	:= 0
Local lAtualiz  	:= .f.
Local nItemjd2    	:= 0
Local cQuery3       := ""
Local cCursoVig     := ""
Local aAreajbl      := {}
Local lSeekjbl
Local cDel          := ""  
Local nPosDisc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"}) 
Local nPosLoc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})
Local nPosPre		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})
Local nPosAndar		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})
Local nPosSal		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})
Local nPosHora1		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"}) 
Local nPosProf		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
Local nPosAula		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"}) 
Local nPosHora2     := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})               
Local nPosSubTur    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"}) 
Local nPosCodHor    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODHOR"}) 
Local lNovaJD2		:= .T.		// quando for inclusใo de grade de aula ou novo item da grade 
Local lDispensada	:= .F.
Local nTot	  		:= 	0
Local lNogrv		:= .F.
Local aProfs 		:= {}  
Local nCont			:= 0
Local cSeq			:= "" 
Local lSeq			:= JC7->(FieldPos('JC7_SEQ')) > 0

// Inclusao/Alteracao do cabecalho
If nOpc <> 5 
	JBK->( dbSetOrder(1) )
	RecLock( "JBK", JBK->( !dbSeek( xFilial("JBK")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) ) )
	nItem2 := JBK->( FCount() )
	for nItem := 1 To nItem2
		if "_FILIAL" $ JBK->( FieldName(nItem) )
			JBK->( FieldPut( nItem, xFilial("JBK") ) )
		else
			JBK->( FieldPut( nItem, M->&( Field(nItem) ) ) )
		endif
	next nItem
	JBK->( msUnlock() )
endif

// Loop principal de gravacao das aulas

JAU->( dbSetOrder(1) )	//JAU_FILIAL+JAU_CODCUR+JAU_PERLET+JAU_HABILI+JAU_CODDIS+JAU_TURMA+JAU_ITEM+DTOS(JAU_DATA)
JEG->( dbSetOrder(1) )	//JEG_FILIAL+JEG_CODCUR+JEG_PERLET+JEG_HABILI+JEG_TURMA+JEG_CODDIS+JEG_AULA+JEG_ITEM

for nItem4 := 1 to len( aCols )
	
	n := nItem4 
	If acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] == "1"  .Or. GDDeleted(n) .or. nOpc == 5 .or. nOpc == 3
	
		if Empty( GDFieldGet("JD2_DATA") )
			loop
		endif
		lAtualiz := .f. 
		If Len(aColsAnt) >= n   .AND. nOpc <> 3
			cItemAtu := AItemBtjd2(M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})] ,;
					          acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})], acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})],Iif(lSubTur,acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})],Space(4)),acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})])
		Else		
			cItemAtu := AItemBtjd2( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, str(dow(GDFieldGet("JD2_DATA",n)),1),;
					          GDFieldGet("JD2_CODDIS",n), GDFieldGet("JD2_HORA1",n), Iif(lSubTur,GDFieldGet("JD2_SUBTUR",n),Space(4)),GDFieldGet("JD2_AULA",n),, lNovaJD2 )
		Endif
	
	
		cCursoVig := m->jbk_codcur    
				
		If Len(aColsAnt) >= n   .AND. nOpc <> 3
	   		nRecJBL := AC180AVlJBL(M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})] ,;
					          acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})], acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})], acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})], Iif(lSubTur,acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})],Space(4)),cItemAtu)
		Else
			nRecJBL := AC180AVlJBL(M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, str(dow(GDFieldGet("JD2_DATA",n)),1),;
					          GDFieldGet("JD2_CODDIS",n), GDFieldGet("JD2_HORA1",n), GDFieldGet("JD2_HORA2",n), Iif(lSubTur,GDFieldGet("JD2_SUBTUR",n),Space(4)),cItemAtu,, lNovaJD2)
		Endif
		
		if ( GDDeleted(nItem4) .and. nOpc <> 3 ) .or. nOpc == 5
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSomente efetua altera็๕es nas Disciplinas que nใo possuem ณ
			//ณapontamento de Faltas.                                    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if (nOpc == 4 .or. nOpc == 5) .and. Ascan( aDiscFalta,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+dtos(x[6])+x[7]+x[8] == m->jbk_codcur+m->jbk_perlet+m->jbk_habili+m->jbk_turma+GDFieldGet("JD2_CODDIS",n)+dtos(GDFieldGet("JD2_DATA",n))+GDFieldGet("JD2_MATPRF",n)+GDFieldGet("JD2_AULA",n)} ) > 0
				if nRecJBL <> 0
					loop
				else
					//Nใo efetua as altera็๕es no registro mencionado pois o mesmo possui apontamento de Faltas
					aCols[n] := aClone(aColsAnt[n])
				endif
			endif
			// Exclusao
			JBL->( dbSetOrder(3) )	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
			cSeek := xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+str(dow(GDFieldGet("JD2_DATA")),1)+cItemAtu
			
			JBL->( dbSeek( cSeek ) )
	
			JD2->( dbSetOrder(3) )	//JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+JD2_AULA
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso tenha SubTurma utilizar o indice com SubTurma, caso contrario 	 ณ
			//ณutilizar tratamento antigo.											 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lSubTur
				cSeek := xFilial("JD2")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+str(dow(GDFieldGet("JD2_DATA")),1)+GDFieldGet("JD2_AULA")+GDFieldGet( "JD2_SUBTUR" )
			Else
				cSeek := xFilial("JD2")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+str(dow(GDFieldGet("JD2_DATA")),1)+GDFieldGet("JD2_AULA")
			Endif		
	
			if JD2->( dbSeek( cSeek ) )
	
				cQuery:= " Select R_E_C_N_O_ as nRecno"
				cQuery+= " From "+RetSqlName("JD2")
				cQuery+= " Where JD2_FILIAL = '"+xFilial("JD2")+"' and"
				cQuery+= " JD2_CODCUR = '"+M->JBK_CODCUR+"' and" 
				cQuery+= " JD2_PERLET = '"+M->JBK_PERLET+"' and" 
				cQuery+= " JD2_HABILI = '"+M->JBK_HABILI+"' and" 
				cQuery+= " JD2_TURMA  = '"+M->JBK_TURMA +"' and" 
				cQuery+= " JD2_AULA   = '"+GDFieldGet("JD2_AULA")+"' and"
				cQuery+= " D_E_L_E_T_ = ' '"
			
				cQuery:= ChangeQuery(cQuery)
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJD2", .T., .T. )
			
				if QRYJD2->( !eof() )
					JD2->( dbGoto(QRYJD2->nRecno) )
	
					JEG->( dbSetOrder(2) )	//JEG_FILIAL+JEG_CODCUR+JEG_PERLET+JEG_HABILI+JEG_TURMA+JEG_AULA+JEG_ITEM
					JEG->( dbSeek( xFilial("JEG")+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_AULA ) ) )
					while JEG->( !eof() .and. JEG_FILIAL+JEG_CODCUR+JEG_PERLET+JEG_HABILI+JEG_TURMA+JEG_AULA == xFilial("JEG")+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_AULA ) )
						RecLock( "JEG", .F. )
						JEG->( dbDelete() )
						JEG->( msUnlock() )
						
						JEG->( dbSkip() )
					end
			
					//
					// Elimina o conteudo programatico (JAU)
			 		//
					if JAU->( dbSeek( xFilial("JAU")+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_CODDIS+JD2_TURMA+JD2_AULA ) ) )
						RecLock( "JAU", .F. )
						MSMM( JAU->JAU_CODPRE,,,,2,,, "JAU", "JAU_CODPRE" )
						MSMM( JAU->JAU_CODREA,,,,2,,, "JAU", "JAU_CODREA" )
						JAU->( dbDelete() )
						JAU->( msUnlock() )
					endif
					
					RecLock( "JD2", .F. )
					// Atualiza memos da JD2
					if type("aMemos") == "A"
						for nItem := 1 to len( aMemos )
							cAliasMemo := if( len( aMemos[nItem] ) == 3, aMemos[nItem,3], nil )
							msmm( JD2->( FieldGet( FieldPos( aMemos[nItem,1] ) ) ),,,, 2,,, "JD2", aMemos[nItem,1], cAliasMemo )
						next nItem
					endif
					JD2->( dbDelete() )
					JD2->( msUnlock() )
					
		   			JD2->( dbSetOrder(1) )	//JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+dtos(JD2_DATA)+JD2_AULA
					
		   			
					if !jbl->( eof() )
						RecLock( "JBL", .F. )
						JBL->( dbDelete() )
						JBL->( msUnlock() )
					endif
		    	endif
		    	QRYJD2->( dbCloseArea() )   
		    	
		    	cQuery:= " Select R_E_C_N_O_ NRECNO"
				cQuery+= " From "+RetSqlName("JC7")
				cQuery+= " Where JC7_FILIAL = '"+xFilial("JC7")+"' and"
				cQuery+= " JC7_CODCUR = '"+M->JBK_CODCUR+"' and" 
				cQuery+= " JC7_PERLET = '"+M->JBK_PERLET+"' and" 
				cQuery+= " JC7_HABILI = '"+M->JBK_HABILI+"' and" 
				cQuery+= " JC7_TURMA  = '"+M->JBK_TURMA +"' and" 
				cQuery+= " JC7_AULA  = '"+ acols[n][nPosAula] +"' and" 
				cQuery+= " D_E_L_E_T_=' '"
				
				cQuery:= ChangeQuery(cQuery)
		   		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJC7D", .T., .T. ) 
		  		
		  		While QRYJC7D->( !eof() )
		  			
		  			JC7->(DbGoTo(QRYJC7D->NRECNO)) 
		  			If lSeq
						cSeq := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.) 
						
						if JC7->JC7_SEQ <> cSeq
							QRYJC7D->( DbSkip() )
							Loop
						EndIf
		  			EndIf 
		  			RecLock( "JC7", .F. )
					JC7->( dbDelete() )
					JC7->( msUnlock() )
					
					QRYJC7D->( DbSkip() )
				End
				QRYJC7D->( dbCloseArea() )	    	
		    endif
		elseif !GDDeleted(nItem4)		
		                           	
		    
		  Begin Transaction  
	      	// Se nao existir o registro na JBL, o mesmo sera criado    		
			If nRECJBL == 0						
			
				nItemJBL:= Val(acols[n][nPosAula])
			
				RecLock( "JBL", .t. )
				JBL->JBL_FILIAL := xFilial("JBL")
				JBL->JBL_CODCUR := M->JBK_CODCUR
				JBL->JBL_PERLET := M->JBK_PERLET
				JBL->JBL_HABILI := M->JBK_HABILI
				JBL->JBL_TURMA  := M->JBK_TURMA
				JBL->JBL_DIASEM := str(dow(GDFieldGet( "JD2_DATA" )),1)
				JBL->JBL_ITEM   := StrZero( nItemJBL, TamSX3("JBL_ITEM")[1] ) //StrZero( ++aMaxItem[val(JBL->JBL_DIASEM)], TamSX3("JBL_ITEM")[1] )
				JBL->JBL_CODHOR := aCols[n,GDFieldPos("JD2_CODHOR")]
				JBL->JBL_HORA1  := aCols[n,GDFieldPos("JD2_HORA1")]
				JBL->JBL_HORA2  := aCols[n,GDFieldPos("JD2_HORA2")]
				JBL->JBL_CODDIS := aCols[n,GDFieldPos("JD2_CODDIS")]
				JBL->JBL_MATPRF := aCols[n,GDFieldPos("JD2_MATPRF")]
				JBL->JBL_MATPR2 := aCols[n,GDFieldPos("JD2_MATPR2")]
				JBL->JBL_MATPR3 := aCols[n,GDFieldPos("JD2_MATPR3")]
				JBL->JBL_MATPR4 := aCols[n,GDFieldPos("JD2_MATPR4")]
				JBL->JBL_MATPR5 := aCols[n,GDFieldPos("JD2_MATPR5")]
				JBL->JBL_MATPR6 := aCols[n,GDFieldPos("JD2_MATPR6")]
				JBL->JBL_MATPR7 := aCols[n,GDFieldPos("JD2_MATPR7")]
				JBL->JBL_MATPR8 := aCols[n,GDFieldPos("JD2_MATPR8")]
				JBL->JBL_CODLOC := aCols[n,GDFieldPos("JD2_CODLOC")]
				JBL->JBL_CODPRE := aCols[n,GDFieldPos("JD2_CODPRE")]
				JBL->JBL_ANDAR  := aCols[n,GDFieldPos("JD2_ANDAR")]
				JBL->JBL_CODSAL := aCols[n,GDFieldPos("JD2_CODSAL")]
				JBL->JBL_REMUNE := aCols[n,GDFieldPos("JD2_REMUNE")]
				if lSubTur
					JBL->JBL_SUBTUR := aCols[n,GDFieldPos("JD2_SUBTUR")]
				endif
				JBL->( msUnlock() )	
				nItemJBL++		
			Else
				nItemJBL := Val(acols[n][nPosAula])			
				//atualiza JBL
				JBL->( DbGoto(nRECJBL) )		
				
				aAreajbl := jbl->( GetArea() )
				JBL->( dbSetOrder(3) )	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
				lSeekjbl := jbl->( dbseek( xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+If(Len(aColsAnt) >= n, Alltrim(str(dow(acolsAnt[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]))), str(dow(GDFieldGet( "JD2_DATA" )),1))+StrZero( nItemJBL, TamSX3("JBL_ITEM")[1] ) ))
				
				RecLock( "JBL", !lSeekjbl ) 
				JBL->JBL_FILIAL := xFilial("JBL")
				JBL->JBL_CODCUR := M->JBK_CODCUR
				JBL->JBL_PERLET := M->JBK_PERLET
				JBL->JBL_HABILI := M->JBK_HABILI
				JBL->JBL_TURMA  := M->JBK_TURMA
				JBL->JBL_ITEM   := StrZero( nItemJBL, TamSX3("JBL_ITEM")[1] ) 
				JBL->JBL_DIASEM := str(dow(GDFieldGet( "JD2_DATA" )),1)
				JBL->JBL_CODHOR := aCols[n,GDFieldPos("JD2_CODHOR")]
				JBL->JBL_HORA1  := aCols[n,GDFieldPos("JD2_HORA1")]
				JBL->JBL_HORA2  := aCols[n,GDFieldPos("JD2_HORA2")]
				JBL->JBL_CODDIS := aCols[n,GDFieldPos("JD2_CODDIS")]
				JBL->JBL_MATPRF := aCols[n,GDFieldPos("JD2_MATPRF")]
				JBL->JBL_MATPR2 := aCols[n,GDFieldPos("JD2_MATPR2")]
				JBL->JBL_MATPR3 := aCols[n,GDFieldPos("JD2_MATPR3")]
				JBL->JBL_MATPR4 := aCols[n,GDFieldPos("JD2_MATPR4")]
				JBL->JBL_MATPR5 := aCols[n,GDFieldPos("JD2_MATPR5")]
				JBL->JBL_MATPR6 := aCols[n,GDFieldPos("JD2_MATPR6")]
				JBL->JBL_MATPR7 := aCols[n,GDFieldPos("JD2_MATPR7")]
				JBL->JBL_MATPR8 := aCols[n,GDFieldPos("JD2_MATPR8")]
				JBL->JBL_CODLOC := aCols[n,GDFieldPos("JD2_CODLOC")]
				JBL->JBL_CODPRE := aCols[n,GDFieldPos("JD2_CODPRE")]
				JBL->JBL_ANDAR  := aCols[n,GDFieldPos("JD2_ANDAR")]
				JBL->JBL_CODSAL := aCols[n,GDFieldPos("JD2_CODSAL")]
				JBL->JBL_REMUNE := aCols[n,GDFieldPos("JD2_REMUNE")]
				if lSubTur
					JBL->JBL_SUBTUR := aCols[n,GDFieldPos("JD2_SUBTUR")]
				endif
				JBL->( msUnlock() )   
				RestArea(aAreajbl)			
			endif
			
			conout("Grade Diแria informa็๕es processamento: "+StrZero( nItemJBL, TamSX3("JBL_ITEM")[1] ))
			

			
			cQuery:= " Select R_E_C_N_O_ as nRecno"
			cQuery+= " From "+RetSqlName("JD2")
			cQuery+= " Where JD2_FILIAL = '"+xFilial("JD2")+"' and"
			cQuery+= " JD2_CODCUR = '"+M->JBK_CODCUR+"' and" 
			cQuery+= " JD2_PERLET = '"+M->JBK_PERLET+"' and" 
			cQuery+= " JD2_HABILI = '"+M->JBK_HABILI+"' and" 
			cQuery+= " JD2_TURMA  = '"+M->JBK_TURMA +"' and" 
			cQuery+= " JD2_AULA   = '"+aCols[n,GDFieldPos("JD2_AULA")]+"' and"
			cQuery+= " D_E_L_E_T_=' '"
	
			cQuery:= ChangeQuery(cQuery)
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJD2", .T., .T. )               
				    	    	    	    
		    nItemjd2 := StrZero(Val(acols[n][nPosAula]),tamsx3("jd2_item")[1])	    
	        
			if QRYJD2->( !eof() )			
				lAtualiz := .t.
				JD2->( dbGoto(QRYJD2->nRecno) )
				RecLock( "JD2", .F. )            
				JD2->JD2_FILIAL	:= xFilial("JD2")
			else 			
				RecLock( "JD2", .T. )
				JD2->JD2_FILIAL	:= xFilial("JD2")
				JD2->JD2_CODCUR	:= JBL->JBL_CODCUR
				JD2->JD2_PERLET	:= JBL->JBL_PERLET
				JD2->JD2_HABILI	:= JBL->JBL_HABILI
				JD2->JD2_TURMA	:= JBL->JBL_TURMA
			endif
			JD2->JD2_DIASEM	:= JBL->JBL_DIASEM
			JD2->JD2_ITEM   := nItemjd2
					
			// Atualiza demais campos da JD2
			for nItem := 1 to len( aHeader )
				JD2->( FieldPut(FieldPos(aHeader[nItem,2]), GDFieldGet(aHeader[nItem,2])) )
			next nItem
					
			// Atualiza memos da JD2
			if type("aMemos") == "A"
				for nItem := 1 to len( aMemos )
					cVar := GDFieldGet( aMemos[nItem,2] )
					cAliasMemo := if( len( aMemos[nItem] ) == 3, aMemos[nItem,3], nil )
					msmm( JD2->( FieldGet( FieldPos( aMemos[nItem,1] ) ) ), TamSX3( aMemos[nItem,2] )[1],, cVar, 1,,, "JD2", aMemos[nItem,1], cAliasMemo )
				next nItem
			endif
	
			QRYJD2->( dbCloseArea() )
			JD2->( msUnlock() ) 
			
		   	If nRECJBL == 0
		   				
				cQuery:= " Select Distinct JBE_NUMRA NUMRA, JBE_SUBTUR SUBTUR"
				cQuery+= " From "+RetSqlName("JBE")
				cQuery+= " Where JBE_FILIAL = '"+xFilial("JBE")+"' and"
				cQuery+= " JBE_CODCUR = '"+M->JBK_CODCUR+"' and" 
				cQuery+= " JBE_PERLET = '"+M->JBK_PERLET+"' and" 
				cQuery+= " JBE_HABILI = '"+M->JBK_HABILI+"' and" 
				cQuery+= " JBE_TURMA  = '"+M->JBK_TURMA +"' and" 
				cQuery+= " D_E_L_E_T_=' '" 
				cQuery+= " UNION "
				cQuery+= " Select Distinct JC7_NUMRA NUMRA, ' ' SUBTUR"
				cQuery+= " From "+RetSqlName("JC7")
				cQuery+= " Where JC7_FILIAL = '"+xFilial("JC7")+"' and"
				cQuery+= " JC7_OUTCUR = '"+M->JBK_CODCUR+"' and" 
				cQuery+= " JC7_OUTPER = '"+M->JBK_PERLET+"' and" 
				cQuery+= " JC7_OUTHAB = '"+M->JBK_HABILI+"' and" 
				cQuery+= " JC7_OUTTUR  = '"+M->JBK_TURMA +"' and" 
				cQuery+= " D_E_L_E_T_=' '" 
				
				cQuery:= ChangeQuery(cQuery)
		   		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBE", .T., .T. ) 
		  		
		  		While QRYJBE->( !eof() )
		  			                       
		  			If lSeq
						cSeq := ACSequence(QRYJBE->NUMRA, M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, M->JBK_HABILI, .F.) 
					EndIf
			  		JC7->(dbSetOrder( 1 ))
					If !JC7->(DbSeek( xFilial("JC7") + QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] + iif(lseq,cSeq,"") )  )
				  		
	
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณBusca dados da JC7 para grava็ใoณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				  		ACA180AJC7(acols[n][nPosDisc],@nTot, QRYJBE->NUMRA) 
				  	
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se a disciplina ้ optativa e se nใo existe ela na gradeณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					   //	JC7->(DbGoTo(QRY->RECNOJC7))
					    if lSubTur
	   						If !AC180Obrig( acols[n][nPosDisc] ) .AND. nTot == 0 .OR. QRY1->SUBTUR <> acols[n][nPosSubTur]
					  			lNogrv := .T.  
					  		Endif 
				  		Else
				  			If !AC180Obrig( acols[n][nPosDisc] ) .AND. nTot == 0 
					  			lNogrv := .T.  
					  		Endif
					  	Endif
					  	
				  		If !lNogrv
				  	
					  		dbSelectArea("JCO")
							JCO->( dbSetOrder(1) ) //JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_HABILI+JCO_DISCIP
							lDispensada := JCO->( dbseek(xFilial("JCO")+QRYJBE->NUMRA+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+acols[n][nPosDisc]) )	
			  				If Empty(QRY1->OUTCUR)
			  			   		RecLock( "JC7", .T. ) 
			  					JC7->JC7_FILIAL	:= xFilial("JC7")
								JC7->JC7_NUMRA	:= QRYJBE->NUMRA
								JC7->JC7_CODCUR	:= M->JBK_CODCUR	
								JC7->JC7_PERLET	:= M->JBK_PERLET
								JC7->JC7_HABILI	:= M->JBK_HABILI
								JC7->JC7_TURMA	:= M->JBK_TURMA
								JC7->JC7_DISCIP	:= acols[n][nPosDisc] 
							 	JC7->JC7_SITDIS	:= If(!Empty(QRY1->SITDIS),if(lDispensada, "003", QRY1->SITDIS), "010")
							    JC7->JC7_SITUAC	:= If(!Empty(QRY1->SITUAC),if(lDispensada, "8", QRY1->SITUAC) , "1")			
							    JC7->JC7_OUTCUR	:= QRY1->OUTCUR
								JC7->JC7_OUTPER	:= QRY1->OUTPER
								JC7->JC7_OUTHAB	:= QRY1->OUTHAB
								JC7->JC7_OUTTUR	:= QRY1->OUTTUR
								JC7->JC7_MEDFIM	:= if(lDispensada, JCO->JCO_MEDFIM, QRY1->MEDFIM)
								JC7->JC7_MEDANT	:= QRY1->MEDANT
								JC7->JC7_MEDCON	:= if(lDispensada, JCO->JCO_MEDCON, QRY1->MEDCON)
								JC7->JC7_DISDP	:= QRY1->DISDP
								JC7->JC7_SITDP	:= QRY1->SITDP
								JC7->JC7_BOLETO	:= QRY1->BOLETO
								JC7->JC7_DPBAIX	:= QRY1->DPBAIX
								JC7->JC7_CURDP	:= QRY1->CURDP
								JC7->JC7_PERDP	:= QRY1->PERDP
								JC7->JC7_HABDP	:= QRY1->HABDP
							 	JC7->JC7_TURDP	:= QRY1->TURDP
							  	JC7->JC7_CURORI	:= QRY1->CURORI
							 	JC7->JC7_PERORI	:= QRY1->PERORI
							   	JC7->JC7_HABORI	:= QRY1->HABORI
							   	JC7->JC7_TURORI	:= QRY1->TURORI
								JC7->JC7_DISORI	:= QRY1->DISORI
								JC7->JC7_SITORI	:= QRY1->SITORI
								JC7->JC7_CODINS	:= QRY1->CODINS
								JC7->JC7_ANOINS	:= QRY1->ANOINS
								JC7->JC7_DESMCO	:= QRY1->DESMCO
								if JC7->(FieldPos("JC7_SEQ")) > 0
									JC7->JC7_SEQ    := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
								endif
								JC7->JC7_DIASEM	:= str(dow(GDFieldGet("JD2_DATA",n)),1)
								JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
								JC7->JC7_HORA1	:= acols[n][nPosHora1] 
								JC7->JC7_HORA2	:= acols[n][nPosHora2]
								JC7->JC7_CODLOC	:= acols[n][nPosLoc] 
								JC7->JC7_CODPRE	:= acols[n][nPosPre] 
								JC7->JC7_ANDAR	:= acols[n][nPosAndar] 
								JC7->JC7_CODSAL	:= acols[n][nPosSal] 
								JC7->JC7_CODPRF	:= acols[n][nPosProf] 
								JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
								JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
								JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
								JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
								JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
								JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
								JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
								if lSubTur
									JC7->JC7_SUBTUR := acols[n][nPosSubTur]
								endif
								JC7->JC7_AULA := acols[n][nPosAula]
								
								JC7->( msUnlock() )
							Else
								If !JC7->(DbSeek( xFilial("JC7") + QRYJBE->NUMRA + QRY1->CURSO + QRY1->PERLET + QRY1->HABILI + QRY1->TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] + iif(lseq,cSeq,""))  )
									RecLock( "JC7", .T. ) 
				  					JC7->JC7_FILIAL	:= xFilial("JC7")
									JC7->JC7_NUMRA	:= QRYJBE->NUMRA
									JC7->JC7_CODCUR	:= QRY1->CURSO	
									JC7->JC7_PERLET	:= QRY1->PERLET
									JC7->JC7_HABILI	:= QRY1->HABILI
									JC7->JC7_TURMA	:= QRY1->TURMA
									JC7->JC7_DISCIP	:= acols[n][nPosDisc] 
								 	JC7->JC7_SITDIS	:= If(!Empty(QRY1->SITDIS),if(lDispensada, "003", QRY1->SITDIS), "010")
								    JC7->JC7_SITUAC	:= If(!Empty(QRY1->SITUAC),if(lDispensada, "8", QRY1->SITUAC) , "1")			
								    JC7->JC7_OUTCUR	:= QRY1->OUTCUR
									JC7->JC7_OUTPER	:= QRY1->OUTPER
									JC7->JC7_OUTHAB	:= QRY1->OUTHAB
									JC7->JC7_OUTTUR	:= QRY1->OUTTUR
									JC7->JC7_MEDFIM	:= if(lDispensada, JCO->JCO_MEDFIM, QRY1->MEDFIM)
									JC7->JC7_MEDANT	:= QRY1->MEDANT
									JC7->JC7_MEDCON	:= if(lDispensada, JCO->JCO_MEDCON, QRY1->MEDCON)
									JC7->JC7_DISDP	:= QRY1->DISDP
									JC7->JC7_SITDP	:= QRY1->SITDP
									JC7->JC7_BOLETO	:= QRY1->BOLETO
									JC7->JC7_DPBAIX	:= QRY1->DPBAIX
									JC7->JC7_CURDP	:= QRY1->CURDP
									JC7->JC7_PERDP	:= QRY1->PERDP
									JC7->JC7_HABDP	:= QRY1->HABDP
								 	JC7->JC7_TURDP	:= QRY1->TURDP
								  	JC7->JC7_CURORI	:= QRY1->CURORI
								 	JC7->JC7_PERORI	:= QRY1->PERORI
								   	JC7->JC7_HABORI	:= QRY1->HABORI
								   	JC7->JC7_TURORI	:= QRY1->TURORI
									JC7->JC7_DISORI	:= QRY1->DISORI
									JC7->JC7_SITORI	:= QRY1->SITORI
									JC7->JC7_CODINS	:= QRY1->CODINS
									JC7->JC7_ANOINS	:= QRY1->ANOINS
									JC7->JC7_DESMCO	:= QRY1->DESMCO
									if JC7->(FieldPos("JC7_SEQ")) > 0
										JC7->JC7_SEQ    := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
									endif
									JC7->JC7_DIASEM	:= str(dow(GDFieldGet("JD2_DATA",n)),1)
									JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
									JC7->JC7_HORA1	:= acols[n][nPosHora1] 
									JC7->JC7_HORA2	:= acols[n][nPosHora2]
									JC7->JC7_CODLOC	:= acols[n][nPosLoc] 
									JC7->JC7_CODPRE	:= acols[n][nPosPre] 
									JC7->JC7_ANDAR	:= acols[n][nPosAndar] 
									JC7->JC7_CODSAL	:= acols[n][nPosSal] 
									JC7->JC7_CODPRF	:= acols[n][nPosProf] 
									JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
									JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
									JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
									JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
									JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
									JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
									JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
									if lSubTur
										JC7->JC7_SUBTUR := acols[n][nPosSubTur]
									endif
									JC7->JC7_AULA := acols[n][nPosAula]
									
									JC7->( msUnlock() )
								Else 
									nCont := 0
									While JC7->( !EOF()  .And. 	JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA + JC7_DISCIP + JC7_CODLOC + JC7_CODPRE + JC7_ANDAR + JC7_CODSAL + JC7_DIASEM + JC7_HORA1 + iif(lSeq, JC7_SEQ, "")) == xFilial("JC7") + QRYJBE->NUMRA + QRY1->CURSO + QRY1->PERLET + QRY1->HABILI + QRY1->TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] + iif(lseq,cSeq,"")  
                                        nCont ++
                                    	JC7->( DbSkip() )
								    End  
								    If nCont == 1
								    	JC7->(DbSeek( xFilial("JC7") + QRYJBE->NUMRA + QRY1->CURSO + QRY1->PERLET + QRY1->HABILI + QRY1->TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] +iif(lseq,cSeq,""))  )
								    	RecLock( "JC7", .F. ) 
								    	JC7->JC7_DIASEM	:= str(dow(GDFieldGet("JD2_DATA",n)),1)
										JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
										JC7->JC7_HORA1	:= acols[n][nPosHora1] 
										JC7->JC7_HORA2	:= acols[n][nPosHora2]
										JC7->JC7_CODLOC	:= acols[n][nPosLoc] 
										JC7->JC7_CODPRE	:= acols[n][nPosPre] 
										JC7->JC7_ANDAR	:= acols[n][nPosAndar] 
										JC7->JC7_CODSAL	:= acols[n][nPosSal] 
										JC7->JC7_CODPRF	:= acols[n][nPosProf] 
										JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
										JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
										JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
										JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
										JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
										JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
										JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
										if lSubTur
											JC7->JC7_SUBTUR := acols[n][nPosSubTur]
										endif
										JC7->JC7_AULA := acols[n][nPosAula]
										
										JC7->( msUnlock() )
								    Endif
								Endif
							Endif
						Endif
				    Else
				    	If QRYJBE->SUBTUR == acols[n][nPosSubTur]
					    	nCont := 0
							While JC7->( !EOF()  .And. 	JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA + JC7_DISCIP + JC7_CODLOC + JC7_CODPRE + JC7_ANDAR + JC7_CODSAL + JC7_DIASEM + JC7_HORA1 + iif(lSeq, JC7_SEQ, "")) == xFilial("JC7") + QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] + iif(lseq,cSeq,"")  
	                                        nCont ++
	                                    	JC7->( DbSkip() )
						    End  
						    If nCont == 1
						    	JC7->(DbSeek( xFilial("JC7") + QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + acols[n][nPosDisc] + acols[n][nPosLoc] + acols[n][nPosPre] + acols[n][nPosAndar] + acols[n][nPosSal] + str(dow(GDFieldGet("JD2_DATA",n)),1) + acols[n][nPosHora1] + iif(lseq,cSeq,""))  )
						    	RecLock( "JC7", .F. ) 
						    	JC7->JC7_DIASEM	:= str(dow(GDFieldGet("JD2_DATA",n)),1)
								JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
								JC7->JC7_HORA1	:= acols[n][nPosHora1] 
								JC7->JC7_HORA2	:= acols[n][nPosHora2]
								JC7->JC7_CODLOC	:= acols[n][nPosLoc] 
								JC7->JC7_CODPRE	:= acols[n][nPosPre] 
								JC7->JC7_ANDAR	:= acols[n][nPosAndar] 
								JC7->JC7_CODSAL	:= acols[n][nPosSal] 
								JC7->JC7_CODPRF	:= acols[n][nPosProf] 
								JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
								JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
								JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
								JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
								JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
								JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
								JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
								if lSubTur
									JC7->JC7_SUBTUR := acols[n][nPosSubTur]
								endif
								JC7->JC7_AULA := acols[n][nPosAula]
								
								JC7->( msUnlock() )
						    Endif
						Endif
					Endif
					lNogrv := .F.	
					QRYJBE->(dbSkip())		
		   		End
		   		
		   		QRYJBE->( dbCloseArea() ) 
		   		If Select("QRY1")> 0
	   				QRY1->(Dbclosearea())   
				Endif
				
			Endif			 	
		   				
			// Gravacao do conteudo programatico (JAU)
			if JAU->( !dbSeek( xFilial("JAU")+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_CODDIS+JD2_TURMA+JD2_AULA ) ) )
				RecLock( "JAU", .T. )
				JAU->JAU_FILIAL	:= xFilial("JAU")
				JAU->JAU_CODCUR	:= JD2->JD2_CODCUR
				JAU->JAU_PERLET	:= JD2->JD2_PERLET
				JAU->JAU_HABILI	:= JD2->JD2_HABILI
				JAU->JAU_TURMA 	:= JD2->JD2_TURMA
				JAU->JAU_CODDIS	:= JD2->JD2_CODDIS
				JAU->JAU_ITEM  	:= JD2->JD2_AULA
				//Alteracao Bruno
				if lSTuJAU .and. lSubTur
					JAU->JAU_SUBTUR	:= JD2->JD2_SUBTUR
				endif
			else
				RecLock( "JAU", .F. )
			endif
	
			JAU->JAU_DATA   := JD2->JD2_DATA
			JAU->JAU_MATPRF := JD2->JD2_MATPRF
	
			MSMM( JAU->JAU_CODPRE, TamSX3("JAU_CPPREV")[1],, MSMM(JD2->JD2_MEMO1), 1,,, "JAU", "JAU_CODPRE" )
			MSMM( JAU->JAU_CODREA, TamSX3("JAU_CPREAL")[1],, MSMM(JD2->JD2_MEMO1), 1,,, "JAU", "JAU_CODREA" )
	
			JAU->( msUnlock() )
	
			// Gravacao dos materiais (JEG)
			JEG->( dbSetOrder(1) )	//JEG_FILIAL+JEG_CODCUR+JEG_PERLET+JEG_HABILI+JEG_TURMA+JEG_CODDIS+JEG_AULA+JEG_ITEM
	
			nItem := 0
			while ( nItem := aScan( aMatReal, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_AULA ) }, nItem+1 ) ) > 0
				for nItem2 := 1 to len( aMatReal[nItem][7] )
					if aTail( aMatReal[nItem][7][nItem2] )
						if JEG->( dbSeek( xFilial("JEG")+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_AULA )+aMatReal[nItem][7][nItem2][GDFieldPos("JEG_ITEM",aCposJEG)] ) )
							RecLock( "JEG", .F. )
							JEG->( dbDelete() )
							JEG->( msUnlock() )
						endif
					else
						if JEG->( !dbSeek( xFilial( "JEG" )+JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_AULA )+aMatReal[nItem][7][nItem2][GDFieldPos("JEG_ITEM",aCposJEG)] ) )
							RecLock( "JEG", .T. )
		 					JEG->JEG_FILIAL := xFilial("JEG")
	 						JEG->JEG_CODCUR := JD2->JD2_CODCUR
	 						JEG->JEG_PERLET := JD2->JD2_PERLET
	 						JEG->JEG_HABILI := JD2->JD2_HABILI
							JEG->JEG_TURMA  := JD2->JD2_TURMA
	 						JEG->JEG_CODDIS := JD2->JD2_CODDIS
		 					JEG->JEG_AULA   := JD2->JD2_AULA
						else
							RecLock( "JEG", .F. )
						endif
						
						for nItem3 := 1 to len( aCposJEG )
							JEG->( FieldPut( FieldPos( aCposJEG[nItem3][2] ), aMatReal[nItem][7][nItem2][nItem3] ) )
						next nItem3
						
						JEG->( msUnlock() )
					endif
				next nItem2
			end
		  End Transaction
		endif
	Endif	
next nItem4

if nOpc == 4 //Alteracao

	Ac180BtAlu(aDiscFalta, lNogrv)	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza os dados dos alunos que estao matriculados no cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Len(aDiscExc) > 0
		A180ExcJBL()
	Endif
	
	//Atualiza os dados do professor, caso tiver apontamento de notas e foi alterado o professor da disciplina	      
	cQuery := " SELECT JBR_FILIAL, JBR_CODCUR, JBR_PERLET, JBR_HABILI, JBR_TURMA, JBR_CODAVA, JBR_CODDIS, JBR_MATPRF " 
	If lSubTur
		cQuery += " ,JBR_SUBTUR " 
	EndIf 
	cQuery += "	FROM " + RetSqlName("JBR") 
	cQuery += "	WHERE JBR_FILIAL = '" + xFilial("JBR") + "' "
	cQuery += "	AND JBR_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += "	AND JBR_PERLET = '" + M->JBK_PERLET     + "' "
	cQuery += "	AND JBR_TURMA  = '" + M->JBK_TURMA        +"' "
	cQuery += "	AND JBR_HABILI = '" + M->JBK_HABILI     + "' "
	cQuery += "	AND D_E_L_E_T_ = ' '" 
	cQuery := ChangeQuery(cQuery)                
	If Select("QRYJBR") > 0
		QRYJBR->( DBCloseArea() )
	EndIf
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBR", .T., .T. )               
	 
	QRYJBR->( DBGotop() )
	While QRYJBR->( !Eof() )
		aProfs := {}
		
		//verifica quais os professores da disciplina
		cQuery := " SELECT DISTINCT JD2_MATPRF "
		cQuery += " FROM " + RetSqlName("JD2") 
		cQuery += " WHERE JD2_FILIAL = '" + xFilial("JD2") + "' "
		cQuery += "	AND JD2_CODCUR = '" + M->JBK_CODCUR    + "' "
		cQuery += "	AND JD2_PERLET = '" + M->JBK_PERLET    + "' "
		cQuery += "	AND JD2_TURMA  = '" + M->JBK_TURMA     +"' "
		cQuery += "	AND JD2_HABILI = '" + M->JBK_HABILI    + "' "   
		cQuery += "	AND JD2_CODDIS = '" + QRYJBR->JBR_CODDIS  + "' "   		
		If lSubTur
			cQuery += " AND JD2_SUBTUR = '" + 	QRYJBR->JBR_SUBTUR + "' " 
		EndIf 
		cQuery += "	AND D_E_L_E_T_ = ' '"  
		cQuery := ChangeQuery(cQuery)
		If Select("QRYPRF") > 0
			QRYPRF->( DBCloseArea() )
		EndIf
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYPRF", .T., .T. )      
		
		QRYPRF->( DBGotop() ) 		         
		QRYPRF->( dbEval( { || Aadd(aProfs, {JD2_MATPRF} ) } ) )  
		
		If Len(aProfs) > 0 .and.  aScan(aProfs, { |x| x[1] == QRYJBR->JBR_MATPRF } ) == 0
			
			//se nใo encontrar o professor na grade, atualiza o professor na jbr
			// pois o professor do apontamento nใo faz mais parte da grade
			cQuery := ""			
			cQuery := "UPDATE "  + RetSqlName("JBR") 
			cQuery += " SET JBR_MATPRF = '" + aProfs[1][1]+ "' "
			cQuery += " WHERE JBR_FILIAL = '" + xFilial("JBR") + "' "
			cQuery += "	AND JBR_CODCUR = '" + M->JBK_CODCUR + "' "
			cQuery += "	AND JBR_PERLET = '" + M->JBK_PERLET     + "' "
			cQuery += "	AND JBR_TURMA  = '" + M->JBK_TURMA        +"' "
			cQuery += "	AND JBR_HABILI = '" + M->JBK_HABILI     + "' "   
			cQuery += "	AND JBR_CODDIS = '" + QRYJBR->JBR_CODDIS     + "' "   			
			If lSubTur
				cQuery += " AND JBR_SUBTUR = '" + 	QRYJBR->JBR_SUBTUR + "' " 
			EndIf 
			cQuery += "	AND D_E_L_E_T_ = ' '" 
			TcSqlExec( cQuery   )
	   		TcSqlExec( "commit" )
			
			//atualiza o professor na jbs
			cQuery := ""
			cQuery := "UPDATE "  + RetSqlName("JBS") 
			cQuery += " SET JBS_MATPRF = '" + aProfs[1][1] + "' "
			cQuery += " WHERE JBS_FILIAL = '" + xFilial("JBS") + "' "
			cQuery += "	AND D_E_L_E_T_ = ' ' " 			
			cQuery += "	AND JBS_CODCUR = '" + M->JBK_CODCUR + "' "
			cQuery += "	AND JBS_PERLET = '" + M->JBK_PERLET     + "' "
			cQuery += "	AND JBS_TURMA  = '" + M->JBK_TURMA        +"' "
			cQuery += "	AND JBS_HABILI = '" + M->JBK_HABILI     + "' "   
			cQuery += "	AND JBS_CODDIS = '" + QRYJBR->JBR_CODDIS     + "' "   			
			cQuery += "	AND JBS_NUMRA IN ( SELECT DISTINCT JC7_NUMRA FROM " + RetSqlName("JC7")   
			cQuery += " WHERE JC7_FILIAL = '" + xFilial("JC7") + "' "
			cQuery += "	AND JC7_CODCUR = '" + M->JBK_CODCUR + "' "
			cQuery += "	AND JC7_PERLET = '" + M->JBK_PERLET     + "' "
			cQuery += "	AND JC7_TURMA  = '" + M->JBK_TURMA        +"' "
			cQuery += "	AND JC7_HABILI = '" + M->JBK_HABILI     + "' "   
			cQuery += "	AND JC7_DISCIP = '" + QRYJBR->JBR_CODDIS     + "' "   			
			If lSubTur
				cQuery += " AND JC7_SUBTUR = '" + 	QRYJBR->JBR_SUBTUR + "' " 
			EndIf    
			cQuery += "	AND D_E_L_E_T_ = ' ' ) " 			
			TcSqlExec( cQuery   )
	   		TcSqlExec( "commit" )
		
	    EndIf 
	    QRYPRF->( DBCloseArea() )            
		QRYJBR->( DbSkip() )
	EndDo
    QRYJBR->( DBCloseArea() ) 
    DBSelectArea("JD2") 
    
    cQuery:= " Select Distinct JBE_NUMRA NUMRA"
	cQuery+= " From "+RetSqlName("JBE")
	cQuery+= " Where JBE_FILIAL = '"+xFilial("JBE")+"' and"
	cQuery+= " JBE_CODCUR = '"+M->JBK_CODCUR+"' and" 
	cQuery+= " JBE_PERLET = '"+M->JBK_PERLET+"' and" 
	cQuery+= " JBE_HABILI = '"+M->JBK_HABILI+"' and" 
	cQuery+= " JBE_TURMA  = '"+M->JBK_TURMA +"' and" 
	cQuery+= " D_E_L_E_T_=' '"
	
	cQuery:= ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBE", .T., .T. ) 
		  		
	While QRYJBE->( !eof() )
       	
       	AC180ACOMP()
    	
    	QRYJBE->( DbSkip() )
	EndDo
    QRYJBE->( DBCloseArea() ) 

	//Ac180BtAlu(aDiscFalta, lNogrv)

endif


// Recalcula as vagas na JCE
ACM010Rec( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, M->JBK_HABILI )

// Exclusao do cabecalho
if 	nOpc == 5
	JBK->( dbSeek( xFilial("JBK")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) )
	RecLock( "JBK", .F. )
	JBK->( dbDelete() )
	JBK->( msUnlock() )
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ASubsบAutor  ณMicrosiga           บ Data ณ  07/22/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณX3_When para o impedir que o usuario informe data de aula   บฑฑ
ฑฑบ          ณsubstitutiva caso a aula original tenha sido realizada.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGrade de aulas diaria.                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC180ASubs()
Local lRet := .T.

If AllTrim(Upper(FunName())) == "ACAA180"
	If GdFieldGet("JD2_REALIZ",N) == "1"
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AVldSบAutor  ณMicrosiga           บ Data ณ  07/22/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC180AVldS()
Local aRepl    := {}
Local dDataSub
Local cRealiz  := ""
Local cNumIt   := ""
                    
If AllTrim(Upper(FunName())) == "ACAA180"
	If ReadVar() == "M->JD2_REALIZ"
		cRealiz := &(ReadVar())
		cNumIt  := GDFieldGet( "JD2_AULA",Len(aCols) )
	
		If GdFieldGet( "JD2_REALIZ", N ) == "2" .And. cRealiz != 2 .And. !Empty(GdFieldGet( "JD2_SUBST ", N ))
			aEval( aCols[n], {|aCols| AAdd( aRepl, aCols ) } )
			AAdd( aCols, Array(Len(aHeader)+1) )
			aEval( aRepl, {|aRepl,nCont| aCols[ Len( aCols ) ][nCont] := aRepl} )
			
			GDFieldPut( "JD2_AULA  ", StrZero(Val(cNumIt)+1,3,0), Len( aCols ) )
			GDFieldPut( "JD2_REALIZ", "1", Len( aCols ) )
			GDFieldPut( "JD2_SUBST ", CtoD(""), Len( aCols ) )
			GDFieldPut( "JD2_DATA  ", GdFieldGet( "JD2_SUBST ", N ), Len( aCols ) )
			
			oGet:oBrowse:Refresh()
		EndIf
	Else
		dDataSub := &(ReadVar())
		cNumIt   := GDFieldGet( "JD2_AULA",Len(aCols) )
		
		If GdFieldGet( "JD2_REALIZ", N ) == "2" .And. !Empty( dDataSub ) .And. Empty(GdFieldGet( "JD2_SUBST ", N ))
			aEval( aCols[n], {|aCols| AAdd( aRepl, aCols ) } )
			AAdd( aCols, Array(Len(aHeader)+1) )
			aEval( aRepl, {|aRepl,nCont| aCols[ Len( aCols ) ][nCont] := aRepl} )
			
			GDFieldPut( "JD2_AULA  ", StrZero(Val(cNumIt)+1,3,0), Len( aCols ) )
			GDFieldPut( "JD2_REALIZ", "1", Len( aCols ) )
			GDFieldPut( "JD2_SUBST ", CtoD(""), Len( aCols ) )
			GDFieldPut( "JD2_DATA  ", dDataSub, Len( aCols ) )
			
			oGet:oBrowse:Refresh()
		EndIf
	EndIf
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AMat บAutor  ณFernando Salvatori  บ Data ณ  04/08/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de conteudo x materiais realizados                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180AMat(nOpcao)
Local oDlg
Local aSize		:= MsAdvSize(,.F.,200)
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aBkpCols  := aClone( aCols )
Local aBkpHead  := aClone( aHeader )
Local nBkpN     := N
Local nX        := 0
Local bOk       := {|| IIf(AC180ASalva(nBkpN, aBkpCols, aBkpHead),oDlg:End(),Nil) }
Local aBkpGet   := aClone( aGets )
Local aBkpTela  := aClone( aTela )
Local aButtons  := {}

Private oGetDados

If Empty(GdFieldGet("JD2_CODDIS",nBkpN,,aBkpHead,aBkpCols)) .Or. Empty(GdFieldGet("JD2_AULA",nBkpN,,aBkpHead,aBkpCols))
	Return
EndIf

AAdd(aButtons,{ "NOVACELULA"    , {|| AC180ADesv() }, STR0004 , STR0005 })//"Desvincular Solicita็ใo de Material"//"Desvincular"
          
aHeader := {}
aCols   := {}
aGets   := {}
aTela   := {}
N       := 1

aHeader := aClone( aCposJEG )

RegToMemory( "JD2" , (nOpcao==3) )

For nX := 1 to Len( aBkpHead )
	M->&(aBkpHead[nX][2]) := GDFieldGet( aBkpHead[nX][2] , nBkpN ,,aBkpHead ,aBkpCols )
Next nX

If (nX := aScan( aMatReal, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == ;
						M->JBK_CODCUR+;
						M->JBK_PERLET+;
						M->JBK_HABILI+;
						M->JBK_TURMA+;
						GdFieldGet("JD2_CODDIS",nBkpN,,aBkpHead,aBkpCols)+;
						GdFieldGet("JD2_AULA",nBkpN,,aBkpHead,aBkpCols) })) > 0
						
	aCols := aClone( aMatReal[nX][7] )
Else
	AAdd( aCols, Array(Len(aHeader)+1) )
	For nX := 1 to Len( aHeader )
		If AllTrim(aHeader[nX][2]) == "JEG_ITEM"
			aCols[1][nX] := StrZero( 1, TamSX3("JEG_ITEM")[1],0 )
		Else
			aCols[1][nX] := CriaVar( aHeader[nX][2] )
		EndIf
	Next nX  
	aCols[1][Len(aHeader)+1] := .F.
EndIf            

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as dimensoes dos objetos.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd( aObjects, { 100, 60,.T.,.T. } )
AAdd( aObjects, { 100,100,.T.,.T. } )
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )

DEFINE MSDIALOG oDlg TITLE STR0002 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL//"Conte๚do x Materiais Realizados"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a Enchoice.                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oEnch     := MsMGet():New("JD2",3,1,,,,, aPosObj[1], , nOpc, , , , , , .T. )
oGetDados := MsNewGetDados():New(aPosObj[2][1],aPosObj[2][2],aPosObj[2][3],aPosObj[2][4],;
			 GD_INSERT+GD_DELETE+GD_UPDATE,"AC180ATdOk()",,"+JEG_ITEM",,,120,,,"AC180ADEL()",oDlg,aHeader,aCols)

ACTIVATE MSDIALOG oDlg ON INIT (CursorWait(),EnchoiceBar( oDlg, bOK, {|| oDlg:End() },,aButtons ),oGetDados:oBrowse:SetFocus(),CursorArrow()) CENTER

N       := nBkpN
aCols   := aClone( aBkpCols )
aHeader := aClone( aBkpHead )
aGets   := aClone( aBkpGet )
aTela   := aClone( aBkpTela )

Return                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ASalvบAutor  ณFernando Salvatori  บ Data ณ  08/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a gravacao dos dados em memoria (aMatReal)          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180ASalva(nBkpN, aBkpCols, aBkpHead)
Local nX := 0
Local lRet := AC180ATdOk()
                                       
If lRet
	If (nX := aScan( aMatReal, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == ;
							M->JBK_CODCUR+;
							M->JBK_PERLET+;
							M->JBK_HABILI+;
							M->JBK_TURMA+;
							GdFieldGet("JD2_CODDIS",nBkpN,,aBkpHead,aBkpCols)+;
							GdFieldGet("JD2_AULA",nBkpN,,aBkpHead,aBkpCols) })) > 0
							
		aMatReal[nX][7] := {}
		aMatReal[nX][7] := aClone( oGetDados:aCols )
	Else
		AAdd( aMatReal, {	M->JBK_CODCUR,;
							M->JBK_PERLET,;
							M->JBK_HABILI,;
							M->JBK_TURMA,;
							GdFieldGet("JD2_CODDIS",nBkpN,,aBkpHead,aBkpCols),;
							GdFieldGet("JD2_AULA",nBkpN,,aBkpHead,aBkpCols),;
							oGetDados:aCols } )
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ATdOkบAutor  ณFernando Salvatori  บ Data ณ  08/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que executa todas as validacoes da tela.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ATdOk()
Local nX   := 0
Local lRet := .T.
             
For nX := 1 to Len( aHeader )
	If X3Obrigat( Alltrim(aHeader[nX][2]) ) .And. Empty( oGetDados:aCols[oGetDados:nAt][nX] )
		Help(" ",1,"OBRIGAT")
		lRet := .F.
		Exit
	EndIf          
Next nX

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190ADesvบAutor  ณFernando Salvatori  บ Data ณ  08/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se possui solicitacao de material e desvincula.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180ADesv()
Local cNumSA  := GDFieldGet("JEG_NUMSA",oGetDados:nAt)    //Numero da Solicitacao ao Armazem
Local cItemSA := GDFieldGet("JEG_ITEMSA",oGetDados:nAt)   //Numero do Item ao Armazem
Local lRet    := .T.

//Verifico se o item possui solicita็ใo de material
If Empty( cNumSA + cItemSA )
	MsgStop(STR0006,STR0007)//"Nใo existe solicita็ใo de materiais para este material!"//"Aten็ใo"
	lRet := .F.
EndIf

If lRet .And. MsgYesNo(STR0008,STR0007)//"Aten็ใo"//"Deseja realmente excluir a Solicita็ใo de Materiais para o item selecionado?"
	dbSelectArea( "SCP" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "SCP" )+cNumSA+cItemSA )
		RecLock("SCP",.F.)
		dbDelete()
		MsUnlock()
	EndIf
	
	dbSelectArea( "JEG" )
	dbSetOrder( 1 )
	If dbSeek( cFilial + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + M->JD2_CODDIS + M->JD2_AULA + GDFieldGet("JEG_ITEM",oGetDados:nAt) )
		RecLock( "JEG", .F. )
		JEG_NUMSA  := ""
		JEG_ITEMSA := ""
		MsUnlock()
	EndIf

	oGetDados:aCols[oGetDados:nAt,GDFieldPos("JEG_NUMSA")]  := ""    //Numero da Solicitacao ao Armazem
	oGetDados:aCols[oGetDados:nAt,GDFieldPos("JEG_ITEMSA")] := ""   //Numero do Item ao Armazem
	oGetDados:Refresh()                   
	
	Alert(STR0009+cNumSA+STR0010,STR0007)//"Solicita็ใo numero "//" desvinculada !"//"Aten็ใo"
Else
	lRet := .F.
EndIf

Return lRet
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190ADesvบAutor  ณFernando Salvatori  บ Data ณ  08/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava outros campos necessarios na GetDados                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AGrvOut(nPosCols)
Local nX          := 0
Local cVar        := ""
Local cAliasMemo  := ""
Local cVar1       := ""

Default nPosCols  := 0

//Grava item
JD2->JD2_ITEM := aItensJD2[nPosCols]

If nOpc == 3
	If Type("aMemos") == "A"
		For nX := 1 to Len(aMemos)
			cVar := aCols[nPosCols,GDFieldPos(aMemos[nX][2]) ]
			cAliasMemo := IIf(Len(aMemos[nX]) == 3,aMemos[nX][3],Nil)
			MSMM(,TamSx3(aMemos[nX][2])[1],,cVar,1,,,"JD2",aMemos[nX][1],cAliasMemo)
		Next nX
	EndIf     
ElseIf nOpc == 4
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava os campos Memos Virtuais					  				  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Type("aMemos") == "A"
		For nX := 1 to Len(aMemos)
			cVar := aCols[nPosCols,GDFieldPos("JD2_CONTEU") ]
			cVar1:= aMemos[nX][1]
			cAliasMemo := If(len(aMemos[nX]) == 3,aMemos[nX][3],Nil)
			MSMM(&cVar1,TamSx3(aMemos[nX][2])[1],,cVar,1,,,"JD2",aMemos[nX][1],cAliasMemo)
		Next nX
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AVlSAบAutor  ณFernando Salvatori  บ Data ณ  09/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que verifica se existe solicitacao ao armazem, pois บฑฑ
ฑฑบ          ณ se existir, seu conteudo nao devera ser alterado           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AVlSA()
Local lRet    := .T.

If FunName() == "ACAA180"

	lRet := ( Empty(GDFieldGet("JEG_NUMSA",oGetDados:nAT) ))
	
	If !lRet 
		MsgStop( STR0011,STR0007 )//"O conteudo nใo poderแ ser alterado, pois existe uma Solicitacao de Material ao Armazem deste item. Serแ necessแrio primeiro desvincular o material."//"Aten็ใo"
	EndIF
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ADEL บAutor  ณFernando Salvatori  บ Data ณ  09/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida a exclusao do item.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ADEL()
Local lRet := .T.
Local cNumSA  := GDFieldGet("JEG_NUMSA",oGetDados:nAt)    //Numero da Solicitacao ao Armazem
Local cItemSA := GDFieldGet("JEG_ITEMSA",oGetDados:nAt)   //Numero do Item ao Armazem

If !lDel .And. !Empty( cNumSA + cItemSA )
	If MsgYesNo(STR0012,STR0007)//"Existe Solicita็ใo de Material vinculado a este item, para excluir o item, deve-se desvincular a solicita็ใo, confirma?"//"Aten็ใo"
		lRet := AC180ADesv()
	Else
		lRet := .F.
	EndIf
EndIf

lDel := !lDel

Return lRet

/* =====================================================================================
 
(...continuacao acaa180a )
As funcoes abaixo fazem parte do fonte acaa180a.prw da versใo 811 - fase 2
 
=======================================================================================*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180Help บAutor  ณRafael Rodrigues    บ Data ณ 23/Jul/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe uma janela de help para as formas de validacao.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAlteracao da Grade                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AHelp()
Local oDlgHlp,oGet,oBtn
Local cValidHlp := ""

cValidHlp += STR0022
cValidHlp += STR0023
cValidHlp += STR0024+CR+CR+CR
cValidHlp += STR0025+CR+CR
cValidHlp += STR0026
cValidHlp += STR0027
cValidHlp += STR0028+CR+CR+CR
cValidHlp += STR0029+CR+CR
cValidHlp += STR0030
cValidHlp += STR0031
cValidHlp += STR0032
cValidHlp += STR0033
cValidHlp += STR0034
cValidHlp += STR0035
cValidHlp += STR0036
cValidHlp += STR0037+CR+CR
cValidHlp += STR0038
cValidHlp += STR0039
cValidHlp += STR0040
cValidHlp += STR0041
cValidHlp += STR0042+CR+CR+CR
cValidHlp += STR0043+CR+CR
cValidHlp += STR0044
cValidHlp += STR0045
cValidHlp += STR0046
cValidHlp += STR0047
cValidHlp += STR0048+CR+CR
cValidHlp += STR0049
cValidHlp += STR0050

oDlgHlp := msDialog():Create()
oDlgHlp:cName := "oDlgHlp"
oDlgHlp:cCaption := STR0051
oDlgHlp:nLeft := 0
oDlgHlp:nTop := 0
oDlgHlp:nWidth := 608
oDlgHlp:nHeight := 504
oDlgHlp:lShowHint := .F.
oDlgHlp:lCentered := .T.

oGet := TMultiGet():Create(oDlgHlp)
oGet:cName := "oGet"
oGet:nLeft := 3
oGet:nTop := 3
oGet:nWidth := 594
oGet:nHeight := 438
oGet:lShowHint := .F.
oGet:lReadOnly := .T.
oGet:Align := 0
oGet:cVariable := "cValidHlp"
oGet:bSetGet := {|u| If(PCount()>0,cValidHlp:=u,cValidHlp) }
oGet:lVisibleControl := .T.
oGet:lWordWrap := .T.

oBtn := SButton():Create(oDlgHlp)
oBtn:cName := "oBtn"
oBtn:nLeft := 542
oBtn:nTop := 444
oBtn:nWidth := 52
oBtn:nHeight := 22
oBtn:lShowHint := .F.
oBtn:lReadOnly := .F.
oBtn:Align := 0
oBtn:lVisibleControl := .T.
oBtn:nType := 1
oBtn:bAction := {|| oDlgHlp:End() }

oDlgHlp:Activate()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180DelGDบAutor  ณIvan Morelatto Tore บ Data ณ 11/Nov/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se a aula podera ou nao ser deletada da grade de    บฑฑ
ฑฑบ          ณ aula diaria.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Validacao da Delecao da Aula                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ADelGD
Local lRet 		:= .T.
Local nRecJBL 	:= 0 
Local cItemAtu  := ""

If nOpc <> 2
	If ExistBlock("AC180ADel")
		lRet := ExecBlock("AC180ADel")
	Endif
	
	If lRet
		cItemAtu := AItemBtjd2( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, str(dow(GDFieldGet("JD2_DATA",n)),1),;
				          GDFieldGet("JD2_CODDIS",n), GDFieldGet("JD2_HORA1",n), Iif(lSubTur,GDFieldGet("JD2_SUBTUR",n),Space(4)),GDFieldGet("JD2_AULA",n),.T. )
				          
	 	nRecJBL := AC180AVlJBL(M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, str(dow(GDFieldGet("JD2_DATA",n)),1),;
				          GDFieldGet("JD2_CODDIS",n), GDFieldGet("JD2_HORA1",n), GDFieldGet("JD2_HORA2",n), Iif(lSubTur,GDFieldGet("JD2_SUBTUR",n),Space(4)),cItemAtu,.T.)
		
		JBL->(DbGoto(nRecJBL))
		AC180AAltGD(.F., Iif(!GdDeleted(n), .F., .T.), .F.)
	endif
Endif	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ATOK บAutor  ณRodrigo Fazan       บ Data ณ 23/08/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida todas as linhas digitadas no aCols                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180a                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ATOK(lDup,lSubst)

Local nCount 	:= 0
Local lRet	 	:= .F.
Local dData  	
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local cSubTur   := ""
Local nPSubTur  := 0  
Local nPosCoddis:= 0 
Local cDis      := ""
Local cTipGrd   := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
Local i         := 0 
Local j         := 0  
Local cDiscip	:= ""
Local cDiscFalta:= ""
Local cDisAnt   := ""
Local lExistNot := .f.
Local nCountNt  := 0
Local cAula     := ""
Local aConf	:= {} 
Local oDlgConf, oConf 
Local cDisAnte  := ""
Local cDiscSub  := ""
Local lReturn	:= .T.
Local cDiscAula	:= "" 
Local cDiscipli := ""
Local lVerApont := .F.
Local cTexto	:= ""
Local nX		:= 0  
Local lRetira	:= .T.
Local nPosDisc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"}) 
Local nPosLoc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})
Local nPosPre		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})
Local nPosAndar		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})
Local nPosSal		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})
Local nPosHora1		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"}) 
Local nPosProf		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
Local nPosAula		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"}) 
Local nPosHora2     := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})               
Local nPosSubTur    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"}) 
Local nPosData    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})
Local lTemFal		:= .F.
Local lTemNot		:= .F.
Local lAchou		:= .F.
Local aColsAux      := aClone(aCols)

Default lSubst  := .F.

If nOpc == 2 .Or. nOpc == 5
	Return .T.
Endif

CursorWait()
JAH->(dbSetOrder(1))
JAH->(dbSeek(xfilial("JAH")+M->JBK_CODCUR))
lGradeLiv := ( JAH->JAH_TIPO == "005" )

If lGradeLiv .And. Len(aCols) == 1 .And. Empty(GdFieldGet("JD2_DATA",1))
	Return .T. //Para cursos de grade livre, a gravacao pode ser sem aulas (pois os cursos serao feitos em outra grade)
Endif

lRet := .t.
If Len(aCols) == 1 .and. GdDeleted(Len(aCols))
	Help(" ", 1, "ACAA180_10")	//	Nenhum dia definido para aula neste curso
	lRet:= .F.
EndIf                       



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica para curso com apontamento de faltas mensal se ja existe falta apontada no mes informado ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("JAR")
DbSetOrder(1)
If lRet 
	For i := 1 to len(aCols)
		If lDup .And. !GDDeleted(i) 
			JBD->(dbSetOrder(1))
			If JBD->(dbSeek(xfilial("JBD")+ acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODHOR"})]))
		    	If JBD->JBD_TURNO <> M->JBK_TURNO 
		    		Msginfo("Existem datas de aula com horแrio diferente do turno do curso")
		    		return .F.
		    	EndIf
		    Endif 
		    
		    JAS->( dbSetOrder(2) )
	   		If JAS->(!dbSeek(xFilial("JAS")+M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})])) 
	   	   		Msginfo("Existem datas de aula com disciplinas que nใo pertencem ao curso e periodo.")
		    	return .F.
		    EndIf	
		   
		    lRet := AC180AVldDt(acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})])
		    If !lRet
		        return .F.	
		    Endif
		Endif
		 
		If acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] == "1"  .Or. GDDeleted(i) .Or. nOpc == 3

	    	If !GDDeleted(i)
	    	   	lRet := AC180ALOK(.T., "OK", i, i == Len(aCols), lSubst, @cTexto) 
	    	Else
	    		lRet := .T.
	    	Endif
	    	If !lRet
	    		If lSubst
	    			MsgInfo("Existe conflito para estแ data, escolha outra data para substitui็ใo")
	    			ACols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBST"})] := GDFieldGet("JD2_SUBST",i)	//AColsAnt[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBST"})]
	    			M->JD2_SUBST := GDFieldGet("JD2_SUBST",i)
	    			//ACols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] := "1" 
	    			acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] := "2"
	    			Exit
	    	   	Endif		
	       		aAdd(aConf,AClone(acols[i]))
	       		aConf[Len(Aconf)][len(aheader)+1]:=ctexto
	   	
	       	Endif	
		    
		   
			
			If lRet .And. !GdDeleted(i)//Por fim, verifica se o cadastro de salas foi cumprido.
				If !ExistCpo("JA5",GdFieldGet("JD2_CODLOC",i)+ GdFieldGet("JD2_CODPRE",i)+GdFieldGet("JD2_ANDAR",i)+GdFieldGet("JD2_CODSAL",i), 1)
					lRet := .F.
					Exit
				Endif
			Elseif !lRet
				Loop
			Endif	
			lRet := .t.	
			dData  	:= aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]		
			JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
		
			nPosCoddis := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})
			cAula      := aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})]		
			if nPosCoddis > 0
				cDis      := aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})]
				if lSubTurma
					If aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})] != "    "
						cSubTur := aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})]
					else
						cSubTur := "    "
					endif
				endif
			endif
		   	If Len(aColsAnt) >= i 
		   		If acols[i][nPosAula]+dtos(acols[i][nPosData])+acols[i][nPosHora1]+acols[i][nPosHora2]+acols[i][nPosCoddis]+ acols[i][nPosProf]<>;
	   		 	acolsAnt[i][nPosAula]+dtos(acolsAnt[i][nPosData])+acolsAnt[i][nPosHora1]+acolsAnt[i][nPosHora2]+acolsAnt[i][nPosCoddis]+ acolsAnt[i][nPosProf]
		   			lVerApont := .T.
		   		Endif
		   	Else
		   		lVerApont := .T.
		   	Endif
		   	
			If lVerApont
			
				cQuery := "SELECT "
				cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
				cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
				If lSubTurma
					cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT "
				Else
					cQuery +=", JCG.JCG_DATA DAT "
				Endif
				If JCG->(FieldPos("JCG_ITEM")) > 0  
					cQuery +=", JCG.JCG_ITEM ITEM "
				EndIf
				cQuery +="FROM  "+RetSQLName("JCG")+" JCG "
				cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "
				cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "
				cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
				cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
				cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
				cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
				cQuery += "and JCG.JCG_DISCIP  = '" + cDis + "' "
				cQuery += "and JCG.JCG_DATA    = '" + Dtos(dData) + "' "
				If lSubTurma
					cQuery += "and JCG.JCG_SUBTUR   = '" +cSubTur+ "' "
				Endif 
				//cQuery += "and JCG.JCG_ITEM    = '" +cAula+ "' "	
				
				cQuery := ChangeQuery(cQuery)
				If Select("QRB") > 0
					QRB->( dbCloseArea() )
				Endif
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)
				
				If !Empty("QRB")
					QRB->(dbgotop())
					While QRB->( !eof() )
						If cTipGrd == '2' .or. JAR->JAR_APFALT == '1' // grade diaria
							If  SubStr(QRB->DAT,1,6) == SubStr(DTOS(dData),1,6)
								If JCG->(FieldPos("JCG_ITEM")) > 0   
									If QRB->ITEM  == cAula
										lRet := .F.
									EndIf
								Else
									lRet := .F.
								EndIf	
							Endif
						Else
							If JAR->JAR_APFALT == '2' // mensal
								If  Month(dData) == Val(SubStr(QRB->DAT,5,2))
									lRet := .F.
								Endif
							Else
								// por periodo letivo e avaliacao
								lRet := .F.
							EndIf
						EndIf
						QRB->( Dbskip() )
					End
				Endif		
				QRB->( dbCloseArea() )
				////////////////////////////////////////////////// 
				//Verifica se existem apontamentos de Notas para posteriormente incluir mensagem ao usuแrio
				cQuery2 := " SELECT * "
				cQuery2 += "    FROM "+retsqlname("JBR")+" JBR "
				cQuery2 += "   WHERE JBR.JBR_FILIAL='"+xfilial("JBR")+"' "
				cQuery2 += "     AND JBR.D_E_L_E_T_=' ' "           
				cQuery2 += "     AND JBR.JBR_CODCUR='"+M->JBK_CODCUR+"' "
				cQuery2 += "     AND JBR.JBR_PERLET='"+M->JBK_PERLET+"' "
				cQuery2 += "     AND JBR.JBR_HABILI='"+M->JBK_HABILI+"' "
				cQuery2 += "     AND JBR.JBR_TURMA ='"+M->JBK_TURMA+"' "
				cQuery2 += "     AND JBR.JBR_CODDIS='"+cDis+"' "
				If lSubTurma
					cQuery2 += "     AND JBR.JBR_SUBTUR='"+cSubTur+"' "
				endif
				cQuery2 := ChangeQuery(cQuery2)
				If Select("QRBNT") > 0
					QRBNT->( dbCloseArea() )
				Endif
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),"QRBNT", .F., .T.)
				QRBNT->( dbEval( {|| nCountNt++ } ) )
				
				QRBNT->( dbgotop() )
				if QRBNT->( !eof() )
					if nCountNt > 0 
						lExistNot := .t.
						If GdDeleted(i) .OR. If(Len(aColsAnt) >= i,If(lSubTurma,acolsAnt[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})] <> acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})],.F.), .F.)
					   		lRet 	  := .f.
					   		acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] := "2" 
					   	Endif	
					endif	          
				endif
				QRBNT->( dbCloseArea() )
				//////////////////////////////////////////////////		
				If !lRet 
					if cDisAnt != cDis
						cDiscFalta += alltrim(cDis)
						cDisAnt := cDis			
						cDiscFalta += " Data: "+substr(Dtos(dData),7,2)+"/"+substr(Dtos(dData),5,2)+"/"+substr(Dtos(dData),1,4)+ Chr(13)+Chr(10)
						Aadd( aDiscFalta, { m->jbk_codcur,m->jbk_perlet,m->jbk_habili,m->jbk_turma,cDis,dData,;
							aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})],;
							aCols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})] } )
					   	If Len(aColsAnt) >= i 
							If ValType(acolsAnt[i]) != "U"
								acols[i] := aClone(acolsAnt[i])
							EndIf
						Endif					
					endif	
				Endif
			Endif 
			If lSubst
  				Exit
   		   	Endif  
   		 
		Endif
			
	next i
Endif 
If lRet 
	//essa valida็ใo, verifica se existe pelo menos 1 aula da disciplina na grade que tenha apontamento de faltas ou notas

	cQuery := "SELECT "
	cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
	cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
	If lSubTurma
		cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT  "
	Else
		cQuery +=", JCG.JCG_DATA DAT "
	Endif
	If JCG->(FieldPos("JCG_ITEM")) > 0  
		cQuery +=", JCG.JCG_ITEM ITEM "
	EndIf
	If JCG->(FieldPos("JCG_MATPRF")) > 0  
		cQuery +=", JCG.JCG_MATPRF MATPRF "
	EndIf
	cQuery +="FROM  "+RetSQLName("JCG")+" JCG "
	cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "
	cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "
	cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
	cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
	cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
	cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
				
	cQuery := ChangeQuery(cQuery)
	If Select("QRB") > 0
		QRB->( dbCloseArea() )
	Endif
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)

	If !Empty("QRB")
		QRB->(dbgotop())
		While QRB->( !eof() )
			lTemFal := .T.
			lAchou := .F.
			For j:= 1 To Len(aColsAux)
				If !aColsAux[j][Len(aHeader)+1]
					cDis :=  aColsAux[j][nPosDisc]
					dData  :=  aColsAux[j][nPosData]
					cAula :=  aColsAux[j][nPosAula]
					
					If QRB->DISCIP == cDis   .and. Iif(lSubturma,QRB->SUBTUR == aColsAux[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})], .T. ) 
	
						If cTipGrd == '2' 
							If JAR->JAR_APFALT == '1' 
								If  SubStr(QRB->DAT,1,6) == SubStr(DTOS(dData),1,6) 
										If JCG->(FieldPos("JCG_ITEM")) > 0   
											If QRB->ITEM  == cAula
												lAchou := .T.
												Exit
											EndIf
										Else
											lAchou := .T.
											Exit
										EndIf	
								EndIf	
							Else
								If JAR->JAR_APFALT == '2' // mensal
									If  Month(dData) == Val(SubStr(QRB->DAT,5,2))
										lAchou := .T.
										Exit
									Endif
								Else
									// por periodo letivo e avaliacao
									lAchou := .T.
									Exit
								EndIf
							EndIf
						EndIf										
					EndIf
				EndIf	
			Next j 
			
			If !lAchou
				lRet := .F.
				cDiscFalta := QRB->DISCIP			
				cDiscFalta += " Data: "+substr(QRB->DAT,7,2)+"/"+substr(QRB->DAT,5,2)+"/"+substr(QRB->DAT,1,4)+ Chr(13)+Chr(10)
				Aadd( aDiscFalta, { m->jbk_codcur,m->jbk_perlet,m->jbk_habili,m->jbk_turma,cDis,dData,iif(lJCGMatprf,QRB->MATPRF,""),cAula } )
				
			EndIf
			QRB->( Dbskip() )
		EndDo
	Endif		
	QRB->( dbCloseArea() )
	
	
	//Verifica se existem apontamentos de Notas para posteriormente incluir mensagem ao usuแrio
	cQuery2 := " SELECT * "
	cQuery2 += "    FROM "+retsqlname("JBR")+" JBR "
	cQuery2 += "   WHERE JBR.JBR_FILIAL='"+xfilial("JBR")+"' "
	cQuery2 += "     AND JBR.D_E_L_E_T_=' ' "           
	cQuery2 += "     AND JBR.JBR_CODCUR='"+M->JBK_CODCUR+"' "
	cQuery2 += "     AND JBR.JBR_PERLET='"+M->JBK_PERLET+"' "
	cQuery2 += "     AND JBR.JBR_HABILI='"+M->JBK_HABILI+"' "
	cQuery2 += "     AND JBR.JBR_TURMA ='"+M->JBK_TURMA+"' "
	cQuery2 := ChangeQuery(cQuery2)
	If Select("QRBNT") > 0
		QRBNT->( dbCloseArea() )
	Endif
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),"QRBNT", .F., .T.)
	
	QRBNT->( dbgotop() )
	While QRBNT->( !eof() )
		lTemNot := .T.
		lAchou := .F.
		For j:= 1 To Len(aColsAux)
			If !aColsAux[j][Len(aHeader)+1]
				cDis := aColsAux[j][nPosDisc]		
				If QRBNT->JBR_CODDIS == cDis .and. Iif(lSubturma,QRBNT->JBR_SUBTUR == aColsAux[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})], .T. )
	            	lAchou := .T.
	            	Exit	    
	            EndIf
			EndIf	            
		Next j
		If !lAchou
			lRet := .F.
			cDiscFalta := QRBNT->JBR_CODDIS
			lExistNot := .T. 
			Aadd( aDiscFalta, { m->jbk_codcur,m->jbk_perlet,m->jbk_habili,m->jbk_turma,cDis,dData,QRBNT->JBR_MATPRF,cAula } )

		EndIf
		QRBNT->( dbskip() ) 
	EndDo
	QRBNT->( dbclosearea() )
	
	
EndIf
If Len(aConf) > 0  .And. !Empty( aConf[1][1] )
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta a janela para exibicao dos conflitosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG oDlgConf TITLE "Conflitos" FROM 00,00 TO 250,700 PIXEL
		If lSubTurma
	   		@ 15,05 LISTBOX oConf Fields HEADER "Aula", "Data","Hora de", "Hora At้", "Disciplina", "Desc. Disc.","Professor" ,"Nome Prof." , "Sub-Turma", "Local","Desc. Local" ,"Predio","Desc. Predio" ,"Andar", "Sala","Desc. Sala", "Observa็ใo"  SIZE 340,100 NOSCROLL OF oDlgConf PIXEL
	 		
			oConf:aColSizes := { 30, 30, 30, 100,30,30,30 }
			oConf:SetArray( aConf )
			oConf:bLine := { ||{aConf[oConf:nAt, nPosAula],; // Aula
			aConf[oConf:nAt, nPosData],; // Data
			aConf[oConf:nAt, nPosHora1],; // Hora1 
			aConf[oConf:nAt, nPosHora2],; // Hora2
			aConf[oConf:nAt, nPosDisc],;   // Disciplina
			aConf[oConf:nAt, nPosDisc+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosProf],;   // Professor
			aConf[oConf:nAt, nPosProf+1],;  // Descri็ใo 
			aConf[oConf:nAt, nPosSubtur],;	 //  Subturma 
			aConf[oConf:nAt, nPosLoc],;   // Local
			aConf[oConf:nAt, nPosLoc+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosPre],;  // Predio 
			aConf[oConf:nAt, nPosPre+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosAndar],;   // Andar
			aConf[oConf:nAt, nPosSal],;  // Sala
			aConf[oConf:nAt, nPosSal+1],;//  Descri็ใo
			aConf[oConf:nAt, len(aheader)+1]} } // obs
		Else
	 		@ 15,05 LISTBOX oConf Fields HEADER "Aula", "Data","Hora de", "Hora At้", "Disciplina", "Desc. Disc.","Professor" ,"Nome Prof." , "Local","Desc. Local" ,"Predio","Desc. Predio" ,"Andar", "Sala","Desc. Sala", "Observa็ใo"  SIZE 340,100 NOSCROLL OF oDlgConf PIXEL
	 		
	 		oConf:aColSizes := { 30, 30, 30, 100,30,30,30 }
			oConf:SetArray( aConf )
			oConf:bLine := { ||{aConf[oConf:nAt, nPosAula],; // Aula
			aConf[oConf:nAt, nPosData],; // Data
			aConf[oConf:nAt, nPosHora1],; // Hora1 
			aConf[oConf:nAt, nPosHora2],; // Hora2
			aConf[oConf:nAt, nPosDisc],;   // Disciplina
			aConf[oConf:nAt, nPosDisc+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosProf],;   // Professor
			aConf[oConf:nAt, nPosProf+1],;  // Descri็ใo 
			aConf[oConf:nAt, nPosLoc],;   // Local
			aConf[oConf:nAt, nPosLoc+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosPre],;  // Predio 
			aConf[oConf:nAt, nPosPre+1],;   // Descri็ใo
			aConf[oConf:nAt, nPosAndar],;   // Andar
			aConf[oConf:nAt, nPosSal],;  // Sala
			aConf[oConf:nAt, nPosSal+1],;//  Descri็ใo
			aConf[oConf:nAt, len(aheader)+1]} } // obs
		Endif
		ACTIVATE MSDIALOG oDlgConf ON INIT EnchoiceBar(oDlgConf, { || lRet := .F., /*AC180AMCor(aConf,oConf),*/oDlgConf:End() },{ || lRet := .F., oDlgConf:End() }) CENTER
Endif		
If lRet .And. !lSubSt

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTratamento para verificar se foi deixado alguma aula para disciplina que tenha subturmaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If lSubTurma
		For i := 1 to len(aCols) 
			If !Empty(acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})]) .AND. !acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})] $ cDiscip
				cDiscip += acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})]+ ";" 
				cDiscipli := acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})]
				For j := 1 to len(aCols) 
					If acols[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})] == cDiscipli .AND. Empty(acols[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})])
		               	lReturn := .F.
		               	cDiscAula += acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})] + " Aula: " + acols[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})] + Chr(13)+Chr(10)
		   			Endif
		   			   				
		   		next j
		   	   	If !lReturn 
				 	if cDisAnte <> cDiscipli
						cDiscSub += alltrim(cDiscAula)+ Chr(13)+Chr(10)
						cDisAnte := cDiscipli	
						lRet 	 := .F.	 
					endif
	   			Endif 
	   			lReturn	 	:= .T.
	   			cDiscAula 	:= ""	 		 
		   Endif  
		   
		 Next i 
	 
		 if !lRet
		 	Msginfo("A(s) seguinte(s) disciplina(s) possui(em) aula(s) com Sub-Turma nใo preenchida(s): "+ Chr(13)+Chr(10) + cDiscSub) 
		 	Return lRet
		 Endif
	Endif
	 lRet :=	ACA180ACAR()  
Endif          


                
if len(aDiscFalta) > 0 .And. !lSubst
	if !lExistNot
		MsgInfo("Existe apontamento de faltas para as seguintes Disciplinas:"+ Chr(13)+Chr(10)+"Nใo serแ possํvel efetuar altera็๕es nas Disciplinas mencionadas nas respectivas Datas:"+ Chr(13)+Chr(10)+"Disciplina: " + cDiscFalta,"Importante" )
		aDiscFalta:= {}
	else
		MsgInfo("Existem apontamentos de Faltas/Notas. "+ Chr(13)+Chr(10)+"Nใo serแ possํvel efetuar altera็๕es nas Disciplinas mencionadas nas respectivas Datas:" +Chr(13)+Chr(10)+"Disciplina: " + cDiscFalta,"Importante" )
		aDiscFalta:= {}
	endif

endif
CursorArrow()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ AC180ALOK บ Autor ณ Rodrigo Fazan      บ Data ณ 23/08/2005 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se a aula podera ou nao ser deletada da grade de    บฑฑ
ฑฑบ          ณ aula diaria.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Validacao da Delecao da Aula                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ALOK(lConfirma, cOrigem, nLin, lVldCarga, lSubst, cTexto)

Local lRet    		:= .T.
Local nCount        := 0  
Local lSemi 		:= .T.
Local lReturn		:= .F. 
Local nPosDisc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"}) 
Local nPosLoc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})
Local nPosPre		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})
Local nPosAndar		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})
Local nPosSal		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})
Local nPosHora1		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})  
Local nPosHora2		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})
Local nPosProf		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
Local nPosAula		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"}) 
Local nPosData      := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})               
Local nPosSubTur    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"}) 
Local nPosSubst   	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBST"}) 
Local nPosMatprf   	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})    
Local lVldPrf  		:= GetMV("MV_ACPRFHR", .F.)
Local lVerOutgd     := GetNewPar("MV_ACVERGD", .F.)
Local cQuery		:= ""
Local lSubTurma 	:= !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )


Default lConfirma	:= .F.



nLin	:= If( ValType( nLin ) == "N", nLin, n )

// verifica se a data nao esta num periodo de eventos do calendario academico
lRet := AC180AVlCal( If (!lSubst,GDFieldGet("JD2_DATA", nLin),M->JD2_SUBST), M->JBK_CODCUR , M->JBK_PERLET )

if lRet
	lRet := AC180AVldHr() // valida horario
Endif	
For nCount := 1 to Len(acols)
	if nCount <> If(!lSubst,nLin,n) .And. !GDDeleted(nCount) 
		lSemi := (!AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR,GDFieldGet("JD2_CODDIS",If(!lSubst,nLin,n)),"", .T. ) .OR. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, GDFieldGet("JD2_CODDIS",nCount),"", .T. )) .and. AC180Obrig( GDFieldGet("JD2_CODDIS",nCount) ) .and. AC180Obrig( GDFieldGet("JD2_CODDIS",If(!lSubst,nLin,n)) )
		If lSemi
	   		lReturn:= ACConflit(GDFieldGet("JD2_HORA1", If(!lSubst,nLin,n)),GDFieldGet("JD2_HORA2",If(!lSubst,nLin,n)),GDFieldGet("JD2_HORA1",nCount),GDFieldGet("JD2_HORA2", nCount),,,If (!lSubst,GdFieldget("JD2_DATA",nLin),M->JD2_SUBST),If (!lSubst,GdFieldget("JD2_DATA",nLin),M->JD2_SUBST),GdFieldget("JD2_DATA",nCount),GdFieldget("JD2_DATA",nCount),.t.,"","") .And. Iif(lSubTur, GdFieldget("JD2_SUBTUR",If(!lSubst,nLin,n)) == GdFieldget("JD2_SUBTUR",nCount), .T.) .And. AllTrim(acols[If(!lSubst,nLin,n)][nPosLoc] + acols[If(!lSubst,nLin,n)][nPosPre] + acols[If(!lSubst,nLin,n)][nPosAndar] + acols[If(!lSubst,nLin,n)][nPosSal] ) == AllTrim( acols[nCount][nPosLoc] + acols[nCount][nPosPre] + acols[nCount][nPosAndar] + acols[nCount][nPosSal])                             
	   		If lReturn
	   	   		cTexto := " Conflito de disciplina e Horแrio"
	   	 	Endif
	    Endif  
	    
    
	    If AllTRim( dtoc(If ( !lSubst,acols[nLin][nPosData],M->JD2_SUBST))+ acols[If(!lSubst,nLin,n)][nPosHora1] + acols[If(!lSubst,nLin,n)][nPosHora2]+ acols[If(!lSubst,nLin,n)][nPosLoc] + acols[If(!lSubst,nLin,n)][nPosPre] + acols[If(!lSubst,nLin,n)][nPosAndar] + acols[If(!lSubst,nLin,n)][nPosSal] )== AllTrim( dtoc(acols[nCount][nPosData])+ acols[nCount][nPosHora1] + acols[nCount][nPosHora2]+ acols[nCount][nPosLoc] + acols[nCount][nPosPre] + acols[nCount][nPosAndar] + acols[nCount][nPosSal])
	    	If acols[If(!lSubst,nLin,n)][nPosDisc] <> acols[nCount][nPosDisc]
	    		lReturn := .T. 
	    		cTexto := " Conflito de Discplinas com o Local, data e horแrio."
	    	Endif
	    Endif 
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ ฟ
		//ณConflita o professorณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ ู

	    If AllTRim( dtoc(If ( !lSubst,acols[nLin][nPosData],M->JD2_SUBST))+ acols[If(!lSubst,nLin,n)][nPosHora1] + acols[If(!lSubst,nLin,n)][nPosHora2])== AllTrim( dtoc(acols[nCount][nPosData])+ acols[nCount][nPosHora1] + acols[nCount][nPosHora2])
	    	If acols[If(!lSubst,nLin,n)][nPosMatprf] == acols[nCount][nPosMatprf] .AND. lVldPrf 
	    		If acols[If(!lSubst,nLin,n)][nPosLoc] + acols[If(!lSubst,nLin,n)][nPosPre] + acols[If(!lSubst,nLin,n)][nPosAndar] + acols[If(!lSubst,nLin,n)][nPosSal] <> acols[nCount][nPosLoc] + acols[nCount][nPosPre] + acols[nCount][nPosAndar] + acols[nCount][nPosSal]
	    			lReturn := .T.
	    			cTexto := " Conflito de professor "
	    		Endif
	    	Endif
	    Endif	
	    		
	Endif
	if lReturn
		lret:= .F.
   		exit
 	Endif
next nCount

If lVerOutgd  .AND. !lReturn

	cQuery := "SELECT "
	cQuery += "Count(JD2.JD2_ITEM )TOT "
	cQuery +="FROM  "+RetSQLName("JD2")+" JD2 "
	cQuery += "WHERE JD2.D_E_L_E_T_ <> '*' "
	cQuery += "and JD2.JD2_FILIAL  = '" + xFilial("JD2") +"' "
	If !lSubst
		cQuery += "and JD2.JD2_DATA    = '" + dTos(acols[nLin][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]) + "' "
	Else
		cQuery += "and JD2.JD2_DATA    = '" + dTos(M->JD2_SUBST) + "' "
	Endif				
	cQuery += "and JD2.JD2_HORA1   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})] + "' " 
	cQuery += "and JD2.JD2_CODLOC   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})] + "' "
	cQuery += "and JD2.JD2_CODPRE   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})] + "' "
	cQuery += "and JD2.JD2_ANDAR   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})] + "' "
	cQuery += "and JD2.JD2_CODSAL   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})] + "' "
	If lMSSQL
		cQuery += "and JD2.JD2_CODCUR + JD2.JD2_PERLET + JD2.JD2_HABILI + JD2.JD2_TURMA   <> '" + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + "' "
	Else
		cQuery += "and JD2.JD2_CODCUR || JD2.JD2_PERLET || JD2.JD2_HABILI || JD2.JD2_TURMA   <> '" + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + "' "
	Endif
		
	If lSubTurma
		cQuery += "and JD2.JD2_SUBTUR   = '" + acols[If(!lSubst,nLin,n)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})] + "' "
	Endif 
			
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRBLOC", .F., .T.)
	
	If QRBLOC->TOT > 0 
		lRet := .F.  
		cTexto := " Conflito de Local, data e horแrio com outras grades "
	Endif
	
	
	
	QRBLOC->( dbCloseArea() )

Endif

Return lRet                                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AVlCalบAutor  ณEduardo de Souza    บ Data ณ  19/Dez/05 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o dia de aula informado na grade diaria nao eh บฑฑ
ฑฑบ          ณ um dia nao letivo (feriado, recesso, etc)                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACA180                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AVlCal( dDataAula, cCodCur, cPerlet )
Local lRet 		:= .T.		//Variavel de retorno da funcao. .T.: validacao OK
Local cQuery	:= ""		//String para montagem da consulta SQL
Local aArea   	:= GetArea()//Estabelece uma area padrao

cQuery := "SELECT COUNT(JBV_COD) TOTAL "
cQuery += "  from "+RetSQLName("JBV")+" JBV, "
cQuery += "       "+RetSQLName("JAR")+" JAR  "
cQuery += " WHERE JBV.JBV_FILIAL = '" + xFilial("JBV") + "'"
cQuery += " AND   JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JBV.JBV_COD = JAR.JAR_CALACA"
cQuery += " AND JBV.JBV_ANOLET = JAR.JAR_ANOLET"
cQuery += " AND JBV.JBV_PERLET = JAR.JAR_PERLET"
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "'"
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "'"
cQuery += " AND '" + DTOS( dDataAula ) + "' BETWEEN JBV.JBV_DTINI AND JBV.JBV_DTFIM"
cQuery += " AND JBV.D_E_L_E_T_ = ' '"
cQuery += " AND JAR.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

If TRB->TOTAL > 0 //Existe eventos cadastrados no calendario academico neste dia
	Aviso(STR0001,STR0083,{"OK"}) //"Grade de Aulas Diaria"###""Nesta data estao previstos outros tipos de eventos informados no Calendario Academico do Curso Vigente."
	lRet := .F.
Endif

TRB->( dbCloseArea() )
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180CarVtบAutora ณSolange Zanardi     บ Data ณ  19/Dez/05  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ao replicar a grade devemos carregar os campos virtuais    บฑฑ
ฑฑบ          ณ a utiliza็ใo do CriaVar nใo funcionava adequadamente       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180CarVt()
Local nFor	:= 0
Local nFor2	:= 0

For nFor := 1 To Len(aHeader)
	For nFor2 := 1 To Len(aCols)
		If aHeader[nFor][2] == "JD2_DDISCI"
			aCols[nFor2][nFor] := Posicione("JAE",1,xFilial("JAE") + GDFieldGet( "JD2_CODDIS" , nFor2 ) ,"JAE_DESC")
		ElseIf aHeader[nFor][2] == "JD2_NOME"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPRF" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME2"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR2" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME3"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR3" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME4"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR4" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME5"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR5" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME6"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR6" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME7"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR7" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_NOME8"
			aCols[nFor2][nFor] := Posicione("SRA",1,xFilial("SRA") + GDFieldGet( "JD2_MATPR8" , nFor2 ) ,"RA_NOME")
		ElseIf aHeader[nFor][2] == "JD2_DLOCAL"
			aCols[nFor2][nFor] := Posicione("JA3",1,xFilial("JA3") + GDFieldGet( "JD2_CODLOC" , nFor2 ) ,"JA3_DESLOC")
		ElseIf aHeader[nFor][2] == "JD2_DPREDI"
			aCols[nFor2][nFor] := Posicione("JA4",1,xFilial("JA4") + GDFieldGet( "JD2_CODLOC" , nFor2 ) + GDFieldGet( "JD2_CODPRE" , nFor2 ) ,"JA4_DESPRE")
		ElseIf aHeader[nFor][2] == "JD2_DSALA"
			aCols[nFor2][nFor] := Posicione("JA5",1,xFilial("JA5") + GDFieldGet( "JD2_CODLOC" , nFor2 ) + GDFieldGet( "JD2_CODPRE" , nFor2 ) + GDFieldGet( "JD2_ANDAR" , nFor2 ) + GDFieldGet( "JD2_CODSAL" , nFor2 ) ,"JA5_DESCSA")
		EndIf
	Next nFor2     
Next nFor

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบRotina    ณ AC180CarHr บAutorบ Bruno Lopes Malafaia บ Data บ 19/09/06  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Verifica Carga Horaria	                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function AC180ACarHr( aCargaHr )

Local aDifCarga	:= {}
Local aDifCarga2:= {}
Local lCargaOK  := .F.
Local lDifCarga := .F.
Local lRet      := .T.	// Conteudo de retorno
Local nB
Local nCargaTotal := 0
Local nDecCarga := TamSX3("JAS_CARGA")[2]
Local nRet
Local oDifCarga
Local oDlgCarga
              
JAR->( dbSetOrder(1) )
JAR->( dbSeek(xFilial("JAR") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI ) )
nCargaTotal := JAR->JAR_CARGA

For nB := 1 To Len(aCargaHr)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se a carga horaria de cada disciplina foi ultrapassada.          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAS->( dbSetOrder(2) )		// Curso + Periodo Letivo + Disciplina
	If JAS->( !dbSeek(xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + aCargaHr[nB][1]) )


		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se a disciplina ้ equivalente.                                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JC8->(dbSetOrder(1))
		JC8->(dbSeek(xFilial("JC8") + aCargaHr[nB][1]))

		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
				Exit
			EndIf
			JC8->(dbSkip())
		EndDo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se a disciplina ้ equivalente.                                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JC8->(dbSetOrder(2))
		JC8->(dbSeek(xFilial("JC8") + aCargaHr[nB][1]))

		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
				Exit
			EndIf
			JC8->(dbSkip())
		EndDo
	EndIf
    If lSubTur
		aAdd( aDifCarga, { aCargaHr[nB][1], Round( JAS->JAS_CARGA, nDecCarga ), Round( aCargaHr[nB][2], nDecCarga ),aCargaHr[nB][3]  } )
	Else
		aAdd( aDifCarga, { aCargaHr[nB][1], Round( JAS->JAS_CARGA, nDecCarga ), Round( aCargaHr[nB][2], nDecCarga ) } )     
	EndIf

	
	lDifCarga := lDifCarga .or. Round( aCargaHr[nB][2], nDecCarga ) <> Round( JAS->JAS_CARGA, nDecCarga )
	lRet      := lRet .and. ( GetMv("MV_CARGAEX") == "S" .or. Round( aCargaHr[nB][2], nDecCarga ) <= Round( JAS->JAS_CARGA, nDecCarga ) )
Next nB

If ExistBlock( "AC180AVL" )// Ponto de entrada para validar se a disciplina ultrapassar a carga horแria.
	For nB := 1 To Len(aDifCarga)
		If 	( aDifCarga[nB][3]) > ( aDifCarga[nB][2] )
			aAdd( aDifCarga2, { (aDifCarga[nB][1]), ( aDifCarga[nB][2]),( aDifCarga[nB][3]) } )
		Endif
	Next nB                                              
	lRet :=	ExecBlock( "AC180AVL",.F., .F., {aDifCarga2} )  	                                            
Endif

If lDifCarga .And. lRet

	CursorArrow()
	nRet := Aviso( "Cargas Horแrias", "A carga horใria alocada na grade difere da carga horแria informada no curso.", if( lRet, {"Confirmar", "Voltar", "Detalhar"}, {"Voltar", "Detalhar"} ), 2 )
	nRet += if( lRet, 0, 1 )
	lRet := lRet .and. nRet <> 2
	
	if nRet == 3

		aSort( aDifCarga,,,{|x,y| x[1] < y[1]} )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta a janela para exibicao dos conflitosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG oDlgCarga TITLE "Cargas Horแrias" FROM 00,00 TO 250,700 PIXEL
		If lSubTur
			@ 15,05 LISTBOX oDifCarga Fields HEADER "Disciplina", "Descri็ใo", "Horas Previstas", "Horas Alocadas", "Sub-Turma" SIZE 340,100 NOSCROLL OF oDlgCarga PIXEL
			
			oDifCarga:aColSizes := { 50, 160, 45, 30,20 }
			oDifCarga:SetArray( aDifCarga )
			oDifCarga:bLine := { ||{aDifCarga[oDifCarga:nAt, 1],;   // Disciplina
			Alltrim( Posicione("JAE",1,xFilial("JAE")+aDifCarga[oDifCarga:nAt, 1],"JAE_DESC") ),;   // Descri็ใo
			aDifCarga[oDifCarga:nAt, 2],;   // Horas Previstas
			aDifCarga[oDifCarga:nAt, 3] ,; // Horas Alocadas
			aDifCarga[oDifCarga:nAt, 4] } }// Subturma
		Else
			@ 15,05 LISTBOX oDifCarga Fields HEADER "Disciplina", "Descri็ใo", "Horas Previstas", "Horas Alocadas" SIZE 340,100 NOSCROLL OF oDlgCarga PIXEL
			
			oDifCarga:aColSizes := { 50, 160, 45, 30,20 }
			oDifCarga:SetArray( aDifCarga )
			oDifCarga:bLine := { ||{aDifCarga[oDifCarga:nAt, 1],;   // Disciplina
			Alltrim( Posicione("JAE",1,xFilial("JAE")+aDifCarga[oDifCarga:nAt, 1],"JAE_DESC") ),;   // Descri็ใo
			aDifCarga[oDifCarga:nAt, 2],;   // Horas Previstas
			aDifCarga[oDifCarga:nAt, 3] } } // Horas Alocadas
		Endif
		
		ACTIVATE MSDIALOG oDlgCarga ON INIT EnchoiceBar(oDlgCarga, { || lCargaOK := .T., oDlgCarga:End() },{ || oDlgCarga:End() }) CENTER
		
		lRet := lRet .and. lCargaOK
	endif
endif
		
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบRotina    ณ AddCargaHr บAutorบ Bruno Lopes Malafaia บ Data บ 19/09/06  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Adiciona/Soma Carga horaria                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AddCargaHr( aCargaHr, cCodDis, cHora1, cHora2, cSubtur )

Local nCarga
Local lExiste	:= .F.
           
for nCarga := 1 to Len(aCargaHr)
	if aCargaHr[nCarga][1] == cCodDis .AND. If(lSubTur, aCargaHr[nCarga][3] == cSubtur,.T.)
		aCargaHr[nCarga][2] += ACHoras(M->JBK_CODCUR, cHora1, cHora2,,M->JBK_PERLET,M->JBK_HABILI)
		lExiste	:= .T.
	endif
next nCarga

If !lExiste 
	If lSubTur
   		aAdd(aCargaHr, {cCodDis,  ACHoras(M->JBK_CODCUR, cHora1, cHora2,,M->JBK_PERLET,M->JBK_HABILI),cSubtur})
 	Else
 		aAdd(aCargaHr, {cCodDis,  ACHoras(M->JBK_CODCUR, cHora1, cHora2,,M->JBK_PERLET,M->JBK_HABILI)})
 	Endif
EndIf

Return aCargaHr


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบRotina    ณ AjustaSX   บAutorบ Fernando Amorim      บ Data บ 27/Jun/08 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Para validar campos e cria็๕es de consultas                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

SX3->( dbSetOrder(2) )
if SX3->( dbSeek("JD2_CODLOC") ) .and. SX3->X3_F3 <> "J45"
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'J45'
	SX3->( msUnlock() )
endif   
If lSubTur
	if SX3->( dbSeek("JD2_SUBTUR") ) .and. SX3->X3_WHEN <> " "
		RecLock("SX3", .F.)
		SX3->X3_WHEN := " "
		SX3->( msUnlock() )
	endif
EndIf

if SX3->( dbSeek("JD2_CODPRE") ) .and. SX3->X3_F3 <> "J46"
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'J46'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JD2_ANDAR") ) .and. SX3->X3_F3 <> "J47"
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'J47'
	SX3->( msUnlock() )
endif

SX7->( dbSetOrder(1) )            
SX7->( dbSeek( "JD2_CODLOC") )
While SX7->(!Eof()) .And. ALLTRIM(SX7->X7_CAMPO) == "JD2_CODLOC"
	If Alltrim(SX7->X7_CDOMIN) $ "JD2_CODPRE;JD2_DPREDI;JD2_ANDAR;JD2_DSALA"
		If RecLock("SX7",.F.)
			SX7->(DbDelete())
			SX7->(MsUnlock())
		Endif
	Endif
	SX7->(DbSkip())	
End
                        
//alterado valida็ใo do campo dos professores, para permitir deixar em branco, para posterior defini็ใo
//Bops 121554 . Karen Honda
if SX3->( dbSeek("JD2_MATPRF") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPRF")),.T.,AC180VlPr(M->JD2_MATPRF) .and. A180AMdPrf() .And. AC180AAltGD(.F., .F., .T.))'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPRF")),.T.,AC180VlPr(M->JD2_MATPRF) .and. A180AMdPrf() .And. AC180AAltGD(.F., .F., .T.))'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR2") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR2")),.T.,AC180VlPr(M->JD2_MATPR2) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR2")),.T.,AC180VlPr(M->JD2_MATPR2) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR3") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR3")),.T.,AC180VlPr(M->JD2_MATPR3) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR3")),.T.,AC180VlPr(M->JD2_MATPR3) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR4") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR4")),.T.,AC180VlPr(M->JD2_MATPR4) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR4")),.T.,AC180VlPr(M->JD2_MATPR4) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR5") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR5")),.T.,AC180VlPr(M->JD2_MATPR5) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR5")),.T.,AC180VlPr(M->JD2_MATPR5) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR6") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR6")),.T.,AC180VlPr(M->JD2_MATPR6) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR6")),.T.,AC180VlPr(M->JD2_MATPR6) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR7") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR7")),.T.,AC180VlPr(M->JD2_MATPR7) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR7")),.T.,AC180VlPr(M->JD2_MATPR7) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JD2_MATPR8") ) .and. SX3->X3_VALID <> 'IiF(EMPTY(GetMemVar("JD2_MATPR8")),.T.,AC180VlPr(M->JD2_MATPR8) .and. A180AMdPrf())'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IiF(EMPTY(GetMemVar("JD2_MATPR8")),.T.,AC180VlPr(M->JD2_MATPR8) .and. A180AMdPrf())'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JD2_CODDIS") ) .and. SX3->X3_VALID <> "A180ExtCPO() .And. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "A180ExtCPO() .And. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JD2_CODHOR") ) .and. SX3->X3_VALID <> "ExistCPO('JBD',M->JD2_CODHOR,2) .and. AC180AVldHr() .And. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "ExistCPO('JBD',M->JD2_CODHOR,2) .and. AC180AVldHr() .And. AC180AAltGD(.F., .F., .T.)"
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JD2_DATA") ) .and. SX3->X3_VALID <> "AC180AVldDt() .And. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180AVldDt() .And. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif
If lSubTur
	if SX3->( dbSeek("JD2_SUBTUR") ) .and. SX3->X3_VALID <> "AC180AAltGD(.F., .F., .T.)"
		RecLock("SX3",.F.)
		SX3->X3_VALID := "AC180AAltGD(.F., .F., .T.)"
		SX3->X3_WHEN  := ""
		SX3->( msUnlock() )
	endif  
EndIf

if SX3->( dbSeek("JD2_CODLOC") ) .and. SX3->X3_VALID <> "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif 
if SX3->( dbSeek("JD2_CODPRE") ) .and. SX3->X3_VALID <> "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif 

if SX3->( dbSeek("JD2_ANDAR") ) .and. SX3->X3_VALID <> "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif 

if SX3->( dbSeek("JD2_CODSAL") ) .and. SX3->X3_VALID <> "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180VerL() .and. AC180AAltGD(.F., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif 
 
if SX3->( dbSeek("JD2_SUBST") ) .and. SX3->X3_VALID <> "AC180AVldDt() .And. AC180AAltGD(.T., .F., .T.)"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "AC180AVldDt() .And. AC180AAltGD(.T., .F., .T.)"
	SX3->X3_WHEN  := ""
	SX3->( msUnlock() )
endif   

if SX3->( dbSeek("JD2_SUBST") ) .and. SX3->X3_WHEN <> "AC180AVSUB() "
	RecLock("SX3",.F.)
	SX3->X3_WHEN  := "AC180AVSUB()"
	SX3->( msUnlock() )
endif  


if SX3->( dbSeek("JD2_REALIZ") ) .and. SX3->X3_WHEN <> "AC180AVREA() "
	RecLock("SX3",.F.)
	SX3->X3_WHEN  := "AC180AVREA()"
	SX3->( msUnlock() )
endif 


 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConsulta padrใo para Predioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


SXB->( dbSetOrder(1))
IF !(SXB->( dbSeek("J81") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Predio"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA4"   
		SXB->XB_WCONTEM	:= "JA4"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Local + predio"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		MsUnlock()  
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Cod. Local"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA4->JA4_CODLOC"
		SXB->XB_WCONTEM	:= "JA4->JA4_CODLOC"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Cod.Predio"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA4->JA4_CODPRE"
		SXB->XB_WCONTEM	:= "JA4->JA4_CODPRE"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "03"
		SXB->XB_DESCRI	:= "Descricao"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA4->JA4_DESPRE"
		SXB->XB_WCONTEM	:= "JA4->JA4_DESPRE"
		MsUnlock()
			
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "JA4->JA4_CODPRE"
		SXB->XB_WCONTEM	:= "JA4->JA4_CODPRE"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= "JA4->JA4_DESPRE"
		SXB->XB_WCONTEM	:= "JA4->JA4_DESPRE"
		MsUnlock()
		 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "6"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= '#AcSXBFil("JA4", "J81")'
		SXB->XB_WCONTEM	:= '#AcSXBFil("JA4", "J81")'
		MsUnlock() 
	                                                                                                                                                                                                             
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= 'ACA180BFIL()'
		SXB->XB_WCONTEM	:= 'ACA180BFIL()'
		MsUnlock()
		 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J81"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= 'ACA180BFIL()'
		SXB->XB_WCONTEM	:= 'ACA180BFIL()'
		MsUnlock()
	End Transaction
EndIf

IF !(SXB->( dbSeek("J82") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Andar"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5"   
		SXB->XB_WCONTEM	:= "JA5"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		MsUnlock()  
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Cod. Local"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODLOC"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODLOC"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Cod.Predio"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODPRE"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODPRE"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "03"
		SXB->XB_DESCRI	:= "Andar"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_ANDAR"
		SXB->XB_WCONTEM	:= "JA5->JA5_ANDAR"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "04"
		SXB->XB_DESCRI	:= "Codigo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODSAL"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODSAL"
		MsUnlock() 
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "05"
		SXB->XB_DESCRI	:= "Descri็ใo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_DESCSA"
		SXB->XB_WCONTEM	:= "JA5->JA5_DESCSA"
		MsUnlock()
			
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "JA5->JA5_ANDAR"
		SXB->XB_WCONTEM	:= "JA5->JA5_ANDAR"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= "JA5->JA5_CODSAL"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODSAL"
		MsUnlock()   
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "03" 
		SXB->XB_COLUNA	:= "05"
		SXB->XB_CONTEM	:= "JA5->JA5_DESCSA"
		SXB->XB_WCONTEM	:= "JA5->JA5_DESCSA"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "6"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= '#AcSXBFil("JA5", "J82")'
		SXB->XB_WCONTEM	:= '#AcSXBFil("JA5", "J82")'
		MsUnlock() 
	                                                                                                                                                                                                             
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= 'ACA180BFIL()'
		SXB->XB_WCONTEM	:= 'ACA180BFIL()'
		MsUnlock()
		 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J82"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= 'ACA180BFIL()'
		SXB->XB_WCONTEM	:= 'ACA180BFIL()'
		MsUnlock()
	End Transaction 
Endif	
IF !(SXB->( dbSeek("J83") ))
   	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Andar"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5"   
		SXB->XB_WCONTEM	:= "JA5"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		MsUnlock()  
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Cod. Local"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODLOC"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODLOC"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Cod.Predio"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODPRE"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODPRE"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "03"
		SXB->XB_DESCRI	:= "Andar"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_ANDAR"
		SXB->XB_WCONTEM	:= "JA5->JA5_ANDAR"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "04"
		SXB->XB_DESCRI	:= "Codigo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_CODSAL"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODSAL"
		MsUnlock() 
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "05"
		SXB->XB_DESCRI	:= "Descri็ใo da Sala"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JA5->JA5_DESCSA"
		SXB->XB_WCONTEM	:= "JA5->JA5_DESCSA"
		MsUnlock()
			
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "JA5->JA5_CODSAL"
		SXB->XB_WCONTEM	:= "JA5->JA5_CODSAL"
		MsUnlock()   
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= "JA5->JA5_DESCSA"
		SXB->XB_WCONTEM	:= "JA5->JA5_DESCSA"
		MsUnlock()
		
				Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J83"
		SXB->XB_TIPO	:= "6"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= '#AcSXBFil("JA5", "J83")'
		SXB->XB_WCONTEM	:= '#AcSXBFil("JA5", "J83")'
		MsUnlock() 
	    
	End Transaction 
Endif

IF !(SXB->( dbSeek("J84") ))
   	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J84"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "RE"
		SXB->XB_DESCRI	:= "Professor"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "SX5"   
		SXB->XB_WCONTEM	:= "SX5"
		MsUnlock()
	   
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J84"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= ""
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "AC560SXB()"   
		SXB->XB_WCONTEM	:= "AC560SXB()"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J84"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "SRA->RA_MAT"
		SXB->XB_WCONTEM	:= "SRA->RA_MAT"
		MsUnlock()
		
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J84"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= "SRA->RA_NOME"
		SXB->XB_WCONTEM	:= "SRA->RA_NOME"
		MsUnlock()     
	 End Transaction 
Endif  


SX3->(DbSetOrder(2))
if SX3->( dbSeek("JD2_REALIZ") ) .and. SX3->X3_VALID <> "AC180VDT()"
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'AC180VDT()'
	SX3->( msUnlock() )
endif   

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ AC180AVlJBLบAutorบ Cristina S. Souza    บ Data บ 17/04/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se a grade corrente esta cadastrada na tabela JBL บฑฑ
ฑฑบ          ณ Se estiver,retorna seu R_E_C_N_O, caso contrario retorna 0 บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Numerico													  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A													  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AC180AVlJBL(cCodcur, cPerlet, cHabili, cTurma, cDiaSem, cCoddis, cHora1, cHora2, cSubTur, cItem,lDel, lNovaJD2)

Local cQuery := ""
Local nRet	 := 0    

default cItem := Space(tamsx3("jbl_item")[1]) 
Default lDel  := .F. // informa se veio da fun็ใo que verifica se pode deletar a linha do acols   
Default lNovaJD2 := .F.
If  !lDel  .AND. !lNovaJD2
	cDiaSem := Alltrim(str(dow(cDiaSem),1))  
Endif

cQuery := " SELECT JBL.R_E_C_N_O_ RECJBL "
cQuery += " FROM "
cQuery += RetSqlName("JBL")+ " JBL," +RetSqlName("JD2")+ " JD2"
cQuery += " WHERE "
cQuery += " JBL_FILIAL = '"+xFilial("JBL")+"' AND"
cQuery += " JD2_FILIAL = '"+xFilial("JD2")+"' AND"              
cQuery += " JBL_CODCUR = JD2_CODCUR AND"
cQuery += " JBL_PERLET = JD2_PERLET AND"
cQuery += " JBL_HABILI = JD2_HABILI AND"
cQuery += " JBL_TURMA  = JD2_TURMA  AND"
cQuery += " JBL_DIASEM = JD2_DIASEM AND"
cQuery += " JBL_CODDIS = JD2_CODDIS AND"
cQuery += " JBL_HORA1  = JD2_HORA1  AND"
cQuery += " JBL_HORA2  = JD2_HORA2  AND"
cQuery += " JBL_CODCUR = '"+cCodcur+"' AND"
cQuery += " JBL_PERLET = '"+cPerlet+"' AND"
cQuery += " JBL_HABILI = '"+cHabili+"' AND"
cQuery += " JBL_TURMA  = '"+cTurma+"'  AND"
cQuery += " JBL_CODDIS = '"+cCoddis+"' AND"
cQuery += " JBL_DIASEM = '"+cDiaSem+"' AND"
cQuery += " JBL_HORA1  = '"+cHora1+"' AND" 
cQuery += " JBL_HORA2  = '"+cHora2+"' AND"
cQuery += " JBL_ITEM   = '"+cItem+"' AND" 
if lSubTur
	cQuery += " JBL.JBL_SUBTUR = JD2.JD2_SUBTUR AND"
	cQuery += " JBL.JBL_SUBTUR = '"+cSubTur+"'  AND"
endif
cQuery += " JD2.D_E_L_E_T_ = ' ' AND"
cQuery += " JBL.D_E_L_E_T_ = ' '    "
	     
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYGRD", .T., .T. )

If QRYGRD->(!Eof())
	nRet := QRYGRD->RECJBL
Endif

QRYGRD->(DbCloseArea()) 
DbSelectArea("JA2")

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ AC180AAltGD บAutorบ Eduardo de Souza     บ Data บ 19/04/07 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza os dados do array para posterior atualizacao na   บฑฑ
ฑฑบ          ณ JC7                                                        บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Numerico													  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A													  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AAltGD(lALT) 
Local nPosData      := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"}) 
Local j 			:= 0
Local lRet          := .T.
Local cAula			:= "0"     
Local lSubst		:= .T.  

DEFAULT lAlt := .T.

DbSelectarea("JD2")      

acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] := "1" 



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida aula substitutivaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 4 .And. !IsInCallStack("AC180ADELGD")   
	If acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] == "2" .And. lAlt
		If acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] == "2" .AND. !Empty(M->JD2_SUBST) 
			 lRet := AC180ATOK(.F.,lSubst)
			 If lRet
			 	 Aadd(aCols,aClone(acols[n]))
				 For j := 1 to Len(aCols)
				 	If Val(ACols[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})]) > Val(cAula)
				 		cAula := ACols[j][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})]
				 	Endif
				 next j
				 cAula := Soma1(cAula) 	
				 ACols[Len(aCols)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})] := cAula
				 ACols[Len(aCols)][nPosData]:= M->JD2_SUBST  
				 ACols[Len(aCols)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] := "1"  
				 ACols[Len(aCols)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBST"})] := CriaVar("JD2_SUBST") 
				 acols[Len(aCols)][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})]  := "1"
			Endif
			DbSelectarea("JD2")
			lRet := .T.	                              
			 
		Endif
	Endif	
ElseIf IsInCallStack("AC180ADELGD") .And. aCols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] == "2"
	If GdDeleted(n)
		MsgInfo("Nใo ้ permitida a exclusใo de uma aula substituida") 
   		aCols[n,Len(aHeader)+1]:=.F.  
   		acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] := "2"   
   		oGet:oBrowse:Refresh()
   	Endif
Endif
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ AC180Aulas บAutorบ Eduardo de Souza     บ Data บ 19/04/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณ Monta um array com as aulas da grade diaria, onde permite- บฑฑ
ฑฑบ          ณ -se ou nao a edicao do campo JD2_CODDIS / JD2_SUBTUR       บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Numerico													  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A													  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180Aulas(cAula)
Local nPosAula	:= 0
If nOpc <> 4
	Return .T.
Endif

nPosAula := aScan(aAulas, { |x| x == cAula })

Return nPosAula == 0

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ A180ExcJBL บAutorบ Eduardo de Souza     บ Data บ 04/05/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณRealiza a exclusao da JBL para itens nao utilizados         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Numerico													  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A													  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A180AExcJBL()
Local aAreaJBL	:= GetArea()
Local nCont		:= 0
Local nInd		:= 0

JBL->(DbSetOrder(15)) //JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_CODDIS+JBL_SUBTUR
For nCont := 1 To Len(aDiscExc)
	If JBL->(DbSeek(xFilial("JBL")+aDiscExc[nCont,1])) //Localiza e faz um loop, pois a chave nao contempla horario
		While JBL->(!Eof()) .And. JBL->(JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_CODDIS)+Iif(lSubTur,JBL->JBL_SUBTUR, Space(TamSx3("JBE_TURMA")[1])) == xFilial("JBL")+aDiscExc[nCont,1]
			If A180JD2Qtd(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, Iif(lSubTur,JBL->JBL_SUBTUR, Space(TamSx3("JBE_TURMA")[1])))
				For nInd := 1 To Len(aDisGrdB)
					If aDisGrdB[nInd, 1] == JBL->JBL_CODDIS
						aGrdB[aDisGrdB[nInd, 2], 14] := ""
					Endif
				Next nInd
				RecLock("JBL", .F.)
				JBL->(DbDelete())
				JBL->(MsUnlock())
			Endif
			JBL->(DbSkip())
		End
	Else //Todas as disciplinas foram excluidas
		For nInd := 1 To Len(aDisGrdB)
			aGrdB[aDisGrdB[nInd, 2], 14] := ""
		Next nInd
	Endif
Next nCont

RestArea(aAreaJBL)

Return

 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ A180JD2Qtd บAutorบ Eduardo de Souza     บ Data บ 04/05/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณVerifica o total de itens da JD2, para poder excluir realmenบฑฑ
ฑฑบ          ณou nao a JBL                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Numerico													  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A													  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A180JD2Qtd(cCodCur, cPerlet, cHabili, cTurma, cCodDis, cDiaSem, cHora1, cHora2, cSubTur)
Local cQuery := ""
Local nTotal := 0

cQuery := "SELECT COUNT(*) TOTAL FROM "
cQuery += RetSQLName("JD2")
cQuery += " WHERE JD2_FILIAL = '" + xFilial("JD2") + "'"
cQuery += "   AND JD2_CODCUR = '" + cCodCur + "'"
cQuery += "   AND JD2_PERLET = '" + cPerlet + "'"
cQuery += "   AND JD2_HABILI = '" + cHabili + "'"
cQuery += "   AND JD2_TURMA  = '" + cTurma  + "'"
cQuery += "   AND JD2_CODDIS = '" + cCodDis + "'"
cQuery += "   AND JD2_DIASEM = '" + cDiaSem + "'"
cQuery += "   AND JD2_HORA1  = '" + cHora1  + "'"
//cQuery += "   AND JD2_HORA2  = '" + cHora2  + "'"
If lSubTur
	cQuery += "   AND JD2_SUBTUR = '" + cSubTur + "'"
Endif
cQuery += "   AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJD2", .T., .T. )

If QRYJD2->(!Eof())
	nTotal := QRYJD2->TOTAL
Endif
QRYJD2->(DbCloseArea())
DbSelectArea("JA2")

Return nTotal == 0


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA180AMdPrfบAutor  ณDenis D. Almeida    บ Data ณ  17/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua tratamento relativo a mudana็a de professores na Gra-บฑฑ
ฑฑบ          ณde Diแria                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A180AMdPrf()

local lRet 		:= .t.
local cProfess  := GDFieldGet("JD2_MATPRF",n)

cProfAnt := cProfess

return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAItemBtjd2บAutor  ณDenis D. Almeida    บ Data ณ  03/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPegando item na tabela jd2 para posterior atualiza็ใo de jblบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AItemBtjd2( cCodcur, cPerlet, cHabili, cTurma, cDiaSem, cCoddis, cHora1, cSubTur, cAulajd2, lDel, lNovaJD2 )

local cQuery   := ""
local cItemjd2 := "" 

Default lDel 	 := .F. // informa se veio da fun็ใo que verifica se pode deletar a linha do acols   
Default lNovaJD2 := .F.  

If  !lDel .And. !lNovaJD2
	cDiaSem := Alltrim(str(dow(cDiaSem),1))  
Endif

cQuery := " select distinct	"
cQuery += " 	jd2.jd2_codcur,	"
cQuery += " 	jd2.jd2_perlet,	"
cQuery += " 	jd2.jd2_habili,	"
cQuery += " 	jd2.jd2_turma,	"
cQuery += " 	jd2.jd2_coddis,	"
cQuery += " 	jd2.jd2_matprf,	"
cQuery += " 	jd2.jd2_data,	"
cQuery += " 	jd2.r_e_c_n_o_,	"
cQuery += " 	jd2.jd2_item,	"
cQuery += " 	jd2.jd2_diasem,	"
cQuery += " 	jd2.jd2_aula	"
cQuery += "    from "+retsqlname("jd2")+" jd2	"
cQuery += "   where jd2.jd2_filial = '"+xfilial("JD2")+"'	"
cQuery += "     and jd2.d_e_l_e_t_ = ' '	"
cQuery += "     and jd2.jd2_codcur = '"+cCodcur+"'	"
cQuery += "     and jd2.jd2_perlet = '"+cPerlet+"'	"
cQuery += "     and jd2.jd2_habili = '"+cHabili+"'	"
cQuery += "     and jd2.jd2_turma  = '"+cTurma+"'	"
cQuery += "     and jd2.jd2_coddis = '"+cCoddis+"'	"
cQuery += "     and jd2.jd2_diasem = '"+cDiaSem+"'	"
cQuery += "     and jd2.jd2_hora1  = '"+cHora1+"'	"
    if lsubtur	
		cQuery += " and jd2.jd2_subtur = '"+cSubTur+"' "
	endif     
cQuery += "     and jd2.jd2_aula in ('"+cAulajd2+"')	"
cQuery += " order by	"
cQuery += " jd2.jd2_diasem,	"
cQuery += " jd2.jd2_item	"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJD2", .T., .T. )

QRYJD2->( dbgotop() )
while QRYJD2->( !eof() ) 
	cItemjd2 := QRYJD2->jd2_item
	QRYJD2->( dbskip() )
End

QRYJD2->( dbCloseArea() ) 
dbSelectArea("JA2")

return cItemjd2      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc180AlJBLบAutor  ณDenis D. Almeida    บ Data ณ  08/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEFetua compatibiliza็ใo de JD2 e JBL                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac180AlJBL()

local cQuery 	 := "" 
local cQuery2 	 := ""

cQuery := " select "
cQuery += " 	jbl.jbl_codcur, "
cQuery += " 	jbl.jbl_perlet, "
cQuery += " 	jbl.jbl_habili, "
cQuery += " 	jbl.jbl_turma, "
cQuery += " 	jbl.jbl_coddis, "
cQuery += " 	jbl.jbl_matprf, "
cQuery += " 	jbl.jbl_diasem, "
cQuery += " 	jbl.jbl_hora1, "
cQuery += " 	jbl.jbl_hora2, "
cQuery += " 	jbl.r_e_c_n_o_, "
cQuery += " 	jbl.jbl_item, "
cQuery += " 	jbl.jbl_codloc, "
cQuery += " 	jbl.jbl_codpre, "
cQuery += " 	jbl.jbl_andar, "
cQuery += " 	jbl.jbl_codsal "
cQuery += "    from "+retsqlname("JBL")+" jbl "
cQuery += "   where jbl.jbl_filial='"+xfilial("JBL")+"' "
cQuery += "     and jbl.d_e_l_e_t_=' ' "
cQuery += "     and jbl.jbl_codcur in ('"+m->jbk_codcur+"') "
cQuery += "     and jbl.jbl_perlet in ('"+m->jbk_perlet+"') "
cQuery += "     and jbl.jbl_habili in ('"+m->jbk_habili+"') "
cQuery += "     and jbl.jbl_turma  in ('"+m->jbk_turma+"')	"
cQuery += " order by "
cQuery += " 	jbl_diasem "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBL", .T., .T. )

QRYJBL->( dbgotop() )
while QRYJBL->( !eof() )
	cQuery2 := " DELETE FROM "+retsqlname("JBL")+" WHERE R_E_C_N_O_ = '"+alltrim(str(QRYJBL->r_e_c_n_o_))+"' "
	TcSqlExec( cQuery2 )
	TcSqlExec( "commit" )
	QRYJBL->( dbskip() )
end
QRYJBL->( dbCloseArea() )

return       



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ATriggบAutor ณFernando Salvatori  บ Data ณ 16/09/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza os campos da enchoice.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ATrigger()

if JAF->( FieldPos("JAF_TIPGRD") ) > 0
	JBO->( dbSetOrder(1) )
	JBO->( dbSeek( xFilial("JBO") + M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA) ) )
	
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JBK") )
	While SX3->X3_ARQUIVO = "JBK"
		If ExistTrigger(SX3->X3_CAMPO)
			RunTrigger(1)
			oEnch:EnchRefresAll()
			If cTipGrd == "1"
				oGetSeg:oBrowse:Enable()
			ElseIf cTipGrd == "2"
				oGet:oBrowse:Enable()
			EndIf
		Endif
		SX3->( dbSkip() )
	End
endif

Return    





/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณAC180AVldDt ณ Autorณ Fernando Amorim     ณ Data ณ 01/07/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณValida entrada das datas de aulas especificas              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ AC180VldDt()							    				 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ ACAA180A		    										 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC180AVldDt( dData, lAssist)
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Controle de la็o For/Next
Local i         := 0
Local cDiaSem	:= ""
Local nPosData  := GDFieldPos("JD2_DATA")
Local dData1A
Local dData2A
Local cDis      := ""
Local cLoc      := ""
Local cPre      := ""
Local cAndar    := ""
Local cSala     := ""
Local cHora1    := ""
Local cHora2    := ""
Local nPData1   := 0
Local nPData2   := 0
Local nPHora1   := 0
Local nPHora2   := 0
Local nPItem    := 0
Local nPDis     := 0
Local nPModali  := 0
Local dData1B
Local nPosTRB
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local cSubTur
Local nPSubTur
Local cQuery    := "" 
Local nPosCoddis:= 0 
Local cCodCal 	:= ""  
Local lApont 	:=.F.
                                      	
Default dData     := &(ReadVar())
Default lAssist	  := .F.

If cTipGrd == "1"
	cDiaSem	:= Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
	cDis      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})]
	cLoc      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODLOC"})]
	cPre      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODPRE"})]
	cAndar    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_ANDAR"})]
	cSala     := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODSAL"})]
	cHora1    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA1"})]
	cHora2    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA2"})]
	nPData1   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_DATA1"})
	nPData2   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_DATA2"})
	nPHora1   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA1"})
	nPHora2   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA2"})
	nPItem    := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_ITEM"})
	nPDis     := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})
	nPModali  := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_MODALI"})
	
	if lSubTurma
	  	if GDFieldPos("JBL_SUBTUR") > 0	//Verifica se existe o campo JBL_SUBTUR na Getdados
	  		cSubTur := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})]
		endif
		nPSubTur := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})
	endif
	
	
	If ( Dow(dData)-1 ) # oFolder:nOption
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณA data informada nao corresponde ao dia da semana ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA180_21")
		lRet := .f.
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se a data ja foi informada na GetDados ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nInd:=1 To Len(aCols)
			If	( n # nInd )
				If	( dData  == aCols[nInd][nPosData]  )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณData ja informada ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					Help(" ",1,"ACAA180_22")
					lRet := .f.
					
					Exit
				EndIf
			EndIf
		Next
	EndIf
	
	If lRet
		If !Empty(aColsAnt[nNAnt][GDFieldPos("JBL_DATA1",aHeaderAnt)])
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se a data informada esta dentro do periodo especifico de aulas ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If 	dData < aColsAnt[nNAnt][GDFieldPos("JBL_DATA1",aHeaderAnt)] .or.;
				dData > aColsAnt[nNAnt][GDFieldPos("JBL_DATA2",aHeaderAnt)]
				lRet := .f.
			EndIf
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se a data informada esta dentro do periodo previsto de aulas  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JAR->( dbSetOrder(1) )		// Curso + Periodo Letivo
			JAR->( msSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
			If	( dData < JAR->JAR_DATA1 .or. dData > JAR->JAR_DATA2 )
				lRet := .f.
			EndIf
		EndIf
		
		If !lRet
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Esta data esta fora do periodo de aula previsto para este curso ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Help(" ", 1, "ACAA180_28")
		EndIf
	EndIf
	
	If lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Seleciona a tabela JD2( Datas Especificas ) para verificar se a Data, Horario, Local eณ
		//ณ Disciplina ja estao reservados para outro curso e turma 							  ณ
		//ณ                                             										  ณ
		//ณ Ordem(2): Data                                 										  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JD2->(dbSetOrder(2))
		JD2->( MsSeek(xFilial("JD2")+DtoS(dData)) )
		
		While JD2->( JD2_FILIAL+DtoS(JD2_DATA) ) == xFilial("JD2")+DtoS(dData)
			If 	JD2->( JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL ) == M->(cLoc+cPre+cAndar+cSala )
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe for o mesmo local e mesmo horarioณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If JD2->( JD2_HORA1+JD2_HORA2 ) == M->( cHora1+cHora2 )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณSe Curso+Periodo+Turma+Disciplina forem diferentes ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If 	JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS )#M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+cDis)
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณJa existe programacao de aula para esta data, horario e local ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							Help(" ",1,"ACAA180_26")
					
						EndIf
				Else
					If 	! ( cHora2 <= JD2->JD2_HORA1 .or. cHora1 >= JD2->JD2_HORA2 )
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณExiste conflito de horario nesta data e local ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						Help(" ",1,"ACAA180_27")
						
					EndIf
				EndIf
			EndIf
			
			JD2->( dbSkip() )
		Enddo
		
		If lRet .and. Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO") == "001"
			
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
			
			TRB->( dbSetOrder(3) )
			
			for i := 1 to len( aColsAnt )
				
				if !aColsAnt[i, len(aHeaderAnt)+1] .and. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, aColsAnt[nNAnt, nPDis], aColsAnt[i, nPDis], .T. ) .and. AC180Obrig( aColsAnt[i, nPDis] ) .and. ( nPModali == 0 .or. ( aColsAnt[nNAnt, nPModali] $ "  /01" .and. aColsAnt[i, nPModali] $ "  /01" ) )
					
					dData1A := if( !Empty( aColsAnt[i, nPData1] ) .and. !Empty( aColsAnt[i, nPData2] ), aColsAnt[i, nPData1], JAR->JAR_DATA1 )
					dData2A := if( !Empty( aColsAnt[i, nPData1] ) .and. !Empty( aColsAnt[i, nPData2] ), aColsAnt[i, nPData2], JAR->JAR_DATA2 )
					
					if i <> nNAnt .and. ACConflit( aColsAnt[nNAnt, nPHora1], aColsAnt[nNAnt, nPHora2], aColsAnt[i, nPHora1], aColsAnt[i, nPHora2],,, dData, dData, dData1A, dData2A )
						if TRB->( !dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+aColsAnt[i, nPItem] ) ) .or. TRB->( dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+aColsAnt[i, nPItem]+DTOS(dData) ) )
						
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณ Verifica se a data informada ja foi informada para essa disciplina e subturma  ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if !lSubTurma .or. Empty(cSubTur) .or. (lSubTurma .And. !(cDis == aColsAnt[i, nPDis] .And. cSubTur != aColsAnt[i, nPSubTur]))
								lRet := .F.
								Aviso( STR0041, STR0094+aColsAnt[i, nPItem]+STR0095, {"Ok"} )	//"Problema"###"Esta aula conflita com a aula "###" desta mesma grade."
								exit
							endif
						endif
					endif
				endif
			next i
		EndIf
	EndIf
ElseIf cTipGrd == "2" 
    
	If Empty(dData) 
		Return .T.
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se a data informada esta dentro do periodo previsto de aulas  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAR->( dbSetOrder(1) )		// Curso + Periodo Letivo
	JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
	
	cCodCal := JAR->JAR_CALACA
	
	If dData < JAR->JAR_DATA1 .or. dData > JAR->JAR_DATA2 
		lRet := .f.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Esta data esta fora do periodo de aula previsto para este curso ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ", 1, "ACAA180_28")
	EndIf
	
	If lRet
		If &( "JAR->JAR_AULA"+Alltrim( Str( Dow( dData ) ) ) ) == "2"
			lRet := .F.
			If !lAssist
		   		Aviso("Data de Aula", "Conforme a configura็ใo do curso vigente, o dia da semana da data informada nใo ้ um dia vแlido para aloca็ใo de aulas.", { "Ok" } )
		 	Endif
		Endif
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Loop para validar periodo de aulas quanto a dias validos para aula    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If lRet
		JBV->( dbSetOrder(1) )
		JBV->( dbSeek(xFilial("JBV")+cCodCal) )
		while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+cCodCal
			If dData >= JBV->JBV_DTINI .AND. dData <= JBV->JBV_DTFIM  .AND. JBV->JBV_TIPO == "001"
				lret := .F.	
				If !lAssist
		   			Aviso("Data de Aula", "Conforme a configura็ใo do calendแrio acad๊mico, o dia da semana da data informada nใo ้ um dia vแlido para aloca็ใo de aulas.", { "Ok" } )
		   		Endif
			Endif
			JBV->( dbSkip() )
		end
	Endif 
	
		If Len(acolsant) >= n .And. !Empty(acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})])
		cQuery := "SELECT "
		cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
		cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
		
		If lSubTurma
			cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT "
		Else
			cQuery +=", JCG.JCG_DATA DAT "
		Endif                           
		
		cQuery +="FROM  "+RetSQLName("JCG")+" JCG "  
		
		cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "     
		
		cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "  
		cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
		cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
		cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
		cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
		cQuery += "and JCG.JCG_DISCIP  = '" + acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})] + "' " 
		cQuery += "and JCG.JCG_DATA  = '" + dTos(acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})])+ "' " 
		If lSubTurma
			cQuery += "and JCG.JCG_SUBTUR   = '" +acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})]+ "' "
		Endif
		
		cQuery := ChangeQuery(cQuery)    
			
			
		If Select("QRB") > 0
			QRB->(dbCloseArea())
		Endif
			
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)
			
		If !Empty("QRB")    
			QRB->(dbgotop()) 
			While QRB->( !eof() )       
				If JAR->JAR_APFALT == '1' // grade diaria
					If  SubStr(QRB->DAT,1,6) == SubStr(DTOS(acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]),1,6)
						lRet := .F.
						lApont :=.T. 
					Endif          
				Else                      
					If JAR->JAR_APFALT == '2' // mensal
						If  Month(acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]) == Val(SubStr(QRB->DAT,5,2))
							lRet := .F.
							lApont :=.T.
						Endif          
					Else 
						// por periodo letivo e avaliacao
						lRet := .F.
						lApont :=.T.
					EndIf	
				EndIf	
				QRB->( Dbskip() )
			End  
		Endif
		If !lRet .AND. !lAssist .AND. lApont  
			If M->JD2_DATA <> acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})]
				Aviso(" Nใo serแ possivel  essa altera็ใo"," Jแ existe apontamento de falta para essa data! ",{ "OK" } )
				acols[n] := aClone(acolsAnt[n])
			Else
				lRet := .T.	
			Endif 
		Endif
		
		If Select("QRB") > 0
			QRB->(dbCloseArea())
		Endif
		
	Endif	
		
	
EndIf
    
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica para curso com apontamento de faltas mensal se ja existe falta apontada no mes informado ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
If lRet .and. nOpc != 3 .and. cTipGrd == '1'
	DbSelectArea("JAR")
	DbSetOrder(1)
	JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
	cDis      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})]
	if lSubTurma 
		If aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})] != "    "
			cSubTur := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})]
		else   
			cSubTur := "    " 
		endif
	EndIf
	cQuery := "SELECT "
	cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
	cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
	
	If lSubTurma
		cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT "
	Else
		cQuery +=", JCG.JCG_DATA DAT "
	Endif                           
	
	cQuery +="FROM  "+RetSQLName("JCG")+" JCG "  
	
	cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "     
	
	cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "  
	cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
	cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
	cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
	cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
	cQuery += "and JCG.JCG_DISCIP  = '" +	cDis + "' "
	
	If lSubTurma
		cQuery += "and JCG.JCG_SUBTUR   = '" +cSubTur+ "' "
	Endif
	
	cQuery := ChangeQuery(cQuery)    
		
		
	If Select("QRB") > 0
		QRB->(dbCloseArea())
	Endif
		
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)
		
	If !Empty("QRB")    
		QRB->(dbgotop()) 
		While QRB->( !eof() )       
			If JAR->JAR_APFALT == '1' // grade diaria
				If  SubStr(QRB->DAT,1,6) == SubStr(DTOS(dData),1,6)
					lRet := .F.
				Endif          
			Else                      
				If JAR->JAR_APFALT == '2' // mensal
					If  Month(dData) == Val(SubStr(QRB->DAT,5,2))
						lRet := .F.
					Endif          
				Else 
					// por periodo letivo e avaliacao
					lRet := .F.
				EndIf	
			EndIf	
			QRB->( Dbskip() )
		End  
	Endif	
		
	If lRet ==.F.
		Aviso(STR0100,STR0100,{ "OK" } ) 
	Endif	
		
Endif	    
	    

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc180BtAluบAutor  ณAlberto Deviciente  บ Data ณ 18/Abr/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza os dados dos alunos que estao matriculados no      บฑฑ
ฑฑบ          ณcurso que foi feita a manutencao.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac180BtAlu(aNotInsert, lNogrv)
Local aDelBol		:= {}
Local cSituac
Local aDelDP 		:= {}
Local cQuery 		:= ""
Local nPosA
Local nPosC
Local i    
Local cAtivo	  	:= ""
Local lDispensada 	:= .F.  
Local cCursoPad 	:= posicione("JAH",1,xfilial("JAH")+M->JBK_CODCUR,"JAH_CURSO")
Local cTipGrd1  	:= Iif(JAF->( FieldPos("JAF_TIPGRD") ) > 0,alltrim(posicione("JAF",1,xfilial("JAF")+cCursoPad,"JAF_TIPGRD")),'1')
Local cMatprf       := ""
Local nPosPrf       := 0
Local lExistDel     := .f. 
Local cChavejc7     := ""
Local nAtt          := 0
Local lDelDiscip 	:= .T.
Local cNumra        := ""
Local nDatajd2      := 0
Local nProfess      := 0
Local aDisp         := {} 
Local nDiscipjd2    := 0
Local aAulasAlt     := {}
Local cProfAnt      := "" 
Local aDadosJC7 	:= {}  
Local lAlter		:= .F.  
Local nPosDisc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"}) 
Local nPosLoc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})
Local nPosPre		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})
Local nPosAndar		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})
Local nPosSal		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})
Local nPosHora1		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})
Local nPosHora2     := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})               
Local nPosSubTur    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})
Local cSeq			:= "" 
Local lSeq			:= JC7->(FieldPos('JC7_SEQ')) > 0
	
default aNotInsert  := {} //Disciplinas que nใo devem sofrer altera็๕es na Jc7 pois jแ existe apontamento de Notas e Faltas

IncProc( STR0093 )	//"Atualizando grades dos alunos..."

JBL->( dbSetOrder(3) )		// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
JC7->( dbSetOrder(12) )    // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DIASEM++JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR++JC7_CODSAL+JC7_DISCIP
//Verificando quais Disciplinas realmente devem sofrer altera็๕es na Grade de Aulas dos Alunos

for i :=1 to len(aCols) 
	If acols[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] == "1"	.Or. nOpc == 3
		if (nOpc == 4 .or. nOpc == 5) .and. cTipGrd1 == "2" .and. Ascan( aNotInsert,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+dtos(x[6])+x[7]+x[8] == m->jbk_codcur+m->jbk_perlet+m->jbk_habili+m->jbk_turma+GDFieldGet("JD2_CODDIS",i)+dtos(GDFieldGet("JD2_DATA",i))+GDFieldGet("JD2_MATPRF",i)+GDFieldGet("JD2_AULA",i)} ) > 0
			//Item Aula que possuem apontamento de Faltas e nใo devem receber altera็๕es 
			aadd( aAulasAlt, { GDFieldGet("JD2_AULA",i) } )
		endif 
	Endif
next i           


// Elimina os registros com dia e item em branco.
for i := 1 to len( aCols ) 
	If acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})] == "1"  .AND. !GDDeleted(i)  .Or. nOpc == 3
				
				ACA180ADSub(If(lSubTur,acols[i][nPosSubTur],""), acols[i][nPosDisc], lNogrv)
				
				ACA180AAtu(If(lSubTur,acols[i][nPosSubTur],""))        
		        
		        		        
				While QRY->( !eof() )
					 
				 	if acols[i][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})] ==   QRY->AULA  //  AllTrim( QRY->DISCIP+jbl->jbl_codloc+jbl->jbl_codpre+jbl->jbl_andar+jbl->jbl_codsal+QRY->DIASEM+jbl->jbl_hora1 ) <> AllTrim( acols[i][nPosDisc] + acols[i][nPosLoc] + acols[i][nPosPre] + acols[i][nPosAndar] + acols[i][nPosSal] + str(dow(GDFieldGet("JD2_DATA",i)),1) + acols[i][nPosHora1] )
				 		If lSubTur
				 			lAlter:= ( !Empty(QRY->SUBTUR) .AND. !Empty(acols[i][nPosSubTur]) ) .OR. ( Empty(QRY->SUBTUR) .AND. Empty(acols[i][nPosSubTur] ) )
						Else
							lAlter := .T.
						EndIf
					    If lAlter
							lDispensada := .F.
							
						   		
								//Verifica se a disciplina estah dispensada para o aluno.
								dbSelectArea("JCO")
								JCO->( dbSetOrder(1) ) //JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_HABILI+JCO_DISCIP
								lDispensada := JCO->( dbseek(xFilial("JCO")+QRY->NUMRA+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+acols[i][nPosDisc] ) )
						  //	endif 
							
							nDatajd2   := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})
							nProfess   := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
							nDiscipjd2 := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})
							if len(aCols) > 0 .and. cTipGrd1 == "2"
								nPosPrf := Ascan( aCols, {|x| x[nDiscipjd2]+Str(dow(x[nDatajd2]),1) == acols[i][nPosDisc]+str(dow(GDFieldGet("JD2_DATA",i)),1)})
								if nPosPrf > 0 
									cMatprf := aCols[nPosPrf,nProfess]  //Professor
								else
									cMatprf := jbl->jbl_matprf
								endif
							else
								 cMatprf := jbl->jbl_matprf           
							endif
							
						  
						
					 		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณAltera na JC7 conforme altera็ใo na grade ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู						  
				  			If lSeq
								cSeq := ACSequence(QRY->NUMRA, QRY->CODCUR, QRY->PERLET, QRY->TURMA, QRY->HABILI, .F.) 
							EndIf
							JC7->( dbSetOrder(1) )
							If !JC7->(DbSeek( xFilial("JC7") + QRY->NUMRA + QRY->CODCUR + QRY->PERLET + QRY->HABILI + QRY->TURMA + acols[i][nPosDisc] + acols[i][nPosLoc] + acols[i][nPosPre] + acols[i][nPosAndar] + acols[i][nPosSal] + str(dow(GDFieldGet("JD2_DATA",i)),1) + acols[i][nPosHora1] + iif(lseq,cSeq,"") )  )
													  
								JC7->(DbGoTo(QRY->RECNOJC7)) 
									
								RecLock( "JC7", .F. )
								JC7->JC7_FILIAL	:= xFilial("JC7")
								JC7->JC7_NUMRA	:= QRY->NUMRA
								JC7->JC7_CODCUR	:= QRY->CODCUR	
								JC7->JC7_PERLET	:= QRY->PERLET
								JC7->JC7_HABILI	:= QRY->HABILI
								JC7->JC7_TURMA	:= QRY->TURMA
								JC7->JC7_DISCIP	:= acols[i][nPosDisc] 
								JC7->JC7_DIASEM	:= str(dow(GDFieldGet("JD2_DATA",i)),1)
								JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
								JC7->JC7_HORA1	:= acols[i][nPosHora1] 
								JC7->JC7_HORA2	:= acols[i][nPosHora2]
								JC7->JC7_CODLOC	:= acols[i][nPosLoc] 
								JC7->JC7_CODPRE	:= acols[i][nPosPre] 
								JC7->JC7_ANDAR	:= acols[i][nPosAndar] 
								JC7->JC7_CODSAL	:= acols[i][nPosSal]
								If JC7->(FieldPos("JC7_SEQ")) > 0
									JC7->JC7_SEQ    := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
								endif 
								JC7->JC7_CODPRF	:= cMatprf
								JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
								JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
								JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
								JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
								JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
								JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
								JC7->JC7_CODPR8	:= JBL->JBL_MATPR8 
								JC7->JC7_SITDIS	:= QRY->SITDIS
							    JC7->JC7_SITUAC	:= QRY->SITUAC
								if lSubTur
									JC7->JC7_SUBTUR := acols[i][nPosSubTur]
								endif
								JC7->( msUnlock() ) 
							Else
								JC7->(DbGoTo(QRY->RECNOJC7)) 
									
								RecLock( "JC7", .F. )
								
								JC7->JC7_CODPRF	:= cMatprf
								JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
								JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
								JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
								JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
								JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
								JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
								JC7->JC7_CODPR8	:= JBL->JBL_MATPR8 
								JC7->JC7_SITDIS	:= QRY->SITDIS
							    JC7->JC7_SITUAC	:= QRY->SITUAC
								if lSubTur
									JC7->JC7_SUBTUR := acols[i][nPosSubTur]
								endif
								JC7->( msUnlock() ) 
								
									
							Endif	
							
							TCSQLExec( "commit" )
							jc7->( dbsetorder(12) )
							
							if AllTrim(cProfAnt) <> AllTrim(cMatprf)
								//Atualizando JCH e JBS
								A180AtFaNo(jc7->jc7_numra,jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codprf,aNotInsert,cProfAnt,cTipGrd1)
							endif
							 
						Else
							JC7->(DbGoTo(QRY->RECNOJC7)) 
							RecLock( "JC7", .F. )
							JC7->( dbDelete() )
							JC7->( msUnlock() )	 
						Endif	
			  	    Endif
					QRY->( DbSkip() )
		   		End 

				QRY->( dbCloseArea() )
	
	Endif
		
next i  

If !Empty(aDelDP)
	JC7->( dbSetOrder(1) )
	For i := 1 To Len(aDelDP)
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JC7") + " JC7 "
		cQuery += " Where JC7_FILIAL = '" + xFilial("JC7") + "' "
		cQuery += "   and JC7_NUMRA  = '" + aDelDP[i][1]  + "' "
		cQuery += "   and JC7_CURORI = '" + aDelDP[i][2]  + "' "
		cQuery += "   and JC7_PERORI = '" + aDelDP[i][3]  + "' "
		cQuery += "   and JC7_HABORI = '" + aDelDP[i][4]  + "' "
		cQuery += "   and JC7_TURORI = '" + aDelDP[i][5]  + "' "
		cQuery += "   and JC7_DISORI = '" + aDelDP[i][6]  + "' "
		cQuery += "   and JC7_OUTCUR = '" + M->JBK_CODCUR + "' "
		cQuery += "   and JC7_OUTPER = '" + M->JBK_HABILI + "' "
		cQuery += "   and JC7_OUTHAB = '" + M->JBK_PERLET + "' "
		cQuery += "   and JC7_OUTTUR = '" + M->JBK_TURMA  + "' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBDELDP", .F., .T.)
		TCSetField( "TRBDELDP", "QUANT", "N", 10, 0 )
		
		If TRBDELDP->QUANT == 0
			JC7->( dbSeek(xFilial("JC7")+aDelDP[i][1]+aDelDP[i][2]+aDelDP[i][3]+aDelDP[i][4]+aDelDP[i][5]+aDelDP[i][6]) )
			While !JC7->( Eof() ) .And. JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7") + aDelDP[i][1] + aDelDP[i][2] + aDelDP[i][3] + aDelDP[i][4] + aDelDP[i][5] + aDelDP[i][6]
				JC7->(RecLock("JC7", .F.))
				JC7->JC7_DPBAIX := ""
				JC7->JC7_DISDP  := ""
				JC7->JC7_SITDP  := ""
				JC7->JC7_CURDP  := ""
				JC7->JC7_PERDP  := ""
				JC7->JC7_HABDP  := ""
				JC7->JC7_TURDP  := ""
				JC7->(MsUnLock())
				JC7->(dbSkip())
			End
		Endif
		TRBDELDP->(dbCloseArea())
	Next i
	JC7->(dbSetOrder(12))
Endif

if !Empty( aDelBol )
	for i := 1 to len( aDelBol )
		AC060ExBol( aDelBol[i,1], aDelBol[i,2], aDelBol[i,3], aDelBol[i,4], aDelBol[i,5] )
		
		// Se conseguir gerar o boleto, chama o ponto de entrada.
		// A funcao AC680Bolet retorna um array (vazio se nao conseguir gerar).
		if !Empty( Ac680Bolet(Posicione("JA2", 1, xFilial("JA2")+aDelBol[i,1], "JA2_PROSEL"),, aDelBol[i,1], aDelBol[i,1], aDelBol[i,2], aDelBol[i,2], 0 , aDelBol[i,3], aDelBol[i,5], , , , , , ,aDelBol[i,4]) ) .and. ExistBlock( "AC060Bol" )
			ExecBlock( "AC060Bol", .F., .F. )
		endif
	next i
endif

Return         


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA180AATUบAutor  ณFernando Amorim     บ Data ณ  16/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca os alunos para atualiza็ใo na JC7                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA180AAtu(cSubTur)
Local cQuery	:= ""
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local lSeq		:= JC7->(FieldPos('JC7_SEQ')) > 0

cQuery := "SELECT DISTINCT"
cQuery += " R_E_C_N_O_  RECNOJC7,"
cQuery += " JC7.JC7_NUMRA  NUMRA," 
cQuery += " JC7.JC7_CODCUR CODCUR,"
cQuery += " JC7.JC7_PERLET PERLET,"
cQuery += " JC7.JC7_HABILI HABILI,"
cQuery += " JC7.JC7_TURMA  TURMA,"
cQuery += " JC7.JC7_DISCIP DISCIP,"
cQuery += " JC7.JC7_SITDIS SITDIS,"
cQuery += " JC7.JC7_CODHOR CODHOR,"
cQuery += " JC7.JC7_HORA1  HORA1,"
cQuery += " JC7.JC7_HORA2  HORA2,"
cQuery += " JC7.JC7_SITUAC SITUAC,"
cQuery += " JC7.JC7_MEDFIM MEDFIM,"
cQuery += " JC7.JC7_MEDCON MEDCON,"
cQuery += " JC7.JC7_MEDANT MEDANT,"
cQuery += " JC7.JC7_OUTCUR OUTCUR,"
cQuery += " JC7.JC7_OUTPER OUTPER,"
cQuery += " JC7.JC7_OUTHAB OUTHAB,"
cQuery += " JC7.JC7_OUTTUR OUTTUR,"
cQuery += " JC7.JC7_DISDP  DISDP,"
cQuery += " JC7.JC7_SITDP  SITDP,"
cQuery += " JC7.JC7_BOLETO BOLETO,"
cQuery += " JC7.JC7_DPBAIX DPBAIX,"
cQuery += " JC7.JC7_CURDP  CURDP,"
cQuery += " JC7.JC7_PERDP  PERDP,"
cQuery += " JC7.JC7_HABDP  HABDP,"
cQuery += " JC7.JC7_TURDP  TURDP,"
cQuery += " JC7.JC7_CURORI CURORI,"
cQuery += " JC7.JC7_PERORI PERORI,"
cQuery += " JC7.JC7_HABORI HABORI,"
cQuery += " JC7.JC7_TURORI TURORI,"
cQuery += " JC7.JC7_DISORI DISORI,"
cQuery += " JC7.JC7_SITORI SITORI,"
cQuery += " JC7.JC7_CODINS CODINS,"
cQuery += " JC7.JC7_ANOINS ANOINS,"
cQuery += " JC7.JC7_DESMCO DESMCO,"
cQuery += " 'N'            OUTRAT,"
cQuery += " JC7.JC7_CODCUR CHAVE_1,"
cQuery += " JC7.JC7_PERLET CHAVE_2,"
cQuery += " JC7.JC7_HABILI CHAVE_3,"
cQuery += " JC7.JC7_TURMA  CHAVE_4,"
cQuery += " JC7.JC7_DIASEM CHAVE_5,"
cQuery += " JC7.JC7_HORA1  CHAVE_6,"
cQuery += " JC7.JC7_HORA2  CHAVE_7,"
cQuery += " JC7.JC7_CODLOC CHAVE_8,"
cQuery += " JC7.JC7_CODPRE CHAVE_9,"
cQuery += " JC7.JC7_ANDAR  CHAVE_10,"
cQuery += " JC7.JC7_CODSAL CHAVE_11,"
cQuery += " JC7.JC7_DISCIP CHAVE_12,"
cQuery += " JC7.JC7_CODPRF CODPRF,"  
cQuery += " JC7.JC7_AULA   AULA," 
if lSubTurma
	cQuery += " JC7.JC7_SUBTUR SUBTUR"
else
	cQuery += " '    ' SUBTUR"
endif
cQuery += "  "
cQuery += "FROM"
cQuery += " "+RetSQLName("JC7")+" JC7 
cQuery += "WHERE"
cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JC7.JC7_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery += " and JC7.JC7_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery += " and JC7.JC7_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery += " and JC7.JC7_TURMA  = '"+JBK->JBK_TURMA +"'" 
If lSubTurma  
	cQuery += " and JC7.JC7_SUBTUR  = '"+cSubTur+"'"  
Endif
cQuery += " and JC7.JC7_OUTCUR = ' '"
If lSeq
	cQuery += " AND JC7.JC7_SEQ = ( SELECT MAX(JC71.JC7_SEQ) SEQ FROM "
	cQuery += RetSqlName("JC7") + " JC71 WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JC71.JC7_NUMRA = JC7.JC7_NUMRA  " 
	cQuery += " AND JC71.JC7_CODCUR = JC7.JC7_CODCUR "
	cQuery += " AND JC71.JC7_PERLET = JC7.JC7_PERLET "
	cQuery += " AND JC71.JC7_HABILI = JC7.JC7_HABILI "
	cQuery += " AND JC71.JC7_TURMA = JC7.JC7_TURMA   "
	cQuery += " AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
	cQuery += " AND JC71.D_E_L_E_T_ = ' ' ) "
EndIf

cQuery += " UNION "

cQuery += "SELECT DISTINCT"
cQuery += " R_E_C_N_O_  RECNOJC7,"
cQuery += " JC7.JC7_NUMRA  NUMRA," 
cQuery += " JC7.JC7_CODCUR CODCUR,"
cQuery += " JC7.JC7_PERLET PERLET,"
cQuery += " JC7.JC7_HABILI HABILI,"
cQuery += " JC7.JC7_TURMA  TURMA,"
cQuery += " JC7.JC7_DISCIP DISCIP,"
cQuery += " JC7.JC7_SITDIS SITDIS,"
cQuery += " JC7.JC7_CODHOR CODHOR,"
cQuery += " JC7.JC7_HORA1  HORA1,"
cQuery += " JC7.JC7_HORA2  HORA2,"
cQuery += " JC7.JC7_SITUAC SITUAC,"
cQuery += " JC7.JC7_MEDFIM MEDFIM,"
cQuery += " JC7.JC7_MEDCON MEDCON,"
cQuery += " JC7.JC7_MEDANT MEDANT,"
cQuery += " JC7.JC7_OUTCUR OUTCUR,"
cQuery += " JC7.JC7_OUTPER OUTPER,"
cQuery += " JC7.JC7_OUTHAB OUTHAB,"
cQuery += " JC7.JC7_OUTTUR OUTTUR,"
cQuery += " JC7.JC7_DISDP  DISDP,"
cQuery += " JC7.JC7_SITDP  SITDP,"
cQuery += " JC7.JC7_BOLETO BOLETO,"
cQuery += " JC7.JC7_DPBAIX DPBAIX,"
cQuery += " JC7.JC7_CURDP  CURDP,"
cQuery += " JC7.JC7_PERDP  PERDP,"
cQuery += " JC7.JC7_HABDP  HABDP,"
cQuery += " JC7.JC7_TURDP  TURDP,"
cQuery += " JC7.JC7_CURORI CURORI,"
cQuery += " JC7.JC7_PERORI PERORI,"
cQuery += " JC7.JC7_HABORI HABORI,"
cQuery += " JC7.JC7_TURORI TURORI,"
cQuery += " JC7.JC7_DISORI DISORI,"
cQuery += " JC7.JC7_SITORI SITORI,"
cQuery += " JC7.JC7_CODINS CODINS,"
cQuery += " JC7.JC7_ANOINS ANOINS,"
cQuery += " JC7.JC7_DESMCO DESMCO,"
cQuery += " 'N'            OUTRAT,"
cQuery += " JC7.JC7_CODCUR CHAVE_1,"
cQuery += " JC7.JC7_PERLET CHAVE_2,"
cQuery += " JC7.JC7_HABILI CHAVE_3,"
cQuery += " JC7.JC7_TURMA  CHAVE_4,"
cQuery += " JC7.JC7_DIASEM CHAVE_5,"
cQuery += " JC7.JC7_HORA1  CHAVE_6,"
cQuery += " JC7.JC7_HORA2  CHAVE_7,"
cQuery += " JC7.JC7_CODLOC CHAVE_8,"
cQuery += " JC7.JC7_CODPRE CHAVE_9,"
cQuery += " JC7.JC7_ANDAR  CHAVE_10,"
cQuery += " JC7.JC7_CODSAL CHAVE_11,"
cQuery += " JC7.JC7_DISCIP CHAVE_12,"
cQuery += " JC7.JC7_CODPRF CODPRF,"  
cQuery += " JC7.JC7_AULA   AULA," 
if lSubTurma
	cQuery += " JC7.JC7_SUBTUR SUBTUR"
else
	cQuery += " '    ' SUBTUR"
endif
cQuery += "  "
cQuery += "FROM"
cQuery += " "+RetSQLName("JC7")+" JC7 
cQuery += "WHERE"
cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JC7.JC7_OUTCUR = '"+JBK->JBK_CODCUR+"'"
cQuery += " and JC7.JC7_OUTPER = '"+JBK->JBK_PERLET+"'"
cQuery += " and JC7.JC7_OUTHAB = '"+JBK->JBK_HABILI+"'"
cQuery += " and JC7.JC7_OUTTUR = '"+JBK->JBK_TURMA +"'" 
If lSubTurma  
	cQuery += " and JC7.JC7_SUBTUR  = '"+cSubTur+"'"  
Endif
        
If lSeq
	cQuery += " AND JC7.JC7_SEQ = ( SELECT MAX(JC71.JC7_SEQ) SEQ FROM "
	cQuery += RetSqlName("JC7") + " JC71 WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JC71.JC7_NUMRA = JC7.JC7_NUMRA  " 
	cQuery += " AND JC71.JC7_CODCUR = JC7.JC7_CODCUR "
	cQuery += " AND JC71.JC7_PERLET = JC7.JC7_PERLET "
	cQuery += " AND JC71.JC7_HABILI = JC7.JC7_HABILI "
	cQuery += " AND JC71.JC7_TURMA = JC7.JC7_TURMA   "
	cQuery += " AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
	cQuery += " AND JC71.D_E_L_E_T_ = ' ' ) "
EndIf
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180VldHrบAutor  ณRodrigo Fazan       บ Data ณ 03/08/0504  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida horario  						                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Grade de Aulas                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AVldHr(aColsDias)
Local nCount := 0  // contador para o for
Local aArea := JBC->( GetArea() )
Local lRet  := .T.

if nOpc <> 2
	if ReadVar() == "M->JD2_CODHOR" .AND. ! EMPTY(JD2->JD2_CODHOR)
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+M->JD2_CODHOR, "JBC_TURNO") == M->JBK_TURNO
		
	elseif ReadVar() != "M->JD2_CODHOR" .AND. ! EMPTY(JD2->JD2_CODHOR)
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+GdFieldGet("JD2_CODHOR"), "JBC_TURNO") == M->JBK_TURNO .Or. !GdDeleted(n)
	endif
	
	Default aColsDias := {}
	
	if Len(aColsDias)>0  // verifica se a funcao recebeu o acols... ou se foi chamada do valid
		For nCount := 1 to Len(aColsDias)
			aColsDias[nCount,Len(aColsDias[nCount])] := aColsDias[nCount,Len(aColsDias[nCount])] .or. (Empty(M->JBK_TURNO)) .or. (Posicione("JBC", 1, xFilial("JBC")+GdFieldGet("JD2_CODHOR",nCount), "JBC_TURNO") <> M->JBK_TURNO)
		Next nCount
		lRet := .T.
	else
		if !lRet
			Aviso( STR0041,STR0100, {"Ok"} )       //STR0183 acaa180
		endif
	endif
	
	endif

JBC->( RestArea( aArea ) )

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA180ACARบAutor  ณFernando Amorim     บ Data ณ  28/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a CArga horaria                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA180ACAR()
Local lRet    		:= .T.
Local nCount  		:= 0
Local aCargaHr		:= {}
Local lACVLGRD		:= GetNewPar("MV_ACVLGRD",.F.) // .F. efetua toda a validacao linha a linha, .T. valida somente data, hora, disciplina da linha inclusa



                                                                      
If !lACVLGRD 
    // se MV_ACVLGRD = .F. , faz a validacao normal de conflito
	for nCount:=1 to Len(aCols)
   		If acols[nCount][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})] == "1" 
			// Pega valores para fazer a verificacao de carga horaria
			if !GdDeleted(nCount)
				If lSubTur
					aCargaHr := AddCargaHr(aCargaHr, GDFieldGet("JD2_CODDIS",nCount), GDFieldGet("JD2_HORA1",nCount), GDFieldGet("JD2_HORA2",nCount), GdFieldget("JD2_SUBTUR",nCount))
				Else
					aCargaHr := AddCargaHr(aCargaHr, GDFieldGet("JD2_CODDIS",nCount), GDFieldGet("JD2_HORA1",nCount), GDFieldGet("JD2_HORA2",nCount))
				EndIf
				// verifica se a disciplina ้ presencial, e se ้ obrigat๓ria
			Endif
		Endif	
	next nCount
EndIf
     
If lRet
	lRet := AC180ACarHr(aCargaHr)
EndIf

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc180AASS บAutor  ณFernando AMorim     บ Data ณ  06/17/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Facilitador para criar a grade de aula diaria             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac180AASS()
Local oWizard
Local oGrp1
Local oGrp2
Local oGrp3
Local oGrp4
Local oCoddis
Local oDDis
Local oDataini
Local oDatafim
Local lRet := .T.
Local oCodHor
Local oHoraDe
Local oHoraAt 
Local oLocal  
Local oDlocal
Local oPredio  
Local oDpredio
Local oAndar
Local oSala  
Local oDSala
Local oSubturma
Local oProf  
Local oDProf
Local oCodDia
Local aGets			:= {}
Local cTexto 		:= ""  
Local aCmps			:= {}
Local lAssist		:= .T.

 
Private cCoddis		:= Space(TamSx3("JD2_CODDIS")[1])
Private cDDis		:= Space(TamSx3("JAE_DESC")[1])
Private dDataini	:= ctod( space(8) )
Private dDataFim	:= ctod( space(8) )
Private cCodHor		:= Space(TamSx3("JD2_CODHOR")[1])
Private cHoraDe		:= Space(TamSx3("JD2_HORA1")[1])
Private cHoraAt		:= Space(TamSx3("JD2_HORA2")[1])
Private cLocal     	:= Space(TamSx3("JD2_CODLOC")[1])
Private cDlocal		:= Space(TamSx3("JA3_DESLOC")[1])
Private cPredio    	:= Space(TamSx3("JD2_CODPRE")[1])
Private cDPredio	:= Space(TamSx3("JA4_DESPRE")[1])  
Private cAndar		:= Space(TamSx3("JD2_ANDAR")[1])
Private cSala   	:= Space(TamSx3("JD2_CODSAL")[1])
Private cDSala		:= Space(TamSx3("JA5_DESCSA")[1])
Private cSubturma	:= Space(TamSx3("JD2_SUBTUR")[1])
Private cProf   	:= Space(TamSx3("JD2_MATPRF")[1])
Private cDProf		:= Space(TamSx3("RA_NOME")[1]) 
Private cCodDia     := " "



Private aHeader 	:= {}
Private oCmbFor
Private nFolder 	:= 1   

DbSelectArea("JD2")


aHeader   := a610CriaHeader( "JD2", "JD2_HABILI/JD2_DIASEM/JD2_ITEM  /" )

cTexto := "O assistente irแ auxiliแ-lo no processo de gera็ใo de periodo de aula"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10) //"O assistente irแ auxiliแ-lo no processo de associa็ใo de plano de pagamento em lote para alunos."
//cTexto += STR0002 //"O(s) servi็o(s) e a(s) forma(s) de pagamento escolhido(s) serใo associados a todos os responsแveis dos alunos selecionados."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New( "Assistente de gera็ใo de periodos de aulas"/*STR0003<chTitle>*/, ""/*<chMsg>*/, "Periodo de Aula"/*STR0004<cTitle>*/, cTexto/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ ) //"Assistente de plano de pagamento em lote"###"Plano de Pagamento em Lote"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( "Gera็ใo de periodo de aula"/*STR0005<chTitle>*/, "Passo 01 - Filtre os dados para gera็ใo do periodo de aula e clique em <Avan็ar>"/*STR0006<chMsg>*/,{ ||.F.}/*<bBack>*/, {|| lRet :=Ac180ACrGr(@aCmps)}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) 


    //------- Curso -------------------------------------
	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := " Filtros " //Curso
	oGrp1:nLeft := 0
	oGrp1:nTop := 0
	oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp1:nHeight := oWizard:oMPanel[2]:nClientHeight - 25
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.

	TSay():New( 05/*<nRow>*/, 08/*<nCol>*/, {|| "Disciplina" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) 
	TSay():New( 05/*<nRow>*/, 066/*<nCol>*/, {|| "Desc. Disciplina" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )   		
	//Campo - Cod. disciplina
	oCoddis := TGET():Create(oWizard:oMPanel[2])
	oCoddis:cName := "oCoddis"
	oCoddis:nLeft := 11
	oCoddis:nTop := 24
	oCoddis:nWidth := 110	
	oCoddis:nHeight := 21
	oCoddis:lShowHint := .F.
	oCoddis:lReadOnly := .F.
	oCoddis:Align := 0
	oCoddis:cVariable := "cCoddis"
	oCoddis:bSetGet := {|u| If(PCount()>0,cCoddis:=u,cCoddis) }
	oCoddis:lVisibleControl := .T.
	oCoddis:lPassword := .F.
	oCoddis:lHasButton := .F.
	oCoddis:PICTURE := "@!"
    oCoddis:cF3 := "J33"
    oCoddis:bChange:= {|| if( !Empty(cCoddis), cDdis:= Posicione("JAE",1,xFilial("JAE") + cCoddis ,"JAE_DESC"),"")}
    oCodDis:bValid := {|| A180ValAss(1) }
	

	//Campo - Desc. disciplina
	oDdis := TGET():Create(oWizard:oMPanel[2])
	oDdis:cName := "oDdis"
	oDdis:nLeft := 130
	oDdis:nTop := 24
	oDdis:nWidth := 380
	oDdis:nHeight := 21
	oDdis:lShowHint := .F.
	oDdis:lReadOnly := .F.
	oDdis:Align := 0
	oDdis:cVariable := "cDdis"
	oDdis:bSetGet := {|u| If(PCount()>0,cDdis:=u,cDdis) }
	oDdis:lVisibleControl := .T.
	oDdis:lPassword := .F.
	oDdis:lHasButton := .F.
	oDdis:PICTURE := "@!" 
	oDdis:bWhen := {|| .F.} 



	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := " Periodo de Aulas " 
	oGrp1:nLeft := 8
	oGrp1:nTop := 50
	oGrp1:nWidth := 160
	oGrp1:nHeight := oWizard:oMPanel[2]:nClientHeight -100
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.
   
		TSay():New( 32/*<nRow>*/, 8/*<nCol>*/, {|| "Data Inicial" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Per. Letivo"
   	  	TSay():New( 32/*<nRow>*/, 45/*<nCol>*/, {|| "Data Final" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Habilita็ใo"
   		TSay():New( 62/*<nRow>*/, 8/*<nCol>*/, {|| "Cod. Horแrio" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Desc. Habilita็ใo"
   		TSay():New( 85/*<nRow>*/, 70/*<nCol>*/, {|| "Dia" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Desc. Habilita็ใo"
  		TSay():New( 85/*<nRow>*/, 8/*<nCol>*/, {|| "Hora de:" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 85/*<nRow>*/, 38/*<nCol>*/, {|| "Hora at้:" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
   		TSay():New( 26/*<nRow>*/, 93/*<nCol>*/, {|| "Cod. Local" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 26/*<nRow>*/, 130/*<nCol>*/, {|| "Desc. Local" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
   		TSay():New( 47/*<nRow>*/, 93/*<nCol>*/, {|| "Cod. Predio" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 47/*<nRow>*/, 130/*<nCol>*/, {|| "Desc. Predio" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"  
  		TSay():New( 68/*<nRow>*/, 93/*<nCol>*/, {|| "Andar" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 68/*<nRow>*/, 130/*<nCol>*/, {|| "Cod. Sala" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 68/*<nRow>*/, 167/*<nCol>*/, {|| "Desc. Sala" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
		TSay():New( 89/*<nRow>*/, 93/*<nCol>*/, {|| "Sub-Turma" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"
  		TSay():New( 89/*<nRow>*/, 130/*<nCol>*/, {|| "Professor" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"	
		TSay():New( 89/*<nRow>*/, 167/*<nCol>*/, {|| "Desc. Prof." }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"	
	
	 	//Campo - Data inicial
		oDataini:= TGET():Create(oWizard:oMPanel[2])
		oDataini:cName := "oDataini"
		oDataini:nLeft := 14
		oDataini:nTop := 80
		oDataini:nWidth := 45
		oDataini:nHeight := 21
		oDataini:lShowHint := .F.
	  	oDataini:Align := 0
		oDataini:cVariable := "dDataini"
		oDataini:bSetGet := {|u| If(PCount()>0,dDataini:=u,dDataini) }
		oDataini:lVisibleControl := .T.
		oDataini:lPassword := .F.
		oDataini:PICTURE := "@D"
		oDataini:lHasButton := .F.
		oDataini:bChange:= {|| lRet:=AC180AVldDt(, lAssist), if (!lRet,dDataini := ctod( space(8) ) ,"") } 
	 
		//Campo - Data final
		oDatafim := TGET():Create(oWizard:oMPanel[2])
		oDatafim:cName := "oDatafim"
		oDatafim:nLeft := 90
		oDatafim:nTop := 80
		oDatafim:nWidth := 45
		oDatafim:nHeight := 21
		oDatafim:lShowHint := .F.
	   	oDatafim:Align := 0
		oDatafim:cVariable := "dDatafim"
		oDatafim:bSetGet := {|u| If(PCount()>0,dDatafim:=u,dDatafim) }
		oDatafim:lVisibleControl := .T.
		oDatafim:lPassword := .F. 
		oDatafim:Picture := "@D"
		oDatafim:lHasButton := .F.
		oDatafim:bChange:= {|| lRet:=AC180AVldDt(, lAssist), if (!lRet,dDatafim := ctod( space(8) ) ,"") } 
   		
	

		
		//Campo - Codigo do Horario
		oCodHor:= TGET():Create(oWizard:oMPanel[2])
		oCodHor:cName := "oCodHor"
		oCodHor:nLeft := 14
		oCodHor:nTop := 140
		oCodHor:nWidth := 104
		oCodHor:nHeight := 21
		oCodHor:lShowHint := .F.
		oCodHor:lReadOnly := .F.
		oCodHor:Align := 0
		oCodHor:cVariable := "cCodHor"
		oCodHor:bSetGet := {|u| If(PCount()>0,cCodHor:=u,cCodHor) }
		oCodHor:lVisibleControl := .T.
		oCodHor:lPassword := .F.
		oCodHor:lHasButton := .F.
		oCodHor:PICTURE := "@!"
		oCodHor:cF3:= "JBD"
		oCodHor:bValid := {|| A180ValAss(2) }
		
				
		oHoraDe:= TGET():Create(oWizard:oMPanel[2])
		oHoraDe:cName := "oHoraDe"
		oHoraDe:nLeft := 14
		oHoraDe:nTop := 188
		oHoraDe:nWidth := 35
		oHoraDe:nHeight := 21
		oHoraDe:lShowHint := .F.
		oHoraDe:lReadOnly := .F.
		oHoraDe:Align := 0
		oHoraDe:cVariable := "cHoraDe"
		oHoraDe:bSetGet := {|u| If(PCount()>0,cHoraDe:=u,cHoraDe) }
		oHoraDe:lVisibleControl := .T.
		oHoraDe:lPassword := .F.
		oHoraDe:lHasButton := .F.
		oHoraDe:PICTURE := "@!"
		oHoraDe:bWhen := {|| .F.} 
		
		oHoraAt:= TGET():Create(oWizard:oMPanel[2])
		oHoraAt:cName := "oHoraAt"
		oHoraAt:nLeft := 73
		oHoraAt:nTop := 188
		oHoraAt:nWidth := 35
		oHoraAt:nHeight := 21
		oHoraAt:lShowHint := .F.
		oHoraAt:lReadOnly := .F.
		oHoraAt:Align := 0
		oHoraAt:cVariable := "cHoraAt"
		oHoraAt:bSetGet := {|u| If(PCount()>0,cHoraAt:=u,cHoraAt) }
		oHoraAt:lVisibleControl := .T.
		oHoraAt:lPassword := .F.
		oHoraAt:lHasButton := .F.
		oHoraAt:PICTURE := "@!"  
		oHoraAt:bWhen := {|| .F.}
		
			//Campo - dia da semana
		oCodDia:= TGET():Create(oWizard:oMPanel[2])
		oCodDia:cName := "oCodDia"
		oCodDia:nLeft := 133
		oCodDia:nTop := 188
		oCodDia:nWidth := 20
		oCodDia:nHeight := 21
		oCodDia:lShowHint := .F.
		oCodDia:lReadOnly := .F.
		oCodHor:Align := 0
		oCodDia:cVariable := "cCodDia"
		oCodDia:bSetGet := {|u| If(PCount()>0,cCodDia:=u,cCodDia) }
		oCodDia:lVisibleControl := .T.
		oCodDia:lPassword := .F.
		oCodDia:lHasButton := .F.
		oCodDia:PICTURE := "@!"
		oCodDia:bValid:= {|| If( cCodDia $ "0|8|9", .F.,.T.)  }
		
		oLocal:= TGET():Create(oWizard:oMPanel[2])
		oLocal:cName := "oLocal"
		oLocal:nLeft := 185
		oLocal:nTop := 70
		oLocal:nWidth := 60
		oLocal:nHeight := 21
		oLocal:lShowHint := .F.
		oLocal:lReadOnly := .F.
		oLocal:Align := 0
		oLocal:cVariable := "cLocal"
		oLocal:bSetGet := {|u| If(PCount()>0,cLocal:=u,cLocal) }
		oLocal:lVisibleControl := .T.
		oLocal:lPassword := .F.
		oLocal:lHasButton := .F.
		oLocal:PICTURE := "@!"
		oLocal:cF3:= "J45"
		oLocal:bChange:= {|| if( !Empty(cLocal), cDLocal:= Posicione("JA3",1,xFilial("JA3") + cLocal ,"JA3_DESLOC"),"")}
		oLocal:bValid := {|| A180ValAss(3) }
		
		oDlocal := TGET():Create(oWizard:oMPanel[2])
		oDlocal:cName := "oDlocal"
		oDlocal:nLeft := 260
		oDlocal:nTop := 70
		oDlocal:nWidth := 280
		oDlocal:nHeight := 21
		oDlocal:lShowHint := .F.
		oDlocal:lReadOnly := .F.
		oDlocal:Align := 0
		oDlocal:cVariable := "cDlocal"
		oDlocal:bSetGet := {|u| If(PCount()>0,cDlocal:=u,cDlocal) }
		oDlocal:lVisibleControl := .T.
		oDlocal:lPassword := .F.
		oDlocal:lHasButton := .F.
		oDlocal:PICTURE := "@!"
		oDlocal:bWhen := {|| .F.}
	                     
        
   		oPredio:= TGET():Create(oWizard:oMPanel[2])
		oPredio:cName := "oPredio"
		oPredio:nLeft := 185
		oPredio:nTop := 110
		oPredio:nWidth := 60
		oPredio:nHeight := 21
		oPredio:lShowHint := .F.
		oPredio:lReadOnly := .F.
		oPredio:Align := 0
		oPredio:cVariable := "cPredio"
		oPredio:bSetGet := {|u| If(PCount()>0,cPredio:=u,cPredio) }
		oPredio:lVisibleControl := .T.
		oPredio:lPassword := .F.
		oPredio:lHasButton := .F.
		oPredio:PICTURE := "@!"
		oPredio:cF3:= "J81"
		oPredio:bChange:= {|| if( !Empty(cPredio), cDPredio:= Posicione("JA4",1,xFilial("JA4") + cLocal + cPredio ,"JA4_DESPRE"),"")}
		oPredio:bValid := {|| A180ValAss(4) }
		
		oDPredio := TGET():Create(oWizard:oMPanel[2])
		oDPredio:cName := "oDPredio"
		oDPredio:nLeft := 260
		oDPredio:nTop := 110
		oDPredio:nWidth := 280
		oDPredio:nHeight := 21
		oDPredio:lShowHint := .F.
		oDPredio:lReadOnly := .F.
		oDPredio:Align := 0
		oDPredio:cVariable := "cDPredio"
		oDPredio:bSetGet := {|u| If(PCount()>0,cDPredio:=u,cDPredio) }
		oDPredio:lVisibleControl := .T.
		oDPredio:lPassword := .F.
		oDPredio:lHasButton := .F.
		oDPredio:PICTURE := "@!"
		oDPredio:bWhen := {|| .F.}    
		
		
		oAndar:= TGET():Create(oWizard:oMPanel[2])
		oAndar:cName := "oAndar"
		oAndar:nLeft := 185
		oAndar:nTop := 150
		oAndar:nWidth := 60
		oAndar:nHeight := 21
		oAndar:lShowHint := .F.
		oAndar:lReadOnly := .F.
		oAndar:Align := 0
		oAndar:cVariable := "cAndar"
		oAndar:bSetGet := {|u| If(PCount()>0,cAndar:=u,cAndar) }
		oAndar:lVisibleControl := .T.
		oAndar:lPassword := .F.
		oAndar:lHasButton := .F.
		oAndar:PICTURE := "@!"
		oAndar:cF3:= "J82"  
		oAndar:bValid := {|| A180ValAss(5) }
		
		oSala:= TGET():Create(oWizard:oMPanel[2])
		oSala:cName := "oSala"
		oSala:nLeft := 260
		oSala:nTop := 150
		oSala:nWidth := 60
		oSala:nHeight := 21
		oSala:lShowHint := .F.
		oSala:lReadOnly := .F.
		oSala:Align := 0
		oSala:cVariable := "cSala"
		oSala:bSetGet := {|u| If(PCount()>0,cSala:=u,cSala) }
		oSala:lVisibleControl := .T.
		oSala:lPassword := .F.
		oSala:lHasButton := .F.
		oSala:PICTURE := "@!"
		oSala:cF3:= "J83"
		oSala:bChange:= {|| if( !Empty(cSala), cDSala:= Posicione("JA5",1,xFilial("JA5") + cLocal + cPredio + cAndar + cSala ,"JA5_DESCSA"),"")}
		oSala:bValid := {|| A180ValAss(6) }
		
		oDSala := TGET():Create(oWizard:oMPanel[2])
		oDSala:cName := "oDSala"
		oDSala:nLeft := 335
		oDSala:nTop := 150
		oDSala:nWidth := 205
		oDSala:nHeight := 21
		oDSala:lShowHint := .F.
		oDSala:lReadOnly := .F.
		oDSala:Align := 0
		oDSala:cVariable := "cDSala"
		oDSala:bSetGet := {|u| If(PCount()>0,cDSala:=u,cDSala) }
		oDSala:lVisibleControl := .T.
		oDSala:lPassword := .F.
		oDSala:lHasButton := .F.
		oDSala:PICTURE := "@!"
		oDSala:bWhen := {|| .F.}
                                
        If lSubTur
			oSubturma:= TGET():Create(oWizard:oMPanel[2])
			oSubturma:cName := "oSubturma"
			oSubturma:nLeft := 185
			oSubturma:nTop := 190
			oSubturma:nWidth := 40
			oSubturma:nHeight := 21
			oSubturma:lShowHint := .F.
			oSubturma:lReadOnly := .F.
			oSubturma:Align := 0
			oSubturma:cVariable := "cSubturma"
			oSubturma:bSetGet := {|u| If(PCount()>0,cSubturma:=u,cSubturma) }
			oSubturma:lVisibleControl := .T.
			oSubturma:lPassword := .F.
			oSubturma:lHasButton := .F.
			oSubturma:PICTURE := "@!"
		 Endif
		
		
		oProf:= TGET():Create(oWizard:oMPanel[2])
		oProf:cName := "oProf"
		oProf:nLeft := 260
		oProf:nTop := 190
		oProf:nWidth := 60
		oProf:nHeight := 21
		oProf:lShowHint := .F.
		oProf:lReadOnly := .F.
		oProf:Align := 0
		oProf:cVariable := "cProf"
		oProf:bSetGet := {|u| If(PCount()>0,cProf:=u,cProf) }
		oProf:lVisibleControl := .T.
		oProf:lPassword := .F.
		oProf:lHasButton := .F.
		oProf:PICTURE := "@!"
		oProf:cF3:= "J84"
		oProf:bChange:= {|| if(!Empty(cProf), cDProf:= Posicione("SRA",1,xFilial("SRA") + cProf ,"RA_NOME"),"")}
		oProf:bValid := {|| if(!Empty(cProf),AC180VlPr(cProf),.T.)}
		
		oDProf := TGET():Create(oWizard:oMPanel[2])
		oDProf:cName := "oDProf"
		oDProf:nLeft := 335
		oDProf:nTop := 190
		oDProf:nWidth := 205
		oDProf:nHeight := 21
		oDProf:lShowHint := .F.
		oDProf:lReadOnly := .F.
		oDProf:Align := 0
		oDProf:cVariable := "cDProf"
		oDProf:bSetGet := {|u| If(PCount()>0,cDProf:=u,cDProf) }
		oDProf:lVisibleControl := .T.
		oDProf:lPassword := .F.
		oDProf:lHasButton := .F.
		oDProf:PICTURE := "@!"
		oDProf:bWhen := {|| .F.}
		
	  	If ExistBlock( "AC180ACPA" )
  	  		aCmps:= ExecBlock( "AC180ACPA",.F., .F. , {@oWizard,aCmps })
	 	EndIf
		


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( "Concluindo"/*<chTitle>*/, "" /*<chMsg>*/,/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| AC180Aotoes(@oWizard) }/*<bExecute>*/ )//"Concluํdo"

   	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {|| "Para finalizar clique em <Finalizar>" }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	 //"Processamento finalizado com sucesso. Clique em <Finalizar>"

oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA180BFILบAutorณFernando Amorim     บ Data ณ  06/20/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Filtro para consulta padrใo para Locais                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA180BFIL()

Local cFiltro    := ""

Local cCampo     := ReadVar()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Pesquisa o Cadastro de Cursos Vigentes.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JAH->(dbSetOrder(1))
JAH->(Dbseek(xFilial( "JAH" )+ M->JBK_CODCUR))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o filtro a ser usado.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cCampo == "CPREDIO"
	cFiltro := xFilial("JA4") + cLocal
ElseIf cCampo == "CANDAR" 
	cFiltro := xFilial("JA4") + cLocal + cPredio
EndIf


Return cFiltro 




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA180AJC7บAutor  ณFernando Amorim     บ Data ณ  16/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca os alunos para grava็ใo da JC7                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA180AJC7(cDiscip, nTot, cRA)
Local cQuery	:= ""
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local lSeq			:= JC7->(FieldPos('JC7_SEQ')) > 0
Local cSeq			:= "" 

cQuery := "SELECT DISTINCT"
cQuery += " R_E_C_N_O_  RECNOJC7," 
cQuery += " JC7.JC7_CODCUR CURSO,"
cQuery += " JC7.JC7_PERLET PERLET,"
cQuery += " JC7.JC7_HABILI HABILI,"
cQuery += " JC7.JC7_TURMA TURMA,"
cQuery += " JC7.JC7_DISCIP DISCIP,"
cQuery += " JC7.JC7_SITDIS SITDIS,"
cQuery += " JC7.JC7_SITUAC SITUAC,"
cQuery += " JC7.JC7_MEDFIM MEDFIM,"
cQuery += " JC7.JC7_MEDCON MEDCON,"
cQuery += " JC7.JC7_MEDANT MEDANT,"
cQuery += " JC7.JC7_OUTCUR OUTCUR,"
cQuery += " JC7.JC7_OUTPER OUTPER,"
cQuery += " JC7.JC7_OUTHAB OUTHAB,"
cQuery += " JC7.JC7_OUTTUR OUTTUR,"
cQuery += " JC7.JC7_DISDP  DISDP,"
cQuery += " JC7.JC7_SITDP  SITDP,"
cQuery += " JC7.JC7_BOLETO BOLETO,"
cQuery += " JC7.JC7_DPBAIX DPBAIX,"
cQuery += " JC7.JC7_CURDP  CURDP,"
cQuery += " JC7.JC7_PERDP  PERDP,"
cQuery += " JC7.JC7_HABDP  HABDP,"
cQuery += " JC7.JC7_TURDP  TURDP,"
cQuery += " JC7.JC7_CURORI CURORI,"
cQuery += " JC7.JC7_PERORI PERORI,"
cQuery += " JC7.JC7_HABORI HABORI,"
cQuery += " JC7.JC7_TURORI TURORI,"
cQuery += " JC7.JC7_DISORI DISORI,"
cQuery += " JC7.JC7_SITORI SITORI,"
cQuery += " JC7.JC7_CODINS CODINS,"
cQuery += " JC7.JC7_ANOINS ANOINS,"
cQuery += " JC7.JC7_DESMCO DESMCO,"
if lSubTurma
	cQuery += " JC7.JC7_SUBTUR SUBTUR"
else
	cQuery += " '    ' SUBTUR"
endif

cQuery += " "

cQuery += "FROM"
cQuery += " "+RetSQLName("JC7")+" JC7 
cQuery += "WHERE"
cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and ((JC7.JC7_CODCUR = '"+M->JBK_CODCUR+"'"
cQuery += " and JC7.JC7_PERLET = '"+M->JBK_PERLET+"'"
cQuery += " and JC7.JC7_HABILI = '"+M->JBK_HABILI+"'"
cQuery += " and JC7.JC7_TURMA  = '"+M->JBK_TURMA +"')"
cQuery += " or (JC7.JC7_OUTCUR = '"+M->JBK_CODCUR+"'"
cQuery += " and JC7.JC7_OUTPER = '"+M->JBK_PERLET+"'"
cQuery += " and JC7.JC7_OUTHAB = '"+M->JBK_HABILI+"'"
cQuery += " and JC7.JC7_OUTTUR  = '"+M->JBK_TURMA +"'))" 
cQuery += " and JC7.JC7_NUMRA = '"+cRA+"'"  
cQuery += " and JC7.JC7_DISCIP = '"+cDiscip+"'"  
If lSeq
	cQuery += " and JC7.JC7_SEQ = '" + ACSequence(cRA, M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, M->JBK_HABILI, .F.) + "' "
EndIf 
cQuery += " "

cQuery := ChangeQuery( cQuery )
If Select("QRY1")> 0
	QRY1->(Dbclosearea())   
Endif
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY1", .F., .T.)


QRY1->( dbEval( {|| nTot++ } ) )
QRY1->( dbGoTop() )   

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA180A  บAutor  ณMicrosiga           บ Data ณ  06/24/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA180ADSub(cSubTur, cDiscip, lNogrv)
Local cQuery	:= ""
Local cQuery1   := ""  
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local nTot		:= 	0
Local lSeq		:= JC7->(FieldPos('JC7_SEQ')) > 0
Local cSeq      := ""

cQuery := "SELECT DISTINCT"
cQuery += " R_E_C_N_O_  RECNOJC7,"
cQuery += " JC7.JC7_NUMRA  NUMRA" 
cQuery += " "
cQuery += "FROM"
cQuery += " "+RetSQLName("JC7")+" JC7 
cQuery += "WHERE"
cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JC7.JC7_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery += " and JC7.JC7_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery += " and JC7.JC7_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery += " and JC7.JC7_TURMA  = '"+JBK->JBK_TURMA +"'"
cQuery += " and JC7_DISCIP  = '"+cDiscip+"'"  
If lSubTurma 
	cQuery += " and JC7.JC7_SUBTUR  = '"+cSubTur+"'" 
EndIf 
cQuery += " and JC7.JC7_OUTCUR = ' '"
If lSeq
	cQuery += " AND JC7.JC7_SEQ = ( SELECT MAX(JC71.JC7_SEQ) SEQ FROM "
	cQuery += RetSqlName("JC7") + " JC71 WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JC71.JC7_NUMRA = JC7.JC7_NUMRA "
	cQuery += " AND JC71.JC7_CODCUR = JC7.JC7_CODCUR  "
	cQuery += " AND JC71.JC7_PERLET = JC7.JC7_PERLET  "
	cQuery += " AND JC71.JC7_HABILI = JC7.JC7_HABILI "
	cQuery += " AND JC71.JC7_TURMA = JC7.JC7_TURMA "
	cQuery += " AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
	cQuery += " AND JC71.D_E_L_E_T_ = ' ' "
EndIf
cQuery += " "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUB", .F., .T.)

QRYSUB->( dbEval( {|| nTot++ } ) )
QRYSUB->( dbGoTop() ) 
  
If nTot == 0 .AND. !lNogrv 

	cQuery1 := " DELETE FROM "+retsqlname("JC7")+" 
	cQuery1 += " WHERE "
	cQuery1 += " JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ <> '*'"
	cQuery1 += " and JC7_CODCUR = '"+JBK->JBK_CODCUR+"'"
	cQuery1 += " and JC7_PERLET = '"+JBK->JBK_PERLET+"'"
	cQuery1 += " and JC7_HABILI = '"+JBK->JBK_HABILI+"'"
	cQuery1 += " and JC7_TURMA  = '"+JBK->JBK_TURMA +"'"   
	cQuery1 += " and JC7_DISCIP  = '"+cDiscip+"'" 
	cQuery1 += " and JC7_OUTCUR = ' '"  
	If lSubTurma 
   		cQuery += " and JC7.JC7_SUBTUR  = '"+cSubTur+"'" 
	EndIf 
	TcSqlExec( cQuery1 )
	TcSqlExec( "commit" )
	
Endif  

QRYSUB->( dbCloseArea() )


cQuery := "SELECT "
cQuery += " JD2_AULA AULA "
cQuery += "FROM"
cQuery += " "+RetSQLName("JD2")+" JD2 
cQuery += "WHERE"
cQuery += " JD2.JD2_FILIAL = '"+xFilial("JD2")+"' and JD2.D_E_L_E_T_ <> '*'" 
cQuery += " and JD2.JD2_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery += " and JD2.JD2_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery += " and JD2.JD2_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery += " and JD2.JD2_TURMA  = '"+JBK->JBK_TURMA +"'" 
cQuery += " and JD2.JD2_REALIZ  = '2'"  

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYDELS", .F., .T.)

While QRYDELS->(!EOF())

	cQuery1 := " DELETE FROM "+retsqlname("JC7")+ " 
	cQuery1 += " WHERE "
	cQuery1 += " JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ <> '*'"
	cQuery1 += " and ((JC7_CODCUR = '"+M->JBK_CODCUR+"'"
	cQuery1 += " and JC7_PERLET = '"+M->JBK_PERLET+"'"
	cQuery1 += " and JC7_HABILI = '"+M->JBK_HABILI+"'"
	cQuery1 += " and JC7_TURMA  = '"+M->JBK_TURMA +"')"
	cQuery1 += " or (JC7_OUTCUR = '"+M->JBK_CODCUR+"'"
	cQuery1 += " and JC7_OUTPER = '"+M->JBK_PERLET+"'"
	cQuery1 += " and JC7_OUTHAB = '"+M->JBK_HABILI+"'"
	cQuery1 += " and JC7_OUTTUR  = '"+M->JBK_TURMA +"'))"   
	cQuery1 += " and JC7_AULA  = '"+QRYDELS->AULA+"'" 
	TcSqlExec( cQuery1 )   
	
	QRYDELS->( DbSkip() )
	
End

QRYDELS->( dbCloseArea() )

Return .T.	



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc180ACrGrบAutor  ณFernando Amorim     บ Data ณ  30/Jun/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa o Wizard                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Acaa180A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Ac180ACrGr(aCmps) 

Local lret  		:= !Empty(cCoddis) .And. !Empty(dDataini) .And. !Empty(dDataFim) .And. !Empty(cCodHor).And. !Empty(cLocal) .And. ;
					   !Empty(cPredio) .And. !Empty(cAndar) .And. !Empty(cSala) .And. !Empty(cHoraDe) .And. !Empty(cHoraAt)
Local dX 			:= ctod( space(8) ) 
Local lAula 		:= .T.   	
Local i		   		:= 0 
Local j		   		:= 0 
Local lAssist		:= .T.
Local cAula    		:= "001" 
Local nPosDisc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"}) 
Local nPosLoc		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODLOC"})
Local nPosPre		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODPRE"})
Local nPosAndar		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ANDAR"})
Local nPosSal		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODSAL"})
Local nPosHora1		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA1"})  
Local nPosHora2		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_HORA2"})
Local nPosAula		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"}) 
Local nPosData      := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})               
Local nPosSubTur    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"}) 
Local nPosMatprf   	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"}) 
Local nPosCodHor	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODHOR"}) 
Local nPosItalt		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_ITALT"})
Local nPosRealiz	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REALIZ"})
Local nPosRemune	:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_REMUNE"})  
Local nPosMemo		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CONTEU"}) 
Local nPosSubst		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBST"}) 

If lRet 
	if Len(aCols) > 0
		If !Empty(aCols[1][nPosData] )
   			For i:=1 To Len(aCols)
   				If Val(cAula) < Val(aCols[i][nPosAula])
   					cAula:= aCols[i][nPosAula]
   				Endif
   			Next i
   		  	cAula:=	soma1(cAula)
	   	Else
			lAula := .F.
		Endif
	Else
		lAula := .F.
	Endif

	For dX:= dDataini To  dDataFim
		If cCodDia == Alltrim(str(dow(dX))) .Or. Empty(cCodDia)
			If !AC180AVldDt(dX,lAssist) 
				loop
			Endif
		    If lAula
		   		Aadd(aCols,Array(Len(aHeader)+ 1) )
		   		For j:=1 to Len(aHeader) 
		   			If aHeader[j][10] <> "V"
		   	   	   		aCols[len(acols)][j] := CriaVar( aHeader[j][2] )
		   	   	   	Endif  
		   		next j
		   	Endif  
		   	
			aCols[len(acols)][nPosAula]    		:= cAula
			aCols[len(acols)][nPosDisc]			:= cCoddis
			aCols[len(acols)][nPosDisc + 1]		:= Posicione("JAE",1,xFilial("JAE") + cCoddis ,"JAE_DESC")
			aCols[len(acols)][nPosData]			:= dX
			aCols[len(acols)][nPosCodHor]		:= cCodHor
			aCols[len(acols)][nPosHora1]		:= cHoraDe						
			aCols[len(acols)][nPosHora2]		:= cHoraAt
			aCols[len(acols)][nPosLoc]			:= cLocal 
			aCols[len(acols)][nPosLoc + 1]		:= Posicione("JA3",1,xFilial("JA3") + cLocal ,"JA3_DESLOC") 
			aCols[len(acols)][nPosPre]			:= cPredio
			aCols[len(acols)][nPosPre + 1]		:= Posicione("JA4",1,xFilial("JA4") + cLocal + cPredio ,"JA4_DESPRE")
			aCols[len(acols)][nPosAndar]		:= cAndar
			aCols[len(acols)][nPosSal]			:= cSala
			aCols[len(acols)][nPosSal + 1]		:= Posicione("JA5",1,xFilial("JA5") + cLocal + cPredio + cAndar + cSala ,"JA5_DESCSA")
			aCols[len(acols)][nPosMatprf]		:= cProf 
			aCols[len(acols)][nPosMatprf + 1]	:= Posicione("SRA",1,xFilial("SRA") + cProf ,"RA_NOME")
			If lSubTur
		   		aCols[len(acols)][nPosSubTur]		:= cSubturma
		 	Endif
			aCols[len(acols)][nPosItalt]		:= "1" 
			aCols[len(acols)][nPosRealiz]		:= "1"
			aCols[len(acols)][nPosRemune]		:= "1"
			aCols[Len(aCols)][nPosMemo] 		:= CriaVar("JD2_CONTEU") 
		    aCols[Len(aCols)][nPosSubst]		:= CriaVar("JD2_SUBST")
		    If ExistBlock( "A180ACPG" )
	  	   	   ACols:=	ExecBlock( "A180ACPG",.F., .F. , {aCols,@aCmps })
		  	EndIf
		    
			aCols[Len(aCols)][len(aHeader)+1 ]	:= .F.
	   
	   		cAula:=	soma1(cAula)
	   		lAula := .T. 
	   	Endif
   Next dX 
Else
	MsgInfo(" Existem campos que devem ser preenchidos " )        
Endif

Return lRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AotoesบAutor ณ Fernando Amorim    บ Data ณ 30/Jun/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Desativa os botoes CANCELAR e VOLTAR                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA180A                                          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC180Aotoes(oWizard)

oWizard:OBACK:LVISIBLE := .F.	//Botao VOLTAR
oWizard:OCANCEL:LACTIVE := .F.	//Botao CANCELAR

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA180A  บAutor  ณMicrosiga           บ Data ณ  06/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿


Function AC180AMCor(aConf)
Local i	:= 0  
Local nPosAula		:= Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_AULA"})

For i := 1 to Len(aConf) 

	oget:OBROWSE:ACOLUMNS[1]:BCLRBACK := {|| IF(ACOLS[N][nPosAula] == aConf[i][1],              10000000,              16999999)}
next i  
 
return .T.*/ 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA180AtFaNoบAutor  ณDenis D. de Almeida บ Data ณ  11/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua atualiza็ใo de Notas e Faltas nos casos onde a Grade บฑฑ
ฑฑบ          ณ้ Diaria                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A180AtFaNo(cNumra,cCodCur,cPerlet,cHabili,cTurma,cDiscip,cMatPrf,aNotInsert,cProfAnt,cTipGrd1)
local aArea     := GetArea()
local cQuery  	:= ""
local cAlias  	:= GetNextAlias()
local nRecno1 	:= 0
local nPosFlt 	:= 0
local nProfess  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})

jch->( dbsetorder(2) )
jbr->( dbsetorder(1) )
jbs->( dbsetorder(2) )

if lJCGMatprf .and. lJCGItem //Somente atualiza se existir os campos ITEM e MATPRF na tabelas JCG e JCH
	// Efetuando Atualiza็ใo de Professor nas tabelas de Faltas
	if jch->( dbseek( xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )
		while jch->( !eof() .and. jch_filial+jch_numra+jch_codcur+jch_perlet+jch_habili+jch_turma+jch_discip == xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip )
	
			if cTipGrd1 == "2" //Grade diaria
				nPosFlt := Ascan(aCols, {|x| dtos(x[GDFieldPos("JD2_DATA")])+x[GDFieldPos("JD2_CODDIS")] == dtos(jch->jch_data)+jch->jch_discip  })		
				if nPosFlt > 0
					if alltrim(jch->jch_matprf) != alltrim(aCols[nPosFlt,nProfess]) 
						if Ascan( aNotInsert,{|x| dtos(x[6]) == dtos(jch->jch_data) } ) == 0					
							//Procurando por cabe็alho de Faltas
							cQuery := " select   jcg.r_e_c_n_o_ recnojcg "
							cQuery += "     from "+retsqlname("jcg")+" jcg "
							cQuery += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
							cQuery += "      and jcg.d_e_l_e_t_=' ' "
							cQuery += "      and jcg.jcg_codcur='"+cCodCur+"'	 "
							cQuery += "      and jcg.jcg_perlet='"+cPerlet+"' "
							cQuery += "      and jcg.jcg_habili='"+cHabili+"' "
							cQuery += "      and jcg.jcg_turma ='"+cTurma+"' "
							cQuery += "      and jcg.jcg_discip='"+cDiscip+"' " 
							cQuery += "      and jcg.jcg_data  ='"+Dtos(jch->jch_data)+"' "
							cQuery += "      and jcg.jcg_item  ='"+jch->jch_item+"' "
							cQuery := ChangeQuery(cQuery)  
							if select(cAlias) > 0
								(cAlias)->( dbCloseArea() )	
							endif
							dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
							
							(cAlias)->( dbgotop() )
							if (cAlias)->( !eof() )
								nRecno1 := (cAlias)->recnojcg	 
								jcg->( dbgoto(nRecno1) )
								reclock("jcg", .f.)
								jcg->jcg_matprf := Padr(aCols[nPosFlt,nProfess],tamsx3("jbl_matprf")[1])	
								jcg->( MsUnlock() )	
							endif 
							reclock("jch", .f.)
							jch->jch_matprf := Padr(aCols[nPosFlt,nProfess],tamsx3("jbl_matprf")[1])	
							jch->( MsUnlock() )                                                 
						endif
					endif                                                              
				endif
			else //Tratamento para Grade semanal
	
				if alltrim(JCH->JCH_MATPRF) == alltrim(cProfAnt)
					//Procurando por cabe็alho de Faltas
					cQuery := " select   jcg.r_e_c_n_o_ recnojcg "
					cQuery += "     from "+retsqlname("jcg")+" jcg "
					cQuery += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
					cQuery += "      and jcg.d_e_l_e_t_=' ' "
					cQuery += "      and jcg.jcg_codcur='"+cCodCur+"'	 "
					cQuery += "      and jcg.jcg_perlet='"+cPerlet+"' "
					cQuery += "      and jcg.jcg_habili='"+cHabili+"' "
					cQuery += "      and jcg.jcg_turma ='"+cTurma+"' "
					cQuery += "      and jcg.jcg_discip='"+cDiscip+"' " 
					cQuery += "      and jcg.jcg_matprf  ='"+cProfAnt+"' "
					cQuery += "      and jcg.jcg_item  ='"+jch->jch_item+"' "
					cQuery := ChangeQuery(cQuery)  
					if select(cAlias) > 0
						(cAlias)->( dbCloseArea() )	
					endif
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
					
					//Atualiza tabela JCG
					while (cAlias)->( !eof() )
						jcg->( dbgoto((cAlias)->recnojcg) )
						reclock("jcg", .f.)
						jcg->jcg_matprf := cMatPrf
						jcg->( MsUnlock() )
						(cAlias)->( dbSkip() )
					end 
	                
					//Atualiza tabela JCH
					RecLock("JCH", .F.)
					JCH->JCH_MATPRF := cMatPrf
					JCH->( MsUnlock() )
				endif
				
			endif
	
			jch->( dbskip() )
		end         
	endif
endif

// Efetuando Atualiza็ใo de Professor nas tabelas de Cabe็alho de Notas
if jbr->( dbseek( xfilial("JBR")+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )
	while jbr->( !eof() .and. jbr_filial+jbr_codcur+jbr_perlet+jbr_habili+jbr_turma+jbr_coddis == xfilial("JBR")+cCodCur+cPerlet+cHabili+cTurma+cDiscip )				
		if alltrim(jbr->jbr_matprf) != alltrim(cMatPrf)
			reclock("jbr", .f.)
			jbr->jbr_matprf := Padr(cMatPrf,tamsx3("jbl_matprf")[1])	
			jbr->( MsUnlock() )        
		endif         
		jbr->( dbskip() )
	end
endif
// Efetuando Atualiza็ใo de Professor nas tabelas de Notas
if jbs->( dbseek( xfilial("JBS")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )  
	while jbs->( !eof() .and. jbs_filial+jbs_numra+jbs_codcur+jbs_perlet+jbs_habili+jbs_turma+jbs_coddis == xfilial("JBS")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip )
		if alltrim(jbs->jbs_matprf) != alltrim(cMatPrf)
			reclock("jbs", .f.)
			jbs->jbs_matprf := Padr(cMatPrf,tamsx3("jbl_matprf")[1])	
			jbs->( MsUnlock() )        
		endif 
		jbs->( dbskip() )
	end
endif

if select(cAlias) > 0
	(cAlias)->( dbCloseArea() )	
endif      

RestArea( aArea )

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออหออออออออออออออออออออออหออออออหอออออออออออปฑฑ
ฑฑบFuncao    ณ A180ExtCP0 บAutorบ Eduardo de Souza     บ Data บ 04/05/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออสออออออออออออออออออออออสออออออสอออออออออออนฑฑ
ฑฑบDescricao ณRetorna se a chave eh valida ou nao                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A180ExtCPO()
Return ExistCpo("JAS",M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JD2_CODDIS,2) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180ACOMPบAutor  ณFernando Amorim     บ Data ณ  21/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCompartibiliza a JC7 com a JBL	                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP          		                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180ACOMP()
Local 	cQuery	:= ""
Local 	cQuery1	:= "" 
Local 	cQuery2	:= "" 
Local 	cSitdis	:= ""
Local	cSituac	:= ""			
Local	cOutCur	:= ""
Local 	cOutPer	:= ""
Local	cOUTHAB	:= ""
Local	cOUTTUR	:= ""
Local	nMEDFIM	:= 0
Local	nMEDANT	:= 0
Local	nMEDCON	:= 0
Local	cDISDP	:= ""
Local	cSITDP	:= ""
Local	cBOLETO	:= ""
Local	cDPBAIX	:= ""
Local	cCURDP	:= ""
Local	cPERDP	:= ""
Local	cHABDP	:= ""
Local	cTURDP	:= ""
Local	cCURORI	:= ""
Local 	cPERORI	:= ""
Local	cHABORI	:= ""
Local   cTURORI	:= ""
Local	cDISORI	:= ""
Local	cSITORI	:= ""
Local	cCODINS	:= ""
Local	cANOINS	:= ""
Local	cDESMCO	:= ""
Local 	cSubtur	:= "" 
Local 	lAluDp	:= .F.


cQuery := " SELECT JBL_CODCUR CODCUR, JBL_PERLET PERLET, JBL_HABILI HABILI, JBL_TURMA TURMA, JBL_DIASEM DIASEM, JBL_CODDIS CODDIS, JBL_CODHOR CODHOR  ,JBL_HORA1 HORA1, JBL_HORA2 HORA2, JBL_CODLOC CODLOC, JBL_CODPRE CODPRE, JBL_ANDAR ANDAR, JBL_CODSAL CODSAL, JBL_SUBTUR SUBTUR, JBL_ITEM ITEM, JBL_MATPRF MATPRF "
cQuery += " FROM "
cQuery += " 	"+RetSqlName("JBL")+" JBL Left join " +RetSqlName("JC7")+ " JC7 on (  "    
cQuery += " JC7_FILIAL = '"+xFilial("JC7")+"' AND"              
cQuery += " JBL_CODCUR = JC7_CODCUR AND"
cQuery += " JBL_PERLET = JC7_PERLET AND"
cQuery += " JBL_HABILI = JC7_HABILI AND"
cQuery += " JBL_TURMA  = JC7_TURMA  AND"
cQuery += " JBL_DIASEM = JC7_DIASEM AND"
cQuery += " JBL_CODDIS = JC7_DISCIP AND"
cQuery += " JBL_HORA1  = JC7_HORA1  AND"
cQuery += " JBL_CODLOC = JC7_CODLOC AND"
cQuery += " JBL_CODPRE = JC7_CODPRE AND"
cQuery += " JBL_ANDAR  = JC7_ANDAR  AND"
cQuery += " JBL_CODSAL = JC7_CODSAL  AND"
if lSubTur
	cQuery += " JBL.JBL_SUBTUR = JC7.JC7_SUBTUR AND"
endif 
cQuery += " JC7.JC7_NUMRA = '"+QRYJBE->NUMRA+" ' "
cQuery += " And JC7.D_E_L_E_T_ = ' ' )"
cQuery += " WHERE "
cQuery += " JBL_FILIAL = '"+xFilial("JBL")+"' AND"
cQuery += " JC7.JC7_CODCUR is Null " 
cQuery += " and JBL.JBL_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery += " and JBL.JBL_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery += " and JBL.JBL_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery += " and JBL.JBL_TURMA  = '"+JBK->JBK_TURMA +"'" 
cQuery += " And JBL.D_E_L_E_T_ = ' '    "
	     
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"JC7JBL", .F., .T.) 

JC7->(DbSetOrder(1) )
JBL->(DbSetOrder(1) )

While JC7JBL->( !eof() )
	

	JBL->(DbSeek(xFilial("JBL") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + JC7JBL->CODDIS))  
	JC7->(DbSeek(xFilial("JC7")+ QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + JC7JBL->CODDIS))
    
    cSubtur := JC7->JC7_SUBTUR  
    
	cSitdis	:= JC7->JC7_SITDIS
	cSituac	:= JC7->JC7_SITUAC			
	cOutCur	:= JC7->JC7_OUTCUR
	cOutPer	:= JC7->JC7_OUTPER
	cOUTHAB	:= JC7->JC7_OUTHAB
	cOUTTUR	:= JC7->JC7_OUTTUR
	nMEDFIM	:= JC7->JC7_MEDFIM
	nMEDANT	:= JC7->JC7_MEDANT
	nMEDCON	:= JC7->JC7_MEDCON
	cDISDP	:= JC7->JC7_DISDP
	cSITDP	:= JC7->JC7_SITDP
	cBOLETO	:= JC7->JC7_BOLETO
	cDPBAIX	:= JC7->JC7_DPBAIX
	cCURDP	:= JC7->JC7_CURDP
	cPERDP	:= JC7->JC7_PERDP
	cHABDP	:= JC7->JC7_HABDP
	cTURDP	:= JC7->JC7_TURDP
	cCURORI	:= JC7->JC7_CURORI
 	cPERORI	:= JC7->JC7_PERORI
	cHABORI	:= JC7->JC7_HABORI
   	cTURORI	:= JC7->JC7_TURORI
	cDISORI	:= JC7->JC7_DISORI
	cSITORI	:= JC7->JC7_SITORI
	cCODINS	:= JC7->JC7_CODINS
	cANOINS	:= JC7->JC7_ANOINS
	cDESMCO	:= JC7->JC7_DESMCO
	  
    lAluDp :=.F.
    JBE->( DbSetOrder ( 1 ) )
	If JBE->(DbSeek( xFilial("JBE") + QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA))
    	If JBE->JBE_TIPO $ "25"
    	     lAluDp :=.T.
    	Endif

	Endif
	If !JC7->(DbSeek( xFilial("JC7") + QRYJBE->NUMRA + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + JC7JBL->CODDIS + JC7JBL->CODLOC + JC7JBL->CODPRE + JC7JBL->ANDAR + JC7JBL->CODSAL + JC7JBL->DIASEM + JC7JBL->HORA1 )  )
    	If cSubtur == JC7JBL->SUBTUR
		  	RecLock( "JC7", .T. )
		  	
			JC7->JC7_FILIAL	:= xFilial("JC7")
			JC7->JC7_NUMRA	:= QRYJBE->NUMRA
			JC7->JC7_CODCUR	:= M->JBK_CODCUR	
			JC7->JC7_PERLET	:= M->JBK_PERLET
			JC7->JC7_HABILI	:= M->JBK_HABILI
			JC7->JC7_TURMA	:= M->JBK_TURMA
			JC7->JC7_DISCIP	:= JC7JBL->CODDIS 
			JC7->JC7_DIASEM	:= JC7JBL->DIASEM
			JC7->JC7_CODHOR	:= JC7JBL->CODHOR
			JC7->JC7_HORA1	:= JC7JBL->HORA1 
			JC7->JC7_HORA2	:= JC7JBL->HORA2
			JC7->JC7_CODLOC	:= JC7JBL->CODLOC
			JC7->JC7_CODPRE	:= JC7JBL->CODPRE 
			JC7->JC7_ANDAR	:= JC7JBL->ANDAR 
			JC7->JC7_CODSAL	:= JC7JBL->CODSAL
			if lSubTur
				JC7->JC7_SUBTUR := JC7JBL->SUBTUR 
			Endif
			JC7->JC7_AULA 	:= JC7JBL->ITEM
				
			JC7->JC7_SITDIS	:= If(!Empty(cSitdis),cSitdis,"010")
			JC7->JC7_SITUAC	:= If(lAluDp .And. Empty(cSituac),"A",If(!Empty(cSituac),cSituac,"1" ))
			JC7->JC7_OUTCUR	:= cOutCur
			JC7->JC7_OUTPER	:= cOutPer
			JC7->JC7_OUTHAB	:= cOUTHAB
			JC7->JC7_OUTTUR	:= cOUTTUR
			JC7->JC7_MEDFIM	:= nMEDFIM
			JC7->JC7_MEDANT	:= nMEDANT
			JC7->JC7_MEDCON	:= nMEDCON
			JC7->JC7_DISDP	:= cDISDP
			JC7->JC7_SITDP	:= cSITDP
			JC7->JC7_BOLETO	:= cBOLETO
			JC7->JC7_DPBAIX	:= cDPBAIX
			JC7->JC7_CURDP	:= cCURDP
			JC7->JC7_PERDP	:= cPERDP
			JC7->JC7_HABDP	:= cHABDP
			JC7->JC7_TURDP	:= cTURDP
			JC7->JC7_CURORI	:= cCURORI
		 	JC7->JC7_PERORI	:= cPERORI
			JC7->JC7_HABORI	:= cHABORI
		   	JC7->JC7_TURORI	:= cTURORI
			JC7->JC7_DISORI	:= cDISORI
			JC7->JC7_SITORI	:= cSITORI
			JC7->JC7_CODINS	:= cCODINS
			JC7->JC7_ANOINS	:= cANOINS
			JC7->JC7_DESMCO	:= cDESMCO
			if JC7->(FieldPos("JC7_SEQ")) > 0
				JC7->JC7_SEQ    := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
			endif
			JC7->JC7_CODPRF	:= JC7JBL->MATPRF 
			JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
			JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
			JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
			JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
			JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
			JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
			JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
			
			JC7->( msUnlock() )
		Endif
	Endif
	
	JC7JBL->( DbSkip() )
End
JC7JBL->( dbCloseArea() )



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ฟ
//ณVerifica se hแ diferen็a nos campos JC7_AULA com JBL_ITEM e ajusta para ficar igual.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ู


cQuery1 := "SELECT "
cQuery1 += " JC7.R_E_C_N_O_  RECNOJC7, min(JBL.JBL_ITEM)ITEM, JC7.JC7_AULA AULA"
cQuery1 += "FROM"
cQuery1 += " "+RetSQLName("JC7")+" JC7, "   
cQuery1 += " "+RetSQLName("JBL")+" JBL " 
cQuery1 += "WHERE"
cQuery1 += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"   
cQuery1 += " and JBL.JBL_FILIAL = '"+xFilial("JBL")+"' and JBL.D_E_L_E_T_ <> '*'"
cQuery1 += " and JC7.JC7_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery1 += " and JC7.JC7_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery1 += " and JC7.JC7_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery1 += " and JC7.JC7_TURMA  = '"+JBK->JBK_TURMA +"'"
cQuery1 += " and JC7.JC7_DISCIP  = JBL.JBL_CODDIS " 
cQuery1 += " and JC7.JC7_CODLOC  = JBL.JBL_CODLOC " 
cQuery1 += " and JC7.JC7_CODPRE  = JBL.JBL_CODPRE "
cQuery1 += " and JC7.JC7_ANDAR   = JBL.JBL_ANDAR "
cQuery1 += " and JC7.JC7_CODSAL  = JBL.JBL_CODSAL " 
cQuery1 += " and JC7.JC7_DIASEM  = JBL.JBL_DIASEM " 
cQuery1 += " and JC7.JC7_CODHOR  = JBL.JBL_CODHOR " 
cQuery1 += " and JC7.JC7_HORA1   = JBL.JBL_HORA1  "
cQuery1 += " and JC7.R_E_C_N_O_ not in (select JC71.R_E_C_N_O_ from "+RetSQLName("JC7")+" JC71 , "+RetSQLName("JBL")+" JBL1 "
cQuery1 += "							WHERE JC71.JC7_FILIAL = '"+xFilial("JC7")+"' AND JC71.D_E_L_E_T_ <> '*' And JBL1.JBL_FILIAL = '"+xFilial("JBL")+"  ' AND JBL1.D_E_L_E_T_ <> '*' "
cQuery1 += "							AND JC71.JC7_CODCUR = '"+JBK->JBK_CODCUR+"' AND JC71.JC7_PERLET = '"+JBK->JBK_PERLET+"' AND JC71.JC7_HABILI = '"+JBK->JBK_HABILI+"' AND JC71.JC7_TURMA = '"+JBK->JBK_TURMA +"' "
cQuery1 += "							AND JC71.JC7_DISCIP = JBL1.JBL_CODDIS AND JC71.JC7_CODLOC = JBL1.JBL_CODLOC AND JC71.JC7_CODPRE = JBL1.JBL_CODPRE  "
cQuery1 += "							AND JC71.JC7_ANDAR = JBL1.JBL_ANDAR AND JC71.JC7_CODSAL = JBL1.JBL_CODSAL AND JC71.JC7_DIASEM = JBL1.JBL_DIASEM "
cQuery1 += "							AND JC71.JC7_CODHOR = JBL1.JBL_CODHOR AND JC71.JC7_HORA1 = JBL1.JBL_HORA1   "
cQuery1 += "							AND JC71.JC7_SUBTUR = JBL1.JBL_SUBTUR AND JC71.JC7_OUTCUR = ' ' "
cQuery1 += "							AND JC71.JC7_AULA = JBL1.JBL_ITEM )"
If lSubTur 
	cQuery1 += " and JC7.JC7_SUBTUR  = JBL.JBL_SUBTUR " 
EndIf
cQuery1 += " and JC7.JC7_OUTCUR = ' '"
cQuery1 += " Group by  JC7.R_E_C_N_O_, JBL_ITEM, JC7_AULA "
cQuery1 += " having JC7.JC7_AULA  <> Min(JBL.JBL_ITEM)  " 
					
cQuery1 := ChangeQuery( cQuery1 )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery1),"QRYC7BL", .F., .T.)

While QRYC7BL->( !eof() ) 
	JC7->(DbGoTo(QRYC7BL->RECNOJC7))
	RecLock("JC7",.F.)
	JC7->JC7_AULA := QRYC7BL->ITEM 
	JC7->( MsUnlock() )
	QRYC7BL->(dbSkip())
End
QRYC7BL->( dbCloseArea() )


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ฟ
//ณVerifica se hแ diferen็a nas aulas da  JC7_AULA com JBL_ITEM e ajusta para ficar igual.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ู
 
cQuery2 := "SELECT "
cQuery2	+= " JC7.R_E_C_N_O_ RECNOJC7 "
cQuery2	+= " FROM "
cQuery2 += " "+RetSQLName("JBL")+" JBL, "   
cQuery2 += " "+RetSQLName("JC7")+" JC7 "  
cQuery2 += "WHERE"
cQuery2 += " JBL.JBL_FILIAL = '"+xFilial("JBL")+"' and JBL.D_E_L_E_T_ <> '*'"   
cQuery2 += " and JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'" 
cQuery2 += " and JBL_CODCUR = JC7_CODCUR AND "
cQuery2 += " JBL_PERLET = JC7_PERLET AND  "
cQuery2 += " JBL_HABILI = JC7_HABILI AND  "
cQuery2 += " JBL_TURMA  = JC7_TURMA  AND  "
cQuery2 += " JBL_ITEM = JC7_AULA  AND  "
cQuery2 += " (JBL_Hora1 <> JC7_HORA1 or JBL_CODDIS <> JC7_DISCIP or JBL_CODHOR <> JC7_CODHOR or JC7_DIASEM <> JBL_DIASEM) and "
cQuery2 += " JBL.JBL_SUBTUR = JC7.JC7_SUBTUR AND  "
cQuery2 += " JC7.JC7_NUMRA = '"+QRYJBE->NUMRA+" ' " 
cQuery2 += " And JC7.D_E_L_E_T_ = ' ' and   "
 
cQuery2 += " JBL.JBL_CODCUR = '"+JBK->JBK_CODCUR+"'"
cQuery2 += " and JBL.JBL_PERLET = '"+JBK->JBK_PERLET+"'"
cQuery2 += " and JBL.JBL_HABILI = '"+JBK->JBK_HABILI+"'"
cQuery2 += " and JBL.JBL_TURMA  = '"+JBK->JBK_TURMA+"'"

cQuery2 := ChangeQuery( cQuery2 )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),"QRYDJC7", .F., .T.)

While QRYDJC7->( !eof() ) 
	JC7->(DbGoTo(QRYDJC7->RECNOJC7))
	RecLock("JC7",.F.)
	JC7->( dbDelete() )
	JC7->( MsUnlock() )
	QRYDJC7->(dbSkip())
End
QRYDJC7->( dbCloseArea() )



Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AVSUBบAutor  ณFernando Amorim     บ Data ณ  28/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se pode incluir uma data para substitui็ใo de aula  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AVSUB()
Local lRet := .F.

If GdFieldGet("JD2_REALIZ",n) == "2" 
	lRet := .T.  
Else
	msgAlert(" Nใo ้ possivel informar uma data, pois o campo JD2_REALIZ ( Aula realiza) estแ com conteudo igual a SIM.") 
Endif 


Return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180AVREAบAutor  ณFernando Amorim     บ Data ณ  28/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se pode incluir uma data para substitui็ใo de aula  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180AVREA()
Local lRet := .F.

If Empty(GdFieldGet("JD2_SUBST",n))
	lRet := .T.  
Endif 


Return lRet     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA180ValAssบAutor  ณKaren Honda         บ Data ณ  07/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de valida็ใo dos campos do Assistente                บฑฑ
ฑฑบParametrosณnTipo:define de qual objeto esta sendo chamado              บฑฑ
ฑฑบParametrosณ1 - Discip              									  บฑฑ
ฑฑบ          ณ2 - CodHor              									  บฑฑ
ฑฑบ          ณ3 - Local              									  บฑฑ
ฑฑบ          ณ4 - Predio             									  บฑฑ
ฑฑบ          ณ5 - Andar              									  บฑฑ
ฑฑบ          ณ6 - Sala             										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function A180ValAss(nTipo)
Local lRet := .T.

If nTipo == 1 
	//disciplina      
	JAS->( DBSetOrder(2) ) //JAS_FILIAL, JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS, R_E_C_N_O_, D_E_L_E_T_
	If !Empty(cCoddis) .and. JAS->( !DBSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + cCoddis  ) )
        lRet := .F.
        MsgStop(STR0107) //"Dado invแlido!" 
    EndIf
ElseIf nTipo == 2
	//CodHorario            
	If !Empty(cCodHor) .and. Posicione("JBC", 1, xFilial("JBC")+cCodHor, "JBC_TURNO") <> M->JBK_TURNO
        lRet := .F.
        MsgStop(STR0107) //"Dado invแlido" 
    EndIf

ElseIf nTipo == 3
	//Local
	JA5->( DBSetOrder(1) ) //JA5_FILIAL, JA5_CODLOC, JA5_CODPRE, JA5_ANDAR, JA5_CODSAL, R_E_C_N_O_, D_E_L_E_T_
	If !Empty(cLocal) .and. JA5->( !DBSeek(xFilial("JA5") + cLocal) )
        lRet := .F.
		MsgStop(STR0107) //"Dado invแlido" 
    EndIf

ElseIf nTipo == 4
	//Predio
	JA5->( DBSetOrder(1) ) //JA5_FILIAL, JA5_CODLOC, JA5_CODPRE, JA5_ANDAR, JA5_CODSAL, R_E_C_N_O_, D_E_L_E_T_
	If !Empty(cPredio) .and. JA5->( !DBSeek(xFilial("JA5") + cLocal + cPredio) )
        lRet := .F.
		MsgStop(STR0107) //"Dado invแlido" 
    EndIf

ElseIf nTipo == 5
	//Andar
	JA5->( DBSetOrder(1) ) //JA5_FILIAL, JA5_CODLOC, JA5_CODPRE, JA5_ANDAR, JA5_CODSAL, R_E_C_N_O_, D_E_L_E_T_
	If !Empty(cAndar) .and. JA5->( !DBSeek(xFilial("JA5") + cLocal + cPredio + cAndar) )
        lRet := .F.
		MsgStop(STR0107) //"Dado invแlido" 
    EndIf

ElseIf nTipo == 6
	//Sala
	JA5->( DBSetOrder(1) ) //JA5_FILIAL, JA5_CODLOC, JA5_CODPRE, JA5_ANDAR, JA5_CODSAL, R_E_C_N_O_, D_E_L_E_T_
	If !Empty(cSala) .and. JA5->( !DBSeek(xFilial("JA5") + cLocal + cPredio + cAndar + cSala) )
        lRet := .F.
		MsgStop(STR0107) //"Dado invแlido" 
    EndIf

EndIf
                  
Return lRet           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC180VDT   Autor  ณLuis Gustavo        บ Data ณ  01/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSe houver apontamento de notas para a data referente        บฑฑ
ฑฑบ          ณnใo sera possivel alterar o campo JD2_REALIZ para "NAO"     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC180VDT () 

Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local cQuery 	:= ""  
Local lRet		:= .T.


cQuery := "SELECT "
cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
		
If lSubTurma
	cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT "
Else
	cQuery +=", JCG.JCG_DATA DAT "
Endif                           
			
cQuery +="FROM  "+RetSQLName("JCG")+" JCG "  
			
cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "     
			
cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "  
cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
cQuery += "and JCG.JCG_DISCIP  = '" + acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})] + "' " 
cQuery += "and JCG.JCG_DATA  = '" + dTos(acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})])+ "' " 
If lSubTurma
	cQuery += "and JCG.JCG_SUBTUR   = '" +acolsant[n][Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_SUBTUR"})]+ "' "
Endif
			
cQuery := ChangeQuery(cQuery)    
		
		
If Select("QRB") > 0
	QRB->(dbCloseArea())
Endif
				
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)

If !("QRB")->( EOF() )
	lRet := .F.
Endif

If !lRet
	ALERT(STR0108)
Endif	

Return lRet





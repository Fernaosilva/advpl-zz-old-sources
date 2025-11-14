#INCLUDE "ACAA110.ch"
#INCLUDE "Protheus.ch"  
#INCLUDE "apwizard.ch"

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
#define _CMD 4  //Cod. do Modelo Curricular utilizado no Componente
#define _MOD 5  //Estrutura do Modelo Curricular utilizado no Componente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posiçoes do TWBROWSE de Periodo Letivo    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
#define _OK     1  //Seleção do Periodo Letivo
#define _PERLET 2  //Codigo do Periodo Letivo
#define _DPERLE 3  //Descrição  do Periodo Letivo
#define _HABILI 4  //Codigo da Habilidade
#define _DHABIL 5  //Descrição da Habilidade                                                                                               


Static lMvLiber     := GetNewPar("MV_ACLIBC",.F.) //Libera Curso para cadastro com Carga Horária inferior a total do Curso

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA110  ³ Autor ³ Marco Aurelio         ³ Data ³ 05/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Curso Vigente                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA110()


Local aCores  := 	{{	"JAH->JAH_STATUS == '1'", "BR_VERDE"		},;		// Em Andamento
					{	"JAH->JAH_STATUS == '2'", "BR_VERMELHO" 	},;		// Encerrado
					{	"JAH->JAH_STATUS == '3'", "BR_AZUL" 	}}          // Sem Grade
                            
Private lOutCur 	:= JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0
Private lExistJI1 	:= TCCanOpen(RetSqlName("JI1"))
Private lTipoAt		:= JBV->( FieldPos("JBV_TIPOAT") ) > 0  // Variavel logic apara verificar se o campo JBV_TIPOAT existe
Private lNaoCic 	:= JAH->( FieldPos("JAH_MANCIC") ) > 0  // campo referente a matricula nao ciclica.
   

Private aRotina	:= MenuDef(lExistJI1)	// Implementa Menu Funcional

Private aMemos 	  := 	{	{ "JAH_MEMO1", "JAH_ESCOPO" },;
							{ "JAH_MEMO2", "JAH_PREREQ" },;
							{ "JAH_MEMO3", "JAH_DECRET" }	}
Private aMemosDis  := 	{	{ "JAS_MEMO1", "JAS_CONTEU" },;
							{ "JAS_MEMO2", "JAS_BIBLIO" }	}
							

Private cCadastro := STR0010 //"Curso Vigente"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    := {}
Private lAlterDis := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fazer outros ajustes nos dicionarios - 05/10/2004³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()
AjustaSx3("JAR_CRIAVA",	"3=Frequencia", "3=Frecuencia", "3=Frequency")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JAH",,,,,,aCores )

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Man ³ Autor ³ Marco Aurelio         ³ Data ³ 05/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao de Cursos X Per.Letivo   	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA110Man(cAlias,nReg,nOpc,lDup)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±³          ³ lDup  = Determina que esta rotina foi chamada pela rotina  ³±±
±±³          ³         "Duplicar" quando .T.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Man(cAlias,nReg,nOpc,lDup)
Local oDlg                        		// Janela de dados
Local aBotoes      := {}               	// Botoes especificos da Enchoice
Local aUser        := {}				// Vetor com as informacoes do usuario do sistema 
Local cCodCur      := ""               	// Codigo auxiliar usado na opcao Duplicar   
Local cCampo       := ""               	// Auxiliar para criacao das colunas do aCols
Local lLinJARVazia := ""               	// Linha vazia no aCols do arquivo JAR quando .T.
Local lLinJAJVazia := ""               	// Linha vazia no aCols do arquivo JAJ quando .T.
Local cKeyJAH      := "" 				// Chave de pesquisa para preenchimento do aCols
Local cKeyJAW      := "" 				// Chave de pesquisa para preenchimento do aCols
Local nSavRec      := JAH->(RecNo())   	// Guarda posicao da linha da MBrowse      
Local aLinGD       := 0  				// Array contendo linha auxiliar para geracao do aCols
Local nInd         := 0  				// Contador de laco For/Next
Local cCpoVar      := ""				// Campos para criacao de variaveis de memoria
Local cUserID      := ""				// Codigo do usuario do sistema
Local nOpca        := 0  				// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada
Local nElem        := 0
Local nPosPer
Local nPosPerLet
Local nPosHabili
Local nPosDesLet
Local nPosCarga
Local nPosCriava
Local nPosEqvCon
Local nPosECDesc
Local cCriava
Local cEqvCon
Local cECDesc
Local i
Local lAC110BUT := ExistBlock("AC110BUT") //Variavel logica que verifica se o ponto de entrada "AC110BUT" existe.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com os campos que deve ter o conteudo alterado na Duplicacao.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoZero := { "JAR_QTDRES", "JAR_QTDMAT", "JAR_QTDLIV", "JAR_TRANSF" }
lDup   := If(ValType(lDup)=="L",lDup,.f.) 		// Parametro recebido pela funcao
AAdd(aBotoes,{"POSCLI",  {|| A110Coorde("JAJ",nOpc,nReg) }, STR0011, STR0041 })//"Coordenadores" ### "Coord."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada criado para adicionar botoes na EnchoiceBar.³
//³Criado por: Cristiane T. Silva - Siga 6393        		    ³                     	
//³Data:  07/03/2007                                    		³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBotoes:= Iif(lAC110BUT, ExecBlock( "AC110BUT",.F., .F., {aBotoes, nOpc } ), aBotoes)   

Private nUsado := 0
Private aTela[0,0]
Private aGets[0]
Private aHeader[0] 
Private aHeader2[0]
Private aHeaderCoo[0]
Private oGetd 
Private nSaveSX8JAH := GetSX8Len()
Private cFilOri	:= if( lDup, JAH->JAH_FILIAL, xFilial("JAR") )  //Variavel armazema a filial de origem quando for replicacao

if nOpc == 4 .Or. nOpc == 5 
	if !SoftLock("JAH") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
	
	if ! ACNivSec( JAH->JAH_CURSO )
		Return( NIL )
	endif	
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Muda caracteristica da manutencao quando opcao Duplicar registro para ³
//³inicializacao de variaveis como sendo alteracao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDup
	INCLUI := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria e gera o aHeader do arquivo JAH(Cursos) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory(cAlias,INCLUI)
            
//cKeyJAH := xFilial("JAR")+M->JAH_CODIGO
cKeyJAH := cFilOri+M->JAH_CODIGO	              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa codigo quando opcao Duplicar registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDup	
	cCodCur := JAH->JAH_CODIGO 	
	M->JAH_CODIGO := GetSXENum("JAH","JAH_CODIGO")		
Endif
	
dbSelectArea("JAR")		// Itens do Curso X Periodo Letivo
dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo
	
lLinJARVazia := !MsSeek(cKeyJAH)

dbSelectArea("JAJ")		// Curso X Coordenadores
dbSetOrder(1)   		// Ordem: Codigo do Curso + Codigo do Coordenador
	
lLinJAJVazia := !MsSeek(cKeyJAH)

dbSelectArea("SX3")
MsSeek("JAR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JAR")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
	
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
						     X3_CAMPO	,; 
						     X3_PICTURE	,;
							 X3_TAMANHO	,;
							 X3_DECIMAL	,;
							 X3_VALID	,;
						 	 X3_USADO	,;
						 	 X3_TIPO	,;
						 	 X3_ARQUIVO	,;
						 	 X3_CONTEXT } )
			
	EndIf

	dbSkip()
	
Endd

MsSeek("JAJ")     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Coordenadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JAJ")
	
	If X3USO(X3_USADO) .And. ( cNivel >= X3_NIVEL )

		Aadd(aHeaderCoo,{alltrim( X3Titulo() )	,;
					   		    X3_CAMPO	,; 
						     	X3_PICTURE	,;
							 	X3_TAMANHO	,;
							 	X3_DECIMAL	,;
							 	X3_VALID	,;
						 	 	X3_USADO	,;
						 	 	X3_TIPO	,;
						 	 	X3_ARQUIVO	,;
						 	 	X3_CONTEXT } )
	EndIf

	dbSkip()
	
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols - Periodo Letivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lLinJARVazia

	aCols := Array( 1, Len(aHeader) +  1 )
	
	dbSelectArea("SX3")
	MsSeek("JAR")
	
	nUsado := 0
	
	While !Eof() .And. (X3_ARQUIVO == "JAR")
	
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
			
			nUsado++
			
			  	If	Alltrim(X3_CAMPO) == "JAR_PERLET"
					aCols[1,nUsado] := "01"
	  			Else 
					aCols[1,nUsado] := CriaVar(alltrim(X3_CAMPO))
				Endif
		Endif
		
		dbSkip()
		
	Enddo                           	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1,nUsado+1] := .F.

ElseIf !lLinJARVazia

	Private aCols := {}
	
	dbSelectArea("JAR")		// Itens do Curso X Periodo Letivo
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo
	
	While JAR->JAR_FILIAL+JAR->JAR_CODCUR == cKeyJAH
	
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 To Len(aHeader)
	
			cCampo := Alltrim(aHeader[nInd,2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o conteudo do campo deve ser alterado quando a opcao e Duplicar.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nElem := Iif(lDup, Ascan(aCpoZero, cCampo), 0)

			If !Empty(nElem)
				aCols[Len(aCols),nInd] := Iif(cCampo == "JAR_QTDLIV", JAR->JAR_QTDVAG, 0)
			ElseIf aHeader[nInd,10] # "V"
				aCols[Len(aCols),nInd] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols),nInd] := CriaVar(cCampo)
			EndIf
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols),Len(aHeader)+1] := .F.
	
		dbSelectArea("JAR")
		dbSkip()
		
	EndDo

	nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_PERLET" } )
	nPosDesLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_DPERLE" } )
	nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_HABILI" } )
	nPosCarga  := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_CARGA" } )
	nPosCriava := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_CRIAVA" } )
	nPosEqvCon := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_EQVCON" } )
	nPosECDesc := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_ECDESC" } )
	cCriava    := Posicione("JAF",6,xFilial("JAF")+"1"+M->JAH_CURSO,"JAF_CRIAVA")
	cEqvCon    := Posicione("JAF",6,xFilial("JAF")+"1"+M->JAH_CURSO,"JAF_EQVCON")
	cECDesc    := Posicione("JDE",1,xFilial("JDE")+cEqvCon,"JDE_DESCRI")
	
   	JAW->( dbSetOrder(1) )
	JAW->( dbSeek( cFilOri+JAH->( JAH_CURSO+JAH_VERSAO ) ) )
	while JAW->( !eof() ) .and. JAW->( JAW_FILIAL+JAW_CURSO+JAW_VERSAO ) == cFilOri+JAH->( JAH_CURSO+JAH_VERSAO )
		if aScan( aCols, {|x| x[nPosPerLet] + x[nPosHabili]  == JAW->JAW_PERLET + JAW->JAW_HABILI } ) == 0
			aAdd(aCols, Array( Len(aHeader)+1 ) )

			For nInd:=1 to Len(aHeader)
				cCampo := Alltrim( aHeader[nInd,2] )

				If cCampo == "JAR_PERLET"	
					aCols[Len(aCols),nPosPerLet] := JAW->JAW_PERLET
				ElseIf cCampo == "JAR_DPERLE"	
					aCols[Len(aCols),nPosDesLet] := JAW->JAW_DPERLE
				ElseIf cCampo == "JAR_HABILI"	
					aCols[Len(aCols),nPosHabili] := JAW->JAW_HABILI
				ElseIf cCampo == "JAR_CARGA"	
					aCols[Len(aCols),nPosCarga]  := JAW->JAW_CARGA
				ElseIf cCampo == "JAR_CRIAVA"	
					aCols[Len(aCols),nPosCriAva] := cCriAva
				ElseIf cCampo == "JAR_EQVCON"	
					aCols[Len(aCols),nPosEqvCon] := cEqvCon
				ElseIf cCampo == "JAR_ECDESC"	
					aCols[Len(aCols),nPosECDESC] := cECDesc
				Else   	             
					aCols[Len(aCols),nInd] := JAR->(CriaVar(cCampo))
				Endif		
			Next nInd
			
			aCols[Len(aCols),len(aHeader)+1] := .F.
		endif
		JAW->( dbSkip() )
	end
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aColsCoo da tela de Coordenadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLinJAJVazia

	aColsCoo := Array( 1, Len(aHeaderCoo) +  1 )

	for i := 1 to len(aHeaderCoo)
		if Upper( Alltrim(aHeaderCoo[i,2] ) ) == "JAJ_ITEM"
			aColsCoo[1,i] := StrZero(1,TamSX3("JAJ_ITEM")[1])
		else
			aColsCoo[1,i] := CriaVar(aHeaderCoo[i,2])
		endif
	next i

	aColsCoo[1,len(aHeaderCoo)+1] := .F.

ElseIf !lLinJAJVazia

	Private aColsCoo := {}

	dbSelectArea("JAJ")		// Curso X Corrdenadores
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Codigo do Coordenador
	
	While JAJ->JAJ_FILIAL+JAJ->JAJ_CODCUR == cKeyJAH .and. !eof()
		AADD(aColsCoo,Array(Len(aHeaderCoo)+1))
		For nInd:=1 To Len(aHeaderCoo)
			cCampo := Alltrim(aHeaderCoo[nInd,2])
			
			if cCampo = "JAJ_NOME" 
				// Posiciona no usuario cadastrado na JAJ e pega o nome
				PswOrder(1)
				if PswSeek(cUserID)
					aUser := PswRet(1)
					aColsCoo[Len(aColsCoo),nInd] := aUser[1,2]
				endif                 
			else	
				If aHeaderCoo[nInd,10] # "V"
					aColsCoo[Len(aColsCoo),nInd] := FieldGet(FieldPos(cCampo))
				Else
					aColsCoo[Len(aColsCoo),nInd] := CriaVar(cCampo)
				Endif   

				if cCampo = "JAJ_USUA"
        	        cUserID := FieldGet(FieldPos(cCampo))
				endif
            endif
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aColsCoo[Len(aColsCoo),Len(aHeaderCoo)+1] := .F.
	
		dbSelectArea("JAJ")
		dbSkip()
		
	EndDo
        
EndIf

If Len(aPosObj) == 0
	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
EndIf

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],, , , , , , ,.T. )

	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA110LOk","ACA110TOk","+JAR_PERLET",.F.,,,,Len(aCols))

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aBotoes) 

IF nOpcA == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		ACA110Grava(nOpc,cCodCur,lDup)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa codigo quando opcao Duplicar registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDup
		While (GetSX8Len() > nSaveSX8JAH)
			ConfirmSX8()
		End
	Endif	
		
Else
	RollBackSX8()
Endif

JAH->( msUnlock() )

dbSelectArea(cAlias)

Return(Nil)


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110Grava³ Autor ³ Marco Aurelio         ³ Data ³ 05/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes as tabelas 		³±±
±±³          ³JAH(Curso X Per.Letivo), JAR(Itens de Curso X Periodo Letivo) ³±±
±±³          ³e JAJ(Coordenadores) 											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110Grava(nOpc)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc    = 3-Inclusao,4-Alteracao,5-Exclusao                  ³±±
±±³          ³ cCodCur = Codigo original do curriculum quando opcao Duplicar³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Grava(nOpc,cCodCur,lDup)
Local lRet       := .T.	// Conteudo de retorno
Local nInd       := 0	// Indexador de laco For/Next
Local nRegAnt    := 0	// Guarda numero do registro anterior
Local aDisciplina:= {}	// Array com dados referentes ao registro original de disciplina a serem gravados como novo registro
Local aAvaliacao := {}	// Array com dados referentes ao registro original de avaliacao a serem gravados como novo registro
Local aTurHeader := {}	// Array com dados referentes ao Header de Turmas
Local aTurItens  := {}	// Array com dados referentes aos Itens de Turmas
Local aAtivHeader:= {}	// Array com dados referentes ao Header de Atividade
Local aAtivItens := {}	// Array com dados referentes ao Header de Atividade
Local nExc       := 0
Local nCpo       := 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo    := 0	// Posicao de um determinado campo no aCols
Local nMem       := 0
Local lAtuDados  := .f.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local cConteudo  := "" 	// Campo memo referente ao conteudo da disciplina
Local cBiblio    := "" 	// Campo memo referente ao bibliografia da disciplina
Local cQuery
Local nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_PERLET" } )
Local nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_HABILI" } )
Local nPosCodCoo := aScan( aHeaderCoo, { |x| Alltrim(x[2])=="JAJ_CODCOO" } )
Local nPosData1  := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_DATA1" } )
Local cArqTrb    := CriaTrab(,.F.)
Local lLimpaOut
Local nCont		 := 0	//Contador de laço
Local aHeadJAR	 := {}
Local aColsJAR	 := {}
Local nX		 := 0
Local nY		 := 0
Local aHeadJBN	 := {}
Local aColsJBN	 := {}
Local aChgVer	 := {}        
Local aACA110DT  := {}	//Armazena o per. let., dt de inicio e fim do per. let. e dt de inicio e fim de matr.
Local lACTurSL	 := getNewpar('MV_ACTURSL',.T.)
Local lAtuDifCur := .F. //Indica se atualiza o processo de diferimento do curso caso seja alterado periodo de diferimento
Local lAtuDifPer := .F. //Indica se atualiza o processo de diferimento do curso / per let caso seja alterada a data inicial do periodo letivo

Default lDup	 := .F.	//Verifica se a rotina foi chamada pelo botão duplicar


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()

Begin Transaction

If nOpc == 5 // Exclusao
	
	JAH->( dbSetOrder(1) )	// Ordem: Codigo do Curso
	JAH->( dbSeek(xFilial("JAH")+M->JAH_CODIGO) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se pode ser excluido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := A110ValExc()
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui as disciplinas relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAS->( dbSetOrder(1) ) 	// Ordem: Codigo do Curso + Periodo Letivo + Disciplina
		JAS->( dbSeek(xFilial("JAS")+M->JAH_CODIGO) )
		While JAS->( !eof() ) .and. JAS->( JAS_FILIAL+JAS_CODCUR ) == xFilial("JAS")+M->JAH_CODIGO
			JAS->( RecLock("JAS",.F.) )
			If Type("aMemosDis") == "A"
				For nMem := 1 To Len(aMemosDis)
					JAS->(MSMM( &(aMemosDis[nMem,1]),,,,2))
				Next
			EndIf
			JAS->( dbDelete() )
			JAS->( MsUnLock() )
			
			JAS->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui os itens de atividades relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JDA->( dbSetOrder( 1 ) )
		JDA->( dbSeek( xFilial("JDA")+M->JAH_CODIGO) )
		While JDA->( !eof() .and. JDA_FILIAL+JDA_CODCUR == xFilial("JDA")+M->JAH_CODIGO )
			JDA->( RecLock("JDA",.F.) )
			JDA->( dbDelete() )
			JDA->( MsUnLock() )
			JDA->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui o cabecalho das atividades relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JD9->( dbSetOrder( 1 ) )
		JD9->( dbSeek( xFilial("JD9")+M->JAH_CODIGO) )
		While JD9->( !eof() .and. JD9_FILIAL+JD9_CODCUR == xFilial("JD9")+M->JAH_CODIGO )
			JD9->( RecLock("JD9",.F.) )
			JD9->( dbDelete() )
			JD9->( MsUnLock() )
			JD9->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui as avaliacoes relacionadas ao curso  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBQ->( dbSetOrder(1) )	// Ordem: Codigo do Curso + Periodo Letivo + Item + Data
		JBQ->( dbSeek(xFilial("JBQ")+M->JAH_CODIGO) )
		While JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR ) == xFilial("JBQ")+M->JAH_CODIGO
			JBQ->( RecLock("JBQ",.F.) )
			JBQ->( dbDelete() )
			JBQ->( MsUnLock() )
			
			JBQ->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui as turmas relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBO->( dbSetOrder( 1 ) )
		JBO->( dbSeek( xFilial("JBO")+M->JAH_CODIGO) )
		While JBO->( !eof() .and. JBO_FILIAL+JBO_CODCUR == xFilial("JBO")+M->JAH_CODIGO )
			JBO->( RecLock("JBO",.F.) )
			JBO->( dbDelete() )
			JBO->( MsUnLock() )
			JBO->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui os cabecalhos de turmas relacionados ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBN->( dbSetOrder( 1 ) )
		JBN->( dbSeek( xFilial("JBN")+M->JAH_CODIGO) )
		While JBN->( !eof() .and. JBN_FILIAL+JBN_CODCUR == xFilial("JBN")+M->JAH_CODIGO )
			JBN->( RecLock("JBN",.F.) )
			JBN->( dbDelete() )
			JBN->( MsUnLock() )
			JBN->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui as grades relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBL->( dbSetOrder( 1 ) )
		JBL->( dbSeek( xFilial("JBL")+M->JAH_CODIGO) )
		While JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR == xFilial("JBL")+M->JAH_CODIGO )
			JBL->( RecLock("JBL",.F.) )
			JBL->( dbDelete() )
			JBL->( MsUnLock() )
			JBL->( dbSkip() )
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui as grades relacionadas ao curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBK->( dbSetOrder( 1 ) )
		JBK->( dbSeek( xFilial("JBK")+M->JAH_CODIGO) )
		While JBK->( !eof() .and. JBK_FILIAL+JBK_CODCUR == xFilial("JBK")+M->JAH_CODIGO )
			JBK->( RecLock("JBK",.F.) )
			JBK->( dbDelete() )
			JBK->( MsUnLock() )
			JBK->( dbSkip() )
		End
	EndIf
Else
	If nOpc == 3 .Or. nOpc == 9 // Inclusao ou replica
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos chaves ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAH->( RecLock( "JAH", .T. ) )
		JAH->JAH_FILIAL := xFilial("JAH")
		JAH->JAH_CODIGO := M->JAH_CODIGO
		
		If __lSX8
			While (GetSX8Len() > nSaveSX8JAH)
				ConfirmSX8()
			End
		Else
			RollBackSX8()
		Endif
		
	Else
		JAH->( dbSetOrder(1) )	// Ordem: Codigo do Curso
		JAH->( dbSeek(xFilial("JAH")+M->JAH_CODIGO) )
		
		If JAH->( FieldPos("JAH_DIFER") ) > 0
			if JAH->JAH_PERDIF <> M->JAH_PERDIF //Verifica se foi alterado o periodo de Diferimento
				lAtuDifCur := .T.
			endif
		endif
		
		JAH->( RecLock( "JAH", .F. ) )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os campos genericos( Alteracao ou Inclusao) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To JAH->( Fcount() )
		If JAH->( !AllTrim(Field(nInd)) $ "JAH_FILIAL|JAH_CODIGO" .and. Type( "M->"+(Field(nInd)) ) <> "U" )
			JAH->( FieldPut(nInd,&("M->"+(Field(nInd)))) )
		EndIf
	Next nInd
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos memo se for inclusao ou alteracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("aMemos") == "A"
		For nInd := 1 To Len(aMemos)
			cMemo := aMemos[nInd,2]
			If	nOpc == 3  .Or. nOpc == 9		//Inclusao ou replica
				JAH->( MSMM(,TamSx3(aMemos[nInd,2])[1],,&cMemo,1,,,"JAH",aMemos[nInd,1]) )
				JAH->JAH_STATUS := if(GetNewPar("MV_ACBLQCV",1)==1,'3','1') // toda inclusao, inicia com o status 3 que indica que nao foi cadastrada a grade
			Else
				JAH->( MSMM(&(aMemos[nInd,1]),TamSx3(aMemos[nInd,2])[1],,&cMemo,1,,,"JAH",aMemos[nInd,1]) )
			EndIf
		Next
	EndIf
	
	JAH->( msUnlock() )
	
	
	//Atualiza Parcelas de Diferimento dos Alunos matriculados no curso
	if nOpc == 4 .and. lAtuDifCur
		MsgRun(STR0149,STR0150,{|| Ac110Difer(JAH->JAH_CODIGO) })  //"Atualizando processo de Diferimento"###"Aguarde..."
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Periodo Letivo
For nInd:=1 To Len(aCols)
	
	If nOpc == 5
		if lRet
			if JAR->( dbSeek(xFilial("JAR")+M->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili]) )			
				JAR->( RecLock("JAR",.F.) )
				JAR->( dbDelete() )
				JAR->( msUnlock() )
			endif			
		endif
	else
		if JAR->( dbSeek(xFilial("JAR")+M->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili]) )
			if lOutCur
				lLimpaOut := !Empty( JAR->JAR_OUTCUR ) .and. Empty(aCols[nInd,GDFieldPos("JAR_OUTCUR")])
			endif
			
			//Tratamento para Diferimento (NF-e) (GE x Fiscal)
			If JAH->( FieldPos("JAH_DIFER") ) > 0
				if JAR->JAR_DATA1 <> aCols[nInd,nPosData1] //Verifica se foi alterada a data inicial do periodo letivo
					lAtuDifPer := .T.
				endif
			endif
			
			JAR->( RecLock("JAR",.F.) )
		else
			if lOutCur
				lLimpaOut := .F.
			endif
			
			JAR->( RecLock("JAR",.T.) )
			JAR->JAR_FILIAL := xFilial("JAR")
			JAR->JAR_CODCUR := M->JAH_CODIGO
			JAR->JAR_PERLET := aCols[nInd,nPosPerLet]
			JAR->JAR_HABILI := aCols[nInd,nPosHabili]
		endif
		
		For nCpo := 1 To JAR->( FCount() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := JAR->( GDFieldPos( Field( nCpo ) ) )
			If nPosCpo > 0
				If JAR->( AllTrim( Field( nCpo ) ) ) == "JAR_FRQMIN"
					If aCols[nInd,JAR->( GDFieldPos("JAR_FALTAS") )] == "1" .and. ! Empty(aCols[nInd,nPosCpo])
						JAR->( FieldPut(nCpo,0) )
					Else
						JAR->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
					EndIf
				ElseIf JAR->( AllTrim(Field(nCpo)) ) == "JAR_COBMAT"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se alterar o campo de cobranca de matricula para não, replica a alteracao no ³
					//³ cadastro de curso vigente x financeiro.                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JB5->( dbSetOrder( 1 ) )
					
					if aCols[nInd,nPosCpo] == "2" .And. JB5->( dbSeek( xFilial("JB5") + M->JAH_CODIGO + aCols[nInd,GDFieldPos("JAR_PERLET")] + aCols[nInd,GDFieldPos("JAR_HABILI")] ) )
						do while JB5->( ! EoF() .And. JB5_FILIAL + JB5_CODCUR + JB5_PERLET == xFilial( "JB5" ) + M->JAH_CODIGO + aCols[nInd,GDFieldPos("JAR_PERLET")] + aCols[nInd,GDFieldPos("JAR_HABILI")] )
							if JB5->JB5_MATPAG # "2"
								RecLock( "JB5", .F. )
								JB5->JB5_MATPAG := "2"
								JB5->( MsUnlock() )
							endif
							JB5->( dbSkip() )
						enddo
					endIf
					
					JAR->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
				ElseIf JAR->( AllTrim(Field(nCpo)) ) == "JAR_VERSAO"
					aAdd( aChgVer, { M->JAH_CODIGO, GDFieldGet("JAR_PERLET",nInd), GDFieldGet("JAR_HABILI",nInd), aCols[nInd,nPosCpo] } )
				ElseIf JAR->( AllTrim(Field(nCpo)) ) == "JAR_CRIAVA"

					//	Verifica se houve alteração no critério de avaliacao (de nota/conceito -> frequencia) 
					//  e se nao houver notas lancadas elimina curso x avaliacao, se houver (SENAI)
					// CURSO x PERIODO LETIVO
					if aCols[nInd, GDFieldPos("JAR_CRIAVA") ] != JAR->JAR_CRIAVA .and. JAR->JAR_CRIAVA != '3' .and. aCols[nInd, GDFieldPos("JAR_CRIAVA") ] == '3'

						dbSelectArea("JBR")		// HEADER ALUNOS x NOTA
						JBR->( dbSetOrder( 2 ) ) //ORDEM: JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_CODAVA+JBR_TURMA
						If dbseek( xFilial( "JBR" ) + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI)
							// str0090	Atencao
							// STR0094	Ok
							// STR0127	"Alteração não permitida por já existirem notas lançadas"
							Aviso( STR0094 , STR0127 , {STR0090} )
							Return .F.
						else
							dbSelectArea("JBQ")		// curso x avaliacao
							dbSetOrder(3)			// JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI
							if dbSeek( xFilial( "JBQ" ) + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI)
								do while ((xFilial( "JBQ" ) + JBQ_CODCUR + JBQ_PERLET + JBQ_HABILI) == (xFilial( "JBQ" ) + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI)) .AND. !EOF()
									JBQ->( RecLock("JBQ",.F.) )
									JBQ->( dbDelete() )				//  APAGA CURSO x AVALIACAO
									JBQ->( MsUnLock() )
									dbSkip()
								enddo
							endif
						endif
						JAR->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
					Else
						JAR->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
					endif

				Else
					JAR->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
				EndIf
			EndIf
		Next nCpo
		
		JAR->( MsUnLock() )
		
		//Atualiza Parcelas de Diferimento dos Alunos matriculados no curso
		if nOpc == 4 .and. lAtuDifPer
			MsgRun(STR0149,STR0150,{|| Ac110Difer(JAR->JAR_CODCUR,JAR->JAR_PERLET,JAR->JAR_HABILI) })  //"Atualizando processo de Diferimento"###"Aguarde..."
		endif
		
		if lOutCur
			SetOutCur( JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI )
			ChgOutCur( JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, JAR->JAR_OUTCUR, JAR->JAR_OUTPER, JAR->JAR_OUTHAB, lLimpaOut, lDup )
		endif
		ACM010Rec( JAR->JAR_CODCUR, JAR->JAR_PERLET,, JAR->JAR_HABILI )
	endif
Next nInd

for nInd := 1 to Len( aChgVer )
	ACChgVer( {{aChgVer[nInd,1], aChgVer[nInd,2], aChgVer[nInd,3]}}, aChgVer[nInd,4] )
next nInd
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva o aCols com periodos letivos          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeadJAR := aClone(aHeader)
aColsJAR := aClone(aCols)

IF ExistBlock( "ACA110DT")
	
	For nInd:=1 To Len(aColsJAR)
		If (!GDDeleted(nInd))
        		aAdd( aACA110DT, {GDFieldGet("JAR_PERLET",nInd),;
        						  GDFieldGet("JAR_DATA1" ,nInd),;
        						  GDFieldGet("JAR_DATA2" ,nInd),;
        						  GDFieldGet("JAR_DTMAT1",nInd),;
        						  GDFieldGet("JAR_DTMAT2",nInd)})
		EndIf                                                       
	Next nInd

	ExecBlock( "ACA110DT", .F., .F., {JAH->JAH_CODIGO, aACA110DT})	
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Coordenadores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols   := aClone(aColsCoo)
aHeader := aClone(aHeaderCoo)

JAJ->( dbSetOrder(1) )	// Ordem: Codigo do Curso + Codigo do Coordenador

For nInd:=1 To Len(aCols)
	If JAJ->( dbSeek(xFilial("JAJ")+M->JAH_CODIGO+STRZERO(nInd,2)) )
		JAJ->( RecLock("JAJ",.F.) )
		If nOpc == 5 .or. GDDeleted(nInd)
			JAJ->( dbDelete() )
			nExc ++
		Else
			lAtuDados := .t.
		EndIf
	Else
		If !GDDeleted(nInd)
			JAJ->( RecLock("JAJ",.T.) )
			
			JAJ->JAJ_FILIAL := xFilial("JAJ")
			JAJ->JAJ_CODCUR := M->JAH_CODIGO
			JAJ->JAJ_CODCOO := aCols[nInd,nPosCodCoo]
			JAJ->JAJ_ITEM   := STRZERO(nInd-nExc,2)
			
			lAtuDados := .t.
		EndIf
	EndIf
	
	If lAtuDados
		For nCpo:=1 To JAJ->( FCount() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JAJ->( Alltrim(Field(nCpo)) ) == "JAJ_ITEM"
				JAJ->( FieldPut(nCpo,STRZERO(nInd-nExc,2)) )
			Else
				nPosCpo := JAJ->( GDFieldPos(Field(nCpo)) )
			Endif
			
			If nPosCpo > 0
				JAJ->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
			EndIf
		Next nCpo
		
		lAtuDados := .f.
	EndIf
	
	JAJ->( MsUnLock() )
Next nInd


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for opcao Duplicar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDup .Or. !Empty(cCodCur)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Será acionada a replicação dos dados relacionados a matriz curricular³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJI1
		AC110DupMC(cCodCur,aHeadJAR,aColsJAR)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera relacao de disciplinas X curso para o novo curriculum a partir ³
		//³do curriculum que originou a duplicacao			  				   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAS->( dbSetOrder(1) ) 		// Ordem: Codigo do Curso + Periodo Letivo + Disciplina
		JAS->( dbSeek(cFilOri+cCodCur) )
		While JAS->( !eof() ) .and. JAS->( JAS_FILIAL+JAS_CODCUR ) == cFilOri+cCodCur
			nRegAnt := JAS->(Recno())
			aDisciplina := {}
			
			For nInd:=1 To JAS->( FCount() )
				//Verifica se a replicacao eh de filiais diferentes
				if nInd == 1 .and. FieldGet(1) <> cFilOri
					JAS->( Aadd(aDisciplina,{xFilial("JAS")}) )
				else
					JAS->( Aadd(aDisciplina,{FieldGet(nInd)}) )
				endif
			Next
			
			cConteudo := JAS->( MSMM(JAS->JAS_MEMO1,,,,3) )
			cBiblio   := JAS->( MSMM(JAS->JAS_MEMO2,,,,3) )
			
			JAS->( RecLock("JAS",.T.) )
			
			For nInd:=1 To JAS->( FCount() )
				If JAS->( FieldName(nInd) ) == "JAS_CODCUR"
					JAS->JAS_CODCUR := M->JAH_CODIGO
				Else
					JAS->( FieldPut(nInd,aDisciplina[nInd,1]) )
				EndIf
			Next nInd
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos memo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAS->( MSMM(,TamSx3("JAS_MEMO1")[1],,cConteudo,1,,,"JAS","JAS_CONTEUDO") )
			JAS->( MSMM(,TamSx3("JAS_MEMO2")[1],,cBiblio,1,,,"JAS","JAS_BIBLIO") )
			JAS->( MsUnLock() )
			
			JAS->( dbGoTo(nRegAnt) )
			JAS->( dbSkip() )
		EndDo
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera relacao de avaliacoes  X curso para o novo curriculum a partir ³
	//³do curriculum que originou a duplicacao			  				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBQ->( dbSetOrder(1) )		// Ordem: Codigo do Curso + Periodo Letivo + Item + Data
	JBQ->( dbSeek(cFilOri+cCodCur) )
	While JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR ) == cFilOri+cCodCur
		nRegAnt := JBQ->(Recno())
		aAvaliacao := {}
		
		For nInd:=1 To JBQ->( FCount() )
			//Verifica se a replicacao eh de filiais diferentes
			if nInd == 1 .and. FieldGet(1) <> cFilOri
				JBQ->( Aadd(aAvaliacao,{xFilial("JBQ")}) )
			else
				JBQ->( Aadd(aAvaliacao,{FieldGet(nInd)}) )
			endif
		Next
		
		JBQ->( RecLock("JBQ",.T.) )
		For nInd:=1 To JBQ->( FCount() )
			If JBQ->( FieldName(nInd) ) == "JBQ_CODCUR"
				JBQ->JBQ_CODCUR := M->JAH_CODIGO
			Else
				JBQ->( FieldPut(nInd,aAvaliacao[nInd,1]) )
			EndIf
		Next nInd
		
		JBQ->( MsUnLock() )
		
		JBQ->( dbGoTo(nRegAnt) )
		JBQ->( dbSkip() )
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se opção de seleção é relacionada a Duplicação de Curso                 ³
	//³criando respectivamente as Turmas.                                               ³
	//³Foi alterado por Leandro para ter o tratamento do parametro mv_actursl           ³
	//³onde .T. significa que não checa se a turma ficará na mesma sala de outro curso e³
	//³.F. checa                                                                        ³
	//³Leandro Duarte                                                                   ³
	//³Bops 000135347                                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lACTurSL
	aHeadJBN := aClone(MontaHeader("JBN"))
	if lDup
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera cabecalho das turmas para manter integridade com as tabelas JD9 e JDA ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBN->( DbSetOrder(1) )	//JBN_FILIAL+JBN_CODCUR+JBN_PERLET+JBN_HABILI
		JBN->( DbSeek(xFilial("JBN") + cCodCur) )
		While JBN->( !Eof() ) .And. JBN->( JBN_FILIAL + JBN_CODCUR ) == xFilial("JBN") + cCodCur
			Aadd(aColsJBN,Array(Len(aHeadJBN)+1))
			
			// Declara as variaveis de tela da JBN como processo de inclusao
			RegToMemory("JBN",.T.)
			For nX := 1 To Len(aHeadJBN)
				If (aHeadJBN[nX,10]<>"V")
					If AllTrim(aHeadJBN[nX,2]) == "JBN_CODCUR"
						aColsJBN[Len(aColsJBN)][nX] :=  M->JAH_CODIGO
					Else
						aColsJBN[Len(aColsJBN)][nX] := JBN->(FieldGet(FieldPos(aHeadJBN[nX,2])))
					EndIf
				Else
						aColsJBN[Len(aColsJBN)][nX] := CriaVar(aHeadJBN[nX,2],.T.)
					EndIf
				Next nX
				aColsJBN[Len(aColsJBN)][Len(aHeadJBN)+1] 	:= .F.
				
				JBN->( DbSkip() )
			End
			
			For nX := 1 To Len(aColsJBN)
				//CHAVE UNICA: JBN_FILIAL+JBN_CODCUR+JBN_PERLET+JBN_HABILI
				JBN->( DbSetOrder(1) )	//JBN_FILIAL+JBN_CODCUR+JBN_PERLET+JBN_HABILI
				If !JBN->( DbSeek( xFilial( "JBN" ) + GDFieldGet("JBN_CODCUR",nX,aHeadJBN,aColsJBN) + GDFieldGet("JBN_PERLET",nX,aHeadJBN,aColsJBN) + GDFieldGet("JBN_HABILI",nX,aHeadJBN,aColsJBN) ) )
					RecLock("JBN",.T.)
					For nY := 1 To Len(aHeadJBN)
						If aHeadJBN[nY][10] <> "V"
							JBN->(FieldPut(FieldPos(aHeadJBN[nY][2]),aColsJBN[nX][nY]))
						EndIf
					Next nY
					JBN->(MsUnLock())
				EndIf
			Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera itens das turmas para manter integridade com as tabelas JD9 e JDA ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBO->( dbSetOrder(1) )	// Filial + Codigo do Curso + Per. Letivo + Habilitacao + Turma
			JBO->( dbSeek(xFilial("JBO") + cCodCur) )
			
			While JBO->( !eof() ) .and. JBO->( JBO_FILIAL + JBO_CODCUR ) == xFilial("JBO") + cCodCur
				
				nRegAnt   := JBO->(Recno())
				aTurItens := {}
				
				For nInd:=1 To JBO->( FCount() )
					JBO->( Aadd(aTurItens,{FieldGet(nInd)}) )
				Next
				
				JBO->( RecLock("JBO",.T.) )
				
				For nInd:=1 To JBO->( FCount() )
					If JBO->( FieldName(nInd) ) == "JBO_CODCUR"
						JBO->JBO_CODCUR := M->JAH_CODIGO
					ElseIf JBO->( FieldName(nInd) ) == "JBO_OCUPAD"
						JBO->JBO_OCUPAD := 0
					ElseIf JBO->( FieldName(nInd) ) == "JBO_LIVRE"
						JBO->JBO_LIVRE := JBO->JBO_LUGAR
					ElseIf JBO->( FieldName(nInd) ) == "JBO_QTDRES"
						JBO->JBO_QTDRES := 0
					ElseIf JBO->( FieldName(nInd) ) == "JBO_QTDOUT"
						JBO->JBO_QTDOUT := 0
					Else
						JBO->( FieldPut(nInd,aTurItens[nInd,1]) )
					EndIf
				Next nInd
				
				JBO->( MsUnLock() )
				
				JBO->( dbGoTo(nRegAnt) )
				JBO->( dbSkip() )
				
			EndDo
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera Header de atividades por avaliacoes  para o novo curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JD9->( dbSetOrder(1) )	// Curso + Periodo Letivo + Turma + Disciplina + Avaliacao
		JD9->( dbSeek(xFilial("JD9")+cCodCur) )
		While JD9->( !eof() ) .and. JD9->( JD9_FILIAL+JD9_CODCUR ) == xFilial("JD9")+cCodCur
			nRegAnt := JD9->(Recno())
			aAtivHeader := {}
			
			For nInd:=1 To JD9->( FCount() )
				JD9->( Aadd(aAtivHeader,{FieldGet(nInd)}) )
			Next
			
			JD9->( RecLock("JD9",.T.) )
			For nInd:=1 To JD9->( FCount() )
				If JD9->( FieldName(nInd) ) == "JD9_CODCUR"
					JD9->JD9_CODCUR := M->JAH_CODIGO
				Else
					JD9->( FieldPut(nInd,aAtivHeader[nInd,1]) )
				EndIf
			Next nInd
			
			JD9->( MsUnLock() )
			
			JD9->( dbGoTo(nRegAnt) )
			JD9->( dbSkip() )
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera Itens de atividades por avaliacoes  para o novo curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JDA->( dbSetOrder(1) )	// Curso + Periodo Letivo + Turma + Disciplina + Avaliacao + Atividade
		JDA->( dbSeek(xFilial("JDA")+cCodCur) )
		While JDA->( !eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR ) == xFilial("JDA")+cCodCur
			nRegAnt := JDA->(Recno())
			aAtivItens := {}
			
			For nInd:=1 To JDA->( FCount() )
				JDA->( Aadd(aAtivItens,{FieldGet(nInd)}) )
			Next
			
			JDA->( RecLock("JDA",.T.) )
			
			For nInd:=1 To JDA->( FCount() )
				If JDA->( FieldName(nInd) ) == "JDA_CODCUR"
					JDA->JDA_CODCUR := M->JAH_CODIGO
				Else
					JDA->( FieldPut(nInd,aAtivItens[nInd,1]) )
				EndIf
			Next nInd
			
			JDA->( MsUnLock() )
			
			JDA->( dbGoTo(nRegAnt) )
			JDA->( dbSkip() )
		EndDo
	endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apos excluir todas as tabelas relacionadas, apaga o curso vigente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 5 .And. lRet
	//³ Exclusao da matriz curricular
	If lExistJI1
		dbSelectArea( "JI3" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "JI3" ) + JAH->JAH_CODIGO ) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
		While JI3->JI3_FILIAL == xFilial( "JI3" ) .And.	JI3->JI3_CODCUR == JAH->JAH_CODIGO
			RecLock("JI3",.F.)
			JI3->( dbDelete() )
			JI3->( MsUnlock() )
			dbSkip()
		enddo
		dbSelectArea( "JI4" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "JI4" ) + JAH->JAH_CODIGO ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
		While JI4->JI4_FILIAL == xFilial( "JI4" ) .And.	JI4->JI4_CODCUR == JAH->JAH_CODIGO
			RecLock("JI4",.F.)
			JI4->( dbDelete() )
			JI4->( MsUnlock() )
			dbSkip()
		enddo
		dbSelectArea( "JI5" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "JI5" ) + JAH->JAH_CODIGO ) //JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_ITEM
		While JI5->JI5_FILIAL == xFilial( "JI5" ) .And.	JI5->JI5_CODCUR == JAH->JAH_CODIGO
			RecLock("JI5",.F.)
			JI5->( dbDelete() )
			JI5->( MsUnlock() )
			dbSkip()
		enddo
		dbSelectArea( "JAS" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "JAS" ) + JAH->JAH_CODIGO ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_ITEM
		While JAS->JAS_FILIAL == xFilial( "JAS" ) .And. JAS->JAS_CODCUR == JAH->JAH_CODIGO
			RecLock("JAS",.F.)
			JAS->( dbDelete() )
			JAS->( MsUnlock() )
			dbSkip()
		enddo
	endif
	
	JAH->( RecLock( "JAH", .F. ) )
	If Type("aMemos") == "A"
		For nInd := 1 To Len(aMemos)
			JAH->( MSMM(&(aMemos[nInd,1]),,,,2) )
		Next
	EndIf
	
	//Exclui os registros da tabela JB5 (CURSO VIGENTE X FINANCEIRO)
	dbSelectArea( "JB5" )
	JB5->( dbSetOrder( 1 ) ) //ORDEM: JB5_FILIAL+JB5_CODCUR+JB5_PERLET+JB5_HABILI+JB5_PARCEL
	JB5->( dbSeek(xFilial("JB5")+JAH->JAH_CODIGO) )
	while JB5->JB5_FILIAL == xFilial( "JB5" ) .And.	JB5->JB5_CODCUR == JAH->JAH_CODIGO
		JB5->( RecLock("JB5",.F.) )
		JB5->( dbDelete() )
		JB5->( msUnlock() )
		JB5->( dbSkip() )
	end
	
	JAH->( dbDelete() )
	JAH->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apos replicar e criar a matriz curricular altera o status         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJI1 .And. lDup
	JAH->( RecLock( "JAH", .F. ) )
	JAH->JAH_STATUS := "1"
	JAH->( msUnlock() )
EndIf

End Transaction

CursorArrow()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina JBL e JC7 quando o JAR_AULAx for igual a NAO. ³
//³Feito em outra transacao para nao onerar muito o banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc <> 3 .and. nOpc <> 2  .And. nOpc <> 9
	cQuery := "select distinct JBL.R_E_C_N_O_ REC "
	cQuery += "  from "+RetSQLName("JBL")+" JBL, "
	cQuery += "       "+RetSQLName("JAR")+" JAR "
	cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
	cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery += "   and JAR_CODCUR = '"+M->JAH_CODIGO+"' "
	cQuery += "   and JBL_CODCUR = '"+M->JAH_CODIGO+"' "
	cQuery += "   and JAR_CODCUR = JBL_CODCUR "
	cQuery += "   and JAR_PERLET = JBL_PERLET "
	cQuery += "   and JAR_HABILI = JBL_HABILI "
	cQuery += "   and ( ( JBL_DIASEM = '1' and JAR_AULA1 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '2' and JAR_AULA2 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '3' and JAR_AULA3 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '4' and JAR_AULA4 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '5' and JAR_AULA5 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '6' and JAR_AULA6 != '1' ) "
	cQuery += "      or ( JBL_DIASEM = '7' and JAR_AULA7 != '1' ) ) "
	cQuery += "   and JBL.D_E_L_E_T_ != '*' "
	cQuery += "   and JAR.D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "REC", "N", 10, 0 )
	
	if (cArqTrb)->( !eof() )
		Begin Transaction
		Processa( {|| ACDelJBL( cArqTrb ) } )
		End Transaction
		(cArqTrb)->( dbCloseArea() )
		
		cQuery := "select distinct JC7.R_E_C_N_O_ REC "
		cQuery += "  from "+RetSQLName("JC7")+" JC7, "
		cQuery += "       "+RetSQLName("JAR")+" JAR "
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAR_CODCUR = '"+M->JAH_CODIGO+"' "
		cQuery += "   and JC7_CODCUR = '"+M->JAH_CODIGO+"' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and ( ( JC7_DIASEM = '1' and JAR_AULA1 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '2' and JAR_AULA2 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '3' and JAR_AULA3 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '4' and JAR_AULA4 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '5' and JAR_AULA5 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '6' and JAR_AULA6 != '1' ) "
		cQuery += "      or ( JC7_DIASEM = '7' and JAR_AULA7 != '1' ) ) "
		cQuery += "   and JC7.D_E_L_E_T_ != '*' "
		cQuery += "   and JAR.D_E_L_E_T_ != '*' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "REC", "N", 10, 0 )
		
		if (cArqTrb)->( !eof() )
			Begin Transaction
			Processa( {|| ACDelJC7( cArqTrb ) } )
			End Transaction
		endif
		
	endif
	(cArqTrb)->( dbCloseArea() )
endif
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Depois de um dbCloseArea ative outra area qualquer³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA2")

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACDelJBL  ºAutor  ³Rafael Rodrigues    º Data ³ 14/Fev/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina da JBL as aulas cujos dias estiverem configurados   º±±
±±º          ³como nao tendo aula, na tabela JAR.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACDelJBL( cArq )

ProcRegua( (cArq)->( LastRec() ) )

while (cArq)->( !eof() )
	IncProc( STR0039 ) //'Eliminando aula das grades para os dias sem aula...'
	
	JBL->( dbGoTo( (cArq)->REC ) )
	
	RecLock( "JBL", .F. )
	JBL->( dbDelete() )
	JBL->( msUnlock() )
	
	(cArq)->( dbSkip() )
end

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACDelJC7  ºAutor  ³Rafael Rodrigues    º Data ³ 14/Fev/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina da JC7 as aulas cujos dias estiverem configurados   º±±
±±º          ³como nao tendo aula, na tabela JAR.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACDelJC7( cArq )

ProcRegua( (cArq)->( LastRec() ) )

while (cArq)->( !eof() )
	IncProc( STR0040 ) //"Eliminando aula das grades dos alunos para os dias sem aula..."
	
	JC7->( dbGoTo( (cArq)->REC ) )
	
	RecLock( "JC7", .F. )
	JC7->( dbDelete() )
	JC7->( msUnlock() )
	
	(cArq)->( dbSkip() )
end

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A110Coorde³ Autor ³ Marco Aurelio         ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Rotina de Inclusao/Alteracao de Coordenadores        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110Coorde(cAlias,nOpc,nReg)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110Coorde(cAlias,nOpc,nReg)
Local oDlg                         				// Janela de dados
Local aAreaAnt  := Getarea()     				// Salva ambiente 
Local aGetsCur  := aClone(aGets)				// Salva aGets referente a tela de Cursos
Local aTelasCur := aClone(aTelas)				// Salva aTelas referente a tela de Cursos
Local aExibe    := {"JAJ_CODCUR","JAJ_DCURSO"}	// Campos a serem exibidos na Enchoice()-Coordenadores
Local nOpca     := 0  							// Recebe o valor de saida da DIALOG - Quando "1" 
												// operacao foi confirmada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColsCur  := aClone(aCols)				// Salva aCols referente a tela de Cursos
Private aHeadeCur := aClone(aHeader)				// Salva aHeader referente a tela de Cursos
Private oGDCoo 
Private aTela[0,0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria e gera o aHeader do arquivo JAJ(Coordenadores) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("JAJ",inclui)
M->JAJ_CODCUR := M->JAH_CODIGO		// Codigo do Curso
M->JAJ_DCURSO := M->JAH_DESC		// Descricao do Curso

oGetD:oBrowse:lDisablePaint := .T.

aHeader := aClone(aHeaderCoo)
aCols   := aClone(aColsCoo)

DEFINE MSDIALOG oDlg TITLE STR0013 From 9,0 to 28,80 OF oMainWnd    //"Cadastro de Coordenadores"
	EnChoice(cAlias,nReg,nOpc,,,,aExibe,{15,1,38,315},,3,,,,,,.t.)

	oGetCoo := MsGetDados():New(40,1,143,315,nOpc,"ACA110CooLOK","ACA110CooTOK","+JAJ_ITEM",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetCoo:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()}) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura todo o ambiente da tela de Cursos e salva valores referentes a GetDados ³
//³	de Coordenadores																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeaderCoo := aClone(aHeader)
aHeader    := aClone(aHeadeCur)
aColsCoo   := aClone(aCols)
aCols      := aClone(aColsCur)
aGets      := aClone(aGetsCur)
aTelas     := aClone(aTelasCur)
n          := 1

RestArea(aAreaAnt)

oGetD:oBrowse:lDisablePaint := .F.
oGetd:oBrowse:Refresh()

Return(Nil)
                                                        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A110CooDis³ Autor ³ WILKER VALLADARES     ³ Data ³ 13/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Rotina de Inclusao/Alteracao de Coordenadores X Disciplin  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110CooDis(cAlias,nOpc,nReg)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110CooDis(cAlias,nReg,nOpc,lDup)
Local nInd      := 0
Local oDlg                         				// Janela de dados
Local nSavN     := If(Type("N")=="U",1,N)		// Salva variavel N referente ao aCols da tela de Cursos
Local aAreaAnt  := Getarea()     				// Salva ambiente 
Local aGetsCur  := aClone(aGets)				// Salva aGets referente a tela de Cursos
Local aTelasCur := aClone(aTelas)				// Salva aTelas referente a tela de Cursos
Local aExibe    := {"JDS_CODCUR","JDS_DCURSO","JDS_CODDIS","JDS_DDISCI"}	// Campos a serem exibidos na Enchoice()-Coordenadores
Local nOpca     := 0  							// Recebe o valor de saida da DIALOG - Quando "1" 
												// operacao foi confirmada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColsCur  := aClone(aCols)				// Salva aCols referente a tela de Cursos
Private aHeadeCur := aClone(aHeader)				// Salva aHeader referente a tela de Cursos
Private oGDCoo 
Private aTela[0,0]
Private aGets[0]
Private aHedDis := {}
Private aColDis := {}
         
// nOpc sempre será igual 4
nOpc := 4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Coordenadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbsetorder(1) )
SX3->( dbseek("JDS"+"01") )

While SX3->( !Eof() ) .And. (SX3->X3_ARQUIVO == "JDS")
	
	If X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )
		IF !( Alltrim(SX3->X3_CAMPO)$"JDS_CODCUR|JDS_DCURSO|JDS_CODDIS|JDS_DDISCI" )
			Aadd(aHedDis,  	{ Trim(SX3->X3_TITULO)	,;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE	,;
			SX3->X3_TAMANHO	,;
			SX3->X3_DECIMAL	,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO	,;
			SX3->X3_CONTEXT } )
		EndIf
	EndIf
	SX3->( dbSkip() )
Enddo

JDS->( dbSetOrder(1) )  //Codigo do Curso + Codigo do Coordenador + Coord Disciplinas
JDS->( dbseek(xFilial("JDS")+JAH->JAH_CODIGO+GDFieldGet("JAS_CODDIS")) )

While JDS->(!eof()) .and. JDS->JDS_FILIAL+JDS->JDS_CODCUR+JDS->JDS_CODDIS == xFilial("JAH")+JAH->JAH_CODIGO+GDFieldGet("JAS_CODDIS")

 	AADD(aColDis,Array(Len(aHedDis)+1))

	For nInd:=1 to Len(aHedDis)
		cCampo := Alltrim(aHedDis[nInd,2])
		aColDis[Len(aColDis),nInd] := If(aHedDis[nInd,10]#"V",(JDS->&cCampo),CriaVar(cCampo))
	Next nInd
	
	aColDis[Len(aColDis),Len(aHedDis)+1] := .F. 	//Atribui .F. para a coluna que determina se alinha do aCols esta deletada 
	
	JDS->( dbSkip() )
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria e gera o aHeader do arquivo JDS(Coordenadores) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("JDS",INCLUI)

M->JDS_CODCUR := JAH->JAH_CODIGO				// Codigo do Curso
M->JDS_DCURSO := JAH->JAH_DESC					// Descricao do Curso
M->JDS_CODDIS := GdFieldGet("JAS_CODDIS")		// Descricao do Curso
M->JDS_DDISCI := Posicione("JAE",1,xFilial("JAS")+GDFieldGet("JAS_CODDIS"),"JAE_DESC")		// Descricao do Curso

oGetD:oBrowse:lDisablePaint := .T.

aHeader := aClone(aHedDis)
aCols   := aClone(aColDis)           

// garante que a chamada seja para alteracao 
nOpc := 4

DEFINE MSDIALOG oDlg TITLE STR0051 From 9,0 to 32,80 OF oMainWnd    //"Cadastro de Coordenadores X Disciplinas "
	EnChoice(cAlias,nReg,nOpc,,,,aExibe,{15,1,60,315},,3,,,,,,.t.)

	oGetCoo := MsGetDados():New(63,1,175,315,4,"ACA110CDLOK","ACA110CDTOK","",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetCoo:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()}) 
          
aHeaderCoo := aClone(aHeader)
aHeader    := aClone(aHeadeCur)
aColsCoo   := aClone(aCols)
aCols      := aClone(aColsCur)
aGets      := aClone(aGetsCur)
aTelas     := aClone(aTelasCur)
n          := 1

RestArea(aAreaAnt)

oGetD:oBrowse:lDisablePaint := .F.
oGetd:oBrowse:Refresh()
RestArea(aAreaAnt)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110ValExc³ Autor ³Marco Aurelio          ³ Data ³ 05/11/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o registro de Curso Vigente pode ser excluido 		 ³±±
±±³          ³ considerando o relacionamento deste com a tabela abaixo:      ³±±
±±³          ³ JA7 - Processo Seletivo X Cursos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidaExc()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A110ValExc()
Local lRet  := .T.
Local cArea := GetArea()
Local cQuery	:= ""
Local cMsg		:= ""

dbSelectArea("JA7") // Processo Seletivo X Cursos
dbSetOrder(2)       // Ordem: Curso

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisa existencia do registro no cadastro de Processo Seletivo xCurso nao	  ³
//³permitindo a exclusao do curso vigente caso encontre					          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MsSeek(xFilial('JA7')+M->JAH_CODIGO, .F.)
	Help(' ',1,'ACAA110_24')
	lRet := .f.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa existencia do registro na Grade de Aulas.                            ³
//³ Somente quando o curso nao usa compartilhamento. Quando utiliza permite a     ³
//³ exclusao, inclusive com grade de aulas.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lOutCur .Or. Empty( M->JAH_OUTCUR )
	dbSelectArea("JBK")
	dbSetOrder(1)
	
	If lRet .And. MsSeek(xFilial() + M->JAH_CODIGO, .F.)
		Help(' ',1,'ACAA110_22')
		lRet := .f.
	EndIf
EndIf

if lOutCur
	cQuery := "select distinct CODCUR from ( "
	cQuery += "select distinct JAH_CODIGO CODCUR"
	cQuery += "  from "+RetSQLName("JAH")
	cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' and D_E_L_E_T_ = ' '"
	cQuery += "   and JAH_OUTCUR = '"+M->JAH_CODIGO+"'"
	cQuery += " union "
	cQuery += "select distinct JAR_CODCUR CODCUR"
	cQuery += "  from "+RetSQLName("JAR")
	cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and D_E_L_E_T_ = ' '"
	cQuery += "   and JAR_OUTCUR = '"+M->JAH_CODIGO+"'"
	cQuery += " union "
	cQuery += "select distinct JBO_CODCUR CODCUR"
	cQuery += "  from "+RetSQLName("JBO")
	cQuery += " where JBO_FILIAL = '"+xFilial("JBO")+"' and D_E_L_E_T_ = ' '"
	cQuery += "   and JBO_OUTCUR = '"+M->JAH_CODIGO+"'"
	cQuery += " ) TRBOUT order by CODCUR"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )
	
	while OUTCUR->( !eof() )
		cMsg += OUTCUR->CODCUR+", "
		OUTCUR->( dbSkip() )
	end
	
	if !Empty( cMsg )
		cMsg := Left( cMsg, Len(cMsg)-2 )+"."
		Aviso( STR0088 , STR0089+cMsg, {STR0090}, 3 ) //"Curso compartilhado!" ### "Este curso não poderá ser excluído pois está sendo compartilhado por períodos letivos ou turmas dos seguintes outros cursos vigentes: " ### "Ok"
		lRet := .F.
	endif
	
	OUTCUR->( dbCloseArea() )
	
	dbSelectArea("JA2")
EndIf

RestArea(cArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110LOk³ Autor ³ Marco Aurelio         ³ Data ³ 11/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110LOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110LOk(nLin)
Local lRet		:= .F.  // Conteudo de retorno
Local nCont		:= 0
Local lNotCic	:= .F.
Local lTpHrAula := JAR->( FieldPos("JAR_TIPHOR") ) > 0 //Verifica se existe o campo na base.

if lNaoCic
	lNotCic := M->JAH_MANCIC == "1"
endif

nLin := If( ValType( nLin ) == "N", nLin, n )

If  !GDDeleted(nLin)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Verifica se QtdVagas e igual a zero - Denis Dias 15/03/05.                            ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       

	If (aCols[nLin,GDFieldPos("JAR_CRIAVA")] == "2") .and. Empty(aCols[nLin,GDFieldPos("JAR_EQVCON")]) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando criterio de avaliacao for "Conceito" o campo "Equivalencia de Conceito" deve³
		//³ser informado.                                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA110_28") 
	       
	ElseIf (Empty(GDFieldGet("JAR_DATA1",nLin)) .AND. !Empty(GDFieldGet("JAR_DATA2",nLin))) .OR. (Empty(GDFieldGet("JAR_DATA2",nLin)) .AND. !Empty(GDFieldGet("JAR_DATA1",nLin)))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a co-obrigatoriedade das datas Incial e Final. Ou seja, |
		//| ambas devem estar preenchidas, ou ambas devem estar em branco.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("Data Inicial e Data Final devem ser preenchidas, ou ambas devem ser deixadas em branco.")
	
	ElseIf (Empty(GDFieldGet("JAR_DTMAT1",nLin)) .AND. !Empty(GDFieldGet("JAR_DTMAT2",nLin))) .OR. (Empty(GDFieldGet("JAR_DTMAT2",nLin)) .AND. !Empty(GDFieldGet("JAR_DTMAT1",nLin)))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a co-obrigatoriedade das datas de Matricula De e Data de Matricula  |
		//| Ate. Ou seja, ambas devem estar preenchidas, ou ambas devem estar em branco. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("Data de Matricula De e Data de Matricula Até devem ser preenchidas, ou ambas devem ser deixadas em branco.")
		
	ElseIf Empty(GDFieldGet("JAR_ANOLET",nLin))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O campo Ano deve ser preenchido   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("O campo Ano deve ser preenchido.")
	
	ElseIf Empty(GDFieldGet("JAR_PERIOD",nLin))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O campo Periodo deve ser preenchido   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("O campo Periodo deve ser preenchido.")
		
	ElseIf (!Empty(GDFieldGet("JAR_DATA1",nLin)) .And. !Empty(GDFieldGet("JAR_DATA2",nLin))) .And. (Empty(GDFieldGet("JAR_DTMAT1",nLin)) .Or. Empty(GDFieldGet("JAR_DTMAT2",nLin)))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a co-obrigatoriedade das datas de Matricula De e Data de Matricula  |
		//| Ate. Ou seja, ambas devem estar preenchidas, ou ambas devem estar em branco. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("Data de Matricula De e Data de Matricula Até devem ser preenchidas")
				
	ElseIf GDFieldGet("JAR_DATA2",nLin) < GDFieldGet("JAR_DATA1",nLin) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Data final(ATE) do periodo deve ser maior que a data inicial(DE) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA110_01")  
	
	ElseIf GDFieldGet("JAR_DTMAT2",nLin) < GDFieldGet("JAR_DTMAT1",nLin) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Data inicial(DE) da matricula nao pode ser menor que a data final(ATE) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA110_02") 
    
	ElseIf Empty(GDFieldGet("JAR_DTMAT2",nLin)) .OR. Empty(GDFieldGet("JAR_DTMAT1",nLin))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Data inicial(DE) da matricula nao pode ser menor que a data final(ATE) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert("Data de Matricula de e/ou Data de Matricula até não podem ser branco.")
		//Help("Data de Matricula de e/ou Data de Matricula até não podem ser branco.",1,"ACAA110_30")
	
	ElseIf GDFieldGet("JAR_QTDVAG", nLin) == 0 .And. (!lOutCur .Or. Empty(GDFieldGet("JAR_OUTCUR", nLin)))

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se Campo QtdVagas é igual a zero 							   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aviso( STR0024, STR0053, {"Ok"} ) //"Problema"###"Campo Qtd.Vagas deve ser maior que 0.."		
				                          
	ElseIf 	( nLin > 1 ) .and.;
			( GDFieldGet("JAR_ANOLET",nLin)  + GDFieldGet("JAR_PERIOD",nLin) ) <=;
	       	( GDFieldGet("JAR_ANOLET",nLin-1)+ GDFieldGet("JAR_PERIOD",nLin-1) ) .and. ;
	       	( M->JAH_TIPO == "001" .or. M->JAH_MATSEQ == "1" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se o semestre anterior eh igual ao semestre que esta sendo digitado.³
		//³Se sim, nao fazer verificacao por causa da habilitação                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	if !lNotCic
		   	if GDFieldGet("JAR_PERLET",nLin) <>  GDFieldGet("JAR_PERLET",nLin-1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ano + Periodo deve ser maior que o anterior ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   			Help(" ",1,"ACAA110_13")	
	   		else 
	  		    lRet := .T.	
	  		endif
	  	else
	  		lRet := .T.
		endif	
	ElseIf	GDFieldGet("JAR_AULA1",nLin)+;
			GDFieldGet("JAR_AULA2",nLin)+;
			GDFieldGet("JAR_AULA3",nLin)+;
			GDFieldGet("JAR_AULA4",nLin)+;
			GDFieldGet("JAR_AULA5",nLin)+;
			GDFieldGet("JAR_AULA6",nLin)+;
			GDFieldGet("JAR_AULA7",nLin) == "2222222" 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nenhum dia da semana considerado como aula "Sim" ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Help(" ",1,"ACAA110_25")	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a validacao do campo Perido, verificando se a nova data do periodo ³
	//³letivo nao entra em conflito com a data de matricula ja inserida.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Elseif !Empty(GDFieldGet("JAR_DTMAT1",nLin)) .And. GDFieldGet("JAR_DTMAT1",nLin) > GdFieldGet("JAR_DATA2",nLin) .Or. !Empty(GDFieldGet("JAR_DTMAT2",nLin)) .And. GDFieldGet("JAR_DTMAT2",nLin) > GdFieldGet("JAR_DATA2",nLin) 
		Aviso(STR0024,STR0069,{"OK"}) //"Problema"###"A data de matrícula não pode ser maior que a data final do período letivo"
	//Verifica o tipo e valor informado nos campos JAR_TIPHOR e JAR_HRAULA
	Elseif lTpHrAula .and. !Empty(GDFieldGet("JAR_TIPHOR",nLin)) .and. GDFieldGet("JAR_TIPHOR",nLin) == "1" .and. GDFieldGet("JAR_HRAULA",nLin) <= 0
		Aviso(STR0024,STR0130 +GDFieldGet("JAR_PERLET",nLin)+".",{"OK"}) //"Problema"###
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe alguma data que faca parte do calendario academico ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Elseif Ac110VerCal( nLin )
		lRet := .T.
	EndIf
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem conflitos da data com outros períodos letivos do mesmo curso. ³
	//³Caso as datas não tenha sido preenchidas (em branco) não faz a verificação        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if M->JAH_TIPO == "001"
		For nCont := 1 to Len(aCols)	
			If (nLin <> nCont) .And. (GDFieldGet("JAR_HABILI", nCont) == GDFieldGet("JAR_HABILI", nLin) .Or. Empty(GDFieldGet("JAR_HABILI", nCont))) .And.;
			  !((Empty(GDFieldGet("JAR_DATA1", nLin)) .Or. Empty(GDFieldGet("JAR_DATA2", nCont)) .Or. GDFieldGet("JAR_DATA1",nLin) > GDFieldGet("JAR_DATA2",nCont)) .Or.;
			   (Empty(GDFieldGet("JAR_DATA2", nLin)) .Or. Empty(GDFieldGet("JAR_DATA1", nCont)) .Or. GDFieldGet("JAR_DATA2",nLin) < GDFieldGet("JAR_DATA1",nCont)))
				Aviso( STR0024, STR0018, {"Ok"} ) //"Problema"###"As datas desse período letivo conflitam com outros periodos letivos deste mesmo curso."
				lRet := .F.
				Exit
			EndIf	    
		Next nCont
	endif
Else
	lRet := .T.
EndIf

Return ( lRet )




/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110TOk³ Autor ³ Marco Aurelio         ³ Data ³ 11/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110TOk()
Local lRet := .T. 	// Conteudo de retorno
Local nInd := 0		// Indexador de laco For/Next  		
Local lExistCpo := JAH->( FieldPos( "JAH_CERGRA" ) ) > 0 //-- Verifico se o campo existe na base.

For nInd := 1 To Len(aCols)
	If !ACA110LOK(nInd)
		lRet := .F.
		Exit                                      	
	Endif
Next nInd

If lRet .and. ExistBlock( "ACA110VC", .F., .F. )
	lRet := ExecBlock( "ACA110VC", .F., .F. )	
EndIf

If lExistCpo .And. lRet
	If M->JAH_CERGRA == "1" .And. Empty( M->JAH_NOMRES )
		MsgStop( OemToansi( "Informe o nome do responsável pela emissão gratuita." ) )
		lRet := .F.
	EndIf
EndIf 

If JAH->( FieldPos("JAH_DIFER") ) > 0   
	If M->JAH_DIFER == "1"
		If Val(M->JAH_PERDIF) <= 0 .Or. Empty(M->JAH_PERDIF)
	   		lRet:= .F.
	   		alert("Informe um periodo de diferimento maior que zero ") 
	   		return.F.
	   	Endif
    Endif
Endif

If lRet .and. JAH->( FieldPos("JAH_MANCIC") ) > 0   
	If M->JAH_MANCIC == "1" .and. M->JAH_MATSEQ == "1" // Se for curso nao ciclico, mat.seq deve ser igual a Nao
   		lRet:= .F.
   		Alert(STR0148) //"Para cursos não-cíclicos, o campo Matrícula Sequencial deve ser igual a Não." 
	EndIf
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac110Hab ³ Autor ³ Marcos Cesar         ³ Data ³ 25/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se esta posicionado na Habilitacao do semestre   ³±±
±±³          ³ anterior ou se nao existe habilitacao no semestre anterior³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac110Hab(ExpN1,ExpN2)  							    	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : Posicao atual do aCols.                           ³±±
±±³          ³ ExpN2 : Posicao do elemento anterior no aCols.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Acaa110           		    							 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac110Hab(nInd, nAnterior)

Local lRet       := .F.
Local nPosPerLet := Ascan(aHeader, { |x| x[2] == "JAR_PERLET" })
Local nPosHabili := Ascan(aHeader, { |x| x[2] == "JAR_HABILI" })

If aCols[nInd,nPosHabili] == aCols[nAnterior,nPosHabili]
	lRet := .T.

ElseIf Empty(Ascan(aCols, { |x| x[nPosPerLet] + x[nPosHabili] == aCols[nAnterior,nPosPerLet] + aCols[nInd,nPosHabili]})) .And. Empty(aCols[nAnterior,nPosHabili])
	lRet := .T.
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110CooTOk³ Autor ³ Marco Aurelio         ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados Coordenadores					    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110CooTOk()						    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		       										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110CooTOk()
Local lRet := .T. // Conteudo de retorno
Local nInd := 0	// Indexador de laco For/Next  		

For nInd:=1 To Len(aCols)
		
	If  !aCols[nInd,Len(aHeader)+1] .and. Empty( aCols[nInd,1])
		Help(" ",1,"OBRIGAT")
		
		lRet := .F.

		Exit
			
	EndIf
		
Next

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110CooLOk³ Autor ³ Marco Aurelio         ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados Coordenadores					    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110CooLOk()						    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		       										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110CooLOk()
Local lRet := .T.  // Conteudo de retorno

If  !aCols[n,Len(aHeader)+1] .and. Empty( aCols[n,1])
	Help(" ",1,"OBRIGAT")
	
	lRet := .F.

EndIf

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110ValCod³ Autor ³ Marco Aurelio         ³ Data ³ 06/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada do Codigo Cordenador(VALID campo JAJ_CODCOO)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110ValCod()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110ValCod()
Local cCodigo := &(ReadVar())	// Valor digitado no Codigo do Documento - aCols
Local lRet    := .T. 			// Conteudo de retorno
Local nInd    := 0				// Indexador de laco For/Next  	  
Local nPosCod := 0            	// Posicao referente ao codigo no array aCols

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo informado deve existir na tabela de funcionarios   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistCpo("SRA",M->JAJ_CODCOO)
	lRet := .f.
Else	
	
	If Len(aCols) > 1
	
		For nInd:=1 To Len(aCols)
			If  !aCols[nInd,Len(aHeader)+1]  
			  
				nPosCod := Ascan(aCols, { |X| X[1] == cCodigo})
				If nPosCod > 0 

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Nao permite entrada duplicada de Coordenador ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPosCod # n
						Help(" ",1,"ACAA110_04") // Coordenador ja informado
		
						lRet := .f.
				
						Exit
				        
					EndIf
				EndIf
			EndIf
		Next
	
	EndIf

EndIf

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110ValDis³ Autor ³ WILKER VALLADARES     ³ Data ³ 13/12/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada do Codigo Cordenador(VALID campo JDS_CODCOO)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110ValDIS()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110ValDis()
Local cCodigo := &(ReadVar())	// Valor digitado no Codigo do Documento - aCols
Local lRet    := .T. 			// Conteudo de retorno
Local nInd    := 0				// Indexador de laco For/Next  	  
Local nPosCod := 0            	// Posicao referente ao codigo no array aCols

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo informado deve existir na tabela de funcionarios   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistCpo("SRA",M->JDS_CODCOO)
	lRet := .f.
Else	
	
	If Len(aCols) > 1
	
		For nInd:=1 To Len(aCols)
			If  !aCols[nInd,Len(aHeader)+1]  
			  
				nPosCod := Ascan(aCols, { |X| X[1] == cCodigo})
				If nPosCod > 0 

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Nao permite entrada duplicada de Coordenador ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPosCod # n
						Help(" ",1,"ACAA110_04") // Coordenador ja informado
		
						lRet := .f.
				
						Exit
				        
					EndIf
				EndIf
			EndIf
		Next
	
	EndIf

EndIf

Return ( lRet )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA110Leg ³ Autor ³ Marco Aurelio         ³ Data ³           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Leg()

BrwLegenda( STR0014, STR0009,{ {'BR_VERDE'     	, STR0015},;  							//"Cadastro de Cursos "###"Legenda"###"Curso em Aberto"
							   {'BR_VERMELHO' 	, STR0016},;  							//"Curso Encerrado"
{'BR_AZUL'		, If(lExistJI1,;
STR0092,;								//"Sem Matriz Curricular"
STR0048) }}) 							//"Sem Grade Curricular"
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Dup ³ Autor ³ Marco Aurelio         ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Possibilita a inclusao de um novo Curso a partir de um ja  ³±±
±±³          ³ existente                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA110Dup(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Dup(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada da rotina de inclusao de Cursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACA110Man(cAlias,nReg,9,.T.)


Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Dic ³ Autor ³ Marco Aurelio         ³ Data ³ 11/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³Permite a inclusao, alteracao ou exclusao de Disciplinas    ³±±
±±³          ³para um determinado Periodo Letivo selecionado              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA110Dic()					                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Dic(cAlias,nReg,nOpc)
Local oDlg                     					// Janela de dados
Local cItem 	   := ""    			    	// Item selecionado na ComboBox
Local nOpca        := 0      			     	// Determina qual botao foi acionado - Confirma / Cancela
Local cCampo 	   := ""     			      	// Auxiliar para criacao das colunas do aCols
Local cKeyJAR      := ""						// Chave de pesquisa para preenchimento do aCols
Local lLinJASVazia := ""    			       	// Linha vazia no aCols do arquivo JAS quando .T.
Local cKeyJAS      := ""						// Chave de pesquisa para preenchimento do aCols
Local cKeyJAY      := ""						// Chave de pesquisa para preenchimento do aCols
Local lLinDicJAS   := ""    			       	// Verifica se existe a Disciplina no arquivo JAS
Local lLinDicJAY   := ""    			       	// Verifica se existe a Disciplina no arquivo JAS
Local lOpcTodos    := .F.    			       	// Define se foi escolhida a opcao "Todos" no combo box
Local aAreaAnt     := GetArea()					// Guarda posicao da linha da MBrowse      
Local aLinGD       := 0  						// Array contendo linha auxiliar para geracao do aCols
Local nInd         := 0  						// Contador de laco For/Next
Local nInd2        := 0  						// Contador de laco For/Next
Local cHabilitacao := Space( TamSX3("JAR_HABILI")[1] )
Local nPosHabili   := 0
Local cCpoVar      := ""						// Campos para criacao de variaveis de memoria
Local lACA110CD    := ExistBlock("ACA110CD")	// Ponto de entrada de centro de custo x disciplina   
Local aBotoes      := {}						// Botoes da EnchoiceBar
Local aPerLet      := {}                    	// Array com todos os periodos letivos do curso
Local cItemAnt	   := ""
Local cHabiliAnt   := ""

Private aPerLetCBox:= {}						// Array com as opcoes que serao inseridas no combo box + item "Todos"
Private aAltAMG    := {}
Private aRecalcAMG := {}

if !SoftLock("JAH") // bloqueia o registro nas rotinas de alteracao e exclusao
	Return
endif
If !AC110VldGrd(JAH->JAH_CURSO)
	Return
EndIf

if lACA110CD
	AAdd(aBotoes,{"BUDGETY",  {|| ExecBlock( "ACA110CD", .F., .F., { aCols } ) }, STR0029 , STR0042 })	// "Centro(s) de Custo da Disciplina" - "C.Custo"
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³botao de cadastro de coordenadores x disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if TCCanOpen( RetSqlName('JDS') ) // verificar se a tabela existe no banco
 	AAdd(aBotoes,{"POSCLI",  {|| A110CooDis("JDS",nOpc,nReg) }, STR0051, STR0068  })//"Coordenadores x Disciplinas"###"Coord.Dis"
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche array a ser usado pela ComboBox com todos os Periodos Letivos referentes ao Curso ³
//³ Faz isso chamando a funcao WebPerc() que já faz um loop na tabela JAR. Se for uma chamada  ³
//³ do ERP , nao devemos passar o segundo parametro e sendo passamos .F. para o terceiro       ³
//³ parametro , que indicara que esta eh uma chamada do ERP                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPerLet := WebPerc(JAH->JAH_CODIGO, ,.F.) 

Private nUsado := 0
Private aTela[0,0]
Private aGets[0]
Private aHeader[0]
Private oGetd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
dbSelectArea("SX3")
MsSeek("JAS")	

While !Eof() .And. (X3_ARQUIVO == "JAS")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
				    		X3_CAMPO	,; 
				    		X3_PICTURE	,;
					 		X3_TAMANHO	,;
					 		X3_DECIMAL	,;
					 		X3_VALID	,;
				 	 		X3_USADO	,;
				 	 		X3_TIPO		,;
				 	 		X3_ARQUIVO	,;
				 	 		X3_CONTEXT } )
			
	EndIf

	dbSkip()		
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o aCols do GetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCols := {}	
	                  
For nInd2:=1 to Len(aPerLet)
    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem a descricao do item do periodo letivo que esta sendo verificado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cItem := aPerLet[nInd2]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem os dados da Habilitacao.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosHabili := at(STR0032, cItem)

	If !Empty(nPosHabili)
		cHabilitacao := Substr(cItem, nPosHabili + Len(STR0032), TamSX3("JAR_HABILI")[1])
	EndIf

	if cItemAnt == Left(aPerLet[nInd2],2) .and. cHabiliAnt == cHabilitacao
		loop
	else
		cItemAnt := Left(aPerLet[nInd2],2)      
		cHabiliAnt := cHabilitacao
	endif
	
	cKeyJAS := xFilial("JAS")+JAH->JAH_CODIGO+Left(cItem,2)+cHabilitacao
	
	cKeyJAY := xFilial("JAY")+JAH->JAH_CURSO+JAH->JAH_VERSAO+Left(cItem,2)+cHabilitacao	  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis de memoria para serem utilizadas na enchoice ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory("JAH",.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe disciplinas p/ o periodo no curso padrao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAY")		// Curso X Disciplinas
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
		
	lLinDicJAY := MsSeek(cKeyJAY)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe disciplinas p/ o periodo no curso vigente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")		// Curso X Disciplinas
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo + Habilitacao
		
	lLinDicJAS := MsSeek(xFilial("JAS")+JAH->JAH_CODIGO+Left(cItem,2)+cHabilitacao	)
	
	If (lLinDicJAS)	    
	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o aCols no caso de haver disciplinas no curso vigente - Periodo Letivo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		
		While JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET +JAS->JAS_HABILI == cKeyJAS
		    
			
			AADD(aCols,Array(Len(aHeader)+1))
			
			For nInd:=1 To Len(aHeader)
		
				cCampo := Alltrim(aHeader[nInd,2])
				
				If aHeader[nInd,10] # "V"
					aCols[Len(aCols),nInd] := FieldGet(FieldPos(cCampo))
				Else
					aCols[Len(aCols),nInd] := CriaVar(cCampo)
				Endif   
				
			Next nInd			
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[Len(aCols),Len(aHeader)+1] := .F.
					
			dbSkip()
		
		EndDo
		
		nTamAcols := Len(aCols)
	
	ElseIf (lLinDicJAY)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o aCols no caso da disciplinas so existirem no curso padrao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A110PREDIS(Left(cItem,2), cHabilitacao)
	ElseIf (nInd == len(aPerLet))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o aCols no caso de nao haver disciplinas no curso vigente e ³
		//³nem no curso padrao, e caso seja a ultima linha.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTamAcols := 1
		aCols     := Array( 1, Len(aHeader) +  1 )
		
		dbSelectArea("SX3")
		MsSeek("JAS")
		
		nUsado := 0
		
		While !Eof() .And. (X3_ARQUIVO == "JAS")
		
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
				
				nUsado++
				
				aCols[1,nUsado] := CriaVar(alltrim(X3_CAMPO))
		
			Endif
			
			dbSkip()
			
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[1,nUsado+1] := .F.
		
	EndIf
    Next nInd2	


DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a enchoice contendo informacoes sobre o curso vigente. ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EnChoice( "JAH" ,,4,,,,, aPosObj[1],{}, , , , , , ,.T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a GetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],4,"A110DisLOk","A110DisTOk",,.F.,,,,Len(aCols))
    oGetd:oBrowse:bChange:={||A110ChgLin(oGetd,2)}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aBotoes) 

IF nOpcA == 1 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
      A110DisGrava()
Endif

JAH->( msUnlock() )

RestArea(aAreaAnt)

Return                                   



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Sele³ Autor ³ Marco Aurelio         ³ Data ³ 11/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³Rotina para selecao do Periodo Letivo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACA110Sele()					                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cItem = Item selecionado na ComboBox                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Sele(cItem)

Local nOpca   := 0  // Determina qual botao foi acionado - Confirma / Cancela
Local cTitulo := STR0017 // "Selecione o Periodo"      
Local oDlg,oComboPer,oSBtn2,oSBtn3

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 530
oDlg:nHeight := 173
oDlg:lCentered := .T.
oDlg:bInit := {|| oComboPer:aItems:=aPerLetCBox }
oDlg:bStart := {|| oDlg:cTitle := cTitulo }

oComboPer := TCOMBOBOX():Create(oDlg)
oComboPer:cName := "oComboPer"
oComboPer:cCaption := ""
oComboPer:nLeft := 23
oComboPer:nTop := 29
oComboPer:nWidth := 480
oComboPer:nHeight := 21
oComboPer:lReadOnly := .F.
oComboPer:Align := 0
oComboPer:cVariable := "cItem"
oComboPer:bSetGet := {|u| If(PCount()>0,cItem:=u,cItem) }
oComboPer:lVisibleControl := .T.
oComboPer:aItems := { "1"}
oComboPer:nAt := 0

oSBtn2 := SBUTTON():Create(oDlg)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := ""
oSBtn2:nLeft := 376
oSBtn2:nTop := 105
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bLClicked := {|| nOpca:=1,oDlg:End() }

oSBtn3 := SBUTTON():Create(oDlg)
oSBtn3:cName := "oSBtn3"
oSBtn3:cCaption := ""
oSBtn3:nLeft := 455
oSBtn3:nTop := 105
oSBtn3:nWidth := 52
oSBtn3:nHeight := 22
oSBtn3:lReadOnly := .F.
oSBtn3:Align := 0
oSBtn3:cVariable := "nOpca"
oSBtn3:bSetGet := {|u| If(PCount()>0,nOpca:=u,nOpca) }
oSBtn3:lVisibleControl := .T.
oSBtn3:nType := 2
oSBtn3:bLClicked := {|| nOpca:=0,oDlg:End() }

oDlg:Activate()

Return(nOpca)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110ChgLin³ Autor ³ Marco Aurelio         ³ Data ³ 11/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Avalia se a nova linha da GetDados esta vazia e forca entrada³±±
±±³          ³do campo descricao da disciplina em branco                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oGetD = Objeto GetDados									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110ChgLin(oGetD}        			    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110ChgLin(oGetd)

if len(aCols) > 0
	If Empty(aCols[n,1])
		
		aCols[n,2] := Space(30)
		
		oGetD:oBrowse:Refresh()
		
	EndIf
endif

Return(Nil)





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110DisExc³ Autor ³Marco Aurelio          ³ Data ³ 10/11/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o registro de Per.Let. X Discipl. pode ser excluido ³±±
±±³          ³ considerando o relacionamento deste com as tabelas abaixo:    ³±±
±±³          ³ JA? - ......................                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidaExc()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A110DisExc()
Local lRet  := .T. 
Local cArea := GetArea()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Avaliar quais tabelas deverao se pesquisadas antes da Exclusao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea(cArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110DisLOk³ Autor ³ Marco Aurelio        ³ Data ³ 10/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados - Periodo Letivo X Disciplinas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110DisLOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110DisLOk(nLin)
Local lRet    		:= .T.	// Conteudo de retorno
Local nPos    		:= 0		// Posicao da disciplina no array que indica calculo de AMG para as disciplinas
Local aArea   		:= GetArea() 
Local cQuery  		:= ""
Local cArqTrb 		:= CriaTrab(Nil, .F.)
Local aTotCarga	  	:= {{"", "", 0, 0}} // Total de carga horaria das disciplinas. Estrutura: {per.let, habili, carga obrig., carga optativa}
Local nInd 	  		:= 0
Local nPosDis 		:= aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CODDIS" } )
Local nPosPerLet	:= aScan( aHeader, { |x| Alltrim(x[2])=="JAS_PERLET" } )
Local nPosHabili  	:= aScan( aHeader, { |x| Alltrim(x[2])=="JAS_HABILI" } )

nLin := If( ValType( nLin ) == "N", nLin, n )

If  !GDDeleted(nLin)
                                                         	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Percentual de Frequencia Minima nao pode ser maior que 100³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GDFieldGet("JAS_FRQMIN",nLin) > 100
		Help(" ",1,"ACAA110_06") // Percentual de Frequencia Minima nao pode ser maior que 100
		lRet := .F.
	ElseIf GDFieldGet("JAS_CARGA",nLin) <= 0
		Aviso(STR0024, STR0123,{"OK"}) // "O Valor da carga horária deve ser superior a 0"
		lRet := .F.
	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Percorre todas as turmas do curso e periodo letivo verificando se existe alguma nota apontada para a disciplina ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		JAS->( dbSetOrder( 1 ) )
		JAS->( dbSeek( xFilial("JAS") + JAH->JAH_CODIGO + GDFieldGet("JAS_PERLET",nLin)))
		If GDFieldGet("JAS_TIPNOT",nLin) # JAS->JAS_TIPNOT

			JBR->( dbSetOrder( 1 ) )
			JDB->( dbSetOrder( 1 ) )
			JBO->( dbSetOrder( 1 ) )
			JBO->( dbSeek( xFilial("JBO") + JAS->JAS_CODCUR + JAS->JAS_PERLET + JAS->JAS_HABILI ) )
			
			while JBO->( ! EoF() .And. JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI == xFilial("JBO") + JAS->(JAS_CODCUR+JAS_PERLET+JAS_HABILI) ) .And. lRet
				if JBR->( dbSeek( xFilial("JBR") + JAS->(JAS_CODCUR + JAS_PERLET + JAS_HABILI) + JBO->JBO_TURMA + GDFieldGet("JAS_CODDIS",nLin) ) )
					lRet := .F.
				elseif JDB->( dbSeek( xFilial("JDB") + JAS->(JAS_CODCUR + JAS_PERLET + JAS_HABILI ) + JBO->JBO_TURMA + GDFieldGet("JAS_CODDIS",nLin) ) )
					lRet := .F.
				endif
				JBO->( dbSkip() )
			end
		        
			if !lRet
				Aviso( STR0024, STR0043, { "Ok" } ) // Problema ### O tipo de nota não pode ser alterado, pois já existem notas apontadas.
			endif
		Endif
				
        If lRet .and. GDFieldGet("JAS_AMG_",nLin) # JAS->JAS_AMG_
			
			nPos := aScan( aAltAMG, { |x| x[1] == JAS->JAS_CODDIS } )               

			if nPos == 0
				cQuery := "select count( distinct JBE.JBE_NUMRA ) QUANT"
				cQuery += "  from "+RetSQLName("JBE") + " JBE , " + RetSQLName("JBK") + " JBK "
				cQuery += "  where JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
				cQuery += "    and JBK.JBK_FILIAL = '" + xFilial("JBK") + "' "
				cQuery += "    and JBE.JBE_CODCUR = '" + JAS->JAS_CODCUR + "' "
				cQuery += "    and JBE.JBE_PERLET = '" + JAS->JAS_PERLET + "' "
				cQuery += "    and JBE.JBE_PERLET = '" + JAS->JAS_PERLET + "' "
				cQuery += "    and JBE.JBE_HABILI = '" + JAS->JAS_HABILI + "' "
				cQuery += "    and JBK.JBK_CODCUR = JBE.JBE_CODCUR "
				cQuery += "    and JBK.JBK_PERLET = JBE.JBE_PERLET "
				cQuery += "    and JBK.JBK_HABILI = JBE.JBE_HABILI "
				cQuery += "    and JBE.JBE_ATIVO in ('1','2','5') "
				cQuery += "    and JBK.JBK_ATIVO <> '1' "
				cQuery += "    and JBK.D_E_L_E_T_ <> '*' "
				cQuery += "    and JBE.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery( cQuery )
					
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
				TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
				
				lRet := ( (cArqTrb)->QUANT = 0 )
	
				(cArqTrb)->( dbCloseArea() )
				
				AAdd( aAltAMG, { JAS->JAS_CODDIS, lRet } )
			else
				lRet := aAltAMG[nPos,2]
	    	endif
			
			if ! lRet
				Aviso( STR0024, STR0042, { "Ok" } ) // Problema ### Existem turmas já promovidas neste curso e período letivo, e por isso não será possível alterar o cálculo da AMG.
			endif
		endif
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se houve alteracao de disciplinas optativas para obrigatorias;³
		//³neste caso, sera necessario exibir uma msg. ao final da gravacao       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/	
		JAS->( dbSetOrder( 2 ) )
		JAS->( dbSeek( xFilial("JAS") + JAH->JAH_CODIGO + GDFieldGet("JAS_PERLET",nLin) + JAS->JAS_HABILI + GDFieldGet("JAS_CODDIS",nLin)))
		If lRet .And. JAS->JAS_TIPO == "2" .And. GDFieldGet("JAS_TIPO",nLin) == "1"
			lAlterDis := .T.					
		Endif
			
	endif
EndIf

If lRet                  
	If JAS->( FieldPos("JAS_COMP") ) == 0
		For nInd:=1 To Len(aCols)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua o calculo total das cargas horarias e guarda no array.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosDis])
				nPos := aScan( aTotCarga, {|x| x[1]+x[2] == aCols[nInd,nPosPerLet]+AllTrim(aCols[nInd,nPosHabili])} )
				if nPos > 0
					If aCols[nInd,GDFieldPos("JAS_TIPO")] == "1"
						aTotCarga[nPos,3] += aCols[nInd,GDFieldPos("JAS_CARGA")]
					Else
						aTotCarga[nPos,4] += aCols[nInd,GDFieldPos("JAS_CARGA")]
					Endif
				else
					Aadd (aTotCarga, {aCols[nInd,nPosPerLet],AllTrim(aCols[nInd,nPosHabili]),0,0})
					If aCols[nInd,GDFieldPos("JAS_TIPO")] == "1"
						aTotCarga[Len(aTotCarga),3] += aCols[nInd,GDFieldPos("JAS_CARGA")]
					Else
						aTotCarga[Len(aTotCarga),4] += aCols[nInd,GDFieldPos("JAS_CARGA")]
					Endif
				endif
			EndIf
			
		Next
	Endif
EndIf

RestArea( aArea )

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110DisTOk³ Autor ³ Marco Aurelio        ³ Data ³ 10/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados - Periodo X Disciplinas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110DisTOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110DisTOk()
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Indexador de laco For/Next  		
Local aTotCarga	:= {}	// Total de carga horaria das disciplinas
Local cStrPer   := "" 	// String que determina se foram informados todos os periodos referente a Pos-Graduacao
Local nPosData1 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_DATA1" } )
Local nPosData2 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_DATA2" } )

aRecalcAMG := {}
            
JAS->( dbSetOrder( 1 ) )

lAlterDis := .F.

For nInd:=1 To Len(aCols)
	If !A110DisLOk(nInd)
		lRet := .F.
		Exit
	Else
		If  !GDDeleted(nInd)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua o calculo total das cargas horarias e guarda no array.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (Len(aTotCarga) < Val(aCols[nInd,GDFieldPos("JAS_PERLET")]))
				aSize(aTotCarga,Val(aCols[nInd,GDFieldPos("JAS_PERLET")]))
			EndIf
			
			If (aTotCarga[Val(aCols[nInd,GDFieldPos("JAS_PERLET")])] != NIL)			
				aTotCarga[Val(aCols[nInd,GDFieldPos("JAS_PERLET")])] += aCols[nInd,GDFieldPos("JAS_CARGA")]
			Else
				aTotCarga[Val(aCols[nInd,GDFieldPos("JAS_PERLET")])] = aCols[nInd,GDFieldPos("JAS_CARGA")]
			EndIf
			
			cStrPer   += Iif(!Empty(aCols[nInd,nPosData1]),"S"," ")
			cStrPer   += Iif(!Empty(aCols[nInd,nPosData2]),"S"," ")
			If JAS->( dbSeek( xFilial("JAS") + aCols[nInd,GDFieldPos("JAS_CODDIS")] + aCols[nInd,GDFieldPos("JAS_PERLET")] )) .And.;
				GDFieldGet("JAS_AMG_",nInd) # JAS->JAS_AMG_
				aAdd( aRecalcAMG, GDFieldGet("JAS_CODDIS",nInd) )
			EndIf
		EndIf
	EndIf
Next

If lRet
 	dbSelectArea("JAR")
	dbSetOrder(1)
	
	MsSeek(xFilial("JAR") + JAH->JAH_CODIGO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre todos os periodos verificando se o total de horas e valido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While lRet .And. !JAR->(EOF()) .And. xFilial("JAR") + JAH->JAH_CODIGO == xFilial("JAR") + JAR->JAR_CODCUR
		If (Len(aTotCarga) >= Val(JAR->JAR_PERLET)) .And. !Empty(aTotCarga[Val(JAR->JAR_PERLET)])
			If aTotCarga[Val(JAR->JAR_PERLET)] < JAR->JAR_CARGA
				Help(" ",1,"ACAA110_08") // Carga horaria total das disciplinas diferente da carga horaria total do periodo
				lRet := .F.           
			EndIf
		EndIf
		dbSkip()
	EndDo

	If !Empty(AllTrim(cStrPer))	.and. ( Len(cStrPer) > Len(StrTran(cStrPer," ","")) )
		Help(" ",1,"ACAA110_21") // Todos os periodos devem ser informados caso se tenha informado o periodo para alguma disciplina.
		lRet := .F.           
	EndIf
	
EndIf

If lRet .and. ExistBlock( "AC110Dis", .F., .F. )
	lRet := ExecBlock( "AC110Dis", .F., .F. )	
EndIf

if lRet .And. !Empty( aRecalcAMG )
	// O campo de cálculo da AMG foi alterado. Confirma recálculo da AMG para os alunos do curso e período letivo ? ### Atencao
	lRet := MsgNoYes( STR0046, STR0035 ) 
endif

Return ( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110DisGrava³ Autor ³ Marco Aurelio        ³ Data ³ 10/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes a tabela 			³±±
±±³          ³JAS(Periodo Letivo X Disciplinas)								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110DisGrava()    					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110DisGrava()
Local lRet      := .T.	// Conteudo de retorno 
Local nInd      := 0	// Indexador de laco For/Next
Local nExc      := 0 
Local nMem      := 0	// Indexador de laco For/Next
Local lIncMemo  := .f.	// Determina se o campo se trata de uma inclusao de campo memo 
Local nCpo      := 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   := 0	// Posicao de um determinado campo no aCols
Local lAtuDados := .f.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local cHabili   := ""

Local nPosCodCur := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CODCUR" } )
Local nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_PERLET" } )
Local nPosCodDis := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CODDIS" } ) 
Local nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_HABILI" } ) 

Local aRecJAS	 := {}

Begin Transaction

// Primeiro renumera os itens
// Renumera por periodo letivo
// Vou guardando os recnos num array para depois saber se algum nao foi processado
JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS")+JAH->JAH_CODIGO ) )
while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR == xFilial("JAS")+JAH->JAH_CODIGO )
	cItem	:= StrZero( 1, TamSX3("JAS_ITEM")[1] )
	cChave	:= JAS->( JAS_PERLET+JAS_HABILI )
	
	while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI == xFilial("JAS")+JAH->JAH_CODIGO+cChave )
		RecLock("JAS",.F.)
		JAS->JAS_ITEM := cItem
		JAS->( msUnlock() )
		
		aAdd( aRecJAS, JAS->( Recno() ) )
		cItem := Soma1( cItem )
		
		JAS->( dbSkip() )
	end
end

cChave	:= ""

// Ordena o aCols por periodo e habilitacao para bater com o indice que sera usado na gravacao
aCols := aSort( aCols,,,{|x,y| x[nPosPerLet]+x[nPosHabili]+x[nPosCodDis] < y[nPosPerLet]+y[nPosHabili]+y[nPosCodDis]} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza tabela de disciplinas do curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aCols)
	lAtuDados := .F.
	
	if aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili] <> cChave
		cChave	:= aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili]
		cItem	:= StrZero( 0, TamSX3("JAS_ITEM")[1] )
	endif
	
	cItem := Soma1( cItem )

	JAS->( dbSetOrder(1) )
	If JAS->( dbSeek( xFilial("JAS")+JAH->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili]+cItem ) )
		RecLock("JAS",.F.)

		If GDDeleted(nInd)
			JAS->( dbDelete() )
			
			If Type("aMemosDis") == "A"
				For nMem := 1 To Len(aMemosDis)
					MSMM(&(aMemosDis[nMem,1]),,,,2)
				Next
			EndIf
		Else			
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAtuDados := .t.
		EndIf
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JAS",.T.)
	
			JAS->JAS_FILIAL := xFilial("JAS")
			JAS->JAS_CODCUR := JAH->JAH_CODIGO		   //M->JAR_CODCUR
			JAS->JAS_HABILI := cHabili                 //M->JAR_HABILI
			
	        lIncMemo  := .t.
			lAtuDados := .t.
				
	    EndIf

	EndIf
	
	If lAtuDados
		for nCpo:=1 To JAS->( FCount() )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(JAS->( Field(nCpo) ))
			
			If (nPosCpo) > 0 .or. (ALLTRIM(JAS->( Field(nCpo) )) == "JAS_ITEM")
				If ALLTRIM( JAS->( Field(nCpo) ))== "JAS_ITEM"
                	JAS->( FieldPut(nCpo,cItem) )
                Else
					JAS->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
	            EndIf
			EndIf
		next nCpo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza campos memo se for inclusao ou alteracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Type("aMemosDis") == "A"
			for nMem := 1 To Len(aMemosDis)
				cMemo := aCols[nInd,GDFieldPos(aMemosDis[nMem,2])]
				if	lIncMemo	//Inclusao
					MSMM(,TamSx3(aMemosDis[nMem,2])[1],,cMemo,1,,,"JAS",aMemosDis[nMem,1])
				else
					MSMM(&(aMemosDis[nMem,1]),TamSx3(aMemosDis[nMem,2])[1],,cMemo,1,,,"JAS",aMemosDis[nMem,1])
				endif
			next
		endif
	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a atualizacao da carga horaria do periodo letivo e do curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A110ATUCRG(nInd)
		
	EndIf

	JAS->( msUnLock() )

	// Retira esse recno da matriz aRecJAS pois este recno foi atualizado
	if ( nMem := aScan( aRecJAS, JAS->( Recno() ) ) ) > 0
		aRecJAS[nMem] := 0
	endif
next nInd    
for nInd := 1 to len( aRecJAS )
	if aRecJAS[nInd] <> 0
		JAS->( dbGoTo( aRecJAS[nInd] ) )
		RecLock("JAS",.F.)
		JAS->( msUnlock() )
	endif
next nInd

End Transaction

/* verificacao para saber se o JAH_STATUS deve ser atualizada, com a grade OK */ 
dbselectarea("JAH")
dbsetorder(1)

if dbseek( xFilial("JAH")+JAH->JAH_CODIGO ) .and. JAH->JAH_STATUS # "2" 
	if Reclock("JAH",.F.)
		JAH->JAH_STATUS := iif( AC110VerGrd(JAH->JAH_CODIGO), '1', '3' )
		JAH->( MsUnlock() )
	endif
endif
/* final da verificacao */
if !Empty( aRecalcAMG )
	// Calculando AMG para os alunos do curso e período letivo...
	Processa( { || A110CalcAMG() }, STR0047 ) 
endif

If lAlterDis
	MsgAlert(STR0124)//"Houve disciplinas que estavam como optativas e foram alteradas para obrigatorias. Sera necessario acessar a rotina de grade de aulas, localizar as turmas deste curso vigente e, com a opção 'Alterar', confirmar a tela para que as alterações sejam atualizadas nos alunos matriculados."
Endif
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Ava ³ Autor ³ Marco Aurelio         ³ Data ³ 13/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³Permite a inclusao, alteracao ou exclusao de Avaliacoes     ³±±
±±³          ³para um determinado Periodo Letivo selecionado              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA110Ava()					                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110Ava()
Local oDlg                        	// Janela de dados
Local cItem 	   := ""        	// Item selecionado na ComboBox
Local nOpca        := 0           	// Determina qual botao foi acionado - Confirma / Cancela
Local cCampo 	   := ""           	// Auxiliar para criacao das colunas do aCols
Local cKeyJAR      := ""			// Chave de pesquisa para preenchimento do aCols
Local lLinJBQVazia := ""           	// Linha vazia no aCols do arquivo JBQ quando .T.
Local aAreaAnt     := GetArea()	// Guarda posicao da linha da MBrowse      
Local aLinGD       := 0  			// Array contendo linha auxiliar para geracao do aCols
Local nInd         := 0  			// Contador de laco For/Next
Local cDescHab     := ""
Local nPosHabili   := 0
Local cHabilitacao := Space( TamSX3("JBQ_HABILI")[1] )

Private aPerLetCBox:= {}
Private lExecHelp := .t.
Private nLinAcols := 0

if !SoftLock("JAH") // bloqueia o registro nas rotinas de alteracao e exclusao
	Return
endif

dbSelectArea("JAR") 
dbSetOrder(1)

MsSeek(xFilial("JAR")+JAH->JAH_CODIGO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche array a ser usado pela ComboBox com todos os Periodos Letivos referentes ao Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JAR->JAR_FILIAL+JAR->JAR_CODCUR == xFilial("JAR")+JAH->JAH_CODIGO

	if JAR->JAR_CRIAVA != '3' //## alteracao bruno
		if Empty( JAR->JAR_HABILI )
			Aadd(aPerLetCBox,JAR->JAR_PERLET+" - "+AllTrim(JAR->JAR_DPERLE) + STR0033 + JAR->JAR_ANOLET + STR0034 + JAR->JAR_PERIOD )
		else
			Aadd(aPerLetCBox,JAR->JAR_PERLET+" - "+AllTrim(JAR->JAR_DPERLE) + STR0033 + JAR->JAR_ANOLET + STR0034 + JAR->JAR_PERIOD + " / " + STR0032 + JAR->JAR_HABILI + " - " + Posicione("JDK",1,xFilial("JDK")+JAR->JAR_HABILI,"JDK_DESC") )
		endif
	EndIf

	dbSkip()
	
End
                 
If !Empty(aPerLetCBox)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama rotina para selecao do Periodo Letivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpca := ACA110Sele(@cItem)

EndIf

If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem os dados da Habilitacao.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosHabili := at(STR0032, cItem)

	If !Empty(nPosHabili)
		cHabilitacao := Substr(cItem, nPosHabili + Len(STR0032), TamSX3("JAR_HABILI")[1])
	EndIf

	cKeyJAR := xFilial("JAR")+JAH->JAH_CODIGO+Left(cItem,2)+cHabilitacao
	
	Private nUsado := 0
	Private aTela[0,0]
	Private aGets[0]
	Private aHeader[0]
	Private oGetd 
	
	dbSelectArea("JAR")	// Curso X Periodo Letivo
	dbSetOrder(1)   	// Ordem: Codigo do Curso + Periodo Letivo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Periodo Letivo selecionado na ComoBox ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsSeek(cKeyJAR)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis de memoria e gera o aHeader do arquivo JAR(Curso X Periodos)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory("JAR",.F.)
	
	cKeyJAR := xFilial("JBQ")+JAH->JAH_CODIGO+Left(cItem,2)+cHabilitacao

	dbSelectArea("JBQ")		// Periodo Letivo X Valiacoes  
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo + Item + Data
		
	lLinJBQVazia := !MsSeek(cKeyJAR)
	
	dbSelectArea("SX3")
	MsSeek("JBQ")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados - Disciplinas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (X3_ARQUIVO == "JBQ")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
			Aadd(aHeader,{ alltrim( X3Titulo() ),;
					    			X3_CAMPO	,; 
					    			X3_PICTURE	,;
						 			X3_TAMANHO	,;
						 			X3_DECIMAL	,;
						 			X3_VALID	,;
					 	 			X3_USADO	,;
					 	 			X3_TIPO		,;
					 	 			X3_ARQUIVO	,;
					 	 			X3_CONTEXT })
		
		EndIf
	
		dbSkip()
		
	Endd
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o aCols - Periodo Letivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lLinJBQVazia
	
		nTamAcols := 1
		aCols     := Array( 1, Len(aHeader) +  1 )
		
		dbSelectArea("SX3")
		MsSeek("JBQ")
		
		nUsado := 0
		
		While !Eof() .And. (X3_ARQUIVO == "JBQ")
		
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
				
				nUsado++
				
				aCols[1,nUsado] := CriaVar(alltrim(X3_CAMPO))
		
			Endif
			
			dbSkip()
			
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[1,nUsado+1] := .F.
	
	ElseIf !lLinJBQVazia
	
		Private aCols := {}
		
		dbSelectArea("JBQ")		// Periodo Letivo X Valiacoes  
		dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo + Item + Data
		
		While JBQ->JBQ_FILIAL+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI == cKeyJAR
		
			AADD(aCols,Array(Len(aHeader)+1))
			
			For nInd:=1 To Len(aHeader)
		
				cCampo := Alltrim(aHeader[nInd,2])
				
				If aHeader[nInd,10] # "V"
					aCols[Len(aCols),nInd] := FieldGet(FieldPos(cCampo))
				Else
					aCols[Len(aCols),nInd] := CriaVar(cCampo)
				Endif   
				
			Next nInd
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[Len(aCols),Len(aHeader)+1] := .F.
		
			dbSelectArea("JBQ")		// Periodo Letivo X Valiacoes  
			dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo + Item + Data

			dbSkip()
			
		EndDo
		
		nTamAcols := Len(aCols)
		
	EndIf
	
	If Len(aPosObj) == 0
		aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects )
	EndIf

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
		EnChoice( "JAR" ,,4,,,,, aPosObj[1],{}, , , , , , ,.T. )
	
		oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],4,"AlwaysTrue","Ac110TudOk",,.T.,,,,,,,,"A110AvaDel()")
	   	nOpca := 0
	

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk() .And. AcVerAva(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()}) 
	
	IF nOpcA == 1 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua gravacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		A110AvaGrava()
	
	Endif
	
EndIf

JAH->( msUnlock())

RestArea(aAreaAnt)

Return                                   


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110KeyAva³ Autor ³ Marco Aurelio         ³ Data ³ 11/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida chave do arquivo de Avaliacoes - JBQ                  ³±±
±±³          ³(X3_VALID campo JBQ_DATA)									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A110KeyAva()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110KeyAva()                                                         
Local aArea    := GetArea()
Local dData    := &(ReadVar())	// Valor digitado no campo DATA - aCols
Local lRet     := .T. 			// Conteudo de retorno
Local nPosCod  := aScan( aHeader, { |x| Alltrim(x[2])=="JBQ_DATA2" } ) 

If !aCols[N,Len(aHeader)+1] .And. !Empty(aCols[N,nPosCod]) .And.;
	dData > aCols[N,nPosCod]
	
	Help(" ",1,"ACAA110_07") // Data Inicial Invalida. Digite novamente
	lRet := .f.

Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBV (Calendario Academico).           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBV")
	dbSetOrder(1)
	dbSeek(xFilial() + M->JAR_CALACA)
	
	While JBV->JBV_FILIAL == xFilial()     .And.;
			JBV->JBV_COD    == M->JAR_CALACA .And. !Eof()
		If dData >= JBV->JBV_DTINI .And. dData <= JBV->JBV_DTFIM 
			If lTipoAt
				If !Empty(JBV->( FieldPos("JBV_TIPOAT") ))
					If JBV->JBV_TIPOAT == "1"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Essa data esta cadastrada no Calendario Academico como um dia ³
						//³ que nao tera aula.                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA110_17")
			
						lRet := .F.
			
						Exit
	
					Endif
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Essa data esta cadastrada no Calendario Academico como um dia ³
					//³ que nao tera aula.                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA110_17")
		
					lRet := .F.
		
					Exit
				Endif
			EndIf
		EndIf

		dbSelectArea("JBV")
		dbSkip()
	EndDo
EndIf

RestArea(aArea)

Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110AvaExc³ Autor ³Marco Aurelio          ³ Data ³ 10/11/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o registro de Per.Let. X Avaliac. pode ser excluido ³±±
±±³          ³ considerando o relacionamento deste com as tabelas abaixo:    ³±±
±±³          ³ JA? - ......................                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110AvaExc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A110AvaExc()
Local lRet  := .T.                                                                   
Local cArea := GetArea()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Avaliar quais tabelas deverao se pesquisadas antes da Exclusao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea(cArea)

Return lRet






/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110AvaGrava³ Autor ³ Marco Aurelio        ³ Data ³ 13/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes a tabela 			³±±
±±³          ³JBQ(Periodo Letivo X Avaliacoes) 								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110AvaGrava()    					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110AvaGrava()
Local lRet      := .T.	// Conteudo de retorno 
Local nInd      := 0	// Indexador de laco For/Next
Local nInd2     := 0	// Indexador de laco For/Next
Local nExc      := 0   	// Contador de registros excluidos 
Local nCpo      := 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   := 0	// Posicao de um determinado campo no aCols
Local lAtuDados := .f.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local cDesAti   := "" 	// Descricao da Atividade  
Local nPosData  := aScan( aHeader, { |x| Alltrim(x[2])=="JBQ_DATA" } )
Local nSaveSX8JBQ:= GetSX8Len()

Begin Transaction

dbSelectArea("JBQ")		// Periodo Letivo X Valiacoes  
dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo + Item + Data

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)

	If JBQ->(MsSeek(xFilial("JBQ")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI+STRZERO(nInd,2)))
	
		RecLock("JBQ",.F.)
		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If GDDeleted(nInd)
			 
			dbDelete()
		    
		    nExc ++
						    
		Else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			lAtuDados := .t.
			
		EndIf

	Else

		If !GDDeleted(nInd)
		
	        M->JBQ_CODAVA := GetSx8Num("JBQ","JBQ_CODAVA")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JBQ",.T.)
	
			JBQ->JBQ_FILIAL := xFilial("JBQ")
			JBQ->JBQ_CODCUR := M->JAR_CODCUR
			JBQ->JBQ_PERLET := M->JAR_PERLET
			JBQ->JBQ_HABILI := M->JAR_HABILI
			JBQ->JBQ_DATA   := aCols[nInd,nPosData]
			JBQ->JBQ_ITEM   := STRZERO(nInd,2)
			JBQ->JBQ_CODAVA :=  M->JBQ_CODAVA 
                                          
   			If __lSX8 
				While (GetSX8Len() > nSaveSX8JBQ)
					ConfirmSX8()
				End
			Else
				RollBackSX8()
			Endif

			lAtuDados := .t.
				
	    EndIf

	EndIf
	
	If lAtuDados                                                         
	
		For nCpo:=1 To FCount()
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            If ALLTRIM(Field(nCpo))=="JBQ_ITEM"
       			FieldPut(nCpo,STRZERO(nInd-nExc,2))
       	    Else
				nPosCpo := GDFieldPos(Field(nCpo))
            Endif

			If nPosCpo > 0 
				FieldPut(nCpo,aCols[nInd,nPosCpo])
			EndIf

		Next nCpo
		
		lAtuDados := .f.
		                                
	EndIf

	MsUnLock()	

	If JBQ->JBQ_ATIVID == "1"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona tabela de cursos para pegar quantidade de atividades. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAF")		// Curso Padrao
		dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao
		
		MsSeek(xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processo o cadastramento das atividades caso foi informada a quantidade ³
		//³ destas para o curso. 													³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAF->JAF_QTDATV > 0

			dbSelectArea("JAS") // Periodo Letivo X Disciplinas
			dbSetOrder(1)		// Curso + Periodo Letivo
				
			If MsSeek(xFilial("JAS")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI)
			
				While JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == xFilial("JAS")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI
				
					If JAS->JAS_TIPNOT == "3"	// Nota por Atividades
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona arquivo de turmas para validar todas as turmas do Curso Vigente. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("JBO") // Itens de Curso X Sala
						dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Local + Predio + Andar + Sala
							
						If MsSeek(xFilial("JBO")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI)
						
							While JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI
				                                                   
								dbSelectArea("JD9") // Atividades por Avaliacao
								dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Disciplina + Avaliacao	
				
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Grava Header Atividades caso ainda nao exista. ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !MsSeek(xFilial("JD9")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI+JBO->JBO_TURMA+JAS->JAS_CODDIS+JBQ->JBQ_CODAVA)
									
									RecLock("JD9",.T.)
							
									JD9->JD9_FILIAL := xFilial("JD9")
									JD9->JD9_CODCUR := M->JAR_CODCUR
									JD9->JD9_PERLET := M->JAR_PERLET
									JD9->JD9_HABILI := M->JAR_HABILI
									JD9->JD9_TURMA  := JBO->JBO_TURMA 
									JD9->JD9_CODDIS := JAS->JAS_CODDIS
									JD9->JD9_CODAVA := JBQ->JBQ_CODAVA
									JD9->JD9_MATPRF := Posicione("JBL",1,xFilial("JBL")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI+JBO->JBO_TURMA+JAS->JAS_CODDIS,"JBL_MATPRF")
						
									MsUnLock()
									                                     
									dbSelectArea("JDA") // Itens de Atividades por Avaliacao
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Loop para gravar os itens das atividades. ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   							For nInd2:=1 To JAF->JAF_QTDATV
		                               
										cDesAti := Posicione("SX3",2,"JDA_DESC","X3_RELACAO") 
										cDesAti := AllTrim(CriaVar("JDA_DESC",.T.))+Iif(AT("(",cDesAti)#0,"",StrZero(nInd2,TamSX3("JDA_ATIVID")[1]))

										dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Disciplina + Avaliacao + Atividade	
										
										RecLock("JDA",.T.)
    
										JDA->JDA_FILIAL := xFilial("JDA")
										JDA->JDA_CODCUR := M->JAR_CODCUR
										JDA->JDA_PERLET := M->JAR_PERLET
										JDA->JDA_HABILI := M->JAR_HABILI
										JDA->JDA_TURMA  := JBO->JBO_TURMA 
										JDA->JDA_CODDIS := JAS->JAS_CODDIS
										JDA->JDA_CODAVA := JBQ->JBQ_CODAVA
										JDA->JDA_ATIVID := StrZero(nInd2,2)
										JDA->JDA_DESC   := cDesAti
										JDA->JDA_DATA1  := JBQ->JBQ_DATA
										JDA->JDA_DATA2  := JBQ->JBQ_DATA2
										JDA->JDA_DTAPON := JBQ->JBQ_DTAPON
										JDA->JDA_PESO   := CriaVar("JDA_PESO",.T.)
										JDA->JDA_CHAMAD := CriaVar("JDA_CHAMAD",.T.)
										JDA->JDA_TIPO   := CriaVar("JDA_TIPO",.T.)
										if FieldPos("JDA_EXASUB") > 0
                                        	JDA->JDA_EXASUB := "2"       
                                        endif
										JDA->( MsUnLock() )
			   						Next
								EndIf
								dbSelectArea("JBO")
								dbSkip()
							EndDo
						EndIf
					EndIf
					dbSelectArea("JAS")
					dbSkip()
				EndDo
			EndIf	
		EndIf
    EndIf
    
    if ExistBlock("AC110GAv")
    	ExecBlock("AC110GAv", .F., .F.)
    endif
Next nInd    

End Transaction

Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110AvaLOk³ Autor ³ Marco Aurelio        ³ Data ³ 13/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados - Periodo Letivo X Avaliacoes	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110AvaLOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110AvaLOk(nLin)
Local lRet := .t.  // Conteudo de retorno

nLin := If( ValType( nLin ) == "N", nLin, n )

If  !GDDeleted(nLin)

	If (	Empty( GDFieldGet("JBQ_DESC" ,nLin) ) .or.;
			Empty( GDFieldGet("JBQ_DATA" ,nLin) ) .or.;
			Empty( GDFieldGet("JBQ_PESO" ,nLin) ) .or.;
			Empty( GDFieldGet("JBQ_TIPO" ,nLin) ))
	        
		Help(" ",1,"OBRIGAT")
	
		lRet := .f.

	EndIf
    
EndIf

Return ( lRet )




/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110AvaTOk³ Autor ³ Marco Aurelio        ³ Data ³ 10/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados - Periodo  Letivo X Avaliacoes   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110AvaTOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110AvaTOk()
Local _lRet := .T. // Conteudo de retorno
Local _nInd := 0	// Indexador de laco For/Next  		

For _nInd:=1 To Len(aCols)
		
	If  A110AvaLOk(nInd)

		lRet := .F.

		Exit
			
	EndIf
		
Next

Return ( _lRet )





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A110VldCarga³ Autor ³ Marco Aurelio       ³ Data ³ 19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se ja foi criada a grade de aulas para este curso    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110VldCarga()     	                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lCurso = Determina se a rotina foi chamada a partir da rotina³±±
±±³          ³          de cadastramento de cursos quando .t. ou disciplinas³±±
±±³          ³          quando .f.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA180                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110VldCarga(lCurso)
Local lRet    := .t.		// Conteudo de retorno  
Local aArea   := GetArea()	// Ambiente atual a ser restaurado no retorno
Local nPosPer := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_PERLET" } )
Local nPosHab := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_HABILI" } )
Local cKey    := ""			// Chave para pesquisa na tabela de Grade de Aulas

cKey := xFilial("JBK")+If(lCurso,M->JAH_CODIGO+aCols[n,nPosPer]+aCols[n,nPosHab],M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja tem grade criada para o curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBK")	// Header Grade de Aulas
dbSetOrder(1)		// Curso + Periodo Letivo + Turma

If MsSeek(cKey)
	Help(" ", 1, "ACAA110_10")	// 	A grade de aulas deste curso ja foi criada, verifique se ha
								// 	necessidade de ajustes na mesma consequentes desta alteracao

EndIf

RestArea(aArea)

Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110Key2  ³ Autor ³ Priscila A. Prado     ³ Data ³ 25/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida chave do arquivo de Avaliacoes - JBQ                  ³±±
±±³          ³(X3_VALID campo JBQ_DATA2)								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A110Key2()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110Key2()                                                        
Local aArea   := GetArea()
Local dData   := &(ReadVar())	// Valor digitado no campo DATA - aCols
Local lRet    := .T. 			// Conteudo de retorno
Local nPosCod := aScan( aHeader, { |x| Alltrim(x[2])=="JBQ_DATA" } ) 

If !aCols[N,Len(aHeader)+1] .And. !Empty(aCols[N,nPosCod]) .And.;
	dData < aCols[N,nPosCod]
	Help(" ",1,"ACAA110_12")//"A Data Final tem que ser maior ou igual a Data Inicial"
	lRet := .F.
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBV (Calendario Academico).           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBV")
	dbSetOrder(1)
	dbSeek(xFilial() + M->JAR_CALACA)
	
	While JBV->JBV_FILIAL == xFilial()     .And.;
			JBV->JBV_COD    == M->JAR_CALACA .And. !Eof()
		If dData >= JBV->JBV_DTINI .And. dData <= JBV->JBV_DTFIM
			If lTipoAt
				If !Empty(JBV->( FieldPos("JBV_TIPOAT") ))
					If JBV->JBV_TIPOAT == "1"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Essa data esta cadastrada no Calendario Academico como um dia ³
						//³ que nao tera aula.                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA110_17")
			
						lRet := .F.
			
						Exit				
					Endif
				
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Essa data esta cadastrada no Calendario Academico como um dia ³
					//³ que nao tera aula.                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA110_17")
		
					lRet := .F.
		
					Exit
				Endif
			EndIf
		EndIf

		dbSelectArea("JBV")
		dbSkip()
	EndDo
EndIf

RestArea(aArea)

Return ( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110LibVis ³ Autor ³ Priscila A. Prado   ³ Data ³ 13/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Libera o campo JAS_CONTEU so para visualizacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110LibVis()		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA110LibVis()
Return( Upper(AllTrim(Funname())) != 'ACAA110' )

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³WEBPERC      ³ Autor ³ Mauro C. Pichiliani ³ Data ³ 18/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna um array com as series e periodos de um curso         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ aData:= WEBPERC(cExp1,cExp2,lExp3)                           ³±±
±±³          ³ aData-> Array de retorno. Para o ERP:                        ³±±
±±³          ³                                                              ³±±
±±³          ³ aData[x] =  String que contem o nro. da serie , a descricao  ³±±
±±³          ³ da serie , o ano                                             ³±±
±±³          ³                                                              ³±±
±±³          ³ Para a WEB:                                                  ³±±
±±³          ³ aData[x,1] = Serie do Curso                                  ³±±
±±³          ³ aData[x,2] = Cod. do periodo                                 ³±±
±±³          ³ aData[x,3] = Data de inicio do periodo                       ³±±
±±³          ³ aData[x,4] = Data de termino do periodo                      ³±±
±±³          ³ aData[x,5] = Descricao do perido                             ³±±
±±³          ³                                                              ³±±
±±³          ³ cExp1 = Codigo do curso.                                     ³±±                        
±±³          ³ cExp2 = Numero da serie. Todas as series do curso seram      ³±±                                                        ³±±
±±³          ³ mostradas se este parametro nao for enviado                  ³±±
±±³          ³ cExp3 = Indica de onde veio a chamada:                       ³±±
±±³          ³         .T. -> Veio da Web                                   ³±±
±±³          ³         .F. -> Veio do ERP                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA110 , para o ERP e para a WEB                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebPerc(cCurso,cSerie,lWeb)
Local aRet:= {}
Local cDescHab := ""
Default cSerie := ""

// verifica se existem periodos pre estabelecidos para ser filtrados pelo ponto de entrada
 if ExistBlock("ACAWLBOL")
     cSerie += "/"
     cSerie += u_ACAWLBOL()
 endif

if substr(cSerie,len(cSerie),1) == "/"
   cSerie := substr(cSerie,1,len(cSerie)-1)
endif


dbSelectArea("JAR") 
dbSetOrder(1)

MsSeek(xFilial("JAR")+cCurso)

While !Eof() .and. JAR->JAR_FILIAL+JAR->JAR_CODCUR == xFilial("JAR")+cCurso
	cDescHab := Posicione("JDK",1,xFilial("JDK") + JAR->JAR_HABILI,"JDK_DESC")
	
	If lWeb
    	If cSerie ==  ''
			AADD(aRet,{JAR->JAR_PERLET,JAR->JAR_PERIOD,JAR->JAR_DATA1,JAR->JAR_DATA2,JAR->JAR_DPERLE,JAR->JAR_ANOLET,JAR->JAR_HABILI })	
    	Else
			If JAR->JAR_PERLET $ cSerie  	
				AADD(aRet,{JAR->JAR_PERLET,JAR->JAR_PERIOD,JAR->JAR_DATA1,JAR->JAR_DATA2,JAR->JAR_DPERLE,JAR->JAR_ANOLET, JAR->JAR_HABILI })
			Endif
    	Endif
		
	Else
		If Empty(JAR->JAR_HABILI)
			Aadd(aRet,JAR->JAR_PERLET+" - "+AllTrim(JAR->JAR_DPERLE) + STR0033 + JAR->JAR_ANOLET + STR0034 + JAR->JAR_PERIOD)
		Else
			Aadd(aRet,JAR->JAR_PERLET+" - "+AllTrim(JAR->JAR_DPERLE) + STR0033 + JAR->JAR_ANOLET + STR0034 + JAR->JAR_PERIOD + " / " + STR0032 + JAR->JAR_HABILI + " - " + cDescHab)
		EndIf
	Endif

	dbSkip()
	
Enddo
Return aRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110PREENCH³ Autor ³ Priscila A. Prado   ³ Data ³ 27/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Preenche acols com dados do JAW                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110PREENCH()		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA110PREENCH()
Local cKeyJAW:= xFilial("JAW")+M->JAH_CURSO+Posicione("JAF",6,xFilial("JAF")+"1"+M->JAH_CURSO,"JAF_VERSAO")
Local nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_PERLET" } )
Local nPosDesLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_DPERLE" } )
Local nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_HABILI" } )
Local nPosDHabil := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_DHABIL" } )
Local nPosCarga  := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_CARGA" } )
Local nPosCriava := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_CRIAVA" } )
Local nPosEqvCon := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_EQVCON" } )
Local nPosECDesc := aScan( aHeader, { |x| Alltrim(x[2])=="JAR_ECDESC" } )
Local cCriava    := Posicione("JAF",6,xFilial("JAF")+"1"+M->JAH_CURSO,"JAF_CRIAVA")
Local cEqvCon    := Posicione("JAF",6,xFilial("JAF")+"1"+M->JAH_CURSO,"JAF_EQVCON")
Local cECDesc    := Posicione("JDE",1,xFilial("JDE")+cEqvCon,"JDE_DESCRI")
Local nInd       := 0

DbSelectArea("JAW")		// Itens do Curso X Periodo Letivo
dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo
	                                                          
If MsSeek(cKeyJAW)	

	 aCols := {}
	
	 While JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO == cKeyJAW
	
		AADD(aCols,Array(Len(aHeader)+1))	
		   
		For nInd:=1 to Len(aHeader)
		
			cCampo := Alltrim(aHeader[nInd,2])
				
			If cCampo == "JAR_PERLET"	
				aCols[Len(aCols),nPosPerLet] := JAW->JAW_PERLET
			ElseIf cCampo == "JAR_DPERLE"	
				aCols[Len(aCols),nPosDesLet] := JAW->JAW_DPERLE
			ElseIf cCampo == "JAR_HABILI"	
				aCols[Len(aCols),nPosHabili] := JAW->JAW_HABILI
			ElseIf cCampo == "JAR_DHABIL"
				aCols[Len(aCols),nPosDHabil] := Posicione("JDK",1,xFilial("JDK") + JAW->JAW_HABILI,"JDK_DESC")
			ElseIf cCampo == "JAR_CARGA"	
				aCols[Len(aCols),nPosCarga]  := JAW->JAW_CARGA
			ElseIf cCampo == "JAR_CRIAVA"	
				aCols[Len(aCols),nPosCriAva] := cCriAva
			ElseIf cCampo == "JAR_EQVCON"	
				aCols[Len(aCols),nPosEqvCon] := cEqvCon
			ElseIf cCampo == "JAR_ECDESC"	
				aCols[Len(aCols),nPosECDESC] := cECDesc
			Else   	             
				aCols[Len(aCols),nInd] := JAR->(CriaVar(cCampo))
		
				If ExistBlock ("AC110PRE")
				   xValor := ExecBlock("AC110PRE",.F.,.F.,{cCampo,3,JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW_ITEM})
				   aCols[Len(aCols),nInd] := xValor
				Endif				      

			Endif		
		
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols),Len(aHeader)+1] := .F.
	
		DbSkip()
		
	Enddo                       
	
	oGetD:oBrowse:lDisablePaint := .f.
	oGetD:oBrowse:Refresh(.T.)

Endif                                                  
Return(.T.)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110PREDIS   ³ Autor ³ Priscila A. Prado   ³ Data ³ 27/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Preenche acols com dados do JAY                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110PREDIS()  		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function A110PREDIS(cPerlet, cHabili)    
Local aAreaAnt  := Getarea()     				// Salva ambiente
Local cKeyJAY := ""
Local nInd    := 0
Local nPosPer   := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_PERLET" } )
Local nPosDis   := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CODDIS" } )
Local nPosDDis  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_DDISCI" } )
Local nPosCarga := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CARGA" } )
Local nPosMemo1 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CONTEU" } )
Local nPosMemo2 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_BIBLIO" } )
Local nPosTipo  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_TIPO" } )
Local nPosTNot  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_TIPNOT" } )
Local nPosHabili:= aScan( aHeader, { |x| Alltrim(x[2])=="JAS_HABILI" } )

cKeyJAY := xFilial("JAY")+JAH->JAH_CURSO+JAH->JAH_VERSAO+cPerlet+cHabili

DbSelectArea("JAY")		// Curso X Grade Curricular
dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao + Periodo Letivo

If MsSeek(cKeyJAY)
			
	While JAY->(JAY_FILIAL + JAY_CURSO + JAY_VERSAO + JAY_PERLET + JAY_HABILI) == cKeyJAY
	    
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 to Len(aHeader)
			
			cCampo := Alltrim(aHeader[nInd,2])
			
			If cCampo == "JAS_PERLET"
			    aCols[Len(aCols),nPosPer] := JAY->JAY_PERLET
			ElseIf cCampo == "JAS_CODDIS"
				aCols[Len(aCols),nPosDis] := JAY->JAY_CODDIS
			ElseIf cCampo == "JAS_HABILI"
				aCols[Len(aCols),nPosHabili] := JAY->JAY_HABILI
			ElseIf cCampo == "JAS_DDISCI"
				aCols[Len(aCols),nPosDDis] := A110DescDis(JAY->JAY_CODDIS)
			ElseIf cCampo == "JAS_CARGA"
				aCols[Len(aCols),nPosCarga]  := JAY->JAY_CARGA
			ElseIf cCampo == "JAS_CONTEU"
				aCols[Len(aCols),nPosMemo1]  := MSMM(JAY->JAY_MEMO1,,,,3)
			ElseIf cCampo == "JAS_BIBLIO"
				aCols[Len(aCols),nPosMemo2]  := MSMM(JAY->JAY_MEMO2,,,,3)
			ElseIf cCampo == "JAS_TIPO"
				aCols[Len(aCols),nPosTipo]  := JAY->JAY_TIPO
			ElseIf cCampo == "JAS_TIPNOT"
				aCols[Len(aCols),nPosTNot]  := Posicione("JAE",1,xFilial("JAE")+JAY->JAY_CODDIS,"JAE_NOTUNI")
			Else
				aCols[Len(aCols),nInd] := JAS->(CriaVar(cCampo))
			Endif
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols),Len(aHeader)+1] := .F.
		
		DbSkip()
	Enddo
Endif

RestArea(aAreaAnt)
                                           
Return(.T.)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110DescDis³ Autor ³ Priscila Arruda Prado³ Data ³ 27/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a descricao da disciplina (JAS_CODDIS)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110DescDis()    					    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110DescDis(cCodigo)
Local aAreaAnt  := GetArea()        
Local cDesc     := ""

dbSelectArea("JAE")
dbSetOrder(1)     

If Dbseek(xFilial( "JAE" )+ cCodigo)
   	cDesc := JAE->JAE_DESC
Endif

RestArea(aAreaAnt)                         

Return(cDesc)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A110QtdVag ³ Autor ³ Gustavo Henrique    ³ Data ³ 27/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera automaticamente a quantidade de vagas livres para o    ³±±
±±³          ³ curso e periodo letivo.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110QtdVag()     					    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110QtdVag()
                                                                               
Local nQtdMat
Local nQtdRes
Local nQtdVag                                  
Local nVagTur                                
Local lRet		:= .T.
          
if lOutCur .and. !Empty( GDFieldGet("JAR_OUTCUR") ) .and. M->JAR_QTDVAG > 0
	lRet := .F.
	Aviso( "Curso compartilhado", "Períodos letivos que utilizam compartilhamendo têm o controle de vagas realizado no curso compartilhado.", {"Ok"} )
endif	

if lRet          
	nQtdMat := aCols[n,GDFieldPos("JAR_QTDMAT")]		// Qtd. Matriculas
	nQtdRes := aCols[n,GDFieldPos("JAR_QTDRES")]		// Qtd. Reservas
	nQtdVag := M->JAR_QTDVAG							// Qtd. de Vagas do curso e periodo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soh permite quantidade de vagas superior ou igual ao total de matriculas e reservas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQtdVag < nQtdMat + nQtdRes
		Help( "", 1, "ACAA110_14" )
		lRet := .F.
	Else
		aCols[n,GDFieldPos("JAR_QTDLIV")] := nQtdVag - (nQtdMat + nQtdRes)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o valor informado eh inferior ao total de turmas jah alocadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lRet
	                   
		nVagTur := 0
	
		JBO->( dbSetOrder( 1 ) )
		JBO->( dbSeek( xFilial( "JBO" ) + M->JAH_CODIGO + aCols[n,GDFieldPos("JAR_PERLET")] + aCols[n,GDFieldPos("JAR_HABILI")] ) )
		
		do while JBO->( ! EoF() .And. JBO_FILIAL + JBO_CODCUR + JBO_PERLET + JBO_HABILI == xFilial("JBO") + M->JAH_CODIGO + aCols[n,GDFieldPos("JAR_PERLET")] + aCols[n,GDFieldPos("JAR_HABILI")] )
			nVagTur += JBO->JBO_LUGAR
			JBO->( dbSkip() )	
		enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se Campo QtdVagas e igual a zero 								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If nQtdVag==0
		   	Aviso( STR0024, STR0053, { "Ok" } ) 
		   lRet := .F.
		EndIf
		
		if nVagTur > nQtdVag 
			// Problema ### Quantidade de vagas informada no período letivo é menor que o total de vagas das turmas existentes.
			Aviso( STR0024, STR0030, { "Ok" } ) 
			lRet := .F.
		endif
	
	endif
endif

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AcVerAva() ³ Autor ³ Gustavo Henrique    ³ Data ³ 27/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe alguma regra especifica para tratar as   ³±±
±±³          ³ avaliacoes informadas.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AcVerAva()       					    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³02/10/06³104351³Verifica se o campo JBQ_CODAVA esta dupli³±±
±±³              ³        ³      ³cado no aCols, se esta vazio e/ou esta   ³±±
±±³              ³        ³      ³deletado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcVerAva()
Local lRet 			:= .T.
Local nCont			:= 0 
Local nAux			:= 0 
Local nPosCodAva	:= aScan( aHeader, { |x| Alltrim(x[2])=="JBQ_CODAVA" } )
Local lMsg			:= .T.     


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza verificação de chave duplicada e codigo de avaliação vazio no Acols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nCont := 1 To Len(aCols)-1
    if !GdNoEmpty( { "JBQ_CODAVA" }, nCont ) .OR. !GdNoEmpty( { "JBQ_CODAVA" }, len(aCols) )
    	lRet := .F. 
		lMsg := .F.
    	exit   	
    endif
	If !GDDeleted(nCont)							
		For nAux := nCont + 1 To Len(aCols)				  
			If aCols[nCont][nPosCodAva] == aCols[nAux][nPosCodAva] 	
				If aCols[nAux,Len( aHeader ) + 1] == .F. 
	               	lRet := .F.		 
                Endif
			Endif					 								
			lRet := Iif(ExistBlock("Aca110Av",.F.,.F.), U_Aca110Av(), lRet)
		next	
	Endif
		
Next nCont

if !lRet .AND. lMsg
	Aviso(STR0094,STR0146 +Chr(13)+Chr(10)+ STR0147 , {STR0090}) // Atenção ## Verifique o campo Avalição. Existe chave duplicada 	
endif	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac110TUDOK³ Autor ³ Deny B. de Mendonca   ³ Data ³ 11.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³Valida o Cadastramento das Datas das Avalidacaoes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac110TudOK()					                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac110TudOk()

Local aAreaAnt  := GetArea()
Local cDataFim  := Ctod("  /  /  ")
Local lRet      := .T.
Local nA        := 0
Local nPosData1 := Ascan(aHeader, { |x| Alltrim(x[2]) == "JBQ_DATA" } )
Local nPosData2 := Ascan(aHeader, { |x| Alltrim(x[2]) == "JBQ_DATA2" } )
Local nPosTipo	:= Ascan(aHeader, { |x| Alltrim(x[2]) == "JBQ_TIPO" } ) 
Local nPosAva	:= Ascan(aHeader, { |x| Alltrim(x[2]) == "JBQ_CODAVA" } )
 
If Len(aCols) >= 1
	For nA := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifca se existem apontamentos de Notas - Cabeçalho gerado   ³
		//³para o Curso / Avaliação em questão, não permitindo a deleçaõ.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if GDDeleted(nA)
			JBR->( dbsetorder(2) )
			if JBR->( dbseek( xfilial("JBR")+m->jar_codcur+m->jar_perlet+m->jar_habili+aCols[nA,nPosAva] ) )
				Aviso(STR0129,STR0140,{"OK"})							
				lRet := .f.
				exit
			endif
			if lRet .and. m->jar_apfalt == "4" //Apontamento por Avaliação
				lRet := Ac110VeFlt(aCols[nA,nPosAva]) 
				if !lRet
					Aviso(STR0129,STR0141,{"OK"})								
					exit
				endif
			endif
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a validação para a co-obrigatoriedade das datas. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (Empty(aCols[nA,nPosData1]) .AND. !Empty(aCols[nA,nPosData2])) .OR. (Empty(aCols[nA,nPosData2]) .AND. !Empty(aCols[nA,nPosData1]))
		    MsgAlert(STR0142)
		    lRet := .F.
		    Exit
		EndIf
		If aCols[nA,Len(aHeader)+1] .or. aCols[nA,nPosTipo] == "4"
			Loop
		EndIf
		If aCols[nA,nPosData1] <= cDataFim .And. !Empty(cDataFim)
			//Help(" ",1,"ACAA110_15") // Periodos Invalidos Verifique as Datas.
			//lRet := .F.
			lRet := Aviso(STR0035, STR0071+Alltrim(GDFieldGet("JBQ_DESC",nA))+STR0072+Alltrim(GDFieldGet("JBQ_DESC",nA-1))+".", {STR0073, STR0074}) == 1   //"As datas da avaliação "###" conflitam com as datas da avaliação "###.###"Confirmar"###"Voltar"
		EndIf
		                                                                                                                           
		cDataFim := aCols[nA,nPosData2] 					
		
	Next nA
EndIf       

If lRet
	ConfirmSx8() 
EndIf

RestArea(aAreaAnt)

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac110Data ³ Autor ³ Marcos Cesar         ³ Data ³ 11/06/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a data informada faz parte do Calendario Acade- ³±±
±±³          ³ mico.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac110Data()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac110Data(cCalend, dData)

Local aArea       	:= GetArea()
Local lRet        	:= .T.
Local nPosCalAcad                                    
Local lCalaca        := GetNewPar("MV_ACCALAC",.F.)   

 
If Empty(cCalend) .and. !lCalaca 
	nPosCalAcad 	:= Ascan(aHeader, { |x| x[2] == "JAR_CALACA" })

ElseIf lCalaca 
   cCalend := " "
Else
   cCalend := Subs(cCalend, 201)
Endif

Default cCalend		:= aCols[n,nPosCalAcad]
Default dData       := &(ReadVar())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBV (Calendario Academico).           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBV")
dbSetOrder(1)
dbSeek(xFilial() + cCalend)

While 	JBV->JBV_FILIAL == xFilial() .And.;
		JBV->JBV_COD    == cCalend   .And. !Eof()
	If dData >= JBV->JBV_DTINI .And. dData <= JBV->JBV_DTFIM
		If lTipoAt
			If  !Empty(JBV->( FieldPos("JBV_TIPOAT") ))
			
				If JBV->JBV_TIPOAT == "1"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Essa data esta cadastrada no Calendario Academico como um dia ³
					//³ que nao tera aula.                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA110_17")
			
					lRet := .F.
			
					Exit			
				Endif
			
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Essa data esta cadastrada no Calendario Academico como um dia ³
				//³ que nao tera aula.                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA110_17")
		
				lRet := .F.
		
				Exit
			Endif
		EndIf
	EndIf

	dbSelectArea("JBV")
	dbSkip()
EndDo

//Validacao para controle de Diferimento de NF-e
If lRet .and. JAH->( FieldPos("JAH_DIFER") ) > 0 .and. ReadVar() == "M->JAR_DATA1"
	lRet := Ac110VlDif("JAR_DATA1")
Endif

RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac110VerCal ³ Autor ³ Marcos Cesar       ³ Data ³ 12/06/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe alguma data que faca parte do Calendario ³±±
±±³          ³ Academico.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac110VerCal()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac110VerCal( nLinha )
Local aArea			:= GetArea()
Local nLin			:= if( nLinha <> nil, nLinha, n )
Local cCalendario	:= if( nLinha <> nil, GDFieldGet( "JAR_CALACA", nLin ), &(ReadVar()) )
Local lRet			:= .T.
Local cHabili		:= GDFieldGet( "JAR_HABILI", nLin )
Local cPerLet		:= GDFieldGet( "JAR_PERLET", nLin )
Local dData1		:= GDFieldGet( "JAR_DATA1" , nLin )
Local dData2		:= GDFieldGet( "JAR_DATA2" , nLin )
Local lCalac        := GetNewPar("MV_ACCALAC",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBV (Calendario Academico).           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBQ->( dbSetOrder(1) )
JBV->( dbSetOrder(1) )
JBV->( dbSeek( xFilial("JBV") + cCalendario ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua validação conforme informações cadastradas no parametro   ³
//³Se T não valida, caso contrário efetua a validação do calendário.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lCalac .and. !Empty(dData1)
	if Val( JBV->JBV_ANOLET ) <> Year( dData1 )
		Help(" ",1,"ACAA110_29") //"O calendário acadêmico deve ser do mesmo ano cadastrado para o período letivo"
		lRet := .F.
	endif
	
	While lRet .and. JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+cCalendario
		If (( dData1 >=  JBV->JBV_DTINI .and. dData1 <= JBV->JBV_DTFIM ) .or. ( dData2 >=  JBV->JBV_DTINI .and. dData2 <= JBV->JBV_DTFIM ))
			If lTipoAt
				IF !Empty(JBV->( FieldPos("JBV_TIPOAT") ))
					IF JBV->JBV_TIPOAT == '1'//dias nao letivos
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ A data inicial e/ou final do Periodo Letivo esta cadastrada no³
						//³ Calendario Academico como um dia que nao tera aula.           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA110_18")
						lRet := .F.
						Exit
					Endif
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ A data inicial e/ou final do Periodo Letivo esta cadastrada no³
					//³ Calendario Academico como um dia que nao tera aula.           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA110_18")
					lRet := .F.
					Exit
				Endif
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JBQ (Curso Vigente x Avaliacoes).     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBQ->( dbSeek( xFilial("JBQ") + M->JAH_CODIGO + cPerLet + cHabili ) )
		While lRet .and. JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+M->JAH_CODIGO+cPerLet+cHabili
			If (( JBQ->JBQ_DATA >= JBV->JBV_DTINI .and. JBQ->JBQ_DATA <= JBV->JBV_DTFIM ) .or. ( JBQ->JBQ_DATA2 >= JBV->JBV_DTINI .and. JBQ->JBQ_DATA2 <= JBV->JBV_DTFIM )) .and. ( Iif( lTipoAt, JBV->JBV_TIPOAT == '1', .T. ) ) // Caso nao exista o campo JBV_TIPOAT a condicao .And. sera ignorada
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ A data inicial ou final de alguma avaliacao referente ao Período Letivo(04) esta  ³
				//³ cadastrada no Calendario Academico como um dia que nao tera aula.                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF !MsgNoYes(STR0070+cPerLet+STR0096,STR0035)  //"ATEN€O"
					lRet := .F.
				Else
					lRet := .T.
				Endif
				
				Exit
			EndIf
			
			JBQ->( dbSkip() )
		End
		
		JBV->( dbSkip() )
	EndDo
	
endif

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110VldData³ Autor ³ Marco Aurelio       ³ Data ³ 07/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada das datas referentes ao periodo de Pos-Gra  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110VldData()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110VldData()
Local lRet      := .T.	// Conteudo de retorno
Local nPosData1 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_DATA1" } )
Local nPosData2 := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_DATA2" } )


If ( ( "DATA1" $ ReadVar() )  .and. ( !Empty(aCols[n,nPosData2]) ) .and. ( &(ReadVar()) > aCols[n,nPosData2] ) ) .or.;
	( ( "DATA2" $ ReadVar() )  .and. ( &(ReadVar()) < aCols[n,nPosData1] ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A data final nao pode ser menor que a data inicial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA110_20")
	
	lRet := .f.
	
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110FreqMin³ Autor ³ Gustavo Henrique    ³ Data ³ 20/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada da frequencia minima quando informado       ³±±
±±³          ³Tipo das Faltas (JAR_FALTAS="2")                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110FreqMin()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110FreqMin()

Local lRet

lRet := (GDFieldGet( "JAR_FALTAS" ) == "2")

Return( lRet )





/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110VerData³ Autor ³ Marco Aurelio       ³ Data ³ 26/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida periodo informado para coordenadores                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110VerData()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110VerData()
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Controle de laço For/Next
Local nPosData1 := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_DATA1" } )
Local nPosData2 := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_DATA2" } )
Local nPosTipo  := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_TIPO" } )

If ( ( "DATA1" $ ReadVar() )  .and. ( !Empty(aCols[n,nPosData2]) ) .and. ( &(ReadVar()) > aCols[n,nPosData2] ) ) .or.;
   ( ( "DATA2" $ ReadVar() )  .and. ( &(ReadVar()) < aCols[n,nPosData1] ) ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A data final nao pode ser menor que a data inicial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA110_20") 
 	
 	lRet := .f.

EndIf
        
If lRet .and. aCols[n,nPosTipo] == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso coordenador estiver sendo incluido como "Titular", verifica se na GetDados ja existe ³
	//³outro coordenador com esta caracteristica e valida se nao houve sobreposicao de datas     ³
	//³no periodo informado para estes. 														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	For nInd:=1 To Len(aCols)  
	
		If (nInd # n) .and. !GdDeleted(nInd) .and. (aCols[nInd,nPosTipo] == "1")

			If	( ( &(ReadVar()) >= aCols[nInd,nPosData1] ) .and. ( &(ReadVar()) <= aCols[nInd,nPosData2] ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Esta data esta contida no periodo de outro coordenador titular ja cadastrado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA110_26") 
			 	
			 	lRet := .f.
			 
			 EndIf	
					
		EndIf
	
	Next

EndIf

Return(lRet)
 



/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110VerTipo³ Autor ³ Marco Aurelio       ³ Data ³ 26/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o tipo do coordenador em relacao ao periodo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110VerTipo()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110VerTipo()
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Controle de laço For/Next
Local nPosTipo  := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_TIPO" } )
Local nPosData1 := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_DATA1" } )
Local nPosData2 := aScan( aHeader, { |x| Alltrim(x[2])=="JAJ_DATA2" } )
Local dDt1      := aCols[n,nPosData1]
Local dDt2      := aCols[n,nPosData2]
        
If  &(ReadVar()) == "1"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso coordenador estiver sendo incluido como "Titular", verifica se na GetDados ja existe ³
	//³outro coordenador com esta caracteristica e valida se nao houve sobreposicao de datas     ³
	//³no periodo informado para estes. 														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	For nInd:=1 To Len(aCols)  
	
		If (nInd # n) .and. !GdDeleted(nInd) .and. (aCols[nInd,nPosTipo] == "1")
       
			If	(!Empty(dDt1) .and. (dDt1 >= aCols[nInd,nPosData1]) .and. (dDt1 <= aCols[nInd,nPosData2])) .or.;
				(!Empty(dDt2) .and. (dDt2 >= aCols[nInd,nPosData1]) .and. (dDt2 <= aCols[nInd,nPosData2]))

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Data conflitante com periodo de outro coordenador titular ja cadastrado. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA110_26") 
			 	
			 	lRet := .f.
			 
			 EndIf	
					
		EndIf
	
	Next

EndIf

Return(lRet)




/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110VerMed ³ Autor ³ Marco Aurelio       ³ Data ³ 26/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a media informada em relacao ao parametro MV_ACMXNOT³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110VerTipo()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110 - Chamada a partir do VALID do campo JAJ_MEDAPR   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110VerMed()
Local lRet := .T.	// Conteudo de retorno

If &(ReadVar()) > GetMV("MV_ACMXNOT") 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valor da media nao pode ser maior que o estabelecido no parametro MV_ACMXNOT. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA110_27") 

	lRet := .f.
	
EndIf
    
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca110Dia ³ Autor ³ Marcos Cesar         ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Nao permite alterar os dias de aula caso ja tenha grade de ³±±
±±³          ³ aulas cadastrada.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca110Dia()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110Dia()
Local lRet		:= .T.
Local cQuery
Local cArqTrb	:= CriaTrab(,.F.)

if &( ReadVar() ) == "2"
	cQuery := "select count(*) QUANT "
	cQuery += "  from "+RetSQLName("JBL")+" JBL "
	cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
	cQuery += "   and JBL_CODCUR = '"+M->JAH_CODIGO+"' "
	cQuery += "   and JBL_PERLET = '"+GDFieldGet("JAR_PERLET")+"' "
	cQuery += "   and JBL_HABILI = '"+GDFieldGet("JAR_HABILI")+"' "
	cQuery += "   and JBL_DIASEM = '"+Subs(ReadVar(),12,1)+"' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	
	lRet := (cArqTrb)->QUANT == 0 .or. Aviso( STR0035, STR0036, {STR0037, STR0038}, 2 ) == 1	//"Atenção"###"Existem aulas cadastradas para este dia nas grades de aulas. Esta alteração causará a eliminação destas aulas."###"Confirmar"###"Cancelar"

	(cArqTrb)->( dbCloseArea() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Depois de um dbCloseArea ative outra area qualquer³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JA2")	
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca110Ano ³ Autor ³ Marcos Cesar         ³ Data ³ 09/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Nao permite alterar o Periodo Letivo caso ja tenha aluno   ³±±
±±³          ³ matriculado.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca110Ano()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110Ano()

Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local nPosPerLet  := Ascan(aHeader, { |x| x[2] == "JAR_PERLET" })
Local nPosHabili  := Ascan(aHeader, { |x| x[2] == "JAR_HABILI" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JC7 (Itens da Alocacao do Aluno).                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC7")
dbSetOrder(2)
dbSeek(xFilial() + M->JAH_CODIGO + aCols[n,nPosPerLet] + aCols[n,nPosHabili])

If Found()
	MsgAlert(OemToAnsi(STR0023))  // "O Per¡odo do Ano n†o pode ser alterado, pois j  existe aluno matriculado."

	lRet := .F.
EndIf

RestArea(aAreaAnt)

Return lRet




/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110CriAva  | Autor ³ Marco Aurelio          ³ Data ³ 09/09/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³CAtualiza dados referentes a Equivalencia de conceito conforme  ³±±
±±³          ³conteudo do campo JAR_CRIAVA.                            		  ³±±
±±³          ³Chamada no X3_VALID do campo JAR_CRIAVA                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110CriAva()  				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110CriAva()   
Local lRet := .t. // Conteudo de retorno

If  &(ReadVar()) == "1" // Criterio de avaliacao igual a Nota

	aCols[n,GdFieldPos("JAR_EQVCON",aHeader)] := Space(6)
	aCols[n,GdFieldPos("JAR_ECDESC",aHeader)] := Space(40)
	
EndIf

Return(lRet)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110EqvCon  | Autor ³ Marco Aurelio          ³ Data ³ 09/09/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controla a edicao do campo JAR_EQVCON conforme conteudo 		  ³±±
±±³          ³campo JAR_CRIAVA.                                       		  ³±±
±±³          ³Chamada a partir do X3_WHEN do campo JAR_EQVCON                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110EqvCon()  				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110EqvCon()   
Local lRet := .t. // Conteudo de retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente permite a edicao do campo se Criterio de Avaliacao for por Conceito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aCols[n,GDFieldPos("JAR_CRIAVA")] # "2" 
	lRet := .f.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GDFieldGet³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve o conteudo de um campo na GetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpX1 := GDFieldGet( ExpC1, [ ExpL1 ] )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Campo / ExpL1 -> Linha do aCols                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX1 -> Conteudo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GDFieldGet( cCampo, nLine , aTmpHeader, aTmpCols)

LOCAL nPos		:= 0
LOCAL xConteudo	:= Nil

Default aTmpHeader := aHeader
Default aTmpCols := aCols
Default nLine := n

nPos	:= AScan( aTmpHeader, { |x| AllTrim( x[2] ) == AllTrim(cCampo) } )

If !Empty( nPos )
	xConteudo := aTmpCols[ nLine, nPos ]
EndIf

Return( xConteudo )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca110Exame ³ Autor ³ Marcos Cesar       ³ Data ³ 19/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Verifica se deve zerar o conteudo ou nao permitir a edicao ³±±
±±³          ³ do campo JAR_MEDEXA.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca110Exame()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110Exame()

Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nPosExame  := Ascan(aHeader, { |x| x[2] == "JAR_EXAME " })
Local nPosMedExa := Ascan(aHeader, { |x| x[2] == "JAR_MEDEXA" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JC7 (Itens da Alocacao do Aluno).                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ReadVar() == "M->JAR_EXAME" .And. &(ReadVar()) == "2"
	aCols[n,nPosMedExa] := 0

ElseIf ReadVar() == "M->JAR_MEDEXA" .And. aCols[n,nPosExame] == "2"
	lRet := .F.
EndIf

RestArea(aAreaAnt)

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca110ESCDIA ³ Autor ³ Priscila A. Prado  ³ Data ³ 26/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Verifica se deve zerar o conteudo ou nao permitir a edicao ³±±
±±³          ³ do campo JAS_QAULAS.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca110Escdia()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110Escdia()

Local aAreaAnt   := GetArea()
Local lRet       := .F.
Local nPosEscdia := Ascan(aHeader, { |x| x[2] == "JAS_ESCDIA" })
Local nPosQaulas := Ascan(aHeader, { |x| x[2] == "JAS_QAULAS" })


If  aCols[N,nPosEscdia] == "2"
	aCols[N,nPosQaulas] := 0
Else
	lRet := .T.
EndIf

RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A110AvaDel³ Autor ³ Marco Aurelio        ³ Data ³ 14/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se nao existe nenhuma Atividade vicnculada para   ³±±
±±³          ³permitir a exclusao.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A110AvaDel()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110AvaDel(lValid)
Local lRet    := .t.  // Conteudo de retorno
Local lAltera := JBQ->(MsSeek(xFilial("JBQ")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI+StrZero(n,2)))
Local cCodAva := JBQ->JBQ_CODAVA
Local cAtivid := GDFieldGet("JBQ_ATIVID")

DEFAULT lValid := .f.

If lExecHelp .and. lAltera

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona arquivo de Periodo Letivo X Disciplinas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS") // Periodo Letivo X Disciplinas
	dbSetOrder(1)		// Curso + Periodo Letivo
		
	If MsSeek(xFilial("JAS")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI)
		
		While JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == xFilial("JAS")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI
		
			If JAS->JAS_TIPNOT == "3"	// Nota por Atividades
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona arquivo de turmas para validar todas as turmas do Curso Vigente. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JBO") // Itens de Curso X Sala
				dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Local + Predio + Andar + Sala
					
				If MsSeek(xFilial("JBO")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI)
				
					While JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI
		
						dbSelectArea("JD9") // Atividades por Avaliacao
						dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Disciplina + Avaliacao	
		
						If MsSeek(xFilial("JD9")+M->JAR_CODCUR+M->JAR_PERLET+M->JAR_HABILI+JBO->JBO_TURMA+JAS->JAS_CODDIS+cCodAva)
						
							Aviso( STR0024,STR0025+If(!lValid,STR0026,STR0027), {"Ok"} ) // "Problema"###"Existe atividades cadastradas para esta avaliacao. "###"Exclusao nao pode ser efetuada."###"Alteracao nao pode ser efetuada."
							
							lRet := .f.
							
							Exit
							
						EndIf
						
		            	JBO->(dbSkip())
					
					EndDo
					
				EndIf
		
			EndIf
			
			If !lRet 
				Exit
			EndIf	
			        
	       	JAS->(dbSkip())
	       	
		EndDo
		
	EndIf

	if lRet
                  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe alguma avaliação com nota apontada no momento de ³
		//³ alterar a avaliação para considerar atividades.                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBQ->( dbSetOrder( 1 ) )
		JBQ->( dbSeek( xFilial("JBQ") + M->( JAR_CODCUR + JAR_PERLET + JAR_HABILI ) + StrZero( n, 2 ) ) )
	
		If cAtivid # JBQ->JBQ_ATIVID .And. cAtivid == "1"	// 1=Sim;2=Nao
	
			cQuery := "select count(*) QUANT "
			cQuery += "  from "+RetSQLName("JBR")+" JBR "
			cQuery += " where JBR_FILIAL = '"+ xFilial("JBR") + "' "
			cQuery += "   and JBR_CODCUR = '"+ M->JAR_CODCUR + "' "
			cQuery += "   and JBR_PERLET = '"+ M->JAR_PERLET + "' "
			cQuery += "   and JBR_HABILI = '"+ M->JAR_HABILI + "' "
			cQuery += "   and JBR_CODAVA = '"+ JBQ->JBQ_CODAVA + "' "
			cQuery += "   and D_E_L_E_T_ <> '*' "
			
			cQuery := ChangeQuery( cQuery )
				
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
			TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
				
			lRet := ( (cArqTrb)->QUANT = 0 )
	
			if ! lRet
				// Problema ### Já existem notas apontadas para esta avaliação, por isso não poderão ser definidas atividades.
				Aviso( STR0024, STR0040, { "Ok" } )
			endif                                  
			
			(cArqTrb)->( dbCloseArea() )
	    
		EndIf
	
	endif

	If !lValid
		lExecHelp := .f.
	EndIf	

Else
	lExecHelp := .t.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Ac110VldGr³ Autor ³ Ivan Morelatto Tore  ³ Data ³ 10/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe grade curricular no curso padrao        ³±±
±±³          ³informado.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC110VldGrd() 						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110 - X3_VALID: JAH_CURSO 							 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110VldGrd(cCurPad)

Local lRet := .T.
Default cCurPad := ""

JAF->( dbSetOrder(6) )
If Empty(cCurPad)
	JAF->( dbSeek( xFilial("JAF") + "1" + M->JAH_CURSO ) )
Else
	JAF->( dbSeek( xFilial("JAF") + "1" + cCurPad ) )
EndIf  

JAY->( dbSetOrder(1) )
If ! JAY->( dbSeek( xFilial("JAY") + JAF->(JAF_COD + JAF_VERSAO) ) )
	lRet := .F.
Endif

If !lRet
	// Problema ### "Curso Padrão informado não possui grade curricular."
	Aviso( STR0024, STR0031, { "Ok" } ) 
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA110SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110SXB
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aRotina := {{ "", "AxPesqui" , 0, 1 },;           // "Pesquisar"
	            { "", "", 0, 2 },;  // "Visualizar"
				{ "", "", 0, 3 },;  // "Incluir"
				{ "", "", 0, 4 },;  // "Alterar"
				{ "", "", 0, 5 },;  // "Excluir"
				{ "", "", 0, 6 } }  // "Legenda"

Private aTelas    := {}

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

ACA110Man("JAH", JAH->(Recno()), 2)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A110FilJBV º Autor ³ Gustavo Henrique   º Data ³  30/02/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna uma expressao de filtro para a consulta JBV,       º±±
±±º          ³ utilizada na consulta F3 do campo calendario academico     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Filtro tipo 07 da consulta JBV                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110FilJBV()

Return( xFilial("JBV") + GDFieldGet("JAR_ANOLET") + GDFieldGet("JAR_PERIOD")  )

Static Function A110CalcAMG()
                         
local cArqTrb := CriaTrab(,.F.)
local aArea   := GetArea()
local cQuery  := ""
local nCont   := 0
local cIn     := ""

If !ExistBlock("AC290MED")
	Return
Endif

for nCont := 1 to len( aRecalcAMG )
	cIn += "'"+Alltrim( aRecalcAMG[nCont] )+"'"
	if nCont <> len( aRecalcAMG )
		cIn += ", "
	endif
next nCont

cQuery := "select distinct JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_TURMA"
cQuery += "  from "
cQuery += RetSQLName( "JC7" ) + " JC7, "
cQuery += RetSQLName( "JBE" ) + " JBE "
cQuery += " where JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "   and JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "   and JBE_CODCUR = '" + M->JAR_CODCUR + "' "
cQuery += "   and JBE_PERLET = '" + M->JAR_PERLET + "' "
cQuery += "   and JC7_CODCUR = '" + M->JAR_CODCUR + "' "
cQuery += "   and JC7_PERLET = '" + M->JAR_PERLET + "' "
cQuery += "   and JC7_NUMRA  = JBE_NUMRA "
cQuery += "   and JC7_CODCUR = JBE_CODCUR "
cQuery += "   and JC7_PERLET = JBE_PERLET "
cQuery += "   and JC7_TURMA  = JBE_TURMA "
cQuery += "   and JC7_DISCIP in ( " + cIn + " )"
cQuery += "   and JBE_ATIVO = '1' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
	
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
        
(cArqTrb)->( dbGoTop() )
count to nCont
(cArqTrb)->( dbGoTop() )
                               
ProcRegua( nCont )
do while (cArqTrb)->( ! EoF() )
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alteracoes na media utilizado para calculo da AMG. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	U_AC290Med( (cArqTrb)->JC7_NUMRA, (cArqTrb)->JC7_CODCUR, (cArqTrb)->JC7_PERLET, (cArqTrb)->JC7_TURMA, .T., "1" )
	(cArqTrb)->( dbSkip() )
enddo

(cArqTrb)->( dbCloseArea() )

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC110VCalº Autor ³ WILKER VALLADARES  º Data ³  05/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Faz verificacao para nao permitir o codigo de calendarios  º±±
±±º          ³ academicos diferente do ano / periodo                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cadastro de Cursos Vigentes (ACAA110).                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION AC110VCal()
Local lRet  	:= .F.
Local aArea 	:= GetArea()
Local lCalaca   := GetNewPar("MV_ACCALAC",.F.)

dbselectarea("JBV")
dbsetorder(1)          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua verificação pelo novo parâmetro liberando a validação ³
//³existente no Calendário Cadêmico do Curso Vigente            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lCalaca
	if ! dbseek( xfilial("JBV")+M->JAR_CALACA )
		MsgAlert(STR0049)
		lRet := .F.
	else // continua a verificação...
		if JBV->JBV_ANOLET <> GDFieldGet("JAR_ANOLET") .OR. JBV->JBV_PERLET <> GDFieldGet("JAR_PERIOD")
			MsgAlert(STR0050)
			lRet := .F.
		else
			lRet := .T.
		endif
	endif
Endif

RestArea(aArea)
Return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³WILKER VALLADARES   º Data ³ 05/OUT/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza ajustes necessarios no dicionario de dados.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAESP                                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³02/10/06³104351³Agora o campo JBQ_CODAVA ficara em uso. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX()

local aTabFG  := {}
local nLen    := 0
local nInd    := 0
local aAux    := {}  
Local cReserv := ""
Local cUsado	:= ""
Local lCalac  := GetNewPar("MV_ACCALAC",.F.)
Local lRec 	  := .F.
Local lSix      := .F.                      //Verifica se houve atualizacao
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas
Local lDelInd   := .F.
Local aArqUpd	:= {}

SX3->( dbSetOrder(2) )
if lExistJI1
	if SX3->( dbSeek("JAS_FILIAL") )
		cReserv	:= SX3->X3_RESERV
		cUsado	:= SX3->X3_USADO
	endif
else
	if SX3->( dbSeek("JAS_CODDIS") )
		cReserv	:= SX3->X3_RESERV
		cUsado	:= SX3->X3_USADO
	endif
endif

if !lCalac // Se falso efetuada atualização do campo descrito
	
	if SX3->( dbSeek("JAR_PERLET") )
		cReserv := SX3->X3_RESERV
	endif
	
	if SX3->( dbSeek("JAR_CALACA") ) .and. Alltrim(SX3->X3_VALID) <> 'AC110VCal()' .and. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'AC110VCal()'
		SX3->X3_RESERV := cReserv
		SX3->( msUnlock() )
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se chamada de verificação da função do calendario academico deve ser efetuada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Se o parametro retornar T a validação não é efetuada
if lCalac
	
	if SX3->( dbSeek("JAR_DPERLE") )
		cReserv	:= SX3->X3_RESERV
		cUsado	:= SX3->X3_USADO
	endif
	
	if SX3->( dbSeek("JAR_CALACA") ) .and. Alltrim(SX3->X3_RESERV) <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV := cReserv
		SX3->X3_VALID  := ''
		SX3->X3_USADO  := cUsado
		SX3->( msUnlock() )
	endif
	
endif
	

if SX3->( dbSeek("JAS_HABILI") ) .and. ( SX3->X3_USADO <> cUsado .or. SX3->X3_RESERV <> cReserv )
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsado
	SX3->X3_RESERV	:= cReserv
	SX3->X3_ORDEM	:= "04"
	SX3->(MsUnlock())
	
	if SX3->( DbSeek("JAS_PERLET") ) .and. ( SX3->X3_USADO <> cUsado .or. SX3->X3_RESERV <> cReserv )
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->X3_RESERV	:= cReserv
		SX3->(MsUnlock())
	endif
	
	aTabFG := {	{ "004", "EAD"         },;
				{ "005", "GRADE LIVRE" },;
				{ "006", "POOL"        } }
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desabilitando codigo do curso na tela de cadastro de coordenadores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX3->( dbSeek("JAJ_CODCUR") ) .and. Alltrim(SX3->X3_WHEN) == ''
		RecLock("SX3",.F.)
		SX3->X3_WHEN := '.F.'
		SX3->( msUnlock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³validacao da frequencia minima³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX3->( dbSeek("JAR_FRQMIN") ) .and. Alltrim(SX3->X3_WHEN) <> 'Entre(0,100)'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'Entre(0,110)'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAS_FRQMIN") ) .and. Alltrim(SX3->X3_WHEN) <> 'Entre(0,100)'
		RecLock("SX3",.F.)
		SX3->X3_VALID	:= 'Entre(0,100)'
		SX3->X3_OBRIGAT	:= ' '
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAJ_ITEM") ) .and. Alltrim(SX3->X3_VISUAL) <> 'V'
		RecLock("SX3",.F.)
		SX3->X3_VISUAL := 'V'
		SX3->( msUnlock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³incluir verficacoes do antigo ajustasx3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX3->( dbSeek("JAH_STATUS") ) .and. Alltrim(SX3->X3_CBOX) <> '1=Em Aberto;2=Encerrado;3=Sem Grade'
		RecLock("SX3",.F.)
		SX3->X3_CBOX	:= '1=Em Aberto;2=Encerrado;3=Sem Grade'
		SX3->X3_CBOXSPA := '1=Pendiente;2=Finalizado;3=Sin Cuadricula'
		SX3->X3_CBOXENG := '1=Pending;2=Finished;3=No Grid'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAR_EXAME") ) .And. AllTrim(SX3->X3_CBOX) == "1=Sim;2=Nao"
		RecLock("SX3",.F.)
		SX3->X3_TITULO  := "Tipo Exame"
		SX3->X3_TITSPA  := "Tipo Exame"
		SX3->X3_TITENG  := "Tipo Exame"
		SX3->X3_DESCRIC := "Tipo de Exame"
		SX3->X3_DESCSPA := "Tipo de Exame"
		SX3->X3_DESCENG := "Tipo de Exame"
		SX3->X3_CBOX    := "1=Exame;2=Nenhum;3=Substitutiva"
		SX3->X3_CBOXSPA := "1=Exame;2=Nenhum;3=Substitutiva"
		SX3->X3_CBOXENG := "1=Exame;2=Nenhum;3=Substitutiva"
		SX3->( MsUnlock() )
	endif
	
	aAdd( aAux, { Posicione("SX3",2,"JBR_CODCUR","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JBR_CODCUR","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JBR_CODDIS","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JBR_DDISCI","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JAJ_CODCOO","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JAJ_COORDE","X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JAS_DATA1" ,"X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JAS_DATA2" ,"X3_USADO"), SX3->X3_RESERV } )
	aAdd( aAux, { Posicione("SX3",2,"JAJ_TIPO"  ,"X3_USADO"), SX3->X3_RESERV } )
	
	SX3->( dbSetOrder(2) )
	if SX3->( dbSeek( "JDS_CODCUR" ) .and. ( X3_USADO <> aAux[1,1] .or. X3_RESERV <> aAux[1,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[1,1]
		SX3->X3_RESERV	:= aAux[1,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_DCURSO" ) .and. ( X3_USADO <> aAux[2,1] .or. X3_RESERV <> aAux[2,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[2,1]
		SX3->X3_RESERV	:= aAux[2,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_CODDIS" ) .and. ( X3_USADO <> aAux[3,1] .or. X3_RESERV <> aAux[3,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[3,1]
		SX3->X3_RESERV	:= aAux[3,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_DDISCI" ) .and. ( X3_USADO <> aAux[4,1] .or. X3_RESERV <> aAux[4,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[4,1]
		SX3->X3_RESERV	:= aAux[4,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_CODCOO" ) .and. ( X3_USADO <> aAux[5,1] .or. X3_RESERV <> aAux[5,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[5,1]
		SX3->X3_RESERV	:= aAux[5,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_COORDE" ) .and. ( X3_USADO <> aAux[6,1] .or. X3_RESERV <> aAux[6,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[6,1]
		SX3->X3_RESERV	:= aAux[6,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_DATA1" ) .and. ( X3_USADO <> aAux[7,1] .or. X3_RESERV <> aAux[7,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[7,1]
		SX3->X3_RESERV	:= aAux[7,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_DATA2" ) .and. ( X3_USADO <> aAux[8,1] .or. X3_RESERV <> aAux[8,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[8,1]
		SX3->X3_RESERV	:= aAux[8,2]
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek( "JDS_TIPO" ) .and. ( X3_USADO <> aAux[9,1] .or. X3_RESERV <> aAux[9,2] ) )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= aAux[9,1]
		SX3->X3_RESERV	:= aAux[9,2]
		SX3->( msUnlock() )
	endif
	
	nLen := Len( aTabFG )
	
	For nInd := 1 To nLen
		SX5->( dbSetOrder( 1 ) )
		If ! SX5->( MsSeek( xFilial("SX5") + "FG" + aTabFG[nInd,1] ) )
			RecLock( "SX5", .T. )
			SX5->X5_TABELA := "FG"
			SX5->X5_CHAVE  := aTabFG[nInd,1]
			SX5->X5_DESCRI := aTabFG[nInd,2]
			SX5->( MsUnlock() )
		EndIf
	Next nInd
	
	SX3->( dbSeek("JAH_UNIDAD") )
	if Alltrim(SX3->X3_WHEN) <> "AC110VldCs()"
		RecLock("SX3",.F.)
		SX3->X3_WHEN := "AC110VldCs()"
		SX3->( MsUnlock() )
	endif
	
	SX3->( dbSeek("JAR_DTMAT1") )
	if SX3->X3_VALID <> 'AC110VlDtMt()'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'AC110VlDtMt()'
		SX3->( msUnlock() )
	endif
	
	SX3->( dbSeek("JAR_DTMAT2") )
	if SX3->X3_VALID <> 'AC110VlDtMt()'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'AC110VlDtMt()'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAH_DTIPO") ) .and. SX3->X3_RELACAO <> 'if(INCLUI,Tabela("FG",M->JAH_TIPO,.F.),Tabela("FG",JAH->JAH_TIPO,.F.))'
		Reclock("SX3",.F.)
		SX3->X3_RELACAO := 'if(INCLUI,Tabela("FG",M->JAH_TIPO,.F.),Tabela("FG",JAH->JAH_TIPO,.F.))'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAH_DGRUPO") ) .and. SX3->X3_RELACAO <> 'if(INCLUI,Tabela("FC",M->JAH_GRUPO,.F.),Tabela("FC",JAH->JAH_GRUPO,.F.))'
		Reclock("SX3",.F.)
		SX3->X3_RELACAO := 'if(INCLUI,Tabela("FC",M->JAH_GRUPO,.F.),Tabela("FC",JAH->JAH_GRUPO,.F.))'
		SX3->( msUnlock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alteração do campo para customização do cliente que solicitou³
	//³posibilidade de aumento de tamanho de campo.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX3->( dbSeek("JAH_PRCSEL") )
		cReserv := Alltrim(SX3->X3_RESERV)
	endif
	
	if SX3->( dbSeek("JAH_DCURSO") ) .and. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV	:= cReserv
		SX3->( msUnlock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³gatilho para preencher com zeros a esquerda o campo JAR_PERIOD³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX7->( !dbSeek("JAR_PERIOD001") ) .or. alltrim(SX7->X7_REGRA) <> 'STRZERO(Val(M->JAR_PERIOD),TamSX3("JAR_PERIOD")[1])'
		if SX7->( !dbSeek("JAR_PERIOD001") )
			lRec := .T.
		else
			lRec := .F.
		endif
		
		Reclock("SX7",lRec)
		SX7->X7_CAMPO	:=	"JAR_PERIOD"
		SX7->X7_SEQUENC	:=	"001"
		SX7->X7_CDOMIN	:=	"JAR_PERIOD"
		SX7->X7_TIPO	:=  "P"
		SX7->X7_REGRA   :=  'STRZERO(Val(M->JAR_PERIOD),TamSX3("JAR_PERIOD")[1])'
		SX7->X7_SEEK 	:=  "N"
		SX7->( msUnlock() )
		
		SX3->( dbSetOrder(2) )
		SX3->( dbSeek("JAR_PERIOD") )
		Reclock("SX3",.F.)
		SX3->X3_TRIGGER := "S"
		SX3->( msUnlock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O campo quantidade de vagas nao mais sera obrigatorio pois e validado na tela³
	//³e nao mais sera informado em cursos compartilhados                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->( DbSetOrder(2) )
	If SX3->( DbSeek("JAR_HABILI") )
		cUsado	:= SX3->X3_USADO
		cReserv := SX3->X3_RESERV
		
		If SX3->( dbSeek("JAR_QTDVAG") ) .And. ( AllTrim(SX3->X3_RESERV) <> cReserv .Or. AllTrim(SX3->X3_USADO) <> cUsado )
			RecLock("SX3",.F.)
			SX3->X3_USADO 	:= cUsado
			SX3->X3_RESERV 	:= cReserv
			SX3->( MsUnlock() )
		Endif
	EndIf
	
	if SX3->( DbSeek("JAH_DCURSO") ) .and. ( AllTrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESC"),"")' )
		Reclock("SX3",.F.)
		SX3->X3_RELACAO := 'If(!Inclui,Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESC"),"")'
		SX3->X3_INIBRW  := 'If(!Inclui,AC110DCur(),"")'
		SX3->( msUnlock() )
	endif
	
	if SX3->( DbSeek("JAS_CODDIS") )
		cUsado := SX3->X3_USADO
	endif
	
	if SX3->( DbSeek("JAS_PERLET") ) .And. SX3->X3_USADO <> cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	endif
	
	aEstrut	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3", "NICKNAME","SHOWPESQ"}
	
	aAdd(aSIX,{"JAS",;   										//Indice
				"4",;                 								//Ordem
				"JAS_FILIAL+JAS_CODDIS+JAS_PERLET+JAS_HABILI",;  	//Chave
				"Disciplina+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"Disciplina+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"Disciplina+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"S",; 												//Proprietario
				"",;  												//F3
				"",;  												//NickName
				"S"}) 												//ShowPesq
	
	aAdd(aSIX,{"JAS",;   										//Indice
				"5",;                 								//Ordem
				"JAS_FILIAL+JAS_CODDIS+JAS_CODCUR+JAS_PERLET+JAS_HABILI",;  //Chave
				"Disciplina+Curso+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"Disciplina+Curso+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"Disciplina+Curso+Per.Letivo+Habilitacao",;     				//Descicao Port.
				"S",; 												//Proprietario
				"",;  												//F3
				"",;  												//NickName
				"S"}) 												//ShowPesq
	
	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))
	
	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If !DbSeek(aSIX[i,1]+aSIX[i,2])
				RecLock("SIX",.T.)
				lDelInd := .F.
				If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
					if aScan(aArqUpd, aSIX[i,1]) == 0
						aAdd(aArqUpd,aSIX[i,1])
					endif
					
					lSix := .T.
					If !(aSIX[i,1]$cAlias)
						cAlias += aSIX[i,1]+"/"
					EndIf
					For j:=1 To Len(aSIX[i])
						If FieldPos(aEstrut[j])>0
							FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
						EndIf
					Next j
					MsUnLock()
					If lDelInd
						TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
					Endif
				EndIf
			Endif
		EndIf
	Next i
	
endif

// Inicio da alteracao - Icaro Queiroz - 01/Out/2006

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

/*************************************************************
Seleciona as informacoes de alguns campos para uso posterior
**************************************************************/

If SX3->( dbSeek("JAE_CODIGO") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek( "JBQ_CODAVA" ) )
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsadoKey
	SX3->X3_RESERV	:= cReservKey
	SX3->X3_RELACAO := ""
	SX3->X3_VALID	:= "NaoVazio(M->JBQ_CODAVA)"
	SX3->X3_WHEN	:= "Ac110CadAva()"
	SX3->(MsUnlock())
EndIf

if sx3->( dbseek( "JBQ_DATA2" ) )                                                                                       
	if alltrim(sx3->x3_valid) <> "A110Key2() .And. M->JBQ_DATA2 >= M->JAR_DATA1 .And. M->JBQ_DATA2 <= M->JAR_DATA2 .And. A110VlDtAv()" 
		RecLock("SX3",.F.)
		sx3->x3_valid := "A110Key2() .And. M->JBQ_DATA2 >= M->JAR_DATA1 .And. M->JBQ_DATA2 <= M->JAR_DATA2 .And. A110VlDtAv()"
		SX3->(MsUnlock())
	endif
endif

// Fim da alteracao

DbSelectArea("SX3")
SX3->( dbSetOrder(2) )
If SX3->( dbSeek( "JBQ_DTAPON" ) )
	If alltrim(X3_VALID) == 'Vazio() .or. M->JBQ_DTAPON >= dDataBase'
		Reclock("SX3",.F.)
			SX3->X3_VALID := 'Vazio() .or. M->JBQ_DTAPON >= dDataBase .and. AC110LIM()'  	
		SX3->(Msunlock())
	Endif	
Endif

//Ajuste no valid dos campos de controle de Diferimento de NF-e
If JAH->( FieldPos("JAH_DIFER") ) > 0
	If SX3->( dbSeek( "JAH_DIFER" ) ) .and. alltrim(X3_VALID) <> 'Pertence("12") .and. Iif(!Inclui,Ac110VlDif("JAH_DIFER"),.T.)'
		Reclock("SX3",.F.)
		SX3->X3_VALID := 'Pertence("12") .and. Iif(!Inclui,Ac110VlDif("JAH_DIFER"),.T.)'
		SX3->(Msunlock())
	Endif
	
	If SX3->( dbSeek( "JAH_PERDIF" ) ) .and. alltrim(X3_VALID) <> 'Iif(!Inclui,Ac110VlDif("JAH_PERDIF"),.T.)'
		Reclock("SX3",.F.)
		SX3->X3_VALID := 'Iif(!Inclui,Ac110VlDif("JAH_PERDIF"),.T.)'
		SX3->X3_WHEN  := 'M->JAH_DIFER == "1"'
		SX3->(Msunlock())
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ=ËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VerGrdºAutor  ³Juliano Saggiomo    º Data ³ 10/09/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍ=ÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ verifica se a grade esta ok no curso x periodo             º±±
±±º			 |                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC110VerGrd( cCodCur )
local aAreaJAR := GetArea("JAR")
local aAreaJAS := GetArea("JAS")
local lGrade := .T. 

if GetNewPar("MV_ACBLQCV",1) == 1
	
    JAS->( dbSetOrder(1) )

	JAR->( dbSetOrder(1) )
	JAR->( dbSeek(xFilial("JAR")+cCodCur ) )
	
	// pegar todos os periodos do curso passado no parametro
	while JAR->( !eof() .and. JAR_FILIAL+JAR_CODCUR == xFilial("JAR")+cCodCur )
		if JAS->( !dbSeek(xFilial("JAS")+JAR->JAR_CODCUR+JAR->JAR_PERLET) )
			lGrade := .F.
			exit
		Endif
		JAR->( dbSkip() )
	enddo
	
endif

RestArea(aAreaJAS)
RestArea(aAreaJAR)

Return lGrade


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110CooLOk³ Autor ³ WILKER VALLADARES     ³ Data ³ 13/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados Coordenadores X Disciplinas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA110CooDLOk()						    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110		       										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110CDLOk()
Local lRet := .T.  // Conteudo de retorno
            
If  !aCols[n,Len(aHeader)+1] .and. Empty( aCols[n,1] )
	Help(" ",1,"OBRIGAT")
	
	lRet := .F.

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistir data de vigência³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if aCols[n,3] > aCols[n,4] .AND. !GDDeleted(n)
   MsgAlert(STR0052)
   lRet := .F.
endif

Return (lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110CooDTOk³ Autor ³ Marco Aurelio         ³ Data ³ 13/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados Coordenadores x Disciplinas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ä´±±
±±³Sintaxe	 ³ ACA110CooDTOk()						    				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ä´±±
±±³ Uso		 ³ ACAA110		       										     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA110CDTOk()

Local lRet := .T. // Conteudo de retorno
Local nInd := 0	// Indexador de laco For/Next  		

For nInd:=1 To Len(aCols)
		
	If  !aCols[nInd,Len(aHeader)+1] .and. Empty( aCols[nInd,1])
		Help(" ",1,"OBRIGAT")
		
		lRet := .F.

		Exit
			
	EndIf
		
Next                      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se estiver tudo ok, chama rotina de gravacao do acols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lRet
   ACA110GCDis()
endif

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA110GCDIS  ³ Autor ³ WILKER VALLADARES     ³ Data ³ 14/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava Linhas da Getdados Coordenadores x Disciplinas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ä´±±
±±³Sintaxe	 ³ ACA110GCDIS()  						    				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ä´±±
±±³ Uso		 ³ ACAA110		       										     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA110GCDis()
Local nInd 		:= 0
Local nExc 		:= 0           
Local lAtuDados := .f.
Local nCpo      := 0

JDS->( dbSetOrder(1) )	// Ordem: Codigo do Curso + Codigo da Disciplina + Codigo do Coordenador

For nInd:=1 To Len(aCols)
	If JDS->( dbSeek(xFilial("JDS")+M->JDS_CODCUR+M->JDS_CODDIS+aCols[nInd,1]) )
		JDS->( RecLock("JDS",.F.) )
		If GDDeleted(nInd)
			JDS->( dbDelete() )
			nExc ++
		Else
			lAtuDados := .t.
		EndIf
	Else
		If !GDDeleted(nInd)
			JDS->( RecLock("JDS",.T.) )
			
			JDS->JDS_FILIAL := xFilial("JDS")
			JDS->JDS_CODCUR := M->JDS_CODCUR
			JDS->JDS_CODCOO := aCols[nInd,1]
			JDS->JDS_CODDIS := M->JDS_CODDIS
			JDS->JDS_DATA1  := aCols[nInd,3]
			JDS->JDS_DATA2  := aCols[nInd,4]
			JDS->JDS_TIPO   := aCols[nInd,5]
			
			lAtuDados := .f.
		EndIf
	EndIf
	
	If lAtuDados
		For nCpo:=1 To JDS->( FCount() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := JDS->( GDFieldPos(Field(nCpo)) )
			
			If nPosCpo > 0
				JDS->( FieldPut(nCpo,aCols[nInd,nPosCpo]) )
			EndIf
		Next nCpo
		
		lAtuDados := .f.
	EndIf
	
	JDS->( MsUnLock() )
Next nInd

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VldCsºAutor  ³Rafael Rodrigues    º Data ³ 22/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ X3_WHEN do campo JAH_UNIDAD para bloquear alteracoes sempreº±±
±±º          ³ que ja houver curso x salas cadastrado.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110VldCs() //Verifica se existe cursos x salas cadastrados na tabala JBN
Local lRet := .T.

JBN->( dbSetOrder(1) )
lRet := JBN->( !dbSeek( xFilial("JBN") + M->JAH_CODIGO ) )

Return lRet         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VlDtMt()ºAutor  ³Rodrigo Fazan    º Data ³ 29/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao inserida nos campos JAR_DTMAT1 e JAR_DTMAT2      º±±
±±º          ³ para garantir que a data de matricula seja menor que       º±±
±±º          ³ a data fianl do periodo letivo                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110VlDtMt(dData2, dDataMat)
Local lRet			:= .T.

Default dData2		:= GdFieldGet("JAR_DATA2")
Default dDataMat  	:= &(ReadVar()) // conteudo dos capos JAR_DTMAT1 e JAR_DTMAT2

if dDataMat > dData2 
	Aviso(STR0024,STR0069,{"OK"}) //"Problema"###"A data de matrícula não pode ser maior que a data final do período letivo"
	lRet := .F. 
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VlAno() ºAutor  ³Tiago Bandeira   º Data ³ 03/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao inserida no campo JAR_ANOLET para garantir       º±±
±±º          ³ que o ano seja o mesmo ano definido como data inicial      º±±
±±º          ³ para o curso (JAR_DATA1).                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110VlAno()
Local lRet	:= .T.
Local cAno  := &(ReadVar())  // conteudo do capo JAR_ANOLET

if !Empty(GdFieldGet("JAR_DATA1")) .and. cAno <> Str(Year(GdFieldGet("JAR_DATA1")),4) 
	Aviso(STR0024,"O campo Ano não coincide com o ano do campo Data de Início",{"OK"}) //STR0122
	lRet := .F. 
endif

Return lRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA110Whe³ Autor ³ Robson Alves          ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao para edicao dos campos.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA110Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA110Whe()

Local lRet     := .T.
Local cCampo   := ReadVar()

If AllTrim( cCampo ) == "M->JAH_NOMRES"
	lRet := M->JAH_CERGRA == "1" //-- Sim
EndIf

Return( lRet )    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA110Com  ³Autora ³ Solange Zanardi      ³ Data ³ 23/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Vinculo de cursos vigentes                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*//*
Function ACA110Com()
Local aArea			:= GetArea()                        // Salva área de trabalho anterior a chamada da rotina
Local oDlg												// Variavel Objeto da Tela        
Local aSize 		:= MsAdvSize()						// Array contendo Tamanho da Tela
Local aInfo1		:= {}								// Array Auxiliar do Tamanho da Tela
Local aInfo2		:= {}								// Array Auxiliar do Tamanho da Tela
Local aPosObj		:= {}								// Array Coordenadas da Janela
Local aObjects		:= {} 								// Array Coordenadas dos Objetos
Local aEnchoice		:= {}								// Array com os Campos da Enchoice
Local oEnchoice											// Objeto da Enchoice com os Dados do Aluno
Local aCamposEnc	:= {}                        		// Array Auxiliar com as Informacoes dos campos da Enchoice
Local nX 			:= 0                           		// Variavel Auxiliar do For-Next
Local nY 			:= 0                           		// Variavel Auxiliar do For-Next
Local aColsAux		:= {}								// Array para utilização na newgetdados
Local aHeaderAux	:= {}								// Array para utilização na newgetdados	
Local aCamposAlt	:= {}								// Armazena os campos a serem utilizados em processo de alteracao

Private aTela[0,0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Divide a tela horizontalmente para os objetos enchoice e area para getdados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 100, 50, .T., .T. } ) 				// Enchoice
aAdd( aObjects, { 200, 200, .T., .T. } ) 				// GetDados

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[4], 1, 1 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Definicao da Enchoice para exibicao dos Dados do Aluno                  |
//| [1] - Nome do Campo                                                     |
//| [2] - When do Campo                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEnchoice := {}
aAdd( aEnchoice, { "JAH_CODIGO"	, .T. } )
aAdd( aEnchoice, { "JAH_DESC"	, .F. } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Definicao da Enchoice para Exibicao dos Dados do Curso                  | 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder( 2 ) )
For nX := 1 to Len( aEnchoice ) 
	If SX3->( MsSeek( PadR( aEnchoice[nX,1] , 10 ) ) )	
    	ADD FIELD 	aCamposEnc ;
    		TITULO	X3TITULO() ;
    		CAMPO 	SX3->X3_CAMPO ; 
    		TIPO 	SX3->X3_TIPO ;
    		TAMANHO SX3->X3_TAMANHO ;
    		DECIMAL SX3->X3_DECIMAL ;
    		PICTURE PesqPict( SX3->X3_ARQUIVO, SX3->X3_CAMPO ) ;
    		NIVEL 1 ;
    		WHEN ( .F. )
	Endif
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o curso vigente for enviado por parametro carregar os dados do mesmo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->JAH_CODIGO 	:= JAH->JAH_CODIGO
M->JAH_DESC		:= JAH->JAH_DESC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis auxiliares para controles dos campos                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux 	:= {}
aHeaderAux 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Peguei os campos da tabela JBR como modelo para digitacao na GetDados pois nao existe tabela específica para esta melhoria |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder( 2 )
If DbSeek( "JBR_CODCUR" )
	aAdd( aHeaderAux,{	TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL, 'Aca110VRep("'+SX3->X3_CAMPO+'") .And. ExistCpo("JAH",&(ReadVar()),1) .And. &(ReadVar()) <> M->JAH_CODIGO', SX3->X3_USADO,SX3->X3_TIPO,"JAH",SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,".T.",SX3->X3_VISUAL,SX3->X3_VLDUSER,SX3->X3_PICTVAR})
	aAdd( aCamposAlt, SX3->X3_CAMPO )
EndIf
If DbSeek( "JBR_DCURSO" )
	aAdd( aHeaderAux,{	TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,".T.",SX3->X3_VISUAL,SX3->X3_VLDUSER,SX3->X3_PICTVAR})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os dados no aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux := {}

DbSelectArea( "JAH" )
DbSetOrder( 6 )	//JAH_FILIAL+JAH_OUTCUR
If DbSeek( xFilial("JAH")+M->JAH_CODIGO ) .And. !Empty(JAH_OUTCUR)
	While !Eof() .And. JAH_FILIAL+M->JAH_CODIGO == xFilial("JAH")+JAH_OUTCUR
		aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
		aColsAux[Len(aColsAux),Len(aHeaderAux)+1] := .F.
		For nY := 1 to Len( aHeaderAux )
			If aHeaderAux[nY,2] == "JBR_CODCUR"
				aColsAux[Len(aColsAux),nY] := JAH_CODIGO
			ElseIf aHeaderAux[nY,2] == "JBR_DCURSO"
				aColsAux[Len(aColsAux),nY] := JAH_DESC
			EndIf			
		Next nY
		DbSkip()
	End
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para inclusao cria um acols vazio                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	aColsAux[1,Len(aHeaderAux)+1] := .F.
	For nY := 1 To Len( aHeaderAux )
		If aHeaderAux[nY,2] == "JBR_CODCUR"
			aColsAux[Len(aColsAux),nY] := Space(TamSx3("JAH_CODIGO")[1])
		ElseIf aHeaderAux[nY,2] == "JBR_DCURSO"
			aColsAux[Len(aColsAux),nY] := Space(TamSx3("JAH_DESC")[1])
		EndIf			
	Next nY
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Tela para Exibicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0076 FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Compartilhamento de Cursos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Enchoice com as Informacoes do Aluno                                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEnchoice := MsMGet():New(	   "JAH",			Nil,	4,		Nil ,;
								Nil,			Nil,	Nil,	aPosObj[1],;
								Nil,			Nil,	Nil,	Nil ,;
								Nil,			Nil,	Nil,	Nil ,;
								Nil,			Nil,	Nil,	.T. ,;
								aCamposEnc,		Nil )
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Monta a NewGetDados                                                                                                                                                                                           | 
//| ( nSuperior, nEsquerda, nInferior, nDireita, nOpc, [ cLinhaOk ], [ cTudoOk ], [ cIniCpos ],  [ aAlter ], [ lVazio ], [ nMax ], [ cCampoOk ], [ cSuperApagar ], [ cApagaOk ], [ oWnd ] , [aHeader] , [aCols] ) |   
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
//oGetD := MsNewGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4] ,GD_INSERT+GD_UPDATE+GD_DELETE, /*cLinhaOk*/, /*cTudoOk*/,/*cInitCpo*/,aCamposAlt,/*lVazio*/,99,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlg,aHeaderAux,aColsAux)
/*
ACTIVATE MSDIALOG oDlg ON INIT ;
			  	  EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetD:TudoOk(),(If(Aca110Grv(),oDlg:End(),NIL)),NIL)},{||oDlg:End()},,) 

RestArea(aArea)

Return NIL
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca110VRep ³Autora ³ Solange Zanardi      ³ Data ³ 23/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe duplicidade de informações              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*//*
Function Aca110VRep(cCampo)
Local lRet			:= .T.						// Retorna se o campo é válido ou não
Local cConteudo		:= &(ReadVar())		     	// Conteúdo do campo a ser validado
Local nLinha		:= 0						// Linha da folder onde está sendo efetuada a validação
Local nPosItem		:= 0						// Onde o comando ascan achou a informação procurada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Vou carregar o aHeader e o aCols da tabela correspondente ao campo para validação     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinha		:= oGetD:nAt
nPos		:= aScan( oGetD:aHeader, {|x| Alltrim(x[2]) == cCampo } ) 
If nPos > 0 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a informação não está sendo digitada em duplicidade         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosItem :=  Ascan( oGetD:aCols, { |x| x[nPos] == cConteudo .And. !x[Len(oGetD:aHeader)+1] } )
	If nPosItem > 0 .And. nPosItem <> nLinha
		MsgAlert(STR0077,STR0035) //"Este curso já foi informado anteriormente." ### "Atenção"
		lRet  := .F.
	EndIf
EndIf	
	
Return(lRet)
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca110Grv  ³Autora ³ Solange Zanardi      ³ Data ³ 24/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a gravação dos cursos compartilhados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110Grv()
Local lRet			:= .F.
Local nFor			:= 0				
Local aHeaderAux	:= {}
Local aColsAux		:= {}
Local nColDel		:= 0    
Local nPosCod		:= 0
Local cCodCur		:= Space(TamSX3("JAH_CODIGO")[1])
Local cConteudo		:= Space(TamSX3("JAH_OUTCUR")[1])

aHeaderAux 	:= aClone(oGetD:aHeader)
aColsAux 	:= aClone(oGetD:aCols)
nColDel		:= Len(aHeaderAux)+1

nPosCod := Ascan(aHeaderAux, {|x| x[2] == "JBR_CODCUR"})

For nFor := 1 To Len(aHeaderAux)

	cCodCur := aColsAux[nFor,nPosCod] 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a linha estiver deletada descompartilhar o curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aColsAux[nFor,nColDel]
		cConteudo := Space(TamSX3("JAH_OUTCUR")[1])
	Else
		cConteudo := M->JAH_CODIGO
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a linha estiver deletada descompartilhar o curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("JAH")
	DbSetOrder(1)		//JAH_FILIAL+JAH_CODIGO
	If DbSeek(xFilial("JAH")+cCodCur)
		RecLock("JAH",.F.)
		JAH_OUTCUR := cConteudo
		MsUnlock()
		lRet := .T.
	EndIf	
	
Next nFor

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca110Comp ³Autora ³ Solange Zanardi      ³ Data ³ 25/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua o processo de compartilhamento do CV selecionado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Chamado atraves de gatilho                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca110VOut(cOutCur,cCodCur,nLinha)
Local aArea		:= GetArea()
Local lRet 		:= .T.
Local nFor		:= 0
Local nFor2		:= 0
Local cMsg		:= ""
Local nTotal	:= 0

Default cOutCur	:= Space(TamSX3("JAH_OUTCUR")[1])
Default cCodCur	:= Space(TamSX3("JAH_CODIGO")[1])
Default nLinha  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O curso compartilhado deve ser diferente do curso em manutencao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cOutCur) .And. cOutCur == cCodCur
    MsgAlert("O curso compartilhado deve ser diferente do curso vigente em manutenção!","Atenção")
	lRet 	:= .F.
ElseIf !Empty(cOutCur) .And. !ExistCpo("JAH",cOutCur)
	lRet := .F.	
ElseIf Empty(cOutCur) .And. nLinha == 0
	M->JAH_DESOUT := Space(TamSx3("JAH_DESOUT")[1])
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄl¿
//³Se for mandada a nLinha para a funcao significa que devemos alterar somenrte esta linha do aCols³
//³caso contrário processar o aCols inteiro                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄlÙ
nTotal := If( nLinha == 0 , Len(aCols), 1 )
	
If lRet
	For nFor := 1 To nTotal
		nLinAlt := If( nLinha == 0 , nFor , nLinha )
		If !Empty(cOutCur)
			DbSelectArea("JAR")
			DbSetOrder(1) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
			If DbSeek(xFilial("JAR")+cOutCur+GDFieldGet("JAR_PERLET",nLinAlt)+GDFieldGet("JAR_HABILI",nLinAlt))
				For nFor2 := 1 To Len( aHeader )
					If aHeader[nFor2,10] <> "V"
						GDFieldPut( aHeader[nFor2,2] , &("JAR->"+aHeader[nFor2,2]) , nLinAlt )
					Endif
				Next nFor2
				GDFieldPut( "JAR_OUTCUR", JAR->JAR_CODCUR , nLinAlt )
				GDFieldPut( "JAR_OUTPER", JAR->JAR_PERLET , nLinAlt )
				GDFieldPut( "JAR_OUTHAB", JAR->JAR_HABILI , nLinAlt)
				GDFieldPut( "JAR_QTDVAG", 0 , nLinAlt)
				GDFieldPut( "JAR_QTDVAG", 0 , nLinAlt)
				GDFieldPut( "JAR_QTDRES", 0 , nLinAlt)
				GDFieldPut( "JAR_QTDMAT", 0 , nLinAlt)
				GDFieldPut( "JAR_QTDLIV", 0 , nLinAlt)
				GDFieldPut( "JAR_TRANSF", 0 , nLinAlt)
			Else	
				cMsg += " Periodo Letivo " + GDFieldGet("JAR_PERLET",nLinAlt) + If(!Empty(GDFieldGet("JAR_HABILI",nLinAlt)) , " - Habilitação " + GDFieldGet("JAR_HABILI",nLinAlt),"") + Chr(10)
			EndIf 
		Else
			GDFieldPut( "JAR_OUTCUR", Space(TamSx3("JAR_OUTCUR")[1]) , nLinAlt )		
			GDFieldPut( "JAR_OUTPER", Space(TamSx3("JAR_OUTPER")[1]) , nLinAlt )		
			GDFieldPut( "JAR_OUTHAB", Space(TamSx3("JAR_OUTHAB")[1]) , nLinAlt )								
		EndIf
	Next nFor    
EndIf

oGetD:Refresh()
	
If !Empty(cMsg)
	Aviso("Atenção" , "Não foram localizados os seguintes períodos letivos/habilitações no curso compartilhado: " + cMsg , {"Ok"} , 3 )
    lRet := .F.
EndIf
	
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetOutCur ºAutor  ³Rafael Rodrigues    º Data ³ 26/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetOutCur( cCodCur, cPerLet, cHabili )
Local cQuery
Local aDados	:= {}
Local i

if !lOutCur
	Return
endif

JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabili ) )

for i := 1 to JAR->( FCount() )
	aAdd( aDados, JAR->( FieldGet(i) ) )
next i

cQuery := "select R_E_C_N_O_ REC "
cQuery += "  from "+RetSQLName("JAR")+" JAR "
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and D_E_L_E_T_ = ' ' "
cQuery += "   and JAR_OUTCUR = '"+cCodCur+"' "
cQuery += "   and JAR_OUTPER = '"+cPerLet+"' "
cQuery += "   and JAR_OUTHAB = '"+cHabili+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )

while OUTCUR->( !eof() )
	JAR->( dbGoTo( OUTCUR->REC ) )
	RecLock( "JAR", .F. )
	for i := 1 to len( aDados )
		if JAR->( !(Alltrim(FieldName(i)) $ "JAR_FILIAL|JAR_CODCUR|JAR_PERLET|JAR_DPERLE|JAR_HABILI|JAR_DHABIL|JAR_QTDVAG|JAR_QTDRES|JAR_QTDMAT|JAR_QTDLIV|JAR_TRANSF" ) )
			JAR->( FieldPut( i, aDados[i] ) )
		endif
	next i
	JAR->( msUnlock() )
	
	OUTCUR->( dbSkip() )
end

OUTCUR->( dbCloseArea() )
dbSelectArea("JA2")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChgOutCur ºAutor  ³Rafael Rodrigues    º Data ³ 27/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os dados de turmas e grades de aulas quando o curso    º±±
±±º          ³esta utilizando compartilhamento de outro.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChgOutCur( cCodCur, cPerLet, cHabili, cOutCur, cOutPer, cOutHab, lLimpa, lDup )
Local cQuery    := ""
Local aDados    := {}
Local cAtivo    := ""
Local cOutTur	:= ""
Local i         := 0
Local aTrfAlu	:= {}

If !lLimpa .and. lDup
	
	cQuery := "select R_E_C_N_O_ REC "
	cQuery += "  from "+RetSQLName("JBO")
	cQuery += " where JBO_FILIAL = '"+xFilial("JBO")+"' and D_E_L_E_T_ = ' '"
	cQuery += "   and JBO_CODCUR = '"+cOutCur+"' "
	cQuery += "   and JBO_PERLET = '"+cOutPer+"' "
	cQuery += "   and JBO_HABILI = '"+cOutHab+"' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )
	
	// Se ainda nao existe JBN para o curso recem-criado, inclui o registro
	JBN->( dbSetOrder(1) )
	If JBN->( !dbSeek( xFilial("JBN")+cCodCur+cPerLet+cHabili ) )
		RecLock("JBN", .T.)
		JBN->JBN_FILIAL	:= xFilial("JBN")
		JBN->JBN_CODCUR	:= cCodCur
		JBN->JBN_PERLET	:= cPerLet
		JBN->JBN_HABILI	:= cHabili
		JBN->( msUnlock() )
	Endif
	
	JBO->( dbSetOrder(1) )
	JBK->( dbSetOrder(1) )
	
	While OUTCUR->( !Eof() )
		
		aDados := {}
		
		JBO->( dbGoTo( OUTCUR->REC ) )
		
		cOutTur	:= JBO->JBO_TURMA
		
		// Le os dados de todos os campos da tabela de origem ja alterando as chaves que serao diferentes
		for i := 1 to JBO->( FCount() )
			if Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_CODCUR"
				aAdd( aDados, cCodCur )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_PERLET"
				aAdd( aDados, cPerLet )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_HABILI"
				aAdd( aDados, cHabili )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_OUTCUR"
				aAdd( aDados, cOutCur )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_OUTPER"
				aAdd( aDados, cOutPer )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_OUTHAB"
				aAdd( aDados, cOutHab )
			elseif Upper(Alltrim(JBO->( FieldName(i) ))) == "JBO_OUTTUR"
				aAdd( aDados, JBO->JBO_TURMA )
			else
				aAdd( aDados, JBO->( FieldGet(i) ) )
			endif
		next i
		
		// Grava ou atualiza a turma no curso recem-criado
		If JBO->( DbSeek( xFilial("JBO")+cCodCur+cPerLet+cHabili+cOutTur) )
			// Se vai mudar a alocacao, adiciona no array para depois transferir os alunos
			If JBO->( JBO_OUTCUR+JBO_OUTPER+JBO_OUTHAB+JBO_OUTTUR ) <> cOutCur+cOutPer+cOutHab+cOutTur
				aAdd( aTrfAlu, { JBO->JBO_CODCUR, JBO->JBO_PERLET, JBO->JBO_HABILI, JBO->JBO_TURMA, JBO->JBO_OUTCUR, JBO->JBO_OUTPER, JBO->JBO_OUTHAB, JBO->JBO_OUTTUR, cOutCur, cOutPer, cOutHab, cOutTur } )
			Endif
			RecLock( "JBO", .F. )
		Else
			RecLock( "JBO", .T. )
		Endif
		
		For i := 1 To Len( aDados )
			JBO->( FieldPut( i, aDados[i] ) )
		Next i
		JBO->( msUnlock() )
		
		// Se ja existe grade criada para esta turma no curso compartilhado, cria neste curso recem-incluido tambem
		If JBK->( dbSeek( xFilial("JBK")+cOutCur+cOutPer+cOutHab+cOutTur ) )
			cAtivo := JBK->JBK_ATIVO
			If JBK->( !dbSeek( xFilial("JBK")+cCodCur+cPerLet+cHabili+cOutTur ) )
				RecLock("JBK", .T.)
				JBK->JBK_FILIAL	:= xFilial("JBK")
				JBK->JBK_CODCUR	:= cCodCur
				JBK->JBK_PERLET	:= cPerLet
				JBK->JBK_HABILI	:= cHabili
				JBK->JBK_TURMA	:= cOutTur
				JBK->JBK_ATIVO	:= cAtivo
				JBK->( msUnlock() )
			Else
				RecLock("JBK", .F.)
				JBK->JBK_ATIVO	:= cAtivo
				JBK->( msUnlock() )
			Endif
		Endif
		
		OUTCUR->( dbSkip() )
	End
	
	OUTCUR->( dbCloseArea() )
	
	dbSelectarea("JA2")
	
Else
	if lDup
		cQuery := "select R_E_C_N_O_ REC "
		cQuery += "  from "+RetSQLName("JBO")
		cQuery += " where JBO_FILIAL = '"+xFilial("JBO")+"' and D_E_L_E_T_ = ' '"
		cQuery += "   and JBO_CODCUR = '"+cCodCur+"' "
		cQuery += "   and JBO_PERLET = '"+cPerLet+"' "
		cQuery += "   and JBO_HABILI = '"+cHabili+"' "
		cQuery += "   and JBO_OUTCUR <> ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )
		
		While OUTCUR->( !eof() )
			JBO->( dbGoTo( OUTCUR->REC ) )
			
			aAdd( aTrfAlu, { JBO->JBO_CODCUR, JBO->JBO_PERLET, JBO->JBO_HABILI, JBO->JBO_TURMA, JBO->JBO_OUTCUR, JBO->JBO_OUTPER, JBO->JBO_OUTHAB, JBO->JBO_OUTTUR, "", "", "", "" } )
			
			Reclock("JBO", .F.)
			JBO->JBO_OUTCUR	:= ""
			JBO->JBO_OUTPER	:= ""
			JBO->JBO_OUTHAB	:= ""
			JBO->JBO_OUTTUR	:= ""
			JBO->( msUnlock() )
			
			OUTCUR->( dbSkip() )
		End
		
		OUTCUR->( dbCloseArea() )
		dbSelectArea("JA2")
	endif
Endif

If !Empty( aTrfAlu )
	For i := 1 To Len( aTrfAlu )
		AC280TrTur( aTrfAlu[i,1], aTrfAlu[i,2], aTrfAlu[i,3], aTrfAlu[i,4], aTrfAlu[i,5], aTrfAlu[i,6], aTrfAlu[i,7], aTrfAlu[i,8], aTrfAlu[i,9], aTrfAlu[i,10], aTrfAlu[i,11], aTrfAlu[i,12] )
	Next i
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110MatC ºAutor  ³Cleber Souza        º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Inclusão da Matriz Curricular do Curso Padrão.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPN1 = Numero do Recno									  ³±±
±±³			 ³ EXPN2 = Opção da rotina									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function AC110MatC(cAlias,nReg,nOpc)
                         
Local nOpcA      := 0
Local bOk        := {||IIF(AC110VALMAT(),{nOpcA := 1,oDlgMat:END()},.F.)}
Local bCancel    := {||nOpcA := 0,oDlgMat:END()}
Local bBlock
Local aSize  	 := {}
Local aInfo	     := {}  
Local aObjects   := {}  
Local aHeader    := {}
Local aCols      := {}     
Local aRetMat    := {} 
Local aRetDis    := {}   
Local aTitDis    := {}
Local aPagDis    := {}   
Local aFields    := {}
Local aSizes     := {} 
Local aGetDis    := {}
Local aTelDis    := {}
Local aButtons   := {}

Local nX         := 0
Local nY         := 0
Local nComp      := 0   
Local nPeri      := 0
Local nDisA      := 0
Local cQuery     := ''                          
Local cArqTrb    := CriaTrab(,.F.)  // alias retorno query

Private nComponente := 1
Private nCompAnt    := 1
Private nPeriodo    := 1
Private nPerAnt     := 1   
Private nDisAti     := 1
Private nDisAnt     := 1

//Relacao dos Objetos 
Private oDlgMat   
Private oEncCur             
Private oGetComp   
Private oPerLet   
Private oFolder      
Private oEnc  
Private oGet  

//Arrays de Apoio 
Private aCurricular := {}    
Private aPeriodos   := {}
Private aPerAux     := {}  
Private aModelos    := {}
Private aObjetos    := {{},{}}
Private aColsItens   := {}
                              
Private hOk     := LoadBitmap(GetResources(),"LBOK")  //OK
Private hNo     := LoadBitmap(GetResources(),"LBNO")  //Nao OK   

Private lDisciplina := .T.
Private lAtividade  := .T.
Private lCarMin		:= .F.
Private lCarMax		:= .F.
Private lCreMin		:= .F.
Private lCreMax		:= .F.

Private aSavaHeader := {{},{},{}}
Private aSavaCols   := {{},{},{}}   
Private aSavTela    := {}     
Private aSavGets    := {}     
Private aTela       := {}  
Private aGets       := {}
Private aCpoEnc     := {{},{}} 

CursorWait()

//verifica se existe matriz curricular cadastrada no curso padrao
cQuery := " SELECT JAY.R_E_C_N_O_ REC FROM "
cQuery += RetSQLName("JAY") + " JAY "
cQuery += " WHERE JAY_FILIAL = '" + xFilial("JAY") + "' "
cQuery += " AND JAY_CURSO = '" + (cAlias)->JAH_CURSO + "' "
cQuery += " AND D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "REC", "N", 10, 0 )
        
If (cArqTrb)->( eof() )

  	Aviso( STR0035, STR0126, {"Ok"} )
   (cArqTrb)->( dbCloseArea() )
   Return
Else
   (cArqTrb)->( dbCloseArea() )
EndIf
  


//Posição da Tela                                                
aSize	:= MsAdvSize()
aInfo	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj := MsObjSize(aInfo,aObjects,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para os Componentes Curriculares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JI3"))
aCols                  := aClone(AC110aCols("JI3",Len(aHeader)))
aSavaHeader[COMPONENTE] := aClone(aHeader)
aSavaCols[COMPONENTE]   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para Disciplinas 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JAS"))
aCols                  := aClone(AC110aCols("JAS",Len(aHeader)))
aSavaHeader[DISCIPLINA] := aClone(aHeader)
aSavaCols[DISCIPLINA]   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para Atividades          		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JI5"))
aCols                  := aClone(AC110aCols("JI5",Len(aHeader)))
aSavaHeader[ATIVIDADE] := aClone(aHeader) 
aSavaCols[ATIVIDADE]   := aClone(aCols)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o vetor com os campos a serem utilizados na Enchoice   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(MsSeek("JI4"))
While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "JI4") 
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		Aadd(aCpoEnc[1],SX3->X3_CAMPO)
		Aadd(aCpoEnc[2],SX3->X3_CONTEXT)
	EndIf
	SX3->(dbSkip())
Enddo   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com as opcoes no Folder (Modelo Curricular) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !AC110MATRIZ(nOpc,@aRetDis)   
	Return()
EndIF    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com os Laboratorios utilizados nas Operacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)
	AADD(aTitDis,OemToAnsi(aRetDis[nY,1]))
	AADD(aPagDis,aRetDis[nY,2])
Next nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reset das Variaveis de Controle da Tela.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nComponente   :=1
nPeriodo      :=1
nDisciplina   :=1   

DEFINE MSDIALOG oDlgMat TITLE STR0078 From aSize[7],000 To aSize[6],aSize[5] OF GetWndDefault() PIXEL  //"Matriz Curricular"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Enchoice do Curso		     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("JAH")
oEncCur:=MsMGet():New("JAH",nReg,2,,,,,{1,1,27,50},,3,,,,oDlgMat,,.T.,,,,,,,.T.)
oEncCur:oBox:Align := CONTROL_ALIGN_TOP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da GetDados do Componete	     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetComp := MsNewGetDados():New(1,2,95,382,GD_UPDATE,"Allwaystrue","Allwaystrue",,,,,,,,oDlgMat,aSavaHeader[COMPONENTE],aSavaCols[COMPONENTE])
oGetComp:bChange := {|| nCompAnt:=nComponente,nComponente:=oGetComp:nAT,nPerAnt:=nPeriodo,nPeriodo:=1,nDisAnt:=nDisAti,nDisAti:=1,AC110FCHANGE(1)}
oGetComp:oBrowse:Align := CONTROL_ALIGN_TOP   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da ListBox do Periodo Letivo     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Preenche os titulos dos campos			
aFields := {"",STR0079,STR0080,STR0081,STR0082,STR0097, STR0109} //Cod.Periodo###"Periodo Letivo"###"Cod.Habil"###"Habilitação"###"Carga Horaria"
                                      
//Preenche o tamanho dos campos								 
aSizes := {35, 80, 120, 80, 120, 20}
bBlock:= {||Afill(Array(Len(aSizes))," ")} 
If Len(aCurricular) > 0
	aPeriodos := aCurricular[nComponente,_PER]
Endif

oPerLet:= TwBrowse():New(1,0.49,150,110,bBlock,aFields,aSizes,oDlgMat)
oPerLet:SetArray(aPeriodos)      
oPerLet:lMChange      := .F.      
oPerLet:nClrBackFocus := GetSysColor(13)
oPerLet:nClrForeFocus := GetSysColor(14) 
oPerLet:bLine :=   {||{aPeriodos[oPerLet:nAt,1],aPeriodos[oPerLet:nAt,2],aPeriodos[oPerLet:nAt,3],aPeriodos[oPerLet:nAt,4],;
					   aPeriodos[oPerLet:nAt,5],aPeriodos[oPerLet:nAt,6]}}    
oPerLet:bChange := {||{nPerAnt:=nPeriodo,nPeriodo:=oPerLet:nAt}} 
oPerLet:Align   := CONTROL_ALIGN_ALLCLIENT

//Botoes
aAdd( aButtons, {"BMPTABLE",{|| A110IteComp(nReg)},STR0131, STR0132 } ) //"Itens do Componente"###"Itens Comp"

ACTIVATE MSDIALOG oDlgMat ON INIT (EnchoiceBar(oDlgMat,bOk,bCancel,,aButtons))  

If nOpcA == 1
	Begin Transaction
		AC110GRVALL()      
    End Transaction    
EndIf	

CursorArrow()

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110aColsºAutor  ³Cleber Souza        º Data ³  01/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina utilizada para geração de aCols com os dados em     º±±
±±º          ³ branco.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPN1 = Quantidade de campos usados no aHeader			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPA1 = Array com a aCols montada mais sem conteudo.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC110aCols(cAlias,nUsado)

Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aColsTmp := {}

nUsado++

//Monta o aCols em um array auxiliar
aColsTmp := Array(1,nUsado)
	
nUsado := 0
dbSelectArea("SX3")
dbSetorder(1)
MsSeek(cAlias)
While !Eof() .And. (X3_ARQUIVO == cAlias)
	If X3Uso(X3_USADO) .And. (cNivel >= X3_NIVEL)
		nUsado++
		If cAlias == "JI3" .and. cAlias == "JAS"
        	 aColsTmp[1,nUsado] := CriaVar(AllTrim(x3_campo))
		Else
			If x3_tipo == "C"
				aColsTmp[1,nUsado] := Space(x3_tamanho)
			ElseIf x3_tipo == "N"
				aColsTmp[1,nUsado] := 0
			ElseIf x3_tipo == "D"
				aColsTmp[1,nUsado] := CtoD("  /  /  ")
			Elseif X3_TIPO == "M"
				aColsTmp[1,nUsado] := ""
			Else
				aCols[1][nUsado]   := .F.
			Endif
		EndIf
	EndIf
	dbSkip()
EndDo
aColsTmp[1,nUsado+1] := .F.
	
RestArea(aAreaSX3)
RestArea(aAreaAnt) //Retorna a area corrente

Return(aColsTmp)                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110MATRIZºAutor  ³Cleber Souza        º Data ³  01/13/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Rotina utilizada para carregar a array aCurricular com os º±±
±±º          ³  dados referentes a matriz curricular.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Codigo do Curso									  ³±±
±±³			 ³ EXPC2 = Versao do Curso									  ³±±
±±³			 ³ EXPN1 = Opção da rotina									  ³±±
±±³			 ³ EXPA1 = Array para retorno dos modelos curriculares.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110MATRIZ(nOpc,aRetDis)        

Local cTitMod      := "" 
Local nPosLet      := 0   
Local cTeclas      := ""     
Local aColsAux     := {} 
Local aHeadAux     := {}  

Local nX           := 0  
Local nY           := 0  
Local nComp        := 0
Local nPeri        := 0  
Local cPerlet      := ""
Local cHabili      := ""  

Local lSemVinc     := .F.
Local lFind        := .F.
Local aCompPer	   := {} //Armazena o componente e o periodo
Local aMods   	   := {}
Local nPos  	   := 0
Local nPosMod 	   := aScan( aSavaHeader[COMPONENTE], { |x| Alltrim(x[2])=="JI3_CODMOD" } )
Local aMod 		   := {}
Local cCodMod	   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³              Nova estrutura do vetor aResultados             ³
//ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ Elemento ³                     Descricao                     ³
//ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ [1,1]    ³ Componete   							 			 ³
//³          ³                    	                             ³
//³ [1,2]    ³ Periodos Letivos 					 			 ³
//³ [1,2,01] ³ Cod Periodo							 			 ³
//³ [1,2,02] ³ Descricao do Periodo					 			 ³
//³ [1,2,03] ³ Codigo da Habilidade        				 		 ³
//³ [1,2,04] ³ Descricao da Habilidade     				 		 ³
//³ [1,2,05] ³ Carga horária do período letivo	 		         ³
//³          ³                    	                             ³
//³ [1,3,1]  ³ Disciplinas/Atividades (Enchoice)				 ³
//³ [1,3,2]  ³ Disciplinas/Atividades (GetDados)				 ³
//³          ³                    	                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
lAlterDis := .F.

dbSelectArea("JAF")
dbSetOrder(1)
dbSeek(xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Componentes curriculares.							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
dbSelectArea("JI3")
dbSetOrder(1)
If dbSeek(xFilial("JI3")+JAH->JAH_CODIGO)
	lFind := .T.
Else
	lFind := .F.
EndIf


If lFind
	dbSelectArea("JI3")
	dbSetOrder(1)
	If dbSeek(xFilial("JI3")+JAH->JAH_CODIGO)
		While JI3->(!EOF()) .and. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+JAH->JAH_CODIGO
			nPos := Ascan(aColsAux,{|x|x[1]==JI3->JI3_COMP})
			If nPos == 0
				Aadd(aColsAux,Array(Len(aSavaHeader[COMPONENTE])+1))
				For nX := 1 To Len(aSavaHeader[COMPONENTE])
					If (aSavaHeader[COMPONENTE][nX,10] # "V")
						aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[COMPONENTE][nX,2]))))
					Else
						aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[COMPONENTE][nX,2]))
					EndIf
				Next nX
				aColsAux[Len(aColsAux),Len(aSavaHeader[COMPONENTE])+1] := .F.
				aAdd(aCompPer,{JI3->JI3_COMP,JI3->JI3_PERLET})
			Else
				aCompPer[nPos][2] := aCompPer[nPos][2]+"|"+JI3->JI3_PERLET
			EndIF
			
			If Empty(JI3->JI3_PERLET)
				lSemVinc := .T.        
			EndIf
		
			JI3->(dbSkip())
		EndDo
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Componentes curriculares.							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JHZ")
	dbSetOrder(1)
	If dbSeek(xFilial("JHZ")+JAH->JAH_CURSO+JAH->JAH_VERSAO)
		While JHZ->(!EOF()) .and. JHZ->JHZ_FILIAL+JHZ->JHZ_CURSO+JHZ->JHZ_VERSAO == xFilial("JHZ")+JAH->JAH_CURSO+JAH->JAH_VERSAO
			nPos := Ascan(aColsAux,{|x|x[1]==JHZ->JHZ_COMP})
			If nPos == 0
				Aadd(aColsAux,Array(Len(aSavaHeader[COMPONENTE])+1))
				For nX := 1 To Len(aSavaHeader[COMPONENTE])
					If (aSavaHeader[COMPONENTE][nX,10] # "V") 
						If AllTrim(aSavaHeader[COMPONENTE][nX,2]) == "JI3_TIPO"
							aColsAux[Len(aColsAux),nX] := JHZ->JHZ_TIPCOM
						Else
							aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos("JHZ"+Substr(AllTrim(aSavaHeader[COMPONENTE][nX,2]),4,7))))
						EndIf
					Else
						aColsAux[Len(aColsAux),nX] := CriaVar("JHZ"+Substr(AllTrim(aSavaHeader[COMPONENTE][nX,2]),4,7))
					EndIf
				Next nX
				aColsAux[Len(aColsAux),Len(aSavaHeader[COMPONENTE])+1] := .F.
				aAdd(aCompPer,{JHZ->JHZ_COMP,JHZ->JHZ_PERLET})
			Else
				aCompPer[nPos][2] := aCompPer[nPos][2]+"|"+JHZ->JHZ_PERLET
			EndIF

			If Empty(JHZ->JHZ_PERLET)
				lSemVinc := .T.        
			EndIf

			JHZ->(dbSkip())
		EndDo
	EndIf
EndIF

aSort(aColsAux,,,{|x,y|x[1]<y[1]})
aSort(aCompPer,,,{|x,y|x[1]<y[1]})
For nX:=1 to Len(aColsAux)
	cCodMod := aColsAux[nX,nPosMod]
	aMod := A110Modelo(cCodMod)
	Aadd(aCurricular,{aColsAux[nX,1],{},{},cCodMod,aMod})
Next nX

aSavaCols[COMPONENTE] := aClone(aColsAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Periodos Letivos.									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

//Incluindo item "sem associação a periodos letivos
AADD(aPerAux,{hNo,"",STR0083,"","",""}) //"sem associacao a periodo letivo"

dbSelectArea("JAW")
dbSetOrder(1)
If dbSeek(xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO)
	While JAW->(!EOF()) .AND. JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO == xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO
	
		AADD(aPerAux,{hNo,;
		              IIF(Empty(JAW->JAW_DPERLE),Space( TamSX3("JAW_PERLET")[1] ),JAW->JAW_PERLET),;
		              JAW->JAW_DPERLE,;
		              IIF(Empty(JAW->JAW_DPERLE),Space( TamSX3("JAW_HABILI")[1] ),JAW->JAW_HABILI),;
		              Posicione("JDK",1,xFilial("JDK") + JAW->JAW_HABILI,"JDK_DESC"),;
		              JAW->JAW_CARGA})

		JAW->(dbSkip())	
	EndDo
EndIf

If Len(aPerAux)==0
	MsgAlert(STR0084 + JAH->JAH_CURSO + STR0085 + JAH->JAH_VERSAO) //"Nao existem periodos letivos informados para o curso "###" versao "
	Return(.F.)
EndIf

For nY:=1 to Len(aCurricular)
	For nPeri:=1 to Len(aPerAux)
		AADD(aCurricular[nY,_PER],aClone(aPerAux[nPeri]))   
		AADD(aCurricular[nY,_DIS],{})
	Next nPeri
Next nY	

If lFind
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Matriz Disciplinas e Atividades.					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nComp:=1 to Len(aCurricular)   // Por Componente
		
		nPos := aScan( aMods, { |x| x[1] == aCurricular[nComp,_CMD] } )
		if nPos > 0
			aModelos := aClone(aMods[nPos,2])
		else
			aAdd(aMods, {aCurricular[nComp,_CMD],A110Modelo(aCurricular[nComp,_CMD])})
			aModelos := aClone(aMods[Len(aMods),2])
		endif
		
		aCurricular[nComp,_MOD] := aClone(aModelos)
		
		For nPeri:=1 to Len(aCurricular[nComp,_PER] )  //Por Periodo Letivo
			cPerLet := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_PERLET],aCurricular[nComp,_PER,nPeri,_PERLET])
			cHabili := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_HABILI],aCurricular[nComp,_PER,nPeri,_HABILI])
			
			For nY:=1 to Len(aModelos) // Por Item da Grade Curricular
				AADD(aCurricular[nComp,_DIS,nPeri],{{},{}})
				//Disciplina
				If aModelos[nY,2] == "1"
					aColsAux := {}
					
					// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo
					If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
					
						dbSelectArea("JAS")
						dbSetOrder(6)
						If DbSeek(xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
							
							//Marcar o Periodo Letivo
							aCurricular[nComp,_PER,nPeri,_OK] := hOK
							
							While JAS->(!EOF()) .AND. JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI+JAS->JAS_COMP+JAS->JAS_ITEMOD == ;
								xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)
								Aadd(aColsAux,Array(Len(aSavaHeader[DISCIPLINA])+1))
								For nX := 1 To Len(aSavaHeader[DISCIPLINA])
									If (aSavaHeader[DISCIPLINA][nX,10] # "V")
										aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[DISCIPLINA][nX,2]))))
									Else
										aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[DISCIPLINA][nX,2]))
									EndIf
								Next nX
								aColsAux[Len(aColsAux),Len(aSavaHeader[DISCIPLINA])+1] := .F.
								JAS->(dbSkip())
							EndDo
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
						Else
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
						EndIF
					Else	
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
					EndIf
				Else
					// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo
					If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])

						dbSelectArea("JI5")
						dbSetOrder(1)
						aColsAux := {}
						If DbSeek(xFilial("JI5")+JAH->JAH_CODIGO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3))
							//Marcar o Periodo Letivo
							aCurricular[nComp,_PER,nPeri,_OK] := hOK
							
							While JI5->(!EOF()) .AND. JI5->JI5_FILIAL+JI5->JI5_CODCUR+JI5->JI5_PERLET+JI5->JI5_HABILI+JI5->JI5_COMP+JI5->JI5_ITEMOD == ;
								xFilial("JI5")+JAH->JAH_CODIGO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)
								Aadd(aColsAux,Array(Len(aSavaHeader[ATIVIDADE])+1))
								For nX := 1 To Len(aSavaHeader[ATIVIDADE])
									If (aSavaHeader[ATIVIDADE][nX,10] # "V")
										aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[ATIVIDADE][nX,2]))))
									Else
										aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[ATIVIDADE][nX,2]))
									EndIf
								Next nX
								aColsAux[Len(aColsAux),Len(aSavaHeader[ATIVIDADE])+1] := .F.
								JI5->(dbSkip())
							EndDo
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
						Else
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])
						EndIF
					Else
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
					EndIF
				EndIF
				// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo
				If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
					//Carrega Enchoice
					dbSelectArea("JI4")
					dbSetOrder(1)
					aColsAux := {}
					If DbSeek(xFilial("JI4")+JAH->JAH_CODIGO+cPerlet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
						aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI4",.T.))
					Else
						aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI4",.F.))
					EndIf
				Else
					aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI4",.F.))
				EndIf
				
			Next nY
		Next Peri
	Next nComp
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Matriz Disciplinas e Atividades.					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nComp:=1 to Len(aCurricular)   // Por Componente
		For nPeri:=1 to Len(aCurricular[nComp,_PER] )  //Por Periodo Letivo
			cPerLet := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_PERLET],aCurricular[nComp,_PER,nPeri,_PERLET])
			cHabili := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_HABILI],aCurricular[nComp,_PER,nPeri,_HABILI])
			
			aModelos := aClone(aCurricular[nComp,_MOD])
			
			For nY:=1 to Len(aModelos) // Por Item da Grade Curricular
				AADD(aCurricular[nComp,_DIS,nPeri],{{},{}})
				//Disciplina
				If aModelos[nY,2] == "1"
					aColsAux := {}

					// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo					
					If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
						
						dbSelectArea("JAY")
						dbSetOrder(5)
						If DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
							
							//Marcar o Periodo Letivo
							aCurricular[nComp,_PER,nPeri,_OK] := hOK
							
							While JAY->(!EOF()) .AND. JAY->JAY_FILIAL+JAY->JAY_CURSO+JAY->JAY_VERSAO+JAY->JAY_PERLET+JAY->JAY_HABILI+JAY->JAY_COMP+JAY->JAY_ITEMOD ==; 
								xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)
								Aadd(aColsAux,Array(Len(aSavaHeader[DISCIPLINA])+1))
								For nX := 1 To Len(aSavaHeader[DISCIPLINA])
									If (aSavaHeader[DISCIPLINA][nX,10] # "V")
										If FieldPos("JAY"+Substr(AllTrim(aSavaHeader[DISCIPLINA][nX,2]),4,7)) > 0
											aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos("JAY"+Substr(AllTrim(aSavaHeader[DISCIPLINA][nX,2]),4,7))))
										Else
											aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[DISCIPLINA][nX,2]))
										EndIF
									Else
										aColsAux[Len(aColsAux),nX] := CriaVar("JAY"+Substr(AllTrim(aSavaHeader[DISCIPLINA][nX,2]),4,7))
									EndIf
								Next nX
								aColsAux[Len(aColsAux),Len(aSavaHeader[DISCIPLINA])+1] := .F.
								JAY->(dbSkip())
							EndDo
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
						Else
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
						EndIF
					Else
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
					EndIF
				Else
					// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo				
					If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
						
						dbSelectArea("JI2")
						dbSetOrder(1)
						aColsAux := {}
						If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3))
							//Marcar o Periodo Letivo
							aCurricular[nComp,_PER,nPeri,_OK] := hOK
							
							While JI2->(!EOF()) .AND. JI2->JI2_FILIAL+JI2->JI2_CURSO+JI2->JI2_VERSAO+JI2->JI2_PERLET+JI2->JI2_HABILI+JI2->JI2_COMP+JI2->JI2_ITEMOD ==; 
								xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)
								Aadd(aColsAux,Array(Len(aSavaHeader[ATIVIDADE])+1))
								For nX := 1 To Len(aSavaHeader[ATIVIDADE])
									If (aSavaHeader[ATIVIDADE][nX,10] # "V")
										aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos("JI2"+Substr(AllTrim(aSavaHeader[ATIVIDADE][nX,2]),4,7))))
									Else
										aColsAux[Len(aColsAux),nX] := CriaVar("JI2"+Substr(AllTrim(aSavaHeader[ATIVIDADE][nX,2]),4,7))
									EndIf
								Next nX
								aColsAux[Len(aColsAux),Len(aSavaHeader[ATIVIDADE])+1] := .F.
								JI2->(dbSkip())
							EndDo
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
						Else
							aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])
						EndIF
					Else
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
					EndIf
				EndIF
				// verifica se periodo letivo estao associado ao componente ou se nao esta associado a periodo letivo				
				If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
					//Carrega Enchoice
					dbSelectArea("JI1")
					dbSetOrder(1)
					aColsAux := {}
					If DbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
						aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI1",.T.))
					Else
						aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI1",.F.))
					EndIf
				Else
					aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI1",.F.))
				EndIf
			Next nY
		Next Peri
	Next nComp
EndIf


Return(.T.)
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110FCHANGEºAutor  ³Cleber Souza        º Data ³  01/16/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que atualiza as informações da tela durante o eventoº±±
±±º          ³ Change dos objetos (Componentes e Periodos Letivos).       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPA1 = Array com o change dos objetos da tela:			  ³±±
±±³			 ³	       1= Navegação entre os componetes.                  ³±±
±±³			 ³	       2= Navegação entre os Periodos Letivos	 		  ³±±
±±³			 ³	       3= Navegação entre os folder dos Modelos Curric.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110FCHANGE(nTipo)  

Local nPeri := 0
Local nY    := 0  
Local nX    := 0

If nTipo <= 1

	If nComponente > Len(aCurricular)
		Aadd(aCurricular,{"",{},{},"",{}})
		aCurricular[nComponente,_PER] := aClone(aPerAux)

		For nPeri:=1 to Len(aPerAux)
			AADD(aCurricular[nComponente,_DIS],{}) 
			For nY:=1 to Len(aModelos) // Por Item da Grade Curricular
				AADD(aCurricular[nComponente,_DIS,nPeri],{{},{}})  
				
				//Carrega aCols em branco.
				If aModelos[nY,2] == "1"	
					aCurricular[nComponente,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
				Else 
					aCurricular[nComponente,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])
				EndIF
	            
				//Carrega enchoice em branco.
				aCurricular[nComponente,_DIS,nPeri,nY,1]:= aClone(AC110FILENC("JI4",.F.))
	
			Next nY			
		Next nPeri

	EndIF
	aPeriodos    := aCurricular[nComponente,_PER]     
	nPeriodo     := 1 
	oPerLet:nAT  := 1
	For nX:=1 to Len(aPeriodos)
		If aPeriodos[nX,1]==hOK
			nPeriodo     := nX 
			oPerLet:nAT  := nX
		EndIf
	Next nX
	oPerLet:Refresh()     

EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110IniComºAutor  ³Cleber Souza		  º Data ³  01/16/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que inicializa os itens dos componentes da matriz.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPC1 = Proxima sequencia do componente.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110IniCom()
Local nTam := TamSX3("JI3_COMP")[1]
Local cSeq := "  "
Local nPos

If Alltrim(FunName())#"ACAA110
	Return("")
EndIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o objeto das Operacoes nao seja criado, envia a numera- ³
//³ cao do aEspecificacao.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCurricular) > 0 .and. ValType(oGetComp) <> "U"
	IF Empty(oGetComp:aCols[Len(oGetComp:aCols),1])
		nPos := If(Len(oGetComp:aCols)==1,1,Len(oGetComp:aCols)-1)
		cSeq := Soma1(oGetComp:aCols[nPos,1],nTam)
	Else
		cSeq := oGetComp:aCols[oGetComp:oBrowse:nAt,1]
	EndIF
Else
	cSeq := StrZero(1,nTam)
EndIF	

Return(cSeq)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110FILENC ºAutor  ³Cleber Souza        º Data ³  01/17/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina utilizada para pesquisar e preencher os dados da    º±±
±±º          ³ enchoice.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPL1 = Se TRUE indica que os dados foram encontrados.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPA1 = Array contendo os dados da enchoice.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110FILENC(cAlias,lAchou)
Local aDados := {}                                                       

//Pesquisa os campos em uso para edicao
SX3->(dbSetOrder(1))
SX3->(MsSeek(cAlias))
While SX3->(!Eof()) .and. SX3->X3_ARQUIVO == cAlias
   	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)    
		If lAchou                                      
	   		If SX3->X3_CONTEXT == "V"
		    	Aadd(aDados,CriaVar(AllTrim(SX3->X3_CAMPO)))
			Else                 
		    	Aadd(aDados,&(SX3->X3_CAMPO))                     
		    EndIf	
    	Else
	    	Aadd(aDados,CriaVar(AllTrim(SX3->X3_CAMPO)))
    	EndIf	                                       

    EndIf
	SX3->(dbSkip())
EndDo
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110GRVALLºAutor  ³Cleber Souza        º Data ³  01/19/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de gravação dos dados referente a Matriz Curricular.º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional.                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110GRVALL()  

Local nComp     := 0
Local nPeri     := 0
Local nDisA     := 0
Local nY        := 0  
Local nW        := 0
Local nPUsado   := 0

Local lSemVinc  := .F.

Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JI3_COMP" } )

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAS_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI5_CODGRP"})   

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMIN"}) 

Local lGrava	:= .F.
Local lGravou	:= .F.
Local nPos

For nComp:=1 to Len(oGetComp:aCols)
	lSemVinc  := .F.
	//Verifica se a linha esta deletada
	For nPeri:=1 to Len(aCurricular[nComp,_PER])
		//Verifica se a opção de disciplina sem vinculo por periodo letivo esta ativo.
		If nPeri==1 .and. aCurricular[nComp,_PER,nPeri,_OK] == hOK .AND. Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
			lSemVinc  := .T.
		EndIF
		
		If aCurricular[nComp,_PER,nPeri,_OK] == hOK .OR. lSemVinc
			
			cPerLet  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JI3_PERLET")[1] ),aCurricular[nComp,_PER,nPeri,_PERLET])
			cHabili  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JI3_HABILI")[1] ),aCurricular[nComp,_PER,nPeri,_HABILI])

			If !lSemVinc .OR. (lSemVinc .AND. Empty(cPerlet))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a tabela JI3 					     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JI3")
				dbSetOrder(1)
				If !dbSeek(xFilial("JI3")+JAH->JAH_CODIGO+cPerlet+cHabili+;
					oGetComp:aCols[nComp,1])
					RecLock("JI3",.T.)
					JI3->JI3_FILIAL   := xFilial("JI3")
					JI3->JI3_CODCUR    := JAH->JAH_CODIGO
					JI3->JI3_PERLET   := cPerlet
					JI3->JI3_HABILI   := cHabili
					JI3->JI3_COMP     := oGetComp:aCols[nComp,nPosComp]
				Else
					RecLock("JI3",.F.)
				EndIf
				
				For nW:=1 to Len(oGetComp:aHeader)
					If oGetComp:aHeader[nW,10]#"V"
						&("JI3->"+Alltrim(oGetComp:aHeader[nW,2])) := oGetComp:aCols[nComp,nW]
					EndIF
				Next nW
				
				MsUnlock()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o processo de gravação foi efetuado para alteração da legenda   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lGravou := .T.
				
			EndIf
			
			For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
				
				nPUsado      := IIF(lSemVinc,1,nPeri)
				lGrava       := .F.
				
				aModelos := aClone(aCurricular[nComp,_MOD])
				
				If !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMin]) .or. !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMax]) .or.;
					!Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMin]) .or. !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMax])
						lGrava := .T.
				EndIF
				
				if aModelos[nDisA,2]=="1" //Disciplina
					nPos := nPosDis
				else
					nPos := nPosAti
				endif
				
				//Verifica se foi informada a disciplina ou atividade caso exista apenas uma linha na folder ou se nao controla credito/carga
				if len(aCurricular[nComp,_DIS,nPUsado,nDisA,2]) == 1 .or. aModelos[nDisA,4] == "1" //1=NAO CONTROLA
					if !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,2,1,nPos]) //Se foi informada a Disciplina/Atividades
						lGrava := .T.
					endif
				endif
				
				If lGrava

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a tabela JI4 					     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("JI4")
					dbSetOrder(1)
					If !DbSeek(xFilial("JI4")+JAH->JAH_CODIGO+cPerLet+;
						cHabili+JI3->JI3_COMP+Substr(aModelos[nDisA,1],7,3))
						
						RecLock("JI4",.T.)
						JI4->JI4_FILIAL   := xFilial("JI4")
						JI4->JI4_CODCUR   := JAH->JAH_CODIGO
						JI4->JI4_PERLET   := cPerlet
						JI4->JI4_HABILI   := cHabili
						JI4->JI4_COMP     := oGetComp:aCols[nComp,nPosComp]
						JI4->JI4_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
					Else
						RecLock("JI4",.F.)
					EndIf
					
					JI4->JI4_CARMIN  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMin]
					JI4->JI4_CARMAX  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMax]
					JI4->JI4_CREMIN  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMin]
					JI4->JI4_CREMAX  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMax]
					
					MsUnlock()
					
					If aModelos[nDisA,2]=="1" //Disciplina
						
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
							
							If (lSemVinc .and. !Empty(cPerLet)) .or. !Empty(aCurricular[nComp,_PER,nPUsado,_PERLET])
								                                             
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Atualiza a tabela JAS 					     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								DbSelectArea("JAS")
								dbSetOrder(6)
								If !DbSeek(xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+;
									cHabili+JI3->JI3_COMP+Substr(aModelos[nDisA,1],7,3)+;
									aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis])
									
									RecLock("JAS",.T.)
									JAS->JAS_FILIAL   := xFilial("JAS")
									JAS->JAS_CODCUR   := JAH->JAH_CODIGO
									JAS->JAS_PERLET   := cPerlet
									JAS->JAS_HABILI   := cHabili
									JAS->JAS_COMP     := oGetComp:aCols[nComp,nPosComp]
									JAS->JAS_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
									JAS->JAS_CODDIS   := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis]
								Else
									RecLock("JAS",.F.)
								EndIF
									
								For nW:=1 to Len(aSavaHeader[DISCIPLINA])
									If aSavaHeader[DISCIPLINA][nW,10]#"V"
										/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Verifica se houve alteracao de disciplinas optativas para obrigatorias;³
										//³neste caso, sera necessario exibir uma msg. ao final da gravacao       ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
										If Alltrim(aSavaHeader[DISCIPLINA][nW,2]) == "JAS_TIPO" .And. JAS->JAS_TIPO == "2" .And. ;
											aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW] == "1"
											lAlterDis := .T.
										Endif                          
										                                                           
										
										/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Colocado validacao para nao subscrever os periodos das disciplinas sem ³
										//³associacao ao periodo       ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/										
										If Alltrim(aSavaHeader[DISCIPLINA][nW,2]) <> "JAS_PERLET" .and. ;
										 Alltrim(aSavaHeader[DISCIPLINA][nW,2]) <> "JAS_COMP" .and. ;
										 Alltrim(aSavaHeader[DISCIPLINA][nW,2]) <> "JAS_ITEMOD" .and.;
										 Alltrim(aSavaHeader[DISCIPLINA][nW,2]) <> "JAS_CODDIS" 
										 
										 	If Alltrim(aSavaHeader[DISCIPLINA][nW,2]) == "JAS_TIPO" .and. lSemVinc             
										        //se disciplina nao possui associacao ao periodo letivo, gravar como optativa nos periodos
									        	&("JAS->"+Alltrim(aSavaHeader[DISCIPLINA][nW,2])) := "2" //optativa
										
											Else
										
												&("JAS->"+Alltrim(aSavaHeader[DISCIPLINA][nW,2])) := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]
											EndIf	
										EndIf	
									EndIF
								Next nW
								MsUnlock()                                                                                     
								
							EndIF
							
						Next nY
					
					Else
					
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
							
							If (lSemVinc .and. !Empty(cPerLet)) .or. !Empty(aCurricular[nComp,_PER,nPUsado,_PERLET])
								
								If	!Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosAti])
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Atualiza a tabela JI5					     ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									DbSelectArea("JI5")
									dbSetOrder(1)
									If !DbSeek(xFilial("JI5")+JAH->JAH_CODIGO+cPerLet+;
										cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
										aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosAti])
										
										RecLock("JI5",.T.)
										JI5->JI5_FILIAL   := xFilial("JI5")
										JI5->JI5_CODCUR   := JAH->JAH_CODIGO
										JI5->JI5_PERLET   := cPerLet
										JI5->JI5_HABILI   := cHabili
										JI5->JI5_COMP     := oGetComp:aCols[nComp,nPosComp]
										JI5->JI5_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
										
									Else
										RecLock("JI5",.F.)
									EndIF
									
									For nW:=1 to Len(aSavaHeader[ATIVIDADE])
										If aSavaHeader[ATIVIDADE][nW,10]#"V"
											&("JI5->"+Alltrim(aSavaHeader[ATIVIDADE][nW,2])) := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]
										EndIF
									Next nW
									MsUnlock()
								EndIf
							EndIf
						Next nY
					
					EndIf
					
				EndIF
			Next nDisA
		EndIf
	Next nPeri
Next nComp          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se efetuou a gravação  e o curso nao estiver encerrado alterar o status do curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGravou .And. JAH->JAH_STATUS <> '2'
	If Reclock("JAH",.F.)
		JAH->JAH_STATUS := '1'
		JAH->( MsUnlock() )
	EndIf
EndIf	

If lAlterDis
	MsgAlert(STR0124) //"Houve disciplinas que estavam como optativas e foram alteradas para obrigatorias. Sera necessario acessar a rotina de grade de aulas, localizar as turmas deste curso vigente e, com a opção 'Alterar', confirmar a tela para que as alterações sejam atualizadas nos alunos matriculados."
Endif

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VALMATºAutor  ³Cleber Souza        º Data ³  01/18/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de validação dos dados digitados nas pastas de      º±±
±±º          ³ modelo curricular referente a disciplinas e atividades.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = Retorno TRUE validação OK.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110VALMAT()
Local lRet        :=.T.
Local nComp       := 0
Local nPeri       := 0
Local nDisA       := 0
Local nY          := 0 
Local nX          := 0 
Local nDel        := 0             
Local lEncOK      := .T.
Local lGetOk      := .T.
Local nQtdDis     := 0
Local cDisciplina := ""

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAS_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI5_CODGRP"})   
Local nPosDisA  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JI3_CODDIS"})

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMIN"}) 
Local nPosTipo  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAS_TIPO"})

Local nPosMax 	:= 0
Local nPosMin 	:= 0                            
Local nPosMod	:= 0                                
Local nCargPer	:= 0				//Carga total dos períodos letivos                           
Local aTotCarga	:= {}				//Carga das disciplinas
Local nCargCur	:= 0				//Carga total para o curso                             
Local nCargaCP	:= Posicione("JAF",6,xFilial("JAF")+"1"+JAH->JAH_CURSO,"JAF_CARGA")	//Carga horária do curso padrão
Local cPerHab	:= ""				//Armazena o conteudo do periodo letivo mais habilitacao para a totalização correta dos periodos
Local nPosCarg  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAS_CARGA"})     
Local cMsg		:= ""				//Mensagem de Alerta que será exibida ao operador
Local nCompVLD	:= 0				// Codigo do Componente que sera validado no Tudo OK
Local lDisAti   := .F.

//Verifica se existem disciplinas para os componentes informados
For nComp:=1 to Len(aCurricular)

	aModelos := aClone(aCurricular[nComp,_MOD])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Em alguma situação a aCurricular ficou inferior a aCols do objeto de componentes provocando array out of bounds³
	//³esta situação não deveria ocorrer mas não conseguimos ainda identificar	                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nComp <= Len(oGetComp:aCols)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa todos os períodos letivos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nPeri:=1 To Len(aCurricular[nComp,_PER])

			If aCurricular[nComp,_PER,nPeri,_OK] == hOK

   				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somando carga horaria odos letivos mais habilitação o primeiro e desprezado pq e sem associação ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    			If nPeri<>1 .And. cPerHab <> aCurricular[nComp,_PER,nPeri,2]+aCurricular[nComp,_PER,nPeri,4] 
   					cPerHab 	:= aCurricular[nComp,_PER,nPeri,2]+aCurricular[nComp,_PER,nPeri,4]
					nCargPer 	:= aCurricular[nComp,_PER,nPeri,6]
				EndIf	
				
				lDisAti := .F.
				aTotCarga	:= {}
				Aadd (aTotCarga, {0,0})

				For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])

					If aModelos[nDisA,2]=="1" //Disciplina

						//Soma a carga horaria total das disciplinas
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPeri,nDisA,2])
							If !Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosDis])
								lDisAti := .T.
							   	nCargCur    += aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosCarg]
							EndIf
						Next nY
						
  						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Somando carga horária das disciplinas exceto para o periodo sem associacao   ³
						//³Somatoria para TODOS os componentes contidos no mesmo Periodo Letivo		   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
						For nX:=1 to Len(aCurricular)
							For nY:=1 to Len(aCurricular[nX,_DIS,nPeri,nDisA,2])
								If !Empty(aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosDis])
									If nPeri<>1
					 					If aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosTipo] == "1" //Disciplina Obrigatoria
											aTotCarga[1,1] += aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosCarg]
										Else                                                                                                              
											aTotCarga[1,2] += aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosCarg]
										Endif					
									EndIf
								EndIf
							Next nY
						Next nX
																			
						
					ElseIf aModelos[nDisA,2]=="2" //Atividades
						
						//Verifica se existe alguma atividade informada para o componente
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPeri,nDisA,2])
							If !Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti])
								lDisAti := .T.
							EndIf
						Next nY
						
					EndIf
				Next nDisA

				If !lDisAti
					MsgAlert(STR0133+aCurricular[nComp,_COM]+".")//"Não existem disciplinas ou atividades informadas para o componente "###"."
					Return(.F.)
				EndIf	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valida o cálculo de cargas horarias por período letivo x disciplinas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nPeri <> 1
					If aTotCarga[1,1] > nCargPer
						Aviso( STR0035, STR0125	, {"Ok"} )	//"Atenção!"###"A carga horária das Disciplinas Obrigatórias excedem a carga horária total do Período Letivo."				
						Return(.F.)
					ElseIf (aTotCarga[1,1] + aTotCarga[1,2]) < nCargPer
						MsgAlert(STR0106 + " - " + aCurricular[nComp,_PER,nPeri,3] ) // "Carga horária total das disciplinas está diferente da carga horaria total do periodo letivo."
						Return(.F.)
					EndIf
				EndIf
			EndIf
		Next nPeri
		
	EndIf
Next nComp
                        
If !lDisAti
	MsgAlert(STR0108) //"Existem Componentes que não possuem disciplinas ou atividades informadas !"
	lRet := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Critica cargas horarias para o curso                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
If nCargCur <> nCargaCP 
	//"Atenção"  
	//"A carga horaria das disciplinas esta diferente da carga horaria total do curso."
	//"Carga horária do curso: "
	//"Total de carga horaria das disciplinas: "
	//"Deseja continuar?"
	//"Sim" "Não"                                                                                                                                              
    cMsg := STR0116 + Chr(10)
    cMsg += " - "+STR0118 + AllTrim(Str(nCargaCP))+ Chr(10)
    cMsg += " - "+STR0117 + AllTrim(Str(nCargCur)) + Chr(10)
    cMsg += STR0121 + Chr(10) + ""
	If Aviso(STR0035,cMsg,{STR0119,STR0120}) == 2
		lRet := .F.
	EndIf	
EndIf
	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC110DupMC ³Autora ³ Aline Correa do Vale ³ Data ³ 21/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a copia da matriz curricular para o curso vigente    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Solange   ³        ³      ³Ao replicar gerava erro de chave primária   ³±±
±±³          ³        ³      ³e nao obedecias as inf. alteradas na tela   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC110DupMC(cCurOri,aHeadJAR,aColsJAR,cCurNew)

Local aArea			:= GetArea()
Local aHeadJI3		:= {}
Local aHeadJI4		:= {}
Local aHeadJAS		:= {}
Local aHeadJI5		:= {}
Local aColsJI3		:= {}
Local aColsJI4		:= {}
Local aColsJAS		:= {}
Local aColsJI5		:= {}

Local nUsado		:= 0
Local nX			:= 0
Local nY			:= 0
Local nPosPerLet 	:= 0 
Local nPosHabili 	:= 0 
Local nPeriodo		:= 0
Local nDelete		:= 0

Default cCurOri		:= JAH->JAH_CODIGO
Default cCurNew		:= M->JAH_CODIGO
Default aHeadJAR	:= aClone(aHeader)
Default aColsJAR    := aClone(aCols)

nPosPerLet 	:= Ascan( aHeadJAR, { |x| Alltrim(x[2])=="JAR_PERLET" } )
nPosHabili 	:= Ascan( aHeadJAR, { |x| Alltrim(x[2])=="JAR_HABILI" } )
nDelete		:= Len(aHeadJAR)+1

CursorWait()

aHeadJI3 	:= aClone(MontaHeader("JI3"))
aHeadJI4 	:= aClone(MontaHeader("JI4"))
aHeadJAS 	:= aClone(MontaHeader("JAS"))
aHeadJI5 	:= aClone(MontaHeader("JI5"))
nUsado 		:= Len( aHeadJI3 )

//Esta rotina já está sendo chamada de uma transação por isso nao inserimos o begin e end transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao dos componentes do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aHeadJI3) > 0

	DbSelectArea( "JI3" )
	DbSetOrder( 1 )
	If DbSeek( xFilial( "JI3" ) + cCurOri ) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
		While JI3->(!EOF()) .and. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial( "JI3" )+cCurOri
			//So replicar para a JAR os dados que ficaram na array de periodos letivos pois o usuario poderá deletar informações
			nPeriodo := Ascan( aColsJAR, { |x| x[nPosPerLet]+x[nPosHabili] == JI3->JI3_PERLET+JI3->JI3_HABILI })
			If nPeriodo > 0 .And. !aColsJAR[nPeriodo][nDelete]
				Aadd(aColsJI3,Array(nUsado+1))	
				For nX := 1 To nUsado
					If (aHeadJI3[nX,10]<>"V")
						If AllTrim(aHeadJI3[nX,2]) == "JI3_CODCUR"
							aColsJI3[Len(aColsJI3)][nX] := cCurNew
						Else
							aColsJI3[Len(aColsJI3)][nX] := JI3->(FieldGet(FieldPos(aHeadJI3[nX,2])))
						EndIf
					Else              
						aColsJI3[Len(aColsJI3)][nX] := CriaVar(aHeadJI3[nX,2],.T.)
					EndIf
				Next nX
			EndIf	
			aColsJI3[Len(aColsJI3)][nUsado+1] 	:= .F.
			DbSelectArea( "JI3" )
			DbSkip()
		End
	Endif
	
	For nX := 1 To Len(aColsJI3) 
		//CHAVE UNICA: JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
		If !DbSeek( xFilial( "JI3" ) + GDFieldGet("JI3_CODCUR" ,nX,aHeadJI3,aColsJI3) + GDFieldGet("JI3_PERLET",nX,aHeadJI3,aColsJI3) + GDFieldGet("JI3_HABILI",nX,aHeadJI3,aColsJI3) + GDFieldGet("JI3_COMP"  ,nX,aHeadJI3,aColsJI3))
			RecLock("JI3",.T.)
			For nY := 1 To Len(aHeadJI3)
				If aHeadJI3[nY][10] <> "V"
					JI3->(FieldPut(FieldPos(aHeadJI3[nY][2]),aColsJI3[nX][nY]))
				EndIf
			Next nY
			JI3->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao dos componentes do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJI4) > 0

	DbSelectArea( "JI4" )
	DbSetOrder( 1 )
	nUsado := Len( aHeadJI4 )
	If DbSeek( xFilial( "JI4" ) + cCurOri ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
		While JI4->(!EOF()) .and. JI4->JI4_FILIAL+JI4->JI4_CODCUR == xFilial( "JI4" )+cCurOri 
			//So replicar para a JAR os dados que ficaram na array de periodos letivos pois o usuario poderá deletar informações
			nPeriodo := Ascan( aColsJAR, { |x| x[nPosPerLet]+x[nPosHabili] == JI4->JI4_PERLET+JI4->JI4_HABILI })
			If nPeriodo > 0 .And. !aColsJAR[nPeriodo][nDelete]
				Aadd(aColsJI4,Array(nUsado+1))
				For nX := 1 To nUsado
					If (aHeadJI4[nX,10]<>"V")
						If AllTrim(aHeadJI4[nX,2]) == "JI4_CODCUR"
							aColsJI4[Len(aColsJI4)][nX] := cCurNew
						Else
							aColsJI4[Len(aColsJI4)][nX] := JI4->(FieldGet(FieldPos(aHeadJI4[nX,2])))
						EndIf	
					Else
						aColsJI4[Len(aColsJI4)][nX] := CriaVar(aHeadJI4[nX,2],.T.)
					EndIf
				Next nX
				aColsJI4[Len(aColsJI4)][nUsado+1] 	:= .F.
			EndIf
			DbSelectArea( "JI4" )
			DbSkip()
		End
	Endif
	
	For nX := 1 To Len(aColsJI4)
		//CHAVE UNICA: JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
		If !DbSeek( xFilial( "JI4" ) + GDFieldGet("JI4_CODCUR" ,nX,aHeadJI4,aColsJI4) + GDFieldGet("JI4_PERLET",nX,aHeadJI4,aColsJI4) + GDFieldGet("JI4_HABILI",nX,aHeadJI4,aColsJI4) + GDFieldGet("JI4_COMP"  ,nX,aHeadJI4,aColsJI4) + GDFieldGet("JI4_ITEMOD",nX,aHeadJI4,aColsJI4))
			RecLock("JI4",.T.)
			For nY := 1 To Len(aHeadJI4)
				If aHeadJI4[nY][10] <> "V"
					JI4->(FieldPut(FieldPos(aHeadJI4[nY][2]),aColsJI4[nX][nY]))
				EndIf
			Next nY
			JI4->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao das disciplinas do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJAS) > 0

	DbSelectArea( "JAS" )
	DbSetOrder( 6 ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP+JAS_ITEMOD+JAS_CODDIS
	nUsado := Len( aHeadJAS )
	If DbSeek( xFilial( "JAS" ) + cCurOri )
		While JAS->(!EOF()) .and. JAS->JAS_FILIAL+JAS->JAS_CODCUR == xFilial( "JAS" )+cCurOri
			nPeriodo := Ascan( aColsJAR, { |x| x[nPosPerLet]+x[nPosHabili] == JAS->JAS_PERLET+JAS->JAS_HABILI })
			If nPeriodo > 0 .And. !aColsJAR[nPeriodo][nDelete]
				Aadd(aColsJAS,Array(nUsado+1))	
				For nX := 1 To nUsado
					If (aHeadJAS[nX,10]<>"V")
						If AllTrim(aHeadJAS[nX,2]) == "JAS_CODCUR"
							aColsJAS[Len(aColsJAS)][nX] := cCurNew						
						Else
							aColsJAS[Len(aColsJAS)][nX] := JAS->(FieldGet(FieldPos(aHeadJAS[nX,2])))
						EndIf	
					Else
						aColsJAS[Len(aColsJAS)][nX] := CriaVar(aHeadJAS[nX,2],.T.)
					EndIf
				Next nX
				aColsJAS[Len(aColsJAS)][nUsado+1] 	:= .F.
			EndIf	
			DbSelectArea( "JAS" )
			DbSkip()
		End
	Endif

	For nX := 1 To Len(aColsJAS)
		//CHAVE UNICA: JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP+JAS_ITEMOD+JAS_CODDIS
		If !DbSeek( xFilial( "JAS" ) + GDFieldGet("JAS_CODCUR" ,nX,aHeadJAS,aColsJAS) + GDFieldGet("JAS_PERLET",nX,aHeadJAS,aColsJAS) + GDFieldGet("JAS_HABILI",nX,aHeadJAS,aColsJAS) + GDFieldGet("JAS_COMP",nX,aHeadJAS,aColsJAS) + GDFieldGet("JAS_ITEMOD",nX,aHeadJAS,aColsJAS) + GDFieldGet("JAS_CODDIS",nX,aHeadJAS,aColsJAS) )
			RecLock("JAS",.T.)			
			For nY := 1 To Len(aHeadJAS)
				If aHeadJAS[nY][10] <> "V"
					JAS->(FieldPut(FieldPos(aHeadJAS[nY][2]),aColsJAS[nX][nY]))
				EndIf
			Next nY
			JAS->(MsUnLock())
		EndIf	
	Next nX
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao das disciplinas do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJI5) > 0

	DbSelectArea( "JI5" )
	DbSetOrder( 1 )
	nUsado := Len( aHeadJI5 )
	If DbSeek( xFilial( "JI5" ) + cCurOri ) //JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP+JI5_ITEMOD+JI5_CODGRP
		While JI5->(!EOF()) .and. JI5->JI5_FILIAL+JI5->JI5_CODCUR == xFilial( "JI5" )+cCurOri
			nPeriodo := Ascan( aColsJAR, { |x| x[nPosPerLet]+x[nPosHabili] == JI5->JI5_PERLET+JI5->JI5_HABILI })
			If nPeriodo > 0 .And. !aColsJAR[nPeriodo][nDelete]
				Aadd(aColsJI5,Array(nUsado+1))	
				For nX := 1 To nUsado
					If (aHeadJI5[nX,10]<>"V")
						If AllTrim(aHeadJI5[nX,2]) == "JI5_CODCUR"
							aColsJI5[Len(aColsJI5)][nX] := cCurNew					
						Else	
							aColsJI5[Len(aColsJI5)][nX] := JI5->(FieldGet(FieldPos(aHeadJI5[nX,2])))
						EndIf						
					Else              
						aColsJI5[Len(aColsJI5)][nX] := CriaVar(aHeadJI5[nX,2],.T.)
					EndIf
				Next nX
				aColsJI5[Len(aColsJI5)][nUsado+1] 	:= .F.
			EndIf
			DbSelectArea( "JI5" )
			DbSkip()
		End
	Endif
	
	For nX := 1 To Len(aColsJI5)
		//CHAVE UNICA: JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP+JI5_ITEMOD+JI5_CODGRP
		If !DbSeek( xFilial( "JI5" ) + GDFieldGet("JI5_CODCUR",nX,aHeadJI5,aColsJI5) + GDFieldGet("JI5_PERLET",nX,aHeadJI5,aColsJI5) + GDFieldGet("JI5_HABILI",nX,aHeadJI5,aColsJI5) + GDFieldGet("JI5_COMP",nX,aHeadJI5,aColsJI5) + GDFieldGet("JI5_ITEMOD",nX,aHeadJI5,aColsJI5) + GDFieldGet("JI5_CODGRP",nX,aHeadJI5,aColsJI5))
			RecLock("JI5",.T.)
			For nY := 1 To Len(aHeadJI5)
				If aHeadJI5[nY][10] <> "V"
					JI5->(FieldPut(FieldPos(aHeadJI5[nY][2]),aColsJI5[nX][nY]))
				EndIf
			Next nY
			JI5->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

CursorArrow()
	
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MontaHeader³Autora ³ Aline Correa         ³ Data ³ 06/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao do aHeader para utilização na GetDados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaHeader(Expc1)			                              ³±±
±±³          | Expc1 - Alias para criacao                                 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaHeader(cAlias)
Local aCabecalho := {}	//Conteúdo do aHeader

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)

While !Eof() .And. (X3_ARQUIVO == cAlias)
	
	Aadd(aCabecalho,{Trim(X3_TITULO)	,;
		              AllTrim(X3_CAMPO)	,;
					  X3_PICTURE		,;
					  X3_TAMANHO		,;
					  X3_DECIMAL		,;
					  X3_VALID			,;
					  X3_USADO			,;
					  X3_TIPO			,;
					  X3_ARQUIVO		,;
					  X3_CONTEXT} )
	
	DbSkip()
	
Enddo

Return(aCabecalho)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |AC110DCur ³ Autor ³ Alberto Deviciente    ³ Data ³ 28/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alimenta o campo virtual JAH_DCURSO                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC110DCur()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ InitBRW do campo JAH_DCURSO                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC110DCur()
local cRet	:= ""

cRet := Posicione("JAF",1,JAH->JAH_FILIAL+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESC")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A110InfObr  ºAutora ³Solange Zanardi     º Data ³  08/02/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Regrava o campo de obrigatoriedade do aInfo pois a Lib tem  º±±
±±º          ³problemas para esta verificação                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A110InfObr(oGet)
Local nFor	:= 0

For nFor := 1 To Len(oGet:aHeader)
	oGet:aInfo[nFor,8] := x3Obrigat(oGet:aHeader[nFor,2])
Next nFor

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AcVldObrig³Autora ³ Solange Zanardi       ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se os campos obrigatorios estao preenchidos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcVldObrig(aHeader,aCols,nPos,nComp)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcVldObrig(aHeader,aCols,nPos,nComp)
Local nX   	:= 0
Local lRet 	:= .T.
             
For nX := 1 To Len( aHeader )
	If X3Obrigat( Alltrim(aHeader[nX][2]) ) .And. Empty( aCols[nPos][nX] )
		Help("",1,"OBRIGAT",,"(as) relacionada(as) ao componente "+StrTran(Str(nComp,3)," ","0"),4,0) //str0115
		lRet := .F.
		Exit
	EndIf          
Next nX

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A110AtuCrg º Autor ³Tiago Bandeira      º Data ³  10/07/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Faz a atualizacao da carga horaria do curso vigente,        º±±
±±º          ³de acordo com as cargas informadas nos periodos letivos.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºParametro ³nInd - Indica qual e a linha do aCols que esta sendo        º±±
±±º          ³validada no momento.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110ATUCRG(nInd)

Local lRet         := .T.
Local lFirst       := .T.
Local cAnoLet      := ""
Local cPerlet      := "" 
Local cHabili      := ""
Local nTotalCrgPer := 0                 	// Soma total de horas da carga horaria no periodo letivo
Local nTotalCrgCur := 0                 	// Soma total de horas da carga horaria do curso
Local nPosCarga    := 0                 	// Guarda a posicao do campo carga no aHeader
Local nPosPerLet   := 0                 	// Guarda a posicao do campo Periodo Letivo no aHeader
Local nPosHabili   := 0						// Guarda a posicao do campo Habilitação no aHeader
Local aAreaJAS     := Getarea("JAS")    	// Salva ambiente do arquivo JAS
Local aAreaJAR     := Getarea("JAR")    	// Salva ambiente do arquivo JAS


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta sendo chamada de um tela com um aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Type("aCols") == 'A')	

	nPosCarga  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CARGA" } )
	nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_PERLET"} )	
	nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_HABILI" } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a carga do periodo letivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")
	dbSetOrder(1)
	
	MsSeek(xFilial("JAS")+JAH->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili])
	
	While !JAS->(Eof()) .And. (JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI) == xFilial("JAH")+JAH->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili])
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a soma das cargas horarias de apenas um periodo letivo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAS->JAS_CARGA > 0 
		     nTotalCrgPer += JAS->JAS_CARGA			
		EndIf
		
		dbSkip()			
	Enddo
	
	dbSelectArea("JAR")
	dbSetOrder(1)
	
	MsSeek(xFilial("JAR")+JAH->JAH_CODIGO+aCols[nInd,nPosPerLet]+aCols[nInd,nPosHabili])
	
	RecLock("JAR",.F.)
	JAR->JAR_CARGA := nTotalCrgPer
	JAR->(MsUnlock())
							
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a carga horaria do curso vigente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->(MsSeek(xFilial("JAR")+JAH->JAH_CODIGO))
	cAnolet := JAR->JAR_ANOLET
	cPerlet := JAR->JAR_PERLET
	cHabili := JAR->JAR_HABILI
	
	While !JAR->(Eof()) .And. (JAR->JAR_FILIAL+JAR->JAR_CODCUR == xFilial("JAR")+JAH->JAH_CODIGO)
		
		If !lFirst
			If cAnolet+cPerlet <> JAR->(JAR_ANOLET+JAR_PERLET)
				cAnolet:= JAR->JAR_ANOLET
				cPerlet:= JAR->JAR_PERLET
				cHabili:= JAR->JAR_HABILI
				lFirst := .T.
			Else
				If cHabili == JAR->JAR_HABILI
					lFirst := .T.
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a soma das cargas horarias de todos os periodos letivos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAR->JAR_CARGA > 0 .and. lFirst
			lFirst := .F.
			nTotalCrgCur += JAR->JAR_CARGA
		EndIf
			
		JAR->(dbSkip())
	End
	
	RecLock("JAH")
	JAH->JAH_CARGA := nTotalCrgCur
	JAH->(MsUnlock())
	
Else
	MsgAlert("Não foi possível atualizar a carga horária do curso vigente.")
	lRet := .F.
EndIf

RestArea(aAreaJAR)
RestArea(aAreaJAS)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A110VLDPER º Autor ³Tiago Bandeira      º Data ³  11/07/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Faz a validacao no campo periodo letivo (JAR_PERLET),       º±±
±±º          ³permitindo a sua mudanca de valor apenas quanto nao         º±±
±±º          ³existe alunos matriculados.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³ SX3                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110VLDPER()


Local lRet         := .T.
Local cArqTrb      := CriaTrab(,.F.)
Local nPeriodo     := Val(&(ReadVar()))	// Valor digitado no Periodo Letivo - aCols
Local nLimiteMim   := 0						// Limite minimo para o valor do periodo letivo
Local nLimiteMax   := 100  					// Limite maximo para o valor do periodo letivo
Local lTemVinculo  := .F.					// Indica se existe ou nao algum vinculo no arquivo
Local nPosCodDis   := 0                 	// Guarda a posicao do campo Codigo da Disciplina no aHeader
Local nPosPerLet   := 0                 	// Guarda a posicao do campo Periodo Letivo no aHeader


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se o valor esta dentro do limite maximo e minimo para o periodo letivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1))
JAR->(MsSeek(xFilial("JAR")+JAH_CODIGO))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o valor do limite minimo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLimiteMim := Val(JAR->JAR_PERLET)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o valor do limite maximo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JAR->(!EOF()) .And. xFilial("JAR")+JAH->JAH_CODIGO == xFilial("JAR")+JAR->JAR_CODCUR
	nLimiteMax := Val(JAR->JAR_PERLET)
	JAR->(dbSkip())
EndDo

If (nPeriodo < nLimiteMim .Or. nPeriodo > nLimiteMax)
	lRet := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O período letivo informado não é válido. |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgAlert("O período letivo informado não é válido.")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a busca no arquivo JBE - Alocacao do Aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCodDis  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_CODDIS"} )
nPosPerLet  := aScan( aHeader, { |x| Alltrim(x[2])=="JAS_PERLET"} )

cQuery := "select count(*) QUANT "
cQuery += "  from "+RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JBE_CODCUR = '"+JAH->JAH_CODIGO+"' "
cQuery += "   and JBE_PERLET = '"+aCols[N,nPosPerLet]+"' "
cQuery += "   and D_E_L_E_T_ != '*' "		

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "REC", "N", 10, 0 )
lTemVinculo := (cArqTrb)->QUANT == 0
(cArqTrb)->( dbCloseArea() )

If lRet	
	If lTemVinculo  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a busca no arquivo JBL - Itens da Grade de Aulas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "select count(*) QUANT "
		cQuery += "  from "+RetSQLName("JBL")+" JBL "
		cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
		cQuery += "   and JBL_CODCUR = '"+aCols[N,nPosCodDis]+"' "
		cQuery += "   and JBL_CODCUR = '"+JAH->JAH_CODIGO+"' "
		cQuery += "   and JBL_PERLET = '"+aCols[N,nPosPerLet]+"' "
		cQuery += "   and D_E_L_E_T_ != '*' "		
		
		cArqTrb      := CriaTrab(,.F.)
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "REC", "N", 10, 0 )
		lTemVinculo := (cArqTrb)->QUANT == 0
		(cArqTrb)->( dbCloseArea() )    
	 	
		If (lTemVinculo)
	            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a busca no arquivo JC7 - Itens Alocacao do Aluno ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "select count(*) QUANT "
			cQuery += "  from "+RetSQLName("JC7")+" JC7 "
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
			cQuery += "   and JC7_CODCUR = '"+aCols[N,nPosCodDis]+"' "
			cQuery += "   and JC7_CODCUR = '"+JAH->JAH_CODIGO+"' "
			cQuery += "   and JC7_PERLET = '"+aCols[N,nPosPerLet]+"' "
			cQuery += "   and D_E_L_E_T_ != '*' "		
			
			cArqTrb      := CriaTrab(,.F.)
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
			TCSetField( cArqTrb, "REC", "N", 10, 0 )
			lTemVinculo := (cArqTrb)->QUANT == 0
			(cArqTrb)->( dbCloseArea() )
			
			If !(lTemVinculo)
				lRet := .F.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Não foi possível alterar o campo Período Letivo, pois existe uma referência para o mesmo no cadastro de itens de alocação do aluno. |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 MsgAlert("Não foi possível alterar o campo Período Letivo, pois existe uma referência para o mesmo no cadastro de itens de alocação do aluno.")
			EndIf
					
		Else
			lRet := .F.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Não foi possível alterar o campo Período Letivo, pois existe uma referência para o mesmo no cadastro de itens da grade de aulas. |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 MsgAlert("Não foi possível alterar o campo Período Letivo, pois já existe uma referência para o mesmo no cadastro de itens da grade de aulas.")
		EndIf
		
		
	Else	
		lRet := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Não foi possível alterar o campo Período Letivo, pois existe uma referência para o mesmo no cadastro de alocacao do aluno. |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 MsgAlert("Não foi possível alterar o campo Período Letivo, pois existe uma referência para o mesmo no cadastro de alocacao do aluno.")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Depois de um dbCloseArea ative outra area qualquer³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAH")

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A110ALTCRG º Autor ³Tiago Bandeira      º Data ³  12/07/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcao chamada pelo trigger do campo JAS_CARGA, para obter  º±±
±±º          ³o valor da carga horaria do periodo letivo.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³ SX7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110ALTCRG()

Local nRet       := 0
Local aAreaJAR   := getArea("JAR")

dbSelectArea("JAR")
dbSetOrder(1)

If (Type("aCols") == 'A')
	If (JAR->(MsSeek(xFilial("JAR")+JAH->JAH_CODIGO+aCols[N,GDFieldPos("JAS_PERLET")])))
		nRet := JAR->JAR_CARGA	
	EndIf
EndIf

RestArea(aAreaJAR)

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110VldVrºAutor  ³Rafael Rodrigues    º Data ³ 14/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo JAR_VERSAO                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac110VldVr()
Local lRet		:= .T.
Local cVersao	:= &(ReadVar())
Local cDiscip	:= ""

JAF->( dbSetOrder(1) )
if JAF->( !dbSeek( xFilial("JAF")+M->JAH_CURSO+cVersao ) )
	Aviso("Problema", "A versão digitada não existe no curso vinculado a este curso vigente."+Chr(13)+Chr(10)+"Reveja a versão que deseja utilizar.", {"Ok"} )
	lRet := .F.
else
	aAux := ACTstVer( {{ M->JAH_CODIGO, GDFieldGet("JAR_PERLET"), GDFieldGet("JAR_HABILI") }}, cVersao )
	if !Empty( aAux )
		aEval( aAux[1,4], {|x| cDiscip += "  "+Alltrim( x[1] ) + " - " + Alltrim(Posicione("JAE",1,xFilial("JAE")+x[1],"JAE_DESC")) + Chr(13)+Chr(10) } )
		Aviso("Problema", "Esta versão não pode ser utilizada pois eliminaria da grade uma ou mais disciplinas que já possuem apontamento de notas ou faltas."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"As disciplinas são:"+Chr(13)+Chr(10)+cDiscip, {"Ok"}, 3 )
		lRet := .F.
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110AssisºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Assistente de Atualização de Periodos.                      º±±
±±º          ³Atualiza a data inicial e final do periodo letivo, a data   º±±
±±º          ³inicial e final de matricula e o Calendario Academico.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA110                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC110Assis()
Local oGrp1,oGrp2,oGrp3,oUnidFil,oTurnoFil,oAnoFil,oPeriodFil,oPerLetFil,oGrupoFil
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local aCalend       := {}
Local cAnoFil		:= Space(TamSx3("JAR_ANOLET")[1])
Local cPeriodFil	:= Space(TamSx3("JAR_PERIOD")[1])
Local cDescFil		:= Space(TamSx3("JAF_DESC")[1])
Local cGrupoFil		:= Space(TamSx3("JAH_GRUPO")[1])
Local cUnidFil		:= Space(TamSx3("JAH_UNIDAD")[1])
Local cTurnoFil		:= Space(TamSx3("JAH_TURNO")[1])
Local cPerLetFil	:= Space(TamSx3("JBK_PERLET")[1])
Local cCursoFil		:= Space(TamSx3("JAF_COD")[1])
Local cCalend		:= Space(TamSx3("JAR_CALACA")[1])
Local aCurPad		:= {}
Local dDt1Per       := cTod( Space(8) )
Local dDt2Per       := cTod( Space(8) )
Local dDt1Mat       := cTod( Space(8) )
Local dDt2Mat       := cTod( Space(8) )

Private aCurVig		:= {}
Private oWizard
Private oDt1Per
Private oDt2per
Private oDt1Mat
Private oDt2Mat
Private lChk        := .F. //Guarda o valor do objeto - marca todos os cursos
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oCursoFil
Private oCalend


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Primeiro painel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard := APWizard():New( "Assistente de atualização de períodos de aulas"/*<chTitle>*/, ""/*<chMsg>*/, "Atualização de Períodos"/*<cTitle>*/, "O assistente irá auxiliá-lo no processo de atualização de período de aulas."/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Segundo painel ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel( "Cursos para atualização"/*<chTitle>*/, "Passo 01 - Filtre os cursos que serão atualizados, e clique em <Avançar>"/*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| Ac110ValDt(cAnoFil, cPeriodFil, cPerLetFil) .and. AC110FiCal(@oCalend, cAnoFil, cPeriodFil, @aCalend)}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

    //------- Filtros -------------------------------------
	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := " Filtros "
	oGrp1:nLeft := 0
	oGrp1:nTop := 0
	oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp1:nHeight := 100
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.

	TSay():New( 05/*<nRow>*/, 007/*<nCol>*/, {|| "Ano/Período" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 05/*<nRow>*/, 056/*<nCol>*/, {|| "Grupo" }			/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 05/*<nRow>*/, 140/*<nCol>*/, {|| "Unidade" }		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {|| "Turno" }			/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 25/*<nRow>*/, 100/*<nCol>*/, {|| "Per.Letivo" }		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 25/*<nRow>*/, 140/*<nCol>*/, {|| "Curso padrão" }	   		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	//ANO
	oAnoFil := TGET():Create(oWizard:oMPanel[2])
	oAnoFil:cName := "oAnoFil"
	oAnoFil:nLeft := 14
	oAnoFil:nTop := 24
	oAnoFil:nWidth := 32
	oAnoFil:nHeight := 21
	oAnoFil:lShowHint := .F.
	oAnoFil:lReadOnly := .F.
	oAnoFil:Align := 0
	oAnoFil:cVariable := "cAnoFil"
	oAnoFil:bSetGet := {|u| If(PCount()>0,cAnoFil:=u,cAnoFil) }
	oAnoFil:lVisibleControl := .T.
	oAnoFil:lPassword := .F.
	oAnoFil:lHasButton := .F.
	oAnoFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }
	
	//PERIODO
	oPeriodFil := TGET():Create(oWizard:oMPanel[2])
	oPeriodFil:cName := "oPeriodFil"
	oPeriodFil:nLeft := 66
	oPeriodFil:nTop := 24
	oPeriodFil:nWidth := 24
	oPeriodFil:nHeight := 21
	oPeriodFil:lShowHint := .F.
	oPeriodFil:lReadOnly := .F.
	oPeriodFil:Align := 0
	oPeriodFil:cVariable := "cPeriodFil"
	oPeriodFil:bSetGet := {|u| If(PCount()>0,cPeriodFil:=u,cPeriodFil) }
	oPeriodFil:lVisibleControl := .T.
	oPeriodFil:lPassword := .F.
	oPeriodFil:lHasButton := .F.
 	oPeriodFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }
	oPeriodFil:bWhen := {|| !Empty(cAnoFil)}

	//GRUPO
	oGrupoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 112
	oGrupoFil:nTop := 24
	oGrupoFil:nWidth := 150
	oGrupoFil:nHeight := 21
	oGrupoFil:lShowHint := .F.                                                                                                                                             
	oGrupoFil:lReadOnly := .F.
	oGrupoFil:Align := 0
	oGrupoFil:cVariable := "cGrupoFil"
	oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
	oGrupoFil:lVisibleControl := .T.
	oGrupoFil:aItems := aGrupos
	oGrupoFil:nAt := 0
	oGrupoFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }
	oGrupoFil:bWhen := {|| !Empty(cAnoFil) .and. !Empty(cPeriodFil) }
	
	//UNIDADE
	oUnidFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oUnidFil:cName := "oUnidFil"
	oUnidFil:nLeft := 281
	oUnidFil:nTop := 24
	oUnidFil:nWidth := 235
	oUnidFil:nHeight := 21
	oUnidFil:lShowHint := .F.
	oUnidFil:lReadOnly := .F.
	oUnidFil:Align := 0
	oUnidFil:cVariable := "cUnidFil"
	oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
	oUnidFil:lVisibleControl := .T.
	oUnidFil:aItems := aUnidades
	oUnidFil:nAt := 0
	oUnidFil:bWhen := {|| !Empty(cAnoFil) .and. !Empty(cPeriodFil) }
	oUnidFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }

	//TURNO
	oTurnoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oTurnoFil:cName := "oTurnoFil"
	oTurnoFil:nLeft := 14
	oTurnoFil:nTop := 64
	oTurnoFil:nWidth := 150
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:aItems := aTurnos
	oTurnoFil:nAt := 0
	oTurnoFil:bWhen := {|| !Empty(cAnoFil) .and. !Empty(cPeriodFil) }
	oTurnoFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }

	//PER.LETIVO
	oPerLetFil := TGET():Create(oWizard:oMPanel[2])
	oPerLetFil:cName := "oPerLetFil"
	oPerLetFil:nLeft := 200
	oPerLetFil:nTop := 64
	oPerLetFil:nWidth := 50
	oPerLetFil:nHeight := 21
	oPerLetFil:lShowHint := .F.
	oPerLetFil:lReadOnly := .F.
	oPerLetFil:Align := 0
	oPerLetFil:cVariable := "cPerLetFil"
	oPerLetFil:bSetGet := {|u| If(PCount()>0,cPerLetFil:=u,cPerLetFil) }
	oPerLetFil:lVisibleControl := .T.
	oPerLetFil:lPassword := .F.
	oPerLetFil:lHasButton := .F.
	oPerLetFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }
	oPerLetFil:bWhen := {|| !Empty(cAnoFil) .and. !Empty(cPeriodFil) }
    
	//CURSO
	oCursoFil:= TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 280 
	oCursoFil:nTop := 64
	oCursoFil:nWidth := 280
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCursoFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
	oCursoFil:lVisibleControl := .T.
	oCursoFil:aItems := aCurPad
	oCursoFil:nAt := 0
	oCursoFil:bWhen := {|| !Empty(cAnoFil)  .and. !Empty(cPeriodFil) }
	oCursoFil:bChange := {|| AC110FiCur(@aCurPad, @aUnidades, @aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil) }


    //------- Cursos vigentes -------------------------------------
	oGrp2:= TGROUP():Create(oWizard:oMPanel[2])
	oGrp2:cName := "oGrp2"
	oGrp2:cCaption := " Cursos vigentes "
	oGrp2:nLeft := 0
	oGrp2:nTop := 104
	oGrp2:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp2:nHeight := 150
	oGrp2:lShowHint := .F.
	oGrp2:lReadOnly := .F.
	oGrp2:Align := 0
	oGrp2:lVisibleControl := .T.
        
    //LISXBOX
    oListCVig := TWBrowse():New( 60, 7, oWizard:oMPanel[2]:nClientHeight-3, 060, {|| }, {" ","Curso", "Descrição", "Unidade", "Turno", "Per.Letivo", ""}, {}, oWizard:oMPanel[2],,,,,,,,,,,,,,.T.,,,,,)
	
	if Len(aCurVig) == 0
		aAdd(aCurVig, {.F., "", "", "", "", "", "", ""} )
	endif
	oListCVig:SetArray( aCurVig )
	oListCVig:bLine := {||	{if(aCurVig[oListCVig:nAt, 1], oMarked, oNoMarked),;	// Flag de marcacao
								aCurVig[oListCVig:nAt, 2], ;	// Codigo
								aCurVig[oListCVig:nAt, 3], ;	// Desc. Curso
								aCurVig[oListCVig:nAt, 5], ;	// Desc. Unidade								
								aCurVig[oListCVig:nAt, 7], ;	// Desc. Turno		
								aCurVig[oListCVig:nAt, 8]} }	// Per.Letivo

    oListCVig:blDblClick := { || aCurVig[oListCVig:nAt,1] := !aCurVig[oListCVig:nAt,1], Ac110AtChk(), oChkAll:Refresh(),  oListCVig:Refresh() }
	
    //Flag - Marcar todos
    oChkAll := TCHECKBOX():Create(oWizard:oMPanel[2])
	oChkAll:cName := "oChkAll"
	oChkAll:cCaption := "Marcar todos" //Marcar todos
	oChkAll:nLeft := 15
	oChkAll:nTop := 255
	oChkAll:nWidth := 200
	oChkAll:nHeight := 17
	oChkAll:lShowHint := .F.
	oChkAll:lReadOnly := .F.
	oChkAll:cVariable := "lChk"
	oChkAll:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }	
	oChkAll:Align := 0
	oChkAll:lVisibleControl := .T.
	oChkAll:bChange := {|| Ac110MkAll(@oListCVig, lChk), oListCVig:Refresh() }
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Terceiro painel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
oWizard:NewPanel( "Informações para atualização"/*<chTitle>*/, "Passo 02 - Informe o calendário acadêmico, o período de aulas, o período de matrícula e clique em <Avançar>"/*<chMsg>*/, /*<bBack>*/, {|| CursorWait(), if( AC110GrPer(aCurVig, cAnoFil, cCalend, dDt1Per, dDt2Per, dDt1Mat, dDt2Mat),(CursorArrow(),.T.),.F. )}/*<bNext>*/, {|| .F. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

	TSay():New( 08/*<nRow>*/, 007/*<nCol>*/, {|| "Calendário acadêmico" }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 15/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 43/*<nRow>*/, 040/*<nCol>*/, {|| "Data inicial" }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 43/*<nRow>*/, 150/*<nCol>*/, {|| "Data final"   }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 83/*<nRow>*/, 040/*<nCol>*/, {|| "Data inicial" }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 83/*<nRow>*/, 150/*<nCol>*/, {|| "Data final"   }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )		
   
	//CALENDARIO ACADEMICO
	oCalend:= TCOMBOBOX():Create(oWizard:oMPanel[3])
	oCalend:cName := "oCalend"
	oCalend:nLeft := 14
	oCalend:nTop := 30
	oCalend:nWidth := 280
	oCalend:nHeight := 21
	oCalend:lShowHint := .F.
	oCalend:lReadOnly := .F.
	oCalend:Align := 0
	oCalend:cVariable := "cCalend"
	oCalend:bSetGet := {|u| If(PCount()>0,cCalend:=u,cCalend) }
	oCalend:lVisibleControl := .T.
	oCalend:aItems := aCalend
	oCalend:bChange := {|| }
	oCalend:bWhen := {|| !Empty(cAnoFil) .and. !Empty(cPeriodFil) }		
    
	//------- Período letivo -------------------------------------
	oGrp3 := TGROUP():Create(oWizard:oMPanel[3])
	oGrp3:cName := "oGrp3"
	oGrp3:cCaption := " Período de aulas "
	oGrp3:nLeft := 0
	oGrp3:nTop := 70
	oGrp3:nWidth := oWizard:oMPanel[3]:nClientWidth - 4
	oGrp3:nHeight := 70
	oGrp3:lShowHint := .F.
	oGrp3:lReadOnly := .F.
	oGrp3:Align := 0
	oGrp3:lVisibleControl := .T.

	
	//DATA INICIAL - periodo letivo

	oDt1Per := TGET():Create(oWizard:oMPanel[3])
	oDt1Per:cName := "oDt1Per"
	oDt1Per:nLeft := 80
	oDt1Per:nTop := 100
	oDt1Per:nWidth := 100
	oDt1Per:nHeight := 21
	oDt1Per:lShowHint := .F.
	oDt1Per:lReadOnly := .F.
	oDt1Per:Align := 0
	oDt1Per:cVariable := "dDt1Per"
	oDt1Per:bSetGet := {|u| If(PCount()>0,dDt1Per:=u,dDt1Per) }
	oDt1Per:lVisibleControl := .T.
	oDt1Per:lPassword := .F.
	oDt1Per:lHasButton := .F.
	oDt1Per:bValid := {|| Ac110Data(cCalend, dDt1Per) }

	//DATA FINAL - periodo letivo
	oDt2Per := TGET():Create(oWizard:oMPanel[3])
	oDt2Per:cName := "oDt2Per"
	oDt2Per:nLeft := 300
	oDt2Per:nTop := 100
	oDt2Per:nWidth := 100
	oDt2Per:nHeight := 21
	oDt2Per:lShowHint := .F.
	oDt2Per:lReadOnly := .F.
	oDt2Per:Align := 0
	oDt2Per:cVariable := "dDt2Per"
	oDt2Per:bSetGet := {|u| If(PCount()>0,dDt2Per:=u,dDt2Per) }
	oDt2Per:lVisibleControl := .T.
	oDt2Per:lPassword := .F.
	oDt2Per:lHasButton := .F.
	oDt2Per:bValid := {|| Ac110Data(cCalend, dDt2Per) }
	
	
	//------- Período de matrícula -------------------------------------
	oGrp4 := TGROUP():Create(oWizard:oMPanel[3])
	oGrp4:cName := "oGrp4"
	oGrp4:cCaption := " Período de matrícula "
	oGrp4:nLeft := 0
	oGrp4:nTop := 150
	oGrp4:nWidth := oWizard:oMPanel[3]:nClientWidth - 4
	oGrp4:nHeight := 70
	oGrp4:lShowHint := .F.
	oGrp4:lReadOnly := .F.
	oGrp4:Align := 0
	oGrp4:lVisibleControl := .T.
	
	
	//DATA INICIAL - matricula                          

	oDt1Mat := TGET():Create(oWizard:oMPanel[3])
	oDt1Mat:cName := "oDt1Mat"
	oDt1Mat:nLeft := 80
	oDt1Mat:nTop := 180
	oDt1Mat:nWidth := 100
	oDt1Mat:nHeight := 21
	oDt1Mat:lShowHint := .F.
	oDt1Mat:lReadOnly := .F.
	oDt1Mat:Align := 0
	oDt1Mat:cVariable := "dDt1Mat"
	oDt1Mat:bSetGet := {|u| If(PCount()>0,dDt1Mat:=u,dDt1Mat) }
	oDt1Mat:lVisibleControl := .T.
	oDt1Mat:lPassword := .F.
	oDt1Mat:lHasButton := .F.
	oDt1Mat:bValid := {|| AC110VlDtMt(dDt2Per, dDt1Mat) }	
	
	//DATA FINAL - matricula
   
	oDt2Mat := TGET():Create(oWizard:oMPanel[3])
	oDt2Mat:cName := "oDt2Mat"
	oDt2Mat:nLeft := 300
	oDt2Mat:nTop := 180
	oDt2Mat:nWidth := 100
	oDt2Mat:nHeight := 21
	oDt2Mat:lShowHint := .F.
	oDt2Mat:lReadOnly := .F.
	oDt2Mat:Align := 0
	oDt2Mat:cVariable := "dDt2Mat"
	oDt2Mat:bSetGet := {|u| If(PCount()>0,dDt2Mat:=u,dDt2Mat) }
	oDt2Mat:lVisibleControl := .T.
	oDt2Mat:lPassword := .F.
	oDt2Mat:lHasButton := .F.
	oDt2Mat:bValid := {|| AC110VlDtMt(dDt2Per, dDt2Mat) }
	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quarto painel  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel( "Concluído"/*<chTitle>*/, ""/*<chMsg>*/, /*<bBack>*/, /*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {|| "Períodos atualizados com sucesso. Clique em <Finalizar>" }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	

oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110FiCurºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra os cursos conforme os dados digitados nos campos     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC110FiCur(aCurPad, aUnidades, aTurnos, cAnoFil, cPeriodFil, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, cPerLetFil)
Local cQuery 	 := ""  
Local nA         := 0
Local nPos       := 0
Local nPos1      := 0
Local cCursos 	 := ""
Local nInd		 := 0
Local cDescUnid  := ""
Local cDescTurno := ""

Static cUltFil  

cGrupoFil	:= Subs( cGrupoFil	, 201 )
cCursoFil	:= Subs( cCursoFil	, 201 )
cUnidFil	:= Subs( cUnidFil	, 201 )
cTurnoFil	:= Subs( cTurnoFil	, 201 )

cQuery := " select distinct JAR.JAR_CODCUR, JAH.JAH_CURSO, JAF.JAF_DESC, JAH.JAH_GRUPO, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAH.JAH_UNIDAD, JAH.JAH_TURNO, JAR.JAR_PERLET "
cQuery += " from " +RetSQLName("JAH") + " JAH left join " +RetSQLName("JAR") + " JAR "
cQuery += " 	  on  JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " 	  and JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += " 	  and JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "       and JAH.D_E_L_E_T_ = ' ' "
cQuery += "       and JAR.D_E_L_E_T_ = ' ' "
cQuery += "       left join "+RetSqlName("JAF")+" JAF  "
cQuery += " 	  on  JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " 	  and JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "       and JAF.D_E_L_E_T_ = ' ' "
cQuery += "	where JAR.JAR_ANOLET = '" +cAnoFil+ "' "
if !Empty(cPeriodFil)
	cQuery += "	  and JAR.JAR_PERIOD = '" +cPeriodFil+ "' "
endif
if !Empty(cGrupoFil)
	cQuery += "	  and JAH.JAH_GRUPO = '" +cGrupoFil+ "' "
endif

if !Empty(cCursoFil) 
	cQuery += "	  and JAF.JAF_COD= '" +cCursoFil+ "' "
endif

if !Empty(cUnidFil)
	cQuery += "	  and JAH.JAH_UNIDAD = '" +cUnidFil+ "' "
endif

if !Empty(cTurnoFil)
	cQuery += "	  and JAH.JAH_TURNO = '" +cTurnoFil+ "' "
endif

if !Empty(cPerLetFil)
	cQuery += "	  and JAR.JAR_PERLET = '" +cPerLetFil+ "' "
endif
cQuery += " order by JAF_DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYCUR", .F., .T.)


//Verifica se retornou alguma informacao da query
nA := 0
QRYCUR->( dbEval( {|| nA++ } ) )
QRYCUR->( DbGoTop() )


if !QRYCUR->( eof() )
	aCurPad := {}
	aAdd( aCurPad, "" )
	aCurVig := {}
	if aScan( aCurVig, {|x| ! x[1] } )  > 0
		lChk := .F.
	else
		lChk := .T.
	endif
  	While QRYCUR->( !Eof() )
		if QRYCUR->JAR_CODCUR $ cCursos
			QRYCUR->( dbSkip() )
		    loop
		else
			cCursos += "|"+QRYCUR->JAR_CODCUR
		endif
 
			nPos1 := aScan( aUnidades, {|x| Subs(x,201) == QRYCUR->JAH_UNIDAD } )
			If nPos1 > 0
				cDescUnid := AllTrim(Subs(aUnidades[nPos1],001,200))
			Endif
			nPos1 := aScan( aTurnos, {|x| Subs(x,201) == QRYCUR->JAH_TURNO } )
			If nPos1 > 0			
				cDescTurno := AllTrim(Subs(aTurnos[nPos1],001,200))
			Endif
			aAdd( aCurVig, { .T., QRYCUR->JAR_CODCUR, QRYCUR->JAF_DESC, QRYCUR->JAH_UNIDAD, cDescUnid, QRYCUR->JAH_TURNO, cDescTurno, QRYCUR->JAR_PERLET } )

		if !aScan( aCurPad, {|x| x == PadR( QRYCUR->JAF_DESC, 200 )+QRYCUR->JAH_CURSO } ) > 0
			aAdd( aCurPad, PadR( QRYCUR->JAF_DESC, 200 )+QRYCUR->JAH_CURSO )
		endif
	 	
	 	QRYCUR->( dbSkip() )
	end
		
else
	aCurPad := {}
    aAdd( aCurPad, "" )
	aCurVig := {}
	aAdd(aCurVig, {.F., "", "", "", "", "", "", ""} )
endif

QRYCUR->( dbCloseArea() )

  
  	if Len(aCurVig) > 0 
    
    	
	oListCVig:SetArray(aCurVig)
	oListCVig:bLine := { || {if(aCurVig[oListCVig:nAt, 1], oMarked, oNoMarked),;	// Flag de marcacao
							aCurVig[oListCVig:nAt, 2], ;	// Codigo
							aCurVig[oListCVig:nAt, 3], ;	// Desc. Curso
							aCurVig[oListCVig:nAt, 5], ;	// Decs. Unidade
							aCurVig[oListCVig:nAt, 7], ;	// Desc. Turno
							aCurVig[oListCVig:nAt, 8] } }	// Per.Letivo
								
    endif
    oListCVig:Refresh()

  
  	// So atualiza o combo de curso padrao se mudou alguma coisa nos parametros desde a ultima chamada
  	if cUltFil # cAnoFil+cPeriodFil+cGrupoFil+cUnidFil+cTurnoFil+cPerLetFil
      	cUltFil  := cAnoFil+cPeriodFil+cGrupoFil+cUnidFil+cTurnoFil+cPerLetFil  
    	oCursoFil:aItems := aCurPad
		oCursoFil:Refresh()   
	endif      
	
Return
                                                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110MkAllºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marcas todos os Cursos Vigentes litados.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac110MkAll(oListCVig, lChk)
Local nInd := 0

if Len(aCurVig) > 0
	
	for nInd:=1 to Len(aCurVig)
		aCurVig[nInd][1] := lChk
	next nInd
	
	oListCVig:SetArray(aCurVig)
	oListCVig:bLine := { || {if(aCurVig[oListCVig:nAt, 1], oMarked, oNoMarked),;	// Flag de marcacao
							aCurVig[oListCVig:nAt, 2], ;	// Codigo
							aCurVig[oListCVig:nAt, 3], ;	// Desc. Curso
							aCurVig[oListCVig:nAt, 5], ;	// Decs. Unidade
							aCurVig[oListCVig:nAt, 7], ;	// Desc. Turno
							aCurVig[oListCVig:nAt, 8] } }	// Per.Letivo
								
    oListCVig:Refresh()

endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110AtChkºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o Check-box                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac110AtChk()
Local lRet := .T.

if aScan( aCurVig, {|x| ! x[1] } )  > 0
   lChk := .F.
endif   

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110FiCalºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra os calendarios Academicos que serao exibidos no comboº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC110FiCal(oCalend, cAnoFil, cPeriodFil, aCalend)
Local cQuery := ""
Local lCalaca   := GetNewPar("MV_ACCALAC",.F.)

cQuery := " select distinct JBV_COD, JBV_DESC "
cQuery += "   from " +RetSQLName("JBV")+ " JBV "
cQuery += "  where JBV_FILIAL = '"+xFilial("JBV")+"' "
cQuery += "    and D_E_L_E_T_ = ' ' "
cQuery += "    and JBV_ANOLET = '"+cAnoFil+"' "		//Ano
cQuery += "    and JBV_PERLET = '"+cPeriodFil+"' "	//Periodo do Ano
cQuery += " order by JBV_DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYCF", .F., .T.)

//Verifica se retornou alguma informacao da query
aCalend := {}

If lCalaca
aAdd( aCalend, " " )
EndIf           

QRYCF->( DbGoTop() )
while QRYCF->( !Eof() )
	aAdd( aCalend, PadR(QRYCF->JBV_DESC,200)+QRYCF->JBV_COD )
	QRYCF->( dbSkip() )
end

QRYCF->( dbCloseArea() )

oCalend:aItems := aCalend
oCalend:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC110GrPerºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a gravacao das datas informadas e caled. academico      º±±
±±º          ³apenas para os cursos que estiverem marcados                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC110GrPer(aCurVig, cAnoFil, cCalend, dDt1Per, dDt2Per, dDt1Mat, dDt2Mat)
Local i := 0
Local lRet := .T.

//Antes de gravar, faz a validacao das datas digitadas
if cAnoFil <> Subs(Dtoc(dDt1Per),7)
	Aviso("Atenção", "A data inicial do período de aulas não é válida para o ano de "+cAnoFil, {"Ok"})
 	lRet := .F.
elseif cAnoFil <> Subs(Dtoc(dDt2Per),7)
	Aviso("Atenção", "A data final do período de aulas não é válida para o ano de "+cAnoFil, {"Ok"})
 	lRet := .F.
elseif cAnoFil <> Subs(Dtoc(dDt1Mat),7)
	Aviso("Atenção", "A data inicial de matrícula não é válida para o ano de "+cAnoFil, {"Ok"})
 	lRet := .F.
elseif cAnoFil <> Subs(Dtoc(dDt2Mat),7)
	Aviso("Atenção", "A data final de matrícula não é válida para o ano de "+cAnoFil, {"Ok"})
 	lRet := .F. 	
elseif dDt1Per >= dDt2Per
	Aviso("Atenção", "A data final do período de aulas não pode ser menor ou igual que a data inicial.", {"Ok"})
 	lRet := .F.
elseif dDt1Mat >= dDt2Mat
	Aviso("Atenção", "A data final de matrícula não pode ser menor ou igual que a data inicial.", {"Ok"})
 	lRet := .F. 	
endif

if lRet
	dbSelectArea("JAR")
	JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
	lRet := .F.
	Begin Transaction
		
		for i:=1 to len(aCurVig)
		    if aCurVig[i][1] //Se o curso estah marcado 
				JAR->( dbSeek(xFilial("JAR")+aCurVig[i][2]+aCurVig[i][8]) )
				RecLock("JAR",.F.)
				JAR->JAR_DATA1	:= dDt1Per
				JAR->JAR_DATA2	:= dDt2Per
				JAR->JAR_DTMAT1	:= dDt1Mat
				JAR->JAR_DTMAT2	:= dDt2Mat
				JAR->JAR_CALACA	:= Subs(cCalend, 201)
				JAR->( MsUnlock() )
				lRet := .T.
		    endif
		next i
	
	End Transaction
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110ValDtºAutor  ³Alberto Deviciente  º Data ³ 15/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a verificacao se os campos principais estao preenchidos º±±
±±º          ³(Ano, Periodo, per. Letivo)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110Assis                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac110ValDt(cAnoFil, cPeriodFil, cPeLetFil)
Local lRet := .T.

if Empty(cAnoFil)
	lRet := .F.
	Aviso("Atenção", "Preencha o ano.", {"Ok"})
elseif Empty(cPeriodFil)
	lRet := .F.
	Aviso("Atenção", "Preencha o período do ano.", {"Ok"})	
elseif Empty(cPeLetFil)
	lRet := .F.
	Aviso("Atenção", "Preencha o período letivo.", {"Ok"})	
endif

if Empty(aCurVig[1][2]) .and. lRet
	lRet := .F.
	Aviso("Atenção", "Não existe curso a ser atualizado.", {"Ok"})	
endif

return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Bruno Lopes Malafaia	³ Data ³ 01/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso condicao Frequencia nao exista		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSx3( cCampo, cCombPor, cCombSpa, cCombEng)				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA110                                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	  ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	  ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	  ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function AjustaSx3(cCampo, cCpoPor, cCpoSpa, cCpoEng)

Local aArea := GetArea()

DbSelectArea("SX3")
DbSetOrder(2)

If dbSeek(cCampo)
	If At(cCpoPor, SX3->X3_CBOX) == 0
		RecLock("SX3", .F.)
		SX3->X3_VAlID	:= 'Pertence("123") .and. A110CriAva()'
		SX3->X3_CBOX 	:= alltrim(SX3->X3_CBOX)	+";"+cCpoPor
		SX3->X3_CBOXSPA	:= alltrim(SX3->X3_CBOXSPA)	+";"+cCpoSpa
		SX3->X3_CBOXENG	:= alltrim(SX3->X3_CBOXENG)	+";"+cCpoEng
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ±±
±±³Programa  ³Ac110CadAva³Autor  ³ Icaro Queiroz         ³ Data ³ 02/10/06 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descri‡…o ³Verifica se ja existe apontamento de notas para a avaliacao,³±±
±±³          ³caso exista nao permitira a alteracao do JBQ_CODAVA.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac110CadAva()                  							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAGE - X3_WHEN do campo JBQ_CODAVA						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Ac110CadAva()
Local lRet		:= .T.
Local aArea := JBR->( GetArea() )

JBR->( dbSetOrder( 2 ) ) //ORDEM: JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_CODAVA+JBR_TURMA

If JBR->( MsSeek( xFilial( "JBR" ) + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI + aCols[n][aScan( aHeader, {|x| x[2] == "JBQ_CODAVA" } )]) )
	lRet := .F.
EndIf

JBR->( RestArea(aArea) )

Return lRet                                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A110VlDtAvºAutor  ³Denis D. Almeida    º Data ³  17/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se existem avaliações cadastradas com Faltas por Ava-º±±
±±º          ³liações para a Avaliação não permitindo a alteração da Data2º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110VlDtAv()

local lRet 		 := .t.
local lExistApon := .f.  
local cQuery     := ""
local cAliasGt   := GetNextAlias() 
local nCont      := 0        
local cData2     := ""
//Verificando se o apontamento de Faltas efetuado é por Avaliação    
if m->jar_apfalt == "4"   

	cData2 := posicione("JBQ",3,xfilial("JBQ")+m->jar_codcur+m->jar_perlet+m->jar_habili+GdFieldGet("JBQ_CODAVA",n),"JBQ_DATA2")
	
	cQuery := " select *	"
	cQuery += "    from "+retsqlname("JCG")+" jcg	"
	cQuery += "   where jcg.jcg_filial = '"+xfilial("JCG")+"'	"
	cQuery += "     and jcg.d_e_l_e_t_ = ' '	"
	cQuery += "     and jcg.jcg_codcur = '"+m->jar_codcur+"'	"
	cQuery += "     and jcg.jcg_perlet = '"+m->jar_perlet+"'	"
	cQuery += "     and jcg.jcg_habili = '"+m->jar_habili+"'	"
	cQuery += "     and jcg.jcg_data = '"+alltrim(dtos(cData2))+"'	"
	cQuery := ChangeQuery( cQuery ) 
	if Select(cAliasGt) > 0
		(cAliasGt)->( dbCloseArea() )
	endif    	
	dbUseArea( .T., "Topconn", TCGENQRY(,,cQuery),cAliasGt, .F., .T.)
	(cAliasGt)->( dbEval( { || nCont++ } ) )
	
	(cAliasGt)->( dbgotop() )
	if nCont > 0
		//Existe Apontamento de Faltas para a Avaliação selecionada para alteração
		lExistApon := .t.
	endif
endif

if lExistApon
	Aviso( STR0129, STR0128, {"OK"} )
	return .f.
endif
 
return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A210VlTpHrºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo JAR_HRAULA para o valor default 0, quando    º±±
±±º          ³tipo de aula <> hora aula                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GE - Utilizado no X3_VALID do campo JAR_TIPHOR              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VlTpHr()
Local lRet := .T.

if &(ReadVar()) <> "1" //1=Hora Aula
	GDFieldPut("JAR_HRAULA", 0)
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma |A110IteCompºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de manutencao dos itens do componente                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A110IteComp(nReg)
Local oDlg
Local nOpca     := 0
Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JI3_COMP" } )
Local nPosDes   := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JI3_DESC" } )
Local nPosMod	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JI3_CODMOD" } )
Local cComp     := oGetComp:aCols[nComponente,nPosComp]
Local cDesComp  := oGetComp:aCols[nComponente,nPosDes]
Local cCodMod   := oGetComp:aCols[nComponente,nPosMod]
Local cPerLet  	:= ""
Local nX 		:= 0
Local nY 		:= 0
Local nDisA 	:= 0
Local nPeri 	:= 0
Local nComp 	:= 0
Local nPosLet   := 0
Local cTitMod 	:= ""
Local cTeclas 	:= ""
Local aRetDis 	:= {}
Local aTitDis 	:= {}
Local aPagDis 	:= {}
Local lSemVinc	:= .F.
Local lTemAssoc	:= .F.
Local nTamCmp 	:= 10

if Empty(cCodMod)
	MsgAlert(STR0134) //"Modelo curricular não informado para este componente."
	Return
endif

aModelos 	:= {}
aObjetos    := {{},{}}
nDisAti     := 1
aColsItens  := {}

if aCurricular[nComponente,_PER,nPeriodo][1]==hOk //Verifica se o periodo letivo em foco estah associado ao componente
	lTemAssoc := .T. //Indica que tem periodo letivo associado ao componente
	cPerLet := aCurricular[nComponente,_PER,nPeriodo][2]
endif

if lTemAssoc
	if Empty(cPerLet)
		cPerLet := STR0083 //"sem associacao a periodo letivo"
	endif
else
	MsgAlert(STR0135+aCurricular[nComponente,_COM]+".") //"O período letivo selecionado não está associado ao componente "###"."
	Return
endif

//Copia os dados do componente selecionado
aColsItens := aClone(aCurricular[nComponente])

//Carrega a estrutura do Modelo Curricular
aModelos := A110Modelo(cCodMod, .T.,@aRetDis, @aTitDis, @aPagDis)


//DEFINE MSDIALOG oDlg TITLE STR0067 From aSize[7],000 To aSize[6],aSize[5] OF GetWndDefault() PIXEL  //"Matriz Curricular"
DEFINE MSDIALOG oDlg TITLE STR0136 FROM 00,00 TO aSize[4],aSize[5] PIXEL  //"Manutenção dos Itens do Componente"
@ 12,00 TO 42,440 LABEL "" OF oDlg PIXEL

@ 018,002 SAY STR0137 SIZE  50,07 OF oDlg PIXEL //"Componente"
@ 016,034 MSGET cComp      SIZE  15,09 OF oDlg PIXEL WHEN .F.

@ 016,057 MSGET cDesComp SIZE 282,09 OF oDlg PIXEL WHEN .F.

if cPerLet == STR0083 //"sem associacao a periodo letivo"
	nTamCmp := 100 //Se for "sem associacao a periodo letivo", entao o tamanho do campo serah 100.
endif

@ 032,002 SAY STR0080 SIZE 60,07 OF oDlg PIXEL //"Periodo Letivo"
@ 029,040 MSGET cPerLet SIZE  nTamCmp,09 OF oDlg PIXEL WHEN .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com os Laboratorios utilizados nas Operacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)
	AADD(aTitDis,OemToAnsi(aRetDis[nY,1]))
	AADD(aPagDis,aRetDis[nY,2])
Next nY

//Monta as Folders
oFolder:= TFolder():New(42,0,aTitDis,aPagDis,oDlg,,,,.T.,.T.,aSize[3],88)  
oFolder:bSetOption:={|nPosN|nDisAnt:=nDisAti,nDisAti:=nPosN,A110SavFol(nComponente,nPeriodo,nDisAnt,"2|3"),A110AtuEnc()}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice com os tipos de Controle.  				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)  

	RegToMemory("JI4")  
	aTela := {}
	aGets := {} 
	Aeval(aCpoEnc[1],{|x,y|M->&(aCpoEnc[1,y]):=aCurricular[nComponente,_DIS,nPeriodo,nDisAti,1,y]})
	oEnc:=MsMGet():New("JI4",nReg,3,,,,,{1,1,28,50},aCpoEnc[1],3,,,,oFolder:aDialogs[nY],,.T.,,,,,,,.T.)
	aGetDis := aClone(aGets)
	aTelDis := aClone(aTela)
	oEnc:oBox:Align := CONTROL_ALIGN_TOP
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da GetDados do Componete	     				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oGet := MsNewGetDados():New(1,2,48,382,GD_UPDATE,"Allwaystrue","Allwaystrue",,,,,,,,oFolder:aDialogs[nY];
	,IIF(aRetDis[nY,3]=="1",aSavaHeader[DISCIPLINA],aSavaHeader[ATIVIDADE]),aColsItens[_DIS,nPeriodo,nY,2])
	oGet:oBrowse:Align  := CONTROL_ALIGN_ALLCLIENT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Regravar campos obrigatorio no aInfo devido a problema na Lib    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	A110InfObr(oGet)
	
	AADD(aObjetos[1],oEnc)
	AADD(aObjetos[2],oGet)    

Next nY   

//Verifica bloqueio dos campos da Enchoice
lCarMin 	:= (aModelos[nDisAti,4]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCarMax		:= (aModelos[nDisAti,4]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMin 	:= (aModelos[nDisAti,5]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMax		:= (aModelos[nDisAti,5]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| A110SavFol(nComponente,nPeriodo,nDisAti,"2|3"), If(AC110VlFold(),(nOpca := 1,oDlg:End()),nOpca := 0)},{||oDlg:End()})

if nOpca ==1
	//Grava as informacoes digitadas na Folders para o Array aCurricular
	A110GrvItens()
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A110AtuEncºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza Enchoices das folders                             º±±
±±º          ³ Bloqueia/Desbloqueia campos para edicao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110AtuEnc()

//Atualiza os dados dos campos da Enchoice
Aeval(aCpoEnc[1],{|x,y|M->&(aCpoEnc[1,y]) := aColsItens[_DIS,nPeriodo,nDisATi,1,y]}) 

//Verifica bloqueio dos campos da Enchoice
lCarMin 	:= (aModelos[nDisAti,4]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCarMax		:= (aModelos[nDisAti,4]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMin 	:= (aModelos[nDisAti,5]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMax		:= (aModelos[nDisAti,5]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS

aOBJETOS[1,nDisAti]:SetFocus()
aOBJETOS[1,nDisAti]:EnchRefreshAll()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A110SavFolºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao utilizada para salvar os dados das folders para a   º±±
±±º          ³ array aColsItens durante a navegação da tela.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110SavFol(nComp,nPeri,nFolderAnt,cOpcSav)
Local nW  := 0

If "1" $ cOpcSav
	//Salva os Dados do Componente Anterior
	aColsItens[_PER] := aClone(aPeriodos)
EndIf 

//Salva aCols da Folder as Disciplinas ou Atividades
If "2" $ cOpcSav
	aColsItens[_DIS,nPeri,nFolderAnt,2] := aClone(aOBJETOS[2,nFolderAnt]:aCols)
EndIf

//Salva Enchoice
If "3" $ cOpcSav
	//Salva Enchoice com os controles
	Aeval(aCpoEnc[1],{|x,y|aColsItens[_DIS,nPeri,nFolderAnt,1,y] := M->&(aCpoEnc[1,y])}) 
	
	//Atualiza o array aColsItens com os valores digitados na Enchoice
	for nW:=1 to len(aCpoEnc[1])
		aColsItens[_DIS,nPeri,nFolderAntAnt,1,nW] := &("M->" + aCpoEnc[1,nW])
	next nW

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma|A110GrvItensºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava no Array aCurricular os dados informados nos Folders  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function A110GrvItens()
Local aAux 	:= {}
Local nX 	:= 0
Local nY 	:= 0

for nX:=1 to len(aColsItens[_DIS,nPeriodo])
	aAux := {}
	for nY:=1 to Len(aColsItens[_DIS,nPeriodo,nX,2])
		aAdd(aAux, aClone(aColsItens[_DIS,nPeriodo,nX,2,nY]))
	next nY
	aColsItens[_DIS,nPeriodo,nX,2] := aClone(aAux)
next nX

aCurricular[nComponente] := aClone(aColsItens)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A110ModeloºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega o Modelo Curricular                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A110Modelo(cMod, lMontFold, aRetDis, aTitDis, aPagDis)
Local aRet := {}
Local nPosLet := 0
Local cTeclas := ""
Local cTitMod := ""

Default lMontFold := .F.

dbSelectArea("JHV")
JHV->( dbSetOrder(1) )
If dbSeek(xFilial("JHV")+cMod)
	If JHV->JHV_STATUS == "1"		
		dbSelectArea("JHW")
		dbSetOrder(1)
		If dbSeek(xFilial("JHW")+JHV->JHV_CODMOD)
			While JHW->(!EOF()) .and. JHW->JHW_FILIAL+JHW->JHW_CODMOD == xFilial("JHW")+JHV->JHV_CODMOD	
				if lMontFold
					cTitMod := AllTrim(JHW_DESC)
					For nPosLet := 1 to Len(cTitMod)
						If At("&",cTitMod) == 0
							If At(SubStr(cTitMod,nPosLet,1),cTeclas) == 0
								cTeclas += SubStr(cTitMod,nPosLet,1)
								cTitMod := Stuff(cTitMod,nPosLet,0,"&")
							EndIf
						EndIf
					Next nPosLet
					Aadd(aRetDis,{cTitMod,Upper(AllTrim(JHW_DESC)),JHW_TPCONT})
				endif
				AADD(aRet,{JHW->JHW_CODMOD+JHW->JHW_ITEMOD,JHW->JHW_TPCONT,Alltrim(JHW->JHW_DESC),JHW->JHW_CARGA,JHW->JHW_CREDIT})
				JHW->(dbSkip())
			EndDo		       
		EndIf	
	EndIf
EndIf    

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  AC110VlFoldºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica integridade dos dados digitados nos Folders        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC110VlFold()
Local lRet := .T.
Local nPeri       := 0
Local nDisA       := 0
Local nY          := 0  
Local nX          := 0  
Local nDelComp    := Len(oGetComp:aHeader)+1
Local lEncOK      := .T.
Local lGetOk      := .T.
Local lDisAti     := .T.    
Local nQtdDis     := 0
Local cDisciplina := ""

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAS_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI5_CODGRP"})   
Local nPosTipo  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_TIPO"})

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI4_CREMIN"}) 

Local nPosMax 	:= 0
Local nPosMin 	:= 0                            
Local nPosMod	:= 0                                
Local cMensa	:= ""				//Mensagem de Alerta que será exibida ao operador
Local lTemApont := .F.
Local cComp		:= aColsItens[_COM]
Local cPerLet 	:= aColsItens[_PER,nPeriodo,_PERLET]
Local cHabili 	:= aColsItens[_PER,nPeriodo,_HABILI]
Local cGrpAtiv  := ""

aModelos := aClone(aColsItens[_MOD])

For nDisA:=1 to Len(aColsItens[_DIS,nPeriodo])
	lEncOk := .F.
	lGetOk := .F.
	
	If aModelos[nDisA,2]=="1" //Disciplina

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega variáveis para validar cargas horárias digitadas CR ou CH     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,4] <> "1"	//Se for <> de (1 = Não controla por carga horaria) significa que controla por crédito
			nPosMin := nPosCHMin
			nPosMax := nPosCHMax
			nPosMod := 4
		Else
			nPosMin := nPosCRMin
			nPosMax := nPosCRMax 
			nPosMod := 5
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da Enchoice			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,nPosMod]=="2" 		//2=CONTROLA MINIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				lEncOk := .T.
			Else
				cMensa := STR0098 + aModelos[nDisA,3] + STR0099 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="3" 	//3=CONTROLA MAXIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax])
				lEncOk := .T.
			Else
				cMensa := STR0098 + aModelos[nDisA,3] + STR0099 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="4" 	//4=CONTROLA AMBOS												
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .AND. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				lEncOk := .T.
			ElseIf !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .OR. ;
				   !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				cMensa := STR0098 + aModelos[nDisA,3] + STR0099 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		Else							//1=NAO CONTROLA
			lEncOk := .T.
			lGetOK := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Consistindo campos da getdados 			 	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to Len(aColsItens[_DIS,nPeriodo,nDisA,2])
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDis])
				lGetOk 	 	:= .T.
				nCompVLD := If (Empty(aColsItens[1]),nComponente, Val(aColsItens[1]))
				If !AcVldObrig(aOBJETOS[2,nDisA]:aHeader,aColsItens[_DIS,nPeriodo,nDisA,2],nY,nCompVLD)
					Return(.F.)
				EndIf
			EndIf
		Next nY
		
		If lEncOk .and. !lGetOK
			MsgAlert(STR0100 + aModelos[nDisA,3]) //"É necessário informar disciplinas para o modelo de disciplina "
			Return(.F.)
		ElseIf !lEncOk .and. lGetOK
			If Empty(cMensa)
				MsgAlert(STR0101 + aModelos[nDisA,3]) //"É necessário informar as cargas horarias referente ao modelo de disciplina "
			Else
				MsgAlert(cMensa)							
			EndIf								
			Return(.F.)
		ElseIf lEncOK .and. lGetOK
			lDisAti := .T.
		EndIf
		
	ElseIf aModelos[nDisA,2]=="2" //Atividades
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega variáveis para validar cargas horárias digitadas CR ou CH     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,4] <> "1"	//Se for <> de (1 = Não controla por carga horaria) significa que controla por crédito
			nPosMin := nPosCHMin
			nPosMax := nPosCHMax
			nPosMod := 4
		Else
			nPosMin := nPosCRMin
			nPosMax := nPosCRMax 
			nPosMod := 5
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da Enchoice			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,nPosMod]=="2" 		//2=CONTROLA MINIMO
		
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				lEncOk := .T.
			Else
				cMensa := STR0102 + aModelos[nDisA,3] + STR0103 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="3" 	//3=CONTROLA MAXIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax])
				lEncOk := .T.
			Else
				cMensa := STR0102 + aModelos[nDisA,3] + STR0103 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="4" 	//4=CONTROLA AMBOS												
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .AND. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				lEncOk := .T.
			ElseIf !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .OR. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				cMensa := STR0102 + aModelos[nDisA,3] + STR0103 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		Else							//1=NAO CONTROLA
			lEncOk := .T.
			lGetOK := .T.
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da aCols.			     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nY:=1 To Len(aColsItens[_DIS,nPeriodo,nDisA,2])
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosAti])
				lGetOk := .T. 
				nCompVLD := If (Empty(aColsItens[1]),nComponente, Val(aColsItens[1]))
				If !AcVldObrig(aOBJETOS[2,nDisA]:aHeader,aColsItens[_DIS,nPeriodo,nDisA,2],nY,nCompVLD)
					Return(.F.)
				EndIf
			EndIf
		Next nY
		
		If lEncOk .and. !lGetOK
			MsgAlert(STR0104 + aModelos[nDisA,3]) //"É necessário informar grupos de atividade para o modelo de atividade "
			Return(.F.)
		ElseIf !lEncOk .and. lGetOK
			If Empty(cMensa)
				MsgAlert(STR0105 + aModelos[nDisA,3]) //"É necessário informar creditos referente ao modelo de atividade "
			Else
				MsgAlert(cMensa)							
			EndIf	
			Return(.F.)
		ElseIf lEncOK .and. lGetOK
			lDisAti := .T.
		EndIf
		
	EndIf
	
Next nDisA

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A110VlTpComºAutor  ³ Alberto Deviciente º Data ³ 21/Set/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo JI3_TIPO                                 º±±
±±º          ³Chamada do X3_WHEN                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A110VlTpCom(cTipo)
Local lRet 	:= .T.
Local nPer 	:= 0
Local nX 	:= 0

if cTipo == "1" //Obrigatorio
	for nX:=2 to len(aPeriodos)
		if aPeriodos[nX][1] == hOk //Verifica se o periodo esta selecionado
			nPer++
			if nPer > 1
				//"Este componente está associado a mais de um período letivo."
				//"Para definir o componente como obrigatório, o mesmo deverá estar associado apenas a um período letivo."
				MsgAlert(STR0138+Chr(13)+Chr(10)+STR0139)
				lRet := .F.
				Exit
			endif
		endif
	next nX
endif

Return lRet
           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110VeFltºAutor  ³Denis D. Almeida    º Data ³  18/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe cabeçalho de apontamento de Faltas para  º±±
±±º          ³a Avaliação em questão                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac110VeFlt(cAva)                                                     

local lRet 	 := .t.
local cQuery := ""
local cAlias := GetNextAlias()

cQuery := " select  count(*) totfal "
cQuery += "    from "+retsqlname("JCG")+" jcg "
cQuery += "   where jcg.jcg_filial='"+xfilial("JCG")+"' "
cQuery += "     and jcg.d_e_l_e_t_=' ' "
cQuery += "     and jcg.jcg_codcur='"+m->jar_codcur+"' "
cQuery += "     and jcg.jcg_perlet='"+m->jar_perlet+"' "
cQuery += "     and jcg.jcg_habili='"+m->jar_habili+"' "
cQuery += "     and jcg.jcg_codava='"+cAva+"' "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

(cAlias)->( dbGoTop() )
If (cAlias)->( !eof() )
	lRet := iif((cAlias)->totfal > 0,.f.,.t.)
Endif
(cAlias)->( dbCloseArea() )

return lRet    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA340   ºAutor  ³Luis Gustavo        º Data ³  09/18/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que valida a data limite de apontamento de acordo   º±±
±±º          ³ com a data inicial .                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/         

Function AC110LIM () 

Local lReturn	:= .T.
Local dIni		:= GDFIELDGET("JBQ_DATA")	
Local dLim		:= M->JBQ_DTAPON

If dLim < dIni  
	lReturn	:= .F.	
Endif

Return (lReturn)
                 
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
Static Function MenuDef(lExistJI1)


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

Local aRotina 	:= 	{}

aAdd( aRotina, { STR0001, "AxPesqui" , 0, 1} )		//"Pesquisar"
aAdd( aRotina, { STR0002, "ACA110Man", 0, 2} )		//"Visualizar"
aAdd( aRotina, { STR0003, "ACA110Man", 0, 3, 81} )	//"Incluir"
aAdd( aRotina, { STR0004, "ACA110Man", 0, 4, 82} )	//"Alterar"
aAdd( aRotina, { STR0005, "ACA110Man", 0, 5, 3} )	//"Excluir"
aAdd( aRotina, { "Atualiz. Períodos", "AC110Assis", 0, 6} )	//"Atualiz. de Períodos"
If lExistJI1
	aAdd( aRotina,{ STR0078, "AC110MatC" , 0, 4} )	//"Matriz Curricular"
Else
	aAdd( aRotina,{ STR0007, "ACA110Dic",  0, 4} )	//"Disciplinas"
EndIf
aAdd( aRotina, { STR0006, "ACA110Dup", 0, 9} )		//"Duplicar"
aAdd( aRotina, { STR0008, "ACA110Ava", 0, 4} )		//"Avaliacoes"
aAdd( aRotina, { STR0009, "ACA110Leg", 0, 2} )	//"Legenda"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Novo controle de compartilhamento de cursos, está desabilitado temporariamente e sera utilizado pela Anhembi Morumbi³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If JAH->(FieldPos("JAH_OUTCUR")) > 0
	//	Aadd ( aRotina , { STR0075, "ACA110Com", 0, 4} )		//"Compartilhamento"
//EndIf


Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110VlDifºAutor  ³ Alberto Deviciente º Data ³  09/Fev/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ valid dos campos JAH_DIFER, JAH_PERDIF e JAR_DATA1         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac110VlDif(cCampo)
Local aArea 	:= GetArea()
Local lRet 		:= .T.
Local cQuery 	:= ""

if cCampo == "JAH_DIFER" .and. JAH->JAH_DIFER <> M->JAH_DIFER
	
	//Verifica se existem registros na JJ6
	cQuery := "SELECT COUNT(JJ6_NUMPRO) QTD"
	cQuery += "  FROM "+RetSQLName("JJ6")
	cQuery += " WHERE JJ6_FILIAL = '"+xFilial("JJ6")+"'"
	cQuery += "   AND JJ6_CURSO = '"+M->JAH_CODIGO+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY110VLD", .F., .F. )
	
	if QRY110VLD->QTD > 0
		MsgStop(STR0151) //"Não é permitido alterar o valor deste campo, pois existem registros de diferimento associado a alunos."
		lRet := .F.
	else
		if M->JAH_DIFER = "2" //2=Nao
			M->JAH_PERDIF := space(2)
		endif
	endif
	QRY110VLD->( dbCloseArea() )

elseif cCampo == "JAH_PERDIF" .and. JAH->JAH_PERDIF <> M->JAH_PERDIF
	
	if empty(M->JAH_PERDIF) .or. (!empty(SubStr(M->JAH_PERDIF,1,1)) .and. !(SubStr(M->JAH_PERDIF,1,1) $ "01234567890")) .or. (!empty(SubStr(M->JAH_PERDIF,2,1)) .and. !(SubStr(M->JAH_PERDIF,2,1) $ "01234567890"))
		MsgAlert(STR0152) //"Informe um periodo de diferimento maior que zero"
		lRet := .F.
	endif
	
	if lRet
		//Verifica se existem registros na JJ6
		cQuery := "SELECT COUNT(JBEA.JBE_NUMRA) QTD"
		cQuery += "  FROM "
		cQuery +=   RetSQLName("JBE")+" JBEA, "
		cQuery +=   RetSQLName("JJ6")+" JJ6 "
		cQuery += " WHERE JBEA.JBE_FILIAL = '"+xFilial("JBE")+"'"
		cQuery += "   AND JJ6.JJ6_FILIAL  = '"+xFilial("JJ6")+"'"
		cQuery += "   AND JBEA.JBE_NUMRA  = JJ6.JJ6_NUMRA"
		cQuery += "   AND JBEA.JBE_CODCUR = '"+M->JAH_CODIGO+"'"
		cQuery += "   AND JBEA.JBE_CODCUR = JJ6.JJ6_CURSO"
		cQuery += "   AND JBEA.JBE_PERLET = (SELECT MAX(JBEB.JBE_PERLET) FROM "+RetSQLName("JBE")+" JBEB "
		cQuery += "                                                    WHERE JBEB.JBE_FILIAL = '"+xFilial("JBE")+"'"
		cQuery += "                                                      AND JBEB.JBE_CODCUR = JBEA.JBE_CODCUR"
		cQuery += "                                                      AND JBEB.JBE_ATIVO = '1'" //1=Ativo
		cQuery += "                                                      AND JBEB.JBE_SITUAC = '2'" //2=Matriculado
		cQuery += "                                                      AND JBEB.D_E_L_E_T_ = ' ')"
		cQuery += "   AND JBEA.JBE_PERLET = JJ6.JJ6_PERLET"
		cQuery += "   AND JBEA.JBE_ATIVO = '1'" //1=Ativo
		cQuery += "   AND JBEA.JBE_SITUAC = '2'" //2=Matriculado
		cQuery += "   AND JJ6.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY110VLD", .F., .F. )
		
		if QRY110VLD->QTD > 0
			if !MsgYesNo(STR0153+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0121) //"Existem registros de diferimento associado a alunos. Alterar este período fará com que registros de diferimento sejam regerados para os alunos cujo as Notas Fiscais ainda não foram geradas."###"Deseja continuar?"
				lRet := .F.
			endif
		endif
		QRY110VLD->( dbCloseArea() )
	endif

elseif cCampo == "JAR_DATA1" .and. M->JAR_DATA1 <> GdFieldGet("JAR_DATA1",n)
	
	//Verifica se existem registros na JJ6
	cQuery := "SELECT COUNT(JJ6_NUMPRO) QTD"
	cQuery += "  FROM "+RetSQLName("JJ6")
	cQuery += " WHERE JJ6_FILIAL = '"+xFilial("JJ6")+"'"
	cQuery += "   AND JJ6_CURSO = '"+M->JAH_CODIGO+"'"
	cQuery += "   AND JJ6_PERLET = '"+GdFieldGet("JAR_PERLET",n)+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY110VLD", .F., .F. )
	
	if QRY110VLD->QTD > 0
		if !MsgYesNo(STR0154+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0121)//"Existem registros de diferimento associado a alunos. Alterar esta data fará com que registros de diferimento sejam regerados para os alunos cujo as Notas Fiscais ainda não foram geradas."###"Deseja continuar?"
			lRet := .F.
		endif
	endif
	QRY110VLD->( dbCloseArea() )
	
endif

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110DiferºAutor  ³ Alberto Deviciente º Data ³  10/Fev/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza parcelas de Diferimento na tabela JJ6.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac110Difer(cCodCur, cPerLet, cHabili)
Local cQuery := ""
Local cAlias := GetNextAlias()

Default cPerLet := ""
Default cHabili := ""

cQuery := "SELECT DISTINCT JBEA.JBE_NUMRA NUMRA, JBEA.JBE_CODCUR CODCUR, JBEA.JBE_PERLET PERLET, JBEA.JBE_HABILI HABILI"
cQuery += "  FROM "
cQuery +=   RetSQLName("JBE")+" JBEA, "
cQuery +=   RetSQLName("JJ6")+" JJ6A "
cQuery += " WHERE JBEA.JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "   AND JJ6A.JJ6_FILIAL = '"+xFilial("JJ6")+"'"
cQuery += "   AND JBEA.JBE_NUMRA  = JJ6A.JJ6_NUMRA"
cQuery += "   AND JBEA.JBE_CODCUR = '"+cCodCur+"'"
cQuery += "   AND JBEA.JBE_CODCUR = JJ6A.JJ6_CURSO"
if !empty(cPerLet)
	cQuery += "   AND JBEA.JBE_PERLET = '"+cPerLet+"'"
else
	cQuery += "   AND JBEA.JBE_PERLET = (SELECT MAX(JBEB.JBE_PERLET) FROM "+RetSQLName("JBE")+" JBEB "
	cQuery += "                                                    WHERE JBEB.JBE_FILIAL = '"+xFilial("JBE")+"'"
	cQuery += "                                                      AND JBEB.JBE_CODCUR = JBEA.JBE_CODCUR"
	if !empty(cPerLet)
		cQuery += "                                                  AND JBEB.JBE_PERLET = JBEA.JBE_PERLET"
	endif
	if !empty(cHabili)
		cQuery += "                                                  AND JBEB.JBE_HABILI = JBEA.JBE_HABILI"
	endif
	cQuery += "                                                      AND JBEB.JBE_ATIVO  = '1'" //1=Ativo
	cQuery += "                                                      AND JBEB.JBE_SITUAC = '2'" //2=Matriculado
	cQuery += "                                                      AND JBEB.D_E_L_E_T_ = ' ')"
endif
if cHabili <> ""
	cQuery += "   AND JBEA.JBE_HABILI = '"+cHabili+"'"
endif
cQuery += "   AND JBEA.JBE_PERLET = JJ6A.JJ6_PERLET"
cQuery += "   AND JBEA.JBE_ATIVO  = '1'" //1=Ativo
cQuery += "   AND JBEA.JBE_SITUAC = '2'" //2=Matriculado
cQuery += "   AND NOT EXISTS ( SELECT JJ6B.JJ6_NUMRA "  //Somente se nao existir nenhuma nota gerada para este aluno neste curso
cQuery += "                      FROM "+RetSQLName("JJ6")+" JJ6B "
cQuery += "                     WHERE JJ6B.JJ6_FILIAL = '"+xFilial("JJ6")+"'"
cQuery += "                       AND JJ6B.JJ6_NUMRA  = JBEA.JBE_NUMRA"
cQuery += "                       AND JJ6B.JJ6_CURSO  = JBEA.JBE_CODCUR"
cQuery += "                       AND JJ6B.JJ6_PERLET = JBEA.JBE_PERLET"
cQuery += "                       AND JJ6B.JJ6_NOTA   <> ' ' "
cQuery += "                       AND JJ6B.JJ6_SERIE  <> ' ' "
cQuery += "                       AND JJ6B.JJ6_DTFAT  <> ' ' "
cQuery += "                       AND JJ6B.JJ6_NUMPRO <> ' ' "
cQuery += "                       AND JJ6B.D_E_L_E_T_ = ' '  )"
cQuery += "   AND JJ6A.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !EoF() )
	
	//Exclui as parcelas de Diferimento do Aluno (Tabela JJ6)
	ACDifer((cAlias)->NUMRA, (cAlias)->CODCUR, (cAlias)->PERLET, (cAlias)->HABILI,  ,  ,  , .T.)
	
	//Gera novamente as parcelas de Diferimento para o Aluno (Tabela JJ6)
	ACDifer((cAlias)->NUMRA, (cAlias)->CODCUR, (cAlias)->PERLET, (cAlias)->HABILI, .T., .T., , .F.)
	
	(cAlias)->( dbSkip() )
end

(cAlias)->( dbCloseArea() )

Return
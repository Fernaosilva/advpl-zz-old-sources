#Include "ACAA410.ch" 
#Include "MSMGADD.ch"
#Include "PROTHEUS.ch"
#INCLUDE "APWEBEX.CH"
#INCLUDE "ACADEF.CH"
#define CR Chr(13)+Chr(10)
                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA410   ºAutor  ³Gustavo Henrique    º Data ³  27/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Solicitacao de Requerimentos								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA410()

Local cFiltro := nil
Local aCores 	:=	{{	"JBH_STATUS == '1'", "BR_VERDE"		},;		// Deferido
					{	"JBH_STATUS == '2'", "BR_PRETO"  	},;		// Indeferido
					{	"JBH_STATUS == '3'", "BR_AMARELO"	},;		// Pendente
					{	"JBH_STATUS == '4'", "BR_VERMELHO"	},;		// Atrasado
					{	"JBH_STATUS == '5'", "BR_AZUL"   	},;		// Aguardando Vaga
					{	"JBH_STATUS == '6'", "BR_CINZA"  	},;		// Cancelado
					{	"JBH_STATUS == '7'", "BR_MARRON" 	} }		// Pagamento Pendente
         
Private lExistJH3   := TCCanOpen(RetSqlName("JH3"))
Private lExistJHS 	:= TCCanOpen(RetSqlName("JHS"))
Private lExistJHR 	:= TCCanOpen(RetSqlName("JHR"))

Private aIndexJBH 		// Utilizada na funcao ACA410Fil
Private cCadastro := OemToAnsi( STR0007 )
Private lWebInc   := .F.
Private aRotina   := MenuDef() //Implementa menu funcional

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


// Ajusta o Dicionario de dados
AjustaSX()

If ExistBlock("AC410Fil")
	cFiltro	:= ExecBlock("AC410Fil", .F., .F.)
EndIf

ACmBrowse( 6, 1,22,75,"JBH" ,,,,,,aCores,,,,,,,,cFiltro )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse se a opcao de filtro foi utilizada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aIndexJBH # NIL
	EndFilBrw("JBH",aIndexJBH)
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA410Inc ºAutor  ³Gustavo Henrique    º Data ³  02/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencao de Solicitacoes de Requerimentos                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ACA410Inc( ExpC1, ExpN1, ExpN2 )                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Alias do cabecalho da Solicitacao de Requerimento    º±±
±±º          ³ExpN1: Recno do cabecalho da Solicitacao de Requerimento    º±±
±±º          ³ExpN2: Opcao do arotina                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA410                                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fael TI0920 ³ 23/4/02³      ³ Construcao da pagina web                 ³±±
±±³            ³        ³      ³ alteracao da Chamada da Fucao com a incl-³±±
±±³            ³        ³      ³ usao do parametro lWeb                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA410Inc( cAlias, nReg, nOpc)
                    
Local oMainWnd
Local lWebInc := IsBlind()
Local oDlg
Local aSize		:= MsAdvSize(, .F., 430 )
Local aInfo		:= {}
Local aObjects	:= {}
Local aButtons	:= {}
Local aWebCampo := {} // Tratamento Web
Local aAreaJBH
Local aArea    := {}
Local lDuplReq := GetNewPar("MV_ACVDREQ",.T.) // verifica se existe duplicidade na mesma solicitacao.

Local cCampo
Local cCodCli
Local cOrdem
Local cNewOrd
Local cDoc
Local cTipoReq  := ""	// Tipo do requerimento para identificar se deve inicializar a variavel cScript
Local cSolic	:= ""	// Codigo do solicitante para identificar se deve inicializar a variavel cScript
Local cStatus	:= ""	// Status dos departamentos do fluxo do Requerimento
Local nCont                                                
Local nUsado	:= 0
Local nOpcA		:= 0
Local nValor	:= 0
Local lUltimo
Local lOk
Local lRegDep
Local lFluxo
Local nLenaCols    
Local lUsaCliente 	 := GetNewPar("MV_ACUSACL", .F.)
Local aHelpEsp := {}
Local aHelpEng := {}
Local aHelpPor := {}
Local lExistJH3:= TCCanOpen(RetSqlName("JH3"))


Private cScript	:= ""	// Respostas dos campos do Script - campo JBH_RESPOS

Private oMsMGet

Private aCols		:= {}
Private aColsJD6	:= {}
Private aHeader		:= {}
Private aHeaderJD6	:= {}
 
 
Private aTela[0][0]
Private aGets[0]

Private cJBHLog  
Private cNumLog    

cJBHLog := ""
cNumLog := ""

If !lWebInc
            
	// Nao permite executar a rotina se o requerimento estiver cancelado.
	If (nOpc == 4 .or. nOpc == 5 .or. nOpc == 6) .and. JBH->JBH_STATUS == "6"
		Help("",1,"ACAA410_14")
		Return( .F. )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite atualizar o requerimento se o mesmo estiver indeferido ou Deferido OU			³
	//³ PERMITE atualizar o requerimento se o mesmo estiver Deferido e Situacao == 1 (Nao Retirado)	³
	//³ 	Na Alteracao de Requerimentos DEFERIDOS somente podem ser alterados os campos: 			³
	//³ 		JBH_STDOCU, JBH_DTSTDO, JBH_HRSTDO e JBH_OBSERV.									³
	//³ 	Esta alteracao foi feita para atender ao BOPS 101047.									³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ((nOpc == 5 .or. nOpc == 6) .and. JBH->JBH_STATUS $ "1|2") .or. (nOpc == 4 .AND. JBH->JBH_STDOCU<>'1')
		// Este Requerimento esta finalizado.
		Help("",1,"ACAA410_02")
		Return( .F. )
	EndIf	

	// Se tentar excluir ou alterar um requerimento jah iniciado
	If (nOpc == 4 .or. nOpc == 5) .and. ! Empty( JBH->JBH_DTINIC ) .and. JBH->JBH_STATUS # "1"
		// Este Requerimento esta em anaise e nao pode ser alterado ou excluido.
		Help("",1,"ACAA410_01")
		Return( .F. )
	EndIf
	                                                   
	// Nao permite atualizar o fluxo do Requerimento se este nao foi iniciado.
	If nOpc == 6 .and. Empty( JBH->JBH_DTINIC )
		// O fluxo deste Requerimento nao foi iniciado.
		Help("",1,"ACAA410_03")
		Return( .F. )
	EndIf
	
EndIf // !lWebInc
                
// Carrega o script do requerimento para a memoria
If nOpc == 2 .or. nOpc == 4 .or. nOpc == 6
	cScript := MSMM( JBH->JBH_MEMO2 )
	if !"|"$cScript
		JC3->( dbSetOrder(1) )
		if JC3->( dbSeek( xFilial("JC3")+JBH->JBH_TIPO+JBH->JBH_VERSAO ) )
			Aviso( STR0010, STR0053, {"Ok"} ) //"Script do Requerimento"###"Existe uma falha de integridade no script deste requerimento."
			Return .F.
		endif
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis da a MsMGet para cadastro do Configurador de Requerimentos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(dbSetOrder(1))
SX3->(dbSeek("JBH"))
While ( !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "JBH" )
	If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		cCampo := SX3->X3_CAMPO
		If lWebInc // Tratamento para pagina Web
			If SX3->X3_CONTEXT <> "V"			
	              M->&(cCampo) := JBH->(FieldGet(FieldPos(SX3->X3_CAMPO)))
	              AaDd(aWebCampo,{SX3->X3_CAMPO,;
	                              SX3->X3_ORDEM,;
	                              alltrim( X3Titulo() ),;
	                              SX3->X3_TIPO,;
	                              SX3->X3_TAMANHO,;
	                              SX3->X3_DECIMAL,;
	                              SX3->X3_F3})
			EndIf	
	    Else   
		   If	( SX3->X3_CONTEXT == "V"  .Or. (nOpc == 3) )
			    M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
   		   Else
		    	M->&(cCampo) := JBH->(FieldGet(FieldPos(SX3->X3_CAMPO)))
		   EndIf
		EndIf   
	EndIf
	SX3->(DbSkip())
EndDo

/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para chamada WEB³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

If lWebInc
   Return aWebCampo
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader para os itens do Configurador de Requerimentos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("JBI"))

While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "JBI"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeader,{Trim(X3Titulo()),;
                      SX3->X3_CAMPO,;
                      SX3->X3_PICTURE,;
                      SX3->X3_TAMANHO,;
                      SX3->X3_DECIMAL,;
                      SX3->X3_VALID,;
                      "",;
                      SX3->X3_TIPO,;
                      "",;
                      "" })
	EndIf
	SX3->(DbSkip())
End

JBJ->(dbSetOrder(1))                 
dbSelectArea( "JBI" )
dbSetOrder( 1 ) 

If dbSeek( xFilial( "JBI" ) + M->JBH_NUM )
	Do While ! EoF() .and. JBI_FILIAL == xFilial( "JBI" ) .and. JBI_NUM == M->JBH_NUM
		Aadd(aCols,Array(nUsado+1))
		nLenaCols := Len(aCols) 

 		For nCont := 1 To nUsado
			If aHeader[nCont][2] = "JBI_DDEP"
				aCols[nLenaCols][nCont] := Posicione("JBJ",1,xFilial("JBJ")+JBI->JBI_CODDEP,"JBJ_DESC")
			ElseIf aHeader[nCont][2] = "JBI_RESPON"	
					If lExistJH3
						aCols[nLenaCols][nCont] := Posicione( "JH3", 1, xFilial( "JH3" ) + Posicione("JBJ",1,xFilial("JBJ")+JBI->JBI_CODDEP,"JBJ_MATRES"), "JH3_NOME")
					Else
						aCols[nLenaCols][nCont] :=	Posicione( "SRA", 1, xFilial( "SRA" ) + Posicione("JBJ",1,xFilial("JBJ")+JBI->JBI_CODDEP,"JBJ_MATRES"), "RA_NOME")
					EndIf
			ElseIf aHeader[nCont][2] = "JBI_OBSERV"
				aCols[nLenaCols][nCont] := MSMM( JBI->JBI_MEMO1 )
			Else
				aCols[nLenaCols][nCont] := FieldGet(FieldPos(aHeader[nCont][2]))
			EndIf	
		Next nCont
		aCols[nLenaCols][nUsado+1] := .F.
		dbSkip()
	EndDo		
Else
	Aadd(aCols,Array(nUsado+1))
	For nCont := 1 To nUsado
	    aCols[1][nCont] := CriaVar(aHeader[nCont][2])
	Next nCont
	aCols[1][nUsado+1] := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader para Documentos X Solicitacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nUsado := 0

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JD6")

While !Eof() .and. SX3->X3_ARQUIVO == "JD6"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeaderJD6,{Trim(X3Titulo()),;
	                      SX3->X3_CAMPO,;
    	                  SX3->X3_PICTURE,;
        	              SX3->X3_TAMANHO,;
            	          SX3->X3_DECIMAL,;
                	      SX3->X3_VALID,;
	                      "",;
    	                  SX3->X3_TIPO,;
        	              "",;
            	          "" })
	EndIf
	dbSkip()	
EndDo

dbSelectArea( "JD6" ) 
dbSetOrder( 1 ) 
If dbSeek( xFilial( "JD6" ) + M->JBH_NUM )
	Do While ! EoF() .and. JD6_FILIAL == xFilial( "JD6" ) .and. JD6_NUM == M->JBH_NUM
		Aadd(aColsJD6,Array(nUsado+1))
		For nCont := 1 To nUsado
			If AllTrim(aHeaderJD6[nCont][2]) == "JD6_DDOC"
				aColsJD6[Len(aColsJD6)][nCont] := Tabela("F0",cDoc,.F.)
			Else
				aColsJD6[Len(aColsJD6)][nCont] := FieldGet(FieldPos(aHeaderJD6[nCont][2]))
				If AllTrim(aHeaderJD6[nCont][2]) == "JD6_DOC"
					cDoc := aColsJD6[Len(aColsJD6)][nCont]
				EndIf	
			EndIf	
		Next nCont
		aColsJD6[Len(aColsJD6)][nUsado+1] := .F.
		dbSkip()
	EndDo		
Else
	Aadd(aColsJD6,Array(nUsado+1))
	For nCont := 1 To nUsado
	    aColsJD6[1][nCont] := CriaVar(aHeaderJD6[nCont][2])
	Next nCont
	aColsJD6[1][nUsado+1] := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Divide a tela horizontalmente para os objetos enchoice e area para getdados + botoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 100, 100, .T., .T., .F. } ) // Enchoice

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[4], 1, 1 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao dos botoes da EnchoiceBar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aButtons, { 'SOLICITA' , {|| ACA410Script( @cScript, nOpc, @cTipoReq, @cSolic ) }	    , STR0010 , STR0054 } )	// Script do Requerimento 	- "Script"
aAdd( aButtons, { 'BMPGROUP' , {|| ACA410Fluxo( nOpc, @cScript ) }							, STR0011 , STR0055 } )	// Fluxo dos Departamentos  - "Fluxo DP"
aAdd( aButtons, { 'PROJETPMS', {|| ACA410Doc( nOpc ) }									  	, STR0035 , STR0056 } )	// Documentos               - "Docum."
aAdd( aButtons, { 'BMPDEL'   , {|| Iif( Inclui .or. nOpc == 2, NIL, ACA410Can( oDlg ) ) }	, STR0038 , STR0062 } )	// Cancelar Solicitação     - "Cancelar"
aAdd( aButtons, { 'BMPVISUAL', {|| Iif( Inclui, NIL, A410ImpProt()) }					    , STR0051 , STR0057 } )	// Protocolo                - "Protoc."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE para criação de botoes de usuario na Enchoicebar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if ExistBlock("AC410BUT") .And. nOpc == 6
	aButtons := ExecBlock("AC410BUT", .F., .F., {aButtons})
endif    
// Solicitacao de Requerimento
DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0007 ) FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL	

oMsMGet := MsMGet():New( cAlias, nReg, nOpc, , , , , aPosObj[1], If( nOpc == 4 .or. nOpc == 6, { "JBH_OBSERV", "JBH_STDOCU" }, NIL ), 3, , , ,oDlg, , .T. )

ACTIVATE MSDIALOG oDlg ON INIT ;
	EnchoiceBar( oDlg, { || Iif(Obrigatorio(aGets,aTela) .and. A410ValScp( M->JBH_TIPO, M->JBH_VERSAO, cScript, nOpc ) .and.;
	Iif( Inclui, A410VerDoc(), .T. ) .and. A410Branco( .T. ),(nOpcA:=1,oDlg:End()),nOpcA:=0) },{|| oDlg:End() },,aButtons )

If nOpcA # 1

	RollBackSX8()

Else

	// caso seja inclusao, verificar se existe um mesmo requerimento pendente para a mesma solicitacao
	if nOpc == 3                  
	   if lDuplReq 
			aArea := GetArea()
		   JBH->( dbsetorder(5) )
			if JBH->(dbseek(xFilial("JBH")+M->JBH_CODIDE))
				While ! JBH->(EOF()) .AND. xFilial("JBH")+M->JBH_CODIDE == JBH->(JBH_FILIAL+JBH_CODIDE)
		
					If ExistBlock("AC410Rep")
						If ! ExecBlock("AC410Rep", .F., .F., {cScript} )
							Restarea(aArea)
							Return .F.
						EndIf
					Elseif M->JBH_TIPO == JBH->JBH_TIPO
						//1=Deferido;2=Indeferido;3=Pendente;4=Atrasado;5=Aguardando Vaga;6=Cancelado;7=Pagamento Pendente
						If JBH->JBH_STATUS $ "3/4/5/7"
							MsgAlert(STR0066+alltrim( JBH->JBH_NUM )+STR0067+CHR(13)+CHR(10)+STR0068)
							Restarea(aArea)
							Return .F.
						endif
					endif
		
					JBH->( dbskip() )
				End
			Endif            
			Restarea(aArea)
		endif
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o requerimento passando as respostas do script (cScript) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
		ACA410Grava( nOpc, cScript )
	End Transaction

	aAreaJBH := JBH->( GetArea() )
	
	// Posiciona a tabela de Configuracao do Requerimento
	JBF->( dbSetOrder( 1 ) ) // JBF_FILIAL + JBF_COD + JBF_VERSAO
	JBF->( dbSeek( xFilial( "JBF" ) + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso esteja incluindo o Requerimento executa a Regra 1 da Configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 3                   
                    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Caso seja solicitante externo e o requerimento tenha valor      ³
        //³ verifica se nao eh necessario incluir o solicitante no cadastro ³
        //³ de clientes                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If JBH->JBH_TIPSOL == "4" .and. ( JBF->JBF_VALOR # 0 .or. ! Empty( JBF->JBF_REGVAL ) ) .and. JBH->JBH_GERABL == "1"
			
			JCR->( dbSetOrder(1) )
			JCR->( dbSeek(xFilial("JCR")+PadR(JBH->JBH_CODIDE, TamSX3("JCR_RG")[1])) )

			Begin Transaction
	
	
				dbSelectArea("SA1")
				SA1->( dbSetOrder(3) )	 

				if lUsaCliente .and. SA1->(dbSeek(xFilial() + JCR->JCR_CPF ))
					cCodCli := SA1->A1_COD
				else
					SA1->( dbSetOrder(1) )
					nSaveSX8 := GetSX8Len()
					cCodCli := GetSXENum("SA1","A1_COD")

					While (GetSX8Len() > nSaveSX8)
						ConfirmSX8()
					End
				
					While SA1->( dbSeek(xFilial("SA1") + cCodCli) )
						nSaveSX8 := GetSX8Len()
						cCodCli  := GetSXENum("SA1","A1_COD")
						While (GetSX8Len() > nSaveSX8)
							ConfirmSX8()
						End
					End
				endif
	
				dbSelectArea("SA1")
				SA1->( dbSetOrder(1) )	 
				If SA1->(dbSeek(xFilial("SA1")+cCodCli+"01") )
					RecLock("SA1", .F.)
				else
					RecLock("SA1", .T.)
				endif	                       

				SA1->A1_FILIAL	:= xFilial("SA1")
				SA1->A1_COD		:= cCodCli
				SA1->A1_LOJA	:= "01"
				SA1->A1_NOME	:= JCR->JCR_NOME
				SA1->A1_NREDUZ	:= JCR->JCR_NOME
				SA1->A1_PESSOA	:= "F"
				SA1->A1_TIPO	:= "F"
				SA1->A1_END		:= JCR->JCR_END
				SA1->A1_MUN		:= JCR->JCR_CIDADE
				SA1->A1_EST		:= JCR->JCR_EST
				SA1->A1_BAIRRO	:= JCR->JCR_BAIRRO
				SA1->A1_CEP		:= JCR->JCR_CEP
				SA1->A1_TEL		:= JCR->JCR_FRESID
				SA1->A1_ENDCOB	:= JCR->JCR_ENDCOB
				SA1->A1_CGC		:= JCR->JCR_CPF
				SA1->A1_EMAIL	:= JCR->JCR_EMAIL
				SA1->A1_RG		:= JCR->JCR_RG
				SA1->A1_DTNASC	:= JCR->JCR_DTNASC
				SA1->A1_BAIRROC	:= JCR->JCR_BAICOB
				SA1->A1_CEPC	:= JCR->JCR_CEPCOB
				SA1->A1_MUNC	:= JCR->JCR_CIDCOB
				SA1->A1_ESTC	:= JCR->JCR_ESTCOB
				SA1->A1_NATUREZ	:= &(GetMv("MV_ACNATMT"))
				SA1->( MsUnlock() )
		
				SA1->( ConfirmSX8() )
			
			End Transaction
		
		EndIf
        
        // Se o tipo gera titulo, grava status "7=Pagamento Pendente"
        If Empty( JBH->JBH_DTINIC ) .and. ( JBF->JBF_VALOR # 0 .or. ! Empty( JBF->JBF_REGVAL ) )
        	RecLock( "JBH", .F. )
        	JBH->JBH_STATUS := "7"
        	JBH->( MsUnlock() )
        EndIf		
        
		// Imprime o documento associado ao requerimento
		If JBF->( ! Empty( JBF_DOCUM ) .and. ! Empty( JBF_REGDOC ) )
			Eval( &( "{ || " + JBF->JBF_REGDOC + " }" ) )
		EndIf

		// Executa a Regra1 informada no configurador do requerimento.
		If ( JBF->JBF_VALOR == 0 .and. Empty( JBF->JBF_REGVAL ) ) .or. JBH->JBH_GERABL == "2"
			ACExecRegra1( JBH->JBH_NUM )
		Else         
			If ! Empty( JBF->JBF_VALOR )
				nValor := JBF->JBF_VALOR
			ElseIf ! Empty( JBF->JBF_REGVAL )
				nValor := Eval( &( "{ ||" + JBF->JBF_REGVAL + "}" ) )
				If ValType( nValor ) # "N"
					nValor := 0
				EndIf
			EndIf
					
		If ( ExistBlock ("ACAA410req") )
			if (ExecBlock( "ACAA410req", .F., .F.) == .T.)
				ACReqFin( JBH->JBH_NUM, Left( JBH->JBH_CODIDE, 15 ), dDataBase, nValor * JBH->JBH_QUANT, .F., "REQ410", JBH->JBH_TIPSOL == "4")
			endif
		else
			ACReqFin( JBH->JBH_NUM, Left( JBH->JBH_CODIDE, 15 ), dDataBase, nValor * JBH->JBH_QUANT, .F., "REQ410", JBH->JBH_TIPSOL == "4")
		endif
		
		EndIf	

		JBH->( RestArea( aAreaJBH ) )

		// Emite o Boleto, se necessario.
		ACA410Bol( cAlias, nReg, nOpc )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso escolheu a opcao "Manutencao" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf nOpc == 6

		lUltimo := .F.		// Indica se eh o ultimo departamento do fluxo do Requerimento e ainda nao atualizou o status
		lRegDep := .T.		// Indica se executou a regra do departamento
		lFluxo  := .T.		// Indica se o fluxo dos departamento esta encerrado, e todos os departamentos indicaram o status
		cStatus := "3"		// Indica que o item do fluxo do Requerimento estah pendente

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	    //³ Verifica se mudou o status do Requerimento. O padrao eh 3 (Pendente) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCont := 1 To Len( aCols )
		                                        
			If Empty( aCols[ nCont, GDFieldPos( "JBI_DTSAI" ) ] )
			
				cStatus := aCols[nCont,GDFieldPos("JBI_STATUS")]
				lUltimo := ( nCont == Len( aCols ) )
				lFluxo  := .F.
				


				Exit
				
			EndIf
		
		Next nCont
		     
		nCont := Min( nCont, Len(aCols) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	    //³ Se o fluxo dos departamentos estiver encerrado, guarda o status do ultimo departamento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lFluxo
			cStatus := aCols[Len(aCols),GDFieldPos("JBI_STATUS")]
		endif	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	    //³ Caso seja indeferido ou deferido e for o ultimo departamento executa ³
       	//³ a Regra 2 pois chegou ao final do Requerimento.                      ³
       	//³ Soh ira executar algum processo se o status do departamento do       ³
       	//³ usuario foi modificado para "1-Deferido" ou "2-Indeferido".          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cStatus == "2" .or. (cStatus == "1" .and. lUltimo ) .or. lFluxo

			lOk := .T.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	    //³ Se foi deferido, verifica se existe algum documento pendente e ³
	   	    //³ tenta executar as regras do departamento e final               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cStatus == "1"
				
				JD6->( dbSetOrder( 1 ) )
				JD6->( dbSeek( xFilial( "JD6" ) + JBH->JBH_NUM ) )
				
				Do While JD6->( ! EoF() .and. JD6_FILIAL == xFilial( "JD6" ) .and. JD6_NUM == JBH->JBH_NUM )
				                              
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Se existir algum documento pendente, e obrigatorio nao defere o ³
			   	    //³	requerimento e continua  com status pendente.					³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    If JD6->( JD6_TPBLOQ == "2" .and. JD6_STATUS == "1" .and. JD6_OBRIGA == "1" )
				    	// Este requerimento nao pode ser deferido.
				    	// Verifique se existe algum documento pendente.
				    	//ÚÄÄÄÄÄÄ¿
						//³HELP'S³
						//ÀÄÄÄÄÄÄÙ
						// Espanhol
						Aadd(aHelpEsp,"")
						// Portugues
						Aadd(aHelpPor,"Este requerimento nao pode ser deferido.")
						Aadd(aHelpPor,"Verifique se há documentos pendentes.")
						// Ingles    
						Aadd(aHelpEng,"")
						
						PutHelp("S"+"ACAA410_10",aHelpPor,aHelpEng,aHelpEsp,.T.)
						Help( "", 1, "ACAA410_10" )
				    	lOk := .F.
				    	Exit
				    EndIf					
				     
					JD6->( dbSkip() )
				
				EndDo
				
				If lOk
                                 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Executa a regra de processamento do departamento se o mesmo ainda estiver analisando a solicitacao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ! lFluxo
					
			        	JBG->( dbSetOrder( 1 ) )
			        	JBG->( dbSeek( xFilial( "JBG" ) + JBH->( JBH_TIPO + JBH_VERSAO ) + aCols[ nCont, GDFieldPos("JBI_ORDEM") ] ) )
				        	
			        	If ! Empty( JBG->JBG_REGPRC )
			        	 
							// Executa a regra de processamento do departamento
						   	lOk := Eval( &( "{ ||" + JBG->JBG_REGPRC + "}" ) )
	    					lOk := If( ValType( lOk ) # "L", .F., lOk )
	    					 
	    					If ! lOk
	    					
								RecLock( "JBI", .F. )
								JBI->JBI_STATUS := "3"
								JBI->( MsUnlock() )
				    					
								RecLock( "JBH", .F. )
								JBH->JBH_STATUS := Iif(JBF->JBF_AGVAGA == "1","5","3")  //3-Pendente, 5-Aguardando vaga
								JBH->( MsUnlock() )


								// A regra do departamento nao foi executada. 
								// Selecione a opcao "Manutencao" e tente finalizá-lo novamente.
								Help( "", 1, "ACAA410_12" )
	    					
	    					EndIf 
	    					      
	    					// Indica que a regra do departamento foi executada
	    					lRegDep := lOk
			        	
			        	EndIf
			        	
			        EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Executa a regra final se a mesma existir e executou a regra do departamento com sucesso ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 	If lOk .and. ! Empty( JBF->JBF_REGRA2 ) 
				         
						lOk := Eval( &( "{ ||" + JBF->JBF_REGRA2 + "}" ) )
						lOk := If( ValType( lOk ) # "L", .F., lOk )

						If ! lOk												                                
							// A segunda regra deste requerimento não foi executada. 
							// Selecione a opcao "Manutencao" e tente finalizá-lo novamente.
							Help( "", 1, "ACAA410_07" )
		
						EndIf

					EndIf
						
				EndIf
				
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³ Envia e-mail para o solicitante informando sobre o status final da solicitacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    		If lOk .and. lRegDep .and. iif( ! ExistBlock( "ACA410Sol" ), .T., ExecBlock( "ACA410Sol", .F., .F. ) )
				ACMsgSolic( cStatus, .T., aCols[ iif( ! lFluxo, nCont, Len( aCols ) ), GDFieldPos( "JBI_OBSERV" ) ] )
			EndIf

			JBH->( RestArea( aAreaJBH ) )

			Begin Transaction

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		        //³ Atualiza data e hora de saida do departamento se executou apenas a regra do departamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBI->( dbSetOrder( 1 ) )
				JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM + aCols[ nCont, GDFieldPos( "JBI_ORDEM" ) ] ) )
						
				if !lFluxo
					RecLock( "JBI", .F. )
					if lRegDep .and. lOk
						JBI->JBI_DTSAI := Date()
						JBI->JBI_HRSAI := Time()
					else
						JBI->JBI_STATUS := "3"	// Pendente
					endif
					JBI->( msUnlock() )
				endif
				    
			    If lRegDep .and. lOk
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Atualiza o status do header da solicitacao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock( "JBH", .F. )
					JBH->JBH_STATUS := cStatus
					JBH->( msUnlock() )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza versão do curso padrão na analise curricular³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cStatus == "1"
						JCS->( dbSetOrder(1) ) 		// JCS_FILIAL+JCS_NUMREQ
						If JCS->( dbSeek( xFilial("JCS") + JBH->JBH_NUM ) ) .and. Empty(JCS->JCS_VERSAO)
							RecLock("JCS", .F.)
							JCS->JCS_VERSAO := Posicione("JAH", 1, xFilial("JAH")+JCS->JCS_CURSO, "JAH_VERSAO")
						    JCS->( MsUnLock() ) 
						Endif
					Endif
					
				EndIf
	
			End Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	    //³ Nao eh o ultimo departamento e o departamento deferio sua parte ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf cStatus == "1" .and. ! lUltimo		

			cOrdem  := aCols[ nCont, GDFieldPos( "JBI_ORDEM" ) ]
			cNewOrd := StrZero( Val( aCols[ nCont, GDFieldPos( "JBI_ORDEM" ) ] ) + 1, 2 )
			lOk		:= .T.               

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	    //³ Executa a regra de processamento do departamento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	JBG->( dbSetOrder( 1 ) )
        	JBG->( dbSeek( xFilial( "JBG" ) + JBH->( JBH_TIPO + JBH_VERSAO ) + cOrdem ) )
			        	
        	If ! Empty( JBG->JBG_REGPRC )
		        	
				// Executa a regra de processamento do departamento
				lOk := Eval( &( "{ ||" + JBG->JBG_REGPRC + "}" ) )
				lOk := If( ValType( lOk ) # "L", .F., lOk )
				JBH->( RestArea( aAreaJBH ) )
		        	
        	EndIf

			If ! lOk
			
				// A regra do departamento nao foi executada. 
				// Selecione a opcao "Manutencao" e tente finalizá-lo novamente.				
				Help( "", 1, "ACAA410_12" )                                    
				
			Else
			    if !ExistBlock( "AC410Fun" ) 
			   		ACMsgFunc( cNewOrd, aCols[ nCont, GDFieldPos( "JBI_OBSERV" ) ] )
				ElseIf ExecBlock( "AC410Fun")   
				 	ACMsgFunc( cNewOrd, aCols[ nCont, GDFieldPos( "JBI_OBSERV" ) ] )
				EndIf				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   	    //³ Envia e-mail para o aluno quando o primeiro departamento deferir ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Val( cOrdem ) == 1 .and. iif( ! ExistBlock( "ACA410Sol" ), .T., ExecBlock( "ACA410Sol", .F., .F. ) )
					ACMsgSolic( "3", .T., aCols[ nCont, GDFieldPos( "JBI_OBSERV" ) ] )
				EndIf	
			
			EndIf
                                    
			Begin Transaction
                      
				JBI->( dbSetOrder( 1 ) )
				JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM + cOrdem ) )

				If ! lOk
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Caso nao tenha executado a regra do departamento, volta o status para pendente ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock( "JBI", .F. )
					JBI->JBI_STATUS := "3"
					JBI->( MsUnlock() )
	
				Else
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Atualiza dados de saida do departamento do fluxo ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock( "JBI", .F. )
					JBI->JBI_DTSAI := Date()
					JBI->JBI_HRSAI := Time()
					JBI->( MsUnlock() )
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Verifica se o status do cabecalho do Requerimento estava atrasado ³
			   	    //³ se estiver muda para 3-Pendente									  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If JBH->JBH_STATUS == "4"
						RecLock( "JBH", .F. )
						JBH->JBH_STATUS := "3"
						JBH->( MsUnlock() )
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   	    //³ Atualiza dados do novo departamento e envia e-mail para o responsavel ³
			   	    //³ Atualiza dados de saida do departamento do fluxo 					  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBI->( dbSetOrder( 1 ) )
					JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM + cNewOrd ) )
		                                
					RecLock( "JBI", .F. )
					JBI->JBI_DTENT := dDataBase
					JBI->JBI_HRENT := Time()
					JBI->( MsUnlock() )
		
				EndIf
		    
		    End Transaction
		    
		EndIf

	EndIf
    
	// Caso esteja visualizando nao executa a regra de confirmacao
	If nOpc # 2 .and. JBH->JBH_STATUS # "1"	
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa regra de confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! Empty( JBF->JBF_REGCON )
			Eval( &( "{ ||" + JBF->JBF_REGCON + "}" ) )
			JBH->( RestArea( aAreaJBH ) )
		EndIf

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua validação de tabelas de Log para inclusão de todas operações ³
	//³relacionadas a requerimentos                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	if lExistJHS .and. lExistJHR
		if !lWebInc
			ACLogRequer(JBH->JBH_NUM,nOpc,JBH->JBH_CODIDE)
		endif 
	endif

EndIf

dbSelectArea( cAlias )

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA410Grava³ Autor ³ Gustavo Henrique      ³ Data ³ 02/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes as tabelas			³±±
±±³          ³JBH(Solicitacao de Requerimento) e JBI(Itens da Solicitacao	³±±
±±³          ³de Requerimentos)    										    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA410Grava(nOpc)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = 3-Inclusao,4-Alteracao,5-Exclusao                   ³±±
±±³          ³ EXPC1 = Script do Requerimento para gravacao no campo       ³±±
±±³          ³         JBH_RESPOS.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA410	        									    	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACA410Grava( nOpc, cScript,lWeb, aWebRet, lSession )

Local lAtuDados  := .F.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local lAchou	 := .T.	// Indica se existem itens do fluxo do Requerimento
Local lDeferido  := .T.	// Indica se algum departamento indeferiu o requerimento
Local nInd       := 0		// Indexador de laco For/Next
Local nPosCpo	 := 0		// Posicao do campo no aCols
Local nCpo       := 0		// Indexador de laco For/Next para gravacao de campos
Local nExc		 := 0		// Numero de itens excluidos
Local cMemo		 := ""		// Campo memo JBI_OBSERV
Local nMemo		 := 0		// Numero do campo JBI_MEMO1 referente no aCols
Local aColsJBI	 := {}
Local aHeaderJBI := {}
Local nPosDoc	 := 0
Local cWebNum    := ""

Default aWebRet	:= {}
Default lWeb	:=.F.
default lSession := .F.

If !lWeb
   nPosDoc	 := aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_DOC" } )
EndIf   

If nOpc == 2	// Caso esteja visualizando retorna.
	Return .T.
EndIf                       

JBH->(dbSetOrder( 1 ))

If JBH->(dbSeek( xFilial( "JBH" ) + M->JBH_NUM ))
	RecLock("JBH",.F.)
Else
	RecLock("JBH",.T.)
EndIf    

If nOpc == 5
	// Exclui Header da Configuracao do Requerimento
	JBH->( dbDelete() )
	MSMM(JBH_MEMO1,,,,2)
	MSMM(JBH_MEMO2,,,,2)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta Valor na SE1 caso Exclusao - Denis Dias - 16/03/05               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE1->( dbSetOrder(9) ) 	// NumDoc + Prefixo + Cliente + Loja		
    If SE1->( dbSeek( xFilial( "SE1" ) + M->JBH_NUM ) ) .And. SE1->E1_SALDO == SE1->E1_VALOR			    
 		RecLock( "SE1", .F. )
 		SE1->( dbDelete() )
		SE1->( MsUnlock() )				
    EndIf			    
	
Else
    
	If nOpc == 3		// Inclusao

		JBH->JBH_FILIAL := xFilial( "JBH" )        
        JBH->JBH_NUM := M->JBH_NUM
       
		JBH->( ConfirmSX8() )

	EndIf
	
	If nOpc # 6
 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos genericos( Alteracao ou Inclusao) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ! lweb
															
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Na Alteracao de Requerimentos DEFERIDOS somente podem ser alterados os campos: ³
			//³ 	JBH_STDOCU, JBH_DTSTDO, JBH_HRSTDO e JBH_OBSERV.						   ³
			//³ Esta alteracao foi feita para atender ao BOPS 101047.						   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc == 4 .and. JBH->JBH_STATUS	== "1"	// Alteracao de Requerimento DEFERIDO
				JBH->JBH_STDOCU	:= M->JBH_STDOCU
				JBH->JBH_DTSTDO	:= M->JBH_DTSTDO
				JBH->JBH_HRSTDO	:= M->JBH_HRSTDO
				MSMM(JBH_MEMO1,TamSx3("JBH_OBSERV")[1],,M->JBH_OBSERV,1,,,"JBH","JBH_MEMO1")	// Observacoes
            Else
		   		For nInd := 1 To (Fcount())
					If (!AllTrim(Field(nInd)) $ "JBH_FILIAL|JBH_NUM|JBH_OBSERV|JBH_MEMO1|JBH_RESPOS|JBH_MEMO2")
		    			If TYPE("M->"+(Alltrim( Field(nInd) ))) != "U"
		    				FieldPut(nInd,&("M->"+(Field(nInd))))
						Endif                                                    
			    	EndIf		   		
		   		Next nInd 

				If JBH->JBH_GERABL == "1"	// 1=Sim;2=Nao
					JBH->JBH_STATUS	:= "7"
				Else
					JBH->JBH_STATUS	:= "3"
					JBH->JBH_DTINIC	:= dDatabase
					JBH->JBH_HRINIC	:= Time()
				Endif
		
				If nOpc == 3	// Inclusao
					MSMM(,TamSx3("JBH_OBSERV")[1],,M->JBH_OBSERV,1,,,"JBH","JBH_MEMO1")		// Observacoes
					MSMM(,TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2")		// Script
				Else
					MSMM(JBH_MEMO1,TamSx3("JBH_OBSERV")[1],,M->JBH_OBSERV,1,,,"JBH","JBH_MEMO1")	// Observacoes
					MSMM(JBH_MEMO2,TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2")			// Script
				EndIf
	        EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos genericos( Alteracao ou Inclusao) Web ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		else 
			
			JBH->JBH_TIPO	:= Iif (lSession, ALLTRIM(Httpsession->sec_tipo), ALLTRIM(Httppost->cTipo))
			JBH->JBH_VERSAO	:= Iif (lSession, ALLTRIM(Httpsession->sec_versao), ALLTRIM(Httppost->cVersao))	
			JBH->JBH_TIPSOL	:= iif(HttpSession->acesso == "A","2","1") 
 			JBH->JBH_CODIDE	:= ALLTRIM(HttpSession->ra)
			JBH->JBH_NOME	:= Posicione("JA2",1,xFilial("JA2")+ALLTRIM(HttpSession->ra),"JA2_NOME")
			JBH->JBH_DATA	:= Date()
			JBH->JBH_QUANT	:= 1
			JBH->JBH_DTPART	:= Date()
		   	JBH->JBH_STDOCU := IIf(Empty(JBH->JBH_STDOCU),"1", JBH->JBH_STDOCU)
           
			If HttpSession->nValor > 0
				JBH->JBH_STATUS	:= "7"
				JBH->JBH_GERABL	:= "1"
			Else
				JBH->JBH_STATUS	:= "3"
				JBH->JBH_GERABL	:= "2"
				JBH->JBH_DTINIC	:= Date()		
				JBH->JBH_HRINIC	:= Time()			
			Endif

			//Status: 1=Deferido;2=Indeferido;3=Pendente;4=Atrasado;5=Aguardando Vaga;6=Cancelado;7=Pagamento Pendente

			If nOpc == 3	// Inclusao
				MSMM(,TamSx3("JBH_OBSERV")[1],,aWebRet[1][3],1,,,"JBH","JBH_MEMO1")		// Observacoes
				MSMM(,TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2")		// Script
			Else	
				MSMM(JBH_MEMO1,TamSx3("JBH_OBSERV")[1],,aWebRet[1][3],1,,,"JBH","JBH_MEMO1")	// Observacoes
				MSMM(JBH_MEMO2,TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2")			// Script
			EndIf  

		Endif					 					

	Else

		If ! Empty( cScript )	
			MSMM(JBH_MEMO2,TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2")			// Script           
		EndIf

	EndIf

EndIf

JBH->( MsUnlock() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soh grava os dados do departamento e documento se nao for status 1=Deferido ³
//³ pois o usuario pode alterar a situacao do documento quando a solicitacao    ³
//³ estiver como o status "1=Deferido".                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JBH->JBH_STATUS # "1"
         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao do fluxo do Requerimento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBI")		// Itens da Configuracao do Requerimento
	dbSetOrder(1)   		// Ordem: Numero do Req. + Ordem
	
	For nInd := 1 To Len(aCols)
	
		// Verifica se algum departamento indeferiu o requerimento
		If lDeferido .and. !lWeb
			lDeferido := ! (aCols[1,GDFieldPos("JBI_STATUS")] == "2")
		EndIf	
		lAchou := JBI->( dbSeek( xFilial("JBI") + M->JBH_NUM + StrZero( nInd, 2 ) ) )
		
		If lAchou
	
			RecLock("JBI",.F.)
			    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc == 5) .or. GDDeleted(nInd) 			
				MSMM(JBI_MEMO1,,,,2)
				JBI->( dbDelete() )  			
	       	    nExc ++
			Else			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando Alteracao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAtuDados := .T.
			EndIf
	
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui se a linha do aCols nao estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !GDDeleted(nInd) .or. lweb
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Verifica o Valor do Requerimento .
				// Se valor for igual a Zero inicializa o Fluxo do Requerimento 
				// com data e Hora no Departamento Inicial. (Somente para Web)

				RecLock("JBI",.T.)
		
				JBI->JBI_FILIAL := xFilial("JBI")
				JBI->JBI_NUM    := M->JBH_NUM
				JBI->JBI_ORDEM  := StrZero(nInd-nExc,2)

				If lWeb
					If  nInd == 1 .and. HttpSession->nValor = 0
						JBI->JBI_DTENT 	:= dDatabase
						JBI->JBI_HRENT 	:= SUBSTR(Time(),1,5)      	
					EndIf
				else
					If  nInd == 1 .and. JBH->JBH_GERABL == "2"
						JBI->JBI_DTENT 	:= dDatabase
						JBI->JBI_HRENT 	:= SUBSTR(Time(),1,5)      	
					EndIf
				EndIf
							
				lAtuDados := .T.
					
		    EndIf
	
		EndIf
		
		If lAtuDados 
	                                  
			If nOpc # 6
				For nCpo := 1 To JBI->( FCount() )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	        If AllTrim(JBI->( Field(nCpo) ))=="JBI_ORDEM"
	  					JBI->( FieldPut(nCpo,StrZero(nInd-nExc,2)) )
		   	   	    ElseIf AllTrim(JBI->( Field(nCpo) )) == "JBI_MEMO1"
	   		   	    	nMemo := nCpo
	   			   	ElseIf lWeb .and. ( AllTrim(JBI->( Field(nCpo) )) == "JBI_DTENT" .or. AllTrim(JBI->( Field(nCpo) )) == "JBI_HRENT" )
				   		Loop
					Else		
		   		   		nPosCpo := GDFieldPos(JBI->( Field(nCpo) ))
						If nPosCpo > 0
							JBI->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
						EndIf
	    	       	EndIf
	    	
				Next nCpo
			Else
				nPosCpo := GDFieldPos("JBI_STATUS")
				nMemo   := GDFieldPos("JBI_OBSERV")
				JBI->JBI_STATUS := aCols[nInd][nPosCpo]
			EndIf	
	
			// Grava as observacoes (Mensagem por e-mail)
	
	        If lWeb
			   cMemo:=M->JBH_OBSERV   
			Else   
	           cMemo := aCols[nInd,nMemo]
	        Endif
	        If lAchou
			   MSMM(JBI_MEMO1,TamSx3("JBI_OBSERV")[1],,cMemo,1,,,"JBI","JBI_MEMO1")		// Observacoes
			Else	
			   MSMM(,TamSx3("JBI_OBSERV")[1],,cMemo,1,,,"JBI","JBI_MEMO1")
	        EndIf
			
			lAtuDados := .F.
		EndIf
		JBI->( MsUnLock() )
	
	Next nInd
	
	if !lweb
		// Guarda aCols da tabela JBI
		aColsJBI	:= aClone( aCols )
		aHeaderJBI	:= aClone( aHeader )

		aCols		:= aClone( aColsJD6 )
		aHeader		:= aClone( aHeaderJD6 )
		
		
		dbSelectArea("JD6")		// Documentos X Requerimento
		dbSetOrder(1)   		// Ordem: Codigo do Tipo + Versao + Documento
		
		For nInd := 1 To Len(aColsJD6)
			If JD6->( dbSeek( xFilial("JD6") + M->JBH_NUM + aColsJD6[nInd][nPosDoc] ) )
				
				RecLock("JD6",.F.)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc == 5) .or. GDDeleted(nInd)
					JD6->( dbDelete() )
				Else
					lAtuDados := .T.
				EndIf
				
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclui se a linha do aCols nao estiver deletada e estiver com documento  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !GDDeleted(nInd)
					If ! Empty( aCols[nInd][GDFieldPos("JD6_DOC")] )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inclusao de registros e atualizacao de campos chaves ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock("JD6",.T.)
						JD6->JD6_FILIAL	:= xFilial("JD6")
						JD6->JD6_NUM	:= M->JBH_NUM
						JD6->JD6_DOC	:= aColsJD6[nInd][nPosDoc]
						lAtuDados := .T.
					EndIf
				EndIf
				
			EndIf
			
			If lAtuDados
				
				nCampos := JD6->( FCount() )
				
				For nCpo := 1 To nCampos
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCpo := GDFieldPos(JD6->( Field(nCpo) ))
					
					If nPosCpo > 0
						JD6->( FieldPut(nCpo,aColsJD6[nInd][nPosCpo]) )
					EndIf
					
				Next nCpo
				
				lAtuDados := .F.
				
			EndIf
			
			JD6->( MsUnLock() )
			
		Next nInd
		aCols	:= aClone( aColsJBI )
		aHeader := aClone( aHeaderJBI )
		
	endif // ! web

EndIf
              
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA410Solic³ Autor ³ Gustavo Henrique      ³ Data ³ 03/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a consulta, valida, busca nome e e-mail do solicitante³±±
±±³          ³escolhido.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACA410Solic(nTipo)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPN1 - Tipo da validacao: 1 - Abertura da tela de consulta   ³±±
±±³          ³                           2 - Validacao do codigo digitado   ³±±
±±³          ³                           3 - Nome a ser exibido na tela     ³±±
±±³          ³                           4 - E-Mail do candidato/aluno/     ³±±
±±³          ³                               externo/funcionario.           ³±±
±±³          ³EXPL2 - Indica se estah sendo chamada da rotina de solicitacao³±±
±±³          ³        de requerimentos ou nao, para utilizar o e-mail da    ³±±
±±³          ³        variavel M-> de memoria ou da tabela JBH.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA410Solic( nTipo, lSolic, lWeb, lSession )
Local xRet 
Local cTipo
Local cCodDep
Local nCont
Local lBranco		
Local nLenaCols
Local lExistJH3   := TCCanOpen(RetSqlName("JH3"))
  
Default lWeb := IsBlind()
Default lSolic := .F.     
Default lSession := .F.

If nTipo == 2
                                                                          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca os departamentos da configuracao de requerimento escolhida ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols	:= {}               	
	nLenH	:= Len( aHeader )
	
	JBG->( dbSetOrder( 1 ) )
	
	if  lWeb
		M->JBH_TIPO    := Iif (lSession, ALLTRIM(Httpsession->sec_tipo), ALLTRIM(Httppost->ctipo))
		M->JBH_VERSAO  := Iif (lSession, ALLTRIM(Httpsession->sec_versao), ALLTRIM(Httppost->cversao))
	endif
	                             
	JBG->( dbSeek( xFilial( "JBG" ) + M->JBH_TIPO + M->JBH_VERSAO ) )
	
	While JBG->( ! EoF() .and. JBG_FILIAL == xFilial("JBG") .and. JBG_COD == M->JBH_TIPO .and. JBG_VERSAO == M->JBH_VERSAO )
		
		Aadd( aCols, Array( nLenH + 1 ) )
		
		nLenaCols := Len(aCols)
	
	    cCodDep := ACRetDep()
	    
		For nCont := 1 To nLenH

			If aHeader[nCont][2] = "JBI_ORDEM"
				aCols[nLenaCols][nCont] := JBG->JBG_ORDEM
			ElseIf aHeader[nCont][2] = "JBI_CODDEP"
				aCols[nLenaCols][nCont] := cCodDep
			ElseIf aHeader[nCont][2] = "JBI_DDEP" 
				dbselectarea("JBJ")
				aCols[nLenaCols][nCont] := Posicione("JBJ",1,xFilial("JBJ")+cCodDep,"JBJ_DESC")
			ElseIf aHeader[nCont][2] = "JBI_RESPON"
				If lExistJH3
					aCols[nLenaCols][nCont] := Posicione( "JH3", 1, xFilial( "JH3" ) + Posicione("JBJ",1,xFilial("JBJ")+cCodDep,"JBJ_MATRES"), "JH3_NOME")
				Else
					aCols[nLenaCols][nCont] := Posicione( "SRA", 1, xFilial( "SRA" ) + Posicione("JBJ",1,xFilial("JBJ")+cCodDep,"JBJ_MATRES"), "RA_NOME")
				End If
			Else
				aCols[nLenaCols][nCont] := CriaVar(aHeader[nCont][2])
			EndIf
			
		Next nCont

		aCols[nLenaCols][nLenH+1] := .F.
		
		JBG->( dbSkip() )
	End
	
	if ! lWeb
  	   xRet := A410Branco( .F. )
    endif
	
EndIf

//Caso seja Web sai da Função após criação de aCols
If lWeb
	Return
EndIF


cTipo := If( lSolic, M->JBH_TIPSOL, JBH->JBH_TIPSOL )

If cTipo == "1"    // Funcionario

	If nTipo == 1				// Consulta
		xRet := ConPad1( ,,,"J09" )
	ElseIf nTipo == 2			// Validacao
		If ! lBranco		
			If lExistJH3
				xRet := ExistCpo( "JH3", M->JBH_CODIDE )				
			Else
				xRet := ExistCpo( "SRA", M->JBH_CODIDE )	
			EndIf
		EndIf	
	ElseIf nTipo == 3			// Busca nome
		If lExistJH3
			xRet := Posicione( "JH3", 1, xFilial("JH3") + M->JBH_CODIDE, "JH3_NOME" )		
		Else
			xRet := Posicione( "SRA", 1, xFilial("SRA") + M->JBH_CODIDE, "RA_NOME" )
		EndIf
	ElseIf nTipo == 4			// E-Mail
		If lExistJH3
			xRet := Posicione( "JH3", 1, xFilial("JH3") + IIf( lSolic, M->JBH_CODIDE, JBH->JBH_CODIDE ), "JH3_EMAIL" )
		Else 
			xRet := Posicione( "SRA", 1, xFilial("SRA") + IIf( lSolic, M->JBH_CODIDE, JBH->JBH_CODIDE ), "RA_EMAIL" )		
		EndIf
	EndIf

ElseIf cTipo == "2"	// Aluno

	If nTipo == 1				// Consulta
		xRet := ConPad1( ,,,"JA2") 	
	ElseIf nTipo == 2			// Validacao
		If ! lBranco
			xRet := ExistCpo( "JA2", M->JBH_CODIDE  )	
		EndIf	
	ElseIf nTipo == 3			// Busca nome
		xRet := Posicione( "JA2", 1, xFilial("JA2") + M->JBH_CODIDE, "JA2_NOME" )
	ElseIf nTipo == 4			// E-Mail
		xRet := Posicione( "JA2", 1, xFilial("JA2") + IIf( lSolic, M->JBH_CODIDE, JBH->JBH_CODIDE ), "JA2_EMAIL" )
	EndIf

ElseIf cTipo == "3"	// Candidato

	If nTipo == 1				// Consulta
		xRet := ConPad1( ,,,"JA1")
	ElseIf nTipo == 2			// Validacao
		If ! lBranco
			xRet := ExistCpo( "JA1", M->JBH_CODIDE  )
		EndIf	
	ElseIf nTipo == 3			// Busca nome
		xRet := Posicione( "JA1", 1, xFilial("JA1") + M->JBH_CODIDE, "JA1_NOME" )
	ElseIf nTipo == 4			// E-Mail
		xRet := Posicione( "JA1", 1, xFilial("JA1") + IIf( lSolic, M->JBH_CODIDE, JBH->JBH_CODIDE ), "JA1_EMAIL" )
	EndIf

ElseIf cTipo == "4"	//	Externo

	If nTipo == 1 				// Consulta
		xRet := ConPad1( ,,, "J15",,,.F.)
	ElseIf nTipo == 2 			// Validacao
		If ! lBranco
			xRet := ExistCpo( "JCR", PadR(M->JBH_CODIDE, TamSX3("JCR_RG")[1])  )
		EndIf	
	ElseIf nTipo == 3 			// Busca Nome
	    xRet := Posicione( "JCR", 1, xFilial("JCR") + RTrim( M->JBH_CODIDE ), "JCR_NOME")
	ElseIf nTipo == 4			// Retorna branco para nome e e-mail
		xRet := Posicione( "JCR", 1, xFilial("JCR") + IIf( lSolic, RTrim( M->JBH_CODIDE ), RTrim( JBH->JBH_CODIDE ) ), "JCR_EMAIL")
	EndIf

EndIf
	                                                                                
Return( xRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A410ValTipo³ Autor ³ Gustavo Henrique      ³ Data ³ 07/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz os itens do tipo de Configuracao de Requerimento   		³±±
±±³          ³selecionado.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A410ValTipo()							    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410ValTipo( lWeb, lSession )

Local cTipo  	:= ""
Local nPos   	:= 0
Local nTamJD6	:= 0
Local nLenJD6	:= 0
Local nPosDoc	:= 0
Local nPosDDoc	:= 0
Local nPosObrig	:= 0
Local nPosStat  := 0
Local aSolic 	:= {}
Local lRet   	:= .T.			// Retorno da funcao

Default lWeb 	:=.F.
Default lSession := .F.
        
If !lWeb
	// Busca o codigo digitado, quando nao informa via F3 para posicionar a tabela do X3_F3
	nPos	:= aScan( oMsMGet:aGets, { |x| "JBH_TIPO" $ x } )     
	cTipo	:= oMsMGet:aEntryCtrls[nPos]:cText 
Else
	cTipo   := Iif (lSession, ALLTRIM(Httpsession->sec_tipo), ALLTRIM(Httppost->ctipo))
EndIf

// Posiciona a tabela de tipos pois se o usuario apenas digitar o codigo esta nao eh 
// posicionada.
JBF->( dbSetOrder( 2 ) )
JBF->( dbSeek( xFilial( "JBF" ) + cTipo + "1" ) )

If (!lWeb .And. JBF->JBF_DISPON $ "13") .Or. lWeb

	// Verifica se o tipo de requerimento selecionado estah dentro da validade 
	lRet :=	! (	JBF->( ! Empty( JBF_VALDE  ) .and. JBF_VALDE  > dDataBase ) .or.;
			   	JBF->( ! Empty( JBF_VALATE ) .and. JBF_VALATE < dDataBase ) )
	
	If ! lRet
	
		If !lWeb
			Help( "", 1, "ACAA410_06" )
		EndIf    
	
	Else
	        
	    // Caso tenha valor no tipo do requerimento, valida as informacoes bancarias para
	    // gerar o titulo.
	    If ( JBF->JBF_VALOR # 0 .or. ! Empty( JBF->JBF_REGVAL ) )
	    
			// Banco, Agencia e Conta para gerar o titulo do boleto.
			cCodBco  := Padr( GetMv( "MV_ACRBCO"  ), TamSx3("A6_COD")[1]     )
			cAgencia := Padr( GetMv( "MV_ACRAGEN" ), TamSx3("A6_AGENCIA")[1] )
			cConta   := Padr( GetMv( "MV_ACRCON"  ), TamSx3("A6_NUMCON")[1]  )
			
			SA6->( dbSetOrder( 1 ) )
			
			lRet := SA6->( dbSeek( xFilial( "SA6" ) + cCodBco + cAgencia + cConta ) )		
			
			M->JBH_GERABL := "1"
	
		Else
		
			M->JBH_GERABL := "2"
			
		EndIf
		
		If ! lRet
	
			// Este tipo de Requerimento gera titulo a receber, para isto, os parametros
			// MV_ACRBCO, MV_ACRAGEN e MV_ACRCON devem ser informados corretamente.
			Help( "", 1, "ACAA410_08" )
	
		Else
				
			If !lWeb
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Busca os documentos da configuracao de requerimento escolhida ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aColsJD6	:= {}
				nTamJD6		:= Len( aHeaderJD6 )
				nPosDoc		:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_DOC"    } )
				nPosDDoc	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_DDOC"   } )
				nPosObrig	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_OBRIGA" } )
				nPosStat	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_STATUS" } )
				nPosTpBloq	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_TPBLOQ" } )
				
				JD5->( dbSetOrder( 1 ) )
				JD5->( dbSeek( xFilial( "JD5" ) + JBF->( JBF_COD + JBF_VERSAO ) ) )
				                            
				Do While JD5->( ! EoF() .and. JD5_FILIAL + JD5_COD + JD5_VERSAO == xFilial( "JD5" ) + JBF->( JBF_COD + JBF_VERSAO ) )
				
					Aadd( aColsJD6, Array( nTamJD6+1 ) )
	
					nLenJD6	:= Len( aColsJD6 )
					
					aColsJD6[nLenJD6][nPosDoc]		:= JD5->JD5_DOC
					aColsJD6[nLenJD6][nPosDDoc]		:= Tabela("F0",JD5->JD5_DOC,.F.)
					aColsJD6[nLenJD6][nPosObrig]	:= JD5->JD5_OBRIGA
					aColsJD6[nLenJD6][nPosStat] 	:= CriaVar(aHeaderJD6[nPosStat][2])
					aColsJD6[nLenJD6][nPosTpBloq]	:= JD5->JD5_TPBLOQ
					aColsJD6[nLenJD6][nTamJD6+1]	:= .F.
					
					JD5->( dbSkip() )
				
				EndDo
				
			EndIf
			// Verifica quais solicitantes estao autorizados para este tipo de Requerimento
			If JBF->JBF_FUNCIO == "1"
				AAdd( aSolic, "1=Funcionario" )
			EndIf
			
			If JBF->JBF_ALUNO == "1"
				AAdd( aSolic, "2=Aluno" )
			EndIf
			
			If JBF->JBF_CANDID == "1"
				AAdd( aSolic, "3=Candidato" )
			EndIf
			
			If JBF->JBF_EXTERN == "1"
				AAdd( aSolic, "4=Externo" )
			EndIf
			
			If !lWeb
	
			   // Busca posicao do campo Tipo de Solicitante e atualiza com os solicitantes autorizados
			   nPos := aScan( oMsMGet:aGets, { |x| "JBH_TIPSOL" $ x } )
			
			   oMsMGet:aEntryCtrls[nPos]:aItems	:= aSolic
			   oMsMGet:aEntryCtrls[nPos]:nAt		:= 1        
			   
			   // Verifica se o tipo de requerimento permite alterar a quantidade.
			   nPos := aScan( oMsMGet:aGets, { |x| "JBH_QUANT" $ x } )     
			   
			   oMsMGet:aEntryCtrls[nPos]:bWhen 	:= { |X| JBF->JBF_ALTQTD=="1"}
			   oMsMGet:aEntryCtrls[nPos]:cText 	:= 1
	
			EndIf   
			
		EndIf
		
	EndIf
	
	if ! lWeb
		if lRet .and. !Empty( M->JBH_CODIDE )
			// Refaz o fluxo do departamento
			M->JBH_VERSAO := Posicione( "JBF", 2, xFilial("JBF")+M->JBH_TIPO+"1", "JBF_VERSAO" )
			ACA410Solic(2,.T.)
		endif
	endif
Else
	MSGInfo( STR0070 )			//"Solicitação permitida somente via WEB"
	lRet := .F.
Endif
Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA410Script³ Autor ³ Gustavo Henrique     ³ Data ³ 08/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta tela para preenchimento das perguntas do script         ³±±
±±³          ³informadas na Configuracao do Requerimento				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACA410Script( cScript, nOpc, cTipoReq, cSolic )  				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Respostas do script para ser gravado no campo         ³±±
±±³          ³        JBH_RESPOS.                                           ³±±
±±³          ³EXPN1 - Opcao da ACmBrowse.                                     ³±±
±±³          ³EXPC2 - Tipo do Requerimento para identificar se deve zerar   ³±±
±±³          ³        ou nao a variavel cScript.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACA410Script( cScript, nOpc, cTipoReq, cSolic )

Local oMsMGetScp                       
Local oMainWnd
Local oDlg        
Local lRet		:= .T.		// Retorna .T. se executou a rotina
Local aPos 		:= {}		
Local aCampos	:= {}		// Vetor com os campos para a MsMGet
Local aPosObj	:= {}
Local aObjects	:= {}
Local aValCpo	:= {}		// Valores carregados dos campos gravados no JBH_RESPOS
Local aSize		:= MsAdvSize( .T., .F., 400 )
Local cTipo		:= ""
Local cCampo	:= ""
Local cChar     := ""
Local nPos		:= 0
Local nOpcA		:= 0
Local i         := 0
Local aArea		:= GetArea()
Local bRegra	:= {||.T.}
Local nLenStr

JC3->( dbSetOrder( 1 ) )
JC3->( dbSeek( xFilial( "JC3" ) + M->JBH_TIPO + M->JBH_VERSAO ) )

// Se nao escolheu o tipo ou nao foram informadas perguntas no script, nao executa a rotina
If Empty( M->JBH_TIPO )
	// Para informar o script, escolha o tipo do requerimento.
	Help("",1,"ACAA410_04")
	lRet := .F.
	
ElseIf JC3->( EoF() )
	// Nao foram informadas perguntas na configuracao do script do tipo de requerimento escolhido:
	Help("",1,"ACAA410_05",, RTrim( M->JBH_TIPO ),5,2)
	lRet := .F.
	
Else
	
	aAdd( aObjects, { 100, 100, .T., .T. } )
	
	aPos  	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aPos, aObjects, .T. )
	
	Do While JC3->( ! EoF() .and. JC3_FILIAL == xFilial( "JC3" ) .and.;
		JC3_COD == M->JBH_TIPO .and. JC3_VERSAO == M->JBH_VERSAO )
		
		// Identifica o tipo do dado
		Do Case
			
			Case JC3->JC3_TIPO == "1"
				cTipo := "C"
			Case JC3->JC3_TIPO == "2"
				cTipo := "N"
			Case JC3->JC3_TIPO == "3"
				cTipo := "D"
			Case JC3->JC3_TIPO == "4"
				cTipo := "M"
				
		EndCase
		
		If JC3->JC3_OBRIG == "1"
			ADD FIELD aCampos TITULO JC3->JC3_PERG CAMPO "JBH_SCP" + JC3->JC3_SEQ ;
			TIPO cTipo TAMANHO JC3->JC3_TAM DECIMAL JC3->JC3_DEC ;
			PICTURE JC3->JC3_PICT OBRIGAT NIVEL 1 INITPAD JC3->JC3_RELAC F3 JC3->JC3_F3 BOX JC3->JC3_CBOX
		Else
			ADD FIELD aCampos TITULO JC3->JC3_PERG CAMPO "JBH_SCP" + JC3->JC3_SEQ ;
			TIPO cTipo TAMANHO JC3->JC3_TAM DECIMAL JC3->JC3_DEC ;
			PICTURE JC3->JC3_PICT NIVEL 1 INITPAD JC3->JC3_RELAC F3 JC3->JC3_F3 BOX JC3->JC3_CBOX
		EndIf
		
		If ! Empty( JC3->JC3_WHEN )
			aCampos[Len(aCampos),12] := &( "{ ||" + RTrim( JC3->JC3_WHEN ) + "}" )
		EndIf
		
		If ! Empty( JC3->JC3_VALID )
			aCampos[Len(aCampos),7] := &( "{ ||" + RTrim( JC3->JC3_VALID ) + "}" )
		EndIf
		
		JC3->( dbSkip() )
		
	EndDo
	
	// Caso mudou o tipo de requerimento, apaga o conteudo do script.
	If	(! Empty(cTipoReq) .and. cTipoReq # M->JBH_TIPO) .or.;
		(! Empty(cSolic) .and. cSolic # M->JBH_CODIDE)
		
		cScript := ""
		
	EndIf
	
	// Trata informacoes jah gravadas do Script
	nPos 	:= 1
	cString := If( nOpc # 3, MSMM(JBH->JBH_MEMO2), "" )
	cString := If( Empty( cScript ), cString, cScript )
	cCampo	:= ""
	aValCpo := Array(Len(aCampos))
	If "|"$cString .or. nOpc == 3
		if !Empty( cString )
			nLenStr := len( cString )
			For i := 1 To Len(aCampos)
				While cChar # "|" .and. nPos <= nLenStr
					cChar  := SubStr(cString, nPos,1)
					If cChar # "|"
						cCampo += cChar
					EndIf
					nPos++
				End
				If aCampos[i,3] == "D"
					aValCpo[i] := CtoD(cCampo)
				ElseIf aCampos[i,3] == "N"
					aValCpo[i] := Val(cCampo)
				Else
					aValCpo[i] := cCampo
				EndIf
				cChar  := ""
				cCampo := ""
			Next i
		Endif
		
		For i := 1 To Len(aCampos)
			cField := aCampos[i][2]
			If aValCpo[i] # NIL
				uVar := aValCpo[i]
			ElseIf !Empty(aCampos[i][10])
				uVar := InitPad(aCampos[i][10])
				if upper(alltrim(aCampos[i][10])) == upper('U_SEC0005b()') .and. IIf( Valtype(uVar) == "L" ,!uVar, .F.)
				 	//Caso Tenha titulos em aberto, encerra a funcao, nao exibindo a tela de scrpit
				 	lRet := .F.
				 	Return (lRet)
				Endif
			Else
				If aCampos[i][3] == "C"
					uVar := Space(aCampos[i][4])
				ElseIf aCampos[i][3] == "N"
					uVar := 0
				ElseIf aCampos[i][3] == "D"
					uVar := Ctod("  /  /  ")
				ElseIf aCampos[i][3] == "L"
					uVar := .F.
				ElseIf aCampos[i][3] == "M"
					uVar := Space(aCampos[i][4])
				Else
					uVar := ""
				EndIf
			EndIf
			If !Empty(uVar) 
				If aCampos[i][3] == "D" 
					If Len(DtoC(uVar)) == aCampos[i][4]
						M->&(cField) := uVar
					ElseIf Len(DtoC(uVar)) < aCampos[i][4]
						M->&(cField) := DtoC(uVar) + Space(aCampos[i][4]-Len(DtoC(uVar)))
					Else
						M->&(cField) := uVar
					EndIf   
				Elseif aCampos[i][3] == "N"
				    If Len(Str(uVar)) == aCampos[i][4]
						M->&(cField) := uVar
					ElseIf Len(Str(uVar))< aCampos[i][4]
						M->&(cField) := Str(uVar) + Space(aCampos[i][4]-Len(Str(uVar)))
					Else
						M->&(cField) := uVar
					EndIf  
				Elseif aCampos[i][3] == "L"
					M->&(cField) := uVar
				ElseIf aCampos[i][3] == "M"
					M->&(cField) := uVar
				Else
				   	If Len(uVar) == aCampos[i][4]
						M->&(cField) := uVar
					ElseIf Len(uVar) < aCampos[i][4]
						M->&(cField) := uVar + Space(aCampos[i][4]-Len(uVar))
					Else
						M->&(cField) := uVar
					EndIf  
				Endif
			Else
				M->&(cField) := uVar
			
			Endif
		Next
		
		DEFINE MSDIALOG oDlg TITLE STR0010 From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
		
		oMsMGetScp := MsMGet():New(Alias(),,Iif(nOpc==6,4,nOpc),,,,,aPosObj[1],,,,,,,,,,,,.T.,aCampos )
		
		If ! Empty( JBF->JBF_SCPVAL )
			bRegra := &( "{ ||" + RTrim(JBF->JBF_SCPVAL) + "}" ) 	
		EndIf		        
        		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || Iif( A410ScpTudOK( aCampos ) .and. Eval( bRegra ),(nOpcA:=1, oDlg:End()), nOpcA:=2 ) }, { || nOpcA := 2, oDlg:End() } )
		
		If nOpcA == 1
			cScript := ""
			cTipoReq:= M->JBH_TIPO
			cSolic	:= M->JBH_CODIDE
			For i := 1 To Len(aCampos)
				cField := aCampos[i,2]
				If ValType( M->&(cField) ) == "D"
					cScript += DtoC( M->&(cField) ) + "|"
				ElseIf ValType( M->&(cField) ) == "N"
					cScript += RTrim( Str( M->&(cField) ) ) + "|"
				Else
					cScript += M->&(cField) + "|"
				EndIf
			Next i
		EndIf
		
		If lRet
			lRet := (nOpca # 2)
		EndIf
	Else
		Aviso( STR0010, STR0053, {"Ok"} ) //"Script do Requerimento"###"Existe uma falha de integridade no script deste requerimento."
		lRet := .F.
	EndIf
EndIf

if nOpc == 3
	ACA410Solic(2, .T.)
endif

RestArea( aArea )

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA410Fluxo ³ Autor ³ Gustavo Henrique     ³ Data ³ 17/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Edicao do fluxo dos departamentos 							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACA410Fluxo()   					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao do aRotina                                     	³±±
±±³          ³ExpC1: Script da solicitacao                                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACA410Fluxo( nOpc, cScript )

Local oDlg
Local oMainWnd
Local oGetDados
Local aInfo		:= {}
Local aObjects	:= {}
Local aPosObj 	:= {}
Local aRet		:= {}
Local aStatus   := {}
Local aSize		:= MsAdvSize(, .F., 430 )
Local nInd		:= 1
Local lExecRegra:= .F.
Local lAchou	:= .F.
Local lOk		:= .F.
Local lBranco	:= .F.

PswOrder(1)
PswSeek(__cUserID)
aRet := PswRet(1)

JCU->( dbSetOrder( 2 ) )

// Guarda status dos departamentos para comparar depois e executar a regra ou nao
For nInd := 1 to Len( aCols )

	AAdd( aStatus, aCols[ nInd, GDFieldPos( "JBI_STATUS" ) ] )

	if	( !Empty( GDFieldGet( "JBI_DTENT", nInd ) ) .and. Empty( GDFieldGet( "JBI_DTSAI", nInd ) ) ) .or.;
		(  Empty( GDFieldGet( "JBI_DTENT", nInd ) ) .and. nInd == 1 ) .and. !lAchou
		
		lAchou := JCU->( dbSeek( xFilial( "JCU" ) + aCols[nInd,GDFieldPos("JBI_CODDEP")] + aRet[1,1] ) )
		lBranco := lBranco .or. Empty( GDFieldGet( "JBI_DTENT", nInd ) ) .or. Empty( GDFieldGet( "JBI_DTSAI", nInd ) )
		
	endif
	
Next nInd                                     

If ! lAchou .and. lBranco .and. nOpc <> 2	// Visualizacao pode a qualquer momento.

	// Usuário n„o autorizado
	MsgInfo( OemToAnsi( STR0019 ) )

Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Divide a tela verticalmente para os botoes da barra lateral  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aObjects, { 100, 100, .T., .T., .F. } )	// Getdados
	
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[4], 1, 1 }
	aPosObj := MsObjSize( aInfo, aObjects)
	
	// Fluxo dos Departamentos
	DEFINE MSDIALOG oDlg TITLE STR0011 FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL
	
	oGetDados := MsGetDados():New( aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4],;
			If(nOpc==6,4,2),,,"+JBI_ORDEM", .F., { "JBI_OBSERV", "JBI_STATUS" },,,Len(aCols))
	
	ACTIVATE MSDIALOG oDlg ON INIT A410ChoicBar( oDlg, .T., @cScript, nOpc )
	
EndIf

// Executa a regra por departamento, se houve mudanca de status para 'Deferido'
For nInd := 1 to Len( aCols )                                                 
	// Mudou o status de algum departamento para "Deferido"
	If	aStatus[ nInd ] # aCols[ nInd, GDFieldPos( "JBI_STATUS" ) ] .and.;	
		aCols[ nInd, GDFieldPos( "JBI_STATUS" ) ] == "1"	
		    
		lExecRegra := .T.
		Exit
		
	EndIf
Next nInd
                          
If lExecRegra .and. nOpc <> 2

	// Posiciona no departamento atual do configurador para executar sua regra
	JBG->( dbSetOrder( 1 ) )
	JBG->( dbSeek( xFilial("JBG") + M->( JBH_TIPO + JBH_VERSAO + aCols[nInd, GDFieldPos( "JBI_ORDEM" ) ] ) ) )

	// Verifica o tipo da regra, se for tipo documento executa.
	If ! Empty( JBG->JBG_REGRA )

		// Executa a Regra de documento do departamento
		lOk := Eval( &( "{ ||" + JBG->JBG_REGRA + "}" ) )
		lOk := If( ValType( lOk ) # "L", .T., lOk )
		If ! lOk
			aCols[ nInd, GDFieldPos( "JBI_STATUS" ) ] := aStatus[ nInd ]
		EndIf			
		
	EndIf

EndIf                          
                                          
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A410ChoicBar³ Autor ³ Gustavo Henrique     ³ Data ³ 18/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Definicao da Enchoice Bar do dialogo de Fluxo do Requerimento	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A410ChoicBar()  					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto do dialogo da janela.                         	³±±
±±³          ³ExpL1: Indica se esta sendo chamada do fluxo de departamentos ³±±
±±³          ³ExpC1: Script da solicitacao.                                 ³±±
±±³          ³ExpN1: Opcao da ACmBrowse.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A410ChoicBar( oDlg, lFluxo, cScript, nOpc )

Local oBar
Local oBtnOk

Default	lFluxo := .F.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

DEFINE BUTTON RESOURCE "S4WB005N" OF oBar 		ACTION NaoDisp()		PROMPT STR0012 TOOLTIP STR0012		// Recortar
DEFINE BUTTON RESOURCE "S4WB006N" OF oBar 		ACTION NaoDisp() 		PROMPT STR0013 TOOLTIP STR0013		// Copiar
DEFINE BUTTON RESOURCE "S4WB007N" OF oBar		ACTION NaoDisp() 		PROMPT STR0014 TOOLTIP STR0014		// Colar
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP	ACTION Calculadora() 	PROMPT STR0058 TOOLTIP STR0015		// Calculadora 				- "Calc."
DEFINE BUTTON RESOURCE "S4WB009N" OF oBar 		ACTION Agenda() 		PROMPT STR0016 TOOLTIP STR0016		// Agenda
DEFINE BUTTON RESOURCE "S4WB010N" OF oBar 		ACTION OurSpool() 		PROMPT STR0059 TOOLTIP STR0017		// Gerenciador de Impressao - "Ger.Imp."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg()		PROMPT STR0060 TOOLTIP STR0018		// Help de Programa 		- "Help"

// Permite emitir documento do departamento : se a solicitacao nao estiver
// deferida/indeferida, se jah estiver iniciada e se estiver dentro do dialogo
// do fluxo dos departamentos.
If lFluxo .and. ! Empty( M->JBH_DTINIC )
	DEFINE BUTTON RESOURCE "BMPVISUAL" OF oBar GROUP ACTION A410ReimpDoc( @cScript, nOpc ) PROMPT STR0061 TOOLTIP STR0044	// Reimpressao do Documento - "Reimp."
EndIf

// Confirma Fluxo do Requerimento
DEFINE BUTTON oBtnOk RESOURCE "OK" OF oBar GROUP ACTION oDlg:End() 

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA410Leg ³ Autor ³ Gustavo Henrique      ³ Data ³ 19/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA410Leg()

BrwLegenda( OemToAnsi(STR0007), STR0020,{	{ 'BR_VERDE'   , STR0021 },;  	// Solicitacao de Requerimentos/Legenda/Deferido
											{ 'BR_PRETO'   , STR0022 },;	// Indeferido
											{ 'BR_VERMELHO', STR0024 },;	// Atrasado
											{ 'BR_AMARELO' , STR0023 },;	// Pendente   
											{ 'BR_AZUL'    , STR0026 },;  	// Aguardando Vaga
											{ 'BR_CINZA'   , STR0039 },;  	// Cancelado
											{ 'BR_MARRON'  , STR0047 } } )	// Pagamento Pendente

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A410ValDep³ Autor ³ Gustavo Henrique      ³ Data ³ 23/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Possibilita ou nao o usuario alterar a observacao e o status³±±
±±³          | se a linha do fluxo posicionada corresponde ao seu depto.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Executa antes ou depois de preencher o campo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. - O usuario pode alterar a observacao e/ou o status.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410ValDep( lWhen )

Local lRet := .T.
Local aRet := {}	// Vetor com as informacoes do usuario

Default lWhen := .T.
	          
PswOrder(1)
PswSeek(__cUserID)
aRet := PswRet(1)	
	
// Verifica se o usuario esta posicionado no seu departamento
JCU->( dbSetOrder( 2 ) )
	
lRet := JCU->( dbSeek( xFilial( "JCU" ) + aCols[n,GDFieldPos("JBI_CODDEP")] + aRet[1,1] ) )
	
If lRet
	
	// Posiciona tabela JBI com o item posicionado no aCols
	JBI->( dbSetOrder( 1 ) )
	JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM + aCols[n,GDFieldPos("JBI_ORDEM")] ) )
	
	// Verifica se eh sua vez de analisar o requerimento
	lRet := ! Empty( JBI->JBI_DTENT )
	
	// Soh poderah alterar se o status for "Pendente"
	If lRet .and. ReadVar() <> "M->JBI_OBSERV"
		If JBH->JBH_STATUS == "5" // Se o status do requerimento for aguardando vaga
			lRet := Pertence( "123" )		 					
		Elseif JBI->JBI_STATUS == "3" //Se o status do fluxo de requerimento for pendente
			lRet := Pertence( "123" )
 		ElseIf JBI->JBI_STATUS == "4"//Se o status do fluxo de requerimento for atrasado	                          
			lRet := Pertence( "124" )
		Endif
	EndIf
EndIf
	
Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A410DtPart³ Autor ³ Gustavo Henrique      ³ Data ³ 18/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a data referente a entrega do Requerimento de acordo³±±
±±³          | com o tempo total definido na configuracao do Requerimento. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPD1 - Data de emissao do Requerimento.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna a data de entrega do Requerimento.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410DtPart( dEmissao, lWeb, lDias, cTempo )

Local uRetorno
Local nDias
Local nCont
Local cAcSabu	:= AllTrim(GetMV( "MV_ACSABU" ))

Default lWeb	:= .F.
Default lDias	:= .F.   
Default cTempo  := JBF->JBF_TEMPO

nDias := Val( SubStr(cTempo, 1, 3 ) ) / 24

// Caso configurou para selecionar apenas dias uteis, apura data com o numero de dias uteis
If JBF->JBF_DUTEIS == "1"

	nCont := 1

	// Executa um loop ateh o total de dias do tempo total do requerimento
	While nCont <= nDias
                                                                        
		dEmissao ++
		
		// Verifica se eh Domingo
		If Dow( dEmissao ) # 1                           
			// Se for Sabado e o parametro MV_ACSABU estiver como "S", considera como dia util
			If Dow( dEmissao ) == 7 .and. cAcSabu = "S"
				nCont ++				               
			Else                  
				// Se nao for feriado considera como dia util no calculo da data.
				If DataValida( dEmissao, .T. ) == dEmissao
					nCont++	
				EndIf
			EndIf
		EndIf

	EndDo
                         
Else

	// Soma na data de emissao os dias referentes ao tempo do requerimento
	dEmissao += nDias          

EndIf

If ! lDias

	M->JBH_DTPART	:= dEmissao
	uRetorno		:= dEmissao

	If ! lWeb
		oMsMGet:Refresh()
	EndIf

Else

	uRetorno := nDias

EndIf

Return( IIf( lWeb .or. lDias, uRetorno, .T. ) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A410ScpTudOk³ Autor ³ Gustavo Henrique    ³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se todos os campos obrigatorios foram preenchidos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPA1 - Vetor com os campos do Script.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna .T. se todos os campos obrigatorios do script foram ³±±
±±³          ³ preenchidos.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410ScpTudOK( aCampos )

Local nInd
Local lRet      := .T.

// Se um campo for obrigatorio e estiver em branco, retorna .F.
For nInd := 1 to Len( aCampos )
	If aCampos[ nInd, 8 ]   
	
		lRet := ! Empty( M->&(aCampos[nInd,2]) )
		If ! lRet
			Help( " ", 1, "OBRIGAT" )
			Exit
		EndIf		
	
	EndIf 
	 
Next nInd        

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebReqTP    ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida Lista de Tipo de Requisicao para Web                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo - Tipo do Requerente                                  ³±±
±±³          ³         0 Todos,1 Professor,2 Aluno,3 Candidato,4 Externo   ³±±
±±³          ³ dData - Data da Atual para verificar se a requisicao esta   ³±±
±±³          ³         dentro do prazo de validade.                        ³±±
±±³          ³ lWeb    Tratamento de Funcao especifica para Web            ³±±
±±³          ³         Chamada da Web .T. do ERP .F.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna Array contendo Lista de Requisicoes.                ³±±
±±³          ³ aReturn[n,1]   Codigo da Requisicao                         ³±±
±±³          ³ aReturn[n,2]   Descricao da Requisicao                      ³±± 
±±³          ³ aReturn[n,3]   Valor                                        ³±±
±±³          ³ aReturn[n,4]   Versao da Requisicao                         ³±±
±±³          ³ aReturn[n,4]   cErro                                        ³±± 
±±³          ³                Variavel que identifica o erro "BCOAGECONT"  ³±± 
±±³          ³                este erro e referente aos parametros         ³±± 
±±³          ³                MV_ACRBCO-Codigo do banco                    ³±± 
±±³          ³                MV_ACRAGEN-Codigo da agencia                 ³±± 
±±³          ³                MV_ACRCON-Codigo da Conta Corrente           ³±± 
±±³          ³                o banco,agencia e conta nao cadastrados na   ³±± 
±±³          ³                tabela de bancos SA6. Somete as requisicoes  ³±± 
±±³          ³                sem valor serao apresentadas e codigo de erro³±± 
±±³          ³                sera apresentada para o usuario.             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WebReqTP(nTipo,dData,lWeb,cRA,cCodCur)

Local aReturn  := {}
Local cQuery   := ""
Local cBco     := Padr(GetMv("MV_ACRBCO"),TamSx3("A6_COD")[1])
Local cAgen    := Padr(GetMv("MV_ACRAGEN"),TamSx3("A6_AGENCIA")[1])
Local cCont    := Padr(GetMv("MV_ACRCON"),TamSx3("A6_NUMCON")[1])
Local cErro    := "BCOAGECONT"
Local cCodDep  := ""
Local dDataPart:= dData
Local nValor   := 0

Default cRA := 	Httpsession->ra       
Default cCodCur := 	Httpsession->cCurso

SA6->(dbSetOrder(1))
SA6->(dbSeek(xFilial("SA6")+cBco+cAgen+cCont))

/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo Invalido                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

If nTipo < 0 .or. nTipo > 4 
   Return Nil
EndIf        

If !lWeb
   Return Nil
EndIf   

If !SA6->(Eof())
   cErro:=""
EndIf

/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona Tabela Header da Configuracao de Requisicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
cQuery:= " SELECT JBF.JBF_COD , JBF.JBF_DESC , JBF.JBF_VERSAO "
cQuery+= " , JBF.JBF_VERATU   , JBF.JBF_VALOR , JBF.JBF_VALDE "
cQuery+= " , JBF.JBF_REGVAL "
cQuery+= " , JBF.JBF_VALATE, JBF.JBF_DISPON, JBF.JBF_TEMPO,JBF_ALUNO "
cQuery+= " FROM " + RETSQLNAME("JBF")+' JBF '

If     nTipo == 1 // Professor
       cQuery+= " WHERE JBF.JBF_FUNCIO = '1' "
ElseIf nTipo == 2 // Aluno
       cQuery+= " WHERE JBF.JBF_ALUNO = '1' "
ElseIf nTipo == 3 // Candidato
       cQuery+= " WHERE JBF.JBF_CANDID = '1' "
ElseIf nTipo == 4 // Externo                 
       cQuery+= " WHERE JBF.JBF_EXTERN = '1' "
EndIf
If !Empty(cErro)
   cQuery+= " AND JBF.JBF_VALOR = 0"
EndIf                                      
cQuery+= " AND JBF.JBF_VERATU  = '1'   "
cQuery+= " AND JBF.JBF_DISPON  <> '1' "
cQuery+= " AND JBF.JBF_FILIAL  = '" + xFilial("JBF") + "' AND JBF.D_E_L_E_T_ <> '*' " 
cQuery+= " ORDER BY JBF.JBF_FILIAL, JBF.JBF_COD , JBF.JBF_VERSAO"  
                                                                                                      
if Select("WEBREQ") > 0 
	CLOSE QUERY "WEBREQ"
endif

OPEN QUERY cQuery ALIAS "WEBREQ" 

TcSetField("WEBREQ","JBF_VALDE","D")
TcSetField("WEBREQ","JBF_VALATE","D")

AaDd(aReturn,{"-- ESCOLHA -- ","",0,"",cErro,"",""})

While !WEBREQ->(Eof())
	
	If !Empty(WEBREQ->JBF_VALDE)
		If dData < WEBREQ->JBF_VALDE
			WEBREQ->(dbSkip())
			Loop
		EndIf
	EndIf
	
	If !Empty(WEBREQ->JBF_VALATE)
		If dData > WEBREQ->JBF_VALATE
			WEBREQ->(dbSkip())
			Loop
		EndIf
	EndIf
	
	dDataPart :=A410DtPart(dData,.T.,.F., WEBREQ->JBF_TEMPO)
	
	if !Empty(WEBREQ->JBF_REGVAL)
		nValor := Eval( &( "{ ||" + WEBREQ->JBF_REGVAL + "}" ) )
	else
		nValor := WEBREQ->JBF_VALOR
	endif
	If ACA410Grupo(cCodCur,WEBREQ->JBF_COD, WEBREQ->JBF_VERSAO, cRA, Iif(WEBREQ->JBF_ALUNO=="1","2","1") )
	
		AaDd(aReturn,{WEBREQ->JBF_COD,;    //1
		WEBREQ->JBF_DESC,;   //2
		nValor,;  //3
		WEBREQ->JBF_VERSAO,; //4
		cErro,;              //5
		dDataPart-(dData),;  //6
		dDataPart})          //7
	EndIf	
	
	WEBREQ->(dbSkip())
	
EndDo

aReturn := Asort( aReturn,,, { |x,y| x[2] < y[2] } )

Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebReqLST   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida Lista de Tipo de Requisicao para Web                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo - Tipo do Requerente                                  ³±±
±±³          ³         0 Todos,1 Professor,2 Aluno,3 Candidato,4 Externo   ³±±
±±³          ³ cNumRa - Registro do Aluno ou numero da Matricola do        ³±±
±±³          ³          Professor                                          ³±±
±±³          ³ dData  - Data da Requisicao                                 ³±±
±±³          ³                                                             ³±± 
±±³          ³ nRequi - Numero da Requisica, informar "" para todas        ³±±
±±³          ³ lWeb     Tratamento de Funcao especifica para Web           ³±±
±±³          ³          Chamada da Web .T. do ERP .F.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna Array contendo Lista de Requisicoes.                ³±±
±±³          ³ aReturn[n,01] Data da Requisicao                   JBH_DATA ³±±
±±³          ³ aReturn[n,02] Numero do Protocolo                   JBH_NUM ³±±
±±³          ³ aReturn[n,03] Descricao             cDesc          JBF_DESC ³±±
±±³          ³ aReturn[n,04] Valor                 nValor        JBF_VALOR ³±±
±±³          ³ aReturn[n,05] Descricao do Status   cSTATUS                 ³±±
±±³          ³               1-Deferido,2-Indeferido,3-Pendente,4-Atrasado ³±±
±±³          ³ aReturn[n,06] Observacao            cObserv                 ³±±
±±³          ³ aReturn[n,07] Respoasta do Script   cRespos                 ³±±
±±³          ³ aReturn[n,08] Codigo do Status                   JBH_STATUS ³±±
±±³          ³ aReturn[n,09] Codigo da Requisicao                 JBH_TIPO ³±±
±±³          ³ aReturn[n,10] Versao da Requisicao               JBH_VERSAO ³±±
±±³          ³ aReturn[n,11] Tipo do Solicitante                JBH_TIPSOL ³±±
±±³          ³               1 Professor,2 Aluno,3 Candidato,4 Externo     ³±±
±±³          ³ aReturn[n,12] Codigo do Solicitante              JBH_CODIDE ³±±
±±³          ³ aReturn[n,13] Nome do Solicitante                  JBH_NOME ³±±
±±³          ³ aReturn[n,14] E-Mail do Solicitante               JBH_EMAIL ³±±
±±³          ³ aReturn[n,15] Quantidade                          JBH_QUANT ³±±
±±³          ³ aReturn[n,16] Data de Partida                    JBH_DTPART ³±±
±±³          ³ aReturn[n,17] Data de Inicio                     JBH_DTINIC ³±±
±±³          ³ aReturn[n,18] Hora de Inicio                     JBH_HRINIC ³±±
±±³          ³ aReturn[n,19]   Codigo da Observacao              JBH_MEMO1 ³±±
±±³          ³ aReturn[n,20]   Codigo da Respostas do Scrip      JBH_MEMO2 ³±±
±±³          ³ aReturn[n,21]   Codigo de Errro do cadastro do Banco        ³±±
±±³          ³                 Quando contiver informacao nesta posicao    ³±±
±±³          ³                 codigo do banco,agencia e conta cadastrado  ³±±
±±³          ³                 nos parametros MV_ACREQBCO,MV_ACREQAGE E    ³±±
±±³          ³                 MV_ACREQCON nao estao cadastrados no SA6    ³±±
±±³          ³                 So sera listado os tipos que nao tem valor  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebReqLST(cTipo,cNumRa,dData,nRequi,nOrdem,lWeb)

Local aReturn := {}
Local cQuery  := Space(1)
Local cRa     := Space(1)
Local cStatus := Space(1)
Local cObserv := Space(1)
Local cRespos := Space(1)

Local nValor  := 0
Local cCodigo := Space(1)
Local nReq    := 0
Local nMes    := 0
Local nAno    := 0
Local cCodDep := ""
Local cDepDesc:= ""
Local cEmail  := ""
Local nDias   := 0
Local aStReq  := {}
Local i       := 0
                                                                
JBI->(dbSetOrder(1))

JBJ->(dbSetOrder(1))

cStatus := Space(1)
cRa     := Padr(cNumRa,TamSx3("JBH_CODIDE")[1])
nReq    := Padr(nRequi,TamSx3("JBH_NUM")[1])

/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo Invalido                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

If !lWeb
	Return Nil
EndIf

/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona Tabela Header da Configuracao de Requisicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

cQuery:= " SELECT JBH.JBH_DATA , JBH.JBH_NUM , JBH.JBH_STATUS , JBH.JBH_TIPO , "
cQuery+= " JBH.JBH_VERSAO , JBH.JBH_TIPSOL , "
cQuery+= " JBH.JBH_CODIDE , JBH.JBH_NOME , JBH.JBH_QUANT , "
cQuery+= " JBH.JBH_DTPART , JBH.JBH_DTINIC , JBH.JBH_HRINIC , "
cQuery+= " JBH.JBH_MEMO1 , JBH.JBH_MEMO2, JBF.JBF_DESC, JBF.JBF_VALOR, JBF.JBF_REGVAL "
cQuery+= " FROM "+RETSQLNAME("JBH")+" JBH, "+RETSQLNAME("JBF")+" JBF "
cQuery+= "  "
If !Empty(nReq)
	cQuery+= " WHERE JBH.JBH_NUM    = '"+nReq+"'"
	cQuery+= " AND   JBH.JBH_TIPSOL = '"+cTipo+"'"
Else
	cQuery+= " WHERE JBH.JBH_TIPSOL = '"+cTipo+"'"
EndIf
cQuery+= " AND JBH.JBH_CODIDE = '"+cRa+"'"
cQuery+= " AND JBH.JBH_TIPO   = JBF.JBF_COD  "
cQuery+= " AND JBH.JBH_VERSAO = JBF.JBF_VERSAO  "
cQuery+= " AND JBF.JBF_FILIAL  = '" + xFilial("JBF") + "' "
cQuery+= " AND JBF.D_E_L_E_T_ <> '*' "
cQuery+= " AND JBH.JBH_FILIAL  = '" + xFilial("JBH") + "' "
cQuery+= " AND JBH.D_E_L_E_T_ <> '*' "
If      nOrdem == 1 //data   decend
	cQuery+= "ORDER BY JBH.JBH_DATA desc"
ElseIf  nOrdem == 2 // protocolo
	cQuery+= "ORDER BY JBH.JBH_NUM "
ElseIf  nOrdem == 3 // descricao
	cQuery+= "ORDER BY JBF.JBF_DESC "
ElseIf  nOrdem == 4 // valor decend
	cQuery+= "ORDER BY JBF_VALOR "
ElseIf  nOrdem == 5 // status
	cQuery+= "ORDER BY JBH_STATUS desc, JBH.JBH_NUM desc"
Else
	cQuery+= "ORDER BY JBF.JBF_DESC , JBH.JBH_DATA desc"
EndIf


If Select("WEBREQ")	> 0 
	CLOSE QUERY "WEBREQ"
EndIf


OPEN QUERY cQuery ALIAS "WEBREQ"

TcSetField("WEBREQ","JBH_DATA","D")
TcSetField("WEBREQ","JBH_DTPART","D")
TcSetField("WEBREQ","JBH_DTINIC","D")

If WEBREQ->(Eof())
    WEBREQ->( dbCloseArea() )
	Return nil	
EndIf

While !WEBREQ->(Eof())
	
	// Verifica quais departamentos já encontram-se com status Deferido pelo sistema
	cQuery := " SELECT "
	cQuery += " JBI.JBI_CODDEP, "
	cQuery += " JBI.JBI_ORDEM, "
	cQuery += " JBI.JBI_NUM, "
	cQuery += " JBI.JBI_DTENT, "
	cQuery += " JBI.JBI_DTSAI, "
	cQuery += " JBI.JBI_STATUS, "
	cQuery += " JBJ.JBJ_DESC, "
	cQuery += " JBJ.JBJ_EMAIL "
	cQuery += " FROM "+RETSQLNAME("JBI")+" JBI, "+RETSQLNAME("JBJ")+" JBJ "
	cQuery += " WHERE  JBI.JBI_FILIAL='" + xFilial("JBI") + "'"
	cQuery += " AND  JBJ.JBJ_FILIAL='" + xFilial("JBJ") + "'"
	cQuery += " AND  JBI.D_E_L_E_T_<>'*' "
	cQuery += " AND  JBJ.D_E_L_E_T_<>'*' "
	cQuery += " AND  JBI.JBI_CODDEP = JBJ.JBJ_COD "
	cQuery += " AND  JBI.JBI_NUM = '"+WEBREQ->JBH_NUM+"'
	cQuery += " GROUP BY "
	cQuery += " JBI.JBI_CODDEP, "
	cQuery += " JBI.JBI_ORDEM, "
	cQuery += " JBI.JBI_NUM, "
	cQuery += " JBI.JBI_DTENT, "
	cQuery += " JBI.JBI_DTSAI, "
	cQuery += " JBI.JBI_STATUS, "
	cQuery += " JBJ.JBJ_DESC, "
	cQuery += " JBJ.JBJ_EMAIL "
	cQuery += " ORDER BY JBI.JBI_NUM, JBI.JBI_ORDEM  "
	
	cQuery := ChangeQuery(cQuery)
	
    
    
	if Select( "SQL" ) > 0
		SQL->( dbCloseArea() )
	endif
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
	
	TcSetField("SQL","JBI_DTENT","D")
	TcSetField("SQL","JBI_DTSAI","D")
	
	If SQL->(Eof())
		SQL->( dbCloseArea() )
		WEBREQ->(dbSkip())
		Loop
	EndIf
	
	SQL->( dbGoTop() )
	
	while !SQL->(Eof())
		// Array com informacoes relacionadas ao Departamento - Codigo do mesmo e email  // Denis Dias
		AADD(aStReq,{ 	SQL->JBI_CODDEP,; //1
						SQL->JBI_ORDEM,;  //2
						SQL->JBI_NUM,;    //3
						SQL->JBI_DTENT,;  //4
						SQL->JBI_DTSAI,;  //5
						SQL->JBI_STATUS,; //6
						SQL->JBJ_DESC,;   //7
						SQL->JBJ_EMAIL }) //8
		//aStReq := Asort( aStReq,,, { | x,y | x[8] < y[8]} )
		SQL->(DBSKIP())
	Enddo
	SQL->( dbCloseArea() )
	
	for i=1 to len(aStReq)
		if (!Empty(aStReq[i][4])) .and. Empty(aStReq[i][5])// Verifica se condicao para constar a descricao do departamento e valida
			cCodDep := aStReq[i][1]
			cDepDesc:= Alltrim(aStReq[i][7])
			cEmail  := aStReq[i][8]
		else
			if aStReq[i][2]=='01'
				cCodDep := aStReq[i][1]
				cDepDesc:= Alltrim(aStReq[i][7])
				cEmail  := ""
			endif
		endif
	next i
	
	nAno := IIf(Month(dData)-1==0,Year(dData)-1,Year(dData))
	
	If Year(WEBREQ->JBH_DATA) <> nAno
		WEBREQ->(dbSkip())
		Loop
	EndIf
	
	If      WEBREQ->JBH_STATUS = "1"
		cStatus := OemToAnsi( STR0021 )  //Deferido
	ElseIf  WEBREQ->JBH_STATUS = "2"
		cStatus := OemToAnsi( STR0022 )  //Indeferido
	ElseIf  WEBREQ->JBH_STATUS = "3"
		If WEBREQ->JBF_VALOR > 0 .and. Empty(WEBREQ->JBH_DTINIC)
			cStatus := OemToAnsi( STR0034 ) // Pendente de Pagamento
		Else
			cStatus := OemToAnsi( STR0023 )  //Pendente
		EndIf
	ElseIf  WEBREQ->JBH_STATUS = "4"
		cStatus := OemToAnsi( STR0024 )  //Atrasado
	ElseIf  WEBREQ->JBH_STATUS = "5"
		cStatus := OemToAnsi( STR0026 )  //Aguardando Vaga
	ElseIf  WEBREQ->JBH_STATUS = "6"
		cStatus := OemToAnsi( STR0039 )  //Cancelado
	ElseIf  WEBREQ->JBH_STATUS = "7"
		cStatus := OemToAnsi( STR0034 )  //Pagamento Pendente
	EndIf
	
	dbSelectArea("JBH")
	cObserv:= MSMM( WEBREQ->JBH_MEMO1)
	//cRespos:= MSMM( WEBREQ->JBH_MEMO2)
	cCodigo:= Padr(WEBREQ->JBH_TIPO,TamSx3("JBF_COD")[1])
	cCodigo+= Padr(WEBREQ->JBH_VERSAO,TamSx3("JBF_VERSAO")[1])
	nDias  := WEBREQ->JBH_DTPART-(date())
	
	if !Empty(WEBREQ->JBF_REGVAL)
		nValor := Eval( &( "{ ||" + WEBREQ->JBF_REGVAL + "}" ) )
	else
		nValor := WEBREQ->JBF_VALOR
	endif
          
	AaDd(aReturn,{WEBREQ->JBH_DATA,;   //1
	WEBREQ->JBH_NUM,;    //2
	WEBREQ->JBF_DESC,;   // 3 cDesc,;
	nValor,;  // 4 nValor ,;
	cSTATUS,;            //5
	cObserv,;            //6
	cRespos,;            //7
	WEBREQ->JBH_STATUS,; //8
	WEBREQ->JBH_TIPO,;   //9
	WEBREQ->JBH_VERSAO,; //10
	WEBREQ->JBH_TIPSOL ,;//11
	WEBREQ->JBH_CODIDE,; //12
	WEBREQ->JBH_NOME,;   //13
	nDias,;              //14
	WEBREQ->JBH_QUANT,;  //15
	WEBREQ->JBH_DTPART,; //16
	WEBREQ->JBH_DTINIC,; //17
	WEBREQ->JBH_HRINIC,; //18
	WEBREQ->JBH_MEMO1,;  //19
	WEBREQ->JBH_MEMO2,;  //20
	cCodDep,;            //21
	cDepDesc,;           //22
	cEmail } )           //24
	
	//SQL->( dbCloseArea() )
	WEBREQ->(dbSkip())
EndDo



WEBREQ->( dbCloseArea() )

If Len(aReturn)==0
	Return Nil
EndIf

If nOrdem == 6
	aReturn := Asort( aReturn,,, { | x,y | x[22] < y[22]} )
EndIf

Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebReqSCR   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta Tela para WEB                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nRequi -  Codigo da Requisicao                                 ³±±
±±³          ³ cVersao -  Versao da Requisicao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   |Descricao do retorno, para cada tipo existe um conteudo definido³±± 
±±³aReturn   |para cada un dos 14 elemente do array aRetorno. A seguir descri-³±± 
±±³          |do conteudo para cada un dos elemento por tipo.                 ³±± 
±±³          | 06|03| Esta notacao informa que horiginalmente este campo esta-³±± 
±±³          | va na sexta posicao do array e passou para a 3 posicao do array³±± 
±±³          ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³TIPO 0    |Campo com tipo 0 -> Menssagem de erro                           ³±± 
±±³          ³ 06|03| Tipo do Campo na Web | "0"                              ³±±
±±³          ³   |04|                      | Menssage ERRO                    ³±±
±±³          ³   |05|                      | Menssgaem do erro                ³±±
±±³          ³   |06|                      | Menssagem do erro                ³±±
±±³          ³ 03|07| sequencia do Campo   | sequencia do erro                ³±±
±±³          ³ 04|08| Nome do Campo   	   | ""                               ³±±
±±³          ³ 05|09| Titulo do Campo  	   | "C"                              ³±±
±±³          ³ 07|10| Tipo de Variavel     | 30                               ³±±
±±³          ³ 08|11| Tamnho do Campo  	   | 0                                ³±±
±±³          ³ 09|12| decimal do campo     | ""                               ³±±
±±³          ³ 10|13| F3   				   | ""                               ³±±
±±³          ³ 11|14| CONTEUDO DO CAMPO    | ""                               ³±± 
±±³          ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³TIPO 1    |Campo com tipo 1 ->campo da tabela JBH                          ³±± 
±±³          ³ 06|03| Tipo do Campo na Web | "1"                              ³±±
±±³          ³   |04|                      | ""                               ³±±
±±³          ³   |05|                      | ""                               ³±±
±±³          ³   |06|                      | ""                               ³±±
±±³          ³ 03|07| sequencia do Campo   | aCampo[I][02]                    ³±±
±±³          ³ 04|08| Nome do Campo   	   | aCampo[I][01]                    ³±±
±±³          ³ 05|09| Titulo do Campo  	   | aCampo[I][03]                    ³±±
±±³          ³ 07|10| Tipo de Variavel     | aCampo[I][04]                    ³±±
±±³          ³ 08|11| Tamnho do Campo  	   | aCampo[I][05]                    ³±±
±±³          ³ 09|12| decimal do campo     | aCampo[I][06]                    ³±±
±±³          ³ 10|13| F3   				   | aCampo[I][07]                    ³±±
±±³          ³ 11|14| CONTEUDO DO CAMPO    | conteundo                        ³±±
±±³          ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³TIPO 2    |Campo com tipo 2 ->campo da tabela JC3 Script                   ³±± 
±±³          ³ 06|03| TIPO DO CAMPO	       | "2"	                          ³±±
±±³          ³   |04| Campo na Web .T. .F. | ""                               ³±±
±±³          ³   |05| Filiacao             | ""                               ³±±
±±³          ³                             | "02,03|03,04|04,05"              ³±±
±±³          ³   |06| Validacao            | ""                               ³±±
±±³          ³ 03|07| SEQUENCIA DO CAMPO   | WebRSCRa->JC3_SEQ	          	  ³±±
±±³          ³ 04|08| NOME DO CAMPO		   | "PERG"+Alltrim(WebRSCRa->JC3_SEQ)³±±
±±³          ³ 05|09| TITULO DO CAMPO      | WebRSCRa->JC3_PERG               ³±±
±±³          ³ 07|10| Tipo de Variavel     | cTipo		                      ³±±
±±³          ³ 08|11| TAMANHO DO CAMPO 	   | WebRSCRa->JC3_TAM	              ³±±
±±³          ³ 09|12| DECIMAL DO CAMPO     | WebRSCRa->JC3_DEC		          ³±±
±±³          ³ 10|13| F3 DO CAMPO	       | WebRSCRa->JC3_F3		          ³±±
±±³          ³ 11|14| CONTEUDO DO CAMPO    | cConteudo                        ³±±
±±³          ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³TIPO 3    |Campo com tipo 3 ->Tabela do SX5  documentos obrigatorios       ³±±                
±±³          ³ 06|03| TIPO DO CAMPO        | "3"                              ³±±
±±³          ³   |04| Campo na Web .T. .F. | ""                               ³±± 
±±³          ³   |05|                      | "                                ³±± 
±±³          ³   |06| TABELA               | SX5->X5_TABELA                   ³±± 
±±³          ³ 03|07| CHAVE DA TABELA      | SX5->X5_CHAVE                    ³±± 
±±³          ³ 04|08| NOME DO CAMPO        | "DOC"+Alltrim(SX5->X5_CHAVE)     ³±±   
±±³          ³ 05|09| TITULO DO CAMPO      | SX5->X5_DESCRI                   ³±± 
±±³          ³ 07|10| Tipo de Variavel     | "C"                              ³±± 
±±³          ³ 08|11| TAMANHO DO CAMPO     | 30                               ³±± 
±±³          ³ 09|12| DECIMAL DO CAMPO     | 0                                ³±± 
±±³          ³ 10|13| VAZIO                | ""                               ³±± 
±±³          ³ 11|14| VAZIO                | ""                               ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                        

Function WebReqSCR(nRequi,cVersao,cNumReq)

Local   aReturn  	:= {}
Local   aCampo  	:= {}
Local   aPergunta	:= {}
Local   nReq    
Local   cVers
Local   cTipo   
Local   cQuery

Local   cObserv
Local   cMemo1
Local   nPosicao 
Local   cAlias   	:= ""
Local   cConteudo	:=""
Local   lJC3     	:= .T.
Local   i        	:= 0
Local   lWeb    	:= IsBlind()
Local   lJC3_WWHEN  := .T.

Private lWebInc   	:= .T.


SX5->(dbSetOrder(1))
JC3->(dbSetOrder(1))
SXB->(dbSetOrder(1))
JC3->(dbSeek(xFilial("JC3")+nRequi+cVersao))

If JC3->(Eof())
   lJC3 := .F.
Else
   lJC3 := .T.
EndIf      

JBH->(dbSetOrder(1))

nReq     := Padr(nRequi,TamSx3("JC3_COD")[1])
cVers    := Padr(cVersao,TamSx3("JC3_VERSAO")[1])
cTipo    := " "

If Empty(cNumReq) // Inclusao de Requerimento

			   cQuery  := "SELECT JBF.JBF_COD ,JBF.JBF_VERSAO,JBF.JBF_GRPDOC, JBF.JBF_DESC "
			   If lJC3
			      cQuery  += " ,JC3.JC3_SEQ ,JC3.JC3_PERG  ,JC3.JC3_TIPO  ,JC3.JC3_TAM,"
			      cQuery  += " JC3.JC3_DEC ,JC3.JC3_F3,JC3.JC3_OBRIG, JC3.JC3_WF3ORD, "
			      cQuery  += " JC3.JC3_WEB  ,JC3.JC3_WF3, JC3.JC3_WVALID,JC3.JC3_WREGRA, "
			      cQuery  += " JC3.JC3_TPSCRE, JC3.JC3_CBOX, JC3.JC3_WWHEN "
			   EndIf   
			   cQuery  += "FROM "+RETSQLNAME("JBF")+" JBF  "
			   If lJC3   
			      cQuery  += ", "+RETSQLNAME("JC3")+" JC3 "
			   EndIf   
			   cQuery  += "WHERE JBF.JBF_COD     = '"+nReq+"' "
			   cQuery  += "AND   JBF.JBF_VERSAO  = '"+cVers+"' "
			   If lJC3
			      cQuery  += "AND   JBF.JBF_COD     =  JC3.JC3_COD "
			      cQuery  += "AND   JBF.JBF_VERSAO  =  JC3.JC3_VERSAO "
			      cQuery  += "AND   JC3.JC3_FILIAL  = '"+xFilial("JC3")+"' AND JC3.D_E_L_E_T_ <> '*' " 
			   EndIf   
			   cQuery  += "AND   JBF.JBF_FILIAL  = '"+xFilial("JBF")+"' AND JBF.D_E_L_E_T_ <> '*' "    
			   cQuery  += "ORDER BY JBF.JBF_COD,JBF.JBF_VERSAO"
			   
				if Select("WebRSCRa") > 0 
				   CLOSE QUERY "WebRSCRa"
				endif

			   OPEN QUERY cQuery  ALIAS "WebRSCRa"    
			   
			   If WebRSCRa->(Eof())
			      Return aReturn
			   EndIf   

               if !lWeb
  			      aCampo:=ACA410Inc("",0,3)
  			   else
 				   aCampo:=ACA410Inc("JBH",0,3)  			   
  			   endif                 
  			   
			   For I:=1 to Len(aCampo)
							AAdd(aReturn,{ nReq,;
			                               cVers,;
			                               "1",;
			                               "",;
			                               "",;
			                               "",;
			                               aCampo[I][02],;
			                               aCampo[I][01],;
			                               aCampo[I][03],;
			                               aCampo[I][04],;
			                               aCampo[I][05],;
			                               aCampo[I][06],;
			  				               "",;   //aCampo[I][07],;
			                               "",;
			                               "",;
			                               "",;
			                               "",;
			                               .F. })
			   Next I
			
			   While !WebRSCRa->(Eof()) .and. lJC3
			
			   	        If     WebRSCRa->JC3_TIPO == "1"
				               cTipo := "C"
			            ElseIf WebRSCRa->JC3_TIPO == "2"
			                   cTipo := "N"
			   	        ElseIf WebRSCRa->JC3_TIPO == "3"
				               cTipo := "D"
				        ElseIf WebRSCRa->JC3_TIPO == "4"
			   	               cTipo := "M"
			            EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe o Alias do Configurado no SXB³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				        cAlias   := WebRSCRa->JC3_WF3
				        If cAlias # "###" .and. Len(Alltrim(cAlias)) > 2
							SXB->(dbSeek(Alltrim(cAlias)))
							If SXB->(Eof())
						        cAlias := ""
							EndIf		        
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se permite editar o campo do script na WEB³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if !Empty(WebRSCRa->JC3_WWHEN)
							if VALTYPE(Eval( &( "{ || " + RTrim( WebRSCRa->JC3_WWHEN) + "}" ))) == "L"
								lJC3_WWHEN := Eval( &( "{ || " + RTrim( WebRSCRa->JC3_WWHEN) + "}" ))
							else
								lJC3_WWHEN := .T.
							endif
						else	
							lJC3_WWHEN := .T.
			            endif
			            
			            // Codigo da Requisicao,Versao,Sequencia,1 Campo Fixo 2 Pergunta       
			            // Pergunta,Tipo,Tamanho,Decimal,Mascara,Conteudo 
						   AAdd(aReturn,{nReq,cVers,;
						       				  "2",;
										   	  WebRSCRa->JC3_WEB,;
											  WebRSCRa->JC3_WREGRA,;
											  WebRSCRa->JC3_WVALID,;
			                				  WebRSCRa->JC3_SEQ,;
			                                  "PERG"+Alltrim(WebRSCRa->JC3_SEQ),;
			                                  WebRSCRa->JC3_PERG,;
										      cTipo,;
			                                  WebRSCRa->JC3_TAM,;
			                                  WebRSCRa->JC3_DEC,;
			                                  cAlias,;
			                                  "",;
			                                  WebRSCRa->JC3_TPSCRE,;
			                                  WebRSCRa->JC3_CBOX,;
			                                  WebRSCRa->JC3_OBRIG,;
			                                  lJC3_WWHEN})
			            WebRSCRa->(dbSkip())
			   EndDo
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe Solicitacao de Documento ³
				//³para o Requerimento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery  := "SELECT "
				cQuery  += " JD5.JD5_COD, JD5.JD5_VERSAO, JD5.JD5_DOC "
				cQuery  += " FROM "+RETSQLNAME("JD5")+" JD5 "
				cQuery  += " WHERE  JD5.JD5_COD     = '"+nReq+"' "
				cQuery  += " AND    JD5.JD5_VERSAO  = '"+cVers+"' "     
				cQuery  += " AND    JD5.JD5_FILIAL  = '"+xFilial("JD5")+"' "
				cQuery  += " AND    JD5.D_E_L_E_T_ <> '*' " 
				cQuery  += " ORDER BY JD5.JD5_COD,JD5.JD5_VERSAO"
				
				if Select("WebRSCD5") > 0 
					CLOSE QUERY "WebRSCD5"
				endif

				OPEN QUERY cQuery  ALIAS "WebRSCD5" 
				
				While !WebRSCD5->(Eof()) 
				      SX5->(dbSeek(xFilial("SX5")+"F0"+WebRSCD5->JD5_DOC))
				      If !SX5->(Eof())
				               AAdd(aReturn,{WebRSCD5->JD5_COD,;
				               				 WebRSCD5->JD5_VERSAO,;
							            	 "3",;  
										     "",;
										     "",;
										     SX5->X5_TABELA,;
										     SX5->X5_CHAVE,;       
										     "DOC"+Alltrim(SX5->X5_CHAVE),;       
										     SX5->X5_DESCRI,;        
										     "C",;
										     30,;
										     0,;
										     "",;
										     OemToAnsi( STR0023 ),;
										     "",;
										     "",;
										     "",;
										     .F. }) 
				      EndIf
				      WebRSCD5->(dbSkip())
				EndDo

Else // Alteracao de requerimento

			   cQuery  := "SELECT JBH.JBH_NUM, JBH.JBH_TIPO, JBH.JBH_VERSAO, JBH.JBH_TIPSOL, JBH.JBH_CODIDE, JBH.JBH_STDOCU, JBH.JBH_DTSTDO, "
			   cQuery  += "JBH.JBH_NOME, JBH.JBH_HRSTDO, JBH.JBH_DATA, JBH.JBH_QUANT, JBH.JBH_STATUS, JBH.JBH_DTPART, JBH.JBH_GERABL, "
			   cQuery  += "JBH.JBH_DTINIC, JBH.JBH_HRINIC, JBH.JBH_MEMO1, JBH.JBH_MEMO2, JBF.JBF_COD , "
			   cQuery  += "JBF.JBF_VERSAO,JBF.JBF_GRPDOC, JBF.JBF_DESC "
				If JBH->(FieldPos("JBH_NUMDES")) > 0
					 cQuery  += ",JBH.JBH_NUMDES, JBH.JBH_NUMANT"							
                Endif
			   If lJC3
			      cQuery  += " , JC3.JC3_TIPO  ,JC3.JC3_TAM, JC3.JC3_DEC ,JC3.JC3_F3,JC3.JC3_OBRIG, JC3.JC3_SEQ ,JC3.JC3_PERG, "
			      cQuery  += " JC3.JC3_WEB  ,JC3.JC3_WF3, JC3.JC3_WVALID,JC3.JC3_WREGRA , JC3.JC3_WF3ORD, JC3.JC3_TPSCRE, "
			      cQuery  += " JC3.JC3_CBOX, JC3.JC3_WWHEN "
			   Endif   
			   cQuery  += "FROM "+RETSQLNAME("JBF")+" JBF, "
			   cQuery  += " "+RETSQLNAME("JBH")+" JBH "   
			   If lJC3
			      cQuery  += ", "+RETSQLNAME("JC3")+" JC3 "
			   EndIf   
			   cQuery  += "WHERE JBH.JBH_NUM = '"+cNumreq+"' "
			   cQuery  += "AND JBF.JBF_COD     = '"+nReq+"' "
			   cQuery  += "AND   JBF.JBF_VERSAO  = '"+cVers+"' "
			   If lJC3
			      cQuery  += "AND   JBF.JBF_COD     =  JC3.JC3_COD "
			      cQuery  += "AND   JBF.JBF_VERSAO  =  JC3.JC3_VERSAO "
			   EndIf   
			   cQuery  += "AND   JBH.JBH_FILIAL  = '"+xFilial("JBH")+"' AND JBH.D_E_L_E_T_ <> '*' " 
			   cQuery  += "AND   JBF.JBF_FILIAL  = '"+xFilial("JBF")+"' AND JBF.D_E_L_E_T_ <> '*' " 
			   If lJC3
			      cQuery  += "AND   JC3.JC3_FILIAL  = '"+xFilial("JC3")+"' AND JC3.D_E_L_E_T_ <> '*' " 
			   EndIf   
			   cQuery  += "ORDER BY JBF.JBF_COD,JBF.JBF_VERSAO"
			   
				if Select("WebRSCRa") > 0 
				   CLOSE QUERY "WebRSCRa"
	    		endif


			   OPEN QUERY cQuery  ALIAS "WebRSCRa"    
			   
			   TcSetField("WebRSCRa","JBH_DATA","D")
			   TcSetField("WebRSCRa","JBH_DTPART","D")
			   TcSetField("WebRSCRa","JBH_DTINIC","D")
			   
			   If WebRSCRa->(Eof())
			      Return nil
			   EndIf                            
               If !Empty(WebRSCRa->JBH_DTINIC)
				   AAdd(aReturn,{nReq,cVers,;
						       				  "0",;                    
			  			       				  OemToAnsi( STR0031 ),;  // "ATENCAO"
			  			       				  OemToAnsi( STR0032 ),;  // "Requisicao nao pode ser Alterada,"
			  			       				  OemToAnsi( STR0033 ),;  // "Ja contem data de Inicio"
			                				  "01",;
			                                  "Erro Data",;
			                                  "",;
										      "C",;
			                                  30,;
			                                  0,;
			                                  "",;
			                                  "",;
			                                  "",;
			                                  "",;
			                                  "",;
			                                  .F.})
			       Return aReturn
			   EndIf                     			   
			   
			   if !lWeb         			   
    			   aCampo:=ACA410Inc("",0,4)
     	       else
    			   aCampo:=ACA410Inc("JBH",0,4)    		 	
    		   endif   

			   For I:= 1 to Len(aCampo)   
			             If aCampo[I][01] # "JBH_DESC" .and. aCampo[I][01] # "JBH_OBSERV".and. aCampo[I][01] # "JBH_EMAIL"
							AAdd(aReturn,{ nReq,;
							               cVers,;
							               "1",;
							               "",;
							               "",;
							               "",;
							               aCampo[I][02],;
							               aCampo[I][01],;
							               aCampo[I][03],;
							               aCampo[I][04],;
							               aCampo[I][05],;
							               aCampo[I][06],;
							               "",;   //aCampo[I][07],;
							               &("WebRSCRa->"+aCampo[I][01]),;
							               "",;
							               "",;
							               "",;
							               .F.})
			
			          EndIf               
			   Next
			   cMemo1 :=""
			   cObserv:=""
			   cScript:=""
			   aPergunta:={}
			   
			   cMemo1:=Posicione("JBH",1,xFilial("JBH")+aReturn[01][14],"JBH_MEMO1")
			   cObserv:=JBH->(MSMM(JBH_MEMO1,,,,3))
							AAdd(aReturn,{ nReq,;
							              cVers,;
							                "1",;
							                 "",;
							                 "",;
							                 "",;
							                 "00",;
							                 "JBH_OBSERV",;
							                 "Observacao",;
							                 "C",;
							                 80,;
							                 0,;
							                 "",;
			                                 cObserv,;
			                                 "",;
			                                 "",;
			                                 "",;
			                                 .T.})   //Permite editar na WEB .T. (sim);  .F. (nao)
			   cScript:=JBH->(MSMM(JBH_MEMO2,,,,3))
			 
			   aPergunta:=ACScriptReq(aReturn[01][14])   
			   
			   WebRSCRa->(dbGoTop())              
			   
			   nPosicao := 1
			   
			   While !WebRSCRa->(Eof()) .and. lJC3
			           
			      	    If     WebRSCRa->JC3_TIPO == "1"
				               cTipo := "C"
			            ElseIf WebRSCRa->JC3_TIPO == "2"
			                   cTipo := "N"
			   	        ElseIf WebRSCRa->JC3_TIPO == "3"
				               cTipo := "D"
				        ElseIf WebRSCRa->JC3_TIPO == "4"
			   	               cTipo := "M"
			            EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe o Alias do Configurado no SXB³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				        cAlias   := WebRSCRa->JC3_WF3
						If cAlias # "###" .and. Len(Alltrim(cAlias)) > 2
							SXB->(dbSeek(Alltrim(cAlias)))
							If SXB->(Eof())
						        cAlias := ""
							EndIf		     
						EndIf                   
		            
			            nPosicao := Val(Alltrim(WebRSCRa->JC3_SEQ))
			            
			            If Len(aPergunta) > 0 .and. Len(aPergunta) >= nPosicao
  			               cConteudo:=aPergunta[nPosicao]
  			            Else          
  			               cConteudo:= ""
  			            EndIf   
  			            
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se permite editar o campo do script na WEB³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if !Empty(WebRSCRa->JC3_WWHEN)
							if VALTYPE(Eval( &( "{ || " + RTrim( WebRSCRa->JC3_WWHEN) + "}" ))) == "L"
								lJC3_WWHEN := Eval( &( "{ || " + RTrim( WebRSCRa->JC3_WWHEN) + "}" ))
							else
								lJC3_WWHEN := .T.
							endif
						else	
							lJC3_WWHEN := .T.
			            endif
			            
						AAdd(aReturn,{	nReq,;							 	//01 -> Codigo da Requisicao
										cVers,;							 	//02 -> Versao da Requisicao
						   				"2",;							 	//03 -> 
									   	WebRSCRa->JC3_WEB,;				 	//04 -> JC3_WEB
										WebRSCRa->JC3_WREGRA,;			 	//05 -> JC3_WREGRA
										WebRSCRa->JC3_WVALID,;			 	//06 -> JC3_WVALID
										WebRSCRa->JC3_SEQ,;				 	//07 -> JC3_SEQ
			       						"PERG"+Alltrim(WebRSCRa->JC3_SEQ),;	//08 -> PERGXX (Pergunta)
			                            WebRSCRa->JC3_PERG,;				//09 -> JC3_PERG
									    cTipo,;							 	//10 -> JC3_TIPO (Tipo do campo)
			                            WebRSCRa->JC3_TAM,;				 	//11 -> JC3_TAM (Tamanho do campo)
			                            WebRSCRa->JC3_DEC,;				 	//12 -> JC3_DEC (Descr. do campo)
			                            cAlias,;							//13 -> JC3_WF3 (F3 para WEB)
			                            cConteudo,;						 	//14 -> Conteudo do campo
			                            WebRSCRa->JC3_TPSCRE,;             	//15 -> JC3_TPSCRE
			                            WebRSCRa->JC3_CBOX,;               	//16 -> JC3_CBOX
	   			                        WebRSCRa->JC3_OBRIG,;              	//17 -> JC3_OBRIG
			                            lJC3_WWHEN})       			       	//18 -> JC3_WWHEN (When do campo para WEB)
			            WebRSCRa->(dbSkip())         
			            nPosicao ++
			   EndDo         
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe Solicitacao de Documento ³
				//³para o Requerimento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery  := "SELECT "
				cQuery  += " JD6.JD6_NUM, JD6.JD6_DOC, JD6.JD6_OBRIGA, JD6.JD6_STATUS "
				cQuery  += " FROM "+RETSQLNAME("JD6")+" JD6 "
				cQuery  += " WHERE  JD6.JD6_NUM     = '"+cNumReq+"' "
				cQuery  += " AND    JD6.JD6_FILIAL  = '"+xFilial("JD6")+"' "
				cQuery  += " AND    JD6.D_E_L_E_T_ <> '*' " 
				cQuery  += " ORDER BY JD6.JD6_NUM, JD6.JD6_DOC, JD6.JD6_OBRIGA, JD6.JD6_STATUS "
				
				if Select("WebRSCD6") > 0 
					CLOSE QUERY "WebRSCD6"
				endif    

				OPEN QUERY cQuery  ALIAS "WebRSCD6" 
				
				
				While !WebRSCD6->(Eof()) 
				      SX5->(dbSeek(xFilial("SX5")+"F0"+WebRSCD6->JD6_DOC))
				      If !SX5->(Eof())
				               AAdd(aReturn,{WebRSCD6->JD6_NUM,;
				                             WebRSCD6->JD6_DOC,;
 					            			 "3",;  
								             "",;
								             "",;
								             SX5->X5_TABELA,;
								             SX5->X5_CHAVE,;       
								             "DOC"+Alltrim(SX5->X5_CHAVE),;       
								             SX5->X5_DESCRI,;        
								             "C",;
								             30,;
								             0,;
								             "",;
								             IIF(WebRSCD6->JD6_STATUS=="1",OemToAnsi( STR0023 ),"OK"),; // "Pendente" # 
								             "",;
								             "",;
								             "",;
								             ""})
				      EndIf
				      WebRSCD6->(dbSkip())
				EndDo			   
EndIf                  

Return aReturn        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebReqGRV   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava requisicao da Web                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo      -  Tipo do Solicitante                           ³±± 
±±³          ³               0-Todos 1-Professor 2-Aluno                   ³±±
±±³          ³                       3-Candidato 4-Externo                 ³±±
±±³          ³ cNumRa     -  Registro do Aluno ou numero da Matricola do   ³±±
±±³          ³               Professor                                     ³±±
±±³          ³ nOpc       -  Tipo da Operacao                              ³±±
±±³          ³               nOpc  3-inclusao 4 -alteracao                 ³±± 
±±³          ³ cCodReq    -  Codigo da Requisicao                          ³±±
±±³          ³ cCodVer    -  Versao da Requisicao                          ³±±
±±³          ³ aWebRet    -  Data da Requisicao                            ³±±
±±³          ³               aWebRet:=(cCampo,cTipo,cConteudo)             ³±± 
±±³          ³ nProtocolo -  Sequencia                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna Array Campos contendo numero do protocolo e versao  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                           

Function WebReqGRV(nTipo,cNumRa,nOpc,cCodReq,cCodVer,aWebRet,nProtocolo,lSession)

Local aCampo    := {}
Local cScript
Local cCampo
Local cCReq    
Local cCVer
Local nItem     := 0
Local nValor    := 0
Local cOper     := nOpc
Local aRetFin   := {}
Local I         := 0
Local H         := 0  
Local aAviso    := {}
Local lWeb      := IsBlind()
Private nUsado	:= 0
Private lWebInc := .T.
Private aHeader         := {}
Private aCols           := {}

Default aWebRet  := {}
Default lSession := .F.

cCReq := Padr(cCodReq,TamSx3("JBH_TIPO")[1])
cCVer := Padr(cCodVer,TamSx3("JBH_VERSAO")[1])
cProt := Padr(nProtocolo,TamSx3("JBH_NUM")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe valor para o rquerimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBF->( dbSetOrder( 1 ) )
JBF->( dbSeek( xFilial( "JBF" ) + cCReq+cCVer ) )    

if !Empty(JBF->JBF_REGVAL)     
    nValor := Eval( &( "{ ||" + JBF->JBF_REGVAL + "}" ) ) 
else
    nValor := JBF->JBF_VALOR
endif   

If nValor > 0
   M->JBH_DTINIC := CtoD("  /  /  " ) 
   M->JBH_HRINIC := " "
Else
   M->JBH_DTINIC := date()
   M->JBH_HRINIC := Time()
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento do Script para variavel cScript³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cScript := ""
For H := 1 To Len(aWebRet)
    If aWebRet[H][2]== 2
		cScript += Alltrim(aWebRet[H][3])+"|"
    EndIf   
Next H           
cScript +="|"
cScript=SubStr(cscript,1,Len(cScript)-1)

If cOper == 3  // Inclusao de requerimento
			   M->JBH_OBSERV := " "
			   M->JBH_RESPOS := " "
			   M->JBH_MEMO1  := " "
			   M->JBH_MEMO2  := " "
			
			   /*/
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³Inicializa aCampos com os campos de JBH   ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   /*/
			
			   if ! lWeb
 		   		  aCampo:=ACA410Inc("",0,cOper)
 			   else
 			   	  aCampo:=ACA410Inc("JBH",0,cOper, lSession) 			   
 			   endif
		
			
			   For I:=1 to Len(aCampo)
			          cCampo:=Alltrim(aCampo[I][1])
			          If     cCampo == "JBH_NUM"
			                 M->&(cCampo):= GetSXENum("JBH","JBH_NUM")
			          ElseIf cCampo == "JBH_TIPO"
			                 M->&(cCampo):= cCReq
			          ElseIf cCampo == "JBH_VERSAO"
			                 M->&(cCampo):= cCVer
			          ElseIf cCampo == "JBH_TIPSOL"
			                 M->&(cCampo):= nTipo
			          ElseIf cCampo == "JBH_CODIDE"
			                 M->&(cCampo):= cNumRa
			          ElseIf cCampo == "JBH_DATA"
			                 M->&(cCampo):= date()
			          ElseIf cCampo == "JBH_QUANT"
			                 M->&(cCampo):= 1
			          ElseIf cCampo == "JBH_STATUS"
			                 M->&(cCampo):= "3"
			          ElseIf cCampo == "JBH_DTPART"
			                 M->&(cCampo):=A410DtPart(date(),.T.)
			          Else
			                 nItem := Ascan( aWebRet, {|x| Alltrim(x[1]) == cCampo })
			                 If nItem <> 0
			                    M->&(cCampo):=aWebRet[nItem][03]
			                 Endif
			          EndIf
			   Next I      
			
			   M->JBH_FILIAL    := xFilial("JBH")
			   M->JBH_NOME      := Posicione( "JA2", 1, xFilial("JA2") + cNumRa, "JA2_NOME" )
			
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³Alimenta o aCols e aHeader para os itens do Configurador de Requerimentos ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			   SX3->(DbSetOrder(1))
			   SX3->(DbSeek("JBI"))
			
			   While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "JBI"
			   	   If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
			          nUsado++
			          Aadd(aHeader,{Trim(X3Titulo()),;
			                         SX3->X3_CAMPO,;
			                         SX3->X3_PICTURE,;
			                         SX3->X3_TAMANHO,;
			                         SX3->X3_DECIMAL,;
			                         SX3->X3_VALID,;
			                         "",;
			                        SX3->X3_TIPO,;
			                         "",;
			                         "" })
			   	   EndIf
			 	   SX3->(DbSkip())
			   
			   End            

		ACA410Solic(2,.F.,.T.,lSession)

Else // Alteracao de requerimento

			   JBH->(dbSetOrder(1))
			   JBH->(dbSeek(xFilial("JBH")+cProt))
			   
			   If JBH->JBH_STATUS $ "12"
				   // Este Requerimento esta finalizado.
			       Return(JBH->JBH_STATUS)
			   EndIf	
			
			   // Se tentar excluir ou alterar um requerimento jah iniciado
			   If ! Empty( JBH->JBH_DTINIC )
				   // Este Requerimento esta em analise e nao pode ser alterado ou excluido.
				   Return(3)
			   EndIf
			   
			   For H := 1 To Len(aWebRet)
			       If aWebRet[H][2]== 1
			          If aWebRet[H][1]== "JBH_OBSERV" 
			             M->JBH_OBSERV:=aWebRet[H][3]
			          EndIf   
			       EndIf   
			   Next H   
			   M->JBH_TIPSOL    := nTipo
			   M->JBH_CODIDE    := JBH->JBH_CODIDE 
			   M->JBH_FILIAL    := xFilial("JBH")
			   M->JBH_NOME      := Posicione( "JA2", 1, xFilial("JA2") + cNumRa, "JA2_NOME" )
			   M->JBH_NUM       := JBH->JBH_NUM
			   M->JBH_TIPO      := JBH->JBH_TIPO
			   M->JBH_VERSAO    := JBH->JBH_VERSAO 
			   M->JBH_DATA      := JBH->JBH_DATA 
			   M->JBH_QUANT     := JBH->JBH_QUANT 
			   M->JBH_STATUS    := JBH->JBH_STATUS 
			   M->JBH_DTPART    := JBH->JBH_DTPART 
			   M->JBH_DTINIC    := JBH->JBH_DTINIC 
			   M->JBH_HRINIC    := JBH->JBH_HRINIC 
			   M->JBH_MEMO1     := JBH->JBH_MEMO1 
			   M->JBH_MEMO2     := JBH->JBH_MEMO2

EndIf

If ExistBlock("WEB410GRV",.F.,.F.)
	ExecBlock("WEB410GRV",.F.,.F.)
Endif
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³validacao do requerimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAviso:=A410VSWEB(cNumRa,cCodReq,cCodVer, @cScript,.T., @aWebRet, lSession)

If Len(aAviso) > 0
		For I:=1 to Len(aAviso)
		    AaDd(aRetFin,{aAviso[I][1],aAviso[I][2],if(ExistBlock("W410REGWEB",.F.,.F.),aAviso[I][3],Nil),,,,,,,,,,,,,,,,,,,,}) 
		Next
Else            
		A410ValTipo(.T., lSession)
		//M->JBH_DTPART:=DATE()
//		ACA410Grava( cOper, cScript,.T.) |original
		ACA410Grava( cOper, cScript,.T.,aWebRet, lSession)
		
		// Posiciona a tabela de Configuracao do Requerimento
		JBF->( dbSetOrder( 1 ) ) // JBF_FILIAL + JBF_COD + JBF_VERSAO
		JBF->( dbSeek( xFilial( "JBF" ) + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )
			
		If ( JBF->JBF_VALOR == 0 .and. Empty( JBF->JBF_REGVAL ) ) .or. JBH->JBH_GERABL == "2"
			// Envia e-mail para o primeiro funcionario do fluxo.
			ACMsgFunc( "01" )
		EndIf
	
		If cOper == 3
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava lista de documentos necessarios para o³
			//³Requerimento                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JD6") 
			dbSetOrder( 1 ) 
			dbSelectArea("JD5") 
			dbSetOrder( 1 ) 
			
			if lweb
			   M->JBH_TIPO    := Iif (lSession, ALLTRIM(Httpsession->sec_tipo), ALLTRIM(Httppost->ctipo))
			   M->JBH_VERSAO  := Iif (lSession, ALLTRIM(Httpsession->sec_versao), ALLTRIM(Httppost->cversao))
			endif
			
			dbSeek( xFilial( "JD5" ) + M->JBH_TIPO + M->JBH_VERSAO ) 
			Do While !EoF() .and. JD5_FILIAL + JD5_COD + JD5_VERSAO ==;
			                xFilial( "JD5" ) + M->JBH_TIPO + M->JBH_VERSAO
						   	dbSelectArea("JD6")
							RecLock("JD6",.T.)
						    JD6_FILIAL := xFilial("JD6")
						    JD6_NUM    := M->JBH_NUM
						    JD6_DOC    := JD5->JD5_DOC
						    JD6_OBRIGA := JD5->JD5_OBRIGA
						    JD6_TPBLOQ := JD5->JD5_TPBLOQ
						    JD6_STATUS := "1" // SEMPRE SETAR PARA PENDENTE
						    JD6->( MsUnlock() )
							dbSelectArea("JD5")			    
							dbSkip()
			EndDo
		    If nValor > 0
		 	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³Gera financeiro quando for inclusao³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   
			   if ! lWeb
 		           aRetFin:=AcReqFin(M->JBH_NUM,cNumRa,M->JBH_DATA,nValor * JBH->JBH_QUANT,.T.,)
 		       else
 		           aRetFin:=AcReqFin(JBH->JBH_NUM,cNumRa,JBH->JBH_DATA,nValor * JBH->JBH_QUANT,.T.,) 		       
 		           
 		           ACA410Bol(  ,  , cOper )
 		       endif
		    Else    
		       if ! lWeb
     		       AaDd(aRetFin,{M->JBH_NUM,0,,,,,,,,,,,,,,,,,,,,,})
     		    else
     		       AaDd(aRetFin,{JBH->JBH_NUM,0,,,,,,,,,,,,,,,,,,,,,})     		    
     		    endif   
		    EndIf   
		EndIf		   
EndIf

Return(IIf(cOper == 3 .or. (cOper == 4 .and. Len(aRetFin) > 0), aRetFin, 0))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebCombF3   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera matrix informacao para apresentacao de Combo Box       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar    -  Conteudo do paramentro para F3 do campo          ³±±
±±³          ³ lWeb    -  Tratamento de Funcao especifica para Web         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna Array contendo Informcao para combo box             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
MONTAGEM DO AMBIENTE DE FILTRO PARA O WEBCOMBF3
AADD(aFiltro,NUMERO DO RA)
AADD(aFiltro,CODIGO DO CURSO)
AADD(aFiltro,CODIGO DA TURMA)
AADD(aFiltro,CODIGO DO PERIODO)
AADD(aFiltro,CODIGO DO TURNO)
AADD(aFiltro,UNIDADE)
AADD(aFiltro,ANO LETIVO E SEMESTRE)                     
/*/
Function WebCombF3(cPar,lWeb,aDados,cWValid,cSeq)

Local aReturn   := {}
Local aSXB      := {}
Local aSXBRet   := {} 
Local aTemp     := {}
Local cAlias    := ""
Local cFiltro   := ""
Local cConteudo := ""  
Local cCont     := ""
Local cIndice   := ""
Local nPos      := 0
Local nLenXb	:= 0
Local cQuery    := ""
Local cVar      := ""
Local I         := 0
Local lFil      := .T.
Local cSeek		:= ""
Local cWhile	:= ""
Local bWhile	:= {|| .T. }

Default cSeq    := "01"

If AllTrim(cPar) == "J1B" .or. AllTrim(cPar) =="J1E" .or. AllTrim(cPar) == "J1D"
	AjustaSXB(cPar)
EndIf

If cWValid == nil
   cWValid := ""
EndIf   

aDados[1]:=PadR(aDados[1], TamSX3("JA2_NUMRA")[1])
aDados[2]:=PadR(aDados[2], TamSX3("JAR_CODCUR")[1])
aDados[3]:=PadR(aDados[3], TamSX3("JBE_TURMA")[1])
aDados[4]:=PadR(aDados[4], TamSX3("JAR_PERLET")[1])
aDados[5]:=PadR(aDados[5], TamSX3("JAH_TURNO")[1])
aDados[6]:=PadR(aDados[6], TamSX3("JA3_CODLOC")[1])
aDados[8]:=PadR(aDados[8], TamSX3("JBE_HABILI")[1])

If AllTrim(cPar) == "J1E" .or. AllTrim(cPar) == "J1D"
	Private cDiscip := xFilial("JC7")+aDados[1] + aDados[4] + aDados[8]
EndIf

If Empty(cWValid) // verifica se existe valor de cBox para o campo
	                                  
		If Len(cPar) > 2 
		
			   SXB->(dbSetOrder(1))
			   SXB->(dbSeek(cPar))
		
			   If SXB->(Eof())
			      Return  aReturn
			   EndIf   
			
			   While !SXB->(Eof()) .and. AllTrim(SXB->XB_ALIAS) == AllTrim(cPar)
			         If SXB->XB_TIPO == "1" .AND. SXB->XB_SEQ == cSeq .AND. SXB->XB_COLUNA == "DB"
			            cAlias:=Alltrim(SXB->XB_WCONTEM)
			         ElseIf SXB->XB_TIPO == "2" .AND. SXB->XB_SEQ == cSeq
			            cIndice:=Alltrim(SXB->XB_COLUNA)
			         ElseIf SXB->XB_TIPO == "4" .AND. SXB->XB_SEQ == cSeq
			            AaDd(aSXB,{Alltrim(SXB->XB_WCONTEM)})
			         ElseIf SXB->XB_TIPO == "5" 
			            AaDd(aSXBRet,{Alltrim(SXB->XB_WCONTEM)})
			         ElseIf SXB->XB_TIPO == "6" 
			            cFiltro:=Alltrim(SXB->XB_WCONTEM)
			         ElseIf SXB->XB_TIPO == "7" .and. SXB->XB_SEQ == "01"
			         	cSeek:=Alltrim(SXB->XB_WCONTEM)
			         ElseIf SXB->XB_TIPO == "7" .and. SXB->XB_SEQ == "02"
			         	cWhile:=Alltrim(SXB->XB_WCONTEM)
			         EndIf
			         
			         SXB->(dbSkip())
			   EndDo

			   If Select(cAlias) >= 0 
				dbselectarea(cAlias)				
				dbSetOrder(Val(cIndice))
				dbGotop() 

				if !Empty( cSeek )
					cSeek := Eval( &( "{|| "+cSeek+" }" ) )
					dbSeek( cSeek )
				endif
				
				if !Empty( cWhile )
					cWhile := "Left( "+IndexKey()+", Len(cSeek) ) <= " + cWhile
					bWhile := &( "{|| "+cWhile+" }" )
				endif
		
				While !Eof() .and. Eval( bWhile )
			
				            lFil:= .T. 
		
						   	If !AllTrim(cPar) == "J1E" .AND. !AllTrim(cPar) == "J1D"
					            If !Empty(cFiltro)
					              	lFil:=Eval( &( "{ ||"+cFiltro+"}" )) 
					            EndIf   
			                Endif
				            If lFil
									cVar      := ""    
									cConteudo := "" 
					            
									aadd(aReturn,Array(Len(aSXBRet)+1))
						            
									nLenXb := Len(aSXB)
									For I :=1 to nLenXb                          
											cVar:=aSXB[I][1]
											cCont := Eval( &( "{ ||" + cVar + "}" ))
											If !Empty(cCont)
												If I < nLenXb 
													cConteudo+=cCont+=" - "
												Else                
													cConteudo+=cCont
												EndIf
											EndIf
									Next
				
									aReturn[Len(aReturn)][1]:=Alltrim(cConteudo)
						            
						            nPos:=Len(aReturn)
						            nSXB:=1
				
						            While nSXB <= Len(aSXBRet)
		 			                	cVar := aSXBRet[nSXB][1]
						                nSXB ++
					                	aReturn[nPos][nSXB] := Eval( &( "{ ||" + cVar + "}" ))
						            EndDo
					        EndIf    
			
				         dbSkip()
			
				   EndDo
			   EndIf	   
		Else
			
			   cQuery  := "SELECT SX5.X5_TABELA, SX5.X5_CHAVE, SX5.X5_DESCRI "
			   cQuery  += "FROM "+RETSQLNAME("SX5")+" SX5 "
			   cQuery  += "Where "
			   cQuery  += "SX5.X5_TABELA  =  '"+AllTrim(cPar)+"' "
			   cQuery  += "AND SX5.X5_FILIAL = '"+xFilial("SX5")+"'  "
			   cQuery  += "AND SX5.D_E_L_E_T_ <> '*' " 
			   cQuery  += "ORDER BY SX5.X5_TABELA, SX5.X5_CHAVE "
 			
				if Select("WebF3") > 0 
				   CLOSE QUERY "WebF3"
				endif		

			   OPEN QUERY cQuery  ALIAS "WebF3" 
  
			   While !WebF3->(Eof())
			         AaDd(aReturn,{X5_DESCRI,X5_CHAVE,X5_DESCRI})    
			         WebF3->(dbSkip())
			   EndDo      
	
		EndIf      

Else           

		If  "U_" $ Alltrim(cWValid) .or.  "u_" $ Alltrim(cWValid) // se for uma user function
			cWValid := Eval( &( "{ ||" + cWValid + "}" ))
		EndIf
        	
        aTemp := Separa(cWValid, "#", .T.)

		For I := 1 to Len(aTemp) step 2
			 aadd(aReturn, {aTemp[I], aTemp[I+1]})
		Next
EndIf

Return  aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A410ValScp  ³ Autor ³ Gustavo Henrique    ³ Data ³ 30/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Tipo de Requerimento.                               ³±±
±±³          ³ EXPC2 - Versao do Requerimento.                             ³±±
±±³          ³ EXPC3 - Conteudo do script do Requerimento.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se existe algum campo obrigatorio no script em     ³±±
±±³          ³ branco, caso exista nao permite confirmar a solicitacao.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna - .T. se os campos obrigatorios foram preenchidos   ³±±
±±³          ³           .F. se os campos obrigatorios estao em branco     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410ValScp( cTipo, cVersao, cScript, nOpcx )

Local lRet := .T.

JC3->( dbSetOrder( 1 ) )
JC3->( dbSeek( xFilial( "JC3" ) + cTipo + cVersao ) )

Do While JC3->( ! EoF() .and. JC3_COD + JC3_VERSAO == cTipo + cVersao )

	If JC3->JC3_OBRIG == "1" .and. Empty( cScript ) .and. nOpcx != 5
		Help("",1,"ACAA410_09")
		lRet := .F.
		Exit
	EndIf

	JC3->( dbSkip() )

EndDo           

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA410Bol ºAutor  ³Rafael Rodrigues    º Data ³  17/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Emissao do Boleto de Tarifa dos Requerimentos               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Alias do cabecalho da Solicitacao de Requerimento    º±±
±±º          ³ExpN1: Recno do cabecalho da Solicitacao de Requerimento    º±±
±±º          ³ExpN2: Opcao do aRotina                                     º±±
±±º          ³       Se ExpN2 = 4, chamada do ACmBrowse                     º±±
±±º          ³       Se ExpN2 = 3, chamada apos inclusao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA410                                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA410Bol( cAlias, nReg, nOpc )
local aArea		:= GetArea()
local cHTMPage	:= ""
local aPrefixo := ACPrefixo()
local lWeb 		:= IsBlind() //Verifica se foi chamada da WEB

// Soh executa se nao estiver cancelado.
If JBH->JBH_STATUS # "6"

	SE1->( dbSetOrder(9) ) 	// NumDoc + Prefixo + Cliente + Loja
	if lWeb
		SE1->( dbSeek(xFilial("SE1") + PadR( JBH->JBH_NUM, TamSX3("E1_NRDOC")[1] ) + aPrefixo[__REQ] ) )
	else
	if !SE1->( dbSeek(xFilial("SE1") + PadR( JBH->JBH_NUM, TamSX3("E1_NRDOC")[1] ) + aPrefixo[__REQ] ) )
	
		if nOpc == 8
			MsgStop( STR0028 )
		endif
		
	elseif SE1->E1_STATUS == "B"
	
		if nOpc == 8
			MsgStop( STR0029 )
	    endif
	    
	elseif SE1->E1_VENCREA < dDatabase
	
		if nOpc == 8
			MsgStop( STR0030 )
	    endif
	    
	else
	
		if !Empty( SE1->E1_NUMRA )
			cHTMPage := GetMV("MV_ACLHOST")+"/w_alu_b00.apw?cNum="+ACAWCrip(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_CODFIL+"&cRA="+Alltrim(SE1->E1_NUMRA)
		else
			cHTMPage := GetMV("MV_ACLHOST")+"/w_alu_b00.apw?cNum="+ACAWCrip(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_FILIAL
		endif
		ShellExecute("open", cHTMPage, "", "", 1)
		
	endif
	endif
	
	//Se for inclusao
	If nOpc == 3 .and. ExistBlock ("AC410BOL") // Ponto de Entrada que faz o tratamento do host de visualizacao do boleto
		  	if !Empty( SE1->E1_NUMRA )
				cHTMPage := (ACAWCrip(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_CODFIL+"&cRA="+Alltrim(SE1->E1_NUMRA))
			else
				cHTMPage := (ACAWCrip(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_FILIAL)
			endif
			U_AC410BOL(@cHTMPage)
		endif	
	
	

Else

	Help("",1,"ACAA410_14")

EndIf
RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A410VSWEB   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 15/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa regras de validacao na inclusao e do script         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo   -  Codigo do requerimento                           ³±±
±±³          ³ cVersao -  Versao do requerimento                           ³±±
±±³          ³ lweb    -  Tratamento para WEB                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna .T. para requerimento ok .F. requerimento com erro  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ WebSite                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
               
Function A410VSWEB(cNumRa,cTipo, cVersao, cScript, lweb, aWebRet,lSession)

Local aReturn := {}
Local aRet    := {}
Local aString := {}
Local i       := 0
Local aNewRet := {}
Default lSession := .F.
M->JBH_CODIDE  := cNumRa

If lweb .And. !lSession
	dbSelectArea("JBF")
	dbSetOrder(1)   // FILIAL + CODIGO + VERSAO
	dbSeek(xFilial("JBF")+ cTipo + cVersao)
	
	If !Eof()
		aString:=ACSepara( cScript )
		
		For I:=1 to Len(aString)
			cVar:="JBH_SCP"+STRZERO(I,2,0)
			M->&cVar := aString[I]
		Next I
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Regra para Validação do Requerimento na Web.  ³
		//³Utilizar as mesmas regra do campo JBF_REGRA1. ³
		//³Incluir parametro LWEB na função.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If ! Empty( JBF->JBF_REGWEB )
			
			aRet := Eval( &( "{ ||" + RTrim( JBF->JBF_REGWEB ) + "}" ))
			if ValType(aRet) == "A"
				If Len(aRet) > 0
					if len(aRet[1]) > 0 .and. aRet[1][1] == "SCRIPT"
						//Acerta o conteudo dos campo do SCRIPT
						//Isso eh necessario quando o Requerimento possui algum campo no Script que nao eh apresentado na WEB e 
						//precisa ser alimentado de acordo com as opcoes selecionadas nos combos, apos a confirmacao da tela 
						A410WScrip(@aString, @cScript, @aWebRet)
					else
						For I:=1 to Len(aRet)
							Aadd(aReturn,{"ERRO",aRet[I][2]})
						Next I
					endif
				EndIf
			Endif
			
			If ValType(aRet) == "L"
				If !aREt
					Aadd(aReturn,{"ERRO",STR0063})
					Aadd(aReturn,{"ERRO",STR0064})
				EndIf
			EndIf
		
			//  Ponto de Entrada para regra de validacao do requerimento na web.
			If ExistBlock("W410REGWEB",.F.,.F.)
				aNewRet := ExecBlock("W410REGWEB",.F.,.F.,{aReturn})
				If ValType(aNewRet) == "A"
					aReturn := aNewRet
				EndIf
			Endif		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Regra para Validação do Script na Web.        ³
		//³Utilizar as mesmas regra do campo JBF_SCPVAL. ³
		//³Incluir parametro LWEB na função.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! Empty( JBF->JBF_WSCPV )
			aRet := Eval( &( "{ ||" + RTrim( JBF->JBF_WSCPV ) + "}" ))
			if ValType(aRet) == "A"
				If Len(aRet) > 0
					For I:=1 to Len(aRet)
						Aadd(aReturn,{"ERRO",aRet[I][2]})
					Next I
				EndIf
			Endif
			If ValType(aRet) == "L"
				If !aREt
					Aadd(aReturn,{"ERRO",STR0063})
					Aadd(aReturn,{"ERRO",STR0064})
				EndIf
			EndIf
		
			//  Ponto de Entrada para regra de validacao do requerimento na web.
			If ExistBlock("W410WSCPV",.F.,.F.)
				aNewRet := ExecBlock("W410WSCPV",.F.,.F.,{aReturn})
				If ValType(aNewRet) == "A"
					aReturn := aNewRet
				EndIf
			Endif		
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe algum departamento em branco na aCols e impede a inclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ! lWeb
		if Empty( aReturn ) .and. aScan( aCols, {|x| Empty(x[GDFieldPos("JBI_CODDEP")]) } ) > 0
			Aadd(aReturn,{"ERRO",STR0063})
			Aadd(aReturn,{"ERRO",STR0064})
		Endif
	Endif
	
EndIf
Return aReturn


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA410Doc³ Autor ³ Gustavo Henrique     ³ Data ³ 18/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre dialogo para controle de documentos pendentes para   ³±±
±±³          ³ solicitar o requerimento.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA410Doc( nOpc )					    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Opcao do arotina                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA410		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function ACA410Doc( nOpc )
                       
Local oDlgDoc  
Local oGetDoc
Local aColsJBI	 
Local aHeaderJBI 
Local aSize		 := {}
Local aPosObj	 := {}
Local aInfo		 := {}
Local aObjects	 := {}

dbSelectArea("JA2")
               
If Empty(Posicione( "JBF", 1, xFilial( "JBF" ) + M->JBH_TIPO + M->JBH_VERSAO, "JBF_GRPDOC" ))
	// Este tipo de requerimento nao possui documentos
	// Verifique se na opcao Configurador foi informado o Grupo de Documentos.
	Help("",1,"ACAA410_11")
	Return .F.	
EndIf

aSize		:= MsAdvSize(, .F., 430 )

// Guarda aCols, aHeader e linhas da tabela JBG
aColsJBI	:= {}
aHeaderJBI 	:= {}

aColsJBI	:= aClone( aCols )
aHeaderJBI	:= aClone( aHeader )
aCols		:= aClone( aColsJD6 )
aHeader		:= aClone( aHeaderJD6 )
       
aAdd( aObjects, { 010, 010, .T., .T. } )
aAdd( aObjects, { 130, 130, .T., .T. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

// Documentos
DEFINE MSDIALOG oDlgDoc TITLE OemToAnsi( STR0035 ) From aSize[7], 0 to aSize[6], aSize[5] of oMainWnd PIXEL

oGetDoc := MsGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], 3,,,, .F., { "JD6_STATUS" },,,Len(aCols) )

ACTIVATE MSDIALOG oDlgDoc ON INIT A410ChoicBar( oDlgDoc )

// Recupera aCols, aHeader e linha da tabela JBG
aColsJD6	:= aClone(aCols)
aHeaderJD6	:= aClone(aHeader)
aCols		:= aClone(aColsJBI)
aHeader		:= aClone(aHeaderJBI)
	      
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA410Fil³ Autor ³ Gustavo Henrique     ³ Data ³ 19/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa filtro na ACmBrowse de acordo com o status          ³±±
±±³          ³ selecionado.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA410Fil( nOpc )					    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA410		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Function ACA410Fil()

Local cFiltra
Local cString
Local bFiltraBrw
Local aArea 
Local aSX3Box
Local nInd               
Local nLen
              
If Pergunte( "ACA410", .T. )
           
	aSx3Box := RetSx3Box( Posicione("SX3", 2, "JBH_STATUS", "X3CBox()" ),,, 1 )
	aArea	:= GetArea()
	nLen	:= Len( aSX3Box )
	cString	:= ""                   

	For nInd := 1 To nLen
		cString += aSx3Box[nInd][2]
	Next nInd

	If aIndexJBH # NIL
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta o filtro utilizando a funcao FilBrowse  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EndFilBrw("JBH",aIndexJBH)
	
	EndIf
              
 	aIndexJBH := If( aIndexJBH == NIL, {}, aIndexJBH ) 	
 	mv_par01  := RTrim( mv_par01 )
                               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltra		:= If( mv_par01 # "99", "JBH_STATUS $ '" + mv_par01 + "'", "JBH_STATUS $ '" + cString + "'" )
	bFiltraBrw	:= { || FilBrowse( "JBH", @aIndexJBH, @cFiltra ) }
	           
	dbSelectArea( "JBH" )
	dbSetOrder( 1 )
	Eval( bFiltraBrw )
                     
	RestArea( aArea )
              
EndIf

Return( .T. )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ aWSepara ³ Autor ³ Alexandre Picolini   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Separacao de Estring com ciracao de Array                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                       				    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ WEBSITE		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function aWSepara(cTexto, cSeparador,lPodeNulo)

Local nPosicao
Local aRetorno
Local lFimSep
Local cPegou

aRetorno:= {}
lFimSep:= .F.

cSeparador:=if(cSeparador=NIL,",",cSeparador)

lPodeNulo:=if(lPodeNulo=NIL,.t.,lPodeNulo)

While (Len(cTexto) != 0)
		 If (nPosicao:= At(cSeparador, cTexto)) == 0
			  nPosicao:= Len(cTexto)
		 EndIf
		 If (SubStr(cTexto, nPosicao, len(cSeparador)) == cSeparador)
			  lFimSep:= .T.
			  cPegou:=SubStr(cTexto, 1, nPosicao - 1)
		 Else
			  lFimSep:= .F.
			  cPegou:=SubStr(cTexto, 1, nPosicao)
		 EndIf
		 If !empty(cPegou) .or. lPodeNulo
			  AAdd(aRetorno, cPegou)
		 EndIf
		 cTexto:= SubStr(cTexto, nPosicao + len(cSeparador))
EndDo
If (lFimSep) .and. lPodeNulo
	 AAdd(aRetorno, "")
EndIf
Return aRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA410Can ³ Autor ³ Gustavo Henrique      ³ Data ³ 14/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cancela o requerimento se ainda estiver dentro do prazo de   ³±±
±±³          |cancelamento.												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA410Can( oDlg )
Local lRet := .T.   

JBF->( dbSetOrder( 1 ) )
JBF->( dbSeek( xFilial( "JBF" ) + JBH->( JBH_TIPO + JBH_VERSAO ) ) )

if ExistBlock("AC410Can")
	lRet := ExecBlock("AC410Can", .F., .F.)
EndIf

If lRet
	If JBF->JBF_DIASC > 0
	
		If dDataBase > ( JBH->JBH_DATA + JBF->JBF_DIASC )
		
			// O periodo para cancelamento deste requerimento esta encerrado.
			// Verifique o prazo para cancelamento na configuracao deste requerimento.
			Help("",1,"ACAA410_13")
		
		Else
	
			Begin Transaction
		          
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Troca o status do requerimento para "Cancelado" e apaga o titulo ³
				//³	em aberto se existir.											 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   
				RecLock( "JBH", .F. )
				JBH->JBH_STATUS := "6"
				JBH->( MsUnlock() )
			           
				SE1->( dbSetOrder(9) ) 	// NumDoc + Prefixo + Cliente + Loja
			
				If SE1->( dbSeek( xFilial( "SE1" ) + JBH->JBH_NUM ) )
					                                  
					If SE1->E1_SALDO == SE1->E1_VALOR
				    
				    	RecLock( "SE1", .F. )
				    	SE1->( dbDelete() )
				    	SE1->( MsUnlock() )
					
				    EndIf
				    
				EndIf
		                  
				// Solicitação cancelada.
				MsgInfo( STR0041 )
	
				oDlg:End()
		
			End Transaction
			
		EndIf	
	
	Else
	
		// Nao foi informado prazo para cancelamento na configuração de requerimento :
		MsgInfo( STR0040 + RTrim( JBF->JBF_DESC ) )
	
	EndIf
EndIf	
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A410VerDoc³ Autor ³ Gustavo Henrique    ³ Data ³ 10/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe algum documento obrigatorio pendente   ³±±
±±³          ³ e se o mesmo deve bloquear a inclusao da solicitacao.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A410VerDoc()					    						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA410		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function A410VerDoc()

Local lRet			:= .T.      
Local nLen			:=	Len( aColsJD6 )
Local nInd			:= 0
Local nPosTpBloq	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_TPBLOQ" } )
Local nPosStatus	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_STATUS" } )
Local nPosObriga	:= aScan( aHeaderJD6, { |x| RTrim(x[2]) == "JD6_OBRIGA" } )

For nInd := 1 to nLen
                                                           
	// Se o documento for obrigatorio e o tipo de bloqueio for na inclusao, retorna
	// falso e nao permite incluir a solicitacao
	If	aColsJD6[ nInd, nPosTpBloq ] == "1" .and.;
		aColsJD6[ nInd, nPosStatus ] == "1" .and.;
		aColsJD6[ nInd, nPosObriga ] == "1"
	
		// Existe algum documento obrigatorio pendente que impede a solicitacao deste requerimento
		// Verifique no botao "Documentos" se existe algum documento obrigatorio que esta pendente
		Help("",1,"ACAA410_15")
		lRet := .F.
		
	EndIf

Next nInd

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410ValGBol  ³ Autor ³ Gustavo Henrique  ³ Data ³ 11/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita senha para permitir alterar o campo "Gera Boleto" ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A410ValGBol()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A410ValGBol()

local lRet 		:= .T.
local nNivelSup := 0
local nPos		:= 0
local aRetUsr	:= {}   
Local aRetGrp   := {}
Local nCnt      := 1
Local aSenha    := {}

// Se o usuario estiver no nivel maximo, nao precisa solicitar senha para alteracao
// e soh solicita se alterar o conteudo para 2=Nao gera boleto
If cNivel < 9 .and. M->JBH_GERABL == "2"
                      
	// Solicita digitacao da senha
	aSenha := aClone( A410Senha(.T.) )
	                              
	// Posiciona na senha digitada
	If aConfig()[4]
	
		PswOrder( 2 )
		If PswSeek(aSenha[1])	//usuario
			lRet := PswName( aSenha[2] )	//senha
		Else
			lRet := .F.
		EndIf
	Else
		PswOrder( 3 )
		lRet := PswSeek(aSenha[2])	//senha
	EndIf
		                          
	// Se encontrou o usuario verifica se eh de um nivel acima
	If lRet
		aRetUsr		:= PswRet()
		If aRetUsr[2][11]
			PswOrder(1)
			While nCnt <= Len(aRetUsr[1][10])
				lRet := PswSeek(aRetUsr[1][10][nCnt],.F.)
				If lRet
					aRetGrp 	:= PswRet()
					nPos     	:= aScan( aRetGrp[2], { |x| Val( SubStr( x, 1, 2 ) ) == nModulo } )
					nNivelSup	:= Val( Substr(aRetGrp[2,nPos],3,1) )
					If nNivelSup > cNivel
						lRet := .T.
						Exit
					Endif
				Endif
				nCnt++
			End
		Else
			nPos        := aScan( aRetUsr[3], { |x| Val( SubStr( x, 1, 2 ) ) == nModulo } )
			nNivelSup	:= Val( Substr(aRetUsr[3,nPos],3,1) )
		lRet 		:= nNivelSup > cNivel
		Endif	
	EndIf

EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410GetSenha ³ Autor ³ Gustavo Henrique  ³ Data ³ 11/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta dialogo para o usuario informar a senha              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A410GetSenha()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A410Senha()
Local oDlgSenha
Local oGetSenha
Local oGetUsu
Local aRet := {}
Local cUsu := Space(15)
Local cSen := Space(6)

// Autoriza‡„o
DEFINE DIALOG oDlgSenha Of GetWndDefault() TITLE STR0042 FROM 12, 30 TO 20,55

@ .5,1 SAY STR0065							//"Usuário"
@ 1.1,1 MSGET oGetUsu VAR cUsu WHEN aConfig()[4]

@ 2,1 SAY STR0043							// Senha:
@ 2.6,1 MSGET oGetSenha VAR cSen PASSWORD

DEFINE SBUTTON FROM 45,65 TYPE 1 ACTION oDlgSenha:End() ENABLE OF oDlgSenha

ACTIVATE MSDIALOG oDlgSenha CENTERED

AAdd( aRet, PadR( cUsu, 15 ) )
AAdd( aRet, PadR( cSen, 06 ) )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410SitDoc   ³ Autor ³ Gustavo Henrique  ³ Data ³ 13/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite editar os campos de acordo com o conteudo do campo ³±±
±±³          ³ JBH->JBH_STDOCU.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A410SitDoc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A410SitDoc()

Local lRet := .T.
        
// A solicitacao deve estar com o status 1=Deferido
lRet := (M->JBH_STATUS == "1")
                                         
If lRet
	// E deve estar com uma das situacoes: 2=Retirado ou 3=Arquivado
	lRet := (M->JBH_STDOCU $ "23")
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410ReImpDoc ³ Autor ³ Gustavo Henrique  ³ Data ³ 16/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite reimprimir um documento de uma solicitacao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A410ReImpDoc()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Script da solicitacao                               ³±±
±±³          ³ ExpN1: Opcao da ACmBrowse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A410ReimpDoc( cScript, nOpc )
             
Local lRet

JBI->( dbSetOrder( 1 ) )
JBI->( dbSeek( xFilial( "JBI" ) + M->JBH_NUM + aCols[ n, GDFieldPos("JBI_ORDEM") ] ))
                         
// O departamento jah deve ter deferido o processo do fluxo para poder reimprimir o
// documento.
If JBI->JBI_STATUS == "1"

	JBG->( dbSetOrder( 1 ) )
	JBG->( dbSeek( xFilial( "JBG" ) + JBH->(JBH_TIPO + JBH_VERSAO) + aCols[ n, GDFieldPos("JBI_ORDEM") ] ))

	If ! Empty( JBG->JBG_REGRA )
             
		cScript := MSMM( JBH->JBH_MEMO2 )
		lRet	:= .T.
/*
		If JBH->JBH_STATUS == "3" .and. nOpc == 6
	
			lRet := ACA410Script( @cScript, 3 )
            
			If lRet
			
				// Grava as informacoes alteradas no script.
				RecLock( "JBH", .F. )
				JBH->( MSMM( JBH_MEMO2, TamSX3("JBH_RESPOS")[1],,cScript,1,,,"JBH","JBH_MEMO2"))	// Script
				JBH->( MsUnlock() )      
			
			EndIf
	
		EndIf
*/		
		If lRet	
			Eval( &( "{ || " + JBG->JBG_REGRA + " }" ) )
		EndIf

	Else

		// Não existe regra para gerar o documento associada a este departamento.
		MsgInfo( STR0045 )

	EndIf

Else

	// O processo precisa ser Deferido para permitir a reimpressão do documento.
	MsgInfo( STR0046 )

EndIf
	
Return( .T. )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410ImpProt  ³ Autor ³ Marcos Cesar      ³ Data ³ 06/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a re-impressao do protocolo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A410ImpProt()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A410ImpProt()

Local aAreaAnt := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona a tabela de Configuracao do Requerimento.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   
JBF->( dbSetOrder(1) ) // JBF_FILIAL + JBF_COD + JBF_VERSAO
JBF->( dbSeek( xFilial("JBF") + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o documento associado ao requerimento.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   
If JBF->( !Empty(JBF_DOCUM) .And. !Empty(JBF_REGDOC) )
	Eval( &( "{ || " + JBF->JBF_REGDOC + " }" ) )
Else
	MsgAlert(STR0052)  // "Não existe protocolo para esse requerimento."
EndIf

RestArea(aAreaAnt)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A410GeraBl   ³ Autor ³ Gustavo Henrique  ³ Data ³ 07/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Clausula When do campo JBH_GERBOL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A410GeraBl()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A410GeraBl()
              
Return( ( JBF->JBF_VALOR # 0 .or. ! Empty( JBF->JBF_REGVAL ) ) .and. M->JBH_STATUS # "1" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC410ScrIn   ³ Autor ³ Rafael Rodrigues  ³ Data ³ 23/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera o inicializador padrao dos campos do script           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Solicitacao de Requerimentos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC410ScrIn( nInicial, nFinal )

JC3->( dbSetOrder(1) )
JC3->( dbSeek( xFilial("JC3")+M->JBH_TIPO+M->JBH_VERSAO+StrZero(nInicial,TamSX3("JC3_SEQ")[1]) ) )

while JC3->( !eof() ) .and. JC3->( JC3_FILIAL+JC3_COD+JC3_VERSAO+JC3_SEQ ) <= xFilial("JC3")+M->JBH_TIPO+M->JBH_VERSAO+StrZero(nFinal,TamSX3("JC3_SEQ")[1])
	if !Empty(JC3->JC3_RELAC)
		&("M->JBH_SCP"+JC3->JC3_SEQ) := Eval( &("{|| "+Alltrim(JC3->JC3_RELAC)+" }") )
	endif
	JC3->( dbSkip() )
end

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A410BrancoºAutor  ³Rafael Rodrigues    º Data ³ 12/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Analisa se existem codigos de departamento em branco no     º±±
±±º          ³fluxo do requerimento, exibindo ou nao mensagem de aviso    º±±
±±º          ³de acordo com o parametro recebido.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA410: Validacao do solicitante e TudoOk da tela          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A410Branco( lAlert )
Local lRet := aScan( aCols, {|x| Empty( x[GDFieldPos("JBI_CODDEP")] ) } ) == 0
Default lAlert := .T.

if !lRet .and. lAlert
	Aviso( STR0031, STR0048+CR+CR+STR0049+STR0050, {"Ok"}, 2 )	//"Atenção"###"Existem códigos de departamento em branco nesta solicitação."###"Verifique na Configuração deste tipo de Requerimento, se as expressões referentes "###"ao retorno do código de departamento são válidas."
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA410SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA410SXB
Private lWebInc   := .F.
ACA410Inc("JBH", JBH->(Recno()), 2)
Return(NIL)   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX º Autor ³ Denis Dias   º Data ³  10/05/05         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta consulta SXB - J1E/J1D- Avaliacao Substitutiva      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Requerimento de Avaliacao Substitutiva.                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local aArea   := GetArea()
Local aCampos := {}   
Local aCampJ25 := {}
Local aCampJ26 := {}  
Local aCampJ08 := {}
Local i       := 0
Local cContem := ""  
Local cContJ25 := ""
Local cContJ26 := ""
Local cContJ08 := "" 
Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpEng := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige a pergunta ACAA410_07³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aHelpEsp,"O Requerimento não foi deferido.")
Aadd(aHelpEsp,".")
Aadd(aHelpPor,"O Requerimento não foi deferido.")
Aadd(aHelpPor,".")
Aadd(aHelpEng,"O Requerimento não foi deferido.")
Aadd(aHelpEng,".")
PutHelp("PACAA410_07",aHelpPor,aHelpEng,aHelpEsp,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta consulta SXB J1E³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// aCampos{ XB_TIPO, XB_SEQ, XB_COLUNA, XB_CONTEM }
AADD( aCampos, {"1","01","DB","JC7"} )
AADD( aCampos, {"2","01","01","   "} )
AADD( aCampos, {"4","01","01","JC7->JC7_DISCIP"} )
AADD( aCampos, {"4","01","02",'Posicione("JAE",1,xFilial("JAE")+JC7->JC7_DISCIP,"JAE_DESC")'} )
AADD( aCampos, {"4","01","03",'Tabela("F3",JC7->JC7_SITDIS,.F.)'} )
AADD( aCampos, {"5","01","  ","JC7->JC7_DISCIP"} )
AADD( aCampos, {"5","02","  ",'Posicione("JAE",1,xFilial("JAE")+JC7->JC7_DISCIP,"JAE_DESC")'} )
AADD( aCampos, {"7","01","  ",'xFilial("JC7")+PadR(M->JBH_CODIDE,TamSX3("JA2_NUMRA")[1])+M->(JBH_SCP01+JBH_SCP03+JBH_SCP04)'} )
AADD( aCampos, {"7","02","  ",'xFilial("JC7")+PadR(M->JBH_CODIDE,TamSX3("JA2_NUMRA")[1])+M->(JBH_SCP01+JBH_SCP03+JBH_SCP04)'} )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta Consultas J25, J26 e J08 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// J25
// aCampos{ XB_TIPO, XB_SEQ, XB_COLUNA, XB_CONTEM }
AADD( aCampJ25, {"1","01","DB","JA3"} )
AADD( aCampJ25, {"2","01","01","   "} )
AADD( aCampJ25, {"4","01","01","JA3_CODLOC"} )
AADD( aCampJ25, {"4","02","01","JA3_DESLOC"} )
AADD( aCampJ25, {"5","01","  ","JA3->JA3_CODLOC"} )
AADD( aCampJ25, {"5","02","  ","JA3->JA3_DESLOC"} )
AADD( aCampJ25, {"6","  ","  ","U_SEC0018A()"} ) 

// J26
// aCampos{ XB_TIPO, XB_SEQ, XB_COLUNA, XB_CONTEM }
AADD( aCampJ26, {"1","01","DB","JAH" } )
AADD( aCampJ26, {"2","01","01","   "} )
AADD( aCampJ26, {"4","01","01","JAH->JAH_CODIGO" } )
AADD( aCampJ26, {"4","01","02","JAH->JAH_DESC" } )
AADD( aCampJ26, {"4","01","03","M->JBH_SCP03" } )
AADD( aCampJ26, {"4","01","04","M->JBH_SCP04" } )
AADD( aCampJ26, {"4","01","05",'Posicione("JBK",1,xFilial("JBK")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JBK_TURMA")'} )
AADD( aCampJ26, {"4","01","06",'Tabela("F5",JAH->JAH_TURNO,.F.)'} )
AADD( aCampJ26, {"5","01","  ","JAH->JAH_CODIGO"} )
AADD( aCampJ26, {"5","02","  ","JAH->JAH_DESC"} )
AADD( aCampJ26, {"5","03","  ","M->JBH_SCP03"} )
AADD( aCampJ26, {"5","04","  ","M->JBH_SCP04"} )
AADD( aCampJ26, {"5","05","  ",'Posicione("JDK",1,xFilial("JDK")+M->JBH_SCP04,"JDK_DESC")'} )
AADD( aCampJ26, {"6","  ","  ",'Posicione("JBK",1,xFilial("JBK")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JBK_ATIVO") == "1" .And. JAH->JAH_UNIDAD == M->JBH_SCP11 .And. JAH->JAH_CURSO == M->JBH_SCP10'} )
                                  
//J08
//aCampos{ XB_TIPO, XB_SEQ, XB_COLUNA, XB_CONTEM }
AADD( aCampJ08, {"1","01","RE","SX5"} )
AADD( aCampJ08, {"2","01","01","ACA410Solic(1,.T.)"} )
AADD( aCampJ08, {"5","01","  ","JA2->JA2_NUMRA"} )
AADD( aCampJ08, {"6","  ","  ","#AcSXBFil('JBH','J08')"} ) 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o SXB da consulta que estava provocando inconformidades na tela de requerimentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXB->( DbSetOrder(1) )
// J25
for i := 1 to len( aCampJ25 )
	SXB->( ! dbSeek( "J25   " + aCampJ25[i,1] + aCampJ25[i,2] + aCampJ25[i,3], .F. ) )
	While ! SXB->(Eof()) .And. ( SXB->XB_ALIAS+SXB->XB_TIPO+SXB->XB_SEQ+Substr(SXB->XB_COLUNA,1,2) == "J25   "+aCampJ25[i,1]+aCampJ25[i,2]+aCampJ25[i,3] )
		cContJ25 := iif(SXB->XB_CONTEM=="","   ", SXB->XB_CONTEM)
		if cContJ25 # aCampJ25[i][4]
			SXB->( RecLock("SXB", .F.) )  // Atualiza Dados inconsistentes na SXB - J25
			SXB->XB_CONTEM  := aCampJ25[i][4]
			SXB->( MsUnlock() )
		endif
		SXB->( DbSkip() )
	end
next i

//J26
for i := 1 to len( aCampJ26 )
	SXB->( ! dbSeek( "J26   " + aCampJ26[i,1] + aCampJ26[i,2] + aCampJ26[i,3], .F. ) )
	While ! SXB->(Eof()) .And. ( SXB->XB_ALIAS+SXB->XB_TIPO+SXB->XB_SEQ+Substr(SXB->XB_COLUNA,1,2) == "J26   "+aCampJ26[i,1]+aCampJ26[i,2]+aCampJ26[i,3] )
		cContJ26 := iif(SXB->XB_CONTEM=="","   ", SXB->XB_CONTEM)
		if cContJ26 # aCampJ26[i][4]
			SXB->( RecLock("SXB", .F.) )  // Atualiza Dados inconsistentes na SXB - J26
			SXB->XB_CONTEM  := aCampJ26[i][4]
			SXB->( MsUnlock() )
		endif
		SXB->( DbSkip() )
	end
next i

for i := 1 to len( aCampos )
	SXB->( ! dbSeek( "J1E   " + aCampos[i,1] + aCampos[i,2] + aCampos[i,3], .F. ) )
	While ! SXB->(Eof()) .And. ( SXB->XB_ALIAS+SXB->XB_TIPO+SXB->XB_SEQ+Substr(SXB->XB_COLUNA,1,2) == "J1E   "+aCampos[i,1]+aCampos[i,2]+aCampos[i,3] )
		cContem := iif(SXB->XB_CONTEM=="","   ", SXB->XB_CONTEM)
		if cContem # aCampos[i][4]
			SXB->( RecLock("SXB", .F.) )  // Atualiza Dados inconsistentes na SXB - J1E
			SXB->XB_CONTEM  := aCampos[i][4]
			SXB->( MsUnlock() )
		endif
		SXB->( DbSkip() )
	end
next i

If SXB->( DbSeek( "J1D   701" ) ) .And. SXB->XB_CONTEM # 'xFilial("JBQ") + iif( M->JBH_SCP11 $ "001/002/006", JC7->( JC7_OUTCUR + JC7_OUTPER ), JC7->( JC7_CODCUR + JC7_PERLET ) )'
	SXB->( RecLock("SXB", .F.) )
	SXB->XB_CONTEM  := 'xFilial("JBQ") + iif( M->JBH_SCP11 $ "001/002/006", JC7->( JC7_OUTCUR + JC7_OUTPER ), JC7->( JC7_CODCUR + JC7_PERLET ) )'
	SXB->( MsUnlock() )
Endif

If SXB->( DbSeek( "J1D   702" ) ) .And. SXB->XB_CONTEM # 'xFilial("JBQ") + iif( M->JBH_SCP11 $ "001/002/006", JC7->( JC7_OUTCUR + JC7_OUTPER ), JC7->( JC7_CODCUR + JC7_PERLET ) )'
	SXB->( RecLock("SXB", .F.) )
	SXB->XB_CONTEM  := 'xFilial("JBQ") + iif( M->JBH_SCP11 $ "001/002/006", JC7->( JC7_OUTCUR + JC7_OUTPER ), JC7->( JC7_CODCUR + JC7_PERLET ) )'
	SXB->( MsUnlock() )
Endif

If Len( aArea ) > 0
	RestArea ( aArea )
EndIf

SX3->( dbSetOrder(2) )

if SX3->( dbSeek( "JBH_EMAIL" ) ) .and. Alltrim( SX3->X3_INIBRW ) <> 'ACA410Solic(4,.F.)'
     RecLock("SX3",.F.)		
	 SX3->X3_INIBRW  := 'ACA410Solic(4,.F.)'
	 SX3->X3_RELACAO := 'If(Inclui,"",ACA410Solic(4,.F.))'
     SX3->( msUnlock() )
endif
 
//J08
for i := 1 to len( aCampJ08 )
	SXB->( ! dbSeek( "J08   " + aCampJ08[i,1] + aCampJ08[i,2] + aCampJ08[i,3], .F. ) )
	While !SXB->(Eof()) .And. ( SXB->XB_ALIAS+SXB->XB_TIPO+SXB->XB_SEQ+Substr(SXB->XB_COLUNA,1,2) == "J08   "+aCampJ08[i,1]+aCampJ08[i,2]+aCampJ08[i,3] )
		cContJ08 := iif(SXB->XB_CONTEM=="","   ", SXB->XB_CONTEM)
		if cContJ08 # aCampJ08[i][4]
			SXB->( RecLock("SXB", .F.) )  // Atualiza Dados inconsistentes na SXB - J08
			SXB->XB_CONTEM  := aCampJ08[i][4]
			SXB->( MsUnlock() )
		endif
		SXB->( DbSkip() )
	end
next i

if SX3->( dbSeek( "JBH_CODIDE" ) ) .and. Alltrim( SX3->X3_VALID ) <> 'ACA410Solic(2,.T.) .and. ACA410Grupo()'
     RecLock("SX3",.F.)		
	 SX3->X3_VALID  := 'ACA410Solic(2,.T.) .and. ACA410Grupo()'
     SX3->( msUnlock() )
endif 


SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19   510") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "10"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD")'  
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD")'
	SXB->( msUnlock() )
endif  

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19   511") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "11"
	SXB->XB_CONTEM	:= 'Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD"),"JA3_DESLOC")'
	SXB->XB_WCONTEM	:= 'Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD"),"JA3_DESLOC")'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19   512") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "12"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO")'
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO")'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19   513") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "13"
	SXB->XB_CONTEM	:= 'Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_DESC")'
	SXB->XB_WCONTEM	:= 'Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_DESC")'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19   514") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "14"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_VERSAO")' 
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_VERSAO")'
	SXB->( msUnlock() )
endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SXB para transferencia de unidade.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002101") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "DB"
	SXB->XB_DESCRI	:= "Cursos X Aluno"
	SXB->XB_CONTEM	:= 'JBE'  
	SXB->XB_WCONTEM	:= 'JBE'
	SXB->( msUnlock() )
endif  

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002201") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso"
	SXB->( msUnlock() )
endif  

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J1900240101") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso"
	SXB->XB_CONTEM	:= 'JBE->JBE_CODCUR'  
	SXB->XB_WCONTEM	:= 'JBE->JBE_CODCUR'
	SXB->( msUnlock() )
endif  

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J1900240102") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'  
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
	SXB->( msUnlock() )
endif    

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J1900240103") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "03"
	SXB->XB_DESCRI	:= "Periodo Letivo"
	SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DPERLE")'  
	SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DPERLE")'
	SXB->( msUnlock() )
endif     

if SXB->( !dbSeek("J1900240104") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"    
	SXB->XB_COLUNA	:= "04"
	SXB->XB_DESCRI	:= "Habilitacao"
	SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'  
	SXB->XB_WCONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
	SXB->( msUnlock() )
endif 

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002501") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_CONTEM	:= 'JBE->JBE_CODCUR'
	SXB->XB_WCONTEM	:= 'JBE->JBE_CODCUR'
	SXB->( msUnlock() )
endif     

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002502") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
	SXB->( msUnlock() )
endif 

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002503") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "03"
	SXB->XB_CONTEM	:= 'JBE->JBE_PERLET'
	SXB->XB_WCONTEM	:= 'JBE->JBE_PERLET'
	SXB->( msUnlock() )
endif  

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002504") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "04"
	SXB->XB_CONTEM	:= 'JBE->JBE_HABILI'
	SXB->XB_WCONTEM	:= 'JBE->JBE_HABILI'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002505") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "05"
	SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
	SXB->XB_WCONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002506") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "06"
	SXB->XB_CONTEM	:= 'JBE->JBE_TURMA'
	SXB->XB_WCONTEM	:= 'JBE->JBE_TURMA'
	SXB->( msUnlock() )
endif

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002507") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "07"
	SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_ANOLET")'
	SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_ANOLET")'
	SXB->( msUnlock() )
endif 

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002508") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "08"
	SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_PERIOD")'
	SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_PERIOD")'
	SXB->( msUnlock() )
endif 

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("J19002509") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "09"
	SXB->XB_CONTEM	:= 'IIF(JBE->(FIELDPOS("JBE_SUBTUR"))>0,JBE->JBE_SUBTUR,"")'
	SXB->XB_WCONTEM	:= 'IIF(JBE->(FIELDPOS("JBE_SUBTUR"))>0,JBE->JBE_SUBTUR,"")'
	SXB->( msUnlock() )
endif

if SXB->( !dbSeek("J19002510") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "10"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO")'
	SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO")'
	SXB->( msUnlock() )
endif   

if SXB->( !dbSeek("J19002701") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "7"
	SXB->XB_SEQ		:= "01"
	SXB->XB_CONTEM	:= 'U_ACAFilRA(M->JBH_CODIDE)'
	SXB->XB_WCONTEM	:= 'U_ACAFilRA(aDados[1])'
	SXB->( msUnlock() )
endif    

if SXB->( !dbSeek("J19002702") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("J19002",6)
	SXB->XB_TIPO	:= "7"
	SXB->XB_SEQ		:= "02"
	SXB->XB_CONTEM	:= 'U_ACAFilRA(M->JBH_CODIDE)'
	SXB->XB_WCONTEM	:= 'U_ACAFilRA(aDados[1])'
	SXB->( msUnlock() )
endif


//cria nova consulta especifica para trazer a Unidade para o requerimento de Externo
SXB->( dbSetOrder(1) )
if SXB->( ! dbSeek("J38001") )
	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J38001"
	SXB->XB_TIPO   := "1"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "RE"
	SXB->XB_DESCRI := "Unidade X Cursos"
	SXB->XB_DESCSPA:= "Unidade X Cursos"
	SXB->XB_DESCENG:= "Unidade X Cursos"
	SXB->XB_CONTEM := "JAH"
	SXB->( MsUnlock() )	 

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J38001"
	SXB->XB_TIPO   := "2"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_CONTEM := "AC410J38(M->JBH_SCP01,M->JBH_SCP03)"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J38001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "01"
	SXB->XB_CONTEM := "JA3->JA3_CODLOC"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J38001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "02"
	SXB->XB_CONTEM := 'JA3->JA3_DESLOC'
	SXB->( MsUnlock() )

EndIf
     
//cria nova consulta especifica para trazer a turno para o requerimento de Externo
SXB->( dbSetOrder(1) )
if SXB->( ! dbSeek("J39001") )
	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J39001"
	SXB->XB_TIPO   := "1"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "RE"
	SXB->XB_DESCRI := "Turno X Cursos"
	SXB->XB_DESCSPA:= "Turno X Cursos"
	SXB->XB_DESCENG:= "Turno X Cursos"
	SXB->XB_CONTEM := "JAH"
	SXB->( MsUnlock() )	 

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J39001"
	SXB->XB_TIPO   := "2"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_CONTEM := "AC410J39(M->JBH_SCP01,M->JBH_SCP03,M->JBH_SCP07)"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J39001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "01"
	SXB->XB_CONTEM := "SX5->X5_CHAVE"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J39001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "02"
	SXB->XB_CONTEM := "SX5->X5_DESCRI"
	SXB->( MsUnlock() )

EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³Icaro Queiroz       º Data ³ 05/Set/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que fara uma copia do campo XB_CONTEM para o campo  º±±
±±º			 | XB_WCONTEM.                                                º±±
±±º			 |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB( cPar )
Local aArea 	:=  GetArea()	// Salva a area corrente
Local cFiltro1	:= 'xFilial("JBE")+Subs(aDados[1],1,TamSX3("JBE_NUMRA")[1])' // Filtro 1 - para web
Local cFiltro2	:= 'xFilial("JC7") + aDados[1] + aDados[2] + aDados[4] + aDados[8] + aDados[3]' // Filtro 2 - para web
Local cFiltro3	:= 'xFilial("JBQ") + Iif( cDiscip $ "001/002/006", JC7->( JC7_OUTCUR + JC7_OUTPER ), aDados[2] + aDados[4] )' // Filtro 3 - para web
Local cVrXB	:= "" // Essa variavel recebera o conteudo do XB_CONTEM
      
If AllTrim(cPar) == "J1B"
	dbSelectArea( "SXB" )
	SXB->( dbSetOrder( 1 ) )
	SXB->( MsSeek( "J1B" ) )
	While SXB->( ! Eof() .And. Left( XB_ALIAS, 3 ) == "J1B" )
		cVrXB := IIf( SXB->XB_TIPO == "7", cFiltro1, SXB->XB_CONTEM )
		If SXB->XB_WCONTEM <> cVrXB
			RecLock( "SXB", .F. )
			SXB->XB_WCONTEM := cVrXB
			SXB->( msUnlock() )
		Endif
		SXB->( dbSkip() )
	Enddo
EndIf 


If AllTrim(cPar) == "J1E"
	dbSelectArea( "SXB" )
	SXB->( dbSetOrder( 1 ) )
	SXB->( MsSeek( "J1E" ) )                                        
	While SXB->( ! Eof() .And. Left( XB_ALIAS, 3 ) == "J1E" )
		cVrXB := IIf( SXB->XB_TIPO == "7", cFiltro2, SXB->XB_CONTEM )
		If SXB->XB_WCONTEM <> cVrXB
			RecLock( "SXB", .F. )
			SXB->XB_WCONTEM := cVrXB
			SXB->( msUnlock() )
		Endif
		SXB->( dbSkip() )
	Enddo
EndIf 


If AllTrim(cPar) == "J1D"
	dbSelectArea( "SXB" )
	SXB->( dbSetOrder( 1 ) )
	SXB->( MsSeek( "J1D" ) )
	While SXB->( ! Eof() .And. Left( XB_ALIAS, 3 ) == "J1D" )
		cVrXB := IIf( SXB->XB_TIPO == "7", cFiltro3, SXB->XB_CONTEM )
		If SXB->XB_WCONTEM <> cVrXB
			RecLock( "SXB", .F. )
			SXB->XB_WCONTEM := cVrXB
			SXB->( msUnlock() )
		Endif
		SXB->( dbSkip() )
	Enddo
EndIf

RestArea( aArea )

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A410WStatu³ Autor ³Fabiana Leal Pereira   ³ Data ³ 09/08/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ When do campo JBI_STATUS, JBI_OBSERV para somente permitir  ³±±
±±³          | alterar o requerimento de destino quando for transferencia  ³±±
±±³          | de filial - Para o requerimento da origem será replicado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. - O usuario pode alterar a observacao e/ou o status.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410WStatu()

Local lRet := .T.
	
// Verifica se o usuario esta posicionado no seu departamento
If JBH->(FieldPos("JBH_NUMDES")) > 0 .AND. !Empty(JBH->JBH_NUMDES)	
	lRet := .F.
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A410WScrip³ Autor ³ Alberto Deviciente    ³ Data ³23/Mai/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Acerta o conteudo dos campo do SCRIPT.                      ³±±
±±³          | Isso eh necessario quando o Requerimento possui algum campo ³±±
±±³          | no Script que nao eh apresentado na WEB e precisa ser       ³±±
±±³          | alimentado de acordo com as opcoes selecionadas nos combos, ³±±
±±³          | somente apos a confirmacao da tela.                         ³±±
±±³          | Atualiza as variaveis "aString, cScript e aWebRet" com o    ³±±
±±³          | conteudo dos campos M->JBH_SCPxx que foram atualizados      ³±±
±±³          | anteriormente a chamada desta funcao atraves de uma funcao  ³±±
±±³          | chamada pela regra do requerimento (JBF_REGWEB).            ³±±
±±³          | Como exemplo, pode se basear na funcao SEC0008G             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional - Requerimento Web                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A410WScrip(aString, cScript, aWebRet)
Local cVar 	:= ""
Local nInd 	:= 0
Local H 	:= 0
Local cSeq 	:= ""
Local cPerg := ""
Local nPos 	:= 0

//Atualiza a os Arrays "aString" e "aWebRet"
For nInd:=1 to Len(aString)
	cSeq := STRZERO(nInd,2,0)
	cVar := "JBH_SCP"+cSeq
	aString[nInd] := M->&cVar
	
	cPerg := "PERG"+cSeq
	nPos := Ascan( aWebRet, {|x| Alltrim(x[1]) == cPerg})
	aWebRet[nPos][3] := M->&cVar
Next nInd

//Atualiza a variavel "cScript"
cScript := ""
For H := 1 To Len(aWebRet)
    If aWebRet[H][2]== 2
       cScript += Alltrim(aWebRet[H][3])+"|"
    EndIf   
Next H           

Return                                                                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA410GrupoºAutor  ³Karen Honda         º Data ³  07/03/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo JBH_CODIDE para verificar se aluno esta º±±
±±º          ³ no curso de mesmo tipo de grupo na config. do requerimento º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACA410Grupo(cCodCur, cTipo, cVersao, cRa, cTipSol )
Local lRet   := .F.    
Local cGrupo := ""

Default cTipo 	:= M->JBH_TIPO 
Default cVersao := M->JBH_VERSAO
Default cRa 	:= M->JBH_CODIDE
Default cCodCur := "" 
Default cTipSol := M->JBH_TIPSOL 
                                
If JBF->(FieldPos("JBF_GRUPO")) > 0 

	JBF->(DBSetOrder(1)) //JBF_FILIAL, JBF_COD, JBF_VERSAO, R_E_C_N_O_, D_E_L_E_T_
	If JBF->(DBSeek(xFilial("JBF") + cTipo +  cVersao))
		cGrupo := JBF->JBF_GRUPO
	EndIf

EndIf

If !Empty(cGrupo)  
	// Se JBF_GRUPO preenchido, verifica se eh aluno e se seu curso pertence ao mesmo grupo
	If cTipSol = "2"           
		JAH->(DBSetorder(1)) // JAH_FILIAL, JAH_CODIGO, R_E_C_N_O_, D_E_L_E_T_

		JBE->(DBSetOrder(1)) 	//JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
		JBE->(DBSeek( xFilial("JBE") + padr(cRa, TamSX3("JBE_NUMRA")[1]) + Iif(!Empty(cCodCur),cCodCur,"")  ))
		While JBE->(JBE_FILIAL + JBE_NUMRA + Iif(!Empty(cCodCur),JBE_CODCUR,"")) == xFilial("JBE") + padr(cRa, TamSX3("JBE_NUMRA")[1] ) + Iif(!Empty(cCodCur),cCodCur,"")
			If JAH->(DBseek(xFilial("JAH") + JBE->JBE_CODCUR )) .and. JAH->JAH_GRUPO == cGrupo
				lRet := .T.
			    Exit           
			EndIf
			
		    JBE->( DBSkip() )
		EndDo                                                                                      
	
	Else
		lRet := .F.    
    EndIf            
Else 
	// Se JBF_GRUPO vazio, o requerimento vale para todos 
	lRet := .T.
EndIf	
                     
If !lRet
	Aviso(STR0031, STR0069, {"Ok"}) //"Este requerimento não pertence ao mesmo Grupo de curso do aluno."                                                                                                                                                                                                                                                                                                                                                                                                                                                  
EndIf
Return lRet

                                                                          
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³     1 - Pesquisa e Posiciona em um Banco de Dados                     ³
//³     2 - Simplesmente Mostra os Campos                                 ³
//³     3 - Inclui registros no Bancos de Dados                           ³
//³     4 - Altera o registro corrente                                    ³
//³     5 - Remove o registro corrente do Banco de Dados                  ³
//³     6 - Manutencao de Solicitacoes de Requerimentos                   ³
//³     7 - Conhecimento                                                  ³
//³     8 - Emite o Boleto, se necessario                                 ³
//³     9 - Legenda do MBrowse				                             ³
//³    10 - Executa filtro na ACmBrowse de acordo com o status selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local  aRotina   := {;
						{ OemtoAnsi(STR0001), "AXPESQUI"  ,  0, 1 },;		// Pesquisar
						{ OemtoAnsi(STR0002), "ACA410Inc" ,  0, 2 },;		// Visualizar
						{ OemtoAnsi(STR0003), "ACA410Inc" ,  0, 3, 81 },;	// Incluir
						{ OemtoAnsi(STR0004), "ACA410Inc" ,  0, 4, 82 },;	// Alterar
						{ OemtoAnsi(STR0005), "ACA410Inc" ,  0, 5, 3 },;	// Excluir
						{ OemtoAnsi(STR0006), "ACA410Inc" ,  0, 6 },;		// Manutencao
						{ OemToAnsi(STR0025), "MsDocument",  0, 7 },;		// Conhecimento
						{ OemToAnsi(STR0027), "ACA410Bol" ,  0, 8 },;		// Boleto
						{ OemToAnsi(STR0020), "ACA410Leg" ,  0, 9 },;		// Legenda
						{ OemToAnsi(STR0037), "ACA410Fil" ,  0,10 } }		// Filtro

Return aRotina
                             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC410J38  ºAutor  ³Karen Honda         º Data ³  22/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta especifica utilizado no req. Transferencia Externo º±±
±±º          ³para filtrar a unidade disponivel para o curso padrao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Substitui a Consulta SXB J38                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC410J38(cCurso, cVersao)
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRBJAH   := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.


//Estrutura do Arquivo
AADD(aStru,{ "UNIDAD",	"C", TamSx3("JAH_UNIDAD")[1], 0})
AADD(aStru,{ "DESCRI",	"C", TamSx3("JA3_DESLOC")[1], 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("JAH_UNIDAD") )
aAdd( aCpos, { "UNIDAD"	,, Trim(SX3->(X3Titulo())), PesqPict("JAH","JAH_UNIDAD") } )

SX3->( dbSeek("JA3_DESLOC") )
aAdd( aCpos, { "DESCRI"	,, Trim(SX3->(X3Titulo())), PesqPict("JA3","JA3_DESLOC") } )


cTRBJAH := CriaTrab( aStru, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a area estiver aberta, fecha   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRBJ38") > 0
	TRBJ38->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRBJAH, "TRBJ38", .F., .F. )
                  
cQuery := " SELECT DISTINCT "
cQuery += " JAH.JAH_UNIDAD, "
cQuery += " JA3.JA3_DESLOC "
cQuery += " FROM " + RetSqlName("JAH") + " JAH, " +  RetSqlName("JA3") + " JA3 "
cQuery += " WHERE "
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += " AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += " AND JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery += " AND JAH.JAH_CURSO =  '" + cCurso + "' "
cQuery += " AND JAH.JAH_VERSAO = '"+ cVersao + "' AND JAH.JAH_STATUS = '1' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JAH.JAH_UNIDAD "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )


//Adiciona registros na TRBJ38
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRBJ38", .T. )
	TRBJ38->UNIDAD 	:= Space(TamSX3("JAH_UNIDAD")[1])
	TRBJ38->DESCRI 	:= Space(TamSX3("JA3_DESLOC")[1])
  	TRBJ38->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRBJ38", .T. )
		TRBJ38->UNIDAD 	:= (cAlias)->JAH_UNIDAD
		TRBJ38->DESCRI 	:= (cAlias)->JA3_DESLOC
	  	TRBJ38->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRBJ38->( dbGoTop() )

JA3->( DBSetOrder(1) )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0071 // "Unidade x Curso"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0072  Size 120,21 PIXEL OF oDlgSXB //"Selecione a unidade:"

oGridSel := MsSelect():New( "TRBJ38", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T.,JA3->(DBSeek(xFilial("JA3") + TRBJ38->UNIDAD ) ) , oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := "Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T.,JA3->(DBSeek(xFilial("JA3") + TRBJ38->UNIDAD ) ),oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes

if nRecno > 0
	TRBJ38->( dbGoTo(nRecno) )
else
	TRBJ38->( dbGoTop() )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0075 //"Cancelar"
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJ38->( dbCloseArea() )
FErase( cTRBJAH + GetDBExtension() )

RestArea( aArea )

Return lRet      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC410J39  ºAutor  ³Karen Honda         º Data ³  22/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta especifica utilizado no req. Transferencia Externo º±±
±±º          ³para filtrar o turno   disponivel para o curso padrao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Substitui a Consulta SXB J39                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC410J39(cCurso, cVersao, cUnidade)
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRBJAH   := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.


//Estrutura do Arquivo
AADD(aStru,{ "TURNO",	"C", TamSx3("JAH_TURNO")[1], 0})
AADD(aStru,{ "DESCRI",	"C", TamSx3("JAH_DTURNO")[1], 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("JAH_TURNO") )
aAdd( aCpos, { "TURNO"	,, Trim(SX3->(X3Titulo())), PesqPict("JAH","JAH_TURNO") } )

SX3->( dbSeek("JAH_DTURNO") )
aAdd( aCpos, { "DESCRI"	,, Trim(SX3->(X3Titulo())), PesqPict("JAH","JAH_DTURNO") } )


cTRBJAH := CriaTrab( aStru, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a area estiver aberta, fecha   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRBJ39") > 0
	TRBJ39->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRBJAH, "TRBJ39", .F., .F. )
                  
cQuery := " SELECT DISTINCT "
cQuery += " JAH.JAH_TURNO, "
cQuery += " SX5.X5_DESCRI "
cQuery += " FROM " + RetSqlName("JAH") + " JAH, " +  RetSqlName("SX5") + " SX5 "
cQuery += " WHERE "
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += " AND SX5.X5_FILIAL = '" + xFilial("SX5") + "' "
cQuery += " AND JAH.JAH_TURNO = SX5.X5_CHAVE "  
cQuery += " AND SX5.X5_TABELA = 'F5' "
cQuery += " AND JAH.JAH_CURSO =  '" + cCurso + "' "
cQuery += " AND JAH.JAH_VERSAO = '" + cVersao + "' AND JAH.JAH_STATUS = '1' "
cQuery += " AND JAH.JAH_UNIDAD = '" +  cUnidade + "' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JAH.JAH_TURNO "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )


//Adiciona registros na TRBJ39
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRBJ39", .T. )
	TRBJ39->TURNO 	:= Space(TamSX3("JAH_TURNO")[1])
	TRBJ39->DESCRI 	:= Space(TamSX3("JAH_DTURNO")[1])
  	TRBJ39->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRBJ39", .T. )
		TRBJ39->TURNO 	:= (cAlias)->JAH_TURNO
		TRBJ39->DESCRI 	:= (cAlias)->X5_DESCRI
	  	TRBJ39->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRBJ39->( dbGoTop() )

SX5->( DBSetOrder(1) )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0073 // "Turno x Curso" 
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0074  Size 120,21 PIXEL OF oDlgSXB //"Selecione o turno:"

oGridSel := MsSelect():New( "TRBJ39", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T.,SX5->(DBSeek(xFilial("SX5") +'F5' + TRBJ39->TURNO ) ) , oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := "Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T.,SX5->(DBSeek(xFilial("SX5") +'F5' + TRBJ39->TURNO ) ),oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes

if nRecno > 0
	TRBJ39->( dbGoTo(nRecno) )
else
	TRBJ39->( dbGoTop() )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0075 // Cancelar
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJ39->( dbCloseArea() )
FErase( cTRBJAH + GetDBExtension() )

RestArea( aArea )

Return lRet
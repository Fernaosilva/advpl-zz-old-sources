#INCLUDE "protheus.ch"
#INCLUDE "GPEA710.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GPEA710  º Autor ³ Equipe RH (Adilson)    º Data ³ 10/05/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro do Controle de Restricao de Acesso a Rotinas.         º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                       º±±
±±ºÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 º±±
±±ºÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºAnalista  ³ Data   ³ BOPS/FNC ³Motivo da Alteracao                         º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºAdemar Jr.³10/12/07³126331    ³Inclusao do fonte no Source-Safe e compati- º±±
±±º          ³        ³          ³bilizacao com o padrao                      º±±
±±ºMarcelo   ³22/04/08³142876    ³Ajuste na funcao fVldAccess para permitir o º±±
±±º          ³        ³          ³calculo da rescisao apos o pagamento do     º±±
±±º          ³        ³          ³adiantamento.                               º±±
±±ºRenata E. ³20/06/08³147636    ³Inclusao do Bloqueio Adiant, na tela de     º±±
±±º          ³        ³          ³Replicar.                                   º±±
±±ºJonatas   ³20/06/08³148237    ³Ajuste em fVldAccess p/ testar GdFieldPos   º±±
±±º          ³        ³          ³apenas na rescisao.                         º±±
±±ºTatiane M.³21/07/09³18218/2009³ Ajustes no fontes para não deixar fixo o   º±±
±±º          ³        ³          ³ tamanho do campo filial.                   º±±
±±ºJonatas   ³18/09/09³22968/2009³Ajuste em fVldAccess do adiantamento na     º±±
±±º          ³        ³          ³rescisao.                                   º±±
±±ºMarcelo   ³31/03/10³06297/2010³Ajuste em fVldAccess para avaliar as verbas º±±
±±º          ³        ³          ³bloqueadas s/ impedir o calculo da rescisao.º±±
±±ºMarcelo   ³27/05/10³10512/2010³Ajuste em fVldAccess para nao considerar os º±±
±±º          ³        ³          ³identificadores nao cadastrados.            º±±
±±ºMauricio M³30/06/10³0000014591³Ajuste em fVldAccess para nao considerar os º±±
±±º          ³        ³2010      ³identificadores nao cadastrados e somente   º±±
±±º          ³        ³          ³realizar consistencias sobre o adiantamento º±±
±±º          ³        ³          ³se existir lancamentos de adiantamento ante-º±±
±±º          ³        ³          ³riormente cadastrados.					  º±±
±±º      	 ³--------³----------³ versao 11.5                                º±± 
±±ºEmerson   ³28/03/11³25466/2010³Ajuste para nova interface 11. Projeto      º±± 
±±ºCampos    ³        ³          |Com a aplicação do parametro MV_ECMFTPP     º±±
±±º          ³        ³          ³que afirma ser a versão 11.5 do Protheus    º±± 
±±³Tiago Mal.³10/06/11³12888/2011³Ajustes de tela para a versao 11.5.         ³±±
±±³Cecilia C.³07/01/13³REQ1483   ³Ajustes para bloqueio de rescisão (para     ³±±
±±º          ³        ³          ³versão 11.8 do Protheus).                   º±±  
±±³Cecilia C.³06/08/13³18890/2013³Correcao no funcionamento da opcao Replicar ³±±
±±º          ³        ³          ³e ajustes para nao permitir informar, no    º±±  
±±º          ³        ³          ³bloqueio de rescisao, data final inferior a º±±  
±±º          ³        ³          ³data inicial.                               º±±
±±³Gustavo M.³20/03/14³	   TILOEE³Ajuste para verificar o release no TudoOk   º±±
±±º          ³        ³          ³ao replicar as informacoes.                 º±±
±±³Christiane³03/10/14³    TQDTHG³Atualização da variável cAlias quando a ro- º±± 
±±³          ³        ³          ³tina for chamada pelo GPEA400.              º±± 
±±³Gabriel A.³21/06/16³    TVJWR4³Ajuste na gravação da permissão na RG3.     º±±
±±³Renan B.  ³07/12/16³INOVBANCO-³Melhoria no Ponto eletrônico de forma que   ³±±
±±³          ³        ³8392      ³seja possível bloquear o lançamento e manu- ³±±
±±³          ³        ³          ³tenção de marcações para o fechamento mensal³±±
±±³Jônatas A.³09/03/17³MRH-8112  ³Ajuste no bloqueio do Ponto pois estava     ³±±
±±³          ³        ³          ³gravando sempre a filial logada no campo    ³±±
±±³          ³        ³          ³RG3_FIL, independente da seleção do usuário.³±±
±±³          ³        ³          ³Incluída validação para tratar corretamente ³±±
±±³          ³        ³          ³os registros de acordo à chave única da RG3 ³±±
±±³          ³        ³          ³(apenas para registros nao deletados), e p/ ³±±
±±³          ³        ³          ³bloquear linhas com filial ou data vazias.  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA710( nOpcAuto )

Local aAreaRCF		:= RCF->( GetArea() ) 
Local aIndex		:= {}
Local cFiltra		:= ""
Local bFiltraBrw	:= { || NIL }

Private cCadastro := STR0006	//"Restrição de Acesso a Rotinas"

PRIVATE aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
          
Private lBloqRes := .F. //habilita o bloqueio de rescisao  
                                                         
If GetRpoRelease() >= "R7" .And. cPaisLoc=="BRA" 
    lBloqRes := .T.               
EndIf

If nOpcAuto == Nil .And. lBloqRes 
    nOpcAuto := 4
    
    //Inicializa o filtro utilizando a funcao FilBrowse
    cFiltra		:= ChkRh( FunName() , "RCF" , "1" )
    bFiltraBrw 	:= { || FilBrowse( "RCF" , @aIndex , @cFiltra ) }
    Eval( bFiltraBrw )

    //Chama a Funcao de Montagem do Browse
    mBrowse( 6 , 1 , 22 , 75 , "RCF" , , , , , , )
	
    //Deleta o filtro utilizando a funcao FilBrowse
    EndFilBrw( "RCF" , aIndex )
	
    //Restaura os Dados de Entrada 
    RestArea( aAreaRCF )
    
EndIf

If nOpcAuto # Nil .And. SX2->( dbSeek( "RG3", .F. ) )
	// Garante o Modo de Acesso das Tabelas RG3 Como "Compartilhadas".
	fModAccess()
	
	If nOpcAuto == 3
		INCLUI := .T.
		ALTERA := .F.
	ElseIf nOpcAuto == 4
		INCLUI := .F.
		ALTERA := .T.
	Else
		INCLUI := .F.
		ALTERA := .F.
	EndIf
	
	dbSelectArea( "RG3" )
	dbSetOrder( 2 )
	nPos := Ascan(aRotina,{|x| x[4]== nOpcAuto})
	If ( nPos <> 0 )
		bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPos,2 ] + "(a,b,c,d,e) }" )
		Eval( bBlock, Alias(), (Alias())->(Recno()),nPos)
	EndIf
Else
	Aviso(STR0007,STR0009,{STR0008})		//"Atenção"###"Rotina Nao Disponível"###"OK"
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710Manu ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao da Rotina do Controle de Resticao de Acessos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710Manu( cAlias , nReg , nOpcx )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias = Alias do arquivo                                   ³±±
±±³          ³nReg   = Numero do registro                                 ³±±
±±³          ³nOpcx  = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710Manu( cAlias , nReg , nOpcx )

Local aArea := GetArea()
Local nX    := 0

// Objetos Visuais
Local aFolders		:= Nil
Local aPages		:= Nil
Local aObjFolder	:= Nil
Local aGdObjects	:= {}
Local nActFolder	:= 0
Local nNewFolder	:= 1
Local nTamPerSem	:= TAMSX3("RCF_ANO")[1] + TAMSX3("RCF_MES")[1] + TAMSX3("RCF_SEMANA")[1]

Local aAdvSize     := {}
Local aInfoAdvSize := {}
Local aObjSize     := {}
Local aObjCoords   := {}
Local aGdCoord	   := {}
Local bSet15
Local bSet24
Local bBloqRes     := {|| fBloqRes() } // Tratamento na inclusao de novos registros no bloqueio de rescisao
Local bBloqPon     := {|| fBloqPon() } // Tratamento na inclusao de novos registros no bloqueio de Ponto
Local oDlg
Local oFont
Local oGroup

// Objetos da Pesquisa
Local aPesqIdx     := {}
Local aPesqOrd     := {}
Local lSeeAll      := .T.
Local cPesqCampo   := Space( 40 )
Local cPesqFiltro  := Space( 07 )
Local lAxPesqui    := .F.
Local bReplicate   := {|| }
Local cPesqOrd

Local nOpca := 0

Private aBotoes := {}
                                                
Private oFolders	:= NIL
Private nAba		:= 0
Private lPonto		:= IsInCallStack( "PONA290")
Private cCadastro 	:= STR0006	//"Restrição de Acesso a Rotinas"

// Variaveis para Montagem das Querys
      
// Alias Utilizado
Private cAliasPai := "RG3"

// arrays usados no GDMONTACOLS para o alias RG3
// Campos Nao Mostrados
Private aNoCpoPai := { "RG3_FILIAL" , "RG3_EMP" , "RG3_SEQ" , "RG3_USER3" , "RG3_NUSER3" , "RG3_USER4" , "RG3_NUSER4" , "RG3_DTINI" , "RG3_DTFIM" , "RG3_TIPO", "RG3_USER5" , "RG3_NUSER5" , "RG3_USER6" , "RG3_NUSER6"}
Private aRNoCpoPai:= { "RG3_FILIAL" , "RG3_EMP" , "RG3_SEQ" , "RG3_SEMANA" , "RG3_DTBLOQ" , "RG3_BLQADT" , "RG3_BLQ131" , "RG3_BLQ132" , "RG3_USER1" , "RG3_NUSER1" , "RG3_USER2" , "RG3_NUSER2" , "RG3_TIPO","RG3_USER5" , "RG3_NUSER5" , "RG3_USER6" , "RG3_NUSER6"}
Private aPNoCpoPai:= { "RG3_FILIAL" , "RG3_EMP" , "RG3_SEQ" , "RG3_USER3" , "RG3_NUSER3" , "RG3_USER4" , "RG3_NUSER4" ,"RG3_PERIOD","RG3_DTBLOQ","RG3_BLQADT" , "RG3_BLQ131" , "RG3_BLQ132","RG3_SEMANA" , "RG3_TIPO"}

// Campos Editaveis
Private aGdAltPai := {}
Private aRGdAltPai:= {}
Private aPGdAltPai:= {}

// Campos Virtuais
Private aVirtPai := {"RG3_DFIL" , "RG3_NUSER1" , "RG3_NUSER2" }
Private aRVirtPai:= {"RG3_DFIL" , "RG3_NUSER3" , "RG3_NUSER4" , "RG3_SEQ"}
Private aPVirtPai:= {"RG3_DFIL" , "RG3_NUSER1" , "RG3_NUSER2", "RG3_NUSER5" , "RG3_NUSER6" }

// Campos Visuais
Private aVisuaPai := {}
Private aRVisuaPai := {}
Private aPVisuaPai := {}

// Guarda o Recno() dos Registros
Private aColRPai := {}
Private aRColRPai:= {}
Private aPColRPai:= {}

//Campos que nao Serao Alterados
Private aNAltPai := {}
Private aRNAltPai:= {}
Private aPNAltPai:= {}

// Cabecalho dos Campos
Private aHeadPai    := {}
Private aHeadPaiAll := {}
Private aRHeadPai   := {}
Private aRHeadPaiAll:= {}
Private aPHeadPai   := {}
Private aPHeadPaiAll:= {}

// Colunas do Objeto
Private aColsPai    := {}
Private aColsPaiAll := {}
Private aRColsPai   := {}
Private aRColsPaiAll:= {}
Private aPColsPai   := {}
Private aPColsPaiAll:= {}

// Guarda os Dados Originais para Comparacao na Gravacao
Private aColAntPai := {}
Private aRColAntPai:= {}
Private aPColAntPai:= {}

// Guarda a Quantidade de Campos Editaveis
Private nUsadoPai := 0
Private nRUsadoPai:= 0
Private nPUsadoPai:= 0

// Variaveis para Montagem das Querys
Private aQueryPai := {}
Private aRQueryPai:= {}
Private aPQueryPai:= {}


// Variaveis Chave Usadas em Todo o Programa
Private cSis     := xFilial( "RG3" )
Private cFil     := cFilAnt
Private cPeriodo := RCF->RCF_ANO + RCF->RCF_MES
Private cSemana  := RCF->RCF_SEMANA
Private aFils    := {}

// Objetos da GetDados
Private oGetPai
Private oGetPaiR 
Private oGetPaiP

//Monta Block para Skip em GdMontaCols
Private bSkip      := { || .F. }
Private bSeekWhile := {|| RG3->RG3_FILIAL + RG3->RG3_EMP + RG3->RG3_PERIOD + RG3->RG3_SEMANA  + RG3->RG3_FIL + RG3->RG3_TIPO }
Private cSeekPai   := ""
Private cRSeekPai  := ""
Private cPSeekPai  := ""
Private lDaRefresh := .F.

If lPonto
	If cPaisLoc == "BRA" 
		DbSelectArea("RG3")
		IF !( RG3->( FieldPos( "RG3_USER5" ) ) > 0 )  //Verificar se o campo existe, caso não exista não foi executado o update
			Aviso(OemToAnsi(STR0007), OemToAnsi(STR0072), {OemToAnsi(STR0008)}) //"Antes de prosseguir, é necessário executar a atualização '43 - Criação dos campos de bloqueio de ponto."
		    Return
		Endif
	EndIf
EndIf

If lBloqRes .OR. lPonto
	fAjustaSX3()
EndIf

If IsInCallStack( "GPEA400") // Rotina chamada a partir do cadastro de períodos
	cAlias := "RCF"
Endif
aFolders	:= If(lPonto .OR. !lBloqRes,Array (01) , Array (02))
aPages		:= If(lPonto .OR. !lBloqRes,Array (01) ,Array(02))
aObjFolder	:= If(lPonto .OR. !lBloqRes,Array (01) ,Array (02))

//Define o Conteudo do aFolders	  						     
If lPonto
	aFolders[ 01 ] 		:= "&"+STR0071	//"Bloqueio de Ponto"
	
//Define o Conteudo do aPages
	aFolders[ 01 ] 		:= "&"+STR0071	//"Bloqueio de Ponto"

//Define os Elementos para o Array do Objeto Folder
	aObjFolder[ 01 ]	:= Array( 01 , 03 )//"Trava de Rescisao"

Else
	aFolders[ 01 ] 		:= "&"+STR0043	//"Datas de Corte"
	If lBloqRes
		aFolders[ 02 ] 		:= "&"+STR0044	//"Trava de Rescisao"
	EndIf
	
//Define o Conteudo do aPages
	aPages[ 01 ]   		:= "&"+STR0043	//"Datas de Corte"
	If lBloqRes
		aPages[ 02 ]		:= "&"+STR0044	//"Trava de Rescisao"
	EndIf

//Define os Elementos para o Array do Objeto Folder
	aObjFolder[ 01 ]	:= Array( 01 , 03 )//"Datas de Corte"
	If lBloqRes
		aObjFolder[ 02 ]	:= Array( 01 , 03 )//"Trava de Rescisao"
	EndIf
EndIf

DEFAULT cAlias := "RG3"
DEFAULT nReg   := RG3->(Recno())

If lBloqRes .And. cAlias <> "RCF"             
    Return
EndIf

If Len(Alltrim( cPeriodo )) # 6
	Aviso(STR0007,STR0010,{STR0008})	//"Atenção"###"Informe o Mes e Ano do Processamento!"###"OK"
	Return
EndIf

// Carga das Empresas e Filiais do SM0
fCargaSM0( @aFils )

Begin Sequence
	
	dbSelectArea( cAliasPai )
	If !lPonto
		If !lBloqRes
			cSeekPai := ( cSis + cEmpAnt + cPeriodo + cSemana)  
		Else    
			dbSetOrder( 2 )
			cSeekPai := ( cSis + cEmpAnt + cPeriodo + cSemana + cFil+ " ")  
			cRSeekPai:= ( cSis + cEmpAnt + cPeriodo + cSemana + cFil+ "1")
		EndIf
    Else
		dbSetOrder( 2 )
		cPSeekPai:= ( cSis + cEmpAnt + Space(nTamPerSem) + cFil+ "2")
	EndIf
    
	// Monta Querys Para TopConnect
	QrysTop()
	
	// Monta Array aColsPai dos Objetos
	MontaCols()
	
	// Carrega Campos Editaveis
	MontaEdit()
	
	// Monta as Dimensoes dos Objetos
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 1 , 5 }
	aAdd( aObjCoords , { 10 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	nOpcA 		:= 0
	aColAntPai  := Aclone( aColsPai )
	If lBloqRes
	    aRColAntPai  := Aclone( aRColsPai )
	EndIf  
	If lPonto	
		aPColAntPai  := Aclone( aPColsPai )
	EndIf  
	
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
	//Carrega o Objeto Folder
	oFolders := TFolder():New(	aObjSize[ 2 , 1 ]    	,;
	   						    aObjSize[ 2 , 2 ]		,;
								aFolders				,;
								aPages					,;
								oDlg					,;
								NIL						,;
								NIL						,;
								NIL						,;
								.T.						,;
								.F.						,;
								aObjSize[ 2 , 4 ]		,;
								aObjSize[ 2 , 3 ]-30	 ;
								 )
	oFolders:bSetOption := { |nNewFolder| FolderSetOption( nNewFolder , oFolders:nOption , aObjFolder , @aGdObjects , @nActFolder ) }
	If lBloqRes
		oFolders:bChange := { ||  ,If( oFolders:nOption == 1, nAba := 1, nAba := 2) }
	EndIf			
	
	// Empresa
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO aObjSize[1,3] ,aObjSize[1,4]*0.10	LABEL OemToAnsi( STR0011 ) OF oDlg PIXEL		//"Empresa:"
	oGroup:oFont:= oFont
	// Nome
	@ aObjSize[1,1] , aObjSize[1,4]*0.11 GROUP oGroup TO aObjSize[1,3] ,aObjSize[1,4]*0.8 LABEL OemToAnsi( STR0012 ) OF oDlg PIXEL	//"Nome:"
	oGroup:oFont:= oFont
	// Filial
	@ aObjSize[1,1] , aObjSize[1,4]*0.81 GROUP oGroup TO aObjSize[1,3] ,aObjSize[1,4]	LABEL OemToAnsi( STR0022 ) OF oDlg PIXEL
	oGroup:oFont:= oFont
	                                   
	// Empresa
	@ aObjSize[1,1]+10 , aObjSize[1,2]+10 SAY SM0->M0_CODIGO SIZE 050,10 OF oDlg PIXEL FONT oFont
	// Nome
	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.10+10 SAY SM0->M0_NOME SIZE 146,10 OF oDlg PIXEL FONT oFont
	// Filial
	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.80+10 SAY SM0->M0_FILIAL SIZE 100,10 OF oDlg PIXEL FONT oFont

	If !lPonto
		oGetPai := MsNewGetDados():New(aObjSize[2,1]-20,;	// nTop
		aObjSize[2,2]	,;  // nLelft
		aObjSize[2,3]-40,;	// nBottom
		aObjSize[2,4]	,;	// nRright
		Iif(nOpcx == 2 .Or. nOpcx == 5, 0,	GD_UPDATE),; // Controle do que Podera ser Realizado na GetDado - nstyle
		"GPA710LinOk"	,;	// funcao para validar a edicao da linha - ulinhaOK
		"GPA710TudOk"	,;	// funcao para validar todas os registros da GetDados - uTudoOK
		Nil  			,;	// cIniCPOS
		Nil	   		    ,;	// aAlter
		0				,; 	// nfreeze
		99999			,;  // nMax
		Nil			    ,;	// cFieldOK
		Nil			    ,;	// usuperdel
		Nil             ,;	// udelOK
		@oFolders:aDialogs[01],; // objeto de dialogo - oWnd
		@aHeadPai		,;	// Vetor com Colunas - AparHeader
		@aColsPai		;	// Vetor com Header - AparCols
		)

		If lBloqRes
			oGetPaiR := MsNewGetDados():New(aObjSize[2,1]-20,;	// nTop
			aObjSize[2,2]	,;  // nLelft
			aObjSize[2,3]-40,;	// nBottom
			aObjSize[2,4]	,;	// nRright
			Iif(nOpcx == 2 .Or. nOpcx == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE),; // Controle do que Podera ser Realizado na GetDado - nstyle
			"GPA710RLinOk"	,;	// funcao para validar a edicao da linha - ulinhaOK
			"GPA710RTudOk"	,;	// funcao para validar todas os registros da GetDados - uTudoOK
			Nil	    	,;	// cIniCPOS
			Nil			,;	// aAlter
			0				,; 	// nfreeze
			99999			,;  // nMax
			'fDFilial()'   ,;	// cFieldOK
			Nil			,;	// usuperdel
			Nil            ,;	// udelOK
			@oFolders:aDialogs[02],; // objeto de dialogo - oWnd
			@aRHeadPai		,;	// Vetor com Colunas - AparHeader
			@aRColsPai		,;	// Vetor com Header - AparCols
			bBloqRes)
		EndIf
	Else
		oGetPaiP := MsNewGetDados():New(aObjSize[2,1]-20,;	// nTop
		aObjSize[2,2]	,;  // nLelft
		aObjSize[2,3]-40,;	// nBottom
		aObjSize[2,4]	,;	// nRright
		Iif(nOpcx == 2 .Or. nOpcx == 5, 0,	GD_INSERT + GD_UPDATE + GD_DELETE),; // Controle do que Podera ser Realizado na GetDado - nstyle
		"GPA710PLinOk"	,;	// funcao para validar a edicao da linha - ulinhaOK
		"GPA710TudOk"	,;	// funcao para validar todas os registros da GetDados - uTudoOK
		Nil  			,;	// cIniCPOS
		Nil	   		    ,;	// aAlter
		0				,; 	// nfreeze
		99999			,;  // nMax
		Nil			    ,;	// cFieldOK
		Nil			    ,;	// usuperdel
		Nil             ,;	// udelOK
		If(lPonto,@oFolders:aDialogs[01],@oFolders:aDialogs[03]),; // objeto de dialogo - oWnd
		@aPHeadPai		,;	// Vetor com Colunas - AparHeader
		@aPColsPai		,;	// Vetor com Header - AparCols
		bBloqPon)
	EndIf
	    
	If lPonto
		bSet15	:= {|| nOpca:= (If(nOpcx=5,2,1)), (If(oGetPaiP:TudoOk(),oDlg:End(), nOpca:=0))}
	Else
		If lBloqRes
			bSet15	:= {|| nOpca:= (If(nOpcx=5,2,1)), (If(oGetPai:TudoOk(),oDlg:End(),nOpca:=0)), (If(oGetPaiR:TudoOk(),oDlg:End(), nOpca:=0))}
		Else
			bSet15	:= {|| nOpca:= (If(nOpcx=5,2,1)), (If(oGetPai:TudoOk(),oDlg:End(),nOpca:=0))}
		EndIf
	EndIf

	bSet24	:= {|| nOpca:= 0, oDlg:End()}		

	bReplicate := {|| GPA710Repl(), Nil }
	aBotoes := { {"DESTINOS", bReplicate, OemToAnsi( STR0016 ), OemToAnsi( STR0017 )} }	//"Replicar Informacoes <F4>..."###"Replicar"
	SetKey(VK_F4,bReplicate)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, , aBotoes )
	
	If ( nOpca == 1 .And. nOpcX <> 2 ) .Or. nOpcx == 5
		If !lPonto
			fAuxGrava( cAliasPai , cFil , aVirtPai , aColRPai , nOpcx )
			If lBloqRes
				fAuxRGrava( cAliasPai , cFil , aRVirtPai , aRColRPai , nOpcx )
			EndIf
		Else
			fAuxPGrava( cAliasPai , cFil , aPVirtPai , aPColRPai , nOpcx )
		EndIf
	EndIf
	// Desabilita Tecla <F4>
	SetKey(VK_F4,Nil)
End Sequence

RestArea( aArea )
If nOpcX == 3 .OR. lPonto
	MBrChgLoop(.F.)
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QrysTop   ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta a Query p/ Selecao de Registros.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ QrysTop()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function QrysTop()

If !lPonto
	#IFDEF TOP
		aQueryPai    := Array( 1 )
		aQueryPai[1] := "RG3_FILIAL = '" + cSis + "'"
		aQueryPai[1] += " AND RG3_EMP = '" + cEmpAnt + "'"
		aQueryPai[1] += " AND RG3_PERIOD = '" + cPeriodo + "'"
		aQueryPai[1] += " AND RG3_SEMANA = '" + cSemana + "'"
		If lBloqRes
			aQueryPai[1] += " AND RG3_TIPO = ' '"
		EndIf
		aQueryPai[1] += " AND D_E_L_E_T_ = ' '"
	#ENDIF

	If lBloqRes
		#IFDEF TOP
			aRQueryPai    := Array( 1 )
			aRQueryPai[1] := "RG3_FILIAL = '" + cSis + "'"
			aRQueryPai[1] += " AND RG3_EMP = '" + cEmpAnt + "'"
			aRQueryPai[1] += " AND RG3_PERIOD = '" + cPeriodo + "'"
			aRQueryPai[1] += " AND RG3_SEMANA = '" + cSemana + "'"
			aRQueryPai[1] += " AND RG3_TIPO = '1'"
			aRQueryPai[1] += " AND D_E_L_E_T_ = ' '"
		#ENDIF
	EndIf
Else
	#IFDEF TOP
		aPQueryPai    := Array( 1 )
		aPQueryPai[1] := "RG3_FILIAL = '" + cSis + "'"
		aPQueryPai[1] += " AND RG3_EMP = '" + cEmpAnt + "'"
		aPQueryPai[1] += " AND RG3_TIPO = '2'"
		aPQueryPai[1] += " AND D_E_L_E_T_ = ' '"
	#ENDIF
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaEdit ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Array com os Campos Editaveis.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MontaEdit()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function MontaEdit()

Local nX := 0

If !lPonto
	aGdAltPai := {}

	For nX := 1 To nUsadoPai
		If (( aScan(aVirtPai,   aHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aVisuaPai,  aHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aNoCpoPai,  aHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aNAltPai,   aHeadPai[nX,02]) == 0 ) 				   )
			aAdd( aGdAltPai, aHeadPai[nX,02] )
		EndIf
	Next

	If lBloqRes
		aRGdAltPai := {}

		For nX := 1 To nRUsadoPai
			If (( aScan(aRVirtPai,   aRHeadPai[nX,02]) == 0 ) .And. 			;
					( aScan(aRVisuaPai,  aRHeadPai[nX,02]) == 0 ) .And. 			;
					( aScan(aRNoCpoPai,  aRHeadPai[nX,02]) == 0 ) .And. 			;
					( aScan(aRNAltPai,   aRHeadPai[nX,02]) == 0 ) 				   )
				aAdd( aRGdAltPai, aRHeadPai[nX,02] )
			EndIf
		Next
		aAdd( aRGdAltPai, "RG3_FIL" )
	EndIf
Else
	aPGdAltPai := {}
	For nX := 1 To nPUsadoPai
		If (( aScan(aPVirtPai,   aPHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aPVisuaPai,  aPHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aPNoCpoPai,  aPHeadPai[nX,02]) == 0 ) .And. 			;
				( aScan(aPNAltPai,   aPHeadPai[nX,02]) == 0 ) 				   )
			aAdd( aPGdAltPai, aPHeadPai[nX,02] )
		EndIf
	Next
	aAdd( aPGdAltPai, "RG3_FIL" )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaCols ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aCols da Tabela Principal.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MontaCols()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function MontaCols()

Local nPosDatarq
Local nPosDFil
Local nPosFil
Local nPos, nX

If !lPonto
	aColsPai:= GdMontaCols(	@aHeadPai,		; //01 -> Array com os Campos do Cabecalho da GetDados
							@nUsadoPai,		; //02 -> Numero de Campos em Uso
							@aVirtPai,		; //03 -> [@]Array com os Campos Virtuais
							@aVisuaPai,		; //04 -> [@]Array com os Campos Visuais
							"RG3",			; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
							@aNoCpoPai,		; //06 -> Opcional, Campos que nao Deverao constar no aHeader
							@aColRPai,		; //07 -> [@]Array unidimensional contendo os Recnos
							"RG3",			; //08 -> Alias do Arquivo Pai
							cSeekPai,		; //09 -> Chave para o Posicionamento no Alias Filho
							Iif(lBloqRes,bSeekWhile,Nil),; //10 -> Bloco para condicao de Loop While
							bSkip,			; //11 -> Bloco para Skip no Loop While
							NIL,			; //12 -> Se Havera o Elemento de Delecao no aCols
							NIL,			; //13 -> Se cria variaveis Publicas
							NIL,			; //14 -> Se Sera considerado o Inicializador Padrao
							NIL,			; //15 -> Lado para o inicializador padrao
							NIL,			; //16 -> Opcional, Carregar Todos os Campos
							NIL,			; //17 -> Opcional, Nao Carregar os Campos Virtuais
							aQueryPai,		; //18 -> Opcional, Utilizacao de Query para Selecao de Dados
							.F.,			; //19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
							.F.,			; //20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
							.T.,			; //21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
							NIL,			; //22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
							NIL,			; //23 -> Verifica se Deve Checar se o campo eh usado
							NIL,			; //24 -> Verifica se Deve Checar o nivel do usuario
							NIL,			; //25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
							NIL,			; //26 -> [@]Array que contera as chaves conforme recnos
							NIL,			; //27 -> [@]Se devera efetuar o Lock dos Registros
							NIL,			; //28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
							NIL,			; //29 -> Numero maximo de Locks a ser efetuado
							.F.				) //30 -> Utiliza Numeracao na GhostCol
	
	If ( nPosDatarq := GdFieldPos( "RG3_PERIOD" , aHeadPai ) ) > 0
		Aeval(aColsPai,{|x| x[nPosDatarq] := Right(x[nPosDatarq],2) + Left(x[nPosDatarq],4)})
	EndIf
	
	If ( nPosDFil := GdFieldPos( "RG3_DFIL"   , aHeadPai ) ) > 0 .And. ;
		( nPosFil  := GdFieldPos( "RG3_FIL"    , aHeadPai ) ) > 0
		
		For nX := 1 To Len( aColsPai )
			If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + aColsPai[nX,nPosFil]}) ) > 0
				aColsPai[nX,nPosDFil] := aFils[nPos,3]
			EndIf
		Next
	EndIf
	
	GP710Nome( @aColsPai, .T. )
	
	aColsPaiAll := Aclone( aColsPai )
	aHeadPaiAll := Aclone( aHeadPai )
	
	If lBloqRes
		aRColsPai:= GdMontaCols(@aRHeadPai,		; //01 -> Array com os Campos do Cabecalho da GetDados
								@nRUsadoPai,	; //02 -> Numero de Campos em Uso
								@aRVirtPai,		; //03 -> [@]Array com os Campos Virtuais
								@aRVisuaPai,	; //04 -> [@]Array com os Campos Visuais
								"RG3",			; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
								@aRNoCpoPai,	; //06 -> Opcional, Campos que nao Deverao constar no aHeader
								@aRColRPai,		; //07 -> [@]Array unidimensional contendo os Recnos
								"RG3",			; //08 -> Alias do Arquivo Pai
								cRSeekPai,		; //09 -> Chave para o Posicionamento no Alias Filho
								Iif(lBloqRes,bSeekWhile,Nil),; //10 -> Bloco para condicao de Loop While
								bSkip,			; //11 -> Bloco para Skip no Loop While
								NIL,			; //12 -> Se Havera o Elemento de Delecao no aCols
								NIL,			; //13 -> Se cria variaveis Publicas
								NIL,			; //14 -> Se Sera considerado o Inicializador Padrao
								NIL,			; //15 -> Lado para o inicializador padrao
								NIL,			; //16 -> Opcional, Carregar Todos os Campos
								NIL,			; //17 -> Opcional, Nao Carregar os Campos Virtuais
								aRQueryPai,		; //18 -> Opcional, Utilizacao de Query para Selecao de Dados
								.F.,			; //19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
								.F.,			; //20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
								.T.,			; //21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								NIL,			; //22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								NIL,			; //23 -> Verifica se Deve Checar se o campo eh usado
								NIL,			; //24 -> Verifica se Deve Checar o nivel do usuario
								NIL,			; //25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL,			; //26 -> [@]Array que contera as chaves conforme recnos
								NIL,			; //27 -> [@]Se devera efetuar o Lock dos Registros
								NIL,			; //28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
								NIL,			; //29 -> Numero maximo de Locks a ser efetuado
								.F.				) //30 -> Utiliza Numeracao na GhostCol
	    aRHeadPai[1][14] := "A"
	
		If ( nPosDatarq := GdFieldPos( "RG3_PERIOD" , aRHeadPai ) ) > 0
			Aeval(aRColsPai,{|x| x[nPosDatarq] := Right(x[nPosDatarq],2) + Left(x[nPosDatarq],4)})
		EndIf
		
		If ( nPosDFil := GdFieldPos( "RG3_DFIL"   , aRHeadPai ) ) > 0 .And. ;
			( nPosFil  := GdFieldPos( "RG3_FIL"    , aRHeadPai ) ) > 0
			
			For nX := 1 To Len( aRColsPai )
				If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + aRColsPai[nX,nPosFil]}) ) > 0
					aRColsPai[nX,nPosDFil] := aFils[nPos,3]
				EndIf
			Next
		EndIf
		
		GP710NRes( @aRColsPai, .T.)
		
		aRColsPaiAll := Aclone( aRColsPai )
		aRHeadPaiAll := Aclone( aRHeadPai )
	EndIf
Else
	
	aPColsPai:= GdMontaCols(	@aPHeadPai,		; //01 -> Array com os Campos do Cabecalho da GetDados
								@nPUsadoPai,		; //02 -> Numero de Campos em Uso
								@aPVirtPai,		; //03 -> [@]Array com os Campos Virtuais
								@aPVisuaPai,		; //04 -> [@]Array com os Campos Visuais
								"RG3",			; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
								@aPNoCpoPai,		; //06 -> Opcional, Campos que nao Deverao constar no aHeader
								@aPColRPai,		; //07 -> [@]Array unidimensional contendo os Recnos
								"RG3",			; //08 -> Alias do Arquivo Pai
								cPSeekPai,		; //09 -> Chave para o Posicionamento no Alias Filho
								Iif(lBloqRes,bSeekWhile,Nil),; //10 -> Bloco para condicao de Loop While
								bSkip,			; //11 -> Bloco para Skip no Loop While
								NIL,			; //12 -> Se Havera o Elemento de Delecao no aCols
								NIL,			; //13 -> Se cria variaveis Publicas
								NIL,			; //14 -> Se Sera considerado o Inicializador Padrao
								NIL,			; //15 -> Lado para o inicializador padrao
								NIL,			; //16 -> Opcional, Carregar Todos os Campos
								NIL,			; //17 -> Opcional, Nao Carregar os Campos Virtuais
								aPQueryPai,		; //18 -> Opcional, Utilizacao de Query para Selecao de Dados
								.F.,			; //19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
								.F.,			; //20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
								.T.,			; //21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								NIL,			; //22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								NIL,			; //23 -> Verifica se Deve Checar se o campo eh usado
								NIL,			; //24 -> Verifica se Deve Checar o nivel do usuario
								NIL,			; //25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL,			; //26 -> [@]Array que contera as chaveds conforme recnos
								NIL,			; //27 -> [@]Se devera efetuar o Lock dos Registros
								NIL,			; //28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
								NIL,			; //29 -> Numero maximo de Locks a ser efetuado
								.F.				) //30 -> Utiliza Numeracao na GhostCol
	aPHeadPai[1][14] := "A"
	
	If ( nPosDFil := GdFieldPos( "RG3_DFIL"   , aPHeadPai ) ) > 0 .And. ;
			( nPosFil  := GdFieldPos( "RG3_FIL"    , aPHeadPai ) ) > 0
	
			For nX := 1 To Len( aPColsPai )
				If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + aPColsPai[nX,nPosFil]}) ) > 0
					aPColsPai[nX,nPosDFil] := aFils[nPos,3]
				EndIf
			Next
	EndIf

	GP710PNome( @aPColsPai, .T. )

	aPColsPaiAll := Aclone( aPColsPai )
	aPHeadPaiAll := Aclone( aPHeadPai )
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710LinOk³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da Linha Digitada no aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710LinOk                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710LinOk()
Local lRet       := .T.
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710TudOk³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao Geral da aCols na Confirmacao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710TudOk                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710TudOk()
Local lRet := .T.
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710RLinOk³ Autor ³ Equipe RH           ³ Data ³21/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da Linha Digitada no aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710RLinOk                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710RLinOk(nLin)
Local lRet      := .T.                  
Local nColFil   := aScan(aRHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_FIL"})
Local nColPer   := aScan(aRHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_PERIOD"})
Local nColDtIni := aScan(aRHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_DTINI"})
Local nColDtFim := aScan(aRHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_DTFIM"})
Local nX  
Local cReadVar	:= ReadVar()
Local dDtFim	:= Ctod("")
Local dDtIni	:= Ctod("")

//Verificacao: se o tipo nao for Data, significa que esta na tela de replicacao 
If nColDtIni > 0 .And. ValType(aCols[n,nColDtIni])=="D"
	dDtIni	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTINI",&(ReadVar()),If (nColDtIni > 0,aCols[n,nColDtIni],""))
	dDtFim	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTFIM",&(ReadVar()),If (nColDtFim > 0,aCols[n,nColDtFim],""))
	If !Empty(dDtFim) .And. ( dDtFim < dDtIni )
	   	Help(" ",1,"DATA2INVAL") 
		lRet := .F. 
	EndIf	 
Else
	If Len(aCols ) > 0        
	    nX :=aScan( aCols, { |x|  x[nColFil] + x[nColPer] == GDFieldGet('RG3_FIL') + GDFieldGet('RG3_PERIOD') .And.  Dtos(GDFieldGet('RG3_DTINI')) >= Dtos(x[nColDtIni]) .And. Dtos(GDFieldGet('RG3_DTINI')) <= Dtos(x[nColDtFim])})
	    If nX<>0 .And. nX < n //achou
		  	MsgAlert(STR0050 + Dtoc(GDFieldGet('RG3_DTINI')))//"Data inicial já cadastrada: 
	    	lRet :=  .F.
	    Else   
	        nX := aScan( aCols, { |x|  x[nColFil] + x[nColPer] == GDFieldGet('RG3_FIL') + GDFieldGet('RG3_PERIOD') .And.  Dtos(GDFieldGet('RG3_DTFIM')) >= Dtos(x[nColDtIni]) .And. Dtos(GDFieldGet('RG3_DTFIM')) <= Dtos(x[nColDtFim])})
	    	If nX <>0 .And. nX  < n //achou
		  		MsgAlert(STR0050 + Dtoc(GDFieldGet('RG3_DTFIM')))//"Data inicial já cadastrada: 
	    		lRet :=  .F.
	        EndIf
	    EndIf
	EndIf  
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710RTudOk³ Autor ³ Equipe RH           ³ Data ³21/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao Geral da aCols na Confirmacao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710RTudOk                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710RTudOk()
Local lRet := .T.
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxGrava ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos Registros do aCols na Tabela XXX.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxGrava( cAlias,cFil,aVirtual,aRegAltera,nOpc )          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aVirtual   = Array com campos virtuais                      ³±±
±±³          ³aRegAltera = Array com campos a serem alterados             ³±±
±±³          ³nOpc       = Numero da opcao selecionada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxGrava( cAlias , cFil , aVirtual , aRegAltera , nOpc )

Local aHeaderAux := Aclone( oGetPai:aHeader )
Local aColsAux   := Aclone( oGetPai:aCols )
Local aColsAnt   := Aclone( aColAntPai )
Local cPrefixo   := ( PrefixoCpo( cAlias ) + "_" )
Local cCampo     := ""
Local lTudoIgual := .F.
Local nX         := 0
Local nY         := 0
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nLenAlt    := Len( aRegAltera	)
Local nPosDel    := GdFieldPos( "GDDELETED" , aHeaderAux)
Local nPosDatarq

nLenCols := Len( aColsAux )

Begin Transaction
	
	If nOpc == 5  //Exclusao
		DelRecnos( cAlias , @aRegAltera )
		( cAlias )->( EvalTrigger() )
	Else //Inclusao ou Alteracao
		If !fCompArray( aColsAux , aColsAnt )
			
			If ( nPosDatarq := GdFieldPos( "RG3_PERIOD", aHeaderAux ) ) > 0
				Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
				Aeval(aColsAnt,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
			EndIf
			
			If nLenAlt > 0
				For nX := 1 To nLenAlt
					lTudoIgual := fCompArray( aColsAux[ nX ] , aColsAnt[nX] )
					If lTudoIgual .and. !( aColsAux[nX,nPosDel] )
						Loop
					EndIf
					( cAlias )->( dbGoto( aRegAltera[nX] ) )
					( cAlias )->( RecLock( cAlias , .F. , .T. ) )
					If ( aColsAux[nX,nPosDel] )
						(cAlias)->( dbDelete() )
					Else
						(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
						(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
						(cAlias)->(&(cPrefixo+"FIL"))    := cFil
						For nY := 1 To nLenHeader
							
							//Obtem o Campo para Gravacao
							cCampo := aHeaderAux[nY,2]
							
							//Nao Grava Campo Virtual
							If aScan(aVirtual,cCampo) # 0
								Loop
							EndIf
							
							(cAlias)->( &cCampo ) := aColsAux[nX,nY]
							
						Next nY
					EndIf
					
					//Destrava o Registro
					( cAlias )->( MsUnLock() )
				Next nX
				
				If ( nLenCols > nLenAlt ) // Se Trata de Inclusao de Itens
					fAuxGrInc( cAlias , cPrefixo , cFil , aVirtual , ( nLenAlt + 1 ) )
				EndIf
			Else
				fAuxGrInc( cAlias , cPrefixo , cFil , aVirtual , 1 )
			EndIf
			
			( cAlias )->( EvalTrigger() )
		EndIf
		
	EndIf
	
End Transaction

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxGrInc ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Auxiliar p/ Gravacao dos Registros do aCols na Tabela XXX. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxGrInc( cAlias,cPrefixo,cFil,aVirtual,nIniciar )        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cPrefixo   = Prefixo da tabela a ser gravada                ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aVirtual   = Array com campos virtuais                      ³±±
±±³          ³nIniciar   = Posicao inicial do aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxGrInc( cAlias , cPrefixo , cFil , aVirtual , nIniciar )

Local aHeaderAux := Aclone( oGetPai:aHeader )
Local aColsAux   := Aclone( oGetPai:aCols )
Local cCampo     := ""
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nPosDel    := GdFieldPos( "GDDELETED", aHeaderAux )
Local nX         := 0
Local nY         := 0
Local nPosDatarq

If ( nPosDatarq := GdFieldPos( "RG3_PERIOD", aHeaderAux ) ) > 0
	Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
EndIf

For nX := nIniciar To nLenCols
	
	If !( aColsAux[nX,nPosDel] )
		(cAlias)->( RecLock(cAlias,.T.) )
		(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
		(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
		(cAlias)->(&(cPrefixo+"FIL"))    := cFil
		(cAlias)->(&(cPrefixo+"EMP"))    := cEmpAnt
		(cAlias)->(&(cPrefixo+"PERIOD")) := cPeriodo
		
		For nY := 1 To nLenHeader
			
			//Obtem o Campo para Gravacao
			cCampo := aHeaderAux[nY,2]
			
			//Nao Grava Campo Virtual
			If aScan(aVirtual,cCampo) # 0 .Or. cCampo $ (cPrefixo+"FILIAL" + "*" + cPrefixo+"CODIGO" + "*" + cPrefixo+"FIL" + "*" + cPrefixo+"EMP" + "*" + cPrefixo+"PERIOD")
				Loop
			EndIf
			
			(cAlias)->( &cCampo ) := aColsAux[nX,nY]
			
		Next nY
		//Destrava o Registro
		( cAlias )->( MsUnLock() )
	EndIf
	
Next nX

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fCargaSM0 ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carga Inicial da Tabela RG3 a Partir do SM0.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fCargaSM0( aFils )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aFils = Array p/ Retorno das Filiais do Sistema.           ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fCargaSM0( aFils )

Local aOld    := GETAREA()
Local nSm0Rec := SM0->(Recno())

DEFAULT aFils := {}

dbSelectArea( "SM0" )
dbGoTop()

Do While !Eof()
	
	Aadd(aFils,{ SM0->M0_CODIGO, FWGETCODFILIAL, SM0->M0_FILIAL, SM0->M0_NOME })
	
	dbSkip()
EndDo

SM0->(dbGoTo( nSm0Rec ))
RESTAREA( aOld )

Return(aFils)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fModAccess ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Garante Acesso Compartilhado a Tabela RG3                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fModAccess()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fModAccess()

dbSelectArea( "SX2" )

// Garante Acesso Compartilhado a Tabela RG3
If dbSeek( "RG3" )
	If SX2->X2_MODO # "C"
		RecLock("SX2",.F.)
		SX2->X2_MODO := "C"
		MsUnlock()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GP710Nome ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche o Nome do Usuario.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GP710Nome()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP710Nome( aColsTmp, lAll, cOpcao )

Local nPosUser1 := 0
Local nPosUser2 := 0
Local nPosNome1 := 0
Local nPosNome2 := 0

DEFAULT lAll     := .F.
DEFAULT aColsTmp := aCols
                                     
nPosUser1 := GdFieldPos( "RG3_USER1"  , If(!lPonto,aHeadPai,aPHeadPai) )
nPosUser2 := GdFieldPos( "RG3_USER2"  , If(!lPonto,aHeadPai,aPHeadPai) )
nPosNome1 := GdFieldPos( "RG3_NUSER1" , If(!lPonto,aHeadPai,aPHeadPai) )
nPosNome2 := GdFieldPos( "RG3_NUSER2" , If(!lPonto,aHeadPai,aPHeadPai) )

If lAll
	Aeval(aColsTmp,{|x| x[nPosNome1] := UsrRetName( x[nPosUser1] ) })
	Aeval(aColsTmp,{|x| x[nPosNome2] := UsrRetName( x[nPosUser2] ) })
Else
	If cOpcao <> Nil
		If cOpcao == "1"
			If !Empty( M->RG3_USER1 )
				aColsTmp[n,nPosNome1] := UsrRetName( M->RG3_USER1 )
			Else
				aColsTmp[n,nPosNome1] := " "
			EndIf
		ElseIf cOpcao == "2"
			If !Empty( M->RG3_USER2 )
				aColsTmp[n,nPosNome2] := UsrRetName( M->RG3_USER2 )
			Else
				aColsTmp[n,nPosNome2] := " "
			EndIf
		EndIf
	EndIf
EndIf

Return( .T. )

//---------------------------- INICIO - BLOCO PARA REPLICAS ----------------------------//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |GPA710Repl ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Replicar Informacoes de Datas e Usuarios.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710Repl( aLocHeader, aLocCols, aLocAltera, aLocVisual ) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aLocHeader = Array com informacoes da tabela RG3.           ³±±
±±³          ³aLocCols   = Array com informacoes digitadas.               ³±±
±±³          ³aLocAltera = Array com campos editaveis.                    ³±±
±±³          ³aLocVisual = Array com campos visuais.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GPA710Repl()            
    Local nSelAba      := oFolders:nOption
 	Local aSvKeys      := GetKeys()
	Local aListBox     := {}
	Local nSelec		  := If(lPonto, 3, If(nSelAba == 1, 1,2)) //1 - Calc, 2 - Resc, 3 - Ponto
	Local aColsLoc     := If(nSelec == 1, oGetPai:aCols, {})
	Local aRColsLoc    := If(nSelec == 2, oGetPaiR:aCols, {})
	Local aPColsLoc    := If(nSelec == 3 , oGetPaiP:aCols , {})
	Local bSet15       := { || nOpcA := 1 , IF( oGet:TudoOk() , ( RestKeys( aSvKeys , .T. ) , oDlg:End() ) , nOpcA := 0 ) }
	Local bSet24       := { || RestKeys( aSvKeys , .T. ) , oDlg:End() , nOpcA := 0 }
	Local nOpcA        := 0
	Local lRet         := .F.
	Local nX           := 0
	Local nY           := 0
	Local oOk          := LoadBitmap( GetResources(), "LBOK" )
	Local oNo          := LoadBitmap( GetResources(), "LBNO" )

	Local nPosFil      := fGdFldPos( "RG3_FIL"    , nSelec )
	Local nPosdFil     := fGdFldPos( "RG3_DFIL"   , nSelec )
	Local nPosDtBloq   := If(nSelec == 1,fGdFldPos( "RG3_DTBLOQ" , nSelec ),0)
	Local nPosBlqAdt   := If(nSelec == 1,fGdFldPos( "RG3_BLQADT" , nSelec ),0)
	Local nPosBlq131   := If(nSelec == 1,fGdFldPos( "RG3_BLQ131" , nSelec ),0)
	Local nPosBlq132   := If(nSelec == 1,fGdFldPos( "RG3_BLQ132" , nSelec ),0)
	Local nPosUser1    := If(nSelec == 1 .Or. nSelec == 3,fGdFldPos( "RG3_USER1" , nSelec ),0)
	Local nPosUser2    := If(nSelec == 1 .Or. nSelec == 3,fGdFldPos( "RG3_USER2" , nSelec ),0)
	Local nPosDtIni    := If(nSelec == 2 .Or. nSelec == 3,fGdFldPos( "RG3_DTINI" , nSelec ),0)
	Local nPosDtFim    := If(nSelec == 2 .Or. nSelec == 3,fGdFldPos( "RG3_DTFIM" , nSelec ),0)
	Local nPosUser3    := If(nSelec == 2,fGdFldPos( "RG3_USER3"  , nSelec ),0)
	Local nPosUser4    := If(nSelec == 2,fGdFldPos( "RG3_USER4"  , nSelec ),0)
	Local nPosUser5    := If(nSelec == 3,fGdFldPos( "RG3_USER5"  , nSelec ),0)
	Local nPosUser6    := If(nSelec == 3,fGdFldPos( "RG3_USER6"  , nSelec ),0)
	
	Local lCheckGrv    := .F.
	Local oDlg
	Local oGet
	Local oFont
	Local oFontBig
	Local oMain
	Local oListBox
	Local oCheckGrv
	Local oBtnMarcTod
	Local oBtnDesmTod
	Local oBtnInverte
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaração de arrays para dimensionar tela		         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize		:= {}
	Local aObjCoords	:= {}
	Local aGDCoord		:= {}
	Local aButtons 		:= {}
	
	Private aCols   := {}
	Private aHeader := {}
	                         
	If nSelec == 1	//bloqueio dos calculos 
			oGetPai:ForceRefresh()
                                                          
			// Monta aHeader do Campo RG3_DTBLOQ
			For nX := 1 To Len( aHeadPai )
				If Alltrim( aHeadPai[nX,02] ) $ "RG3_DTBLOQ, RG3_BLQADT, RG3_BLQ131,RG3_BLQ132,RG3_USER1,RG3_USER2"
					Aadd( aHeader, aHeadPai[nX] )
					If Alltrim( aHeadPai[nX,02] ) == "RG3_USER1"
						aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER1)"
					ElseIf Alltrim( aHeadPai[nX,02] ) == "RG3_USER2"
						aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER2)"
					EndIf
				EndIf
			Next
	
			// Monta aCols
			Aadd(aCols,{})
			For nX := 1 To Len( aHeader )
				If aHeader[nX,08] == "D"
					Aadd( aCols[Len(aCols)], Ctod("") )
				ElseIf aHeader[nX,08] == "N"
					Aadd( aCols[Len(aCols)], 0 )
				Else
					Aadd( aCols[Len(aCols)], Space( aHeader[nX,04] ) )
				EndIf
			Next
		
			//Carrega no aListBox as registros do RG3 para o periodo atual
			For nX := 1 To Len( aColsLoc )
				aAdd( aListBox,{ .T., 						;
					aColsLoc[nX,nPosFil],	 	;
					aColsLoc[nX,nPosdFil],	 	;
					aColsLoc[nX,nPosDtBloq], 	;
					aColsLoc[nX,nPosBlqAdt], 	;
					aColsLoc[nX,nPosBlq131], 	;
					aColsLoc[nX,nPosBlq132],	;
					aColsLoc[nX,nPosUser1],		;
					aColsLoc[nX,nPosUser2]}		)
			Next Nx
	ElseIf nSelec == 2
		oGetPaiR:ForceRefresh()
                                             
		// Monta aHeader do Campo RG3_DTBLOQ
		For nX := 1 To Len( aRHeadPai )
			If Alltrim( aRHeadPai[nX,02] ) $ "RG3_DTINI, RG3_DTFIM, RG3_USER3, RG3_USER4"
				Aadd( aHeader, aRHeadPai[nX] )
				If Alltrim( aRHeadPai[nX,02] ) == "RG3_USER3"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER3)"
				ElseIf Alltrim( aRHeadPai[nX,02] ) == "RG3_USER4"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER4)"
				ElseIf Alltrim( aRHeadPai[nX,02] ) == "RG3_DTINI"
					aHeader[Len(aHeader),06] := "NaoVazio()"
				ElseIf Alltrim( aRHeadPai[nX,02] ) == "RG3_DTFIM"
					aHeader[Len(aHeader),06] := "NaoVazio()"
				EndIf
			EndIf
		Next

		// Monta aCols
		Aadd(aCols,{})
		For nX := 1 To Len( aHeader )
			If aHeader[nX,08] == "D"
				Aadd( aCols[Len(aCols)], Ctod("") )
			ElseIf aHeader[nX,08] == "N"
				Aadd( aCols[Len(aCols)], 0 )
			Else
				Aadd( aCols[Len(aCols)], Space( aHeader[nX,04] ) )
			EndIf 
		Next
	
		//Carrega no aListBox os registros do RG3 para o periodo atual
		For nX := 1 To Len( aRColsLoc )
			aAdd( aListBox,{ .T., 						;
				aRColsLoc[nX,nPosFil],	 	;
				aRColsLoc[nX,nPosdFil],	 	;
				aRColsLoc[nX,nPosDtIni], 	;
				aRColsLoc[nX,nPosDtFim], 	;
				aRColsLoc[nX,nPosUser3],		;
				aRColsLoc[nX,nPosUser4]}		)
		Next Nx
	Else
		oGetPaiP:ForceRefresh()
                                                      
		// Monta aHeader do Campo RG3_DTBLOQ
		For nX := 1 To Len( aPHeadPai )
			If Alltrim( aPHeadPai[nX,02] ) $ "RG3_DTINI, RG3_DTFIM,RG3_USER1,RG3_USER2,RG3_USER5,RG3_USER6"
				Aadd( aHeader, aPHeadPai[nX] )
				If Alltrim( aPHeadPai[nX,02] ) == "RG3_USER1"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER1)"
				ElseIf Alltrim( aPHeadPai[nX,02] ) == "RG3_USER2"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER2)"
				ElseIf Alltrim( aPHeadPai[nX,02] ) == "RG3_DTINI"
					aHeader[Len(aHeader),06] := "NaoVazio()"
				ElseIf Alltrim( aPHeadPai[nX,02] ) == "RG3_DTFIM"
					aHeader[Len(aHeader),06] := "NaoVazio()"
				ElseIf Alltrim( aPHeadPai[nX,02] ) == "RG3_USER5"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER5)"
				ElseIf Alltrim( aPHeadPai[nX,02] ) == "RG3_USER6"
					aHeader[Len(aHeader),06] := "Vazio() .Or. UsrExist(M->RG3_USER6)"
				EndIf
			EndIf
		Next

		// Monta aCols
		Aadd(aCols,{})
		For nX := 1 To Len( aHeader )
			If aHeader[nX,08] == "D"
				Aadd( aCols[Len(aCols)], Ctod("") )
			ElseIf aHeader[nX,08] == "N"
				Aadd( aCols[Len(aCols)], 0 )
			Else
				Aadd( aCols[Len(aCols)], Space( aHeader[nX,04] ) )
			EndIf
		Next
	
		//Carrega no aListBox as registros do RG3 para o periodo atual
		For nX := 1 To Len( aPColsLoc )
			aAdd( aListBox,{ .T., 						;
				aPColsLoc[nX,nPosFil],	 	;
				aPColsLoc[nX,nPosdFil],	 	;
				aPColsLoc[nX,nPosDtIni], 	;
				aPColsLoc[nX,nPosDtFim], 	;
				aPColsLoc[nX,nPosUser1],	;
				aPColsLoc[nX,nPosUser2], 	;
				aPColsLoc[nX,nPosUser5],	;
				aPColsLoc[nX,nPosUser6]}		)
		Next Nx

	EndIf
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]	:=	(aAdvSize[5]/100) * 90	//horizontal
	aAdvSize[6]	:=  (aAdvSize[6]/100) * 85	//Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
	aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*75), (((aObjSize[1,4])/100)*88) }	//1,3 Vertical /1,4 Horizontal
	
	DEFINE FONT oFont		NAME "Arial" SIZE 0,-11 BOLD
	DEFINE FONT oFontBig	NAME "Arial" SIZE 07,25 BOLD
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0006 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMain PIXEL			//"Restricao de Acessos a Rotinas"
		
		oGet := MSGetDados():New(aGdCoord[1], aGdCoord[2], (((aObjSize[1,3])/100)*30), aGdCoord[4],4,"GP710RepLOk","GP710RepTOk","",NIL,If(nSelec = 1,aGdAltPai,If( nSelec == 2,aRGdAltPai,aPGdAltPai)),,,1)
		
	    If nSelec == 1	//bloqueio dos calculos
			@ (((aObjSize[1,3])/100)*32) , aGdCoord[2] LISTBOX oListBox FIELDS HEADER ;
											" ",STR0022,STR0023, STR0024, STR0034, STR0025, STR0026, STR0027, STR0028 ; //"Filial"###"Desc.Filial"###"Dta Bloqueio"###"Bloq Adiant."###"Bloq 1a Parc"###"Bloq 2a Parc"###"Usua Lib 01"###"Usua Lib 02"
											SIZE aGdCoord[4]-3, aGdCoord[3]-(((aObjSize[1,3])/100)*37) PIXEL ON DBLCLICK (GPA710BoxMarc(oListBox,@aListBox,@oDlg),oListBox:nColPos := 1,oListBox:Refresh()) NOSCROLL
		ElseIf nSelec == 2                                     
			@ (((aObjSize[1,3])/100)*32) , aGdCoord[2] LISTBOX oListBox FIELDS HEADER ;
											" ",STR0022,STR0023, STR0046, STR0047, STR0027, STR0028 ; //"Filial"###"Desc.Filial"###"Data Inicio"###"Data Final"###"Usua Lib 01"###"Usua Lib 02"
											SIZE aGdCoord[4]-3, aGdCoord[3]-(((aObjSize[1,3])/100)*37) PIXEL ON DBLCLICK (GPA710BoxMarc(oListBox,@aListBox,@oDlg),oListBox:nColPos := 1,oListBox:Refresh()) NOSCROLL
		Else                                     
			@ (((aObjSize[1,3])/100)*32) , aGdCoord[2] LISTBOX oListBox FIELDS HEADER ;
											" ",STR0022,STR0023, STR0046, STR0047, STR0027, STR0028, STR0073, STR0074 ; //"Filial"###"Desc.Filial"###"Data Inicio"###"Data Final"###"Usua Lib 01"###"Usua Lib 02"###"Usua Lib 04"###"Usua Lib 05"
											SIZE aGdCoord[4]-3, aGdCoord[3]-(((aObjSize[1,3])/100)*37) PIXEL ON DBLCLICK (GPA710BoxMarc(oListBox,@aListBox,@oDlg),oListBox:nColPos := 1,oListBox:Refresh()) NOSCROLL
		EndIf
		
		oListBox:SetArray(aListBox)       
		If nSelec == 1	//bloqueio dos calculos
			oListBox:bLine := { || { If(aListBox[oListBox:nAt,1],oOk,oNo), 	;
										aListBox[oListBox:nAt,2],			;
										aListBox[oListBox:nAt,3],			;
										aListBox[oListBox:nAt,4],			;
										aListBox[oListBox:nAt,5],			;
										aListBox[oListBox:nAt,6],			;
										aListBox[oListBox:nAt,7],			;
										aListBox[oListBox:nAt,8],			;
										aListBox[oListBox:nAt,9]}			}
		ElseIf nSelec == 2 //bloqueio da rescisao
			oListBox:bLine := { || { If(aListBox[oListBox:nAt,1],oOk,oNo), 	;
										aListBox[oListBox:nAt,2],			;
										aListBox[oListBox:nAt,3],			;
										aListBox[oListBox:nAt,4],			;
										aListBox[oListBox:nAt,5],			;
										aListBox[oListBox:nAt,6],			;
										aListBox[oListBox:nAt,7]}			}
		Else //bloqueio do Ponto
			oListBox:bLine := { || { If(aListBox[oListBox:nAt,1],oOk,oNo), 	;
										aListBox[oListBox:nAt,2],			;
										aListBox[oListBox:nAt,3],			;
										aListBox[oListBox:nAt,4],			;
										aListBox[oListBox:nAt,5],			;
										aListBox[oListBox:nAt,6],			;
										aListBox[oListBox:nAt,7],			;
										aListBox[oListBox:nAt,8],			;
										aListBox[oListBox:nAt,9]}			}
		EndIf	
		@ aGdCoord[3]-4,005	BUTTON oBtnMarcTod	PROMPT OemToAnsi( STR0019 )		SIZE 54.50,13.50 OF oDlg	PIXEL ACTION (GPA710BoxMarc( oListBox , @aListBox , @oDlg , "M" ),oListBox:nColPos := 1,oListBox:Refresh()) //"Marca Todos"
		SetKey(VK_F4,{ || ( GPA710BoxMarc( oListBox , @aListBox , @oDlg , "M" ),oListBox:nColPos := 1,oListBox:Refresh()) } )
		@ aGdCoord[3]-4,061	BUTTON oBtnDesmTod	PROMPT OemToAnsi( STR0020 )		SIZE 54.50,13.50 OF oDlg	PIXEL ACTION (GPA710BoxMarc( oListBox , @aListBox , @oDlg , "D" ),oListBox:nColPos := 1,oListBox:Refresh()) //"Desmarca Todos"
		SetKey(VK_F5,{ || ( GPA710BoxMarc( oListBox , @aListBox , @oDlg , "D" ),oListBox:nColPos := 1,oListBox:Refresh()) } )
		@ aGdCoord[3]-4,117.5	BUTTON oBtnInverte	PROMPT OemToAnsi( STR0021 ) 	SIZE 54.50,13.50 OF oDlg	PIXEL ACTION (GPA710BoxMarc( oListBox , @aListBox , @oDlg , "I" ),oListBox:nColPos := 1,oListBox:Refresh()) //"Inverte Sele‡„o"
		SetKey(VK_F6,{ || ( GPA710BoxMarc( oListBox , @aListBox , @oDlg , "I" ),oListBox:nColPos := 1,oListBox:Refresh()) } )
		
		@ aGdCoord[3]-2,200 CHECKBOX oCheckGrv VAR lCheckGrv PROMPT OemToAnsi( STR0018 ) SIZE 80,08 OF oDlg PIXEL 	//"Gravar Brancos"
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( @oDlg , bSet15 , bSet24 )
	
	DeleteObject(oOk)
	DeleteObject(oNo)
	
	RestKeys( aSvKeys , .T. )
	
	// Atualiza Dados
	If nSelec == 1	//bloqueio dos calculos
		If nOpcA == 1
			For nX := 1 To Len( aCols )
				For nY := 1 To Len( aColsLoc )
					If aListBox[nY,1]
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_DTBLOQ" , aHeader)] )
							aColsLoc[nY,nPosDtBloq] := aCols[nX, GdFieldPos("RG3_DTBLOQ" , aHeader)]
						EndIf
							If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_BLQADT" , aHeader)] )
							aColsLoc[nY,nPosBlqAdt] := aCols[nX, GdFieldPos("RG3_BLQADT" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_BLQ131" , aHeader)] )
							aColsLoc[nY,nPosBlq131] := aCols[nX, GdFieldPos("RG3_BLQ131" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_BLQ132" , aHeader)] )
							aColsLoc[nY,nPosBlq132] := aCols[nX, GdFieldPos("RG3_BLQ132" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER1"  , aHeader)] )
							aColsLoc[nY,nPosUser1]  := aCols[nX, GdFieldPos("RG3_USER1"  , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER2"  , aHeader)] )
							aColsLoc[nY,nPosUser2]  := aCols[nX, GdFieldPos("RG3_USER2"  , aHeader)]
						EndIf
					EndIf
				Next nY
			Next nX
		EndIf
		
		oGetPai:aCols := Aclone( aColsLoc )
		GP710Nome( @oGetPai:aCols, .T. )	
    ElseIf nSelec == 2//bloqueio da rescisao
		If nOpcA == 1
			For nX := 1 To Len( aCols )
				For nY := 1 To Len( aRColsLoc )
					If aListBox[nY,1]
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_DTINI" , aHeader)] )
							aRColsLoc[nY,nPosDtIni] := aCols[nX, GdFieldPos("RG3_DTINI" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_DTFIM" , aHeader)] )
							aRColsLoc[nY,nPosDtFim] := aCols[nX, GdFieldPos("RG3_DTFIM" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER3"  , aHeader)] )
							aRColsLoc[nY,nPosUser3]  := aCols[nX, GdFieldPos("RG3_USER3"  , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER4"  , aHeader)] )
							aRColsLoc[nY,nPosUser4]  := aCols[nX, GdFieldPos("RG3_USER4"  , aHeader)]
						EndIf
					EndIf
				Next nY
			Next nX
		EndIf
		
		oGetPaiR:aCols := Aclone( aRColsLoc )
		GP710NRes( @oGetPaiR:aCols, .T. )
	Else
		If nOpcA == 1
			For nX := 1 To Len( aCols )
				For nY := 1 To Len( aPColsLoc )
					If aListBox[nY,1]
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_DTINI" , aHeader)] )
							aPColsLoc[nY,nPosDtIni] := aCols[nX, GdFieldPos("RG3_DTINI" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_DTFIM" , aHeader)] )
							aPColsLoc[nY,nPosDtFim] := aCols[nX, GdFieldPos("RG3_DTFIM" , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER1"  , aHeader)] )
							aPColsLoc[nY,nPosUser1]  := aCols[nX, GdFieldPos("RG3_USER1"  , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER2"  , aHeader)] )
							aPColsLoc[nY,nPosUser2]  := aCols[nX, GdFieldPos("RG3_USER2"  , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER5"  , aHeader)] )
							aPColsLoc[nY,nPosUser5]  := aCols[nX, GdFieldPos("RG3_USER5"  , aHeader)]
						EndIf
						If lCheckGrv .Or. !Empty( aCols[nX, GdFieldPos("RG3_USER6"  , aHeader)] )
							aPColsLoc[nY,nPosUser6]  := aCols[nX, GdFieldPos("RG3_USER6"  , aHeader)]
						EndIf
					EndIf
				Next nY
			Next nX
		EndIf
	
		oGetPaiP:aCols := Aclone( aPColsLoc )
		GP710PNome( @oGetPaiP:aCols, .T. )
	EndIf	    
	Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GP710RepLOk³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar a Linha Digitada na Replica de Dados.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GP710RepLOk() 									          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Repl                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP710RepLOk()                                         
Local lRet := .T.

Local nColDtIni := aScan(If(!lPonto,aRGdAltPai,aPGdAltPai) ,{|x| Alltrim(upper(x))== "RG3_DTINI"})
Local nColDtFim := aScan(If(!lPonto,aRGdAltPai,aPGdAltPai) ,{|x| Alltrim(upper(x))== "RG3_DTFIM"})
Local nX  
Local dDtFim	:= Ctod("")
Local dDtIni	:= Ctod("")
Local cReadVar	:= ReadVar()  

If GetRpoRelease() >= "R7" .And. cPaisLoc=="BRA" 

	//Verificacao: se o tipo nao for Data, significa que esta na tela de replicacao 
	If ValType(aCols[n,nColDtIni])=="D"
		dDtIni	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTINI",&(ReadVar()),If (nColDtIni > 0,aCols[n,nColDtIni],""))
		dDtFim	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTFIM",&(ReadVar()),If (nColDtFim > 0,aCols[n,nColDtFim],""))
		
		If !Empty(dDtFim) .And. ( dDtFim < dDtIni )
		   	Help(" ",1,"DATA2INVAL") 
			lRet := .F. 
		EndIf	 
	EndIf   
	
Endif

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GP710RepTOk³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar a Replica de Dados.			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GP710RepTOk() 								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Repl                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP710RepTOk()
Local lRet := .T.          

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710BoxMarc³ Autor ³ Equipe RH          ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Valicar o Acesso dos Usuarios.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fVldAccess( c_Filial, dData, c_Semana )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³c_Filial = Filial que esta sendo processada                 ³±±
±±³          ³dData    = Data de Referencia                               ³±±
±±³          ³c_Semana = Semana de Referencia                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GPA710BoxMarc( oListBox , aListBox , oDlg , cMarckTip )

DEFAULT cMarckTip := ""

IF Empty( cMarckTip )
	aListBox[ oListBox:nAt , 1 ] := !aListBox[ oListBox:nAt , 1 ]
ElseIF cMarckTip	 == "M"
	aEval( aListBox , { |x,y| aListBox[y,1] := .T. } )
ElseIF cMarckTip == "D"
	aEval( aListBox , { |x,y| aListBox[y,1] := .F. } )
ElseIF cMarckTip == "I"
	aEval( aListBox , { |x,y| aListBox[y,1] := !aListBox[y,1] } )
EndIF

Return( NIL )
//---------------------------- FIM - BLOCO PARA REPLICAS ----------------------------//

/*                                	
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GP710NRes ³ Autor ³ Equipe RH            ³ Data ³10/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche o Nome do Usuario Bloqueio de Rescisao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GP710NRes()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP710NRes( aColsTmp, lAll, cOpcao)

Local nPosUser3 := 0
Local nPosUser4 := 0
Local nPosNome3 := 0
Local nPosNome4 := 0

DEFAULT lAll     := .F.
DEFAULT aColsTmp := aCols
                                     
nPosUser3 := GdFieldPos( "RG3_USER3"  , aRHeadPai )
nPosUser4 := GdFieldPos( "RG3_USER4"  , aRHeadPai )
nPosNome3 := GdFieldPos( "RG3_NUSER3" , aRHeadPai )
nPosNome4 := GdFieldPos( "RG3_NUSER4" , aRHeadPai )

If lAll
	Aeval(aColsTmp,{|x| x[nPosNome3] := UsrRetName( x[nPosUser3] ) })
	Aeval(aColsTmp,{|x| x[nPosNome4] := UsrRetName( x[nPosUser4] ) })
Else
	If cOpcao <> Nil
		If cOpcao == "3"
			If !Empty( M->RG3_USER3 )
				aColsTmp[n,nPosNome3] := UsrRetName( M->RG3_USER3 )
			Else
				aColsTmp[n,nPosNome3] := " "
			EndIf
		ElseIf cOpcao == "4"
			If !Empty( M->RG3_USER4 )
				aColsTmp[n,nPosNome4] := UsrRetName( M->RG3_USER4 )
			Else
				aColsTmp[n,nPosNome4] := " "
			EndIf
		EndIf
	EndIf
EndIf

Return( .T. )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxRGrava³ Autor ³ Equipe RH            ³ Data ³16/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos Registros do aCols na Tabela XXX.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxRGrava( cAlias,cFil,aRVirtual,aRRegAlteraR,nOpc )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aRVirtual   = Array com campos virtuais                     ³±±
±±³          ³aRRegAltera = Array com campos a serem alterados            ³±±
±±³          ³nOpc       = Numero da opcao selecionada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxRGrava( cAlias , cFil , aRVirtual , aRRegAltera , nOpc )

Local aHeaderAux := Aclone( oGetPaiR:aHeader )
Local aColsAux   := Aclone( oGetPaiR:aCols )
Local aColsAnt   := Aclone( aRColAntPai )
Local cPrefixo   := ( PrefixoCpo( cAlias ) + "_" )
Local cCampo     := ""
Local lTudoIgual := .F.
Local nX         := 0
Local nY         := 0
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nLenAlt    := Len( aRRegAltera	)
Local nPosDel    := GdFieldPos( "GDDELETED" , aHeaderAux)
Local nPosDatarq

nLenCols := Len( aColsAux )

Begin Transaction
	
	If nOpc == 5  //Exclusao
		DelRecnos( cAlias , @aRRegAltera )
		( cAlias )->( EvalTrigger() )
	Else //Inclusao ou Alteracao
		If !fCompArray( aColsAux , aColsAnt )
			
			If ( nPosDatarq := GdFieldPos( "RG3_PERIOD", aHeaderAux ) ) > 0
				Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
				Aeval(aColsAnt,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
			EndIf
			
			If nLenAlt > 0
				For nX := 1 To nLenAlt
					lTudoIgual := fCompArray( aColsAux[ nX ] , aColsAnt[nX] )
					If lTudoIgual .and. !( aColsAux[nX,nPosDel] )
						Loop
					EndIf
					( cAlias )->( dbGoto( aRRegAltera[nX] ) )
					( cAlias )->( RecLock( cAlias , .F. , .T. ) )
					If ( aColsAux[nX,nPosDel] )
						(cAlias)->( dbDelete() )
					Else
						(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
						(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
						(cAlias)->(&(cPrefixo+"FIL"))    := cFil
      	                (cAlias)->(&(cPrefixo+"EMP"))    := cEmpAnt	
		                (cAlias)->(&(cPrefixo+"TIPO"))   := "1"
						For nY := 1 To nLenHeader
							
							//Obtem o Campo para Gravacao
							cCampo := aHeaderAux[nY,2]
							
							//Nao Grava Campo Virtual
							If aScan(aRVirtual,cCampo) # 0
								Loop
							EndIf
							
							(cAlias)->( &cCampo ) := aColsAux[nX,nY]
							
						Next nY
					EndIf
					
					//Destrava o Registro
					( cAlias )->( MsUnLock() )
				Next nX
				
				If ( nLenCols > nLenAlt ) // Se Trata de Inclusao de Itens
					fAuxRGrInc( cAlias , cPrefixo , cFil , aRVirtual , ( nLenAlt + 1 ) )
				EndIf
			Else
				fAuxRGrInc( cAlias , cPrefixo , cFil , aRVirtual , 1 )
			EndIf
			
			( cAlias )->( EvalTrigger() )
		EndIf
		
	EndIf
	
End Transaction

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxRGrInc³ Autor ³ Equipe RH            ³ Data ³16/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Auxiliar p/ Gravacao dos Registros do aCols na Tabela XXX. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxRGrInc( cAlias,cPrefixo,cFil,aRVirtual,nIniciar )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cPrefixo   = Prefixo da tabela a ser gravada                ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aRVirtual  = Array com campos virtuais                      ³±±
±±³          ³nIniciar   = Posicao inicial do aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxRGrInc( cAlias , cPrefixo , cFil , aRVirtual , nIniciar )

Local aHeaderAux := Aclone( oGetPaiR:aHeader )
Local aColsAux   := Aclone( oGetPaiR:aCols )
Local cCampo     := ""
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nPosDel    := GdFieldPos( "GDDELETED", aHeaderAux )
Local nX         := 0
Local nY         := 0
Local nPosDatarq

If ( nPosDatarq := GdFieldPos( "RG3_PERIOD", aHeaderAux ) ) > 0
	Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
EndIf

For nX := nIniciar To nLenCols
	
	If !( aColsAux[nX,nPosDel] )
		(cAlias)->( RecLock(cAlias,.T.) )
		(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
		(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
		(cAlias)->(&(cPrefixo+"FIL"))    := cFil     
	    (cAlias)->(&(cPrefixo+"EMP"))    := cEmpAnt	
		(cAlias)->(&(cPrefixo+"TIPO"))   := "1"
		For nY := 1 To nLenHeader
			
			//Obtem o Campo para Gravacao
			cCampo := aHeaderAux[nY,2]
			
			//Nao Grava Campo Virtual
			If aScan(aRVirtual,cCampo) # 0 .Or. cCampo $ (cPrefixo+"FILIAL" + "*" + cPrefixo+"CODIGO" + "*" + cPrefixo+"FIL" + "*" + cPrefixo+"EMP" + "*" + cPrefixo+"TIPO")
				Loop
			EndIf
			
			(cAlias)->( &cCampo ) := aColsAux[nX,nY]
			
		Next nY
		//Destrava o Registro
		( cAlias )->( MsUnLock() )
	EndIf
	
Next nX

Return

//---------------------------- INICIO - BLOCO PARA REPLICAS ----------------------------//
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³06/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA190                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

Local aRotina := {	{ STR0001 , "PesqBrw"		, 0 , 1,,.F.},;	//"Pesquisar"
					{ STR0002 , "GPA710Manu"	, 0 , 2},;		//"Visualizar"
					{ STR0003 , "GPA710Manu"	, 0 , 3,,,.T.},;//"Incluir"
					{ STR0004 , "GPA710Manu"	, 0 , 4},;		//"Alterar"
					{ STR0005 , "GPA710Manu"	, 0 , 5} }		//"Excluir"
Return(aRotina)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVldAccess ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar o Acesso dos Usuarios.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fVldAccess(c_Filial,dData,c_Semana,lAviso,cRoteiro,cTpAviso)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³c_Filial = Filial que esta sendo processada                 ³±±
±±³          ³dData    = Data de Referencia                               ³±±
±±³          ³c_Semana = Semana de Referencia                             ³±±
±±³          ³lAviso   = Indica se Demonstrara Aviso ao Usuario           ³±±
±±³          ³cRoteiro = Roteiro de Esta Sendo Calculado                  ³±±
±±³          ³cTpAviso = Define a Mensagem que Sera Retornada ao Usuario  ³±±
±±³          ³cTipoVld = Tipo de Validacao - (G)eral / (V)erba            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fVldAccess( c_Filial, dData, c_Semana, lAviso, cRoteiro, cTpAviso, cTipoVld, lPortal )

Local aOld     := GETAREA()
Local lRet     := .T.
Local lAdtPd   := .T.
Local lTemAdt  := .F. 
Local cCodUser := RetCodUsr()
Local cCampo   := "RG3->RG3_DTBLOQ"
Local cCampo2  := ""
Local cAviso   := ""
Local nAcolsA  := 1                      
Local cSisFil
Local cMesAno
Local cVerba
Local cMsg	   := ""
Local nPd	   := 0
Local lBloqPer	:= .T.
Local nTamPerSem	:= TAMSX3("RCF_ANO")[1] + TAMSX3("RCF_MES")[1] + TAMSX3("RCF_SEMANA")[1]
Local cWhile	:= ""
Local cKey		:= ""
Local lPonto	:= .F.

DEFAULT dData    := dDataBase
DEFAULT c_Semana := Space( 02 )
DEFAULT c_Filial := cFilAnt
DEFAULT lAviso   := .T.
DEFAULT cRoteiro := "FOL"
DEFAULT cTpAviso := "1"
DEFAULT cTipoVld := "G"	//?-(G)eral / (V)erba
DEFAULT lPortal  := .F.

If !SX2->(dbSeek( "RG3" ))
	Return( lRet )
EndIf

cSisFil := xFilial( "RG3" )
cMesAno := MesAno( dData )

If cRoteiro == "ADI"
	cCampo := "RG3->RG3_BLQADT"

ElseIf cRoteiro == "131"
	cCampo := "RG3->RG3_BLQ131"

ElseIf cRoteiro == "132"
	cCampo := "RG3->RG3_BLQ132"
ElseIf cRoteiro == "PON"
	lPonto	:= .T.
	cCampo  := "RG3->RG3_DTINI"
	cCampo2 := "RG3->RG3_DTFIM"
EndIf

DbSelectArea("RG3")
RG3->(dbSetOrder( 1 ))

If cRoteiro <> "PON"
	lBloqPer := RG3->(dbSeek( RG3->RG3_FILIAL + cEmpAnt + c_Filial + cMesAno + c_Semana ))
	cWhile := "RG3->( RG3->RG3_FILIAL + '" + cEmpAnt + c_Filial + cMesAno + "' )"
	cKey   := "RG3_FILIAL+RG3_EMP+RG3_FIL+RG3_PERIOD"
Else
	lBloqPer := RG3->(dbSeek( RG3->RG3_FILIAL + cEmpAnt + c_Filial + Space(nTamPerSem) + '2'))
	cWhile	  := "RG3->( RG3->RG3_FILIAL + '" + cEmpAnt + c_Filial + Space(nTamPerSem) + "' + '2')"
	cKey   := "RG3_FILIAL+RG3_EMP+RG3_FIL+RG3_PERIOD+RG3_SEMANA+RG3_TIPO"
Endif

//Indice 1 - RG3_FILIAL + RG3_EMP + RG3_FIL + RG3_PERIOD + RG3_SEMANA
While &(cWhile) == &(cKey)

	If !lRet .And. cRoteiro <> "PON" .And. !RG3->(dbSeek( RG3->RG3_FILIAL + cEmpAnt + c_Filial + cMesAno + c_Semana ))
		Exit
	Endif
	
	If lBloqPer
		If !lPonto
			If !Empty( (&cCampo) ) .And. Date() >= (&cCampo) .And. !( cCodUser $ RG3->RG3_USER1 + "/" + RG3->RG3_USER2 )
				
				//?-Tipo de Validacao - Geral
				If cTipoVld == "G"
					lRet := .F.
				EndIf	
				
				//?-Tipo de Validacao - Verbas
				If cTipoVld == "V"
					aSRVArea := SRV->(GetArea())
					aSRCArea := SRC->(GetArea())
					
					If Upper(Alltrim(FunName())) == "GPEA090"	//?-Lancamento Mensal
						If oGet:oBrowse:nAt <= Len(aColsAnt) .And. !fCompArray(aCols[oGet:oBrowse:nAt], aColsAnt[oGet:oBrowse:nAt])
							
							//??If aCols[oGet:oBrowse:nAt,Len(aHeader)+1] .Or. ;	//?-Registro Deletado
							If Upper(AllTrim(PosSrv(aColsAnt[oGet:oBrowse:nAt,GdFieldPos("RC_PD")],Sra->Ra_Filial,"RV_ADIANTA"))) == "S" .Or. ;
								aColsAnt[oGet:oBrowse:nAt,GdFieldPos("RC_PD")] $ (	PosSrv("006", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("007", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("008", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("009", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("010", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("011", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("012", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("059", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
																					PosSrv("546", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. ) )
								/*
								aColsAnt[oGet:oBrowse:nAt,GdFieldPos("RC_PD")] $ (aCodFol[6,1]+"/"+aCodFol[7,1]+"/"+aCodFol[8,1]+"/"+ ;
																				aCodFol[9,1]+"/"+aCodFol[10,1]+"/"+aCodFol[11,1]+"/"+ ;
																				aCodFol[12,1]+"/"+aCodFol[59,1]+"/"+aCodFol[546,1])
								*/
								lRet := .F.
							EndIf
						EndIf
					
					ElseIf Upper(Alltrim(FunName())) == "GPEM040"	//?-Calculo de Rescisao
						
						nPosPd		:= GdFieldPos("RR_PD")
						nPosTipo2	:= GdFieldPos("RR_TIPO2")
						nPosSemana	:= GdFieldPos("RR_SEMANA")
						nPosCc		:= GdFieldPos("RR_CC")
						nPosItem	:= GdFieldPos("RR_ITEM")
						nPosClVl	:= GdFieldPos("RR_CLVL")
						nPosValor	:= GdFieldPos("RR_VALOR")
						nPosHoras	:= GdFieldPos("RR_HORAS") 
						nPosDtPg	:= GdFieldPos("RR_DATAPAG")
						nPosDel		:= GdFieldPos("GDDELETED")
		
						lTemAdt	:= .F.
		
						// Verifica se existe alguma verba com incidencia no adiantamento e 
						// Garante que nenhuma verba de adiantamento foi excluida
						For nPd := 1 To Len( aColsAnt )
							IF 	lAdtPd
								// Faz tratamento diferenciado qdo. rescisao para o mes seguinte
								If lRescMSeg	
									// Na rescisao p/ mes seguinte, na 1a. tela da resc. as verbas aparecem ndeletadas, e na segunda as verbas nao aparecem
									lAdtPd := aScan( aCols, { |x| x[nPosPd] == aColsAnt[nPd][nPosPd] .And. x[nPosDel] } ) > 0 .Or. aScan( aCols, { |x| x[nPosPd] == aColsAnt[nPd][nPosPd] .And. aColsAnt[nPd][nPosTipo2] == "A" } ) == 0
								Else
									// A verba de ded. de dependente (id. 059) eh a mesma para folha e adiantamento, logo trata-se tb a origem 'R'
									If (  ;
									 		  ( ( aScan( aCols, { |x| x[nPosPd] == aColsAnt[nPd][nPosPd] .And. aColsAnt[nPd][nPosTipo2] $ "A" } )  ) > 0 ) ;
									 		.And.;
									        ( aScan( aCols, { |x| x[nPosPd] == aColsAnt[nPd][nPosPd] .And. x[nPosDel] == aColsAnt[nPd][nPosDel] } )  == 0 );
									   )
									    
										lAdtPd := .F.
									EndIf						
								EndIf
							Endif	
		                    //-- Verifica se existe pelo menos uma verba com incidencia para Adiantamento
		                    lTemAdt := IIF(Upper(AllTrim(PosSrv(aColsant[nPd, nPosPd],Sra->Ra_Filial,"RV_ADIANTA"))) == "S" , .T., lTemAdt)
							
							//-- Se satisfez ambas as condicoes, sai do Loop antes do termino
							IF lTemAdt .and. (!lAdtPd)
							   Exit
							Endif   
						Next
		                
		 				//-- Realiza consistencias apenas se existir verbas para adiantamento
		                IF lTemAdt
			
							// Verifica se o lancamento posicionado foi modificado
							If lAdtPd
								If ( Upper(AllTrim(PosSrv(aCols[oGet:oBrowse:nAt,nPosPd],Sra->Ra_Filial,"RV_ADIANTA"))) == "S" .Or. ;
									aCols[oGet:oBrowse:nAt,nPosPd] $ StrTran( 	aCodFol[6,1]	+	"/"	+	aCodFol[7,1]	+	"/"	+	aCodFol[8,1]	+	"/"	+;
																				aCodFol[9,1]	+	"/"	+	aCodFol[10,1]	+	"/"	+	aCodFol[11,1]	+	"/"	+;
																				aCodFol[12,1]	+	"/"	+	aCodFol[59,1]	+	"/"	+	aCodFol[546,1]			," ","" ) )
			
																				
			
									If ( nPos := aScan( aColsAnt, { |x| x[nPosPd] == aCols[oGet:oBrowse:nAt][nPosPd] .And. If( lRescMSeg, x[nPosDel] .And. aCols[oGet:oBrowse:nAt][nPosDel], !x[nPosDel] .And. !aCols[oGet:oBrowse:nAt][nPosDel] ) } ) ) > 0
										If !lRescMSeg
											If ( cValToChar( aCols[oGet:oBrowse:nAt][nPosHoras] ) + cValToChar( aCols[oGet:oBrowse:nAt][nPosValor] ) ) <> (cValToChar( aColsAnt[nPos][nPosHoras] ) + cValToChar( aColsAnt[nPos][nPosValor] ) )
												cMsg += CRLF + STR0035 // "Houve mudança de quantidade de horas ou valor do lançamento."
												lRet := .F.                                 
											EndIf
											
											If aCols[oGet:oBrowse:nAt][nPosSemana] + aCols[oGet:oBrowse:nAt][nPosCc] <> aColsAnt[nPos][nPosSemana] + aColsAnt[nPos][nPosCc]
												cMsg += CRLF + STR0036 // "Houve mudança de semana ou centro de custo do lançamento."
												lRet := .F.
											EndIf
											
											If nPosItem > 0 .And. nPosClVl > 0 .And. ( aCols[oGet:oBrowse:nAt][nPosItem] + aCols[oGet:oBrowse:nAt][nPosClVl] ) <> ( aColsAnt[nPos][nPosItem] + aColsAnt[nPos][nPosClVl] )
												cMsg += CRLF + STR0037 // "Houve mudança de item contábil ou classe de valor do lançamento."
												lRet := .F.
											EndIf
											
											If aCols[oGet:oBrowse:nAt][nPosDtPg] <> aColsAnt[nPos][nPosDtPg]
												cMsg += CRLF + STR0038 // "Houve mudança de data de pagamento do lançamento."
												lRet := .F.
											EndIf
											
											If !( aCols[oGet:oBrowse:nAt][nPosTipo2] $ aColsAnt[nPos][nPosTipo2] + "*R" )
												cMsg += CRLF + STR0039 // "Houve mudança de origem do lançamento."
												lRet := .F.
											EndIf
										EndIf
									ElseIf !aCols[oGet:oBrowse:nAt][nPosDel] .AND. (!aCols[oGet:oBrowse:nAt][nPosTipo2] $ 'R')
										cMsg += CRLF + STR0040 // "Foram incluídos ou excluidos lançamentos de adiantamento."
										lRet := .F.
									EndIf
								EndIf
							Else
								cMsg += CRLF + STR0041 // "Lancamentos de adiantamento foram excluidos, incluidos ou modificados pelo usuário."
								lRet := .F.
							EndIf
						Endif	
					Else
						If Upper(Alltrim(FunName())) $ "GPEA100/GPEM170"	//?-Lancamento por Verba / Geracao de Verbas
							cVerba   := SRV->RV_COD
						ElseIf Upper(Alltrim(FunName())) == "GPEM160"	//?-Cancelamento de Calculo
							cVerba   := SRC->RC_PD
						EndIf
						
						If Upper(AllTrim(PosSrv(cVerba,Sra->Ra_Filial,"RV_ADIANTA"))) == "S" .Or. ;
												cVerba $ (	PosSrv("006", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("007", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("008", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("009", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("010", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("011", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("012", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("059", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. )+"/"+;
															PosSrv("546", Sra->Ra_Filial, "RV_COD", RetOrdem("SRV","RV_FILIAL+RV_CODFOL"), .F. ) )
							lRet := .F.
						EndIf
					EndIf
					
					RestArea(aSRVArea)
					RestArea(aSRCArea)
				EndIf
			EndIf
		Else
			If ( (!Empty( (&cCampo) ) .And. Date() >= (&cCampo)) .And. (Empty( (&cCampo2) ) .OR. (!Empty( (&cCampo2) ) .And. Date() <= (&cCampo2)) ) ) .And. (!(cCodUser $ RG3->RG3_USER1 + "/" + RG3->RG3_USER2 + "/" + RG3->RG3_USER5 + "/" + RG3->RG3_USER6) .Or. lPortal)
				lRet := .F.
			EndIf	
		EndIf

		If !lRet
			cMsg := If( !Empty(cMsg), CRLF + STR0042 + cMsg, "" ) // "Detalhes: "
			If lAviso
				cAviso  :=	Iif(cTpAviso=="1",	STR0015, ;	//"Os lançamentos/calculos estão bloqueados para este período! Contate o responsável do RH!"
							Iif(cTpAviso=="2",	STR0029, ;	//"Existem filiais com restrição de cálculo no intervalo selecionado!"
							Iif(cTpAviso=="3",	STR0030, ;	//"As verbas referente a Adiantamento estão bloqueadas para alteração! Contate o responsável do RH!"
												STR0031 )))	//"Existem, no intervalo selecionado, filiais com restrição de verbas de Adiantamento!"

				Aviso(STR0007,cAviso+cMsg,{STR0008},3,FunDesc())  //"ATENCAO"###"Lançamentos Bloqueados! Contate o Administrador do RH!"###"Ok"
			EndIf
		EndIf
	EndIf
	RG3->(DbSkip())
EndDo

RESTAREA( aOld )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fValidBloqRes³ Autor ³ Equipe RH          ³ Data ³09/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar o Acesso dos Usuarios no calculo da    ³±±
±±³          ³ rescisao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fValidBloqres(c_Filial,dDataRef,cTipoVld)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³c_Filial = Filial que esta sendo processada                 ³±±
±±³          ³dDataRef = Data de Referencia                               ³±±
±±³          ³cTipoVld = Tipo - (1)Exclusao /(2)Calculo                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fValidBloqRes( c_Filial, dDataRef, cTipoVld )

Local aOld     := GETAREA()
Local lRet     := .T.
Local cCodUser := RetCodUsr()
Local cAviso   := ""
Local cSisFil
Local cMesAno

DEFAULT dDataRef := dDataBase
DEFAULT c_Filial := cFilAnt
DEFAULT cTipoVld := "2"

If !SX2->(dbSeek( "RG3" ))
	Return( lRet )
EndIf

cSisFil := xFilial( "RG3" )
cMesAno := MesAno( dDataRef )
RG3->(dbSetOrder( 2 ))

//Indice 2 - RG3_FILIAL + RG3_EMP + RG3_PERIOD + RG3_SEMANA + RG3_FIL + RG3_TIPO + DTOS(RG3_DTINI)  
If RG3->(dbSeek( cSisFil + cEmpAnt + cMesAno + "  " + c_Filial+ "1"))
    While RG3->( !Eof() .And. RG3_FILIAL + RG3_EMP + RG3_FIL + RG3_PERIOD + RG3_SEMANA + RG3_TIPO == cSisFil + cEmpAnt + c_Filial + cMesAno + "  " + "1" )
		If Dtos(dDataRef) >= Dtos(RG3->RG3_DTINI) .And. Dtos(dDataRef) <= Dtos(RG3->RG3_DTFIM) .And. !( cCodUser $ RG3->RG3_USER3 + "/" + RG3->RG3_USER4 )
		    cAviso := Iif(cTipoVld=="1",STR0048,; //Exclusão bloqueada pelo administrador para o período: 99/99/9999 a 99/99/9999
		                                 STR0049)  //"Cálculo bloqueado pelo administrador para o período: 99/99/9999 a 99/99/9999
	        cAviso := cAviso + Dtoc(RG3->RG3_DTINI) + " a " + Dtoc(RG3->RG3_DTFIM) 
		    lRet := .F.
			Aviso("",cAviso,{STR0008},3)  	
            Exit
		EndIf 
   		RG3->( dbSkip() )
	EndDo
EndIf
RESTAREA( aOld )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fValidTravaRes³ Autor ³ Equipe RH         ³ Data ³09/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar o Acesso dos Usuarios no calculo da    ³±±
±±³          ³ rescisao coletiva                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fValidTravaRes(c_Filial,dDataRef,cTipoVld,lAviso)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³c_Filial = Filial que esta sendo processada                 ³±±
±±³          ³dDataRef = Data de Referencia                               ³±±
±±³          ³cTipoVld = Tipo - (1)Exclusao /(2)Calculo                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fValidTravaRes( c_Filial, dDataRef, cTipoVld, lAviso)

Local aOld     := GETAREA()
Local lRet     := .T.
Local cCodUser := RetCodUsr()
Local cAviso   := ""
Local cSisFil
Local cMesAno

DEFAULT dDataRef := dDataBase
DEFAULT c_Filial := cFilAnt
DEFAULT cTipoVld := "2"                                    
DEFAULT lAviso := .F.                                    

If !SX2->(dbSeek( "RG3" ))
	Return( lRet )
EndIf

cSisFil := xFilial( "RG3" )
cMesAno := MesAno( dDataRef )
RG3->(dbSetOrder( 2 ))

//Indice 2 - RG3_FILIAL + RG3_EMP + RG3_PERIOD + RG3_SEMANA + RG3_FIL + RG3_TIPO + DTOS(RG3_DTINI)
If RG3->(dbSeek( cSisFil + cEmpAnt + cMesAno + "  " + c_Filial+ "1"))
    While RG3->( !Eof() .And. RG3_FILIAL + RG3_EMP + RG3_FIL + RG3_PERIOD + RG3_SEMANA + RG3_TIPO == cSisFil + cEmpAnt + c_Filial + cMesAno + "  " + "1" )
		If Dtos(dDataRef) >= Dtos(RG3->RG3_DTINI) .And. Dtos(dDataRef) <= Dtos(RG3->RG3_DTFIM) .And. !( cCodUser $ RG3->RG3_USER3 + "/" + RG3->RG3_USER4 )
		    cAviso := Iif(cTipoVld=="1",STR0048,; //Exclusão bloqueada pelo administrador para o período: 99/99/9999 a 99/99/9999
		                                 STR0049)  //"Cálculo bloqueado pelo administrador para o período: 99/99/9999 a 99/99/9999
	        cAviso := cAviso + Dtoc(RG3->RG3_DTINI) + " a " + Dtoc(RG3->RG3_DTFIM) 
		    lRet := .F.
			If lAviso 
		        Aviso("",cAviso,{STR0008},3)  	
		        Exit
		    EndIf
		EndIf 
   		RG3->( dbSkip() )
	EndDo
EndIf
RESTAREA( aOld )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fVldAltPon³ Autor ³ Ademar Fernandes     ³ Data ³14/12/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validar Alteracao de Verbas vindas do SIGAPON  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fVldAltPon( cTpAviso )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTpAviso = Define a Mensagem que Sera Retornada ao Usuario ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fVldAltPon( cTpAviso )

Local cAviso   := ""

DEFAULT cTpAviso := "1"

cAviso := Iif( cTpAviso == "1",	STR0032, ;	//"As verbas vindas do SIGAPON estão bloqueadas para alteração! Contate o responsável do RH!"
								STR0033 )	//"Existem, no intervalo selecionado, filiais com restrição de verbas vindas do SIGAPON!"

Aviso(STR0007,cAviso,{STR0008},3,FunDesc())  //"ATENÇÃO !"###"Lançamentos vindos do SIGAPON estão Bloqueados! Contate o Administrador do RH!"###"Ok"

Return
                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fBloqRes    ³ Autor ³Equipe da Folha     ³ Data ³ 18/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa conteudo de campos no acols - na inclusao de registro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBloqRes()
Local nPosFil	:= GdFieldPos( "RG3_FIL" )
Local nPosPer	:= GdFieldPos( "RG3_PERIOD" )
Local nPosDtIni := GdFieldPos( "RG3_DTINI" )
Local nPosDtFim := GdFieldPos( "RG3_DTFIM" )                 
Local nPos      

If Empty(oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosFil]) 
	If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosFil]}) ) > 0
		oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosDFil] := aFils[nPos,3]
	EndIf    
	oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosPer]:= Right(cPeriodo,2) + Left(cPeriodo,4)	
	oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosDtIni]:= Ctod("//")
	oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosDtFim]:= Ctod("//")
	oGetPaiR:Refresh()
EndIf            
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fDFilial    ³ Autor ³Equipe da Folha     ³ Data ³ 18/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche o nome da filial                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fDFilial()
Local nPosFil	:= GdFieldPos( "RG3_FIL" )
Local nPosDFil	:= GdFieldPos( "RG3_DFIL" )
Local nPos 

If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosFil]}) ) > 0
	oGetPaiR:aCols[oGetPaiR:oBrowse:nAt, nPosDFil] := aFils[nPos,3]
EndIf
Return(.T.)
                   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fIntData	³ Autor ³ Equipe RH Inovacao   	³ Data ³ 07/18/13 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica intervalo de datas   			                  ³±±
±±|          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION fIntData() 
Local cReadVar	:= ReadVar()
Local lRet      := .T.
Local nColDtIni := aScan(If(!lPonto,aRGdAltPai,aPGdAltPai) ,{|x| Alltrim(upper(x))== "RG3_DTINI"})
Local nColDtFim := aScan(If(!lPonto,aRGdAltPai,aPGdAltPai) ,{|x| Alltrim(upper(x))== "RG3_DTFIM"})
Local nX  
Local dDtFim	:= Ctod("")
Local dDtIni	:= Ctod("")

//Verificacao: se o tipo nao for Data, significa que esta na tela de replicacao 
If ValType(aCols[n,nColDtIni])=="D"
	dDtIni	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTINI",&(ReadVar()),If (nColDtIni > 0,aCols[n,nColDtIni],""))
	dDtFim	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTFIM",&(ReadVar()),If (nColDtFim > 0,aCols[n,nColDtFim],""))
	
	If !Empty(dDtFim) .And. ( dDtFim < dDtIni )
	   	Help(" ",1,"DATA2INVAL") 
		lRet := .F. 
	EndIf	 
EndIf
Return(lRet) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAjustaSX3 ³ Autor ³ Equipe Inovacao RH   ³ Data ³ 08.07.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajuste no SX3.        									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAjustaSX3()
Local aSaveArea		:= GetArea()
Local cX3_Valid		:= "NaoVazio() .And. fIntData()"
Local cX3_FValid		:= "Vazio() .or. fIntData()"
Local aHelp			:= {}

dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(dbSeek("RG3_DTINI"))
	If Alltrim(SX3->X3_VALID) <> cX3_Valid
		RecLock("SX3",.F.)
		SX3->X3_VALID := cX3_Valid
		MsUnlock()
	EndIf
EndIf
If SX3->(dbSeek("RG3_DTFIM"))
	If Alltrim(SX3->X3_VALID) <> cX3_FValid
		RecLock("SX3",.F.)
		SX3->X3_VALID := cX3_FValid
		MsUnlock()
	EndIf
EndIf

aHelp	:= {}
aAdd(aHelp, 'Os campos "Filial" e "Data Inicial"' )
aAdd(aHelp, 'são de preenchimento obrigatório.  ' )
PutSX1Help( "P"+'GPA710NOFILDT', aHelp, aHelp, aHelp, .T. )

aHelp	:= {}
aAdd(aHelp, 'Preencha os campos "Filial" e "Data' )
aAdd(aHelp, 'Inicial" com a filial de bloqueio e' )
aAdd(aHelp, 'a data de início do bloqueio.      ' )
PutSX1Help( "S"+'GPA710NOFILDT', aHelp, aHelp, aHelp, .T. )

aHelp	:= {}
aAdd(aHelp, 'Já existe registro com a mesma     ' )
aAdd(aHelp, 'chave "Filial" + "Data Inicial".   ' )
PutSX1Help( "P"+'GPA710JAEXIST', aHelp, aHelp, aHelp, .T. )	 

aHelp	:= {}
aAdd(aHelp, 'Verifique os campos "Filial" e "Data' )
aAdd(aHelp, 'Inicial" do registro selecionado.  ' )
PutSX1Help( "S"+'GPA710JAEXIST', aHelp, aHelp, aHelp, .T. )

dbSelectArea("SX3")
dbSetOrder(1)
RestArea(aSaveArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GP710Nome ³ Autor ³ Equipe RH            ³ Data ³10/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche o Nome do Usuario.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GP710Nome()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP710PNome( aColsTmp, lAll, cOpcao )

	Local nPosUser1 := 0
	Local nPosUser2 := 0
	Local nPosUser5 := 0
	Local nPosUser6 := 0
	Local nPosNome1 := 0
	Local nPosNome2 := 0
	Local nPosNome5 := 0
	Local nPosNome6 := 0
	
	
	DEFAULT lAll     := .F.
	DEFAULT aColsTmp := aCols
                                 
	nPosUser1 := GdFieldPos( "RG3_USER1"  , aPHeadPai )
	nPosUser2 := GdFieldPos( "RG3_USER2"  , aPHeadPai )
	nPosUser5 := GdFieldPos( "RG3_USER5"  , aPHeadPai )
	nPosUser6 := GdFieldPos( "RG3_USER6"  , aPHeadPai )
	nPosNome1 := GdFieldPos( "RG3_NUSER1" , aPHeadPai )
	nPosNome2 := GdFieldPos( "RG3_NUSER2" , aPHeadPai )
	nPosNome5 := GdFieldPos( "RG3_NUSER5" , aPHeadPai )
	nPosNome6 := GdFieldPos( "RG3_NUSER6" , aPHeadPai )

	If lAll
		Aeval(aColsTmp,{|x| x[nPosNome1] := UsrRetName( x[nPosUser1] ) })
		Aeval(aColsTmp,{|x| x[nPosNome2] := UsrRetName( x[nPosUser2] ) })
		Aeval(aColsTmp,{|x| x[nPosNome5] := UsrRetName( x[nPosUser5] ) })
		Aeval(aColsTmp,{|x| x[nPosNome6] := UsrRetName( x[nPosUser6] ) })
	Else
		If cOpcao <> Nil
			If cOpcao == "1"
				If !Empty( M->RG3_USER1 )
					aColsTmp[n,nPosNome1] := UsrRetName( M->RG3_USER1 )
				Else
					aColsTmp[n,nPosNome1] := " "
				EndIf
			ElseIf cOpcao == "2"
				If !Empty( M->RG3_USER2 )
					aColsTmp[n,nPosNome2] := UsrRetName( M->RG3_USER2 )
				Else
					aColsTmp[n,nPosNome2] := " "
				EndIf
			ElseIf cOpcao == "5"
				If !Empty( M->RG3_USER5 )
					aColsTmp[n,nPosNome5] := UsrRetName( M->RG3_USER5 )
				Else
					aColsTmp[n,nPosNome5] := " "
				EndIf
			ElseIf cOpcao == "6"
				If !Empty( M->RG3_USER6 )
					aColsTmp[n,nPosNome6] := UsrRetName( M->RG3_USER6 )
				Else
					aColsTmp[n,nPosNome6] := " "
				EndIf
			EndIf
		EndIf
	EndIf

	Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxRGrava³ Autor ³ Equipe RH            ³ Data ³16/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos Registros do aCols na Tabela XXX.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxRGrava( cAlias,cFil,aRVirtual,aRRegAlteraR,nOpc )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aRVirtual   = Array com campos virtuais                     ³±±
±±³          ³aRRegAltera = Array com campos a serem alterados            ³±±
±±³          ³nOpc       = Numero da opcao selecionada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxPGrava( cAlias , cFil , aPVirtual , aPRegAltera , nOpc )

Local aHeaderAux := Aclone( oGetPaiP:aHeader )
Local aColsAux   := Aclone( oGetPaiP:aCols )
Local aColsAnt   := Aclone( aPColAntPai )
Local cPrefixo   := ( PrefixoCpo( cAlias ) + "_" )
Local cCampo     := ""
Local lTudoIgual := .F.
Local nX         := 0
Local nY         := 0
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nLenAlt    := Len( aPRegAltera	)
Local nPosDel    := GdFieldPos( "GDDELETED" , aHeaderAux)
Local nPosDatarq

nLenCols := Len( aColsAux )

Begin Transaction

	If nOpc == 5  //Exclusao
		DelRecnos( cAlias , @aPRegAltera )
		( cAlias )->( EvalTrigger() )
	Else //Inclusao ou Alteracao
		If !fCompArray( aColsAux , aColsAnt )
	
			If nLenAlt > 0
				For nX := 1 To nLenAlt
					lTudoIgual := fCompArray( aColsAux[ nX ] , aColsAnt[nX] )
					If lTudoIgual .and. !( aColsAux[nX,nPosDel] )
						Loop
					EndIf
					( cAlias )->( dbGoto( aPRegAltera[nX] ) )
					( cAlias )->( RecLock( cAlias , .F. , .T. ) )
					If ( aColsAux[nX,nPosDel] )
						(cAlias)->( dbDelete() )
					Else
						(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
						(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
						(cAlias)->(&(cPrefixo+"FIL"))    := cFil
						(cAlias)->(&(cPrefixo+"EMP"))    := cEmpAnt
						(cAlias)->(&(cPrefixo+"TIPO"))   := "2"
						For nY := 1 To nLenHeader
					
					//Obtem o Campo para Gravacao
							cCampo := aHeaderAux[nY,2]
					
					//Nao Grava Campo Virtual
							If aScan(aPVirtual,cCampo) # 0
								Loop
							EndIf
					
							(cAlias)->( &cCampo ) := aColsAux[nX,nY]
					
						Next nY
					EndIf
			
			//Destrava o Registro
					( cAlias )->( MsUnLock() )
				Next nX
		
				If ( nLenCols > nLenAlt ) // Se Trata de Inclusao de Itens
					fAuxPGrInc( cAlias , cPrefixo , cFil , aPVirtual , ( nLenAlt + 1 ) )
				EndIf
			Else
				fAuxPGrInc( cAlias , cPrefixo , cFil , aPVirtual , 1 )
			EndIf
	
			( cAlias )->( EvalTrigger() )
		EndIf

	EndIf

End Transaction

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAuxPGrInc³ Autor ³ Equipe RH            ³ Data ³16/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Auxiliar p/ Gravacao dos Registros do aCols na Tabela XXX. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAuxPGrInc( cAlias,cPrefixo,cFil,aRVirtual,nIniciar )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias     = Alias da tabela p/ gravacao                    ³±±
±±³          ³cPrefixo   = Prefixo da tabela a ser gravada                ³±±
±±³          ³cFil       = Filial atual                                   ³±±
±±³          ³aRVirtual  = Array com campos virtuais                      ³±±
±±³          ³nIniciar   = Posicao inicial do aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fAuxPGrInc( cAlias , cPrefixo , cFil , aPVirtual , nIniciar )

Local aHeaderAux := Aclone( oGetPaiP:aHeader )
Local aColsAux   := Aclone( oGetPaiP:aCols )
Local cCampo     := ""
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nPosDel    := GdFieldPos( "GDDELETED", aHeaderAux )
Local nX         := 0
Local nY         := 0
Local nPosDatarq

For nX := nIniciar To nLenCols

	If !( aColsAux[nX,nPosDel] )
		(cAlias)->( RecLock(cAlias,.T.) )
		(cAlias)->(&(cPrefixo+"FILIAL")) := cSis
		(cAlias)->(&(cPrefixo+"CODIGO")) := cEmpAnt
		(cAlias)->(&(cPrefixo+"EMP"))    := cEmpAnt
		(cAlias)->(&(cPrefixo+"TIPO"))   := "2"
		For nY := 1 To nLenHeader
	
	//Obtem o Campo para Gravacao
			cCampo := aHeaderAux[nY,2]
	
	//Nao Grava Campo Virtual
			If cCampo # (cPrefixo+"FIL") .And. (aScan(aPVirtual,cCampo) # 0 .Or. cCampo $ (cPrefixo+"FILIAL" + "*" + cPrefixo+"CODIGO" + "*" + cPrefixo+"EMP" + "*" + cPrefixo+"TIPO"))
				Loop
			EndIf
	
			(cAlias)->( &cCampo ) := aColsAux[nX,nY]
	
		Next nY
//Destrava o Registro
		( cAlias )->( MsUnLock() )
	EndIf

Next nX

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fBloqRes    ³ Autor ³Equipe da Folha     ³ Data ³ 18/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa conteudo de campos no acols - na inclusao de registro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBloqPon()
Local nPosFil	:= GdFieldPos( "RG3_FIL" )
//Local nPosPer	:= GdFieldPos( "RG3_PERIOD" )
Local nPosDtIni := GdFieldPos( "RG3_DTINI" )
Local nPosDtFim := GdFieldPos( "RG3_DTFIM" )
Local nPos

If Empty(oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosFil])
	If ( nPos := Ascan(aFils,{|x| x[1] + x[2] == cEmpAnt + oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosFil]}) ) > 0
		oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosDFil] := aFils[nPos,3]
	EndIf
//oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosPer]:= Right(cPeriodo,2) + Left(cPeriodo,4)	
	oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosDtIni]:= Ctod("//")
	oGetPaiP:aCols[oGetPaiP:oBrowse:nAt, nPosDtFim]:= Ctod("//")
	oGetPaiP:Refresh()
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPA710RLinOk³ Autor ³ Equipe RH           ³ Data ³21/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da Linha Digitada no aCols.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GPA710RLinOk                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA710Manu                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPA710PLinOk(nLin)
Local lRet      := .T.
Local nColFil   := aScan(aPHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_FIL"})
Local nColDtIni := aScan(aPHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_DTINI"})
Local nColDtFim := aScan(aPHeadPai ,{|x| Alltrim(upper(x[2]))== "RG3_DTFIM"})
Local nX
Local cReadVar	:= ReadVar()
Local cFilP		:= Space(FWGETTAMFILIAL)
Local dDtFim	:= Ctod("")
Local dDtIni	:= Ctod("")
Local nPosDel   := GdFieldPos( "GDDELETED" , aPHeadPai)
Local aColsDiff	:= {}

//Verificacao: se o tipo nao for Data, significa que esta na tela de replicacao 
If nColDtIni > 0 .And. ValType(aCols[n,nColDtIni])=="D"
	dDtIni	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTINI",&(ReadVar()),If (nColDtIni > 0	,aCols[n,nColDtIni],""))
	dDtFim	:= If( AllTrim(substr(cReadVar,4))== "RG3_DTFIM",&(ReadVar()),If (nColDtFim > 0	,aCols[n,nColDtFim],""))
	cFilP	:= If( AllTrim(substr(cReadVar,4))== "RG3_FIL"	,&(ReadVar()),If (nColFil > 0	,aCols[n,nColFil],""))

	If !aCols[n,nPosDel] 
		
		aColsDiff := aClone(aCols)
		aDel(aColsDiff, n)
		aSize(aColsDiff, Len(aColsDiff)-1)
		
		If Empty(cFilP) .Or. Empty(dDtIni) 
			Help(" ",1,"GPA710NOFILDT")
			lRet := .F.
			Return( lRet )
		EndIf
		
		If !Empty(dDtFim) .And. ( dDtFim < dDtIni )
			Help(" ",1,"DATA2INVAL")
			lRet := .F.
			Return( lRet )
		EndIf
		
		If (nPFilDtI := aScan(aColsDiff, {|x| x[nColFil] + DToS(x[nColDtIni]) == cFilP + DToS(dDtIni)})) > 0 
			Help(" ",1,"GPA710JAEXIST")
			lRet := .F.
			Return( lRet )
		EndIf
	EndIf
Else
	If Len(aCols ) > 0
		nX :=aScan( aCols, { |x|  x[nColFil] == GDFieldGet('RG3_FIL') .And.  Dtos(GDFieldGet('RG3_DTINI')) >= Dtos(x[nColDtIni]) .And. Dtos(GDFieldGet('RG3_DTINI')) <= Dtos(x[nColDtFim])})
		If nX<>0 .And. nX < n //achou
			MsgAlert(STR0050 + Dtoc(GDFieldGet('RG3_DTINI')))//"Data inicial já cadastrada:
			lRet :=  .F.
		Else
			nX := aScan( aCols, { |x|  x[nColFil] == GDFieldGet('RG3_FIL') .And.  Dtos(GDFieldGet('RG3_DTFIM')) >= Dtos(x[nColDtIni]) .And. Dtos(GDFieldGet('RG3_DTFIM')) <= Dtos(x[nColDtFim])})
			If nX <>0 .And. nX  < n //achou
				MsgAlert(STR0050 + Dtoc(GDFieldGet('RG3_DTFIM')))//"Data inicial já cadastrada:
				lRet :=  .F.
			EndIf
		EndIf
	EndIf
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fGdFldPos    ³ Autor ³Equipe da Folha     ³ Data ³ 09/02/17³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGdFldPos(cCampo,nSel)
Local nPos		:= 0

If nSel == 1	
	nPos := GdFieldPos( cCampo , aHeadPai )
ElseIf nSel == 2
	nPos := GdFieldPos( cCampo , aRHeadPai )
Else
	nPos := GdFieldPos( cCampo , aPHeadPai )
EndIf

Return(nPos)

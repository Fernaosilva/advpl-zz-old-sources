#include "Protheus.ch"
#include "CSAA100.CH"
#include "fwadaptereai.ch"

/*/                                                  									
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡…o    ³ CSAA100    ³Autor  ³ Cristina Ogura        ³ Data ³ 25/07/2001  º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºDescri‡…o ³ Cadastramento dos Departamentos de uma empresa                  º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºParametros³ Nenhum                                                          º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºProgramador ³ Data     ³ BOPS ³  Motivo da Alteracao                        º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±³Luiz Gustavo|28/12/2006|------|Inclusao da funcao MenuDef() pra versao 9.12 ³±± 
±±³Eduardo Ju  ³10/03/2008³------³Atualizacao SX3-SQB para SigaOrg.     	   ³±± 
±±³Leandro Dr  ³04/08/2008³151271³Atualizacao SX3/SIX-SQB.                     ³±± 
±±³Ademar Jr.  |30/09/2008|154179|Ajuste das funcoes:                          ³±±
±±³            ³          ³      ³-CS100Dele-criado valid pelo SQB->QB_DEPSUP  ³±±
±±³            ³          ³      ³-AcertSX3 -alterado X3_Valid do QB_FILRESP   ³±±         	
±±³Valdeci Jr  ³10/10/2008³154688³ Prevencao para nao inserir chave duplicada  ³±±  
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºProgramador ³ Data     ³ FNC     ³Motivo da Alteracao                       º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±³Valdeci Jr  ³02/12/2008³82462008 ³Ajuste no dicionario para exibicao do     ³±±
±±³            ³          ³         ³do campo centro custo e func. correto     ³±±
±±³            ³          ³         ³ajuste SXB para concertar SM0             ³±±
±±³Valdeci Jr  ³19/02/2009³40162009 ³Corrige a area de trabalho em sqb antes da³±±
±±³            ³          ³         ³gravacao pois a consulta para o campo     ³±±
±±³            ³          ³         ³depto superior estava desposicionando SQB ³±±
±±³Valdeci Jr  ³19/02/2009³42232009 ³Corrigido a funcao de gravacao dos depart.³±±
±±³            ³          ³         ³agora, gravado 'manualmente' o campo      ³±±
±±³            ³          ³         ³QB_FILIAL, gravando a filial no caso de a ³±±
±±³            ³          ³         ³tabela estar em modo exclusivo.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson D.C.³19/10/2009³238712010³Ajuste para Nova Interface 11             ³±±  
±±³      	   ³          ³         ³Projeto Versao 11.5                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia C.  ³02/06/2011³000012940³Readequacao das telas para	diversas      ³±±  
±±³      	   ³          ³    /2011³resolucoes.		                       		³±± 
±±³Luciana S.  ³04/08/2011³000019055³Ajuste na numeracao automatica do campo   	³±±  
±±³ Gustavo M. ³12/09/2011³234312011³Ajuste na funcao fDelDeptoVisao para veri 	³±±
±±³            ³          ³			³ficar se o depto esta sendo utilizado.	   	³±±
±±³            ³          ³         ³Inclusao da funcao AcertSX1()para modifi  	³±±
±±³            ³          ³         ³car a mensagem avisando que o depto esta  	³±±
±±³            ³          ³         ³em uso.								   			³±±
±±³Leandro Dr. ³07/03/2012³   TEOASG³Ajuste no relacionamento de SQB com RBS,  	³±±  
±±³      	      ³          ³         ³regiao em uso no SQB nao pode ser excluida³±± 
±±³      	      ³          ³         ³mas o departamento pode.                  ³±±
±±³Gustavo M.  ³04/02/2013³   TGLUPE³Ajuste para validar campos filial e mat   	³±±  
±±³      	      ³          ³         ³responsaveis.							   		³±±  
±±³Adilson     ³03/04/2013³   TGYTXE³Ajuste no conteudo de aRotina para verificar³±±  
±±³Silva       ³          ³         ³a disponibilidade da funcao Csa100Atu.     	³±±  
±±³Adilson S.  ³04/04/2013³   TGYTXE³Inclusao de dbSelectArea no RDK em MenuDef.	³±±  
±±³Adilson     ³09/04/2013³   TGYTXE³Transferido dbSelectArea do Menudef para o 	³±±  
±±³Silva       ³          ³         ³inicio da rotina, para antes do mBrowse.   	³±±  
±±³Allyson M.  ³24/07/2013³   THNVUG³Ajuste na validacao do campo QB_FILRESP   	³±±
±±³Sidney O.   ³27/09/2013³   184301³Criacao da Mensagem Unica de Departamentos 	³±±
±±³Nivia F     ³17/10/2013³PRJ.M_RH001³Inclusao do Centro de Custo na inclusao da³±± 
±±³            ³        ³ 001851      ³folha.                                    ³±±
±±³Renan Borges³05/01/2016³		TTZSSA³Criação do ponto de entrada CSAA100VLD  ³±±
±±³     	   ³          ³       	  ³para que seja possivel realizar valida- ³±±
±±³     	   ³          ³           ³ções customizadas nos dados do cadastro.³±±
±±³Joao Balbino³18/05/2016³		TVCXH2³Criação das funções CrgKeyini e VldDepSup  ³±±
±±³     	   ³          ³       	  ³para que tratar alteração e exclusão de ³±±
±±³     	   ³          ³           ³departamentos que possuam solicitações  ³±±
±±³     	   ³          ³           ³em aberto e carga dp campo QB_KEYINI    ³±±
±±³Allyson M   ³18/05/2016³		TUVDQM³Ajuste p/ consulta padrao da matricula  ³±±
±±³     	   ³          ³       	  ³responsavel 							   ³±±
±±³Eduardo K.  ³17/05/2017³MPRIMESP-10147³Ajuste para permitir alterar resp. do³±±
±±³     	   ³          ³       	     ³departamento quando o mesmo não tem  ³±±
±±³     	   ³          ³       	     ³solicitações pendentes.			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CSAA100(nOpcAuto , aRotinaNew, aRotAuto, nOpc )
	Local cFiltra			//Variavel para filtro
	Local aIndFil	:= {}	//Variavel Para Filtro
	Local nPos

	Local nX

	Private aSQBVirtual := {}
	Private aSQBVisual  := {}
	Private aSQBHeader  := {}
	Private aSQBFields  := {}
	Private aSQBAltera  := {}
	Private aSQBNotAlt  := {}
	Private cBkpFilAnt	:= cFilAnt

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o³
	//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
	If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
       cGsPubl := "3"
	EndIf

	Private bFiltraBrw := {|| Nil}		//Variavel para Filtro
	Private cCadastro  := OemToAnsi(STR0001)	//"Departamento"	
	Private aRotina    := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
	
	Private lExecAuto  	:= ( aRotAuto <> Nil  .And. nOpc <> Nil )
	
	AcertSX3() //Atualizacao do SX3 - SIGAORG
	AcertSIX() //Atualizacao do SIX - SIGAORG
	AcertSX7() //Atualizacao dos Gatilhos 
	AcertSXB() //Atualizacao da consulta padrao
	AcertSX1() //Atualizacao da mensagem de depto existente 
	AcertSx9() //Atualizacao dos relacionamento
	CrgKeyini()// Faz carga incial do campo QB_KEYINI

//

    // Verifica Existencia do Campo RDK_STATUS para Liberar a Funcao Csa100Atu
    dbSelectArea("RDK")
    If RDK->(FieldPos( "RDK_STATUS" )) = 0
    	If ( nPos := Ascan(aRotina,{|x| Upper(x[2])=="CSA100ATU"}) ) > 0
	    	aDel(aRotina , nPos)
			aSize(aRotina,Len(aRotina)-1)
        EndIf
    EndIf
//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SQB")
	dbSetOrder(1)

If lExecAuto
	aSQBHeader := SQB->( GdMontaHeader( NIL , @aSQBVirtual , @aSQBVisual , NIL , {"SQB_FILIAL"}, , .T. ) )

	For nX := 1 To Len( aSQBHeader )
		//If ( nOpc == 3 .OR. nOpc == 4 )
			nPos := aScan(aRotAuto, {|x| x[1] == aSQBHeader[ nX ][ 02 ] })
			If nPos > 0
				&( "M->"+aSQBHeader[ nX , 02 ] ) := CriaVar( aSQBHeader[ nX , 02 ] )
				&( "M->"+aSQBHeader[ nX , 02 ] ) := aRotAuto[ nPos ][2]
				aAdd( aSQBFields , aSQBHeader[ nX , 02 ] )
			EndIf
		//ElseIf ( nOpc == 5 )
		//EndIf
	Next nX

	MBrowseAuto(nOpc,aRotAuto,"SQB")
Else	
	cFiltra 	:= CHKRH(FunName(),"SQB","1")
	bFiltraBrw	:= {|| FilBrowse("SQB",@aIndFil,@cFiltra) }

	Eval(bFiltraBrw)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SQB")
	dbGoTop()
	
	MBrowse(6, 1,22,75,"SQB")
	         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SQB",aIndFil)
EndIf

cFilAnt := cBkpFilAnt

dbSelectArea("SQB")
dbSetOrder(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Csa100Rot ³ Autor ³ Cristina Ogura       ³ Data ³ 25.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Opcao de exclusao dos departamentos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias                                              ³±±
±±³          ³ ExpN1 : Registro                                           ³±±
±±³          ³ ExpN2 : Opcao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAa100       ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CSA100Rot(cAlias, nReg, nOpc)
	Local lConfirma
	//Local aAC:= { STR0007,STR0008 } 	//"Abandona"###"Confirma"
	Local lAchou :=.F.
	Local aPosEnch:={}
	Local aAreaSQB := {}
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjCoords 	:= {}
	Local aObjSize		:= {}	
	Local nLenSX8  		:= GetSX8Len()
	Private oEnSQB 
	
If lExecAuto
	aAreaSQB := getArea()
	lConfirma := .T.
Else 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0]
	
	dbSelectArea(cAlias)
	dbSetOrder(1)
	
	RegToMemory(cAlias, (nOpc == 3))

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
                 
	oEnSQB	:= MsmGet():New(	cAlias		,;
								nReg		,;
								nOpc		,;
								NIL			,;
								NIL			,;
								NIL			,;
								NIL,; //aRdmFields	,;
								aObjSize[1],;
								NIL,; //aRdmAltera	,;
								NIL			,;
								NIL			,;
								NIL			,;
								oDlg		,;
								NIL			,;
								.F.			,;
								NIL			,;
								.F.			 ;
							)
	
	//Grava a area corrente para o possivel desposicionamento
	//que ocorre atraves da consulta padrao SQB, no campo Dep. Superior
	aAreaSQB := getArea()
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(oEnSQB:aGets, oEnSQB:aTela) .AND. Csa100VldPE() .AND. !ExistKeySqb() .AND. ValFilMat() .And. VldDepSup(), (oDlg:End(), lConfirma := .T.), NIL)}, {|| lConfirma := .F., oDlg:End()}) 
EndIf
	
	If lConfirma == .T.   
	    //Restaura a area corrente eliminando o problema de desposicionamento
	    //por consulta padrao
		restArea(aAreaSqb) 
		
		If nOpc == 5
			Cs100Dele(cAlias, nReg, nOpc)
		Else 
			Cs100Grava(nOpc)
		Endif
	Else
		//Acionou o botao cancelar apos ter solicitado uma inclusao
		If __lSX8
			While ( GetSX8Len() > nLenSX8 )
				RollBackSX8()
			EndDo
		EndIf	  
	EndIf
	
Return                    
                           

/*Static Function BtnOkClick
	Local lTudoOk := EnchoTudOk( oEndRd0 )
Return 
*/


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs100Grava³ Autor ³ Cristina Ogura        ³ Data ³ 25.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleta todos os registros referentes ao departamento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Cs100Dele                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cs100Grava(nOpcX)
	Local nCount
	Local nX
	Local nPos
	Local aDeptos
    Local lKeyIni := SQB->(FieldPos("QB_KEYINI")) > 0
    Local lIntegDef  :=  FindFunction("GETROTINTEG") .And. FindFunction("FWHASEAI") .And. FWHasEAI("CSAA100",.T.,,.T.)

	Local aDadosAuto 		:= {}		// Array com os dados a serem enviados pela MsExecAuto() para gravacao automatica
	Private lMsHelpAuto 	:= .f.	// Determina se as mensagens de help devem ser direcionadas para o arq. de log
	Private lMsErroAuto 	:= .f.	// Determina se houve alguma inconsistencia na execucao da rotina em relacao aos


	ConfirmSX8()
	If nOpcx == 3 .OR. nOpcx == 4
		RecLock("SQB", Iif(nOpcx == 3, .T., .F.))
		
		For nCount := 1 To SQB->(FCount()) 
			//Grava o campo filial 'manualmente' para quando a tabela estiver
			//exclusiva, a filial seja gravada corretamente
			If ( FieldName(nCount) == "QB_FILIAL" ) 
				SQB->QB_FILIAL := xFilial("SQB")
			Else
				If lExecAuto
					nPos := aScan(aSQBFields, {|x| x ==  FieldName(nCount) })
					If nPos > 0					
						//SQB->(FieldPut(nCount, aSQBHeader[ nPos ][ 2 ] ))
						SQB->(FieldPut(nCount, &( "M->"+aSQBFields[ nPos ] )))
					EndIf
				Else
					SQB->(FieldPut(nCount, GetMemVar( FieldName(nCount) )))
				EndIf
			EndIf
		Next nCount
		
	    MsUnlock() 
	 EndIf
	 // Atualiza Keyini conforme estrutura de departamento.
     aDeptos := fEstrutDepto(cFilAnt)
     cChave := cFilAnt+M->QB_DEPTO
	 nCont := ASCAN(aDeptos,{|x| x[2] + x[1] == cChave} )
	 If lKeyIni .And. nCont > 0 
	 	RecLock("SQB", .F.)
			SQB->QB_KEYINI :=  aDeptos [nCont,5]
		MsUnlock() 
	 EndIF
     
     If lIntegDef
        // chamada da função integdef
        FwIntegDef('CSAA100')
    EndIf

   	UpdRD4Desc(cEmpAnt, SQB->QB_FILIAL, SQB->QB_DEPTO, SQB->QB_DESCRIC, "1")
	ConfirmSX8()
	
	//Alterado em 17/10/2013
	If (cGsPubl == "3") .And.; 						// Gestao Publica
	   (GetMv( "MV_VDFQBCC",, "1" ) == "1")   	// Indica se o Cadastro de Centro de Custo CTT será 1x1 com o Departamento SQB (1-Sim;2-Não).

	   If nOpcx == 3
			aDadosAuto:= {{'CTT_CUSTO' , SQB->QB_DEPTO   , Nil},;	// Especifica qual o Código do Centro de Custo.
			{'CTT_CLASSE', "2"			   , Nil},;	// Especifica a classe do Centro de Custo, 
			{'CTT_NORMAL', "2"			   , Nil},;	// 1-Receita ; 2-Despesa                                       
			{'CTT_DESC01', SQB->QB_DESCRIC , Nil},;	// Indica a Nomenclatura do Centro de Custo
			{'CTT_DTEXIS', CTOD("01/01/11"), Nil}}		// Especifica qual a Data de Início de Existência para CC

			MSExecAuto({|x, y| CTBA030(x, y)},aDadosAuto, 3)
			If lMsErroAuto	
				MostraErro()
			EndIf
	   Endif

	Endif
Return


//
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs100Dele ³ Autor ³ Cristina Ogura        ³ Data ³ 25.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleta todos os registros referentes ao departamento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Cs100Dele                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cs100Dele(cAlias, nReg, nOpc)
	Local cIndCond, cArqNtx
	Local c2IndCond, c2ArqNtx, n2Index
	Local cDepto := SQB->QB_DEPTO
	Local aSQBarea := SQB->(GetArea())
	Local lRet := .T.
	Local lSQ3 := .F.
    
    Local lIntegDef  :=  FindFunction("GETROTINTEG") .And. FindFunction("FWHASEAI") .And. FWHasEAI("CSAA100",.T.,,.T.)
	
		//-- Verifica se o departamento esta em alguma visao 
	IF 	( lRet:= fDelDeptoVisao( xFilial('SQB'), cDepto ) )

	   	//-- Verifica delecao através do SX9
	   	lRet:=  csaa100ChkDel( cAlias , nReg , nOpc, cDepto )                       

   		//-- se permitiu a delecao através do SX9, tenta as relacoes especiais do SQB

		//# Verifica se existe algum Depto Superior com este codigo de avaliacao
		c2IndCond	:= "SQB->QB_FILIAL+SQB->QB_DEPSUP"		
		c2ArqNtx  	:= CriaTrab(NIL,.F.)
		IndRegua("SQB",c2ArqNtx,c2IndCond,,,STR0010)		// "Selecionando Registros..."	
		n2Index := RetIndex("SQB")
			
		#IFNDEF TOP
			dbSetIndex(c2ArqNtx+OrdBagExt())
		#ENDIF                              
		
		dbSetOrder(n2Index+1)               
		If dbSeek(xFilial("SQB")+cDepto)
			Help("",1,"CS100NPODE")		// Nao posso excluir este departamento pois existem cargso ligados a ele"
			lRet := .F.
		EndIf
		
		//# Restaura indices e apaga arquivo temporario
		dbSelectArea("SQB")
		Set Filter To
		RetIndex("SQB")
		dbSetOrder(1)
		FErase (c2ArqNtx+OrdBagExt())
		
		RestArea(aSQBarea)
		
		If lRet
			// Verifica se existe algum calendario/curso com este codigo de avaliacao
			dbSelectArea("SQ3")
			dbSetOrder(1)
			
			cIndCond	:= "SQ3->Q3_FILIAL+SQ3->Q3_DEPTO"		
			cArqNtx  	:= CriaTrab(NIL,.F.)
			IndRegua("SQ3",cArqNtx,cIndCond,,,STR0010)		// "Selecionando Registros..."	
			nIndex := RetIndex("SQ3")
			
			#IFNDEF TOP
				dbSetIndex(cArqNtx+OrdBagExt())
			#ENDIF                              
			
			dbSetOrder(nIndex+1)               
			If dbSeek(xFilial("SQ3")+SQB->QB_DEPTO)
				Help("",1,"CS100NPODE")		// Nao posso excluir este departamento pois existem cargso ligados a ele"
				lRet := .F.
			EndIf
			
			lSQ3 := .T.
		EndIf
		
		If lRet
			Begin Transaction
				dbSelectArea("SQB")
				dbSetOrder(1)
				If dbSeek(xFilial("SQB")+SQB->QB_DEPTO)
					RecLock("SQB",.F.,.T.)
					dbDelete()
					WriteSx2("SQB")
				EndIf	         
			End Transaction
		EndIf
        
        If lIntegDef
			// chamada da função integdef
			FwIntegDef('CSAA100')
		EndIf
		
		If lSQ3
			//# Restaura indices e apaga arquivo temporario
			dbSelectArea("SQ3")
			Set Filter To
			RetIndex("SQ3")
			dbSetOrder(1)
			FErase (cArqNtx+OrdBagExt())
		EndIf  
		
		dbSelectArea("SQB")
		dbSetOrder(1)
  		Else
    	Help("",1,"CS100DEP")		// Nao posso excluir este departamento pois ele consta em outra tabela"
    Endif
Return Nil

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³csaa100ChkDel   ³Autor³Mauricio MR		  ³ Data ³12/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se o Depto Pode ser Deletado  					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Firmais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CSAA100                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³NIL															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Firmais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function csaa100ChkDel( cAlias , nReg , nOpc, cDepto )

Local aArea		:= GetArea()
Local aAreas	:= {}
Local cFilSQB	:= xFilial( "SQB" )
Local lDelOk	:= .T.

//RCL
aAdd( aAreas , Array( 03 ) )
nAreas := Len( aAreas )
aAreas[nAreas,01] := RCL->( GetArea() )
aAreas[nAreas,02] := Array( 2 )
				aAreas[nAreas,02,01] := "RCL_FILIAL"
				aAreas[nAreas,02,02] := "RCL_DEPTO"
aAreas[nAreas,03] := RetOrdem( "RCL" , "RCL_FILIAL+RCL_DEPTO+RCL_POSTO" , .T. )


( cAlias )->( MsGoto( nReg ) )

lDelOk := ChkDelRegs(	cAlias			,;	//01 -> Alias do Arquivo Principal
						nReg			,;	//02 -> Registro do Arquivo Principal
						nOpc			,;	//03 -> Opcao para a AxDeleta
						cFilSQB		,;	//04 -> Filial do Arquivo principal para Delecao
						cDepto			,;	//05 -> Chave do Arquivo Principal para Delecao
						aAreas			,;	//06 -> Array contendo informacoes dos arquivos a serem pesquisados
						NIL 			,;	//07 -> Mensagem para MsgYesNo
						NIL				,;	//08 -> Titulo do Log de Delecao
						NIL				,;	//09 -> Mensagem para o corpo do Log
						.F.				,;	//10 -> Se executa AxDeleta
						.T.				,;	//11 -> Se deve Mostrar o Log
						NIL				,;	//12 -> Array com o Log de Exclusao
						NIL				,;	//13 -> Array com o Titulo do Log
						NIL				,;	//14 -> Bloco para Posicionamento no Arquivo
						NIL				,;	//15 -> Bloco para a Condicao While
						NIL				,;	//16 -> Bloco para Skip/Loop no While
						NIL				,;	//17 -> Verifica os Relacionamentos no SX9
						NIL				,;	//18 -> Alias que nao deverao ser Verificados no SX9
						NIL				,;	//19 -> Se faz uma checagem soft
						lExecAuto       ;  //20 -> Se esta executando rotina automatica
					)


RestArea( aArea )

Return( lDelOk )


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³fDelDeptoVisao  ³Autor³Mauricio MR		  ³ Data ³12/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se o Depto Pode ser Deletado  					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Firmais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CSAA100                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³NIL															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Firmais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fDelDeptoVisao( cFil, cDepto )

Local aSaveArea	:= GetArea() 

#IFDEF TOP	
	Local cTipVis	:= "%RDK.RDK_HIERAR = '1' %" 
	Local cQryRDK	:= ''
	Local cBranco	:= ''
#ELSE  
	Local aRD4Area	:= SQB->(GetArea())
	Local aRDKArea	:= RDK->(GetArea())
	Local cChave	:= ''
#ENDIF

Local lNaoTemDepto := .T.
Local cOrdem	:= "RDK_FILIAL+RDK_HIERAR+RDK_TIPO+RDK_CODIGO"
Local nOrdem	:= 0	

nOrdem			:= RetOrdem(cOrdem)	
cOrdem	:= "%"+ cOrdem + "%"
cFilVisao  := xFilial( "RDK" , cFil )   

	

#IFDEF TOP	
	cOrdem	:= "%RDK_FILIAL+RDK_HIERAR+RDK_TIPO+RDK_CODIGO%"
					
	cQryRDK := GetNextAlias()
    
	BeginSql alias cQryRDK
		
		SELECT 	COUNT(*) AS QTDEDEPTO 
		FROM %table:RDK% RDK
		INNER JOIN %table:RD4% RD4
		ON	RD4_EMPIDE = %exp:cEmpAnt%
			AND	RD4_CODIDE = %exp:cDepto%
			AND	( RD4_FILIDE = %exp:cFil% OR  RD4_FILIDE = %exp:cBranco% ) 
			AND	RD4_CODIDE = %exp:cDepto%
		WHERE                         
			RDK_FILIAL = %exp:cFilVisao%
			AND %exp:cTipVis%
			AND RDK.%NotDel%
			AND RD4.%NotDel% 
	
	EndSql

	lNaoTemDepto:=Empty( (cQryRDK)->(QTDEDEPTO) )
	(cQryRDK)->(DbCloseArea())
		
		
#ELSE                 

	RDK->( dbSetOrder( nOrdem ) )
	IF RDK->( MsSeek(cFil+'1')  )
		RD4->( dbSetOrder( RetOrdem("RD4", "RD4_FILIAL+RD4_CODIGO+RD4_EMPIDE+RD4_FILIDE+RD4_CODIDE") ) )
 		While RDK->( !Eof() .and. ( (RDK_FILIAL + RDK_HIERAR) == cFil+'1' ) )	
 	      If RD4->( dbSeek(cFilVisao + RDK_CODIGO + cEmpAnt) )
           cChave:= cFilVisao + RDK_CODIGO + cEmpAnt
          	 While RD4->( !Eof() .and. ( (RD4_FILIAL + RD4_CODIGO + RD4_EMPIDE) == cChave ) )
               	IF ( ( RD4->RD4_FILIDE == '' ) .OR. ( RD4->RD4_FILIDE == cFil))  ;
              	   .AND. RD4_CODIDE == cDepto
               	   	lNaoTemDepto:= .F.
               	   	Exit
               	ENDIF    
               	RD4->(DbSkip())  
             EndDo
      	  Endif 
      	  If !lNaoTemDepto
      	  	Exit
      	  EndIf
      	  RDK->(DbSkip()) 
      	 EndDo
    Endif  
    RestArea(aRDKArea)  
    RestArea(aRD4Area)  
    
 
#ENDIF

RestArea(aSaveArea)

Return( lNaoTemDepto )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSIX	 ³ Autor ³ Leandro Drumond      ³ Data ³ 01.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Campos Utilizados somente no SigaOrg                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSIX()
Local aSaveArea 	:= GetArea()
Local cDescr	 	:= ""

dbSelectArea("SIX")

If dbSeek("SQB1")
	cDescr := "Departamento"
	If Alltrim(SIX->DESCSPA) <> cDescr
		RecLock("SIX",.F.)
			SIX->DESCSPA 	:= cDescr
		MsUnlock()
	EndIf	
EndIf

If dbSeek("SQB3")
	cDescr := "Departamento + Centro Costo"
	If Alltrim(SIX->DESCSPA) <> cDescr
		RecLock("SIX",.F.)
			SIX->DESCSPA 	:= cDescr
		MsUnlock()
	EndIf	
EndIf

If dbSeek("SQB4")
	cDescr := "Centro Costo + Departamento"
	If Alltrim(SIX->DESCSPA) <> cDescr
		RecLock("SIX",.F.)
			SIX->DESCSPA 	:= cDescr
		MsUnlock()
	EndIf	
EndIf

RestArea(aSaveArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSX3	³ Autor ³ Eduardo Ju           ³ Data ³ 10.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Campos Utilizados somente no SigaOrg                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSX3()
	Local aSaveArea 	:= GetArea()
	Local cX3_Usado 	:= ""
	Local cX3_Reserv	:= "äÇ"
	Local cDesc			:= ""
	Local cTitulo		:= ""
	
	dbSelectArea("SX3")
	dbSetOrder(2)

	If dbSeek("QB_DEPTO") 
		cTitulo :=  "Departamento"
		If Alltrim(SX3->X3_TITSPA) <> cTitulo
			RecLock("SX3",.F.)
				SX3->X3_TITSPA 	:= cTitulo
				SX3->X3_DESCSPA := cDesc
			MsUnlock()
		EndIf
	EndIf
	
	If dbSeek("QB_DESCRIC") 
		cDesc :=  "Descr. Departamento"
		If Alltrim(SX3->X3_DESCSPA) <> cDesc
			RecLock("SX3",.F.)
				SX3->X3_DESCSPA := cDesc
			MsUnlock()
		EndIf
	EndIf	
	
	//Habilita o uso do campo QB_CC                   
	If dbSeek("QB_CC") 
		cX3_Usado :=  "€€€€€€€€€€€€€€"
		If Alltrim(SX3->X3_USADO) <> cX3_Usado .or. Alltrim(SX3->X3_RESERV) <> cX3_Reserv .or. (AllTrim(SX3->X3_BROWSE) == "N" )
			RecLock("SX3",.F.)
				SX3->X3_USADO 	:= cX3_Usado
				SX3->X3_RESERV  := cX3_Reserv
				SX3->X3_BROWSE 	:= "S"
			MsUnlock()
		EndIf
	EndIf                             
	
	//Habilita o uso do campo QB_DESCCC
	If dbSeek("QB_DESCCC") 
		cX3_Usado :=  "€€€€€€€€€€€€€€"
		If Alltrim(SX3->X3_USADO) <> cX3_Usado  .or. (AllTrim(SX3->X3_BROWSE) == "N" )
			RecLock("SX3",.F.)
				SX3->X3_USADO 	:= cX3_Usado
				SX3->X3_BROWSE 	:= "S"
				SX3->X3_RELACAO := 'If(Inclui,"",fDesc("CTT",SQB->QB_CC,"CTT_DESC01"))'
			MsUnlock()
		EndIf
	EndIf  
	
	If dbSeek("QB_REGIAO") 
		cX3_Usado := "€€€€€€€€€€€€€€€"
		If Alltrim(SX3->X3_USADO) <> cX3_Usado .or. Alltrim(SX3->X3_RESERV) <> cX3_Reserv
			RecLock("SX3",.F.)
				SX3->X3_USADO := cX3_Usado
				SX3->X3_RESERV  := cX3_Reserv
				SX3->X3_BROWSE 	:= "N"
			MsUnlock()
		EndIf
	EndIf  
	
	If dbSeek("QB_DESCREG") 
		cX3_Usado :=  "€€€€€€€€€€€€€€€"
		If Alltrim(SX3->X3_USADO) <> cX3_Usado 
			RecLock("SX3",.F.)
				SX3->X3_USADO := cX3_Usado
				SX3->X3_BROWSE 	:= "N"
			MsUnlock()
		EndIf
	EndIf  
	
	//# Ajusta Valid do campo
	If dbSeek("QB_FILRESP") 
		If Alltrim(SX3->X3_VALID) <> 'Vazio() .Or. ExistCpo("SM0", cEmpAnt + M->QB_FILRESP)'
			RecLock("SX3",.F.)
				SX3->X3_VALID := 'Vazio() .Or. ExistCpo("SM0", cEmpAnt + M->QB_FILRESP)'
			MsUnlock("SX3")
		EndIf
	EndIf
	
	//# Ajusta Valid do campo
	If dbSeek("QB_MATRESP") 
		If Alltrim(SX3->X3_VALID) <> 'Vazio() .Or. Csa100VldMat()'
			RecLock("SX3",.F.)
			SX3->X3_VALID := 'Vazio() .Or. Csa100VldMat()'
			MsUnlock("SX3")
		EndIf
	EndIf 	
	
	RestArea(aSaveArea)
Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³28/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CSAA100                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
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
	//³    6 - Alteracao sem inclusao de registro                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aRotina :=    { 	{ STR0002, "PesqBrw"	, 0, 1, NIL, .F.},;	//"Pesquisar"
							{ STR0003, "AxVisual"	, 0, 2},; 				//"Visualizar"
							{ STR0004, "Csa100Rot"	, 0, 3},; 				//"Incluir"
							{ STR0005, "Csa100Rot"	, 0, 4},; 				//"Alterar"
							{ STR0006, "Csa100Rot"	, 0, 5},;				//"Excluir"
    						{ STR0015, "Csa100Atu"	, 0, 4} }				//"Atualizar Visoes"
    
Return aRotina     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CSAA100   ºAutor  ³Microsiga           º Data ³  10/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a chave ja existe antes de incluir para evitar  º±±
±±º          ³o erro de chave duplicada                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExistKeySqb()
	Local lRet := .F.
	
	If(ExistCpo("SQB" , M->QB_DEPTO,1,"",.F.)) .AND. Inclui
			MsgAlert(OemToAnsi(STR0014))
		lRet:=.T.
	EndIf        
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CSAA100   ºAutor  ³Valdeci Lira        º Data ³  02/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o gatilho de QB_CC                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertSX7()
	Local aArea := getArea()
    Local lFound:= .F.
    
	dbSelectArea("SX7")

	SX7->(dbSetOrder(1))    
	
	If SX7->(dbSeek("QB_CC"))
		//Procura pelo gatilho no SX7
		While !(lFound) .AND. AllTrim(SX7->X7_CAMPO) == "QB_CC"
			If Upper(StrTran(SX7->X7_REGRA, " ", "")) == 'FDESC("CTT",M->QB_CC,"CTT_DESC01")'
				lFound := .T.
			EndIf
			SX7->( dbSkip() )
		EndDo                	
	End If	
	If !lFound  
		//Se nao tiver o gatilho no SX7 insere o
		SX7->( recLock("SX7", .T.) )
		SX7->X7_CAMPO 	:= "QB_CC"                
		SX7->X7_SEQUENC := '001'
		SX7->X7_REGRA 	:= 'FDESC("CTT",M->QB_CC,"CTT_DESC01")'
		SX7->X7_CDOMIN 	:= "QB_DESCCC"
		SX7->X7_TIPO 	:= "P"
		SX7->X7_SEEK 	:= "N"
		SX7->X7_ALIAS 	:= ""
		SX7->X7_ORDEM 	:= 0
		SX7->X7_CHAVE 	:= ""
		SX7->X7_CONDIC 	:= ""
		SX7->X7_PROPRI 	:= "U"			
		SX7->( msUnlock() ) 
	EndIf              	

	restArea( aArea )
Return  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CSAA100   ºAutor  ³Valdeci Lira        º Data ³  02/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta a consulta padrao SM0 se pais for Mexico. Retirar    º±±
±±º          ³nas versoes pós P10 R.1.3. O dicionario ja tera esta alter. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertSXB()
Local aCampos 	:= {} 	// Array para receber a Nova Estrutura da SXB
Local nX	 	:= 0	// Variavel auxiliar utilizada no For-Next
Local nTam		:= 0  	// Compara tamanho da consulta RC201 para verificar se ja foi alterada
Local nSave		:= 0
Local lInsert	:= .F.
Local aArea		:= getArea()  
  


	//******************************************************************************************************************
	// Nova Estrutura da Consutla SXB SM0  
	//******************************************************************************************************************
	aAdd( aCampos, {"SM0","1","01","DB"	,"Filiais"	,"Sucursales"	,"Branches"	,"SM0"				,""})
	aAdd( aCampos, {"SM0","2","01","01"	,"Código"	,"Codigo"		,"Code"		,""					,""})
	aAdd( aCampos, {"SM0","2","02","02"	,"Nome"		,"Nombre"		,"Name"		,""					,""})
	aAdd( aCampos, {"SM0","4","01","01"	,"Código"	,"Codigo"		,"Code"		,"SM0->M0_CODFIL"	,""})
	aAdd( aCampos, {"SM0","4","01","02"	,"Filial"	,"Sucursal"		,"Branch"	,"SM0->M0_FILIAL"	,""})
	aAdd( aCampos, {"SM0","4","01","03"	,"Município","Municipio"	,"City"		,"SM0->M0_CIDENT"	,""})
	aAdd( aCampos, {"SM0","4","02","04"	,"Empresa"	,"Empresa"		,"Company"	,"SM0->M0_NOME"		,""})
	aAdd( aCampos, {"SM0","4","02","05"	,"Filial"	,"Sucursal"		,"Branch"	,"SM0->M0_FILIAL"	,""})
	aAdd( aCampos, {"SM0","5","01",""	,""			,""				,""			,"SM0->M0_CODFIL"	,""})

	dbSelectArea("SXB")
	SXB->( DbSetorder(1) )
	
	lInsert := SXB->( dbSeek( "SM0" ) )
	If lInsert                                          
	
		nSave := SXB->(recno())
		//Conta quantos registros a consulta padrao tem 
		While AllTrim(SXB->XB_ALIAS) == "SM0"
			nTam ++
			SXB->( dbSkip() )
		EndDo              

		//Deleta todos os registros da consulta padrao
		If Len(aCampos) != nTam	
			SXB->(dbGoTo(nSave))
			While AllTrim(SXB->XB_ALIAS) == "SM0" 	
				SXB->( recLock("SXB",.F.,.T.) )
				SXB->( dbDelete() )
				SXB->( msUnlock() )
				SXB->( dbSkip() )
			EndDo		           
		Else 
			lInsert := .F.
		EndIf
	Else		      
		//Se nao encontrou a consulta padrao cadastrada
		//entao habilita o parametro para incluir
		lInsert := .T.
	EndIf	
	
	If lInsert
		For nX := 1 To Len( aCampos )
			SXB->( reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			SXB->XB_WCONTEM := aCampos[nX, 9]
			SXB->( msUnlock() )
		Next nX	
	EndIf
	
	If !SXB->( dbSeek( "SRA05 6" ) )
		If DbSeek("SRA05 201") //Ajusta indice da pesquisa
			RecLock("SXB",.F.)
			SXB->XB_COLUNA := "01"
			SXB->( MsUnlock() )
		EndIf
		If DbSeek("SRA05 202") //Ajusta indice da pesquisa
			RecLock("SXB",.F.)
			SXB->XB_COLUNA := "03"
			SXB->( MsUnlock() )
		EndIf		
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SRA05"
		SXB->XB_TIPO    := "6"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := ""
		SXB->XB_DESCRI  := ""
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG := ""
		SXB->XB_CONTEM  := "@#Csa100SetFil()"
		SXB->XB_WCONTEM := ""
		SXB->( MsUnlock() )	
	
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SRA05"
		SXB->XB_TIPO    := "7"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := ""
		SXB->XB_DESCRI  := ""
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG := ""
		SXB->XB_CONTEM  := "IF(.T.,'  ','  ')"
		SXB->XB_WCONTEM := ""
		SXB->( MsUnlock() )
		
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SRA05"
		SXB->XB_TIPO    := "7"
		SXB->XB_SEQ     := "02"
		SXB->XB_COLUNA  := ""
		SXB->XB_DESCRI  := ""
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG := ""
		SXB->XB_CONTEM  := "If(.T.,'ZZ','ZZ')"
		SXB->XB_WCONTEM := ""
		SXB->( MsUnlock() )					
	Else
		If SXB->( DbSeek("SRA05 201") ) .And. SXB->XB_COLUNA != "01"
			RecLock("SXB",.F.)
			SXB->XB_COLUNA := "01"
			SXB->( MsUnlock() )
			If SXB->( DbSeek("SRA05 202") )
				RecLock("SXB",.F.)
				SXB->XB_COLUNA := "03"
				SXB->( MsUnlock() )
			EndIf	
		EndIf
	EndIf

RestArea( aArea )

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSX1	 ³ Autor ³ Gustavo Maranho      ³ Data ³12.09.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza mensagem de erro ao excluir departamento utilizado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function AcertSX1()

Local cKey  := "PCS100DEP"
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,"A chave a ser excluida está sendo")    
AAdd(aHelpPor," utilizada.")
AAdd(aHelpSpa,"Se esta utilizando la llave que se")
AAdd(aHelpSpa," borrara.")
AAdd(aHelpEng,"The key to be deleted is being used.")

PutSX1Help(cKey,aHelpPor,aHelpSpa,aHelpEng)

//Cadastra help de solução
cKey  := "SCS100DEP"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,"Até que as refêrencias a ela sejam")
AAdd(aHelpPor,"eliminadas a mesma não pode ser") 
AAdd(aHelpPor,"excluida.")  

AAdd(aHelpSpa,"No puede borrarse hasta que las")
AAdd(aHelpSpa,"referencias a ella se eliminem.")

AAdd(aHelpEng,"Till the references are removed,")
AAdd(aHelpEng,"the same cannot be deleted.")

PutSX1Help(cKey,aHelpPor,aHelpSpa,aHelpEng)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcertSX9	 ³ Autor ³ Leandro Drumond      ³ Data ³07.03.12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza relacionamentos da SQB.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function AcertSX9()

Local aArea 	:= GetArea()
Local aAreaSx9	:= SX9->(GetArea()) 

dbSelectArea("SX9")

dbSetOrder(2)

If dbseek("RBSSQB")
	RecLock( "SX9" , .F. )
	SX9->( dbDelete() )
	SX9->( MsUnlock() )
EndIf

RestArea( aAreaSx9 ) 
RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Csa100Atu ºAutor  ³ Adilson Silva      º Data ³ 10/01/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualizar as Descricoes dos Departamentos na Tabela das    º±±
±±º          ³ Visoes - RD4.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP11                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Csa100Atu()

Local aOldAtu := GETAREA()
Local bAction := { || CursorWait(), fProcVisoes( oDlg, aList ), CursorArrow()}
Local oOk     := LoadBitmap( GetResources(), "LBOK" )	//"CHECKED"
Local oNo     := LoadBitmap( GetResources(), "LBNO" )	//"UNCHECKED"
Local lChk1   := .F.

Local aList := {}

Local oList, oGroup
Local oDlg, oConfirma
Local oExit, oChk1

dbSelectArea( "RDK" )
dbSetOrder( 1 )
dbGoTop()
Do While !Eof()
   If RDK->RDK_HIERAR == "1" .And. RDK->RDK_STATUS <> "2"
      Aadd(aList,{.F.,					;	// 01 - Flag
                  RDK->RDK_CODIGO,		;	// 02 - Codigo da Visao
                  RDK->RDK_DESC,		;	// 03 - Descricao da Visao
                  RDK->RDK_DTINCL,		;	// 04 - Data da Inclusao
                  RDK->(Recno())}		)	// 05 - Recno
   EndIf
   dbSkip()
EndDo
dbGoTop()
If Len( aList ) == 0
   Aviso(STR0016,STR0017,{STR0018})	//"ATENCAO"###"Não existem visões a serem atualizadas!"###"Sair"
   RESTAREA( aOldAtu )
   Return
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0019 FROM 069,236 To 492,936 PIXEL	// "Atualizar Departamentos na Tabela das Visões"

@ 010,010 GROUP oGroup TO 200,340 LABEL OemToAnsi( STR0020 ) OF oDlg PIXEL	// "Atualizar Visões"
oConfirma := SButton():New(180 , 260 , 1 , { || Eval( bAction )} , oDlg , .T. )
oConfirma:cCaption := STR0021		// "Confirmar"
oExit := SButton():New(180 , 300 , 1 , { || oDlg:End() } , oDlg , .T. )
oExit:cCaption := STR0022			// "Cancelar"
@ 180,013 CheckBox oChk1 VAR lChk1 PROMPT STR0023 SIZE 70,7 PIXEL OF oDlg ON CLICK( aEval( aList, {|x| x[1] := lChk1 } ),oList:Refresh() )	// "Marca/Desmarca Todos"
@ 020,013 ListBox oList Fields HEADER " ", STR0024, STR0025, STR0026, STR0027 SIZE 324,150 OF oDlg PIXEL ON dblClick(aList[oList:nAt,1] := !aList[oList:nAt,1])	// "Código"###"Descrição"###"Data Inclusão"###"Registro"

oList:SetArray( aList )
oList:bLine := {|| {If(aList[oList:nAt,1],oOk,oNo), ;
                        aList[oList:nAt,2], ;
                        aList[oList:nAt,3], ;
                        aList[oList:nAt,4], ;
                        aList[oList:nAt,5]}}

ACTIVATE MSDIALOG oDlg CENTERED

RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fProcVisoesºAutor  ³ Adilson Silva     º Data ³ 10/01/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa o Processamento das Atualizacoes das Descricoes dosº±±
±±º          ³ Departamentos na Tabela das Visoes - RD4.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP11                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fProcVisoes( oDlg, aList )

Local cChave   := ""
Local cFilRdk  := xFilial("RDK")
Local cFilSqb  := xFilial("SQB")
Local nTamDesc := If(Len(RD4->RD4_DESC) < Len(SQB->QB_DESCRIC),Len(RD4->RD4_DESC),Len(SQB->QB_DESCRIC))
Local nX       := 0

If Aviso(STR0016,STR0028,{STR0029,STR0030}) == 1   //"ATENCAO"###"Confirma Processamento?"###"Não"###"Sim"
   Return
EndIf

// Ordem de Pesquisa do SQB
SQB->(dbSetOrder( RetOrdem("SQB", "QB_FILIAL+QB_DEPTO") ))

Begin Sequence

For nX := 1 To Len( aList )
    // Testa as Visoes Selecionadas
    If !aList[nX,1]
       Loop
    EndIf
    
    cChave := cFilRdk + aList[nX,2]

    // Bloqueia o Cabecalho - RDK
    If !( lLocks := WhileNoLock( "RDK" , {aList[nX,5]} , NIL , 1 , 1 , .T. , 1 , 5 ) )
       Break
    EndIf
    
    Begin Transaction

    // Processa as Atualizacoes das Descricoes dos Departamentos
    dbSelectArea( "RD4" )
    dbSeek( cChave )
    Do While !Eof() .And. RD4->(RD4_FILIAL + RD4_CODIGO) == cChave
       If SQB->(dbSeek( cFilSqb + RD4->RD4_CODIDE ))
          If PadR(RD4->RD4_DESC,nTamDesc) <> PadR(SQB->QB_DESCRIC,nTamDesc)
                RecLock("RD4",.F.)
                 RD4->RD4_DESC := SQB->QB_DESCRIC
                MsUnlock()
          EndIf
       EndIf
       dbSkip()
    EndDo

    End Transaction

    // Libera o Lock do Cabecalho - RDK
	FreeLocks( "RDK" , aList[nX,5] , .T. )
Next nX

End Sequence

// Fecha o Dialogo
oDlg:End()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValFilMat	 ³ Autor ³ Gustavo M.	        ³ Data ³01.02.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida preenchimento de campos responsaveis.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function ValFilMat()

Local lRet	  := .T.   
Local nFilResp:= 0 
Local nMatResp:= 0
Local nCount  := 0   

For nCount := 1 To SQB->(FCount()) 
	If ( FieldName(nCount) == "QB_FILRESP" ) 
		nFilResp:= nCount
	ElseIf ( FieldName(nCount) == "QB_MATRESP" ) 
		nMatResp:= nCount 
	Endif
Next nCount

If !Empty(GetMemVar( FieldName(nFilResp))) .Or. !Empty(GetMemVar( FieldName(nMatResp)))
	If Empty(GetMemVar( FieldName(nFilResp))) 
	    lRet:= .F.  
	Elseif Empty(GetMemVar( FieldName(nMatResp)))
		lRet:= .F.
	Endif 
	
	If !lRet              
		MsgAlert(OemToAnsi(STR0031))
	Endif
Endif
               
Return lRet

Static Function IntegDef(cXml, nTypeTrans, cTypeMessage, cVersion)
   Local aRet := {}

   aRet := CSAI100(cXml, nTypeTrans, cTypeMessage, cVersion)
Return aRet

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Csa100SetFil    ³Autor³Leandro Drumond	   ³ Data ³23/06/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³FUNCAO PARA SETAR UMA VARIAVEL SE PASSOU NO F3				 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³Campo envado do parametro da linha da getdados         	     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³CSAA100 e sxb			                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Csa100SetFil()

Local cFiltro := ""

If FunName() == "CSAA100" 
	If !Empty(M->QB_FILRESP)
		cFilAnt := M->QB_FILRESP
	Else
		cFilAnt := cBkpFilAnt
	EndIf
EndIf
cFiltro := "SRA->RA_FILIAL == '" + xFilial("SRA") + "' "

If FunName() == "CSAA100" .and. !Empty(M->QB_FILRESP)
	cFiltro := "SRA->RA_FILIAL == '" + M->QB_FILRESP + "' "
EndIf

cFiltro := "@#" + cFiltro + "@#"

Return(cFiltro)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o ³Csa100VldMat	³ Autor ³ Leandro Drumond       ³ Data ³ 23.06.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida matricula digitada no campo QB_MATRESP               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Csa100VldMat()
Local aArea		:= GetArea()
Local cFilAux	:= M->QB_FILRESP
Local lRet 	:= .F.


If Empty(cFilAux)
	cFilAux := xFilial("SQB")
EndIf

DbSelectArea("SRA")
DbSetOrder(1)
If DbSeek(cFilAux + &(ReadVar()))
	lRet := .T.
Else
	Help("",1,"REGNOIS")
EndIf

RestArea(aArea)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o ³Csa100VldPE	³ Autor ³ Renan Borges       ³ Data ³ 05.01.16    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ponto de entrada CSAAVLD100 para ser possível validar os    ³±±
±±³          ³os dados do cadastro de departamentos como desejar.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Csa100VldPE()
Local lCsaVld	:= ExistBlock( "CSAA100VLD" )
Local lRet		:= .T.		

If lCsaVld	
	If(Valtype(lVldRet := ExecBlock( "CSAA100VLD", .F.,.F.)) == "L")
		lRet	:= lVldRet
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o ³CrgKeyini	³ Autor ³ João Balbino       ³ Data ³ 17.05.16    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função que faz a carga incial para gravação do campor       ³±±
±±³          ³QB_KEYINI que será utilizado na busca das solicitações.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function CrgKeyini()

Local aAreaSQB := SQB->(GetArea())
Local nCont := 0
Local cChave := ""
Local aDeptos := fEstrutDepto(cFilAnt)
Local lKeyIni := SQB->(FieldPos("QB_KEYINI")) > 0

DbSelectArea("SQB")
DbSetOrder(1)

If lKeyIni .And. Empty(SQB->QB_KEYINI) .And. Len(aDeptos)>0
	For nCont := 1 To Len(aDeptos)
		If SQB->(DbSeek(xFilial("SQB") + aDeptos[nCont,1]))
			Reclock("SQB", .F.)
				SQB->QB_KEYINI := aDeptos[nCont,5]
			MsUnlock()
		EndIf
	Next	nCont
EndIf

Restarea(aAreaSQB)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o ³VldDepSup	³ Autor ³ João Balbino       ³ Data ³ 17.05.16    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida alteração no campo departamento superior.            ³±±
±±³          ³                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function VldDepSup()
	Local cAliasRH3 := "RH3"
	Local cKey := ""
	Local cFil := ""
	Local cResp := ""
	Local lTemReg := .F.
	Local lRet	:= .T. 
	Local lPos := Iif( SQB->(Fieldpos("QB_KEYINI"))>0,.T., .F. ) 
	Local cRetOrdem := "RH3_FILIAL+RH3_DEPTO"
	Local nOrdem			:= RetOrdem(cRetOrdem)
	Local lHist	:= .F.
	Local aDeptos := fEstrutDepto(cFilAnt)
	Local lOk	:= .T.
	
	If lPos .And. !Empty(M->QB_KEYINI)
		#IFDEF TOP
			// Query para verificar se existem solicitações em aberto		
			cKey := ALLTRIM(M->QB_KEYINI) 
			cFil := ALLTRIM(SQB->QB_FILRESP) 
			cResp := ALLTRIM(SQB->QB_MATRESP) 
			BeginSQL ALIAS cAliasRH3
				SELECT COUNT(*) QTD
				FROM %table:RH3% RH3
				WHERE RH3_KEYINI = %exp:ckey%
	 					AND RH3_STATUS IN ('1','4','5')
	 					AND RH3_TIPO <> 'H'
	 					AND RH3_FILAPR = %exp:cfil%
	 					AND RH3_MATAPR = %exp:cresp%
	 		EndSQL
	 			 			 		
	 		lTemReg := Iif((cAliasRH3)->QTD > 0, .T.,.F.)
	 		(cAliasRH3)->( dbCloseArea() )
	 		
	 		//Query para verificar se existe histórico
	 		BeginSQL ALIAS cAliasRH3
				SELECT COUNT(*) QTD
				FROM %table:RH3% RH3
				WHERE RH3_KEYINI = %exp:ckey%
				AND RH3_TIPO <> 'H'
	 		EndSQL
	 		
	 		lHist := Iif((cAliasRH3)->QTD > 0, .T.,.F.)
	 		(cAliasRH3)->( dbCloseArea() )
	 		
	 	#ELSE
	 	
			RH3->( dbSetOrder( nOrdem ) )
			While RH3->(!EOF()) 
				If RH3->RH3_TIPO <> "H"
					If RH3->RH3_KEYINI == M->QB_KEYINI .And. RH3->RH3_STATUS $ '1|4|5'
						lTemReg := .T.	
						Exit
					Else 
						lHist := .T.
					EndIf
				EndIf
				RH3->(DbSkip())
			EndDo
					
	 	#ENDIF
	 	
		If lTemReg //Não será possivel alterar o cadastro enquanto houver solicitações pendentes.
			MsgAlert(OemToAnsi(STR0032))
			lRet := .F.
		Elseif lHist // Não será possivel exclusão se houver histórico.
			lOk := MsgYesNo(OemToAnsi(STR0033),OemToAnsi(STR0016)) //# Deseja prossegui? # ATENÇÃO
		EndIf
				
		If !lOk
			lRet := .F.
		EndIf
		
	EndIf
Return lRet

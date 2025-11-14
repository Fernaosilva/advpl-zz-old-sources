#Include "Protheus.ch"
#Include "updmdtch.ch"

#define UPDVERSAO 1          


//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT85
Update para ajustar o compartilhamento da tabela TKD de acordo com o 
compartilhamento da TM0 e TN5.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------  
User Function UPDMDT85()

	Local cModulo := "MDT"

	Local bPrepar := {|| fMDTC1INI() } 
   Local bFinish := {|| fMDTD3FIM() }
	Local nVersao := 1
   Local bVerEmp := {|| fMDTD3EMP() }
   
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTC1INI
Função que compara e ajusta o compartilhamento da tabela TKD de acordo
com a TN5 e TM0.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------        
Static Function fMDTC1INI()
    
    //Variaveis que contem o modo de compartilhamento das tabelas informadas 
    //na primeira posição da chamada da função, sendo a segunda posição
    //o nivel de compartilhamento (1=Empresa, 2=Unidade de Negócio e 3=Filial)
	Local cCompTKDEm := FWModeAccess("TKD",1,SM0->M0_CODIGO) 
	Local cCompTN5Em := FWModeAccess("TN5",1,SM0->M0_CODIGO) 
	Local cCompTM0Em := FWModeAccess("TM0",1,SM0->M0_CODIGO) 
	Local cCompTKDUn := FWModeAccess("TKD",2,SM0->M0_CODIGO) 
	Local cCompTN5Un := FWModeAccess("TN5",2,SM0->M0_CODIGO) 
	Local cCompTM0Un := FWModeAccess("TM0",2,SM0->M0_CODIGO) 
	Local cCompTKDFi := FWModeAccess("TKD",3,SM0->M0_CODIGO) 
	Local cCompTN5Fi := FWModeAccess("TN5",3,SM0->M0_CODIGO) 
	Local cCompTM0Fi := FWModeAccess("TM0",3,SM0->M0_CODIGO)  

	_SetOwnerPrvt("cCompartEm","E")
	_SetOwnerPrvt("cCompartUn","E")
	_SetOwnerPrvt("cCompartFi","E")
	_SetOwnerPrvt("lExecTKD",.F.)
		  
	If cCompTM0Em == "C" .And. cCompTN5Em == "C"  
		cCompartEm := "C"
	EndIf	   
	If cCompTM0Un == "C" .And. cCompTN5Un == "C"  
		cCompartUn := "C"
	EndIf
	If cCompTM0Fi == "C" .And. cCompTN5Fi == "C"  
		cCompartFi := "C"
	EndIf
	        
	If cCompartEm <> cCompTKDEm .Or. cCompartUn <> cCompTKDUn .Or. cCompartFi <> cCompTKDFi 
		aAdd( aSX2 , { "TKD" } )
		
	   dbSelectArea( "SX2" )
	   dbSetOrder( 1 )
	   If dbSeek( "TKD" )
	   	RecLock( "SX2" , .F. )
	   	SX2->X2_MODO 	:= cCompartFi
	   	SX2->X2_MODOUN	:= cCompartUn
	   	SX2->X2_MODOEMP := cCompartEm 
	   	SX2->( MsUnLock() )
	   EndIf
	                                   
		lExecTKD := .T.             
	Else
		NGUpdObserv( "Não houve necessidade de adequação." , .F. )
   EndIf
   		
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTD3FIM
Função que limpa o campo de felial da TKD quando a mesma for alterada para
modo Compartilhado, e chama função para ajuste manual quando alterado para 
modo Exclusivo.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 
Static Function fMDTD3FIM()
	
	If lExecTKD
		If cCompartFi == "C" .And. cCompartUn == "C" .And.	cCompartEm == "C"
			dbSelectArea("TKD")
			dbGoTop()
			While TKD->(!EOF())
			   RecLock("TKD",.F.)  
			   TKD->TKD_FILIAL := Space(Len(xFilial("TKD")))
			   MsUnlock("TKD")   
			   TKD->(DbSkip())
			End 
		Else
		 	AjustaBase()
		EndIf
	EndIf
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} AjustaBase
Função que monta a tela para ajuste manual das filias de cada registro da TKD quando a mesma
for alterada para modo Exclusivo.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 
Static Function AjustaBase()
   
	Local nOpt		:= 2
	Local oDlg, oGet, oPanelTop,oFont
	Local aHeader := {}
	Local aCols   := {}
	Local aAlter  := { "FILIAL" }
	
	Private cEmpFiltro := SM0->M0_CODIGO
	
	//Monta o aHeader
	fMontaHeader( @aHeader )
	
	//Monta o aCols
	fMontaCols( @aCols , aHeader )
	
	If Len( aCols ) > 0
		DEFINE FONT oFont NAME "Arial" SIZE 0,-12
		DEFINE MSDIALOG oDlg TITLE OemToAnsi("Ajusta Tarefas") From 08,15 To 42,87 OF oMainWnd
		
		oDlg:lEscClose := .F.
		
		oPanelTop := TPanel():New(,,,oDlg,,,,,,,60, .F., .F. )
			oPanelTop:Align := CONTROL_ALIGN_TOP
			oPanelTop:nHeight := 75
		
			@ 0.5,0.7 TO 2.4,34.6 OF oPanelTop
			@ 09,15 SAY "Estas são as tarefas cadastradas no sistema."  SIZE 200,10 of oPanelTop PIXEL FONT oFont
			@ 19,15 SAY "Informe suas respectivas filiais de cadastro." SIZE 200,10 of oPanelTop PIXEL FONT oFont
		
		oGet := MsNewGetDados():New( 0 , 0 , 1000 , 1000 , GD_INSERT+GD_UPDATE+GD_DELETE , ;
						{|| fLinOk( oGet , aHeader ) } , {|| .T. } , , aAlter , , Len( aCols ) , , , , oDlg , aHeader , aCols )
			oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			oGet:oBrowse:Refresh()
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpt := 1, If( fTudoOk( oGet , aHeader ) , oDlg:End() , nOpt := 2 ) },{|| MsgStop( "É necessário ajustar a base." ) }) Centered
	EndIf		

Return		


//---------------------------------------------------------------------
/*/{Protheus.doc} fMontaHeader
Função que monta o cabeçalho da tela de ajuste de filail da TKD.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 
Static Function fMontaHeader( aHeader )
	                                       
	
	DbSelectArea("SX3")
	DbSetOrder(2)	
	
	dbSeek("TKD_FILIAL")
	//Filial
	aAdd(aHeader,{TRIM(X3_titulo)	,; //01
						"FILIAL"		   ,; //02
						SX3->X3_PICTURE,; //03
						SX3->X3_TAMANHO,; //04
						SX3->X3_DECIMAL,; //05
						SX3->X3_VALID  ,; //06
						X3_EMUSO_USADO ,; //07
						SX3->X3_TIPO   ,; //08
						"NGXM0"		   ,; //09
						SX3->X3_CONTEXT,; //10
						SX3->X3_CBOX   ,; //11
						SX3->X3_RELACAO,; //12
						SX3->X3_WHEN })   //13
	
	dbSeek("TKD_NUMFIC")	
	//Ficha Medica						
	aAdd(aHeader,{TRIM(X3_titulo)	,; //01
						SX3->X3_CAMPO  ,; //02
						SX3->X3_PICTURE,; //03
						SX3->X3_TAMANHO,; //04
						SX3->X3_DECIMAL,; //05
						SX3->X3_VALID  ,; //06
						X3_EMUSO_USADO ,; //07
						SX3->X3_TIPO   ,; //08
						SX3->X3_F3     ,; //09
						SX3->X3_CONTEXT,; //10
						SX3->X3_CBOX   ,; //11
						SX3->X3_RELACAO,; //12
						SX3->X3_WHEN })   //13
						       
	dbSeek("TKD_NOMFIC")					
	//Nome da Ficha
	aAdd(aHeader,{TRIM(X3_titulo)	,; //01
						SX3->X3_CAMPO  ,; //02
						SX3->X3_PICTURE,; //03
						SX3->X3_TAMANHO,; //04
						SX3->X3_DECIMAL,; //05
						SX3->X3_VALID  ,; //06
						X3_EMUSO_USADO ,; //07
						SX3->X3_TIPO   ,; //08
						SX3->X3_F3     ,; //09
						SX3->X3_CONTEXT,; //10
						SX3->X3_CBOX   ,; //11
						SX3->X3_RELACAO,; //12
						SX3->X3_WHEN })   //13
    
	dbSeek("TKD_CODTAR")
	//Codigo da Tarefa
	aAdd(aHeader,{TRIM(X3_titulo)	,; //01
						SX3->X3_CAMPO  ,; //02
						SX3->X3_PICTURE,; //03
						SX3->X3_TAMANHO,; //04
						SX3->X3_DECIMAL,; //05
						SX3->X3_VALID  ,; //06
						X3_EMUSO_USADO ,; //07
						SX3->X3_TIPO   ,; //08
						SX3->X3_F3     ,; //09
						SX3->X3_CONTEXT,; //10
						SX3->X3_CBOX   ,; //11
						SX3->X3_RELACAO,; //12
						SX3->X3_WHEN })   //13
			
	dbSeek("TKD_NOMTAR")					
	//Descrição da Tarefa
	aAdd(aHeader,{TRIM(X3_titulo)	,; //01
						SX3->X3_CAMPO  ,; //02
						SX3->X3_PICTURE,; //03
						SX3->X3_TAMANHO,; //04
						SX3->X3_DECIMAL,; //05
						SX3->X3_VALID  ,; //06
						X3_EMUSO_USADO ,; //07
						SX3->X3_TIPO   ,; //08
						SX3->X3_F3     ,; //09
						SX3->X3_CONTEXT,; //10
						SX3->X3_CBOX   ,; //11
						SX3->X3_RELACAO,; //12
						SX3->X3_WHEN })   //13
	
	//Recno
	aAdd(aHeader,{TRIM("Recno")	,; //01
						"TKD_RECNO"    ,; //02
						"",; //03
						10,; //04
						0,; //05
						""  ,; //06
						X3_EMUSO_USADO ,; //07
						"N"   ,; //08
						""     ,; //09
						"R",; //10
						""   ,; //11
						"",; //12
						"" })   //13
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMontaCols
Função que carrega os registros da GetDados.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 
Static Function fMontaCols( aCols , aHeader )
   
	Local cNome
	Local cTarefa
	// Seleciona a TKD
	// Verificar todos os Registros
	// Pegar os Registros e Adicionar no aCols com a seguinte estrutura:
	// Filial, Codigo da Ficha, Descricao da Ficha, Codigo da Tarefa, Descricao da Tarefa, Recno, .F.
	dbSelectArea( "TKD" )
	dbSetOrder( 1 )
	dbGoTop()
	While TKD->( !Eof() )
		cNome := NGSeek( "TM0" , TKD->TKD_NUMFIC , 1 , "TM0_NOMFIC" )
		cTarefa := NGSeek( "TN5" , TKD->TKD_CODTAR , 1 , "TN5_NOMTAR" )
		aAdd( aCols , { TKD->TKD_FILIAL , TKD->TKD_NUMFIC , cNome , TKD->TKD_CODTAR , cTarefa , TKD->( Recno() ) , .F. } )
		TKD->( dbSkip() )
	End
		
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fLinOk
Função que valida a filial informada na linha da GetDados.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 	
Static Function fLinOk( oObj , aHeader )
	
	Local nAt		:= oObj:nAt
	Local nPosFil	:= aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "FILIAL" } )
	Local cFilOK	:= ""
	Local aCols 	:= oObj:aCols
	Local lRet  	:= .T.
   
	cFilOK := aCols[ nAt , nPosFil ]//M->FILIAL//
	
	//Valida se na linha atual a filial condiz ao registro    	
	If !FWFilExist( SM0->M0_CODIGO , cFilOK )
		ShowHelpDlg( "Atenção" , { "A filial não existe na empresa." } , 2 , { "Favor informar uma filial valida." } , 2 )
		lRet := .F.
	EndIf
	
Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fTudoOk
Função que valida as filiais informadas na GetDados ao confirmar a tela.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//--------------------------------------------------------------------- 
Static Function fTudoOk( oObj , aHeader )
	
	Local nCols		:= 0
	Local nAt		:= oObj:nAt
	Local nPosFil	:= aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "FILIAL" } )
	Local cFilOK	:= ""
	Local lRet		:= .T.
	Local aCols 	:= oObj:aCols
	
	//Varrer o aCols e verificar se tudo condiz
   For nCols := 1 To Len( aCols )
   	cFilOK := aCols[ nCols , nPosFil ]
   	If !FWFilExist( SM0->M0_CODIGO , cFilOK )
			ShowHelpDlg( "Atenção" , { "A filial " + cFilOK + " não existe na empresa." } , 2 , { "Favor informar uma filial valida." } , 2 )
			lRet := .F.
			Exit
		EndIf
   Next nCols
   
   If lRet
	   fGrava( aCols , aHeader )
	EndIf
   
Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fGrava
Função que grava as alterações feitas nos registros da TKD.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------            
Static Function fGrava( aCols , aHeader )
	
	Local nCols
	Local nPosFil	:= aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "FILIAL" } )
	Local nPosRec	:= aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TKD_RECNO" } )
	
	For nCols := 1 To Len( aCols )
		dbSelectArea( "TKD" )
		dbGoTo( aCols[ nCols , nPosRec ] )
		RecLock( "TKD" , .F. )
		TKD->TKD_FILIAL := xFilial( "TKD" , aCols[ nCols , nPosFil ] )
		TKD->( MsUnLock() )
	Next nCols
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTD3EMP
Função que verifica se o UPDMDT79 foi rodado pela existencia da tabela
TKD.

@author Antonio Hardt da Mota
@since 31/05/2013
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------  
Static Function fMDTD3EMP()
   
	Local lRet := .T.
	
	If !AliasInDic( "TKD" )
		lRet := .F.
		NGUpdObserv( STR0300 + " UPDMDT79" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
					 STR0301 + " SDBJ65." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	EndIf
	
Return lRet
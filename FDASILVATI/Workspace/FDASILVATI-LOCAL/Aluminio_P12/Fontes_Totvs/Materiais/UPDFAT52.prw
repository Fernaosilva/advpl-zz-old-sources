#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDFAT42.CH"

//--------------------------------------------------------------------
/*/{Protheus.doc} UpdFat52
Função de processamento de equalização de Base:
Criar CAMPOS AI3_VEND e AI3_CODTEC
Criar Parametro MV_USERPOR


@author Squad CRM/Faturamento
@since  08/06/2017
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UpdFat52()

cArqEmp := "SIGAMAT.EMP"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

Set Dele On

lHistorico := MsgYesNo( STR0001 , STR0002 )//"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização!"###"Atenção"

If lHistorico
	DEFINE MSDIALOG oMainWnd FROM 20,50 TO 50,110 TITLE STR0003//"Atualização do Dicionário"

	ACTIVATE MSDIALOG oMainWnd ON INIT ( Processa( {|lEnd| DoProc(@lEnd) }, STR0004 , STR0005, .F. ) , oMainWnd:End() )//"Processando"###"Aguarde! Preparação dos arquivos..."
EndIf

Return

//--------------------------------------------------------------------
/*/{Protheus.doc} DoProc
Processamento
Criar Parametro 

@author Squad CRM/Faturamento
@since  08/06/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function DoProc( lEnd )
	Local cTexto    := ''     //Exibira o log ao final do processo
	Local cFile     := ""     //Nome do arquivo, caso o usuario deseje salvar o log das operacoes
	Local cMask     := STR0013 + " (*.TXT) |*.txt|"//"Arquivos Texto"
	Local nRecno    := 0
	Local nI        := 0      //Contador para laco
	Local nX        := 0	     //Contador para laco
	Local aRecnoSM0 := {}
	Local lOpen     := .F.    //Retorna se conseguiu acesso exclusivo a base de dados
	Local nModulo	  := 06     //SIGATMK
	
	/********************************************************************************************
	Inicia o processamento.
	********************************************************************************************/
	ProcRegua(1)
	IncProc( STR0006 )//"Verificando integridade dos dicionários...."
	
	If ( lOpen := MyOpenSm0Ex() )
	
		dbSelectArea( "SM0" )
		dbGotop()
		While !Eof()
	  		If Ascan( aRecnoSM0,{ |x| x[2] == M0_CODIGO } ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				aAdd( aRecnoSM0 , { Recno() , M0_CODIGO } )
			EndIf
			dbSkip()
		EndDo
	
		If lOpen
			For nI := 1 To Len( aRecnoSM0 )
	
				SM0->( dbGoto( aRecnoSM0[ nI , 1 ] ) )
				RpcSetType( 3 )
				RpcSetEnv( SM0->M0_CODIGO , SM0->M0_CODFIL )
				lMsFinalAuto := .F.
				cTexto += Replicate( "-" , 128 ) + CRLF
				cTexto += STR0007 + SM0->M0_CODIGO + SM0->M0_NOME + CRLF//"Empresa : "
				cTexto += AtuSX6()
				cTexto += AtuSX3()
				__SetX31Mode( .F. )
	
				For nX := 1 To Len( aArqUpd )
	
					IncProc( STR0008 + aArqUpd[ nX ]+ STR0009 )//"Atualizando estruturas. Aguarde... ["###"]"
	
					If Select( aArqUpd[ nX ] ) > 0
						dbSelecTArea( aArqUpd[ nX ] )
						dbCloseArea()
					EndIf
	
					X31UpdTable(aArqUpd[nX])
	
					If __GetX31Error()
						Alert(__GetX31Trace())
						Aviso( STR0010 , STR0014 + aArqUpd[ nX ] + STR0015 , { STR0016 } , 2 )//"Atenção!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
						cTexto += STR0017 + aArqUpd[ nX ] + CRLF//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
					EndIf
				Next nX
	
				RpcClearEnv()
				If !( lOpen := MyOpenSm0Ex() )
					Exit
				EndIf
			Next nI
	
			If lOpen
	
				cTexto := STR0018 + CRLF + cTexto//"Log da atualização "
				__cFileLog := MemoWrite( Criatrab( , .F. ) + ".LOG" , cTexto )
				DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
				DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL//"Atualização concluida."
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION ( cFile := cGetFile( cMask , "" ) , If( cFile = "" , .T. , MemoWrite( cFile , cTexto ) ) ) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
				ACTIVATE MSDIALOG oDlg CENTER
	
			EndIf
	
		EndIf
	
	EndIf

Return( .T. )

//--------------------------------------------------------------------
/*/{Protheus.doc} AtuSX6
Atualização Dicionário para criar parametro MV_USERPOR
Quando este parametro está ativo o sistema considera além do campo
A3_CODUSR / AA1__CODUSR também é considerado o vendedor que tiver o 
campo A3_PORTAL e AA1_PORTAL

@author Squad CRM/Faturamento
@since  08/06/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AtuSX6( )
	Local cTexto  	:= ''	//String para msg ao fim do processo
	Local lSx6    	:= .F. //Verifica se houve atualizacao
	Local aSx6    	:= {}	//Array que armazenara os indices
	Local aEstrut 	:= {}	//Array com a estrutura da tabela SX6
	Local I       	:= 0 	//Contador para laco
	Local J       	:= 0 	//Contador para laco
	Local cAlias  	:= "" 	//Alias para tabelas
	Local cParam	:= ""
	
	/*********************************************************************************************
	Define estrutura do array
	*********************************************************************************************/
	aEstrut:= { "X6_Filial","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
				"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
				"X6_PROPRI", "X6_PYME"}
	
	/*********************************************************************************************
	Define os dados do parametro
	*********************************************************************************************/                
	aAdd( aSx6 , { Space( FWSizeFilial() ) ,;
						"MV_USERPOR",;
						"L",;
						"Define se será considerado os campos AI5_VEND e   ",;
						"Define si se considerarán los campos AI5_VEND y   ",;
						"Sets whether the AI5_VEND and   ",;
						"AI5_CODTEC para usuários do portal que não Possuem",;
						"AI5_CODTEC para los usuarios del portal que no posean",;
						"AI5_CODTEC for portal users who do not have",;
						"usuários do Protheus",;
						"Usuarios de Protheus",;
						"Protheus users",;
						".F.",;
						".F.",;
						".F.",;
						"S","S"})    
						
							 					
	/*********************************************************************************************
	Grava as informacoes do array na tabela SX6
	*********************************************************************************************/
	ProcRegua( Len( aSx6 ) )
	
	dbSelectArea( "SX6" )
	SX6->( DbSetOrder( 1 ) )
	
	For I := 1 To Len( aSx6 )
		If !Empty( aSx6[ I , 2 ] )
			If !DbSeek( aSx6[ I , 1 ] + aSx6[ I , 2 ] )
				RecLock( "SX6" , .T. )
				aAdd(aArqUpd,aSx6[i,2])
				lSx6 := .T.
				cParam+= aSx6[i,2] + " "
				If !( aSx6[ I , 1 ]$cAlias )
					cAlias += aSx6[ I , 2 ] + "/"
				EndIf
	
				For J := 1 To Len( aSx6[I] )
					If FieldPos( aEstrut[J] ) > 0
						FieldPut( FieldPos( aEstrut[ J ] ) , aSx6[ I , J ] )
					EndIf
				Next J
	
				dbCommit()
				MsUnLock()
			Else
				cParam+= aSx6[i,2] + " "
			EndIf
		EndIf
		IncProc( STR0020 )//"Atualizando parâmetros..."
	Next I
	
	If lSx6
		cTexto += STR0021 + " " + cParam + CRLF//"Parâmetro atualizado:"
	Else
		cTexto += STR0022 + " " + cParam + STR0023 + CRLF//"Parâmetro"###"já existente no dicionário de dados."
	EndIf

Return( cTexto )

//--------------------------------------------------------------------
/*/{Protheus.doc} AtuSX3
Atualização Dicionário para criar os campos A3_PORTAL e AA1_PORTAL.

@author Squad CRM/Faturamento
@since  08/06/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AtuSX3()
	Local cTexto := ''
	Local aSX3   := {}
	Local i      := 0
	Local j      := 0
	Local lSX3	 := .F.
	Local cAlias := ''
		
	Local aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

	
	AADD( aSX3,{"AI3","12","AI3_VEND","C",6,0,"Cod. Vend Por","Cod. Vend Por","Por. Sellr Cod",;
	"Codigo Vendedor Portal","Codigo Vendedor Portal","Portal Seller Code","@!",' ','€€€€€€€€€€€€€€' ,"","SA3",1,;
	'þA',"","","","","","","","",;
	"","","","","GetMv('MV_USERPOR',.T.,.F.)","","",""})
	
	AADD( aSX3,{"AI3","13","AI3_CODTEC","C",6,0,"Cod. Tec Por","Cod. Tec Por","Por. Tec Cod",;
	"Codigo Tecnico Portal","Codigo del Tecnico Portal","Technical Portal Code","@!",' ','€€€€€€€€€€€€€€' ,"","AA1",1,;
	'þA',"","","","","","","","",;
	"","","","","GetMv('MV_USERPOR',.T.,.F.)","","",""})
	
	dbSelectArea("SX3")
	dbSetOrder(2)

	For i:= 1 To Len(aSX3)
		If !Empty(aSX3[i][1])
			If !dbSeek(aSX3[i,3])
				lSX3	:= .T.
				If !(aSX3[i,1]$cAlias)
					cAlias += aSX3[i,1]
				EndIf
				RecLock("SX3",.T.)
				For j:=1 To Len(aSX3[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				
				X31UpdTable( aSX3[i][1])

				If __GetX31Error()
					Alert( __GetX31Trace() )
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aSX3[i][1] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aSX3[i][1] + CRLF
				EndIf
				
				IncProc("Atualizando Dicionario de Dados...")
			EndIf
		
		EndIf
	
	Next i
	
	If lSX3
		cTexto := 'Foi incluido no SX3 a estrutura da seguinte tabela: '+cAlias+CHR(13)+CHR(10)
	EndIf
		
Return( cTexto )

//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex()
Abertura de SM0 em modo exclusivo
@author Squad CRM/Faturamento
@since  08/06/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0Ex()
	Local lOpen := .F.
	Local nLoop := 0
	
	For nLoop := 1 To 20
		dbUseArea( .T. ,, "SIGAMAT.EMP", "SM0", .F. , .F. )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex( "SIGAMAT.IND" )
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop
	
	If !lOpen
		Aviso( STR0010 , STR0011 , { STR0012 } , 2 )//"Atenção!"###	"Nao foi possivel a abertura da tabela de empresas de forma exclusiva!"###"Ok"
	EndIf

Return( lOpen )
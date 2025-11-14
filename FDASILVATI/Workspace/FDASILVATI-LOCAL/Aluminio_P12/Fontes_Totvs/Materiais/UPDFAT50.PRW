#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDFAT42.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdFat42  ºAutor  ³Servicosº       Data ³  02/12/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Update (compatibilizador)' 								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdFat50()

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DoProc   ³ Autor ³ Serviços            ³ Data ³ 02/12/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
			cTexto += AtuSX6( SM0->M0_CODIGO )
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX6    ³ Autor ³ Serviços             ³ Data ³02/12/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualizacao de parametro  MV_PBIPITR           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX6( cCodFilial )
Local cTexto  := ''	//String para msg ao fim do processo
Local lSx6    := .F. //Verifica se houve atualizacao
Local aSx6    := {}	//Array que armazenara os indices
Local aEstrut := {}	//Array com a estrutura da tabela SX6
Local I       := 0 	//Contador para laco
Local J       := 0 	//Contador para laco
Local cAlias  := "" 	//Alias para tabelas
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
					"MV_CFLTRAN",;
					"C",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"S","S"})    
					
aAdd( aSx6 , { Space( FWSizeFilial() ) ,;
					"MV_CFLTRA1",;
					"C",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"S","S"})  

aAdd( aSx6 , { Space( FWSizeFilial() ) ,;
					"MV_CFLTRA2",;
					"C",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"S","S"})  
					
aAdd( aSx6 , { Space( FWSizeFilial() ) ,;
					"MV_CFLTRA3",;
					"C",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"Informe os CFOP´s que serão desconsiderados ",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"do calculo da Lei da Transparência",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"S","S"})        

aAdd( aSx6 , { Space( FWSizeFilial() ) ,;
					"MV_FATEDIP",;
					"L",;
					"Possibilitar que a busca do produto no TOTVS Colab",;
					"Possibilitar que a busca do produto no TOTVS Colab",;
					"Possibilitar que a busca do produto no TOTVS Colab",;
					"2.0 seja efetuada de forma diferenciada",;
					"2.0 seja efetuada de forma diferenciada",;
					"2.0 seja efetuada de forma diferenciada",;
					"independente do tipo de produto",;
					"independente do tipo de produto",;
					"independente do tipo de produto",;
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

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Serviços             ³ Data ³02/12/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
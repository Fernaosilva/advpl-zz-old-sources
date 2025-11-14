#INCLUDE "Protheus.ch"
#INCLUDE "UPDTMK22.CH"                                                                                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTmk22  ³ Autor ³ Vendas Clientes       ³ Data ³12/01/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de novo indice na tabela de lista de contatos      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Protheus 10                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdTmk22()

Local lEnd  := .F.
cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil


PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) // "Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !" "Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 // "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT UpdDB(@lEnd)

Return     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas Clientes  º Data ³  12/01/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(lEnd)                      
Local cFile     :=""									// Nome do arq. de log
Local cMask     := STR0007								// "Arquivos Texto (*.TXT) |*.txt|"
Local cTexto    := ''									// Texto a ser gravado no Log
Local nRecno    := 0									// Nr. do registro
Local nI        := 0									// Usada em lacos For...Next
Local nX        := 0									// Usada em lacos For...Next
Local aRecnoSM0 := {}     								// Array com os Recnos da tab. de empresas
Local lOpen     := .F.									// Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) // "Verificando integridade dos dicionários...."
If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009 + " "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) // "Empresa:"

			ProcRegua(8)
			
			cTexto += STR0010 + CRLF // "Substituindo campo K9_SEVERID pelo K9_SEVE."
			UpdSX3()			

			//Cria novo indice na tabela SU6      
			cTexto += STR0011 + CRLF // "Atualizando índices."
			UpdSIX()                                                       			

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0012 + " " + CHR(13)+CHR(10)+cTexto // "Log da atualizacao"
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL // "Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   
lEnd := .T.     

Return .T.                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MyOpenSM0Ex  ºAutor  ³Vendas Clientes  º Data ³  12/01/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua abertura do SM0 exclusivo                            º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.		//Indica se conseguiu fazer a abertura
Local nLoop := 0 		//Usada em lacos For...Next

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( STR0002, STR0014, { STR0015 }, 2 ) // "Atenção" "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" "Continuar"
EndIf                                 

Return( lOpen )    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSIX       ºAutor  ³Vendas Clientes  º Data ³  12/01/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSIX()
Local lSix      := .F.              	        //Verifica se houve atualizacao
Local aSix      := {}							//Array que armazenara os indices
Local aEstrut   := {}					        //Array com a estrutura da tabela SiX
Local i         := 0 							//Contador para laco
Local j         := 0   							//Contador para laco
Local cAlias    := 'ACG'						//Alias para tabelas
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE"}

AAdd(aSIX,{ "ADE", "5", "ADE_FILIAL+DTOS(ADE_DTEXPI)"})
AAdd(aSIX,{ "ADE", "6", "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+DTOS(ADE_DATA)+ADE_STATUS" } )
AAdd(aSIX,{ "ADE", "7", "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+DTOS(ADE_DATA)+ADE_STATUS+ADE_CHAVE+ADE_ENTIDA" } )
AAdd(aSIX,{ "ADE", "8", "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+DTOS(ADE_DATA)+ADE_STATUS+ADE_OPERAD" } )
AAdd(aSIX,{ "ADE", "A", "ADE_FILIAL+ADE_GRUPO+ADE_CODIGO+DTOS(ADE_DATA)+ADE_STATUS" } )
AAdd(aSIX,{ "ADE", "B", "ADE_FILIAL+DTOS(ADE_DATA)+ADE_CODIGO+ADE_CHAVE+ADE_ENTIDA+ADE_STATUS" } )
AAdd(aSIX,{ "ADE", "C", "ADE_FILIAL+ADE_GRUPO+DTOS(ADE_DATA)+ADE_OPERAD+ADE_STATUS+ADE_CODIGO" } )
AAdd(aSIX,{ "ADE", "D", "ADE_FILIAL+ADE_CODIGO+ADE_CODSB1+ADE_ENTIDA+ADE_OPERAD+DTOS(ADE_DATA)+ADE_CHAVE+ADE_GRUPO" } )
AAdd(aSIX,{ "ADE", "E", "ADE_FILIAL+ADE_CODCON+DTOS(ADE_DATA)+ADE_CODIGO+ADE_OPERAD+DTOS(ADE_DTEXPI)+ADE_STATUS+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA+ADE_CODSB1" } )
AAdd(aSIX,{ "ADE", "F", "ADE_FILIAL+ADE_CODSB1+ADE_STATUS+DTOS(ADE_DATA)+ADE_CODIGO+ADE_OPERAD+DTOS(ADE_DTEXPI)+ADE_PLVCHV+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA" } )
AAdd(aSIX,{ "ADE", "G", "ADE_FILIAL+ADE_GRUPO+ADE_TIPO+ADE_STATUS+DTOS(ADE_DATA)+ADE_OPERAD" } )
AAdd(aSIX,{ "ADE", "H", "ADE_FILIAL+ADE_STATUS+ADE_REGSLA+DTOS(ADE_DATA)+ADE_GRUPO+ADE_CODSB1+ADE_OPERAD+DTOS(ADE_DTEXPI)+ADE_CODIGO" } )
AAdd(aSIX,{ "ADE", "I", "ADE_FILIAL+ADE_ENTIDA+ADE_GRUPO+DTOS(ADE_DATA)+ADE_CHAVE+ADE_CODSB1+DTOS(ADE_DTEXPI)+ADE_FNC+ADE_ASSUNT+ADE_STATUS+ ADE_OPERAD+ADE_CODIGO+ADE_TIPO" } )
AAdd(aSIX,{ "ADE", "J", "ADE_FILIAL+ADE_STATUS+DTOS(ADE_DATA)+ADE_GRUPO+ADE_CODSB1+ADE_OPERAD" } )
AAdd(aSIX,{ "SK5", "3", "K5_FILIAL+K5_CODIGO+K5_CHAVE+K5_HREXPIR+DTOS(K5_DTEXPIR)+K5_STATUS" } )
AAdd(aSIX,{ "SK9", "1", "K9_FILIAL+K9_SEVE+K9_CODSLA" } )


dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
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
	EndIf
Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()
Local aSX3   		:= {}
Local aEstrut		:= {}
Local i      		:= 0
Local j      		:= 0
Local lSX3	 		:= .F.
Local cAlias 		:= '' 
Local nX        	:= 0	            //Contador para laco
Local cUsadoKey		:= ""				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	:= ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		:= ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	:= ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		:= ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	:= ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		:= ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	:= ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso
Local cNum			:= ""

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_COD") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}
	
SX3->( DbSetOrder(2) )
If SX3->( DbSeek( "K9_SEVERID" ) )
	cNum := SX3->X3_ORDEM
EndIf

If !SX3->( DbSeek( PadR( "K9_SEVE", Len( SX3->X3_CAMPO ) ) ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ K9_SEVE  			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SK9",;						//Arquivo
				cNum,;						//Ordem
				"K9_SEVE",;					//Campo
				"C",;						//Tipo
				3,;							//Tamanho
				0,;							//Decimal
				"Nivel Sever.",;		   	//Titulo
				"Nivel Sever.",;			//Titulo SPA
				"Nivel Sever.",;			//Titulo ENG
				"Nivel Severidade do SLA",;	//Descricao
				"Nivel Severidade do SLA",;	//Descricao SPA
				"Nivel Severidade do SLA",;	//Descricao ENG
				"@E 999",;					//Picture
				"",;						//VALID
				cUsadoObr,;		   			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				cReservObr,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"Ç",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				""})						//FOLDER     
EndIf

SX3->( DbSetOrder(1) )
SX3->( DbSeek( "SKA" ) )
SX3->( DbSkip(-1) )
cNum := Soma1( SX3->X3_ORDEM, 2 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não exibe mais o campo K9_SEVERID, pois ele foi substituido pelo K9_SEVE.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )
If SX3->(DbSeek("K9_SEVERID"))
	RecLock( "SX3", .F. )
	Replace SX3->X3_ORDEM With cNum
	Replace SX3->X3_BROWSE With "N" 
	Replace SX3->X3_USADO With cUsadoNao
	Replace SX3->X3_RESERV With cReservNao
	SX3->(MsUnLock())
EndIf

SX3->( DbSetOrder(1) )
SX3->( DbSeek( "SK6" ) )
SX3->( DbSkip(-1) )
cNum := SX3->X3_ORDEM

SX3->( DbSetOrder(2) )
If !SX3->( DbSeek( PadR( "K5_SEVE", Len(SX3->X3_CAMPO)) ) )
	cNum := Soma1( cNum, 2 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ K5_SEVE  			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SK5",;			 			//Arquivo
				cNum,;						//Ordem
				"K5_SEVE",;			  		//Campo
				"C",;						//Tipo
				3,;							//Tamanho
				0,;							//Decimal
				"Nivel Sever.",;		   	//Titulo
				"Nivel Sever.",;			//Titulo SPA
				"Nivel Sever.",;			//Titulo ENG
				"Nivel Severidade SLA",;	//Descricao
				"Nivel Severidade SLA",;	//Descricao SPA
				"Nivel Severidade SLA",;	//Descricao ENG
				"",;						//Picture
				"",;						//VALID
				cUsadoOpc,;		  			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				""})						//FOLDER     
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não exibe mais o campo K9_SEVERID, pois ele foi substituido pelo K9_SEVE.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )
If SX3->(DbSeek("K5_SEVERID"))
	RecLock( "SX3", .F. )
	Replace SX3->X3_BROWSE With "N" 
	Replace SX3->X3_USADO With cUsadoNao
	Replace SX3->X3_RESERV With cReservNao
	SX3->(MsUnLock())
EndIf       

SX3->( DbSetOrder(1) )
SX3->( DbSeek( "ADF" ) )
SX3->( DbSkip(-1) )
cNum := SX3->X3_ORDEM

SX3->( DbSetOrder(2) )
If !SX3->( DbSeek( PadR( "ADE_SESLA", Len(SX3->X3_CAMPO)) ) )
	cNum := Soma1( cNum, 2 )
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
				cNum,;						//Ordem
				"ADE_SESLA",;				//Campo
				"C",;						//Tipo
				3,;							//Tamanho
				0,;							//Decimal
				"Severid. SLA",;			//Titulo
				"Severid. SLA",;			//Titulo SPA
				"Severid. SLA",;		   	//Titulo ENG
				"Severidade do SLA",;		//Descricao
				"Severidade do SLA",;		//Descricao SPA
				"Severidade do SLA",;		//Descricao ENG
				"",;						//Picture
				"",;						//VALID
				cUsadoOpc,;		   			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				""})						//FOLDER	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não exibe mais o campo K9_SEVERID, pois ele foi substituido pelo K9_SEVE.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )
If SX3->(DbSeek("ADE_SEVSLA"))
	RecLock( "SX3", .F. )
	Replace SX3->X3_USADO With cUsadoNao
	Replace SX3->X3_RESERV With cReservNao
	SX3->(MsUnLock())
EndIf
																														
ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO)))
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				if aScan(aArqUpd, aSX3[i,1] ) == 0
					aAdd(aArqUpd,aSX3[i,1])
				endif				
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0016) // "Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0017+aArqUpd[nX]) // "Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0018+ aArqUpd[nx] + STR0019,{STR0015},2) // "Atenção" "Ocorreu um erro desconhecido durante a atualizacao da tabela : " ". Verifique a integridade do dicionario e da tabela." "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0020+aArqUpd[nx]) // "Fim Atualizando Estruturas "
	Conout( dtoc( Date() )+" "+Time()+" "+STR0020+aArqUpd[nx]) // "Fim Atualizando Estruturas "
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia os dados do campo K9_SEVERID para o novo campo K9_SEVE.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SK9" )
DbSetOrder(1)
DbGoTop()

While SK9->(!EOF())
	If SK9->K9_SEVERID >= 0
		RecLock( "SK9", .F. )
		Replace SK9->K9_SEVE With AllTrim(Str(SK9->K9_SEVERID))
		SK9->(MsUnLock())
	EndIf
	SK9->(DbSkip())
End

DbSelectArea( "SK5" )
DbSetOrder(1)
DbGoTop()

While SK5->(!EOF())
	If SK5->K5_SEVERID >= 0
		RecLock( "SK5", .F. )
		Replace SK5->K5_SEVE With AllTrim(Str(SK5->K5_SEVERID))
		SK5->(MsUnLock())
	EndIf
	SK5->(DbSkip())
End  

DbSelectArea( "ADE" )
DbSetOrder(1)
DbGoTop()

While ADE->(!EOF())
	If ADE->ADE_SEVSLA >= 0
		RecLock( "ADE", .F. )
		Replace ADE->ADE_SESLA With AllTrim(Str(ADE->ADE_SEVSLA))
		ADE->(MsUnLock())
	EndIf
	ADE->(DbSkip())
End

Return Nil   

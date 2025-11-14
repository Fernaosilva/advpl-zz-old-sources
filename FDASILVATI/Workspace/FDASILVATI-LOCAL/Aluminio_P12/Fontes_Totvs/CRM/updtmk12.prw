#INCLUDE "Protheus.ch"
#INCLUDE "UPDSMCTI.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTelServ³ Autor ³Michel W. Mosca        ³ Data ³ 03/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao do TeleAtendimento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdTmk12()


cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(lEnd)                      
Local cFile     :=""									//Nome do arq. de log
Local cMask     := STR0007 								//"Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) //"Verificando integridade dos dicionários...."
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
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "			

			ProcRegua(8)

			// Cria a tabela
			cTexto += "Criando tabela AGC e AGD no dicionário de dados" + CRLF			
			UpdSX2()

			//Cria os campos do arquivo no dicionário
			cTexto += "Criando campos na tabela AGC e AGD no dicionário de dados" + CRLF
			UpdSX3() 
			UpdSx7()   

			//Cria novo indice na tabela ADE      
			cTexto += "Criando novo indice na tabela AGC e AGD" + CRLF			
			UpdSIX()                                                       
			
			cTexto += "Criando novas consultas padrão." + CRLF			
			UpdSXB()

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0014+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0015 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   
lEnd := .T.     



Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
	Aviso( STR0002, STR0016, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX2       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela no dicionario de dados.                       º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
//Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME", "X2_UNICO"}

Aadd(aSX2,{"AGC",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Regras monitor. Service Desk",;			//X2_NOME
	"Regras monitor. Service Desk",;			//X2_NOMESPA
	"Regras monitor. Service Desk",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S",;						//X2_PYME
	"AGC_FILIAL+AGC_COD"})						//X2_UNICO
	
Aadd(aSX2,{"AGD",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Item monitoracao Service Desk",;			//X2_NOME
	"Item monitoracao Service Desk",;			//X2_NOMESPA
	"Item monitoracao Service Desk",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S",;						//X2_PYME
	"AGD_FILIAL+AGD_COD+AGD_TIPO+AGD_ITEM"})						//X2_UNICO	

		
			
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc(STR0017)//"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return Nil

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
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
//Local cTexto := ''
Local cAlias := '' 
Local nX        := 0	            //Contador para laco
Local cUsadoKey		 := ""				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_FILIAL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"01",;						//Ordem
	"AGC_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_COD                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"02",;						//Ordem
	"AGC_COD",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   		//Titulo
	"Codigo",;		  		//Titulo SPA
	"Codigo",;		  		//Titulo ENG
	"Codigo da Regra",;		//Descricao
	"Codigo da Regra",;		//Descricao SPA
	"Codigo da Regra",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoObr,;			//USADO
	"TKNUMERO('AGC','AGC_COD')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_DESCRI                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"03",;						//Ordem
	"AGC_DESCRI",;				//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Descricao",;		   		//Titulo
	"Descricao",;		  		//Titulo SPA
	"Descricao",;		  		//Titulo ENG
	"Descrição da Regra",;		//Descricao
	"Descrição da Regra",;		//Descricao SPA
	"Descrição da Regra",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODENT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"04",;						//Ordem
	"AGC_CODENT",;				//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Cliente",;		   		//Titulo
	"Cliente",;		  		//Titulo SPA
	"Cliente",;		  		//Titulo ENG
	"Cliente",;		//Descricao
	"Cliente",;		//Descricao SPA
	"Cliente",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;			//USADO
	"",;						//RELACAO
	"TMK013",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODSB1                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"05",;						//Ordem
	"AGC_CODSB1",;					//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Produto",;					//Titulo
	"Produto",;					//Titulo SPA
	"Produto",;					//Titulo ENG
	"Produto",;						//Descricao
	"Produto",;						//Descricao SPA
	"Produto",;						//Descricao ENG
	"",;						//Picture
	"Empty(M->AGC_CODSB1) .OR. ExistCpo('SB1')",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"SB1",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_SEVCOD                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"06",;						//Ordem
	"AGC_SEVCOD",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Criticidade",;				//Titulo
	"Criticidade",;				//Titulo SPA
	"Criticidade",;		   		//Titulo ENG
	"Criticidade do Problema",;	//Descricao
	"Criticidade do Problema",;	//Descricao SPA
	"Criticidade do Problema",;	//Descricao ENG
	"",;						//Picture
	"Empty(M->AGC_SEVCOD) .OR. Pertence('12345')",;						//VALID
	cUsadoOPC,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação",;						//CBOX
	"5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação",;						//CBOX SPA
	"5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_STATUS                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"07",;						//Ordem
	"AGC_STATUS",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Status",;					//Titulo
	"Status",;					//Titulo SPA
	"Status",;					//Titulo ENG
	"Status",;						//Descricao
	"Status",;						//Descricao SPA
	"Status",;						//Descricao ENG
	"",;						//Picture
	"Pertence('12')  ",;						//VALID
	cUsadoOPC,;		//USADO
	"'1'",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Ativo;2=Inativo",;						//CBOX
	"1=Ativo;2=Inativo",;						//CBOX SPA
	"1=Ativo;2=Inativo",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODORI                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"08",;						//Ordem
	"AGC_CODORI",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Origem",;				//Titulo
	"Cod. Origem",;				//Titulo SPA
	"Cod. Origem",;		   		//Titulo ENG
	"Codigo do tipo de Origem",;	//Descricao
	"Codigo do tipo de Origem",;	//Descricao SPA
	"Codigo do tipo de Origem",;	//Descricao ENG
	"",;						//Picture
	"EMPTY(M->AGC_CODORI) .OR. FQNCNTAB('3',M->AGC_CODORI,.T.)",;						//VALID
	cUsadoOPC,;			//USADO
	"",;						//RELACAO
	"QIC",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODEFE                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"09",;						//Ordem
	"AGC_CODEFE",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Efeitos",;				//Titulo
	"Cod. Efeitos",;				//Titulo SPA
	"Cod. Efeitos",;		   		//Titulo ENG
	"Codigo dos Efeitos",;	//Descricao
	"Codigo dos Efeitos",;	//Descricao SPA
	"Codigo dos Efeitos",;	//Descricao ENG
	"",;						//Picture
	"EMPTY(M->AGC_CODEFE) .OR. FQNCNTAB('2',M->AGC_CODEFE,.T.)",;						//VALID
	cUsadoOPC,;			//USADO
	"",;						//RELACAO
	"QIB",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODCAT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"10",;						//Ordem
	"AGC_CODCAT",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Categ.",;				//Titulo
	"Cod. Categ.",;				//Titulo SPA
	"Cod. Categ.",;		   		//Titulo ENG
	"Codigo da Categoria",;	//Descricao
	"Codigo da Categoria",;	//Descricao SPA
	"Codigo da Categoria",;	//Descricao ENG
	"",;						//Picture
	"EMPTY(M->AGC_CODCAT) .OR. FQNCNTAB('4',M->AGC_CODCAT,.T.)",;						//VALID
	cUsadoOPC,;			//USADO
	"",;						//RELACAO
	"QID",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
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
                                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_CODCAU                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"11",;						//Ordem
	"AGC_CODCAU",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Causa",;				//Titulo
	"Cod. Causa",;				//Titulo SPA
	"Cod. Causa",;		   		//Titulo ENG
	"Codigo da Causa",;	//Descricao
	"Codigo da Causa",;	//Descricao SPA
	"Codigo da Causa",;	//Descricao ENG
	"",;						//Picture
	"EMPTY(M->AGC_CODCAU) .OR. FQNCNTAB('1',M->AGC_CODCAU,.T.)",;						//VALID
	cUsadoOPC,;			//USADO
	"",;						//RELACAO
	"QIA",;						//F3
	0,;							//NIVEL
	cReservOPC,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_EVENTO                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"12",;						//Ordem
	"AGC_EVENTO",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Evento",;					//Titulo
	"Evento",;					//Titulo SPA
	"Evento",;					//Titulo ENG
	"Evento",;						//Descricao
	"Evento",;						//Descricao SPA
	"Evento",;						//Descricao ENG
	"",;						//Picture
	"Pertence('12345678')  ",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA",;						//CBOX
	"1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA",;						//CBOX SPA
	"1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_GRUPO                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"13",;						//Ordem
	"AGC_GRUPO",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Equipe",;					//Titulo
	"Equipe",;					//Titulo SPA
	"Equipe",;					//Titulo ENG
	"Equipe",;						//Descricao
	"Equipe",;						//Descricao SPA
	"Equipe",;						//Descricao ENG
	"",;						//Picture
	"Empty(M->AGC_GRUPO) .OR. ExistCpo('SU0')",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"SU0",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"M->AGC_EVENTO=='5'",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	   
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_INIVIG 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"14",;						//Ordem
	"AGC_INIVIG",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Ini Vigencia",;	   		//Titulo
	"Ini Vigencia",;			//Titulo SPA
	"Ini Vigencia",;			//Titulo ENG
	"Inicio da Vigencia",;		//Descricao
	"Inicio da Vigencia",;		//Descricao SPA
	"Inicio da Vigencia",;		//Descricao ENG
	"",;						//Picture
	"IIF( !Empty(M->AGC_FIMVIG), (M->AGC_FIMVIG > M->AGC_INIVIG), .T.)",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_FIMVIG 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"15",;						//Ordem
	"AGC_FIMVIG",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Fim Vigencia",;	   		//Titulo
	"Fim Vigencia",;			//Titulo SPA
	"Fim Vigencia",;			//Titulo ENG
	"Fim da Vigencia",;			//Descricao
	"Fim da Vigencia",;			//Descricao SPA
	"Fim da Vigencia",;			//Descricao ENG
	"",;						//Picture
	"M->AGC_FIMVIG > M->AGC_INIVIG",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGC_WFTEMP                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGC",;				//Arquivo
	"16",;						//Ordem
	"AGC_WFTEMP",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Modelo WF",;				//Titulo
	"Modelo WF",;				//Titulo SPA
	"Modelo WF",;		   		//Titulo ENG
	"Modelo de Workflow enviado pelo ação",;	//Descricao
	"Modelo de Workflow enviado pelo ação",;	//Descricao SPA
	"Modelo de Workflow enviado pelo ação",;	//Descricao ENG
	"",;						//Picture
	"ExistCpo('SKY')",;						//VALID
	cUsadoObr,;			//USADO
	"",;						//RELACAO
	"SKY",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_FILIAL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"01",;						//Ordem
	"AGD_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_COD                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"02",;						//Ordem
	"AGD_COD",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   		//Titulo
	"Codigo",;		  		//Titulo SPA
	"Codigo",;		  		//Titulo ENG
	"Codigo da Regra",;		//Descricao
	"Codigo da Regra",;		//Descricao SPA
	"Codigo da Regra",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_ITEM                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"02",;						//Ordem
	"AGD_ITEM",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Item",;		   		//Titulo
	"Item",;		  		//Titulo SPA
	"Item",;		  		//Titulo ENG
	"Item",;		//Descricao
	"Item",;		//Descricao SPA
	"Item",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_Tipo                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"02",;						//Ordem
	"AGD_TIPO",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Tipo",;		   		//Titulo
	"Tipo",;		  		//Titulo SPA
	"Tipo",;		  		//Titulo ENG
	"Tipo",;		//Descricao
	"Tipo",;		//Descricao SPA
	"Tipo",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_CODBLK                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"03",;						//Ordem
	"AGD_CODBLK",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Executar",;		   		//Titulo
	"Executar",;		  		//Titulo SPA
	"Executar",;		  		//Titulo ENG
	"Funcao executada na resposta do WF",;		//Descricao
	"Funcao executada na resposta do WF",;		//Descricao SPA
	"Funcao executada na resposta do WF",;			//Descricao ENG
	"",;						//Picture
	"A370VERFOR()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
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
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_CODSU9                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"04",;						//Ordem
	"AGD_CODSU9",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ocorrencia",;					//Titulo
	"Ocorrencia",;					//Titulo SPA
	"Ocorrencia",;					//Titulo ENG
	"Ocorrencia",;						//Descricao
	"Ocorrencia",;						//Descricao SPA
	"Ocorrencia",;						//Descricao ENG
	"",;						//Picture
	"Empty(M->AGD_CODSU9) .OR. ExistCpo('SU9',, 2)",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"SU9",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_NMSU9                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"05",;						//Ordem
	"AGD_NMSU9",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"Descricao",;						//Descricao
	"Descricao",;						//Descricao SPA
	"Descricao",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	'IF(!INCLUI,POSICIONE("SU9", 2, xFilial("SU9")+AGD->AGD_CODSU9,"U9_DESC"),"")',;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_CODSUQ                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"06",;						//Ordem
	"AGD_CODSUQ",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Acao",;					//Titulo
	"Acao",;					//Titulo SPA
	"Acao",;					//Titulo ENG
	"Acao",;						//Descricao
	"Acao",;						//Descricao SPA
	"Acao",;						//Descricao ENG
	"",;						//Picture
	"Empty(M->AGD_CODSUQ) .OR. ExistCpo('SUQ')",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"SUQ",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_NMSUQ                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"07",;						//Ordem
	"AGD_NMSUQ",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"Descricao",;						//Descricao
	"Descricao",;						//Descricao SPA
	"Descricao",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	'IF(!INCLUI,POSICIONE("SUQ", 1, xFilial("SUQ")+AGD->AGD_CODSUQ,"UQ_DESC"),"")',;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AGD_CODRES                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"AGD",;				//Arquivo
	"08",;						//Ordem
	"AGD_CODRES",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Resposta",;					//Titulo
	"Resposta",;					//Titulo SPA
	"Resposta",;					//Titulo ENG
	"Resposta",;						//Descricao
	"Resposta",;						//Descricao SPA
	"Resposta",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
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

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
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
			IncProc(STR0018)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0019+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0020+ aArqUpd[nx] + STR0021,{STR0022},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX       
   
DbSelectarea("SX6")
DbSetOrder(1)
If !DbSeek(xFilial("SX6") + "MV_TKUSEJB")   
	RecLock("SX6",.T.)                           
	REPLACE X6_FIL 		WITH xFilial("SX6")
	REPLACE X6_VAR 		WITH "MV_TKUSEJB"
	REPLACE X6_TIPO 	WITH "L"
	REPLACE X6_PROPRI 	WITH "S"
	REPLACE X6_PYME 	WITH "S"
	PutMv("MV_TKUSEJB",.F.)
	MsUnLock()
Endif	

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXI       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSIX()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",; 	//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

AAdd(aSXI,{	"AGC",; 			//INDICE
			"1",;				//ORDEM 
			"AGC_FILIAL+AGC_COD",;//CHAVE
			"Codigo",;			//DESCRICAO
			"Codigo",;			//DESCSPA
			"Codigo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ
			
AAdd(aSXI,{	"AGC",; 			//INDICE
			"2",;				//ORDEM 
			"AGC_FILIAL+AGC_CODENT+AGC_CODSB1+AGC_SEVCOD+AGC_CODORI+AGC_CODEFE+AGC_CODCAT+AGC_CODCAU+AGC_EVENTO+AGC_INIVIG+AGC_FIMVIG+AGC_STATUS+AGC_GRUPO",;//CHAVE
			"Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe",;			//DESCRICAO
			"Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe",;			//DESCSPA
			"Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			

AAdd(aSXI,{	"AGD",; 			//INDICE
			"1",;				//ORDEM 
			"AGD_FILIAL+AGD_COD+AGD_TIPO+AGD_ITEM",;//CHAVE
			"Codigo+Tipo+Item",;			//DESCRICAO
			"Codigo+Tipo+Item",;			//DESCSPA
			"Codigo+Tipo+Item",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX7       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os Gatilhos da base de dados.                          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSx7()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"X7_CAMPO",	"X7_SEQUENC", 	"X7_REGRA", 	"X7_CDOMIN",; 	//Estrutura do SXA
					"X7_TIPO",	"X7_SEEK",	"X7_ALIAS",	"X7_ORDEM",;
					"X7_CHAVE", "X7_CONDIC", "X7_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

		
AAdd(aSXI,{	"AGD_CODSU9",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU9', 2, xFilial('SU9')+M->AGD_CODSU9,'U9_DESC')",; 	//"X7_REGRA" 	
			"AGD_NMSU9",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"AGD_CODSUQ",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SUQ', 1, xFilial('SUQ')+M->AGD_CODSUQ,'UQ_DESC')",; 	//"X7_REGRA" 	
			"AGD_NMSUQ",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"				

dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + Space(10-Len(aSXI[nCount][1])) + aSXI[nCount][2])
		RecLock("SX7",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXB       ºAutor  ³Michel W. Mosca  º Data ³  14/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria as consultas padroes.                                  º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXB()
Local aSXB 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XB_ALIAS",		"XB_TIPO", "XB_SEQ", "XB_COLUNA",; 	//Estrutura do SXA
					"XB_DESCRI", 	"XB_DESCSPA", 	"XB_DESCENG", 	"XB_CONTEM"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA

/*
aAdd(aSXB,{ "",;//"XB_ALIAS"
			"",;//"XB_TIPO"
			"",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			""})//"XB_CONTEM"  
*/	      

Aadd(aSXB,{"TMK013","1","01","DB","Cliente","Cliente","Cliente","SA1"})
Aadd(aSXB,{"TMK013","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"TMK013","2","02","02","Nome","Nome","Nome",""})
Aadd(aSXB,{"TMK013","2","03","03","CNPJ/CPF","CNPJ/CPF","CNPJ/CPF",""})

Aadd(aSXB,{"TMK013","4","01","01","Codigo","Codigo","Code","A1_COD"})
Aadd(aSXB,{"TMK013","4","01","02","Loja","Tienda","Unit","A1_LOJA"})
Aadd(aSXB,{"TMK013","4","01","03","Nome","Nome","Nome","Substr(A1_NOME,1,30)"})

Aadd(aSXB,{"TMK013","4","02","01","Codigo","Codigo","Code","A1_COD"})
Aadd(aSXB,{"TMK013","4","02","02","Loja","Tienda","Unit","A1_LOJA"})
Aadd(aSXB,{"TMK013","4","02","03","Nome","Nome","Nome","Substr(A1_NOME,1,30)"})

Aadd(aSXB,{"TMK013","4","03","01","CNPJ/CPF","CNPJ/CPF","CNPJ/CPF","A1_CGC"})
Aadd(aSXB,{"TMK013","4","03","02","Nome","Nome","Nome","Substr(A1_NOME,1,30)"})

Aadd(aSXB,{"TMK013","5","01","","","","","SA1->A1_COD+SA1->A1_LOJA"})

dbSelectArea("SXB")
dbSetOrder(1)     //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
nItens := Len(aSXB)
For nCount := 1 To nItens  
	If !dbSeek(aSXB[nCount][1]+ Space(6-Len(aSXB[nCount][1])) + aSXB[nCount][2] + aSXB[nCount][3] + aSXB[nCount][4])
		RecLock("SXB",.T.)
		For nCols:=1 To Len(aSXB[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil
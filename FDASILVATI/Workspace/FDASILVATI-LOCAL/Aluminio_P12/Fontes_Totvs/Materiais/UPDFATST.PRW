#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTMK07.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³????????  ³ Autor ³Vendas CRM             ³ Data ³04/11/2009 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao                                                |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function UpdFatST()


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
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas CRM       ³ Data ³04/11/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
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
			nModulo := 5 //SIGAFAT
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(5)

			//Cria os campos do arquivo no dicionário
			cTexto += "Cria os campos nas tabelas do dicionário de dados" + CHR(13)+CHR(10)
			
			IncProc("Analisando Dicionario de Dados...")
			FATAtuSX3() 
			
			//ATUALIZA SX1
			IncProc("Analisando Perguntas...")
			cTexto +=FATAtuSX1()			
			
			//ATUALIZA SX7
			IncProc("Analisando arquivos de gatilhos...")
			cTexto +=FATAtuSX7()			
			
			//ATUALIZA SXI
			IncProc("Analisando arquivos de indices...")
			cTexto +=FATAtuSIX()					         
			
			//ATUALIZA SX2
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto +=FATAtuSX2() + CHR(13)+CHR(10)			
			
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
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Vendas CRM            ³ Data ³04/11/2009´±±	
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
±±ºPrograma  |FATAtuSX3    ºAutor  ³Vendas CRM       º Data ³  04/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATAtuSX3()
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
//Local cTexto := ''
Local cAlias := '' 
Local nX       		 := 0	            // Contador para laco
Local cUsadoKey		 := ""				// String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				// String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				// String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				// String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos fora de uso
//updfat05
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
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}

			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_ADIANTA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SF2",;				//Arquivo
	"D6",;						//Ordem
	"F2_ADIANTA",;					//Campo
	"N",;						//Tipo
	01,;							//Tamanho
	0,;							//Decimal
	"Adiantamento?",;			//Titulo
	"Adiantamento?",;					//Titulo SPA
	"Adiantamento?",;					//Titulo ENG
	"Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota.",;						//Descricao
	"Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota.",;						//Descricao SPA
	"Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota.",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim; 2-Não",;						//CBOX
	"1=Sim; 2-Não",;						//CBOX SPA
	"1=Sim; 2-Não",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER 
	"S"})						//PYME	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_VLADIAN                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SF2",;				//Arquivo
	"D7",;						//Ordem
	"F2_VLADIAN",;					//Campo
	"N",;						//Tipo
	10,;							//Tamanho
	2,;							//Decimal
	"Vl. Adiant.",;			//Titulo
	"Vl. Adiant.",;					//Titulo SPA
	"Vl. Adiant.",;					//Titulo ENG
	"Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota.",;						//Descricao
	"Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota.",;						//Descricao SPA
	"Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota.",;						//Descricao ENG
	"@E 999,999.99",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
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
	"",;						//FOLDER 
	"S"})						//PYME	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E1_ADINOTA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SE1",;				//Arquivo
	"K9",;						//Ordem
	"E1_ADINOTA",;					//Campo
	"C",;						//Tipo
	09,;							//Tamanho
	0,;							//Decimal
	"Nota Adiant.",;			//Titulo
	"Nota Adiant.",;					//Titulo SPA
	"Nota Adiant.",;					//Titulo ENG
	"Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao
	"Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao SPA
	"Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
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
	"018",;						//SXG
	"",;						//FOLDER 
	"S"})						//PYME	 		
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E1_ADISER                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SE1",;				//Arquivo
	"L0",;						//Ordem
	"E1_ADISER",;					//Campo
	"C",;						//Tipo
	03,;							//Tamanho
	0,;							//Decimal
	"Série Adiant.",;			//Titulo
	"Série Adiant.",;					//Titulo SPA
	"Série Adiant.",;					//Titulo ENG
	"Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao
	"Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao SPA
	"Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título.",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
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
	"",;						//FOLDER 
	"S"})						//PYME		
//updfat05

//updfat04
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_REFDATA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SF2",;				//Arquivo
	"D4",;						//Ordem
	"F2_REFDATA",;					//Campo
	"D",;						//Tipo
	08,;							//Tamanho
	0,;							//Decimal
	"Ref.Data",;			//Titulo
	"Ref.Data",;					//Titulo SPA
	"Ref.Data",;					//Titulo ENG
	"Informar a data de referência utilizada para a taxa do dólar.",;						//Descricao
	"Informar a data de referência utilizada para a taxa do dólar.",;						//Descricao SPA
	"Informar a data de referência utilizada para a taxa do dólar.",;						//Descricao ENG
	"@R 99/99/99",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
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
	"",;						//FOLDER 
	"S"})						//PYME				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_REFTAXA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SF2",;				//Arquivo
	"D5",;						//Ordem
	"F2_REFTAXA",;					//Campo
	"N",;						//Tipo
	06,;							//Tamanho
	2,;							//Decimal
	"Ref.Taxa",;			//Titulo
	"Ref.Taxa",;					//Titulo SPA
	"Ref.Taxa",;					//Titulo ENG
	"Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência).",;						//Descricao
	"Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência).",;						//Descricao SPA
	"Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência).",;						//Descricao ENG
	"@R 999.99",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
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
	"",;						//FOLDER 
	"S"})						//PYME	
//updfat04

//updfat03
//Busca o ultimo sequencial de campo p/ o ALIAS SA3
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SA3"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA3" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem := Soma1(cOrdem)

Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_LEGADO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Legado",;					//Titulo
	"Legajo",;				    //Titulo SPA
	"Legado",;					//Titulo ENG
	"Num. do Legado",;		    //Descricao
	"Nro do Legajo",;			//Descricao SPA
	"Num. do Legado",;	        //Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME
	
cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_ADMISS",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data Admissao",;			//Titulo
	"Fecha Ingresso",;		    //Titulo SPA
	"Data Admissao",;			//Titulo ENG
	"Num. do Legado",;		    //Descricao
	"Nro do Legajo",;			//Descricao SPA
	"Num. do Legado",;	        //Descricao ENG
	" ",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME

cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_CONTRAT",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Contrato",;					//Titulo
	"Contrato",;				    //Titulo SPA
	"Contrato",;					//Titulo ENG
	"Num. do Contrato",;		    //Descricao
	"Nro do Contrato",;			//Descricao SPA
	"Num. do Contrato",;	        //Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME
	
cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_MERCAD",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Mercadoria",;					//Titulo
	"Mercadería",;				    //Titulo SPA
	"Mercadoria",;					//Titulo ENG
	"Mercadoria Vendida",;		    //Descricao
	"Mercadoria Vendida",;			//Descricao SPA
	"Mercadoria Vendida",;	        //Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME
	
cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_SALARIO",;				//Campo
	"N",;						//Tipo
	12,;							//Tamanho
	2,;							//Decimal
	"Salario",;					//Titulo
	"Salario",;				    //Titulo SPA
	"Salario",;					//Titulo ENG
	"Salario Fixo",;  		    //Descricao
	"Sueldo Garantido",;		//Descricao SPA
	"Salario Fixo",;	        //Descricao ENG
	"@E 999,999,999.99",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME

cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_DIARIA",;				//Campo
	"N",;						//Tipo
	12,;							//Tamanho
	2,;							//Decimal
	"Diaria",;					//Titulo
	"Viáticos",;			    //Titulo SPA
	"Diaria",;					//Titulo ENG
	"Diaria",;	   	            //Descricao
	"Diaria",;	     		    //Descricao SPA
	"Diaria",;     	            //Descricao ENG
	"@E 999,999,999.99",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME
	
cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA3",;				//Arquivo
	cOrdem,;						//Ordem
	"A3_OUTROS",;				//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"OUTROS",;					//Titulo
	"OTROS",;				    //Titulo SPA
	"OUTROS",;					//Titulo ENG
	"OUTROS",;		            //Descricao
	"OUTROS",;			        //Descricao SPA
	"OUTROS",;  	                //Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME
//updfat03

//updfat02
//Criacao de novos campos em uma tabela nova, nao precisa verificar ordem - Tabela DW0
Aadd(aSX3,{"DA1",;				//Arquivo
	"06",;						//Ordem
	"DA1_GRUPO",;				//Campo
	"C",;						//Tipo
	4,;							//Tamanho
	0,;							//Decimal
	"Grupo",;					//Titulo
	"Grupo",;					//Titulo SPA
	"Group",;					//Titulo ENG
	"Grupo de Produto",;		//Descricao
	"Grupo de Producto",;		//Descricao SPA
	"Product Group",;			//Descricao ENG
	"@!",;						//Picture
	'ExistCpo("SBM")',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SBM",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar o Grupo de Produtos"}
aHelpEng	:=	{"Informar o Grupo de Produtos"}
aHelpEsp	:=	{"Informar o Grupo de Produtos"}
PutHelp("PDA1_GRUPO",aHelpPor,aHelpEng,aHelpEsp,.T.)
//updfat02

//updfat01   
Aadd(aSX3,{"DV9",;				//Arquivo
	"01",;						//Ordem
	"DV9_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the system.",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"N"})						//PYME              
        
Aadd(aSX3,{"DV9",;				//Arquivo
	"02",;						//Ordem
	"DV9_TARIFA",;				//Campo
	"C",;						//Tipo
	7,;							//Tamanho
	0,;							//Decimal
	"Tarifa",;					//Titulo
	"",;			   			//Titulo SPA
	"",;			      		//Titulo ENG
	"Codigo da Tarifa",;		//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@!",;						//Picture
	'ExistChav("DV9")',;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME
	
Aadd(aSX3,{"DV9",;				//Arquivo
	"03",;						//Ordem
	"DV9_KM",;					//Campo
	"N",;						//Tipo
	7,;							//Tamanho
	0,;							//Decimal
	"Dist.Entrega",;			//Titulo
	"",;			   			//Titulo SPA
	"",;			      		//Titulo ENG
	"Distancia de Entrega",;	//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@E 9,999,999",;			//Picture
	"Positivo()",;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

Aadd(aSX3,{"DV9",;				//Arquivo
	"04",;						//Ordem
	"DV9_VALOR",;				//Campo
	"N",;						//Tipo
	12,;						//Tamanho
	2,;							//Decimal
	"Valor Frete",;				//Titulo
	"",;			   			//Titulo SPA
	"",;			      		//Titulo ENG
	"Valor do Frete",;	//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@E 999,999,999.99",;		//Picture
	"Positivo()",;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

Aadd(aSX3,{"DV9",;						//Arquivo
	"05",;								//Ordem
	"DV9_TIPVAL",;						//Campo
	"C",;								//Tipo
	1,;									//Tamanho
	0,;									//Decimal
	"Tipo Valor",;						//Titulo
	"",;			   					//Titulo SPA
	"",;			      				//Titulo ENG
	"Tipo do Valor do Frete",;			//Descricao
	"",;								//Descricao SPA
	"",;								//Descricao ENG
	"@!",;								//Picture
	'Pertence("123")',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'"1"',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_OBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"1=Tonelada;2=Peso;3=Valor Fixo",;	//CBOX
	"1=Tonelada;2=Peso;3=Valor Fixo",;	//CBOX SPA
	"1=Tonelada;2=Peso;3=Valor Fixo",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME
	
//Busca o ultimo sequencial de campo p/ o ALIAS SC5
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC5"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC5" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"SC5",;							//Arquivo
		cOrdem,;							//Ordem
		"C5_KM",;							//Campo
		"N",;								//Tipo
		7,;									//Tamanho
		0,;									//Decimal
		"Dist.Entrega",;					//Titulo
		"",;				   				//Titulo SPA
		"",;				      			//Titulo ENG
		"Distância de Entrega",;			//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@E 9,999,999",;					//Picture
		"Positivo() .And. a410FreteP()",;	//VALID
		X3_USADO_EMUSO,;					//USADO
		"",;			   					//RELACAO
		"",;								//F3
		1,;									//NIVEL
		X3_NAOOBRIGAT,;						//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"V",;								//CONTEXT
		"",;								//OBRIGAT
		"",;								//VLDUSER
		"",;								//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"S"})								//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"SC5",;							//Arquivo
		cOrdem,;							//Ordem
		"C5_VLR_FRT",;						//Campo
		"N",;								//Tipo
		12,;								//Tamanho
		2,;									//Decimal
		"Frete Pauta",;						//Titulo
		"",;				   				//Titulo SPA
		"",;				      			//Titulo ENG
		"Valor do Frete de Pauta",;			//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@E 999,999,999.99",;				//Picture
		"Positivo() .Or. Vazio()",;			//VALID
		X3_USADO_EMUSO,;					//USADO
		"",;			   					//RELACAO
		"",;								//F3
		1,;									//NIVEL
		X3_NAOOBRIGAT,;						//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;								//OBRIGAT
		"",;								//VLDUSER
		"",;								//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"S"})								//PYME

//Busca o ultimo sequencial de campo p/ o ALIAS SF2
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SF2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF2" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"SF2",;							//Arquivo
		cOrdem,;							//Ordem
		"F2_VLR_FRT",;						//Campo
		"N",;								//Tipo
		12,;								//Tamanho
		2,;									//Decimal
		"Frete Pauta",;						//Titulo
		"",;				   				//Titulo SPA
		"",;				      			//Titulo ENG
		"Valor do Frete de Pauta",;			//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@E 999,999,999.99",;				//Picture
		'MaFisRef("NF_VLR_FRT","MT100",M->F2_VLR_FRT)',;//VALID
		X3_USADO_EMUSO,;					//USADO
		"",;			   					//RELACAO
		"",;								//F3
		1,;									//NIVEL
		X3_NAOOBRIGAT,;						//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;								//OBRIGAT
		"",;								//VLDUSER
		"",;								//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"S"})								//PYME
//updfat01

dbSelectArea("SX3")
dbsetOrder(2)

If dbSeek("C6_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C6_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C6_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C6_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf

If dbSeek("C9_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C9_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C9_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("C9_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf

If dbSeek("D2_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("D2_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("D2_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
If dbSeek("D2_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "S"
		MsUnlock()
	EndIf
EndIf
// Tirar do Pyme
If dbSeek("C0_LOCALIZ")
	If ! "N" $ Upper(SX3->X3_PYME)
		Reclock("SX3",.F.)
		SX3->X3_PYME := "N"
		MsUnlock()
	EndIf
EndIf



ProcRegua(Len(aSX3))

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
   

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX1 ³ Autor ³VENDAS E CRM           ³ Data ³03/11/2009 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FAT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX1	 	:= .F.                              
Local cTexto 	:= ''
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}
Local nTamSx1Grp:= Len(SX1->X1_GRUPO)

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data inicio de emissao dos dados     " )
AADD(aHelpSpa,"Fecha inicial de emision de datos    " )
AADD(aHelpEng,"Data inicio de emissao dos dados     " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "01", "Data de ? ", "¿De Fecha?", "Data de ? ",;	 
	        "mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR301.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Data final de emissao dos dados  " )
AADD(aHelpSpa,"Fecha final de emision de datos  " )
AADD(aHelpEng,"Data final de emissao dos dados  " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "02", "Data Ate ? ", "¿A Fecha? ", "Data Ate ? ",;	 
	        "mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR302.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor, "Considera a data de :                  " )
AADD(aHelpPor, "Emissao - docs emitidos no periodo     " )
AADD(aHelpPor, "Cobrança - docs cancelados no periodo  " )
AADD(aHelpPor, "Ambas - todos os docs no periodo       " )

AADD(aHelpSpa, "Considera la Fecha de :                " )
AADD(aHelpSpa, "Emision - docs emitidos en el periodo  " )
AADD(aHelpSpa, "Cobranza - docs anulados en el periodo " )
AADD(aHelpSpa, "Ambas - todos los docs en el periodo   " )

AADD(aHelpEng, "Considera a data de :                  " )
AADD(aHelpEng, "Emissao - docs emitidos no periodo     " )
AADD(aHelpEng, "Cobranza - docs cancelados no periodo  " )
AADD(aHelpEng, "Ambas - todos os docs no periodo       " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "03", "Considera Data ? ", "¿Considera Fecha ? ", "Considera Data ? ",;	 
	        "mv_ch3", "N", 1, 0, 0,"C", "", "mv_par03", "Emissao", "Emision",  "Emissao", "", "", "Cobranca", "Cobranza", "Cobranca",;
			"", "", "Ambas", "Ambas",  "Ambas", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR303.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"A partir do vendedor                 " )
AADD(aHelpSpa,"Del vendedor                         " )
AADD(aHelpEng,"A partir do vendedor                 " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "04", "Do Vendedor ? ", "¿De Vendedor ? ", "Do Vendedor ? ",;	 
	        "mv_ch4", "C", 6, 0, 0,"G", "", "mv_par04", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SA3", "", "S" })
PutSX1Help("P.MTRAR304.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Ate o Vendedor                         ")
AADD(aHelpSpa,"Al Vendedor                            ")
AADD(aHelpEng,"Ate o Vendedor                         ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "05", "Ate o Vendedor ? ", "¿A Vendedor ? ", "Ate o Vendedor ? ",;	 
	        "mv_ch5", "C", 6, 0, 0,"G", "", "mv_par05", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SA3", "", "S" })
PutSX1Help("P.MTRAR305.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Inclui Notas de Credito ?            " )
AADD(aHelpSpa,"Incluye Notas de Credito ?           " )
AADD(aHelpEng,"Inclui Notas de Credito ?            " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "06", "Inclui N.Credito? ", "¿Incluye N.Credito?", "Inclui N.Credito",;	 
	        "mv_ch6", "N", 1, 0, 0,"C", "", "mv_par06", "SIM", "SI",  "SIM", "", "", "NAO", "NO", "NAO",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR306.",aHelpPor,aHelpEng,aHelpSpa)   

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Inclui Notas de Debito ?              ")
AADD(aHelpSpa,"Incluye Notas de Debito ?             ")
AADD(aHelpEng,"Inclui Notas de Debito ?              ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "07", "Inclui N.Debito? ", "¿Incluye N.Debito?", "Inclui N.Debito",;	 
	        "mv_ch7", "N", 1, 0, 0,"C", "", "mv_par07", "SIM", "SI",  "SIM", "", "", "NAO", "NO", "NAO",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR307.",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Moeda a ser considerada na impressao ")
AADD(aHelpSpa,"Moneda considerada en la impresion   ")
AADD(aHelpEng,"Moeda a ser considerada na impressao ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "08", "Qual Moeda ?", "¿Que Moneda?", "Qual Moeda ?",;	 
	        "mv_ch8", "N", 1, 0, 0,"C", "", "mv_par08", "Moeda 1", "Moneda 1",  "Moeda 1", "", "", "Moeda 2", "Moneda 2", "Moeda 2",;
			"", "", "Moeda 3", "Moneda 3",  "Moeda 3", "", "", "Moeda 4", "Moneda 4", "Moeda 4", "", "", "Moeda 5", "Moneda 5", "Moeda 5", "", "", "", "S" })
PutSX1Help("P.MTRAR308.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor, "Moeda a ser convertida na  impressao   " )
AADD(aHelpPor, "do relatorio                           " )
AADD(aHelpSpa, "Moneda convertida en la impresion      " )
AADD(aHelpSpa, "del informe                            " )
AADD(aHelpEng, "Moeda a ser convertida na  impressao   " )
AADD(aHelpEng, "do relatorio                           " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "09", "Outras Moedas", "Otras Monedas", "Outras Moedas",;	 
	        "mv_cha", "N", 1, 0, 0,"C", "", "mv_par09", "Converte", "Convierte",  "Converte", "", "", "Nao Imprime", "No Imprime", "Nao Imprime",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR309.",aHelpPor,aHelpEng,aHelpSpa) 

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1	:= .T.
			RecLock("SX1",.T.)

			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Perguntas ...")
		EndIf
	EndIf
Next nI

If lSX1
	cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10)
EndIf
Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX7 ³ Autor ³vendas e CRM           ³ Data ³31/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX7   := .F.
Local cTexto := ''

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{	"DA1_CODPRO",;					//Campo
			"003",;							//Sequencia
			"Space(Len(SBM->BM_GRUPO))",;	//Regra
			"DA1_GRUPO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"!Empty(M->DA1_CODPRO)"})		//Condicao

aAdd(aSX7,{	"DA1_GRUPO ",;					//Campo
			"001",;							//Sequencia
			"Space(Len(SB1->B1_COD))",;		//Regra
			"DA1_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"!Empty(M->DA1_GRUPO)"})		//Condicao

aAdd(aSX7,{	"DA1_GRUPO ",;					//Campo
			"002",;							//Sequencia
			'""',;							//Regra
			"DA1_DESCRI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"!Empty(M->DA1_GRUPO)"})		//Condicao

aAdd(aSX7,{	"DA1_GRUPO ",;					//Campo
			"003",;							//Sequencia
			"0",;							//Regra
			"DA1_PRCBAS",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"!Empty(M->DA1_GRUPO)"})		//Condicao

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif
		lSX7 := .T.
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

If lSX7
	cTexto += "Gatilhos Atualizados"+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSIX ³ Autor ³ vendas e CRM          ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aadd(aSIX,{"DA1",;   											//Indice
	"4",;                 										//Ordem
	"DA1_FILIAL+DA1_CODTAB+DA1_GRUPO+DA1_INDLOT+DA1_ITEM",;  	//Chave
	"Cod. Tabela + Grupo de Produto + Faixa + Item",; 			//Descicao Port.
	"Cod. Tabla + Grupo de Producto + Intervalo + Item",;		//Descicao Spa.
	"Table Code + Product Group + Range + Item",;				//Descicao Eng.
	"S",; 		 												//Proprietario
	"",;  														//F3
	"",;  														//NickName
	"S"}) 														//ShowPesq
	
aadd(aSIX,{"DV9",;   			//Indice
	"1",;                 		//Ordem
	"DV9_FILIAL+DV9_TARIFA",;  	//Chave
	"Tarifa",; 					//Descicao Port.
	"Tarifa",;					//Descicao Spa.
	"Tarifa",;					//Descicao Eng.
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq	
		
ProcRegua(Len(aSIX))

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
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX2 ³ Autor ³vendas e CRM           ³ Data ³04/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SC5")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

aadd(aSX2,{	"DV9",; 			//Chave
	cPath,;						//Path
	"DV9"+cNome,;				//Nome do Arquivo
	"PAUTA DE FRETE",;			//Nome Port
	"PAUTA DE FRETE",;			//Nome Esp
	"PAUTA DE FRETE",;			//Nome Ing
	0,;							//Delete
	"C",;						//Modo - (C)Compartilhado ou (E)Exclusivo
	"",;						//TTS
	"",;						//Rotina
	"DV9_FILIAL+DV9_TARIFA",;	//Chave Unica
	"S"})						//Pyme
	
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->(MsSeek(aSX2[i,1]))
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
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionário de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto



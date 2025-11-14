#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIG "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ"
#DEFINE X3_RESER "šA"           
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°" 
#DEFINE X3_RESEROBRIG 			"ƒ€"                                           


/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDSAFTPT ³ Autor ³                       ³ Data ³ 30/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                              			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDSAFTPT() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efectuar a actualização do dicionário? Este procedimento deve ser utilizado em modo exclusivo!Faça um backup dos dicionários e da base de dados antes da actualizar afim de evitar eventuais falhas de actualização!  UPDATE 24/06/2014", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Actualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FATProc02(@lEnd)},"A Processar","Aguarde, a processar preparação dos ficheiros",.F.) , Final("Actualização efectuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATProc02 ³ Autor ³                       ³ Data ³30/11/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao Faturamento                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FATProc02(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Ficheiros Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 
Local aTabEsp   := {}	// Array com dados para criacao das tabelas espelhos(SF2/SD2) 
Local nInd      := 0	// Indexador de laco For/Next

ProcRegua(1)
IncProc("A verificar integridade dos dicionários....")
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
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 05 //SIGAFAT
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
             	If cPaisLoc == "PTG"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza o dicionario de dados.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar Dicionário de Dados...")
					cTexto += FATAtuSX3()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza Perguntas ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar Grupos de Perguntas...")
					cTexto += AtuSX1()
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza os parametros.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar parâmetros...")
					cTexto += AtuSX6()
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza os gatilhos. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar Gatilhos...")
					cTexto += GRAVtuSX7() 
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza os índices ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar índices...")
					cTexto += AtuSIX() 
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a tabela ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar tabelas...")
					cTexto += AtuSX2() 
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a tabela ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A analisar Consultas...")
					cTexto += AtuSXB() 
					
					
					__SetX31Mode(.F.)
					For nX := 1 To Len(aArqUpd)
						IncProc("A actualizar estruturas. Aguarde... ["+aArqUpd[nx]+"]")
						If Select(aArqUpd[nx])>0
							dbSelecTArea(aArqUpd[nx])
							dbCloseArea()
						EndIf
						X31UpdTable(aArqUpd[nx])
						If __GetX31Error()
							Alert(__GetX31Trace())
								Aviso("Atenção!","Ocorreu um erro desconhecido durante a actualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
							cTexto += "Ocorreu um erro desconhecido durante a actualização da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
						EndIf
					Next nX		              
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Guarda estruturas das tabelas SF2/SD2 para criacao das tabelhas espelhos ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd(aTabEsp,{"SF1",SF1->(dbStruct())})
					aAdd(aTabEsp,{"SF2",SF2->(dbStruct())})
					aAdd(aTabEsp,{"SD1",SD1->(dbStruct())})
					aAdd(aTabEsp,{"SD2",SD2->(dbStruct())})
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Cria tabelas espelhos SF2/SD2 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IncProc("A criar tabelas espelhos SF2/SD2...")
		
					For nInd:=1 to Len(aTabEsp)
						cTexto += GrvTabEsp(aTabEsp[nInd][1],"")
					Next	
		
					RpcClearEnv()
					If !( lOpen := MyOpenSm0Ex() )
						Exit 
					EndIf
				Else
					cTexto += "Não pode ser executado, pois o  MV_PAIS é diferente de PTG"
				EndIf	 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da actualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Actualização concluída." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX3 ³ Autor ³                       ³ Data ³30/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local aHelpPor	     :=	{}
Local aHelpEng	     :=	{}
Local aHelpEsp		 :=	{}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''
Local nI	         := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
  			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
  			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
  			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela CT2 - LCTO CONTABIL ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

Aadd(aSX3,{"CT2",;				//Arquivo
	"",;						//Ordem
	"CT2_HORALC",;		    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Lcto.  ",;		 			//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"Hora Lcto.  ",;					//Descricao
	"Hora",;					//Descricao SPA
	"Hora",;  					//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Hora Lcto.  "} 
aHelpEng := {"Hora Lcto.  "} 
aHelpEsp := {"Hora Lcto.  "} 
PutSX1Help("P"+"CT2_HORALC",aHelpPor,aHelpEng,aHelpEsp,.T.)	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SA1 - Clientes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{"SA1",;				//Arquivo
	"",;						//Ordem
	"A1_NEND",;			    	//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Nr.Morada   ",;			//Titulo
	"Nr.Direccion",;			//Titulo SPA
	"Address No. ",;			//Titulo ENG
	"Número da morada",;		//Descricao
	"Numero Direccion",;		//Descricao SPA
	"Address Number",;			//Descricao ENG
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
aHelpPor :={"Número da morada   "} 
aHelpEng :={"Address number"}	
aHelpEsp :={"Numero de la direccion"}
PutSX1Help("P"+"A1_NEND",aHelpPor,aHelpEng,aHelpEsp,.T.)   

Aadd(aSX3,{"SA1",;				//Arquivo
	"",;						//Ordem
	"A1_NENDENT",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Nr.Mor.Ent.",;				//Titulo
	"Nr.Dir.Ent.",;				//Titulo SPA
	"Del.Addr.No",;				//Titulo ENG
	"Número Mor.Entrega",;		//Descricao
	"Numero Dir. Entrega",;		//Descricao SPA
	"Delivery Address Number",;	//Descricao ENG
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
aHelpPor :={"Número da Morada de entrega"} 
aHelpEng :={"Delivery address number"}	
aHelpEsp :={"Numero de la direccion de entrega."}
PutSX1Help("P"+"A1_NENDENT",aHelpPor,aHelpEng,aHelpEsp,.T.)   

Aadd(aSX3,{"SA1",;				//Arquivo
	"",;						//Ordem
	"A1_PAISE",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"País Entrega",;			//Titulo
	"Pais Entrega",;			//Titulo SPA
	"Dlv.Country",;	  			//Titulo ENG
	"País de Entrega",;	   		//Descricao
	"Pais de Entrega",;			//Descricao SPA
	"Delivery Country",;		//Descricao ENG
	"@!",;						//Picture
	"VldPais(M->A1_PAISE)",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SYA",;						//F3
	1,;							//NIVEL
	X3_OBRIG,;				//RESERV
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
aHelpPor :={"Código do país de entrega"}
aHelpEng :={"Code of the delivery country"}
aHelpEsp :={"Codigo del pais de entrega"}		
PutSX1Help("P"+"A1_PAISE",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SA1",;				//Arquivo
	"",;						//Ordem
	"A1_AUTOFAC",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Auto Factura",;			//Titulo
	"Auto Factura",;			//Titulo SPA
	"Auto Factura",;			//Titulo ENG
	"Auto Factura",;			//Descricao
	"Auto Factura",;	   		//Descricao SPA
	"Automatic Invoice",;		//Descricao ENG
	"@!",;						//Picture
	'Pertence("01")',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIG,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"0=Nao Resp. AutoFactura;1=Resp. AutoFactura",;	//CBOX
	"0=No Resp. AutoFactura;1=Resp. AutoFactura",;	//CBOX SPA
	"0=Not Resp. AutoFactura;1=Resp. AutoFactura",;	//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME  
aHelpPor :={"Indicador da existência de acordo","de autofacturação entre o cliente","e o fornecedor."} 
aHelpEsp :={"Indicador de la existencia de","acuerdo de autofacturacion entre el"," cliente y el proveedor."}
aHelpEng :={"Indicator of self-invoicing agreement"," between customer and supplier."}		
PutSX1Help("P"+"A1_AUTOFAC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SA1",;				//Arquivo
	"",;						//Ordem
	"A1_PAISEMP",;		    	//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Pais Empresa",;			//Titulo
	"Pais Empresa",;			//Titulo SPA
	"Pais Empresa",;			//Titulo ENG
	"Pais Empresa",;	  		//Descricao
	"Pais Empresa",;	  		//Descricao SPA
	"Pais Empresa",;			//Descricao ENG
	"@!",;						//Picture
	'NaoVazio() .AND. Pertence("12")',; //VALID
	X3_USADO_EMUSO,;			//USADO
	'"1"',;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Não",;				//CBOX
	"1=Sim;2=Não",;				//CBOXSPA
	"1=Sim;2=Não",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
aHelpPor :={"País Empresa"} 
aHelpEng :={"País Empresa"}	
aHelpEsp :={"País Empresa"}
PutSX1Help("P"+"A1_PAISEMP",aHelpPor,aHelpEng,aHelpEsp,.T.)   



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SA1 - Clientes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If dbSeek("A1_CGC") 

	If Empty(SX3->X3_WHEN)
		RecLock( "SX3", .F. )
		SX3->X3_WHEN := "INCLUI .OR. AlteraNIF()"
		SX3->( MsUnlock() )
	EndIf
		
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("A1_AUTOFAC"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("A1_PAISE"))
    
    RecLock("SX3",.F.)   
    
    SX3->X3_RESERV := X3_OBRIG   

	If AllTrim(SX3->X3_VALID)<>"VldPais(M->A1_PAISE)"
		SX3->X3_VALID := "VldPais(M->A1_PAISE)"
    EndIf

	SX3->(MsUnlock())
	
EndIF

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("A1_GRPTRIB"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SF2 - Cabecalho de NF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_HASH   ",;				//Campo
	"C",;						//Tipo
	172,;						//Tamanho
	0,;							//Decimal
	"Ass Digital",;				//Titulo
	"Fir. Digital",;			//Titulo SPA
	"Digital Sign.",;			//Titulo ENG
	"Assinatura Digital",;		//Descricao
	"Firma Digital",;	   		//Descricao SPA
	"Digital Signature",;		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Assinatura Digital"}
aHelpEng :={"Digital Signature"}
aHelpEsp :={"Firma Digital"}		
PutSX1Help("P"+"F2_HASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_VERHASH   ",;			//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Versão Hash ",;			//Titulo
	"Version Hash",;			//Titulo SPA
	"Hash Version",;			//Titulo ENG
	"Versao Hash",;				//Descricao
	"Version Hash",;	   		//Descricao SPA
	"Hash Version",;  			//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Versão do Hash"}
aHelpEng :={"Hash Version"}
aHelpEsp :={"Version del Hash"}		
PutSX1Help("P"+"F2_VERHASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_CHAPA",;	  		  			//Campo
			"C",;			  		  			//Tipo
			10,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Pl.Camião",;	  			    	//Titulo
			"Pl.Caminon",;						//Titulo SPA
   			"Truck L. Pl.",;					//Titulo ENG
   			"Placa do Camião",; 				//Descricao
   			"Placa del Camion",; 				//Descricao SPA
			"Truck License Plate",; 			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;				   				//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a placa do camião"} 
aHelpEng := {"Enter the truck license plate"} 
aHelpEsp := {"Informe la placa del camion"} 
PutSX1Help("P"+"F2_CHAPA",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_LOCCARG",;	  		  			//Campo
			"C",;			  		  			//Tipo
			40,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Local Carga",;	  			    	//Titulo
			"Lugar Carga",;						//Titulo SPA
   			"Load Loc.",;						//Titulo ENG
   			"Local de Carga",;	 				//Descricao
   			"Lugar de Carga",; 		  			//Descricao SPA
			"Load Location",; 					//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe o local de carga"} 
aHelpEng := {"Enter the load location"} 
aHelpEsp := {"Informe el lugar de carga"} 
PutSX1Help("P"+"F2_LOCCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;	  				//Arquivo
			cOrdem,;		  		//Ordem
			"F2_MUNCARG",;	  		//Campo
			"C",;			  		//Tipo
			40,;			  		//Tamanho
			0,;				  		//Decimal
			"Mun.Carga ",;			//Titulo
			"Mun.Carga ",;			//Titulo SPA
			"Mun.Carga ",;			//Titulo ENG
			"Município de Carga",;	//Descricao
			"Municipio de Carga",;	//Descricao SPA
			"Municipio de Carga",;	//Descricao ENG
			"@!",;		   			//Picture
			"",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"N",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME      
aHelpPor :={"Informe o município de carga"} 
aHelpEng :={"Informe o município de carga"}
aHelpEsp :={"Informe o município de carga"}		
PutSX1Help("P"+"F2_MUNCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF2",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"F2_CEPCARG",;	  		//Campo
			"C",;			  		//Tipo
			7,;			  			//Tamanho
			0,;				  		//Decimal
			"Cód.Pos. Car",;		//Titulo
			"Cód.Pos. Car",;		//Titulo SPA
			"Cód.Pos. Car",;		//Titulo ENG
			"Código Postal Carga",;	//Descricao
			"Código Postal Carga",;	//Descricao SPA
			"Código Postal Carga",;	//Descricao ENG
			"@R 9999-999",;	  	//Picture
			"Vazio()  .Or. ExistCpo('SCG')",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"SCGPT",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME  
aHelpPor :={"Informe o Código Postal do local ","de carga"} 
aHelpEng :={"Informe o Código Postal do local ","de carga"}
aHelpEsp :={"Informe o Código Postal do local ","de carga"}		
PutSX1Help("P"+"F2_CEPCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)		

Aadd(aSX3,{	"SF2",;						//Arquivo
			cOrdem,;					//Ordem
			"F2_PAISCAR",;				//Campo
			"C",;						//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"País Carga",;				//Titulo
			"País Carga",;				//Titulo SPA
			"País Carga",;	  			//Titulo ENG
			"País de Carga",;	   		//Descricao
			"País de Carga",;			//Descricao SPA
			"País de Carga",;			//Descricao ENG
			"@!",;						//Picture
			"VldPais(M->F2_PAISCAR)",;	//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"SYA",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe o código do país do local de carga"}
aHelpEng :={"Informe o código do país do local de carga"}
aHelpEsp :={"Informe o código do país do local de carga"}		
PutSX1Help("P"+"F2_PAISCAR",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_LOCDESC",;	  		  			//Campo
			"C",;			  		  			//Tipo
			40,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Local Desc.",;	  			    	//Titulo
			"Lugar Desc.",;						//Titulo SPA
   			"Unload Loc.",;						//Titulo ENG
   			"Local de Descarga",;				//Descricao
   			"Lugar de Descarga",; 				//Descricao SPA
			"Unload Location",;   	   			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe o local de descarga"} 
aHelpEng := {"Enter the unload location"} 
aHelpEsp := {"Informe el lugar de descarga"} 
PutSX1Help("P"+"F2_LOCDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"F2_MUNDESC",;	  		//Campo
			"C",;			  		//Tipo
			40,;			  		//Tamanho
			0,;				  		//Decimal
			"Mun.Descarga",;		//Titulo
			"Mun.Descarga",;		//Titulo SPA
			"Mun.Descarga",;		//Titulo ENG
			"Município de Descarga",;	//Descricao
			"Município de Descarga",;	//Descricao SPA
			"Município de Descarga",;	//Descricao ENG
			"@!",;		   			//Picture
			"",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"N",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME      
aHelpPor :={"Informe o município de descarga"} 
aHelpEng :={"Informe o município de descarga"}
aHelpEsp :={"Informe o município de descarga"}		
PutSX1Help("P"+"F2_MUNDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"F2_CEPDESC",;	  		//Campo
			"C",;			  		//Tipo
			7,;			  			//Tamanho
			0,;				  		//Decimal
			"Cód.Pos. Des",;		//Titulo
			"Cód.Pos. Des",;		//Titulo SPA
			"Cód.Pos. Des",;		//Titulo ENG
			"Código Postal Descarga",;	//Descricao
			"Código Postal Carga",;	//Descricao SPA
			"Código Postal Carga",;	//Descricao ENG
			"@R 9999-999",;	  		//Picture
			"Vazio()  .Or. ExistCpo('SCG')",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"SCGPT",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME  
aHelpPor :={"Informe o Código Postal do local ","de descarga"} 
aHelpEng :={"Informe o Código Postal do local ","de descarga"}
aHelpEsp :={"Informe o Código Postal do local ","de descarga"}		
PutSX1Help("P"+"F2_CEPDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)		


Aadd(aSX3,{	"SF2",;						//Arquivo
			cOrdem,;					//Ordem
			"F2_PAISDES",;				//Campo
			"C",;						//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"País Descarga",;			//Titulo
			"País Descarga",;			//Titulo SPA
			"País Descarga",;			//Titulo ENG
			"País de Descarga",;   		//Descricao
			"País de Descarga",;		//Descricao SPA
			"País de Descarga",;		//Descricao ENG
			"@!",;						//Picture
			"VldPais(M->F2_PAISDES)",;	//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"SYA",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe o código do país do local de descarga"}
aHelpEng :={"Informe o código do país do local de descarga"}
aHelpEsp :={"Informe o código do país do local de descarga"}		
PutSX1Help("P"+"F2_PAISDES",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_DTSAIDA",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Data Saída",;	  			    	//Titulo
			"Fecha Salida",;					//Titulo SPA
   			"Outflow Date",;					//Titulo ENG
   			"Data de Saída",;					//Descricao
   			"Fecha de Salida",; 				//Descricao SPA
			"Outflow Date",; 		  			//Descricao ENG
   			"",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"dDataBase",;						//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de saída"} 
aHelpEng := {"Enter the outflow date"} 
aHelpEsp := {"Informe la fecha de salida"} 
PutSX1Help("P"+"F2_DTSAIDA",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_MENNOTA",;	  		  			//Campo
			"C",;			  		  			//Tipo
			254,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Mens.p/Fact.",;  			    	//Titulo
			"Mens.p/Fact.",;					//Titulo SPA
   			"Invoice Msg.",;					//Titulo ENG
   			"Mensagem para Factura",;			//Descricao
   			"Mensaje para Facture",;			//Descricao SPA
			"Message to Invoice",;       		//Descricao ENG
   			"", 	;			   				//Picture
			"Vazio() .OR. Texto()",;			//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor :={"Mensagem a ser impressa na factura"}
aHelpEng :={"Mensaje que se imprimirá en la facture"}
aHelpEsp :={"Mensagem a ser impressa na nota fiscal"}		
PutSX1Help("P"+"F2_MENNOTA",aHelpPor,aHelpEng,aHelpEsp,.T.)	


Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_DOCMAN",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Doc.Manual",;				//Titulo
	"Doc.Manual",;				//Titulo SPA
	"Doc.Manual",;				//Titulo ENG
	"Documento Manual",;		//Descricao
	"Documento Manual",;		//Descricao SPA
	"Documento Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"018",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
aHelpPor :={"Informe o número do documento gerado ","manualmente"}
aHelpEng :={"Informe o número do documento gerado ","manualmente"}
aHelpEsp :={"Informe o número do documento gerado ","manualmente"}
PutSX1Help("P"+"F2_DOCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_SERMAN",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Série Manual",;			//Titulo
	"Série Manual",;			//Titulo SPA
	"Série Manual",;			//Titulo ENG
	"Série Doc. Manual",;		//Descricao
	"Série Doc. Manual",;		//Descricao SPA
	"Série Doc. Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEng :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEsp :={"Informe a série correspondente ao","documento gerado manualmente"}
PutSX1Help("P"+"F2_SERMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_EMIMAN",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Dt.Emis.Man.",;  			    	//Titulo
			"Dt.Emis.Man.",;					//Titulo SPA
   			"Dt.Emis.Man.",;					//Titulo ENG
   			"Dt.Emissão Manual",;				//Descricao
   			"Dt.Emissão Manual",; 				//Descricao SPA
			"Dt.Emissão Manual",; 	  			//Descricao ENG
   			" ",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;			   					//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de emissão do documento manual"} 
aHelpEng := {"Informe a data de emissão do documento manual"} 
aHelpEsp := {"Informe a data de emissão do documento manual"} 
PutSX1Help("P"+"F2_EMIMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_HORA",;		    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora",;		 			//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"Hora",;					//Descricao
	"Hora",;					//Descricao SPA
	"Hora",;  					//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Informe a hora"} 
aHelpEng := {"Enter the time"} 
aHelpEsp := {"Informe la hora"} 
PutSX1Help("P"+"F2_HORA",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_CODEID",;	    		//Campo
	"C",;						//Tipo
	12,;						//Tamanho
	0,;							//Decimal
	"Cod.Ret.AT",;	 			//Titulo
	"Cod.Ret.AT",;				//Titulo SPA
	"Cod.Ret.AT",;				//Titulo ENG
	"Código Retorno AT",;		//Descricao
	"Código Retorno AT",;		//Descricao SPA
	"Código Retorno AT",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
aHelpEng := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
aHelpEsp := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
PutSX1Help("P"+"F2_CODEID",aHelpPor,aHelpEng,aHelpEsp,.T.)	

	
Aadd(aSX3,{"SF2",;				//Arquivo
	"",;						//Ordem
	"F2_HRCANC",;	    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora",;		 			//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"Hora",;					//Descricao
	"Hora",;					//Descricao SPA
	"Hora",;  					//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Informe a hora"} 
aHelpEng := {"Enter the time"} 
aHelpEsp := {"Informe la hora"} 
PutSX1Help("P"+"F2_HRCANC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF2",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F2_DTCANC",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Data Saida",;	  			    	//Titulo
			"Fecha Salida",;					//Titulo SPA
   			"Outflow Date",;					//Titulo ENG
   			"Data de Saida",;					//Descricao
   			"Fecha de Salida",; 				//Descricao SPA
			"Outflow Date",; 		  			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"dDataBase",;						//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de saída"} 
aHelpEng := {"Enter the outflow date"} 
aHelpEsp := {"Informe la fecha de salida"} 
PutSX1Help("P"+"F2_DTCANC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

	aAdd( aSX3, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'F4'																	, ; //X3_ORDEM
	'F2_USRINC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nome Usuario'															, ; //X3_TITSPA
	'Nome Usuario'															, ; //X3_TITENG
	'Nome do usuario'														, ; //X3_DESCRIC
	'Nome do usuario'														, ; //X3_DESCSPA
	'Nome do usuario'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME 
	
	aAdd( aSX3, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'F5'																	, ; //X3_ORDEM
	'F2_USRCANC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nome Usuario'															, ; //X3_TITSPA
	'Nome Usuario'															, ; //X3_TITENG
	'Nome do usuario'														, ; //X3_DESCRIC
	'Nome do usuario'														, ; //X3_DESCSPA
	'Nome do usuario'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'F6'																	, ; //X3_ORDEM
	'F2_MOTCANC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Canc'															, ; //X3_TITULO
	'Motivo Canc'															, ; //X3_TITSPA
	'Motivo Canc'															, ; //X3_TITENG
	'Motivo Cancelamento'													, ; //X3_DESCRIC
	'Motivo Cancelamento'													, ; //X3_DESCSPA
	'Motivo Cancelamento'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	

	
	Aadd(aSX3,{"SF2",;			//Arquivo
	"F8",;						//Ordem
	"F2_HORASAI",;	    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Saida",;	 			//Titulo
	"Hora Saida",;				//Titulo SPA
	"Hora Saida",;				//Titulo ENG
	"Hora Saida",;				//Descricao
	"Hora Saida",;				//Descricao SPA
	"Hora Saida",;				//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Hora Que Saiu a Mercadoria"} 
aHelpEng := {"Hora Que Salió la Mercancía"} 
aHelpEsp := {"Time Who Came to Merchandise"} 
PutSX1Help("P"+"F2_HORASAI",aHelpPor,aHelpEng,aHelpEsp,.T.)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina campo F2_HORA da estrutura para inclui-lo conforme caracteristicas acima ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))	
If SX3->(dbSeek("F2_HORA"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera tamanho do campo F2_MENNOTA caso ja existir na estrutura ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))    
If SX3->(dbSeek("F2_MENNOTA"))
    RecLock( "SX3", .F. )
    SX3->X3_TAMANHO := 254
    SX3->X3_TITULO  := "Obs factura"
    SX3->X3_TITSPA  := "Obs factura"
    SX3->X3_TITENG  := "Obs factura" 
    SX3->X3_DESCRIC := "Obs factura"
    SX3->X3_DESCSPA := "Obs factura"
    SX3->X3_DESCENG := "Obs factura"
    SX3->( MsUnlock() )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SD2 - Itens da NF Saida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{	"SD2",;	  		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"D2_MENPAD",;	  		  			//Campo
  			"C",;			  		  			//Tipo
 			03,;			  		  			//Tamanho
 			0,;				  	   				//Decimal
 			"Mens. Padrão",;			    	//Titulo
 			"Mens.Estand.",;					//Titulo SPA
			"Std Message",;						//Titulo ENG
 			"Mensagem padrão",; 				//Descricao
			"Mensaje Estandar",; 				//Descricao SPA
			"Standard Message",; 				//Descricao ENG
			"@!",;				   				//Picture
			'Vazio() .Or. ExistCpo("SM4")',;	//VALID
			X3_USADO_EMUSO,;					//USADO
			"",;				   				//RELACAO
 			"SM4",;				   				//F3
			1,;					   				//NIVEL
			X3_NAOOBRIGAT,;		   				//RESERV
			"",;								//CHECK
			"",;			   					//TRIGGER
			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
 			"A",;		 			  			//VISUAL
 			"R",;		 			  			//CONTEXT
 			"",;		 			  			//OBRIGAT
			"",;		 			  			//VLDUSER
			"",;//CBOX
			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
			"",;								//PICTVAR
 			"",;		 			   			//WHEN
			"",;					   			//INIBRW
			"",;		  			   			//SXG
			"",;		 			   			//FOLDER
			"S"})		 			   			//PYME 
aHelpPor := {"Motivo da isenção de impostos para ","artigos e serviços"} 
aHelpEng := {"Motivo da isenção de impostos para ","artigos e serviços"} 
aHelpEsp := {"Motivo da isenção de impostos para ","artigos e serviços"} 
PutSX1Help("P"+"D2_MENPAD",aHelpPor,aHelpEng,aHelpEsp,.T.)	
		  	

Aadd(aSX3,{"SD2",;				//Arquivo
	"",;						//Ordem
	"D2_DOCMAN",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Doc.Manual",;				//Titulo
	"Doc.Manual",;				//Titulo SPA
	"Doc.Manual",;				//Titulo ENG
	"Documento Manual",;		//Descricao
	"Documento Manual",;		//Descricao SPA
	"Documento Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Número do documento gerado ","manualmente"}
aHelpEng :={"Número do documento gerado ","manualmente"}
aHelpEsp :={"Número do documento gerado ","manualmente"}
PutSX1Help("P"+"D2_DOCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SD2",;				//Arquivo
	"",;						//Ordem
	"D2_SERMAN",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Série Manual",;			//Titulo
	"Série Manual",;			//Titulo SPA
	"Série Manual",;			//Titulo ENG
	"Série Doc. Manual",;		//Descricao
	"Série Doc. Manual",;		//Descricao SPA
	"Série Doc. Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Série correspondente ao","documento gerado manualmente"}
aHelpEng :={"Série correspondente ao","documento gerado manualmente"}
aHelpEsp :={"Série correspondente ao","documento gerado manualmente"}
PutSX1Help("P"+"D2_SERMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SD2 - Itens NF de Saida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(dbSeek("D2_DESC")) 

	If Empty(SX3->X3_VALID) .OR. ( !"Positivo()"$SX3->X3_VALID )
		RecLock( "SX3", .F. )
		SX3->X3_VALID  := Iif(Empty(SX3->X3_VALID),"Positivo()","Positivo() .AND. "+AllTrim(SX3->X3_VALID))
		SX3->( MsUnlock() )
	EndIf
		
EndIf

SX3->(DbSetOrder(2))
If SX3->(dbSeek("D2_DESCON")) 

	If Empty(SX3->X3_VALID) .OR. ( !"Positivo()"$SX3->X3_VALID )
		RecLock( "SX3", .F. )
		SX3->X3_VALID  := Iif(Empty(SX3->X3_VALID),"Positivo()","Positivo() .AND. "+AllTrim(SX3->X3_VALID))
		SX3->( MsUnlock() )
	EndIf
		
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SF1 - Cabecalho da NF Entrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{"SF1",;				//Arquivo
	"",;						//Ordem
	"F1_HASH   ",;				//Campo
	"C",;						//Tipo
	172,;						//Tamanho
	0,;							//Decimal
	"Ass Digital",;				//Titulo
	"Fir. Digital",;			//Titulo SPA
	"Digital Sign.",;			//Titulo ENG
	"Assinatura Digital",;		//Descricao
	"Firma Digital",;	   		//Descricao SPA
	"Digital Signature",;		//Descricao ENG
	"@!",;						//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Assinatura Digital"}
aHelpEng :={"Digital Signature"}
aHelpEsp :={"Firma Digital"}		
PutSX1Help("P"+"F1_HASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{	"SF1",;				//Arquivo
			"",;						//Ordem
			"F1_VERHASH   ",;			//Campo
			"C",;						//Tipo
			10,;						//Tamanho
			0,;							//Decimal
			"Versão Hash ",;			//Titulo
			"Version Hash",;			//Titulo SPA
			"Hash Version",;			//Titulo ENG
			"Versao Hash",;				//Descricao
			"Version Hash",;	   		//Descricao SPA
			"Hash Version",;  			//Descricao ENG
			"@!",;						//Picture
			"",;		   				//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Versão do Hash"}
aHelpEng :={"Hash Version"}
aHelpEsp :={"Version del Hash"}		
PutSX1Help("P"+"F1_VERHASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF1",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F1_IMP",;		  		  			//Campo
			"C",;			  		  			//Tipo
			1,;			  		  	    		//Tamanho
			0,;				  	   				//Decimal
			"Doc.Imp.",;	  			    	//Titulo
			"Doc.Imp.",;						//Titulo SPA
   			"Print Doc.",;		  				//Titulo ENG
   			"Documento Impresso",; 				//Descricao
   			"Documento Impreso",; 				//Descricao SPA
			"Printed Document",;	 			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_NAOUSADO,;					//USADO
   			"2",;				   				//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
			"1=Sim;2=Não",;						//CBOX
			"1=Sí;2=No",;						//CBOX SPA
			"1=Yes;2=No",;						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Determina se o documento já foi impresso"} 
aHelpEng := {"Determina si se imprimió el documento"} 
aHelpEsp := {"Determines whether the document has been printed"} 
PutSX1Help("P"+"F1_IMP",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{	"SF1",;						//Arquivo
			"",;						//Ordem
			"F1_DOCMAN",;				//Campo
			"C",;						//Tipo
			20,;						//Tamanho
			0,;							//Decimal
			"Doc.Manual",;				//Titulo
			"Doc.Manual",;				//Titulo SPA
			"Doc.Manual",;				//Titulo ENG
			"Documento Manual",;		//Descricao
			"Documento Manual",;		//Descricao SPA
			"Documento Manual",;  		//Descricao ENG
			"@!",;						//Picture
			"",;		   				//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
			"018",;						//SXG
			"",;						//FOLDER
			"S"})						//PYME
aHelpPor :={"Informe o número do documento gerado ","manualmente"}
aHelpEng :={"Informe o número do documento gerado ","manualmente"}
aHelpEsp :={"Informe o número do documento gerado ","manualmente"}
PutSX1Help("P"+"F1_DOCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{	"SF1",;				//Arquivo
			"",;						//Ordem
			"F1_SERMAN",;				//Campo
			"C",;						//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"Série Manual",;			//Titulo
			"Série Manual",;			//Titulo SPA
			"Série Manual",;			//Titulo ENG
			"Série Doc. Manual",;		//Descricao
			"Série Doc. Manual",;		//Descricao SPA
			"Série Doc. Manual",;  		//Descricao ENG
			"@!",;						//Picture
			"",;		   				//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEng :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEsp :={"Informe a série correspondente ao","documento gerado manualmente"}
PutSX1Help("P"+"F1_SERMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF1",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F1_EMIMAN",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Dt.Emis.Man",;  			    	//Titulo
			"Dt.Emis.Man",;					//Titulo SPA
   			"Dt.Emis.Man",;					//Titulo ENG
   			"Dt.Emissão Manual",;				//Descricao
   			"Dt.Emissão Manual",; 				//Descricao SPA
			"Dt.Emissão Manual",; 	  			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;			   					//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de emissão do documento manual"} 
aHelpEng := {"Informe a data de emissão do documento manual"} 
aHelpEsp := {"Informe a data de emissão do documento manual"} 
PutSX1Help("P"+"F1_EMIMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF1",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F1_HORA",;		  		  			//Campo
			"C",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Hora",;	  			    		//Titulo
			"Hora",;							//Titulo SPA
   			"Hora",;							//Titulo ENG
   			"Hora",;							//Descricao
   			"Hora",;		 					//Descricao SPA
			"Hora",; 				  			//Descricao ENG
   			"99:99:99",;		   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a hora"} 
aHelpEng := {"Enter the outflow time"} 
aHelpEsp := {"Informe la hora de salida"} 
PutSX1Help("P"+"F1_HORA",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{"SF1",;				//Arquivo
	"",;						//Ordem
	"F1_CODEID",;	    		//Campo
	"C",;						//Tipo
	12,;						//Tamanho
	0,;							//Decimal
	"Cod.Ret.AT",;	 			//Titulo
	"Cod.Ret.AT",;				//Titulo SPA
	"Cod.Ret.AT",;				//Titulo ENG
	"Código Retorno AT",;		//Descricao
	"Código Retorno AT",;		//Descricao SPA
	"Código Retorno AT",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
aHelpEng := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
aHelpEsp := {"Código de identificação de retorno"," dos documentos enviados para AT"} 
PutSX1Help("P"+"F1_CODEID",aHelpPor,aHelpEng,aHelpEsp,.T.)	


Aadd(aSX3,{"SF1",;				//Arquivo
	"",;						//Ordem
	"F1_HRCANC",;	    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora",;		 			//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"Hora",;					//Descricao
	"Hora",;					//Descricao SPA
	"Hora",;  					//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Informe a hora"} 
aHelpEng := {"Enter the time"} 
aHelpEsp := {"Informe la hora"} 
PutSX1Help("P"+"F1_HRCANC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF1",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F1_DTCANC",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Data Saida",;	  			    	//Titulo
			"Fecha Salida",;					//Titulo SPA
   			"Outflow Date",;					//Titulo ENG
   			"Data de Saida",;					//Descricao
   			"Fecha de Salida",; 				//Descricao SPA
			"Outflow Date",; 		  			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"dDataBase",;						//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de saída"} 
aHelpEng := {"Enter the outflow date"} 
aHelpEsp := {"Informe la fecha de salida"} 
PutSX1Help("P"+"F1_DTCANC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aAdd( aSX3, { ;
	'SF1'																	, ; //X3_ARQUIVO
	'C2'																	, ; //X3_ORDEM
	'F1_USRINC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nome Usuario'															, ; //X3_TITSPA
	'Nome Usuario'															, ; //X3_TITENG
	'Nome do usuario'														, ; //X3_DESCRIC
	'Nome do usuario'														, ; //X3_DESCSPA
	'Nome do usuario'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME 
	aAdd( aSX3, { ;
	'SF1'																	, ; //X3_ARQUIVO
	'C3'																	, ; //X3_ORDEM
	'F1_USRCANC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nome Usuario'															, ; //X3_TITSPA
	'Nome Usuario'															, ; //X3_TITENG
	'Nome do usuario'														, ; //X3_DESCRIC
	'Nome do usuario'														, ; //X3_DESCSPA
	'Nome do usuario'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
	
	aAdd( aSX3, { ;
	'SF1'																	, ; //X3_ARQUIVO
	'C4'																	, ; //X3_ORDEM
	'F1_MOTCANC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Canc'															, ; //X3_TITULO
	'Motivo Canc'															, ; //X3_TITSPA
	'Motivo Canc'															, ; //X3_TITENG
	'Motivo Cancelamento'													, ; //X3_DESCRIC
	'Motivo Cancelamento'													, ; //X3_DESCSPA
	'Motivo Cancelamento'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_OBRIGATO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina campo F1_HORA da estrutura para inclui-lo conforme caracteristicas acima ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))	
If SX3->(dbSeek("F1_HORA"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SD1 - Itens da NF Entrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{	"SD1",;	  		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"D1_MENPAD",;	  		  			//Campo
			"C",;			  		  			//Tipo
			03,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Mens. Padrão",;			    	//Titulo
			"Mens.Estand.",;					//Titulo SPA
			"Std Message",;						//Titulo ENG
			"Mensagem padrão",; 				//Descricao
			"Mensaje Estandar",; 				//Descricao SPA
			"Standard Message",; 				//Descricao ENG
			"@!",;				   				//Picture
			'Vazio() .Or. ExistCpo("SM4")',;	//VALID
			X3_USADO_EMUSO,;					//USADO
			"",;				   				//RELACAO
			"SM4",;				   				//F3
			1,;					   				//NIVEL
			X3_NAOOBRIGAT,;		   				//RESERV
			"",;								//CHECK
			"",;			   					//TRIGGER
			"S",;					 			//PROPRI
			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
			"R",;		 			  			//CONTEXT
			"",;		 			  			//OBRIGAT
			"",;		 			  			//VLDUSER
			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
			"",;								//PICTVAR
			"",;		 			   			//WHEN
			"",;					   			//INIBRW
			"",;		  			   			//SXG
			"",;		 			   			//FOLDER
			"S"})		 			   			//PYME 
aHelpPor := {"Motivo da isenção de impostos para ","produtos e serviços"} 
aHelpEng := {"Motivo da isenção de impostos para ","produtos e serviços"} 
aHelpEsp := {"Motivo da isenção de impostos para ","produtos e serviços"} 
PutSX1Help("P"+"D1_MENPAD",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SD1",;				//Arquivo
	"",;						//Ordem
	"D1_DOCMAN",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Doc.Manual.",;				//Titulo
	"Doc.Manual.",;				//Titulo SPA
	"Doc.Manual.",;				//Titulo ENG
	"Documento Manual",;		//Descricao
	"Documento Manual",;		//Descricao SPA
	"Documento Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Número do documento gerado ","manualmente"}
aHelpEng :={"Número do documento gerado ","manualmente"}
aHelpEsp :={"Número do documento gerado ","manualmente"}
PutSX1Help("P"+"d1_DOCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SD1",;				//Arquivo
	"",;						//Ordem                                           
		"D1_SERMAN",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Série Manual",;			//Titulo
	"Série Manual",;			//Titulo SPA
	"Série Manual",;			//Titulo ENG
	"Série Doc. Manual",;		//Descricao
	"Série Doc. Manual",;		//Descricao SPA
	"Série Doc. Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Série correspondente ao","documento gerado manualmente"}
aHelpEng :={"Série correspondente ao","documento gerado manualmente"}
aHelpEsp :={"Série correspondente ao","documento gerado manualmente"}
PutSX1Help("P"+"D1_SERMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

SX3->(DbSetOrder(2))
If SX3->(DbSeek("D1_VUNIT"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_WHEN) With "VldCpo()"
	MsUnlock()
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SF3 - Livros Fiscais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_HASH   ",;				//Campo
	"C",;						//Tipo
	172,;						//Tamanho
	0,;							//Decimal
	"Ass Digital",;				//Titulo
	"Fir. Digital",;			//Titulo SPA
	"Digital Sign.",;			//Titulo ENG
	"Assinatura Digital",;		//Descricao
	"Firma Digital",;	   		//Descricao SPA
	"Digital Signature",;		//Descricao ENG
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
aHelpPor :={"Assinatura Digital"}
aHelpEng :={"Digital Signature"}
aHelpEsp :={"Firma Digital"}		
PutSX1Help("P"+"F3_HASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_VERHASH   ",;			//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Versão Hash ",;			//Titulo
	"Version Hash",;			//Titulo SPA
	"Hash Version",;			//Titulo ENG
	"Versão Hash",;				//Descricao
	"Version Hash",;	   		//Descricao SPA
	"Hash Version",;  			//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Versão do Hash"}
aHelpEng :={"Hash Version"}
aHelpEsp :={"Version del Hash"}		
PutSX1Help("P"+"F3_VERHASH",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{	"SF3",;			   				//Arquivo
   			"",;							//Ordem
   			"F3_DIACTB ",;					//Campo
  			"C",;							//Tipo
   			02,;							//Tamanho
   			0,;								//Decimal
			"Cód Diário  ",;				//Titulo
			"Cod Diario  ",;				//Titulo SPA
			"Tax Rec. Cd.",;				//Titulo ENG
			"Cód Diário Contabilidade",;	//Descricao
			"Cod Diario Contabilidad",;		//Descricao SPA
			"Accounting Tax Rec. Code",;	//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			X3_USADO_NAOUSADO,;				//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"S",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"R",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME
aHelpPor :={"Informe o código do Diário da Contabilidade"} 
aHelpEng :={"Enter Accounting Tax Rec. Code"}	
aHelpEsp :={"Informe el Cod Diario Contabilidad"}
PutSX1Help("P"+"F3_DIACTB",aHelpPor,aHelpEng,aHelpEsp,.T.)   

Aadd(aSX3,{	"SF3",;			   				//Arquivo
   			"",;							//Ordem
   			"F3_NODIA  ",;					//Campo
  			"C",;							//Tipo
   			10,;							//Tamanho
   			0,;								//Decimal
			"Seq. Diário",;					//Titulo
			"Sec. Diario",;			  		//Titulo SPA
			"Tax Rec. Seq",;				//Titulo ENG
			"Seq. Diário Contabilidade",;	//Descricao
			"Sec. diario Contabilidad",;	//Descricao SPA
			"Acc. Tax Rec. Sequence",; 		//Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			X3_USADO_NAOUSADO,;				//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;								//NIVEL
			X3_NAOOBRIGAT,;					//RESERV
			"",;							//CHECK
			"",;							//TRIGGER
			"S",;							//PROPRI
			"N",;							//BROWSE
			"",;							//VISUAL
			"R",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;							//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME
aHelpPor :={"Informe a sequência do diário"} 
aHelpEng :={"Informe la secuencia del diario"}	
aHelpEsp :={"Enter the journal sequence"}
PutSX1Help("P"+"F3_NODIA",aHelpPor,aHelpEng,aHelpEsp,.T.)   

Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_DOCMAN",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Doc.Manual",;				//Titulo
	"Doc.Manual",;				//Titulo SPA
	"Doc.Manual",;				//Titulo ENG
	"Documento Manual",;		//Descricao
	"Documento Manual",;		//Descricao SPA
	"Documento Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"018",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
aHelpPor :={"Informe o número do documento gerado ","manualmente"}
aHelpEng :={"Informe o número do documento gerado ","manualmente"}
aHelpEsp :={"Informe o número do documento gerado ","manualmente"}
PutSX1Help("P"+"F3_DOCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_SERMAN",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Série Manual",;			//Titulo
	"Série Manual",;			//Titulo SPA
	"Série Manual",;			//Titulo ENG
	"Série Doc. Manual",;		//Descricao
	"Série Doc. Manual",;		//Descricao SPA
	"Série Doc. Manual",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEng :={"Informe a série correspondente ao","documento gerado manualmente"}
aHelpEsp :={"Informe a série correspondente ao","documento gerado manualmente"}
PutSX1Help("P"+"F3_SERMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SF3",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"F3_EMIMAN",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Dt.Emis.Man.",;  			    	//Titulo
			"Dt.Emis.Man.",;					//Titulo SPA
   			"Dt.Emis.Man.",;					//Titulo ENG
   			"Dt.Emissão Manual",;				//Descricao
   			"Dt.Emissão Manual",; 				//Descricao SPA
			"Dt.Emissão Manual",; 	  			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;			   					//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de emissão do documento manual"} 
aHelpEng := {"Informe a data de emissão do documento manual"} 
aHelpEsp := {"Informe a data de emissão do documento manual"} 
PutSX1Help("P"+"F3_EMIMAN",aHelpPor,aHelpEng,aHelpEsp,.T.)	


Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_ESTDIA",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Cód Diário  ",;			//Titulo
	"Cód Diário  ",;			//Titulo SPA
	"Cód Diário  ",;			//Titulo ENG
	"Código do Diário",;		//Descricao
	"Código do Diário",;		//Descricao SPA
	"Código do Diário",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe o Código do Diário"}
aHelpEng :={"Informe o Codigo do Diario"}
aHelpEsp :={"Informe o Codigo do Diario"}
PutSX1Help("P"+"F3_ESTDIA",aHelpPor,aHelpEng,aHelpEsp,.T.)		

Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_ESTNOD",;				//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Seq Diário    ",;			//Titulo
	"Seq Diário    ",;			//Titulo SPA
	"Seq Diário    ",;			//Titulo ENG
	"Sequência Diário",;		//Descricao
	"Sequência Diário",;		//Descricao SPA
	"Sequência Diário",;  		//Descricao ENG
	"@!",;						//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Informe a Sequência do Diário"}
aHelpEng :={"Informe a Sequência do Diário"}
aHelpEsp :={"Informe a Sequência do Diário"}
PutSX1Help("P"+"F3_ESTNOD",aHelpPor,aHelpEng,aHelpEsp,.T.)		


Aadd(aSX3,{"SF3",;				//Arquivo
	"",;						//Ordem
	"F3_HORA",;		    		//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora",;		 			//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"Hora",;					//Descricao
	"Hora",;					//Descricao SPA
	"Hora",;  					//Descricao ENG
	"99:99:99",;				//Picture
	"",;		   				//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor := {"Hora de geração da factura"} 
aHelpEng := {"Time of invoice generatio"} 
aHelpEsp := {"Hora de generac. de Fact."} 
PutSX1Help("P"+"F3_HORA",aHelpPor,aHelpEng,aHelpEsp,.T.)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina campo F3_HORA da estrutura para inclui-lo conforme caracteristicas acima ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))	
If SX3->(dbSeek("F3_HORA"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SFF - Lucros/Fundos Cooperativos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"SFF","","FF_CLASIVA",;     										
				"C",10,0,;
				"Classif. IVA","Clasif. IVA","Classif. IVA",;
				"Classificação do IVA","Clasificacion del IVA","Classification of IVA",;
	   			"@!",'Pertence("12345")',X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_OBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"1=RED;2=INT;3=NOR;4=ISE;5=OUT","1=RED;2=INT;3=NOR;4=ISE;5=OUT","1=RED;2=INT;3=NOR;4=ISE;5=OUT",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe a Classificação do IVA"} 
aHelpEng :={"Enter classification of IVA"}	
aHelpEsp :={"Informe la Clasificacion de IVA"}
PutSX1Help("P"+"FF_CLASIVA",aHelpPor,aHelpEng,aHelpEsp,.T.)   

AADD(aSX3,{"SFF","","FF_CLASIS",;     										
				"C",10,0,;
				"Classif. IS","Clasif. IS","IS Classif.",;
				"Classificação do SELO IS","Clasificacion Timbre IS","IS Seal Classification",;
	   			"@!",'Pertence("12345")',X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"1=RED;2=INT;3=NOR;4=ISE;5=OUT","1=RED;2=INT;3=NOR;4=ISE;5=OUT","1=RED;2=INT;3=NOR;4=ISE;5=OUT",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe a Classificação do SELO"} 
aHelpEng :={"Enter classification of Stamp duty"}	
aHelpEsp :={"Informe la Clasificacion de TIMBRE"}
PutSX1Help("P"+"FF_CLASIS",aHelpPor,aHelpEng,aHelpEsp,.T.)       

AADD(aSX3,{"SFF","","FF_DESCIS",;     										
				"C",255,0,;
				"Descr. IS","Descrip. IS","IS Desc.",;
				"Descrição do SELO IS","Descripcion Timbre IS","IS Seal Description",;
	   			"@!","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe a descrição do Imposto de Selo."} 
aHelpEng :={"Enter description of Stamp duty."}	
aHelpEsp :={"Informe la descripcion del Impuesto de Timbre."}
PutSX1Help("P"+"FF_DESCIS",aHelpPor,aHelpEng,aHelpEsp,.T.)  	   			  

AADD(aSX3,{"SFF","","FF_MONTAN",;     										
				"N",12,2,;
				"Montante","Monto","Amount",;
				"Montante","Monto","Amount",;
	   			"@E 999,999,999.99","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe o montante a ser considerado."} 
aHelpEng :={"Enter what remains to be considered."}	
aHelpEsp :={"Informe el valor que se considerara."}
PutSX1Help("P"+"FF_MONTAN",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			  

AADD(aSX3,{"SFF","","FF_DATAINI",;     										
				"D",8,0,;
				"Data Iní.","Fecha Ini.","St. Date",;
				"Data de Início da Vigência","Fecha Inicio de Vigencia","Start Effective Date",;
	   			"","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Data de início da vigência do Imposto."} 
aHelpEng :={"Beginning date of duty effectiveness."}	
aHelpEsp :={"Fecha de inicio de vigencia del Impuesto."}
PutSX1Help("P"+"FF_DATAINI",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			  
	   		  

AADD(aSX3,{"SFF","","FF_DATAFIM",;     										
				"D",8,0,;
				"Data Fim","Fecha Fin","End Date",;
				"Data de Fim da Vigência","Fecha Fin de Vigencia","End Effective Date",;
	   			"","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Data de fim da vigência do Imposto."} 
aHelpEng :={"End date of duty effectiveness."}	
aHelpEsp :={"Fecha final de vigencia del Impuesto.     "}
PutSX1Help("P"+"FF_DATAFIM",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			  

AADD(aSX3,{"SFF","","FF_PAIS",;     										
				"C",3,0,;
				"País","País","Country",;
				"País","País","Country",;
	   			"@!",'VldPais(M->FF_PAIS)',X3_USADO_EMUSO,;
	   			"","SYA",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R",X3_OBRIGAT,"",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe o país referente ao imposto."} 
aHelpEng :={"Enter country refarding duty."}	
aHelpEsp :={"Informe el pais a que el impuesto se refiere."}
PutSX1Help("P"+"FF_PAIS",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SFF - Lucros/Fundos Cooperativos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*Aberta a tabela 2x para garantir que o campo não está reservado antes de tentar o replace*/
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("FF_ALIQ"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_RESERV) With X3_RESER   
	MsUnlock()
EndIF

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("FF_ALIQ"))
    RecLock("SX3",.F.)       
   	Replace SX3->(X3_OBRIGAT) With "šÀ"
	MsUnlock()
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SYA - Paises ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"SYA","","YA_SGLLOC",;     										
				"C",2,0,;
				"Sigla País","Sigla Pais","Count.Acron.",;
				"Sigla País","Sigla País","Sigla País",;
	   			"@!","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R","","",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe a Sigla do país Ex. PT."} 
aHelpEng :={"Enter country acronym E.g. PT."}	
aHelpEsp :={"Informe la sigla el pais Ej. PT."}
PutSX1Help("P"+"YA_SGLLOC",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			   			  



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SFB - Impostos Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"SFB","","FB_CLASIMP",;     										
				"C",1,0,;
				"Classif.Imp.","Clasif. Imp.","Tax Clas.",;
				"Classificação do Imposto","Clasificacion del Impuesto","Tax Classification",;
	   			"@!",'Pertence("12")',X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R",X3_OBRIGAT,"",;
	   			"1=IVA;2=IS","1=IVA;2=IS","1=IVA;2=IS",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Informe a Classificação do Imposto"} 
aHelpEng :={"Enter classification of duty"}	
aHelpEsp :={"Informe la Clasificacion del Impuesto"}
PutSX1Help("P"+"FB_CLASIMP",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			   		   			  

AADD(aSX3,{"SFB","","FB_DATAINI",;     										
				"D",8,0,;
				"Data Iní.","Fecha Ini.","St. Date",;
				"Data de Início da Vigência","Fecha Inicio de Vigencia","Start Effective Date",;
	   			"","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R",X3_OBRIGAT,"",;
	   			"","","",;
	   			"","","",;
	   			"","",""})
	   			
aHelpPor :={"Data de início da vigência do Imposto."} 
aHelpEng :={"Beginning date of duty effectiveness."}	
aHelpEsp :={"Fecha de inicio de vigencia del Impuesto."}
PutSX1Help("P"+"FB_DATAINI",aHelpPor,aHelpEng,aHelpEsp,.T.) 	   			  

AADD(aSX3,{"SFB","","FB_DATAFIM",;     										
				"D",8,0,;
				"Data Fim","Fecha Fin","End Date",;
				"Data de Fim da Vigência","Fecha Fin de Vigencia","End Effective Date",;
	   			"","",X3_USADO_EMUSO,;
	   			"","",1,;
	   			X3_NAOOBRIGAT,"","",;
	   			"S","N","A",;
	   			"R",X3_OBRIGAT,"",;
	   			"","","",;
	   			"","","",;
	   			"","",""}) 
	   			
aHelpPor :={"Data de fim da vigência do Imposto."} 
aHelpEng :={"End date of duty effectiveness."}	
aHelpEsp :={"Fecha final de vigencia del Impuesto.     "}
PutSX1Help("P"+"FB_DATAFIM",aHelpPor,aHelpEng,aHelpEsp,.T.) 

AADD(aSX3,{	"SFB",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"FB_TIPALIQ",;		 	  			//Campo
			"C",;			  		  			//Tipo
			1,;			  		  	    		//Tamanho
			0,;				  	   				//Decimal
			"Tipo Aliq.",;	  			    	//Titulo
			"Tipo Aliq.",;						//Titulo SPA
   			"Tipo Aliq.",;		  				//Titulo ENG
   			"Tipo de Aliquota",; 				//Descricao
   			"Tipo de Aliquota",; 				//Descricao SPA
			"Tipo de Aliquota",;	 			//Descricao ENG
   			"@!",;				   				//Picture
			'Pertence(" NTRI")',;				//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;				   				//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_OBRIG,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
			"N=Normal;T=Intermedia;R=Reduzida;I=Isenta",;	//CBOX
			"N=Normal;T=Intermedia;R=Reduzida;I=Isenta",;	//CBOX SPA
			"N=Normal;T=Intermedia;R=Reduzida;I=Isenta",;	//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 


aHelpPor :={"Informe o Tipo de Aliquota"} 
aHelpEng :={"Informe o Tipo de Aliquota"}	
aHelpEsp :={"Informe o Tipo de Aliquota"}
PutSX1Help("P"+"FB_TIPALIQ",aHelpPor,aHelpEng,aHelpEsp,.T.) 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SFB - Impostos Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("FB_TIPALIQ"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoe efetuadas na tabela SA2 - Fornecedores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;			  	//Ordem
	"A2_NEND",;		  		//Campo
	"C",;			  		//Tipo
	10,;			  		//Tamanho
	0,;				  		//Decimal
	"Nr.Rua",;		   		//Titulo
	"Nro. Calle",;			//Titulo SPA
	"Street No.",;			//Titulo ENG
	"Número da Rua",;  		//Descricao
	"Numero Calle",;  		//Descricao SPA
	"Street Number",;	   	//Descricao ENG
	"@!",;		   			//Picture
	"",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"1",;					//FOLDER
	"S"})					//PYME	
aHelpPor :={"Informe o Número da Rua"} 
aHelpEng :={"Enter Street Number"}	
aHelpEsp :={"Informar el Numero de la Calle"}
PutSX1Help("P"+"A2_NEND",aHelpPor,aHelpEng,aHelpEsp,.T.)   


AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;			 	//Ordem
	"A2_NENDENT",;	  		//Campo
	"C",;			  		//Tipo
	10,;			  		//Tamanho
	0,;				  		//Decimal
	"Nr.Rua",;		   		//Titulo
	"Nro. Calle",;			//Titulo SPA
	"Street No.",;			//Titulo ENG
	"Número da Rua",;  		//Descricao
	"Numero Calle",;  		//Descricao SPA
	"Street Number",;	   	//Descricao ENG
	"@!",;		   			//Picture
	"",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME  	
aHelpPor :={"Informe o Número da Rua"} 
aHelpEng :={"Enter Street Number"}
aHelpEsp :={"Informar el Numero de la Calle"}
PutSX1Help("P"+"A2_NENDENT",aHelpPor,aHelpEng,aHelpEsp,.T.)
	

AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;			 	//Ordem
	"A2_ENDENT",;	  		//Campo
	"C",;			  		//Tipo
	50,;			  		//Tamanho
	0,;				  		//Decimal
	"Nome da Rua",;			//Titulo
	"Nombre Calle",;			//Titulo SPA
	"Street Name",;			//Titulo ENG
	"Nome da Rua",;			//Descricao
	"Nombre Calle",;			//Descricao SPA
	"Street Name",;			//Descricao ENG
	"@!",;		   			//Picture
	"",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME 
aHelpPor :={"Informe o Nome da Rua"} 
aHelpEng :={"Enter Street Name"}
aHelpEsp :={"Informar el Nombre de la Calle"}	
PutSX1Help("P"+"A2_ENDENT",aHelpPor,aHelpEng,aHelpEsp,.T.)
	
AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;		  		//Ordem
	"A2_MUNE",;		  		//Campo
	"C",;			  		//Tipo
	50,;			  		//Tamanho
	0,;				  		//Decimal
	"Localidade ",;			//Titulo
	"Locallidad ",;			//Titulo SPA
	"Location ",;			//Titulo ENG
	"Localidade ",;			//Descricao
	"Locallidad ",;			//Descricao SPA
	"Location ",;			//Descricao ENG
	"@!",;		   			//Picture
	"",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"N",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME      
aHelpPor :={"Informe a município"} 
aHelpEng :={"Enter City"}
aHelpEsp :={"Informar la Ciudad"}		
PutSX1Help("P"+"A2_MUNE",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;		  		//Ordem
	"A2_CEPE",;		  		//Campo
	"C",;			  		//Tipo
	7,;			  		//Tamanho
	0,;				  		//Decimal
	"Cód.Postal",;			//Titulo
	"Cod. postal",;			//Titulo SPA
	"Postal Code",;			//Titulo ENG
	"Código Postal",;		//Descricao
	"Código postal",;		//Descricao SPA
	"Postal Code",;	   		//Descricao ENG
	"@R 9999-999",;	  	//Picture
	"Vazio()  .Or. ExistCpo('SCG')",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"SCGPT",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME  
aHelpPor :={"Informe o Código Postal"} 
aHelpEng :={"Enter Postal Code"}
aHelpEsp :={"Informar el Codigo Postal"}		
PutSX1Help("P"+"A2_CEPE",aHelpPor,aHelpEng,aHelpEsp,.T.)		

AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;		  		//Ordem
	"A2_CODESTE",;	  		//Campo
	"C",;			  		//Tipo
	2,;	  			  		//Tamanho
	0,;				  		//Decimal
	"Cód.Dist.",;			//Titulo
	"Cod. Dist",;			//Titulo SPA
	"Dist. Code",;			//Titulo ENG
	"Código do Distrito",;			//Descricao
	"Codigo del Distrito",;			//Descricao SPA
	"District Code",;			//Descricao ENG
	"@!",;		   			//Picture
	"ExistCpo('SX5','12'+M->A2_EST)",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"12",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"S",;					//TRIGGER
	"",;					//PROPRI
	"N",;					//BROWSE
	"",;					//VISUAL
	"",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME
aHelpPor :={"Informe o Código do Distrito"} 
aHelpEng :={"Enter District Code"}
aHelpEsp :={"Informar el Código Distrito"}		
PutSX1Help("P"+"A2_CODESTE",aHelpPor,aHelpEng,aHelpEsp,.T.)	
 
AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;		  		//Ordem
	"A2_ESTE",;		  		//Campo
	"C",;			  		//Tipo
	50,;			  		//Tamanho
	0,;				  		//Decimal
	"Distrito",;			//Titulo
	"Distrito",;			//Titulo SPA
	"District",;			//Titulo ENG
	"Distrito",;			//Descricao
	"Distrito",;			//Descricao SPA
	"District",;			//Descricao ENG
	"@!S20",;	   			//Picture
	"",;		  	   		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_NAOOBRIGAT,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"V",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME
aHelpPor :={"Informe o Distrito"} 
aHelpEng :={"Enter District "}
aHelpEsp :={"Informar el Distrito"}		
PutSX1Help("P"+"A2_ESTE",aHelpPor,aHelpEng,aHelpEsp,.T.)	
	

AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;			  	//Ordem
	"A2_PAISE",;	  		//Campo
	"C",;			  		//Tipo
	3,;			  	   		//Tamanho
	0,;				  		//Decimal
	"País",;   				//Titulo
	"País",;	    		//Titulo SPA
	"Country",;				//Titulo ENG
	"País",;				//Descricao
	"País",;				//Descricao SPA
	"Country",;				//Descricao ENG
	"@!",;		   			//Picture
	"VldPais(M->A2_PAISE)",;  		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"SYA",;					//F3
	1,;						//NIVEL
	X3_OBRIG,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"",;					//CBOX
	"",;					//CBOX SPA
	"",;					//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME  	
aHelpPor :={"Informe o País"}
aHelpEng :={"Enter Country"}
aHelpEsp :={"Informar el Pais"}		
PutSX1Help("P"+"A2_PAISE",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{"SA2",;	  		//Arquivo
	cOrdem,;		  		//Ordem
	"A2_AUTOFAC",;	  		//Campo
	"C",;					//Tipo
	1,;						//Tamanho
	0,;						//Decimal
	"AutoFactura",;			//Titulo
	"AutoFactura",;			//Titulo SPA
	"AutoFactura",;			//Titulo ENG
	"AutoFactura",;			//Descricao
	"AutoFactura",;			//Descricao SPA
	"AutoFactura",;			//Descricao ENG
	"@!",;					//Picture
	'Pertence("01")',;		//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;					//RELACAO
	"",;					//F3
	1,;						//NIVEL
	X3_OBRIG,;			//RESERV
	"",;					//CHECK
	"",;					//TRIGGER
	"S",;					//PROPRI
	"N",;					//BROWSE
	"A",;					//VISUAL
	"R",;					//CONTEXT
	"",;					//OBRIGAT
	"",;					//VLDUSER
	"0=Não Resp. AutoFatura;1=Resp. AutoFatura",;	//CBOX
	"0=No Resp. AutoFactura;1=Resp. AutoFactura",;	//CBOX SPA
	"0=Not Resp. AutoFactura;1=Resp. AutoFactura",;	//CBOX ENG
	"",;					//PICTVAR
	"",;					//WHEN
	"",;					//INIBRW
	"",;					//SXG
	"3",;					//FOLDER
	"S"})					//PYME  
aHelpPor :={"Indicador da existência de acordo"    ,"de autofacturação entre o cliente " ,"e o fornecedor.Deve ser preenchido"," com '1'(um) se houver acordo "  ,"e com '0'(zero) no caso contrário."} 
aHelpEsp :={"Indicador de la existencia de"        ,"acuerdo de autofacturación entre el"," cliente y el proveedor.Debe "     ,"rellenarse con '1'(uno) si hay"  ," acuerdo y con '0'(cero) en caso"," contrario."}
aHelpEng :={"Indicator of self-invoicing agreement"," between customer and supplier.It"  ," must be filled out with '1'(one)" ,"if there is an agreement or with"," '0'(zero) otherwise."}		
PutSX1Help("P"+"A2_AUTOFAC",aHelpPor,aHelpEng,aHelpEsp,.T.)	
	
Aadd(aSX3,{"SA2",;				//Arquivo
	"",;						//Ordem
	"A2_PAISEMP",;		    	//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Pais Empresa",;			//Titulo
	"Pais Empresa",;			//Titulo SPA
	"Pais Empresa",;			//Titulo ENG
	"Pais Empresa",;	  		//Descricao
	"Pais Empresa",;	  		//Descricao SPA
	"Pais Empresa",;			//Descricao ENG
	"@!",;						//Picture
	'NaoVazio() .AND. Pertence("12")',; //VALID
	X3_USADO_EMUSO,;			//USADO
	'"1"',;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Não",;				//CBOX
	"1=Sim;2=Não",;				//CBOXSPA
	"1=Sim;2=Não",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
aHelpPor :={"País Empresa"} 
aHelpEng :={"País Empresa"}	
aHelpEsp :={"País Empresa"}
PutSX1Help("P"+"A2_PAISEMP",aHelpPor,aHelpEng,aHelpEsp,.T.)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SA2 - Fornecedores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(dbSeek("A2_CGC")) 
	If Empty(SX3->X3_WHEN)
		RecLock( "SX3", .F. )
		SX3->X3_WHEN := "INCLUI .OR. AlteraNIFFOR()"
		SX3->( MsUnlock() )
	EndIf
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("A2_AUTOFAC"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("A2_PAISE"))
    
    RecLock("SX3",.F.)   
    
    SX3->X3_RESERV := X3_OBRIG 
	SX3->X3_F3	   := "SYA"

	If AllTrim(SX3->X3_VALID)<>"VldPais(M->A1_PAISE)"
		SX3->X3_VALID := "VldPais(M->A2_PAISE)"
    EndIf

	SX3->(MsUnlock())
	
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("A2_GRPTRIB"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoe efetuadas na tabela SB1 - Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"SB1",;	  		   			//Arquivo
	cOrdem,;		  		  			//Ordem
	"B1_TPSAFT",;	  		  			//Campo
	"C",;			  		  			//Tipo
	01,;			  		  			//Tamanho
	0,;				  	   				//Decimal
	"Ind.Art/Serv",;			    	//Titulo
	"Ind. Prod/Serv",;					//Titulo SPA
	"Prod/Serv Ind.",;					//Titulo ENG
	"Indic.artigo ou serviço",; 		//Descricao
	"Indic.producto o servicio",; 		//Descricao SPA
	"Product or Service Indicator",; 	//Descricao ENG
	"@!",;				   				//Picture
	"",;	            	   			//VALID
	X3_USADO_EMUSO,;					//USADO
	"",;				   				//RELACAO
	"",;				   				//F3
	1,;					   				//NIVEL
	X3_OBRIG,;		   				//RESERV
	"",;								//CHECK
	"",;			   					//TRIGGER
	"S",;					 			//PROPRI
	"N",;		  			  			//BROWSE
	"A",;		 			  			//VISUAL
	"R",;		 			  			//CONTEXT
	"",;		 			  			//OBRIGAT
	"",;		 			  			//VLDUSER
	"P=Artigos;S=Serviços;O=Outros;I=Impostos",;	//CBOX
	"P=Productos;S=Servicios;O=Otros;I=Impuestos",;	//CBOX SPA
	"P=Products;S=Services;O=Others;I=Taxes",;	//CBOX ENG
	"",;								//PICTVAR
	"",;		 			   			//WHEN
	"",;					   			//INIBRW
	"",;		  			   			//SXG
	"2",;		 			   			//FOLDER
	"S"})		 			   			//PYME 
aHelpPor :={"Deve ser preenchido com:"   ,"'P'Artigos"  ,"'S'serviços" ,"'O'outros (ex: portes debitados)"    ,"'I'impostos, taxas e encargos parafiscais"} 
aHelpEng :={"It must be filled out with:","'P'Products" ,"'S'services" ,"'O'others (example: debited freight)","'I'taxes, fees and social insurance expenses"}                            
aHelpEsp :={"Debe rellenarse con:    "   ,"'P'Productos","'S'servicios","'O'otros (ej: valores debitados)"    ,"'I'impuestos, tasas y encargos parafiscales"}
PutSX1Help("P"+"B1_TPSAFT",aHelpPor,aHelpEng,aHelpEsp,.T.)	
		  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos da tabela SA2 - Fornecedores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If dbSeek("B1_DESC") 

	If Empty(SX3->X3_WHEN) 
		RecLock( "SX3", .F. )
		SX3->X3_WHEN := "INCLUI .OR. AltDesPro()"
		SX3->( MsUnlock() )
	EndIf
		
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("B1_TPSAFT"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF


SX3->(DbSetOrder(2))
If SX3->(DbSeek("B1_GRTRIB"))
    RecLock("SX3",.F.)   
    SX3->X3_RESERV := X3_OBRIG
	SX3->(MsUnlock())
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoe efetuadas nas tabelas SC5/SC6 - Cabecalho/Itens do PV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{	"SC5",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C5_CHAPA",;	  		  			//Campo
			"C",;			  		  			//Tipo
			10,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Pl.Camião",;	  			    	//Titulo
			"Pl.Caminon",;						//Titulo SPA
   			"Truck L. Pl.",;					//Titulo ENG
   			"Placa do Camião",; 				//Descricao
   			"Placa del Camion",; 				//Descricao SPA
			"Truck License Plate",; 			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;				   				//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a placa do camião"} 
aHelpEng := {"Enter the truck license plate"} 
aHelpEsp := {"Informe la placa del camion"} 
PutSX1Help("P"+"C5_CHAPA",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SC5",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C5_LOCCARG",;	  		  			//Campo
			"C",;			  		  			//Tipo
			40,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Local Carga",;	  			    	//Titulo
			"Lugar Carga",;						//Titulo SPA
   			"Load Loc.",;						//Titulo ENG
   			"Local de Carga",;	 				//Descricao
   			"Lugar  de Carga",; 				//Descricao SPA
			"Load Location",; 					//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe o local de carga"} 
aHelpEng := {"Enter the load location"} 
aHelpEsp := {"Informe el lugar de carga"} 
PutSX1Help("P"+"C5_LOCCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SC5",;	  				//Arquivo
			cOrdem,;		  		//Ordem
			"C5_MUNCARG",;	  		//Campo
			"C",;			  		//Tipo
			40,;			  		//Tamanho
			0,;				  		//Decimal
			"Mun.Carga ",;			//Titulo
			"Mun.Carga ",;			//Titulo SPA
			"Mun.Carga ",;			//Titulo ENG
			"Município de Carga",;	//Descricao
			"Município de Carga",;	//Descricao SPA
			"Município de Carga",;	//Descricao ENG
			"@!",;		   			//Picture
			"",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"N",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME      
aHelpPor :={"Informe o município de carga"} 
aHelpEng :={"Informe o município de carga"}
aHelpEsp :={"Informe o município de carga"}		
PutSX1Help("P"+"C5_MUNCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SC5",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"C5_CEPCARG",;	  		//Campo
			"C",;			  		//Tipo
			7,;			  			//Tamanho
			0,;				  		//Decimal
			"Cód.Pos. Car",;		//Titulo
			"Cód.Pos. Car",;		//Titulo SPA
			"Cód.Pos. Car",;		//Titulo ENG
			"Código Postal Carga",;	//Descricao
			"Código Postal Carga",;	//Descricao SPA
			"Código Postal Carga",;	//Descricao ENG
			"@R 9999-999",;		  	//Picture
			"Vazio()  .Or. ExistCpo('SCG')",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"SCGPT",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME  
aHelpPor :={"Informe o Código Postal do local ","de carga"} 
aHelpEng :={"Informe o Código Postal do local ","de carga"}
aHelpEsp :={"Informe o Código Postal do local ","de carga"}		
PutSX1Help("P"+"C5_CEPCARG",aHelpPor,aHelpEng,aHelpEsp,.T.)		

Aadd(aSX3,{	"SC5",;						//Arquivo
			cOrdem,;					//Ordem
			"C5_PAISCAR",;				//Campo
			"C",;						//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"País Carga",;				//Titulo
			"País Carga",;				//Titulo SPA
			"País Carga",;	  			//Titulo ENG
			"País de Carga",;	   		//Descricao
			"País de Carga",;			//Descricao SPA
			"País de Carga",;			//Descricao ENG
			"@!",;						//Picture
			"VldPais(M->C5_PAISCAR)",;	//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"SYA",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Código do país do local de carga"}
aHelpEng :={"Código do país do local de carga"}
aHelpEsp :={"Código do país do local de carga"}		
PutSX1Help("P"+"C5_PAISCAR",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SC5",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C5_LOCDESC",;	  		  			//Campo
			"C",;			  		  			//Tipo
			40,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Local Desc.",;	  			    	//Titulo
			"Lugar Desc.",;						//Titulo SPA
   			"Unload Loc.",;						//Titulo ENG
   			"Local de Descarga",;				//Descricao
   			"Lugar de Descarga",; 				//Descricao SPA
			"Unload Location",;   	   			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe o local de descarga"} 
aHelpEng := {"Enter the unload location"} 
aHelpEsp := {"Informe el lugar de descarga"} 
PutSX1Help("P"+"C5_LOCDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SC5",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"C5_MUNDESC",;	  		//Campo
			"C",;			  		//Tipo
			40,;			  		//Tamanho
			0,;				  		//Decimal
			"Mun.Descarga",;		//Titulo
			"Mun.Descarga",;		//Titulo SPA
			"Mun.Descarga",;		//Titulo ENG
			"Município de Descarga",;	//Descricao
			"Município de Descarga",;	//Descricao SPA
			"Município de Descarga",;	//Descricao ENG
			"@!",;		   			//Picture
			"",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"N",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME      
aHelpPor :={"Informe o município de descarga"} 
aHelpEng :={"Informe o município de descarga"}
aHelpEsp :={"Informe o município de descarga"}		
PutSX1Help("P"+"C5_MUNDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SC5",;			  		//Arquivo
			cOrdem,;		  		//Ordem
			"C5_CEPDESC",;	  		//Campo
			"C",;			  		//Tipo
			7,;			  			//Tamanho
			0,;				  		//Decimal
			"Cód.Pos. Des",;		//Titulo
			"Cód.Pos. Des",;		//Titulo SPA
			"Cód.Pos. Des",;		//Titulo ENG
			"Cód. Postal Descarga",;//Descricao
			"Cód. Postal Descarga",;//Descricao SPA
			"Cód. Postal Descarga",;//Descricao ENG
			"@R 9999-999",;	  		//Picture
			"Vazio()  .Or. ExistCpo('SCG')",;		  	   		//VALID
			X3_USADO_EMUSO,;		//USADO
			"",;					//RELACAO
			"SCGPT",;					//F3
			1,;						//NIVEL
			X3_NAOOBRIGAT,;			//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"",;					//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME  
aHelpPor :={"Informe o Código Postal do local ","de descarga"} 
aHelpEng :={"Informe o Código Postal do local ","de descarga"}
aHelpEsp :={"Informe o Código Postal do local ","de descarga"}		
PutSX1Help("P"+"C5_CEPDESC",aHelpPor,aHelpEng,aHelpEsp,.T.)		


Aadd(aSX3,{	"SC5",;						//Arquivo
			cOrdem,;					//Ordem
			"C5_PAISDES",;				//Campo
			"C",;						//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"País Descarga",;			//Titulo
			"País Descarga",;			//Titulo SPA
			"País Descarga",;			//Titulo ENG
			"País de Descarga",;   		//Descricao
			"País de Descarga",;		//Descricao SPA
			"País de Descarga",;		//Descricao ENG
			"@!",;						//Picture
			"VldPais(M->C5_PAISDES)",;	//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"SYA",;						//F3
			1,;							//NIVEL
			X3_NAOOBRIGAT,;				//RESERV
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
aHelpPor :={"Código do país do local de descarga"}
aHelpEng :={"Código do país do local de descarga"}
aHelpEsp :={"Código do país do local de descarga"}		
PutSX1Help("P"+"C5_PAISDES",aHelpPor,aHelpEng,aHelpEsp,.T.)	

AADD(aSX3,{	"SC5",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C5_DTSAIDA",;	  		  			//Campo
			"D",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Data Saída",;	  			    	//Titulo
			"Fecha Salida",;					//Titulo SPA
   			"Outflow Date",;					//Titulo ENG
   			"Data de Saída",;					//Descricao
   			"Fecha de Salida",; 				//Descricao SPA
			"Outflow Date",; 		  			//Descricao ENG
   			"@!",;				   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"dDataBase",;						//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a data de saída"} 
aHelpEng := {"Enter the outflow date"} 
aHelpEsp := {"Informe la fecha de salida"} 
PutSX1Help("P"+"C5_DTSAIDA",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{	"SC5",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C5_HORA",;		  		  			//Campo
			"C",;			  		  			//Tipo
			08,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Hora",;	  			    		//Titulo
			"Hora",;							//Titulo SPA
   			"Hora",;							//Titulo ENG
   			"Hora",;							//Descricao
   			"Hora",;		 					//Descricao SPA
			"Hora",; 				  			//Descricao ENG
   			"99:99:99",;		   				//Picture
			"",;								//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;								//RELACAO
 			"",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Informe a hora de saída"} 
aHelpEng := {"Enter the outflow time"} 
aHelpEsp := {"Informe la hora de salida"} 
PutSX1Help("P"+"C5_HORA",aHelpPor,aHelpEng,aHelpEsp,.T.)	


AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_ENDCAR",;                        //Campo
            "C",;                               //Tipo
            100,;                                //Tamanho
            0,;                                 //Decimal
            "Morada carga",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Morada de carga",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe a morada de carga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_ENDCAR",aHelpPor,aHelpEng,aHelpEsp,.T.)   


AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_NENDCAR",;                        //Campo
            "C",;                               //Tipo
            6,;                                //Tamanho
            0,;                                 //Decimal
            "Num morada",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Numero da morada",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe o nnumero da morada de carga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_NENDCAR",aHelpPor,aHelpEng,aHelpEsp,.T.)   




AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_CBAICAR",;                        //Campo
            "C",;                               //Tipo
            6,;                                //Tamanho
            0,;                                 //Decimal
            "Freguesia",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Freguesia",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "SCF",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe a freguesia da morada de carga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_CBAICAR",aHelpPor,aHelpEng,aHelpEsp,.T.)   



AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_ENDDES",;                        //Campo
            "C",;                               //Tipo
            100,;                                //Tamanho
            0,;                                 //Decimal
            "Morada desca",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Morada de descarga",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe a morada de descarga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_ENDDES",aHelpPor,aHelpEng,aHelpEsp,.T.)   


AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_NENDDES",;                        //Campo
            "C",;                               //Tipo
            6,;                                //Tamanho
            0,;                                 //Decimal
            "Num morada",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Numero da morada",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe o numero da morada de descarga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_NENDDES",aHelpPor,aHelpEng,aHelpEsp,.T.)   



AADD(aSX3,{ "SC5",;                             //Arquivo
            cOrdem,;                            //Ordem
            "C5_CBAIDES",;                        //Campo
            "C",;                               //Tipo
            6,;                                //Tamanho
            0,;                                 //Decimal
            "Freguesia",;                       //Titulo
            "",;                                  //Titulo SPA
            "",;                                //Titulo ENG
            "Freguesia",;                 //Descricao
            "",;                                //Descricao SPA
            "",;                              //Descricao ENG
            "@!",;                              //Picture
            "",;                                //VALID
            X3_USADO_EMUSO,;                    //USADO
            "",;                                //RELACAO
            "SCF",;                                //F3
            1,;                                 //NIVEL
            X3_NAOOBRIGAT,;                     //RESERV
            "",;                                //CHECK
            "",;                                //TRIGGER
            "S",;                               //PROPRI
            "N",;                               //BROWSE
            "A",;                               //VISUAL
            "R",;                               //CONTEXT
            "",;                                //OBRIGAT
            "",;                                //VLDUSER
            "",;                                //CBOX
            "",;                                //CBOX SPA
            "",;                                //CBOX ENG
            "",;                                //PICTVAR
            "",;                                //WHEN
            "",;                                //INIBRW
            "",;                                //SXG
            "",;                                //FOLDER
            "S"})                               //PYME 
aHelpPor := {"Informe a freguesia da morada de descarga"} 
aHelpEng := {""} 
aHelpEsp := {""} 
PutSX1Help("P"+"C5_CBAIDES",aHelpPor,aHelpEng,aHelpEsp,.T.)   





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina campo C5_HORA da estrutura para inclui-lo conforme caracteristicas acima ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))	
If SX3->(dbSeek("C5_HORA"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

AADD(aSX3,{	"SC6",;	  		   		   			//Arquivo
   			cOrdem,;		  		  			//Ordem
			"C6_MENPAD",;	  		  			//Campo
			"C",;			  		  			//Tipo
			03,;			  		  			//Tamanho
			0,;				  	   				//Decimal
			"Mens. Padrão",;			    	//Titulo
			"Mens.Estand.",;					//Titulo SPA
   			"Std Message",;						//Titulo ENG
   			"Mensagem padrão ",; 				//Descricao
   			"Mensaje Estandar",; 				//Descricao SPA
			"Standard Message",; 				//Descricao ENG
   			"@!",;				   				//Picture
			'Vazio() .Or. ExistCpo("SM4")',;	//VALID
   			X3_USADO_EMUSO,;					//USADO
   			"",;				   				//RELACAO
 			"SM4",;				   				//F3
  			1,;					   				//NIVEL
 			X3_NAOOBRIGAT,;		   				//RESERV
 			"",;								//CHECK
 			"",;			   					//TRIGGER
  			"S",;					 			//PROPRI
 			"N",;		  			  			//BROWSE
			"A",;		 			  			//VISUAL
  			"R",;		 			  			//CONTEXT
  			"",;		 			  			//OBRIGAT
 			"",;		 			  			//VLDUSER
  			"",;								//CBOX
 			"",;		 			  			//CBOX SPA
			"",;		 						//CBOX ENG
  			"",;								//PICTVAR
			"",;		 			   			//WHEN
 			"",;					   			//INIBRW
 			"",;		  			   			//SXG
 			"",;		 			   			//FOLDER
 			"S"})		 			   			//PYME 
aHelpPor := {"Motivo da isenção de impostos para ","artigos e serviços"} 
aHelpEng := {"Motivo de exencion de impuestos    ","para productos y servicios"} 
aHelpEsp := {"Reason for tax exemption for       ","products and services"} 
PutSX1Help("P"+"C6_MENPAD",aHelpPor,aHelpEng,aHelpEsp,.T.)	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para criacao dos campos de impostos nas tabelas SC5/SC6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI:= 1 To 5
	aAdd( aSX3, { ;
	'SC5'																				, ; //X3_ARQUIVO
	cOrdem																				, ; //X3_ORDEM
	'C5_VALIMP'+Str(nI,1)																, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	12																					, ; //X3_TAMANHO
	2																					, ; //X3_DECIMAL
	'Valor Imp. '+Str(nI,1)																, ; //X3_TITULO
	'Valor Imp.'																		, ; //X3_TITSPA
	'Tax Value'																			, ; //X3_TITENG
	'Valor do Imposto '+Str(nI,1)														, ; //X3_DESCRIC
	'Valor del Impuesto'																, ; //X3_DESCSPA
	'Tax Value'																			, ; //X3_DESCENG
	'@E 99,999,999,999.99'																, ; //X3_PICTURE
	'MAFISREF("NF_VALIV'+Str(nI,1)+'","MT100",M->C5_VALIMP'+Str(nI,1)+')'			, ; //X3_VALID
	X3_USADO_NAOUSADO	  																, ; //X3_USADO
	''																	   				, ; //X3_RELACAO
	''																	  				, ; //X3_F3
	1																	  				, ; //X3_NIVEL
	''																	  				, ; //X3_RESERV
	''																	   				, ; //X3_CHECK
	''																	  				, ; //X3_TRIGGER
	''																	   				, ; //X3_PROPRI
	'N'																	   				, ; //X3_BROWSE
	'V'																	  				, ; //X3_VISUAL
	'R'																	 				, ; //X3_CONTEXT
	''																	  				, ; //X3_OBRIGAT
	''																	 				, ; //X3_VLDUSER
	'' 														   							, ; //X3_CBOX
	''	 														   						, ; //X3_CBOXSPA
	''														   							, ; //X3_CBOXENG
	''															   						, ; //X3_PICTVAR
	''																   					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																	   				, ; //X3_GRPSXG
	''																	  				, ; //X3_FOLDER
	''																	  				} ) //X3_PYME

	aAdd( aSX3, { ;
	'SC5'																				, ; //X3_ARQUIVO
	cOrdem																				, ; //X3_ORDEM
	'C5_BASIMP'+Str(nI,1)																, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	12																					, ; //X3_TAMANHO
	2																					, ; //X3_DECIMAL
	'Base Imp. '+Str(nI,1)																, ; //X3_TITULO
	'Base Imp.'																			, ; //X3_TITSPA
	'Tax Base'																			, ; //X3_TITENG
	'Base de Cálculo Imposto '+Str(nI,1)												, ; //X3_DESCRIC
	'Base Calculo Impuesto'																, ; //X3_DESCSPA
	'Tax Calculation Basis'																, ; //X3_DESCENG
	'@E 99,999,999,999.99'																, ; //X3_PICTURE
	'MAFISREF("NF_BASEIV'+Str(nI,1)+'","MT100",M->C5_BASIMP'+Str(nI,1)+')'			, ; //X3_VALID
	X3_USADO_NAOUSADO	  																, ; //X3_USADO
	''																	   				, ; //X3_RELACAO
	''																	  				, ; //X3_F3
	1																	  				, ; //X3_NIVEL
	''																	  				, ; //X3_RESERV
	''																	   				, ; //X3_CHECK
	''																	  				, ; //X3_TRIGGER
	''																	   				, ; //X3_PROPRI
	'N'																	   				, ; //X3_BROWSE
	'V'																	  				, ; //X3_VISUAL
	'R'																	 				, ; //X3_CONTEXT
	''																	  				, ; //X3_OBRIGAT
	''																	 				, ; //X3_VLDUSER
	'' 														   							, ; //X3_CBOX
	''	 														   						, ; //X3_CBOXSPA
	''														   							, ; //X3_CBOXENG
	''															   						, ; //X3_PICTVAR
	''																   					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																	   				, ; //X3_GRPSXG
	''																	  				, ; //X3_FOLDER
	''																	  				} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'SC6'																				, ; //X3_ARQUIVO
	cOrdem											   									, ; //X3_ORDEM
	'C6_VALIMP'+Str(nI,1)															, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	12																					, ; //X3_TAMANHO
	2																					, ; //X3_DECIMAL
	'Valor Imp '+Str(nI,1)													   			, ; //X3_TITULO
	'Valor Imp'																			, ; //X3_TITSPA
	'Tax Value'																			, ; //X3_TITENG
	'Valor do Imposto '+Str(nI,1)														, ; //X3_DESCRIC
	'Valor del Impuesto'																, ; //X3_DESCSPA
	'Tax Value'																			, ; //X3_DESCENG
	'@E 99,999,999,999.99'																, ; //X3_PICTURE
	'MAFISREF("IT_VALIV'+Str(nI,1)+'","MT100",M->C6_VALIMP'+Str(nI,1)+')'			, ; //X3_VALID 'MAFISREF("IT_VALIV'+aImpVal[i]+'","MT100",M->C6_VALIMP'+aImpVal[i]+')'				, ; //X3_VALID
	X3_USADO_EMUSO 		  																, ; //X3_USADO
	''																	   				, ; //X3_RELACAO
	''																	  				, ; //X3_F3
	1																	  				, ; //X3_NIVEL
	''																	  				, ; //X3_RESERV
	''																	   				, ; //X3_CHECK
	''																	  				, ; //X3_TRIGGER
	''																	   				, ; //X3_PROPRI
	'N'																	   				, ; //X3_BROWSE
	'V'																	  				, ; //X3_VISUAL
	'R'																	 				, ; //X3_CONTEXT
	''																	  				, ; //X3_OBRIGAT
	''																	 				, ; //X3_VLDUSER
	'' 														   							, ; //X3_CBOX
	''	 														   						, ; //X3_CBOXSPA
	''														   							, ; //X3_CBOXENG
	''															   						, ; //X3_PICTVAR
	''																   					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																	   				, ; //X3_GRPSXG
	''																	  				, ; //X3_FOLDER
	''																	  				} ) //X3_PYME

	aAdd( aSX3, { ;
	'SC6'																				, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	'C6_BASIMP'+Str(nI,1)																, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	12																					, ; //X3_TAMANHO
	2																					, ; //X3_DECIMAL
	'Base Imp. '+Str(nI,1) 													   			, ; //X3_TITULO
	'Base Imp.'																			, ; //X3_TITSPA
	'Tax Base'																			, ; //X3_TITENG
	'Base de Calculo Imposto '+Str(nI,1)													, ; //X3_DESCRIC
	'Base Calculo Impuesto'																, ; //X3_DESCSPA
	'Tax Calculation Basis'																, ; //X3_DESCENG
	'@E 99,999,999,999.99'																, ; //X3_PICTURE
	'MAFISREF("IT_BASEIV'+Str(nI,1)+'","MT100",M->C6_BASIMP'+Str(nI,1)+')'			, ; //X3_VALID
	X3_USADO_EMUSO 		  																, ; //X3_USADO
	''																	   				, ; //X3_RELACAO
	''																	  				, ; //X3_F3
	1																	  				, ; //X3_NIVEL
	''																	  				, ; //X3_RESERV
	''																	   				, ; //X3_CHECK
	''																	  				, ; //X3_TRIGGER
	''																	   				, ; //X3_PROPRI
	'N'																	   				, ; //X3_BROWSE
	'V'																	  				, ; //X3_VISUAL
	'R'																	 				, ; //X3_CONTEXT
	''																	  				, ; //X3_OBRIGAT
	''																	 				, ; //X3_VLDUSER
	'' 														   							, ; //X3_CBOX
	''	 														   						, ; //X3_CBOXSPA
	''														   							, ; //X3_CBOXENG
	''															   						, ; //X3_PICTVAR
	''																   					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																	   				, ; //X3_GRPSXG
	''																	  				, ; //X3_FOLDER
	''																	  				} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'SC6'																				, ; //X3_ARQUIVO
	cOrdem																				, ; //X3_ORDEM
	'C6_ALQIMP'+Str(nI,1)																, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	5																					, ; //X3_TAMANHO
	2																					, ; //X3_DECIMAL
	'Aliq. Imp. '+Str(nI,1)														   		, ; //X3_TITULO
	'Aliq. Imp.'																		, ; //X3_TITSPA
	'Tax Rate'																			, ; //X3_TITENG
	'Alíquota do Imposto '+Str(nI,1)													, ; //X3_DESCRIC
	'Alicuota del Impuesto '															, ; //X3_DESCSPA
	'Tax Rate'																			, ; //X3_DESCENG
	'@E 999.99'																			, ; //X3_PICTURE
	'MaFisRef("IT_ALIQIV'+Str(nI,1)	+'","MT100",M->C6_ALQIMP'+Str(nI,1)+')'		, ; //X3_VALID
	X3_USADO_EMUSO 		  																, ; //X3_USADO
	''																	   				, ; //X3_RELACAO
	''																	  				, ; //X3_F3
	1																	  				, ; //X3_NIVEL
	''																	  				, ; //X3_RESERV
	''																	   				, ; //X3_CHECK
	''																	  				, ; //X3_TRIGGER
	''																	   				, ; //X3_PROPRI
	'N'																	   				, ; //X3_BROWSE
	'V'																	  				, ; //X3_VISUAL
	'R'																	 				, ; //X3_CONTEXT
	''																	  				, ; //X3_OBRIGAT
	''																	 				, ; //X3_VLDUSER
	'' 														   							, ; //X3_CBOX
	''	 														   						, ; //X3_CBOXSPA
	''														   							, ; //X3_CBOXENG
	''															   						, ; //X3_PICTVAR
	''																   					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																	   				, ; //X3_GRPSXG
	''																	  				, ; //X3_FOLDER
	''																	  				} ) //X3_PYME
Next nI


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua alteracoes dos campos das tabelas SC5 - Cabecalho do PV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_DESC1")) .AND. SX3->X3_USADO != X3_USADO_NAOUSADO
		RecLock("SX3",.F.)
		SX3->X3_USADO := X3_USADO_NAOUSADO
		MsUnlock()
Endif    

SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_DESC2")) .AND. SX3->X3_USADO != X3_USADO_NAOUSADO
		RecLock("SX3",.F.)
		SX3->X3_USADO := X3_USADO_NAOUSADO
		MsUnlock()
Endif   

SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_DESC3")) .AND. SX3->X3_USADO != X3_USADO_NAOUSADO
		RecLock("SX3",.F.)
		SX3->X3_USADO := X3_USADO_NAOUSADO
		MsUnlock()
Endif   

SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_DESC4")) .AND. SX3->X3_USADO != X3_USADO_NAOUSADO
		RecLock("SX3",.F.)
		SX3->X3_USADO := X3_USADO_NAOUSADO
		MsUnlock()
Endif   

SX3->(DbSetOrder(2))
If SX3->(dbSeek("C5_DOCGER")) 
	RecLock( "SX3", .F. )
	SX3->X3_VALID  := 'Vazio() .OR. Pertence("1|2|3|4")'
	SX3->X3_CBOX    := "1=Factura;2=Guia de Transporte;3=Entrega Futura;4=Guia de Remessa"
	SX3->X3_CBOXSPA := "1=Factura;2=Factura de Transporte;3=Entrega Futura;4=Factura de Envio"
	SX3->X3_CBOXENG := "1=Invoice;2=Transportation Form;3=Future Deliver;4=Remittance Form"
	SX3->( MsUnlock() )
EndIf


SX3->(DbSetOrder(2))    
If SX3->(dbSeek("C5_MENNOTA"))
    RecLock( "SX3", .F. )
    SX3->X3_TAMANHO := 254
    SX3->X3_TITULO  := "Obs factura"
    SX3->X3_TITSPA  := "Obs factura"
    SX3->X3_TITENG  := "Obs factura" 
    SX3->X3_DESCRIC := "Obs factura"
    SX3->X3_DESCSPA := "Obs factura"
    SX3->X3_DESCENG := "Obs factura"
    SX3->( MsUnlock() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SFP - Tabela de Serie/Sub-Series ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSX3,{	"SFP",;			   				//Arquivo
   			"20",;							//Ordem
   			"FP_TPREFSU",;					//Campo
  			"N",;							//Tipo
   			1,;								//Tamanho
   			0,;				   				//Decimal
			"Tam.Pref.Suf",;   				//Titulo
			"Tam.Pref.Suf",;  				//Titulo SPA
			"Tam.Pref.Suf",;  				//Titulo ENG
			"Tamanho Pref.Suf",;			//Descricao
			"Tamanho Pref.Suf",;			//Descricao SPA
			"Tamanho Pref.Suf",;			//Descricao ENG
			"9",;			   				//Picture
			"NaoVazio()",;	 				//VALID
			X3_USADO_EMUSO,;   				//USADO
			"",;			   				//RELACAO
			"",;							//F3
			1,;				   				//NIVEL
			X3_RESER,;		   				//RESERV
			"",;			 				//CHECK
			"",;			 				//TRIGGER
			"S",;			 				//PROPRI
			"S",;			 				//BROWSE
			"A",;							//VISUAL
			"R",;							//CONTEXT
			"",; 					       //OBRIGAT
			"",;			  				//VLDUSER
			"",;			  				//CBOX
			"",;			  				//CBOX SPA
			"",;							//CBOX ENG
			"",;			 				//PICTVAR
			'fwfldget("FP_USAPRSU") != "3"',;//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"",;							//FOLDER
			"S"})							//PYME	 	   			  
	   			
aHelpPor :={"Tamanho do prefixo e sufixo"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_TPREFSU",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{	"SFP",;			   	//Arquivo
   			"10",;				//Ordem
   			"FP_NUMATU",;		//Campo
  			"C",;				//Tipo
   			Posicione("SXG",1,"018","XG_SIZE"),;	//Tamanho
   			0,;					//Decimal
			"Num.Act.",;			//Titulo
			"Num.Atu",;			//Titulo SPA
			"Num.Atu",;			//Titulo ENG
			"Numeração Actual",;	//Descricao
			"Numeracao Actual",;	//Descricao SPA
			"Numeracao Actual",; //Descricao ENG
			Replicate("9",Posicione("SXG",1,"018","XG_SIZE")),;		//Picture
			"NaoVazio()",;				//VALID
			X3_USADO_EMUSO,;	//USADO
			"",;				//RELACAO
			"",;				//F3
			1,;					//NIVEL
			X3_RESER,;			//RESERV
			"",;				//CHECK
			"",;				//TRIGGER
			"S",;				//PROPRI
			"S",;				//BROWSE
			"A",;				//VISUAL
			"R",;				//CONTEXT
			X3_NAOOBRIGAT,;		//OBRIGAT
			"",;				//VLDUSER
			"",;				//CBOX
			"",;				//CBOX SPA
			"",;				//CBOX ENG
			"",;				//PICTVAR
			"",;				//WHEN
			"",;				//INIBRW
			"018",;				//SXG
			"",;				//FOLDER
			"S"})				//PYME	 	   			  
	   			
aHelpPor :={"Numeração Actual"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_NUMATU",aHelpPor,aHelpEng,aHelpEsp,.T.)    

Aadd(aSX3,{	"SFP",;			   	   			//Arquivo
   			"14",;							//Ordem
   			"FP_USAPRSU",;				   	//Campo
  			"C",;						   	//Tipo
   			1,;							   	//Tamanho
   			0,;							   	//Decimal
			"Usa Pref.Suf",;			   	//Titulo
			"Usa Pref.Suf",;			  	//Titulo SPA
			"Usa Pref.Suf",;			  	//Titulo ENG
			"Usa Prefixo Sufixo",;		  	//Descricao
			"Usa Prefixo Sufixo",;		 	//Descricao SPA
			"Usa Prefixo Sufixo",; 		  	//Descricao ENG
			"@!",;						  	//Picture
			'NaoVazio() .AND. Pertence("123") .AND. AtuTamPref()',;	//VALID
			X3_USADO_EMUSO,;			  	//USADO
			"3",;						  	//RELACAO
			"",;						  	//F3
			1,;							  	//NIVEL
			X3_RESER,;					  	//RESERV
			"",;						  	//CHECK
			"",;						   	//TRIGGER
			"S",;							//PROPRI
			"S",;							//BROWSE
			"A",;							//VISUAL
			"R",;							//CONTEXT
			X3_NAOOBRIGAT,;				 	//OBRIGAT
			"",;							//VLDUSER
			"1=Prefixo;2=Sufixo;3=Nenhum",;	//CBOX
			"1=Prefixo;2=Sufixo;3=Nenhum",;	//CBOX SPA
			"1=Prefixo;2=Sufixo;3=Nenhum",;	//CBOX ENG
			"",;						 	//PICTVAR
			'fwfldget("FP_USAPRSU") != "3"',;//WHEN
			"",;						 	//INIBRW
			"",;						 	//SXG
			"",;							//FOLDER
			"S"})						 	//PYME	 	   			  
	   			
aHelpPor :={"Usa Prefixo ou Sufixo"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_USAPRSU",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{	"SFP",;			   	//Arquivo
   			"09",;				//Ordem
   			"FP_PREFSUF",;		//Campo
  			"C",;				//Tipo
   			9,;					//Tamanho
   			0,;					//Decimal
			"Pref.Suf",;		//Titulo
			"Pref.Suf",;		//Titulo SPA
			"Pref.Suf",;		//Titulo ENG
			"Prefixo e Sufixo",;//Descricao
			"Prefixo e Sufixo",;//Descricao SPA
			"Prefixo e Sufixo",;//Descricao ENG
			"999999999",;		//Picture
			"",;				//VALID
			X3_USADO_EMUSO,;	//USADO
			"",;				//RELACAO
			"",;				//F3
			1,;					//NIVEL
			X3_RESER,;			//RESERV
			"",;				//CHECK
			"S",;				//TRIGGER
			"S",;				//PROPRI
			"S",;				//BROWSE
			"A",;				//VISUAL
			"R",;				//CONTEXT
			"",;		        //OBRIGAT
			"",;				//VLDUSER
			"",;				//CBOX
			"",;				//CBOX SPA
			"",;				//CBOX ENG
			"",;				//PICTVAR
			"",;				//WHEN
			"",;				//INIBRW
			"",;				//SXG
			"",;				//FOLDER
			"S"})				//PYME	 	   			  
	   			
aHelpPor :={"Prefixo e Sufixo"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_PREFSUF",aHelpPor,aHelpEng,aHelpEsp,.T.)

Aadd(aSX3,{	"SFP",;			   		//Arquivo
   			"16",;					//Ordem
   			"FP_CAPACIT",;			//Campo
  			"C",;					//Tipo
   			1,;						//Tamanho
   			0,;						//Decimal
			"Capacitação",;			//Titulo
			"Capacitação",;			//Titulo SPA
			"Capacitação",;			//Titulo ENG
			"Capacitação",;			//Descricao
			"Capacitacao",;			//Descricao SPA
			"Capacitacao",; 		//Descricao ENG
			"@!",;					//Picture
			'NaoVazio() .AND. Pertence("12") .AND. VldTipSer()',; //VALID
			X3_USADO_EMUSO,;		//USADO
			'IIF( GetMV( "MV_EMPCAPA" ) == cEmpAnt, "1", "2" )',; //RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_RESER,;				//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"S",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			X3_NAOOBRIGAT,;			//OBRIGAT
			"",;					//VLDUSER
			"1=Sim;2=Nao",;			//CBOX
			"1=Sim;2=Nao",;			//CBOX SPA
			"1=Sim;2=Nao",;			//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})					//PYME
			
aHelpPor :={"Capacitação"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_CAPACIT",aHelpPor,aHelpEng,aHelpEsp,.T.)	 	   			  
	   			 
	   			
Aadd(aSX3,{	"SFP",;			   		//Arquivo
   			"17",;					//Ordem
   			"FP_PROCMAN",;			//Campo
  			"C",;					//Tipo
   			1,;						//Tamanho
   			0,;						//Decimal
			"Proc.Manual",;	   		//Titulo
			"Proc.Manual",;			//Titulo SPA
			"Proc.Manual",;			//Titulo ENG
			"Processo Manual",;		//Descricao
			"Processo Manual",;		//Descricao SPA
			"Processo Manual",; 	//Descricao ENG
			"@!",;					//Picture
			'NaoVazio() .AND. Pertence("12") .AND. VldTipSer()',;//VALID
			X3_USADO_EMUSO,;		//USADO
			"'2'",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_RESER,;				//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"S",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			X3_NAOOBRIGAT,;			//OBRIGAT
			"",;					//VLDUSER
			"1=Sim;2=Nao",;			//CBOX
			"1=Sim;2=Nao",;			//CBOX SPA
			"1=Sim;2=Nao",;			//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})
	   			
aHelpPor :={"Processamento Manual"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_PROCMAN",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{	"SFP",;			//Arquivo
   			"18",;			//Ordem
   			"FP_USO",;		//Campo
  			"C",;			//Tipo
   			1,;				//Tamanho
   			0,;				//Decimal
			"Uso",;			//Titulo
			"Uso",;			//Titulo SPA
			"Uso",;			//Titulo ENG
			"Uso",;			//Descricao
			"Uso",;			//Descricao SPA
			"Uso",; 		//Descricao ENG
			"",;			//Picture
			"",;			//VALID
			X3_USADO_EMUSO,;//USADO
			"",;			//RELACAO
			"",;			//F3
			1,;				//NIVEL
			X3_RESER,;		//RESERV
			"",;			//CHECK
			"",;			//TRIGGER
			"S",;			//PROPRI
			"N",;			//BROWSE
			"A",;			//VISUAL
			"R",;			//CONTEXT
			X3_NAOOBRIGAT,;	//OBRIGAT
			"",;			//VLDUSER
			"",;			//CBOX
			"",;			//CBOX SPA
			"",;			//CBOX ENG
			"",;			//PICTVAR
			"",;			//WHEN
			"",;			//INIBRW
			"",;			//SXG
			"",;			//FOLDER
			"S"})
	   			
aHelpPor :={"Uso"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_USO",aHelpPor,aHelpEng,aHelpEsp,.T.)   

Aadd(aSX3,{	"SFP",;			   	//Arquivo
   			"11",;				//Ordem
   			"FP_VIGINI",;		//Campo
  			"D",;				//Tipo
   			8,;					//Tamanho
   			0,;					//Decimal
			"Vig.Inicial",;		//Titulo
			"Vig.Inicial",;		//Titulo SPA
			"Vig.Inicial",;		//Titulo ENG
			"Data de Vigência Inicial",;//Descricao
			"Data de Vigência Inicial",;//Descricao SPA
			"Data de Vigência Inicial",;//Descricao ENG
			"",;				//Picture
			"",;				//VALID
			X3_USADO_EMUSO,;	//USADO
			"",;				//RELACAO
			"",;				//F3
			1,;					//NIVEL
			X3_RESER,;			//RESERV
			"",;				//CHECK
			"",;				//TRIGGER
			"S",;				//PROPRI
			"S",;				//BROWSE
			"A",;				//VISUAL
			"R",;				//CONTEXT
			X3_NAOOBRIGAT,;		//OBRIGAT
			"",;				//VLDUSER
			"",;				//CBOX
			"",;				//CBOX SPA
			"",;				//CBOX ENG
			"",;				//PICTVAR
			"",;				//WHEN
			"",;				//INIBRW
			"",;				//SXG
			"",;				//FOLDER
			"S"})
	   			
aHelpPor :={"Vigência Inicial"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_VIGINI",aHelpPor,aHelpEng,aHelpEsp,.T.)                           

Aadd(aSX3,{	"SFP",;			   	//Arquivo
   			"12",;				//Ordem
   			"FP_VIGFIN",;		//Campo
  			"D",;				//Tipo
   			8,;					//Tamanho
   			0,;					//Decimal
			"Vig.Final",;		//Titulo
			"Vig.Final",;		//Titulo SPA
			"Vig.Final",;		//Titulo ENG
			"Data de Vigência Final",;//Descricao
			"Data de Vigência Final",;//Descricao SPA
			"Data de Vigência Final",;//Descricao ENG
			"",;				//Picture
			"",;				//VALID
			X3_USADO_EMUSO,;	//USADO
			"",;				//RELACAO
			"",;				//F3
			1,;					//NIVEL
			X3_RESER,;			//RESERV
			"",;				//CHECK
			"",;				//TRIGGER
			"S",;				//PROPRI
			"S",;				//BROWSE
			"A",;				//VISUAL
			"R",;				//CONTEXT
			X3_NAOOBRIGAT,;		//OBRIGAT
			"",;				//VLDUSER
			"",;				//CBOX
			"",;				//CBOX SPA
			"",;				//CBOX ENG
			"",;				//PICTVAR
			"",;				//WHEN
			"",;				//INIBRW
			"",;				//SXG
			"",;				//FOLDER
			"S"})
	   			
aHelpPor :={"Vigência Final"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_VIGFIN",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{	"SFP",;			//Arquivo
   			"02",;			//Ordem
   			"FP_ITEM",;		//Campo
  			"N",;			//Tipo
   			3,;				//Tamanho
   			0,;				//Decimal
			"Item",;		//Titulo
			"Item",;		//Titulo SPA
			"Item",;		//Titulo ENG
			"Item",;		//Descricao
			"Item",;		//Descricao SPA
			"Item",; 		//Descricao ENG
			"999",;			//Picture
			"",;			//VALID
			X3_USADO_EMUSO,;//USADO
			"",;			//RELACAO
			"",;			//F3
			1,;				//NIVEL
			X3_RESER,;		//RESERV
			"",;			//CHECK
			"",;			//TRIGGER
			"S",;			//PROPRI
			"S",;			//BROWSE
			"V",;			//VISUAL
			"R",;			//CONTEXT
			X3_NAOOBRIGAT,;	//OBRIGAT
			"",;			//VLDUSER
			"",;			//CBOX
			"",;			//CBOX SPA
			"",;			//CBOX ENG
			"",;			//PICTVAR
			"",;			//WHEN
			"",;			//INIBRW
			"",;			//SXG
			"",;			//FOLDER
			"S"})
	   			
aHelpPor :={"Item"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_ITEM",aHelpPor,aHelpEng,aHelpEsp,.T.) 

Aadd(aSX3,{	"SFP",;			   	//Arquivo
   			"21",;				//Ordem
   			"FP_DTULT",;		//Campo
  			"D",;				//Tipo
   			8,;					//Tamanho
   			0,;					//Decimal
			"Dt Últ.Util.",;	//Titulo
			"Dt Últ.Util.",;	//Titulo SPA
			"Dt Últ.Util.",;	//Titulo ENG
			"Data Última Utiliz.",;	//Descricao
			"Data Última Utiliz",;	//Descricao SPA
			"Data Última Utiliz",; 	//Descricao ENG
			"",;				//Picture
			"",;				//VALID
			X3_USADO_EMUSO,;	//USADO
			"",;				//RELACAO
			"",;				//F3
			1,;					//NIVEL
			X3_RESER,;			//RESERV
			"",;				//CHECK
			"",;				//TRIGGER
			"S",;				//PROPRI
			"N",;				//BROWSE
			"V",;				//VISUAL
			"R",;				//CONTEXT
			"",;		//OBRIGAT
			"",;				//VLDUSER
			"",;				//CBOX
			"",;				//CBOX SPA
			"",;				//CBOX ENG
			"",;				//PICTVAR
			"",;				//WHEN
			"",;				//INIBRW
			"",;				//SXG
			"",;				//FOLDER
			"S"})
	   			
aHelpPor :={"Data da última utilização"} 
aHelpEng := aHelpEsp := aHelpPor
PutSX1Help("P"+"FP_DTULT",aHelpPor,aHelpEng,aHelpEsp,.T.)   
                                                         

Aadd(aSX3,{	"SFP",;			   		//Arquivo
   			"17",;					//Ordem
   			"FP_RESTBKP",;			//Campo
  			"C",;					//Tipo
   			1,;						//Tamanho
   			0,;						//Decimal
			"Rest.Backup",;	   		//Titulo
			"Rest.Backup",;			//Titulo SPA
			"Rest.Backup",;			//Titulo ENG
			"Rest.Backup",;			//Descricao
			"Rest.Backup",;	  		//Descricao SPA
			"Rest.Backup",;    		//Descricao ENG
			"@!",;					//Picture
			'NaoVazio() .AND. Pertence("12") .AND. VldTipSer()',;//VALID
			X3_USADO_EMUSO,;		//USADO
			"'2'",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			X3_RESER,;				//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"S",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			X3_NAOOBRIGAT,;			//OBRIGAT
			"",;					//VLDUSER
			"1=Sim;2=Nao",;			//CBOX
			"1=Sim;2=Nao",;			//CBOX SPA
			"1=Sim;2=Nao",;			//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"S"})
	   			
aHelpPor := {"Define se a série sera utilizada   ","para documentos recuperados através","de duplicados devido a perda de ","back-up"} 
aHelpEsp := {"Define se a série sera utilizada   ","para documentos recuperados através","de duplicados devido a perda de ","back-up"} 
aHelpEng := {"Define se a série sera utilizada   ","para documentos recuperados através","de duplicados devido a perda de ","back-up"} 
PutSX1Help("P"+"FP_RESTBKP",aHelpPor,aHelpEng,aHelpEsp,.T.) 



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela SFP - Tabela de Serie/Sub-Series ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os campos criados da SFP e faz uma nova ordem dos campos³
//³Somente para Portugal.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (DbSeek("FP_FILUSO"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "03"
    Replace SX3->(X3_VISUAL) With "V"

	SX3->( MsUnlock() )

EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_SERIE"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM)   With "04"
    Replace SX3->(X3_F3)      With "01"
    Replace SX3->(X3_PICTURE) With "NNN"
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_NUMINI"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "05"
    Replace SX3->(X3_USADO) With X3_USADO_NAOUSADO
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_NUMFIM"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "06"
    Replace SX3->(X3_USADO) With X3_USADO_NAOUSADO
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_CAI"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "07"
    Replace SX3->(X3_USADO) With X3_USADO_NAOUSADO
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_ESPECIE"))

    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM)   With "08"
    Replace SX3->(X3_VALID)   With 'NaoVazio() .AND. Pertence("123456789AB")'
    Replace SX3->(X3_CBOX)    With '1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD;A=RCD;B=RFB'
    Replace SX3->(X3_CBOXSPA) With '1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD;A=RCD;B=RFB'
    Replace SX3->(X3_CBOXENG) With '1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD;A=RCD;B=RFB'
    
	MsUnlock() 
	
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_ATIVO"))
    RecLock("SX3",.F.)   
    SX3->X3_ORDEM   := "13"
    SX3->X3_RESERV  := X3_RESER
    SX3->X3_OBRIGAT := X3_NAOOBRIGAT
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_DTAVAL"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "15"
    Replace SX3->(X3_USADO) With X3_USADO_NAOUSADO
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_NRCERT"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_ORDEM) With "19"
    Replace SX3->(X3_USADO) With X3_USADO_NAOUSADO
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_NUMATU"))
    RecLock("SX3",.F.)   
    SX3->X3_PICTURE := Replicate("9",Posicione("SXG",1,"018","XG_SIZE"))
    MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_PREFSUF"))
    RecLock("SX3",.F.)   
    SX3->X3_PICTURE := "999999999"
    MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("FP_TPREFSU"))
    RecLock("SX3",.F.)   
    SX3->X3_VALID := "NaoVazio()"
    MsUnlock()
EndIF


SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_CEPCARG"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_VALID) With "Vazio()  .Or. ExistCpo('SCG')"
    Replace SX3->(X3_F3) With "SCGPT"
    Replace SX3->(X3_PICTURE)  With "@R 9999-999" 
	MsUnlock()
EndIF


SX3->(DbSetOrder(2))
If SX3->(DbSeek("C5_CEPDESC"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_VALID) With "Vazio()  .Or. ExistCpo('SCG')"
    Replace SX3->(X3_F3) With "SCGPT"
    Replace SX3->(X3_PICTURE)  With "@R 9999-999" 
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("F2_CEPCARG"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_VALID) With "Vazio()  .Or. ExistCpo('SCG')"
    Replace SX3->(X3_F3) With "SCGPT"
    Replace SX3->(X3_PICTURE)  With "@R 9999-999" 
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("F2_CEPDESC"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_VALID) With "Vazio()  .Or. ExistCpo('SCG')"
    Replace SX3->(X3_F3) With "SCGPT"
    Replace SX3->(X3_PICTURE)  With "@R 9999-999" 
	MsUnlock()
EndIF

SX3->(DbSetOrder(2))
If SX3->(DbSeek("A2_CEPE"))
    RecLock("SX3",.F.)   
    Replace SX3->(X3_VALID) With "Vazio()  .Or. ExistCpo('SCG')"
    Replace SX3->(X3_F3) With "SCGPT"
    Replace SX3->(X3_PICTURE)  With "@R 9999-999" 
	MsUnlock()
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutencoes efetuadas na tabela CCP - Tabela de Equivalencias ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
AADD(aSX3,{"CCP",cOrdem,"CCP_FILIAL","C",2,0,;
		"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System",;
		"@!","",X3_USADO_NAOUSADO,"","",1,;
		X3_RESER,"","","S","N","","","","",;
		"","","","","","","","",""})
aPHelpPor	:=	{"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	           
AADD(aSX3,{"CCP",cOrdem,"CCP_COD","C",4,0,;
		"Código","Codigo","Codigo","Cód.Tabela Equivalência","Cód.Tabela Equivalência","Cód.Tabela Equivalência",;
		"@!","",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","A","R",X3_OBRIGAT,"",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Informe código da Tabela ","de Equivalência"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CCP",cOrdem,"CCP_VORIGE","C",6,0,;
		"VLR ORIGEM","VLR ORIGEM","VLR ORIGEM","Conteúdo de Origem","Conteudo de Origem","Conteudo de Origem",;
		"@!","VldTbEq(2)",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","A","R",X3_OBRIGAT,"",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Informe o conteúdo a ser transcrito pelo"," campo destino."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_VORIGE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CCP",cOrdem,"CCP_DESCR","C",20,0,;
		"DESCRICAO","DESCRICAO","DESCRICAO","Nome da Tabela","Nome da Tabela","Nome da Tabela",;
		"@!","",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","A","R",X3_OBRIGAT,"",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Informe o nome a ser utilizado pela","Tabela"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
AADD(aSX3,{"CCP",cOrdem,"CCP_VDESTI","C",20,0,;
		"V.DESTINO","V.DESTINO","V.DESTINO","Conteúdo do Destino","Conteúdo do Destino","Conteúdo do Destino",;
		"@!","",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","","","","",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Informe o conteúdo a ser utilizado na","transcrição do campo origem"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_VDESTI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CCP",cOrdem,"CCP_ARQUIV","C",3,0,;
		"FICHEIRO","FICHEIRO","FICHEIRO","Sigla do Ficheiro","Sigla do Ficheiro","Sigla do Ficheiro",;
		"@!","",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","","","","",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Se necessário, informe a sigla da tabela ","do SX3 a ser utilizada para consistência","do conteúdo do campo origem."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_ARQUIV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CCP",cOrdem,"CCP_CAMPO","C",10,0,;
		"CAMPO","CAMPO","CAMPO","Campo do Ficheiro","Campo do Ficheiro","Campo do Ficheiro",;
		"@!","",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","S","S","","","","",;
		"","","","","","","","3",""})
aPHelpPor	:=	{"Informe o Nome do Campo correspondente","ao ficheiro para fazer a consistência do","conteúdo de origem."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCP_CAMPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	           



Aadd(aSX3,{"CT1",;				//Arquivo
	"11",;						//Ordem
	"CT1_CODCAT",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Categoria    ",;			//Titulo
	"Categoria    ",;			//Titulo SPA
	"Category     ",;			//Titulo ENG
	"Codigo de Categoria",;		//Descricao
	"Codigo de Categoria",;		//Descricao SPA
	"Category Code",;  	    	//Descricao ENG
	"@!",;						//Picture
	'Pertence("123456")',;  	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIG,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=GR;2=GA;3=GM;4=AR;5=AA;6=AM",;//CBOX
	"1=GR;2=GA;3=GM;4=AR;5=AA;6=AM",;//CBOX SPA
	"1=GR;2=GA;3=GM;4=AR;5=AA;6=AM",;//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	""})						//PYME
aHelpPor :={"GR-Conta de 1.º grau da contabilidade" ,;
			"geral" 								,;
			"GA-Conta agregadora ou integradora da" ,;
			"contabilidade geral"                   ,;
			"GM-Conta de movimento da contabilidade",;
			"geral"									,;
			"AR-Conta de 1.º grau da contabilidade" ,;
			"analítica"								,;
			"AA-Conta agregadora ou integradora da" ,;
			"contabilidade analítica"				,;
			"AM-Conta de movimento da contabilidade",;
			"analítica"}
aHelpEsp :={"GR-Cuenta de 1.º grado de la "  		,;
			"contabilidad general"					,;
			"GA-Cuenta agregadora o"				,;
			"integradora de la contabilidad general",;
			"GM-Cuenta de movimiento de la "		,;
			"contabilidad general"					,;
			"AR-Cuenta de 1.º grado de la "			,;
			"contabilidad analítica"				,;
			"EA-Cuenta agregadora o integradora "	,;
			"de la contabilidad alítica"			,;
			"AM-Cuenta de movimiento de la "		,;
			"contabilidad analítica"}
aHelpEng :={"GR-Account of 1st degree of the general",;
			" accounting"						     ,;
			"GA-Account agregadora or integradora of",;
			"the general accounting"				 ,;
			"GM-Account of movement of the general"  ,;
			"accounting"							 ,;
			"AR-Account of 1st degree of the "       ,;
			"analytical accounting"					 ,;
			"EA-Account agregadora or integradora of",;
			" the accounting alítica",;
			"AM-Account of movement of the analytical",;
			" accounting"}
PutSX1Help("P"+"CT1_CODCAT",aHelpPor,aHelpEng,aHelpEsp,.T.)		

//OSMAR
SX3->(DbSetOrder(2))	
If SX3->(dbSeek("CT2_CODPAR"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf	
If SX3->(dbSeek("CT5_CODPAR"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf
If SX3->(dbSeek("CTK_CODPAR"))
	RecLock( "SX3", .F. )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

If SX3->(dbSeek("CT5_CODCLI"))
	RecLock( "SX3", .F. )
    Replace SX3->X3_TAMANHO With 200
    SX3->( MsUnlock() )
EndIf

If SX3->(dbSeek("CT5_CODFOR"))
	RecLock( "SX3", .F. )
    Replace SX3->X3_TAMANHO With 200
    SX3->( MsUnlock() )
EndIf

aAdd( aSX3, {'CT2','78','CT2_CODPAR','C',30,0,'Cod.Partic.','Cod.Partic.','Participant','Codigo do Participante','Codigo do Participante','Code of Participant','@!','',X3_USADO_EMUSO,'','',1,	"¦+",'','','','S','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'CT5','40','CT5_CODPAR','C',30,0,'Cod.Partic.','Cod.Partic.','Participant','Codigo do Participante','Codigo do Participante','Code of Participant','@!','',X3_USADO_EMUSO,'','',1,	"¦+",'','','','S','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'CTK','44','CTK_CODPAR','C',30,0,'Cod.Partic.','Cod.Partic.','Participant','Codigo do Participante','Codigo do Participante','Code of Participant','@!','',X3_USADO_EMUSO,'','',1,	"¦+",'','','','S','','','','','','','','','','','','','S'} )

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(Padr(aSX3[i,3],10)))
			If Empty(aSX3[i,2])
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("A actualizar o Dicionário de Dados...") 
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Alteraram-se as estruturas das seguintes tabelas: '+cAlias+CHR(13)+CHR(10)
EndIf


SXG->(dbSetOrder(1)) //XG_GRUPO
If SXG->(dbSeek("018"))
	RecLock("SXG",.F.)
    SXG->XG_SIZEMIN := 6
    SXG->XG_SIZEMAX := 20
    SXG->(MsUnlock())
EndIf    

Return cTexto       


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GRAVtuSX7 ³ Autor ³Bruno Schmidt         ³ Data ³23/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criação SX7     						                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GRAVtuSX7()
Local cTexto := ""

dbSelectArea("SX7") 
SX7->(dbSetOrder(1)) 
RecLock("SX7")
	SX7->X7_CAMPO  := "A2_CODESTE"        				
	SX7->X7_SEQUENC:= "001"
	SX7->X7_REGRA  := "Posicione('SX5',1,xFilial('SX5')+'12'+M->A2_CODESTE,'X5DESCRI()')"
	SX7->X7_CDOMIN := "A2_ESTE"
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_ALIAS  := ""
	SX7->X7_ORDEM  := 0
	SX7->X7_CHAVE  := ""
	SX7->X7_CONDIC := ""
	SX7->X7_PROPRI := "S"

MsUnLock() 

dbSelectArea("SX7") 
SX7->(dbSetOrder(1)) 
If SX7->(DbSeek("C6_QTDVEN"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA  := "M->C6_QTDVEN * M->C6_PRCVEN"
	SX7->X7_CDOMIN := "C6_VALOR"

	MsUnLock()
Else
	RecLock("SX7",.T.)
	SX7->X7_CAMPO  := "C6_QTDVEN"        				
	SX7->X7_SEQUENC:= "001"
	SX7->X7_REGRA  := "M->C6_QTDVEN * M->C6_PRCVEN"
	SX7->X7_CDOMIN := "C6_VALOR"
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_ALIAS  := ""
	SX7->X7_ORDEM  := 0
	SX7->X7_CHAVE  := ""
	SX7->X7_CONDIC := ""
	SX7->X7_PROPRI := "S"

	MsUnLock()
Endif

dbSelectArea("SX7") 
SX7->(dbSetOrder(1)) 
If SX7->(DbSeek("C6_TES"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA  := "M->C6_QTDVEN * M->C6_PRCVEN"

	MsUnLock()
Else
	RecLock("SX7",.T.)
	SX7->X7_CAMPO  := "C6_TES"        				
	SX7->X7_SEQUENC:= "001"
	SX7->X7_REGRA  := "M->C6_QTDVEN * M->C6_PRCVEN"
	SX7->X7_CDOMIN := "C6_VALOR"
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_ALIAS  := ""
	SX7->X7_ORDEM  := 0
	SX7->X7_CHAVE  := ""
	SX7->X7_CONDIC := ""
	SX7->X7_PROPRI := "S"

	MsUnLock()
Endif	
				    
dbSelectArea("SX7") 
SX7->(dbSetOrder(1)) 
If !SX7->(DbSeek("FP_PREFSUF"))

	RecLock("SX7",.T.)
	
	SX7->X7_CAMPO  := "FP_PREFSUF"        				
	SX7->X7_SEQUENC:= "001"
	SX7->X7_REGRA  := "AtuNumAtu()"
	SX7->X7_CDOMIN := "FP_NUMATU"
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_ALIAS  := ""
	SX7->X7_ORDEM  := 0
	SX7->X7_CHAVE  := ""
	SX7->X7_CONDIC := ""
	SX7->X7_PROPRI := "S"

Else

    RecLock("SX7",.F.)

    SX7->X7_REGRA  := "AtuNumAtu()"

Endif

MsUnLock()              

cTexto += "Gatilho: A2_CODESTE, C6_QTDVEN, C6_TES, FP_PREFSUF actualizados."+CHR(13)+CHR(10)
				 
Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AtuSX1     ³ Autor ³ Marco Aurelio - Mano    ³ Data ³22/07/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza tabela de perguntas - SX1                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AtuSX1()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDSAFTPT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/          
Static Function AtuSX1()
Local nTamGrp  := Len(SX1->X1_GRUPO)	// Determina o tamanho do campo para composicao de chava para pesquisa
Local cTexto   := ""					// Texto a ser retornado pela funcao
Local cTxtCpl  := ""					// Texto complementar ao texto retornado
Local aHelpPor := ""					// Texto de help portugues
Local aHelpSpa := ""					// Texto de help espanhol
Local aHelpEng := ""					// Texto de help ingles

dbSelectArea("SX1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MTA468SAFT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MTA468SAFT"))
	aHelpPor := {"Informe o tipo de documento a ser gerado"}                      
	aHelpSpa := {"Informe el tipo de document por generarse"}                      
	aHelpEng := {"Enter the type of document to be generated"}                      
	PutSx1("MTA468SAFT","01","Gerar Documento","Generar Documento","Generates Document","MV_CH1","N",1,0,1,"C","","","","S","MV_PAR01","Factura","Factura","Invoice","","Guia de Remessa","Formulario de Envio","Remittance Form","Guia de Trans","Guia de Trans","Transport Guide",, ,,,,,aHelpPor,aHelpSpa,aHelpEng)

	cTxtCpl += "MTA468SAFT|"
	
EndIf                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT462GPER referente ao tipo e periodo para exibicao no Browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT462GPER"))
	
	aHelpPor := {"Data inicial para filtro"}                      
	aHelpEsp := {"Fecha inicial para el filtro"}
	aHelpEng := {"Start filter date."}
	PutSx1("MT462GPER","01","Da Data ?","De Fecha?","From Date ?","MV_CH1","D",8,0,0,"G","","","","S","MV_PAR01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data final para filtro"}                      
	aHelpEsp := {"Fecha final para el filtro"}
	aHelpEng := {"End filter date."}
	PutSx1("MT462GPER","02","Até a Data ?","A Fecha","To Date","MV_CH2","D",8,0,0,"G","","",,"S","MV_PAR02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "MT462GPER|"

EndIf   
	  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT467CPER referente ao periodo para exibicao no Browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT467CPER"))
	
	aHelpPor := {"Data inicial para filtro"}                      
	aHelpEsp := {"Fecha inicial para el filtro"}
	aHelpEng := {"Start filter date."}
	PutSx1("MT467CPER","01","Da Data ?","De Fecha?","From Date ?","MV_CH1","D",8,0,0,"G","","","","S","MV_PAR01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data final para filtro"}                      
	aHelpEsp := {"Fecha final para el filtro"}
	aHelpEng := {"End filter date."}
	PutSx1("MT467CPER","02","Até a Data ?","A Fecha","To Date","MV_CH2","D",8,0,0,"G","","",,"S","MV_PAR02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "MT467CPER|"

EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT462CPER referente ao periodo para exibicao no Browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT462CPER"))
	
	aHelpPor := {"Data inicial para filtro"}                      
	aHelpEsp := {"Fecha inicial para el filtro"}
	aHelpEng := {"Start filter date."}
	PutSx1("MT462CPER","01","Da Data ?","De Fecha?","From Date ?","MV_CH1","D",8,0,0,"G","","","","S","MV_PAR01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data final para filtro"}                      
	aHelpEsp := {"Fecha final para el filtro"}
	aHelpEng := {"End filter date."}
	PutSx1("MT462CPER","02","Até a Data ?","A Fecha","To Date","MV_CH2","D",8,0,0,"G","","",,"S","MV_PAR02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "MT462CPER|"

EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT103N referente ao periodo para exibicao no Browse    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT103N"))
	aHelpPor := {"Informe o Tipo de Guia"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103N","01","Tipo de Guia ?","","","MV_CH1","N",1,0,1,"C","","",,"S","MV_PAR01","Normal",,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	cTxtCpl += "MT103N|"

EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT103CG referente ao periodo para exibicao no Browse   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT103CG"))
	aHelpPor := {"Informe o Tipo de Guia"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CG","01","Tipo de Guia ?","","","MV_CH1","N",1,0,3,"C","","",,"S","MV_PAR01","Normal",,,,"Anuladas",,,"Ambas",,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data Inicial para consulta"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CG","02","Da Data ?","","","MV_CH2","D",8,0,0,"G","","",,"S","MV_PAR02",,,,"20110101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data Final para consulta"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CG","03","Até a Data ?","","","MV_CH3","D",8,0,0,"G","","",,"S","MV_PAR03",,,,"20111231",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Qual Guia deseja visualizar"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CG","04","Qual Guia?","","","MV_CH4","N",1,0,3,"C","","",,"S","MV_PAR04","Remessa",,,,"Transporte",,,"Devolução",,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	cTxtCpl += "MT103CG|"

EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta abaixo no grupo de pergunta MT103CG caso ainda nao existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek(PadR("MT103CG",Len(SX1->X1_GRUPO))+"04"))
	aHelpPor := {"Qual Guia deseja visualizar"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CG","04","Qual Guia?","","","MV_CH4","N",1,0,1,"C","","",,"S","MV_PAR04","Remessa",,,,"Transporte",,,"Devolução",,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
EndIf 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT103CF referente ao periodo para exibicao no Browse   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT103CF"))
	aHelpPor := {"Informe o Tipo de Factura"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CF","01","Tipo de Factura ?","","","MV_CH1","N",1,0,3,"C","","",,"S","MV_PAR01","Normal",,,,"Anuladas",,,"Ambas",,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data Inicial para consulta"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CF","02","Da Data ?","","","MV_CH2","D",8,0,0,"G","","",,"S","MV_PAR02",,,,"20110101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data Final para consulta"}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("MT103CF","03","Até a Data ?","","","MV_CH3","D",8,0,0,"G","","",,"S","MV_PAR03",,,,"20111231",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	cTxtCpl += "MT103CF|"

EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta abaixo no grupo de pergunta SAFT caso ainda nao existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"01"))
	aHelpPor := {"Tipo de arquivo a ser gerado"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT",   "01","Gerar Arquivo ?"  ,"","","MV_CH1","N",1,0,0,"C","","","","","MV_PAR01","Facturação",,,,"Contabilidade",,,"Integrado",,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"
                                                                  
EndIf 

If SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"01"))
	RecLock( "SX1", .F. )
		If SX1->X1_DEF01 <> "Facturacao"
			SX1->X1_DEF01	:= "Facturacao"
			SX1->X1_DEFSPA1	:= "Facturacao"			
			SX1->X1_DEFENG1:= "Facturacao"
		EndIf
		If SX1->X1_DEF02 <> "Contabilidade"
			SX1->X1_DEF02	:= "Contabilidade"
			SX1->X1_DEFSPA2	:= "Contabilidade"			
			SX1->X1_DEFENG2:= "Contabilidade"
		EndIf
		If SX1->X1_DEF03 <> "Integrado"
			SX1->X1_DEF03	:= "Integrado"
			SX1->X1_DEFSPA3	:= "Integrado"			
			SX1->X1_DEFENG3:= "Integrado"
		EndIf
		If SX1->X1_DEF04 <> Space(Len(SX1->X1_DEF04))
			SX1->X1_DEF04	:= Space(Len(SX1->X1_DEF04))
			SX1->X1_DEFSPA4	:= Space(Len(SX1->X1_DEFSPA4))			
			SX1->X1_DEFENG4:= Space(Len(X1_DEFENG4))
		EndIf
		If SX1->X1_DEF05 <> Space(Len(SX1->X1_DEF05))
			SX1->X1_DEF05	:= Space(Len(SX1->X1_DEF05))
			SX1->X1_DEFSPA5	:= Space(Len(SX1->X1_DEFSPA5))
			SX1->X1_DEFENG5:= Space(Len(X1_DEFENG5))
		EndIf
	SX1->( MsUnlock() )	
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta abaixo no grupo de pergunta SAFT caso ainda nao existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"02"))
	aHelpPor := {"Informe o nome da tabela utilizada na","relação de equivalência entre a moeda e","código correspondente ao ISO 4217."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","02","Tabela de Equivalência ?","","","MV_CH2","C",4,0,0,"C","","",,"S","MV_PAR02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta abaixo no grupo de pergunta SAFT caso ainda nao existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"03"))
	
	aHelpPor := {"Informe a data de início do período ","fiscal"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","03","Início Período Fiscal ?","","","MV_CH3","D",8,0,0,"G","","",,"S","MV_PAR03",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	cTxtCpl += "SAFT|"

EndIf 
     
                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta abaixo no grupo de pergunta SAFT caso ainda nao existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"04"))
	aHelpPor := {"Informe a Especie"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","04","Especie ?","","","MV_CH4","C",5,0,0,"C","","",,"S","MV_PAR04",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 

If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"05"))
	aHelpPor := {"Informe a Serie"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","05","Da Serie ?","","","MV_CH5","C",3,0,0,"C","","",,"S","MV_PAR05",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 

If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"06"))
	aHelpPor := {"Informe a Serie"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","06","Ate Serie ?","","","MV_CH6","C",3,0,0,"C","","",,"S","MV_PAR06",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 

If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"07"))
	aHelpPor := {"Informe o Documento"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","07","Do Documento ?","","","MV_CH7","C",11,0,0,"C","","",,"S","MV_PAR07",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 
           
If !SX1->(DbSeek(PadR("SAFT",Len(SX1->X1_GRUPO))+"08"))
	aHelpPor := {"Informe o Documento"}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1("SAFT","08","Ate Documento ?","","","MV_CH8","C",11,0,0,"C","","",,"S","MV_PAR08",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "SAFT|"

EndIf 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Pergunte MT462DCN referente ao tipo e periodo para exibicao no Browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX1->(DbSeek("MT462DCN"))
	aHelpPor := {"Formulario Proprio?"}                      
	aHelpEsp := {"Formulario Proprio?"}
	aHelpEng := {"Owner Form Type?"}
	PutSX1("MT462DCN","01","Formulario Proprio?" ,"Formulario Proprio?","Owner Form Type?","mv_ch1","N",1,0,0,"C","","","","","mv_par01","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor := {"Data inicial para filtro"}                           
	aHelpEsp := {"Fecha inicial para el filtro"}
	aHelpEng := {"Start filter date."}
	PutSx1("MT462DCN","02","Da Data ?","De Fecha?","From Date ?","MV_CH2","D",8,0,0,"G","","","","S","MV_PAR02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Data final para filtro"}                      
	aHelpEsp := {"Fecha final para el filtro"}
	aHelpEng := {"End filter date."}
	PutSx1("MT462DCN","03","Ate a Data ?","A Fecha","To Date","MV_CH3","D",8,0,0,"G","","",,"S","MV_PAR03",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTxtCpl += "MT462DCN|"

EndIf   

        
If SX1->(DbSeek(PadR("MTA662C",Len(SX1->X1_GRUPO))+"01")) .AND. !(AllTrim(X1_PERGUNT) $"Da Guia de Remessa ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Da Guia de Remessa ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662C",Len(SX1->X1_GRUPO))+"02")) .AND. !(AllTrim(X1_PERGUNT) $"Até a Guia de Remessa ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até a Guia de Remessa ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662C",Len(SX1->X1_GRUPO))+"06")) .AND. !(AllTrim(X1_PERGUNT) $"Somente Guias Anuladas ?")
    RecLock("SX1",.F.)
    SX1->X1_PERGUNT := "Somente Guias Anuladas ?"
    SX1->(MsUnLock())
EndIf   


If SX1->(DbSeek(PadR("MTA662D",Len(SX1->X1_GRUPO))+"01")) .AND. !(AllTrim(X1_PERGUNT) $"Da Factura ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Da Factura ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662D",Len(SX1->X1_GRUPO))+"02")) .AND. !(AllTrim(X1_PERGUNT) $"Até Factura ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até Factura ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662D",Len(SX1->X1_GRUPO))+"06")) .AND. !(AllTrim(X1_PERGUNT) $"Somente Facturas Anuladas ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Somente Facturas Anuladas ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662E",Len(SX1->X1_GRUPO))+"01")) .AND. !(AllTrim(X1_PERGUNT) $"Da Nota de Débito ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Da Nota de Débito ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662E",Len(SX1->X1_GRUPO))+"02")) .AND. !(AllTrim(X1_PERGUNT) $"Ate Nota de Débito ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até Nota de Débito ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTA662E",Len(SX1->X1_GRUPO))+"06")) .AND. !(AllTrim(X1_PERGUNT) $"Somente Notas de Débitos Anuladas ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Notas de Débito Anuladas?"
	SX1->(MsUnLock())
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o conteudo das perguntas do MTR465A       ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If SX1->(DbSeek(PadR("MTR465A",Len(SX1->X1_GRUPO))+"01")) .AND. !(AllTrim(X1_PERGUNT) $"Nota de Crédito de ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Nota de Crédito de ?"
	SX1->(MsUnLock())
EndIf	

If SX1->(DbSeek(PadR("MTR465A",Len(SX1->X1_GRUPO))+"02")) .AND. !(AllTrim(X1_PERGUNT) $"Nota de Crédito até ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Nota de Crédito até ?"
	SX1->(MsUnLock())
EndIf	
 
If SX1->(DbSeek(PadR("MTR465A",Len(SX1->X1_GRUPO))+"06")) .AND. !(AllTrim(X1_PERGUNT) $"Considera Notas Crédito Anuladas ?")
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Notas de Crédito Anuladas?"
	SX1->(MsUnLock())
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o conteudo das perguntas do MT468A        ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

If SX1->(DbSeek(PadR("MT468A",Len(SX1->X1_GRUPO))+"01")) .AND. !(AllTrim(X1_PERGUNT) $ "Da Guia ?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Da Guia ?"          
	SX1->(MsUnLock())	
EndIf	  
If SX1->(DbSeek(PadR("MT468A",Len(SX1->X1_GRUPO))+"02")) .AND. !(AllTrim(X1_PERGUNT) $ "Até a Guia ?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até a Guia ?"          
	SX1->(MsUnLock())	
EndIf	
If SX1->(DbSeek(PadR("MT468A",Len(SX1->X1_GRUPO))+"09")) .AND. !(AllTrim(X1_PERGUNT) $ "Do Agregador?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Do Agregador?"            
	SX1->(MsUnLock())	
EndIf	 
If SX1->(DbSeek(PadR("MT468A",Len(SX1->X1_GRUPO))+"10")) .AND. !(AllTrim(X1_PERGUNT) $ "Até o Agregador?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até o Agregador?"          
	SX1->(MsUnLock())	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o conteudo das perguntas do MT468B ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

If SX1->(DbSeek(PadR("MT468B",Len(SX1->X1_GRUPO))+"09")) .AND. !(AllTrim(X1_PERGUNT) $ "Do Agregador?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Do Agregador?"            
	SX1->(MsUnLock())	
EndIf	 
If SX1->(DbSeek(PadR("MT468B",Len(SX1->X1_GRUPO))+"10")) .AND. !(AllTrim(X1_PERGUNT) $ "Até o Agregador?")  
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Até o Agregador?"          
	SX1->(MsUnLock())	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera grupo de perguntas MTA468³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MsSeek(PadR("MTA468",nTamGrp)+"01")
	RecLock("SX1",.F.)
	SX1->X1_DEF02   := "Guia de Remessa"
	SX1->X1_DEFSPA2 := "Formul.de Envio"
	SX1->X1_DEFENG2 := "Remitt. Form"
	SX1->X1_DEF03   := "Guia Transporte"
	SX1->X1_DEFSPA3 := "Form.Transporte"
	SX1->X1_DEFENG3 := "Transp. Form"

	SX1->(MsUnlock())

	cTxtCpl += "MTA468|"

EndIf

If !Empty(cTxtCpl)
	cTexto += "Manutenções efectuadas nas seguintes perguntas do SX1: "+Left(cTxtCpl,Len(cTxtCpl)-1)+CHR(13)+CHR(10)
EndIf	

Return cTexto



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³                      ³ Data ³30/11/2010³±±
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
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Não foi possível abrir a tabela de empresas de forma exclusiva!", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³                    ³ Data ³30/11/2010   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek(cTabela)
	Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		cOrdem := SX3->X3_ORDEM
		SX3->(dbSkip())
	Enddo
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))
Return cProxOrdem



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GrvTabEsp    ³ Autor ³ Marco Aurelio/Julio Guerato³ Data 02/08/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Cria tabelas espelhos no banco		                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GrvTabEsp(ExpC1,ExpA1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome do alias para criacao da tabela espelho             ³±±
±±³          ³ExpC2 = Expressão para gravacao do Log						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³			                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/          
Static Function GrvTabEsp(cAlias,cTexto)
Local aNewEstru  := {}	// Array com as colunas da tabela a ser criada conforme dicionario
Local aEstruEsp  := {} // Array com a estrutura de campos da Tabela de Espelho 
Local aIndEsp    := {}	// Array com as chaves de indices a serer criadas para a tabela espelho
Local cTabela    := ""	// Nome da tabela espelho a ser criada
Local cQuery     := ""	// Auxiliar para execucao de query para insercao de registros
Local cColsIns   := ""	// String com nome das colunas a serem atualizadas na nova tabela
Local cColsInsN  := ""	// String com nome das colunas a serem atualizadas na nova tabela
Local nInd       := 0	// Indexador de laco For/Next  
Local nPos       := 0
Local cTabOri    := ""    
Local cIndUniq   := ""    

cTabela   := RetSqlName(cAlias)+"_CANC"
aNewEstru := (cAlias)->(dbStruct())  

SIX->(dbSetOrder(1)) 
If SIX->(dbSeek(cAlias)) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array com as chaves de indices a serer criadas para a tabela espelho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SIX->(Eof()) .and. SIX->INDICE == cAlias
		aAdd(aIndEsp,{SIX->CHAVE,SIX->ORDEM}) 
		SIX->(dbSkip()) 
	EndDo
EndIf

TcRefresh(cTabela)
If !TcCanOpen(cTabela)         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria tabela espelho no banco caso a mesma ainda nao existir ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MsCreate(cTabela,aNewEstru,"TOPCONN")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona a nova area para criacao dos indices da tabela espelho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbUseArea(.T.,'TOPCONN',cTabela,cTabela,.T.,.F.) 
		dbSelectArea(cTabela)
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para criacao dos indices da tabela espelho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd := 1 To Len(aIndEsp)
			INDEX ON &(aIndEsp[nInd][1]) TO (cTabela+aIndEsp[nInd][2])
		Next nA         
		
		dbCloseArea() 
		TcRefresh(cTabela)
		
		cTexto += "Tabela espelho("+cTabela+") criada com sucesso"+CHR(13)+CHR(10) 
	Else
		cTexto += "Falha na tentativa de criar a tabela espelho ("+cTabela+")"+CHR(13)+CHR(10)	
	EndIf	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem estrutura da tabela espelho atual					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	aEstruEsp:= EstruTabela(RetSqlName(cAlias)+"_CANC",.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a tabela Backup existir no banco, nao executa o processo³
	//³pois o processo provavelmente foi abortado anteriormente   ³
	//³e a tabela espelho pode ter sido apagada e os dados ficaram³
	//³armazenados na tabela de Backup. Para esta situação será   ³
	//³o administrador do sistema verificar o problema a fim de   ³  
	//³não ocorrer perda de dados.								  ³  
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	TcRefresh(cTabela+"_BK")
	If !TcCanOpen(cTabela+"_BK")     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria tabela temporaria para armazenar as dados para backup ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
		If !MsCreate(cTabela+"_BK",aEstruEsp,"TOPCONN")
			cTexto += "Falha na tentativa de criar a tabela back-up ("+cTabela+"_BK): "+CHR(13)+CHR(10)	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Loop para criar string com as colunas a serem atualizadas ³
			//³de acordo com a tabela espelho atual						 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cColsIns:=""
			For nInd := 1 To Len(aEstruEsp) 
				 cColsIns += aEstruEsp[nInd][1]+", "
			Next nInd                                          
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Salva o conteudo da tabela atual em tabela de Backup para restaura-lo na nova estrutura a ser criada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "INSERT INTO "+cTabela+"_BK ( "+cColsIns+ " D_E_L_E_T_, R_E_C_N_O_  ) " 
			cQuery += "SELECT "+cColsIns+" D_E_L_E_T_, R_E_C_N_O_ "
			cQuery += "FROM " + cTabela 
			
			If TcSqlExec(cQuery) <> 0
				cTexto += "Falha na tentativa de inserir dados na tabela back-up ("+cTabela+"_BK): "+TcSqlError()+CHR(13)+CHR(10) 
			Else     
				TcRefresh(cTabela)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Deleta do banco a tabela com a estrutura antiga para cria-la com a nova estrutura ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !TcDelFile(cTabela)
					cTexto  += "Falha na tentativa de eliminar a tabela("+cTabela+"): "+CHR(13)+CHR(10) 
				Else
					If !MsCreate(cTabela,aNewEstru,"TOPCONN")
						cTexto += "Falha na tentativa de criar a tabela("+cTabela+"): "+CHR(13) 
						cTexto += "*** Atenção: Os dados da tabela:("+cTabela+") estão armazenados na tabela de Backup:("+cTabela+"_BK)"+CHR(13)	
						cTexto += "verifique a ocorrência junto ao Administrador do Sistema ***"+CHR(13)+CHR(10)	
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Seleciona a nova area para criacao dos indices da tabela espelho ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbUseArea(.T.,'TOPCONN',cTabela,cTabela,.T.,.F.) 
						dbSelectArea(cTabela)
						 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Loop para criacao dos indices da tabela espelho ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nInd := 1 To Len(aIndEsp)
							INDEX ON &(aIndEsp[nInd][1]) TO (cTabela+aIndEsp[nInd][2])
						Next nA
						dbCloseArea()  
						TcRefresh(cTabela)
				
						cTexto += "Tabela espelho("+cTabela+") criada com sucesso."+CHR(13)+CHR(10) 
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Loop para criar string com as colunas a serem atualizadas ³
						//³Colunas novas serao gravadas com Branco com 0 conforme o  ³
						//³tipo do campo. Caso a coluna tenha sido excluida, sera    ³
						//³tambem retirada da tabela espelho.						 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cColsIns:=""
						cColsInsN:=""
						For nInd := 1 To Len(aNewEstru)             
							cColsIns += aNewEstru[nInd][1]+", "
							nPos:=Ascan(aEstruEsp,{|X| Alltrim(X[1]) == aNewEstru[nInd][1]})
							If nPos>0
								cColsInsN += aNewEstru[nInd][1]+", "
							Else
								cColsInsN += iif(aNewEstru[nInd][2]=="N",0,"''")+","
							Endif  
						Next                                           
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Copia o conteudo salvo como backup para a nova estrutura espelho criada ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cQuery := "INSERT INTO "+cTabela+"( "+cColsIns+" D_E_L_E_T_, R_E_C_N_O_  ) " 
						cQuery += "SELECT "+cColsInsN+" D_E_L_E_T_, R_E_C_N_O_ "
						cQuery += "FROM "+cTabela+"_BK" 
	
						If TcSqlExec(cQuery) <> 0
							cTexto += "Falha na tentativa de inserir dados na tabela("+cTabela+"): "+TcSqlError()+CHR(13)+CHR(10)
							TcRefresh(cTabela)
						Else
							TcRefresh(cTabela)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Deleta do banco a tabela gerada como backup ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !TcDelFile(cTabela+"_BK")
								cTexto += "Falha na tentativa de eliminar a tabela("+cTabela+"_BK): "+CHR(13)+CHR(10)
							Else
								cTexto += "Os dados da Tabela:("+cTabela+"_BK) foram gravados na Tabela:("+cTabela+") com sucesso."+CHR(13)+CHR(10) 
							Endif	
						EndIf
					EndIf		
				EndIf
			EndIf
		EndIf
	Else  
		cTexto += "*** Atenção: A tabela de Backup:("+cTabela+"_BK) existe na base de dados. Será necessário que o Administrador do sistema "+CHR(13)
		cTexto += "verifique o problema ocorrido para que os dados da tabela espelho não sejam perdidos ***"+CHR(13)+CHR(10) 
	EndIf
EndIf

Return(cTexto)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AtuSX6       ³ Autor ³ Marco Aurelio              ³Data: 28/12/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza o SX6                		                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AtuSX6()                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³			                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/          
Static Function AtuSX6()  
Local cTexto   := ""					// Texto a ser retornado pela funcao
Local cTxtCpl  := ""					// Texto complementar ao texto retornado

dbSelectArea("SX6")
dbSetOrder(1)
	 	
If !dbSeek(xFilial("SX6")+"MV_NUMDGCI")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_NUMDGCI"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Número atribuído pelo governo português ao proces" 
	SX6->X6_DSCSPA  := "Número atribuido pelo governo português ao proces"
	SX6->X6_DSCENG  := "Numero atribuido pelo governo português ao proces" 
	SX6->X6_DESC1   := "so de certificação do Protheus."
	SX6->X6_DSCSPA1 := "so de certificação do Protheus." 
	SX6->X6_DSCENG1 := "so de certificação do Protheus."
	SX6->X6_CONTEUD := "1744" 
	MsUnLock()
	
	cTxtCpl := "MV_NUMDGCI"

EndIf

If !dbSeek(xFilial("SX6")+"MV_LOCNF")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_LOCNF"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Local onde serão armazenadas as imagens das Facturas"
	SX6->X6_DSCSPA  := "Lugar en que se almacenarán las imágenes de las Facturas"
	SX6->X6_DSCENG  := "Location where Tax Invoice images are stored" 
	SX6->X6_CONTEUD := "\ImagensNF\" 
	MsUnLock()
	
	cTxtCpl := "MV_LOCNF"

EndIf

If !Empty(cTxtCpl)
	cTexto += "Incluiu-se novo parâmetro no ficheiro SX6: "+cTxtCpl+CHR(13)+CHR(10)
EndIf	

If !dbSeek(xFilial("SX6")+"MV_CAPSOC")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_CAPSOC"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Valor referente ao Capital Social da Empresa/Fili"
	SX6->X6_DSCSPA  := "Valor referente ao Capital Social da Empresa/Fili"
	SX6->X6_DSCENG  := "Valor referente ao Capital Social da Empresa/Fili" 
	SX6->X6_DESC1   := "al activa."
	SX6->X6_DSCSPA1 := "al activa." 
	SX6->X6_DSCENG1 := "al activa."

	MsUnLock()
	
	cTxtCpl := "MV_CAPSOC"

EndIf

If !Empty(cTxtCpl)
	cTexto += "Incluiu-se novo parâmetro no ficheiro SX6: "+cTxtCpl+CHR(13)+CHR(10)
EndIf	

If !dbSeek(xFilial("SX6")+"MV_MATCRC")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_MATCRC"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Número de matrícula na CRC da Empresa/Município CRC"
	SX6->X6_DSCSPA  := "Numero de matrícula na CRC da Empresa/Município CRC"
	SX6->X6_DSCENG  := "Numero de matrícula na CRC da Empresa/Município CRC" 
	MsUnLock()
	
	cTxtCpl := "MV_MATCRC"

EndIf

If !Empty(cTxtCpl)
	cTexto += "Incluiu-se novo parâmetro no ficheiro SX6: "+cTxtCpl+CHR(13)+CHR(10)
EndIf	

If !dbSeek(xFilial("SX6")+"MV_EMPCAPA")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_EMPCAPA"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Código da empresa utilizado para gerar documentos" 
	SX6->X6_DSCSPA  := "Código de empresa utilizado para gerar documentos"
	SX6->X6_DSCENG  := "Código de empresa utilizado para gerar documentos" 
	SX6->X6_DESC1   := " em modo de capacitação."
	SX6->X6_DSCSPA1 := " em modo de capacitação." 
	SX6->X6_DSCENG1 := " em modo de capacitação."
	MsUnLock()
	
	cTxtCpl := "MV_EMPCAPA"

EndIf

If !dbSeek(xFilial("SX6")+"MV_SRVTEMP")
   
	RecLock("SX6",.T.)  
	
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_SRVTEMP"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Pasta local temporária para imagens de facturas" 
	SX6->X6_DSCSPA  := "Pasta local temporária para imagens de facturas"
	SX6->X6_DSCENG  := "Pasta local temporária para imagens de facturas" 
	SX6->X6_CONTEUD := "C:\IMGTEMP\" 
	MsUnLock()
	
	cTxtCpl := "MV_SRVTEMP"

EndIf

If !Empty(cTxtCpl)
	cTexto += "Incluído novo parâmetro no ficheiro SX6: "+cTxtCpl+CHR(13)+CHR(10)
EndIf	

Return cTexto  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSIX ºAutor  ³Camila Januário        º Data ³  07/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Criacao e Atualizacao de Índices                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atualizações necessárias para o SAFT					      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI         := 0
Local nJ         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
	
Aadd(aSIX,{"CCP","1",;
	"CCP_FILIAL+CCP_COD+CCP_VORIGE",;
	"Codigo+Origem","Codigo+origem","Codigo+origem",;
	"S","","","S"})
				
ProcRegua(Len(aSIX))  

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX) 
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[nI,3]))
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias += aSIX[nI,1]+"/"
			EndIf
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("A actualizar índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices actualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

If !Empty(cDelInd)
	cTexto += "Elimine os índices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSX2 ºAutor  ³Camila Januário     º Data ³  08/07/12   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Criacao e Atualizacao de Tabelas                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atualizações necessárias para o SAFT                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO"}

AADD(aSX2,{"CCP","","","Tabela de Equivalências","Tabela de Equivalências","Tabela de Equivalências",0,"E","","",""})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SFP")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"
If SX2->(dbSeek("SFP"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> 'FP_FILIAL+FP_FILUSO+FP_SERIE+FP_CAI+FP_NUMINI+FP_NUMFIM+FP_ESPECIE+FP_ITEM'
		RecLock("SX2",.F.)
		X2_UNICO := 'FP_FILIAL+FP_FILUSO+FP_SERIE+FP_CAI+FP_NUMINI+FP_NUMFIM+FP_ESPECIE+FP_ITEM'
		MsUnLock()
		AADD(aArqUpd,"SFP")
	EndIf
EndIf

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
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("A actualizar dicionário de ficheiros...")//
		EndIf
	EndIf
Next i
Return cTexto                        



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSXB ³ Autor ³ Paulo Augusto         ³ Data ³29/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Fiscal Localizado                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}



Aadd(aSXB,{"SCGPT","1","01","DB","Codigo De Enderecame","Codigo Cont. Ubicaci","CEP (Z.Code)        ","SCG"})
Aadd(aSXB,{"SCGPT","2","01","01","Cod. Postal         ","CP","CP",""})
Aadd(aSXB,{"SCGPT","4","01","01","Cod. Postal         ","CP","CP","CG_CEP"})
Aadd(aSXB,{"SCGPT","5","01","","","","","CG_CEP"})
	


ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(PADR(aSXB[i,1],Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

// Posiciona SXB nas consultas que deverao ser excluidas
	
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto)





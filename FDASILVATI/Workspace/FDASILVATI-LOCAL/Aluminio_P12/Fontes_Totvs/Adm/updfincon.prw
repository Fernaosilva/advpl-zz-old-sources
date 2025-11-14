#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDFINCON.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdFINCON ³ Autor ³Mauricio Canalle       ³ Data ³ 04/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao da tabela FIF no Financeiro                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaFIN                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function UpdFINCON()  //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						  //"Calculo do Frete de Pauta".

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
Private aAjUnico := {}

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002)  //"Deseja atualizar o dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faça um Backup dos dicionários e da Base de Dados antes da atualização devido eventuais falhas de atualização que possam ocorrer!", "Atenção !"
lEmpenho	   := .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FINProc01(@lEnd)},STR0004,STR0005,.F.) , Final(STR0006)),oMainWnd:End())     //"Espere"#"processando preparação dos arquivos"#"Atualização realizada!"
	



Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINProc01 ³ Autor ³Kleber Dias Gomes      ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao Financeiro                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FINProc01(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := STR0007//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(STR0008)//"Verificando integridade dos dicionários"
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
			nModulo := 06 //SIGAFIN
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)//"Empresa : "		
		
			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui pergunte referente a rotina de conciliador³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += FINAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0010+STR0009+SM0->M0_CODIGO+STR0011+SM0->M0_CODFIL+"-"+SM0->M0_NOME)     //"Atualizando os Índices "#"Empresa : "#" Sucursal : "
			cTexto += FINAtuSIX()                                              
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			IncProc(STR0012)//"Atualizando o dicionÁrio de arquivos"
			cTexto += FINAtuSX2()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013)//"Atualizando o dicionário de dados"
			cTexto += FINAtuSX3()							
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX5         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013)   //"Atualizando o dicionário de dados"
			cTexto += FSAtuSX5()
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0014+ " ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0015+ aArqUpd[nx] + STR0016,{STR0017},2)  //"Ocorreu um erro desconhecido durante a atualização da tabela: "#". Verifique a integridade do dicionário e da tabela."#"Continuar"
					cTexto += STR0015+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da tabela: "
				EndIf
				If aScan(aAjUnico,{|x| AllTrim(x) == AllTrim(aArqUpd[nx])}) # 0
	   				TcRefresh(aArqUpd[nx])
	                dbSelectArea(aArqUpd[nx])
	                (aArqUpd[nx])->(dbSetOrder(1))
	                (aArqUpd[nx])->(dbCloseArea())
	                dbSelectArea(aArqUpd[nx])
				Endif
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI  
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona Help nos campos da tabela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtualHelp()
		   
		If lOpen
			
			cTexto := STR0017+CHR(13)+CHR(10)+cTexto //"Log de atualização "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME STR0018 SIZE 5,12   //6,15 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL //"Atualização realizada."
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
±±³Fun‡…o    ³FINAtuSX2 ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAIN                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FINAtuSX2()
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
MsSeek("SE1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

aadd(aSX2,{	"FIF",; 			//Chave
	cPath,;						//Path
	"FIF"+cNome,;				//Nome do Arquivo
	STR0020,;			//Nome Port "Arquivo conciliacao SITEF"
	STR0020,;			//Nome Esp "Arquivo conciliacao SITEF"
	STR0020,;			//Nome Ing"Arquivo conciliacao SITEF"
	0,;							//Delete
	"C",;						//Modo - (C)Compartilhado ou (E)Exclusivo
	"",;						//TTS
	"",;						//Rotina
	"FIF_FILIAL+DtoS(FIF_DTTEF)+FIF_NSUTEF+FIF_PARCEL+FIF_CODLOJ+DtoS(FIF_DTCRED)+FIF_SEQFIF",;	//Chave Unica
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
			IncProc(STR0012) //"Atualizando o dicionário de arquivos"
		Else 
			//Caso a chave unica seja diferente, editar
			If AllTrim(SX2->X2_UNICO) # AllTrim(aSX2[i][11])
				aAdd(aAjUnico,aSX2[i][1])
				cTexto += STR0033 + aSX2[i][1] +" - " + aSX2[i][11] + CRLF //"- Ajuste da chave única : "
				RecLock("SX2",.F.)
				SX2->X2_UNICO := aSX2[i][11]
				MsUnlock()
			Endif
			//Caso a Descricao seja diferente, alterar
			//If AllTrim(SX2->X2_NOME) # AllTrim(aSX2[i, 4])
				//cRet += STR0033 + aSX2[ni][1] + CRLF //"- Ajuste da chave única : "
				RecLock("SX2",.F.)
				SX2->X2_NOME := AllTrim(aSX2[i, 4])   
				SX2->X2_NOMESPA := AllTrim(aSX2[i, 5]) 
				SX2->X2_NOMEENG := AllTrim(aSX2[i, 6]) 
				MsUnlock()
		   //	Endif			
		EndIf
	EndIf
Next i

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINAtuSX3 ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFIN                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FINAtuSX3()

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''  
Local nTamFil			:= IIf(FindFunction("FWSIZEFILIAL"),FWSizeFilial(),2) 

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

//Criacao de novos campos em uma tabela nova, nao precisa verificar ordem - Tabela DW0
Aadd(aSX3,{"FIF",;				//Arquivo
	"01",;						//Ordem
	"FIF_FILIAL",;				//Campo
	"C",;						//Tipo
	nTamFil,;							//Tamanho
	0,;							//Decimal
	STR0021,;					//Titulo"Filial"
	STR0021,;				//Titulo SPA  //"Sucursal"
	STR0021,;					//Titulo ENG"Branch"
	STR0022,;		//Descricao  //"Filial do Sistema"
	STR0022,;				//Descricao SPA "Sucursal"
	STR0022,;	//Descricao ENG  //"Branch of the system."
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;			 	//RESERV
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

Aadd(aSX3,{"FIF",;				//Arquivo
	"02",;						//Ordem
	"FIF_DTTEF",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	STR0023,;					//Titulo //"Data da Vend"
	STR0023,;			   			//Titulo SPA
	STR0023,;			      		//Titulo ENG
	STR0024,;		//Descricao"Data da Venda"
	STR0024,;						//Descricao SPA
	STR0024,;						//Descricao ENG
	"",;						//Picture
	"",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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
	
Aadd(aSX3,{"FIF",;				//Arquivo
	"03",;						//Ordem
	"FIF_DTCRED",;					//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	STR0025,;			//Titulo "Dt Credito"
	STR0025,;			   			//Titulo SPA "Dt Credito"
	STR0025,;			      		//Titulo ENG "Dt Credito"
	STR0026,;	//Descricao"Data de Credito"
	STR0026,;						//Descricao SPA
	STR0026,;						//Descricao ENG
	"",;			//Picture
	"",;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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

Aadd(aSX3,{"FIF",;				//Arquivo
	"04",;						//Ordem
	"FIF_NURESU",;				//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	STR0027,;				//Titulo "Nr Resumo"
	STR0027,;			   			//Titulo SPA "Nr Resumo"
	STR0027,;			      		//Titulo ENG "Nr Resumo"  
	STR0028,;	//Descricao "Numero do Resumo"
	STR0028,;						//Descricao SPA "Numero do Resumo"
	STR0028,;						//Descricao ENG "Numero do Resumo"
	"@!",;		//Picture
	"",;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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

Aadd(aSX3,{"FIF",;						//Arquivo
	"05",;								//Ordem
	"FIF_NUCOMP",;						//Campo
	"C",;								//Tipo
	12,;									//Tamanho
	0,;									//Decimal
	STR0029,;						//Titulo "Comprovante"
	STR0029,;	  					//Titulo SPA "Comprovante"
	STR0029,;	     				//Titulo ENG "Comprovante"
	STR0030,;			//Descricao"Numero do Comprovante"
	STR0030,;			//Descricao SPA "Numero do Comprovante"
	STR0030,;			//Descricao ENG "Numero do Comprovante"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   

Aadd(aSX3,{"FIF",;						//Arquivo
	"06",;								//Ordem
	"FIF_NSUTEF",;						//Campo
	"C",;								//Tipo
	12,;									//Tamanho
	0,;									//Decimal
	STR0031,;						//Titulo "NSU Sitef"
	STR0031,;	  					//Titulo SPA "NSU Sitef"
	STR0031,;	     				//Titulo ENG "NSU Sitef"
	STR0032,;			//Descricao "Numero NSU Sitef"
	STR0032,;			//Descricao SPA "Numero NSU Sitef"
	STR0032,;			//Descricao ENG "Numero NSU Sitef"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FIF",;						//Arquivo
	"07",;								//Ordem
	"FIF_NUCART",;						//Campo
	"C",;								//Tipo
	19,;									//Tamanho
	0,;									//Decimal
	STR0033,;						//Titulo "Num Cartao"
	STR0033,;	  					//Titulo SPA "Num Cartao"
	STR0033,;	     				//Titulo ENG "Num Cartao"
	STR0034,;			//Descricao   "Numero do Cartao"
	STR0034,;			//Descricao SPA  "Numero do Cartao"
	STR0034,;			//Descricao ENG "Numero do Cartao"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FIF",;						//Arquivo
	"08",;								//Ordem
	"FIF_VLBRUT",;						//Campo
	"N",;								//Tipo
	16,;									//Tamanho
	2,;									//Decimal
	STR0035,;						//Titulo "Vlr Bruto"
	STR0035,;	  					//Titulo SPA "Vlr Bruto"
	STR0035,;	     				//Titulo ENG "Vlr Bruto"
	STR0036,;			//Descricao "Valor da venda (Bruto)"
	STR0036,;			//Descricao SPA "Valor da venda (Bruto)"
	STR0036,;			//Descricao ENG "Valor da venda (Bruto)"
	"@e 999,999,999.99",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME
                         
Aadd(aSX3,{"FIF",;						//Arquivo
	"09",;								//Ordem
	"FIF_PARCEL",;						//Campo
	"C",;								//Tipo
	2,;									//Tamanho
	0,;									//Decimal
	STR0037,;						//Titulo  "Parcela"
	STR0037,;	  					//Titulo SPA "Parcela"
	STR0037,;	     				//Titulo ENG  "Parcela"
	STR0038,;			//Descricao "Parcela Sitef"
	STR0038,;			//Descricao SPA "Parcela Sitef"
	STR0038,;			//Descricao ENG "Parcela Sitef"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   

Aadd(aSX3,{"FIF",;						//Arquivo
	"10",;								//Ordem
	"FIF_STATUS",;						//Campo
	"C",;								//Tipo
	1,;									//Tamanho
	0,;									//Decimal
	STR0039,;						//Titulo "Status"
	STR0039,;	  					//Titulo SPA  "Status"
	STR0039,;	     				//Titulo ENG  "Status"
	STR0040,;			//Descricao "Status do Título"
	STR0040,;			//Descricao SPA "Status do Título"
	STR0040,;			//Descricao ENG "Status do Título"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 

Aadd(aSX3,{"FIF",;						//Arquivo
	"11",;								//Ordem
	"FIF_TOTPAR",;						//Campo
	"C",;								//Tipo
	2,;									//Tamanho
	0,;									//Decimal
	STR0041,;						//Titulo "Qtd Parcelas"
	STR0041,;	  					//Titulo SPA "Qtd Parcelas"
	STR0041,;	     				//Titulo ENG "Qtd Parcelas"
	STR0042,;			//Descricao "Total de Parcelas"
	STR0042,;			//Descricao SPA "Total de Parcelas"
	STR0042,;			//Descricao ENG "Total de Parcelas"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"FIF",;						//Arquivo
	"12",;								//Ordem
	"FIF_VLLIQ",;						//Campo
	"N",;								//Tipo
	16,;									//Tamanho
	2,;									//Decimal
	STR0043,;						//Titulo "Valor Liquid"
	STR0043,;	  					//Titulo SPA "Valor Liquid"
	STR0043,;	     				//Titulo ENG "Valor Liquid"
	STR0044,;			//Descricao "Valor Liquido"
	STR0044,;			//Descricao SPA "Valor Liquido"
	STR0044,;			//Descricao ENG "Valor Liquido"
	"@e 999,999,999.99",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"FIF",;						//Arquivo
	"13",;								//Ordem
	"FIF_INTRAN",;						//Campo
	"C",;								//Tipo
	30,;									//Tamanho
	0,;									//Decimal
	STR0045,;						//Titulo "Ind Trans."
	STR0045,;	  					//Titulo SPA "Ind Trans."
	STR0045,;	     				//Titulo ENG "Ind Trans."
	STR0046,;			//Descricao "Indicador de Transacao"
	STR0046,;			//Descricao SPA "Indicador de Transacao"
	STR0046,;			//Descricao ENG "Indicador de Transacao"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 		

Aadd(aSX3,{"FIF",;						//Arquivo
	"14",;								//Ordem
	"FIF_TPREG",;						//Campo
	"C",;								//Tipo
	2,;									//Tamanho
	0,;									//Decimal
	STR0047,;						//Titulo "Tp registro"
	STR0047,;	  					//Titulo SPA "Tp registro"
	STR0047,;	     				//Titulo ENG "Tp registro"
	STR0048,;			//Descricao "Tipo registro"
	STR0048,;			//Descricao SPA "Tipo registro"
	STR0048,;			//Descricao ENG "Tipo registro"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"FIF",;						//Arquivo
	"15",;								//Ordem
	"FIF_TPPROD",;						//Campo
	"C",;								//Tipo
	1,;									//Tamanho
	0,;									//Decimal
	STR0049,;						//Titulo "Tipo Produto"
	STR0049,;	  					//Titulo SPA "Tipo Produto"
	STR0049,;	     				//Titulo ENG "Tipo Produto"
	STR0050,;			//Descricao "Tipo do Produto"
	STR0050,;			//Descricao SPA  "Tipo do Produto"
	STR0050,;			//Descricao ENG  "Tipo do Produto"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"FIF",;						//Arquivo
	"16",;								//Ordem
	"FIF_CAPTUR",;						//Campo
	"C",;								//Tipo
	1,;									//Tamanho
	0,;									//Decimal
	STR0051,;						//Titulo  "Captura"
	STR0051,;	  					//Titulo SPA "Captura"
	STR0051,;	     				//Titulo ENG  "Captura"
	STR0051,;			//Descricao  "Captura"
	STR0051,;			//Descricao SPA  "Captura"
	STR0051,;			//Descricao ENG   "Captura"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"FIF",;						//Arquivo
	"17",;								//Ordem
	"FIF_CODRED",;						//Campo
	"C",;								//Tipo
	6,;									//Tamanho
	0,;									//Decimal
	STR0052,;						//Titulo	"Ident. rede"
	STR0052,;	  					//Titulo SPA 	"Ident. rede"
	STR0052,;	     				//Titulo ENG 	"Ident. rede"
	STR0053,;			//Descricao  "Codigo ident. rede"
	STR0053,;			//Descricao SPA "Codigo ident. rede"
	STR0053,;			//Descricao ENG "Codigo ident. rede"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"FIF",;						//Arquivo
	"18",;								//Ordem
	"FIF_CODBCO",;						//Campo
	"C",;								//Tipo
	6,;									//Tamanho
	0,;									//Decimal
	STR0054,;						//Titulo "Codigo Banco"
	STR0054,;	  					//Titulo SPA "Codigo Banco"
	STR0054,;	     				//Titulo ENG "Codigo Banco"
	STR0055,;			//Descricao "Codigo do Banco"
	STR0055,;			//Descricao SPA "Codigo do Banco"
	STR0055,;			//Descricao ENG "Codigo do Banco"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FIF",;						//Arquivo
	"19",;								//Ordem
	"FIF_CODAGE",;						//Campo
	"C",;								//Tipo
	6,;									//Tamanho
	0,;									//Decimal
	STR0056,;						//Titulo "Agencia"
	STR0056,;	  					//Titulo SPA "Agencia"
	STR0056,;	     				//Titulo ENG "Agencia"
	STR0057,;			//Descricao "Codigo da Agencia"
	STR0057,;			//Descricao SPA "Codigo da Agencia"
	STR0057,;			//Descricao ENG "Codigo da Agencia"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"FIF",;						//Arquivo
	"20",;								//Ordem
	"FIF_NUMCC ",;						//Campo
	"C",;								//Tipo
	15,;									//Tamanho
	0,;									//Decimal
	STR0058,;						//Titulo "Conta Corren"
	STR0058,;	  					//Titulo SPA "Conta Corren"
	STR0058,;	     				//Titulo ENG "Conta Corren"
	STR0059,;			//Descricao "Conta Corrente"
	STR0059,;			//Descricao SPA "Conta Corrente"
	STR0059,;			//Descricao ENG "Conta Corrente"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    
                         
Aadd(aSX3,{"FIF",;						//Arquivo
	"21",;								//Ordem
	"FIF_VLCOM",;						//Campo
	"N",;								//Tipo
	16,;									//Tamanho
	2,;									//Decimal
	STR0060,;						//Titulo "Vlr Comissao"
	STR0060,;	  					//Titulo SPA "Vlr Comissao"
	STR0060,;	     				//Titulo ENG "Vlr Comissao"
	STR0061,;			//Descricao "Valor Comissao"
	STR0061,;			//Descricao SPA "Valor Comissao"
	STR0061,;			//Descricao ENG 
	"@e 999,999,999.99",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    		

Aadd(aSX3,{"FIF",;						//Arquivo
	"22",;								//Ordem
	"FIF_TXSERV",;						//Campo
	"N",;								//Tipo
	5,;									//Tamanho
	2,;									//Decimal
	STR0062,;						//Titulo "Taxa Serv"
	STR0062,;	  					//Titulo SPA "Taxa Serv"
	STR0062,;	     				//Titulo ENG "Taxa Serv"
	STR0063,;			//Descricao "Valor da Taxa de Servico"
	STR0063,;			//Descricao SPA  "Valor da Taxa de Servico"
	STR0063,;			//Descricao ENG "Valor da Taxa de Servico"
	"@e 99.99",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    		

Aadd(aSX3,{"FIF",;						//Arquivo
	"23",;								//Ordem
	"FIF_CODLOJ",;						//Campo
	"C",;								//Tipo
	8,;									//Tamanho
	0,;									//Decimal
	STR0064,;						//Titulo "Loja SITEF"
	STR0064,;	  					//Titulo SPA "Loja SITEF"
	STR0064,;	     				//Titulo ENG "Loja SITEF"
	STR0065,;			//Descricao "Codigo da Loja SITEF"
	STR0065,;			//Descricao SPA
	STR0065,;			//Descricao ENG
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME	

Aadd(aSX3,{"FIF",;						//Arquivo
	"24",;								//Ordem
	"FIF_CODAUT",;						//Campo
	"C",;								//Tipo
	12,;									//Tamanho
	0,;									//Decimal
	STR0066,;						//Titulo "Autorizacao"
	STR0066,;	  					//Titulo SPA "Autorizacao"
	STR0066,;	     				//Titulo ENG "Autorizacao"
	STR0067,;			//Descricao "Codigo de Autorizacao"
	STR0067,;			//Descricao SPA "Codigo de Autorizacao"
	STR0067,;			//Descricao ENG  "Codigo de Autorizacao"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   	

Aadd(aSX3,{"FIF",;						//Arquivo
	"25",;								//Ordem
	"FIF_CUPOM",;						//Campo
	"C",;								//Tipo
	20,;									//Tamanho
	0,;									//Decimal
	STR0068,;						//Titulo "Cupom Fiscal"
	STR0068,;	  					//Titulo SPA "Cupom Fiscal"
	STR0068,;	     				//Titulo ENG "Cupom Fiscal"
	STR0068,;			//Descricao "Cupom Fiscal"
	STR0068,;			//Descricao SPA "Cupom Fiscal"
	STR0068,;			//Descricao ENG  "Cupom Fiscal"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 	

Aadd(aSX3,{"FIF",;						//Arquivo
	"26",;								//Ordem
	"FIF_SEQREG",;						//Campo
	"C",;								//Tipo
	6,;									//Tamanho
	0,;									//Decimal
	STR0069,;						//Titulo "Seq. Registr"
	STR0069,;	  					//Titulo SPA "Seq. Registr"
	STR0069,;	     				//Titulo ENG "Seq. Registr"
	STR0070,;			//Descricao "Seq. Registro no arquivo"
	STR0070,;			//Descricao SPA "Seq. Registro no arquivo"
	STR0070,;			//Descricao ENG "Seq. Registro no arquivo"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FIF",;						//Arquivo
	"27",;								//Ordem
	"FIF_DTAJST",;						//Campo
	"D",;								//Tipo
	8,;									//Tamanho
	0,;									//Decimal
	STR0071,;						//Titulo "Data Ajuste"
	STR0071,;	  					//Titulo SPA "Data Ajuste"
	STR0071,;	     				//Titulo ENG "Data Ajuste"
	STR0072,;			//Descricao "Data do Ajuste"
	STR0072,;			//Descricao SPA "Data do Ajuste"
	STR0072,;			//Descricao ENG "Data do Ajuste"
	"",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 	

Aadd(aSX3,{"FIF",;						//Arquivo
	"28",;								//Ordem
	"FIF_CODMAJ",;						//Campo
	"C",;								//Tipo
	15,;									//Tamanho
	0,;									//Decimal
	STR0073,;						//Titulo "Motivo Ajust"
	STR0073,;	  					//Titulo SPA  "Motivo Ajust"
	STR0073,;	     				//Titulo ENG "Motivo Ajust"
	STR0074,;			//Descricao "Cod. Motivo Ajuste"
	STR0074,;			//Descricao SPA "Cod. Motivo Ajuste"
	STR0074,;			//Descricao ENG "Cod. Motivo Ajuste"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"29",;								//Ordem
	"FIF_DSCMAJ",;						//Campo
	"C",;								//Tipo
	64,;									//Tamanho
	0,;									//Decimal
	STR0075,;						//Titulo "Desc Ajuste"
	STR0075,;	  					//Titulo SPA "Desc Ajuste"
	STR0075,;	     				//Titulo ENG   "Desc Ajuste"
	STR0076,;				//Descricao "Descrição do ajuste"
	STR0076,;				//Descricao SPA
	STR0076,;				//Descricao ENG
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"30",;								//Ordem
	"FIF_CODEST",;						//Campo
	"C",;								//Tipo
	15,;									//Tamanho
	0,;									//Decimal
	STR0077,;						//Titulo "Cod Estab"
	STR0077,;	  					//Titulo SPA  "Cod Estab"
	STR0077,;	     				//Titulo ENG "Cod Estab"
	STR0078,;			//Descricao "Codigo do Estabelecimento"
	STR0078,;			//Descricao SPA "Codigo do Estabelecimento"
	STR0078,;			//Descricao ENG "Codigo do Estabelecimento" 
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"31",;								//Ordem
	"FIF_DTBAIX",;						//Campo
	"D",;								//Tipo
	8,;									//Tamanho
	0,;									//Decimal
	STR0079,;						//Titulo "Data Baixa"
	STR0079,;	  					//Titulo SPA "Data Baixa"
	STR0079,;	     				//Titulo ENG  "Data Baixa"
	STR0080,;			//Descricao "Data da Baixa"
	STR0080,;			//Descricao SPA "Data da Baixa"
	STR0080,;			//Descricao ENG "Data da Baixa"
	"",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  

Aadd(aSX3,{"FIF",;						//Arquivo
	"32",;								//Ordem
	"FIF_USERGA",;						//Campo
	"C",;								//Tipo
	17,;									//Tamanho
	0,;									//Decimal
	STR0081,;					//Titulo "Log de Alter"
	STR0081,;					//Titulo SPA "Log de Alter"
	STR0081,;   					//Titulo ENG "Log de Alter"
	STR0082,;				//Descricao "Log de Alteracao"
    STR0082,;				//Descricao SPA "Log de Alteracao"
	STR0082,;				//Descricao ENG "Log de Alteracao"
	"",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"L",;								//PROPRI
	"N",;								//BROWSE
	"V",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  				 	
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"33",;								//Ordem
	"FIF_MSIMP",;						//Campo
	"C",;								//Tipo
	8,;									//Tamanho
	0,;									//Decimal
	STR0083,;						//Titulo "Ident. Import"
	STR0083,;	  					//Titulo SPA "Ident. Import"
	STR0083,;	     				//Titulo ENG "Ident. Import"
	STR0084,;			//Descricao "Ident. Imp. Dados"
	STR0084,;			//Descricao SPA "Ident. Imp. Dados"
	STR0084,;			//Descricao ENG "Ident. Imp. Dados"
	"",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"L",;								//PROPRI
	"N",;								//BROWSE
	"V",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"34",;								//Ordem
	"FIF_PREFIX",;						//Campo
	"C",;								//Tipo
	3,;									//Tamanho
	0,;									//Decimal
	STR0085,;						//Titulo "Prefixo"
	STR0085,;	  					//Titulo SPA "Prefixo"
	STR0085,;	     				//Titulo ENG "Prefixo"
	STR0086,;			//Descricao "Rastro Prefixo SE1"
	STR0086,;			//Descricao SPA "Rastro Prefixo SE1"
	STR0086,;			//Descricao ENG "Rastro Prefixo SE1"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"35",;								//Ordem
	"FIF_NUM   ",;						//Campo
	"C",;								//Tipo
	9,;									//Tamanho
	0,;									//Decimal
	STR0087,;						//Titulo "No Titulo"
	STR0087,;	  					//Titulo SPA "No Titulo"
	STR0087,;	     				//Titulo ENG "No Titulo"
	STR0088,;			//Descricao "Rastro Titulo SE1"
	STR0088,;			//Descricao SPA "Rastro Titulo SE1"
	STR0088,;			//Descricao ENG "Rastro Titulo SE1"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"36",;								//Ordem
	"FIF_PARC  ",;						//Campo
	"C",;								//Tipo
	3,;									//Tamanho
	0,;									//Decimal
	STR0089,;					//Titulo "Rastro Parc."
	STR0089,;  					//Titulo SPA "Rastro Parc."
	STR0089,;     				//Titulo ENG 
	STR0090,;			//Descricao "Rastro Parcela SE1"
	STR0090,;			//Descricao SPA "Rastro Parcela SE1"
	STR0090,;			//Descricao ENG "Rastro Parcela SE1"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  

Aadd(aSX3,{"FIF",;						//Arquivo
	"37",;								//Ordem
	"FIF_TIPO",;						//Campo
	"C",;								//Tipo
	3,;									//Tamanho
	0,;									//Decimal
	STR0091,;						//Titulo "Tipo"
	STR0091,;	  					//Titulo SPA "Tipo"
	STR0091,;	     				//Titulo ENG "Tipo"
	STR0092,;			//Descricao "Rastro Tipo SE1"
	STR0092,;			//Descricao SPA "Rastro Tipo SE1"
	STR0092,;			//Descricao ENG "Rastro Tipo SE1"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	 						

Aadd(aSX3,{"FIF",;						//Arquivo
	"38",;								//Ordem
	"FIF_PARALF",;						//Campo
	"C",;								//Tipo
	3,;									//Tamanho
	0,;									//Decimal
	STR0093,;					//Titulo "Parc.Alfanum"
	STR0093,;	  				//Titulo SPA "Parc.Alfanum"
	STR0093,;	    			//Titulo ENG "Parc.Alfanum"
	STR0094,;			//Descricao "Parcela Alfanumerica"
	STR0094,;			//Descricao SPA "Parcela Alfanumerica"
	STR0094,;			//Descricao ENG "Parcela Alfanumerica"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	 						

Aadd(aSX3,{"FIF",;						//Arquivo
	"39",;								//Ordem
	"FIF_CODFIL",;						//Campo
	"C",;								//Tipo
	nTamFil,;									//Tamanho
	0,;									//Decimal
	STR0095,;						//Titulo  "Filial"
	STR0095,;	  					//Titulo SPA "Filial"
	STR0095,;	     				//Titulo ENG "Filial"
	STR0096,;			//Descricao "Filial Estab"
	STR0096,;			//Descricao SPA "Filial Estab"
	STR0096,;			//Descricao ENG "Filial Estab"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"40",;								//Ordem
	"FIF_CODBAN",;						//Campo
	"C",;								//Tipo
	4,;									//Tamanho
	0,;									//Decimal
	STR0097,;						//Titulo "Cod. Bandeira"
	STR0097,;	  					//Titulo SPA "Cod. Bandeira"
	STR0097,;	     				//Titulo ENG "Cod. Bandeira"
	STR0098,;			//Descricao  "Codigo Bandeira"
	STR0098,;			//Descricao SPA "Codigo Bandeira"
	STR0098,;			//Descricao ENG "Codigo Bandeira"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})
	
Aadd(aSX3,{"FIF",;						//Arquivo
	"41",;								//Ordem
	"FIF_SEQFIF",;						//Campo
	"C",;								//Tipo
	6,;									//Tamanho
	0,;									//Decimal
	STR0099,;						//Titulo "Seq. Tab FIF"
	STR0099,;	  					//Titulo SPA "Seq. Tab FIF"
	STR0099,;	     				//Titulo ENG "Seq. Tab FIF"
	STR0100,;					//Descricao "Sequencial"
	STR0100,;			//Descricao SPA "Sequencial"
	STR0100,;			//Descricao ENG "Sequencial"
	"@!",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"U",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SAE  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )

If SX3->( !dbSeek( "AE_SOFEXP" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SAE"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SAE"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SAE - SAE_SOFEXP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SAE",;								//Arquivo
	cOrdem,;				  						//Ordem
	"AE_SOFEXP",;		   							//Campo
	"C",;				   							//Tipo
	3,;				 							//Tamanho
	0,;					 							//Decimal
	STR0101,;							    	//Titulo //"Cod Soft Exp"
	STR0101,;							    	//Titulo SPA "Cod Soft Exp"
	STR0101,; 						    		//Titulo ENG "Cod Soft Exp"
	STR0102,; 			        		//Descricao  "Cod. Software express"
	STR0102,;				        	//Descricao SPA "Cod. Software express"
	STR0102,;					        		//Descricao ENG "Cod. Software express"
	"@!",;						//Picture
	"",;											//VALID
	X3_USADO_EMUSO,;						   				//USADO
	"",;					  						//RELACAO - default
	"G3",;			 								//F3
	1,;												//NIVEL
	X3_NAOOBRIGAT,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"S",;					 						//BROWSE
	"A",;											//VISUAL
	"R",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
ENDIF   
     
SX3->( dbSetOrder(2) )

If SX3->( !dbSeek( "AE_DESCSE" ) )
		cOrdem  := Soma1(cOrdem)

aAdd( aSX3,{"SAE",;								//Arquivo
	cOrdem,;				  						//Ordem
	"AE_DESCSE",;		   							//Campo
	"C",;				   							//Tipo
	30,;				 							//Tamanho
	0,;					 							//Decimal
	STR0103,;							    	//Titulo "Desc Rede"
	STR0103,;							    	//Titulo SPA "Desc Rede"
	STR0103,; 						    		//Titulo ENG "Desc Rede"
	STR0104,; 			        		//Descricao  "Descrição Rede"
	STR0104,;				        	//Descricao SPA "Descrição Rede"
	STR0104,;					        		//Descricao ENG "Descrição Rede"
	"@!",;						//Picture
	"",;											//VALID
	X3_USADO_EMUSO,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	X3_NAOOBRIGAT,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"S",;					 						//BROWSE
	"V",;											//VISUAL
	"R",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME

ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SE1  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )

cOrdem := ''
If SX3->( !dbSeek( "E1_NSUTEF" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SE1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SE1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SE1 - E1_NSUTEF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX3,{"SE1",;								//Arquivo
	cOrdem,;				  						//Ordem
	"E1_NSUTEF",;		   							//Campo
	"C",;				   							//Tipo
	12,;				 							//Tamanho
	0,;					 							//Decimal
	STR0105,;							    	//Titulo "NSU SITEF"
	STR0105,;							    	//Titulo SPA "NSU SITEF"
	STR0105,; 						    		//Titulo ENG "NSU SITEF"
	STR0106,; 			        		//Descricao "Numero NSU SITEF" 
	STR0106,;				        	//Descricao SPA "Numero NSU SITEF"
	STR0106,;					        		//Descricao ENG "Numero NSU SITEF"
	"@!",;						//Picture
	"",;											//VALID
	X3_USADO_EMUSO,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	X3_NAOOBRIGAT,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"S",;					 						//BROWSE
	"A",;											//VISUAL
	"R",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
//EndIf 	  

SX3->( dbSetOrder(2) )

cOrdem := ''
If SX3->( !dbSeek( "E1_DOCTEF" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SE1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SE1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
EndIf
aAdd( aSX3,{"SE1",;								//Arquivo
	cOrdem,;				  						//Ordem
	"E1_DOCTEF",;		   							//Campo
	"C",;				   							//Tipo
	20,;				 							//Tamanho
	0,;					 							//Decimal
	STR0107,;							    	//Titulo "Num. NSU"
	STR0107,;							    	//Titulo SPA "Num. NSU"
	STR0107,; 						    		//Titulo ENG "Num. NSU"
	STR0108,; 			        		//Descricao "Numero NSU-SITEF"
	STR0108,;				        	//Descricao SPA "Numero NSU-SITEF"
	STR0108,;					        		//Descricao ENG "Numero NSU-SITEF"
	"@!",;						//Picture
	"",;											//VALID
	X3_USADO_EMUSO,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	X3_NAOOBRIGAT,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"S",;					 						//BROWSE
	"A",;											//VISUAL
	"R",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME

//ENDIF


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(aSX3[i,3]))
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
		Else     
		
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf 
		
			
			RecLock("SX3",.F.) 
			
			FieldPut(FieldPos(aEstrut[05]),aSX3[i,05])	
			FieldPut(FieldPos(aEstrut[06]),aSX3[i,06])
			FieldPut(FieldPos(aEstrut[07]),aSX3[i,07])	
			FieldPut(FieldPos(aEstrut[08]),aSX3[i,08])	
			FieldPut(FieldPos(aEstrut[09]),aSX3[i,09])
			FieldPut(FieldPos(aEstrut[10]),aSX3[i,10])				
			FieldPut(FieldPos(aEstrut[11]),aSX3[i,11])	
			FieldPut(FieldPos(aEstrut[12]),aSX3[i,12])
			FieldPut(FieldPos(aEstrut[13]),aSX3[i,13])					
			
			FieldPut(FieldPos(aEstrut[15]),aSX3[i,15])	
			FieldPut(FieldPos(aEstrut[19]),aSX3[i,19])
			FieldPut(FieldPos(aEstrut[23]),aSX3[i,23])
			
			FieldPut(FieldPos(aEstrut[34]),aSX3[i,34])	 
			

		Endif
		dbCommit()
		MsUnLock()
		IncProc(STR0013)   //"Atualizando o dicionário de dados"
	EndIf
Next i

If lSX3
	cTexto := STR0109+cAlias+CHR(13)+CHR(10) //"Alteradas as estruturas das seguintes tabelas : "	
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX5 º Autor ³ Microsiga          º Data ³  02/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX5 - V.3.5                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX5()
Local cTexto    := STR0138 + CRLF + CRLF
Local cAlias    := ''
Local aSX5      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0  
Local nTamFil   := TamSX3("X5_FILIAL")[1]
Local nTamTab   := TamSX3("X5_TABELA")[1]  
Local nTamCha   := TamSX3("X5_CHAVE")[1]

aEstrut := { 'X5_FILIAL', 'X5_TABELA', 'X5_CHAVE', 'X5_DESCRI', 'X5_DESCSPA', 'X5_DESCENG' }


aAdd( aSX5,{" ",;
      "G3",;
      "1",;
      STR0110,; //"TECBAN"
      STR0110,; //"TECBAN"
      STR0110})    //"TECBAN"

aAdd( aSX5,{" ",;
      "G3",;
      "2",;
      STR0111,; //"VISA"
      STR0111,;  //"VISA"
      STR0111}) //"VISA"

aAdd( aSX5,{" ",;
      "G3",;
      "3",;
      STR0112,;  //"REDECARD"
      STR0112,; //"REDECARD"
      STR0112}) //"REDECARD"

aAdd( aSX5,{" ",;
      "G3",;
      "13",;
      STR0113,; //"TICKET"
      STR0113,;//"TICKET"
      STR0113}) //"TICKET"

aAdd( aSX5,{" ",;
      "G3",;
      "17",;
      STR0114,; //"BANRISUL"
      STR0114,; //"BANRISUL"
      STR0114}) //"BANRISUL"

aAdd( aSX5,{" ",;
      "G3",;
      "43",;
      STR0115,;  //"SOROCRED"
      STR0115,; //"SOROCRED"
      STR0115}) //"SOROCRED"

aAdd( aSX5,{" ",;
      "G3",;
      "49",;
      STR0116,; //"POLICARD"
      STR0116,; //"POLICARD"
      STR0116}) //"POLICARD"
                  

aAdd( aSX5,{" ",;
      "G3",;
      "69",;
      STR0117,;    //"AMEX"
      STR0117,; //"AMEX"
      STR0117}) //"AMEX"

aAdd( aSX5,{" ",;
      "G3",;
      "75",;
      STR0118,; //"VALECARD"
      STR0118,; //"VALECARD"
      STR0118}) //"VALECARD"
                  

aAdd( aSX5,{" ",;
      "G3",;
      "76",;
      STR0119,; //"PORTALCARD"
      STR0119,; //"PORTALCARD"
      STR0119}) //"PORTALCARD"

aAdd( aSX5,{" ",;
      "G3",;
      "80",;
      STR0120,;   //"GOODCARD"
      STR0120,; //"GOODCARD"
      STR0120}) //"GOODCARD"

aAdd( aSX5,{" ",;
      "G3",;
      "91",;
      STR0121,;   //"AURA"
      STR0121,; //"AURA"
      STR0121})   //"AURA"

aAdd( aSX5,{" ",;
      "G3",;
      "110",;
      STR0122,; //"IBI"
      STR0122,; //"IBI"
      STR0122}) //"IBI"

aAdd( aSX5,{" ",;
      "G3",;
      "121",;
      STR0123,;  //"SEVEN PDV"
      STR0123,; //"SEVEN PDV"
      STR0123})   //"SEVEN PDV"       

aAdd( aSX5,{" ",;
      "G3",;
      "301",;
      STR0124,; //"TOPREMIUM"
      STR0124,; //"TOPREMIUM"
      STR0124}) //"TOPREMIUM"      
      
      
aAdd( aSX5,{" ",;
      "G3",;
      "302",;
      STR0125,; //"SODEXHO"
      STR0125,; //"SODEXHO"
      STR0125}) //"SODEXHO"     
      
      
aAdd( aSX5,{" ",;
      "G3",;
      "303",;
      STR0126,; //"BONUS"
      STR0126,; //"BONUS"
      STR0126})  //"BONUS"    

aAdd( aSX5,{" ",;
      "G3",;
      "304",;
      STR0127,;   //"ABRAPETITE"
      STR0127,; //"ABRAPETITE"
      STR0127}) //"ABRAPETITE"     
      
      
aAdd( aSX5,{" ",;
      "G3",;
      "305",;
      STR0128,;   //"REFEISUL"
      STR0128,; //"REFEISUL"
      STR0128}) //"REFEISUL"     

aAdd( aSX5,{" ",;
      "G3",;
      "306",;
      STR0129,;  //"VR"
      STR0129,;  //"VR"
      STR0129}) //"VR"     

aAdd( aSX5,{" ",;
      "G3",;
      "307",;
      STR0130,; //"BANQUET"
      STR0130,;   //"BANQUET"
      STR0130}) //"BANQUET"     

aAdd( aSX5,{" ",;
      "G3",;
      "308",;
      STR0131,; //"BANESTIK"
      STR0131,; //"BANESTIK"
      STR0131}) //"BANESTIK"      

aAdd( aSX5,{" ",;
      "G3",;
      "309",;
      STR0132,; //"HIPERCARD"
      STR0132,; //"HIPERCARD"
      STR0132}) //"HIPERCARD"     

aAdd( aSX5,{" ",;
      "G3",;
      "310",;
      STR0133,; //"PLANINVETI"
      STR0133,; //"PLANINVETI"
      STR0133}) //"PLANINVETI"
      
      
aAdd( aSX5,{" ",;
      "G3",;
      "311",;
      STR0134,;  //"CREDICESTA"
      STR0134,; //"CREDICESTA"
      STR0134}) //"CREDICESTA"      

aAdd( aSX5,{" ",;
      "G3",;
      "314",;
      STR0135,; //"UNIK"
      STR0135,; //"UNIK"
      STR0135}) //"UNIK"
      
aAdd( aSX5,{" ",;
      "G3",;
      "317",;
      STR0136,;   //"CABAL"
      STR0136,;   //"CABAL"
      STR0136})   //"CABAL"   

aAdd( aSX5,{" ",;
      "G3",;
      "318",;
      STR0137,;  //"FIDELITY"
      STR0137,;//"FIDELITY"
      STR0137})  //"FIDELITY"    

//
// Atualizando dicionário
//

dbSelectArea( 'SX5' )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	If !SX5->( dbSeek( PadR(aSX5[nI][1], nTamFil) + PadR(aSX5[nI][2], nTamTab) + PadR(aSX5[nI][3], nTamCha)) )
		cTexto += STR0139   + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF
		RecLock( 'SX5', .T. )
	Else
		cTexto += STR0139 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF
		RecLock( 'SX5', .F. )
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + '/'
	EndIf

Next nI

cTexto += CRLF + STR0140 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINAtuSIX ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFIN                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FINAtuSIX()

//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local cDelInd   := ''
Local lDelInd   := .F.
Local cSeqAtu   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aadd(aSIX,{"FIF",;   			//Indice
	"1",;                 		//Ordem
	"FIF_FILIAL+DTOS(FIF_DTCRED)+FIF_NSUTEF+FIF_PARCEL",;  	//Chave
	STR0141,; 					//Descicao Port."Data de Cred+NSU Sitef+Parcela"
	STR0141,;					//Descicao Spa.  "Data de Cred+NSU Sitef+Parcela"
	STR0141,;					//Descicao Eng.  "Data de Cred+NSU Sitef+Parcela"
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq
	
aadd(aSIX,{"FIF",;   			//Indice
	"2",;                 		//Ordem
	"FIF_FILIAL+DTOS(FIF_DTCRED)+FIF_NUCOMP+FIF_PARCEL",;  	//Chave
	STR0142,; 					//Descicao Port. "Data de Cred+Comprovante+Parcela"
	STR0142,;					//Descicao Spa. "Data de Cred+Comprovante+Parcela"
	STR0142,;					//Descicao Eng. "Data de Cred+Comprovante+Parcela"
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq	
	
aadd(aSIX,{"FIF",;   			//Indice
	"3",;                 		//Ordem
	"FIF_FILIAL+FIF_PREFIX+FIF_NUM+FIF_PARC+FIF_TIPO",;  	//Chave
	STR0143,; 					//Descicao Port. "Prefixo+Num+Parcela+Tipo"
	STR0143,;					//Descicao Spa. "Prefixo+Num+Parcela+Tipo"
	STR0143,;					//Descicao Eng. "Prefixo+Num+Parcela+Tipo"
	"S",; 						//Proprietario
	"",;  						//F3
	"FIF_TITULO",;  						//NickName
	"S"}) 						//ShowPesq	

aadd(aSIX,{"FIF",;   			//Indice
	"4",;                 		//Ordem
	"FIF_FILIAL+DTOS(FIF_DTCRED)+FIF_NSUTEF+FIF_PARCEL+FIF_CODEST+FIF_CODRED",;  	//Chave
	STR0144,; 					//Descicao Port. "Data de Cred+NSU+Parcela+Estab+Rede"
	STR0144,;					//Descicao Spa. "Data de Cred+NSU+Parcela+Estab+Rede"
	STR0144,;					//Descicao Eng. "Data de Cred+NSU+Parcela+Estab+Rede"
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq	  
	
aadd(aSIX,{"FIF",;   			//Indice
	"5",;                 		//Ordem
	"FIF_FILIAL+DTOS(FIF_DTTEF)+FIF_NSUTEF+FIF_PARCEL+FIF_CODLOJ+DTOS(FIF_DTCRED)+FIF_SEQFIF",;  	//Chave
	STR0145,; 					//Descicao Port. "Data Da Vend+NSU Sitef+parcela+loja Sitef+Dt Credito+Seq. Tab FIF"
	STR0145,;					//Descicao Spa. "Data Da Vend+NSU Sitef+parcela+loja Sitef+Dt Credito+Seq. Tab FIF"
	STR0145,;					//Descicao Eng. "Data Da Vend+NSU Sitef+parcela+loja Sitef+Dt Credito+Seq. Tab FIF"
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 	

dbSelectarea("SIX")
MsSeek("SE1ZZZ",.T.)
dbSkip(-1)
If !("E1_FILIAL+DTOS(E1_EMISSAO)+E1_PARCELA+E1_NSUTEF+E1_TIPO+DTOS(E1_VENCREA)" $ SIX->CHAVE)
	cSeqAtu := ORDEM	
	cSeqAtu := SOMA1(cSeqAtu) 

aadd(aSIX,{"SE1",;   			//Indice
	cSeqAtu,;                 		//Ordem
	"E1_FILIAL+DTOS(E1_EMISSAO)+E1_PARCELA+E1_NSUTEF+E1_TIPO+DTOS(E1_VENCREA)",;  	//Chave
	STR0146,; 					//Descicao Port. "Filial+Emissão+Parcela+NsuTef+Tipo+Vencimento"
	STR0146,;					//Descicao Spa. "Filial+Emissão+Parcela+NsuTef+Tipo+Vencimento"
	STR0146,;					//Descicao Eng. "Filial+Emissão+Parcela+NsuTef+Tipo+Vencimento"
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq	

EndIf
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
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			
			Endif	
		EndIf
		IncProc(STR0147)   //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0148 +cAlias+CHR(13)+CHR(10)   //"Indices atualizados  : "
EndIf
If !Empty(cDelInd)
	cTexto += STR0149 +cDelInd+CHR(13)+CHR(10)   //"Apagar os índices das tabelas: "
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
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
	Aviso( STR0150, STR0151, { STR0152}, 2 )   //"Atenção !"#"Não foi possível abrir a tabela de uma forma exclusiva !" #"Ok" 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Kleber Dias Gomes   º Data ³  27/07/06   º±±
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtualHelp ºAutor  ³Alessandro Santos   º Data ³  29/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz ajustes de help no sistema para a tabela FIF.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINANCEIRO                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtualHelp()
   
Local aHelpPor	:= {} //Help Portugues
Local aHelpEng	:= {} //Help Espanhol
Local aHelpEsp	:= {} //Help Ingles

//Filial		
aHelpPor	:=	{STR0022} //Filial do Sistema
aHelpEsp	:= {STR0022}
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Data TEF
aHelpPor	:=	{STR0024} //"Data da Venda"
aHelpEsp	:= {STR0024} //"Data da Venda"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_DTTEF",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Data Credito
aHelpPor	:=	{STR0026}   //"Data de Credito"
aHelpEsp	:= {STR0026}  //"Data de Credito"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_DTCRED",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Numero Resumo
aHelpPor	:=	{STR0153}  //"Número do Resumo"
aHelpEsp	:= {STR0153}   //"Número do Resumo"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NURESU",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Numero do Comprovante		
aHelpPor	:=	{STR0154}  //"Número do Comprovante"
aHelpEsp	:= {STR0154} //"Número do Comprovante"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NUCOMP",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Numero NSU		
aHelpPor	:=	{STR0155} //"Número NSU SITEF"
aHelpEsp	:= {STR0155} //"Número NSU SITEF"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NSUTEF",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Numero do Cartao		
aHelpPor	:=	{STR0156} //"Número do Cartao"
aHelpEsp	:= {STR0156} //"Número do Cartao"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NUCART",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Valor Bruto		
aHelpPor	:=	{STR0036}   //"Valor da venda (Bruto)"
aHelpEsp	:= {STR0036}  //"Valor da venda (Bruto)"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_VLBRUT",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Parcela Sitef		
aHelpPor	:=	{STR0158} //"Parcela Sitef"
aHelpEsp	:= {STR0158} //"Parcela Sitef"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_PARCEL",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Status do Titulo		
aHelpPor	:=	{STR0040}  //"Status do Título"
aHelpEsp	:= {STR0040}
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_STATUS",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Total de Parcelas		
aHelpPor	:=	{STR0042}   //"Total de Parcelas"
aHelpEsp	:= {STR0042} //"Total de Parcelas"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_TOTPAR",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Valor Liquido		
aHelpPor	:=	{STR0159} //"Valor Liquido"
aHelpEsp	:= {STR0159} //"Valor Liquido"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_VLLIQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Indicador de transacao		
aHelpPor	:=	{STR0046}    //"Indicador de transacao"
aHelpEsp	:= {STR0046}       //"Indicador de transacao"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_INTRAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Tipo do registro		
aHelpPor	:=	{STR0160}  //"Tipo do registro"
aHelpEsp	:= {STR0160} //"Tipo do registro"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_TPREG",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Tipo do produto		
aHelpPor	:=	{STR0161} //"Tipo do produto"
aHelpEsp	:= {STR0161} //"Tipo do produto"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_TPPROD",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Captura		
aHelpPor	:=	{STR0162}  //"Captura"
aHelpEsp	:= {STR0162} //"Captura"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CAPTUR",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo de identificacao de rede		
aHelpPor	:=	{STR0163}    //"Código de identificação de rede"
aHelpEsp	:= {STR0163}  //"Código de identificação de rede"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODRED",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo do Banco		
aHelpPor	:=	{STR0164} //"Código do Banco"
aHelpEsp	:= {STR0164}//"Código do Banco"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODBCO",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo da Agencia		
aHelpPor	:=	{STR0165} //Código da Agência
aHelpEsp	:= {STR0165}
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODAGE",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Numero da conta corrente		
aHelpPor	:=	{STR0166}    //"Número da conta corrente"
aHelpEsp	:= {STR0166}  //"Número da conta corrente"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NUMCC",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Valor de comissao		
aHelpPor	:=	{STR0167}  //Valor de comissão
aHelpEsp	:= {STR0167} //"Valor de comissão"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_VLCOM",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Valor da taxa de servico		
aHelpPor	:=	{STR0168} //"Valor da taxa de serviço"
aHelpEsp	:= {STR0168} //"Valor da taxa de serviço"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_TXSERV",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo da Loja Sitef		
aHelpPor	:=	{STR0169} //"Código da Loja SITEF"
aHelpEsp	:= {STR0169}   //"Código da Loja SITEF"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODLOJ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo da Autorizacao		
aHelpPor	:=	{STR0170}//"Código da Autorização"
aHelpEsp	:= {STR0170} //"Código da Autorização"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODAUT",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Cupom Fiscal		
aHelpPor	:=	{STR0171} //"Cupom Fiscal"
aHelpEsp	:= {STR0171} //"Cupom Fiscal"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CUPOM",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Sequencia do registro no arquivo		
aHelpPor	:=	{STR0172} //"SequÊncia do registro no arquivo"
aHelpEsp	:= {STR0172} //"SequÊncia do registro no arquivo"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_SEQREG",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Data do Ajuste		
aHelpPor	:=	{STR0173}  //"Data do Ajuste"
aHelpEsp	:= {STR0173} //"Data do Ajuste"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_DTAJST",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo do motivo do ajuste		
aHelpPor	:=	{STR0174}       //"CÓdigo do motivo do ajuste"
aHelpEsp	:= {STR0174} //"CÓdigo do motivo do ajuste"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODMAJ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Descricao do ajuste		
aHelpPor	:=	{STR0175} //"Descrição do Motivo de Ajuste"
aHelpEsp	:= {STR0175} //"Descrição do Motivo de Ajuste"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_DSCMAJ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo do estabelecimento		
aHelpPor	:=	{STR0176}      //"Código do estabelecimento"
aHelpEsp	:= {STR0176}  //"Código do estabelecimento"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODEST",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Data da Baixa		
aHelpPor	:=	{STR0080}  //"Data da Baixa"
aHelpEsp	:= {STR0080}  //"Data da Baixa"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_DTBAIX",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Log de Alteracao		
aHelpPor	:=	{STR0177} //"Log de Alteração"
aHelpEsp	:= {STR0177}  //"Log de Alteração"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_USERGA",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Identificacao importacao dos dados		
aHelpPor	:=	{STR0178}   //"Identificação importação dos dados"
aHelpEsp	:= {STR0178}//"Identificação importação dos dados"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_MSIMP",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Rastro Prefixo SE1		
aHelpPor	:=	{STR0086}   //"Rastro Prefixo SE1"
aHelpEsp	:= {STR0086} //"Rastro Prefixo SE1"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_PREFIX",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Rastro Titulo SE1		
aHelpPor	:=	{STR0179}  //Rastro Título SE1
aHelpEsp	:= {STR0179} //"Rastro Título SE1"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_NUM",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Rastro Parcela SE1		
aHelpPor	:=	{STR0180} //"Rastro Parcela SE1"
aHelpEsp	:= {STR0180} //"Rastro Parcela SE1"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_PARC",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Rastro Tipo SE1		
aHelpPor	:=	{STR0092}//"Rastro Tipo SE1"
aHelpEsp	:= {STR0092}//"Rastro Tipo SE1"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Parcela Afanumerica		
aHelpPor	:=	{STR0181}  //"Parcela Alfanumérica"
aHelpEsp	:= {STR0181} //"Parcela Alfanumérica"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_PARALF",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Filial do Estabelecimento
aHelpPor	:=	{STR0182}    //"Filial do Estabelecimento"
aHelpEsp	:= {STR0182}   //"Filial do Estabelecimento"
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODFIL",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo da Bandeira
aHelpPor	:=	{STR0183} //Código da Bandeira
aHelpEsp	:= {STR0183} //Código da Bandeira
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_CODBAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Número sequencial da tabela FIF
aHelpPor	:=	{STR0184} //Número sequÊncial da tabela FIF
aHelpEsp	:= {STR0184} //Número sequÊncial da tabela FIF
aHelpEng	:=	aHelpPor			
PutHelp("PFIF_SEQFIF",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Código da Software Express
aHelpPor	:=	{STR0185}         //"Código da Software Express"
aHelpEsp	:= {STR0185}   //"Código da Software Express"
aHelpEng	:=	aHelpPor			
PutHelp("PAE_SOFEXP",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Descrição da Rede
aHelpPor	:=	{STR0186}  //"Descrição da Rede"
aHelpEsp	:= {STR0186} //"Descrição da Rede"
aHelpEng	:=	aHelpPor			
PutHelp("PAE_DESCSE",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Número NSU SITEF
aHelpPor	:=	{STR0155}   //"Número NSU SITEF"
aHelpEsp	:= {STR0155}
aHelpEng	:=	aHelpPor			
PutHelp("PE1_NSUTEF",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Número NSU
aHelpPor	:=	{STR0187} //Número do NSU"
aHelpEsp	:= {STR0187} //"Número do NSU"
aHelpEng	:=	aHelpPor			
PutHelp("PE1_DOCTEF",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINAtuSX1 ºAutor  ³Microsiga           º Data ³  18/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusão de pergunte                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FINAtuSX1()

Local cExcluiX1	:= ''

DBSelectArea('SX1')
SX1->(DBSETORDER(1))

    If SX1->(dbSeek("FINA910A"))
		While SX1->(!EOF()) .And. SX1->X1_GRUPO = 'FINA910A'
			RecLock("SX1",.F.)
			SX1->(dbDelete())
			MsUnlock()
			SX1->(DbSkip())
		End                 	
		cExcluiX1 += STR0188 //"Excluido cadastro de pergunte 'FINA910A'"
	EndIf

RETURN(cExcluiX1)    


#INCLUDE "Protheus.ch"
#INCLUDE "TkUpdAdj.ch"                                                                                       

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdADJ ³ Autor ³ Vendas Clientes       ³ Data ³ 18/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao da tabela ADJ: Produtos e categorias da oportunida-³±±
±±³          ³de de vendas.                                               ³±±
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
User Function TkUpdADJ(nOpc)

If nOpc == Nil	//Update normal

	cArqEmp     := "SIGAMAT.EMP"
	__cInterNet := Nil
	
	PRIVATE cMessage
	PRIVATE aArqUpd	:= {}
	PRIVATE aREOPEN	:= {}
	PRIVATE oMainWnd
	Private oText
	
	Set Dele On
	
	If MsgYesNo(STR0001,STR0002)//"Deseja efetuar a atualização do Dicionário, para criar os novos campos e tabelas da oportunidade de vendas(AD1 e ADJ)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização."#"Atencao"
		
		//Executa o update referente ao controle de contas de vendedores
		If FindFunction("U_TmkUpdACH")
			
			U_TmkUpdACH(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf
		
		//Executa o update referente as unidades de vendas
		If FindFunction("U_TkUpdADK")
			
			U_TkUpdADK(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf
	
		//Executa o update referente as unidades de vendas
		If FindFunction("U_UpdProposta")
			
			U_UpdProposta(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf
		
		//Executa o update referente as unidades de vendas
		If FindFunction("U_UpdIntWord")
			
			U_UpdIntWord(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf  
		
		//Executa o update referente as unidades de vendas
		If FindFunction("U_TkUpdSA3")
			
			U_TkUpdSA3(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf 
		
		//Executa o update referente as unidades de vendas
		If FindFunction("U_UpdRODZ")
			
			U_UpdRODZ(.F.)
			
			If Select("SM0") > 0
				SM0->(DbCloseArea())
			EndIf
	
		EndIf
	
		MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0003, STR0004) //"Processando"###"Aguarde, processando preparação dos arquivos"
	
	EndIf

ElseIf nOpc == 1 //Atualiza apenas indices
	UpdSIX()
EndIf
	
Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas Clientes  º Data ³  21/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(oMeter, oText, oDlg )

Local cFile     := ""									//Nome do arq. de log
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

IncMeter(oMeter,oText,STR0005)//"Verificando integridade dos dicionários..."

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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0006 + SM0->M0_CODIGO+" "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//"Criando índices da tabela ADJ no dicionário de dados"
			cTexto += STR0007 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabela ADJ no dicionário de tabelas"
			cTexto += STR0008 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas ADJ"
			cTexto += STR0009 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()
			//Criando gatilhos no dicionario 
			cTexto += STR0017 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0017)
			UpdSX7()
			        
			//Criando parametros do configurador 
			cTexto += STR0018 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0018)
			UpdSX6()
			
			
			//Criando parametros do configurador 
			cTexto += STR0018 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0018)
			UpdSXB()
			
			//Reprocessa a estrutura de vendas
			If FindFunction("Ft70CodInt")
				Ft70CodInt()
			EndIf
						
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0010+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0011 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   


Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Vendas Clientes       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Protheus 10                                                º±±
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
	Aviso( STR0002, STR0012, { "Ok" }, 2 ) //"Atencao"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()

Local aSX3  	:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX3		:= .F.
Local cAlias 	:= '' 
Local nX        := 0	            //Contador para laco
Local cOrdem	:= ""
Local cValid	:= ""				// Conteudo do valid do X3

aEstrut := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		,;
				"X3_TAMANHO", "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	,;
				"X3_PICTURE", "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	,;
				"X3_TRIGGER", "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"   	,;
				"X3_CBOXSPA", "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"   	,;
				"X3_INIBRW" , "X3_GRPSXG" 	, "X3_FOLDER"	, "X3_PYME"		,;
				"X3_IDXSRV"	, "X3_ORTOGRA"	, "X3_IDXFLD"	}
				
DbSelectArea("SX3")
DbSetOrder(2)

If SX3->(DbSeek("AD1_PROSPE"))
	RecLock("SX3",.F.)
		//SX3->X3_USADO	:= "??????????????"
		SX3->X3_USADO	:= X3_USADO_EMUSO
		SX3->X3_RESERV	:= "’A" 
		SX3->X3_WHEN	:= "Ft300When()"
		SX3->X3_OBRIGAT	:= ""
	MsUnLock()
EndIf

If SX3->(DbSeek("AD1_LOJPRO"))
	RecLock("SX3",.F.)
		//SX3->X3_USADO	:= "??????????????"
		SX3->X3_USADO	:= X3_USADO_EMUSO
		SX3->X3_RESERV	:= "’A"
		SX3->X3_WHEN	:= "Ft300When()"
		SX3->X3_OBRIGAT	:= ""
	MsUnLock()
EndIf

If SX3->(DbSeek("AD1_CODCLI"))
	RecLock("SX3",.F.)                   
		
		If  FindFunction("Ft300VlCad")
			SX3->X3_VALID	:= "ExistCpo('SA1') .AND. Ft300VlCad('SA1',M->AD1_CODCLI)"
		Else
			SX3->X3_VALID	:= 'ExistCpo("SA1")'
		EndIf     
		
		SX3->X3_WHEN	:= "Ft300When()"
		SX3->X3_USADO	:= X3_USADO_EMUSO
		SX3->X3_RELACAO	:= ''
		SX3->X3_RESERV	:= "’A"
		SX3->X3_CONTEXT	:= "R"

	MsUnLock()
EndIf

If SX3->(DbSeek("AD1_LOJCLI"))
	RecLock("SX3",.F.)    
		If  FindFunction("Ft300VlCad")               
			SX3->X3_VALID	:= 'ExistCpo("SA1",M->AD1_CODCLI+AD1_LOJCLI) .AND. Ft300VlCad("SA1",M->AD1_CODCLI,M->AD1_LOJCLI)'
		Else
			SX3->X3_VALID	:= 'ExistCpo("SA1",M->AD1_CODCLI+AD1_LOJCLI)'
		EndIf
		
		SX3->X3_WHEN	:= "Ft300When()"
		SX3->X3_USADO	:= X3_USADO_EMUSO
		SX3->X3_RELACAO	:= ''
		SX3->X3_RESERV	:= "’A"
		SX3->X3_CONTEXT	:= "R"
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD1_NROPOR³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
//Numeracao automatica
If SX3->(DbSeek("AD1_NROPOR"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= "FT300NUM()"
	SX3->X3_VISUAL	:= "V"
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD1_VEND  ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
//Numeracao automatica
If SX3->(DbSeek("AD1_VEND"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= "FT300VEND()"
	SX3->X3_VALID	:= 'ExistCpo("SA3") .AND. FT300ALTTV()'
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD1_NOMVEN³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
//Numeracao automatica
If SX3->(DbSeek("AD1_NOMVEN"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'IF(!Empty(M->AD1_VEND),POSICIONE("SA3",1,XFILIAL("SA3") + M->AD1_VEND,"A3_NOME"),"")'
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD1_PROVEN³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
//Numeracao automatica
If SX3->(DbSeek("AD1_PROVEN"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= "FT300PROCE()"
	MsUnLock()
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD1_STAGE ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
//Numeracao automatica
If SX3->(DbSeek("AD1_STAGE"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= "FT300STAGE()"
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CJ_CLIENTE³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(DbSeek("CJ_CLIENTE")) .AND. !("MT415PROS()" $ Upper(SX3->X3_VALID))
	If !Empty( SX3->X3_VALID )
		cValid := Alltrim(SX3->X3_VALID) + " .AND. "
	Endif
	Reclock("SX3",.F.)
	SX3->X3_VALID := cValid + "MT415Pros()"
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA ADC - Históricos de Oportunidade   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(DbSeek("ADC_CODCLI"))
	Aadd(aSX3,{SX3->X3_ARQUIVO,;				//Arquivo
		SX3->X3_ORDEM,;		//Ordem
		SX3->X3_CAMPO,;		//Campo
		SX3->X3_TIPO,;			//Tipo
		SX3->X3_TAMANHO,;		//Tamanho
		SX3->X3_DECIMAL,;		//Decimal
		SX3->X3_TITULO,;		//Titulo
		SX3->X3_TITSPA,;		//Titulo SPA
		SX3->X3_TITENG,;		//Titulo ENG
		SX3->X3_DESCRIC,;		//Descricao
		SX3->X3_DESCSPA,;		//Descricao SPA
		SX3->X3_DESCENG,;		//Descricao ENG
		SX3->X3_PICTURE,;		//Picture
		SX3->X3_VALID,;		//VALID
		X3_USADO_EMUSO,;		//USADO
		SX3->X3_RELACAO,;		//RELACAO
		SX3->X3_F3,;			//F3
		SX3->X3_NIVEL,;		//NIVEL
		SX3->X3_RESERV,;		//RESERV
		SX3->X3_CHECK,;		//CHECK
		SX3->X3_TRIGGER,;		//TRIGGER
		SX3->X3_PROPRI,;		//PROPRI
		SX3->X3_BROWSE,;		//BROWSE
		SX3->X3_VISUAL,;		//VISUAL
		"R",;						//CONTEXT
		SX3->X3_OBRIGAT,;		//OBRIGAT
		SX3->X3_VLDUSER,;		//VLDUSER
		SX3->X3_CBOX,;		  	//CBOX
		SX3->X3_CBOXSPA,;		//CBOX SPA
		SX3->X3_CBOXENG,;		//CBOX ENG
		SX3->X3_PICTVAR,;		//PICTVAR
		SX3->X3_WHEN,;			//WHEN
		SX3->X3_INIBRW,;		//INIBRW
		SX3->X3_GRPSXG,;		//SXG
		SX3->X3_FOLDER,;		//FOLDER
		SX3->X3_PYME,;			//PYME
		SX3->X3_IDXSRV,;		//IDXSRV
		SX3->X3_ORTOGRA,;		//ORTOGRA
		SX3->X3_IDXFLD})		//IDXFLD

	RecLock("SX3",.F.)
	SX3->(dbDelete())
	MsUnLock()
EndIf

If SX3->(DbSeek("ADC_LOJCLI"))
	Aadd(aSX3,{SX3->X3_ARQUIVO,;				//Arquivo
		SX3->X3_ORDEM,;		//Ordem
		SX3->X3_CAMPO,;		//Campo
		SX3->X3_TIPO,;			//Tipo
		SX3->X3_TAMANHO,;		//Tamanho
		SX3->X3_DECIMAL,;		//Decimal
		SX3->X3_TITULO,;		//Titulo
		SX3->X3_TITSPA,;		//Titulo SPA
		SX3->X3_TITENG,;		//Titulo ENG
		SX3->X3_DESCRIC,;		//Descricao
		SX3->X3_DESCSPA,;		//Descricao SPA
		SX3->X3_DESCENG,;		//Descricao ENG
		SX3->X3_PICTURE,;		//Picture
		SX3->X3_VALID,;		//VALID
		X3_USADO_EMUSO,;		//USADO
		SX3->X3_RELACAO,;		//RELACAO
		SX3->X3_F3,;			//F3
		SX3->X3_NIVEL,;		//NIVEL
		SX3->X3_RESERV,;		//RESERV
		SX3->X3_CHECK,;		//CHECK
		SX3->X3_TRIGGER,;		//TRIGGER
		SX3->X3_PROPRI,;		//PROPRI
		SX3->X3_BROWSE,;		//BROWSE
		SX3->X3_VISUAL,;		//VISUAL
		"R",;						//CONTEXT
		SX3->X3_OBRIGAT,;		//OBRIGAT
		SX3->X3_VLDUSER,;		//VLDUSER
		SX3->X3_CBOX,;		  	//CBOX
		SX3->X3_CBOXSPA,;		//CBOX SPA
		SX3->X3_CBOXENG,;		//CBOX ENG
		SX3->X3_PICTVAR,;		//PICTVAR
		SX3->X3_WHEN,;			//WHEN
		SX3->X3_INIBRW,;		//INIBRW
		SX3->X3_GRPSXG,;		//SXG
		SX3->X3_FOLDER,;		//FOLDER
		SX3->X3_PYME,;			//PYME
		SX3->X3_IDXSRV,;		//IDXSRV
		SX3->X3_ORTOGRA,;		//ORTOGRA
		SX3->X3_IDXFLD})		//IDXFLD

	RecLock("SX3",.F.)
	SX3->(dbDelete())
	MsUnLock()
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA SCJ - Orcamentos 					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SCK"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))


If !SX3->(DbSeek("CJ_PROPOST"))
    
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CJ_PROPOST        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SCJ",;				//Arquivo
		cOrdem,;						//Ordem
		"CJ_PROPOST",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Proposta No.",;			//Titulo
		"Proposta No.",; 			//Titulo SPA
		"Proposta No.",;			//Titulo ENG
		"Proposta Comercial",;		//Descricao
		"Proposta Comercial",;		//Descricao SPA
		"Proposta Comercial",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOALTERA,;		//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Numero da proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_PROPOST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("CJ_NROPOR"))
    
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CJ_NROPOR         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SCJ",;				//Arquivo
		cOrdem,;						//Ordem
		"CJ_NROPOR",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Oportunidade",;			//Titulo
		"Oportunidade",; 			//Titulo SPA
		"Oportunidade",;			//Titulo ENG
		"Oportunidade de Venda",;	//Descricao
		"Oportunidade de Venda",;	//Descricao SPA
		"Oportunidade de Venda",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOALTERA,;		//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Numero da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("CJ_REVISA"))
    
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CJ_REVISA         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SCJ",;				//Arquivo
		cOrdem,;						//Ordem
		"CJ_REVISA",;				//Campo
		"C",;						//Tipo
		2,;			   				//Tamanho
		0,;							//Decimal
		"Revisao Op.",;				//Titulo
		"Revisao Op.",; 			//Titulo SPA
		"Revisao Op.",;				//Titulo ENG
		"Revisao da Oportunidade",;	//Descricao
		"Revisao da Oportunidade",;	//Descricao SPA
		"Revisao da Oportunidade",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOALTERA,;		//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Revisao da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_REVISA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA SA3 -  Vendedores					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("SA4"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("A3_CARGO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_CARGO          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;				//Arquivo
		cOrdem,;					//Ordem
		"A3_CARGO",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cargo",;					//Titulo
		"Cargo",;	 				//Titulo SPA
		"Cargo",;					//Titulo ENG
		"Cargo do vendedor",;		//Descricao
		"Cargo do vendedor",;		//Descricao SPA
		"Cargo do vendedor",;		//Descricao ENG
		"@!",;						//Picture
		"Vazio().OR.ExistCpo('SUM')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SUM",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Cargo do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_CARGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf              

If !SX3->(DbSeek("A3_REGSLA"))
    

	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_DTPFIM        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;				//Arquivo
		cOrdem,;						//Ordem
		"A3_REGSLA",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Registro SLA",;			//Titulo
		"Registro SLA",; 			//Titulo SPA
		"Registro SLA",;			//Titulo ENG
		"Registro ID do SLA",;		//Descricao
		"Registro ID do SLA",;		//Descricao SPA
		"Registro ID do SLA",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Registro (ID) que é referente ao controle de SLA"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_REGSLA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA ADJ -  Prod./Categ. da oportunidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !SX3->(DbSeek("ADJ_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CC3_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"01",;						//Ordem
		"ADJ_FILIAL",;				//Campo
		"C",;						//Tipo
		FWGETTAMFILIAL ,;			//Tamanho
		0,;							//Decimal
		"Filial      ",;			//Titulo
		"Sucursal    ",;			//Titulo SPA
		"Branch      ",;			//Titulo ENG
		"Filial do Sistema",;		//Descricao
		"Sucursal",;				//Descricao SPA
		"Branch of the System",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"€€",;						//RESERV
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
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADJ_NROPOR"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_NROPOR     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"02",;						//Ordem
		"ADJ_NROPOR",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Oportunidade",;			//Titulo
		"Oportunidade",;			//Titulo SPA
		"Oportunidade",;			//Titulo ENG
		"Código oportunidade",;		//Descricao
		"Código oportunidade",;		//Descricao SPA
		"Código oportunidade",;		//Descricao ENG
		"@!",;						//Picture
		"ExistChav('AD1')",; 		//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"€€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Código da oportunidade "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADJ_REVISA"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_REVISA     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"03",;						//Ordem
		"ADJ_REVISA",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Revisao",;					//Titulo
		"Revisao",;					//Titulo SPA
		"Revisao",;					//Titulo ENG
		"Revisao da oportunidade",;	//Descricao
		"Revisao da oportunidade",;	//Descricao SPA
		"Revisao da oportunidade",;	//Descricao ENG
		"@!",;						//Picture
		"",;   						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"01",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"‚À",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Revião da oportunidade "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_REVISA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADJ_HISTOR"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_HISTOR        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"04",;						//Ordem
		"ADJ_HISTOR",;				//Campo
		"C",;						//Tipo
		1,;		 					//Tamanho
		0,;							//Decimal
		"Historico",;  				//Titulo
		"Historico",;	  			//Titulo SPA
		"Historico",;	  			//Titulo ENG
		"Indica registro historico",;//Descricao
		"Indica registro historico",;//Descricao SPA
		"Indica registro historico",;//Descricao ENG
		"@!",;						//Picture
		"Pertence('12')",;			//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"‚À",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"1=Sim;2=Nao",;				//CBOX
		"1=Si;2=No",;				//CBOX SPA
		"1=Yes;2=No",;				//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Indica registro historico"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_HISTOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf
                 
If !SX3->(DbSeek("ADJ_CATEG"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_CATEG         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"05",;						//Ordem
		"ADJ_CATEG",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Categoria",;				//Titulo
		"Categoria",; 				//Titulo SPA
		"Categoria",;				//Titulo ENG
		"Categoria",;				//Descricao
		"Categoria",;				//Descricao SPA
		"Categoria",;				//Descricao ENG
		"@!",;						//Picture
		"ExistCpo('ACU')",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"ACU",;						//F3
		0,;							//NIVEL
		"ƒ€",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Categoria"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_CATEG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

If !SX3->(DbSeek("ADJ_DCATEG"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_DCATEG        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"06",;						//Ordem
		"ADJ_DCATEG",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Descricao",;				//Titulo
		"Descricao",;	 			//Titulo SPA
		"Descricao",;				//Titulo ENG
		"Descricao da Categoria",;	//Descricao
		"Descricao da Categoria",;	//Descricao SPA
		"Descricao da Categoria",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"–€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Descricao do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_DCATEG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADJ_PROD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_PROD          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"07",;						//Ordem
		"ADJ_PROD",;				//Campo
		"C",;						//Tipo
		15,;						//Tamanho
		0,;							//Decimal
		"Produto",;					//Titulo
		"Produto",;	 				//Titulo SPA
		"Produto",;					//Titulo ENG
		"Codigo do Produto",;		//Descricao
		"Codigo do Produto",;		//Descricao SPA
		"Codigo do Produto",;		//Descricao ENG
		"@!",;						//Picture
		"Ft300Prod()",;				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SB1",;						//F3
		0,;							//NIVEL
		"ƒ€",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Código do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADJ_DPROD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_DPROD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"08",;						//Ordem
		"ADJ_DPROD",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Descricao",;				//Titulo
		"Descricao",;	 			//Titulo SPA
		"Descricao",;				//Titulo ENG
		"Descricao do Produto",;	//Descricao
		"Descricao do Produto",;	//Descricao SPA
		"Descricao do Produto",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"–€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Descricao do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_DPROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADJ_QUANT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_QUANT         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"09",;						//Ordem
		"ADJ_QUANT",;				//Campo
		"N",;						//Tipo
		09,;						//Tamanho
		2,;							//Decimal
		"Quantidade",;				//Titulo
		"Quantidade",;	 			//Titulo SPA
		"Quantidade",;				//Titulo ENG
		"Quantidade",;				//Descricao
		"Quantidade",;				//Descricao SPA
		"Quantidade",;				//Descricao ENG
		"@E 999999.99",;			//Picture
		"Ft300Total()",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"Positivo()",;				//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Quantidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_QUANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADJ_PRUNIT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_PRUNIT        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"10",;						//Ordem
		"ADJ_PRUNIT",;				//Campo
		"N",;						//Tipo
		11,;						//Tamanho
		2,;							//Decimal
		"Preco Unitario",;			//Titulo
		"Preco Unitario",;			//Titulo SPA
		"Preco Unitario",;			//Titulo ENG
		"Preco Unitario",;			//Descricao
		"Preco Unitario",;			//Descricao SPA
		"Preco Unitario",;			//Descricao ENG
		"@E 999999.99",;			//Picture
		"Ft300Total()",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"Positivo()",;				//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Preco Unitario"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PRUNIT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADJ_VALOR"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_VALOR         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"11",;						//Ordem
		"ADJ_VALOR",;				//Campo
		"N",;						//Tipo
		12,;						//Tamanho
		2,;							//Decimal
		"Valor Total",;				//Titulo
		"Valor Total",;				//Titulo SPA
		"Valor Total",;				//Titulo ENG
		"Valor Total",;				//Descricao
		"Valor Total",;				//Descricao SPA
		"Valor Total",;				//Descricao ENG
		"@E 999,999,999.99",;		//Picture
		"Ft300Total()",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"Positivo()",;				//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Valor Total"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_VALOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADJ_PROPOS"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_PROPOS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"12",;						//Ordem
		"ADJ_PROPOS",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"No.Proposta",;				//Titulo
		"No.Proposta",;				//Titulo SPA
		"No.Proposta",;				//Titulo ENG
		"Numero da Proposta",;		//Descricao
		"Numero da Proposta",;		//Descricao SPA
		"Numero da Proposta",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOALTERA,;		//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Numero da Proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PROPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADJ_NUMORC"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_NUMORC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"13",;						//Ordem
		"ADJ_NUMORC",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"No.Orcamento",;			//Titulo
		"No.Orcamento",;			//Titulo SPA
		"No.Orcamento",;			//Titulo ENG
		"Numero do Orcamento",;		//Descricao
		"Numero do Orcamento",;		//Descricao SPA
		"Numero do Orcamento",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOALTERA,;   		//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;				//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Numero do Orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_NUMORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADJ_ITEM"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADJ_ITEM          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADJ",;				//Arquivo
		"14",;						//Ordem
		"ADJ_ITEM",;				//Campo
		"C",;						//Tipo
		3,;						//Tamanho
		0,;							//Decimal
		"Item",;				//Titulo
		"Num. Item",;				//Titulo SPA
		"Item Number",;				//Titulo ENG
		"Numero do Item",;				//Descricao
		"Numero del Item",;				//Descricao SPA
		"Item Number",;				//Descricao ENG
		"@!",;		//Picture
		"",;			//VALID
		X3_USADO_NAOALTERA,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;				//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Item"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Help utilizado na validacao da exclusao da Oportunidade de Venda.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPHelpPor := 	{"Nao e possivel excluir a Oportunidade de",;
				 "Venda pois existe Proposta Comercial ou.",;
				 "Orcamento."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PFTDOVPROP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
           



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA AD1 - Oportunidades de Venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !SX3->(DbSeek("AD1_TABELA"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_TABELA        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		"38",;						//Ordem
		"AD1_TABELA",;				//Campo
		"C",;						//Tipo
		3,;			   				//Tamanho
		0,;							//Decimal
		"Tabela",;					//Titulo
		"Tabela",; 					//Titulo SPA
		"Tabela",;					//Titulo ENG
		"Codigo da Tabela de Preco",;//Descricao
		"Codigo da Tabela de Preco",;//Descricao SPA
		"Codigo da Tabela de Preco",;//Descricao ENG
		"",;						//Picture
		"Vazio() .Or. ExistCpo('DA0')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"DA0",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Tabela de preco."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

If !SX3->(DbSeek("AD1_PROPOS"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_PROPOS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		"41",;						//Ordem
		"AD1_PROPOS",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Proposta",;				//Titulo
		"Proposta",; 				//Titulo SPA
		"Proposta",;				//Titulo ENG
		"Proposta",;				//Descricao
		"Proposta",;				//Descricao SPA
		"Proposta",;				//Descricao ENG
		"",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Numero da propsota"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_PROPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

If !SX3->(DbSeek("AD1_DTPFIM"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_DTPFIM        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		"39",;						//Ordem
		"AD1_DTPFIM",;				//Campo
		"D",;						//Tipo
		8,;			   				//Tamanho
		0,;							//Decimal
		"Dt Prev. Fim",;			//Titulo
		"Dt Prev. Fim",; 			//Titulo SPA
		"Dt Prev. Fim",;			//Titulo ENG
		"Dt Prev. Fim - Forecast",;	//Descricao
		"Dt Prev. Fim - Forecast",;	//Descricao SPA
		"Dt Prev. Fim - Forecast",;	//Descricao ENG
		"99/99/99",;				//Picture
		"M->AD1_DTPFIM >= DDATABASE",;	//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Previsão de Termino da oportunidade","Será considerada no Forecast"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_DTPFIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("AD1_REGSLA"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_DTPFIM        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		"40",;						//Ordem
		"AD1_REGSLA",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Registro SLA",;			//Titulo
		"Registro SLA",; 			//Titulo SPA
		"Registro SLA",;			//Titulo ENG
		"Registro ID do SLA",;		//Descricao
		"Registro ID do SLA",;		//Descricao SPA
		"Registro ID do SLA",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"’A",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Registro (ID) que é referente ao controle de SLA"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_REGSLA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("AD1_FEELIN"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_QTFUNC     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;					//Arquivo
		"48",;						//Ordem
		"AD1_FEELIN",;	 				//Campo
		"C",;							//Tipo
		1,;							   	//Tamanho
		0,;								//Decimal
		"Feeling     ",;				//Titulo
		"Feeling     ",;				//Titulo SPA
		"Feeling     ",;				//Titulo ENG
		"Feeling do Executivo. ",;		//Descricao
		"Feeling do Executivo. ",;		//Descricao SPA
		"Feeling do Executivo. ",;		//Descricao ENG
		"@!",;							//Picture
		"Pertence('123')",;			//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"þA",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"1=30%;2=60%;3=90%",;			//CBOX
		"1=30%;2=60%;3=90%",;			//CBOX SPA
		"1=30%;2=60%;3=90%",;			//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACH_QTFUNC
	aPHelpPor := {" Feeling do Executivo  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_FEELIN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA AD2 -  Time de Vendas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("AD3"))
SX3->(DbSkip(-1))

cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))

If SX3->(DbSeek("AD2_VEND"))
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= 'ExistCpo("SA3").AND.ExistChav("AD2",M->AD1_NROPOR+M->AD2_VEND) .AND. FT300ALTTV()'
	MsUnLock()
EndIf

If !SX3->(DbSeek("AD2_PERC"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD2_PERC          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD2",;				//Arquivo
		cOrdem,;					//Ordem
		"AD2_PERC",;				//Campo
		"N",;						//Tipo
		03,;						//Tamanho
		0,;							//Decimal
		"% Particip.",;				//Titulo
		"% Particip.",;	 			//Titulo SPA
		"% Particip.",;				//Titulo ENG
		"% Participacao",;			//Descricao
		"% Participacao",;			//Descricao SPA
		"% Participacao",;			//Descricao ENG
		"999",;				    	//Picture
		"( M->AD2_PERC >= 0 .AND. M->AD2_PERC <= 100 ) .AND. FT300ALTTV()",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"–€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		

	aPHelpPor := 	{"Percentual de Participacao no Time      ",;
					 "de Vendas.                              "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_PERC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
Else
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "( M->AD2_PERC >= 0 .AND. M->AD2_PERC <= 100 ) .AND. FT300ALTTV()"
	MsUnLock()
EndIf


If !SX3->(DbSeek("AD2_CODCAR"))
   cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD2_CODCAR        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD2",;				//Arquivo
		cOrdem,;					//Ordem
		"AD2_CODCAR",;				//Campo
		"C",;						//Tipo
		6,;			   				//Tamanho
		0,;							//Decimal
		"Codigo Cargo",;			//Titulo
		"Codigo Cargo",; 			//Titulo SPA
		"Codigo Cargo",;			//Titulo ENG
		"Codigo do Cargo",;			//Descricao
		"Codigo do Cargo",;			//Descricao SPA
		"Codigo do Cargo",;			//Descricao ENG
		"@!",;						//Picture
		"ExistCpo('SUM')",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SUM",;						//F3
		0,;							//NIVEL
		"ƒ€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Codigo do Cargo do vendedor."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_CODCAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela AD5 - Apontamentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("AD6"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM

SX3->(DbSetOrder(2)) 

If !SX3->(DbSeek("AD5_PROSPE"))
	
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD5_PROSPE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD5",;				//Arquivo
		cOrdem,;					//Ordem
		"AD5_PROSPE",;				//Campo
		"C",;						//Tipo
		06,;						//Tamanho
		0,;							//Decimal
		"Prospect",;				//Titulo
		"Prospect",;	 			//Titulo SPA
		"Prospect",;				//Titulo ENG
		"Prospect",;				//Descricao
		"Prospect",;				//Descricao SPA
		"Prospect",;				//Descricao ENG
		"@!",;				    	//Picture
		"Ft310Prosp(M->AD5_PROSPE)",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SUS",;						//F3
		0,;							//NIVEL
		"–€",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		

	aPHelpPor := {"Codigo do prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD5_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
EndIf

If !SX3->(DbSeek("AD5_LOJPRO"))
	
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD5_LOJPRO        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD5",;				//Arquivo
		cOrdem,;					//Ordem
		"AD5_LOJPRO",;				//Campo
		"C",;						//Tipo
		02,;						//Tamanho
		0,;							//Decimal
		"Loja Prosp.",;				//Titulo
		"Tiend.Prosp.",;	 		//Titulo SPA
		"Prosp. Unit",;				//Titulo ENG
		"Loja do Prospect",;		//Descricao
		"Tienda del Prospec",;		//Descricao SPA
		"Prospect Unit",;			//Descricao ENG
		"@!",;				    	//Picture
		"Ft310Prosp(M->AD5_PROSPE,M->AD5_LOJPRO)",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"–€",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		

	aPHelpPor := {"Loja do prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD5_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
EndIf
         
If SX3->(DbSeek("AD5_NROPOR"))
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "Ft310Oport()"
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA  SCJ - Oçamentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("SCK"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))


If !SX3->(DbSeek("CJ_PROSPE"))

    cOrdem	:= Soma1(cOrdem)
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CJ_PROSPEC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SCJ",;					//Arquivo
		cOrdem,;				   		//Ordem
		"CJ_PROSPE",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		"Prospect",;   					//Titulo
		"Prospect",;					//Titulo SPA
		"Prospect",;		 			//Titulo ENG
		"Prospect",;	   				//Descricao
		"Prospect",;	   				//Descricao SPA
		"Prospect",;	 				//Descricao ENG
		"@!",;				   			//Picture
		"MT415Pros()",;					//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;						//RELACAO
		"SUS",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Codigo do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CJ_LOJPRO ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ

If !SX3->(DbSeek("CJ_LOJPRO"))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{"SCJ",;					//Arquivo
		cOrdem,;		 					//Ordem
		"CJ_LOJPRO",;					//Campo
		"C",;							//Tipo
		2,;								//Tamanho
		0,;								//Decimal
		"Loja Prosp.",; 				//Titulo
		"Loja Prosp.",;					//Titulo SPA
		"Loja Prosp.",;		 			//Titulo ENG
		"Loja Prosp.",;	   				//Descricao
		"Loja Prosp.",;	   				//Descricao SPA
		"Loja Prosp.",;	 				//Descricao ENG
		"@!",;				   			//Picture
		"MT415Pros()",;  					//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf         


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA SCK  - Itens de OrÇamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("SCL"))
SX3->(DbSkip(-1))

cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))


If !SX3->(DbSeek("CK_PROSPE"))
    
    cOrdem	:= Soma1(cOrdem)                          

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CK_PROSPEC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;				   		//Ordem
		"CK_PROSPE",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		"Prospect",;   					//Titulo
		"Prospect",;					//Titulo SPA
		"Prospect",;		 			//Titulo ENG
		"Prospect",;	   				//Descricao
		"Prospect",;	   				//Descricao SPA
		"Prospect",;	 				//Descricao ENG
		"@!",;				   			//Picture
		"",;							//VALID
		X3_USADO_NAOUSADO,;				//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Codigo do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CK_LOJPRO ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("CK_LOJPRO"))
	cOrdem	:= Soma1(cOrdem)

	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;	 					//Ordem
		"CK_LOJPRO",;					//Campo
		"C",;							//Tipo
		2,;								//Tamanho
		0,;								//Decimal
		"Loja Prosp.",; 				//Titulo
		"Loja Prosp.",;					//Titulo SPA
		"Loja Prosp.",;		 			//Titulo ENG
		"Loja Prosp.",;	   				//Descricao
		"Loja Prosp.",;	   				//Descricao SPA
		"Loja Prosp.",;	 				//Descricao ENG
		"@!",;				   			//Picture
		"",;  							//VALID
		X3_USADO_NAOUSADO,;				//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CK_NORCPMS³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("CK_NORCPMS"))
	cOrdem	:= Soma1(cOrdem)

	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;	 					//Ordem
		"CK_NORCPMS",;					//Campo
		"C",;							//Tipo
		10,;								//Tamanho
		0,;								//Decimal
		"No. Orc. PMS",; 				//Titulo
		"No. Orc. PMS",;					//Titulo SPA
		"No. Orc. PMS",;		 			//Titulo ENG
		"Numero Orcamento do PMS",;	   				//Descricao
		"Numero Orcamento do PMS",;	   				//Descricao SPA
		"Numero Orcamento do PMS",;	 				//Descricao ENG
		"",;				   			//Picture
		"",;  							//VALID
		X3_USADO_NAOALTERA,;				//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CK_PROPOST³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("CK_PROPOST"))
	cOrdem	:= Soma1(cOrdem)

	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;	 					//Ordem
		"CK_PROPOST",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		"No.Proposta",; 				//Titulo
		"No.Proposta",;					//Titulo SPA
		"No.Proposta",;		 			//Titulo ENG
		"Proposta Comercial",;	 		//Descricao
		"Proposta Comercial",;	 		//Descricao SPA
		"Proposta Comercial",;	 		//Descricao ENG
		"",;				   			//Picture
		"",;  							//VALID
		X3_USADO_NAOALTERA,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Proposta comercial"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_PROPOST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CK_ITEMPRO³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("CK_ITEMPRO"))
	cOrdem	:= Soma1(cOrdem)

	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;	 					//Ordem
		"CK_ITEMPRO",;					//Campo
		"C",;							//Tipo
		2,;								//Tamanho
		0,;								//Decimal
		"Item Propost",; 				//Titulo
		"Item Propost",;					//Titulo SPA
		"Item Propost",;		 			//Titulo ENG
		"Item da Proposta",;	   				//Descricao
		"Item da Proposta",;	   				//Descricao SPA
		"Item da Proposta",;	 				//Descricao ENG
		"",;				   			//Picture
		"",;  							//VALID
		X3_USADO_NAOALTERA,;				//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Item da Proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_ITEMPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf
     
//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³CK_DT1VEN ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("CK_DT1VEN"))
	cOrdem	:= Soma1(cOrdem)

	Aadd(aSX3,{"SCK",;					//Arquivo
		cOrdem,;	 					//Ordem
		"CK_DT1VEN",;					//Campo
		"D",;							//Tipo
		8,;								//Tamanho
		0,;								//Decimal
		"1o.Vencto.  ",; 				//Titulo
		"1o.Vencto.  ",;				//Titulo SPA
		"1o.Vencto.  ",;		 		//Titulo ENG
		"Primeiro Vencimento",;	 		//Descricao
		"Primeiro Vencimento",;	 		//Descricao SPA
		"Primeiro Vencimento",;	 		//Descricao ENG
		"",;				   			//Picture
		"",;  							//VALID
		X3_USADO_EMUSO,;				//USADO
		"DDATABASE",;				//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Primeiro Vencimento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_DT1VEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA DA2 - De / Para de Tes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("SU6"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))
 

If !SX3->(DbSeek("U5_PAIS"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_PAIS       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SU5",;								//Arquivo
		cOrdem,;									//Ordem
		"U5_PAIS",;	 							//Campo
		"C",;										//Tipo
		3,;							   				//Tamanho
		0,;											//Decimal
		"País",;									//Titulo
		"País",;									//Titulo SPA
		"País",;									//Titulo ENG
		"País do Contato",;							//Descricao
		"País do Contato",;							//Descricao SPA
		"País do Contato",;							//Descricao ENG
		"@!",;										//Picture
		"Vazio() .OR. ExistCpo('SYA',M->U5_PAIS)",;//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"SYA",;										//F3
		0,;											//NIVEL
		"þA",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"S",;										//PROPRI
		"N",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;										//CBOX
		"",;										//CBOX SPA
		"",;										//CBOX ENG
		"",;										//PICTVAR
		"",;										//WHEN
		"",;										//INIBRW
		"",;										//SXG
		"1",;										//FOLDER
		"S",;										//PYME
		"N",;										//IDXSRV
		"N",;										//ORTOGRA
		"N"})										//IDXFLD
		
	//Help do Campo ACH_PAIS
	aPHelpPor := {"País do Contato"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PU5_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf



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
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	STR0013,STR0014+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "### ". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0015,{STR0015},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0016+aArqUpd[nx]) //" Fim da atualização de estruturas "
Next nX
 
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX2       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela no dicionario de dados.                       º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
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

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME","X2_UNICO"}

Aadd(aSX2,{"ADJ",;										//X2_CHAVE
	"",;												//X2_PATH
	"ADJ"+cEmpAnt+"0",;									//X2_ARQUIVO
	"Prod./Categ. da oportunidade",;					//X2_NOME
	"Prod./Categ. da oportunidade",;					//X2_NOMESPA
	"Prod./Categ. da oportunidade",;					//X2_NOMEENG
	"E",;												//X2_MODO
	"S",;												//X2_PYME
	"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM+ADJ_PROD"})		//X2_UNICO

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
		EndIf
	EndIf
Next i

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSIX       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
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
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",; 	//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("ADJ1"))
	AAdd(aSXI,{	"ADJ",; 												//INDICE
				"1",;													//ORDEM 
				"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROD",;			//CHAVE
				"Oportunidade+Revisao+Produto",;						//DESCRICAO
				"Oportunidade+Revisao+Produto",;						//DESCSPA
				"Oportunidade+Revisao+Produto",;						//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADJ2"))
	AAdd(aSXI,{	"ADJ",; 												//INDICE
				"2",;													//ORDEM 
				"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_CATEG+ADJ_PROD",;	//CHAVE
				"Oportunidade+Revisao+Categoria+Produto",;				//DESCRICAO
				"Oportunidade+Revisao+Categoria+Produto",;				//DESCSPA
				"Oportunidade+Revisao+Categoria+Produto",;				//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf  

If !SIX->(DbSeek("ADJ3"))
	AAdd(aSXI,{	"ADJ",; 												//INDICE
				"3",;													//ORDEM 
				"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_CATEG",;			//CHAVE
				"Oportunidade+Revisao+Categoria",;						//DESCRICAO
				"Oportunidade+Revisao+Categoria",;	   					//DESCSPA
				"Oportunidade+Revisao+Categoria",;	   					//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADJ4"))
	AAdd(aSXI,{	"ADJ",; 											 		 		//INDICE
				"4",;												 				//ORDEM 
				"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM",;	//CHAVE
				"Oportunidade+Revisao+Proposta+Orcamento+Item",;		   			//DESCRICAO
				"Oportunidade+Revisao+Proposta+Orcamento+Item",;			 		//DESCSPA
				"Oportunidade+Revisao+Proposta+Orcamento+Item",;		  			//DESCENG
				"S",;  												  				//PROPRI
				"",;												 				//F3
				"",;												  				//NICKNAME
				"S"})												  				//SHOWPESQ
EndIf

If !SIX->(DbSeek("ACV5"))
	AAdd(aSXI,{	"ACV",; 												//INDICE
				"5",;													//ORDEM 
				"ACV_FILIAL+ACV_CODPRO+ACV_CATEGO",;					//CHAVE
				"Produto+Categoria",;									//DESCRICAO
				"Produto+Categoria",;									//DESCSPA
				"Produto+Categoria",;									//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SCJ4"))
	AAdd(aSXI,{	"SCJ",; 												//INDICE
				"4",;													//ORDEM 
				"CJ_FILIAL+CJ_PROPOST",;								//CHAVE
				"Proposta No.",;										//DESCRICAO
				"Proposta No.",;										//DESCSPA
				"Proposta No.",;										//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SCJ5"))
	AAdd(aSXI,{	"SCJ",; 												//INDICE
				"5",;													//ORDEM 
				"CJ_FILIAL+CJ_NROPOR+CJ_REVISA",;	 					//CHAVE
				"Oportunidade+Revisao Op.",;							//DESCRICAO
				"Oportunidade+Revisao Op.",;							//DESCSPA
				"Oportunidade+Revisao Op.",;							//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SCK5"))
	AAdd(aSXI,{	"SCK",; 												//INDICE
				"5",;													//ORDEM 
				"CK_FILIAL+CK_PROPOST+CK_ITEMPRO",;						//CHAVE
				"Proposta No.",;										//DESCRICAO
				"Proposta No.",;										//DESCSPA
				"Proposta No.",;										//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncMeter  ºAutor  ³Vendas Clientes     º Data ³  11/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para atualizar a barra de progresso da atualizacao daº±±
±±º          ³base                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncMeter(oMeter,oText,cText)

Static _nMeterAtu	:= 1

oText:SetText( Str(_nMeterAtu) +"-"+ cText )
bBlock:={|| oMeter:Set(++_nMeterAtu), SysRefresh() }
EVAL(bBlock)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX7       ºAutor  ³Vendas Clientes  º Data ³  05/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o gatilho  no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX7()
Local aSX7 		:= {}														   		//Registros a serem inseridos
Local aEstrut 	:= { "X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	,;	//Estrutura do SXA
					 "X7_TIPO"	, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
					 "X7_CHAVE"	, "X7_CONDIC"	, "X7_PROPRI"	}
Local nCount																		//Contador utilizado no Loop
Local nItens																		//Total de itens do SXA
Local nCols																			//Colunas do SXA

DbSelectArea("SX7")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui os registros dos gatilhos do AD5, substituidos pela³
//³validacao                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX7->(DbSeek("AD5_NROPOR001"))
	RecLock("SX7",.F.)
	DbDelete()
	MsUnLock()
EndIf

If SX7->(DbSeek("AD5_NROPOR002"))
	RecLock("SX7",.F.)
	DbDelete()
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui gatilho no SX7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSX7,{	"ADJ_PROD" 				   		,;	//X7_CAMPO
			"001"	   				   		,;	//X7_SEQUENC
			"SB1->B1_DESC"			  		,;	//X7_REGRA
			"ADJ_DPROD"				 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"S"		   				 		,;	//X7_SEEK
			"SB1"					   		,;	//X7_ALIAS
			1								,;	//X7_ORDEM								
			"xFilial('SB1')+M->ADJ_PROD"	,;	//X7_CHAVE
			""								,;	//X7_CONDIC
			"S"				   		   		})	//X7_PROPRI 

AAdd(aSX7,{	"ADJ_PROD" 				   		,;	//X7_CAMPO
			"002"	   				   		,;	//X7_SEQUENC
			"A600TabPreco(M->AD1_TABELA,M->ADJ_PROD,M->AD1_MOEDA)",;	//X7_REGRA
			"ADJ_PRUNIT"			 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"N"		   				 		,;	//X7_SEEK
			""						   		,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			"FindFunction('A600TabPreco')"	,;	//X7_CONDIC
			"S"				   		   		})	//X7_PROPRI

AAdd(aSX7,{	"ADJ_PROD" 				   		,;	//X7_CAMPO
			"003"	   				   		,;	//X7_SEQUENC
			"(M->ADJ_QUANT * M->ADJ_PRUNIT)",;	//X7_REGRA
			"ADJ_VALOR"				 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"N"		   				 		,;	//X7_SEEK
			""						   		,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			""								,;	//X7_CONDIC
			"S"				   		   		})	//X7_PROPRI 
			
AAdd(aSX7,{	"ADJ_CATEG" 			   		,;	//X7_CAMPO
			"001"	   				  		,;	//X7_SEQUENC
			"ACU->ACU_DESC"			  		,;	//X7_REGRA
			"ADJ_DCATEG"			 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"S"		   				  		,;	//X7_SEEK
			"ACU"					  		,;	//X7_ALIAS
			1								,;	//X7_ORDEM								
			"xFilial('ACU')+M->ADJ_CATEG"	,;	//X7_CHAVE
			""						  		,;	//X7_CONDIC
			"S"				   		  		})	//X7_PROPRI   
			
AAdd(aSX7,{	"AD5_CODCLI" 			   		,;	//X7_CAMPO
			"004"	   				  		,;	//X7_SEQUENC
			"''"	   				  		,;	//X7_REGRA
			"AD5_PROSPE"			 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			""		   				  		,;	//X7_SEEK
			""						  		,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			"!Empty(M->AD5_CODCLI)"	  		,;	//X7_CONDIC
			"S"				   		  		})	//X7_PROPRI 
			
AAdd(aSX7,{	"AD5_CODCLI" 			   		,;	//X7_CAMPO
			"005"	   				  		,;	//X7_SEQUENC
			"''"	   				  		,;	//X7_REGRA
			"AD5_LOJPRO"			 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			""		   				  		,;	//X7_SEEK
			""						  		,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			"!Empty(M->AD5_CODCLI)"	  		,;	//X7_CONDIC
			"S"				   		  		})	//X7_PROPRI 
                   
dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSX7)
For nCount := 1 To nItens  
	If !DbSeek(aSX7[nCount][1] + Space(10-Len(aSX7[nCount][1]))+aSX7[nCount][2])
		RecLock("SX7",.T.)
		For nCols:=1 To Len(aSX7[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSX7[nCount,nCols])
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncMeter  ºAutor  ³Vendas Clientes     º Data ³  23/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria parametros na tabela SX6.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Forecast                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_FATFORE","C",;
				"Dias previstos para termino das negociacoes.      ",;
				"Dias previstos para termino das negociacoes.      ",;
				"Dias previstos para termino das negociacoes.      ",;
                "(FORECAST da Oportunidade de Vendas)              ",;
                "(FORECAST da Oportunidade de Vendas)              ",;
                "(FORECAST da Oportunidade de Vendas)              ",;
                "                                                  ",;
                "                                                  ",;
                "                                                  ",;
                "30|60|90",;
                "30|60|90",;
                "30|60|90",;
                "S","S"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Forecast: Orcam. ou Prop. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_FATPROP","C",;
				"Define se cria Orcamento ou Proposta Comercial    ",;
				"Define se cria Orcamento ou Proposta Comercial    ",;
				"Define se cria Orcamento ou Proposta Comercial    ",;
                "ao clicar no botao FORECAST na tela de            ",;
                "ao clicar no botao FORECAST na tela de            ",;
                "ao clicar no botao FORECAST na tela de            ",;
                "Oportunidade (O=Orcamento,P=Proposta).            ",;
                "Oportunidade (O=Orcamento,P=Proposta).            ",;
                "Oportunidade (O=Orcamento,P=Proposta).            ",;
                "P",;
                "P",;
                "P",;
                "S","S"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra Time de Vendas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_FILTIME","L",;
				"Filtra Time de Vendas nas Oportunidades           ",;
				"Filtra Time de Vendas nas Oportunidades           ",;
				"Filtra Time de Vendas nas Oportunidades           ",;
                "												   ",;
                "												   ",;
                "												   ",;
                "												   ",;
                "												   ",;
                "												   ",;
                "F",;
                "F",;
                "F",;
                "S","S"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida Exclusividade Por CNPJ Completo ou Raiz do CNPJ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_TMKCGC","C",;
				"Válida inclusão de Suspects/Prospects/Clientes por",;
				"Válida inclusão de Suspects/Prospects/Clientes por",;
				"Válida inclusão de Suspects/Prospects/Clientes por",;
                "CNPJ Inteiro(1) ou Raiz do CNPJ (2)			   ",;
                "CNPJ Inteiro(1) ou Raiz do CNPJ (2)			   ",;
                "CNPJ Inteiro(1) ou Raiz do CNPJ (2)			   ",;
                "												   ",;
                "												   ",;
                "												   ",;
                "1",;
                "1",;
                "1",;
                "S","S"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...")
		EndIf
	EndIf
Next i

Return Nil
                    



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXB       ºAutor  ³Vendas Clientes  º Data ³  21/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria pesquisa no SXB                                        º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Call Center                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXB()

Local aSXB   	:= {}                                       
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"ACV   ","1","01","DB","Cat.x Grupo de Prod."	,"Cat.x Grupo de Prod." ,"Cat.x Grupo de Prod."	,"ACV"				})
Aadd(aSXB,{"ACV   ","2","01","01","Categoria + Grupo +"		,"Categoria + Grupo +"	,"Categoria + Grupo +"	,""		  			})
Aadd(aSXB,{"ACV   ","2","02","02","Grupo + Produto + Ca"	,"Grupo + Produto + Ca"	,"Grupo + Produto + Ca"	,""					})
Aadd(aSXB,{"ACV   ","4","01","01","Categoria"				,"Categoria"			,"Categoria"			,"ACV_CATEGO"		})
Aadd(aSXB,{"ACV   ","4","01","02","Grupo"					,"Grupo"	  			,"Grupo"	 			,"ACV_GRUPO" 		})
Aadd(aSXB,{"ACV   ","4","01","03","Produto"	 		  		,"Produto"	   			,"Produto"	  			,"ACV_CODPRO"		})
Aadd(aSXB,{"ACV   ","4","02","01","Grupo"					,"Grupo"				,"Grupo"				,"ACV_GRUPO"  		})
Aadd(aSXB,{"ACV   ","4","02","02","Produto"		 	  		,"Produto"	   			,"Produto"	  			,"ACV_CODPRO" 		})
Aadd(aSXB,{"ACV   ","4","02","03","Categoria"				,"Categoria"			,"Categoria"			,"ACV_CATEGO"  		})
Aadd(aSXB,{"ACV   ","5","01",""  ,""	   					,""		 				,""		   				,"ACV->ACV_CODPRO"	})
Aadd(aSXB,{"ACV   ","6","01",""  ,""	   					,""		 				,""		   				,"ACV->ACV_CATEGO == aCols[n,1]"	})
Aadd(aSXB,{"CON   ","1","01","DB","Contatos"            	,"Contactos" 			,"Contacts"				,"AC8"				})
Aadd(aSXB,{"CON   ","2","01","01","Contatos"            	,"Contactos" 			,"Contacts"				,""					})
Aadd(aSXB,{"CON   ","2","02","02","Nome"	            	,"Nombre"	 			,"Name"					,""					})
Aadd(aSXB,{"CON   ","4","01","01","Codigo"	            	,"Codigo"	 			,"Code"					,"AC8->AC8_CODCON"	})
Aadd(aSXB,{"CON   ","4","01","02","Nome"	            	,"Nombre"	 			,"Name"					,'Posicione("SU5",1,xFilial("SU5")+AC8->AC8_CODCON,"SU5->U5_CONTAT")'	})
Aadd(aSXB,{"CON   ","4","02","01","Nome"	            	,"Nombre"	 			,"Name"					,'Posicione("SU5",1,xFilial("SU5")+AC8->AC8_CODCON,"SU5->U5_CONTAT")'	})
Aadd(aSXB,{"CON   ","4","02","02","Codigo"	            	,"Codigo"	 			,"Code"					,"AC8->AC8_CODCON"	})
Aadd(aSXB,{"CON   ","5","01",""  ,""		            	,""			 			,""						,"AC8->AC8_CODCON"	})
Aadd(aSXB,{"CON   ","6","01","01",""		            	,""			 			,""						,'AC8->AC8_FILIAL == xFilial("AC8") .AND. AC8->AC8_ENTIDA == IIF(!Empty(M->AD1_CODCLI),"SA1","SUS") .AND. Rtrim(AC8->AC8_CODENT) == IIF(!Empty(M->AD1_CODCLI),M->AD1_CODCLI+M->AD1_LOJCLI,M->AD1_PROSPE+M->AD1_LOJPRO)'	})

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
		Else	
			RecLock("SXB",.F.)
		EndIf
	   
		For j:=1 To Len(aSXB[i])		
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j
  
		dbCommit()        
		MsUnLock()
	EndIf
Next i

If SXB->(DbSeek("ACV   "+"6" ))
	RecLock("SXB",.F.)                   
		SXB->XB_CONTEM  := "IIF( !Empty( GdFieldGet( 'ADJ_CATEG' ) ),  ACV->ACV_CATEGO == GdFieldGet('ADJ_CATEG' ) ,  .T.)"
	MsUnLock()
EndIf

Return Nil

#INCLUDE "Protheus.ch"
#INCLUDE "TMKUPDSKV.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€ฐ "		//Nao permite alteracao do campo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTmkUpdSKV ณ Autor ณNorbert Waage Junior   ณ Data ณ 10/09/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Criacao da tabela SKV, para controle de registros validos  ณฑฑ
ฑฑณ          ณno SK1 para cada grupo de cobranca.                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Protheus 10                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TmkUpdSKV()

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

If MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualiza็ใo do Dicionแrio, para criar a tabela SKV? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionแrios e da Base de Dados antes da atualiza็ใo para eventuais falhas de atualiza็ใo !"###"Aten็ใo"
	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0005,STR0004) //"Processando"###"Aguarde, processando prepara็ใo dos arquivos"
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdDB        บAutor  ณNorbert Waage Jr.บ Data ณ  05/06/07   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta as rotina de criacao no dicionario de dados na ordemบฑฑ
ฑฑบ          |correta.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function UpdDB(oMeter, oText, oDlg )

Local cFile     :=""									//Nome do arq. de log
Local cMask     := STR0007 								//"Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

IncMeter(oMeter,oText,STR0008) //"Verificando integridade dos dicionแrios...."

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
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "			

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//Cria Indices
			//"Criando ํndices da tabela SKV no dicionแrio de dados"
			cTexto += STR0012+CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0012)
			UpdSIX()
			//Cria a tabela no dicionแrio de dados 
			//"Criando tabela SKV no dicionแrio de tabelas"
			cTexto += STR0020+CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0020)
			UpdSX2()
			//Cria os campos do arquivo no dicionแrio
			//"Criando/atualizando campos das tabelas SKV, ACF, SU6 e SK1"
			cTexto += STR0011+CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0011)
			UpdSX3()     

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


Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณSergio Silveira       ณ Data ณ07/01/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSX3       บAutor  ณMichel W. Mosca  บ Data ณ  27/12/06   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os campos das tabelas no dicionario de dados.          บฑฑ
ฑฑบ          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

aEstrut := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		,;
				"X3_TAMANHO", "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	,;
				"X3_PICTURE", "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	,;
				"X3_TRIGGER", "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"   	,;
				"X3_CBOXSPA", "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"   	,;
				"X3_INIBRW" , "X3_GRPSXG" 	, "X3_FOLDER"	, "X3_PYME"		}

DbSelectArea("SX3")
DbSetOrder(2)

If !SX3->(DbSeek("KV_FILIAL"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_FILIAL         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"01",;						//Ordem
		"KV_FILIAL",;				//Campo
		"C",;						//Tipo
		FWGETTAMFILIAL ,;				//Tamanho
		0,;							//Decimal
		"Filial      ",;			//Titulo
		"Sucursal    ",;			//Titulo SPA
		"Branch      ",;			//Titulo ENG
		"Filial do Sistema",;		//Descricao
		"Sucursal",;				//Descricao SPA
		"Branch of the System",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_ORDEM"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_ORDEM          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"02",;						//Ordem
		"KV_ORDEM",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Ordem SK0   ",;			//Titulo
		"Ordem SK0   ",;			//Titulo SPA
		"Ordem SK0   ",;			//Titulo ENG
		"Ordem da selecao ",;		//Descricao
		"Ordem da selecao ",;		//Descricao SPA
		"Ordem da selecao ",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_CLIENTE"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_CLIENTE        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"03",;						//Ordem
		"KV_CLIENTE",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cliente     ",;			//Titulo
		"Cliente     ",;			//Titulo SPA
		"Cliente     ",;			//Titulo ENG
		"Cod. do Cliente",;			//Descricao
		"Cod. do Cliente",;			//Descricao SPA
		"Cod. do Cliente",;			//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_LOJA"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_LOJA           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"04",;						//Ordem
		"KV_LOJA",;					//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Loja        ",;			//Titulo
		"Loja        ",;			//Titulo SPA
		"Loja        ",;			//Titulo ENG
		"Loja do Cliente",;			//Descricao
		"Loja do Cliente",;			//Descricao SPA
		"Loja do Cliente",;			//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_DATA"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_DATA           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"05",;						//Ordem
		"KV_DATA",;					//Campo
		"D",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Data",;					//Titulo
		"Data",;					//Titulo SPA
		"Data",;					//Titulo ENG
		"Data da avaliacao",;		//Descricao
		"Data da avaliacao",;		//Descricao SPA
		"Data da avaliacao",;		//Descricao ENG
		"@D",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_HORA"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_HORA           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"06",;						//Ordem
		"KV_HORA",;					//Campo
		"C",;						//Tipo
		5,;							//Tamanho
		0,;							//Decimal
		"Hora        ",;			//Titulo
		"Hora        ",;			//Titulo SPA
		"Hora        ",;			//Titulo ENG
		"Hora da avaliacao",;		//Descricao
		"Hora da avaliacao",;		//Descricao SPA
		"Hora da avaliacao",;		//Descricao ENG
		"99:99",;					//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

If !SX3->(DbSeek("KV_OPERAD"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณKV_OPERAD         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SKV",;				//Arquivo
		"07",;						//Ordem
		"KV_OPERAD",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Operador    ",;			//Titulo
		"Operador    ",;			//Titulo SPA
		"Operador    ",;			//Titulo ENG
		"Operador Responsavel",;	//Descricao
		"Operador Responsavel",;	//Descricao SPA
		"Operador Responsavel",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"€",;						//OBRIGAT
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
EndIf

SX3->(DbSetOrder(2))

If !SX3->(DbSeek("U6_DTBASE"))
	
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SU7"))
	SX3->(DbSkip(-1))

	cOrdem	:= Soma1(SX3->X3_ORDEM)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณU6_DTBASE         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SU6",;				//Arquivo
		cOrdem,;					//Ordem
		"U6_DTBASE",;				//Campo
		"D",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Data Base   ",;			//Titulo
		"Data Base   ",;			//Titulo SPA
		"Data Base   ",;			//Titulo ENG
		"Data da gravacao",;		//Descricao
		"Data da gravacao",;		//Descricao SPA
		"Data da gravacao",;		//Descricao ENG
		"@D",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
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
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S"})						//PYME
EndIf

SX3->(DbSetOrder(2))

If !SX3->(DbSeek("ACF_ULTATE"))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("ACG"))
	SX3->(DbSkip(-1))

	cOrdem	:= Soma1(SX3->X3_ORDEM)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณACF_ULTATE        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"ACF",;				//Arquivo
		cOrdem,;					//Ordem
		"ACF_ULTATE",;				//Campo
		"D",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Ult. Atend. ",;			//Titulo
		"Ult. Atend. ",;			//Titulo SPA
		"Ult. Atend. ",;			//Titulo ENG
		"Ultimo atendimento  ",;	//Descricao
		"Ultimo atendimento  ",;	//Descricao SPA
		"Ultimo atendimento  ",;	//Descricao ENG
		"@D",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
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
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S"})						//PYME
EndIf

If !SX3->(DbSeek("K1_SALDEC"))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SK2"))
	SX3->(DbSkip(-1))

	cOrdem	:= Soma1(SX3->X3_ORDEM)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณK1_SALDEC         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SK1",;				//Arquivo
		cOrdem,;					//Ordem
		"K1_SALDEC",;				//Campo
		"N",;						//Tipo
		17,;						//Tamanho
		2,;							//Decimal
		"Saldo Dec.",;				//Titulo
		"Saldo Dec.",;				//Titulo SPA
		"Saldo Dec.",;				//Titulo ENG
		"Saldo decrescente   ",;	//Descricao
		"Saldo decrescente   ",;	//Descricao SPA
		"Saldo decrescente   ",;	//Descricao ENG
		"@E 999,999,999,999.99",;	//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S"})						//PYME
EndIf

If !SX3->(DbSeek("K1_SALDO"))
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdena o vetor de campos novos (decrescente)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aSort(aSX3,,,{|x,y| x[1]+x[2] > y[1]+y[2] })
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca a proxima ordem para o SK1ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (nX := aScan(aSX3,{|x| x[1] == "SK1" })) > 0

		cOrdem	:= Soma1(aSX3[nX][2])

	Else

		SX3->(DbSetOrder(1))
		SX3->(DbSeek("SK2"))
		SX3->(DbSkip(-1))

		cOrdem	:= Soma1(SX3->X3_ORDEM)
	
	EndIf


	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณK1_SALDO          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SK1",;				//Arquivo
		cOrdem,;					//Ordem
		"K1_SALDO",;				//Campo
		"N",;						//Tipo
		17,;						//Tamanho
		2,;							//Decimal
		"Saldo     ",;				//Titulo
		"Saldo     ",;				//Titulo SPA
		"Saldo     ",;				//Titulo ENG
		"Saldo               ",;	//Descricao
		"Saldo               ",;	//Descricao SPA
		"Saldo               ",;	//Descricao ENG
		"@E 999,999,999,999.99",;	//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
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
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S"})						//PYME
EndIf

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
		EndIf
	EndIf
Next i    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a estrutura do banco de dados, conforme o dicionแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0017+ aArqUpd[nx] + STR0013,{STR0010},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+" Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX
 
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSX2       บAutor  ณMichel W. Mosca  บ Data ณ  27/12/06   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria a tabela no dicionario de dados.                       บฑฑ
ฑฑบ          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

Aadd(aSX2,{"SKV",;										//X2_CHAVE
	"",;												//X2_PATH
	"SKV"+cEmpAnt+"0",;									//X2_ARQUIVO
	"CONTROLE DE TELECOBRANCA",;						//X2_NOME
	"CONTROLE DE TELECOBRANCA",;						//X2_NOMESPA
	"CONTROLE DE TELECOBRANCA",;						//X2_NOMEENG
	"E",;												//X2_MODO
	"S",;												//X2_PYME
	"KV_FILIAL+DTOS(KV_DATA)+KV_CLIENTE+KV_LOJA+KV_ORDEM"})	//X2_UNICO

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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSIX       บAutor  ณMichel W. Mosca  บ Data ณ  27/12/06   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os indices no dicionario de dados.                     บฑฑ
ฑฑบ          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

If !SIX->(DbSeek("SKV1"))
	AAdd(aSXI,{	"SKV",; 												//INDICE
				"1",;													//ORDEM 
				"KV_FILIAL+DTOS(KV_DATA)+KV_CLIENTE+KV_LOJA+KV_ORDEM",;		//CHAVE
				"Data+Cliente+Loja+Ordem SK0",;							//DESCRICAO
				"Data+Cliente+Loja+Ordem SK0",;							//DESCSPA
				"Data+Cliente+Loja+Ordem SK0",;							//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				""})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SKV2"))
	AAdd(aSXI,{	"SKV",; 												//INDICE
				"2",;													//ORDEM 
				"KV_FILIAL+KV_ORDEM+KV_CLIENTE+KV_LOJA+DTOS(KV_DATA)",;		//CHAVE
				"Ordem SK0+Cliente+Loja+Data",;							//DESCRICAO
				"Ordem SK0+Cliente+Loja+Data",;							//DESCSPA
				"Ordem SK0+Cliente+Loja+Data",;							//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				""})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SKV3"))
	AAdd(aSXI,{	"SKV",; 												//INDICE
				"3",;													//ORDEM 
				"KV_FILIAL+KV_ORDEM+DTOS(KV_DATA)+KV_CLIENTE+KV_LOJA",;		//CHAVE
				"Ordem SK0+Data+Cliente+Loja",;							//DESCRICAO
				"Ordem SK0+Data+Cliente+Loja",;							//DESCSPA
				"Ordem SK0+Data+Cliente+Loja",;							//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				""})													//SHOWPESQ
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIncMeter  บAutor  ณNorbert Waage Juniorบ Data ณ  11/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para atualizar a barra de progresso da atualizacao daบฑฑ
ฑฑบ          ณbase                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IncMeter(oMeter,oText,cText)

Static _nMeterAtu	:= 1

oText:SetText( Str(_nMeterAtu) + cText )
bBlock:={|| oMeter:Set(++_nMeterAtu), SysRefresh() }
EVAL(bBlock)

Return Nil
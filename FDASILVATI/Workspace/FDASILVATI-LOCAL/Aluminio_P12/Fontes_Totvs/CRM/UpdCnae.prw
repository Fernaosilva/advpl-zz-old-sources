#INCLUDE "Protheus.ch"
#INCLUDE "UpdCnae.ch"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€ฐ "		//Nao permite alteracao do campo
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "			//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdCNAE   ณ Autor ณ Vendas Clientes       ณ Data ณ 21/11/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Criacao da tabela CC3: Cadastro do CNAE                    ณฑฑ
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
User Function UpdCNAE()

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

If MsgYesNo(STR0001,STR0002) //"Deseja efetuar a atualiza็ใo do Dicionแrio, para criar o cadastro do CNAE (tabela CC3)? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionแrios e da Base de Dados antes da atualiza็ใo para eventuais falhas de atualiza็ใo !"###"Aten็ใo"
	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0003, STR0004) //"Processando"###"Aguarde, processando prepara็ใo dos arquivos"
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdDB        บAutor  ณVendas Clientes  บ Data ณ  21/11/07   บฑฑ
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

Local cFile     := ""									//Nome do arq. de log
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

IncMeter(oMeter,oText,STR0005)//"Verificando integridade dos dicionแrios..."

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
			cTexto += STR0006 + SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//"Criando ํndices da tabela CC3 no dicionแrio de dados"
			cTexto += STR0007 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabela CC3 no dicionแrio de tabelas"
			cTexto += STR0008 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionแrio
			//"Criando campos das tabelas CC3"
			cTexto += STR0009 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()
			
			//Cria SXB para a tabela CC3
			Ft500SXB()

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
	Aviso( STR0002, STR0012, { "Ok" }, 2 ) //"Atencao"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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
Local cF3		:= ""
Local lAchou	:= .F.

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
				
#IFDEF TOP
	cF3	:= "CC3001"
#ELSE
	cF3	:= "CC3"
#ENDIF

DbSelectArea("SX3")
DbSetOrder(2)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_FILIAL        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;				//Arquivo
	"01",;						//Ordem
	"CC3_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_FILIAL
aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_COD        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;				//Arquivo
	"02",;						//Ordem
	"CC3_COD",;					//Campo
	"C",;						//Tipo
	9,;							//Tamanho
	0,;							//Decimal
	"C๓digo CNAE ",;			//Titulo
	"C๓digo CNAE ",;			//Titulo SPA
	"C๓digo CNAE ",;			//Titulo ENG
	"C๓digo do CNAE   ",;		//Descricao
	"C๓digo do CNAE   ",;		//Descricao SPA
	"C๓digo do CNAE   ",;		//Descricao ENG
	"9999-9/99",;				//Picture
	"ExistChav('CC3') .AND. FT500COD(M->CC3_COD)",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"€",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"INCLUI",;					//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_COD
aPHelpPor := {"C๓digo do CNAE (Classifica็ใo ",;
			  "Nacional de Atividades Econ๔micas)"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;				//Arquivo
	"03",;						//Ordem
	"CC3_DESC",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Descri็ใo   ",;			//Titulo
	"Descri็ใo   ",;			//Titulo SPA
	"Descri็ใo   ",;			//Titulo ENG
	"Descri็ใo do c๓digo CNAE",;//Descricao
	"Descri็ใo do c๓digo CNAE",;//Descricao SPA
	"Descri็ใo do c๓digo CNAE",;//Descricao ENG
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
	"S",;						//BROWSE
	"A",;						//VISUAL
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descri็ใo do c๓digo CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_DESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;											//Arquivo
	"04",;													//Ordem
	"CC3_CSECAO",;											//Campo
	"C",;													//Tipo
	1,;														//Tamanho
	0,;														//Decimal
	"Secao CNAE",;											//Titulo
	"Secao CNAE",;											//Titulo SPA
	"Secao CNAE",;											//Titulo ENG
	"Secao do CNAE",;										//Descricao
	"Secao do CNAE",;										//Descricao SPA
	"Secao do CNAE",;										//Descricao ENG
	"!",;													//Picture
	"ExistCpo('CCG') .AND. FT500GTH(M->CC3_CSECAO,'1')",;	//VALID
	X3_USADO_EMUSO,;										//USADO
	"",;													//RELACAO
	"CCG",;													//F3
	0,;														//NIVEL
	"þA",;													//RESERV
	"",;													//CHECK
	"",;													//TRIGGER
	"S",;													//PROPRI
	"S",;													//BROWSE
	"A",;													//VISUAL
	"R",;													//CONTEXT
	"€",;													//OBRIGAT
	"",;													//VLDUSER
	"",;													//CBOX
	"",;													//CBOX SPA
	"",;													//CBOX ENG
	"",;													//PICTVAR
	"",;													//WHEN
	"",;													//INIBRW
	"",;													//SXG
	"",;													//FOLDER
	"S",;													//PYME
	"N",;													//IDXSRV
	"N",;													//ORTOGRA
	"N"})													//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Secao do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_CSECAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;																//Arquivo
	"05",;																		//Ordem
	"CC3_DSECAO",;																//Campo
	"C",;																		//Tipo
	200,;																		//Tamanho
	0,;																			//Decimal
	"Desc. Secao CNAE",;														//Titulo
	"Desc. Secao CNAE",;														//Titulo SPA
	"Desc. Secao CNAE",;														//Titulo ENG
	"Descricao Secao CNAE",;													//Descricao
	"Descricao Secao CNAE",;													//Descricao SPA
	"Descricao Secao CNAE",;													//Descricao ENG
	"@!",;																		//Picture
	"",;																		//VALID
	X3_USADO_EMUSO,;															//USADO
	'IF(INCLUI,"",POSICIONE("CCG",1,XFILIAL("CCG")+CC3_CSECAO,"CCG_DESC"))',;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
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
	"",;						//FOLDER
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descricao da Secao do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_DSECAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;											//Arquivo
	"06",;													//Ordem
	"CC3_CDIVIS",;											//Campo
	"C",;													//Tipo
	2,;														//Tamanho
	0,;														//Decimal
	"Cod. Divisao",;										//Titulo
	"Cod. Divisao",;										//Titulo SPA
	"Cod. Divisao",;										//Titulo ENG
	"Codigo da Divisao",;									//Descricao
	"Codigo da Divisao",;									//Descricao SPA
	"Codigo da Divisao",;									//Descricao ENG
	"@!",;													//Picture
	"ExistCpo('CCG') .AND. FT500GTH(M->CC3_CDIVIS,'2')",;	//VALID
	X3_USADO_EMUSO,;										//USADO
	"",;													//RELACAO
	"CCG",;													//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Secao da Divisao do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_CDIVIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;											//Arquivo
	"07",;													//Ordem
	"CC3_DDIVIS",;											//Campo
	"C",;													//Tipo
	200,;													//Tamanho
	0,;														//Decimal
	"Desc. Divisao",;										//Titulo
	"Desc. Divisao",;										//Titulo SPA
	"Desc. Divisao",;										//Titulo ENG
	"Descricao Divisao CNAE",;								//Descricao
	"Descricao Divisao CNAE",;								//Descricao SPA
	"Descricao Divisao CNAE",;								//Descricao ENG
	"@!",;													//Picture
	"",;													//VALID
	X3_USADO_EMUSO,;										//USADO
	'IF(INCLUI,"",POSICIONE("CCG",1,XFILIAL("CCG")+CC3_CDIVIS,"CCG_DESC"))',;	//RELACAO
	"",;													//F3
	0,;														//NIVEL
	"þA",;													//RESERV
	"",;													//CHECK
	"",;													//TRIGGER
	"S",;													//PROPRI
	"S",;													//BROWSE
	"V",;													//VISUAL
	"V",;													//CONTEXT
	"",;													//OBRIGAT
	"",;													//VLDUSER
	"",;													//CBOX
	"",;													//CBOX SPA
	"",;													//CBOX ENG
	"",;													//PICTVAR
	"",;													//WHEN
	"",;													//INIBRW
	"",;													//SXG
	"",;													//FOLDER
	"S",;													//PYME
	"N",;													//IDXSRV
	"N",;													//ORTOGRA
	"N"})													//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descricao da Secao do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_DDIVIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;										//Arquivo
	"08",;												//Ordem
	"CC3_CGRUPO",;										//Campo
	"C",;												//Tipo
	4,;													//Tamanho
	0,;													//Decimal
	"Cod. Grupo ",;										//Titulo
	"Cod. Grupo ",;										//Titulo SPA
	"Cod. Grupo ",;										//Titulo ENG
	"Codigo do Grupo CNAE",;							//Descricao
	"Codigo do Grupo CNAE",;							//Descricao SPA
	"Codigo do Grupo CNAE",;							//Descricao ENG
	"99.9",;											//Picture
	"ExistCpo('CCG') .AND. FT500GTH(M->CC3_CGRUPO,'3')",;//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"CCG",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Codigo do Grupo do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_CGRUPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;				//Arquivo
	"09",;						//Ordem
	"CC3_DGRUPO",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Desc. Grupo",;				//Titulo
	"Desc. Grupo",;				//Titulo SPA
	"Desc. Grupo",;				//Titulo ENG
	"Descricao Grupo CNAE",;	//Descricao
	"Descricao Grupo CNAE",;	//Descricao SPA
	"Descricao Grupo CNAE",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	'IF(INCLUI,"",POSICIONE("CCG",1,XFILIAL("CCG")+CC3_CGRUPO,"CCG_DESC"))',;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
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
	"",;						//FOLDER
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descricao do grupo do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_DGRUPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;										//Arquivo
	"10",;												//Ordem
	"CC3_CCLASS",;										//Campo
	"C",;												//Tipo
	7,;													//Tamanho
	0,;													//Decimal
	"Cod. Classe",;										//Titulo
	"Cod. Classe",;										//Titulo SPA
	"Cod. Classe",;										//Titulo ENG
	"Codigo da classe CNAE",;							//Descricao
	"Codigo da classe CNAE",;							//Descricao SPA
	"Codigo da classe CNAE",;							//Descricao ENG
	"99.99-9",;											//Picture
	"ExistCpo('CCG') .AND. FT500GTH(M->CC3_CCLASS,'4')",;//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"CCG",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Codigo da classe do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_CCLASS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCC3_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CC3",;				//Arquivo
	"11",;						//Ordem
	"CC3_DCLASS",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Desc. Classe",;				//Titulo
	"Desc. Classe",;				//Titulo SPA
	"Desc. Classe",;				//Titulo ENG
	"Descricao Classe CNAE",;	//Descricao
	"Descricao Classe CNAE",;	//Descricao SPA
	"Descricao Classe CNAE",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	'IF(INCLUI,"",POSICIONE("CCG",1,XFILIAL("CCG")+CC3_CCLASS,"CCG_DESC"))',;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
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
	"",;						//FOLDER
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descricao do grupo do CNAE"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC3_CCLASS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//If !SX3->(DbSeek("CC3_MSBLQL"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCC3_MSBLQL        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"CC3",;				//Arquivo
		"12",;						//Ordem
		"CC3_MSBLQL",;				//Campo
		"C",;						//Tipo
		1,;							//Tamanho
		0,;							//Decimal
		"Bloqueado   ",;			//Titulo
		"Bloqueado   ",;			//Titulo SPA
		"Bloqueado   ",;			//Titulo ENG
		"Registro bloqueado",;		//Descricao
		"Registro bloqueado",;		//Descricao SPA
		"Registro bloqueado",;		//Descricao ENG
		"@!",;						//Picture
		"pertence('12')",;			//VALID
		X3_USADO_CPOESPEC,;			//USADO
		"'2'",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"1=Sim;2=Nไo",;				//CBOX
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
		
	//Help do Campo CC3_MSBLQL
	aPHelpPor := {"Registro bloqueado"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCC3_MSBLQL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
//EndIf

DbSelectArea("SX3")
DbSetOrder(2)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCCG_FILIAL        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CCG",;				//Arquivo
	"01",;						//Ordem
	"CCG_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_FILIAL
aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCG_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCCG_DIVISA     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CCG",;							//Arquivo
	"02",;									//Ordem
	"CCG_TIPO",;							//Campo
	"C",;									//Tipo
	1,;										//Tamanho
	0,;										//Decimal
	"Tipo",;				   				//Titulo
	"Tipo",;								//Titulo SPA
	"Tipo",;								//Titulo ENG
	"Tipo",;								//Descricao
	"Tipo",;								//Descricao SPA
	"Tipo",;								//Descricao ENG
	"@!",;									//Picture
	"Pertence('1234')",;					//VALID
	X3_USADO_EMUSO,;						//USADO
	"",;									//RELACAO
	"",;									//F3
	0,;										//NIVEL
	"þA",;									//RESERV
	"",;									//CHECK
	"",;									//TRIGGER
	"S",;									//PROPRI
	"S",;									//BROWSE
	"A",;									//VISUAL
	"R",;									//CONTEXT
	"€",;									//OBRIGAT
	"",;									//VLDUSER
	"1=Secao;2=Divisao;3=Grupo;4=Classe",;	//CBOX
	"1=Secao;2=Divisao;3=Grupo;4=Classe",;	//CBOX SPA
	"1=Secao;2=Divisao;3=Grupo;4=Classe",;	//CBOX ENG
	"",;									//PICTVAR
	"",;									//WHEN
	"",;									//INIBRW
	"",;									//SXG
	"",;									//FOLDER
	"S",;									//PYME
	"N",;									//IDXSRV
	"N",;									//ORTOGRA
	"N"})									//IDXFLD
	
aPHelpPor := {"Tipo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCG_Tipo",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCCG_COD        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CCG",;				//Arquivo
	"03",;						//Ordem
	"CCG_COD",;					//Campo
	"C",;						//Tipo
	7,;							//Tamanho
	0,;							//Decimal
	"C๓digo",;					//Titulo
	"C๓digo",;					//Titulo SPA
	"C๓digo",;					//Titulo ENG
	"C๓digo",;					//Descricao
	"C๓digo",;					//Descricao SPA
	"C๓digo",;					//Descricao ENG
	"",;  		  				//Picture
	"ExistChav('CCG')",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"€",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"PictSec(M->CCG_TIPO)",;	//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_COD
aPHelpPor := {"C๓digo "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCG_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCCG_DESC          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX3,{"CCG",;				//Arquivo
	"04",;						//Ordem
	"CCG_DESC",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Descri็ใo   ",;			//Titulo
	"Descri็ใo   ",;			//Titulo SPA
	"Descri็ใo   ",;			//Titulo ENG
	"Descri็ใo   ",;			//Descricao
	"Descri็ใo   ",;			//Descricao SPA
	"Descri็ใo   ",;			//Descricao ENG
	"@S50!",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"þA",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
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
	"S",;						//PYME
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
//Help do Campo CC3_DESC
aPHelpPor := {"Descri็ใo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCG_DESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				

//Desabilita o campo antigo
If SX3->(DbSeek("CCG_DIVISA"))
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= X3_USADO_NAOUSADO	
	MsUnLock()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPega ordem para os campos ACH.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(DbSetOrder(1))
SX3->(DbSeek("ACI"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("ACH_CNAE"))
	
	cOrdem	:= Soma1(cOrdem)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณACH_CNAE       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"ACH",;					//Arquivo
		cOrdem,;						//Ordem
		"ACH_CNAE",;					//Campo
		"C",;							//Tipo
		9,;								//Tamanho
		0,;								//Decimal
		"C๓digo CNAE ",;				//Titulo
		"C๓digo CNAE ",;				//Titulo SPA
		"C๓digo CNAE ",;				//Titulo ENG
		"C๓digo do CNAE   ",;			//Descricao
		"C๓digo do CNAE   ",;			//Descricao SPA
		"C๓digo do CNAE   ",;			//Descricao ENG
		"9999-9/99",;					//Picture
		"Vazio() .OR. ExistCpo('CC3')",;//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		cF3,;							//F3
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
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;							//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACH_CNAE
	aPHelpPor := {"C๓digo do CNAE (Classifica็ใo ",;
				  "Nacional de Atividades Econ๔micas)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_CNAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPega ordem para os campos SUS.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(DbSetOrder(1))
SX3->(DbSeek("SUT"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("US_CNAE"))

	cOrdem	:= Soma1(cOrdem)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณUS_CNAE        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SUS",;				//Arquivo
		cOrdem,;					//Ordem
		"US_CNAE",;	 				//Campo
		"C",;						//Tipo
		9,;							//Tamanho
		0,;							//Decimal                                                  l
		"C๓digo CNAE ",;			//Titulo
		"C๓digo CNAE ",;			//Titulo SPA
		"C๓digo CNAE ",;			//Titulo ENG
		"C๓digo do CNAE   ",;		//Descricao
		"C๓digo do CNAE   ",;		//Descricao SPA
		"C๓digo do CNAE   ",;		//Descricao ENG
		"9999-9/99",;				//Picture
		"Vazio() .OR. ExistCpo('CC3')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		cF3,;						//F3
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
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo US_CNAE
	aPHelpPor := {"C๓digo do CNAE (Classifica็ใo ",;
				  "Nacional de Atividades Econ๔micas)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_CNAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("A1_CNAE"))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SA2"))
	SX3->(DbSkip(-1))

	cOrdem	:= Soma1(SX3->X3_ORDEM)
	
	SX3->(DbSetOrder(2))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณA1_CNAE        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"SA1",;				//Arquivo
		cOrdem,;					//Ordem
		"A1_CNAE",;	 				//Campo
		"C",;						//Tipo
		9,;							//Tamanho
		0,;							//Decimal
		"C๓digo CNAE ",;			//Titulo
		"C๓digo CNAE ",;			//Titulo SPA
		"C๓digo CNAE ",;			//Titulo ENG
		"C๓digo do CNAE   ",;		//Descricao
		"C๓digo do CNAE   ",;		//Descricao SPA
		"C๓digo do CNAE   ",;		//Descricao ENG
		"9999-9/99",;				//Picture
		"Vazio() .OR. ExistCpo('CC3')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		cF3,;						//F3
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
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo A1_CNAE
	aPHelpPor := {"C๓digo do CNAE (Classifica็ใo ",;
				  "Nacional de Atividades Econ๔micas)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_CNAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
			
Else

	DbSelectArea("SX3")
	DbSetOrder(2)
	DbSeek("A1_CNAE")
	
	RecLock("SX3",.F.)
	Replace SX3->X3_PICTURE	With "9999-9/99"
	Replace SX3->X3_VALID	With "Vazio() .OR. ExistCpo('CC3')"
	Replace SX3->X3_F3		With cF3
	MsUnLock()
	
EndIf

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		lAchou	:= dbSeek(aSX3[i,3])
		//If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				if aScan(aArqUpd, aSX3[i,1] ) == 0
					aAdd(aArqUpd,aSX3[i,1])
				endif				
			EndIf
			RecLock("SX3",!lAchou)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		//EndIf
	EndIf
Next i    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a estrutura do banco de dados, conforme o dicionแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
SX2->(DbSetOrder(1))

__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)

	SX2->(DbSeek(aArqUpd[nx]))
	cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)

	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf         
	
	X31UpdTable(aArqUpd[nx])

	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	
	ChkFile( aArqUpd[nx],.T.,aArqUpd[nx] )
	dbSelectArea(aArqUpd[nx])  
	
	X31IndErase(aArqUpd[nx], cArquivo, __cRdd)
	
	DbCloseArea()
	
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	STR0013,STR0014+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "### ". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0015,{STR0015},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0016+aArqUpd[nx]) //" Fim da atualiza็ใo de estruturas "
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

Aadd(aSX2,{"CC3",;										//X2_CHAVE
	"",;												//X2_PATH
	"CC3"+cEmpAnt+"0",;									//X2_ARQUIVO
	"Cadastro do CNAE",;								//X2_NOME
	"Cadastro do CNAE",;								//X2_NOMESPA
	"Cadastro do CNAE",;								//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	"CC3_FILIAL+CC3_COD"})								//X2_UNICO

Aadd(aSX2,{"CCG",;										//X2_CHAVE
	"",;												//X2_PATH
	"CCG"+cEmpAnt+"0",;									//X2_ARQUIVO
	"Divisoes do CNAE",;								//X2_NOME
	"Divisoes do CNAE",;								//X2_NOMESPA
	"Divisoes do CNAE",;								//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	"CCG_FILIAL+CCG_COD+CCG_TIPO"})					//X2_UNICO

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

If !SIX->(DbSeek("CC31"))
	AAdd(aSXI,{	"CC3",; 												//INDICE
				"1",;													//ORDEM 
				"CC3_FILIAL+CC3_COD",;									//CHAVE
				"C๓digo",;												//DESCRICAO
				"C๓digo",;												//DESCSPA
				"C๓digo",;												//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("CC32"))
	AAdd(aSXI,{	"CC3",; 												//INDICE
				"2",;													//ORDEM 
				"CC3_FILIAL+CC3_DESC",;									//CHAVE
				"Descri็ใo",;											//DESCRICAO
				"Descri็ใo",;											//DESCSPA
				"Descri็ใo",;											//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

AAdd(aSXI,{	"CCG",; 												//INDICE
			"1",;													//ORDEM 
			"CCG_FILIAL+CCG_COD+CCG_TIPO",;							//CHAVE
			"C๓digo+Tipo",;											//DESCRICAO
			"C๓digo+Tipo",;											//DESCSPA
			"C๓digo+Tipo",;											//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ


                   
dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens

	lAchou := dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
	
	RecLock("SIX",!lAchou)  
	For nCols:=1 To Len(aSXI[nCount])
		If FieldPos(aEstrut[nCols])>0
			FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
		EndIf
	Next nCols
	dbCommit()
	MsUnLock()			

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
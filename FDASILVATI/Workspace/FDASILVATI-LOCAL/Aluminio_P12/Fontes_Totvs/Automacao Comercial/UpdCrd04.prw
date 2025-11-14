#INCLUDE "UPDCRD04.ch"      
#INCLUDE "Protheus.ch"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€ฐ "		//Nao permite alteracao do campo
#define X3_USADO_CPOESPEC "€€€€€€€€€€€€€€ "			//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdCRD04  ณ Autor ณ Vendas Clientes       ณ Data ณ 14/02/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Criacao da tabela MB1, criacao do campo MAV_DTVALI e       ณฑฑ
ฑฑณ			 ณ	e manuten็ใo na campo MAX_NUM no tamanho de 6 para 9	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGACRD                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdCRD04()

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

If MsgYesNo(STR0001,STR0002) //"Deseja efetuar a atualiza็ใo do Dicionแrio, para criar o status do vale compra (tabela MB1)? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionแrios e da Base de Dados antes da atualiza็ใo para eventuais falhas de atualiza็ใo !"###"Aten็ใo"
  	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0003,STR0004) //"Processando"###"Aguarde, processando prepara็ใo dos arquivos"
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
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"   //"Arquivos Texto (*.TXT) |*.txt|"
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

IncMeter(oMeter,oText,STR0006) //" Verificando integridade dos dicionแrios..."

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
			cTexto += STR0007+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//Cria Indices
			cTexto += STR0008+CHR(13)+CHR(10) //"Criando ํndices da tabela MB1 no dicionแrio de dados"
			IncMeter(oMeter,oText,STR0009) //"Criando ํndices das tabelas MB1 e MAV no dicionแrio de dados"
			UpdSIX()    
			
			//Cria a tabela no dicionแrio de dados 
			cTexto += STR0010+CHR(13)+CHR(10) //"Criando tabela MB1 no dicionแrio de tabelas"
			IncMeter(oMeter,oText,STR0010) //"Criando tabela MB1 no dicionแrio de tabelas"
			UpdSX2()  
			
			//Cria os campos do arquivo no dicionแrio
			//"Criando campos das tabelas MAV"

			cTexto += STR0011 +CHR(13)+CHR(10) // Criando campos das tabelas MB1 e alterando campo MAX_NUM
			IncMeter(oMeter,oText,STR0011) // Criando campos das tabelas MB1 e alterando campo MAX_NUM
			UpdSX3()


			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0012+CHR(13)+CHR(10)+cTexto // Log da atualizacao 
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL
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
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณVendas Clientes       ณ Data ณ07/01/2003ณฑฑ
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
	Aviso( STR0002 , STR0014 , { "Ok" }, 2 ) // "Atencao !" "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSX3       บAutor  ณVendas Clientes  บ Data ณ  27/12/06   บฑฑ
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
Local cAlias 	:= "" 
Local nX        := 0	            //Contador para laco   
Local cOrdem	:= ""
Local lAlter	:= .F.
Local nTamLjSLJ := TamSX3("LJ_CODIGO")[1]	// Tamanho do campo SLJ->LJ_CODIGO (Identificacao de Lojas)


aEstrut := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		,;
				"X3_TAMANHO", "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	,;
				"X3_PICTURE", "X3_VALID"	, "X3_US็ADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	,;
				"X3_TRIGGER", "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"   	,;
				"X3_CBOXSPA", "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"   	,;
				"X3_INIBRW" , "X3_GRPSXG" 	, "X3_FOLDER"	, "X3_PYME"		,;
				"X3_IDXSRV"	, "X3_ORTOGRA"	, "X3_IDXFLD"	}
				
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Obtendo a Proxima Ordem disponivel na tabela  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("MAV"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "MAV"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf				

DbSelectArea("SX3")
DbSetOrder(2)

If !SX3->(DbSeek("MB1_FILIAL"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_FILIAL        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"01",;						//Ordem
		"MB1_FILIAL",;				//Campo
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
EndIf

If !SX3->(DbSeek("MB1_CODIGO"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_COD        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"02",;						//Ordem
		"MB1_CODIGO",;				//Campo
		"C",;						//Tipo
		15,;						//Tamanho
		0,;							//Decimal
		"Cod V Compra",;			//Titulo
		"Cod V Compra",;			//Titulo SPA
		"Cod V Compra",;			//Titulo ENG
		"Codigo do Vale Compra",; 	//Descricao
		"Codigo do Vale Compra",;	//Descricao SPA
		"Codigo do Vale Compra",;	//Descricao ENG
		"@!",;			   			//Picture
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
		"",;			  			//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

If !SX3->(DbSeek("MB1_MOVIM"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_MOVIM         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"03",;						//Ordem
		"MB1_MOVIM",;				//Campo
		"C",;						//Tipo
		02,;						//Tamanho
		0,;							//Decimal
		"Seq. Movimen",;			//Titulo
		"Seq. Movimen",;			//Titulo SPA
		"Seq. Movimen",;			//Titulo ENG
		"Seqü๊ncia movimentacao",;//Descricao
		"Seqü๊ncia movimentacao",;//Descricao SPA
		"Seqü๊ncia movimentacao",;//Descricao ENG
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
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

If !SX3->(DbSeek("MB1_DTMOVI"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_DTMOVI        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"04",;						//Ordem
		"MB1_DTMOVI",;				//Campo
		"D",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Data Movimen",;			//Titulo
		"Data Movimen",;			//Titulo SPA
		"Data Movimen",;			//Titulo ENG
		"Data do movimento",;		//Descricao
		"Data do movimento",;		//Descricao SPA
		"Data do movimento",;		//Descricao ENG
		"@!",;						//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"'2'",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD  
		
EndIf

If !SX3->(DbSeek("MB1_HRMOV"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_HRMOV         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"05",;						//Ordem
		"MB1_HRMOV",;				//Campo
		"C",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Hora Movimen",;			//Titulo
		"Hora Movimen",;			//Titulo SPA
		"Hora Movimen",;			//Titulo ENG
		"Hora do Movimento",;		//Descricao
		"Hora do Movimento",;		//Descricao SPA
		"Hora do Movimento",;		//Descricao ENG
		"99:99:99",;				//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

If !SX3->(DbSeek("MB1_PDV"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_PDV           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"06",;						//Ordem
		"MB1_PDV",;			     	//Campo
		"C",;						//Tipo
		10,;						//Tamanho
		0,;							//Decimal
		"Num. PDV",;		   		//Titulo
		"Num. PDV",;		  		//Titulo SPA
		"Num. PDV",;		  		//Titulo ENG
		"N๚mero do PDV",;	   		//Descricao
		"N๚mero do PDV",;	  		//Descricao SPA
		"N๚mero do PDV",;	 		//Descricao ENG
		"@!",;			  			//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf   

If !SX3->(DbSeek("MB1_OPER"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_OPER          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"07",;						//Ordem
		"MB1_OPER",;			   	//Campo
		"N",;						//Tipo
		1,;					   		//Tamanho
		0,;							//Decimal
		"Cod. Operac",;		   		//Titulo
		"Cod. Operac",;		  		//Titulo SPA
		"Cod. Operac",;		  		//Titulo ENG
		"C๓digo da Operacao",;	 	//Descricao
		"C๓digo da Operacao",;	 	//Descricao SPA
		"C๓digo da Operacao",;		//Descricao ENG
		"",;			   	  		//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf


If !SX3->(DbSeek("MB1_OPERAD"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_OPERAD        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"08",;						//Ordem
		"MB1_OPERAD",;			   	//Campo
		"C",;						//Tipo
		3,;					   		//Tamanho
		0,;							//Decimal
		"Cod. Operad",;		   		//Titulo
		"Cod. Operad",;		  		//Titulo SPA
		"Cod. Operad",;		  		//Titulo ENG
		"C๓digo do Operador",;	 	//Descricao
		"C๓digo do Operador",;	 	//Descricao SPA
		"C๓digo do Operador",;		//Descricao ENG
		"@!",;			   	  		//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

If !SX3->(DbSeek("MB1_NF"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_NF            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"09",;						//Ordem
		"MB1_NF",;				   	//Campo
		"C",;						//Tipo
		9,;					   		//Tamanho
		0,;							//Decimal
		"Numero NF",;		   		//Titulo
		"Numero NF",;		  		//Titulo SPA
		"Numero NF",;		  		//Titulo ENG
		"Numero da Nota Fiscal",; 	//Descricao
		"Numero da Nota Fiscal",; 	//Descricao SPA
		"Numero da Nota Fiscal",;	//Descricao ENG
		"@!",;			   	  		//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf 

If !SX3->(DbSeek("MB1_SERIE"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_SERIE         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"10",;						//Ordem
		"MB1_SERIE",;			   	//Campo
		"C",;						//Tipo
		3,;					   		//Tamanho
		0,;							//Decimal
		"Num. Serie",;		   		//Titulo
		"Num. Serie",;		  		//Titulo SPA
		"Num. Serie",;		  		//Titulo ENG
		"Numero da Serie",;    		//Descricao
		"Numero da Serie",;    		//Descricao SPA
		"Numero da Serie",;	 		//Descricao ENG
		"@!",;			   	  		//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf 


If !SX3->(DbSeek("MB1_CLIENT"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMB1_CLIENT        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(aSX3,{"MB1",;				//Arquivo
		"11",;						//Ordem
		"MB1_CLIENT",;			   	//Campo
		"C",;						//Tipo
		6,;					   		//Tamanho
		0,;							//Decimal
		"Cliente",;			   		//Titulo
		"Cliente",;			  		//Titulo SPA
		"Cliente",;			  		//Titulo ENG
		"Cliente do Vale",;	    	//Descricao
		"Cliente do Vale",; 	   	//Descricao SPA
		"Cliente do Vale",;	 		//Descricao ENG
		"@!",;			   	  		//Picture
		"",;		  				//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ภ",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf        

	If !SX3->(DbSeek("MAV_DTVALI"))
	Aadd(aSX3,{"MAV",;										// Arquivo
		cOrdem,;				  							// Ordem
		"MAV_DTVALI",;		   								// Campo
		"D",;				   								// Tipo
		8,;					 								// Tamanho
		0,;					 								// Decimal
		"Valid. Vale",;     	  							// Titulo
		"Valid. Vale",;		 								// Titulo SPA
		"Coupon Valid.",;	  								// Titulo ENG
		"Validade do Vale Compra",;							// Descricao
		"Validez de Vale Compra",;							// Descricao SPA
		"Purchase Coupon Validity",;						// Descricao ENG
		"",;												// Picture
		"M->MAV_DTVALI >= dDatabase",;						// VALID
		X3_USADO_EMUSO,;				   					// USADO
		"",;					  							// RELACAO - default
		"",;					 							// F3
		0,;											 	 	// NIVEL
		"ภ",;		   					   					// RESERV
		"",;					 							// CHECK
		"",;												// TRIGGER
		"",;					  							// PROPRI
		"S",;					 							// BROWSE
		"A",;												// VISUAL
		"",;				   								// CONTEXT
		"S",;												// OBRIGAT
		"",;												// VLDUSER
		"",;												// CBOX
		"",;				   								// CBOX SPA
		"",;					  							// CBOX ENG
		"",;												// PICTVAR
		"",;												// WHEN
		"",;					  							// INIBRW
		"",;												// SXG
		"",;				  								// FOLDER
		"N"})												// PYME
EndIf		


dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(aSX3[i,3]))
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


DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek( "MAX_NUM" )  
	aEstrut:= { "X3_TAMANHO" }
	aAdd(aSX3,{	9 } )		//X3_TAMANHO
	RecLock("SX3",.F.)
	If FieldPos(aEstrut[1])>0 .And. aSX3[1,1] <> NIL
		FieldPut(FieldPos(aEstrut[1]),aSX3[1,1])
	EndIf
	MsUnLock()
EndIf


	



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
		Aviso(	STR0015 ,; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
				STR0016 +; //". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0017,{STR0017},2) //"Continuar", "Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0018+aArqUpd[nx]) //" Fim Atualizando Estruturas "
Next nX

// Zera os arrays para sert utilizado na atualizacao da tabela MAV->(Vale Compras)
aSX3 	:= {}
aArqUpd := {}

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->(DbSeek( "MAV_LOJA" ))  
	lAlter := SX3->X3_TAMANHO <> nTamLjSLJ
	If lAlter
		aEstrut:= { "X3_TAMANHO" }
		aAdd(aSX3,{	nTamLjSLJ } )		// X3_TAMANHO   
		aAdd(aArqUpd,"MAV")	    		// Tabela
		RecLock("SX3",.F.)
		If FieldPos(aEstrut[1])>0 .And. aSX3[1,1] <> NIL
			FieldPut(FieldPos(aEstrut[1]),aSX3[1,1])
		EndIf
		MsUnLock()
	Endif	
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a estrutura do banco de dados, conforme o dicionแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lAlter
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(	STR0015 ,; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
					STR0016 +; //". Verifique a integridade do dicionario e da tabela."
					aArqUpd[nx] + STR0017,{STR0017},2) //"Continuar", "Continuar"
		EndIf
	Next nX
Endif
 
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSX2       บAutor  ณVendas Clientes  บ Data ณ  27/12/06   บฑฑ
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

Aadd(aSX2,{"MB1",;										//X2_CHAVE
	"",;												//X2_PATH
	"MB1"+cEmpAnt+"0",;									//X2_ARQUIVO
	"Log Status V. Compra",;							//X2_NOME
	"Log Status V. Compra",;							//X2_NOMESPA
	"Log Status V. Compra",;							//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	""})	  											//X2_UNICO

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
ฑฑบPrograma  ณUpdSIX       บAutor  ณVendas Clientes  บ Data ณ  27/12/06   บฑฑ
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
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",;  			//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("MB11"))
	AAdd(aSXI,{	"MB1",; 												//INDICE
				"1",;													//ORDEM 
				"MB1_FILIAL + MB1_CODIGO",;								//CHAVE
				"C๓digo",;												//DESCRICAO
				"C๓digo",;												//DESCSPA
				"C๓digo",;												//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("MB12"))
	AAdd(aSXI,{	"CC3",; 												//INDICE
				"2",;													//ORDEM 
				"MB1_FILIAL+MB1_SERIE+MB1_NF+MB1_CODIGO",;				//CHAVE
				"Doc do Vale",;								   			//DESCRICAO
				"Doc do Vale",;								  			//DESCSPA
				"Doc do Vale",;								 			//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf     

If !SIX->(DbSeek("MAV"))
	AAdd(aSXI,{	"MAV",; 												//INDICE
				"2",;													//ORDEM 
				"MAV_FILIAL + MAV_STATUS",;								//CHAVE
				"Status Vale",;							   		   		//DESCRICAO
				"Status Vale",;								  	   		//DESCSPA
				"Status Vale",;								  	 		//DESCENG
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIncMeter  บAutor  ณVendas Clientes     บ Data ณ  11/09/07   บฑฑ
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
